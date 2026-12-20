import Discharge.CalEarly.P1Z1D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z1B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P1Z1D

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

private def midA : Iv := ⟨⟨false,7083463013772⟩,⟨false,7085094230116⟩⟩
private def halfA : Iv := ⟨⟨false,3663888594554⟩,⟨false,3663908659354⟩⟩
private def midB : Iv := ⟨⟨false,14540605209472⟩,⟨false,14542295729801⟩⟩
private def halfB : Iv := ⟨⟨false,3793253601140⟩,⟨false,3793292840338⟩⟩
private def midDiff : Iv := ⟨⟨true,7457201499688⟩,⟨true,7457142195696⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3703778857162⟩,⟨true,3703747923832⟩⟩,
    ⟨⟨false,128638532334⟩,⟨false,128638579954⟩⟩, ⟨⟨false,426278233⟩,⟨false,426370422⟩⟩,
    ⟨⟨true,20350443⟩,⟨true,20349414⟩⟩, ⟨⟨true,475316⟩,⟨true,475223⟩⟩,
    ⟨⟨false,24062⟩,⟨false,24069⟩⟩, ⟨⟨false,520⟩,⟨false,524⟩⟩, ⟨⟨true,16⟩,⟨true,14⟩⟩,
    ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3703745673696⟩,⟨false,3703781121138⟩⟩,
    ⟨⟨false,129374616508⟩,⟨false,129374972381⟩⟩, ⟨⟨false,811566829⟩,⟨false,811646619⟩⟩,
    ⟨⟨true,15791050⟩,⟨true,15790202⟩⟩, ⟨⟨true,768967⟩,⟨true,768910⟩⟩,
    ⟨⟨false,15113⟩,⟨false,15120⟩⟩, ⟨⟨false,808⟩,⟨false,812⟩⟩, ⟨⟨true,10⟩,⟨true,8⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,922265976387⟩,⟨false,922421450749⟩⟩, [
        ⟨⟨false,918498274666⟩,⟨false,918657192285⟩⟩,
        ⟨⟨true,81691994985⟩,⟨true,81645167705⟩⟩, ⟨⟨false,7509898246⟩,⟨false,7519258550⟩⟩,
        ⟨⟨true,713571113⟩,⟨true,712053573⟩⟩, ⟨⟨false,69300281⟩,⟨false,69522945⟩⟩,
        ⟨⟨true,6925758⟩,⟨true,6894792⟩⟩, ⟨⟨false,698648⟩,⟨false,702848⟩⟩,
        ⟨⟨true,72445⟩,⟨true,71863⟩⟩, ⟨⟨false,7472⟩,⟨false,7577⟩⟩, ⟨⟨true,818⟩,⟨true,768⟩⟩,
        ⟨⟨false,62⟩,⟨false,111⟩⟩, ⟨⟨true,37⟩,⟨false,11⟩⟩], [
        ⟨⟨false,922265976387⟩,⟨false,922421450749⟩⟩,
        ⟨⟨true,82049418648⟩,⟨true,82002286869⟩⟩, ⟨⟨false,7544658903⟩,⟨false,7554084991⟩⟩,
        ⟨⟨true,717040663⟩,⟨true,715512373⟩⟩, ⟨⟨false,69650806⟩,⟨false,69875048⟩⟩,
        ⟨⟨true,6962046⟩,⟨true,6930855⟩⟩, ⟨⟨false,702409⟩,⟨false,706636⟩⟩,
        ⟨⟨true,72842⟩,⟨true,72261⟩⟩, ⟨⟨false,7513⟩,⟨false,7620⟩⟩, ⟨⟨true,823⟩,⟨true,771⟩⟩,
        ⟨⟨false,62⟩,⟨false,111⟩⟩, ⟨⟨true,37⟩,⟨false,11⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1595060074769⟩,⟨false,1595258664058⟩⟩, [
        ⟨⟨false,1590867580628⟩,⟨false,1591069641986⟩⟩,
        ⟨⟨true,102793732237⟩,⟨true,102716806283⟩⟩, ⟨⟨false,8357316916⟩,⟨false,8370050466⟩⟩,
        ⟨⟨true,751698013⟩,⟨true,749918492⟩⟩, ⟨⟨false,71092974⟩,⟨false,71334825⟩⟩,
        ⟨⟨true,7015181⟩,⟨true,6982821⟩⟩, ⟨⟨false,703063⟩,⟨false,707399⟩⟩,
        ⟨⟨true,72704⟩,⟨true,72072⟩⟩, ⟨⟨false,7465⟩,⟨false,7618⟩⟩, ⟨⟨true,850⟩,⟨true,752⟩⟩,
        ⟨⟨false,46⟩,⟨false,143⟩⟩, ⟨⟨true,69⟩,⟨false,27⟩⟩], [
        ⟨⟨false,1595060074769⟩,⟨false,1595258664058⟩⟩,
        ⟨⟨true,103170201051⟩,⟨true,103092898379⟩⟩, ⟨⟨false,8392976010⟩,⟨false,8405781872⟩⟩,
        ⟨⟨true,755212209⟩,⟨true,753421430⟩⟩, ⟨⟨false,71445725⟩,⟨false,71689189⟩⟩,
        ⟨⟨true,7051584⟩,⟨true,7018999⟩⟩, ⟨⟨false,706830⟩,⟨false,711191⟩⟩,
        ⟨⟨true,73101⟩,⟨true,72471⟩⟩, ⟨⟨false,7506⟩,⟨false,7661⟩⟩, ⟨⟨true,855⟩,⟨true,755⟩⟩,
        ⟨⟨false,46⟩,⟨false,143⟩⟩, ⟨⟨true,69⟩,⟨false,27⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2034698019036⟩,⟨false,2034935214901⟩⟩, [
        ⟨⟨false,2030288057908⟩,⟨false,2030528788180⟩⟩,
        ⟨⟨true,91116021685⟩,⟨true,91018167773⟩⟩, ⟨⟨false,8791321473⟩,⟨false,8805365601⟩⟩,
        ⟨⟨true,733249230⟩,⟨true,731367111⟩⟩, ⟨⟨false,71936200⟩,⟨false,72185624⟩⟩,
        ⟨⟨true,6974878⟩,⟨true,6941947⟩⟩, ⟨⟨false,705033⟩,⟨false,709443⟩⟩,
        ⟨⟨true,72624⟩,⟨true,71944⟩⟩, ⟨⟨false,7452⟩,⟨false,7653⟩⟩, ⟨⟨true,866⟩,⟨true,720⟩⟩,
        ⟨⟨false,30⟩,⟨false,175⟩⟩, ⟨⟨true,85⟩,⟨false,59⟩⟩], [
        ⟨⟨false,2034698019036⟩,⟨false,2034935214901⟩⟩,
        ⟨⟨true,91483217664⟩,⟨true,91385022485⟩⟩, ⟨⟨false,8827403332⟩,⟨false,8841521756⟩⟩,
        ⟨⟨true,736743200⟩,⟨true,734849665⟩⟩, ⟨⟨false,72289950⟩,⟨false,72540998⟩⟩,
        ⟨⟨true,7011229⟩,⟨true,6978075⟩⟩, ⟨⟨false,708803⟩,⟨false,713238⟩⟩,
        ⟨⟨true,73021⟩,⟨true,72343⟩⟩, ⟨⟨false,7493⟩,⟨false,7696⟩⟩, ⟨⟨true,871⟩,⟨true,723⟩⟩,
        ⟨⟨false,30⟩,⟨false,175⟩⟩, ⟨⟨true,85⟩,⟨false,59⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2292031021326⟩,⟨false,2292327089262⟩⟩, [
        ⟨⟨false,2286657980691⟩,⟨false,2286958202830⟩⟩,
        ⟨⟨true,69351268003⟩,⟨true,69238448930⟩⟩, ⟨⟨false,10711768697⟩,⟨false,10727685347⟩⟩,
        ⟨⟨true,557630290⟩,⟨true,555508322⟩⟩, ⟨⟨false,88514236⟩,⟨false,88800695⟩⟩,
        ⟨⟨true,5366129⟩,⟨true,5327821⟩⟩, ⟨⟨false,864830⟩,⟨false,870012⟩⟩,
        ⟨⟨true,56449⟩,⟨true,55638⟩⟩, ⟨⟨false,9099⟩,⟨false,9352⟩⟩, ⟨⟨true,717⟩,⟨true,521⟩⟩,
        ⟨⟨false,27⟩,⟨false,221⟩⟩, ⟨⟨true,101⟩,⟨false,91⟩⟩], [
        ⟨⟨false,2292031021326⟩,⟨false,2292327089262⟩⟩,
        ⟨⟨true,69630376533⟩,⟨true,69517248713⟩⟩, ⟨⟨false,10756171402⟩,⟨false,10772157320⟩⟩,
        ⟨⟨true,560316985⟩,⟨true,558182646⟩⟩, ⟨⟨false,88948178⟩,⟨false,89236478⟩⟩,
        ⟨⟨true,5394354⟩,⟨true,5355794⟩⟩, ⟨⟨false,869440⟩,⟨false,874647⟩⟩,
        ⟨⟨true,56759⟩,⟨true,55951⟩⟩, ⟨⟨false,9149⟩,⟨false,9405⟩⟩, ⟨⟨true,720⟩,⟨true,523⟩⟩,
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
    ⟨true, ⟨⟨false,1922669293390⟩,⟨false,1923283826230⟩⟩, [
        ⟨⟨false,1914363317513⟩,⟨false,1914974468396⟩⟩,
        ⟨⟨true,175454238014⟩,⟨true,175281748928⟩⟩,
        ⟨⟨false,16559749950⟩,⟨false,16590761644⟩⟩, ⟨⟨true,1612354265⟩,⟨true,1607588031⟩⟩,
        ⟨⟨false,159697461⟩,⟨false,160376574⟩⟩, ⟨⟨true,16264945⟩,⟨true,16172140⟩⟩,
        ⟨⟨false,1663959⟩,⟨false,1676348⟩⟩, ⟨⟨true,175110⟩,⟨true,173459⟩⟩,
        ⟨⟨false,18265⟩,⟨false,18509⟩⟩, ⟨⟨true,1990⟩,⟨true,1922⟩⟩,
        ⟨⟨false,185⟩,⟨false,237⟩⟩, ⟨⟨true,51⟩,⟨true,2⟩⟩], [
        ⟨⟨false,1922669293390⟩,⟨false,1923283826230⟩⟩,
        ⟨⟨true,176261846136⟩,⟨true,176088173574⟩⟩,
        ⟨⟨false,16639869289⟩,⟨false,16671097582⟩⟩, ⟨⟨true,1620502065⟩,⟨true,1615702418⟩⟩,
        ⟨⟨false,160532453⟩,⟨false,161216342⟩⟩, ⟨⟨true,16352661⟩,⟨true,16259197⟩⟩,
        ⟨⟨false,1673135⟩,⟨false,1685615⟩⟩, ⟨⟨true,176095⟩,⟨true,174436⟩⟩,
        ⟨⟨false,18372⟩,⟨false,18617⟩⟩, ⟨⟨true,2001⟩,⟨true,1934⟩⟩,
        ⟨⟨false,187⟩,⟨false,238⟩⟩, ⟨⟨true,51⟩,⟨true,2⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,2798966985743⟩,⟨false,2799815954500⟩⟩, [
        ⟨⟨false,2790031960327⟩,⟨false,2790876558314⟩⟩,
        ⟨⟨true,205370030325⟩,⟨true,205131855038⟩⟩,
        ⟨⟨false,17814960693⟩,⟨false,17852316859⟩⟩, ⟨⟨true,1670650235⟩,⟨true,1665396965⟩⟩,
        ⟨⟨false,162498672⟩,⟨false,163213271⟩⟩, ⟨⟨true,16407715⟩,⟨true,16312361⟩⟩,
        ⟨⟨false,1671122⟩,⟨false,1683725⟩⟩, ⟨⟨true,175519⟩,⟨true,173814⟩⟩,
        ⟨⟨false,18266⟩,⟨false,18558⟩⟩, ⟨⟨true,2022⟩,⟨true,1906⟩⟩,
        ⟨⟨false,169⟩,⟨false,269⟩⟩, ⟨⟨true,83⟩,⟨false,14⟩⟩], [
        ⟨⟨false,2798966985743⟩,⟨false,2799815954500⟩⟩,
        ⟨⟨true,206206751260⟩,⟨true,205967254680⟩⟩,
        ⟨⟨false,17896484358⟩,⟨false,17934069242⟩⟩, ⟨⟨true,1678869301⟩,⟨true,1673581677⟩⟩,
        ⟨⟨false,163337265⟩,⟨false,164056709⟩⟩, ⟨⟨true,16495622⟩,⟨true,16399607⟩⟩,
        ⟨⟨false,1680310⟩,⟨false,1693002⟩⟩, ⟨⟨true,176505⟩,⟨true,174792⟩⟩,
        ⟨⟨false,18373⟩,⟨false,18666⟩⟩, ⟨⟨true,2033⟩,⟨true,1918⟩⟩,
        ⟨⟨false,171⟩,⟨false,270⟩⟩, ⟨⟨true,83⟩,⟨false,14⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,3153923711536⟩,⟨false,3154887244480⟩⟩, [
        ⟨⟨false,3144836381134⟩,⟨false,3145795736567⟩⟩,
        ⟨⟨true,196828694967⟩,⟨true,196566966136⟩⟩,
        ⟨⟨false,18118702443⟩,⟨false,18157124351⟩⟩, ⟨⟨true,1658066033⟩,⟨true,1652742730⟩⟩,
        ⟨⟨false,163064476⟩,⟨false,163784158⟩⟩, ⟨⟨true,16380970⟩,⟨true,16285229⟩⟩,
        ⟨⟨false,1672413⟩,⟨false,1685081⟩⟩, ⟨⟨true,175473⟩,⟨true,173719⟩⟩,
        ⟨⟨false,18251⟩,⟨false,18591⟩⟩, ⟨⟨true,2038⟩,⟨true,1874⟩⟩,
        ⟨⟨false,153⟩,⟨false,301⟩⟩, ⟨⟨true,99⟩,⟨false,46⟩⟩], [
        ⟨⟨false,3153923711536⟩,⟨false,3154887244480⟩⟩,
        ⟨⟨true,197659092063⟩,⟨true,197396063671⟩⟩,
        ⟨⟨false,18200510699⟩,⟨false,18239160818⟩⟩, ⟨⟨true,1666271664⟩,⟨true,1660913924⟩⟩,
        ⟨⟨false,163903728⟩,⟨false,164628262⟩⟩, ⟨⟨true,16468845⟩,⟨true,16372438⟩⟩,
        ⟨⟨false,1681603⟩,⟨false,1694359⟩⟩, ⟨⟨true,176459⟩,⟨true,174697⟩⟩,
        ⟨⟨false,18358⟩,⟨false,18699⟩⟩, ⟨⟨true,2049⟩,⟨true,1886⟩⟩,
        ⟨⟨false,155⟩,⟨false,302⟩⟩, ⟨⟨true,99⟩,⟨false,46⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,3281703658012⟩,⟨false,3282733887564⟩⟩, [
        ⟨⟨false,3272158257944⟩,⟨false,3273184743181⟩⟩,
        ⟨⟨true,186257177013⟩,⟨true,185987338642⟩⟩,
        ⟨⟨false,19031888029⟩,⟨false,19071533094⟩⟩, ⟨⟨true,1576112776⟩,⟨true,1570652062⟩⟩,
        ⟨⟨false,170680155⟩,⟨false,171416734⟩⟩, ⟨⟨true,15651209⟩,⟨true,15553084⟩⟩,
        ⟨⟨false,1744206⟩,⟨false,1757230⟩⟩, ⟨⟨true,168263⟩,⟨true,166434⟩⟩,
        ⟨⟨false,18969⟩,⟨false,19360⟩⟩, ⟨⟨true,1984⟩,⟨true,1772⟩⟩,
        ⟨⟨false,141⟩,⟨false,337⟩⟩, ⟨⟨true,115⟩,⟨false,78⟩⟩], [
        ⟨⟨false,3281703658012⟩,⟨false,3282733887564⟩⟩,
        ⟨⟨true,187046468229⟩,⟨true,186775337064⟩⟩,
        ⟨⟨false,19117517653⟩,⟨false,19157390340⟩⟩, ⟨⟨true,1583952007⟩,⟨true,1578456890⟩⟩,
        ⟨⟨false,171555460⟩,⟨false,172296941⟩⟩, ⟨⟨true,15735457⟩,⟨true,15636654⟩⟩,
        ⟨⟨false,1753770⟩,⟨false,1766880⟩⟩, ⟨⟨true,169212⟩,⟨true,167372⟩⟩,
        ⟨⟨false,19080⟩,⟨false,19470⟩⟩, ⟨⟨true,1995⟩,⟨true,1784⟩⟩,
        ⟨⟨false,143⟩,⟨false,338⟩⟩, ⟨⟨true,115⟩,⟨false,78⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
        (hz : (⟨⟨true,1082331758592⟩,⟨true,1073741824000⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 1 bands d0 d1 θ :=
    enclose (p := 1) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,1082331758592⟩,⟨true,1073741824000⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z1B0
