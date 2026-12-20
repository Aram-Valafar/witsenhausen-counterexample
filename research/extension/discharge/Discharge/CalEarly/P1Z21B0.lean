import Discharge.CalEarly.P1Z21D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z21B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P1Z21D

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

private def midA : Iv := ⟨⟨false,7177961761802⟩,⟨false,7181223181449⟩⟩
private def halfA : Iv := ⟨⟨false,3664995994319⟩,⟨false,3665035613193⟩⟩
private def midB : Iv := ⟨⟨false,14638434750590⟩,⟨false,14641813791332⟩⟩
private def halfB : Iv := ⟨⟨false,3795476994463⟩,⟨false,3795554996696⟩⟩
private def midDiff : Iv := ⟨⟨true,7460590609886⟩,⟨true,7460472988785⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3705610908853⟩,⟨true,3705548536706⟩⟩,
    ⟨⟨false,128640828719⟩,⟨false,128640919641⟩⟩, ⟨⟨false,431619510⟩,⟨false,431803517⟩⟩,
    ⟨⟨true,20292502⟩,⟨true,20290464⟩⟩, ⟨⟨true,480423⟩,⟨true,480245⟩⟩,
    ⟨⟨false,23931⟩,⟨false,23941⟩⟩, ⟨⟨false,526⟩,⟨false,529⟩⟩, ⟨⟨true,16⟩,⟨true,14⟩⟩,
    ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3705546175521⟩,⟨false,3705613325365⟩⟩,
    ⟨⟨false,129394053102⟩,⟨false,129394753882⟩⟩, ⟨⟨false,816191310⟩,⟨false,816350680⟩⟩,
    ⟨⟨true,15742588⟩,⟨true,15740918⟩⟩, ⟨⟨true,772014⟩,⟨true,771905⟩⟩,
    ⟨⟨false,15031⟩,⟨false,15038⟩⟩, ⟨⟨false,811⟩,⟨false,815⟩⟩, ⟨⟨true,10⟩,⟨true,8⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,930452168139⟩,⟨false,930751589061⟩⟩, [
        ⟨⟨false,926648745268⟩,⟨false,926953399553⟩⟩,
        ⟨⟨true,82456424353⟩,⟨true,82368970831⟩⟩, ⟨⟨false,7576326962⟩,⟨false,7591808972⟩⟩,
        ⟨⟨true,720635696⟩,⟨true,718322422⟩⟩, ⟨⟨false,69905657⟩,⟨false,70225982⟩⟩,
        ⟨⟨true,6997006⟩,⟨true,6954360⟩⟩, ⟨⟨false,704602⟩,⟨false,710177⟩⟩,
        ⟨⟨true,73208⟩,⟨true,72466⟩⟩, ⟨⟨false,7533⟩,⟨false,7657⟩⟩, ⟨⟨true,826⟩,⟨true,774⟩⟩,
        ⟨⟨false,62⟩,⟨false,111⟩⟩, ⟨⟨true,38⟩,⟨false,11⟩⟩], [
        ⟨⟨false,930452168139⟩,⟨false,930751589061⟩⟩,
        ⟨⟨true,82817168245⟩,⟨true,82729452541⟩⟩, ⟨⟨false,7611412020⟩,⟨false,7626966834⟩⟩,
        ⟨⟨true,724138910⟩,⟨true,721813122⟩⟩, ⟨⟨false,70259373⟩,⟨false,70581558⟩⟩,
        ⟨⟨true,7033660⟩,⟨true,6990745⟩⟩, ⟨⟨false,708391⟩,⟨false,714002⟩⟩,
        ⟨⟨true,73612⟩,⟨true,72867⟩⟩, ⟨⟨false,7577⟩,⟨false,7701⟩⟩, ⟨⟨true,830⟩,⟨true,778⟩⟩,
        ⟨⟨false,63⟩,⟨false,111⟩⟩, ⟨⟨true,38⟩,⟨false,11⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1605334473382⟩,⟨false,1605714235362⟩⟩, [
        ⟨⟨false,1601104348037⟩,⟨false,1601489806026⟩⟩,
        ⟨⟨true,103647130408⟩,⟨true,103508469606⟩⟩, ⟨⟨false,8426478264⟩,⟨false,8446637401⟩⟩,
        ⟨⟨true,758956515⟩,⟨true,756302964⟩⟩, ⟨⟨false,71703357⟩,⟨false,72047527⟩⟩,
        ⟨⟨true,7086925⟩,⟨true,7042606⟩⟩, ⟨⟨false,709027⟩,⟨false,714754⟩⟩,
        ⟨⟨true,73468⟩,⟨true,72676⟩⟩, ⟨⟨false,7526⟩,⟨false,7698⟩⟩, ⟨⟨true,858⟩,⟨true,758⟩⟩,
        ⟨⟨false,46⟩,⟨false,143⟩⟩, ⟨⟨true,70⟩,⟨false,27⟩⟩], [
        ⟨⟨false,1605334473382⟩,⟨false,1605714235362⟩⟩,
        ⟨⟨true,104026991908⟩,⟨true,103888006591⟩⟩, ⟨⟨false,8462465352⟩,⟨false,8482703977⟩⟩,
        ⟨⟨true,762504566⟩,⟨true,759837962⟩⟩, ⟨⟨false,72059305⟩,⟨false,72405377⟩⟩,
        ⟨⟨true,7123695⟩,⟨true,7079108⟩⟩, ⟨⟨false,712822⟩,⟨false,718585⟩⟩,
        ⟨⟨true,73873⟩,⟨true,73078⟩⟩, ⟨⟨false,7570⟩,⟨false,7742⟩⟩, ⟨⟨true,862⟩,⟨true,762⟩⟩,
        ⟨⟨false,47⟩,⟨false,143⟩⟩, ⟨⟨true,70⟩,⟨false,27⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2043764335811⟩,⟨false,2044203883771⟩⟩, [
        ⟨⟨false,2039317395672⟩,⟨false,2039763022050⟩⟩,
        ⟨⟨true,92015794735⟩,⟨true,91842844457⟩⟩, ⟨⟨false,8858512369⟩,⟨false,8880675851⟩⟩,
        ⟨⟨true,740598080⟩,⟨true,737803664⟩⟩, ⟨⟨false,72542243⟩,⟨false,72896142⟩⟩,
        ⟨⟨true,7046837⟩,⟨true,7001824⟩⟩, ⟨⟨false,710987⟩,⟨false,716794⟩⟩,
        ⟨⟨true,73388⟩,⟨true,72548⟩⟩, ⟨⟨false,7513⟩,⟨false,7733⟩⟩, ⟨⟨true,874⟩,⟨true,726⟩⟩,
        ⟨⟨false,30⟩,⟨false,175⟩⟩, ⟨⟨true,86⟩,⟨false,59⟩⟩], [
        ⟨⟨false,2043764335811⟩,⟨false,2044203883771⟩⟩,
        ⟨⟨true,92386416403⟩,⟨true,92213182329⟩⟩, ⟨⟨false,8894920580⟩,⟨false,8917165550⟩⟩,
        ⟨⟨true,744125985⟩,⟨true,741318345⟩⟩, ⟨⟨false,72899187⟩,⟨false,73254998⟩⟩,
        ⟨⟨true,7083556⟩,⟨true,7038275⟩⟩, ⟨⟨false,714784⟩,⟨false,720627⟩⟩,
        ⟨⟨true,73793⟩,⟨true,72950⟩⟩, ⟨⟨false,7557⟩,⟨false,7777⟩⟩, ⟨⟨true,878⟩,⟨true,730⟩⟩,
        ⟨⟨false,31⟩,⟨false,175⟩⟩, ⟨⟨true,86⟩,⟨false,59⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2298862308245⟩,⟨false,2299398609651⟩⟩, [
        ⟨⟨false,2293460620860⟩,⟨false,2294004084562⟩⟩,
        ⟨⟨true,70446960240⟩,⟨true,70248500562⟩⟩, ⟨⟨false,10761101145⟩,⟨false,10786673058⟩⟩,
        ⟨⟨true,566658158⟩,⟨true,563433338⟩⟩, ⟨⟨false,88958069⟩,⟨false,89371402⟩⟩,
        ⟨⟨true,5454133⟩,⟨true,5401154⟩⟩, ⟨⟨false,869168⟩,⟨false,876044⟩⟩,
        ⟨⟨true,57379⟩,⟨true,56377⟩⟩, ⟨⟨false,9143⟩,⟨false,9420⟩⟩, ⟨⟨true,727⟩,⟨true,530⟩⟩,
        ⟨⟨false,27⟩,⟨false,220⟩⟩, ⟨⟨true,102⟩,⟨false,91⟩⟩], [
        ⟨⟨false,2298862308245⟩,⟨false,2299398609651⟩⟩,
        ⟨⟨true,70730282099⟩,⟨true,70531583378⟩⟩, ⟨⟨false,10805753759⟩,⟨false,10831403629⟩⟩,
        ⟨⟨true,569386300⟩,⟨true,566147061⟩⟩, ⟨⟨false,89394435⟩,⟨false,89809963⟩⟩,
        ⟨⟨true,5482799⟩,⟨true,5429522⟩⟩, ⟨⟨false,873793⟩,⟨false,880709⟩⟩,
        ⟨⟨true,57700⟩,⟨true,56690⟩⟩, ⟨⟨false,9196⟩,⟨false,9472⟩⟩, ⟨⟨true,729⟩,⟨true,531⟩⟩,
        ⟨⟨false,28⟩,⟨false,221⟩⟩, ⟨⟨true,102⟩,⟨false,91⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
    ⟨true, ⟨⟨false,1942460909951⟩,⟨false,1943438516809⟩⟩, [
        ⟨⟨false,1934056852410⟩,⟨false,1935034531051⟩⟩,
        ⟨⟨true,177432122954⟩,⟨true,177166917891⟩⟩,
        ⟨⟨false,16744918614⟩,⟨false,16790007495⟩⟩, ⟨⟨true,1632810678⟩,⟨true,1626180175⟩⟩,
        ⟨⟨false,161599003⟩,⟨false,162511615⟩⟩, ⟨⟨true,16490924⟩,⟨true,16369631⟩⟩,
        ⟨⟨false,1684734⟩,⟨false,1700550⟩⟩, ⟨⟨true,177727⟩,⟨true,175669⟩⟩,
        ⟨⟨false,18499⟩,⟨false,18796⟩⟩, ⟨⟨true,2026⟩,⟨true,1949⟩⟩,
        ⟨⟨false,188⟩,⟨false,240⟩⟩, ⟨⟨true,51⟩,⟨true,2⟩⟩], [
        ⟨⟨false,1942460909951⟩,⟨false,1943438516809⟩⟩,
        ⟨⟨true,178249488383⟩,⟨true,177983161747⟩⟩,
        ⟨⟨false,16826039872⟩,⟨false,16871365318⟩⟩, ⟨⟨true,1641066933⟩,⟨true,1634398428⟩⟩,
        ⟨⟨false,162444903⟩,⟨false,163363026⟩⟩, ⟨⟨true,16579900⟩,⟨true,16457851⟩⟩,
        ⟨⟨false,1694034⟩,⟨false,1709954⟩⟩, ⟨⟨true,178729⟩,⟨true,176656⟩⟩,
        ⟨⟨false,18607⟩,⟨false,18904⟩⟩, ⟨⟨true,2037⟩,⟨true,1961⟩⟩,
        ⟨⟨false,190⟩,⟨false,241⟩⟩, ⟨⟨true,52⟩,⟨true,2⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,2822073370175⟩,⟨false,2823347668334⟩⟩, [
        ⟨⟨false,2813035884793⟩,⟨false,2814310068026⟩⟩,
        ⟨⟨true,207523506048⟩,⟨true,207164024129⟩⟩,
        ⟨⟨false,18007122147⟩,⟨false,18060468527⟩⟩, ⟨⟨true,1691575520⟩,⟨true,1684337667⟩⟩,
        ⟨⟨false,164418122⟩,⟨false,165373640⟩⟩, ⟨⟨true,16635082⟩,⟨true,16510795⟩⟩,
        ⟨⟨false,1691950⟩,⟨false,1708005⟩⟩, ⟨⟨true,178141⟩,⟨true,176027⟩⟩,
        ⟨⟨false,18500⟩,⟨false,18845⟩⟩, ⟨⟨true,2058⟩,⟨true,1933⟩⟩,
        ⟨⟨false,172⟩,⟨false,272⟩⟩, ⟨⟨true,83⟩,⟨false,14⟩⟩], [
        ⟨⟨false,2822073370175⟩,⟨false,2823347668334⟩⟩,
        ⟨⟨true,208370181606⟩,⟨true,208009454574⟩⟩,
        ⟨⟨false,18089658414⟩,⟨false,18143253735⟩⟩, ⟨⟨true,1699903647⟩,⟨true,1692626805⟩⟩,
        ⟨⟨false,165267656⟩,⟨false,166228754⟩⟩, ⟨⟨true,16724254⟩,⟨true,16599203⟩⟩,
        ⟨⟨false,1701260⟩,⟨false,1717419⟩⟩, ⟨⟨true,179143⟩,⟨true,177014⟩⟩,
        ⟨⟨false,18608⟩,⟨false,18953⟩⟩, ⟨⟨true,2069⟩,⟨true,1945⟩⟩,
        ⟨⟨false,174⟩,⟨false,273⟩⟩, ⟨⟨true,84⟩,⟨false,14⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,3176010175125⟩,⟨false,3177417562753⟩⟩, [
        ⟨⟨false,3166821106764⟩,⟨false,3168228807540⟩⟩,
        ⟨⟨true,199028227609⟩,⟨true,198634320450⟩⟩,
        ⟨⟨false,18308927691⟩,⟨false,18363856490⟩⟩, ⟨⟨true,1679081035⟩,⟨true,1671746037⟩⟩,
        ⟨⟨false,164979534⟩,⟨false,165941621⟩⟩, ⟨⟨true,16608562⟩,⟨true,16483800⟩⟩,
        ⟨⟨false,1693230⟩,⟨false,1709353⟩⟩, ⟨⟨true,178095⟩,⟨true,175933⟩⟩,
        ⟨⟨false,18485⟩,⟨false,18878⟩⟩, ⟨⟨true,2074⟩,⟨true,1901⟩⟩,
        ⟨⟨false,156⟩,⟨false,304⟩⟩, ⟨⟨true,99⟩,⟨false,46⟩⟩], [
        ⟨⟨false,3176010175125⟩,⟨false,3177417562753⟩⟩,
        ⟨⟨true,199868615599⟩,⟨true,199473488748⟩⟩,
        ⟨⟨false,18391746708⟩,⟨false,18446923971⟩⟩, ⟨⟨true,1687395826⟩,⟨true,1680021740⟩⟩,
        ⟨⟨false,165829719⟩,⟨false,166797395⟩⟩, ⟨⟨true,16697701⟩,⟨true,16572177⟩⟩,
        ⟨⟨false,1702542⟩,⟨false,1718768⟩⟩, ⟨⟨true,179097⟩,⟨true,176920⟩⟩,
        ⟨⟨false,18593⟩,⟨false,18986⟩⟩, ⟨⟨true,2085⟩,⟨true,1913⟩⟩,
        ⟨⟨false,158⟩,⟨false,305⟩⟩, ⟨⟨true,100⟩,⟨false,46⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,3302552045348⟩,⟨false,3304047086963⟩⟩, [
        ⟨⟨false,3292909554698⟩,⟨false,3294405562999⟩⟩,
        ⟨⟨true,188565246335⟩,⟨true,188157815194⟩⟩,
        ⟨⟨false,19212237579⟩,⟨false,19269153195⟩⟩, ⟨⟨true,1598054856⟩,⟨true,1590489260⟩⟩,
        ⟨⟨false,172505712⟩,⟨false,173495454⟩⟩, ⟨⟨true,15887657⟩,⟨true,15759295⟩⟩,
        ⟨⟨false,1764126⟩,⟨false,1780744⟩⟩, ⟨⟨true,170977⟩,⟨true,168723⟩⟩,
        ⟨⟨false,19195⟩,⟨false,19639⟩⟩, ⟨⟨true,2021⟩,⟨true,1799⟩⟩,
        ⟨⟨false,144⟩,⟨false,340⟩⟩, ⟨⟨true,115⟩,⟨false,78⟩⟩], [
        ⟨⟨false,3302552045348⟩,⟨false,3304047086963⟩⟩,
        ⟨⟨true,189364967018⟩,⟨true,188956328406⟩⟩,
        ⟨⟨false,19298835425⟩,⟨false,19355999660⟩⟩, ⟨⟨true,1606007479⟩,⟨true,1598402637⟩⟩,
        ⟨⟨false,173391526⟩,⟨false,174386926⟩⟩, ⟨⟨true,15973213⟩,⟨true,15844073⟩⟩,
        ⟨⟨false,1773806⟩,⟨false,1790527⟩⟩, ⟨⟨true,171942⟩,⟨true,169672⟩⟩,
        ⟨⟨false,19305⟩,⟨false,19751⟩⟩, ⟨⟨true,2031⟩,⟨true,1811⟩⟩,
        ⟨⟨false,146⟩,⟨false,341⟩⟩, ⟨⟨true,116⟩,⟨false,78⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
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
        (hz : (⟨⟨true,584115552256⟩,⟨true,566935683072⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 1 bands d0 d1 θ :=
    enclose (p := 1) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,584115552256⟩,⟨true,566935683072⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z21B0
