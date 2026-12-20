import Discharge.CalEarly.P0Z0D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P0Z0B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P0Z0D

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

private def midA : Iv := ⟨⟨true,202937204736⟩,⟨true,199715979264⟩⟩
private def halfA : Iv := ⟨⟨false,3622511089440⟩,⟨false,3622512162766⟩⟩
private def midB : Iv := ⟨⟨false,7083461935887⟩,⟨false,7086724359909⟩⟩
private def halfB : Iv := ⟨⟨false,3663888051182⟩,⟨false,3663928176410⟩⟩
private def midDiff : Iv := ⟨⟨true,7286440339173⟩,⟨true,7286399140623⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3609575853650⟩,⟨true,3609555016015⟩⟩,
    ⟨⟨false,128620061897⟩,⟨false,128620063324⟩⟩, ⟨⟨true,12615245⟩,⟨true,12414982⟩⟩,
    ⟨⟨true,22854925⟩,⟨true,22854846⟩⟩, ⟨⟨false,15001⟩,⟨false,15246⟩⟩,
    ⟨⟨false,30103⟩,⟨false,30106⟩⟩, ⟨⟨true,19⟩,⟨true,17⟩⟩, ⟨⟨true,22⟩,⟨true,21⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3609552612867⟩,⟨false,3609578275946⟩⟩,
    ⟨⟨false,128638527876⟩,⟨false,128638623070⟩⟩, ⟨⟨false,426278231⟩,⟨false,426462599⟩⟩,
    ⟨⟨true,20350454⟩,⟨true,20348406⟩⟩, ⟨⟨true,475402⟩,⟨true,475223⟩⟩,
    ⟨⟨false,24059⟩,⟨false,24069⟩⟩, ⟨⟨false,520⟩,⟨false,524⟩⟩, ⟨⟨true,16⟩,⟨true,14⟩⟩,
    ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,476215883984⟩,⟨false,476364784438⟩⟩, [
        ⟨⟨false,474353882001⟩,⟨false,474503208230⟩⟩,
        ⟨⟨true,41232965066⟩,⟨true,41207210267⟩⟩, ⟨⟨false,3713688430⟩,⟨false,3716832915⟩⟩,
        ⟨⟨true,346464517⟩,⟨true,345942879⟩⟩, ⟨⟨false,33176819⟩,⟨false,33255805⟩⟩,
        ⟨⟨true,3273023⟩,⟨true,3261732⟩⟩, ⟨⟨false,327407⟩,⟨false,328986⟩⟩,
        ⟨⟨true,33663⟩,⟨true,33427⟩⟩, ⟨⟨false,3446⟩,⟨false,3508⟩⟩, ⟨⟨true,389⟩,⟨true,339⟩⟩,
        ⟨⟨false,17⟩,⟨false,66⟩⟩, ⟨⟨true,33⟩,⟨false,15⟩⟩], [
        ⟨⟨false,476215883984⟩,⟨false,476364784438⟩⟩,
        ⟨⟨true,41406436667⟩,⟨true,41380760576⟩⟩, ⟨⟨false,3730327465⟩,⟨false,3733492381⟩⟩,
        ⟨⟨true,348104353⟩,⟨true,347578825⟩⟩, ⟨⟨false,33341070⟩,⟨false,33420626⟩⟩,
        ⟨⟨true,3289878⟩,⟨true,3278510⟩⟩, ⟨⟨false,329147⟩,⟨false,330736⟩⟩,
        ⟨⟨true,33848⟩,⟨true,33608⟩⟩, ⟨⟨false,3465⟩,⟨false,3526⟩⟩, ⟨⟨true,392⟩,⟨true,343⟩⟩,
        ⟨⟨false,17⟩,⟨false,66⟩⟩, ⟨⟨true,33⟩,⟨false,15⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1012944870938⟩,⟨false,1013163175410⟩⟩, [
        ⟨⟨false,1010781900142⟩,⟨false,1011001428451⟩⟩,
        ⟨⟨true,56759172209⟩,⟨true,56719152147⟩⟩, ⟨⟨false,4313638641⟩,⟨false,4318550432⟩⟩,
        ⟨⟨true,372764965⟩,⟨true,372100716⟩⟩, ⟨⟨false,34393978⟩,⟨false,34483665⟩⟩,
        ⟨⟨true,3332807⟩,⟨true,3320715⟩⟩, ⟨⟨false,330329⟩,⟨false,332001⟩⟩,
        ⟨⟨true,33842⟩,⟨true,33558⟩⟩, ⟨⟨false,3436⟩,⟨false,3546⟩⟩, ⟨⟨true,421⟩,⟨true,323⟩⟩,
        ⟨⟨false,1⟩,⟨false,98⟩⟩, ⟨⟨true,65⟩,⟨false,31⟩⟩], [
        ⟨⟨false,1012944870938⟩,⟨false,1013163175410⟩⟩,
        ⟨⟨true,56945738022⟩,⟨true,56905852232⟩⟩, ⟨⟨false,4330887541⟩,⟨false,4335823285⟩⟩,
        ⟨⟨true,374434646⟩,⟨true,373766236⟩⟩, ⟨⟨false,34559704⟩,⟨false,34649982⟩⟩,
        ⟨⟨true,3349738⟩,⟨true,3337565⟩⟩, ⟨⟨false,332076⟩,⟨false,333754⟩⟩,
        ⟨⟨true,34027⟩,⟨true,33739⟩⟩, ⟨⟨false,3455⟩,⟨false,3564⟩⟩, ⟨⟨true,424⟩,⟨true,327⟩⟩,
        ⟨⟨false,1⟩,⟨false,98⟩⟩, ⟨⟨true,65⟩,⟨false,31⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,1556129772369⟩,⟨false,1556418939430⟩⟩, [
        ⟨⟨false,1553660386378⟩,⟨false,1553951598036⟩⟩,
        ⟨⟨true,40997029863⟩,⟨true,40943015942⟩⟩, ⟨⟨false,4924428536⟩,⟨false,4931156238⟩⟩,
        ⟨⟨true,346105162⟩,⟨true,345294629⟩⟩, ⟨⟨false,35635346⟩,⟨false,35736004⟩⟩,
        ⟨⟨true,3272627⟩,⟨true,3259711⟩⟩, ⟨⟨false,333314⟩,⟨false,335078⟩⟩,
        ⟨⟨true,33709⟩,⟨true,33375⟩⟩, ⟨⟨false,3426⟩,⟨false,3584⟩⟩, ⟨⟨true,437⟩,⟨true,291⟩⟩,
        ⟨⟨true,15⟩,⟨false,130⟩⟩, ⟨⟨true,81⟩,⟨false,63⟩⟩], [
        ⟨⟨false,1556129772369⟩,⟨false,1556418939430⟩⟩,
        ⟨⟨true,41170193260⟩,⟨true,41116370353⟩⟩, ⟨⟨false,4942299422⟩,⟨false,4949054715⟩⟩,
        ⟨⟨true,347744666⟩,⟨true,346929696⟩⟩, ⟨⟨false,35802580⟩,⟨false,35903844⟩⟩,
        ⟨⟨true,3289482⟩,⟨true,3276483⟩⟩, ⟨⟨false,335064⟩,⟨false,336835⟩⟩,
        ⟨⟨true,33894⟩,⟨true,33556⟩⟩, ⟨⟨false,3445⟩,⟨false,3602⟩⟩, ⟨⟨true,440⟩,⟨true,295⟩⟩,
        ⟨⟨true,15⟩,⟨false,130⟩⟩, ⟨⟨true,81⟩,⟨false,63⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2049737537864⟩,⟨false,2050182438310⟩⟩, [
        ⟨⟨false,2045334154633⟩,⟨false,2045781571225⟩⟩,
        ⟨⟨false,1761314621⟩,⟨false,1841718352⟩⟩, ⟨⟨false,8781638101⟩,⟨false,8791688133⟩⟩,
        ⟨⟨false,13507024⟩,⟨false,14867668⟩⟩, ⟨⟨false,70146541⟩,⟨false,70330285⟩⟩,
        ⟨⟨false,122084⟩,⟨false,146852⟩⟩, ⟨⟨false,674204⟩,⟨false,677619⟩⟩,
        ⟨⟨false,1103⟩,⟨false,1686⟩⟩, ⟨⟨false,7015⟩,⟨false,7242⟩⟩, ⟨⟨true,80⟩,⟨false,114⟩⟩,
        ⟨⟨false,5⟩,⟨false,198⟩⟩, ⟨⟨true,96⟩,⟨false,96⟩⟩], [
        ⟨⟨false,2049737537864⟩,⟨false,2050182438310⟩⟩,
        ⟨⟨false,1768563583⟩,⟨false,1848690402⟩⟩, ⟨⟨false,8816815545⟩,⟨false,8826918364⟩⟩,
        ⟨⟨false,13570161⟩,⟨false,14939345⟩⟩, ⟨⟨false,70484783⟩,⟨false,70669742⟩⟩,
        ⟨⟨false,122699⟩,⟨false,147640⟩⟩, ⟨⟨false,677765⟩,⟨false,681201⟩⟩,
        ⟨⟨false,1109⟩,⟨false,1695⟩⟩, ⟨⟨false,7056⟩,⟨false,7279⟩⟩, ⟨⟨true,82⟩,⟨false,111⟩⟩,
        ⟨⟨false,5⟩,⟨false,198⟩⟩, ⟨⟨true,96⟩,⟨false,96⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
    ⟨true, ⟨⟨false,922265157987⟩,⟨false,922562733168⟩⟩, [
        ⟨⟨false,918497277894⟩,⟨false,918797292051⟩⟩,
        ⟨⟨true,81706939583⟩,⟨true,81651458052⟩⟩, ⟨⟨false,7511023310⟩,⟨false,7520846576⟩⟩,
        ⟨⟨true,713740625⟩,⟨true,712209051⟩⟩, ⟨⟨false,69319950⟩,⟨false,69541178⟩⟩,
        ⟨⟨true,6927739⟩,⟨true,6897181⟩⟩, ⟨⟨false,698937⟩,⟨false,703064⟩⟩,
        ⟨⟨true,72467⟩,⟨true,71899⟩⟩, ⟨⟨false,7476⟩,⟨false,7580⟩⟩, ⟨⟨true,818⟩,⟨true,768⟩⟩,
        ⟨⟨false,62⟩,⟨false,111⟩⟩, ⟨⟨true,37⟩,⟨false,11⟩⟩], [
        ⟨⟨false,922265157987⟩,⟨false,922562733168⟩⟩,
        ⟨⟨true,82064483799⟩,⟨true,82008619696⟩⟩, ⟨⟨false,7545790468⟩,⟨false,7555685536⟩⟩,
        ⟨⟨true,717211492⟩,⟨true,715668721⟩⟩, ⟨⟨false,69670587⟩,⟨false,69893428⟩⟩,
        ⟨⟨true,6964043⟩,⟨true,6933261⟩⟩, ⟨⟨false,702695⟩,⟨false,706855⟩⟩,
        ⟨⟨true,72865⟩,⟨true,72297⟩⟩, ⟨⟨false,7517⟩,⟨false,7622⟩⟩, ⟨⟨true,823⟩,⟨true,771⟩⟩,
        ⟨⟨false,62⟩,⟨false,111⟩⟩, ⟨⟨true,37⟩,⟨false,11⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,1595059132415⟩,⟨false,1595435994453⟩⟩, [
        ⟨⟨false,1590866412778⟩,⟨false,1591245609507⟩⟩,
        ⟨⟨true,102811652091⟩,⟨true,102727781223⟩⟩, ⟨⟨false,8358735729⟩,⟨false,8371799116⟩⟩,
        ⟨⟨true,751876396⟩,⟨true,750091702⟩⟩, ⟨⟨false,71113701⟩,⟨false,71353555⟩⟩,
        ⟨⟨true,7017189⟩,⟨true,6985272⟩⟩, ⟨⟨false,703355⟩,⟨false,707616⟩⟩,
        ⟨⟨true,72726⟩,⟨true,72108⟩⟩, ⟨⟨false,7469⟩,⟨false,7621⟩⟩, ⟨⟨true,850⟩,⟨true,752⟩⟩,
        ⟨⟨false,46⟩,⟨false,143⟩⟩, ⟨⟨true,69⟩,⟨false,27⟩⟩], [
        ⟨⟨false,1595059132415⟩,⟨false,1595435994453⟩⟩,
        ⟨⟨true,103188249902⟩,⟨true,103103920672⟩⟩, ⟨⟨false,8394401677⟩,⟨false,8407543472⟩⟩,
        ⟨⟨true,755391932⟩,⟨true,753595531⟩⟩, ⟨⟨false,71466566⟩,⟨false,71708067⟩⟩,
        ⟨⟨true,7053608⟩,⟨true,7021467⟩⟩, ⟨⟨false,707120⟩,⟨false,711413⟩⟩,
        ⟨⟨true,73124⟩,⟨true,72508⟩⟩, ⟨⟨false,7510⟩,⟨false,7663⟩⟩, ⟨⟨true,855⟩,⟨true,755⟩⟩,
        ⟨⟨false,46⟩,⟨false,143⟩⟩, ⟨⟨true,69⟩,⟨false,27⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,2034676546189⟩,⟨false,2035112580656⟩⟩, [
        ⟨⟨false,2030266457208⟩,⟨false,2030704817386⟩⟩,
        ⟨⟨true,91135692765⟩,⟨true,91032204038⟩⟩, ⟨⟨false,8792655419⟩,⟨false,8806951387⟩⟩,
        ⟨⟨true,733432009⟩,⟨true,731549421⟩⟩, ⟨⟨false,71956689⟩,⟨false,72203840⟩⟩,
        ⟨⟨true,6976897⟩,⟨true,6944427⟩⟩, ⟨⟨false,705325⟩,⟨false,709659⟩⟩,
        ⟨⟨true,72646⟩,⟨true,71980⟩⟩, ⟨⟨false,7456⟩,⟨false,7656⟩⟩, ⟨⟨true,866⟩,⟨true,720⟩⟩,
        ⟨⟨false,30⟩,⟨false,175⟩⟩, ⟨⟨true,85⟩,⟨false,59⟩⟩], [
        ⟨⟨false,2034676546189⟩,⟨false,2035112580656⟩⟩,
        ⟨⟨true,91503022001⟩,⟨true,91399108591⟩⟩, ⟨⟨false,8828743925⟩,⟨false,8843120318⟩⟩,
        ⟨⟨true,736927329⟩,⟨true,735032872⟩⟩, ⟨⟨false,72310554⟩,⟨false,72559358⟩⟩,
        ⟨⟨true,7013267⟩,⟨true,6980573⟩⟩, ⟨⟨false,709093⟩,⟨false,713458⟩⟩,
        ⟨⟨true,73044⟩,⟨true,72380⟩⟩, ⟨⟨false,7497⟩,⟨false,7698⟩⟩, ⟨⟨true,871⟩,⟨true,723⟩⟩,
        ⟨⟨false,30⟩,⟨false,175⟩⟩, ⟨⟨true,85⟩,⟨false,59⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,2291971463220⟩,⟨false,2292504517691⟩⟩, [
        ⟨⟨false,2286598599008⟩,⟨false,2287134342416⟩⟩,
        ⟨⟨true,69374837710⟩,⟨true,69254253335⟩⟩, ⟨⟨false,10712701914⟩,⟨false,10728970323⟩⟩,
        ⟨⟨true,557854527⟩,⟨true,555730460⟩⟩, ⟨⟨false,88530386⟩,⟨false,88814053⟩⟩,
        ⟨⟨true,5368609⟩,⟨true,5330874⟩⟩, ⟨⟨false,865072⟩,⟨false,870161⟩⟩,
        ⟨⟨true,56479⟩,⟨true,55683⟩⟩, ⟨⟨false,9103⟩,⟨false,9355⟩⟩, ⟨⟨true,717⟩,⟨true,521⟩⟩,
        ⟨⟨false,27⟩,⟨false,221⟩⟩, ⟨⟨true,101⟩,⟨false,91⟩⟩], [
        ⟨⟨false,2291971463220⟩,⟨false,2292504517691⟩⟩,
        ⟨⟨true,69654109406⟩,⟨true,69533113823⟩⟩, ⟨⟨false,10757108258⟩,⟨false,10773453470⟩⟩,
        ⟨⟨true,560542883⟩,⟨true,558405890⟩⟩, ⟨⟨false,88964411⟩,⟨false,89249957⟩⟩,
        ⟨⟨true,5396854⟩,⟨true,5358867⟩⟩, ⟨⟨false,869679⟩,⟨false,874801⟩⟩,
        ⟨⟨true,56788⟩,⟨true,55997⟩⟩, ⟨⟨false,9153⟩,⟨false,9406⟩⟩, ⟨⟨true,720⟩,⟨true,523⟩⟩,
        ⟨⟨false,28⟩,⟨false,221⟩⟩, ⟨⟨true,101⟩,⟨false,91⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
        (hz : (⟨⟨true,1082331758592⟩,⟨true,1065151889408⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 0 bands d0 d1 θ :=
    enclose (p := 0) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,1082331758592⟩,⟨true,1065151889408⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P0Z0B1
