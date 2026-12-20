import Discharge.CalEarly.P1Z12D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z12B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P1Z12D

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

private def midA : Iv := ⟨⟨false,7122561779433⟩,⟨false,7125823787801⟩⟩
private def halfA : Iv := ⟨⟨false,3664344729359⟩,⟨false,3664384645012⟩⟩
private def midB : Iv := ⟨⟨false,14581078176237⟩,⟨false,14584458378872⟩⟩
private def halfB : Iv := ⟨⟨false,3794171667441⟩,⟨false,3794249946064⟩⟩
private def midDiff : Iv := ⟨⟨true,7458634591073⟩,⟨true,7458516396801⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3704553329368⟩,⟨true,3704491298441⟩⟩,
    ⟨⟨false,128639465965⟩,⟨false,128639559364⟩⟩, ⟨⟨false,428489658⟩,⟨false,428673875⟩⟩,
    ⟨⟨true,20326515⟩,⟨true,20324473⟩⟩, ⟨⟨true,477485⟩,⟨true,477306⟩⟩,
    ⟨⟨false,24006⟩,⟨false,24016⟩⟩, ⟨⟨false,522⟩,⟨false,526⟩⟩, ⟨⟨true,16⟩,⟨true,14⟩⟩,
    ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3704487655035⟩,⟨false,3704557028126⟩⟩,
    ⟨⟨false,129382614813⟩,⟨false,129383321945⟩⟩, ⟨⟨false,813481119⟩,⟨false,813640606⟩⟩,
    ⟨⟨true,15770940⟩,⟨true,15769260⟩⟩, ⟨⟨true,770259⟩,⟨true,770150⟩⟩,
    ⟨⟨false,15079⟩,⟨false,15086⟩⟩, ⟨⟨false,810⟩,⟨false,813⟩⟩, ⟨⟨true,10⟩,⟨true,8⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,925642738271⟩,⟨false,925941078221⟩⟩, [
        ⟨⟨false,921855676098⟩,⟨false,922159185943⟩⟩,
        ⟨⟨true,82066679194⟩,⟨true,81980119308⟩⟩, ⟨⟨false,7543804587⟩,⟨false,7559137149⟩⟩,
        ⟨⟨true,717831420⟩,⟨true,715538633⟩⟩, ⟨⟨false,69663778⟩,⟨false,69981515⟩⟩,
        ⟨⟨true,6975547⟩,⟨true,6933211⟩⟩, ⟨⟨false,702759⟩,⟨false,708302⟩⟩,
        ⟨⟨true,73044⟩,⟨true,72310⟩⟩, ⟨⟨false,7521⟩,⟨false,7645⟩⟩, ⟨⟨true,824⟩,⟨true,771⟩⟩,
        ⟨⟨false,63⟩,⟨false,111⟩⟩, ⟨⟨true,38⟩,⟨false,11⟩⟩], [
        ⟨⟨false,925642738271⟩,⟨false,925941078221⟩⟩,
        ⟨⟨true,82426022655⟩,⟨true,82339202094⟩⟩, ⟨⟨false,7578768067⟩,⟨false,7594172951⟩⟩,
        ⟨⟨true,721323928⟩,⟨true,719018702⟩⟩, ⟨⟨false,70016567⟩,⟨false,70336153⟩⟩,
        ⟨⟨true,7012116⟩,⟨true,6969519⟩⟩, ⟨⟨false,706543⟩,⟨false,712117⟩⟩,
        ⟨⟨true,73450⟩,⟨true,72706⟩⟩, ⟨⟨false,7562⟩,⟨false,7687⟩⟩, ⟨⟨true,829⟩,⟨true,778⟩⟩,
        ⟨⟨false,63⟩,⟨false,111⟩⟩, ⟨⟨true,39⟩,⟨false,11⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1599299555022⟩,⟨false,1599677604419⟩⟩, [
        ⟨⟨false,1595085713721⟩,⟨false,1595469479276⟩⟩,
        ⟨⟨true,103244006185⟩,⟨true,103106644350⟩⟩, ⟨⟨false,8394037049⟩,⟨false,8414022298⟩⟩,
        ⟨⟨true,756184753⟩,⟨true,753552976⟩⟩, ⟨⟨false,71464595⟩,⟨false,71806120⟩⟩,
        ⟨⟨true,7065693⟩,⟨true,7021688⟩⟩, ⟨⟨false,707200⟩,⟨false,712894⟩⟩,
        ⟨⟨true,73305⟩,⟨true,72521⟩⟩, ⟨⟨false,7514⟩,⟨false,7686⟩⟩, ⟨⟨true,856⟩,⟨true,755⟩⟩,
        ⟨⟨false,47⟩,⟨false,143⟩⟩, ⟨⟨true,70⟩,⟨false,27⟩⟩], [
        ⟨⟨false,1599299555022⟩,⟨false,1599677604419⟩⟩,
        ⟨⟨true,103622483762⟩,⟨true,103484799121⟩⟩, ⟨⟨false,8429904120⟩,⟨false,8449968347⟩⟩,
        ⟨⟨true,759722215⟩,⟨true,757077461⟩⟩, ⟨⟨false,71819624⟩,⟨false,72163037⟩⟩,
        ⟨⟨true,7102379⟩,⟨true,7058111⟩⟩, ⟨⟨false,710990⟩,⟨false,716714⟩⟩,
        ⟨⟨true,73711⟩,⟨true,72917⟩⟩, ⟨⟨false,7555⟩,⟨false,7728⟩⟩, ⟨⟨true,861⟩,⟨true,762⟩⟩,
        ⟨⟨false,47⟩,⟨false,143⟩⟩, ⟨⟨true,71⟩,⟨false,27⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2038425205701⟩,⟨false,2038862680558⟩⟩, [
        ⟨⟨false,2033994643420⟩,⟨false,2034438211164⟩⟩,
        ⟨⟨true,91610713716⟩,⟨true,91439191519⟩⟩, ⟨⟨false,8825891340⟩,⟨false,8847877478⟩⟩,
        ⟨⟨true,737847511⟩,⟨true,735075162⟩⟩, ⟨⟨false,72301831⟩,⟨false,72653060⟩⟩,
        ⟨⟨true,7025719⟩,⟨true,6981020⟩⟩, ⟨⟨false,709151⟩,⟨false,714927⟩⟩,
        ⟨⟨true,73225⟩,⟨true,72393⟩⟩, ⟨⟨false,7501⟩,⟨false,7721⟩⟩, ⟨⟨true,872⟩,⟨true,723⟩⟩,
        ⟨⟨false,31⟩,⟨false,175⟩⟩, ⟨⟨true,86⟩,⟨false,59⟩⟩], [
        ⟨⟨false,2038425205701⟩,⟨false,2038862680558⟩⟩,
        ⟨⟨true,91979962152⟩,⟨true,91808157859⟩⟩, ⟨⟨false,8862178701⟩,⟨false,8884245822⟩⟩,
        ⟨⟨true,741364886⟩,⟨true,738579389⟩⟩, ⟨⟨false,72657850⟩,⟨false,73010981⟩⟩,
        ⟨⟨true,7062353⟩,⟨true,7017393⟩⟩, ⟨⟨false,712944⟩,⟨false,718751⟩⟩,
        ⟨⟨true,73631⟩,⟨true,72789⟩⟩, ⟨⟨false,7542⟩,⟨false,7763⟩⟩, ⟨⟨true,877⟩,⟨true,730⟩⟩,
        ⟨⟨false,31⟩,⟨false,175⟩⟩, ⟨⟨true,87⟩,⟨false,59⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2294809012351⟩,⟨false,2295343396512⟩⟩, [
        ⟨⟨false,2289419782090⟩,⟨false,2289961339441⟩⟩,
        ⟨⟨true,69943516038⟩,⟨true,69746443664⟩⟩, ⟨⟨false,10736312619⟩,⟨false,10761705260⟩⟩,
        ⟨⟨true,563264985⟩,⟨true,560062013⟩⟩, ⟨⟨false,88771545⟩,⟨false,89182276⟩⟩,
        ⟨⟨true,5428436⟩,⟨true,5375768⟩⟩, ⟨⟨false,867720⟩,⟨false,874564⟩⟩,
        ⟨⟨true,57186⟩,⟨true,56188⟩⟩, ⟨⟨false,9134⟩,⟨false,9410⟩⟩, ⟨⟨true,725⟩,⟨true,526⟩⟩,
        ⟨⟨false,28⟩,⟨false,220⟩⟩, ⟨⟨true,102⟩,⟨false,91⟩⟩], [
        ⟨⟨false,2294809012351⟩,⟨false,2295343396512⟩⟩,
        ⟨⟨true,70225142662⟩,⟨true,70027833092⟩⟩, ⟨⟨false,10780871416⟩,⟨false,10806341467⟩⟩,
        ⟨⟨true,565980345⟩,⟨true,562762952⟩⟩, ⟨⟨false,89207185⟩,⟨false,89620101⟩⟩,
        ⟨⟨true,5457007⟩,⟨true,5404039⟩⟩, ⟨⟨false,872347⟩,⟨false,879222⟩⟩,
        ⟨⟨true,57504⟩,⟨true,56497⟩⟩, ⟨⟨false,9183⟩,⟨false,9461⟩⟩, ⟨⟨true,728⟩,⟨true,532⟩⟩,
        ⟨⟨false,28⟩,⟨false,221⟩⟩, ⟨⟨true,103⟩,⟨false,91⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
    ⟨true, ⟨⟨false,1930826484890⟩,⟨false,1931794522783⟩⟩, [
        ⟨⟨false,1922486897840⟩,⟨false,1923455403613⟩⟩,
        ⟨⟨true,176215172205⟩,⟨true,175948328034⟩⟩,
        ⟨⟨false,16615795355⟩,⟨false,16661202238⟩⟩, ⟨⟨true,1619045592⟩,⟨true,1612375193⟩⟩,
        ⟨⟨false,160108770⟩,⟨false,161025572⟩⟩, ⟨⟨true,16328942⟩,⟨true,16207273⟩⟩,
        ⟨⟨false,1666900⟩,⟨false,1682740⟩⟩, ⟨⟨true,175758⟩,⟨true,173694⟩⟩,
        ⟨⟨false,18283⟩,⟨false,18576⟩⟩, ⟨⟨true,1997⟩,⟨true,1922⟩⟩,
        ⟨⟨false,185⟩,⟨false,237⟩⟩, ⟨⟨true,51⟩,⟨true,2⟩⟩], [
        ⟨⟨false,1930826484890⟩,⟨false,1931794522783⟩⟩,
        ⟨⟨true,177025609700⟩,⟨true,176757674124⟩⟩,
        ⟨⟨false,16696171582⟩,⟨false,16741812488⟩⟩, ⟨⟨true,1627220393⟩,⟨true,1620512240⟩⟩,
        ⟨⟨false,160945750⟩,⟨false,161868024⟩⟩, ⟨⟨true,16416925⟩,⟨true,16294504⟩⟩,
        ⟨⟨false,1676088⟩,⟨false,1692035⟩⟩, ⟨⟨true,176742⟩,⟨true,174672⟩⟩,
        ⟨⟨false,18385⟩,⟨false,18682⟩⟩, ⟨⟨true,2010⟩,⟨true,1933⟩⟩,
        ⟨⟨false,187⟩,⟨false,239⟩⟩, ⟨⟨true,51⟩,⟨true,2⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,2808492863550⟩,⟨false,2809754946667⟩⟩, [
        ⟨⟨false,2799523576664⟩,⟨false,2800786005730⟩⟩,
        ⟨⟨true,206171046006⟩,⟨true,205808585163⟩⟩,
        ⟨⟨false,17870446657⟩,⟨false,17924185853⟩⟩, ⟨⟨true,1677391857⟩,⟨true,1670110570⟩⟩,
        ⟨⟨false,162904016⟩,⟨false,163863858⟩⟩, ⟨⟨true,16471742⟩,⟨true,16347075⟩⟩,
        ⟨⟨false,1674037⟩,⟨false,1690116⟩⟩, ⟨⟨true,176167⟩,⟨true,174048⟩⟩,
        ⟨⟨false,18284⟩,⟨false,18625⟩⟩, ⟨⟨true,2029⟩,⟨true,1906⟩⟩,
        ⟨⟨false,169⟩,⟨false,269⟩⟩, ⟨⟨true,83⟩,⟨false,14⟩⟩], [
        ⟨⟨false,2808492863550⟩,⟨false,2809754946667⟩⟩,
        ⟨⟨true,207010582169⟩,⟨true,206646908609⟩⟩,
        ⟨⟨false,17952226032⟩,⟨false,18006211524⟩⟩, ⟨⟨true,1685637848⟩,⟨true,1678317819⟩⟩,
        ⟨⟨false,163744592⟩,⟨false,164709978⟩⟩, ⟨⟨true,16559918⟩,⟨true,16434494⟩⟩,
        ⟨⟨false,1683234⟩,⟨false,1699421⟩⟩, ⟨⟨true,177152⟩,⟨true,175026⟩⟩,
        ⟨⟨false,18386⟩,⟨false,18731⟩⟩, ⟨⟨true,2042⟩,⟨true,1917⟩⟩,
        ⟨⟨false,171⟩,⟨false,271⟩⟩, ⟨⟨true,83⟩,⟨false,14⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,3163017148070⟩,⟨false,3164411659398⟩⟩, [
        ⟨⟨false,3153895368622⟩,⟨false,3155290673268⟩⟩,
        ⟨⟨true,197635447061⟩,⟨true,197237828577⟩⟩,
        ⟨⟨false,18174031167⟩,⟨false,18229392308⟩⟩, ⟨⟨true,1664810353⟩,⟨true,1657429517⟩⟩,
        ⟨⟨false,163469914⟩,⟨false,164436459⟩⟩, ⟨⟨true,16444984⟩,⟨true,16319835⟩⟩,
        ⟨⟨false,1675330⟩,⟨false,1691479⟩⟩, ⟨⟨true,176121⟩,⟨true,173953⟩⟩,
        ⟨⟨false,18269⟩,⟨false,18658⟩⟩, ⟨⟨true,2045⟩,⟨true,1874⟩⟩,
        ⟨⟨false,153⟩,⟨false,301⟩⟩, ⟨⟨true,99⟩,⟨false,46⟩⟩], [
        ⟨⟨false,3163017148070⟩,⟨false,3164411659398⟩⟩,
        ⟨⟨true,198468651289⟩,⟨true,198069845968⟩⟩,
        ⟨⟨false,18256095571⟩,⟨false,18311702528⟩⟩, ⟨⟨true,1673042887⟩,⟨true,1665623210⟩⟩,
        ⟨⟨false,164311144⟩,⟨false,165283249⟩⟩, ⟨⟨true,16533127⟩,⟨true,16407222⟩⟩,
        ⟨⟨false,1684529⟩,⟨false,1700784⟩⟩, ⟨⟨true,177106⟩,⟨true,174931⟩⟩,
        ⟨⟨false,18371⟩,⟨false,18764⟩⟩, ⟨⟨true,2058⟩,⟨true,1885⟩⟩,
        ⟨⟨false,155⟩,⟨false,303⟩⟩, ⟨⟨true,99⟩,⟨false,46⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,3290271259274⟩,⟨false,3291753552526⟩⟩, [
        ⟨⟨false,3280692776743⟩,⟨false,3282176541725⟩⟩,
        ⟨⟨true,187105157727⟩,⟨true,186693675182⟩⟩,
        ⟨⟨false,19083834288⟩,⟨false,19141236901⟩⟩, ⟨⟨true,1583145503⟩,⟨true,1575527017⟩⟩,
        ⟨⟨false,171060191⟩,⟨false,172055263⟩⟩, ⟨⟨true,15717520⟩,⟨true,15588660⟩⟩,
        ⟨⟨false,1746910⟩,⟨false,1763567⟩⟩, ⟨⟨true,168932⟩,⟨true,166670⟩⟩,
        ⟨⟨false,18986⟩,⟨false,19427⟩⟩, ⟨⟨true,1991⟩,⟨true,1772⟩⟩,
        ⟨⟨false,141⟩,⟨false,337⟩⟩, ⟨⟨true,115⟩,⟨false,78⟩⟩], [
        ⟨⟨false,3290271259274⟩,⟨false,3291753552526⟩⟩,
        ⟨⟨true,187897372201⟩,⟨true,187484716084⟩⟩,
        ⟨⟨false,19169709877⟩,⟨false,19227358455⟩⟩, ⟨⟨true,1591012552⟩,⟨true,1583355064⟩⟩,
        ⟨⟨false,171937393⟩,⟨false,172938102⟩⟩, ⟨⟨true,15802044⟩,⟨true,15672413⟩⟩,
        ⟨⟨false,1756481⟩,⟨false,1773245⟩⟩, ⟨⟨true,169879⟩,⟨true,167609⟩⟩,
        ⟨⟨false,19092⟩,⟨false,19537⟩⟩, ⟨⟨true,2004⟩,⟨true,1783⟩⟩,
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
        (hz : (⟨⟨true,876173328384⟩,⟨true,858993459200⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 1 bands d0 d1 θ :=
    enclose (p := 1) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,876173328384⟩,⟨true,858993459200⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z12B1
