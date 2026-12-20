import Discharge.CalEarly.P0Z26D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P0Z26B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P0Z26D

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

private def midA : Iv := ⟨⟨false,167503724544⟩,⟨false,170724950016⟩⟩
private def halfA : Iv := ⟨⟨false,3622501300799⟩,⟨false,3622502202391⟩⟩
private def midB : Iv := ⟨⟨false,7458372044658⟩,⟨false,7461634122299⟩⟩
private def halfB : Iv := ⟨⟨false,3668367019315⟩,⟨false,3668406969894⟩⟩
private def midDiff : Iv := ⟨⟨true,7290909172283⟩,⟨true,7290868320114⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3612100937240⟩,⟨true,3612077868293⟩⟩,
    ⟨⟨false,128620075070⟩,⟨false,128620076269⟩⟩, ⟨⟨false,10412655⟩,⟨false,10612912⟩⟩,
    ⟨⟨true,22855604⟩,⟨true,22855538⟩⟩, ⟨⟨true,12827⟩,⟨true,12582⟩⟩,
    ⟨⟨false,30105⟩,⟨false,30108⟩⟩, ⟨⟨false,14⟩,⟨false,16⟩⟩, ⟨⟨true,22⟩,⟨true,21⟩⟩,
    ⟨⟨true,1⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3612077890075⟩,⟨false,3612100934802⟩⟩,
    ⟨⟨false,128648342453⟩,⟨false,128648436148⟩⟩, ⟨⟨false,447397891⟩,⟨false,447582133⟩⟩,
    ⟨⟨true,20118733⟩,⟨true,20116689⟩⟩, ⟨⟨true,495075⟩,⟨true,494897⟩⟩,
    ⟨⟨false,23539⟩,⟨false,23549⟩⟩, ⟨⟨false,539⟩,⟨false,543⟩⟩, ⟨⟨true,15⟩,⟨true,13⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,492192784629⟩,⟨false,492347961259⟩⟩, [
        ⟨⟨false,490264713905⟩,⟨false,490420444869⟩⟩,
        ⟨⟨true,42657703470⟩,⟨true,42630362510⟩⟩, ⟨⟨false,3845222577⟩,⟨false,3848703632⟩⟩,
        ⟨⟨true,359029321⟩,⟨true,358458083⟩⟩, ⟨⟨false,34397418⟩,⟨false,34483086⟩⟩,
        ⟨⟨true,3395423⟩,⟨true,3383264⟩⟩, ⟨⟨false,339719⟩,⟨false,341408⟩⟩,
        ⟨⟨true,34944⟩,⟨true,34692⟩⟩, ⟨⟨false,3578⟩,⟨false,3642⟩⟩, ⟨⟨true,405⟩,⟨true,354⟩⟩,
        ⟨⟨false,20⟩,⟨false,68⟩⟩, ⟨⟨true,33⟩,⟨false,15⟩⟩], [
        ⟨⟨false,492192784629⟩,⟨false,492347961259⟩⟩,
        ⟨⟨true,42837455093⟩,⟨true,42810203336⟩⟩, ⟨⟨false,3862472809⟩,⟨false,3865978939⟩⟩,
        ⟨⟨true,360730416⟩,⟨true,360155055⟩⟩, ⟨⟨false,34567848⟩,⟨false,34654125⟩⟩,
        ⟨⟨true,3412924⟩,⟨true,3400679⟩⟩, ⟨⟨false,341524⟩,⟨false,343222⟩⟩,
        ⟨⟨true,35135⟩,⟨true,34880⟩⟩, ⟨⟨false,3598⟩,⟨false,3664⟩⟩, ⟨⟨true,405⟩,⟨true,357⟩⟩,
        ⟨⟨false,20⟩,⟨false,68⟩⟩, ⟨⟨true,33⟩,⟨false,15⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1034857448419⟩,⟨false,1035083375565⟩⟩, [
        ⟨⟨false,1032623425821⟩,⟨false,1032850758147⟩⟩,
        ⟨⟨true,58412861674⟩,⟨true,58370406543⟩⟩, ⟨⟨false,4455026335⟩,⟨false,4460383220⟩⟩,
        ⟨⟨true,385791822⟩,⟨true,385070889⟩⟩, ⟨⟨false,35636455⟩,⟨false,35733289⟩⟩,
        ⟨⟨true,3456319⟩,⟨true,3443326⟩⟩, ⟨⟨false,342696⟩,⟨false,344479⟩⟩,
        ⟨⟨true,35126⟩,⟨true,34824⟩⟩, ⟨⟨false,3568⟩,⟨false,3680⟩⟩, ⟨⟨true,437⟩,⟨true,338⟩⟩,
        ⟨⟨false,4⟩,⟨false,100⟩⟩, ⟨⟨true,65⟩,⟨false,31⟩⟩], [
        ⟨⟨false,1034857448419⟩,⟨false,1035083375565⟩⟩,
        ⟨⟨true,58605936065⟩,⟨true,58563627371⟩⟩, ⟨⟨false,4472897442⟩,⟨false,4478283024⟩⟩,
        ⟨⟨true,387523312⟩,⟨true,386797981⟩⟩, ⟨⟨false,35808389⟩,⟨false,35905849⟩⟩,
        ⟨⟨true,3473899⟩,⟨true,3460816⟩⟩, ⟨⟨false,344505⟩,⟨false,346298⟩⟩,
        ⟨⟨true,35318⟩,⟨true,35012⟩⟩, ⟨⟨false,3588⟩,⟨false,3702⟩⟩, ⟨⟨true,437⟩,⟨true,341⟩⟩,
        ⟨⟨false,4⟩,⟨false,100⟩⟩, ⟨⟨true,65⟩,⟨false,31⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,1572099177098⟩,⟨false,1572394629754⟩⟩, [
        ⟨⟨false,1569563698553⟩,⟨false,1569861387788⟩⟩,
        ⟨⟨true,42880251082⟩,⟨true,42822462260⟩⟩, ⟨⟨false,5055883452⟩,⟨false,5063074629⟩⟩,
        ⟨⟨true,359591451⟩,⟨true,358723934⟩⟩, ⟨⟨false,36855692⟩,⟨false,36963465⟩⟩,
        ⟨⟨true,3397236⟩,⟨true,3383423⟩⟩, ⟨⟨false,345626⟩,⟨false,347501⟩⟩,
        ⟨⟨true,34995⟩,⟨true,34645⟩⟩, ⟨⟨false,3558⟩,⟨false,3718⟩⟩, ⟨⟨true,453⟩,⟨true,306⟩⟩,
        ⟨⟨true,12⟩,⟨false,132⟩⟩, ⟨⟨true,81⟩,⟨false,63⟩⟩], [
        ⟨⟨false,1572099177098⟩,⟨false,1572394629754⟩⟩,
        ⟨⟨true,43060153049⟩,⟨true,43002566977⟩⟩, ⟨⟨false,5074365520⟩,⟨false,5081588923⟩⟩,
        ⟨⟨true,361293311⟩,⟨true,360421126⟩⟩, ⟨⟨false,37029103⟩,⟨false,37137521⟩⟩,
        ⟨⟨true,3414741⟩,⟨true,3400835⟩⟩, ⟨⟨false,347438⟩,⟨false,349324⟩⟩,
        ⟨⟨true,35187⟩,⟨true,34833⟩⟩, ⟨⟨false,3578⟩,⟨false,3740⟩⟩, ⟨⟨true,453⟩,⟨true,309⟩⟩,
        ⟨⟨true,12⟩,⟨false,132⟩⟩, ⟨⟨true,81⟩,⟨false,63⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2049683067321⟩,⟨false,2050127956400⟩⟩, [
        ⟨⟨false,2045279781516⟩,⟨false,2045727420394⟩⟩,
        ⟨⟨true,1550373708⟩,⟨true,1465806389⟩⟩, ⟨⟨false,8780976829⟩,⟨false,8791494503⟩⟩,
        ⟨⟨true,12557649⟩,⟨true,11143489⟩⟩, ⟨⟨false,70139433⟩,⟨false,70329346⟩⟩,
        ⟨⟨true,124809⟩,⟨true,99323⟩⟩, ⟨⟨false,674123⟩,⟨false,677624⟩⟩,
        ⟨⟨true,1456⟩,⟨true,864⟩⟩, ⟨⟨false,7015⟩,⟨false,7238⟩⟩, ⟨⟨true,111⟩,⟨false,85⟩⟩,
        ⟨⟨false,5⟩,⟨false,198⟩⟩, ⟨⟨true,96⟩,⟨false,96⟩⟩], [
        ⟨⟨false,2049683067321⟩,⟨false,2050127956400⟩⟩,
        ⟨⟨true,1556170128⟩,⟨true,1471888604⟩⟩, ⟨⟨false,8816152273⟩,⟨false,8826722701⟩⟩,
        ⟨⟨true,12618130⟩,⟨true,11195367⟩⟩, ⟨⟨false,70477643⟩,⟨false,70668785⟩⟩,
        ⟨⟨true,125476⟩,⟨true,99819⟩⟩, ⟨⟨false,677680⟩,⟨false,681199⟩⟩,
        ⟨⟨true,1466⟩,⟨true,867⟩⟩, ⟨⟨false,7054⟩,⟨false,7279⟩⟩, ⟨⟨true,108⟩,⟨false,84⟩⟩,
        ⟨⟨false,6⟩,⟨false,199⟩⟩, ⟨⟨true,96⟩,⟨false,96⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
    ⟨true, ⟨⟨false,955229861042⟩,⟨false,955535449352⟩⟩, [
        ⟨⟨false,951316446109⟩,⟨false,951624344699⟩⟩,
        ⟨⟨true,84751276087⟩,⟨true,84694834532⟩⟩, ⟨⟨false,7801437499⟩,⟨false,7811406355⟩⟩,
        ⟨⟨true,742175764⟩,⟨true,740617259⟩⟩, ⟨⟨false,72158033⟩,⟨false,72383898⟩⟩,
        ⟨⟨true,7217067⟩,⟨true,7185782⟩⟩, ⟨⟨false,728718⟩,⟨false,732956⟩⟩,
        ⟨⟨true,75598⟩,⟨true,75004⟩⟩, ⟨⟨false,7804⟩,⟨false,7911⟩⟩, ⟨⟨true,855⟩,⟨true,805⟩⟩,
        ⟨⟨false,65⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,10⟩⟩], [
        ⟨⟨false,955229861042⟩,⟨false,955535449352⟩⟩,
        ⟨⟨true,85123084827⟩,⟨true,85066225708⟩⟩, ⟨⟨false,7837626517⟩,⟨false,7847671326⟩⟩,
        ⟨⟨true,745791767⟩,⟨true,744221534⟩⟩, ⟨⟨false,72523599⟩,⟨false,72751135⟩⟩,
        ⟨⟨true,7254935⟩,⟨true,7223420⟩⟩, ⟨⟨false,732642⟩,⟨false,736911⟩⟩,
        ⟨⟨true,76014⟩,⟨true,75423⟩⟩, ⟨⟨false,7848⟩,⟨false,7957⟩⟩, ⟨⟨true,859⟩,⟨true,809⟩⟩,
        ⟨⟨false,65⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,10⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,1636368468811⟩,⟨false,1636758334789⟩⟩, [
        ⟨⟨false,1632022130541⟩,⟨false,1632413671377⟩⟩,
        ⟨⟨true,106218482997⟩,⟨true,106134171292⟩⟩, ⟨⟨false,8665842040⟩,⟨false,8679043772⟩⟩,
        ⟨⟨true,781123670⟩,⟨true,779310852⟩⟩, ⟨⟨false,73992601⟩,⟨false,74237271⟩⟩,
        ⟨⟨true,7308639⟩,⟨true,7275982⟩⟩, ⟨⟨false,733251⟩,⟨false,737619⟩⟩,
        ⟨⟨true,75862⟩,⟨true,75219⟩⟩, ⟨⟨false,7797⟩,⟨false,7952⟩⟩, ⟨⟨true,887⟩,⟨true,789⟩⟩,
        ⟨⟨false,49⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,26⟩⟩], [
        ⟨⟨false,1636368468811⟩,⟨false,1636758334789⟩⟩,
        ⟨⟨true,106609753448⟩,⟨true,106524944224⟩⟩, ⟨⟨false,8702950176⟩,⟨false,8716234747⟩⟩,
        ⟨⟨true,784785409⟩,⟨true,782960335⟩⟩, ⟨⟨false,74360446⟩,⟨false,74606826⟩⟩,
        ⟨⟨true,7346629⟩,⟨true,7313736⟩⟩, ⟨⟨false,737182⟩,⟨false,741581⟩⟩,
        ⟨⟨true,76279⟩,⟨true,75638⟩⟩, ⟨⟨false,7841⟩,⟨false,7998⟩⟩, ⟨⟨true,891⟩,⟨true,793⟩⟩,
        ⟨⟨false,49⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,26⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,2071294039669⟩,⟨false,2071745648921⟩⟩, [
        ⟨⟨false,2066734396331⟩,⟨false,2067187651646⟩⟩,
        ⟨⟨true,94730462443⟩,⟨true,94627467322⟩⟩, ⟨⟨false,9091698905⟩,⟨false,9106050542⟩⟩,
        ⟨⟨true,763052736⟩,⟨true,761147374⟩⟩, ⟨⟨false,74817476⟩,⟨false,75069090⟩⟩,
        ⟨⟨true,7269256⟩,⟨true,7236064⟩⟩, ⟨⟨false,735174⟩,⟨false,739615⟩⟩,
        ⟨⟨true,75784⟩,⟨true,75093⟩⟩, ⟨⟨false,7784⟩,⟨false,7987⟩⟩, ⟨⟨true,903⟩,⟨true,757⟩⟩,
        ⟨⟨false,33⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,58⟩⟩], [
        ⟨⟨false,2071294039669⟩,⟨false,2071745648921⟩⟩,
        ⟨⟨true,95112653199⟩,⟨true,95009192833⟩⟩, ⟨⟨false,9129220484⟩,⟨false,9143656913⟩⟩,
        ⟨⟨true,766694717⟩,⟨true,764776937⟩⟩, ⟨⟨false,75186293⟩,⟨false,75439635⟩⟩,
        ⟨⟨true,7307196⟩,⟨true,7273769⟩⟩, ⟨⟨false,739107⟩,⟨false,743578⟩⟩,
        ⟨⟨true,76201⟩,⟨true,75512⟩⟩, ⟨⟨false,7828⟩,⟨false,8033⟩⟩, ⟨⟨true,907⟩,⟨true,761⟩⟩,
        ⟨⟨false,33⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,58⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,2319974346576⟩,⟨false,2320522128666⟩⟩, [
        ⟨⟨false,2314486825241⟩,⟨false,2315036565383⟩⟩,
        ⟨⟨true,73728652602⟩,⟨true,73609681120⟩⟩, ⟨⟨false,10942234809⟩,⟨false,10958413046⟩⟩,
        ⟨⟨true,594037003⟩,⟨true,591913234⟩⟩, ⟨⟨false,90754946⟩,⟨false,91039799⟩⟩,
        ⟨⟨true,5724092⟩,⟨true,5686059⟩⟩, ⟨⟨false,888539⟩,⟨false,893677⟩⟩,
        ⟨⟨true,60274⟩,⟨true,59460⟩⟩, ⟨⟨false,9363⟩,⟨false,9619⟩⟩, ⟨⟨true,761⟩,⟨true,566⟩⟩,
        ⟨⟨false,29⟩,⟨false,223⟩⟩, ⟨⟨true,102⟩,⟨false,90⟩⟩], [
        ⟨⟨false,2319974346576⟩,⟨false,2320522128666⟩⟩,
        ⟨⟨true,74026082419⟩,⟨true,73906655108⟩⟩, ⟨⟨false,10987754329⟩,⟨false,11004014059⟩⟩,
        ⟨⟨true,596903678⟩,⟨true,594766619⟩⟩, ⟨⟨false,91200715⟩,⟨false,91487503⟩⟩,
        ⟨⟨true,5754238⟩,⟨true,5715947⟩⟩, ⟨⟨false,893274⟩,⟨false,898448⟩⟩,
        ⟨⟨true,60606⟩,⟨true,59793⟩⟩, ⟨⟨false,9416⟩,⟨false,9671⟩⟩, ⟨⟨true,764⟩,⟨true,569⟩⟩,
        ⟨⟨false,29⟩,⟨false,223⟩⟩, ⟨⟨true,102⟩,⟨false,90⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
        (hz : (⟨⟨false,893353197568⟩,⟨false,910533066752⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 0 bands d0 d1 θ :=
    enclose (p := 0) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,893353197568⟩,⟨false,910533066752⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P0Z26B0
