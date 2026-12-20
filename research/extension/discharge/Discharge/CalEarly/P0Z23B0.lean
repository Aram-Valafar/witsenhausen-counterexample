import Discharge.CalEarly.P0Z23D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P0Z23B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P0Z23D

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

private def midA : Iv := ⟨⟨false,148176371712⟩,⟨false,151397597184⟩⟩
private def halfA : Iv := ⟨⟨false,3622496251914⟩,⟨false,3622497050467⟩⟩
private def midB : Iv := ⟨⟨false,7438800308344⟩,⟨false,7442062178169⟩⟩
private def halfB : Iv := ⟨⟨false,3668127684717⟩,⟨false,3668167530520⟩⟩
private def midDiff : Iv := ⟨⟨true,7290664580985⟩,⟨true,7290623936632⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3611962900223⟩,⟨true,3611939948048⟩⟩,
    ⟨⟨false,128620081888⟩,⟨false,128620082950⟩⟩, ⟨⟨false,9211236⟩,⟨false,9411490⟩⟩,
    ⟨⟨true,22855955⟩,⟨true,22855895⟩⟩, ⟨⟨true,11375⟩,⟨true,11130⟩⟩,
    ⟨⟨false,30106⟩,⟨false,30108⟩⟩, ⟨⟨false,12⟩,⟨false,14⟩⟩, ⟨⟨true,22⟩,⟨true,21⟩⟩,
    ⟨⟨true,1⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3611939969085⟩,⟨false,3611962898522⟩⟩,
    ⟨⟨false,128647783683⟩,⟨false,128647876488⟩⟩, ⟨⟨false,446300065⟩,⟨false,446484233⟩⟩,
    ⟨⟨true,20130944⟩,⟨true,20128904⟩⟩, ⟨⟨true,494064⟩,⟨true,493887⟩⟩,
    ⟨⟨false,23567⟩,⟨false,23576⟩⟩, ⟨⟨false,538⟩,⟨false,542⟩⟩, ⟨⟨true,15⟩,⟨true,13⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,491345794001⟩,⟨false,491500636935⟩⟩, [
        ⟨⟨false,489421270366⟩,⟨false,489576660707⟩⟩,
        ⟨⟨true,42581664476⟩,⟨true,42554408596⟩⟩, ⟨⟨false,3838161158⟩,⟨false,3841623819⟩⟩,
        ⟨⟨true,358351215⟩,⟨true,357782657⟩⟩, ⟨⟨false,34331227⟩,⟨false,34416534⟩⟩,
        ⟨⟨true,3388757⟩,⟨true,3376644⟩⟩, ⟨⟨false,339046⟩,⟨false,340730⟩⟩,
        ⟨⟨true,34874⟩,⟨true,34619⟩⟩, ⟨⟨false,3571⟩,⟨false,3636⟩⟩, ⟨⟨true,403⟩,⟨true,353⟩⟩,
        ⟨⟨false,20⟩,⟨false,68⟩⟩, ⟨⟨true,33⟩,⟨false,15⟩⟩], [
        ⟨⟨false,491345794001⟩,⟨false,491500636935⟩⟩,
        ⟨⟨true,42761077166⟩,⟨true,42733909921⟩⟩, ⟨⟨false,3855378154⟩,⟨false,3858865823⟩⟩,
        ⟨⟨true,360048972⟩,⟨true,359476304⟩⟩, ⟨⟨false,34501318⟩,⟨false,34587234⟩⟩,
        ⟨⟨true,3406217⟩,⟨true,3394026⟩⟩, ⟨⟨false,340848⟩,⟨false,342541⟩⟩,
        ⟨⟨true,35066⟩,⟨true,34808⟩⟩, ⟨⟨false,3589⟩,⟨false,3658⟩⟩, ⟨⟨true,405⟩,⟨true,357⟩⟩,
        ⟨⟨false,20⟩,⟨false,68⟩⟩, ⟨⟨true,33⟩,⟨false,15⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1033698632373⟩,⟨false,1033924158179⟩⟩, [
        ⟨⟨false,1031468434526⟩,⟨false,1031695355761⟩⟩,
        ⟨⟨true,58324249455⟩,⟨true,58281926670⟩⟩, ⟨⟨false,4447415644⟩,⟨false,4452748328⟩⟩,
        ⟨⟨true,385087598⟩,⟨true,384369723⟩⟩, ⟨⟨false,35569008⟩,⟨false,35665453⟩⟩,
        ⟨⟨true,3449588⟩,⟨true,3436642⟩⟩, ⟨⟨false,342020⟩,⟨false,343799⟩⟩,
        ⟨⟨true,35055⟩,⟨true,34751⟩⟩, ⟨⟨false,3561⟩,⟨false,3674⟩⟩, ⟨⟨true,435⟩,⟨true,337⟩⟩,
        ⟨⟨false,4⟩,⟨false,100⟩⟩, ⟨⟨true,65⟩,⟨false,31⟩⟩], [
        ⟨⟨false,1033698632373⟩,⟨false,1033924158179⟩⟩,
        ⟨⟨true,58516971997⟩,⟨true,58474794966⟩⟩, ⟨⟨false,4465252881⟩,⟨false,4470614196⟩⟩,
        ⟨⟨true,386815718⟩,⟨true,386093459⟩⟩, ⟨⟨false,35740601⟩,⟨false,35837675⟩⟩,
        ⟨⟨true,3467127⟩,⟨true,3454100⟩⟩, ⟨⟨false,343827⟩,⟨false,345614⟩⟩,
        ⟨⟨true,35248⟩,⟨true,34940⟩⟩, ⟨⟨false,3579⟩,⟨false,3696⟩⟩, ⟨⟨true,437⟩,⟨true,341⟩⟩,
        ⟨⟨false,4⟩,⟨false,100⟩⟩, ⟨⟨true,65⟩,⟨false,31⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,1571248314795⟩,⟨false,1571543438512⟩⟩, [
        ⟨⟨false,1568716388923⟩,⟨false,1569013738931⟩⟩,
        ⟨⟨true,42779222858⟩,⟨true,42721636500⟩⟩, ⟨⟨false,5048817601⟩,⟨false,5055983627⟩⟩,
        ⟨⟨true,358861667⟩,⟨true,357997220⟩⟩, ⟨⟨false,36789491⟩,⟨false,36896880⟩⟩,
        ⟨⟨true,3390442⟩,⟨true,3376675⟩⟩, ⟨⟨false,344953⟩,⟨false,346824⟩⟩,
        ⟨⟨true,34924⟩,⟨true,34572⟩⟩, ⟨⟨false,3551⟩,⟨false,3712⟩⟩, ⟨⟨true,451⟩,⟨true,305⟩⟩,
        ⟨⟨true,12⟩,⟨false,132⟩⟩, ⟨⟨true,81⟩,⟨false,63⟩⟩], [
        ⟨⟨false,1571248314795⟩,⟨false,1571543438512⟩⟩,
        ⟨⟨true,42958760176⟩,⟨true,42901375918⟩⟩, ⟨⟨false,5067266417⟩,⟨false,5074464615⟩⟩,
        ⟨⟨true,360560125⟩,⟨true,359691026⟩⟩, ⟨⟨false,36962566⟩,⟨false,37070600⟩⟩,
        ⟨⟨true,3407905⟩,⟨true,3394056⟩⟩, ⟨⟨false,346762⟩,⟨false,348644⟩⟩,
        ⟨⟨true,35117⟩,⟨true,34760⟩⟩, ⟨⟨false,3569⟩,⟨false,3734⟩⟩, ⟨⟨true,453⟩,⟨true,309⟩⟩,
        ⟨⟨true,12⟩,⟨false,132⟩⟩, ⟨⟨true,81⟩,⟨false,63⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2049654933232⟩,⟨false,2050099815378⟩⟩, [
        ⟨⟨false,2045251763045⟩,⟨false,2045699382570⟩⟩,
        ⟨⟨true,1375562629⟩,⟨true,1291216883⟩⟩, ⟨⟨false,8780771324⟩,⟨false,8791263425⟩⟩,
        ⟨⟨true,11171611⟩,⟨true,9760335⟩⟩, ⟨⟨false,70137555⟩,⟨false,70327136⟩⟩,
        ⟨⟨true,111578⟩,⟨true,86128⟩⟩, ⟨⟨false,674103⟩,⟨false,677602⟩⟩,
        ⟨⟨true,1318⟩,⟨true,723⟩⟩, ⟨⟨false,7015⟩,⟨false,7238⟩⟩, ⟨⟨true,108⟩,⟨false,87⟩⟩,
        ⟨⟨false,5⟩,⟨false,199⟩⟩, ⟨⟨true,96⟩,⟨false,96⟩⟩], [
        ⟨⟨false,2049654933232⟩,⟨false,2050099815378⟩⟩,
        ⟨⟨true,1380665352⟩,⟨true,1296604884⟩⟩, ⟨⟨false,8815945553⟩,⟨false,8826490792⟩⟩,
        ⟨⟨true,11225468⟩,⟨true,9805591⟩⟩, ⟨⟨false,70475759⟩,⟨false,70666567⟩⟩,
        ⟨⟨true,112170⟩,⟨true,86563⟩⟩, ⟨⟨false,677661⟩,⟨false,681181⟩⟩,
        ⟨⟨true,1327⟩,⟨true,726⟩⟩, ⟨⟨false,7051⟩,⟨false,7282⟩⟩, ⟨⟨true,108⟩,⟨false,84⟩⟩,
        ⟨⟨false,6⟩,⟨false,200⟩⟩, ⟨⟨true,96⟩,⟨false,96⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
    ⟨true, ⟨⟨false,953476592245⟩,⟨false,953781701938⟩⟩, [
        ⟨⟨false,949570844683⟩,⟨false,949878274068⟩⟩,
        ⟨⟨true,84590048522⟩,⟨true,84533881657⟩⟩, ⟨⟨false,7786154043⟩,⟨false,7796075942⟩⟩,
        ⟨⟨true,740680488⟩,⟨true,739128791⟩⟩, ⟨⟨false,72009933⟩,⟨false,72234869⟩⟩,
        ⟨⟨true,7201945⟩,⟨true,7170780⟩⟩, ⟨⟨false,727176⟩,⟨false,731398⟩⟩,
        ⟨⟨true,75436⟩,⟨true,74847⟩⟩, ⟨⟨false,7789⟩,⟨false,7892⟩⟩, ⟨⟨true,854⟩,⟨true,804⟩⟩,
        ⟨⟨false,65⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,10⟩⟩], [
        ⟨⟨false,953476592245⟩,⟨false,953781701938⟩⟩,
        ⟨⟨true,84961108905⟩,⟨true,84904525542⟩⟩, ⟨⟨false,7822268699⟩,⟨false,7832266323⟩⟩,
        ⟨⟨true,744288919⟩,⟨true,742725537⟩⟩, ⟨⟨false,72374724⟩,⟨false,72601332⟩⟩,
        ⟨⟨true,7239735⟩,⟨true,7208336⟩⟩, ⟨⟨false,731094⟩,⟨false,735345⟩⟩,
        ⟨⟨true,75852⟩,⟨true,75259⟩⟩, ⟨⟨false,7834⟩,⟨false,7937⟩⟩, ⟨⟨true,858⟩,⟨true,808⟩⟩,
        ⟨⟨false,65⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,10⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,1634175599478⟩,⟨false,1634564689294⟩⟩, [
        ⟨⟨false,1629837348701⟩,⟨false,1630228121920⟩⟩,
        ⟨⟨true,106038729350⟩,⟨true,105954821883⟩⟩, ⟨⟨false,8649724449⟩,⟨false,8662869786⟩⟩,
        ⟨⟨true,779587745⟩,⟨true,777782385⟩⟩, ⟨⟨false,73842514⟩,⟨false,74086209⟩⟩,
        ⟨⟨true,7293413⟩,⟨true,7260877⟩⟩, ⟨⟨false,731704⟩,⟨false,736056⟩⟩,
        ⟨⟨true,75700⟩,⟨true,75062⟩⟩, ⟨⟨false,7782⟩,⟨false,7933⟩⟩, ⟨⟨true,886⟩,⟨true,788⟩⟩,
        ⟨⟨false,49⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,26⟩⟩], [
        ⟨⟨false,1634175599478⟩,⟨false,1634564689294⟩⟩,
        ⟨⟨true,106429231232⟩,⟨true,106344827387⟩⟩, ⟨⟨false,8686757220⟩,⟨false,8699985160⟩⟩,
        ⟨⟨true,783241860⟩,⟨true,781424290⟩⟩, ⟨⟨false,74209582⟩,⟨false,74454987⟩⟩,
        ⟨⟨true,7331322⟩,⟨true,7298550⟩⟩, ⟨⟨false,735628⟩,⟨false,740009⟩⟩,
        ⟨⟨true,76116⟩,⟨true,75474⟩⟩, ⟨⟨false,7827⟩,⟨false,7978⟩⟩, ⟨⟨true,890⟩,⟨true,792⟩⟩,
        ⟨⟨false,49⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,26⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,2069344816383⟩,⟨false,2069795506577⟩⟩, [
        ⟨⟨false,2064793062881⟩,⟨false,2065245406055⟩⟩,
        ⟨⟨true,94541347537⟩,⟨true,94438808458⟩⟩, ⟨⟨false,9075978563⟩,⟨false,9090272758⟩⟩,
        ⟨⟨true,761498618⟩,⟨true,759600734⟩⟩, ⟨⟨false,74668264⟩,⟨false,74918901⟩⟩,
        ⟨⟨true,7253985⟩,⟨true,7220917⟩⟩, ⟨⟨false,733629⟩,⟨false,738053⟩⟩,
        ⟨⟨true,75622⟩,⟨true,74936⟩⟩, ⟨⟨false,7769⟩,⟨false,7968⟩⟩, ⟨⟨true,902⟩,⟨true,756⟩⟩,
        ⟨⟨false,33⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,58⟩⟩], [
        ⟨⟨false,2069344816383⟩,⟨false,2069795506577⟩⟩,
        ⟨⟨true,94922760620⟩,⟨true,94819757450⟩⟩, ⟨⟨false,9113425212⟩,⟨false,9127803964⟩⟩,
        ⟨⟨true,765132953⟩,⟨true,763222700⟩⟩, ⟨⟨false,75036305⟩,⟨false,75288667⟩⟩,
        ⟨⟨true,7291846⟩,⟨true,7258541⟩⟩, ⟨⟨false,737555⟩,⟨false,742009⟩⟩,
        ⟨⟨true,76038⟩,⟨true,75348⟩⟩, ⟨⟨false,7814⟩,⟨false,8013⟩⟩, ⟨⟨true,906⟩,⟨true,760⟩⟩,
        ⟨⟨false,33⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,58⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,2318468185094⟩,⟨false,2319015079343⟩⟩, [
        ⟨⟨false,2312986784931⟩,⟨false,2313535641960⟩⟩,
        ⟨⟨true,73500746688⟩,⟨true,73382232638⟩⟩, ⟨⟨false,10930047171⟩,⟨false,10946165551⟩⟩,
        ⟨⟨true,592151012⟩,⟨true,590034852⟩⟩, ⟨⟨false,90637773⟩,⟨false,90921653⟩⟩,
        ⟨⟨true,5705654⟩,⟨true,5667745⟩⟩, ⟨⟨false,887312⟩,⟨false,892437⟩⟩,
        ⟨⟨true,60078⟩,⟨true,59270⟩⟩, ⟨⟨false,9352⟩,⟨false,9602⟩⟩, ⟨⟨true,760⟩,⟨true,565⟩⟩,
        ⟨⟨false,29⟩,⟨false,223⟩⟩, ⟨⟨true,102⟩,⟨false,90⟩⟩], [
        ⟨⟨false,2318468185094⟩,⟨false,2319015079343⟩⟩,
        ⟨⟨true,73797232530⟩,⟨true,73678263810⟩⟩, ⟨⟨false,10975507830⟩,⟨false,10991707454⟩⟩,
        ⟨⟨true,595008454⟩,⟨true,592879050⟩⟩, ⟨⟨false,91082923⟩,⟨false,91368745⟩⟩,
        ⟨⟨true,5735708⟩,⟨true,5697528⟩⟩, ⟨⟨false,892041⟩,⟨false,897202⟩⟩,
        ⟨⟨true,60411⟩,⟨true,59598⟩⟩, ⟨⟨false,9405⟩,⟨false,9655⟩⟩, ⟨⟨true,762⟩,⟨true,567⟩⟩,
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
        (hz : (⟨⟨false,790273982464⟩,⟨false,807453851648⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 0 bands d0 d1 θ :=
    enclose (p := 0) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,790273982464⟩,⟨false,807453851648⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P0Z23B0
