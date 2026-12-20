import Discharge.CalEarly.P1Z28D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z28B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P1Z28D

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

private def midA : Iv := ⟨⟨false,7226852410882⟩,⟨false,7230113311113⟩⟩
private def halfA : Iv := ⟨⟨false,3665574830034⟩,⟨false,3665614187090⟩⟩
private def midB : Iv := ⟨⟨false,14689059899876⟩,⟨false,14692437915851⟩⟩
private def halfB : Iv := ⟨⟨false,3796632658955⟩,⟨false,3796710417653⟩⟩
private def midDiff : Iv := ⟨⟨true,7462324604741⟩,⟨true,7462207488992⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3706548060744⟩,⟨true,3706485491694⟩⟩,
    ⟨⟨false,128642064476⟩,⟨false,128642153240⟩⟩, ⟨⟨false,434378214⟩,⟨false,434562038⟩⟩,
    ⟨⟨true,20262392⟩,⟨true,20260362⟩⟩, ⟨⟨true,483004⟩,⟨true,482826⟩⟩,
    ⟨⟨false,23863⟩,⟨false,23872⟩⟩, ⟨⟨false,528⟩,⟨false,532⟩⟩, ⟨⟨true,16⟩,⟨true,14⟩⟩,
    ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3706484157343⟩,⟨false,3706549450419⟩⟩,
    ⟨⟨false,129404234489⟩,⟨false,129404929678⟩⟩, ⟨⟨false,818580998⟩,⟨false,818740268⟩⟩,
    ⟨⟨true,15717707⟩,⟨true,15716046⟩⟩, ⟨⟨true,773561⟩,⟨true,773453⟩⟩,
    ⟨⟨false,14989⟩,⟨false,14996⟩⟩, ⟨⟨false,814⟩,⟨false,817⟩⟩, ⟨⟨true,10⟩,⟨true,8⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,934719811896⟩,⟨false,935020183985⟩⟩, [
        ⟨⟨false,930893043838⟩,⟨false,931198701470⟩⟩,
        ⟨⟨true,82900686299⟩,⟨true,82812497460⟩⟩, ⟨⟨false,7622766113⟩,⟨false,7638383902⟩⟩,
        ⟨⟨true,725556323⟩,⟨true,723222054⟩⟩, ⟨⟨false,70427695⟩,⟨false,70751030⟩⟩,
        ⟨⟨true,7053610⟩,⟨true,7010540⟩⟩, ⟨⟨false,710705⟩,⟨false,716340⟩⟩,
        ⟨⟨true,73886⟩,⟨true,73133⟩⟩, ⟨⟨false,7608⟩,⟨false,7733⟩⟩, ⟨⟨true,834⟩,⟨true,782⟩⟩,
        ⟨⟨false,63⟩,⟨false,112⟩⟩, ⟨⟨true,39⟩,⟨false,11⟩⟩], [
        ⟨⟨false,934719811896⟩,⟨false,935020183985⟩⟩,
        ⟨⟨true,83263893402⟩,⟨true,83175440215⟩⟩, ⟨⟨false,7658113391⟩,⟨false,7673804620⟩⟩,
        ⟨⟨true,729087877⟩,⟨true,726740976⟩⟩, ⟨⟨false,70784470⟩,⟨false,71109693⟩⟩,
        ⟨⟨true,7090597⟩,⟨true,7047264⟩⟩, ⟨⟨false,714535⟩,⟨false,720201⟩⟩,
        ⟨⟨true,74295⟩,⟨true,73536⟩⟩, ⟨⟨false,7650⟩,⟨false,7776⟩⟩, ⟨⟨true,837⟩,⟨true,787⟩⟩,
        ⟨⟨false,64⟩,⟨false,113⟩⟩, ⟨⟨true,39⟩,⟨false,11⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1610686483863⟩,⟨false,1611067798008⟩⟩, [
        ⟨⟨false,1606430808385⟩,⟨false,1606817812979⟩⟩,
        ⟨⟨true,104175213305⟩,⟨true,104035513849⟩⟩, ⟨⟨false,8477367386⟩,⟨false,8497690864⟩⟩,
        ⟨⟨true,764122595⟩,⟨true,761445660⟩⟩, ⟨⟨false,72238902⟩,⟨false,72586273⟩⟩,
        ⟨⟨true,7144301⟩,⟨true,7099549⟩⟩, ⟨⟨false,715175⟩,⟨false,720959⟩⟩,
        ⟨⟨true,74147⟩,⟨true,73346⟩⟩, ⟨⟨false,7601⟩,⟨false,7774⟩⟩, ⟨⟨true,866⟩,⟨true,766⟩⟩,
        ⟨⟨false,47⟩,⟨false,144⟩⟩, ⟨⟨true,71⟩,⟨false,27⟩⟩], [
        ⟨⟨false,1610686483863⟩,⟨false,1611067798008⟩⟩,
        ⟨⟨true,104557660477⟩,⟨true,104417633866⟩⟩, ⟨⟨false,8513623474⟩,⟨false,8534027131⟩⟩,
        ⟨⟨true,767699377⟩,⟨true,765009260⟩⟩, ⟨⟨false,72597932⟩,⟨false,72947230⟩⟩,
        ⟨⟨true,7181405⟩,⟨true,7136388⟩⟩, ⟨⟨false,719012⟩,⟨false,724826⟩⟩,
        ⟨⟨true,74556⟩,⟨true,73749⟩⟩, ⟨⟨false,7643⟩,⟨false,7817⟩⟩, ⟨⟨true,869⟩,⟨true,771⟩⟩,
        ⟨⟨false,48⟩,⟨false,145⟩⟩, ⟨⟨true,71⟩,⟨false,27⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2048503266070⟩,⟨false,2048944686339⟩⟩, [
        ⟨⟨false,2044031936075⟩,⟨false,2044479429744⟩⟩,
        ⟨⟨true,92592265811⟩,⟨true,92418207552⟩⟩, ⟨⟨false,8907083595⟩,⟨false,8929408181⟩⟩,
        ⟨⟨true,745883323⟩,⟨true,743066022⟩⟩, ⟨⟨false,73071437⟩,⟨false,73428494⟩⟩,
        ⟨⟨true,7104562⟩,⟨true,7059115⟩⟩, ⟨⟨false,717115⟩,⟨false,722981⟩⟩,
        ⟨⟨true,74068⟩,⟨true,73218⟩⟩, ⟨⟨false,7588⟩,⟨false,7809⟩⟩, ⟨⟨true,882⟩,⟨true,734⟩⟩,
        ⟨⟨false,31⟩,⟨false,176⟩⟩, ⟨⟨true,87⟩,⟨false,59⟩⟩], [
        ⟨⟨false,2048503266070⟩,⟨false,2048944686339⟩⟩,
        ⟨⟨true,92965532994⟩,⟨true,92791188118⟩⟩, ⟨⟨false,8943757625⟩,⟨false,8966164375⟩⟩,
        ⟨⟨true,749440134⟩,⟨true,746609480⟩⟩, ⟨⟨false,73431451⟩,⟨false,73790446⟩⟩,
        ⟨⟨true,7141615⟩,⟨true,7095903⟩⟩, ⟨⟨false,720955⟩,⟨false,726850⟩⟩,
        ⟨⟨true,74477⟩,⟨true,73621⟩⟩, ⟨⟨false,7630⟩,⟨false,7852⟩⟩, ⟨⟨true,885⟩,⟨true,739⟩⟩,
        ⟨⟨false,32⟩,⟨false,177⟩⟩, ⟨⟨true,87⟩,⟨false,59⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2302471436257⟩,⟨false,2303009473353⟩⟩, [
        ⟨⟨false,2297051101948⟩,⟨false,2297596296145⟩⟩,
        ⟨⟨true,71136696412⟩,⟨true,70937195187⟩⟩, ⟨⟨false,10798221002⟩,⟨false,10823946123⟩⟩,
        ⟨⟨true,573113190⟩,⟨true,569867186⟩⟩, ⟨⟨false,89366123⟩,⟨false,89782316⟩⟩,
        ⟨⟨true,5524578⟩,⟨true,5471218⟩⟩, ⟨⟨false,873941⟩,⟨false,880867⟩⟩,
        ⟨⟨true,58206⟩,⟨true,57195⟩⟩, ⟨⟨false,9202⟩,⟨false,9479⟩⟩, ⟨⟨true,736⟩,⟨true,539⟩⟩,
        ⟨⟨false,28⟩,⟨false,221⟩⟩, ⟨⟨true,103⟩,⟨false,91⟩⟩], [
        ⟨⟨false,2302471436257⟩,⟨false,2303009473353⟩⟩,
        ⟨⟨true,71423250811⟩,⟨true,71223507507⟩⟩, ⟨⟨false,10843078601⟩,⟨false,10868882391⟩⟩,
        ⟨⟨true,575876628⟩,⟨true,572616086⟩⟩, ⟨⟨false,89804883⟩,⟨false,90223286⟩⟩,
        ⟨⟨true,5553659⟩,⟨true,5499992⟩⟩, ⟨⟨false,878602⟩,⟨false,885563⟩⟩,
        ⟨⟨true,58529⟩,⟨true,57509⟩⟩, ⟨⟨false,9253⟩,⟨false,9530⟩⟩, ⟨⟨true,738⟩,⟨true,544⟩⟩,
        ⟨⟨false,29⟩,⟨false,222⟩⟩, ⟨⟨true,103⟩,⟨false,91⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
    ⟨true, ⟨⟨false,1952798294485⟩,⟨false,1953784437117⟩⟩, [
        ⟨⟨false,1944355893048⟩,⟨false,1945341773057⟩⟩,
        ⟨⟨true,178308415648⟩,⟨true,178044592404⟩⟩,
        ⟨⟨false,16821937015⟩,⟨false,16866718823⟩⟩, ⟨⟨true,1639679394⟩,⟨true,1633094283⟩⟩,
        ⟨⟨false,162229822⟩,⟨false,163136468⟩⟩, ⟨⟨true,16548300⟩,⟨true,16427757⟩⟩,
        ⟨⟨false,1690109⟩,⟨false,1705837⟩⟩, ⟨⟨true,178212⟩,⟨true,176160⟩⟩,
        ⟨⟨false,18546⟩,⟨false,18839⟩⟩, ⟨⟨true,2030⟩,⟨true,1953⟩⟩,
        ⟨⟨false,189⟩,⟨false,240⟩⟩, ⟨⟨true,51⟩,⟨true,2⟩⟩], [
        ⟨⟨false,1952798294485⟩,⟨false,1953784437117⟩⟩,
        ⟨⟨true,179129245906⟩,⟨true,178864277349⟩⟩,
        ⟨⟨false,16903372088⟩,⟨false,16948392004⟩⟩, ⟨⟨true,1647964634⟩,⟨true,1641341432⟩⟩,
        ⟨⟨false,163078396⟩,⟨false,163990547⟩⟩, ⟨⟨true,16637524⟩,⟨true,16516221⟩⟩,
        ⟨⟨false,1699435⟩,⟨false,1715261⟩⟩, ⟨⟨true,179220⟩,⟨true,177153⟩⟩,
        ⟨⟨false,18652⟩,⟨false,18948⟩⟩, ⟨⟨true,2041⟩,⟨true,1966⟩⟩,
        ⟨⟨false,191⟩,⟨false,242⟩⟩, ⟨⟨true,51⟩,⟨true,2⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,2834134320836⟩,⟨false,2835419508658⟩⟩, [
        ⟨⟨false,2825058397234⟩,⟨false,2826343079319⟩⟩,
        ⟨⟨true,208426020136⟩,⟨true,208069053691⟩⟩,
        ⟨⟨false,18084426914⟩,⟨false,18137385484⟩⟩, ⟨⟨true,1698408706⟩,⟨true,1691221678⟩⟩,
        ⟨⟨false,165045283⟩,⟨false,165994470⟩⟩, ⟨⟨true,16692139⟩,⟨true,16568625⟩⟩,
        ⟨⟨false,1697303⟩,⟨false,1713268⟩⟩, ⟨⟨true,178626⟩,⟨true,176516⟩⟩,
        ⟨⟨false,18547⟩,⟨false,18888⟩⟩, ⟨⟨true,2062⟩,⟨true,1937⟩⟩,
        ⟨⟨false,173⟩,⟨false,272⟩⟩, ⟨⟨true,83⟩,⟨false,14⟩⟩], [
        ⟨⟨false,2834134320836⟩,⟨false,2835419508658⟩⟩,
        ⟨⟨true,209276144799⟩,⟨true,208917908065⟩⟩,
        ⟨⟨false,18167275071⟩,⟨false,18220484132⟩⟩, ⟨⟨true,1706765666⟩,⟨true,1699539553⟩⟩,
        ⟨⟨false,165897476⟩,⟨false,166852244⟩⟩, ⟨⟨true,16781555⟩,⟨true,16657277⟩⟩,
        ⟨⟨false,1706640⟩,⟨false,1722702⟩⟩, ⟨⟨true,179634⟩,⟨true,177510⟩⟩,
        ⟨⟨false,18653⟩,⟨false,18997⟩⟩, ⟨⟨true,2073⟩,⟨true,1950⟩⟩,
        ⟨⟨false,175⟩,⟨false,274⟩⟩, ⟨⟨true,83⟩,⟨false,14⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,3187553318588⟩,⟨false,3188972181235⟩⟩, [
        ⟨⟨false,3178325702029⟩,⟨false,3179744474263⟩⟩,
        ⟨⟨true,199928566737⟩,⟨true,199537791572⟩⟩,
        ⟨⟨false,18386479401⟩,⟨false,18440991250⟩⟩, ⟨⟨true,1685894221⟩,⟨true,1678611603⟩⟩,
        ⟨⟨false,165608085⟩,⟨false,166563756⟩⟩, ⟨⟨true,16665528⟩,⟨true,16541545⟩⟩,
        ⟨⟨false,1698589⟩,⟨false,1714622⟩⟩, ⟨⟨true,178580⟩,⟨true,176422⟩⟩,
        ⟨⟨false,18532⟩,⟨false,18921⟩⟩, ⟨⟨true,2078⟩,⟨true,1905⟩⟩,
        ⟨⟨false,157⟩,⟨false,304⟩⟩, ⟨⟨true,99⟩,⟨false,46⟩⟩], [
        ⟨⟨false,3187553318588⟩,⟨false,3188972181235⟩⟩,
        ⟨⟨true,200772394358⟩,⟨true,200380374028⟩⟩,
        ⟨⟨false,18469611080⟩,⟨false,18524372746⟩⟩, ⟨⟨true,1694237797⟩,⟨true,1686915999⟩⟩,
        ⟨⟨false,166460934⟩,⟨false,167422193⟩⟩, ⟨⟨true,16754910⟩,⟨true,16630163⟩⟩,
        ⟨⟨false,1707927⟩,⟨false,1724056⟩⟩, ⟨⟨true,179588⟩,⟨true,177416⟩⟩,
        ⟨⟨false,18638⟩,⟨false,19030⟩⟩, ⟨⟨true,2089⟩,⟨true,1918⟩⟩,
        ⟨⟨false,159⟩,⟨false,306⟩⟩, ⟨⟨true,99⟩,⟨false,46⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,3313469432086⟩,⟨false,3314975835883⟩⟩, [
        ⟨⟨false,3303790158121⟩,⟨false,3305297104941⟩⟩,
        ⟨⟨true,189511375965⟩,⟨true,189107361817⟩⟩,
        ⟨⟨false,19286306618⟩,⟨false,19342762370⟩⟩, ⟨⟨true,1605140972⟩,⟨true,1597633066⟩⟩,
        ⟨⟨false,173112448⟩,⟨false,174095125⟩⟩, ⟨⟨true,15946379⟩,⟨true,15818867⟩⟩,
        ⟨⟨false,1769347⟩,⟨false,1785866⟩⟩, ⟨⟨true,171473⟩,⟨true,169224⟩⟩,
        ⟨⟨false,19240⟩,⟨false,19681⟩⟩, ⟨⟨true,2025⟩,⟨true,1803⟩⟩,
        ⟨⟨false,145⟩,⟨false,340⟩⟩, ⟨⟨true,115⟩,⟨false,78⟩⟩], [
        ⟨⟨false,3313469432086⟩,⟨false,3314975835883⟩⟩,
        ⟨⟨true,190314674743⟩,⟨true,189909426754⟩⟩,
        ⟨⟨false,19373206034⟩,⟨false,19429911771⟩⟩, ⟨⟨true,1613123272⟩,⟨true,1605576033⟩⟩,
        ⟨⟨false,174000856⟩,⟨false,174989187⟩⟩, ⟨⟨true,16032184⟩,⟨true,15903897⟩⟩,
        ⟨⟨false,1779051⟩,⟨false,1795667⟩⟩, ⟨⟨true,172444⟩,⟨true,170181⟩⟩,
        ⟨⟨false,19350⟩,⟨false,19794⟩⟩, ⟨⟨true,2035⟩,⟨true,1816⟩⟩,
        ⟨⟨false,147⟩,⟨false,342⟩⟩, ⟨⟨true,115⟩,⟨false,78⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
        (hz : (⟨⟨true,326417514496⟩,⟨true,309237645312⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 1 bands d0 d1 θ :=
    enclose (p := 1) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,326417514496⟩,⟨true,309237645312⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z28B1
