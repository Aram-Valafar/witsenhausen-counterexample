import Discharge.CalEarly.P1Z27D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z27B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P1Z27D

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

private def midA : Iv := ⟨⟨false,7220333207476⟩,⟨false,7223594176961⟩⟩
private def halfA : Iv := ⟨⟨false,3665497424994⟩,⟨false,3665536816958⟩⟩
private def midB : Iv := ⟨⟨false,14682308991475⟩,⟨false,14685687144076⟩⟩
private def halfB : Iv := ⟨⟨false,3796478359000⟩,⟨false,3796556150163⟩⟩
private def midDiff : Iv := ⟨⟨true,7462092967118⟩,⟨true,7461975783997⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3706422884544⟩,⟨true,3706360349120⟩⟩,
    ⟨⟨false,128641897888⟩,⟨false,128641986940⟩⟩, ⟨⟨false,434010546⟩,⟨false,434194394⟩⟩,
    ⟨⟨true,20266411⟩,⟨true,20264381⟩⟩, ⟨⟨true,482660⟩,⟨true,482483⟩⟩,
    ⟨⟨false,23872⟩,⟨false,23881⟩⟩, ⟨⟨false,528⟩,⟨false,531⟩⟩, ⟨⟨true,16⟩,⟨true,14⟩⟩,
    ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3706358870493⟩,⟨false,3706424418495⟩⟩,
    ⟨⟨false,129402872154⟩,⟨false,129403568089⟩⟩, ⟨⟨false,818262463⟩,⟨false,818421746⟩⟩,
    ⟨⟨true,15721016⟩,⟨true,15719355⟩⟩, ⟨⟨true,773355⟩,⟨true,773247⟩⟩,
    ⟨⟨false,14995⟩,⟨false,15002⟩⟩, ⟨⟨false,813⟩,⟨false,817⟩⟩, ⟨⟨true,10⟩,⟨true,8⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,934149485525⟩,⟨false,934449730945⟩⟩, [
        ⟨⟨false,930325213163⟩,⟨false,930630736866⟩⟩,
        ⟨⟨true,82848274082⟩,⟨true,82760187844⟩⟩, ⟨⟨false,7617803024⟩,⟨false,7633402849⟩⟩,
        ⟨⟨true,725070698⟩,⟨true,722739042⟩⟩, ⟨⟨false,70379663⟩,⟨false,70702648⟩⟩,
        ⟨⟨true,7048698⟩,⟨true,7005679⟩⟩, ⟨⟨false,710205⟩,⟨false,715830⟩⟩,
        ⟨⟨true,73830⟩,⟨true,73082⟩⟩, ⟨⟨false,7603⟩,⟨false,7727⟩⟩, ⟨⟨true,832⟩,⟨true,781⟩⟩,
        ⟨⟨false,63⟩,⟨false,112⟩⟩, ⟨⟨true,39⟩,⟨false,11⟩⟩], [
        ⟨⟨false,934149485525⟩,⟨false,934449730945⟩⟩,
        ⟨⟨true,83211238293⟩,⟨true,83122887945⟩⟩, ⟨⟨false,7653126170⟩,⟨false,7668799370⟩⟩,
        ⟨⟨true,728599795⟩,⟨true,726255523⟩⟩, ⟨⟨false,70736196⟩,⟨false,71061056⟩⟩,
        ⟨⟨true,7085660⟩,⟨true,7042377⟩⟩, ⟨⟨false,714033⟩,⟨false,719690⟩⟩,
        ⟨⟨true,74243⟩,⟨true,73485⟩⟩, ⟨⟨false,7644⟩,⟨false,7769⟩⟩, ⟨⟨true,837⟩,⟨true,785⟩⟩,
        ⟨⟨false,64⟩,⟨false,112⟩⟩, ⟨⟨true,39⟩,⟨false,11⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1609971408351⟩,⟨false,1610352515386⟩⟩, [
        ⟨⟨false,1605718362575⟩,⟨false,1606105160541⟩⟩,
        ⟨⟨true,104116707996⟩,⟨true,103977155601⟩⟩, ⟨⟨false,8472130365⟩,⟨false,8492432551⟩⟩,
        ⟨⟨true,763623612⟩,⟨true,760949526⟩⟩, ⟨⟨false,72190217⟩,⟨false,72537225⟩⟩,
        ⟨⟨true,7139354⟩,⟨true,7094654⟩⟩, ⟨⟨false,714674⟩,⟨false,720448⟩⟩,
        ⟨⟨true,74091⟩,⟨true,73295⟩⟩, ⟨⟨false,7596⟩,⟨false,7768⟩⟩, ⟨⟨true,864⟩,⟨true,765⟩⟩,
        ⟨⟨false,47⟩,⟨false,144⟩⟩, ⟨⟨true,71⟩,⟨false,27⟩⟩], [
        ⟨⟨false,1609971408351⟩,⟨false,1610352515386⟩⟩,
        ⟨⟨true,104498905622⟩,⟨true,104359026369⟩⟩, ⟨⟨false,8508361994⟩,⟨false,8528744289⟩⟩,
        ⟨⟨true,767197920⟩,⟨true,764510667⟩⟩, ⟨⟨false,72549002⟩,⟨false,72897926⟩⟩,
        ⟨⟨true,7176434⟩,⟨true,7131469⟩⟩, ⟨⟨false,718508⟩,⟨false,724314⟩⟩,
        ⟨⟨true,74504⟩,⟨true,73698⟩⟩, ⟨⟨false,7637⟩,⟨false,7810⟩⟩, ⟨⟨true,869⟩,⟨true,769⟩⟩,
        ⟨⟨false,48⟩,⟨false,144⟩⟩, ⟨⟨true,71⟩,⟨false,27⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2047869888607⟩,⟨false,2048311058949⟩⟩, [
        ⟨⟨false,2043401121788⟩,⟨false,2043848365652⟩⟩,
        ⟨⟨true,92530619538⟩,⟨true,92356720695⟩⟩, ⟨⟨false,8901979926⟩,⟨false,8924283205⟩⟩,
        ⟨⟨true,745378234⟩,⟨true,742563765⟩⟩, ⟨⟨false,73023046⟩,⟨false,73379737⟩⟩,
        ⟨⟨true,7099600⟩,⟨true,7054204⟩⟩, ⟨⟨false,716616⟩,⟨false,722470⟩⟩,
        ⟨⟨true,74012⟩,⟨true,73167⟩⟩, ⟨⟨false,7583⟩,⟨false,7803⟩⟩, ⟨⟨true,880⟩,⟨true,733⟩⟩,
        ⟨⟨false,31⟩,⟨false,176⟩⟩, ⟨⟨true,87⟩,⟨false,59⟩⟩], [
        ⟨⟨false,2047869888607⟩,⟨false,2048311058949⟩⟩,
        ⟨⟨true,92903634109⟩,⟨true,92729448959⟩⟩, ⟨⟨false,8938629643⟩,⟨false,8961015020⟩⟩,
        ⟨⟨true,748932559⟩,⟨true,746104758⟩⟩, ⟨⟨false,73382817⟩,⟨false,73741436⟩⟩,
        ⟨⟨true,7136629⟩,⟨true,7090971⟩⟩, ⟨⟨false,720452⟩,⟨false,726338⟩⟩,
        ⟨⟨true,74425⟩,⟨true,73570⟩⟩, ⟨⟨false,7624⟩,⟨false,7845⟩⟩, ⟨⟨true,885⟩,⟨true,737⟩⟩,
        ⟨⟨false,32⟩,⟨false,176⟩⟩, ⟨⟨true,87⟩,⟨false,59⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2301988442093⟩,⟨false,2302526247447⟩⟩, [
        ⟨⟨false,2296570069584⟩,⟨false,2297115031959⟩⟩,
        ⟨⟨true,71061878091⟩,⟨true,70862529546⟩⟩, ⟨⟨false,10794317369⟩,⟨false,10820021562⟩⟩,
        ⟨⟨true,572495334⟩,⟨true,569252039⟩⟩, ⟨⟨false,89328628⟩,⟨false,89744467⟩⟩,
        ⟨⟨true,5518541⟩,⟨true,5465229⟩⟩, ⟨⟨false,873553⟩,⟨false,880461⟩⟩,
        ⟨⟨true,58138⟩,⟨true,57132⟩⟩, ⟨⟨false,9198⟩,⟨false,9474⟩⟩, ⟨⟨true,734⟩,⟨true,538⟩⟩,
        ⟨⟨false,28⟩,⟨false,221⟩⟩, ⟨⟨true,103⟩,⟨false,91⟩⟩], [
        ⟨⟨false,2301988442093⟩,⟨false,2302526247447⟩⟩,
        ⟨⟨true,71348123316⟩,⟨true,71148533027⟩⟩, ⟨⟨false,10839156123⟩,⟨false,10864938913⟩⟩,
        ⟨⟨true,575255747⟩,⟨true,571997932⟩⟩, ⟨⟨false,89767195⟩,⟨false,90185243⟩⟩,
        ⟨⟨true,5547590⟩,⟨true,5493975⟩⟩, ⟨⟨false,878207⟩,⟨false,885160⟩⟩,
        ⟨⟨true,58466⟩,⟨true,57448⟩⟩, ⟨⟨false,9248⟩,⟨false,9526⟩⟩, ⟨⟨true,738⟩,⟨true,542⟩⟩,
        ⟨⟨false,29⟩,⟨false,221⟩⟩, ⟨⟨true,103⟩,⟨false,91⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
    ⟨true, ⟨⟨false,1951416071850⟩,⟨false,1952401071290⟩⟩, [
        ⟨⟨false,1942980142228⟩,⟨false,1943964925193⟩⟩,
        ⟨⟨true,178176690691⟩,⟨true,177912676291⟩⟩,
        ⟨⟨false,16808960854⟩,⟨false,16853782245⟩⟩, ⟨⟨true,1638380229⟩,⟨true,1631789708⟩⟩,
        ⟨⟨false,162096235⟩,⟨false,163003526⟩⟩, ⟨⟨true,16534480⟩,⟨true,16413872⟩⟩,
        ⟨⟨false,1688649⟩,⟨false,1704379⟩⟩, ⟨⟨true,178057⟩,⟨true,176006⟩⟩,
        ⟨⟨false,18530⟩,⟨false,18823⟩⟩, ⟨⟨true,2028⟩,⟨true,1949⟩⟩,
        ⟨⟨false,189⟩,⟨false,240⟩⟩, ⟨⟨true,51⟩,⟨true,2⟩⟩], [
        ⟨⟨false,1951416071850⟩,⟨false,1952401071290⟩⟩,
        ⟨⟨true,178996866571⟩,⟨true,178731710264⟩⟩,
        ⟨⟨false,16890329243⟩,⟨false,16935388485⟩⟩, ⟨⟨true,1646658510⟩,⟨true,1640029924⟩⟩,
        ⟨⟨false,162944080⟩,⟨false,163856876⟩⟩, ⟨⟨true,16623624⟩,⟨true,16502257⟩⟩,
        ⟨⟨false,1697961⟩,⟨false,1713797⟩⟩, ⟨⟨true,179062⟩,⟨true,176995⟩⟩,
        ⟨⟨false,18635⟩,⟨false,18931⟩⟩, ⟨⟨true,2039⟩,⟨true,1963⟩⟩,
        ⟨⟨false,191⟩,⟨false,242⟩⟩, ⟨⟨true,51⟩,⟨true,2⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,2832521939686⟩,⟨false,2833805669419⟩⟩, [
        ⟨⟨false,2823452727859⟩,⟨false,2824736005616⟩⟩,
        ⟨⟨true,208284146397⟩,⟨true,207926833729⟩⟩,
        ⟨⟨false,18070958684⟩,⟨false,18123966597⟩⟩, ⟨⟨true,1697085488⟩,⟨true,1689892482⟩⟩,
        ⟨⟨false,164910424⟩,⟨false,165860291⟩⟩, ⟨⟨true,16678255⟩,⟨true,16554673⟩⟩,
        ⟨⟨false,1695839⟩,⟨false,1711806⟩⟩, ⟨⟨true,178471⟩,⟨true,176362⟩⟩,
        ⟨⟨false,18531⟩,⟨false,18872⟩⟩, ⟨⟨true,2060⟩,⟨true,1933⟩⟩,
        ⟨⟨false,173⟩,⟨false,272⟩⟩, ⟨⟨true,83⟩,⟨false,14⟩⟩], [
        ⟨⟨false,2832521939686⟩,⟨false,2833805669419⟩⟩,
        ⟨⟨true,209133604389⟩,⟨true,208775025073⟩⟩,
        ⟨⟨false,18153739527⟩,⟨false,18206997675⟩⟩, ⟨⟨true,1705435452⟩,⟨true,1698203394⟩⟩,
        ⟨⟨false,165761894⟩,⟨false,166717332⟩⟩, ⟨⟨true,16767591⟩,⟨true,16643247⟩⟩,
        ⟨⟨false,1705162⟩,⟨false,1721235⟩⟩, ⟨⟨true,179476⟩,⟨true,177352⟩⟩,
        ⟨⟨false,18636⟩,⟨false,18980⟩⟩, ⟨⟨true,2071⟩,⟨true,1947⟩⟩,
        ⟨⟨false,175⟩,⟨false,274⟩⟩, ⟨⟨true,83⟩,⟨false,14⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,3186009948233⟩,⟨false,3187427274644⟩⟩, [
        ⟨⟨false,3176788993578⟩,⟨false,3178206285325⟩⟩,
        ⟨⟨true,199784312741⟩,⟨true,199393107299⟩⟩,
        ⟨⟨false,18373106746⟩,⟨false,18427672189⟩⟩, ⟨⟨true,1684566824⟩,⟨true,1677277982⟩⟩,
        ⟨⟨false,165473419⟩,⟨false,166429787⟩⟩, ⟨⟨true,16651634⟩,⟨true,16527584⟩⟩,
        ⟨⟨false,1697125⟩,⟨false,1713160⟩⟩, ⟨⟨true,178425⟩,⟨true,176268⟩⟩,
        ⟨⟨false,18516⟩,⟨false,18905⟩⟩, ⟨⟨true,2076⟩,⟨true,1901⟩⟩,
        ⟨⟨false,157⟩,⟨false,304⟩⟩, ⟨⟨true,99⟩,⟨false,46⟩⟩], [
        ⟨⟨false,3186009948233⟩,⟨false,3187427274644⟩⟩,
        ⟨⟨true,200627471511⟩,⟨true,200235024600⟩⟩,
        ⟨⟨false,18456171194⟩,⟨false,18510986234⟩⟩, ⟨⟨true,1692903400⟩,⟨true,1685575409⟩⟩,
        ⟨⟨false,166325545⟩,⟨false,167287489⟩⟩, ⟨⟨true,16740937⟩,⟨true,16616124⟩⟩,
        ⟨⟨false,1706450⟩,⟨false,1722591⟩⟩, ⟨⟨true,179430⟩,⟨true,177257⟩⟩,
        ⟨⟨false,18621⟩,⟨false,19013⟩⟩, ⟨⟨true,2087⟩,⟨true,1915⟩⟩,
        ⟨⟨false,159⟩,⟨false,306⟩⟩, ⟨⟨true,99⟩,⟨false,46⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,3312009350491⟩,⟨false,3313514233089⟩⟩, [
        ⟨⟨false,3302336424477⟩,⟨false,3303841908639⟩⟩,
        ⟨⟨true,189360083200⟩,⟨true,188955600047⟩⟩,
        ⟨⟨false,19273554701⟩,⟨false,19330070086⟩⟩, ⟨⟨true,1603756861⟩,⟨true,1596241964⟩⟩,
        ⟨⟨false,172983127⟩,⟨false,173966593⟩⟩, ⟨⟨true,15931968⟩,⟨true,15804382⟩⟩,
        ⟨⟨false,1767934⟩,⟨false,1784455⟩⟩, ⟨⟨true,171312⟩,⟨true,169065⟩⟩,
        ⟨⟨false,19224⟩,⟨false,19666⟩⟩, ⟨⟨true,2023⟩,⟨true,1799⟩⟩,
        ⟨⟨false,145⟩,⟨false,340⟩⟩, ⟨⟨true,115⟩,⟨false,78⟩⟩], [
        ⟨⟨false,3312009350491⟩,⟨false,3313514233089⟩⟩,
        ⟨⟨true,190162684453⟩,⟨true,189756971274⟩⟩,
        ⟨⟨false,19360389585⟩,⟨false,19417154736⟩⟩, ⟨⟨true,1611731899⟩,⟨true,1604177703⟩⟩,
        ⟨⟨false,173870836⟩,⟨false,174859950⟩⟩, ⟨⟨true,16017689⟩,⟨true,15889326⟩⟩,
        ⟨⟨false,1777627⟩,⟨false,1794257⟩⟩, ⟨⟨true,172284⟩,⟨true,170015⟩⟩,
        ⟨⟨false,19333⟩,⟨false,19778⟩⟩, ⟨⟨true,2033⟩,⟨true,1813⟩⟩,
        ⟨⟨false,147⟩,⟨false,342⟩⟩, ⟨⟨true,115⟩,⟨false,78⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
        (hz : (⟨⟨true,360777252864⟩,⟨true,343597383680⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 1 bands d0 d1 θ :=
    enclose (p := 1) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,360777252864⟩,⟨true,343597383680⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z27B1
