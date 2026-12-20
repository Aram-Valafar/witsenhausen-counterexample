import Discharge.CalEarly.P0Z16D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P0Z16B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P0Z16D

set_option maxHeartbeats 4000000
set_option maxRecDepth 12000
set_option Elab.async false

private def grid : List SN := [
    ⟨true,1099511627776⟩, ⟨true,1065151889408⟩, ⟨true,1030792151040⟩, ⟨true,996432412672⟩,
    ⟨true,962072674304⟩, ⟨true,927712935936⟩, ⟨true,893353197568⟩, ⟨true,858993459200⟩,
    ⟨true,824633720832⟩, ⟨true,790273982464⟩, ⟨true,755914244096⟩, ⟨true,721554505728⟩,
    ⟨true,687194767360⟩, ⟨true,652835028992⟩, ⟨true,618475290624⟩, ⟨true,584115552256⟩,
    ⟨true,549755813888⟩, ⟨true,515396075520⟩, ⟨true,481036337152⟩, ⟨true,446676598784⟩,
    ⟨true,412316860416⟩, ⟨true,377957122048⟩, ⟨true,343597383680⟩, ⟨true,309237645312⟩,
    ⟨true,274877906944⟩, ⟨true,240518168576⟩, ⟨true,206158430208⟩, ⟨true,171798691840⟩,
    ⟨true,137438953472⟩, ⟨true,103079215104⟩, ⟨true,68719476736⟩, ⟨true,34359738368⟩,
    ⟨false,0⟩, ⟨false,34359738368⟩, ⟨false,68719476736⟩, ⟨false,103079215104⟩,
    ⟨false,137438953472⟩, ⟨false,171798691840⟩, ⟨false,206158430208⟩, ⟨false,240518168576⟩,
    ⟨false,274877906944⟩, ⟨false,309237645312⟩, ⟨false,343597383680⟩, ⟨false,377957122048⟩,
    ⟨false,412316860416⟩, ⟨false,446676598784⟩, ⟨false,481036337152⟩, ⟨false,515396075520⟩,
    ⟨false,549755813888⟩, ⟨false,584115552256⟩, ⟨false,618475290624⟩, ⟨false,652835028992⟩,
    ⟨false,687194767360⟩, ⟨false,721554505728⟩, ⟨false,755914244096⟩, ⟨false,790273982464⟩,
    ⟨false,824633720832⟩, ⟨false,858993459200⟩, ⟨false,893353197568⟩, ⟨false,927712935936⟩,
    ⟨false,962072674304⟩, ⟨false,996432412672⟩, ⟨false,1030792151040⟩,
    ⟨false,1065151889408⟩, ⟨false,1099511627776⟩]

