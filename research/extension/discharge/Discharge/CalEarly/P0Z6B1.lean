import Discharge.CalEarly.P0Z6D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P0Z6B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P0Z6D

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

private def midA : Iv := ⟨⟨true,148176371712⟩,⟨true,141733920768⟩⟩
private def halfA : Iv := ⟨⟨false,3622494706336⟩,⟨false,3622496251920⟩⟩
private def midB : Iv := ⟨⟨false,7138853311912⟩,⟨false,7145376947662⟩⟩
private def halfB : Iv := ⟨⟨false,3664534977288⟩,⟨false,3664614616512⟩⟩
private def midDiff : Iv := ⟨⟨true,7287110868430⟩,⟨true,7287029683624⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3609954229478⟩,⟨true,3609911907196⟩⟩,
    ⟨⟨false,128620082944⟩,⟨false,128620084996⟩⟩, ⟨⟨true,9211258⟩,⟨true,8810753⟩⟩,
    ⟨⟨true,22856062⟩,⟨true,22855951⟩⟩, ⟨⟨false,10646⟩,⟨false,11133⟩⟩,
    ⟨⟨false,30106⟩,⟨false,30109⟩⟩, ⟨⟨true,14⟩,⟨true,12⟩⟩, ⟨⟨true,22⟩,⟨true,21⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3609908444229⟩,⟨false,3609957769290⟩⟩,
    ⟨⟨false,128639856265⟩,⟨false,128640041427⟩⟩, ⟨⟨false,429410565⟩,⟨false,429778859⟩⟩,
    ⟨⟨true,20316540⟩,⟨true,20312466⟩⟩, ⟨⟨true,478523⟩,⟨true,478173⟩⟩,
    ⟨⟨false,23979⟩,⟨false,23994⟩⟩, ⟨⟨false,523⟩,⟨false,528⟩⟩, ⟨⟨true,16⟩,⟨true,14⟩⟩,
    ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,478543873616⟩,⟨false,478831048438⟩⟩, [
        ⟨⟨false,476671324330⟩,⟨false,476959168225⟩⟩,
        ⟨⟨true,41463480378⟩,⟨true,41415879785⟩⟩, ⟨⟨false,3733086857⟩,⟨false,3739037726⟩⟩,
        ⟨⟨true,348654726⟩,⟨true,347798072⟩⟩, ⟨⟨false,33358609⟩,⟨false,33476463⟩⟩,
        ⟨⟨true,3295666⟩,⟨true,3279914⟩⟩, ⟨⟨false,329255⟩,⟨false,331350⟩⟩,
        ⟨⟨true,33914⟩,⟨true,33616⟩⟩, ⟨⟨false,3467⟩,⟨false,3537⟩⟩, ⟨⟨true,393⟩,⟨true,343⟩⟩,
        ⟨⟨false,17⟩,⟨false,67⟩⟩, ⟨⟨true,33⟩,⟨false,15⟩⟩], [
        ⟨⟨false,478543873616⟩,⟨false,478831048438⟩⟩,
        ⟨⟨true,41637974668⟩,⟨true,41590435098⟩⟩, ⟨⟨false,3749823712⟩,⟨false,3755801110⟩⟩,
        ⟨⟨true,350305244⟩,⟨true,349443796⟩⟩, ⟨⟨false,33523846⟩,⟨false,33642403⟩⟩,
        ⟨⟨true,3312642⟩,⟨true,3296793⟩⟩, ⟨⟨false,331006⟩,⟨false,333109⟩⟩,
        ⟨⟨true,34099⟩,⟨true,33801⟩⟩, ⟨⟨false,3485⟩,⟨false,3557⟩⟩, ⟨⟨true,395⟩,⟨true,345⟩⟩,
        ⟨⟨false,18⟩,⟨false,68⟩⟩, ⟨⟨true,33⟩,⟨false,15⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1016144901402⟩,⟨false,1016553055596⟩⟩, [
        ⟨⟨false,1013970302074⟩,⟨false,1014380189451⟩⟩,
        ⟨⟨true,57037376118⟩,⟨true,56962964790⟩⟩, ⟨⟨false,4334578992⟩,⟨false,4343004030⟩⟩,
        ⟨⟨true,375067718⟩,⟨true,374028195⟩⟩, ⟨⟨false,34579298⟩,⟨false,34710172⟩⟩,
        ⟨⟨true,3355762⟩,⟨true,3339072⟩⟩, ⟨⟨false,332188⟩,⟨false,334382⟩⟩,
        ⟨⟨true,34094⟩,⟨true,33747⟩⟩, ⟨⟨false,3457⟩,⟨false,3575⟩⟩, ⟨⟨true,425⟩,⟨true,327⟩⟩,
        ⟨⟨false,1⟩,⟨false,99⟩⟩, ⟨⟨true,65⟩,⟨false,31⟩⟩], [
        ⟨⟨false,1016144901402⟩,⟨false,1016553055596⟩⟩,
        ⟨⟨true,57225008764⟩,⟨true,57150718190⟩⟩, ⟨⟨false,4351927996⟩,⟨false,4360383204⟩⟩,
        ⟨⟨true,376748213⟩,⟨true,375703606⟩⟩, ⟨⟨false,34746014⟩,⟨false,34877613⟩⟩,
        ⟨⟨true,3372816⟩,⟨true,3356026⟩⟩, ⟨⟨false,333943⟩,⟨false,336145⟩⟩,
        ⟨⟨true,34279⟩,⟨true,33932⟩⟩, ⟨⟨false,3475⟩,⟨false,3595⟩⟩, ⟨⟨true,427⟩,⟨true,329⟩⟩,
        ⟨⟨false,2⟩,⟨false,100⟩⟩, ⟨⟨true,65⟩,⟨false,31⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,1558393844773⟩,⟨false,1558924621309⟩⟩, [
        ⟨⟨false,1555913661451⟩,⟨false,1556447254180⟩⟩,
        ⟨⟨true,41323597567⟩,⟨true,41222460427⟩⟩, ⟨⟨false,4943095363⟩,⟨false,4954036659⟩⟩,
        ⟨⟨true,348521509⟩,⟨true,347296136⟩⟩, ⟨⟨false,35814783⟩,⟨false,35958879⟩⟩,
        ⟨⟨true,3295895⟩,⟨true,3278251⟩⟩, ⟨⟨false,335156⟩,⟨false,337451⟩⟩,
        ⟨⟨true,33962⟩,⟨true,33566⟩⟩, ⟨⟨false,3447⟩,⟨false,3613⟩⟩, ⟨⟨true,441⟩,⟨true,295⟩⟩,
        ⟨⟨true,15⟩,⟨false,131⟩⟩, ⟨⟨true,81⟩,⟨false,63⟩⟩], [
        ⟨⟨false,1558393844773⟩,⟨false,1558924621309⟩⟩,
        ⟨⟨true,41497872885⟩,⟨true,41396916958⟩⟩, ⟨⟨false,4961063938⟩,⟨false,4972039115⟩⟩,
        ⟨⟨true,350171959⟩,⟨true,348941207⟩⟩, ⟨⟨false,35982995⟩,⟨false,36127839⟩⟩,
        ⟨⟨true,3312874⟩,⟨true,3295126⟩⟩, ⟨⟨false,336915⟩,⟨false,339216⟩⟩,
        ⟨⟨true,34147⟩,⟨true,33750⟩⟩, ⟨⟨false,3465⟩,⟨false,3633⟩⟩, ⟨⟨true,443⟩,⟨true,297⟩⟩,
        ⟨⟨true,14⟩,⟨false,132⟩⟩, ⟨⟨true,81⟩,⟨false,63⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2049457609305⟩,⟨false,2050284207385⟩⟩, [
        ⟨⟨false,2045054082344⟩,⟨false,2045884204401⟩⟩,
        ⟨⟨false,1196862699⟩,⟨false,1346640667⟩⟩, ⟨⟨false,8777398608⟩,⟨false,8794493683⟩⟩,
        ⟨⟨false,8832288⟩,⟨false,10943664⟩⟩, ⟨⟨false,70098599⟩,⟨false,70364515⟩⟩,
        ⟨⟨false,75499⟩,⟨false,109417⟩⟩, ⟨⟨false,673617⟩,⟨false,678068⟩⟩,
        ⟨⟨false,591⟩,⟨false,1297⟩⟩, ⟨⟨false,7012⟩,⟨false,7248⟩⟩, ⟨⟨true,89⟩,⟨false,108⟩⟩,
        ⟨⟨false,4⟩,⟨false,199⟩⟩, ⟨⟨true,96⟩,⟨false,96⟩⟩], [
        ⟨⟨false,2049457609305⟩,⟨false,2050284207385⟩⟩,
        ⟨⟨false,1201941689⟩,⟨false,1351472801⟩⟩, ⟨⟨false,8812566763⟩,⟨false,8829726295⟩⟩,
        ⟨⟨false,8873460⟩,⟨false,10995190⟩⟩, ⟨⟨false,70436674⟩,⟨false,70704055⟩⟩,
        ⟨⟨false,75876⟩,⟨false,109991⟩⟩, ⟨⟨false,677176⟩,⟨false,681643⟩⟩,
        ⟨⟨false,596⟩,⟨false,1301⟩⟩, ⟨⟨false,7049⟩,⟨false,7288⟩⟩, ⟨⟨true,88⟩,⟨false,108⟩⟩,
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
    ⟨true, ⟨⟨false,927052730925⟩,⟨false,927637187478⟩⟩, [
        ⟨⟨false,923263878331⟩,⟨false,923851333277⟩⟩,
        ⟨⟨true,82173535058⟩,⟨true,82071229095⟩⟩, ⟨⟨false,7549244163⟩,⟨false,7565206581⟩⟩,
        ⟨⟨true,718066939⟩,⟨true,715788356⟩⟩, ⟨⟨false,69662983⟩,⟨false,69972346⟩⟩,
        ⟨⟨true,6971494⟩,⟨true,6930678⟩⟩, ⟨⟨false,702255⟩,⟨false,707570⟩⟩,
        ⟨⟨true,72938⟩,⟨true,72232⟩⟩, ⟨⟨false,7509⟩,⟨false,7628⟩⟩, ⟨⟨true,824⟩,⟨true,771⟩⟩,
        ⟨⟨false,62⟩,⟨false,111⟩⟩, ⟨⟨true,37⟩,⟨false,11⟩⟩], [
        ⟨⟨false,927052730925⟩,⟨false,927637187478⟩⟩,
        ⟨⟨true,82533081960⟩,⟨true,82430350246⟩⟩, ⟨⟨false,7584198992⟩,⟨false,7600245906⟩⟩,
        ⟨⟨true,721558205⟩,⟨true,719266352⟩⟩, ⟨⟨false,70015435⟩,⟨false,70326702⟩⟩,
        ⟨⟨true,7008020⟩,⟨true,6966940⟩⟩, ⟨⟨false,706036⟩,⟨false,711382⟩⟩,
        ⟨⟨true,73342⟩,⟨true,72627⟩⟩, ⟨⟨false,7552⟩,⟨false,7671⟩⟩, ⟨⟨true,828⟩,⟨true,776⟩⟩,
        ⟨⟨false,63⟩,⟨false,111⟩⟩, ⟨⟨true,38⟩,⟨false,11⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,1601069382755⟩,⟨false,1601806247469⟩⟩, [
        ⟨⟨false,1596854544659⟩,⟨false,1597594623919⟩⟩,
        ⟨⟨true,103333139161⟩,⟨true,103184727541⟩⟩, ⟨⟨false,8398396160⟩,⟨false,8418660809⟩⟩,
        ⟨⟨true,756323397⟩,⟨true,753729014⟩⟩, ⟨⟨false,71459090⟩,⟨false,71790761⟩⟩,
        ⟨⟨true,7061255⟩,⟨true,7018862⟩⟩, ⟨⟨false,706677⟩,⟨false,712139⟩⟩,
        ⟨⟨true,73198⟩,⟨true,72443⟩⟩, ⟨⟨false,7502⟩,⟨false,7669⟩⟩, ⟨⟨true,856⟩,⟨true,755⟩⟩,
        ⟨⟨false,46⟩,⟨false,143⟩⟩, ⟨⟨true,69⟩,⟨false,27⟩⟩], [
        ⟨⟨false,1601069382755⟩,⟨false,1601806247469⟩⟩,
        ⟨⟨true,103711781522⟩,⟨true,103562873987⟩⟩, ⟨⟨false,8434251774⟩,⟨false,8454607731⟩⟩,
        ⟨⟨true,759859443⟩,⟨true,757251259⟩⟩, ⟨⟨false,71813770⟩,⟨false,72147387⟩⟩,
        ⟨⟨true,7097898⟩,⟨true,7055238⟩⟩, ⟨⟨false,710465⟩,⟨false,715958⟩⟩,
        ⟨⟨true,73602⟩,⟨true,72838⟩⟩, ⟨⟨false,7545⟩,⟨false,7712⟩⟩, ⟨⟨true,860⟩,⟨true,760⟩⟩,
        ⟨⟨false,47⟩,⟨false,143⟩⟩, ⟨⟨true,70⟩,⟨false,27⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,2039949301520⟩,⟨false,2040786734072⟩⟩, [
        ⟨⟨false,2035517454703⟩,⟨false,2036358314918⟩⟩,
        ⟨⟨true,91685923293⟩,⟨true,91506835457⟩⟩, ⟨⟨false,8831089738⟩,⟨false,8853153669⟩⟩,
        ⟨⟨true,737935468⟩,⟨true,735212276⟩⟩, ⟨⟨false,72299358⟩,⟨false,72640049⟩⟩,
        ⟨⟨true,7021100⟩,⟨true,6978055⟩⟩, ⟨⟨false,708639⟩,⟨false,714181⟩⟩,
        ⟨⟨true,73118⟩,⟨true,72315⟩⟩, ⟨⟨false,7489⟩,⟨false,7704⟩⟩, ⟨⟨true,872⟩,⟨true,723⟩⟩,
        ⟨⟨false,30⟩,⟨false,175⟩⟩, ⟨⟨true,85⟩,⟨false,59⟩⟩], [
        ⟨⟨false,2039949301520⟩,⟨false,2040786734072⟩⟩,
        ⟨⟨true,92055316044⟩,⟨true,91875769083⟩⟩, ⟨⟨false,8867366949⟩,⟨false,8889524269⟩⟩,
        ⟨⟨true,741451349⟩,⟨true,738714183⟩⟩, ⟨⟨false,72655034⟩,⟨false,72997678⟩⟩,
        ⟨⟨true,7057693⟩,⟨true,7014380⟩⟩, ⟨⟨false,712429⟩,⟨false,718001⟩⟩,
        ⟨⟨true,73522⟩,⟨true,72710⟩⟩, ⟨⟨false,7532⟩,⟨false,7747⟩⟩, ⟨⟨true,876⟩,⟨true,728⟩⟩,
        ⟨⟨false,31⟩,⟨false,175⟩⟩, ⟨⟨true,86⟩,⟨false,59⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,2295878541624⟩,⟨false,2296888713847⟩⟩, [
        ⟨⟨false,2290488942319⟩,⟨false,2291503068906⟩⟩,
        ⟨⟨true,70045056255⟩,⟨true,69836723155⟩⟩, ⟨⟨false,10740177588⟩,⟨false,10765759096⟩⟩,
        ⟨⟨true,563390117⟩,⟨true,560244706⟩⟩, ⟨⟨false,88773180⟩,⟨false,89170930⟩⟩,
        ⟨⟨true,5422703⟩,⟨true,5372076⟩⟩, ⟨⟨false,867388⟩,⟨false,873946⟩⟩,
        ⟨⟨true,57053⟩,⟨true,56092⟩⟩, ⟨⟨false,9125⟩,⟨false,9396⟩⟩, ⟨⟨true,724⟩,⟨true,525⟩⟩,
        ⟨⟨false,27⟩,⟨false,220⟩⟩, ⟨⟨true,101⟩,⟨false,91⟩⟩], [
        ⟨⟨false,2295878541624⟩,⟨false,2296888713847⟩⟩,
        ⟨⟨true,70326867711⟩,⟨true,70118080492⟩⟩, ⟨⟨false,10784726293⟩,⟨false,10810400427⟩⟩,
        ⟨⟨true,566103598⟩,⟨true,562942784⟩⟩, ⟨⟨false,89208545⟩,⟨false,89608538⟩⟩,
        ⟨⟨true,5451223⟩,⟨true,5400289⟩⟩, ⟨⟨false,872010⟩,⟨false,878601⟩⟩,
        ⟨⟨true,57368⟩,⟨true,56400⟩⟩, ⟨⟨false,9179⟩,⟨false,9448⟩⟩, ⟨⟨true,727⟩,⟨true,529⟩⟩,
        ⟨⟨false,28⟩,⟨false,221⟩⟩, ⟨⟨true,102⟩,⟨false,91⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
        (hz : (⟨⟨true,790273982464⟩,⟨true,755914244096⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 0 bands d0 d1 θ :=
    enclose (p := 0) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,790273982464⟩,⟨true,755914244096⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P0Z6B1
