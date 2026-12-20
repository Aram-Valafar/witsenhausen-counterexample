import Discharge.CalEarly.P1Z26D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z26B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P1Z26D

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

private def midA : Iv := ⟨⟨false,7210554662090⟩,⟨false,7213815735458⟩⟩
private def halfA : Iv := ⟨⟨false,3665381448358⟩,⟨false,3665420892685⟩⟩
private def midB : Iv := ⟨⟨false,14672183141421⟩,⟨false,14675561498969⟩⟩
private def halfB : Iv := ⟨⟨false,3796247030968⟩,⟨false,3796324870831⟩⟩
private def midDiff : Iv := ⟨⟨true,7461745763514⟩,⟨true,7461628479329⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3706235274173⟩,⟨true,3706172733858⟩⟩,
    ⟨⟨false,128641649058⟩,⟨false,128641738542⟩⟩, ⟨⟨false,433458953⟩,⟨false,433642837⟩⟩,
    ⟨⟨true,20272439⟩,⟨true,20270407⟩⟩, ⟨⟨true,482144⟩,⟨true,481967⟩⟩,
    ⟨⟨false,23885⟩,⟨false,23894⟩⟩, ⟨⟨false,527⟩,⟨false,531⟩⟩, ⟨⟨true,16⟩,⟨true,14⟩⟩,
    ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3706171094142⟩,⟨false,3706236969214⟩⟩,
    ⟨⟨false,129400831430⟩,⟨false,129401528483⟩⟩, ⟨⟨false,817784607⟩,⟨false,817943911⟩⟩,
    ⟨⟨true,15725986⟩,⟨true,15724322⟩⟩, ⟨⟨true,773045⟩,⟨true,772936⟩⟩,
    ⟨⟨false,15003⟩,⟨false,15010⟩⟩, ⟨⟨false,813⟩,⟨false,816⟩⟩, ⟨⟨true,10⟩,⟨true,8⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,933294751192⟩,⟨false,933594806523⟩⟩, [
        ⟨⟨false,929478919645⟩,⟨false,929784244543⟩⟩,
        ⟨⟨true,82717322693⟩,⟨true,82629358490⟩⟩, ⟨⟨false,7601003576⟩,⟨false,7616574924⟩⟩,
        ⟨⟨true,723047646⟩,⟨true,720721387⟩⟩, ⟨⟨false,70143961⟩,⟨false,70466039⟩⟩,
        ⟨⟨true,7021341⟩,⟨true,6978460⟩⟩, ⟨⟨false,707076⟩,⟨false,712681⟩⟩,
        ⟨⟨true,73469⟩,⟨true,72722⟩⟩, ⟨⟨false,7561⟩,⟨false,7687⟩⟩, ⟨⟨true,829⟩,⟨true,777⟩⟩,
        ⟨⟨false,63⟩,⟨false,111⟩⟩, ⟨⟨true,38⟩,⟨false,11⟩⟩], [
        ⟨⟨false,933294751192⟩,⟨false,933594806523⟩⟩,
        ⟨⟨true,83079272919⟩,⟨true,82991045386⟩⟩, ⟨⟨false,7636208353⟩,⟨false,7651852868⟩⟩,
        ⟨⟨true,726563029⟩,⟨true,724224201⟩⟩, ⟨⟨false,70498918⟩,⟨false,70822868⟩⟩,
        ⟨⟨true,7058117⟩,⟨true,7014978⟩⟩, ⟨⟨false,710880⟩,⟨false,716522⟩⟩,
        ⟨⟨true,73874⟩,⟨true,73120⟩⟩, ⟨⟨false,7602⟩,⟨false,7729⟩⟩, ⟨⟨true,832⟩,⟨true,780⟩⟩,
        ⟨⟨false,63⟩,⟨false,112⟩⟩, ⟨⟨true,38⟩,⟨false,11⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1608899646713⟩,⟨false,1609280443181⟩⟩, [
        ⟨⟨false,1604656449021⟩,⟨false,1605042938844⟩⟩,
        ⟨⟨true,103938295638⟩,⟨true,103798902371⟩⟩, ⟨⟨false,8452511988⟩,⟨false,8472777016⟩⟩,
        ⟨⟨true,761434467⟩,⟨true,758766791⟩⟩, ⟨⟨false,71944875⟩,⟨false,72290878⟩⟩,
        ⟨⟨true,7111427⟩,⟨true,7066873⟩⟩, ⟨⟨false,711510⟩,⟨false,717267⟩⟩,
        ⟨⟨true,73730⟩,⟨true,72933⟩⟩, ⟨⟨false,7554⟩,⟨false,7728⟩⟩, ⟨⟨true,861⟩,⟨true,761⟩⟩,
        ⟨⟨false,47⟩,⟨false,143⟩⟩, ⟨⟨true,70⟩,⟨false,27⟩⟩], [
        ⟨⟨false,1608899646713⟩,⟨false,1609280443181⟩⟩,
        ⟨⟨true,104319396311⟩,⟨true,104179677183⟩⟩, ⟨⟨false,8488620415⟩,⟨false,8508965310⟩⟩,
        ⟨⟨true,764994775⟩,⟨true,762313985⟩⟩, ⟨⟨false,72302066⟩,⟨false,72649979⟩⟩,
        ⟨⟨true,7148320⟩,⟨true,7103504⟩⟩, ⟨⟨false,715320⟩,⟨false,721113⟩⟩,
        ⟨⟨true,74135⟩,⟨true,73331⟩⟩, ⟨⟨false,7595⟩,⟨false,7770⟩⟩, ⟨⟨true,864⟩,⟨true,764⟩⟩,
        ⟨⟨false,47⟩,⟨false,144⟩⟩, ⟨⟨true,70⟩,⟨false,27⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2046920700552⟩,⟨false,2047361496198⟩⟩, [
        ⟨⟨false,2042461020157⟩,⟨false,2042907893520⟩⟩,
        ⟨⟨true,92322637648⟩,⟨true,92148893013⟩⟩, ⟨⟨false,8883880280⟩,⟨false,8906149727⟩⟩,
        ⟨⟨true,743106534⟩,⟨true,740298055⟩⟩, ⟨⟨false,72782297⟩,⟨false,73138025⟩⟩,
        ⟨⟨true,7071410⟩,⟨true,7026163⟩⟩, ⟨⟨false,713464⟩,⟨false,719305⟩⟩,
        ⟨⟨true,73650⟩,⟨true,72805⟩⟩, ⟨⟨false,7541⟩,⟨false,7763⟩⟩, ⟨⟨true,877⟩,⟨true,729⟩⟩,
        ⟨⟨false,31⟩,⟨false,175⟩⟩, ⟨⟨true,86⟩,⟨false,59⟩⟩], [
        ⟨⟨false,2046920700552⟩,⟨false,2047361496198⟩⟩,
        ⟨⟨true,92694513800⟩,⟨true,92520483964⟩⟩, ⟨⟨false,8920409098⟩,⟨false,8942760410⟩⟩,
        ⟨⟨true,746646735⟩,⟨true,743824972⟩⟩, ⟨⟨false,73140482⟩,⟨false,73498131⟩⟩,
        ⟨⟨true,7108252⟩,⟨true,7062744⟩⟩, ⟨⟨false,717277⟩,⟨false,723153⟩⟩,
        ⟨⟨true,74055⟩,⟨true,73203⟩⟩, ⟨⟨false,7582⟩,⟨false,7805⟩⟩, ⟨⟨true,880⟩,⟨true,732⟩⟩,
        ⟨⟨false,31⟩,⟨false,176⟩⟩, ⟨⟨true,86⟩,⟨false,59⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2301264977132⟩,⟨false,2301802435054⟩⟩, [
        ⟨⟨false,2295853564618⟩,⟨false,2296398185181⟩⟩,
        ⟨⟨true,70819830972⟩,⟨true,70620610550⟩⟩, ⟨⟨false,10780452390⟩,⟨false,10806128380⟩⟩,
        ⟨⟨true,569732116⟩,⟨true,566493838⟩⟩, ⟨⟨false,89143506⟩,⟨false,89558551⟩⟩,
        ⟨⟨true,5484098⟩,⟨true,5430913⟩⟩, ⟨⟨false,871101⟩,⟨false,878007⟩⟩,
        ⟨⟨true,57699⟩,⟨true,56690⟩⟩, ⟨⟨false,9165⟩,⟨false,9442⟩⟩, ⟨⟨true,730⟩,⟨true,533⟩⟩,
        ⟨⟨false,28⟩,⟨false,220⟩⟩, ⟨⟨true,102⟩,⟨false,91⟩⟩], [
        ⟨⟨false,2301264977132⟩,⟨false,2301802435054⟩⟩,
        ⟨⟨true,71104690959⟩,⟨true,70905229963⟩⟩, ⟨⟨false,10825198188⟩,⟨false,10850952548⟩⟩,
        ⟨⟨true,572475267⟩,⟨true,569222508⟩⟩, ⟨⟨false,89580841⟩,⟨false,89998088⟩⟩,
        ⟨⟨true,5512925⟩,⟨true,5459432⟩⟩, ⟨⟨false,875739⟩,⟨false,882687⟩⟩,
        ⟨⟨true,58016⟩,⟨true,57000⟩⟩, ⟨⟨false,9215⟩,⟨false,9495⟩⟩, ⟨⟨true,733⟩,⟨true,535⟩⟩,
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
    ⟨true, ⟨⟨false,1949344994461⟩,⟨false,1950328282228⟩⟩, [
        ⟨⟨false,1940908651561⟩,⟨false,1941891781693⟩⟩,
        ⟨⟨true,178088728195⟩,⟨true,177824471579⟩⟩,
        ⟨⟨false,16809650064⟩,⟨false,16854542511⟩⟩, ⟨⟨true,1639296404⟩,⟨true,1632692722⟩⟩,
        ⟨⟨false,162266327⟩,⟨false,163175747⟩⟩, ⟨⟨true,16559998⟩,⟨true,16439061⟩⟩,
        ⟨⟨false,1692050⟩,⟨false,1707829⟩⟩, ⟨⟨true,178503⟩,⟨true,176446⟩⟩,
        ⟨⟨false,18584⟩,⟨false,18881⟩⟩, ⟨⟨true,2034⟩,⟨true,1959⟩⟩,
        ⟨⟨false,189⟩,⟨false,241⟩⟩, ⟨⟨true,52⟩,⟨true,2⟩⟩], [
        ⟨⟨false,1949344994461⟩,⟨false,1950328282228⟩⟩,
        ⟨⟨true,178909360353⟩,⟨true,178643965224⟩⟩,
        ⟨⟨false,16891104462⟩,⟨false,16936234754⟩⟩, ⟨⟨true,1647587438⟩,⟨true,1640945649⟩⟩,
        ⟨⟨false,163115883⟩,⟨false,164030821⟩⟩, ⟨⟨true,16649364⟩,⟨true,16527670⟩⟩,
        ⟨⟨false,1701392⟩,⟨false,1717274⟩⟩, ⟨⟨true,179510⟩,⟨true,177441⟩⟩,
        ⟨⟨false,18692⟩,⟨false,18988⟩⟩, ⟨⟨true,2046⟩,⟨true,1969⟩⟩,
        ⟨⟨false,191⟩,⟨false,242⟩⟩, ⟨⟨true,52⟩,⟨true,2⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,2830105826435⟩,⟨false,2831387372860⟩⟩, [
        ⟨⟨false,2821034851656⟩,⟨false,2822316015711⟩⟩,
        ⟨⟨true,208230932828⟩,⟨true,207873173125⟩⟩,
        ⟨⟨false,18074322499⟩,⟨false,18127423681⟩⟩, ⟨⟨true,1698182166⟩,⟨true,1690973954⟩⟩,
        ⟨⟨false,165091842⟩,⟨false,166044007⟩⟩, ⟨⟨true,16704485⟩,⟨true,16580565⟩⟩,
        ⟨⟨false,1699283⟩,⟨false,1715300⟩⟩, ⟨⟨true,178918⟩,⟨true,176805⟩⟩,
        ⟨⟨false,18585⟩,⟨false,18930⟩⟩, ⟨⟨true,2066⟩,⟨true,1943⟩⟩,
        ⟨⟨false,173⟩,⟨false,273⟩⟩, ⟨⟨true,84⟩,⟨false,14⟩⟩], [
        ⟨⟨false,2830105826435⟩,⟨false,2831387372860⟩⟩,
        ⟨⟨true,209080936900⟩,⟨true,208721913993⟩⟩,
        ⟨⟨false,18157195047⟩,⟨false,18210546491⟩⟩, ⟨⟨true,1706545243⟩,⟨true,1699297927⟩⟩,
        ⟨⟨false,165945038⟩,⟨false,166902797⟩⟩, ⟨⟨true,16794048⟩,⟨true,16669363⟩⟩,
        ⟨⟨false,1708636⟩,⟨false,1724755⟩⟩, ⟨⟨true,179925⟩,⟨true,177802⟩⟩,
        ⟨⟨false,18693⟩,⟨false,19037⟩⟩, ⟨⟨true,2078⟩,⟨true,1953⟩⟩,
        ⟨⟨false,175⟩,⟨false,274⟩⟩, ⟨⟨true,84⟩,⟨false,14⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,3183697368568⟩,⟨false,3185112394505⟩⟩, [
        ⟨⟨false,3174475061084⟩,⟨false,3175890122754⟩⟩,
        ⟨⟨true,199747601833⟩,⟨true,199355837821⟩⟩,
        ⟨⟨false,18375648436⟩,⟨false,18430310606⟩⟩, ⟨⟨true,1685708663⟩,⟨true,1678404535⟩⟩,
        ⟨⟨false,165652286⟩,⟨false,166610948⟩⟩, ⟨⟨true,16678011⟩,⟨true,16553623⟩⟩,
        ⟨⟨false,1700561⟩,⟨false,1716647⟩⟩, ⟨⟨true,178872⟩,⟨true,176711⟩⟩,
        ⟨⟨false,18570⟩,⟨false,18963⟩⟩, ⟨⟨true,2082⟩,⟨true,1911⟩⟩,
        ⟨⟨false,157⟩,⟨false,305⟩⟩, ⟨⟨true,100⟩,⟨false,46⟩⟩], [
        ⟨⟨false,3183697368568⟩,⟨false,3185112394505⟩⟩,
        ⟨⟨true,200591329258⟩,⟨true,200198327230⟩⟩,
        ⟨⟨false,18458803231⟩,⟨false,18513715186⟩⟩, ⟨⟨true,1694058429⟩,⟨true,1686715099⟩⟩,
        ⟨⟨false,166506133⟩,⟨false,167470396⟩⟩, ⟨⟨true,16767541⟩,⟨true,16642386⟩⟩,
        ⟨⟨false,1709915⟩,⟨false,1726103⟩⟩, ⟨⟨true,179879⟩,⟨true,177708⟩⟩,
        ⟨⟨false,18678⟩,⟨false,19070⟩⟩, ⟨⟨true,2094⟩,⟨true,1921⟩⟩,
        ⟨⟨false,159⟩,⟨false,306⟩⟩, ⟨⟨true,100⟩,⟨false,46⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,3309821787831⟩,⟨false,3311324392525⟩⟩, [
        ⟨⟨false,3300147631592⟩,⟨false,3301650911568⟩⟩,
        ⟨⟨true,189319899704⟩,⟨true,188914806335⟩⟩,
        ⟨⟨false,19275847180⟩,⟨false,19332465806⟩⟩, ⟨⟨true,1604966722⟩,⟨true,1597435839⟩⟩,
        ⟨⟨false,173151686⟩,⟨false,174137522⟩⟩, ⟨⟨true,15959697⟩,⟨true,15831764⟩⟩,
        ⟨⟨false,1771202⟩,⟨false,1787776⟩⟩, ⟨⟨true,171780⟩,⟨true,169530⟩⟩,
        ⟨⟨false,19277⟩,⟨false,19722⟩⟩, ⟨⟨true,2029⟩,⟨true,1809⟩⟩,
        ⟨⟨false,145⟩,⟨false,341⟩⟩, ⟨⟨true,116⟩,⟨false,78⟩⟩], [
        ⟨⟨false,3309821787831⟩,⟨false,3311324392525⟩⟩,
        ⟨⟨true,190123103525⟩,⟨true,189716783765⟩⟩,
        ⟨⟨false,19362767257⟩,⟨false,19419635833⟩⟩, ⟨⟨true,1612955625⟩,⟨true,1605385392⟩⟩,
        ⟨⟨false,174041026⟩,⟨false,175032542⟩⟩, ⟨⟨true,16045654⟩,⟨true,15916945⟩⟩,
        ⟨⟨false,1780920⟩,⟨false,1797598⟩⟩, ⟨⟨true,172748⟩,⟨true,170486⟩⟩,
        ⟨⟨false,19388⟩,⟨false,19832⟩⟩, ⟨⟨true,2040⟩,⟨true,1819⟩⟩,
        ⟨⟨false,147⟩,⟨false,342⟩⟩, ⟨⟨true,116⟩,⟨false,78⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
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
        (hz : (⟨⟨true,412316860416⟩,⟨true,395136991232⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 1 bands d0 d1 θ :=
    enclose (p := 1) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,412316860416⟩,⟨true,395136991232⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z26B0
