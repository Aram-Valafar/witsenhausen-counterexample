import Discharge.CalEarly.P1Z53D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z53B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P1Z53D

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

private def midA : Iv := ⟨⟨false,7375200771998⟩,⟨false,7376831364955⟩⟩
private def halfA : Iv := ⟨⟨false,3667354184309⟩,⟨false,3667373934838⟩⟩
private def midB : Iv := ⟨⟨false,14842715038235⟩,⟨false,14844404328027⟩⟩
private def halfB : Iv := ⟨⟨false,3800160081923⟩,⟨false,3800199028239⟩⟩
private def midDiff : Iv := ⟨⟨true,7467572963074⟩,⟨true,7467514266233⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3709382835707⟩,⟨true,3709350133948⟩⟩,
    ⟨⟨false,128646004411⟩,⟨false,128646049389⟩⟩, ⟨⟨false,442729220⟩,⟨false,442821186⟩⟩,
    ⟨⟨true,20170540⟩,⟨true,20169521⟩⟩, ⟨⟨true,490681⟩,⟨true,490589⟩⟩,
    ⟨⟨false,23658⟩,⟨false,23665⟩⟩, ⟨⟨false,536⟩,⟨false,539⟩⟩, ⟨⟨true,15⟩,⟨true,13⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3709350648861⟩,⟨false,3709382334621⟩⟩,
    ⟨⟨false,129435619470⟩,⟨false,129435968605⟩⟩, ⟨⟨false,825820291⟩,⟨false,825899956⟩⟩,
    ⟨⟨true,15643034⟩,⟨true,15642197⟩⟩, ⟨⟨true,778196⟩,⟨true,778139⟩⟩,
    ⟨⟨false,14865⟩,⟨false,14871⟩⟩, ⟨⟨false,820⟩,⟨false,824⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,947804867472⟩,⟨false,947962095104⟩⟩, [
        ⟨⟨false,943923190188⟩,⟨false,944084160829⟩⟩,
        ⟨⟨true,84063383515⟩,⟨true,84012815222⟩⟩, ⟨⟨false,7736649620⟩,⟨false,7746689820⟩⟩,
        ⟨⟨true,735923874⟩,⟨true,734305298⟩⟩, ⟨⟨false,71529794⟩,⟨false,71766330⟩⟩,
        ⟨⟨true,7154922⟩,⟨true,7122122⟩⟩, ⟨⟨false,722172⟩,⟨false,726604⟩⟩,
        ⟨⟨true,74939⟩,⟨true,74327⟩⟩, ⟨⟨false,7730⟩,⟨false,7841⟩⟩, ⟨⟨true,845⟩,⟨true,793⟩⟩,
        ⟨⟨false,64⟩,⟨false,114⟩⟩, ⟨⟨true,38⟩,⟨false,10⟩⟩], [
        ⟨⟨false,947804867472⟩,⟨false,947962095104⟩⟩,
        ⟨⟨true,84431992350⟩,⟨true,84381108601⟩⟩, ⟨⟨false,7772529951⟩,⟨false,7782638953⟩⟩,
        ⟨⟨true,739508112⟩,⟨true,737878272⟩⟩, ⟨⟨false,71892130⟩,⟨false,72130332⟩⟩,
        ⟨⟨true,7192457⟩,⟨true,7159425⟩⟩, ⟨⟨false,726057⟩,⟨false,730526⟩⟩,
        ⟨⟨true,75355⟩,⟨true,74734⟩⟩, ⟨⟨false,7776⟩,⟨false,7885⟩⟩, ⟨⟨true,853⟩,⟨true,799⟩⟩,
        ⟨⟨false,64⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,10⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1627078509817⟩,⟨false,1627282090998⟩⟩, [
        ⟨⟨false,1622765482639⟩,⟨false,1622972441622⟩⟩,
        ⟨⟨true,105456420983⟩,⟨true,105373799125⟩⟩, ⟨⟨false,8597496500⟩,⟨false,8611054672⟩⟩,
        ⟨⟨true,774718765⟩,⟨true,772828043⟩⟩, ⟨⟨false,73355860⟩,⟨false,73612277⟩⟩,
        ⟨⟨true,7246125⟩,⟨true,7211887⟩⟩, ⟨⟨false,726680⟩,⟨false,731249⟩⟩,
        ⟨⟨true,75202⟩,⟨true,74541⟩⟩, ⟨⟨false,7723⟩,⟨false,7882⟩⟩, ⟨⟨true,877⟩,⟨true,777⟩⟩,
        ⟨⟨false,48⟩,⟨false,146⟩⟩, ⟨⟨true,70⟩,⟨false,26⟩⟩], [
        ⟨⟨false,1627078509817⟩,⟨false,1627282090998⟩⟩,
        ⟨⟨true,105844407575⟩,⟨true,105761396176⟩⟩, ⟨⟨false,8634292025⟩,⟨false,8647925761⟩⟩,
        ⟨⟨true,778348535⟩,⟨true,776446025⟩⟩, ⟨⟨false,73720467⟩,⟨false,73978587⟩⟩,
        ⟨⟨true,7283779⟩,⟨true,7249307⟩⟩, ⟨⟨false,730573⟩,⟨false,735178⟩⟩,
        ⟨⟨true,75618⟩,⟨true,74948⟩⟩, ⟨⟨false,7769⟩,⟨false,7926⟩⟩, ⟨⟨true,885⟩,⟨true,783⟩⟩,
        ⟨⟨false,48⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,26⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2063060789009⟩,⟨false,2063305156756⟩⟩, [
        ⟨⟨false,2058533594426⟩,⟨false,2058781425635⟩⟩,
        ⟨⟨true,93931603993⟩,⟨true,93827281532⟩⟩, ⟨⟨false,9024875244⟩,⟨false,9039758284⟩⟩,
        ⟨⟨true,756580101⟩,⟨true,754586626⟩⟩, ⟨⟨false,74183887⟩,⟨false,74447851⟩⟩,
        ⟨⟨true,7206588⟩,⟨true,7171785⟩⟩, ⟨⟨false,728609⟩,⟨false,733254⟩⟩,
        ⟨⟨true,75124⟩,⟨true,74414⟩⟩, ⟨⟨false,7710⟩,⟨false,7917⟩⟩, ⟨⟨true,893⟩,⟨true,745⟩⟩,
        ⟨⟨false,32⟩,⟨false,178⟩⟩, ⟨⟨true,86⟩,⟨false,58⟩⟩], [
        ⟨⟨false,2063060789009⟩,⟨false,2063305156756⟩⟩,
        ⟨⟨true,94310473065⟩,⟨true,94205796112⟩⟩, ⟨⟨false,9062085947⟩,⟨false,9077046481⟩⟩,
        ⟨⟨true,760190027⟩,⟨true,758184610⟩⟩, ⟨⟨false,74549471⟩,⟨false,74815151⟩⟩,
        ⟨⟨true,7244193⟩,⟨true,7209155⟩⟩, ⟨⟨false,732505⟩,⟨false,737186⟩⟩,
        ⟨⟨true,75540⟩,⟨true,74821⟩⟩, ⟨⟨false,7756⟩,⟨false,7961⟩⟩, ⟨⟨true,901⟩,⟨true,751⟩⟩,
        ⟨⟨false,32⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,58⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2313666082088⟩,⟨false,2313969606178⟩⟩, [
        ⟨⟨false,2308203313472⟩,⟨false,2308510946955⟩⟩,
        ⟨⟨true,72763411931⟩,⟨true,72644074436⟩⟩, ⟨⟨false,10890394821⟩,⟨false,10907185648⟩⟩,
        ⟨⟨true,586170691⟩,⟨true,583936035⟩⟩, ⟨⟨false,90254686⟩,⟨false,90555455⟩⟩,
        ⟨⟨true,5648358⟩,⟨true,5608241⟩⟩, ⟨⟨false,883278⟩,⟨false,888688⟩⟩,
        ⟨⟨true,59481⟩,⟨true,58638⟩⟩, ⟨⟨false,9304⟩,⟨false,9560⟩⟩, ⟨⟨true,749⟩,⟨true,552⟩⟩,
        ⟨⟨false,28⟩,⟨false,222⟩⟩, ⟨⟨true,102⟩,⟨false,90⟩⟩], [
        ⟨⟨false,2313666082088⟩,⟨false,2313969606178⟩⟩,
        ⟨⟨true,73056804566⟩,⟨true,72937144611⟩⟩, ⟨⟨false,10935671904⟩,⟨false,10952535492⟩⟩,
        ⟨⟨true,588998617⟩,⟨true,586751196⟩⟩, ⟨⟨false,90697890⟩,⟨false,91000592⟩⟩,
        ⟨⟨true,5678104⟩,⟨true,5637716⟩⟩, ⟨⟨false,887981⟩,⟨false,893430⟩⟩,
        ⟨⟨true,59811⟩,⟨true,58962⟩⟩, ⟨⟨false,9358⟩,⟨false,9615⟩⟩, ⟨⟨true,756⟩,⟨true,557⟩⟩,
        ⟨⟨false,28⟩,⟨false,224⟩⟩, ⟨⟨true,102⟩,⟨false,90⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
    ⟨true, ⟨⟨false,1984574300128⟩,⟨false,1985229140478⟩⟩, [
        ⟨⟨false,1975982701980⟩,⟨false,1976633218367⟩⟩,
        ⟨⟨true,181306994505⟩,⟨true,181132283980⟩⟩,
        ⟨⟨false,17130354932⟩,⟨false,17161627592⟩⟩, ⟨⟨true,1669333739⟩,⟨true,1664520513⟩⟩,
        ⟨⟨false,165486913⟩,⟨false,166174444⟩⟩, ⟨⟨true,16864411⟩,⟨true,16770205⟩⟩,
        ⟨⟨false,1726552⟩,⟨false,1739155⟩⟩, ⟨⟨true,181764⟩,⟨true,180075⟩⟩,
        ⟨⟨false,18971⟩,⟨false,19225⟩⟩, ⟨⟨true,2069⟩,⟨true,2000⟩⟩,
        ⟨⟨false,194⟩,⟨false,244⟩⟩, ⟨⟨true,52⟩,⟨true,2⟩⟩], [
        ⟨⟨false,1984574300128⟩,⟨false,1985229140478⟩⟩,
        ⟨⟨true,182143203727⟩,⟨true,181967213507⟩⟩,
        ⟨⟨false,17213373528⟩,⟨false,17244873641⟩⟩, ⟨⟨true,1677782409⟩,⟨true,1672934461⟩⟩,
        ⟨⟨false,166353261⟩,⟨false,167045729⟩⟩, ⟨⟨true,16955462⟩,⟨true,16860584⟩⟩,
        ⟨⟨false,1736081⟩,⟨false,1748779⟩⟩, ⟨⟨true,182790⟩,⟨true,181094⟩⟩,
        ⟨⟨false,19083⟩,⟨false,19334⟩⟩, ⟨⟨true,2083⟩,⟨true,2011⟩⟩,
        ⟨⟨false,195⟩,⟨false,246⟩⟩, ⟨⟨true,52⟩,⟨true,2⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,2871175833056⟩,⟨false,2872078467791⟩⟩, [
        ⟨⟨false,2861945167185⟩,⟨false,2862842345523⟩⟩,
        ⟨⟨true,211655892445⟩,⟨true,211416637362⟩⟩,
        ⟨⟨false,18405758144⟩,⟨false,18443325331⟩⟩, ⟨⟨true,1728614904⟩,⟨true,1723315886⟩⟩,
        ⟨⟨false,168337871⟩,⟨false,169060943⟩⟩, ⟨⟨true,17009754⟩,⟨true,16912993⟩⟩,
        ⟨⟨false,1733852⟩,⟨false,1746667⟩⟩, ⟨⟨true,182181⟩,⟨true,180438⟩⟩,
        ⟨⟨false,18972⟩,⟨false,19274⟩⟩, ⟨⟨true,2101⟩,⟨true,1984⟩⟩,
        ⟨⟨false,178⟩,⟨false,276⟩⟩, ⟨⟨true,84⟩,⟨false,14⟩⟩], [
        ⟨⟨false,2871175833056⟩,⟨false,2872078467791⟩⟩,
        ⟨⟨true,212521710716⟩,⟨true,212281032120⟩⟩,
        ⟨⟨false,18490205815⟩,⟨false,18528012882⟩⟩, ⟨⟨true,1737136134⟩,⟨true,1731801437⟩⟩,
        ⟨⟨false,169207890⟩,⟨false,169935964⟩⟩, ⟨⟨true,17101001⟩,⟨true,17003566⟩⟩,
        ⟨⟨false,1743392⟩,⟨false,1756300⟩⟩, ⟨⟨true,183207⟩,⟨true,181457⟩⟩,
        ⟨⟨false,19084⟩,⟨false,19383⟩⟩, ⟨⟨true,2115⟩,⟨true,1995⟩⟩,
        ⟨⟨false,179⟩,⟨false,278⟩⟩, ⟨⟨true,84⟩,⟨false,14⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,3223044509024⟩,⟨false,3224065457406⟩⟩, [
        ⟨⟨false,3213663498650⟩,⟨false,3214679157619⟩⟩,
        ⟨⟨true,203212440970⟩,⟨true,202950833405⟩⟩,
        ⟨⟨false,18705639536⟩,⟨false,18744207561⟩⟩, ⟨⟨true,1716195540⟩,⟨true,1710830682⟩⟩,
        ⟨⟨false,168896280⟩,⟨false,169624184⟩⟩, ⟨⟨true,16983355⟩,⟨true,16886215⟩⟩,
        ⟨⟨false,1735128⟩,⟨false,1748004⟩⟩, ⟨⟨true,182135⟩,⟨true,180344⟩⟩,
        ⟨⟨false,18957⟩,⟨false,19307⟩⟩, ⟨⟨true,2117⟩,⟨true,1952⟩⟩,
        ⟨⟨false,162⟩,⟨false,308⟩⟩, ⟨⟨true,100⟩,⟨false,46⟩⟩], [
        ⟨⟨false,3223044509024⟩,⟨false,3224065457406⟩⟩,
        ⟨⟨true,204072019385⟩,⟨true,203809009101⟩⟩,
        ⟨⟨false,18790368125⟩,⟨false,18829175342⟩⟩, ⟨⟨true,1724703509⟩,⟨true,1719302885⟩⟩,
        ⟨⟨false,169766949⟩,⟨false,170499862⟩⟩, ⟨⟨true,17074568⟩,⟨true,16976756⟩⟩,
        ⟨⟨false,1744670⟩,⟨false,1757640⟩⟩, ⟨⟨true,183161⟩,⟨true,181363⟩⟩,
        ⟨⟨false,19069⟩,⟨false,19416⟩⟩, ⟨⟨true,2131⟩,⟨true,1963⟩⟩,
        ⟨⟨false,163⟩,⟨false,310⟩⟩, ⟨⟨true,100⟩,⟨false,46⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,3347098372362⟩,⟨false,3348186030022⟩⟩, [
        ⟨⟨false,3337272997406⟩,⟨false,3338355753581⟩⟩,
        ⟨⟨true,192952740004⟩,⟨true,192683704845⟩⟩,
        ⟨⟨false,19591568202⟩,⟨false,19631259539⟩⟩, ⟨⟨true,1636712896⟩,⟨true,1631222886⟩⟩,
        ⟨⟨false,176280846⟩,⟨false,177024058⟩⟩, ⟨⟨true,16275805⟩,⟨true,16176484⟩⟩,
        ⟨⟨false,1804739⟩,⟨false,1817943⟩⟩, ⟨⟨true,175145⟩,⟨true,173279⟩⟩,
        ⟨⟨false,19653⟩,⟨false,20053⟩⟩, ⟨⟨true,2065⟩,⟨true,1852⟩⟩,
        ⟨⟨false,149⟩,⟨false,344⟩⟩, ⟨⟨true,116⟩,⟨false,78⟩⟩], [
        ⟨⟨false,3347098372362⟩,⟨false,3348186030022⟩⟩,
        ⟨⟨true,193772454662⟩,⟨true,193502021640⟩⟩,
        ⟨⟨false,19680001895⟩,⟨false,19719931910⟩⟩, ⟨⟨true,1644865651⟩,⟨true,1639339903⟩⟩,
        ⟨⟨false,177186474⟩,⟨false,177934733⟩⟩, ⟨⟨true,16363499⟩,⟨true,16263498⟩⟩,
        ⟨⟨false,1814641⟩,⟨false,1827942⟩⟩, ⟨⟨true,176133⟩,⟨true,174260⟩⟩,
        ⟨⟨false,19770⟩,⟨false,20166⟩⟩, ⟨⟨true,2079⟩,⟨true,1863⟩⟩,
        ⟨⟨false,151⟩,⟨false,346⟩⟩, ⟨⟨true,116⟩,⟨false,78⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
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
        (hz : (⟨⟨false,455266533376⟩,⟨false,463856467968⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 1 bands d0 d1 θ :=
    enclose (p := 1) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,455266533376⟩,⟨false,463856467968⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z53B1
