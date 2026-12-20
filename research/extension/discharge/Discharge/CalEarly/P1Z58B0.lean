import Discharge.CalEarly.P1Z58D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z58B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P1Z58D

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

private def midA : Iv := ⟨⟨false,7389876419709⟩,⟨false,7391507090578⟩⟩
private def halfA : Iv := ⟨⟨false,3667532095624⟩,⟨false,3667551885427⟩⟩
private def midB : Iv := ⟨⟨false,14857919256432⟩,⟨false,14859608699944⟩⟩
private def halfB : Iv := ⟨⟨false,3800510741094⟩,⟨false,3800549723944⟩⟩
private def midDiff : Iv := ⟨⟨true,7468101609368⟩,⟨true,7468042836720⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3709668222085⟩,⟨true,3709635295429⟩⟩,
    ⟨⟨false,128646410056⟩,⟨false,128646455358⟩⟩, ⟨⟨false,443553746⟩,⟨false,443645739⟩⟩,
    ⟨⟨true,20161415⟩,⟨true,20160394⟩⟩, ⟨⟨true,491444⟩,⟨true,491351⟩⟩,
    ⟨⟨false,23637⟩,⟨false,23645⟩⟩, ⟨⟨false,536⟩,⟨false,540⟩⟩, ⟨⟨true,15⟩,⟨true,13⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3709635910743⟩,⟨false,3709667620594⟩⟩,
    ⟨⟨false,129438764755⟩,⟨false,129439114730⟩⟩, ⟨⟨false,826535506⟩,⟨false,826615187⟩⟩,
    ⟨⟨true,15635714⟩,⟨true,15634876⟩⟩, ⟨⟨true,778658⟩,⟨true,778601⟩⟩,
    ⟨⟨false,14852⟩,⟨false,14858⟩⟩, ⟨⟨false,821⟩,⟨false,824⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,949110412459⟩,⟨false,949267745395⟩⟩, [
        ⟨⟨false,945225443427⟩,⟨false,945386541229⟩⟩,
        ⟨⟨true,84156387612⟩,⟨true,84105510107⟩⟩, ⟨⟨false,7743178225⟩,⟨false,7753271610⟩⟩,
        ⟨⟨true,736368435⟩,⟨true,734742650⟩⟩, ⟨⟨false,71555111⟩,⟨false,71792539⟩⟩,
        ⟨⟨true,7155848⟩,⟨true,7122945⟩⟩, ⟨⟨false,722083⟩,⟨false,726529⟩⟩,
        ⟨⟨true,74914⟩,⟨true,74301⟩⟩, ⟨⟨false,7727⟩,⟨false,7838⟩⟩, ⟨⟨true,847⟩,⟨true,793⟩⟩,
        ⟨⟨false,64⟩,⟨false,114⟩⟩, ⟨⟨true,38⟩,⟨false,11⟩⟩], [
        ⟨⟨false,949110412459⟩,⟨false,949267745395⟩⟩,
        ⟨⟨true,84525217029⟩,⟨true,84474024079⟩⟩, ⟨⟨false,7779071376⟩,⟨false,7789233666⟩⟩,
        ⟨⟨true,739953123⟩,⟨true,738316048⟩⟩, ⟨⟨false,71917412⟩,⟨false,72156494⟩⟩,
        ⟨⟨true,7193369⟩,⟨true,7160234⟩⟩, ⟨⟨false,725968⟩,⟨false,730448⟩⟩,
        ⟨⟨true,75329⟩,⟨true,74708⟩⟩, ⟨⟨false,7771⟩,⟨false,7880⟩⟩, ⟨⟨true,853⟩,⟨true,797⟩⟩,
        ⟨⟨false,64⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,11⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1628712563956⟩,⟨false,1628916440965⟩⟩, [
        ⟨⟨false,1624396556994⟩,⟨false,1624603817351⟩⟩,
        ⟨⟨true,105543725193⟩,⟨true,105460611523⟩⟩, ⟨⟨false,8603412855⟩,⟨false,8617034973⟩⟩,
        ⟨⟨true,775119040⟩,⟨true,773220593⟩⟩, ⟨⟨false,73378204⟩,⟨false,73635538⟩⟩,
        ⟨⟨true,7246865⟩,⟨true,7212520⟩⟩, ⟨⟨false,726581⟩,⟨false,731162⟩⟩,
        ⟨⟨true,75176⟩,⟨true,74514⟩⟩, ⟨⟨false,7720⟩,⟨false,7879⟩⟩, ⟨⟨true,879⟩,⟨true,777⟩⟩,
        ⟨⟨false,48⟩,⟨false,146⟩⟩, ⟨⟨true,70⟩,⟨false,27⟩⟩], [
        ⟨⟨false,1628712563956⟩,⟨false,1628916440965⟩⟩,
        ⟨⟨true,105931910038⟩,⟨true,105848406907⟩⟩, ⟨⟨false,8640219721⟩,⟨false,8653917501⟩⟩,
        ⟨⟨true,778749167⟩,⟨true,776838903⟩⟩, ⟨⟨false,73742768⟩,⟨false,74001796⟩⟩,
        ⟨⟨true,7284503⟩,⟨true,7249925⟩⟩, ⟨⟨false,730473⟩,⟨false,735087⟩⟩,
        ⟨⟨true,75592⟩,⟨true,74921⟩⟩, ⟨⟨false,7764⟩,⟨false,7921⟩⟩, ⟨⟨true,885⟩,⟨true,781⟩⟩,
        ⟨⟨false,48⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,27⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2064511782291⟩,⟨false,2064756560091⟩⟩, [
        ⟨⟨false,2059981422572⟩,⟨false,2060229672586⟩⟩,
        ⟨⟨true,94013409693⟩,⟨true,93908502791⟩⟩, ⟨⟨false,9031156739⟩,⟨false,9046107672⟩⟩,
        ⟨⟨true,756957149⟩,⟨true,754955660⟩⟩, ⟨⟨false,74207663⟩,⟨false,74472566⟩⟩,
        ⟨⟨true,7207242⟩,⟨true,7172330⟩⟩, ⟨⟨false,728516⟩,⟨false,733172⟩⟩,
        ⟨⟨true,75098⟩,⟨true,74387⟩⟩, ⟨⟨false,7707⟩,⟨false,7914⟩⟩, ⟨⟨true,895⟩,⟨true,745⟩⟩,
        ⟨⟨false,32⟩,⟨false,178⟩⟩, ⟨⟨true,86⟩,⟨false,59⟩⟩], [
        ⟨⟨false,2064511782291⟩,⟨false,2064756560091⟩⟩,
        ⟨⟨true,94392465301⟩,⟨true,94287204028⟩⟩, ⟨⟨false,9068379507⟩,⟨false,9083408035⟩⟩,
        ⟨⟨true,760567389⟩,⟨true,758553925⟩⟩, ⟨⟨false,74573208⟩,⟨false,74839816⟩⟩,
        ⟨⟨true,7244831⟩,⟨true,7209684⟩⟩, ⟨⟨false,732410⟩,⟨false,737099⟩⟩,
        ⟨⟨true,75514⟩,⟨true,74794⟩⟩, ⟨⟨false,7751⟩,⟨false,7956⟩⟩, ⟨⟨true,901⟩,⟨true,749⟩⟩,
        ⟨⟨false,32⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,59⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2314782964091⟩,⟨false,2315086918414⟩⟩, [
        ⟨⟨false,2309317752803⟩,⟨false,2309625829377⟩⟩,
        ⟨⟨true,72867346392⟩,⟨true,72747390251⟩⟩, ⟨⟨false,10895224475⟩,⟨false,10912091095⟩⟩,
        ⟨⟨true,586637545⟩,⟨true,584393966⟩⟩, ⟨⟨false,90273860⟩,⟨false,90575666⟩⟩,
        ⟨⟨true,5649096⟩,⟨true,5608852⟩⟩, ⟨⟨false,883211⟩,⟨false,888634⟩⟩,
        ⟨⟨true,59448⟩,⟨true,58605⟩⟩, ⟨⟨false,9301⟩,⟨false,9561⟩⟩, ⟨⟨true,750⟩,⟨true,552⟩⟩,
        ⟨⟨false,28⟩,⟨false,223⟩⟩, ⟨⟨true,102⟩,⟨false,91⟩⟩], [
        ⟨⟨false,2314782964091⟩,⟨false,2315086918414⟩⟩,
        ⟨⟨true,73160970199⟩,⟨true,73040691810⟩⟩, ⟨⟨false,10940511344⟩,⟨false,10957450835⟩⟩,
        ⟨⟨true,589465816⟩,⟨true,587209451⟩⟩, ⟨⟨false,90717040⟩,⟨false,91020765⟩⟩,
        ⟨⟨true,5678820⟩,⟨true,5638312⟩⟩, ⟨⟨false,887914⟩,⟨false,893373⟩⟩,
        ⟨⟨true,59779⟩,⟨true,58929⟩⟩, ⟨⟨false,9355⟩,⟨false,9610⟩⟩, ⟨⟨true,755⟩,⟨true,555⟩⟩,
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
    ⟨true, ⟨⟨false,1987751084670⟩,⟨false,1988408105568⟩⟩, [
        ⟨⟨false,1979139294141⟩,⟨false,1979791975336⟩⟩,
        ⟨⟨true,181667197357⟩,⟨true,181491957113⟩⟩,
        ⟨⟨false,17170582528⟩,⟨false,17201950616⟩⟩, ⟨⟨true,1673825999⟩,⟨true,1668997434⟩⟩,
        ⟨⟨false,165985693⟩,⟨false,166675546⟩⟩, ⟨⟨true,16920515⟩,⟨true,16825976⟩⟩,
        ⟨⟨false,1732814⟩,⟨false,1745469⟩⟩, ⟨⟨true,182478⟩,⟨true,180784⟩⟩,
        ⟨⟨false,19052⟩,⟨false,19303⟩⟩, ⟨⟨true,2078⟩,⟨true,2008⟩⟩,
        ⟨⟨false,194⟩,⟨false,245⟩⟩, ⟨⟨true,52⟩,⟨true,2⟩⟩], [
        ⟨⟨false,1987751084670⟩,⟨false,1988408105568⟩⟩,
        ⟨⟨true,182505657926⟩,⟨true,182329133895⟩⟩,
        ⟨⟨false,17253851508⟩,⟨false,17285447801⟩⟩, ⟨⟨true,1682302789⟩,⟨true,1677439379⟩⟩,
        ⟨⟨false,166855187⟩,⟨false,167549995⟩⟩, ⟨⟨true,17011927⟩,⟨true,16916710⟩⟩,
        ⟨⟨false,1742386⟩,⟨false,1755130⟩⟩, ⟨⟨true,183511⟩,⟨true,181801⟩⟩,
        ⟨⟨false,19162⟩,⟨false,19414⟩⟩, ⟨⟨true,2089⟩,⟨true,2022⟩⟩,
        ⟨⟨false,196⟩,⟨false,246⟩⟩, ⟨⟨true,52⟩,⟨true,2⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,2874876412044⟩,⟨false,2875781928864⟩⟩, [
        ⟨⟨false,2865624121926⟩,⟨false,2866524164855⟩⟩,
        ⟨⟨true,212065027241⟩,⟨true,211825119653⟩⟩,
        ⟨⟨false,18448842201⟩,⟨false,18486518020⟩⟩, ⟨⟨true,1733274243⟩,⟨true,1727958631⟩⟩,
        ⟨⟨false,168846293⟩,⟨false,169571793⟩⟩, ⟨⟨true,17066430⟩,⟨true,16969326⟩⟩,
        ⟨⟨false,1740147⟩,⟨false,1753015⟩⟩, ⟨⟨true,182896⟩,⟨true,181149⟩⟩,
        ⟨⟨false,19053⟩,⟨false,19352⟩⟩, ⟨⟨true,2110⟩,⟨true,1992⟩⟩,
        ⟨⟨false,178⟩,⟨false,277⟩⟩, ⟨⟨true,84⟩,⟨false,14⟩⟩], [
        ⟨⟨false,2874876412044⟩,⟨false,2875781928864⟩⟩,
        ⟨⟨true,212933180325⟩,⟨true,212691844785⟩⟩,
        ⟨⟨false,18533545090⟩,⟨false,18571461576⟩⟩, ⟨⟨true,1741823880⟩,⟨true,1736472460⟩⟩,
        ⟨⟨false,169719474⟩,⟨false,170449998⟩⟩, ⟨⟨true,17158037⟩,⟨true,17060253⟩⟩,
        ⟨⟨false,1749729⟩,⟨false,1762687⟩⟩, ⟨⟨true,183930⟩,⟨true,182166⟩⟩,
        ⟨⟨false,19163⟩,⟨false,19463⟩⟩, ⟨⟨true,2121⟩,⟨true,2006⟩⟩,
        ⟨⟨false,180⟩,⟨false,278⟩⟩, ⟨⟨true,84⟩,⟨false,14⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,3226590311332⟩,⟨false,3227614335930⟩⟩, [
        ⟨⟨false,3217188029758⟩,⟨false,3218206747144⟩⟩,
        ⟨⟨true,203637140481⟩,⟨true,203374869484⟩⟩,
        ⟨⟨false,18748018425⟩,⟨false,18786694782⟩⟩, ⟨⟨true,1720890375⟩,⟨true,1715509033⟩⟩,
        ⟨⟨false,169402825⟩,⟨false,170133152⟩⟩, ⟨⟨true,17040132⟩,⟨true,16942651⟩⟩,
        ⟨⟨false,1741416⟩,⟨false,1754348⟩⟩, ⟨⟨true,182850⟩,⟨true,181055⟩⟩,
        ⟨⟨false,19038⟩,⟨false,19385⟩⟩, ⟨⟨true,2126⟩,⟨true,1960⟩⟩,
        ⟨⟨false,162⟩,⟨false,309⟩⟩, ⟨⟨true,100⟩,⟨false,46⟩⟩], [
        ⟨⟨false,3226590311332⟩,⟨false,3227614335930⟩⟩,
        ⟨⟨true,204499071512⟩,⟨true,204235393320⟩⟩,
        ⟨⟨false,18833001290⟩,⟨false,18871917633⟩⟩, ⟨⟨true,1729426803⟩,⟨true,1724009570⟩⟩,
        ⟨⟨false,170276654⟩,⟨false,171012010⟩⟩, ⟨⟨true,17131708⟩,⟨true,17033545⟩⟩,
        ⟨⟨false,1750999⟩,⟨false,1764023⟩⟩, ⟨⟨true,183884⟩,⟨true,182072⟩⟩,
        ⟨⟨false,19148⟩,⟨false,19496⟩⟩, ⟨⟨true,2137⟩,⟨true,1974⟩⟩,
        ⟨⟨false,164⟩,⟨false,310⟩⟩, ⟨⟨true,100⟩,⟨false,46⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,3350459183176⟩,⟨false,3351549922239⟩⟩, [
        ⟨⟨false,3340613525870⟩,⟨false,3341699345309⟩⟩,
        ⟨⟨true,193396634555⟩,⟨true,193126943918⟩⟩,
        ⟨⟨false,19631975657⟩,⟨false,19671774039⟩⟩, ⟨⟨true,1641610543⟩,⟨true,1636104214⟩⟩,
        ⟨⟨false,176766327⟩,⟨false,177511931⟩⟩, ⟨⟨true,16334795⟩,⟨true,16235143⟩⟩,
        ⟨⟨false,1810790⟩,⟨false,1824052⟩⟩, ⟨⟨true,175885⟩,⟨true,174019⟩⟩,
        ⟨⟨false,19731⟩,⟨false,20127⟩⟩, ⟨⟨true,2074⟩,⟨true,1860⟩⟩,
        ⟨⟨false,149⟩,⟨false,344⟩⟩, ⟨⟨true,116⟩,⟨false,78⟩⟩], [
        ⟨⟨false,3350459183176⟩,⟨false,3351549922239⟩⟩,
        ⟨⟨true,194218803382⟩,⟨true,193947710752⟩⟩,
        ⟨⟨false,19720653060⟩,⟨false,19760690907⟩⟩, ⟨⟨true,1649792867⟩,⟨true,1644250680⟩⟩,
        ⟨⟨false,177674994⟩,⟨false,178425669⟩⟩, ⟨⟨true,16422869⟩,⟨true,16322522⟩⟩,
        ⟨⟨false,1820731⟩,⟨false,1834088⟩⟩, ⟨⟨true,176883⟩,⟨true,174995⟩⟩,
        ⟨⟨false,19845⟩,⟨false,20244⟩⟩, ⟨⟨true,2085⟩,⟨true,1874⟩⟩,
        ⟨⟨false,152⟩,⟨false,346⟩⟩, ⟨⟨true,116⟩,⟨false,78⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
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
        (hz : (⟨⟨false,532575944704⟩,⟨false,541165879296⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 1 bands d0 d1 θ :=
    enclose (p := 1) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,532575944704⟩,⟨false,541165879296⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z58B0
