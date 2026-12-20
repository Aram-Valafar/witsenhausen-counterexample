import Discharge.CalEarly.P1Z14D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z14B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P1Z14D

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

private def midA : Iv := ⟨⟨false,7132337519609⟩,⟨false,7135599424070⟩⟩
private def halfA : Iv := ⟨⟨false,3664459291801⟩,⟨false,3664499155067⟩⟩
private def midB : Iv := ⟨⟨false,14591198488715⟩,⟨false,14594578486167⟩⟩
private def halfB : Iv := ⟨⟨false,3794401677299⟩,⟨false,3794479907034⟩⟩
private def midDiff : Iv := ⟨⟨true,7458979062099⟩,⟨true,7458860969102⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3704739629499⟩,⟨true,3704677492814⟩⟩,
    ⟨⟨false,128639703559⟩,⟨false,128639796514⟩⟩, ⟨⟨false,429042240⟩,⟨false,429226421⟩⟩,
    ⟨⟨true,20320521⟩,⟨true,20318481⟩⟩, ⟨⟨true,478005⟩,⟨true,477826⟩⟩,
    ⟨⟨false,23993⟩,⟨false,24002⟩⟩, ⟨⟨false,522⟩,⟨false,526⟩⟩, ⟨⟨true,16⟩,⟨true,14⟩⟩,
    ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3704674121351⟩,⟨false,3704743056317⟩⟩,
    ⟨⟨false,129384625581⟩,⟨false,129385331587⟩⟩, ⟨⟨false,813959533⟩,⟨false,814119000⟩⟩,
    ⟨⟨true,15765925⟩,⟨true,15764248⟩⟩, ⟨⟨true,770568⟩,⟨true,770460⟩⟩,
    ⟨⟨false,15071⟩,⟨false,15077⟩⟩, ⟨⟨false,810⟩,⟨false,814⟩⟩, ⟨⟨true,10⟩,⟨true,8⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,926489367375⟩,⟨false,926787898304⟩⟩, [
        ⟨⟨false,922703238151⟩,⟨false,923006952015⟩⟩,
        ⟨⟨true,82092766842⟩,⟨true,82006023835⟩⟩, ⟨⟨false,7541935699⟩,⟨false,7557293379⟩⟩,
        ⟨⟨true,717274647⟩,⟨true,714979441⟩⟩, ⟨⟨false,69573614⟩,⟨false,69891496⟩⟩,
        ⟨⟨true,6963110⟩,⟨true,6920777⟩⟩, ⟨⟨false,701153⟩,⟨false,706690⟩⟩,
        ⟨⟨true,72844⟩,⟨true,72108⟩⟩, ⟨⟨false,7495⟩,⟨false,7620⟩⟩, ⟨⟨true,823⟩,⟨true,771⟩⟩,
        ⟨⟨false,62⟩,⟨false,111⟩⟩, ⟨⟨true,37⟩,⟨false,11⟩⟩], [
        ⟨⟨false,926489367375⟩,⟨false,926787898304⟩⟩,
        ⟨⟨true,82451829707⟩,⟨true,82364826113⟩⟩, ⟨⟨false,7576853934⟩,⟨false,7592283934⟩⟩,
        ⟨⟨true,720760903⟩,⟨true,718453267⟩⟩, ⟨⟨false,69925595⟩,⟨false,70245331⟩⟩,
        ⟨⟨true,6999576⟩,⟨true,6956986⟩⟩, ⟨⟨false,704927⟩,⟨false,710497⟩⟩,
        ⟨⟨true,73245⟩,⟨true,72504⟩⟩, ⟨⟨false,7537⟩,⟨false,7661⟩⟩, ⟨⟨true,826⟩,⟨true,774⟩⟩,
        ⟨⟨false,62⟩,⟨false,111⟩⟩, ⟨⟨true,38⟩,⟨false,11⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1600362181145⟩,⟨false,1600740527608⟩⟩, [
        ⟨⟨false,1596150267366⟩,⟨false,1596534331318⟩⟩,
        ⟨⟨true,103241200052⟩,⟨true,103103559365⟩⟩, ⟨⟨false,8390191939⟩,⟨false,8410203654⟩⟩,
        ⟨⟨true,755503306⟩,⟨true,752869430⟩⟩, ⟨⟨false,71366825⟩,⟨false,71708446⟩⟩,
        ⟨⟨true,7052793⟩,⟨true,7008797⟩⟩, ⟨⟨false,705566⟩,⟨false,711254⟩⟩,
        ⟨⟨true,73104⟩,⟨true,72317⟩⟩, ⟨⟨false,7488⟩,⟨false,7661⟩⟩, ⟨⟨true,855⟩,⟨true,755⟩⟩,
        ⟨⟨false,46⟩,⟨false,143⟩⟩, ⟨⟨true,69⟩,⟨false,27⟩⟩], [
        ⟨⟨false,1600362181145⟩,⟨false,1600740527608⟩⟩,
        ⟨⟨true,103619334685⟩,⟨true,103481371348⟩⟩, ⟨⟨false,8426009955⟩,⟨false,8446100626⟩⟩,
        ⟨⟨true,759034287⟩,⟨true,756387439⟩⟩, ⟨⟨false,71721033⟩,⟨false,72064547⟩⟩,
        ⟨⟨true,7089375⟩,⟨true,7045118⟩⟩, ⟨⟨false,709345⟩,⟨false,715067⟩⟩,
        ⟨⟨true,73505⟩,⟨true,72714⟩⟩, ⟨⟨false,7530⟩,⟨false,7702⟩⟩, ⟨⟨true,858⟩,⟨true,758⟩⟩,
        ⟨⟨false,46⟩,⟨false,143⟩⟩, ⟨⟨true,70⟩,⟨false,27⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2039364971112⟩,⟨false,2039802806452⟩⟩, [
        ⟨⟨false,2034935776831⟩,⟨false,2035379709331⟩⟩,
        ⟨⟨true,91587884552⟩,⟨true,91416041301⟩⟩, ⟨⟨false,8823159724⟩,⟨false,8845175677⟩⟩,
        ⟨⟨true,737102092⟩,⟨true,734327254⟩⟩, ⟨⟨false,72207765⟩,⟨false,72559123⟩⟩,
        ⟨⟨true,7012603⟩,⟨true,6967911⟩⟩, ⟨⟨false,707530⟩,⟨false,713300⟩⟩,
        ⟨⟨true,73024⟩,⟨true,72189⟩⟩, ⟨⟨false,7475⟩,⟨false,7696⟩⟩, ⟨⟨true,871⟩,⟨true,723⟩⟩,
        ⟨⟨false,30⟩,⟨false,175⟩⟩, ⟨⟨true,85⟩,⟨false,59⟩⟩], [
        ⟨⟨false,2039364971112⟩,⟨false,2039802806452⟩⟩,
        ⟨⟨true,91956757894⟩,⟨true,91784632784⟩⟩, ⟨⟨false,8859399885⟩,⟨false,8881496806⟩⟩,
        ⟨⟨true,740612878⟩,⟨true,737824896⟩⟩, ⟨⟨false,72562967⟩,⟨false,72916236⟩⟩,
        ⟨⟨true,7049135⟩,⟨true,7004183⟩⟩, ⟨⟨false,711311⟩,⟨false,717116⟩⟩,
        ⟨⟨true,73425⟩,⟨true,72586⟩⟩, ⟨⟨false,7517⟩,⟨false,7737⟩⟩, ⟨⟨true,874⟩,⟨true,726⟩⟩,
        ⟨⟨false,30⟩,⟨false,175⟩⟩, ⟨⟨true,86⟩,⟨false,59⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2295521448488⟩,⟨false,2296056165554⟩⟩, [
        ⟨⟨false,2290133271196⟩,⟨false,2290675167801⟩⟩,
        ⟨⟨true,69926304539⟩,⟨true,69728904999⟩⟩, ⟨⟨false,10734200980⟩,⟨false,10759627958⟩⟩,
        ⟨⟨true,562367620⟩,⟨true,559161538⟩⟩, ⟨⟨false,88700335⟩,⟨false,89111292⟩⟩,
        ⟨⟨true,5412306⟩,⟨true,5359629⟩⟩, ⟨⟨false,866475⟩,⟨false,873317⟩⟩,
        ⟨⟨true,56938⟩,⟨true,55939⟩⟩, ⟨⟨false,9113⟩,⟨false,9392⟩⟩, ⟨⟨true,722⟩,⟨true,524⟩⟩,
        ⟨⟨false,27⟩,⟨false,221⟩⟩, ⟨⟨true,101⟩,⟨false,91⟩⟩], [
        ⟨⟨false,2295521448488⟩,⟨false,2296056165554⟩⟩,
        ⟨⟨true,70207479555⟩,⟨true,70009843070⟩⟩, ⟨⟨false,10778724074⟩,⟨false,10804228452⟩⟩,
        ⟨⟨true,565074864⟩,⟨true,561854387⟩⟩, ⟨⟨false,89135344⟩,⟨false,89548496⟩⟩,
        ⟨⟨true,5440758⟩,⟨true,5387776⟩⟩, ⟨⟨false,871089⟩,⟨false,877968⟩⟩,
        ⟨⟨true,57251⟩,⟨true,56249⟩⟩, ⟨⟨false,9164⟩,⟨false,9440⟩⟩, ⟨⟨true,725⟩,⟨true,526⟩⟩,
        ⟨⟨false,27⟩,⟨false,221⟩⟩, ⟨⟨true,102⟩,⟨false,91⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
    ⟨true, ⟨⟨false,1932873374900⟩,⟨false,1933843093398⟩⟩, [
        ⟨⟨false,1924514259874⟩,⟨false,1925484368543⟩⟩,
        ⟨⟨true,176517892395⟩,⟨true,176251372553⟩⟩,
        ⟨⟨false,16654811192⟩,⟨false,16700172192⟩⟩, ⟨⟨true,1623784178⟩,⟨true,1617116561⟩⟩,
        ⟨⟨false,160670460⟩,⟨false,161587496⟩⟩, ⟨⟨true,16394823⟩,⟨true,16273040⟩⟩,
        ⟨⟨false,1674559⟩,⟨false,1690428⟩⟩, ⟨⟨true,176649⟩,⟨true,174585⟩⟩,
        ⟨⟨false,18387⟩,⟨false,18682⟩⟩, ⟨⟨true,2011⟩,⟨true,1936⟩⟩,
        ⟨⟨false,187⟩,⟨false,239⟩⟩, ⟨⟨true,51⟩,⟨true,2⟩⟩], [
        ⟨⟨false,1932873374900⟩,⟨false,1933843093398⟩⟩,
        ⟨⟨true,177330711448⟩,⟨true,177063093553⟩⟩,
        ⟨⟨false,16735468906⟩,⟨false,16781064675⟩⟩, ⟨⟨true,1631992061⟩,⟨true,1625286571⟩⟩,
        ⟨⟨false,161511276⟩,⟨false,162433812⟩⟩, ⟨⟨true,16483256⟩,⟨true,16360716⟩⟩,
        ⟨⟨false,1683800⟩,⟨false,1699770⟩⟩, ⟨⟨true,177644⟩,⟨true,175567⟩⟩,
        ⟨⟨false,18492⟩,⟨false,18788⟩⟩, ⟨⟨true,2022⟩,⟨true,1946⟩⟩,
        ⟨⟨false,188⟩,⟨false,240⟩⟩, ⟨⟨true,51⟩,⟨true,2⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,2810882618394⟩,⟨false,2812146847356⟩⟩, [
        ⟨⟨false,2801891755267⟩,⟨false,2803156240706⟩⟩,
        ⟨⟨true,206538352989⟩,⟨true,206176475660⟩⟩,
        ⟨⟨false,17913570418⟩,⟨false,17967256930⟩⟩, ⟨⟨true,1682380368⟩,⟨true,1675101479⟩⟩,
        ⟨⟨false,163480672⟩,⟨false,164440822⟩⟩, ⟨⟨true,16538524⟩,⟨true,16413734⟩⟩,
        ⟨⟨false,1681747⟩,⟨false,1697858⟩⟩, ⟨⟨true,177063⟩,⟨true,174942⟩⟩,
        ⟨⟨false,18388⟩,⟨false,18731⟩⟩, ⟨⟨true,2043⟩,⟨true,1920⟩⟩,
        ⟨⟨false,171⟩,⟨false,271⟩⟩, ⟨⟨true,83⟩,⟨false,14⟩⟩], [
        ⟨⟨false,2810882618394⟩,⟨false,2812146847356⟩⟩,
        ⟨⟨true,207380395999⟩,⟨true,207017298686⟩⟩,
        ⟨⟨false,17995638765⟩,⟨false,18049572366⟩⟩, ⟨⟨true,1690659890⟩,⟨true,1683342142⟩⟩,
        ⟨⟨false,164325106⟩,⟨false,165290833⟩⟩, ⟨⟨true,16627151⟩,⟨true,16501598⟩⟩,
        ⟨⟨false,1691001⟩,⟨false,1707211⟩⟩, ⟨⟨true,178058⟩,⟨true,175924⟩⟩,
        ⟨⟨false,18493⟩,⟨false,18837⟩⟩, ⟨⟨true,2054⟩,⟨true,1930⟩⟩,
        ⟨⟨false,172⟩,⟨false,272⟩⟩, ⟨⟨true,83⟩,⟨false,14⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,3165303181295⟩,⟨false,3166699954980⟩⟩, [
        ⟨⟨false,3156160384225⟩,⟨false,3157557856468⟩⟩,
        ⟨⟨true,198026326395⟩,⟨true,197629433055⟩⟩,
        ⟨⟨false,18216048473⟩,⟨false,18271347520⟩⟩, ⟨⟨true,1669856454⟩,⟨true,1662478689⟩⟩,
        ⟨⟨false,164043441⟩,⟨false,165010256⟩⟩, ⟨⟨true,16511938⟩,⟨true,16386670⟩⟩,
        ⟨⟨false,1683031⟩,⟨false,1699212⟩⟩, ⟨⟨true,177017⟩,⟨true,174848⟩⟩,
        ⟨⟨false,18373⟩,⟨false,18764⟩⟩, ⟨⟨true,2059⟩,⟨true,1888⟩⟩,
        ⟨⟨false,155⟩,⟨false,303⟩⟩, ⟨⟨true,99⟩,⟨false,46⟩⟩], [
        ⟨⟨false,3165303181295⟩,⟨false,3166699954980⟩⟩,
        ⟨⟨true,198862066526⟩,⟨true,198463978934⟩⟩,
        ⟨⟨false,18298400275⟩,⟨false,18353945931⟩⟩, ⟨⟨true,1678122604⟩,⟨true,1670705884⟩⟩,
        ⟨⟨false,164888530⟩,⟨false,165860931⟩⟩, ⟨⟨true,16600534⟩,⟨true,16474503⟩⟩,
        ⟨⟨false,1692285⟩,⟨false,1708565⟩⟩, ⟨⟨true,178012⟩,⟨true,175830⟩⟩,
        ⟨⟨false,18478⟩,⟨false,18870⟩⟩, ⟨⟨true,2070⟩,⟨true,1898⟩⟩,
        ⟨⟨false,156⟩,⟨false,304⟩⟩, ⟨⟨true,99⟩,⟨false,46⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,3292431366966⟩,⟨false,3293915899994⟩⟩, [
        ⟨⟨false,3282832936745⟩,⟨false,3284318841602⟩⟩,
        ⟨⟨true,187513786588⟩,⟨true,187103094917⟩⟩,
        ⟨⟨false,19123729447⟩,⟨false,19181058121⟩⟩, ⟨⟨true,1588430875⟩,⟨true,1580817090⟩⟩,
        ⟨⟨false,171607258⟩,⟨false,172602392⟩⟩, ⟨⟨true,15787390⟩,⟨true,15658443⟩⟩,
        ⟨⟨false,1754290⟩,⟨false,1770973⟩⟩, ⟨⟨true,169864⟩,⟨true,167603⟩⟩,
        ⟨⟨false,19084⟩,⟨false,19529⟩⟩, ⟨⟨true,2005⟩,⟨true,1786⟩⟩,
        ⟨⟨false,143⟩,⟨false,339⟩⟩, ⟨⟨true,115⟩,⟨false,78⟩⟩], [
        ⟨⟨false,3292431366966⟩,⟨false,3293915899994⟩⟩,
        ⟨⟨true,188308657472⟩,⟨true,187896784622⟩⟩,
        ⟨⟨false,19209879115⟩,⟨false,19267454541⟩⟩, ⟨⟨true,1596333012⟩,⟨true,1588680108⟩⟩,
        ⟨⟨false,172488156⟩,⟨false,173488953⟩⟩, ⟨⟨true,15872386⟩,⟨true,15742658⟩⟩,
        ⟨⟨false,1763912⟩,⟨false,1780699⟩⟩, ⟨⟨true,170819⟩,⟨true,168544⟩⟩,
        ⟨⟨false,19194⟩,⟨false,19639⟩⟩, ⟨⟨true,2016⟩,⟨true,1796⟩⟩,
        ⟨⟨false,144⟩,⟨false,340⟩⟩, ⟨⟨true,115⟩,⟨false,78⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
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
        (hz : (⟨⟨true,824633720832⟩,⟨true,807453851648⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 1 bands d0 d1 θ :=
    enclose (p := 1) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,824633720832⟩,⟨true,807453851648⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z14B0