private def midA : Iv := ⟨⟨false,64424509440⟩,⟨false,70866960384⟩⟩
private def halfA : Iv := ⟨⟨false,3622481517393⟩,⟨false,3622482238667⟩⟩
private def midB : Iv := ⟨⟨false,7354003851844⟩,⟨false,7360525825436⟩⟩
private def halfB : Iv := ⟨⟨false,3667097825010⟩,⟨false,3667176626386⟩⟩
private def midDiff : Iv := ⟨⟨true,7289658865052⟩,⟨true,7289579342404⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3611395196062⟩,⟨true,3611350258982⟩⟩,
    ⟨⟨false,128620101502⟩,⟨false,128620102461⟩⟩, ⟨⟨false,4004935⟩,⟨false,4405435⟩⟩,
    ⟨⟨true,22856981⟩,⟨true,22856927⟩⟩, ⟨⟨true,5325⟩,⟨true,4839⟩⟩,
    ⟨⟨false,30109⟩,⟨false,30112⟩⟩, ⟨⟨false,5⟩,⟨false,7⟩⟩, ⟨⟨true,22⟩,⟨true,21⟩⟩,
    ⟨⟨true,1⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3611350336147⟩,⟨false,3611395195969⟩⟩,
    ⟨⟨false,128645423617⟩,⟨false,128645601856⟩⟩, ⟨⟨false,441537406⟩,⟨false,441905107⟩⟩,
    ⟨⟨true,20183709⟩,⟨true,20179652⟩⟩, ⟨⟨true,489834⟩,⟨true,489485⟩⟩,
    ⟨⟨false,23681⟩,⟨false,23694⟩⟩, ⟨⟨false,535⟩,⟨false,538⟩⟩, ⟨⟨true,15⟩,⟨true,13⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,487692713498⟩,⟨false,487986185337⟩⟩, [
        ⟨⟨false,485783483432⟩,⟨false,486077753221⟩⟩,
        ⟨⟨true,42266423086⟩,⟨true,42216902758⟩⟩, ⟨⟨false,3805980111⟩,⟨false,3812278839⟩⟩,
        ⟨⟨true,355541152⟩,⟨true,354636055⟩⟩, ⟨⟨false,34016709⟩,⟨false,34140806⟩⟩,
        ⟨⟨true,3361138⟩,⟨true,3344609⟩⟩, ⟨⟨false,335729⟩,⟨false,337917⟩⟩,
        ⟨⟨true,34581⟩,⟨true,34273⟩⟩, ⟨⟨false,3534⟩,⟨false,3608⟩⟩, ⟨⟨true,399⟩,⟨true,349⟩⟩,
        ⟨⟨false,19⟩,⟨false,68⟩⟩, ⟨⟨true,33⟩,⟨false,15⟩⟩], [
        ⟨⟨false,487692713498⟩,⟨false,487986185337⟩⟩,
        ⟨⟨true,42444352665⟩,⟨true,42394901269⟩⟩, ⟨⟨false,3823046539⟩,⟨false,3829375502⟩⟩,
        ⟨⟨true,357224378⟩,⟨true,356314320⟩⟩, ⟨⟨false,34185206⟩,⟨false,34310026⟩⟩,
        ⟨⟨true,3378446⟩,⟨true,3361819⟩⟩, ⟨⟨false,337515⟩,⟨false,339711⟩⟩,
        ⟨⟨true,34772⟩,⟨true,34459⟩⟩, ⟨⟨false,3553⟩,⟨false,3627⟩⟩, ⟨⟨true,401⟩,⟨true,351⟩⟩,
        ⟨⟨false,19⟩,⟨false,68⟩⟩, ⟨⟨true,33⟩,⟨false,15⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1028697043371⟩,⟨false,1029112701862⟩⟩, [
        ⟨⟨false,1026483337022⟩,⟨false,1026900908463⟩⟩,
        ⟨⟨true,57956752067⟩,⟨true,57879203496⟩⟩, ⟨⟨false,4412219047⟩,⟨false,4421096725⟩⟩,
        ⟨⟨true,382169008⟩,⟨true,381074607⟩⟩, ⟨⟨false,35246893⟩,⟨false,35384401⟩⟩,
        ⟨⟨true,3421701⟩,⟨true,3404207⟩⟩, ⟨⟨false,338682⟩,⟨false,340972⟩⟩,
        ⟨⟨true,34761⟩,⟨true,34405⟩⟩, ⟨⟨false,3524⟩,⟨false,3646⟩⟩, ⟨⟨true,431⟩,⟨true,333⟩⟩,
        ⟨⟨false,3⟩,⟨false,100⟩⟩, ⟨⟨true,65⟩,⟨false,31⟩⟩], [
        ⟨⟨false,1028697043371⟩,⟨false,1029112701862⟩⟩,
        ⟨⟨true,58147925105⟩,⟨true,58070506742⟩⟩, ⟨⟨false,4429902447⟩,⟨false,4438814053⟩⟩,
        ⟨⟨true,383882440⟩,⟨true,382782786⟩⟩, ⟨⟨false,35416881⟩,⟨false,35555134⟩⟩,
        ⟨⟨true,3439086⟩,⟨true,3421493⟩⟩, ⟨⟨false,340473⟩,⟨false,342770⟩⟩,
        ⟨⟨true,34952⟩,⟨true,34591⟩⟩, ⟨⟨false,3543⟩,⟨false,3665⟩⟩, ⟨⟨true,433⟩,⟨true,335⟩⟩,
        ⟨⟨false,3⟩,⟨false,100⟩⟩, ⟨⟨true,65⟩,⟨false,31⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,1567532364275⟩,⟨false,1568069442609⟩⟩, [
        ⟨⟨false,1565015472321⟩,⟨false,1565555570003⟩⟩,
        ⟨⟨true,42359892454⟩,⟨true,42254274245⟩⟩, ⟨⟨false,5015895784⟩,⟨false,5027333551⟩⟩,
        ⟨⟨true,355836403⟩,⟨true,354553932⟩⟩, ⟨⟨false,36472590⟩,⟨false,36623432⟩⟩,
        ⟨⟨true,3362292⟩,⟨true,3343842⟩⟩, ⟨⟨false,341628⟩,⟨false,344018⟩⟩,
        ⟨⟨true,34629⟩,⟨true,34225⟩⟩, ⟨⟨false,3514⟩,⟨false,3684⟩⟩, ⟨⟨true,447⟩,⟨true,301⟩⟩,
        ⟨⟨true,13⟩,⟨false,132⟩⟩, ⟨⟨true,81⟩,⟨false,63⟩⟩], [
        ⟨⟨false,1567532364275⟩,⟨false,1568069442609⟩⟩,
        ⟨⟨true,42537814309⟩,⟨true,42432387091⟩⟩, ⟨⟨false,5034193912⟩,⟨false,5045669263⟩⟩,
        ⟨⟨true,357520017⟩,⟨true,356232007⟩⟩, ⟨⟨false,36644066⟩,⟨false,36795671⟩⟩,
        ⟨⟨true,3379601⟩,⟨true,3361051⟩⟩, ⟨⟨false,343423⟩,⟨false,345821⟩⟩,
        ⟨⟨true,34820⟩,⟨true,34411⟩⟩, ⟨⟨false,3533⟩,⟨false,3703⟩⟩, ⟨⟨true,449⟩,⟨true,303⟩⟩,
        ⟨⟨true,13⟩,⟨false,132⟩⟩, ⟨⟨true,81⟩,⟨false,63⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2049382619930⟩,⟨false,2050209134033⟩⟩, [
        ⟨⟨false,2044979240100⟩,⟨false,2045809551969⟩⟩, ⟨⟨true,647464095⟩,⟨true,492818386⟩⟩,
        ⟨⟨false,8776559046⟩,⟨false,8794200073⟩⟩, ⟨⟨true,5400153⟩,⟨true,3226187⟩⟩,
        ⟨⟨false,70089798⟩,⟨false,70362921⟩⟩, ⟨⟨true,56511⟩,⟨true,21758⟩⟩,
        ⟨⟨false,673521⟩,⟨false,678064⟩⟩, ⟨⟨true,742⟩,⟨true,32⟩⟩,
        ⟨⟨false,7010⟩,⟨false,7251⟩⟩, ⟨⟨true,102⟩,⟨false,94⟩⟩, ⟨⟨false,5⟩,⟨false,200⟩⟩,
        ⟨⟨true,96⟩,⟨false,96⟩⟩], [
        ⟨⟨false,2049382619930⟩,⟨false,2050209134033⟩⟩, ⟨⟨true,649496740⟩,⟨true,495108708⟩⟩,
        ⟨⟨false,8811723766⟩,⟨false,8829430911⟩⟩, ⟨⟨true,5424977⟩,⟨true,3240599⟩⟩,
        ⟨⟨false,70427846⟩,⟨false,70702445⟩⟩, ⟨⟨true,56799⟩,⟨true,21852⟩⟩,
        ⟨⟨false,677078⟩,⟨false,681641⟩⟩, ⟨⟨true,748⟩,⟨true,31⟩⟩,
        ⟨⟨false,7050⟩,⟨false,7290⟩⟩, ⟨⟨true,101⟩,⟨false,94⟩⟩, ⟨⟨false,6⟩,⟨false,200⟩⟩,
        ⟨⟨true,96⟩,⟨false,96⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,96⟩⟩,
        ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 (grid.drop 48) = accA48 := by
    decide +kernel

private theorem integralA :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R BandAcc.zero (grid.drop 0) = accA48 :=
    joinBand grid 0 stepA0 <|
    joinBand grid 16 stepA16 <|
    joinBand grid 32 stepA32 <|
    stepA48

private def accB0 : BandAcc :=
    ⟨true, ⟨⟨false,945920710974⟩,⟨false,946515878785⟩⟩, [
        ⟨⟨false,942046297554⟩,⟨false,942644229902⟩⟩,
        ⟨⟨true,83941480318⟩,⟨true,83840169910⟩⟩, ⟨⟨false,7720287517⟩,⟨false,7736018816⟩⟩,
        ⟨⟨true,734963599⟩,⟨true,732714240⟩⟩, ⟨⟨false,71371674⟩,⟨false,71678033⟩⟩,
        ⟨⟨true,7146676⟩,⟨true,7106118⟩⟩, ⟨⟨false,720530⟩,⟨false,725823⟩⟩,
        ⟨⟨true,74866⟩,⟨true,74155⟩⟩, ⟨⟨false,7714⟩,⟨false,7834⟩⟩, ⟨⟨true,845⟩,⟨true,792⟩⟩,
        ⟨⟨false,64⟩,⟨false,114⟩⟩, ⟨⟨true,38⟩,⟨false,10⟩⟩], [
        ⟨⟨false,945920710974⟩,⟨false,946515878785⟩⟩,
        ⟨⟨true,84309520619⟩,⟨true,84207752882⟩⟩, ⟨⟨false,7756096876⟩,⟨false,7771915380⟩⟩,
        ⟨⟨true,738542895⟩,⟨true,736279997⟩⟩, ⟨⟨false,71733273⟩,⟨false,72041557⟩⟩,
        ⟨⟨true,7184166⟩,⟨true,7143345⟩⟩, ⟨⟨false,724409⟩,⟨false,729742⟩⟩,
        ⟨⟨true,75280⟩,⟨true,74562⟩⟩, ⟨⟨false,7756⟩,⟨false,7877⟩⟩, ⟨⟨true,853⟩,⟨true,795⟩⟩,
        ⟨⟨false,64⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,10⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,1624720056306⟩,⟨false,1625471185760⟩⟩, [
        ⟨⟨false,1620414480060⟩,⟨false,1621168176362⟩⟩,
        ⟨⟨true,105327045898⟩,⟨true,105181616791⟩⟩, ⟨⟨false,8580254120⟩,⟨false,8600181524⟩⟩,
        ⟨⟨true,773754922⟩,⟨true,771194994⟩⟩, ⟨⟨false,73195660⟩,⟨false,73524099⟩⟩,
        ⟨⟨true,7237898⟩,⟨true,7195775⟩⟩, ⟨⟨false,725034⟩,⟨false,730470⟩⟩,
        ⟨⟨true,75129⟩,⟨true,74368⟩⟩, ⟨⟨false,7707⟩,⟨false,7875⟩⟩, ⟨⟨true,877⟩,⟨true,776⟩⟩,
        ⟨⟨false,48⟩,⟨false,146⟩⟩, ⟨⟨true,70⟩,⟨false,26⟩⟩], [
        ⟨⟨false,1624720056306⟩,⟨false,1625471185760⟩⟩,
        ⟨⟨true,105714452424⟩,⟨true,105568492148⟩⟩, ⟨⟨false,8616978071⟩,⟨false,8636999662⟩⟩,
        ⟨⟨true,777379741⟩,⟨true,774805725⟩⟩, ⟨⟨false,73559527⟩,⟨false,73889933⟩⟩,
        ⟨⟨true,7275508⟩,⟨true,7233119⟩⟩, ⟨⟨false,728917⟩,⟨false,734394⟩⟩,
        ⟨⟨true,75543⟩,⟨true,74776⟩⟩, ⟨⟨false,7749⟩,⟨false,7918⟩⟩, ⟨⟨true,885⟩,⟨true,779⟩⟩,
        ⟨⟨false,48⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,26⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,2060905817886⟩,⟨false,2061758655387⟩⟩, [
        ⟨⟨false,2056385912062⟩,⟨false,2057241484290⟩⟩,
        ⟨⟨true,93799482581⟩,⟨true,93625167040⟩⟩, ⟨⟨false,9007695863⟩,⟨false,9029306372⟩⟩,
        ⟨⟨true,755616030⟩,⟨true,752934335⟩⟩, ⟨⟨false,74023565⟩,⟨false,74360596⟩⟩,
        ⟨⟨true,7198377⟩,⟨true,7155626⟩⟩, ⟨⟨false,726962⟩,⟨false,732476⟩⟩,
        ⟨⟨true,75051⟩,⟨true,74241⟩⟩, ⟨⟨false,7694⟩,⟨false,7910⟩⟩, ⟨⟨true,893⟩,⟨true,744⟩⟩,
        ⟨⟨false,32⟩,⟨false,178⟩⟩, ⟨⟨true,86⟩,⟨false,58⟩⟩], [
        ⟨⟨false,2060905817886⟩,⟨false,2061758655387⟩⟩,
        ⟨⟨true,94177766584⟩,⟨true,94002955205⟩⟩, ⟨⟨false,9044835140⟩,⟨false,9066541874⟩⟩,
        ⟨⟨true,759221005⟩,⟨true,756525053⟩⟩, ⟨⟨false,74388411⟩,⟨false,74727419⟩⟩,
        ⟨⟨true,7235939⟩,⟨true,7192920⟩⟩, ⟨⟨false,730848⟩,⟨false,736404⟩⟩,
        ⟨⟨true,75465⟩,⟨true,74649⟩⟩, ⟨⟨false,7736⟩,⟨false,7953⟩⟩, ⟨⟨true,901⟩,⟨true,747⟩⟩,
        ⟨⟨false,32⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,58⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,2311882803853⟩,⟨false,2312906393959⟩⟩, [
        ⟨⟨false,2306425848458⟩,⟨false,2307452610051⟩⟩,
        ⟨⟨true,72601681425⟩,⟨true,72399694884⟩⟩, ⟨⟨false,10875680932⟩,⟨false,10900576191⟩⟩,
        ⟨⟨true,584994199⟩,⟨true,581922936⟩⟩, ⟨⟨false,90113191⟩,⟨false,90503034⟩⟩,
        ⟨⟨true,5638443⟩,⟨true,5588637⟩⟩, ⟨⟨false,881787⟩,⟨false,888255⟩⟩,
        ⟨⟨true,59394⟩,⟨true,58431⟩⟩, ⟨⟨false,9288⟩,⟨false,9559⟩⟩, ⟨⟨true,748⟩,⟨true,551⟩⟩,
        ⟨⟨false,28⟩,⟨false,223⟩⟩, ⟨⟨true,102⟩,⟨false,90⟩⟩], [
        ⟨⟨false,2311882803853⟩,⟨false,2312906393959⟩⟩,
        ⟨⟨true,72894361217⟩,⟨true,72691879212⟩⟩, ⟨⟨false,10920897991⟩,⟨false,10945888825⟩⟩,
        ⟨⟨true,587816130⟩,⟨true,584729298⟩⟩, ⟨⟨false,90555751⟩,⟨false,90947851⟩⟩,
        ⟨⟨true,5668135⟩,⟨true,5618024⟩⟩, ⟨⟨false,886484⟩,⟨false,892996⟩⟩,
        ⟨⟨true,59723⟩,⟨true,58752⟩⟩, ⟨⟨false,9339⟩,⟨false,9610⟩⟩, ⟨⟨true,755⟩,⟨true,553⟩⟩,
        ⟨⟨false,28⟩,⟨false,224⟩⟩, ⟨⟨true,102⟩,⟨false,90⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,96⟩,⟨false,96⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 (grid.drop 48) = accB48 := by
    decide +kernel

private theorem integralB :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R BandAcc.zero (grid.drop 0) = accB48 :=
    joinBand grid 0 stepB0 <|
    joinBand grid 16 stepB16 <|
    joinBand grid 32 stepB32 <|
    stepB48

theorem enclosed {θ : ℝ}
        (hz : (⟨⟨false,343597383680⟩,⟨false,377957122048⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 0 bands d0 d1 θ :=
    enclose (p := 0) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,343597383680⟩,⟨false,377957122048⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P0Z16B0
