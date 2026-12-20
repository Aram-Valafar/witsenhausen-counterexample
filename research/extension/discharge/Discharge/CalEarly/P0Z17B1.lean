import Discharge.CalEarly.P0Z17D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P0Z17B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P0Z17D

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

private def midA : Iv := ⟨⟨false,83751862272⟩,⟨false,90194313216⟩⟩
private def halfA : Iv := ⟨⟨false,3622483887283⟩,⟨false,3622484814634⟩⟩
private def midB : Iv := ⟨⟨false,7373570187681⟩,⟨false,7380092576804⟩⟩
private def halfB : Iv := ⟨⟨false,3667334438125⟩,⟨false,3667413448955⟩⟩
private def midDiff : Iv := ⟨⟨true,7289898263588⟩,⟨true,7289818325409⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3611530310683⟩,⟨true,3611485218996⟩⟩,
    ⟨⟨false,128620098089⟩,⟨false,128620099322⟩⟩, ⟨⟨false,5206404⟩,⟨false,5606905⟩⟩,
    ⟨⟨true,22856815⟩,⟨true,22856747⟩⟩, ⟨⟨true,6778⟩,⟨true,6291⟩⟩,
    ⟨⟨false,30108⟩,⟨false,30111⟩⟩, ⟨⟨false,7⟩,⟨false,9⟩⟩, ⟨⟨true,22⟩,⟨true,21⟩⟩,
    ⟨⟨true,1⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3611485219536⟩,⟨false,3611530387223⟩⟩,
    ⟨⟨false,128645959452⟩,⟨false,128646139416⟩⟩, ⟨⟨false,442637088⟩,⟨false,443004936⟩⟩,
    ⟨⟨true,20171554⟩,⟨true,20167493⟩⟩, ⟨⟨true,490852⟩,⟨true,490502⟩⟩,
    ⟨⟨false,23653⟩,⟨false,23667⟩⟩, ⟨⟨false,536⟩,⟨false,539⟩⟩, ⟨⟨true,15⟩,⟨true,13⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,488533246754⟩,⟨false,488827304984⟩⟩, [
        ⟨⟨false,486618762600⟩,⟨false,486913627064⟩⟩,
        ⟨⟨true,42361700343⟩,⟨true,42312025920⟩⟩, ⟨⟨false,3816434050⟩,⟨false,3822762584⟩⟩,
        ⟨⟨true,356682595⟩,⟨true,355773032⟩⟩, ⟨⟨false,34140427⟩,⟨false,34265155⟩⟩,
        ⟨⟨true,3374756⟩,⟨true,3358140⟩⟩, ⟨⟨false,337219⟩,⟨false,339418⟩⟩,
        ⟨⟨true,34752⟩,⟨true,34437⟩⟩, ⟨⟨false,3553⟩,⟨false,3625⟩⟩, ⟨⟨true,401⟩,⟨true,351⟩⟩,
        ⟨⟨false,19⟩,⟨false,68⟩⟩, ⟨⟨true,33⟩,⟨false,15⟩⟩], [
        ⟨⟨false,488533246754⟩,⟨false,488827304984⟩⟩,
        ⟨⟨true,42540200956⟩,⟨true,42490596006⟩⟩, ⟨⟨false,3833562623⟩,⟨false,3839921510⟩⟩,
        ⟨⟨true,358372646⟩,⟨true,357458094⟩⟩, ⟨⟨false,34309674⟩,⟨false,34435125⟩⟩,
        ⟨⟨true,3392151⟩,⟨true,3375431⟩⟩, ⟨⟨false,339013⟩,⟨false,341221⟩⟩,
        ⟨⟨true,34941⟩,⟨true,34625⟩⟩, ⟨⟨false,3572⟩,⟨false,3644⟩⟩, ⟨⟨true,405⟩,⟨true,353⟩⟩,
        ⟨⟨false,19⟩,⟨false,68⟩⟩, ⟨⟨true,33⟩,⟨false,15⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1029848375251⟩,⟨false,1030264729511⟩⟩, [
        ⟨⟨false,1027628494103⟩,⟨false,1028046773824⟩⟩,
        ⟨⟨true,58086722484⟩,⟨true,58008943761⟩⟩, ⟨⟨false,4424504037⟩,⟨false,4433420985⟩⟩,
        ⟨⟨true,383411459⟩,⟨true,382311798⟩⟩, ⟨⟨false,35376201⟩,⟨false,35514403⟩⟩,
        ⟨⟨true,3435640⟩,⟨true,3418052⟩⟩, ⟨⟨false,340190⟩,⟨false,342490⟩⟩,
        ⟨⟨true,34934⟩,⟨true,34569⟩⟩, ⟨⟨false,3543⟩,⟨false,3663⟩⟩, ⟨⟨true,433⟩,⟨true,335⟩⟩,
        ⟨⟨false,3⟩,⟨false,100⟩⟩, ⟨⟨true,65⟩,⟨false,31⟩⟩], [
        ⟨⟨false,1029848375251⟩,⟨false,1030264729511⟩⟩,
        ⟨⟨true,58278516852⟩,⟨true,58200868978⟩⟩, ⟨⟨false,4442252388⟩,⟨false,4451203393⟩⟩,
        ⟨⟨true,385131876⟩,⟨true,384026931⟩⟩, ⟨⟨false,35546948⟩,⟨false,35685895⟩⟩,
        ⟨⟨true,3453112⟩,⟨true,3435419⟩⟩, ⟨⟨false,341988⟩,⟨false,344296⟩⟩,
        ⟨⟨true,35124⟩,⟨true,34757⟩⟩, ⟨⟨false,3562⟩,⟨false,3682⟩⟩, ⟨⟨true,437⟩,⟨true,337⟩⟩,
        ⟨⟨false,3⟩,⟨false,100⟩⟩, ⟨⟨true,65⟩,⟨false,31⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,1568374773627⟩,⟨false,1568912438099⟩⟩, [
        ⟨⟨false,1565852619252⟩,⟨false,1566393315767⟩⟩,
        ⟨⟨true,42524369673⟩,⟨true,42418445397⟩⟩, ⟨⟨false,5026357512⟩,⟨false,5037833978⟩⟩,
        ⟨⟨true,357178585⟩,⟨true,355891135⟩⟩, ⟨⟨false,36596336⟩,⟨false,36747842⟩⟩,
        ⟨⟨true,3376544⟩,⟨true,3358001⟩⟩, ⟨⟨false,343119⟩,⟨false,345519⟩⟩,
        ⟨⟨true,34803⟩,⟨true,34390⟩⟩, ⟨⟨false,3533⟩,⟨false,3701⟩⟩, ⟨⟨true,449⟩,⟨true,303⟩⟩,
        ⟨⟨true,13⟩,⟨false,132⟩⟩, ⟨⟨true,81⟩,⟨false,63⟩⟩], [
        ⟨⟨false,1568374773627⟩,⟨false,1568912438099⟩⟩,
        ⟨⟨true,42702962893⟩,⟨true,42597230129⟩⟩, ⟨⟨false,5044717805⟩,⟨false,5056231975⟩⟩,
        ⟨⟨true,358869340⟩,⟨true,357576318⟩⟩, ⟨⟨false,36768563⟩,⟨false,36920831⟩⟩,
        ⟨⟨true,3393942⟩,⟨true,3375292⟩⟩, ⟨⟨false,344921⟩,⟨false,347330⟩⟩,
        ⟨⟨true,34993⟩,⟨true,34577⟩⟩, ⟨⟨false,3552⟩,⟨false,3720⟩⟩, ⟨⟨true,453⟩,⟨true,305⟩⟩,
        ⟨⟨true,13⟩,⟨false,132⟩⟩, ⟨⟨true,81⟩,⟨false,63⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2049396251951⟩,⟨false,2050222785685⟩⟩, [
        ⟨⟨false,2044992781417⟩,⟨false,2045823129137⟩⟩, ⟨⟨true,905777426⟩,⟨true,750840557⟩⟩,
        ⟨⟨false,8776707022⟩,⟨false,8794381533⟩⟩, ⟨⟨true,7863998⟩,⟨true,5686252⟩⟩,
        ⟨⟨false,70091503⟩,⟨false,70365069⟩⟩, ⟨⟨true,84104⟩,⟨true,49306⟩⟩,
        ⟨⟨false,673541⟩,⟨false,678087⟩⟩, ⟨⟨true,1077⟩,⟨true,362⟩⟩,
        ⟨⟨false,7008⟩,⟨false,7248⟩⟩, ⟨⟨true,105⟩,⟨false,90⟩⟩, ⟨⟨false,5⟩,⟨false,199⟩⟩,
        ⟨⟨true,96⟩,⟨false,96⟩⟩], [
        ⟨⟨false,2049396251951⟩,⟨false,2050222785685⟩⟩, ⟨⟨true,909044237⟩,⟨true,754365577⟩⟩,
        ⟨⟨false,8811872888⟩,⟨false,8829613152⟩⟩, ⟨⟨true,7902660⟩,⟨true,5714479⟩⟩,
        ⟨⟨false,70429562⟩,⟨false,70704599⟩⟩, ⟨⟨true,84568⟩,⟨true,49562⟩⟩,
        ⟨⟨false,677097⟩,⟨false,681667⟩⟩, ⟨⟨true,1084⟩,⟨true,363⟩⟩,
        ⟨⟨false,7045⟩,⟨false,7287⟩⟩, ⟨⟨true,107⟩,⟨false,91⟩⟩, ⟨⟨false,5⟩,⟨false,200⟩⟩,
        ⟨⟨true,96⟩,⟨false,96⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,96⟩⟩,
        ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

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
    ⟨true, ⟨⟨false,947657885012⟩,⟨false,948254132793⟩⟩, [
        ⟨⟨false,943779300045⟩,⟨false,944378345115⟩⟩,
        ⟨⟨true,84062956511⟩,⟨true,83961136260⟩⟩, ⟨⟨false,7728551113⟩,⟨false,7744362441⟩⟩,
        ⟨⟨true,735497487⟩,⟨true,733237723⟩⟩, ⟨⟨false,71397978⟩,⟨false,71705570⟩⟩,
        ⟨⟨true,7147010⟩,⟨true,7106317⟩⟩, ⟨⟨false,720303⟩,⟨false,725618⟩⟩,
        ⟨⟨true,74819⟩,⟨true,74106⟩⟩, ⟨⟨false,7706⟩,⟨false,7826⟩⟩, ⟨⟨true,844⟩,⟨true,790⟩⟩,
        ⟨⟨false,64⟩,⟨false,114⟩⟩, ⟨⟨true,38⟩,⟨false,11⟩⟩], [
        ⟨⟨false,947657885012⟩,⟨false,948254132793⟩⟩,
        ⟨⟨true,84431261220⟩,⟨true,84328983564⟩⟩, ⟨⟨false,7764373826⟩,⟨false,7780272517⟩⟩,
        ⟨⟨true,739076918⟩,⟨true,736803600⟩⟩, ⟨⟨false,71759465⟩,⟨false,72068989⟩⟩,
        ⟨⟨true,7184478⟩,⟨true,7143520⟩⟩, ⟨⟨false,724179⟩,⟨false,729532⟩⟩,
        ⟨⟨true,75233⟩,⟨true,74514⟩⟩, ⟨⟨false,7749⟩,⟨false,7868⟩⟩, ⟨⟨true,853⟩,⟨true,795⟩⟩,
        ⟨⟨false,64⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,11⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,1626894792234⟩,⟨false,1627647373855⟩⟩, [
        ⟨⟨false,1622585513548⟩,⟨false,1623340673255⟩⟩,
        ⟨⟨true,105439228214⟩,⟨true,105293035083⟩⟩, ⟨⟨false,8587595008⟩,⟨false,8607616620⟩⟩,
        ⟨⟨true,774223315⟩,⟨true,771652334⟩⟩, ⟨⟨false,73217622⟩,⟨false,73547320⟩⟩,
        ⟨⟨true,7237960⟩,⟨true,7195703⟩⟩, ⟨⟨false,724790⟩,⟨false,730248⟩⟩,
        ⟨⟨true,75081⟩,⟨true,74319⟩⟩, ⟨⟨false,7699⟩,⟨false,7867⟩⟩, ⟨⟨true,876⟩,⟨true,774⟩⟩,
        ⟨⟨false,48⟩,⟨false,146⟩⟩, ⟨⟨true,70⟩,⟨false,27⟩⟩], [
        ⟨⟨false,1626894792234⟩,⟨false,1627647373855⟩⟩,
        ⟨⟨true,105826866153⟩,⟨true,105680141879⟩⟩, ⟨⟨false,8624330148⟩,⟨false,8644446103⟩⟩,
        ⟨⟨true,777848136⟩,⟨true,775263049⟩⟩, ⟨⟨false,73581369⟩,⟨false,73913035⟩⟩,
        ⟨⟨true,7275547⟩,⟨true,7233021⟩⟩, ⟨⟨false,728671⟩,⟨false,734166⟩⟩,
        ⟨⟨true,75495⟩,⟨true,74727⟩⟩, ⟨⟨false,7742⟩,⟨false,7909⟩⟩, ⟨⟨true,885⟩,⟨true,779⟩⟩,
        ⟨⟨false,48⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,27⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,2062836383313⟩,⟨false,2063690793555⟩⟩, [
        ⟨⟨false,2058312498807⟩,⟨false,2059169659447⟩⟩,
        ⟨⟨true,93903243091⟩,⟨true,93728038333⟩⟩, ⟨⟨false,9015581370⟩,⟨false,9037291884⟩⟩,
        ⟨⟨true,756050240⟩,⟨true,753357059⟩⟩, ⟨⟨false,74047622⟩,⟨false,74385938⟩⟩,
        ⟨⟨true,7198311⟩,⟨true,7155426⟩⟩, ⟨⟨false,726726⟩,⟨false,732264⟩⟩,
        ⟨⟨true,75003⟩,⟨true,74192⟩⟩, ⟨⟨false,7686⟩,⟨false,7902⟩⟩, ⟨⟨true,892⟩,⟨true,742⟩⟩,
        ⟨⟨false,32⟩,⟨false,178⟩⟩, ⟨⟨true,86⟩,⟨false,59⟩⟩], [
        ⟨⟨false,2062836383313⟩,⟨false,2063690793555⟩⟩,
        ⟨⟨true,94281741267⟩,⟨true,94106040749⟩⟩, ⟨⟨false,9052732894⟩,⟨false,9074539786⟩⟩,
        ⟨⟨true,759655151⟩,⟨true,756947697⟩⟩, ⟨⟨false,74412353⟩,⟨false,74752644⟩⟩,
        ⟨⟨true,7235849⟩,⟨true,7192694⟩⟩, ⟨⟨false,730609⟩,⟨false,736184⟩⟩,
        ⟨⟨true,75416⟩,⟨true,74600⟩⟩, ⟨⟨false,7729⟩,⟨false,7944⟩⟩, ⟨⟨true,901⟩,⟨true,747⟩⟩,
        ⟨⟨false,32⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,59⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,2313367390232⟩,⟨false,2314392404347⟩⟩, [
        ⟨⟨false,2307907367623⟩,⟨false,2308935574613⟩⟩,
        ⟨⟨true,72734359244⟩,⟨true,72531452243⟩⟩, ⟨⟨false,10881734080⟩,⟨false,10906738942⟩⟩,
        ⟨⟨true,585534303⟩,⟨true,582450397⟩⟩, ⟨⟨false,90132802⟩,⟨false,90524073⟩⟩,
        ⟨⟨true,5638286⟩,⟨true,5588328⟩⟩, ⟨⟨false,881610⟩,⟨false,888105⟩⟩,
        ⟨⟨true,59334⟩,⟨true,58373⟩⟩, ⟨⟨false,9281⟩,⟨false,9553⟩⟩, ⟨⟨true,747⟩,⟨true,549⟩⟩,
        ⟨⟨false,28⟩,⟨false,223⟩⟩, ⟨⟨true,102⟩,⟨false,91⟩⟩], [
        ⟨⟨false,2313367390232⟩,⟨false,2314392404347⟩⟩,
        ⟨⟨true,73027305788⟩,⟨true,72823903531⟩⟩, ⟨⟨false,10926961194⟩,⟨false,10952061808⟩⟩,
        ⟨⟨true,588356119⟩,⟨true,585256625⟩⟩, ⟨⟨false,90575282⟩,⟨false,90968800⟩⟩,
        ⟨⟨true,5667948⟩,⟨true,5617678⟩⟩, ⟨⟨false,886307⟩,⟨false,892840⟩⟩,
        ⟨⟨true,59661⟩,⟨true,58692⟩⟩, ⟨⟨false,9334⟩,⟨false,9602⟩⟩, ⟨⟨true,755⟩,⟨true,553⟩⟩,
        ⟨⟨false,28⟩,⟨false,224⟩⟩, ⟨⟨true,102⟩,⟨false,91⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
        (hz : (⟨⟨false,446676598784⟩,⟨false,481036337152⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 0 bands d0 d1 θ :=
    enclose (p := 0) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,446676598784⟩,⟨false,481036337152⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P0Z17B1
