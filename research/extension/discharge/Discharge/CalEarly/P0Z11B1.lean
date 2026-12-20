import Discharge.CalEarly.P0Z11D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P0Z11B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P0Z11D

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

private def midA : Iv := ⟨⟨true,38654705664⟩,⟨true,25769803776⟩⟩
private def halfA : Iv := ⟨⟨false,3622478632308⟩,⟨false,3622479319236⟩⟩
private def midB : Iv := ⟨⟨false,7249669726758⟩,⟨false,7262712150348⟩⟩
private def halfB : Iv := ⟨⟨false,3665845800112⟩,⟨false,3666002634889⟩⟩
private def midDiff : Iv := ⟨⟨true,7288481954124⟩,⟨true,7288324432422⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3610729669961⟩,⟨true,3610642416382⟩⟩,
    ⟨⟨false,128620105370⟩,⟨false,128620106285⟩⟩, ⟨⟨true,2402970⟩,⟨true,1601977⟩⟩,
    ⟨⟨true,22857181⟩,⟨true,22857130⟩⟩, ⟨⟨false,1935⟩,⟨false,2905⟩⟩,
    ⟨⟨false,30109⟩,⟨false,30112⟩⟩, ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,22⟩,⟨true,21⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3610640874734⟩,⟨false,3610731519613⟩⟩,
    ⟨⟨false,128642647731⟩,⟨false,128642997885⟩⟩, ⟨⟨false,435664667⟩,⟨false,436399519⟩⟩,
    ⟨⟨true,20248321⟩,⟨true,20240233⟩⟩, ⟨⟨true,484718⟩,⟨true,484027⟩⟩,
    ⟨⟨false,23818⟩,⟨false,23840⟩⟩, ⟨⟨false,529⟩,⟨false,533⟩⟩, ⟨⟨true,16⟩,⟨true,14⟩⟩,
    ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,483234782989⟩,⟨false,483802763470⟩⟩, [
        ⟨⟨false,481340884913⟩,⟨false,481910102285⟩⟩,
        ⟨⟨true,41929280942⟩,⟨true,41836435441⟩⟩, ⟨⟨false,3772190157⟩,⟨false,3783996006⟩⟩,
        ⟨⟨true,353096772⟩,⟨true,351538364⟩⟩, ⟨⟨false,33725154⟩,⟨false,33924656⟩⟩,
        ⟨⟨true,3341726⟩,⟨true,3316571⟩⟩, ⟨⟨false,332989⟩,⟨false,336153⟩⟩,
        ⟨⟨true,34424⟩,⟨true,34003⟩⟩, ⟨⟨false,3510⟩,⟨false,3589⟩⟩, ⟨⟨true,397⟩,⟨true,347⟩⟩,
        ⟨⟨false,18⟩,⟨false,68⟩⟩, ⟨⟨true,33⟩,⟨false,15⟩⟩], [
        ⟨⟨false,483234782989⟩,⟨false,483802763470⟩⟩,
        ⟨⟨true,42105842107⟩,⟨true,42013024913⟩⟩, ⟨⟨false,3789124217⟩,⟨false,3800970557⟩⟩,
        ⟨⟨true,354768961⟩,⟨true,353203880⟩⟩, ⟨⟨false,33892408⟩,⟨false,34092860⟩⟩,
        ⟨⟨true,3358938⟩,⟨true,3333664⟩⟩, ⟨⟨false,334759⟩,⟨false,337943⟩⟩,
        ⟨⟨true,34610⟩,⟨true,34188⟩⟩, ⟨⟨false,3527⟩,⟨false,3611⟩⟩, ⟨⟨true,401⟩,⟨true,349⟩⟩,
        ⟨⟨false,19⟩,⟨false,68⟩⟩, ⟨⟨true,33⟩,⟨false,15⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1022585488441⟩,⟨false,1023378268224⟩⟩, [
        ⟨⟨false,1020387339034⟩,⟨false,1021182983979⟩⟩,
        ⟨⟨true,57599909770⟩,⟨true,57454060395⟩⟩, ⟨⟨false,4376778174⟩,⟨false,4392539449⟩⟩,
        ⟨⟨true,379739480⟩,⟨true,377913645⟩⟩, ⟨⟨false,34952930⟩,⟨false,35170326⟩⟩,
        ⟨⟨true,3402460⟩,⟨true,3376084⟩⟩, ⟨⟨false,335940⟩,⟨false,339220⟩⟩,
        ⟨⟨true,34606⟩,⟨true,34135⟩⟩, ⟨⟨false,3500⟩,⟨false,3627⟩⟩, ⟨⟨true,429⟩,⟨true,331⟩⟩,
        ⟨⟨false,2⟩,⟨false,100⟩⟩, ⟨⟨true,65⟩,⟨false,31⟩⟩], [
        ⟨⟨false,1022585488441⟩,⟨false,1023378268224⟩⟩,
        ⟨⟨true,57789698548⟩,⟨true,57643946158⟩⟩, ⟨⟨false,4394329032⟩,⟨false,4410134667⟩⟩,
        ⟨⟨true,381441911⟩,⟨true,379609081⟩⟩, ⟨⟨false,35121678⟩,⟨false,35340045⟩⟩,
        ⟨⟨true,3419751⟩,⟨true,3393253⟩⟩, ⟨⟨false,337713⟩,⟨false,341014⟩⟩,
        ⟨⟨true,34792⟩,⟨true,34320⟩⟩, ⟨⟨false,3517⟩,⟨false,3649⟩⟩, ⟨⟨true,433⟩,⟨true,333⟩⟩,
        ⟨⟨false,3⟩,⟨false,100⟩⟩, ⟨⟨true,65⟩,⟨false,31⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,1562968921509⟩,⟨false,1563987129649⟩⟩, [
        ⟨⟨false,1560466843639⟩,⟨false,1561489548314⟩⟩,
        ⟨⟨true,41983427975⟩,⟨true,41784558197⟩⟩, ⟨⟨false,4980715496⟩,⟨false,5000438065⟩⟩,
        ⟨⟨true,353422329⟩,⟨true,351329031⟩⟩, ⟨⟨false,36176532⟩,⟨false,36411802⟩⟩,
        ⟨⟨true,3343224⟩,⟨true,3315629⟩⟩, ⟨⟨false,338874⟩,⟨false,342270⟩⟩,
        ⟨⟨true,34475⟩,⟨true,33955⟩⟩, ⟨⟨false,3490⟩,⟨false,3665⟩⟩, ⟨⟨true,445⟩,⟨true,299⟩⟩,
        ⟨⟨true,14⟩,⟨false,132⟩⟩, ⟨⟨true,81⟩,⟨false,63⟩⟩], [
        ⟨⟨false,1562968921509⟩,⟨false,1563987129649⟩⟩,
        ⟨⟨true,42159949498⟩,⟨true,41961245496⟩⟩, ⟨⟨false,4998881060⟩,⟨false,5018651853⟩⟩,
        ⟨⟨true,355094978⟩,⟨true,352994367⟩⟩, ⟨⟨false,36346760⟩,⟨false,36583031⟩⟩,
        ⟨⟨true,3360439⟩,⟨true,3332720⟩⟩, ⟨⟨false,340651⟩,⟨false,344068⟩⟩,
        ⟨⟨true,34661⟩,⟨true,34140⟩⟩, ⟨⟨false,3507⟩,⟨false,3687⟩⟩, ⟨⟨true,449⟩,⟨true,301⟩⟩,
        ⟨⟨true,13⟩,⟨false,132⟩⟩, ⟨⟨true,81⟩,⟨false,63⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2048984983079⟩,⟨false,2050574750550⟩⟩, [
        ⟨⟨false,2044580690813⟩,⟨false,2046176204354⟩⟩,
        ⟨⟨false,64417853⟩,⟨false,356590020⟩⟩, ⟨⟨false,8769465113⟩,⟨false,8801061446⟩⟩,
        ⟨⟨true,563246⟩,⟨false,3096647⟩⟩, ⟨⟨false,70007526⟩,⟨false,70443221⟩⟩,
        ⟨⟨true,18284⟩,⟨false,34561⟩⟩, ⟨⟨false,672497⟩,⟨false,679069⟩⟩,
        ⟨⟨true,430⟩,⟨false,511⟩⟩, ⟨⟨false,6997⟩,⟨false,7259⟩⟩, ⟨⟨true,98⟩,⟨false,98⟩⟩,
        ⟨⟨false,4⟩,⟨false,200⟩⟩, ⟨⟨true,96⟩,⟨false,96⟩⟩], [
        ⟨⟨false,2048984983079⟩,⟨false,2050574750550⟩⟩,
        ⟨⟨false,65149766⟩,⟨false,357126842⟩⟩, ⟨⟨false,8804617650⟩,⟨false,8836303335⟩⟩,
        ⟨⟨true,566180⟩,⟨false,3107728⟩⟩, ⟨⟨false,70345322⟩,⟨false,70782978⟩⟩,
        ⟨⟨true,18391⟩,⟨false,34712⟩⟩, ⟨⟨false,676046⟩,⟨false,682657⟩⟩,
        ⟨⟨true,432⟩,⟨false,515⟩⟩, ⟨⟨false,7037⟩,⟨false,7302⟩⟩, ⟨⟨true,100⟩,⟨false,99⟩⟩,
        ⟨⟨false,6⟩,⟨false,200⟩⟩, ⟨⟨true,96⟩,⟨false,96⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,96⟩,⟨false,96⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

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
    ⟨true, ⟨⟨false,936714977929⟩,⟨false,937882721354⟩⟩, [
        ⟨⟨false,932884076160⟩,⟨false,934055499195⟩⟩,
        ⟨⟨true,83112501503⟩,⟨true,82920150016⟩⟩, ⟨⟨false,7626688148⟩,⟨false,7654219602⟩⟩,
        ⟨⟨true,726725789⟩,⟨true,723054188⟩⟩, ⟨⟨false,70360584⟩,⟨false,70833248⟩⟩,
        ⟨⟨true,7058668⟩,⟨true,6998917⟩⟩, ⟨⟨false,709033⟩,⟨false,716533⟩⟩,
        ⟨⟨true,73869⟩,⟨true,72913⟩⟩, ⟨⟨false,7579⟩,⟨false,7727⟩⟩, ⟨⟨true,832⟩,⟨true,778⟩⟩,
        ⟨⟨false,63⟩,⟨false,112⟩⟩, ⟨⟨true,38⟩,⟨false,12⟩⟩], [
        ⟨⟨false,936714977929⟩,⟨false,937882721354⟩⟩,
        ⟨⟨true,83476093180⟩,⟨true,83283207168⟩⟩, ⟨⟨false,7662020619⟩,⟨false,7689662370⟩⟩,
        ⟨⟨true,730258013⟩,⟨true,726569116⟩⟩, ⟨⟨false,70716709⟩,⟨false,71191817⟩⟩,
        ⟨⟨true,7095632⟩,⟨true,7035549⟩⟩, ⟨⟨false,712848⟩,⟨false,720392⟩⟩,
        ⟨⟨true,74279⟩,⟨true,73310⟩⟩, ⟨⟨false,7622⟩,⟨false,7770⟩⟩, ⟨⟨true,837⟩,⟨true,783⟩⟩,
        ⟨⟨false,63⟩,⟨false,113⟩⟩, ⟨⟨true,38⟩,⟨false,11⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,1613188148102⟩,⟨false,1614655745066⟩⟩, [
        ⟨⟨false,1608929046053⟩,⟨false,1610401044179⟩⟩,
        ⟨⟨true,104379982179⟩,⟨true,104109581245⟩⟩, ⟨⟨false,8478809961⟩,⟨false,8512549653⟩⟩,
        ⟨⟨true,765215629⟩,⟨true,761116065⟩⟩, ⟨⟨false,72161692⟩,⟨false,72663256⟩⟩,
        ⟨⟨true,7149018⟩,⟨true,7087309⟩⟩, ⟨⟨false,713465⟩,⟨false,721132⟩⟩,
        ⟨⟨true,74130⟩,⟨true,73124⟩⟩, ⟨⟨false,7572⟩,⟨false,7768⟩⟩, ⟨⟨true,864⟩,⟨true,762⟩⟩,
        ⟨⟨false,47⟩,⟨false,144⟩⟩, ⟨⟨true,70⟩,⟨false,28⟩⟩], [
        ⟨⟨false,1613188148102⟩,⟨false,1614655745066⟩⟩,
        ⟨⟨true,104762753436⟩,⟨true,104491756838⟩⟩, ⟨⟨false,8515047165⟩,⟨false,8548904358⟩⟩,
        ⟨⟨true,768792866⟩,⟨true,764675408⟩⟩, ⟨⟨false,72520053⟩,⟨false,73024105⟩⟩,
        ⟨⟨true,7186100⟩,⟨true,7124054⟩⟩, ⟨⟨false,717285⟩,⟨false,724996⟩⟩,
        ⟨⟨true,74540⟩,⟨true,73521⟩⟩, ⟨⟨false,7615⟩,⟨false,7811⟩⟩, ⟨⟨true,869⟩,⟨true,767⟩⟩,
        ⟨⟨false,47⟩,⟨false,145⟩⟩, ⟨⟨true,70⟩,⟨false,27⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,2050596619859⟩,⟨false,2052247021211⟩⟩, [
        ⟨⟨false,2046121249518⟩,⟨false,2047776643310⟩⟩,
        ⟨⟨true,92788456668⟩,⟨true,92467770132⟩⟩, ⟨⟨false,8909146070⟩,⟨false,8945684465⟩⟩,
        ⟨⟨true,746935378⟩,⟨true,742652674⟩⟩, ⟨⟨false,72996807⟩,⟨false,73510416⟩⟩,
        ⟨⟨true,7109118⟩,⟨true,7046585⟩⟩, ⟨⟨false,715415⟩,⟨false,723172⟩⟩,
        ⟨⟨true,74051⟩,⟨true,72996⟩⟩, ⟨⟨false,7559⟩,⟨false,7803⟩⟩, ⟨⟨true,880⟩,⟨true,730⟩⟩,
        ⟨⟨false,31⟩,⟨false,176⟩⟩, ⟨⟨true,86⟩,⟨false,60⟩⟩], [
        ⟨⟨false,2050596619859⟩,⟨false,2052247021211⟩⟩,
        ⟨⟨true,93162016129⟩,⟨true,92840775721⟩⟩, ⟨⟨false,8945802993⟩,⟨false,8982461081⟩⟩,
        ⟨⟨true,750492541⟩,⟨true,746191754⟩⟩, ⟨⟨false,73356158⟩,⟨false,73872272⟩⟩,
        ⟨⟨true,7146149⟩,⟨true,7083280⟩⟩, ⟨⟨false,719237⟩,⟨false,727037⟩⟩,
        ⟨⟨true,74460⟩,⟨true,73393⟩⟩, ⟨⟨false,7602⟩,⟨false,7846⟩⟩, ⟨⟨true,885⟩,⟨true,735⟩⟩,
        ⟨⟨false,31⟩,⟨false,177⟩⟩, ⟨⟨true,86⟩,⟨false,59⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,2303813989300⟩,⟨false,2305786108435⟩⟩, [
        ⟨⟨false,2298390879363⟩,⟨false,2300368722743⟩⟩,
        ⟨⟨true,71384831811⟩,⟨true,71012382740⟩⟩, ⟨⟨false,10796646472⟩,⟨false,10839507528⟩⟩,
        ⟨⟨true,574416609⟩,⟨true,569387200⟩⟩, ⟨⟨false,89275096⟩,⟨false,89882383⟩⟩,
        ⟨⟨true,5530033⟩,⟨true,5455810⟩⟩, ⟨⟨false,872222⟩,⟨false,881453⟩⟩,
        ⟨⟨true,58183⟩,⟨true,56920⟩⟩, ⟨⟨false,9173⟩,⟨false,9479⟩⟩, ⟨⟨true,734⟩,⟨true,534⟩⟩,
        ⟨⟨false,28⟩,⟨false,221⟩⟩, ⟨⟨true,102⟩,⟨false,92⟩⟩], [
        ⟨⟨false,2303813989300⟩,⟨false,2305786108435⟩⟩,
        ⟨⟨true,71671755326⟩,⟨true,71298735604⟩⟩, ⟨⟨false,10841483237⟩,⟨false,10884468839⟩⟩,
        ⟨⟨true,577180425⟩,⟨true,572130702⟩⟩, ⟨⟨false,89713220⟩,⟨false,90323423⟩⟩,
        ⟨⟨true,5559084⟩,⟨true,5484469⟩⟩, ⟨⟨false,876862⟩,⟨false,886146⟩⟩,
        ⟨⟨true,58507⟩,⟨true,57231⟩⟩, ⟨⟨false,9227⟩,⟨false,9531⟩⟩, ⟨⟨true,738⟩,⟨true,538⟩⟩,
        ⟨⟨false,28⟩,⟨false,222⟩⟩, ⟨⟨true,102⟩,⟨false,91⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
        (hz : (⟨⟨true,206158430208⟩,⟨true,137438953472⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 0 bands d0 d1 θ :=
    enclose (p := 0) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,206158430208⟩,⟨true,137438953472⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P0Z11B1
