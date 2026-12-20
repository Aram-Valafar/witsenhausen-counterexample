import Discharge.CalEarly.P1Z62D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z62B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P1Z62D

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

private def midA : Iv := ⟨⟨false,7404552768467⟩,⟨false,7406183517249⟩⟩
private def halfA : Iv := ⟨⟨false,3667710360233⟩,⟨false,3667730189309⟩⟩
private def midB : Iv := ⟨⟨false,14873124856533⟩,⟨false,14874814453771⟩⟩
private def halfB : Iv := ⟨⟨false,3800861727828⟩,⟨false,3800900747216⟩⟩
private def midDiff : Iv := ⟨⟨true,7468630936523⟩,⟨true,7468572088062⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3709953933846⟩,⟨true,3709920809945⟩⟩,
    ⟨⟨false,128646818668⟩,⟨false,128646864296⟩⟩, ⟨⟨false,444378021⟩,⟨false,444470042⟩⟩,
    ⟨⟨true,20152282⟩,⟨true,20151261⟩⟩, ⟨⟨true,492205⟩,⟨true,492114⟩⟩,
    ⟨⟨false,23617⟩,⟨false,23624⟩⟩, ⟨⟨false,537⟩,⟨false,541⟩⟩, ⟨⟨true,15⟩,⟨true,13⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3709921498007⟩,⟨false,3709953259610⟩⟩,
    ⟨⟨false,129441917617⟩,⟨false,129442268431⟩⟩, ⟨⟨false,827250589⟩,⟨false,827330285⟩⟩,
    ⟨⟨true,15628407⟩,⟨true,15627567⟩⟩, ⟨⟨true,779121⟩,⟨true,779065⟩⟩,
    ⟨⟨false,14841⟩,⟨false,14846⟩⟩, ⟨⟨false,821⟩,⟨false,825⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,950418034708⟩,⟨false,950575489388⟩⟩, [
        ⟨⟨false,946524918543⟩,⟨false,946686142456⟩⟩,
        ⟨⟨true,84303671022⟩,⟨true,84252499814⟩⟩, ⟨⟨false,7759391759⟩,⟨false,7769540029⟩⟩,
        ⟨⟨true,738152828⟩,⟨true,736518657⟩⟩, ⟨⟨false,71749883⟩,⟨false,71988501⟩⟩,
        ⟨⟨true,7177475⟩,⟨true,7144403⟩⟩, ⟨⟨false,724461⟩,⟨false,728930⟩⟩,
        ⟨⟨true,75184⟩,⟨true,74563⟩⟩, ⟨⟨false,7759⟩,⟨false,7868⟩⟩, ⟨⟨true,852⟩,⟨true,797⟩⟩,
        ⟨⟨false,64⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,10⟩⟩], [
        ⟨⟨false,950418034708⟩,⟨false,950575489388⟩⟩,
        ⟨⟨true,84673393409⟩,⟨true,84621906411⟩⟩, ⟨⟨false,7795382790⟩,⟨false,7805600174⟩⟩,
        ⟨⟨true,741748337⟩,⟨true,740102835⟩⟩, ⟨⟨false,72113374⟩,⟨false,72353661⟩⟩,
        ⟨⟨true,7215131⟩,⟨true,7181825⟩⟩, ⟨⟨false,728363⟩,⟨false,732861⟩⟩,
        ⟨⟨true,75600⟩,⟨true,74975⟩⟩, ⟨⟨false,7803⟩,⟨false,7912⟩⟩, ⟨⟨true,856⟩,⟨true,804⟩⟩,
        ⟨⟨false,65⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,10⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1630348959522⟩,⟨false,1630553149356⟩⟩, [
        ⟨⟨false,1626023883593⟩,⟨false,1626231444823⟩⟩,
        ⟨⟨true,105724447517⟩,⟨true,105640871918⟩⟩, ⟨⟨false,8621478186⟩,⟨false,8635168587⟩⟩,
        ⟨⟨true,777008645⟩,⟨true,775100742⟩⟩, ⟨⟨false,73578891⟩,⟨false,73837496⟩⟩,
        ⟨⟨true,7268834⟩,⟨true,7234319⟩⟩, ⟨⟨false,728977⟩,⟨false,733583⟩⟩,
        ⟨⟨true,75447⟩,⟨true,74777⟩⟩, ⟨⟨false,7752⟩,⟨false,7909⟩⟩, ⟨⟨true,884⟩,⟨true,781⟩⟩,
        ⟨⟨false,48⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,26⟩⟩], [
        ⟨⟨false,1630348959522⟩,⟨false,1630553149356⟩⟩,
        ⟨⟨true,106113577752⟩,⟨true,106029612266⟩⟩, ⟨⟨false,8658385900⟩,⟨false,8672152195⟩⟩,
        ⟨⟨true,780649764⟩,⟨true,778730002⟩⟩, ⟨⟨false,73944656⟩,⟨false,74204972⟩⟩,
        ⟨⟨true,7306608⟩,⟨true,7271855⟩⟩, ⟨⟨false,732886⟩,⟨false,737519⟩⟩,
        ⟨⟨true,75863⟩,⟨true,75190⟩⟩, ⟨⟨false,7796⟩,⟨false,7953⟩⟩, ⟨⟨true,888⟩,⟨true,788⟩⟩,
        ⟨⟨false,49⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,26⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2065965187865⟩,⟨false,2066210392915⟩⟩, [
        ⟨⟨false,2061426239947⟩,⟨false,2061674906995⟩⟩,
        ⟨⟨true,94213730002⟩,⟨true,94108279727⟩⟩, ⟨⟨false,9048258180⟩,⟨false,9063280033⟩⟩,
        ⟨⟨true,758897424⟩,⟨true,756886455⟩⟩, ⟨⟨false,74405600⟩,⟨false,74671767⟩⟩,
        ⟨⟨true,7229365⟩,⟨true,7194281⟩⟩, ⟨⟨false,730902⟩,⟨false,735585⟩⟩,
        ⟨⟨true,75369⟩,⟨true,74651⟩⟩, ⟨⟨false,7739⟩,⟨false,7944⟩⟩, ⟨⟨true,900⟩,⟨true,749⟩⟩,
        ⟨⟨false,32⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,58⟩⟩], [
        ⟨⟨false,2065965187865⟩,⟨false,2066210392915⟩⟩,
        ⟨⟨true,94593756364⟩,⟨true,94487951265⟩⟩, ⟨⟨false,9085580420⟩,⟨false,9100680094⟩⟩,
        ⟨⟨true,762518732⟩,⟨true,760495746⟩⟩, ⟨⟨false,74772343⟩,⟨false,75040231⟩⟩,
        ⟨⟨true,7267090⟩,⟨true,7231765⟩⟩, ⟨⟨false,734815⟩,⟨false,739523⟩⟩,
        ⟨⟨true,75785⟩,⟨true,75064⟩⟩, ⟨⟨false,7783⟩,⟨false,7988⟩⟩, ⟨⟨true,904⟩,⟨true,756⟩⟩,
        ⟨⟨false,33⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,58⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2315902652847⟩,⟨false,2316207054586⟩⟩, [
        ⟨⟨false,2310430794767⟩,⟨false,2310739311626⟩⟩,
        ⟨⟨true,73104034102⟩,⟨true,72983507768⟩⟩, ⟨⟨false,10908448437⟩,⟨false,10925391042⟩⟩,
        ⟨⟨true,588988834⟩,⟨true,586735289⟩⟩, ⟨⟨false,90428038⟩,⟨false,90731141⟩⟩,
        ⟨⟨true,5675917⟩,⟨true,5635503⟩⟩, ⟨⟨false,885088⟩,⟨false,890535⟩⟩,
        ⟨⟨true,59775⟩,⟨true,58925⟩⟩, ⟨⟨false,9326⟩,⟨false,9583⟩⟩, ⟨⟨true,757⟩,⟨true,557⟩⟩,
        ⟨⟨false,28⟩,⟨false,223⟩⟩, ⟨⟨true,102⟩,⟨false,90⟩⟩], [
        ⟨⟨false,2315902652847⟩,⟨false,2316207054586⟩⟩,
        ⟨⟨true,73398834603⟩,⟨true,73277985633⟩⟩, ⟨⟨false,10953812828⟩,⟨false,10970828560⟩⟩,
        ⟨⟨true,591830531⟩,⟨true,589564155⟩⟩, ⟨⟨false,90872158⟩,⟨false,91177197⟩⟩,
        ⟨⟨true,5705805⟩,⟨true,5665119⟩⟩, ⟨⟨false,889808⟩,⟨false,895284⟩⟩,
        ⟨⟨true,60106⟩,⟨true,59254⟩⟩, ⟨⟨false,9379⟩,⟨false,9638⟩⟩, ⟨⟨true,759⟩,⟨true,563⟩⟩,
        ⟨⟨false,29⟩,⟨false,224⟩⟩, ⟨⟨true,102⟩,⟨false,90⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
    ⟨true, ⟨⟨false,1990934128919⟩,⟨false,1991593337775⟩⟩, [
        ⟨⟨false,1982312583735⟩,⟨false,1982967444862⟩⟩,
        ⟨⟨true,181914828604⟩,⟨true,181739043340⟩⟩,
        ⟨⟨false,17190028393⟩,⟨false,17221481343⟩⟩, ⟨⟨true,1675358965⟩,⟨true,1670519111⟩⟩,
        ⟨⟨false,166101095⟩,⟨false,166792334⟩⟩, ⟨⟨true,16928761⟩,⟨true,16834062⟩⟩,
        ⟨⟨false,1733274⟩,⟨false,1745947⟩⟩, ⟨⟨true,182489⟩,⟨true,180796⟩⟩,
        ⟨⟨false,19050⟩,⟨false,19301⟩⟩, ⟨⟨true,2078⟩,⟨true,2008⟩⟩,
        ⟨⟨false,194⟩,⟨false,246⟩⟩, ⟨⟨true,52⟩,⟨true,2⟩⟩], [
        ⟨⟨false,1990934128919⟩,⟨false,1991593337775⟩⟩,
        ⟨⟨true,182754055108⟩,⟨true,182576983548⟩⟩,
        ⟨⟨false,17273355278⟩,⟨false,17305036837⟩⟩, ⟨⟨true,1683839864⟩,⟨true,1678965112⟩⟩,
        ⟨⟨false,166970821⟩,⟨false,167667022⟩⟩, ⟨⟨true,17020178⟩,⟨true,16924797⟩⟩,
        ⟨⟨false,1742845⟩,⟨false,1755608⟩⟩, ⟨⟨true,183519⟩,⟨true,181809⟩⟩,
        ⟨⟨false,19160⟩,⟨false,19411⟩⟩, ⟨⟨true,2089⟩,⟨true,2022⟩⟩,
        ⟨⟨false,196⟩,⟨false,247⟩⟩, ⟨⟨true,52⟩,⟨true,2⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,2878583805165⟩,⟨false,2879492213171⟩⟩, [
        ⟨⟨false,2869322078215⟩,⟨false,2870225003863⟩⟩,
        ⟨⟨true,212310547425⟩,⟨true,212069963513⟩⟩,
        ⟨⟨false,18467650207⟩,⟨false,18505418206⟩⟩, ⟨⟨true,1734752414⟩,⟨true,1729425244⟩⟩,
        ⟨⟨false,168957754⟩,⟨false,169684642⟩⟩, ⟨⟨true,17074411⟩,⟨true,16977154⟩⟩,
        ⟨⟨false,1740591⟩,⟨false,1753473⟩⟩, ⟨⟨true,182906⟩,⟨true,181160⟩⟩,
        ⟨⟨false,19051⟩,⟨false,19350⟩⟩, ⟨⟨true,2110⟩,⟨true,1992⟩⟩,
        ⟨⟨false,178⟩,⟨false,278⟩⟩, ⟨⟨true,84⟩,⟨false,14⟩⟩], [
        ⟨⟨false,2878583805165⟩,⟨false,2879492213171⟩⟩,
        ⟨⟨true,213179438956⟩,⟨true,212937424561⟩⟩,
        ⟨⟨false,18552409033⟩,⟨false,18590418097⟩⟩, ⟨⟨true,1743306024⟩,⟨true,1737942997⟩⟩,
        ⟨⟨false,169831157⟩,⟨false,170563077⟩⟩, ⟨⟨true,17166022⟩,⟨true,17068077⟩⟩,
        ⟨⟨false,1750171⟩,⟨false,1763146⟩⟩, ⟨⟨true,183936⟩,⟨true,182174⟩⟩,
        ⟨⟨false,19161⟩,⟨false,19460⟩⟩, ⟨⟨true,2121⟩,⟨true,2006⟩⟩,
        ⟨⟨false,180⟩,⟨false,279⟩⟩, ⟨⟨true,84⟩,⟨false,14⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,3230142974668⟩,⟨false,3231170084743⟩⟩, [
        ⟨⟨false,3220731121375⟩,⟨false,3221752916896⟩⟩,
        ⟨⟨true,203877956743⟩,⟨true,203614994063⟩⟩,
        ⟨⟨false,18767094386⟩,⟨false,18805863808⟩⟩, ⟨⟨true,1722352250⟩,⟨true,1716959283⟩⟩,
        ⟨⟨false,169515274⟩,⟨false,170246990⟩⟩, ⟨⟨true,17048054⟩,⟨true,16950419⟩⟩,
        ⟨⟨false,1741863⟩,⟨false,1754810⟩⟩, ⟨⟨true,182860⟩,⟨true,181066⟩⟩,
        ⟨⟨false,19036⟩,⟨false,19383⟩⟩, ⟨⟨true,2126⟩,⟨true,1960⟩⟩,
        ⟨⟨false,162⟩,⟨false,310⟩⟩, ⟨⟨true,100⟩,⟨false,46⟩⟩], [
        ⟨⟨false,3230142974668⟩,⟨false,3231170084743⟩⟩,
        ⟨⟨true,204740618044⟩,⟨true,204476245648⟩⟩,
        ⟨⟨false,18852133686⟩,⟨false,18891143487⟩⟩, ⟨⟨true,1730892619⟩,⟨true,1725463716⟩⟩,
        ⟨⟨false,170389327⟩,⟨false,171126079⟩⟩, ⟨⟨true,17139633⟩,⟨true,17041309⟩⟩,
        ⟨⟨false,1751447⟩,⟨false,1764483⟩⟩, ⟨⟨true,183890⟩,⟨true,182080⟩⟩,
        ⟨⟨false,19146⟩,⟨false,19493⟩⟩, ⟨⟨true,2137⟩,⟨true,1974⟩⟩,
        ⟨⟨false,164⟩,⟨false,311⟩⟩, ⟨⟨true,100⟩,⟨false,46⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,3353827079069⟩,⟨false,3354920908745⟩⟩, [
        ⟨⟨false,3343972246645⟩,⟨false,3345061149451⟩⟩,
        ⟨⟨true,193649555560⟩,⟨true,193379178923⟩⟩,
        ⟨⟨false,19650258984⟩,⟨false,19690150493⟩⟩, ⟨⟨true,1643122461⟩,⟨true,1637604436⟩⟩,
        ⟨⟨false,176875985⟩,⟨false,177622986⟩⟩, ⟨⟨true,16342813⟩,⟨true,16243005⟩⟩,
        ⟨⟨false,1811243⟩,⟨false,1824519⟩⟩, ⟨⟨true,175895⟩,⟨true,174025⟩⟩,
        ⟨⟨false,19730⟩,⟨false,20126⟩⟩, ⟨⟨true,2074⟩,⟨true,1860⟩⟩,
        ⟨⟨false,149⟩,⟨false,345⟩⟩, ⟨⟨true,116⟩,⟨false,78⟩⟩], [
        ⟨⟨false,3353827079069⟩,⟨false,3354920908745⟩⟩,
        ⟨⟨true,194472479398⟩,⟨true,194200698794⟩⟩,
        ⟨⟨false,19738991421⟩,⟨false,19779122802⟩⟩, ⟨⟨true,1651308773⟩,⟨true,1645754844⟩⟩,
        ⟨⟨false,177784880⟩,⟨false,178536957⟩⟩, ⟨⟨true,16430885⟩,⟨true,16330377⟩⟩,
        ⟨⟨false,1821190⟩,⟨false,1834554⟩⟩, ⟨⟨true,176885⟩,⟨true,175001⟩⟩,
        ⟨⟨false,19844⟩,⟨false,20241⟩⟩, ⟨⟨true,2085⟩,⟨true,1874⟩⟩,
        ⟨⟨false,152⟩,⟨false,347⟩⟩, ⟨⟨true,116⟩,⟨false,78⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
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
        (hz : (⟨⟨false,609885356032⟩,⟨false,618475290624⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 1 bands d0 d1 θ :=
    enclose (p := 1) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,609885356032⟩,⟨false,618475290624⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z62B1
