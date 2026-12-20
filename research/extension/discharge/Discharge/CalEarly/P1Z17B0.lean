import Discharge.CalEarly.P1Z17D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z17B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P1Z17D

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

private def midA : Iv := ⟨⟨false,7151889935069⟩,⟨false,7155151631743⟩⟩
private def halfA : Iv := ⟨⟨false,3664688888124⟩,⟨false,3664728646641⟩⟩
private def midB : Iv := ⟨⟨false,14611440959956⟩,⟨false,14614820547299⟩⟩
private def halfB : Iv := ⟨⟨false,3794862136757⟩,⟨false,3794940268920⟩⟩
private def midDiff : Iv := ⟨⟨true,7459668915558⟩,⟨true,7459551024884⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3705112630107⟩,⟨true,3705050392531⟩⟩,
    ⟨⟨false,128640182459⟩,⟨false,128640274536⟩⟩, ⟨⟨false,430147076⟩,⟨false,430331184⟩⟩,
    ⟨⟨true,20308523⟩,⟨true,20306483⟩⟩, ⟨⟨true,479042⟩,⟨true,478864⟩⟩,
    ⟨⟨false,23967⟩,⟨false,23976⟩⟩, ⟨⟨false,524⟩,⟨false,528⟩⟩, ⟨⟨true,16⟩,⟨true,14⟩⟩,
    ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3705047454092⟩,⟨false,3705115623870⟩⟩,
    ⟨⟨false,129388657080⟩,⟨false,129389360843⟩⟩, ⟨⟨false,814916175⟩,⟨false,815075601⟩⟩,
    ⟨⟨true,15755910⟩,⟨true,15754235⟩⟩, ⟨⟨true,771187⟩,⟨true,771080⟩⟩,
    ⟨⟨false,15053⟩,⟨false,15060⟩⟩, ⟨⟨false,810⟩,⟨false,814⟩⟩, ⟨⟨true,10⟩,⟨true,8⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,928185314543⟩,⟨false,928484227158⟩⟩, [
        ⟨⟨false,924391784952⟩,⟨false,924695902055⟩⟩,
        ⟨⟨true,82248392071⟩,⟨true,82161345216⟩⟩, ⟨⟨false,7556652593⟩,⟨false,7572063445⟩⟩,
        ⟨⟨true,718712862⟩,⟨true,716409929⟩⟩, ⟨⟨false,69715691⟩,⟨false,70034622⟩⟩,
        ⟨⟨true,6977614⟩,⟨true,6935146⟩⟩, ⟨⟨false,702630⟩,⟨false,708184⟩⟩,
        ⟨⟨true,72999⟩,⟨true,72263⟩⟩, ⟨⟨false,7512⟩,⟨false,7635⟩⟩, ⟨⟨true,824⟩,⟨true,771⟩⟩,
        ⟨⟨false,62⟩,⟨false,111⟩⟩, ⟨⟨true,37⟩,⟨false,11⟩⟩], [
        ⟨⟨false,928185314543⟩,⟨false,928484227158⟩⟩,
        ⟨⟨true,82608174259⟩,⟨true,82520866133⟩⟩, ⟨⟨false,7591642208⟩,⟨false,7607125588⟩⟩,
        ⟨⟨true,722206376⟩,⟨true,719890976⟩⟩, ⟨⟨false,70068415⟩,⟨false,70389197⟩⟩,
        ⟨⟨true,7014159⟩,⟨true,6971432⟩⟩, ⟨⟨false,706411⟩,⟨false,711995⟩⟩,
        ⟨⟨true,73403⟩,⟨true,72658⟩⟩, ⟨⟨false,7556⟩,⟨false,7679⟩⟩, ⟨⟨true,828⟩,⟨true,777⟩⟩,
        ⟨⟨false,63⟩,⟨false,111⟩⟩, ⟨⟨true,38⟩,⟨false,11⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1602490466868⟩,⟨false,1602869407689⟩⟩, [
        ⟨⟨false,1598270755443⟩,⟨false,1598655412960⟩⟩,
        ⟨⟨true,103414927832⟩,⟨true,103276850756⟩⟩, ⟨⟨false,8405720306⟩,⟨false,8425795074⟩⟩,
        ⟨⟨true,756980978⟩,⟨true,754338693⟩⟩, ⟨⟨false,71510824⟩,⟨false,71853540⟩⟩,
        ⟨⟨true,7067397⟩,⟨true,7023263⟩⟩, ⟨⟨false,707048⟩,⟨false,712754⟩⟩,
        ⟨⟨true,73259⟩,⟨true,72472⟩⟩, ⟨⟨false,7505⟩,⟨false,7676⟩⟩, ⟨⟨true,856⟩,⟨true,755⟩⟩,
        ⟨⟨false,46⟩,⟨false,143⟩⟩, ⟨⟨true,69⟩,⟨false,27⟩⟩], [
        ⟨⟨false,1602490466868⟩,⟨false,1602869407689⟩⟩,
        ⟨⟨true,103793801412⟩,⟨true,103655400892⟩⟩, ⟨⟨false,8441610666⟩,⟨false,8461764618⟩⟩,
        ⟨⟨true,760519268⟩,⟨true,757863973⟩⟩, ⟨⟨false,71865780⟩,⟨false,72210379⟩⟩,
        ⟨⟨true,7104057⟩,⟨true,7059664⟩⟩, ⟨⟨false,710835⟩,⟨false,716572⟩⟩,
        ⟨⟨true,73663⟩,⟨true,72868⟩⟩, ⟨⟨false,7549⟩,⟨false,7720⟩⟩, ⟨⟨true,860⟩,⟨true,761⟩⟩,
        ⟨⟨false,47⟩,⟨false,143⟩⟩, ⟨⟨true,70⟩,⟨false,27⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2041247631293⟩,⟨false,2041686188109⟩⟩, [
        ⟨⟨false,2036810839073⟩,⟨false,2037255493426⟩⟩,
        ⟨⟨true,91771036695⟩,⟨true,91598719774⟩⟩, ⟨⟨false,8838287721⟩,⟨false,8860366775⟩⟩,
        ⟨⟨true,738598111⟩,⟨true,735814898⟩⟩, ⟨⟨false,72350884⟩,⟨false,72703332⟩⟩,
        ⟨⟨true,7027250⟩,⟨true,6982423⟩⟩, ⟨⟨false,709010⟩,⟨false,714796⟩⟩,
        ⟨⟨true,73179⟩,⟨true,72344⟩⟩, ⟨⟨false,7492⟩,⟨false,7711⟩⟩, ⟨⟨true,872⟩,⟨true,723⟩⟩,
        ⟨⟨false,30⟩,⟨false,175⟩⟩, ⟨⟨true,85⟩,⟨false,59⟩⟩], [
        ⟨⟨false,2041247631293⟩,⟨false,2041686188109⟩⟩,
        ⟨⟨true,92140658184⟩,⟨true,91968058586⟩⟩, ⟨⟨false,8874599790⟩,⟨false,8896760034⟩⟩,
        ⟨⟨true,742116225⟩,⟨true,739319836⟩⟩, ⟨⟨false,72706837⟩,⟨false,73061178⟩⟩,
        ⟨⟨true,7063859⟩,⟨true,7018772⟩⟩, ⟨⟨false,712799⟩,⟨false,718618⟩⟩,
        ⟨⟨true,73583⟩,⟨true,72740⟩⟩, ⟨⟨false,7536⟩,⟨false,7755⟩⟩, ⟨⟨true,876⟩,⟨true,729⟩⟩,
        ⟨⟨false,31⟩,⟨false,175⟩⟩, ⟨⟨true,86⟩,⟨false,59⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2296949987114⟩,⟨false,2297485370577⟩⟩, [
        ⟨⟨false,2291556029297⟩,⟨false,2292098593326⟩⟩,
        ⟨⟨true,70149248623⟩,⟨true,69951395493⟩⟩, ⟨⟨false,10745702314⟩,⟨false,10771191287⟩⟩,
        ⟨⟨true,564204563⟩,⟨true,560990472⟩⟩, ⟨⟨false,88810526⟩,⟨false,89222498⟩⟩,
        ⟨⟨true,5430211⟩,⟨true,5377410⟩⟩, ⟨⟨false,867627⟩,⟨false,874481⟩⟩,
        ⟨⟨true,57127⟩,⟨true,56129⟩⟩, ⟨⟨false,9126⟩,⟨false,9402⟩⟩, ⟨⟨true,725⟩,⟨true,526⟩⟩,
        ⟨⟨false,27⟩,⟨false,220⟩⟩, ⟨⟨true,101⟩,⟨false,91⟩⟩], [
        ⟨⟨false,2296949987114⟩,⟨false,2297485370577⟩⟩,
        ⟨⟨true,70431342786⟩,⟨true,70233251819⟩⟩, ⟨⟨false,10790280783⟩,⟨false,10815847394⟩⟩,
        ⟨⟨true,566920760⟩,⟨true,563692259⟩⟩, ⟨⟨false,89246121⟩,⟨false,89660271⟩⟩,
        ⟨⟨true,5458754⟩,⟨true,5405649⟩⟩, ⟨⟨false,872248⟩,⟨false,879140⟩⟩,
        ⟨⟨true,57445⟩,⟨true,56434⟩⟩, ⟨⟨false,9182⟩,⟨false,9455⟩⟩, ⟨⟨true,727⟩,⟨true,530⟩⟩,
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
    ⟨true, ⟨⟨false,1936975171645⟩,⟨false,1937948261754⟩⟩, [
        ⟨⟨false,1928596832119⟩,⟨false,1929570176363⟩⟩,
        ⟨⟨true,176908991092⟩,⟨true,176643032990⟩⟩,
        ⟨⟨false,16693355124⟩,⟨false,16738599884⟩⟩, ⟨⟨true,1627645058⟩,⟨true,1620993288⟩⟩,
        ⟨⟨false,161067591⟩,⟨false,161982742⟩⟩, ⟨⟨true,16435924⟩,⟨true,16314348⟩⟩,
        ⟨⟨false,1678907⟩,⟨false,1694759⟩⟩, ⟨⟨true,177109⟩,⟨true,175050⟩⟩,
        ⟨⟨false,18435⟩,⟨false,18729⟩⟩, ⟨⟨true,2017⟩,⟨true,1939⟩⟩,
        ⟨⟨false,188⟩,⟨false,239⟩⟩, ⟨⟨true,51⟩,⟨true,2⟩⟩], [
        ⟨⟨false,1936975171645⟩,⟨false,1937948261754⟩⟩,
        ⟨⟨true,177723754742⟩,⟨true,177456688534⟩⟩,
        ⟨⟨false,16774211090⟩,⟨false,16819691395⟩⟩, ⟨⟨true,1635873629⟩,⟨true,1629183931⟩⟩,
        ⟨⟨false,161910586⟩,⟨false,162831236⟩⟩, ⟨⟨true,16524589⟩,⟨true,16402256⟩⟩,
        ⟨⟨false,1688178⟩,⟨false,1704124⟩⟩, ⟨⟨true,178109⟩,⟨true,176032⟩⟩,
        ⟨⟨false,18539⟩,⟨false,18838⟩⟩, ⟨⟨true,2029⟩,⟨true,1952⟩⟩,
        ⟨⟨false,188⟩,⟨false,240⟩⟩, ⟨⟨true,52⟩,⟨true,2⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,2815670865819⟩,⟨false,2816939399209⟩⟩, [
        ⟨⟨false,2806660059146⟩,⟨false,2807928690278⟩⟩,
        ⟨⟨true,206959814569⟩,⟨true,206598961785⟩⟩,
        ⟨⟨false,17953588752⟩,⟨false,18007129908⟩⟩, ⟨⟨true,1686313433⟩,⟨true,1679052074⟩⟩,
        ⟨⟨false,163881616⟩,⟨false,164839790⟩⟩, ⟨⟨true,16579820⟩,⟨true,16455244⟩⟩,
        ⟨⟨false,1686107⟩,⟨false,1702202⟩⟩, ⟨⟨true,177523⟩,⟨true,175408⟩⟩,
        ⟨⟨false,18436⟩,⟨false,18778⟩⟩, ⟨⟨true,2049⟩,⟨true,1923⟩⟩,
        ⟨⟨false,172⟩,⟨false,271⟩⟩, ⟨⟨true,83⟩,⟨false,14⟩⟩], [
        ⟨⟨false,2815670865819⟩,⟨false,2816939399209⟩⟩,
        ⟨⟨true,207803839062⟩,⟨true,207441755550⟩⟩,
        ⟨⟨false,18035857224⟩,⟨false,18089646267⟩⟩, ⟨⟨true,1694613745⟩,⟨true,1687313466⟩⟩,
        ⟨⟨false,164728236⟩,⟨false,165691983⟩⟩, ⟨⟨true,16668679⟩,⟨true,16543339⟩⟩,
        ⟨⟨false,1695387⟩,⟨false,1711575⟩⟩, ⟨⟨true,178523⟩,⟨true,176390⟩⟩,
        ⟨⟨false,18540⟩,⟨false,18887⟩⟩, ⟨⟨true,2061⟩,⟨true,1936⟩⟩,
        ⟨⟨false,172⟩,⟨false,272⟩⟩, ⟨⟨true,84⟩,⟨false,14⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,3169884048146⟩,⟨false,3171285359542⟩⟩, [
        ⟨⟨false,3160721458029⟩,⟨false,3162123303242⟩⟩,
        ⟨⟨true,198454968856⟩,⟨true,198059353479⟩⟩,
        ⟨⟨false,18255778435⟩,⟨false,18310919207⟩⟩, ⟨⟨true,1673802142⟩,⟨true,1666442646⟩⟩,
        ⟨⟨false,164443802⟩,⟨false,165408602⟩⟩, ⟨⟨true,16553262⟩,⟨true,16428211⟩⟩,
        ⟨⟨false,1687389⟩,⟨false,1703551⟩⟩, ⟨⟨true,177477⟩,⟨true,175314⟩⟩,
        ⟨⟨false,18421⟩,⟨false,18811⟩⟩, ⟨⟨true,2065⟩,⟨true,1891⟩⟩,
        ⟨⟨false,156⟩,⟨false,303⟩⟩, ⟨⟨true,99⟩,⟨false,46⟩⟩], [
        ⟨⟨false,3169884048146⟩,⟨false,3171285359542⟩⟩,
        ⟨⟨true,199292697032⟩,⟨true,198895876534⟩⟩,
        ⟨⟨false,18338330058⟩,⟨false,18393718239⟩⟩, ⟨⟨true,1682089097⟩,⟨true,1674690583⟩⟩,
        ⟨⟨false,165291078⟩,⟨false,166261456⟩⟩, ⟨⟨true,16642089⟩,⟨true,16516273⟩⟩,
        ⟨⟨false,1696671⟩,⟨false,1712929⟩⟩, ⟨⟨true,178477⟩,⟨true,176296⟩⟩,
        ⟨⟨false,18525⟩,⟨false,18920⟩⟩, ⟨⟨true,2077⟩,⟨true,1904⟩⟩,
        ⟨⟨false,156⟩,⟨false,304⟩⟩, ⟨⟨true,100⟩,⟨false,46⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,3296760686272⟩,⟨false,3298249711858⟩⟩, [
        ⟨⟨false,3287143411647⟩,⟨false,3288633635842⟩⟩,
        ⟨⟨true,187963692409⟩,⟨true,187554396559⟩⟩,
        ⟨⟨false,19161583874⟩,⟨false,19218735875⟩⟩, ⟨⟨true,1592547947⟩,⟨true,1584954757⟩⟩,
        ⟨⟨false,171991467⟩,⟨false,172984301⟩⟩, ⟨⟨true,15830279⟩,⟨true,15701581⟩⟩,
        ⟨⟨false,1758491⟩,⟨false,1775153⟩⟩, ⟨⟨true,170339⟩,⟨true,168083⟩⟩,
        ⟨⟨false,19131⟩,⟨false,19575⟩⟩, ⟨⟨true,2011⟩,⟨true,1789⟩⟩,
        ⟨⟨false,144⟩,⟨false,339⟩⟩, ⟨⟨true,115⟩,⟨false,78⟩⟩], [
        ⟨⟨false,3296760686272⟩,⟨false,3298249711858⟩⟩,
        ⟨⟨true,188760637994⟩,⟨true,188350149727⟩⟩,
        ⟨⟨false,19247925191⟩,⟨false,19305324757⟩⟩, ⟨⟨true,1600471674⟩,⟨true,1592839314⟩⟩,
        ⟨⟨false,172874476⟩,⟨false,173872960⟩⟩, ⟨⟨true,15915512⟩,⟨true,15786033⟩⟩,
        ⟨⟨false,1768143⟩,⟨false,1784902⟩⟩, ⟨⟨true,171301⟩,⟨true,169026⟩⟩,
        ⟨⟨false,19240⟩,⟨false,19688⟩⟩, ⟨⟨true,2023⟩,⟨true,1802⟩⟩,
        ⟨⟨false,144⟩,⟨false,340⟩⟩, ⟨⟨true,116⟩,⟨false,78⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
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
        (hz : (⟨⟨true,721554505728⟩,⟨true,704374636544⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 1 bands d0 d1 θ :=
    enclose (p := 1) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,721554505728⟩,⟨true,704374636544⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z17B0
