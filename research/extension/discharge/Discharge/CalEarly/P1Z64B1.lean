import Discharge.CalEarly.P1Z64D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z64B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P1Z64D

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

private def midA : Iv := ⟨⟨false,7411075815160⟩,⟨false,7412706598572⟩⟩
private def halfA : Iv := ⟨⟨false,3667789702346⟩,⟨false,3667809548878⟩⟩
private def midB : Iv := ⟨⟨false,14879883344550⟩,⟨false,14881573010113⟩⟩
private def halfB : Iv := ⟨⟨false,3801017827039⟩,⟨false,3801056862669⟩⟩
private def midDiff : Iv := ⟨⟨true,7468866411544⟩,⟨true,7468807529387⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3710081028766⟩,⟨true,3710047811058⟩⟩,
    ⟨⟨false,128647001228⟩,⟨false,128647047001⟩⟩, ⟨⟨false,444744286⟩,⟨false,444836319⟩⟩,
    ⟨⟨true,20148221⟩,⟨true,20147200⟩⟩, ⟨⟨true,492544⟩,⟨true,492453⟩⟩,
    ⟨⟨false,23608⟩,⟨false,23615⟩⟩, ⟨⟨false,537⟩,⟨false,541⟩⟩, ⟨⟨true,15⟩,⟨true,13⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3710048537591⟩,⟨false,3710080316059⟩⟩,
    ⟨⟨false,129443321323⟩,⟨false,129443672511⟩⟩, ⟨⟨false,827568360⟩,⟨false,827648064⟩⟩,
    ⟨⟨true,15625162⟩,⟨true,15624322⟩⟩, ⟨⟨true,779327⟩,⟨true,779271⟩⟩,
    ⟨⟨false,14835⟩,⟨false,14840⟩⟩, ⟨⟨false,822⟩,⟨false,825⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,950999870644⟩,⟨false,951157379290⟩⟩, [
        ⟨⟨false,947104209066⟩,⟨false,947265489015⟩⟩,
        ⟨⟨true,84357176472⟩,⟨true,84305870853⟩⟩, ⟨⟨false,7764456123⟩,⟨false,7774628485⟩⟩,
        ⟨⟨true,738649217⟩,⟨true,737011569⟩⟩, ⟨⟨false,71798901⟩,⟨false,72037979⟩⟩,
        ⟨⟨true,7182497⟩,⟨true,7149365⟩⟩, ⟨⟨false,724969⟩,⟨false,729446⟩⟩,
        ⟨⟨true,75236⟩,⟨true,74614⟩⟩, ⟨⟨false,7763⟩,⟨false,7874⟩⟩, ⟨⟨true,853⟩,⟨true,797⟩⟩,
        ⟨⟨false,64⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,10⟩⟩], [
        ⟨⟨false,950999870644⟩,⟨false,951157379290⟩⟩,
        ⟨⟨true,84727146849⟩,⟨true,84675525360⟩⟩, ⟨⟨false,7800471804⟩,⟨false,7810713353⟩⟩,
        ⟨⟨true,742247235⟩,⟨true,740598244⟩⟩, ⟨⟨false,72162647⟩,⟨false,72403399⟩⟩,
        ⟨⟨true,7220179⟩,⟨true,7186816⟩⟩, ⟨⟨false,728878⟩,⟨false,733382⟩⟩,
        ⟨⟨true,75654⟩,⟨true,75028⟩⟩, ⟨⟨false,7807⟩,⟨false,7917⟩⟩, ⟨⟨true,857⟩,⟨true,806⟩⟩,
        ⟨⟨false,65⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,10⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1631077001795⟩,⟨false,1631281330738⟩⟩, [
        ⟨⟨false,1626749243325⟩,⟨false,1626956941342⟩⟩,
        ⟨⟨true,105784123985⟩,⟨true,105700335906⟩⟩, ⟨⟨false,8626818331⟩,⟨false,8640538205⟩⟩,
        ⟨⟨true,777518590⟩,⟨true,775606858⟩⟩, ⟨⟨false,73628564⟩,⟨false,73887653⟩⟩,
        ⟨⟨true,7273890⟩,⟨true,7239313⟩⟩, ⟨⟨false,729488⟩,⟨false,734100⟩⟩,
        ⟨⟨true,75499⟩,⟨true,74828⟩⟩, ⟨⟨false,7756⟩,⟨false,7915⟩⟩, ⟨⟨true,885⟩,⟨true,781⟩⟩,
        ⟨⟨false,48⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,26⟩⟩], [
        ⟨⟨false,1631077001795⟩,⟨false,1631281330738⟩⟩,
        ⟨⟨true,106173508903⟩,⟨true,106089330858⟩⟩, ⟨⟨false,8663751028⟩,⟨false,8677546870⟩⟩,
        ⟨⟨true,781162237⟩,⟨true,779238630⟩⟩, ⟨⟨false,73994586⟩,⟨false,74255386⟩⟩,
        ⟨⟨true,7311691⟩,⟨true,7276881⟩⟩, ⟨⟨false,733403⟩,⟨false,738042⟩⟩,
        ⟨⟨true,75917⟩,⟨true,75243⟩⟩, ⟨⟨false,7800⟩,⟨false,7958⟩⟩, ⟨⟨true,889⟩,⟨true,790⟩⟩,
        ⟨⟨false,49⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,26⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2066611923983⟩,⟨false,2066857319044⟩⟩, [
        ⟨⟨false,2062070359122⟩,⟨false,2062319214956⟩⟩,
        ⟨⟨true,94276537649⟩,⟨true,94170836245⟩⟩, ⟨⟨false,9053465371⟩,⟨false,9068518159⟩⟩,
        ⟨⟨true,759413461⟩,⟨true,757398595⟩⟩, ⟨⟨false,74454980⟩,⟨false,74721637⟩⟩,
        ⟨⟨true,7234437⟩,⟨true,7199287⟩⟩, ⟨⟨false,731413⟩,⟨false,736101⟩⟩,
        ⟨⟨true,75421⟩,⟨true,74702⟩⟩, ⟨⟨false,7743⟩,⟨false,7950⟩⟩, ⟨⟨true,901⟩,⟨true,749⟩⟩,
        ⟨⟨false,32⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,58⟩⟩], [
        ⟨⟨false,2066611923983⟩,⟨false,2066857319044⟩⟩,
        ⟨⟨true,94656821722⟩,⟨true,94550765418⟩⟩, ⟨⟨false,9090812447⟩,⟨false,9105943131⟩⟩,
        ⟨⟨true,763037309⟩,⟨true,761010405⟩⟩, ⟨⟨false,74821978⟩,⟨false,75090356⟩⟩,
        ⟨⟨true,7272186⟩,⟨true,7236808⟩⟩, ⟨⟨false,735331⟩,⟨false,740046⟩⟩,
        ⟨⟨true,75839⟩,⟨true,75117⟩⟩, ⟨⟨false,7787⟩,⟨false,7993⟩⟩, ⟨⟨true,905⟩,⟨true,758⟩⟩,
        ⟨⟨false,33⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,58⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2316401196881⟩,⟨false,2316705797580⟩⟩, [
        ⟨⟨false,2310927312894⟩,⟨false,2311236029073⟩⟩,
        ⟨⟨true,73179821153⟩,⟨true,73059030193⟩⟩, ⟨⟨false,10912473212⟩,⟨false,10929449628⟩⟩,
        ⟨⟨true,589615979⟩,⟨true,587358231⟩⟩, ⟨⟨false,90466690⟩,⟨false,90770311⟩⟩,
        ⟨⟨true,5682049⟩,⟨true,5641568⟩⟩, ⟨⟨false,885494⟩,⟨false,890945⟩⟩,
        ⟨⟨true,59838⟩,⟨true,58989⟩⟩, ⟨⟨false,9330⟩,⟨false,9589⟩⟩, ⟨⟨true,758⟩,⟨true,557⟩⟩,
        ⟨⟨false,28⟩,⟨false,223⟩⟩, ⟨⟨true,102⟩,⟨false,90⟩⟩], [
        ⟨⟨false,2316401196881⟩,⟨false,2316705797580⟩⟩,
        ⟨⟨true,73474934957⟩,⟨true,73353821322⟩⟩, ⟨⟨false,10957857072⟩,⟨false,10974906686⟩⟩,
        ⟨⟨true,592460750⟩,⟨true,590190142⟩⟩, ⟨⟨false,90911013⟩,⟨false,91216569⟩⟩,
        ⟨⟨true,5711968⟩,⟨true,5671225⟩⟩, ⟨⟨false,890215⟩,⟨false,895703⟩⟩,
        ⟨⟨true,60171⟩,⟨true,59319⟩⟩, ⟨⟨false,9382⟩,⟨false,9641⟩⟩, ⟨⟨true,760⟩,⟨true,565⟩⟩,
        ⟨⟨false,29⟩,⟨false,223⟩⟩, ⟨⟨true,102⟩,⟨false,90⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
    ⟨true, ⟨⟨false,1992350828318⟩,⟨false,1993011012219⟩⟩, [
        ⟨⟨false,1983722610683⟩,⟨false,1984378441548⟩⟩,
        ⟨⟨true,182050244314⟩,⟨true,181874219307⟩⟩,
        ⟨⟨false,17203324083⟩,⟨false,17234817252⟩⟩, ⟨⟨true,1676701569⟩,⟨true,1671855774⟩⟩,
        ⟨⟨false,166237969⟩,⟨false,166930031⟩⟩, ⟨⟨true,16943104⟩,⟨true,16848292⟩⟩,
        ⟨⟨false,1734772⟩,⟨false,1747462⟩⟩, ⟨⟨true,182650⟩,⟨true,180954⟩⟩,
        ⟨⟨false,19067⟩,⟨false,19320⟩⟩, ⟨⟨true,2079⟩,⟨true,2009⟩⟩,
        ⟨⟨false,194⟩,⟨false,246⟩⟩, ⟨⟨true,52⟩,⟨true,2⟩⟩], [
        ⟨⟨false,1992350828318⟩,⟨false,1993011012219⟩⟩,
        ⟨⟨true,182890143157⟩,⟨true,182712830390⟩⟩,
        ⟨⟨false,17286719674⟩,⟨false,17318441700⟩⟩, ⟨⟨true,1685189651⟩,⟨true,1680308920⟩⟩,
        ⟨⟨false,167108442⟩,⟨false,167805477⟩⟩, ⟨⟨true,17034600⟩,⟨true,16939108⟩⟩,
        ⟨⟨false,1744352⟩,⟨false,1757128⟩⟩, ⟨⟨true,183682⟩,⟨true,181972⟩⟩,
        ⟨⟨false,19176⟩,⟨false,19428⟩⟩, ⟨⟨true,2091⟩,⟨true,2023⟩⟩,
        ⟨⟨false,196⟩,⟨false,247⟩⟩, ⟨⟨true,52⟩,⟨true,2⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,2880233726674⟩,⟨false,2881143422796⟩⟩, [
        ⟨⟨false,2870965079299⟩,⟨false,2871869287312⟩⟩,
        ⟨⟨true,212456383167⟩,⟨true,212215502924⟩⟩,
        ⟨⟨false,18481439721⟩,⟨false,18519252506⟩⟩, ⟨⟨true,1736120011⟩,⟨true,1730786559⟩⟩,
        ⟨⟨false,169095895⟩,⟨false,169823633⟩⟩, ⟨⟨true,17088823⟩,⟨true,16991447⟩⟩,
        ⟨⟨false,1742093⟩,⟨false,1754993⟩⟩, ⟨⟨true,183067⟩,⟨true,181318⟩⟩,
        ⟨⟨false,19068⟩,⟨false,19369⟩⟩, ⟨⟨true,2111⟩,⟨true,1993⟩⟩,
        ⟨⟨false,178⟩,⟨false,278⟩⟩, ⟨⟨true,84⟩,⟨false,14⟩⟩], [
        ⟨⟨false,2880233726674⟩,⟨false,2881143422796⟩⟩,
        ⟨⟨true,213325959494⟩,⟨true,213083647230⟩⟩,
        ⟨⟨false,18566267888⟩,⟨false,18604321998⟩⟩, ⟨⟨true,1744680840⟩,⟨true,1739311496⟩⟩,
        ⟨⟨false,169970050⟩,⟨false,170702827⟩⟩, ⟨⟨true,17180514⟩,⟨true,17082456⟩⟩,
        ⟨⟨false,1751682⟩,⟨false,1764669⟩⟩, ⟨⟨true,184100⟩,⟨true,182337⟩⟩,
        ⟨⟨false,19177⟩,⟨false,19477⟩⟩, ⟨⟨true,2123⟩,⟨true,2007⟩⟩,
        ⟨⟨false,180⟩,⟨false,279⟩⟩, ⟨⟨true,84⟩,⟨false,14⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,3231724142431⟩,⟨false,3232752627016⟩⟩, [
        ⟨⟨false,3222305417153⟩,⟨false,3223328581614⟩⟩,
        ⟨⟨true,204026204543⟩,⟨true,203762939697⟩⟩,
        ⟨⟨false,18780786813⟩,⟨false,18819601156⟩⟩, ⟨⟨true,1723724108⟩,⟨true,1718324874⟩⟩,
        ⟨⟨false,169653217⟩,⟨false,170385783⟩⟩, ⟨⟨true,17062474⟩,⟨true,16964723⟩⟩,
        ⟨⟨false,1743365⟩,⟨false,1756329⟩⟩, ⟨⟨true,183021⟩,⟨true,181224⟩⟩,
        ⟨⟨false,19053⟩,⟨false,19402⟩⟩, ⟨⟨true,2127⟩,⟨true,1961⟩⟩,
        ⟨⟨false,162⟩,⟨false,310⟩⟩, ⟨⟨true,100⟩,⟨false,46⟩⟩], [
        ⟨⟨false,3231724142431⟩,⟨false,3232752627016⟩⟩,
        ⟨⟨true,204889552777⟩,⟨true,204624876670⟩⟩,
        ⟨⟨false,18865895356⟩,⟨false,18904950330⟩⟩, ⟨⟨true,1732271704⟩,⟨true,1726836490⟩⟩,
        ⟨⟨false,170528022⟩,⟨false,171265630⟩⟩, ⟨⟨true,17154133⟩,⟨true,17055697⟩⟩,
        ⟨⟨false,1752956⟩,⟨false,1766006⟩⟩, ⟨⟨true,184054⟩,⟨true,182243⟩⟩,
        ⟨⟨false,19162⟩,⟨false,19510⟩⟩, ⟨⟨true,2139⟩,⟨true,1975⟩⟩,
        ⟨⟨false,164⟩,⟨false,311⟩⟩, ⟨⟨true,100⟩,⟨false,46⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,3355326199830⟩,⟨false,3356421406279⟩⟩, [
        ⟨⟨false,3345464802789⟩,⟨false,3346555076754⟩⟩,
        ⟨⟨true,193804748002⟩,⟨true,193534072232⟩⟩,
        ⟨⟨false,19663338179⟩,⟨false,19703274334⟩⟩, ⟨⟨true,1644550419⟩,⟨true,1639026139⟩⟩,
        ⟨⟨false,177008631⟩,⟨false,177756484⟩⟩, ⟨⟨true,16357745⟩,⟨true,16257825⟩⟩,
        ⟨⟨false,1812696⟩,⟨false,1825988⟩⟩, ⟨⟨true,176060⟩,⟨true,174190⟩⟩,
        ⟨⟨false,19746⟩,⟨false,20144⟩⟩, ⟨⟨true,2075⟩,⟨true,1861⟩⟩,
        ⟨⟨false,149⟩,⟨false,345⟩⟩, ⟨⟨true,116⟩,⟨false,78⟩⟩], [
        ⟨⟨false,3355326199830⟩,⟨false,3356421406279⟩⟩,
        ⟨⟨true,194628386791⟩,⟨true,194356305704⟩⟩,
        ⟨⟨false,19752137202⟩,⟨false,19792313488⟩⟩, ⟨⟨true,1652744206⟩,⟨true,1647183993⟩⟩,
        ⟨⟨false,177918259⟩,⟨false,178671185⟩⟩, ⟨⟨true,16445899⟩,⟨true,16345282⟩⟩,
        ⟨⟨false,1822646⟩,⟨false,1836025⟩⟩, ⟨⟨true,177053⟩,⟨true,175168⟩⟩,
        ⟨⟨false,19860⟩,⟨false,20258⟩⟩, ⟨⟨true,2087⟩,⟨true,1875⟩⟩,
        ⟨⟨false,151⟩,⟨false,347⟩⟩, ⟨⟨true,116⟩,⟨false,78⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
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
        (hz : (⟨⟨false,644245094400⟩,⟨false,652835028992⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 1 bands d0 d1 θ :=
    enclose (p := 1) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,644245094400⟩,⟨false,652835028992⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z64B1
