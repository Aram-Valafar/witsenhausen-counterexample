import Discharge.CalEarly.P1Z49D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z49B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P1Z49D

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

private def midA : Iv := ⟨⟨false,7360525825354⟩,⟨false,7362156340399⟩⟩
private def halfA : Iv := ⟨⟨false,3667176626305⟩,⟨false,3667196337562⟩⟩
private def midB : Iv := ⟨⟨false,14827512202116⟩,⟨false,14829201338196⟩⟩
private def halfB : Iv := ⟨⟨false,3799809750452⟩,⟨false,3799848660240⟩⟩
private def midDiff : Iv := ⟨⟨true,7467044997799⟩,⟨true,7466986376759⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3709097802511⟩,⟨true,3709065298009⟩⟩,
    ⟨⟨false,128645601721⟩,⟨false,128645646379⟩⟩, ⟨⟨false,441904445⟩,⟨false,441996383⟩⟩,
    ⟨⟨true,20179658⟩,⟨true,20178639⟩⟩, ⟨⟨true,489917⟩,⟨true,489827⟩⟩,
    ⟨⟨false,23679⟩,⟨false,23685⟩⟩, ⟨⟨false,535⟩,⟨false,538⟩⟩, ⟨⟨true,15⟩,⟨true,13⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3709065740151⟩,⟨false,3709097374193⟩⟩,
    ⟨⟨false,129432481752⟩,⟨false,129432830050⟩⟩, ⟨⟨false,825104942⟩,⟨false,825184592⟩⟩,
    ⟨⟨true,15650365⟩,⟨true,15649530⟩⟩, ⟨⟨true,777732⟩,⟨true,777676⟩⟩,
    ⟨⟨false,14877⟩,⟨false,14883⟩⟩, ⟨⟨false,820⟩,⟨false,823⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,946501402450⟩,⟨false,946658527560⟩⟩, [
        ⟨⟨false,942627850136⟩,⟨false,942788693919⟩⟩,
        ⟨⟨true,83916636209⟩,⟨true,83866360021⟩⟩, ⟨⟨false,7720500060⟩,⟨false,7730485699⟩⟩,
        ⟨⟨true,734146952⟩,⟨true,732536714⟩⟩, ⟨⟨false,71335868⟩,⟨false,71571225⟩⟩,
        ⟨⟨true,7133399⟩,⟨true,7100759⟩⟩, ⟨⟨false,719805⟩,⟨false,724218⟩⟩,
        ⟨⟨true,74674⟩,⟨true,74061⟩⟩, ⟨⟨false,7701⟩,⟨false,7810⟩⟩, ⟨⟨true,841⟩,⟨true,790⟩⟩,
        ⟨⟨false,64⟩,⟨false,114⟩⟩, ⟨⟨true,38⟩,⟨false,11⟩⟩], [
        ⟨⟨false,946501402450⟩,⟨false,946658527560⟩⟩,
        ⟨⟨true,84284355806⟩,⟨true,84233764512⟩⟩, ⟨⟨false,7756282944⟩,⟨false,7766337168⟩⟩,
        ⟨⟨true,737720414⟩,⟨true,736098953⟩⟩, ⟨⟨false,71697025⟩,⟨false,71934024⟩⟩,
        ⟨⟨true,7170800⟩,⟨true,7137931⟩⟩, ⟨⟨false,723678⟩,⟨false,728124⟩⟩,
        ⟨⟨true,75085⟩,⟨true,74469⟩⟩, ⟨⟨false,7745⟩,⟨false,7856⟩⟩, ⟨⟨true,849⟩,⟨true,795⟩⟩,
        ⟨⟨false,64⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,11⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1625446799476⟩,⟨false,1625650088202⟩⟩, [
        ⟨⟨false,1621142816308⟩,⟨false,1621349474652⟩⟩,
        ⟨⟨true,105276325097⟩,⟨true,105194163192⟩⟩, ⟨⟨false,8579500849⟩,⟨false,8592991124⟩⟩,
        ⟨⟨true,772836978⟩,⟨true,770955663⟩⟩, ⟨⟨false,73156039⟩,⟨false,73411198⟩⟩,
        ⟨⟨true,7224255⟩,⟨true,7190186⟩⟩, ⟨⟨false,724295⟩,⟨false,728843⟩⟩,
        ⟨⟨true,74935⟩,⟨true,74274⟩⟩, ⟨⟨false,7694⟩,⟨false,7851⟩⟩, ⟨⟨true,873⟩,⟨true,774⟩⟩,
        ⟨⟨false,48⟩,⟨false,146⟩⟩, ⟨⟨true,70⟩,⟨false,27⟩⟩], [
        ⟨⟨false,1625446799476⟩,⟨false,1625650088202⟩⟩,
        ⟨⟨true,105663370195⟩,⟨true,105580819195⟩⟩, ⟨⟨false,8616195970⟩,⟨false,8629761567⟩⟩,
        ⟨⟨true,776455804⟩,⟨true,774562742⟩⟩, ⟨⟨false,73519457⟩,⟨false,73776295⟩⟩,
        ⟨⟨true,7261779⟩,⟨true,7227474⟩⟩, ⟨⟨false,728174⟩,⟨false,732755⟩⟩,
        ⟨⟨true,75347⟩,⟨true,74682⟩⟩, ⟨⟨false,7738⟩,⟨false,7897⟩⟩, ⟨⟨true,881⟩,⟨true,779⟩⟩,
        ⟨⟨false,48⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,27⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2061612210480⟩,⟨false,2061856171691⟩⟩, [
        ⟨⟨false,2057093579340⟩,⟨false,2057340994098⟩⟩,
        ⟨⟨true,93731921934⟩,⟨true,93628141021⟩⟩, ⟨⟨false,9007843086⟩,⟨false,9022655574⟩⟩,
        ⟨⟨true,754647659⟩,⟨true,752663619⟩⟩, ⟨⟨false,73986815⟩,⟨false,74249527⟩⟩,
        ⟨⟨true,7184568⟩,⟨true,7149930⟩⟩, ⟨⟨false,726233⟩,⟨false,730855⟩⟩,
        ⟨⟨true,74856⟩,⟨true,74147⟩⟩, ⟨⟨false,7681⟩,⟨false,7886⟩⟩, ⟨⟨true,889⟩,⟨true,742⟩⟩,
        ⟨⟨false,32⟩,⟨false,178⟩⟩, ⟨⟨true,86⟩,⟨false,59⟩⟩], [
        ⟨⟨false,2061612210480⟩,⟨false,2061856171691⟩⟩,
        ⟨⟨true,94109824162⟩,⟨true,94005689232⟩⟩, ⟨⟨false,9044954762⟩,⟨false,9059844509⟩⟩,
        ⟨⟨true,758246568⟩,⟨true,756250621⟩⟩, ⟨⟨false,74351220⟩,⟨false,74615615⟩⟩,
        ⟨⟨true,7222044⟩,⟨true,7187170⟩⟩, ⟨⟨false,730115⟩,⟨false,734772⟩⟩,
        ⟨⟨true,75268⟩,⟨true,74555⟩⟩, ⟨⟨false,7725⟩,⟨false,7932⟩⟩, ⟨⟨true,897⟩,⟨true,747⟩⟩,
        ⟨⟨false,32⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,59⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2312552009769⟩,⟨false,2312855107159⟩⟩, [
        ⟨⟨false,2307095859503⟩,⟨false,2307403053258⟩⟩,
        ⟨⟨true,72527287667⟩,⟨true,72408518767⟩⟩, ⟨⟨false,10877247541⟩,⟨false,10893962689⟩⟩,
        ⟨⟨true,583826486⟩,⟨true,581601756⟩⟩, ⟨⟨false,90101450⟩,⟨false,90400939⟩⟩,
        ⟨⟨true,5621630⟩,⟨true,5581679⟩⟩, ⟨⟨false,881411⟩,⟨false,886796⟩⟩,
        ⟨⟨true,59156⟩,⟨true,58317⟩⟩, ⟨⟨false,9279⟩,⟨false,9538⟩⟩, ⟨⟨true,744⟩,⟨true,549⟩⟩,
        ⟨⟨false,28⟩,⟨false,223⟩⟩, ⟨⟨true,102⟩,⟨false,91⟩⟩], [
        ⟨⟨false,2312552009769⟩,⟨false,2312855107159⟩⟩,
        ⟨⟨true,72819507139⟩,⟨true,72700416185⟩⟩, ⟨⟨false,10922447579⟩,⟨false,10939235241⟩⟩,
        ⟨⟨true,586641031⟩,⟨true,584403578⟩⟩, ⟨⟨false,90543733⟩,⟨false,90845118⟩⟩,
        ⟨⟨true,5651217⟩,⟨true,5610996⟩⟩, ⟨⟨false,886106⟩,⟨false,891530⟩⟩,
        ⟨⟨true,59483⟩,⟨true,58641⟩⟩, ⟨⟨false,9332⟩,⟨false,9590⟩⟩, ⟨⟨true,751⟩,⟨true,553⟩⟩,
        ⟨⟨false,28⟩,⟨false,224⟩⟩, ⟨⟨true,102⟩,⟨false,91⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
    ⟨true, ⟨⟨false,1981403760874⟩,⟨false,1982056428093⟩⟩, [
        ⟨⟨false,1972821882959⟩,⟨false,1973470234075⟩⟩,
        ⟨⟨true,181060302610⟩,⟨true,180886133973⟩⟩,
        ⟨⟨false,17110977862⟩,⟨false,17142166113⟩⟩, ⟨⟨true,1667805559⟩,⟨true,1663003563⟩⟩,
        ⟨⟨false,165371779⟩,⟨false,166057935⟩⟩, ⟨⟨true,16856172⟩,⟨true,16762126⟩⟩,
        ⟨⟨false,1726089⟩,⟨false,1738677⟩⟩, ⟨⟨true,181752⟩,⟨true,180068⟩⟩,
        ⟨⟨false,18976⟩,⟨false,19226⟩⟩, ⟨⟨true,2069⟩,⟨true,2001⟩⟩,
        ⟨⟨false,194⟩,⟨false,244⟩⟩, ⟨⟨true,52⟩,⟨true,2⟩⟩], [
        ⟨⟨false,1981403760874⟩,⟨false,1982056428093⟩⟩,
        ⟨⟨true,181895748291⟩,⟨true,181720302432⟩⟩,
        ⟨⟨false,17193938690⟩,⟨false,17225353997⟩⟩, ⟨⟨true,1676250120⟩,⟨true,1671413459⟩⟩,
        ⟨⟨false,166237899⟩,⟨false,166928983⟩⟩, ⟨⟨true,16947215⟩,⟨true,16852504⟩⟩,
        ⟨⟨false,1735622⟩,⟨false,1748299⟩⟩, ⟨⟨true,182779⟩,⟨true,181084⟩⟩,
        ⟨⟨false,19084⟩,⟨false,19335⟩⟩, ⟨⟨true,2083⟩,⟨true,2012⟩⟩,
        ⟨⟨false,195⟩,⟨false,246⟩⟩, ⟨⟨true,52⟩,⟨true,2⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,2867482053068⟩,⟨false,2868381814751⟩⟩, [
        ⟨⟨false,2858260791581⟩,⟨false,2859155105148⟩⟩,
        ⟨⟨true,211411277383⟩,⟨true,211172695114⟩⟩,
        ⟨⟨false,18387015035⟩,⟨false,18424490523⟩⟩, ⟨⟨true,1727141228⟩,⟨true,1721853702⟩⟩,
        ⟨⟨false,168226657⟩,⟨false,168948353⟩⟩, ⟨⟨true,17001777⟩,⟨true,16905177⟩⟩,
        ⟨⟨false,1733405⟩,⟨false,1746207⟩⟩, ⟨⟨true,182169⟩,⟨true,180432⟩⟩,
        ⟨⟨false,18977⟩,⟨false,19275⟩⟩, ⟨⟨true,2101⟩,⟨true,1985⟩⟩,
        ⟨⟨false,178⟩,⟨false,276⟩⟩, ⟨⟨true,84⟩,⟨false,14⟩⟩], [
        ⟨⟨false,2867482053068⟩,⟨false,2868381814751⟩⟩,
        ⟨⟨true,212276359446⟩,⟨true,212036356164⟩⟩,
        ⟨⟨false,18471406900⟩,⟨false,18509121873⟩⟩, ⟨⟨true,1735658479⟩,⟨true,1730335331⟩⟩,
        ⟨⟨false,169096456⟩,⟨false,169823148⟩⟩, ⟨⟨true,17093015⟩,⟨true,16995748⟩⟩,
        ⟨⟨false,1742949⟩,⟨false,1755839⟩⟩, ⟨⟨true,183197⟩,⟨true,181449⟩⟩,
        ⟨⟨false,19085⟩,⟨false,19384⟩⟩, ⟨⟨true,2115⟩,⟨true,1996⟩⟩,
        ⟨⟨false,179⟩,⟨false,278⟩⟩, ⟨⟨true,84⟩,⟨false,14⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,3219505552642⟩,⟨false,3220523433973⟩⟩, [
        ⟨⟨false,3210134081135⟩,⟨false,3211146680226⟩⟩,
        ⟨⟨true,202972509260⟩,⟨true,202711589903⟩⟩,
        ⟨⟨false,18686629262⟩,⟨false,18725104715⟩⟩, ⟨⟨true,1714738126⟩,⟨true,1709384818⟩⟩,
        ⟨⟨false,168784082⟩,⟨false,169510605⟩⟩, ⟨⟨true,16975438⟩,⟨true,16878458⟩⟩,
        ⟨⟨false,1734676⟩,⟨false,1747543⟩⟩, ⟨⟨true,182123⟩,⟨true,180338⟩⟩,
        ⟨⟨false,18962⟩,⟨false,19308⟩⟩, ⟨⟨true,2117⟩,⟨true,1953⟩⟩,
        ⟨⟨false,162⟩,⟨false,308⟩⟩, ⟨⟨true,100⟩,⟨false,46⟩⟩], [
        ⟨⟨false,3219505552642⟩,⟨false,3220523433973⟩⟩,
        ⟨⟨true,203831359616⟩,⟨true,203569040041⟩⟩,
        ⟨⟨false,18771301558⟩,⟨false,18810015797⟩⟩, ⟨⟨true,1723242143⟩,⟨true,1717853136⟩⟩,
        ⟨⟨false,169654528⟩,⟨false,170386056⟩⟩, ⟨⟨true,17066643⟩,⟨true,16968997⟩⟩,
        ⟨⟨false,1744222⟩,⟨false,1757176⟩⟩, ⟨⟨true,183151⟩,⟨true,181355⟩⟩,
        ⟨⟨false,19070⟩,⟨false,19417⟩⟩, ⟨⟨true,2131⟩,⟨true,1964⟩⟩,
        ⟨⟨false,163⟩,⟨false,310⟩⟩, ⟨⟨true,100⟩,⟨false,46⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,3343744631726⟩,⟨false,3344829217111⟩⟩, [
        ⟨⟨false,3333928397384⟩,⟨false,3335008088346⟩⟩,
        ⟨⟨true,192700665821⟩,⟨true,192432312809⟩⟩,
        ⟨⟨false,19573353876⟩,⟨false,19612952571⟩⟩, ⟨⟨true,1635205146⟩,⟨true,1629726750⟩⟩,
        ⟨⟨false,176171462⟩,⟨false,176913294⟩⟩, ⟨⟨true,16267789⟩,⟨true,16168632⟩⟩,
        ⟨⟨false,1804280⟩,⟨false,1817475⟩⟩, ⟨⟨true,175137⟩,⟨true,173276⟩⟩,
        ⟨⟨false,19657⟩,⟨false,20054⟩⟩, ⟨⟨true,2065⟩,⟨true,1853⟩⟩,
        ⟨⟨false,149⟩,⟨false,344⟩⟩, ⟨⟨true,116⟩,⟨false,78⟩⟩], [
        ⟨⟨false,3343744631726⟩,⟨false,3344829217111⟩⟩,
        ⟨⟨true,193519627333⟩,⟨true,193249878807⟩⟩,
        ⟨⟨false,19661732682⟩,⟨false,19701569647⟩⟩, ⟨⟨true,1643353896⟩,⟨true,1637839841⟩⟩,
        ⟨⟨false,177076863⟩,⟨false,177823737⟩⟩, ⟨⟨true,16355480⟩,⟨true,16255641⟩⟩,
        ⟨⟨false,1814184⟩,⟨false,1827471⟩⟩, ⟨⟨true,176124⟩,⟨true,174257⟩⟩,
        ⟨⟨false,19771⟩,⟨false,20167⟩⟩, ⟨⟨true,2079⟩,⟨true,1864⟩⟩,
        ⟨⟨false,151⟩,⟨false,346⟩⟩, ⟨⟨true,116⟩,⟨false,78⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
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
        (hz : (⟨⟨false,377957122048⟩,⟨false,386547056640⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 1 bands d0 d1 θ :=
    enclose (p := 1) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,377957122048⟩,⟨false,386547056640⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z49B0
