import Discharge.CalEarly.P1Z94D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z94B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P1Z94D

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

private def midA : Iv := ⟨⟨false,7490178774154⟩,⟨false,7490994374751⟩⟩
private def halfA : Iv := ⟨⟨false,3668757277460⟩,⟨false,3668767306041⟩⟩
private def midB : Iv := ⟨⟨false,14961851723763⟩,⟨false,14962696968963⟩⟩
private def halfB : Iv := ⟨⟨false,3802915672143⟩,⟨false,3802935288175⟩⟩
private def midDiff : Iv := ⟨⟨true,7471702594213⟩,⟨true,7471672949605⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3711610798734⟩,⟨true,3711593622313⟩⟩,
    ⟨⟨false,128649261911⟩,⟨false,128649285691⟩⟩, ⟨⟨false,449181480⟩,⟨false,449227575⟩⟩,
    ⟨⟨true,20098863⟩,⟨true,20098347⟩⟩, ⟨⟨true,496588⟩,⟨true,496539⟩⟩,
    ⟨⟨false,23500⟩,⟨false,23506⟩⟩, ⟨⟨false,540⟩,⟨false,544⟩⟩, ⟨⟨true,15⟩,⟨true,13⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3711594217383⟩,⟨false,3711610207112⟩⟩,
    ⟨⟨false,129460460588⟩,⟨false,129460638447⟩⟩, ⟨⟨false,831419367⟩,⟨false,831459264⟩⟩,
    ⟨⟨true,15586002⟩,⟨true,15585574⟩⟩, ⟨⟨true,781796⟩,⟨true,781765⟩⟩,
    ⟨⟨false,14770⟩,⟨false,14776⟩⟩, ⟨⟨false,826⟩,⟨false,830⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,958087961898⟩,⟨false,958172025283⟩⟩, [
        ⟨⟨false,954162564084⟩,⟨false,954249417493⟩⟩,
        ⟨⟨true,84987894675⟩,⟨true,84956814956⟩⟩, ⟨⟨false,7826278624⟩,⟨false,7833424612⟩⟩,
        ⟨⟨true,744281254⟩,⟨true,743033592⟩⟩, ⟨⟨false,72398203⟩,⟨false,72589867⟩⟩,
        ⟨⟨true,7237595⟩,⟨true,7210086⟩⟩, ⟨⟨false,731216⟩,⟨false,735031⟩⟩,
        ⟨⟨true,75810⟩,⟨true,75265⟩⟩, ⟨⟨false,7832⟩,⟨false,7931⟩⟩, ⟨⟨true,858⟩,⟨true,808⟩⟩,
        ⟨⟨false,65⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,10⟩⟩], [
        ⟨⟨false,958087961898⟩,⟨false,958172025283⟩⟩,
        ⟨⟨true,85360801134⟩,⟨true,85329374997⟩⟩, ⟨⟨false,7862584013⟩,⟨false,7869796862⟩⟩,
        ⟨⟨true,747907941⟩,⟨true,746649661⟩⟩, ⟨⟨false,72764978⟩,⟨false,72958187⟩⟩,
        ⟨⟨true,7275581⟩,⟨true,7247850⟩⟩, ⟨⟨false,735151⟩,⟨false,738998⟩⟩,
        ⟨⟨true,76228⟩,⟨true,75682⟩⟩, ⟨⟨false,7877⟩,⟨false,7978⟩⟩, ⟨⟨true,862⟩,⟨true,811⟩⟩,
        ⟨⟨false,65⟩,⟨false,115⟩⟩, ⟨⟨true,39⟩,⟨false,10⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1639942056552⟩,⟨false,1640055531929⟩⟩, [
        ⟨⟨false,1635583183859⟩,⟨false,1635698744706⟩⟩,
        ⟨⟨true,106478813341⟩,⟨true,106425738277⟩⟩, ⟨⟨false,8692018558⟩,⟨false,8702069689⟩⟩,
        ⟨⟨true,783274493⟩,⟨true,781790959⟩⟩, ⟨⟨false,74235928⟩,⟨false,74445352⟩⟩,
        ⟨⟨true,7329269⟩,⟨true,7300444⟩⟩, ⟨⟨false,735756⟩,⟨false,739698⟩⟩,
        ⟨⟨true,76074⟩,⟨true,75480⟩⟩, ⟨⟨false,7825⟩,⟨false,7972⟩⟩, ⟨⟨true,890⟩,⟨true,792⟩⟩,
        ⟨⟨false,49⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,26⟩⟩], [
        ⟨⟨false,1639942056552⟩,⟨false,1640055531929⟩⟩,
        ⟨⟨true,106871208894⟩,⟨true,106817707281⟩⟩, ⟨⟨false,8729244435⟩,⟨false,8739369208⟩⟩,
        ⟨⟨true,786946977⟩,⟨true,785452305⟩⟩, ⟨⟨false,74604987⟩,⟨false,74815992⟩⟩,
        ⟨⟨true,7367373⟩,⟨true,7338326⟩⟩, ⟨⟨false,739698⟩,⟨false,743672⟩⟩,
        ⟨⟨true,76493⟩,⟨true,75897⟩⟩, ⟨⟨false,7870⟩,⟨false,8019⟩⟩, ⟨⟨true,894⟩,⟨true,795⟩⟩,
        ⟨⟨false,49⟩,⟨false,147⟩⟩, ⟨⟨true,71⟩,⟨false,26⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2074502394531⟩,⟨false,2074647410476⟩⟩, [
        ⟨⟨false,2069930507845⟩,⟨false,2070077542270⟩⟩,
        ⟨⟨true,95002193161⟩,⟨true,94933923406⟩⟩, ⟨⟨false,9117419376⟩,⟨false,9128445107⟩⟩,
        ⟨⟨true,765223075⟩,⟨true,763656318⟩⟩, ⟨⟨false,75059937⟩,⟨false,75275791⟩⟩,
        ⟨⟨true,7289924⟩,⟨true,7260596⟩⟩, ⟨⟨false,737678⟩,⟨false,741689⟩⟩,
        ⟨⟨true,75996⟩,⟨true,75354⟩⟩, ⟨⟨false,7812⟩,⟨false,8007⟩⟩, ⟨⟨true,906⟩,⟨true,760⟩⟩,
        ⟨⟨false,33⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,58⟩⟩], [
        ⟨⟨false,2074502394531⟩,⟨false,2074647410476⟩⟩,
        ⟨⟨true,95385521189⟩,⟨true,95316857006⟩⟩, ⟨⟨false,9155058162⟩,⟨false,9166159428⟩⟩,
        ⟨⟨true,768875823⟩,⟨true,767297781⟩⟩, ⟨⟨false,75429968⟩,⟨false,75647415⟩⟩,
        ⟨⟨true,7327978⟩,⟨true,7298428⟩⟩, ⟨⟨false,741622⟩,⟨false,745665⟩⟩,
        ⟨⟨true,76415⟩,⟨true,75771⟩⟩, ⟨⟨false,7857⟩,⟨false,8054⟩⟩, ⟨⟨true,910⟩,⟨true,763⟩⟩,
        ⟨⟨false,33⟩,⟨false,179⟩⟩, ⟨⟨true,87⟩,⟨false,58⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2322519418340⟩,⟨false,2322705342925⟩⟩, [
        ⟨⟨false,2317022289926⟩,⟨false,2317210652726⟩⟩,
        ⟨⟨true,74056938826⟩,⟨true,73978930464⟩⟩, ⟨⟨false,10962924183⟩,⟨false,10975101835⟩⟩,
        ⟨⟨true,596670066⟩,⟨true,594957638⟩⟩, ⟨⟨false,90953601⟩,⟨false,91194834⟩⟩,
        ⟨⟨true,5749004⟩,⟨true,5715699⟩⟩, ⟨⟨false,890623⟩,⟨false,895238⟩⟩,
        ⟨⟨true,60527⟩,⟨true,59773⟩⟩, ⟨⟨false,9385⟩,⟨false,9633⟩⟩, ⟨⟨true,764⟩,⟨true,569⟩⟩,
        ⟨⟨false,29⟩,⟨false,223⟩⟩, ⟨⟨true,102⟩,⟨false,90⟩⟩], [
        ⟨⟨false,2322519418340⟩,⟨false,2322705342925⟩⟩,
        ⟨⟨true,74355748167⟩,⟨true,74277370542⟩⟩, ⟨⟨false,11008537984⟩,⟨false,11020785874⟩⟩,
        ⟨⟨true,599549725⟩,⟨true,597825390⟩⟩, ⟨⟨false,91400367⟩,⟨false,91643370⟩⟩,
        ⟨⟨true,5779292⟩,⟨true,5745732⟩⟩, ⟨⟨false,895365⟩,⟨false,900017⟩⟩,
        ⟨⟨true,60861⟩,⟨true,60106⟩⟩, ⟨⟨false,9441⟩,⟨false,9688⟩⟩, ⟨⟨true,768⟩,⟨true,572⟩⟩,
        ⟨⟨false,29⟩,⟨false,223⟩⟩, ⟨⟨true,103⟩,⟨false,90⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
    ⟨true, ⟨⟨false,2009629017998⟩,⟨false,2010118797698⟩⟩, [
        ⟨⟨false,2000919403416⟩,⟨false,2001402904910⟩⟩,
        ⟨⟨true,183684545681⟩,⟨true,183552439636⟩⟩,
        ⟨⟨false,17370914380⟩,⟨false,17395803824⟩⟩, ⟨⟨true,1692912517⟩,⟨true,1688929859⟩⟩,
        ⟨⟨false,168007402⟩,⟨false,168592944⟩⟩, ⟨⟨true,17116342⟩,⟨true,17034316⟩⟩,
        ⟨⟨false,1754565⟩,⟨false,1765743⟩⟩, ⟨⟨true,184600⟩,⟨true,183083⟩⟩,
        ⟨⟨false,19297⟩,⟨false,19527⟩⟩, ⟨⟨true,2102⟩,⟨true,2035⟩⟩,
        ⟨⟨false,198⟩,⟨false,248⟩⟩, ⟨⟨true,52⟩,⟨true,3⟩⟩], [
        ⟨⟨false,2009629017998⟩,⟨false,2010118797698⟩⟩,
        ⟨⟨true,184532819428⟩,⟨true,184399363518⟩⟩,
        ⟨⟨false,17455173136⟩,⟨false,17480286074⟩⟩, ⟨⟨true,1701489851⟩,⟨true,1697473901⟩⟩,
        ⟨⟨false,168887557⟩,⟨false,169477803⟩⟩, ⟨⟨true,17208846⟩,⟨true,17126174⟩⟩,
        ⟨⟨false,1764258⟩,⟨false,1775519⟩⟩, ⟨⟨true,185641⟩,⟨true,184113⟩⟩,
        ⟨⟨false,19407⟩,⟨false,19638⟩⟩, ⟨⟨true,2115⟩,⟨true,2046⟩⟩,
        ⟨⟨false,199⟩,⟨false,248⟩⟩, ⟨⟨true,52⟩,⟨true,3⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,2900348618506⟩,⟨false,2901062124800⟩⟩, [
        ⟨⟨false,2890995558500⟩,⟨false,2891701227978⟩⟩,
        ⟨⟨true,214216138299⟩,⟨true,214032779580⟩⟩,
        ⟨⟨false,18655928419⟩,⟨false,18686241686⟩⟩, ⟨⟨true,1752632090⟩,⟨true,1748217029⟩⟩,
        ⟨⟨false,170884250⟩,⟨false,171502131⟩⟩, ⟨⟨true,17262886⟩,⟨true,17178497⟩⟩,
        ⟨⟨false,1761941⟩,⟨false,1773320⟩⟩, ⟨⟨true,185020⟩,⟨true,183450⟩⟩,
        ⟨⟨false,19298⟩,⟨false,19576⟩⟩, ⟨⟨true,2134⟩,⟨true,2019⟩⟩,
        ⟨⟨false,182⟩,⟨false,280⟩⟩, ⟨⟨true,84⟩,⟨false,13⟩⟩], [
        ⟨⟨false,2900348618506⟩,⟨false,2901062124800⟩⟩,
        ⟨⟨true,215094258561⟩,⟨true,214909396667⟩⟩,
        ⟨⟨false,18741628370⟩,⟨false,18772177625⟩⟩, ⟨⟨true,1761282624⟩,⟨true,1756833328⟩⟩,
        ⟨⟨false,171768108⟩,⟨false,172390768⟩⟩, ⟨⟨true,17355590⟩,⟨true,17270545⟩⟩,
        ⟨⟨false,1771645⟩,⟨false,1783106⟩⟩, ⟨⟨true,186062⟩,⟨true,184481⟩⟩,
        ⟨⟨false,19408⟩,⟨false,19687⟩⟩, ⟨⟨true,2147⟩,⟨true,2030⟩⟩,
        ⟨⟨false,183⟩,⟨false,280⟩⟩, ⟨⟨true,84⟩,⟨false,13⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,3251014712840⟩,⟨false,3251839469675⟩⟩, [
        ⟨⟨false,3241512277966⟩,⟨false,3242329251127⟩⟩,
        ⟨⟨true,205814846432⟩,⟨true,205614461581⟩⟩,
        ⟨⟨false,18954113662⟩,⟨false,18985171064⟩⟩, ⟨⟨true,1740287153⟩,⟨true,1735820167⟩⟩,
        ⟨⟨false,171439215⟩,⟨false,172061154⟩⟩, ⟨⟨true,17236651⟩,⟨true,17151929⟩⟩,
        ⟨⟨false,1763207⟩,⟨false,1774648⟩⟩, ⟨⟨true,184974⟩,⟨true,183356⟩⟩,
        ⟨⟨false,19283⟩,⟨false,19609⟩⟩, ⟨⟨true,2150⟩,⟨true,1987⟩⟩,
        ⟨⟨false,166⟩,⟨false,312⟩⟩, ⟨⟨true,100⟩,⟨false,45⟩⟩], [
        ⟨⟨false,3251014712840⟩,⟨false,3251839469675⟩⟩,
        ⟨⟨true,206686768572⟩,⟨true,206484899293⟩⟩,
        ⟨⟨false,19040092621⟩,⟨false,19071385312⟩⟩, ⟨⟨true,1748924518⟩,⟨true,1744423218⟩⟩,
        ⟨⟨false,172323718⟩,⟨false,172950441⟩⟩, ⟨⟨true,17329320⟩,⟨true,17243942⟩⟩,
        ⟨⟨false,1772914⟩,⟨false,1784434⟩⟩, ⟨⟨true,186016⟩,⟨true,184387⟩⟩,
        ⟨⟨false,19393⟩,⟨false,19720⟩⟩, ⟨⟨true,2163⟩,⟨true,1998⟩⟩,
        ⟨⟨false,167⟩,⟨false,312⟩⟩, ⟨⟨true,100⟩,⟨false,45⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,3373635650329⟩,⟨false,3374516964272⟩⟩, [
        ⟨⟨false,3363694365529⟩,⟨false,3364568173221⟩⟩,
        ⟨⟨true,195676390206⟩,⟨true,195471313934⟩⟩,
        ⟨⟨false,19829338562⟩,⟨false,19861136715⟩⟩, ⟨⟨true,1661783393⟩,⟨true,1657237680⟩⟩,
        ⟨⟨false,178731450⟩,⟨false,179363281⟩⟩, ⟨⟨true,16538040⟩,⟨true,16451767⟩⟩,
        ⟨⟨false,1831931⟩,⟨false,1843630⟩⟩, ⟨⟨true,178073⟩,⟨true,176390⟩⟩,
        ⟨⟨false,19970⟩,⟨false,20347⟩⟩, ⟨⟨true,2100⟩,⟨true,1888⟩⟩,
        ⟨⟨false,153⟩,⟨false,347⟩⟩, ⟨⟨true,116⟩,⟨false,77⟩⟩], [
        ⟨⟨false,3373635650329⟩,⟨false,3374516964272⟩⟩,
        ⟨⟨true,196508951468⟩,⟨true,196302394268⟩⟩,
        ⟨⟨false,19918975151⟩,⟨false,19951007755⟩⟩, ⟨⟨true,1670070136⟩,⟨true,1665490230⟩⟩,
        ⟨⟨false,179650462⟩,⟨false,180287091⟩⟩, ⟨⟨true,16627238⟩,⟨true,16540299⟩⟩,
        ⟨⟨false,1841993⟩,⟨false,1853774⟩⟩, ⟨⟨true,179079⟩,⟨true,177384⟩⟩,
        ⟨⟨false,20083⟩,⟨false,20460⟩⟩, ⟨⟨true,2111⟩,⟨true,1898⟩⟩,
        ⟨⟨false,154⟩,⟨false,347⟩⟩, ⟨⟨true,116⟩,⟨false,77⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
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
        (hz : (⟨⟨false,1060856922112⟩,⟨false,1065151889408⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 1 bands d0 d1 θ :=
    enclose (p := 1) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,1060856922112⟩,⟨false,1065151889408⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z94B1
