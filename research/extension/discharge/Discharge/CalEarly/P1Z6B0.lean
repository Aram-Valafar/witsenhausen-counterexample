import Discharge.CalEarly.P1Z6D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z6B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P1Z6D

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

private def midA : Iv := ⟨⟨false,7099753922533⟩,⟨false,7101385052278⟩⟩
private def halfA : Iv := ⟨⟨false,3664078527870⟩,⟨false,3664098549005⟩⟩
private def midB : Iv := ⟨⟨false,14557468463938⟩,⟨false,14559158813224⟩⟩
private def halfB : Iv := ⟨⟨false,3793636013530⟩,⟨false,3793675211945⟩⟩
private def midDiff : Iv := ⟨⟨true,7457773760946⟩,⟨true,7457714541402⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3704088340220⟩,⟨true,3704057364894⟩⟩,
    ⟨⟨false,128638920462⟩,⟨false,128638967706⟩⟩, ⟨⟨false,427199873⟩,⟨false,427292030⟩⟩,
    ⟨⟨true,20340475⟩,⟨true,20339450⟩⟩, ⟨⟨true,476184⟩,⟨true,476092⟩⟩,
    ⟨⟨false,24039⟩,⟨false,24046⟩⟩, ⟨⟨false,521⟩,⟨false,525⟩⟩, ⟨⟨true,16⟩,⟨true,14⟩⟩,
    ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3704055295291⟩,⟨false,3704090423660⟩⟩,
    ⟨⟨false,129377946586⟩,⟨false,129378301517⟩⟩, ⟨⟨false,812364573⟩,⟨false,812444344⟩⟩,
    ⟨⟨true,15782661⟩,⟨true,15781816⟩⟩, ⟨⟨true,769483⟩,⟨true,769426⟩⟩,
    ⟨⟨false,15100⟩,⟨false,15106⟩⟩, ⟨⟨false,808⟩,⟨false,812⟩⟩, ⟨⟨true,10⟩,⟨true,8⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,923671554796⟩,⟨false,923827123621⟩⟩, [
        ⟨⟨false,919897722102⟩,⟨false,920056746292⟩⟩,
        ⟨⟨true,81820927394⟩,⟨true,81773945256⟩⟩, ⟨⟨false,7522104339⟩,⟨false,7531492992⟩⟩,
        ⟨⟨true,714762233⟩,⟨true,713240408⟩⟩, ⟨⟨false,69418197⟩,⟨false,69641458⟩⟩,
        ⟨⟨true,6937768⟩,⟨true,6906719⟩⟩, ⟨⟨false,699875⟩,⟨false,704082⟩⟩,
        ⟨⟨true,72572⟩,⟨true,71994⟩⟩, ⟨⟨false,7485⟩,⟨false,7591⟩⟩, ⟨⟨true,819⟩,⟨true,769⟩⟩,
        ⟨⟨false,62⟩,⟨false,111⟩⟩, ⟨⟨true,37⟩,⟨false,11⟩⟩], [
        ⟨⟨false,923671554796⟩,⟨false,923827123621⟩⟩,
        ⟨⟨true,82178947428⟩,⟨true,82131660015⟩⟩, ⟨⟨false,7556924178⟩,⟨false,7566378774⟩⟩,
        ⟨⟨true,718237796⟩,⟨true,716705191⟩⟩, ⟨⟨false,69769343⟩,⟨false,69994182⟩⟩,
        ⟨⟨true,6974117⟩,⟨true,6942852⟩⟩, ⟨⟨false,703642⟩,⟨false,707874⟩⟩,
        ⟨⟨true,72972⟩,⟨true,72388⟩⟩, ⟨⟨false,7526⟩,⟨false,7634⟩⟩, ⟨⟨true,824⟩,⟨true,774⟩⟩,
        ⟨⟨false,62⟩,⟨false,111⟩⟩, ⟨⟨true,37⟩,⟨false,11⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1596824944824⟩,⟨false,1597023779292⟩⟩, [
        ⟨⟨false,1592625989776⟩,⟨false,1592828288634⟩⟩,
        ⟨⟨true,102937702543⟩,⟨true,102860548769⟩⟩, ⟨⟨false,8370199439⟩,⟨false,8382967028⟩⟩,
        ⟨⟨true,752921899⟩,⟨true,751137677⟩⟩, ⟨⟨false,71212498⟩,⟨false,71454969⟩⟩,
        ⟨⟨true,7027272⟩,⟨true,6994830⟩⟩, ⟨⟨false,704294⟩,⟨false,708636⟩⟩,
        ⟨⟨true,72831⟩,⟨true,72203⟩⟩, ⟨⟨false,7478⟩,⟨false,7632⟩⟩, ⟨⟨true,851⟩,⟨true,753⟩⟩,
        ⟨⟨false,46⟩,⟨false,143⟩⟩, ⟨⟨true,69⟩,⟨false,27⟩⟩], [
        ⟨⟨false,1596824944824⟩,⟨false,1597023779292⟩⟩,
        ⟨⟨true,103314784074⟩,⟨true,103237252689⟩⟩, ⟨⟨false,8405918520⟩,⟨false,8418758592⟩⟩,
        ⟨⟨true,756442147⟩,⟨true,754646638⟩⟩, ⟨⟨false,71565869⟩,⟨false,71809956⟩⟩,
        ⟨⟨true,7063738⟩,⟨true,7031075⟩⟩, ⟨⟨false,708068⟩,⟨false,712433⟩⟩,
        ⟨⟨true,73231⟩,⟨true,72599⟩⟩, ⟨⟨false,7519⟩,⟨false,7675⟩⟩, ⟨⟨true,856⟩,⟨true,758⟩⟩,
        ⟨⟨false,46⟩,⟨false,143⟩⟩, ⟨⟨true,69⟩,⟨false,27⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2036257914357⟩,⟨false,2036495474061⟩⟩, [
        ⟨⟨false,2031841659327⟩,⟨false,2032082746518⟩⟩,
        ⟨⟨true,91267860566⟩,⟨true,91169758070⟩⟩, ⟨⟨false,8803869617⟩,⟨false,8817947400⟩⟩,
        ⟨⟨true,734488444⟩,⟨true,732601675⟩⟩, ⟨⟨false,72054987⟩,⟨false,72305029⟩⟩,
        ⟨⟨true,6987003⟩,⟨true,6953993⟩⟩, ⟨⟨false,706262⟩,⟨false,710678⟩⟩,
        ⟨⟨true,72751⟩,⟨true,72075⟩⟩, ⟨⟨false,7465⟩,⟨false,7667⟩⟩, ⟨⟨true,867⟩,⟨true,721⟩⟩,
        ⟨⟨false,30⟩,⟨false,175⟩⟩, ⟨⟨true,85⟩,⟨false,59⟩⟩], [
        ⟨⟨false,2036257914357⟩,⟨false,2036495474061⟩⟩,
        ⟨⟨true,91635676957⟩,⟨true,91537232270⟩⟩, ⟨⟨false,8840011092⟩,⟨false,8854163343⟩⟩,
        ⟨⟨true,737988482⟩,⟨true,736090268⟩⟩, ⟨⟨false,72409356⟩,⟨false,72661026⟩⟩,
        ⟨⟨true,7023419⟩,⟨true,6990186⟩⟩, ⟨⟨false,710038⟩,⟨false,714478⟩⟩,
        ⟨⟨true,73151⟩,⟨true,72471⟩⟩, ⟨⟨false,7506⟩,⟨false,7710⟩⟩, ⟨⟨true,872⟩,⟨true,726⟩⟩,
        ⟨⟨false,30⟩,⟨false,175⟩⟩, ⟨⟨true,85⟩,⟨false,59⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2293210883768⟩,⟨false,2293507328536⟩⟩, [
        ⟨⟨false,2287833070637⟩,⟨false,2288133663097⟩⟩,
        ⟨⟨true,69536413991⟩,⟨true,69423356658⟩⟩, ⟨⟨false,10721280628⟩,⟨false,10737230764⟩⟩,
        ⟨⟨true,559154970⟩,⟨true,557028563⟩⟩, ⟨⟨false,88605440⟩,⟨false,88892475⟩⟩,
        ⟨⟨true,5380980⟩,⟨true,5342602⟩⟩, ⟨⟨false,865785⟩,⟨false,870971⟩⟩,
        ⟨⟨true,56606⟩,⟨true,55800⟩⟩, ⟨⟨false,9110⟩,⟨false,9364⟩⟩, ⟨⟨true,718⟩,⟨true,522⟩⟩,
        ⟨⟨false,27⟩,⟨false,221⟩⟩, ⟨⟨true,101⟩,⟨false,91⟩⟩], [
        ⟨⟨false,2293210883768⟩,⟨false,2293507328536⟩⟩,
        ⟨⟨true,69816286100⟩,⟨true,69702919026⟩⟩, ⟨⟨false,10765729102⟩,⟨false,10781748699⟩⟩,
        ⟨⟨true,561849091⟩,⟨true,559710311⟩⟩, ⟨⟨false,89039865⟩,⟨false,89328742⟩⟩,
        ⟨⟨true,5409286⟩,⟨true,5370652⟩⟩, ⟨⟨false,870395⟩,⟨false,875610⟩⟩,
        ⟨⟨true,56919⟩,⟨true,56107⟩⟩, ⟨⟨false,9161⟩,⟨false,9414⟩⟩, ⟨⟨true,722⟩,⟨true,526⟩⟩,
        ⟨⟨false,28⟩,⟨false,221⟩⟩, ⟨⟨true,101⟩,⟨false,91⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
    ⟨true, ⟨⟨false,1926064463593⟩,⟨false,1926681140306⟩⟩, [
        ⟨⟨false,1917742572646⟩,⟨false,1918355799002⟩⟩,
        ⟨⟨true,175777935039⟩,⟨true,175605519063⟩⟩,
        ⟨⟨false,16591576769⟩,⟨false,16622568118⟩⟩, ⟨⟨true,1615549930⟩,⟨true,1610785939⟩⟩,
        ⟨⟨false,160024757⟩,⟨false,160703714⟩⟩, ⟨⟨true,16298964⟩,⟨true,16206151⟩⟩,
        ⟨⟨false,1667543⟩,⟨false,1679932⟩⟩, ⟨⟨true,175491⟩,⟨true,173837⟩⟩,
        ⟨⟨false,18305⟩,⟨false,18551⟩⟩, ⟨⟨true,1996⟩,⟨true,1927⟩⟩,
        ⟨⟨false,186⟩,⟨false,237⟩⟩, ⟨⟨true,51⟩,⟨true,2⟩⟩], [
        ⟨⟨false,1926064463593⟩,⟨false,1926681140306⟩⟩,
        ⟨⟨true,176587148841⟩,⟨true,176413543329⟩⟩,
        ⟨⟨false,16671859865⟩,⟨false,16703068417⟩⟩, ⟨⟨true,1623714821⟩,⟨true,1618917353⟩⟩,
        ⟨⟨false,160861541⟩,⟨false,161545285⟩⟩, ⟨⟨true,16386868⟩,⟨true,16293404⟩⟩,
        ⟨⟨false,1676741⟩,⟨false,1689215⟩⟩, ⟨⟨true,176478⟩,⟨true,174816⟩⟩,
        ⟨⟨false,18410⟩,⟨false,18659⟩⟩, ⟨⟨true,2007⟩,⟨true,1938⟩⟩,
        ⟨⟨false,187⟩,⟨false,239⟩⟩, ⟨⟨true,51⟩,⟨true,2⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,2802932122492⟩,⟨false,2803783958911⟩⟩, [
        ⟨⟨false,2793980582508⟩,⟨false,2794827968882⟩⟩,
        ⟨⟨true,205719015843⟩,⟨true,205481064203⟩⟩,
        ⟨⟨false,17848000861⟩,⟨false,17885328161⟩⟩, ⟨⟨true,1673906124⟩,⟨true,1668655513⟩⟩,
        ⟨⟨false,162829090⟩,⟨false,163543518⟩⟩, ⟨⟨true,16441894⟩,⟨true,16346539⟩⟩,
        ⟨⟨false,1674717⟩,⟨false,1687319⟩⟩, ⟨⟨true,175901⟩,⟨true,174193⟩⟩,
        ⟨⟨false,18306⟩,⟨false,18600⟩⟩, ⟨⟨true,2028⟩,⟨true,1911⟩⟩,
        ⟨⟨false,170⟩,⟨false,269⟩⟩, ⟨⟨true,83⟩,⟨false,14⟩⟩], [
        ⟨⟨false,2802932122492⟩,⟨false,2803783958911⟩⟩,
        ⟨⟨true,206557372894⟩,⟨true,206318093496⟩⟩,
        ⟨⟨false,17929689830⟩,⟨false,17967246472⟩⟩, ⟨⟨true,1682142362⟩,⟨true,1676857333⟩⟩,
        ⟨⟨false,163669483⟩,⟨false,164388765⟩⟩, ⟨⟨true,16529991⟩,⟨true,16433978⟩⟩,
        ⟨⟨false,1683924⟩,⟨false,1696610⟩⟩, ⟨⟨true,176888⟩,⟨true,175173⟩⟩,
        ⟨⟨false,18411⟩,⟨false,18708⟩⟩, ⟨⟨true,2039⟩,⟨true,1922⟩⟩,
        ⟨⟨false,171⟩,⟨false,271⟩⟩, ⟨⟨true,83⟩,⟨false,14⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,3157715842119⟩,⟨false,3158682448685⟩⟩, [
        ⟨⟨false,3148612121416⟩,⟨false,3149574468838⟩⟩,
        ⟨⟨true,197183724904⟩,⟨true,196922322504⟩⟩,
        ⟨⟨false,18151499272⟩,⟨false,18189886878⟩⟩, ⟨⟨true,1661332601⟩,⟨true,1656012289⟩⟩,
        ⟨⟨false,163394400⟩,⟨false,164113890⟩⟩, ⟨⟨true,16415173⟩,⟨true,16319431⟩⟩,
        ⟨⟨false,1676008⟩,⟨false,1688674⟩⟩, ⟨⟨true,175855⟩,⟨true,174099⟩⟩,
        ⟨⟨false,18291⟩,⟨false,18633⟩⟩, ⟨⟨true,2044⟩,⟨true,1879⟩⟩,
        ⟨⟨false,154⟩,⟨false,301⟩⟩, ⟨⟨true,99⟩,⟨false,46⟩⟩], [
        ⟨⟨false,3157715842119⟩,⟨false,3158682448685⟩⟩,
        ⟨⟨true,198015763576⟩,⟨true,197753055080⟩⟩,
        ⟨⟨false,18233472581⟩,⟨false,18272089022⟩⟩, ⟨⟨true,1669555415⟩,⟨true,1664200606⟩⟩,
        ⟨⟨false,164235449⟩,⟨false,164959804⟩⟩, ⟨⟨true,16503236⟩,⟨true,16406836⟩⟩,
        ⟨⟨false,1685217⟩,⟨false,1697966⟩⟩, ⟨⟨true,176842⟩,⟨true,175078⟩⟩,
        ⟨⟨false,18396⟩,⟨false,18741⟩⟩, ⟨⟨true,2055⟩,⟨true,1890⟩⟩,
        ⟨⟨false,155⟩,⟨false,303⟩⟩, ⟨⟨true,99⟩,⟨false,46⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,3285285261077⟩,⟨false,3286318562976⟩⟩, [
        ⟨⟨false,3275724263266⟩,⟨false,3276753735586⟩⟩,
        ⟨⟨true,186630029488⟩,⟨true,186360569360⟩⟩,
        ⟨⟨false,19063110719⟩,⟨false,19102713630⟩⟩, ⟨⟨true,1579523356⟩,⟨true,1574066615⟩⟩,
        ⟨⟨false,170996491⟩,⟨false,171732755⟩⟩, ⟨⟨true,15686726⟩,⟨true,15588616⟩⟩,
        ⟨⟨false,1747669⟩,⟨false,1760690⟩⟩, ⟨⟨true,168659⟩,⟨true,166827⟩⟩,
        ⟨⟨false,19008⟩,⟨false,19401⟩⟩, ⟨⟨true,1990⟩,⟨true,1777⟩⟩,
        ⟨⟨false,142⟩,⟨false,337⟩⟩, ⟨⟨true,115⟩,⟨false,78⟩⟩], [
        ⟨⟨false,3285285261077⟩,⟨false,3286318562976⟩⟩,
        ⟨⟨true,187421034778⟩,⟨true,187150275167⟩⟩,
        ⟨⟨false,19148898559⟩,⟨false,19188729713⟩⟩, ⟨⟨true,1587380437⟩,⟨true,1581889227⟩⟩,
        ⟨⟨false,171873527⟩,⟨false,172614708⟩⟩, ⟨⟨true,15771173⟩,⟨true,15672391⟩⟩,
        ⟨⟨false,1757251⟩,⟨false,1770355⟩⟩, ⟨⟨true,169608⟩,⟨true,167765⟩⟩,
        ⟨⟨false,19117⟩,⟨false,19512⟩⟩, ⟨⟨true,2001⟩,⟨true,1788⟩⟩,
        ⟨⟨false,143⟩,⟨false,339⟩⟩, ⟨⟨true,115⟩,⟨false,78⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
        (hz : (⟨⟨true,996432412672⟩,⟨true,987842478080⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 1 bands d0 d1 θ :=
    enclose (p := 1) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,996432412672⟩,⟨true,987842478080⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z6B0
