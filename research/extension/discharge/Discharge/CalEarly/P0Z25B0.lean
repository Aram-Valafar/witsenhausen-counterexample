import Discharge.CalEarly.P0Z25D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P0Z25B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P0Z25D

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

private def midA : Iv := ⟨⟨false,161061273600⟩,⟨false,164282499072⟩⟩
private def halfA : Iv := ⟨⟨false,3622499549145⟩,⟨false,3622500416391⟩⟩
private def midB : Iv := ⟨⟨false,7451847994092⟩,⟨false,7455110002460⟩⟩
private def halfB : Iv := ⟨⟨false,3668287171346⟩,⟨false,3668327086999⟩⟩
private def midDiff : Iv := ⟨⟨true,7290827503388⟩,⟨true,7290786720492⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3612054848043⟩,⟨true,3612031818037⟩⟩,
    ⟨⟨false,128620077434⟩,⟨false,128620078587⟩⟩, ⟨⟨false,10012184⟩,⟨false,10212440⟩⟩,
    ⟨⟨true,22855726⟩,⟨true,22855662⟩⟩, ⟨⟨true,12343⟩,⟨true,12098⟩⟩,
    ⟨⟨false,30105⟩,⟨false,30108⟩⟩, ⟨⟨false,14⟩,⟨false,16⟩⟩, ⟨⟨true,22⟩,⟨true,21⟩⟩,
    ⟨⟨true,1⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3612031839560⟩,⟨false,3612054845859⟩⟩,
    ⟨⟨false,128648155601⟩,⟨false,128648249000⟩⟩, ⟨⟨false,447031999⟩,⟨false,447216216⟩⟩,
    ⟨⟨true,20122804⟩,⟨true,20120762⟩⟩, ⟨⟨true,494739⟩,⟨true,494560⟩⟩,
    ⟨⟨false,23548⟩,⟨false,23558⟩⟩, ⟨⟨false,538⟩,⟨false,542⟩⟩, ⟨⟨true,15⟩,⟨true,13⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,491910288160⟩,⟨false,492065353529⟩⟩, [
        ⟨⟨false,489983400527⟩,⟨false,490139017932⟩⟩,
        ⟨⟨true,42632341776⟩,⟨true,42605029204⟩⟩, ⟨⟨false,3842867309⟩,⟨false,3846342232⟩⟩,
        ⟨⟨true,358803144⟩,⟨true,358232799⟩⟩, ⟨⟨false,34375341⟩,⟨false,34460887⟩⟩,
        ⟨⟨true,3393199⟩,⟨true,3381062⟩⟩, ⟨⟨false,339494⟩,⟨false,341181⟩⟩,
        ⟨⟨true,34921⟩,⟨true,34667⟩⟩, ⟨⟨false,3576⟩,⟨false,3641⟩⟩, ⟨⟨true,404⟩,⟨true,353⟩⟩,
        ⟨⟨false,20⟩,⟨false,68⟩⟩, ⟨⟨true,33⟩,⟨false,15⟩⟩], [
        ⟨⟨false,491910288160⟩,⟨false,492065353529⟩⟩,
        ⟨⟨true,42811980352⟩,⟨true,42784756792⟩⟩, ⟨⟨false,3860106457⟩,⟨false,3863606424⟩⟩,
        ⟨⟨true,360503125⟩,⟨true,359928660⟩⟩, ⟨⟨false,34545658⟩,⟨false,34631812⟩⟩,
        ⟨⟨true,3410685⟩,⟨true,3398461⟩⟩, ⟨⟨false,341299⟩,⟨false,342996⟩⟩,
        ⟨⟨true,35110⟩,⟨true,34855⟩⟩, ⟨⟨false,3595⟩,⟨false,3662⟩⟩, ⟨⟨true,405⟩,⟨true,357⟩⟩,
        ⟨⟨false,20⟩,⟨false,68⟩⟩, ⟨⟨true,33⟩,⟨false,15⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1034470983742⟩,⟨false,1034696777115⟩⟩, [
        ⟨⟨false,1032238236824⟩,⟨false,1032465432129⟩⟩,
        ⟨⟨true,58383307707⟩,⟨true,58340896735⟩⟩, ⟨⟨false,4452487920⟩,⟨false,4457836735⟩⟩,
        ⟨⟨true,385556936⟩,⟨true,384837023⟩⟩, ⟨⟨false,35613958⟩,⟨false,35710661⟩⟩,
        ⟨⟨true,3454074⟩,⟨true,3441101⟩⟩, ⟨⟨false,342471⟩,⟨false,344252⟩⟩,
        ⟨⟨true,35102⟩,⟨true,34799⟩⟩, ⟨⟨false,3566⟩,⟨false,3679⟩⟩, ⟨⟨true,436⟩,⟨true,337⟩⟩,
        ⟨⟨false,4⟩,⟨false,100⟩⟩, ⟨⟨true,65⟩,⟨false,31⟩⟩], [
        ⟨⟨false,1034470983742⟩,⟨false,1034696777115⟩⟩,
        ⟨⟨true,58576264747⟩,⟨true,58533999975⟩⟩, ⟨⟨false,4470347733⟩,⟨false,4475725215⟩⟩,
        ⟨⟨true,387287303⟩,⟨true,386562990⟩⟩, ⟨⟨false,35785780⟩,⟨false,35883105⟩⟩,
        ⟨⟨true,3471638⟩,⟨true,3458576⟩⟩, ⟨⟨false,344280⟩,⟨false,346070⟩⟩,
        ⟨⟨true,35293⟩,⟨true,34987⟩⟩, ⟨⟨false,3585⟩,⟨false,3700⟩⟩, ⟨⟨true,437⟩,⟨true,341⟩⟩,
        ⟨⟨false,4⟩,⟨false,100⟩⟩, ⟨⟨true,65⟩,⟨false,31⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,1571815337922⟩,⟨false,1572110680993⟩⟩, [
        ⟨⟨false,1569281044391⟩,⟨false,1569578620602⟩⟩,
        ⟨⟨true,42846559614⟩,⟨true,42788838315⟩⟩, ⟨⟨false,5053526594⟩,⟨false,5060709388⟩⟩,
        ⟨⟨true,359348049⟩,⟨true,358481554⟩⟩, ⟨⟨false,36833609⟩,⟨false,36941252⟩⟩,
        ⟨⟨true,3394970⟩,⟨true,3381176⟩⟩, ⟨⟨false,345401⟩,⟨false,347276⟩⟩,
        ⟨⟨true,34971⟩,⟨true,34620⟩⟩, ⟨⟨false,3556⟩,⟨false,3717⟩⟩, ⟨⟨true,452⟩,⟨true,305⟩⟩,
        ⟨⟨true,12⟩,⟨false,132⟩⟩, ⟨⟨true,81⟩,⟨false,63⟩⟩], [
        ⟨⟨false,1571815337922⟩,⟨false,1572110680993⟩⟩,
        ⟨⟨true,43026339961⟩,⟨true,42968821192⟩⟩, ⟨⟨false,5071997573⟩,⟨false,5079212568⟩⟩,
        ⟨⟨true,361048778⟩,⟨true,360177608⟩⟩, ⟨⟨false,37006910⟩,⟨false,37115193⟩⟩,
        ⟨⟨true,3412458⟩,⟨true,3398574⟩⟩, ⟨⟨false,347214⟩,⟨false,349097⟩⟩,
        ⟨⟨true,35162⟩,⟨true,34808⟩⟩, ⟨⟨false,3575⟩,⟨false,3738⟩⟩, ⟨⟨true,453⟩,⟨true,309⟩⟩,
        ⟨⟨true,12⟩,⟨false,132⟩⟩, ⟨⟨true,81⟩,⟨false,63⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2049673310289⟩,⟨false,2050118197096⟩⟩, [
        ⟨⟨false,2045270064519⟩,⟨false,2045717696981⟩⟩,
        ⟨⟨true,1492102778⟩,⟨true,1407609341⟩⟩, ⟨⟨false,8780905342⟩,⟨false,8791414490⟩⟩,
        ⟨⟨true,12095633⟩,⟨true,10682435⟩⟩, ⟨⟨false,70138776⟩,⟨false,70328578⟩⟩,
        ⟨⟨true,120402⟩,⟨true,94926⟩⟩, ⟨⟨false,674116⟩,⟨false,677618⟩⟩,
        ⟨⟨true,1410⟩,⟨true,816⟩⟩, ⟨⟨false,7015⟩,⟨false,7240⟩⟩, ⟨⟨true,109⟩,⟨false,86⟩⟩,
        ⟨⟨false,5⟩,⟨false,198⟩⟩, ⟨⟨true,96⟩,⟨false,96⟩⟩], [
        ⟨⟨false,2049673310289⟩,⟨false,2050118197096⟩⟩,
        ⟨⟨true,1497667967⟩,⟨true,1413460145⟩⟩, ⟨⟨false,8816080379⟩,⟨false,8826642382⟩⟩,
        ⟨⟨true,12153911⟩,⟨true,10732096⟩⟩, ⟨⟨false,70476992⟩,⟨false,70668007⟩⟩,
        ⟨⟨true,121039⟩,⟨true,95400⟩⟩, ⟨⟨false,677677⟩,⟨false,681193⟩⟩,
        ⟨⟨true,1418⟩,⟨true,819⟩⟩, ⟨⟨false,7054⟩,⟨false,7281⟩⟩, ⟨⟨true,108⟩,⟨false,84⟩⟩,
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
    ⟨true, ⟨⟨false,954645022887⟩,⟨false,954950451600⟩⟩, [
        ⟨⟨false,950734165713⟩,⟨false,951041907809⟩⟩,
        ⟨⟨true,84697493930⟩,⟨true,84641144050⟩⟩, ⟨⟨false,7796339139⟩,⟨false,7806292324⟩⟩,
        ⟨⟨true,741676950⟩,⟨true,740120711⟩⟩, ⟨⟨false,72108629⟩,⟨false,72334180⟩⟩,
        ⟨⟨true,7212024⟩,⟨true,7180774⟩⟩, ⟨⟨false,728204⟩,⟨false,732436⟩⟩,
        ⟨⟨true,75544⟩,⟨true,74952⟩⟩, ⟨⟨false,7799⟩,⟨false,7905⟩⟩, ⟨⟨true,855⟩,⟨true,804⟩⟩,
        ⟨⟨false,65⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,10⟩⟩], [
        ⟨⟨false,954645022887⟩,⟨false,954950451600⟩⟩,
        ⟨⟨true,85069053023⟩,⟨true,85012285933⟩⟩, ⟨⟨false,7832503348⟩,⟨false,7842532412⟩⟩,
        ⟨⟨true,745290428⟩,⟨true,743722478⟩⟩, ⟨⟨false,72473932⟩,⟨false,72701161⟩⟩,
        ⟨⟨true,7249865⟩,⟨true,7218389⟩⟩, ⟨⟨false,732125⟩,⟨false,736387⟩⟩,
        ⟨⟨true,75961⟩,⟨true,75368⟩⟩, ⟨⟨false,7843⟩,⟨false,7949⟩⟩, ⟨⟨true,858⟩,⟨true,809⟩⟩,
        ⟨⟨false,65⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,10⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,1635637044688⟩,⟨false,1636026651753⟩⟩, [
        ⟨⟨false,1631293404285⟩,⟨false,1631684689013⟩⟩,
        ⟨⟨true,106158522999⟩,⟨true,106074346177⟩⟩, ⟨⟨false,8660465516⟩,⟨false,8673648427⟩⟩,
        ⟨⟨true,780611299⟩,⟨true,778800964⟩⟩, ⟨⟨false,73942535⟩,⟨false,74186874⟩⟩,
        ⟨⟨true,7303562⟩,⟨true,7270937⟩⟩, ⟨⟨false,732734⟩,⟨false,737097⟩⟩,
        ⟨⟨true,75808⟩,⟨true,75167⟩⟩, ⟨⟨false,7792⟩,⟨false,7946⟩⟩, ⟨⟨true,887⟩,⟨true,788⟩⟩,
        ⟨⟨false,49⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,26⟩⟩], [
        ⟨⟨false,1635637044688⟩,⟨false,1636026651753⟩⟩,
        ⟨⟨true,106549537067⟩,⟨true,106464863101⟩⟩, ⟨⟨false,8697548505⟩,⟨false,8710814182⟩⟩,
        ⟨⟨true,784270495⟩,⟨true,782447924⟩⟩, ⟨⟨false,74310119⟩,⟨false,74556174⟩⟩,
        ⟨⟨true,7341525⟩,⟨true,7308670⟩⟩, ⟨⟨false,736662⟩,⟨false,741054⟩⟩,
        ⟨⟨true,76225⟩,⟨true,75583⟩⟩, ⟨⟨false,7836⟩,⟨false,7990⟩⟩, ⟨⟨true,890⟩,⟨true,793⟩⟩,
        ⟨⟨false,49⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,26⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,2070643816937⟩,⟨false,2071095119623⟩⟩, [
        ⟨⟨false,2066086805599⟩,⟨false,2066539756613⟩⟩,
        ⟨⟨true,94667382766⟩,⟨true,94564539787⟩⟩, ⟨⟨false,9086454758⟩,⟨false,9100787229⟩⟩,
        ⟨⟨true,762534304⟩,⟨true,760631429⟩⟩, ⟨⟨false,74767703⟩,⟨false,75018986⟩⟩,
        ⟨⟨true,7264164⟩,⟨true,7231006⟩⟩, ⟨⟨false,734659⟩,⟨false,739093⟩⟩,
        ⟨⟨true,75730⟩,⟨true,75041⟩⟩, ⟨⟨false,7779⟩,⟨false,7981⟩⟩, ⟨⟨true,903⟩,⟨true,756⟩⟩,
        ⟨⟨false,33⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,58⟩⟩], [
        ⟨⟨false,2070643816937⟩,⟨false,2071095119623⟩⟩,
        ⟨⟨true,95049314105⟩,⟨true,94946006262⟩⟩, ⟨⟨false,9123951336⟩,⟨false,9138368524⟩⟩,
        ⟨⟨true,766173733⟩,⟨true,764258467⟩⟩, ⟨⟨false,75136260⟩,⟨false,75389273⟩⟩,
        ⟨⟨true,7302076⟩,⟨true,7268691⟩⟩, ⟨⟨false,738588⟩,⟨false,743052⟩⟩,
        ⟨⟨true,76147⟩,⟨true,75457⟩⟩, ⟨⟨false,7823⟩,⟨false,8025⟩⟩, ⟨⟨true,906⟩,⟨true,761⟩⟩,
        ⟨⟨false,33⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,58⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,2319471733581⟩,⟨false,2320019219506⟩⟩, [
        ⟨⟨false,2313986255028⟩,⟨false,2314535700547⟩⟩,
        ⟨⟨true,73652649734⟩,⟨true,73533830844⟩⟩, ⟨⟨false,10938167552⟩,⟨false,10954325820⟩⟩,
        ⟨⟨true,593408015⟩,⟨true,591286773⟩⟩, ⟨⟨false,90715845⟩,⟨false,91000367⟩⟩,
        ⟨⟨true,5717943⟩,⟨true,5679948⟩⟩, ⟨⟨false,888129⟩,⟨false,893264⟩⟩,
        ⟨⟨true,60208⟩,⟨true,59396⟩⟩, ⟨⟨false,9360⟩,⟨false,9613⟩⟩, ⟨⟨true,761⟩,⟨true,565⟩⟩,
        ⟨⟨false,29⟩,⟨false,223⟩⟩, ⟨⟨true,102⟩,⟨false,90⟩⟩], [
        ⟨⟨false,2319471733581⟩,⟨false,2320019219506⟩⟩,
        ⟨⟨true,73949764733⟩,⟨true,73830490398⟩⟩, ⟨⟨false,10983667422⟩,⟨false,10999907106⟩⟩,
        ⟨⟨true,596271609⟩,⟨true,594137105⟩⟩, ⟨⟨false,91161407⟩,⟨false,91447873⟩⟩,
        ⟨⟨true,5748060⟩,⟨true,5709803⟩⟩, ⟨⟨false,892859⟩,⟨false,898028⟩⟩,
        ⟨⟨true,60543⟩,⟨true,59729⟩⟩, ⟨⟨false,9411⟩,⟨false,9667⟩⟩, ⟨⟨true,763⟩,⟨true,569⟩⟩,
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
        (hz : (⟨⟨false,858993459200⟩,⟨false,876173328384⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 0 bands d0 d1 θ :=
    enclose (p := 0) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,858993459200⟩,⟨false,876173328384⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P0Z25B0
