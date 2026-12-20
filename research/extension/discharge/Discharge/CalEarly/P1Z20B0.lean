import Discharge.CalEarly.P1Z20D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z20B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P1Z20D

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

private def midA : Iv := ⟨⟨false,7171443597324⟩,⟨false,7174705086226⟩⟩
private def halfA : Iv := ⟨⟨false,3664919113013⟩,⟨false,3664958766798⟩⟩
private def midB : Iv := ⟨⟨false,14631685892719⟩,⟨false,14635065070108⟩⟩
private def halfB : Iv := ⟨⟨false,3795323182377⟩,⟨false,3795401217089⟩⟩
private def midDiff : Iv := ⟨⟨true,7460359983885⟩,⟨true,7460242295393⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3705486238002⟩,⟨true,3705423899495⟩⟩,
    ⟨⟨false,128640666323⟩,⟨false,128640757534⟩⟩, ⟨⟨false,431251475⟩,⟨false,431435508⟩⟩,
    ⟨⟨true,20296510⟩,⟨true,20294472⟩⟩, ⟨⟨true,480079⟩,⟨true,479900⟩⟩,
    ⟨⟨false,23940⟩,⟨false,23950⟩⟩, ⟨⟨false,525⟩,⟨false,529⟩⟩, ⟨⟨true,16⟩,⟨true,14⟩⟩,
    ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3705421394003⟩,⟨false,3705488798821⟩⟩,
    ⟨⟨false,129392701878⟩,⟨false,129393403403⟩⟩, ⟨⟨false,815872568⟩,⟨false,816031952⟩⟩,
    ⟨⟨true,15745916⟩,⟨true,15744244⟩⟩, ⟨⟨true,771808⟩,⟨true,771699⟩⟩,
    ⟨⟨false,15037⟩,⟨false,15043⟩⟩, ⟨⟨false,811⟩,⟨false,815⟩⟩, ⟨⟨true,10⟩,⟨true,8⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,929884854713⟩,⟨false,930184148609⟩⟩, [
        ⟨⟨false,926083907986⟩,⟨false,926388427988⟩⟩,
        ⟨⟨true,82404359184⟩,⟨true,82317007488⟩⟩, ⟨⟨false,7571402806⟩,⟨false,7586866994⟩⟩,
        ⟨⟨true,720154424⟩,⟨true,717843741⟩⟩, ⟨⟨false,69858111⟩,⟨false,70178084⟩⟩,
        ⟨⟨true,6992153⟩,⟨true,6949548⟩⟩, ⟨⟨false,704110⟩,⟨false,709677⟩⟩,
        ⟨⟨true,73155⟩,⟨true,72417⟩⟩, ⟨⟨false,7527⟩,⟨false,7653⟩⟩, ⟨⟨true,826⟩,⟨true,774⟩⟩,
        ⟨⟨false,62⟩,⟨false,111⟩⟩, ⟨⟨true,38⟩,⟨false,11⟩⟩], [
        ⟨⟨false,929884854713⟩,⟨false,930184148609⟩⟩,
        ⟨⟨true,82764862373⟩,⟨true,82677248720⟩⟩, ⟨⟨false,7606463976⟩,⟨false,7622000898⟩⟩,
        ⟨⟨true,723655215⟩,⟨true,721332026⟩⟩, ⟨⟨false,70211575⟩,⟨false,70533412⟩⟩,
        ⟨⟨true,7028775⟩,⟨true,6985912⟩⟩, ⟨⟨false,707897⟩,⟨false,713501⟩⟩,
        ⟨⟨true,73559⟩,⟨true,72811⟩⟩, ⟨⟨false,7571⟩,⟨false,7695⟩⟩, ⟨⟨true,830⟩,⟨true,778⟩⟩,
        ⟨⟨false,63⟩,⟨false,111⟩⟩, ⟨⟨true,38⟩,⟨false,11⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1604622795706⟩,⟨false,1605002350872⟩⟩, [
        ⟨⟨false,1600395279096⟩,⟨false,1600780530730⟩⟩,
        ⟨⟨true,103589019067⟩,⟨true,103450504392⟩⟩, ⟨⟨false,8421283035⟩,⟨false,8441421045⟩⟩,
        ⟨⟨true,758462054⟩,⟨true,755811332⟩⟩, ⟨⟨false,71655174⟩,⟨false,71998971⟩⟩,
        ⟨⟨true,7082038⟩,⟨true,7037763⟩⟩, ⟨⟨false,708533⟩,⟨false,714253⟩⟩,
        ⟨⟨true,73415⟩,⟨true,72627⟩⟩, ⟨⟨false,7520⟩,⟨false,7694⟩⟩, ⟨⟨true,858⟩,⟨true,758⟩⟩,
        ⟨⟨false,46⟩,⟨false,143⟩⟩, ⟨⟨true,70⟩,⟨false,27⟩⟩], [
        ⟨⟨false,1604622795706⟩,⟨false,1605002350872⟩⟩,
        ⟨⟨true,103968633306⟩,⟨true,103829794379⟩⟩, ⟨⟨false,8457245916⟩,⟨false,8477463331⟩⟩,
        ⟨⟨true,762007670⟩,⟨true,759343899⟩⟩, ⟨⟨false,72010867⟩,⟨false,72356569⟩⟩,
        ⟨⟨true,7118776⟩,⟨true,7074241⟩⟩, ⟨⟨false,712327⟩,⟨false,718082⟩⟩,
        ⟨⟨true,73819⟩,⟨true,73022⟩⟩, ⟨⟨false,7564⟩,⟨false,7736⟩⟩, ⟨⟨true,862⟩,⟨true,762⟩⟩,
        ⟨⟨false,47⟩,⟨false,143⟩⟩, ⟨⟨true,70⟩,⟨false,27⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2043134462356⟩,⟨false,2043573760953⟩⟩, [
        ⟨⟨false,2038690064468⟩,⟨false,2039135441556⟩⟩,
        ⟨⟨true,91954545636⟩,⟨true,91781753885⟩⟩, ⟨⟨false,8853450413⟩,⟨false,8875592755⟩⟩,
        ⟨⟨true,740097511⟩,⟨true,737305915⟩⟩, ⟨⟨false,72494354⟩,⟨false,72847883⟩⟩,
        ⟨⟨true,7041933⟩,⟨true,6996967⟩⟩, ⟨⟨false,710493⟩,⟨false,716294⟩⟩,
        ⟨⟨true,73335⟩,⟨true,72499⟩⟩, ⟨⟨false,7507⟩,⟨false,7729⟩⟩, ⟨⟨true,874⟩,⟨true,726⟩⟩,
        ⟨⟨false,30⟩,⟨false,175⟩⟩, ⟨⟨true,86⟩,⟨false,59⟩⟩], [
        ⟨⟨false,2043134462356⟩,⟨false,2043573760953⟩⟩,
        ⟨⟨true,92324916985⟩,⟨true,92151841709⟩⟩, ⟨⟨false,8889834564⟩,⟨false,8912058311⟩⟩,
        ⟨⟨true,743622979⟩,⟨true,740818154⟩⟩, ⟨⟨false,72851040⟩,⟨false,73206485⟩⟩,
        ⟨⟨true,7078622⟩,⟨true,7033394⟩⟩, ⟨⟨false,714289⟩,⟨false,720125⟩⟩,
        ⟨⟨true,73739⟩,⟨true,72894⟩⟩, ⟨⟨false,7551⟩,⟨false,7771⟩⟩, ⟨⟨true,878⟩,⟨true,730⟩⟩,
        ⟨⟨false,31⟩,⟨false,175⟩⟩, ⟨⟨true,86⟩,⟨false,59⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2298383411627⟩,⟨false,2298919481940⟩⟩, [
        ⟨⟨false,2292983662424⟩,⟨false,2293526894894⟩⟩,
        ⟨⟨true,70372483701⟩,⟨true,70174175845⟩⟩, ⟨⟨false,10757244602⟩,⟨false,10782795749⟩⟩,
        ⟨⟨true,566044282⟩,⟨true,562822166⟩⟩, ⟨⟨false,88921123⟩,⟨false,89334113⟩⟩,
        ⟨⟨true,5448144⟩,⟨true,5395211⟩⟩, ⟨⟨false,868782⟩,⟨false,875653⟩⟩,
        ⟨⟨true,57315⟩,⟨true,56318⟩⟩, ⟨⟨false,9137⟩,⟨false,9418⟩⟩, ⟨⟨true,727⟩,⟨true,529⟩⟩,
        ⟨⟨false,27⟩,⟨false,220⟩⟩, ⟨⟨true,102⟩,⟨false,91⟩⟩], [
        ⟨⟨false,2298383411627⟩,⟨false,2298919481940⟩⟩,
        ⟨⟨true,70655498410⟩,⟨true,70456951805⟩⟩, ⟨⟨false,10801878647⟩,⟨false,10827507668⟩⟩,
        ⟨⟨true,568769444⟩,⟨true,565532902⟩⟩, ⟨⟨false,89357290⟩,⟨false,89772474⟩⟩,
        ⟨⟨true,5476779⟩,⟨true,5423549⟩⟩, ⟨⟨false,873408⟩,⟨false,880317⟩⟩,
        ⟨⟨true,57633⟩,⟨true,56624⟩⟩, ⟨⟨false,9191⟩,⟨false,9468⟩⟩, ⟨⟨true,729⟩,⟨true,531⟩⟩,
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
    ⟨true, ⟨⟨false,1941087684960⟩,⟨false,1942064160272⟩⟩, [
        ⟨⟨false,1932690066112⟩,⟨false,1933666658861⟩⟩,
        ⟨⟨true,177301161006⟩,⟨true,177035767219⟩⟩,
        ⟨⟨false,16732009309⟩,⟨false,16777137265⟩⟩, ⟨⟨true,1631517363⟩,⟨true,1624881529⟩⟩,
        ⟨⟨false,161465945⟩,⟨false,162379196⟩⟩, ⟨⟨true,16477151⟩,⟨true,16355786⟩⟩,
        ⟨⟨false,1683275⟩,⟨false,1699102⟩⟩, ⟨⟨true,177573⟩,⟨true,175511⟩⟩,
        ⟨⟨false,18483⟩,⟨false,18781⟩⟩, ⟨⟨true,2022⟩,⟨true,1945⟩⟩,
        ⟨⟨false,188⟩,⟨false,240⟩⟩, ⟨⟨true,51⟩,⟨true,2⟩⟩], [
        ⟨⟨false,1941087684960⟩,⟨false,1942064160272⟩⟩,
        ⟨⟨true,178117875027⟩,⟨true,177851363036⟩⟩,
        ⟨⟨false,16813064143⟩,⟨false,16858428407⟩⟩, ⟨⟨true,1639766687⟩,⟨true,1633092871⟩⟩,
        ⟨⟨false,162311119⟩,⟨false,163229877⟩⟩, ⟨⟨true,16566052⟩,⟨true,16443927⟩⟩,
        ⟨⟨false,1692567⟩,⟨false,1708494⟩⟩, ⟨⟨true,178576⟩,⟨true,176500⟩⟩,
        ⟨⟨false,18592⟩,⟨false,18885⟩⟩, ⟨⟨true,2034⟩,⟨true,1960⟩⟩,
        ⟨⟨false,188⟩,⟨false,241⟩⟩, ⟨⟨true,52⟩,⟨true,2⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,2820470792921⟩,⟨false,2821743647070⟩⟩, [
        ⟨⟨false,2811439986609⟩,⟨false,2812712779110⟩⟩,
        ⟨⟨true,207382396077⟩,⟨true,207022570869⟩⟩,
        ⟨⟨false,17993719931⟩,⟨false,18047115121⟩⟩, ⟨⟨true,1690258065⟩,⟨true,1683014325⟩⟩,
        ⟨⟨false,164283792⟩,⟨false,165239974⟩⟩, ⟨⟨true,16621243⟩,⟨true,16496881⟩⟩,
        ⟨⟨false,1690487⟩,⟨false,1706554⟩⟩, ⟨⟨true,177987⟩,⟨true,175869⟩⟩,
        ⟨⟨false,18484⟩,⟨false,18830⟩⟩, ⟨⟨true,2054⟩,⟨true,1929⟩⟩,
        ⟨⟨false,172⟩,⟨false,272⟩⟩, ⟨⟨true,83⟩,⟨false,14⟩⟩], [
        ⟨⟨false,2820470792921⟩,⟨false,2821743647070⟩⟩,
        ⟨⟨true,208228407888⟩,⟨true,207867341176⟩⟩,
        ⟨⟨false,18076189150⟩,⟨false,18129833014⟩⟩, ⟨⟨true,1698579230⟩,⟨true,1691296513⟩⟩,
        ⟨⟨false,165132596⟩,⟨false,166094358⟩⟩, ⟨⟨true,16710338⟩,⟨true,16585211⟩⟩,
        ⟨⟨false,1699790⟩,⟨false,1715955⟩⟩, ⟨⟨true,178990⟩,⟨true,176858⟩⟩,
        ⟨⟨false,18593⟩,⟨false,18934⟩⟩, ⟨⟨true,2066⟩,⟨true,1944⟩⟩,
        ⟨⟨false,172⟩,⟨false,273⟩⟩, ⟨⟨true,84⟩,⟨false,14⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,3174476678284⟩,⟨false,3175882543986⟩⟩, [
        ⟨⟨false,3165294238904⟩,⟨false,3166700473022⟩⟩,
        ⟨⟨true,198884726596⟩,⟨true,198490391861⟩⟩,
        ⟨⟨false,18295621473⟩,⟨false,18350603378⟩⟩, ⟨⟨true,1677759383⟩,⟨true,1670418245⟩⟩,
        ⟨⟨false,164845396⟩,⟨false,165808161⟩⟩, ⟨⟨true,16594714⟩,⟨true,16469878⟩⟩,
        ⟨⟨false,1691767⟩,⟨false,1707903⟩⟩, ⟨⟨true,177941⟩,⟨true,175775⟩⟩,
        ⟨⟨false,18469⟩,⟨false,18863⟩⟩, ⟨⟨true,2070⟩,⟨true,1897⟩⟩,
        ⟨⟨false,156⟩,⟨false,304⟩⟩, ⟨⟨true,99⟩,⟨false,46⟩⟩], [
        ⟨⟨false,3174476678284⟩,⟨false,3175882543986⟩⟩,
        ⟨⟨true,199724448655⟩,⟨true,199328897879⟩⟩,
        ⟨⟨false,18378373542⟩,⟨false,18433603642⟩⟩, ⟨⟨true,1686067203⟩,⟨true,1678686995⟩⟩,
        ⟨⟨false,165694853⟩,⟨false,166663206⟩⟩, ⟨⟨true,16683776⟩,⟨true,16558174⟩⟩,
        ⟨⟨false,1701072⟩,⟨false,1717305⟩⟩, ⟨⟨true,178944⟩,⟨true,176764⟩⟩,
        ⟨⟨false,18578⟩,⟨false,18967⟩⟩, ⟨⟨true,2082⟩,⟨true,1912⟩⟩,
        ⟨⟨false,156⟩,⟨false,305⟩⟩, ⟨⟨true,100⟩,⟨false,46⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,3301102173161⟩,⟨false,3302595707898⟩⟩, [
        ⟨⟨false,3291465996216⟩,⟨false,3292960555719⟩⟩,
        ⟨⟨true,188414677522⟩,⟨true,188006779752⟩⟩,
        ⟨⟨false,19199554696⟩,⟨false,19256529508⟩⟩, ⟨⟨true,1596676255⟩,⟨true,1589103744⟩⟩,
        ⟨⟨false,172376944⟩,⟨false,173367452⟩⟩, ⟨⟨true,15873288⟩,⟨true,15744841⟩⟩,
        ⟨⟨false,1762717⟩,⟨false,1779348⟩⟩, ⟨⟨true,170818⟩,⟨true,168559⟩⟩,
        ⟨⟨false,19179⟩,⟨false,19624⟩⟩, ⟨⟨true,2017⟩,⟨true,1795⟩⟩,
        ⟨⟨false,144⟩,⟨false,340⟩⟩, ⟨⟨true,115⟩,⟨false,78⟩⟩], [
        ⟨⟨false,3301102173161⟩,⟨false,3302595707898⟩⟩,
        ⟨⟨true,189213703480⟩,⟨true,188804602007⟩⟩,
        ⟨⟨false,19286088307⟩,⟨false,19343311471⟩⟩, ⟨⟨true,1604621637⟩,⟨true,1597009905⟩⟩,
        ⟨⟨false,173262053⟩,⟨false,174258224⟩⟩, ⟨⟨true,15958765⟩,⟨true,15829538⟩⟩,
        ⟨⟨false,1772389⟩,⟨false,1789118⟩⟩, ⟨⟨true,171784⟩,⟨true,169513⟩⟩,
        ⟨⟨false,19290⟩,⟨false,19732⟩⟩, ⟨⟨true,2028⟩,⟨true,1810⟩⟩,
        ⟨⟨false,144⟩,⟨false,341⟩⟩, ⟨⟨true,116⟩,⟨false,78⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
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
        (hz : (⟨⟨true,618475290624⟩,⟨true,601295421440⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 1 bands d0 d1 θ :=
    enclose (p := 1) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,618475290624⟩,⟨true,601295421440⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z20B0
