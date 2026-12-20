import Discharge.CalEarly.P0Z9D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P0Z9B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P0Z9D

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

private def midA : Iv := ⟨⟨true,90194313216⟩,⟨true,77309411328⟩⟩
private def halfA : Iv := ⟨⟨false,3622483028627⟩,⟨false,3622484814635⟩⟩
private def midB : Iv := ⟨⟨false,7197514437376⟩,⟨false,7210559077107⟩⟩
private def halfB : Iv := ⟨⟨false,3665225721964⟩,⟨false,3665383673802⟩⟩
private def midDiff : Iv := ⟨⟨true,7287868488435⟩,⟨true,7287708750592⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3610381894549⟩,⟨true,3610295870310⟩⟩,
    ⟨⟨false,128620098089⟩,⟨false,128620100459⟩⟩, ⟨⟨true,5606909⟩,⟨true,4805911⟩⟩,
    ⟨⟨true,22856876⟩,⟨true,22856747⟩⟩, ⟨⟨false,5807⟩,⟨false,6778⟩⟩,
    ⟨⟨false,30108⟩,⟨false,30111⟩⟩, ⟨⟨true,9⟩,⟨true,6⟩⟩, ⟨⟨true,22⟩,⟨true,21⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3610291866197⟩,⟨false,3610386206523⟩⟩,
    ⟨⟨false,128641308183⟩,⟨false,128641667529⟩⟩, ⟨⟨false,432723320⟩,⟨false,433458962⟩⟩,
    ⟨⟨true,20280498⟩,⟨true,20272384⟩⟩, ⟨⟨true,481974⟩,⟨true,481279⟩⟩,
    ⟨⟨false,23890⟩,⟨false,23913⟩⟩, ⟨⟨false,527⟩,⟨false,531⟩⟩, ⟨⟨true,16⟩,⟨true,14⟩⟩,
    ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,481021464925⟩,⟨false,481586633457⟩⟩, [
        ⟨⟨false,479136887845⟩,⟨false,479703237532⟩⟩,
        ⟨⟨true,41729807602⟩,⟨true,41637898493⟩⟩, ⟨⟨false,3753726080⟩,⟨false,3765374840⟩⟩,
        ⟨⟨true,351308832⟩,⟨true,349771788⟩⟩, ⟨⟨false,33551978⟩,⟨false,33748779⟩⟩,
        ⟨⟨true,3324066⟩,⟨true,3299246⟩⟩, ⟨⟨false,331227⟩,⟨false,334351⟩⟩,
        ⟨⟨true,34234⟩,⟨true,33821⟩⟩, ⟨⟨false,3487⟩,⟨false,3572⟩⟩, ⟨⟨true,396⟩,⟨true,345⟩⟩,
        ⟨⟨false,18⟩,⟨false,68⟩⟩, ⟨⟨true,33⟩,⟨false,15⟩⟩], [
        ⟨⟨false,481021464925⟩,⟨false,481586633457⟩⟩,
        ⟨⟨true,41905479314⟩,⟨true,41813595799⟩⟩, ⟨⟨false,3770573362⟩,⟨false,3782261196⟩⟩,
        ⟨⟨true,352972222⟩,⟨true,351428566⟩⟩, ⟨⟨false,33718336⟩,⟨false,33916089⟩⟩,
        ⟨⟨true,3341186⟩,⟨true,3316245⟩⟩, ⟨⟨false,332988⟩,⟨false,336127⟩⟩,
        ⟨⟨true,34422⟩,⟨true,34005⟩⟩, ⟨⟨false,3509⟩,⟨false,3591⟩⟩, ⟨⟨true,397⟩,⟨true,347⟩⟩,
        ⟨⟨false,18⟩,⟨false,68⟩⟩, ⟨⟨true,33⟩,⟨false,15⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1019547857943⟩,⟨false,1020337326896⟩⟩, [
        ⟨⟨false,1017359782240⟩,⟨false,1018152038559⟩⟩,
        ⟨⟨true,57366557177⟩,⟨true,57222274203⟩⟩, ⟨⟨false,4356854552⟩,⟨false,4372412857⟩⟩,
        ⟨⟨true,377880244⟩,⟨true,376078591⟩⟩, ⟨⟨false,34776408⟩,⟨false,34990928⟩⟩,
        ⟨⟨true,3384622⟩,⟨true,3358591⟩⟩, ⟨⟨false,334169⟩,⟨false,337408⟩⟩,
        ⟨⟨true,34414⟩,⟨true,33952⟩⟩, ⟨⟨false,3477⟩,⟨false,3610⟩⟩, ⟨⟨true,428⟩,⟨true,329⟩⟩,
        ⟨⟨false,2⟩,⟨false,100⟩⟩, ⟨⟨true,65⟩,⟨false,31⟩⟩], [
        ⟨⟨false,1019547857943⟩,⟨false,1020337326896⟩⟩,
        ⟨⟨true,57555421830⟩,⟨true,57411232545⟩⟩, ⟨⟨false,4374316927⟩,⟨false,4389918154⟩⟩,
        ⟨⟨true,379573788⟩,⟨true,377765202⟩⟩, ⟨⟨false,34944255⟩,⟨false,35159749⟩⟩,
        ⟨⟨true,3401818⟩,⟨true,3375666⟩⟩, ⟨⟨false,335935⟩,⟨false,339188⟩⟩,
        ⟨⟨true,34603⟩,⟨true,34137⟩⟩, ⟨⟨false,3499⟩,⟨false,3629⟩⟩, ⟨⟨true,429⟩,⟨true,331⟩⟩,
        ⟨⟨false,2⟩,⟨false,100⟩⟩, ⟨⟨true,65⟩,⟨false,31⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,1560759351251⟩,⟨false,1561774755654⟩⟩, [
        ⟨⟨false,1558266610422⟩,⟨false,1559286420686⟩⟩,
        ⟨⟨true,41716116370⟩,⟨true,41519390445⟩⟩, ⟨⟨false,4962289180⟩,⟨false,4981784805⟩⟩,
        ⟨⟨true,351492534⟩,⟨true,349424663⟩⟩, ⟨⟨false,36003474⟩,⟨false,36235802⟩⟩,
        ⟨⟨true,3325212⟩,⟨true,3297963⟩⟩, ⟨⟨false,337112⟩,⟨false,340467⟩⟩,
        ⟨⟨true,34283⟩,⟨true,33772⟩⟩, ⟨⟨false,3467⟩,⟨false,3648⟩⟩, ⟨⟨true,444⟩,⟨true,297⟩⟩,
        ⟨⟨true,14⟩,⟨false,132⟩⟩, ⟨⟨true,81⟩,⟨false,63⟩⟩], [
        ⟨⟨false,1560759351251⟩,⟨false,1561774755654⟩⟩,
        ⟨⟨true,41891678831⟩,⟨true,41695115273⟩⟩, ⟨⟨false,4980367961⟩,⟨false,4999910403⟩⟩,
        ⟨⟨true,353156211⟩,⟨true,351081085⟩⟩, ⟨⟨false,36172807⟩,⟨false,36406137⟩⟩,
        ⟨⟨true,3342331⟩,⟨true,3314958⟩⟩, ⟨⟨false,338882⟩,⟨false,342251⟩⟩,
        ⟨⟨true,34471⟩,⟨true,33957⟩⟩, ⟨⟨false,3489⟩,⟨false,3667⟩⟩, ⟨⟨true,445⟩,⟨true,299⟩⟩,
        ⟨⟨true,14⟩,⟨false,132⟩⟩, ⟨⟨true,81⟩,⟨false,63⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2049012212099⟩,⟨false,2050602088554⟩⟩, [
        ⟨⟨false,2044607894488⟩,⟨false,2046203388117⟩⟩,
        ⟨⟨false,532807418⟩,⟨false,822694716⟩⟩, ⟨⟨false,8769772050⟩,⟨false,8801112704⟩⟩,
        ⟨⟨false,3161667⟩,⟨false,6792210⟩⟩, ⟨⟨false,70010679⟩,⟨false,70442991⟩⟩,
        ⟨⟨false,17379⟩,⟨false,69835⟩⟩, ⟨⟨false,672531⟩,⟨false,679062⟩⟩,
        ⟨⟨true,54⟩,⟨false,882⟩⟩, ⟨⟨false,6995⟩,⟨false,7262⟩⟩, ⟨⟨true,95⟩,⟨false,103⟩⟩,
        ⟨⟨false,5⟩,⟨false,200⟩⟩, ⟨⟨true,96⟩,⟨false,96⟩⟩], [
        ⟨⟨false,2049012212099⟩,⟨false,2050602088554⟩⟩,
        ⟨⟨false,535396424⟩,⟨false,825093558⟩⟩, ⟨⟨false,8804925878⟩,⟨false,8836354768⟩⟩,
        ⟨⟨false,3176534⟩,⟨false,6821056⟩⟩, ⟨⟨false,70348480⟩,⟨false,70782754⟩⟩,
        ⟨⟨false,17463⟩,⟨false,70170⟩⟩, ⟨⟨false,676083⟩,⟨false,682643⟩⟩,
        ⟨⟨true,56⟩,⟨false,887⟩⟩, ⟨⟨false,7037⟩,⟨false,7301⟩⟩, ⟨⟨true,94⟩,⟨false,103⟩⟩,
        ⟨⟨false,5⟩,⟨false,200⟩⟩, ⟨⟨true,96⟩,⟨false,96⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
    ⟨true, ⟨⟨false,932152126118⟩,⟨false,933314483688⟩⟩, [
        ⟨⟨false,928340962561⟩,⟨false,929507248994⟩⟩,
        ⟨⟨true,82695336098⟩,⟨true,82500955487⟩⟩, ⟨⟨false,7586861799⟩,⟨false,7614786923⟩⟩,
        ⟨⟨true,722900041⟩,⟨true,719173759⟩⟩, ⟨⟨false,69974328⟩,⟨false,70453813⟩⟩,
        ⟨⟨true,7020343⟩,⟨true,6959773⟩⟩, ⟨⟨false,705008⟩,⟨false,712599⟩⟩,
        ⟨⟨true,73462⟩,⟨true,72494⟩⟩, ⟨⟨false,7533⟩,⟨false,7686⟩⟩, ⟨⟨true,829⟩,⟨true,774⟩⟩,
        ⟨⟨false,62⟩,⟨false,111⟩⟩, ⟨⟨true,38⟩,⟨false,12⟩⟩], [
        ⟨⟨false,932152126118⟩,⟨false,933314483688⟩⟩,
        ⟨⟨true,83056987833⟩,⟨true,82862089721⟩⟩, ⟨⟨false,7622002724⟩,⟨false,7650037389⟩⟩,
        ⟨⟨true,726412843⟩,⟨true,722669265⟩⟩, ⟨⟨false,70328450⟩,⟨false,70810399⟩⟩,
        ⟨⟨true,7057096⟩,⟨true,6996198⟩⟩, ⟨⟨false,708799⟩,⟨false,716439⟩⟩,
        ⟨⟨true,73869⟩,⟨true,72890⟩⟩, ⟨⟨false,7579⟩,⟨false,7729⟩⟩, ⟨⟨true,832⟩,⟨true,778⟩⟩,
        ⟨⟨false,63⟩,⟨false,112⟩⟩, ⟨⟨true,38⟩,⟨false,12⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,1607467235740⟩,⟨false,1608928319136⟩⟩, [
        ⟨⟨false,1603228888448⟩,⟨false,1604694760318⟩⟩,
        ⟨⟨true,103915790619⟩,⟨true,103641329941⟩⟩, ⟨⟨false,8436752317⟩,⟨false,8471008641⟩⟩,
        ⟨⟨true,761289740⟩,⟨true,757128298⟩⟩, ⟨⟨false,71770083⟩,⟨false,72278886⟩⟩,
        ⟨⟨true,7110445⟩,⟨true,7047890⟩⟩, ⟨⟨false,709425⟩,⟨false,717186⟩⟩,
        ⟨⟨true,73723⟩,⟨true,72703⟩⟩, ⟨⟨false,7526⟩,⟨false,7727⟩⟩, ⟨⟨true,861⟩,⟨true,758⟩⟩,
        ⟨⟨false,46⟩,⟨false,143⟩⟩, ⟨⟨true,70⟩,⟨false,28⟩⟩], [
        ⟨⟨false,1607467235740⟩,⟨false,1608928319136⟩⟩,
        ⟨⟨true,104296569082⟩,⟨true,104021531649⟩⟩, ⟨⟨false,8472795430⟩,⟨false,8507168447⟩⟩,
        ⟨⟨true,764847424⟩,⟨true,760668087⟩⟩, ⟨⟨false,72126436⟩,⟨false,72637744⟩⟩,
        ⟨⟨true,7147314⟩,⟨true,7084430⟩⟩, ⟨⟨false,713223⟩,⟨false,721032⟩⟩,
        ⟨⟨true,74130⟩,⟨true,73100⟩⟩, ⟨⟨false,7572⟩,⟨false,7770⟩⟩, ⟨⟨true,864⟩,⟨true,762⟩⟩,
        ⟨⟨false,47⟩,⟨false,144⟩⟩, ⟨⟨true,70⟩,⟨false,28⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,2045529078771⟩,⟨false,2047172880767⟩⟩, [
        ⟨⟨false,2041073916206⟩,⟨false,2042723137220⟩⟩,
        ⟨⟨true,92300200885⟩,⟨true,91973943962⟩⟩, ⟨⟨false,8868099692⟩,⟨false,8905240478⟩⟩,
        ⟨⟨true,742963689⟩,⟨true,738614207⟩⟩, ⟨⟨false,72607373⟩,⟨false,73128502⟩⟩,
        ⟨⟨true,7070439⟩,⟨true,7007042⟩⟩, ⟨⟨false,711379⟩,⟨false,719231⟩⟩,
        ⟨⟨true,73643⟩,⟨true,72575⟩⟩, ⟨⟨false,7513⟩,⟨false,7762⟩⟩, ⟨⟨true,877⟩,⟨true,726⟩⟩,
        ⟨⟨false,30⟩,⟨false,175⟩⟩, ⟨⟨true,86⟩,⟨false,60⟩⟩], [
        ⟨⟨false,2045529078771⟩,⟨false,2047172880767⟩⟩,
        ⟨⟨true,92671742980⟩,⟨true,92344951962⟩⟩, ⟨⟨false,8904563671⟩,⟨false,8941823364⟩⟩,
        ⟨⟨true,746501246⟩,⟨true,742133674⟩⟩, ⟨⟨false,72964716⟩,⟨false,73488365⟩⟩,
        ⟨⟨true,7107257⟩,⟨true,7043532⟩⟩, ⟨⟨false,715179⟩,⟨false,723081⟩⟩,
        ⟨⟨true,74050⟩,⟨true,72971⟩⟩, ⟨⟨false,7559⟩,⟨false,7805⟩⟩, ⟨⟨true,880⟩,⟨true,730⟩⟩,
        ⟨⟨false,31⟩,⟨false,176⟩⟩, ⟨⟨true,86⟩,⟨false,60⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,2299948479970⟩,⟨false,2301915268931⟩⟩, [
        ⟨⟨false,2294540738567⟩,⟨false,2296513752383⟩⟩,
        ⟨⟨true,70791861540⟩,⟨true,70412732547⟩⟩, ⟨⟨false,10765095773⟩,⟨false,10808733446⟩⟩,
        ⟨⟨true,569556248⟩,⟨true,564436779⟩⟩, ⟨⟨false,88971155⟩,⟨false,89588854⟩⟩,
        ⟨⟨true,5482936⟩,⟨true,5407501⟩⟩, ⟨⟨false,869030⟩,⟨false,878400⟩⟩,
        ⟨⟨true,57690⟩,⟨true,56408⟩⟩, ⟨⟨false,9137⟩,⟨false,9448⟩⟩, ⟨⟨true,730⟩,⟨true,530⟩⟩,
        ⟨⟨false,27⟩,⟨false,220⟩⟩, ⟨⟨true,102⟩,⟨false,92⟩⟩], [
        ⟨⟨false,2299948479970⟩,⟨false,2301915268931⟩⟩,
        ⟨⟨true,71076314831⟩,⟨true,70696638238⟩⟩, ⟨⟨false,10809783169⟩,⟨false,10853544607⟩⟩,
        ⟨⟨true,572296169⟩,⟨true,567156342⟩⟩, ⟨⟨false,89407701⟩,⟨false,90028337⟩⟩,
        ⟨⟨true,5511727⟩,⟨true,5435913⟩⟩, ⟨⟨false,873656⟩,⟨false,883082⟩⟩,
        ⟨⟨true,58010⟩,⟨true,56716⟩⟩, ⟨⟨false,9192⟩,⟨false,9501⟩⟩, ⟨⟨true,733⟩,⟨true,532⟩⟩,
        ⟨⟨false,28⟩,⟨false,222⟩⟩, ⟨⟨true,102⟩,⟨false,92⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
        (hz : (⟨⟨true,481036337152⟩,⟨true,412316860416⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 0 bands d0 d1 θ :=
    enclose (p := 0) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,481036337152⟩,⟨true,412316860416⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P0Z9B1
