import Discharge.CalEarly.P0Z28D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P0Z28B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P0Z28D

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

private def midA : Iv := ⟨⟨false,180388626432⟩,⟨false,183609851904⟩⟩
private def halfA : Iv := ⟨⟨false,3622505010180⟩,⟨false,3622505980465⟩⟩
private def midB : Iv := ⟨⟨false,7471420561165⟩,⟨false,7474682777354⟩⟩
private def halfB : Iv := ⟨⟨false,3668526924552⟩,⟨false,3668566944987⟩⟩
private def midDiff : Iv := ⟨⟨true,7291072925450⟩,⟨true,7291031934733⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3612193346172⟩,⟨true,3612170199298⟩⟩,
    ⟨⟨false,128620070072⟩,⟨false,128620071363⟩⟩, ⟨⟨false,11213592⟩,⟨false,11413851⟩⟩,
    ⟨⟨true,22855346⟩,⟨true,22855275⟩⟩, ⟨⟨true,13794⟩,⟨true,13549⟩⟩,
    ⟨⟨false,30104⟩,⟨false,30107⟩⟩, ⟨⟨false,15⟩,⟨false,17⟩⟩, ⟨⟨true,22⟩,⟨true,21⟩⟩,
    ⟨⟨true,1⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3612170221626⟩,⟨false,3612193343196⟩⟩,
    ⟨⟨false,128648717941⟩,⟨false,128648812235⟩⟩, ⟨⟨false,448129525⟩,⟨false,448313816⟩⟩,
    ⟨⟨true,20110585⟩,⟨true,20108541⟩⟩, ⟨⟨true,495750⟩,⟨true,495571⟩⟩,
    ⟨⟨false,23522⟩,⟨false,23532⟩⟩, ⟨⟨false,539⟩,⟨false,543⟩⟩, ⟨⟨true,15⟩,⟨true,13⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,492758276925⟩,⟨false,492913676187⟩⟩, [
        ⟨⟨false,490827837799⟩,⟨false,490983796046⟩⟩,
        ⟨⟨true,42708473000⟩,⟨true,42681075184⟩⟩, ⟨⟨false,3849937492⟩,⟨false,3853430846⟩⟩,
        ⟨⟨true,359482113⟩,⟨true,358909081⟩⟩, ⟨⟨false,34441614⟩,⟨false,34527526⟩⟩,
        ⟨⟨true,3399874⟩,⟨true,3387690⟩⟩, ⟨⟨false,340170⟩,⟨false,341861⟩⟩,
        ⟨⟨true,34991⟩,⟨true,34735⟩⟩, ⟨⟨false,3583⟩,⟨false,3647⟩⟩, ⟨⟨true,405⟩,⟨true,355⟩⟩,
        ⟨⟨false,20⟩,⟨false,68⟩⟩, ⟨⟨true,33⟩,⟨false,15⟩⟩], [
        ⟨⟨false,492758276925⟩,⟨false,492913676187⟩⟩,
        ⟨⟨true,42888450934⟩,⟨true,42861142701⟩⟩, ⟨⟨false,3867209917⟩,⟨false,3870728391⟩⟩,
        ⟨⟨true,361185433⟩,⟨true,360608273⟩⟩, ⟨⟨false,34612273⟩,⟨false,34698789⟩⟩,
        ⟨⟨true,3417397⟩,⟨true,3405124⟩⟩, ⟨⟨false,341978⟩,⟨false,343681⟩⟩,
        ⟨⟨true,35182⟩,⟨true,34925⟩⟩, ⟨⟨false,3604⟩,⟨false,3668⟩⟩, ⟨⟨true,406⟩,⟨true,357⟩⟩,
        ⟨⟨false,20⟩,⟨false,68⟩⟩, ⟨⟨true,33⟩,⟨false,15⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1035630956398⟩,⟨false,1035857151151⟩⟩, [
        ⟨⟨false,1033394380164⟩,⟨false,1033621986629⟩⟩,
        ⟨⟨true,58472019346⟩,⟨true,58429475788⟩⟩, ⟨⟨false,4460107708⟩,⟨false,4465480775⟩⟩,
        ⟨⟨true,386262042⟩,⟨true,385539059⟩⟩, ⟨⟨false,35681491⟩,⟨false,35778583⟩⟩,
        ⟨⟨true,3460814⟩,⟨true,3447791⟩⟩, ⟨⟨false,343150⟩,⟨false,344935⟩⟩,
        ⟨⟨true,35174⟩,⟨true,34867⟩⟩, ⟨⟨false,3573⟩,⟨false,3685⟩⟩, ⟨⟨true,437⟩,⟨true,339⟩⟩,
        ⟨⟨false,4⟩,⟨false,100⟩⟩, ⟨⟨true,65⟩,⟨false,31⟩⟩], [
        ⟨⟨false,1035630956398⟩,⟨false,1035857151151⟩⟩,
        ⟨⟨true,58665328668⟩,⟨true,58622931996⟩⟩, ⟨⟨false,4478001433⟩,⟨false,4483403241⟩⟩,
        ⟨⟨true,387995780⟩,⟨true,387268390⟩⟩, ⟨⟨false,35853653⟩,⟨false,35951368⟩⟩,
        ⟨⟨true,3478414⟩,⟨true,3465304⟩⟩, ⟨⟨false,344962⟩,⟨false,346759⟩⟩,
        ⟨⟨true,35365⟩,⟨true,35058⟩⟩, ⟨⟨false,3594⟩,⟨false,3706⟩⟩, ⟨⟨true,438⟩,⟨true,341⟩⟩,
        ⟨⟨false,4⟩,⟨false,100⟩⟩, ⟨⟨true,65⟩,⟨false,31⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,1572667511264⟩,⟨false,1572963183076⟩⟩, [
        ⟨⟨false,1570129660308⟩,⟨false,1570427575601⟩⟩,
        ⟨⟨true,42947680265⟩,⟨true,42889756292⟩⟩, ⟨⟨false,5060601874⟩,⟨false,5067809872⟩⟩,
        ⟨⟨true,360078693⟩,⟨true,359209123⟩⟩, ⟨⟨false,36899898⟩,⟨false,37007924⟩⟩,
        ⟨⟨true,3401773⟩,⟨true,3387930⟩⟩, ⟨⟨false,346078⟩,⟨false,347955⟩⟩,
        ⟨⟨true,35043⟩,⟨true,34688⟩⟩, ⟨⟨false,3563⟩,⟨false,3723⟩⟩, ⟨⟨true,453⟩,⟨true,307⟩⟩,
        ⟨⟨true,12⟩,⟨false,132⟩⟩, ⟨⟨true,81⟩,⟨false,63⟩⟩], [
        ⟨⟨false,1572667511264⟩,⟨false,1572963183076⟩⟩,
        ⟨⟨true,43127825696⟩,⟨true,43070104887⟩⟩, ⟨⟨false,5079106143⟩,⟨false,5086346408⟩⟩,
        ⟨⟨true,361782826⟩,⟨true,360908574⟩⟩, ⟨⟨false,37073534⟩,⟨false,37182207⟩⟩,
        ⟨⟨true,3419299⟩,⟨true,3405367⟩⟩, ⟨⟨false,347892⟩,⟨false,349783⟩⟩,
        ⟨⟨true,35234⟩,⟨true,34879⟩⟩, ⟨⟨false,3584⟩,⟨false,3744⟩⟩, ⟨⟨true,454⟩,⟨true,309⟩⟩,
        ⟨⟨true,12⟩,⟨false,132⟩⟩, ⟨⟨true,81⟩,⟨false,63⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2049703718437⟩,⟨false,2050148612179⟩⟩, [
        ⟨⟨false,2045300348070⟩,⟨false,2045747999917⟩⟩,
        ⟨⟨true,1666917377⟩,⟨true,1582202240⟩⟩, ⟨⟨false,8781128740⟩,⟨false,8791663524⟩⟩,
        ⟨⟨true,13481701⟩,⟨true,12065618⟩⟩, ⟨⟨false,70140826⟩,⟨false,70330958⟩⟩,
        ⟨⟨true,133628⟩,⟨true,108119⟩⟩, ⟨⟨false,674138⟩,⟨false,677638⟩⟩,
        ⟨⟨true,1548⟩,⟨true,954⟩⟩, ⟨⟨false,7016⟩,⟨false,7239⟩⟩, ⟨⟨true,113⟩,⟨false,84⟩⟩,
        ⟨⟨false,5⟩,⟨false,198⟩⟩, ⟨⟨true,96⟩,⟨false,96⟩⟩], [
        ⟨⟨false,2049703718437⟩,⟨false,2050148612179⟩⟩,
        ⟨⟨true,1673176286⟩,⟨true,1588747257⟩⟩, ⟨⟨false,8816304937⟩,⟨false,8826892476⟩⟩,
        ⟨⟨true,13546606⟩,⟨true,12121905⟩⟩, ⟨⟨false,70479045⟩,⟨false,70670406⟩⟩,
        ⟨⟨true,134341⟩,⟨true,108664⟩⟩, ⟨⟨false,677695⟩,⟨false,681221⟩⟩,
        ⟨⟨true,1560⟩,⟨true,960⟩⟩, ⟨⟨false,7055⟩,⟨false,7279⟩⟩, ⟨⟨true,110⟩,⟨false,84⟩⟩,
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
    ⟨true, ⟨⟨false,956400785040⟩,⟨false,956706692483⟩⟩, [
        ⟨⟨false,952482248769⟩,⟨false,952790460266⟩⟩,
        ⟨⟨true,84858959494⟩,⟨true,84802334269⟩⟩, ⟨⟨false,7811645864⟩,⟨false,7821646113⟩⟩,
        ⟨⟨true,743174574⟩,⟨true,741611502⟩⟩, ⟨⟨false,72256968⟩,⟨false,72483444⟩⟩,
        ⟨⟨true,7227173⟩,⟨true,7195799⟩⟩, ⟨⟨false,729748⟩,⟨false,733995⟩⟩,
        ⟨⟨true,75706⟩,⟨true,75112⟩⟩, ⟨⟨false,7817⟩,⟨false,7921⟩⟩, ⟨⟨true,857⟩,⟨true,806⟩⟩,
        ⟨⟨false,65⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,10⟩⟩], [
        ⟨⟨false,956400785040⟩,⟨false,956706692483⟩⟩,
        ⟨⟨true,85231268103⟩,⟨true,85174224621⟩⟩, ⟨⟨false,7847884553⟩,⟨false,7857960909⟩⟩,
        ⟨⟨true,746795632⟩,⟨true,745220817⟩⟩, ⟨⟨false,72623051⟩,⟨false,72851205⟩⟩,
        ⟨⟨true,7265094⟩,⟨true,7233497⟩⟩, ⟨⟨false,733679⟩,⟨false,737955⟩⟩,
        ⟨⟨true,76123⟩,⟨true,75530⟩⟩, ⟨⟨false,7859⟩,⟨false,7966⟩⟩, ⟨⟨true,860⟩,⟨true,809⟩⟩,
        ⟨⟨false,65⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,10⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,1637832722224⟩,⟨false,1638223106384⟩⟩, [
        ⟨⟨false,1633480982230⟩,⟨false,1633873035629⟩⟩,
        ⟨⟨true,106338529510⟩,⟨true,106253947670⟩⟩, ⟨⟨false,8676607102⟩,⟨false,8689846529⟩⟩,
        ⟨⟨true,782149615⟩,⟨true,780331791⟩⟩, ⟨⟨false,74092866⟩,⟨false,74338170⟩⟩,
        ⟨⟨true,7318814⟩,⟨true,7286065⟩⟩, ⟨⟨false,734284⟩,⟨false,738662⟩⟩,
        ⟨⟨true,75970⟩,⟨true,75327⟩⟩, ⟨⟨false,7810⟩,⟨false,7962⟩⟩, ⟨⟨true,889⟩,⟨true,790⟩⟩,
        ⟨⟨false,49⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,26⟩⟩], [
        ⟨⟨false,1637832722224⟩,⟨false,1638223106384⟩⟩,
        ⟨⟨true,106730313327⟩,⟨true,106645233215⟩⟩, ⟨⟨false,8713765577⟩,⟨false,8727088001⟩⟩,
        ⟨⟨true,785816439⟩,⟨true,783986351⟩⟩, ⟨⟨false,74461230⟩,⟨false,74708253⟩⟩,
        ⟨⟨true,7356856⟩,⟨true,7323880⟩⟩, ⟨⟨false,738220⟩,⟨false,742627⟩⟩,
        ⟨⟨true,76388⟩,⟨true,75745⟩⟩, ⟨⟨false,7852⟩,⟨false,8007⟩⟩, ⟨⟨true,892⟩,⟨true,793⟩⟩,
        ⟨⟨false,49⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,26⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,2072595932111⟩,⟨false,2073048154977⟩⟩, [
        ⟨⟨false,2068031018730⟩,⟨false,2068484883131⟩⟩,
        ⟨⟨true,94856746094⟩,⟨true,94753446352⟩⟩, ⟨⟨false,9102199317⟩,⟨false,9116589350⟩⟩,
        ⟨⟨true,764090800⟩,⟨true,762180416⟩⟩, ⟨⟨false,74917160⟩,⟨false,75169408⟩⟩,
        ⟨⟨true,7279459⟩,⟨true,7246177⟩⟩, ⟨⟨false,736207⟩,⟨false,740654⟩⟩,
        ⟨⟨true,75892⟩,⟨true,75201⟩⟩, ⟨⟨false,7797⟩,⟨false,7997⟩⟩, ⟨⟨true,905⟩,⟨true,758⟩⟩,
        ⟨⟨false,33⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,58⟩⟩], [
        ⟨⟨false,2072595932111⟩,⟨false,2073048154977⟩⟩,
        ⟨⟨true,95239456287⟩,⟨true,95135690524⟩⟩, ⟨⟨false,9139770944⟩,⟨false,9154245926⟩⟩,
        ⟨⟨true,767737882⟩,⟨true,765815073⟩⟩, ⟨⟨false,75286498⟩,⟨false,75540473⟩⟩,
        ⟨⟨true,7317450⟩,⟨true,7283943⟩⟩, ⟨⟨false,740145⟩,⟨false,744624⟩⟩,
        ⟨⟨true,76310⟩,⟨true,75619⟩⟩, ⟨⟨false,7839⟩,⟨false,8042⟩⟩, ⟨⟨true,908⟩,⟨true,761⟩⟩,
        ⟨⟨false,33⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,58⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,2320981251917⟩,⟨false,2321529626847⟩⟩, [
        ⟨⟨false,2315489637950⟩,⟨false,2316039967861⟩⟩,
        ⟨⟨true,73880761231⟩,⟨true,73761484242⟩⟩, ⟨⟨false,10950383484⟩,⟨false,10966601720⟩⟩,
        ⟨⟨true,595295983⟩,⟨true,593167110⟩⟩, ⟨⟨false,90833304⟩,⟨false,91118780⟩⟩,
        ⟨⟨true,5736404⟩,⟨true,5698282⟩⟩, ⟨⟨false,889360⟩,⟨false,894504⟩⟩,
        ⟨⟨true,60402⟩,⟨true,59589⟩⟩, ⟨⟨false,9373⟩,⟨false,9626⟩⟩, ⟨⟨true,763⟩,⟨true,567⟩⟩,
        ⟨⟨false,29⟩,⟨false,223⟩⟩, ⟨⟨true,102⟩,⟨false,90⟩⟩], [
        ⟨⟨false,2320981251917⟩,⟨false,2321529626847⟩⟩,
        ⟨⟨true,74178821187⟩,⟨true,74059087593⟩⟩, ⟨⟨false,10995942353⟩,⟨false,11012242253⟩⟩,
        ⟨⟨true,598168816⟩,⟨true,596026642⟩⟩, ⟨⟨false,91279488⟩,⟨false,91566906⟩⟩,
        ⟨⟨true,5766610⟩,⟨true,5728236⟩⟩, ⟨⟨false,894097⟩,⟨false,899280⟩⟩,
        ⟨⟨true,60735⟩,⟨true,59926⟩⟩, ⟨⟨false,9424⟩,⟨false,9678⟩⟩, ⟨⟨true,766⟩,⟨true,569⟩⟩,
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
        (hz : (⟨⟨false,962072674304⟩,⟨false,979252543488⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 0 bands d0 d1 θ :=
    enclose (p := 0) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,962072674304⟩,⟨false,979252543488⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P0Z28B0
