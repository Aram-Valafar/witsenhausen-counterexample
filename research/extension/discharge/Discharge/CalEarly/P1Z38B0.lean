import Discharge.CalEarly.P1Z38D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z38B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P1Z38D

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

private def midA : Iv := ⟨⟨false,7288791734296⟩,⟨false,7292052011245⟩⟩
private def halfA : Iv := ⟨⟨false,3666313651526⟩,⟨false,3666352694417⟩⟩
private def midB : Iv := ⟨⟨false,14753207126418⟩,⟨false,14756583912852⟩⟩
private def halfB : Iv := ⟨⟨false,3798101740594⟩,⟨false,3798179207195⟩⟩
private def midDiff : Iv := ⟨⟨true,7464531901610⟩,⟨true,7464415392121⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3707740637592⟩,⟨true,3707677655379⟩⟩,
    ⟨⟨false,128643675199⟩,⟨false,128643761382⟩⟩, ⟨⟨false,437868609⟩,⟨false,438052209⟩⟩,
    ⟨⟨true,20224126⟩,⟨true,20222105⟩⟩, ⟨⟨true,486255⟩,⟨true,486080⟩⟩,
    ⟨⟨false,23776⟩,⟨false,23784⟩⟩, ⟨⟨false,532⟩,⟨false,535⟩⟩, ⟨⟨true,15⟩,⟨true,13⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3707677729951⟩,⟨false,3707740618336⟩⟩,
    ⟨⟨false,129417250576⟩,⟨false,129417939061⟩⟩, ⟨⟨false,821605729⟩,⟨false,821764874⟩⟩,
    ⟨⟨true,15686375⟩,⟨true,15684726⟩⟩, ⟨⟨true,775518⟩,⟨true,775410⟩⟩,
    ⟨⟨false,14937⟩,⟨false,14943⟩⟩, ⟨⟨false,817⟩,⟨false,820⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,940158068216⟩,⟨false,940459647504⟩⟩, [
        ⟨⟨false,936312262109⟩,⟨false,936619201631⟩⟩,
        ⟨⟨true,83347409792⟩,⟨true,83258175515⟩⟩, ⟨⟨false,7660606160⟩,⟨false,7676399735⟩⟩,
        ⟨⟨true,728875116⟩,⟨true,726516616⟩⟩, ⟨⟨false,70719718⟩,⟨false,71046138⟩⟩,
        ⟨⟨true,7080145⟩,⟨true,7036701⟩⟩, ⟨⟨false,713058⟩,⟨false,718731⟩⟩,
        ⟨⟨true,74104⟩,⟨true,73342⟩⟩, ⟨⟨false,7625⟩,⟨false,7750⟩⟩, ⟨⟨true,836⟩,⟨true,783⟩⟩,
        ⟨⟨false,63⟩,⟨false,113⟩⟩, ⟨⟨true,38⟩,⟨false,11⟩⟩], [
        ⟨⟨false,940158068216⟩,⟨false,940459647504⟩⟩,
        ⟨⟨true,83712274345⟩,⟨true,83622774086⟩⟩, ⟨⟨false,7696100241⟩,⟨false,7711967812⟩⟩,
        ⟨⟨true,732419916⟩,⟨true,730048696⟩⟩, ⟨⟨false,71077680⟩,⟨false,71405995⟩⟩,
        ⟨⟨true,7117241⟩,⟨true,7073531⟩⟩, ⟨⟨false,716892⟩,⟨false,722606⟩⟩,
        ⟨⟨true,74511⟩,⟨true,73744⟩⟩, ⟨⟨false,7669⟩,⟨false,7793⟩⟩, ⟨⟨true,839⟩,⟨true,788⟩⟩,
        ⟨⟨false,64⟩,⟨false,113⟩⟩, ⟨⟨true,38⟩,⟨false,11⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1617502414387⟩,⟨false,1617885729397⟩⟩, [
        ⟨⟨false,1613227654758⟩,⟨false,1613616637629⟩⟩,
        ⟨⟨true,104641281379⟩,⟨true,104500059565⟩⟩, ⟨⟨false,8515382843⟩,⟨false,8535911524⟩⟩,
        ⟨⟨true,767421021⟩,⟨true,764718247⟩⟩, ⟨⟨false,72528376⟩,⟨false,72878907⟩⟩,
        ⟨⟨true,7170636⟩,⟨true,7125507⟩⟩, ⟨⟨false,717511⟩,⟨false,723336⟩⟩,
        ⟨⟨true,74365⟩,⟨true,73554⟩⟩, ⟨⟨false,7618⟩,⟨false,7791⟩⟩, ⟨⟨true,868⟩,⟨true,767⟩⟩,
        ⟨⟨false,47⟩,⟨false,145⟩⟩, ⟨⟨true,70⟩,⟨false,27⟩⟩], [
        ⟨⟨false,1617502414387⟩,⟨false,1617885729397⟩⟩,
        ⟨⟨true,105025375499⟩,⟨true,104883824675⟩⟩, ⟨⟨false,8551784464⟩,⟨false,8572393906⟩⟩,
        ⟨⟨true,771010951⟩,⟨true,768294901⟩⟩, ⟨⟨false,72888582⟩,⟨false,73241051⟩⟩,
        ⟨⟨true,7207850⟩,⟨true,7162450⟩⟩, ⟨⟨false,721351⟩,⟨false,727219⟩⟩,
        ⟨⟨true,74772⟩,⟨true,73956⟩⟩, ⟨⟨false,7662⟩,⟨false,7834⟩⟩, ⟨⟨true,871⟩,⟨true,772⟩⟩,
        ⟨⟨false,48⟩,⟨false,145⟩⟩, ⟨⟨true,70⟩,⟨false,27⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2054543768924⟩,⟨false,2054987599194⟩⟩, [
        ⟨⟨false,2050053321567⟩,⟨false,2050503209124⟩⟩,
        ⟨⟨true,93063182185⟩,⟨true,92887445797⟩⟩, ⟨⟨false,8945156511⟩,⟨false,8967690583⟩⟩,
        ⟨⟨true,749166127⟩,⟨true,746322659⟩⟩, ⟨⟨false,73362297⟩,⟨false,73722536⟩⟩,
        ⟨⟨true,7130795⟩,⟨true,7084971⟩⟩, ⟨⟨false,719457⟩,⟨false,725364⟩⟩,
        ⟨⟨true,74286⟩,⟨true,73426⟩⟩, ⟨⟨false,7605⟩,⟨false,7826⟩⟩, ⟨⟨true,884⟩,⟨true,735⟩⟩,
        ⟨⟨false,31⟩,⟨false,177⟩⟩, ⟨⟨true,86⟩,⟨false,59⟩⟩], [
        ⟨⟨false,2054543768924⟩,⟨false,2054987599194⟩⟩,
        ⟨⟨true,93438088412⟩,⟨true,93262063549⟩⟩, ⟨⟨false,8981976773⟩,⟨false,9004593590⟩⟩,
        ⟨⟨true,752736037⟩,⟨true,749879117⟩⟩, ⟨⟨false,73723491⟩,⟨false,74085679⟩⟩,
        ⟨⟨true,7167957⟩,⟨true,7121864⟩⟩, ⟨⟨false,723300⟩,⟨false,729251⟩⟩,
        ⟨⟨true,74693⟩,⟨true,73828⟩⟩, ⟨⟨false,7649⟩,⟨false,7869⟩⟩, ⟨⟨true,887⟩,⟨true,740⟩⟩,
        ⟨⟨false,32⟩,⟨false,177⟩⟩, ⟨⟨true,86⟩,⟨false,59⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2307087228756⟩,⟨false,2307627505874⟩⟩, [
        ⟨⟨false,2301652249954⟩,⟨false,2302199672458⟩⟩,
        ⟨⟨true,71718105515⟩,⟨true,71516965370⟩⟩, ⟨⟨false,10827358344⟩,⟨false,10853295844⟩⟩,
        ⟨⟨true,577142167⟩,⟨true,573870140⟩⟩, ⟨⟨false,89593092⟩,⟨false,90012399⟩⟩,
        ⟨⟨true,5556375⟩,⟨true,5502650⟩⟩, ⟨⟨false,875794⟩,⟨false,882761⟩⟩,
        ⟨⟨true,58466⟩,⟨true,57445⟩⟩, ⟨⟨false,9215⟩,⟨false,9494⟩⟩, ⟨⟨true,738⟩,⟨true,540⟩⟩,
        ⟨⟨false,28⟩,⟨false,222⟩⟩, ⟨⟨true,102⟩,⟨false,91⟩⟩], [
        ⟨⟨false,2307087228756⟩,⟨false,2307627505874⟩⟩,
        ⟨⟨true,72006672852⟩,⟨true,71805288621⟩⟩, ⟨⟨false,10872330120⟩,⟨false,10898346934⟩⟩,
        ⟨⟨true,579921490⟩,⟨true,576634831⟩⟩, ⟨⟨false,90032788⟩,⟨false,90454320⟩⟩,
        ⟨⟨true,5585585⟩,⟨true,5531551⟩⟩, ⟨⟨false,880457⟩,⟨false,887473⟩⟩,
        ⟨⟨true,58788⟩,⟨true,57761⟩⟩, ⟨⟨false,9268⟩,⟨false,9545⟩⟩, ⟨⟨true,740⟩,⟨true,545⟩⟩,
        ⟨⟨false,29⟩,⟨false,222⟩⟩, ⟨⟨true,102⟩,⟨false,91⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
    ⟨true, ⟨⟨false,1965989671616⟩,⟨false,1966986777175⟩⟩, [
        ⟨⟨false,1957475208732⟩,⟨false,1958471610598⟩⟩,
        ⟨⟨true,179676936276⟩,⟨true,179414856365⟩⟩,
        ⟨⟨false,16966259652⟩,⟨false,17010697394⟩⟩, ⟨⟨true,1654995035⟩,⟨true,1648453410⟩⟩,
        ⟨⟨false,163881702⟩,⟨false,164783747⟩⟩, ⟨⟨true,16727295⟩,⟨true,16607170⟩⟩,
        ⟨⟨false,1709767⟩,⟨false,1725465⟩⟩, ⟨⟨true,180379⟩,⟨true,178335⟩⟩,
        ⟨⟨false,18788⟩,⟨false,19083⟩⟩, ⟨⟨true,2057⟩,⟨true,1980⟩⟩,
        ⟨⟨false,193⟩,⟨false,243⟩⟩, ⟨⟨true,52⟩,⟨true,2⟩⟩], [
        ⟨⟨false,1965989671616⟩,⟨false,1966986777175⟩⟩,
        ⟨⟨true,180505474604⟩,⟨true,180242215565⟩⟩,
        ⟨⟨false,17048520549⟩,⟨false,17093199266⟩⟩, ⟨⟨true,1663370287⟩,⟨true,1656790294⟩⟩,
        ⟨⟨false,164740112⟩,⟨false,165647694⟩⟩, ⟨⟨true,16817606⟩,⟨true,16696720⟩⟩,
        ⟨⟨false,1719216⟩,⟨false,1735007⟩⟩, ⟨⟨true,181401⟩,⟨true,179337⟩⟩,
        ⟨⟨false,18895⟩,⟨false,19192⟩⟩, ⟨⟨true,2067⟩,⟨true,1993⟩⟩,
        ⟨⟨false,194⟩,⟨false,243⟩⟩, ⟨⟨true,52⟩,⟨true,2⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,2849517587900⟩,⟨false,2850816750088⟩⟩, [
        ⟨⟨false,2840365587990⟩,⟨false,2841663731986⟩⟩,
        ⟨⟨true,209941697637⟩,⟨true,209587920251⟩⟩,
        ⟨⟨false,18236885168⟩,⟨false,18289417978⟩⟩, ⟨⟨true,1714172701⟩,⟨true,1707033088⟩⟩,
        ⟨⟨false,166722641⟩,⟨false,167667068⟩⟩, ⟨⟨true,16872579⟩,⟨true,16749484⟩⟩,
        ⟨⟨false,1717045⟩,⟨false,1732981⟩⟩, ⟨⟨true,180796⟩,⟨true,178697⟩⟩,
        ⟨⟨false,18789⟩,⟨false,19132⟩⟩, ⟨⟨true,2089⟩,⟨true,1964⟩⟩,
        ⟨⟨false,177⟩,⟨false,275⟩⟩, ⟨⟨true,84⟩,⟨false,14⟩⟩], [
        ⟨⟨false,2849517587900⟩,⟨false,2850816750088⟩⟩,
        ⟨⟨true,210799756935⟩,⟨true,210444673004⟩⟩,
        ⟨⟨false,18320571801⟩,⟨false,18373358086⟩⟩, ⟨⟨true,1722620397⟩,⟨true,1715441420⟩⟩,
        ⟨⟨false,167584713⟩,⟨false,168534751⟩⟩, ⟨⟨true,16963086⟩,⟨true,16839227⟩⟩,
        ⟨⟨false,1726503⟩,⟨false,1742533⟩⟩, ⟨⟨true,181818⟩,⟨true,179700⟩⟩,
        ⟨⟨false,18896⟩,⟨false,19241⟩⟩, ⟨⟨true,2099⟩,⟨true,1977⟩⟩,
        ⟨⟨false,178⟩,⟨false,275⟩⟩, ⟨⟨true,84⟩,⟨false,14⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,3202281445249⟩,⟨false,3203715027470⟩⟩, [
        ⟨⟨false,3192978711600⟩,⟨false,3194411670462⟩⟩,
        ⟨⟨true,201486999357⟩,⟨true,201100201232⟩⟩,
        ⟨⟨false,18537061892⟩,⟨false,18591105991⟩⟩, ⟨⟨true,1701749458⟩,⟨true,1694516811⟩⟩,
        ⟨⟨false,167280766⟩,⟨false,168231526⟩⟩, ⟨⟨true,16846217⟩,⟨true,16722662⟩⟩,
        ⟨⟨false,1718317⟩,⟨false,1734321⟩⟩, ⟨⟨true,180750⟩,⟨true,178603⟩⟩,
        ⟨⟨false,18774⟩,⟨false,19165⟩⟩, ⟨⟨true,2105⟩,⟨true,1932⟩⟩,
        ⟨⟨false,161⟩,⟨false,307⟩⟩, ⟨⟨true,100⟩,⟨false,46⟩⟩], [
        ⟨⟨false,3202281445249⟩,⟨false,3203715027470⟩⟩,
        ⟨⟨true,202338808145⟩,⟨true,201950728112⟩⟩,
        ⟨⟨false,18621029664⟩,⟨false,18675326575⟩⟩, ⟨⟨true,1710183899⟩,⟨true,1702911786⟩⟩,
        ⟨⟨false,168143488⟩,⟨false,169099865⟩⟩, ⟨⟨true,16936692⟩,⟨true,16812369⟩⟩,
        ⟨⟨false,1727775⟩,⟨false,1743874⟩⟩, ⟨⟨true,181772⟩,⟨true,179606⟩⟩,
        ⟨⟨false,18881⟩,⟨false,19274⟩⟩, ⟨⟨true,2115⟩,⟨true,1945⟩⟩,
        ⟨⟨false,162⟩,⟨false,307⟩⟩, ⟨⟨true,100⟩,⟨false,46⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,3327408541992⟩,⟨false,3328929524071⟩⟩, [
        ⟨⟨false,3317657716611⟩,⟨false,3319178682336⟩⟩,
        ⟨⟨true,191143565515⟩,⟨true,190743892241⟩⟩,
        ⟨⟨false,19429830649⟩,⟨false,19485760468⟩⟩, ⟨⟨true,1621686216⟩,⟨true,1614235767⟩⟩,
        ⟨⟨false,174716223⟩,⟨false,175693054⟩⟩, ⟨⟨true,16134091⟩,⟨true,16007124⟩⟩,
        ⟨⟨false,1788344⟩,⟨false,1804821⟩⟩, ⟨⟨true,173719⟩,⟨true,171484⟩⟩,
        ⟨⟨false,19475⟩,⟨false,19915⟩⟩, ⟨⟨true,2053⟩,⟨true,1832⟩⟩,
        ⟨⟨false,149⟩,⟨false,343⟩⟩, ⟨⟨true,116⟩,⟨false,78⟩⟩], [
        ⟨⟨false,3327408541992⟩,⟨false,3328929524071⟩⟩,
        ⟨⟨true,191955193773⟩,⟨true,191554248806⟩⟩,
        ⟨⟨false,19517531378⟩,⟨false,19573714176⟩⟩, ⟨⟨true,1629762925⟩,⟨true,1622272866⟩⟩,
        ⟨⟨false,175614130⟩,⟨false,176596653⟩⟩, ⟨⟨true,16221027⟩,⟨true,16093278⟩⟩,
        ⟨⟨false,1798164⟩,⟨false,1814739⟩⟩, ⟨⟨true,174705⟩,⟨true,172448⟩⟩,
        ⟨⟨false,19585⟩,⟨false,20030⟩⟩, ⟨⟨true,2063⟩,⟨true,1844⟩⟩,
        ⟨⟨false,150⟩,⟨false,343⟩⟩, ⟨⟨true,116⟩,⟨false,78⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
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
        (hz : (⟨⟨false,0⟩,⟨false,17179869184⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 1 bands d0 d1 θ :=
    enclose (p := 1) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,0⟩,⟨false,17179869184⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z38B0
