import Discharge.CalEarly.P1Z14D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z14B1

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

private def midA : Iv := ⟨⟨false,7135596168936⟩,⟨false,7138858038762⟩⟩
private def halfA : Iv := ⟨⟨false,3664497514206⟩,⟨false,3664537360008⟩⟩
private def midB : Iv := ⟨⟨false,14594572062984⟩,⟨false,14597951992045⟩⟩
private def halfB : Iv := ⟨⟨false,3794478379837⟩,⟨false,3794556593278⟩⟩
private def midDiff : Iv := ⟨⟨true,7459093953284⟩,⟨true,7458975894044⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3704801726397⟩,⟨true,3704739628265⟩⟩,
    ⟨⟨false,128639783034⟩,⟨false,128639875839⟩⟩, ⟨⟨false,429226410⟩,⟨false,429410578⟩⟩,
    ⟨⟨true,20318522⟩,⟨true,20316482⟩⟩, ⟨⟨true,478177⟩,⟨true,478000⟩⟩,
    ⟨⟨false,23988⟩,⟨false,23997⟩⟩, ⟨⟨false,522⟩,⟨false,526⟩⟩, ⟨⟨true,16⟩,⟨true,14⟩⟩,
    ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3704736273643⟩,⟨false,3704805136375⟩⟩,
    ⟨⟨false,129385296575⟩,⟨false,129386002207⟩⟩, ⟨⟨false,814118991⟩,⟨false,814278450⟩⟩,
    ⟨⟨true,15764255⟩,⟨true,15762577⟩⟩, ⟨⟨true,770671⟩,⟨true,770563⟩⟩,
    ⟨⟨false,15068⟩,⟨false,15074⟩⟩, ⟨⟨false,810⟩,⟨false,814⟩⟩, ⟨⟨true,10⟩,⟨true,8⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,926771776093⟩,⟨false,927070370657⟩⟩, [
        ⟨⟨false,922979776882⟩,⟨false,923283555685⟩⟩,
        ⟨⟨true,82170396816⟩,⟨true,82083634856⟩⟩, ⟨⟨false,7553622742⟩,⟨false,7568990689⟩⟩,
        ⟨⟨true,718791799⟩,⟨true,716493857⟩⟩, ⟨⟨false,69758737⟩,⟨false,70077172⟩⟩,
        ⟨⟨true,6985253⟩,⟨true,6942822⟩⟩, ⟨⟨false,703747⟩,⟨false,709298⟩⟩,
        ⟨⟨true,73147⟩,⟨true,72414⟩⟩, ⟨⟨false,7532⟩,⟨false,7655⟩⟩, ⟨⟨true,826⟩,⟨true,774⟩⟩,
        ⟨⟨false,63⟩,⟨false,111⟩⟩, ⟨⟨true,38⟩,⟨false,11⟩⟩], [
        ⟨⟨false,926771776093⟩,⟨false,927070370657⟩⟩,
        ⟨⟨true,82530220617⟩,⟨true,82443197524⟩⟩, ⟨⟨false,7588633931⟩,⟨false,7604074342⟩⟩,
        ⟨⟨true,722289156⟩,⟨true,719978755⟩⟩, ⟨⟨false,70112023⟩,⟨false,70432310⟩⟩,
        ⟨⟨true,7021871⟩,⟨true,6979183⟩⟩, ⟨⟨false,707539⟩,⟨false,713119⟩⟩,
        ⟨⟨true,73555⟩,⟨true,72808⟩⟩, ⟨⟨false,7572⟩,⟨false,7697⟩⟩, ⟨⟨true,830⟩,⟨true,778⟩⟩,
        ⟨⟨false,63⟩,⟨false,111⟩⟩, ⟨⟨true,39⟩,⟨false,11⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1600716614415⟩,⟨false,1601095059900⟩⟩, [
        ⟨⟨false,1596497569448⟩,⟨false,1596881730594⟩⟩,
        ⟨⟨true,103359840111⟩,⟨true,103222187969⟩⟩, ⟨⟨false,8404399668⟩,⟨false,8424426895⟩⟩,
        ⟨⟨true,757171661⟩,⟨true,754534275⟩⟩, ⟨⟨false,71560849⟩,⟨false,71903103⟩⟩,
        ⟨⟨true,7075469⟩,⟨true,7031366⟩⟩, ⟨⟨false,708191⟩,⟨false,713891⟩⟩,
        ⟨⟨true,73408⟩,⟨true,72625⟩⟩, ⟨⟨false,7525⟩,⟨false,7696⟩⟩, ⟨⟨true,858⟩,⟨true,758⟩⟩,
        ⟨⟨false,47⟩,⟨false,143⟩⟩, ⟨⟨true,70⟩,⟨false,27⟩⟩], [
        ⟨⟨false,1600716614415⟩,⟨false,1601095059900⟩⟩,
        ⟨⟨true,103738811232⟩,⟨true,103600835740⟩⟩, ⟨⟨false,8440315098⟩,⟨false,8460421454⟩⟩,
        ⟨⟨true,760714010⟩,⟨true,758063621⟩⟩, ⟨⟨false,71916376⟩,⟨false,72260522⟩⟩,
        ⟨⟨true,7112203⟩,⟨true,7067841⟩⟩, ⟨⟨false,711990⟩,⟨false,717720⟩⟩,
        ⟨⟨true,73816⟩,⟨true,73020⟩⟩, ⟨⟨false,7565⟩,⟨false,7738⟩⟩, ⟨⟨true,862⟩,⟨true,762⟩⟩,
        ⟨⟨false,47⟩,⟨false,143⟩⟩, ⟨⟨true,71⟩,⟨false,27⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2039678457905⟩,⟨false,2040116413441⟩⟩, [
        ⟨⟨false,2035242825529⟩,⟨false,2035686874232⟩⟩,
        ⟨⟨true,91732851206⟩,⟨true,91561013839⟩⟩, ⟨⟨false,8835986180⟩,⟨false,8858014321⟩⟩,
        ⟨⟨true,738846690⟩,⟨true,736068759⟩⟩, ⟨⟨false,72397498⟩,⟨false,72749453⟩⟩,
        ⟨⟨true,7035523⟩,⟨true,6990728⟩⟩, ⟨⟨false,710140⟩,⟨false,715923⟩⟩,
        ⟨⟨true,73329⟩,⟨true,72497⟩⟩, ⟨⟨false,7512⟩,⟨false,7731⟩⟩, ⟨⟨true,874⟩,⟨true,726⟩⟩,
        ⟨⟨false,31⟩,⟨false,175⟩⟩, ⟨⟨true,86⟩,⟨false,59⟩⟩], [
        ⟨⟨false,2039678457905⟩,⟨false,2040116413441⟩⟩,
        ⟨⟨true,92102599339⟩,⟨true,91930479320⟩⟩, ⟨⟨false,8872321602⟩,⟨false,8894430879⟩⟩,
        ⟨⟨true,742368971⟩,⟨true,739577860⟩⟩, ⟨⟨false,72754011⟩,⟨false,73107872⟩⟩,
        ⟨⟨true,7072207⟩,⟨true,7027152⟩⟩, ⟨⟨false,713942⟩,⟨false,719755⟩⟩,
        ⟨⟨true,73736⟩,⟨true,72892⟩⟩, ⟨⟨false,7552⟩,⟨false,7773⟩⟩, ⟨⟨true,878⟩,⟨true,730⟩⟩,
        ⟨⟨false,31⟩,⟨false,175⟩⟩, ⟨⟨true,87⟩,⟨false,59⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2295759198643⟩,⟨false,2296294026723⟩⟩, [
        ⟨⟨false,2290366111115⟩,⟨false,2290908113103⟩⟩,
        ⟨⟨true,70092209433⟩,⟨true,69894835254⟩⟩, ⟨⟨false,10743987233⟩,⟨false,10769421148⟩⟩,
        ⟨⟨true,564491660⟩,⟨true,561283348⟩⟩, ⟨⟨false,88845241⟩,⟨false,89256654⟩⟩,
        ⟨⟨true,5440412⟩,⟨true,5387656⟩⟩, ⟨⟨false,868491⟩,⟨false,875341⟩⟩,
        ⟨⟨true,57312⟩,⟨true,56314⟩⟩, ⟨⟨false,9142⟩,⟨false,9417⟩⟩, ⟨⟨true,727⟩,⟨true,529⟩⟩,
        ⟨⟨false,28⟩,⟨false,220⟩⟩, ⟨⟨true,102⟩,⟨false,91⟩⟩], [
        ⟨⟨false,2295759198643⟩,⟨false,2296294026723⟩⟩,
        ⟨⟨true,70374449862⟩,⟨true,70176837880⟩⟩, ⟨⟨false,10788583065⟩,⟨false,10814094543⟩⟩,
        ⟨⟨true,567213006⟩,⟨true,563990262⟩⟩, ⟨⟨false,89281265⟩,⟨false,89694862⟩⟩,
        ⟨⟨true,5469049⟩,⟨true,5415985⟩⟩, ⟨⟨false,873122⟩,⟨false,880008⟩⟩,
        ⟨⟨true,57633⟩,⟨true,56621⟩⟩, ⟨⟨false,9191⟩,⟨false,9468⟩⟩, ⟨⟨true,729⟩,⟨true,533⟩⟩,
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
    ⟨true, ⟨⟨false,1933556264956⟩,⟨false,1934526544380⟩⟩, [
        ⟨⟨false,1925203911380⟩,⟨false,1926174568313⟩⟩,
        ⟨⟨true,176475160422⟩,⟨true,176208689899⟩⟩,
        ⟨⟨false,16641391633⟩,⟨false,16686721271⟩⟩, ⟨⟨true,1621607065⟩,⟨true,1614947201⟩⟩,
        ⟨⟨false,160372009⟩,⟨false,161287558⟩⟩, ⟨⟨true,16356161⟩,⟨true,16234631⟩⟩,
        ⟨⟨false,1669779⟩,⟨false,1685609⟩⟩, ⟨⟨true,176059⟩,⟨true,173999⟩⟩,
        ⟨⟨false,18316⟩,⟨false,18609⟩⟩, ⟨⟨true,2001⟩,⟨true,1926⟩⟩,
        ⟨⟨false,185⟩,⟨false,238⟩⟩, ⟨⟨true,51⟩,⟨true,2⟩⟩], [
        ⟨⟨false,1933556264956⟩,⟨false,1934526544380⟩⟩,
        ⟨⟨true,177286888037⟩,⟨true,177019319446⟩⟩,
        ⟨⟨false,16721899267⟩,⟨false,16767463437⟩⟩, ⟨⟨true,1629795574⟩,⟨true,1623097906⟩⟩,
        ⟨⟨false,161210427⟩,⟨false,162131458⟩⟩, ⟨⟨true,16444301⟩,⟨true,16322018⟩⟩,
        ⟨⟨false,1678985⟩,⟨false,1694917⟩⟩, ⟨⟨true,177050⟩,⟨true,174980⟩⟩,
        ⟨⟨false,18421⟩,⟨false,18716⟩⟩, ⟨⟨true,2015⟩,⟨true,1938⟩⟩,
        ⟨⟨false,188⟩,⟨false,239⟩⟩, ⟨⟨true,51⟩,⟨true,2⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,2811679850103⟩,⟨false,2812944795270⟩⟩, [
        ⟨⟨false,2802697320858⟩,⟨false,2803962506552⟩⟩,
        ⟨⟨true,206451174889⟩,⟨true,206089396163⟩⟩,
        ⟨⟨false,17897018738⟩,⟨false,17950661320⟩⟩, ⟨⟨true,1680000999⟩,⟨true,1672731363⟩⟩,
        ⟨⟨false,163169770⟩,⟨false,164128296⟩⟩, ⟨⟨true,16499091⟩,⟨true,16374566⟩⟩,
        ⟨⟨false,1676922⟩,⟨false,1692992⟩⟩, ⟨⟨true,176469⟩,⟨true,174353⟩⟩,
        ⟨⟨false,18317⟩,⟨false,18658⟩⟩, ⟨⟨true,2033⟩,⟨true,1910⟩⟩,
        ⟨⟨false,169⟩,⟨false,270⟩⟩, ⟨⟨true,83⟩,⟨false,14⟩⟩], [
        ⟨⟨false,2811679850103⟩,⟨false,2812944795270⟩⟩,
        ⟨⟨true,207292025534⟩,⟨true,206929026969⟩⟩,
        ⟨⟨false,17978930758⟩,⟨false,18032820156⟩⟩, ⟨⟨true,1688260766⟩,⟨true,1680952337⟩⟩,
        ⟨⟨false,164011785⟩,⟨false,164975867⟩⟩, ⟨⟨true,16587422⟩,⟨true,16462142⟩⟩,
        ⟨⟨false,1686139⟩,⟨false,1702311⟩⟩, ⟨⟨true,177460⟩,⟨true,175334⟩⟩,
        ⟨⟨false,18422⟩,⟨false,18765⟩⟩, ⟨⟨true,2047⟩,⟨true,1922⟩⟩,
        ⟨⟨false,172⟩,⟨false,271⟩⟩, ⟨⟨true,83⟩,⟨false,14⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,3166065843763⟩,⟨false,3167463372517⟩⟩, [
        ⟨⟨false,3156930922106⟩,⟨false,3158329134727⟩⟩,
        ⟨⟨true,197920351262⟩,⟨true,197523584075⟩⟩,
        ⟨⟨false,18200411414⟩,⟨false,18255667288⟩⟩, ⟨⟨true,1667427888⟩,⟨true,1660059203⟩⟩,
        ⟨⟨false,163735277⟩,⟨false,164700485⟩⟩, ⟨⟨true,16472351⟩,⟨true,16347347⟩⟩,
        ⟨⟨false,1678213⟩,⟨false,1694354⟩⟩, ⟨⟨true,176423⟩,⟨true,174258⟩⟩,
        ⟨⟨false,18302⟩,⟨false,18691⟩⟩, ⟨⟨true,2049⟩,⟨true,1878⟩⟩,
        ⟨⟨false,153⟩,⟨false,302⟩⟩, ⟨⟨true,99⟩,⟨false,46⟩⟩], [
        ⟨⟨false,3166065843763⟩,⟨false,3167463372517⟩⟩,
        ⟨⟨true,198754874345⟩,⟨true,198356913098⟩⟩,
        ⟨⟨false,18282608259⟩,⟨false,18338110474⟩⟩, ⟨⟨true,1675674210⟩,⟨true,1668266628⟩⟩,
        ⟨⟨false,164577949⟩,⟨false,165548725⟩⟩, ⟨⟨true,16560649⟩,⟨true,16434887⟩⟩,
        ⟨⟨false,1687433⟩,⟨false,1703674⟩⟩, ⟨⟨true,177414⟩,⟨true,175239⟩⟩,
        ⟨⟨false,18407⟩,⟨false,18798⟩⟩, ⟨⟨true,2063⟩,⟨true,1890⟩⟩,
        ⟨⟨false,156⟩,⟨false,303⟩⟩, ⟨⟨true,99⟩,⟨false,46⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,3293152076749⟩,⟨false,3294637357312⟩⟩, [
        ⟨⟨false,3283561085355⟩,⟨false,3285047722525⟩⟩,
        ⟨⟨true,187404255146⟩,⟨true,186993702683⟩⟩,
        ⟨⟨false,19108962389⟩,⟨false,19166247433⟩⟩, ⟨⟨true,1585877478⟩,⟨true,1578272699⟩⟩,
        ⟨⟨false,171314767⟩,⟨false,172308311⟩⟩, ⟨⟨true,15745929⟩,⟨true,15617244⟩⟩,
        ⟨⟨false,1749691⟩,⟨false,1766333⟩⟩, ⟨⟨true,169244⟩,⟨true,166986⟩⟩,
        ⟨⟨false,19018⟩,⟨false,19459⟩⟩, ⟨⟨true,1995⟩,⟨true,1776⟩⟩,
        ⟨⟨false,141⟩,⟨false,338⟩⟩, ⟨⟨true,115⟩,⟨false,78⟩⟩], [
        ⟨⟨false,3293152076749⟩,⟨false,3294637357312⟩⟩,
        ⟨⟨true,188197846334⟩,⟨true,187786112835⟩⟩,
        ⟨⟨false,19194964965⟩,⟨false,19252496503⟩⟩, ⟨⟨true,1593758845⟩,⟨true,1586115008⟩⟩,
        ⟨⟨false,172193359⟩,⟨false,173192546⟩⟩, ⟨⟨true,15830615⟩,⟨true,15701150⟩⟩,
        ⟨⟨false,1759283⟩,⟨false,1776029⟩⟩, ⟨⟨true,170197⟩,⟨true,167927⟩⟩,
        ⟨⟨false,19128⟩,⟨false,19569⟩⟩, ⟨⟨true,2009⟩,⟨true,1788⟩⟩,
        ⟨⟨false,144⟩,⟨false,339⟩⟩, ⟨⟨true,115⟩,⟨false,78⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
        (hz : (⟨⟨true,807453851648⟩,⟨true,790273982464⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 1 bands d0 d1 θ :=
    enclose (p := 1) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,807453851648⟩,⟨true,790273982464⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z14B1
