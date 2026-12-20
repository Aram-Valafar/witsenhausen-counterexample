import Discharge.CalEarly.P1Z30D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z30B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P1Z30D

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

private def midA : Iv := ⟨⟨false,7239891233246⟩,⟨false,7243151994969⟩⟩
private def halfA : Iv := ⟨⟨false,3665729849590⟩,⟨false,3665769136830⟩⟩
private def midB : Iv := ⟨⟨false,14702562536693⟩,⟨false,14705940279418⟩⟩
private def halfB : Iv := ⟨⟨false,3796941453851⟩,⟨false,3797019147624⟩⟩
private def midDiff : Iv := ⟨⟨true,7462788284452⟩,⟨true,7462671303444⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3706798615109⟩,⟨true,3706735978814⟩⟩,
    ⟨⟨false,128642399342⟩,⟨false,128642487531⟩⟩, ⟨⟨false,435113404⟩,⟨false,435297178⟩⟩,
    ⟨⟨true,20254348⟩,⟨true,20252320⟩⟩, ⟨⟨true,483690⟩,⟨true,483513⟩⟩,
    ⟨⟨false,23845⟩,⟨false,23853⟩⟩, ⟨⟨false,529⟩,⟨false,532⟩⟩, ⟨⟨true,16⟩,⟨true,14⟩⟩,
    ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3706734933002⟩,⟨false,3706799716240⟩⟩,
    ⟨⟨false,129406963614⟩,⟨false,129407657312⟩⟩, ⟨⟨false,819217989⟩,⟨false,819377231⟩⟩,
    ⟨⟨true,15711093⟩,⟨true,15709435⟩⟩, ⟨⟨true,773973⟩,⟨true,773865⟩⟩,
    ⟨⟨false,14978⟩,⟨false,14985⟩⟩, ⟨⟨false,814⟩,⟨false,818⟩⟩, ⟨⟨true,10⟩,⟨true,8⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,935861674557⟩,⟨false,936162299906⟩⟩, [
        ⟨⟨false,932029909406⟩,⟨false,932335834895⟩⟩,
        ⟨⟨true,83005626074⟩,⟨true,82917231708⟩⟩, ⟨⟨false,7632703552⟩,⟨false,7648357321⟩⟩,
        ⟨⟨true,726528706⟩,⟨true,724189202⟩⟩, ⟨⟨false,70523864⟩,⟨false,70847912⟩⟩,
        ⟨⟨true,7063438⟩,⟨true,7020277⟩⟩, ⟨⟨false,711707⟩,⟨false,717349⟩⟩,
        ⟨⟨true,73988⟩,⟨true,73240⟩⟩, ⟨⟨false,7617⟩,⟨false,7745⟩⟩, ⟨⟨true,836⟩,⟨true,782⟩⟩,
        ⟨⟨false,63⟩,⟨false,112⟩⟩, ⟨⟨true,39⟩,⟨false,11⟩⟩], [
        ⟨⟨false,935861674557⟩,⟨false,936162299906⟩⟩,
        ⟨⟨true,83369319510⟩,⟨true,83280660342⟩⟩, ⟨⟨false,7668099148⟩,⟨false,7683826500⟩⟩,
        ⟨⟨true,730065177⟩,⟨true,727713016⟩⟩, ⟨⟨false,70881151⟩,⟨false,71207074⟩⟩,
        ⟨⟨true,7100478⟩,⟨true,7057055⟩⟩, ⟨⟨false,715540⟩,⟨false,721218⟩⟩,
        ⟨⟨true,74399⟩,⟨true,73638⟩⟩, ⟨⟨false,7661⟩,⟨false,7785⟩⟩, ⟨⟨true,838⟩,⟨true,788⟩⟩,
        ⟨⟨false,64⟩,⟨false,113⟩⟩, ⟨⟨true,39⟩,⟨false,11⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1612117999143⟩,⟨false,1612499727730⟩⟩, [
        ⟨⟨false,1607857058389⟩,⟨false,1608244476522⟩⟩,
        ⟨⟨true,104292346551⟩,⟨true,104152352544⟩⟩, ⟨⟨false,8487853040⟩,⟨false,8508219166⟩⟩,
        ⟨⟨true,765121703⟩,⟨true,762439074⟩⟩, ⟨⟨false,72336375⟩,⟨false,72684493⟩⟩,
        ⟨⟨true,7154198⟩,⟨true,7109351⟩⟩, ⟨⟨false,716181⟩,⟨false,721974⟩⟩,
        ⟨⟨true,74249⟩,⟨true,73453⟩⟩, ⟨⟨false,7610⟩,⟨false,7786⟩⟩, ⟨⟨true,868⟩,⟨true,766⟩⟩,
        ⟨⟨false,47⟩,⟨false,144⟩⟩, ⟨⟨true,71⟩,⟨false,27⟩⟩], [
        ⟨⟨false,1612117999143⟩,⟨false,1612499727730⟩⟩,
        ⟨⟨true,104675293347⟩,⟨true,104534971668⟩⟩, ⟨⟨false,8524158106⟩,⟨false,8544604554⟩⟩,
        ⟨⟨true,768703437⟩,⟨true,766007598⟩⟩, ⟨⟨false,72695915⟩,⟨false,73045952⟩⟩,
        ⟨⟨true,7191355⟩,⟨true,7146246⟩⟩, ⟨⟨false,720020⟩,⟨false,725848⟩⟩,
        ⟨⟨true,74661⟩,⟨true,73851⟩⟩, ⟨⟨false,7654⟩,⟨false,7826⟩⟩, ⟨⟨true,870⟩,⟨true,772⟩⟩,
        ⟨⟨false,48⟩,⟨false,145⟩⟩, ⟨⟨true,71⟩,⟨false,27⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2049771427684⟩,⟨false,2050213348068⟩⟩, [
        ⟨⟨false,2045294965386⟩,⟨false,2045742959061⟩⟩,
        ⟨⟨true,92715678754⟩,⟨true,92541301253⟩⟩, ⟨⟨false,8917302656⟩,⟨false,8939669913⟩⟩,
        ⟨⟨true,746894643⟩,⟨true,744071675⟩⟩, ⟨⟨false,73168325⟩,⟨false,73526122⟩⟩,
        ⟨⟨true,7114486⟩,⟨true,7068945⟩⟩, ⟨⟨false,718119⟩,⟨false,723994⟩⟩,
        ⟨⟨true,74171⟩,⟨true,73325⟩⟩, ⟨⟨false,7597⟩,⟨false,7821⟩⟩, ⟨⟨true,884⟩,⟨true,734⟩⟩,
        ⟨⟨false,31⟩,⟨false,176⟩⟩, ⟨⟨true,87⟩,⟨false,59⟩⟩], [
        ⟨⟨false,2049771427684⟩,⟨false,2050213348068⟩⟩,
        ⟨⟨true,93089451687⟩,⟨true,92914787035⟩⟩, ⟨⟨false,8954025371⟩,⟨false,8976474935⟩⟩,
        ⟨⟨true,750456421⟩,⟨true,747620072⟩⟩, ⟨⟨false,73528847⟩,⟨false,73888575⟩⟩,
        ⟨⟨true,7151595⟩,⟨true,7105792⟩⟩, ⟨⟨false,721962⟩,⟨false,727870⟩⟩,
        ⟨⟨true,74582⟩,⟨true,73723⟩⟩, ⟨⟨false,7641⟩,⟨false,7861⟩⟩, ⟨⟨true,886⟩,⟨true,740⟩⟩,
        ⟨⟨false,32⟩,⟨false,177⟩⟩, ⟨⟨true,87⟩,⟨false,59⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2303439068082⟩,⟨false,2303977569023⟩⟩, [
        ⟨⟨false,2298014803187⟩,⟨false,2298560461525⟩⟩,
        ⟨⟨true,71286431641⟩,⟨true,71086624648⟩⟩, ⟨⟨false,10806042066⟩,⟨false,10831809094⟩⟩,
        ⟨⟨true,574349842⟩,⟨true,571098411⟩⟩, ⟨⟨false,89441256⟩,⟨false,89858138⟩⟩,
        ⟨⟨true,5536654⟩,⟨true,5483203⟩⟩, ⟨⟨false,874727⟩,⟨false,881663⟩⟩,
        ⟨⟨true,58331⟩,⟨true,57323⟩⟩, ⟨⟨false,9210⟩,⟨false,9489⟩⟩, ⟨⟨true,738⟩,⟨true,539⟩⟩,
        ⟨⟨false,28⟩,⟨false,221⟩⟩, ⟨⟨true,103⟩,⟨false,91⟩⟩], [
        ⟨⟨false,2303439068082⟩,⟨false,2303977569023⟩⟩,
        ⟨⟨true,71573604811⟩,⟨true,71373555153⟩⟩, ⟨⟨false,10850937427⟩,⟨false,10876783279⟩⟩,
        ⟨⟨true,577119325⟩,⟨true,573853332⟩⟩, ⟨⟨false,89880412⟩,⟨false,90299506⟩⟩,
        ⟨⟨true,5565801⟩,⟨true,5512049⟩⟩, ⟨⟨false,879390⟩,⟨false,886365⟩⟩,
        ⟨⟨true,58655⟩,⟨true,57635⟩⟩, ⟨⟨false,9260⟩,⟨false,9539⟩⟩, ⟨⟨true,739⟩,⟨true,545⟩⟩,
        ⟨⟨false,29⟩,⟨false,222⟩⟩, ⟨⟨true,103⟩,⟨false,91⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
    ⟨true, ⟨⟨false,1955566355978⟩,⟨false,1956554789509⟩⟩, [
        ⟨⟨false,1947110992459⟩,⟨false,1948099070881⟩⟩,
        ⟨⟨true,178572226784⟩,⟨true,178308786827⟩⟩,
        ⟨⟨false,16847926516⟩,⟨false,16892628933⟩⟩, ⟨⟨true,1642281579⟩,⟨true,1635707310⟩⟩,
        ⟨⟨false,162497403⟩,⟨false,163402750⟩⟩, ⟨⟨true,16575979⟩,⟨true,16455580⟩⟩,
        ⟨⟨false,1693041⟩,⟨false,1708750⟩⟩, ⟨⟨true,178524⟩,⟨true,176475⟩⟩,
        ⟨⟨false,18582⟩,⟨false,18872⟩⟩, ⟨⟨true,2032⟩,⟨true,1957⟩⟩,
        ⟨⟨false,190⟩,⟨false,241⟩⟩, ⟨⟨true,51⟩,⟨true,2⟩⟩], [
        ⟨⟨false,1955566355978⟩,⟨false,1956554789509⟩⟩,
        ⟨⟨true,179394367733⟩,⟨true,179129775644⟩⟩,
        ⟨⟨false,16929495162⟩,⟨false,16974436210⟩⟩, ⟨⟨true,1650580748⟩,⟨true,1643968354⟩⟩,
        ⟨⟨false,163347438⟩,⟨false,164258302⟩⟩, ⟨⟨true,16665356⟩,⟨true,16544200⟩⟩,
        ⟨⟨false,1702379⟩,⟨false,1718194⟩⟩, ⟨⟨true,179530⟩,⟨true,177466⟩⟩,
        ⟨⟨false,18686⟩,⟨false,18981⟩⟩, ⟨⟨true,2043⟩,⟨true,1969⟩⟩,
        ⟨⟨false,191⟩,⟨false,242⟩⟩, ⟨⟨true,51⟩,⟨true,2⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,2837363022855⟩,⟨false,2838651132248⟩⟩, [
        ⟨⟨false,2828273656871⟩,⟨false,2829561152795⟩⟩,
        ⟨⟨true,208710145141⟩,⟨true,208353872332⟩⟩,
        ⟨⟨false,18111401437⟩,⟨false,18164261063⟩⟩, ⟨⟨true,1701059044⟩,⟨true,1693883983⟩⟩,
        ⟨⟨false,165315407⟩,⟨false,166263230⟩⟩, ⟨⟨true,16719950⟩,⟨true,16596582⟩⟩,
        ⟨⟨false,1700243⟩,⟨false,1716188⟩⟩, ⟨⟨true,178938⟩,⟨true,176832⟩⟩,
        ⟨⟨false,18583⟩,⟨false,18921⟩⟩, ⟨⟨true,2064⟩,⟨true,1941⟩⟩,
        ⟨⟨false,174⟩,⟨false,273⟩⟩, ⟨⟨true,83⟩,⟨false,14⟩⟩], [
        ⟨⟨false,2837363022855⟩,⟨false,2838651132248⟩⟩,
        ⟨⟨true,209561605097⟩,⟨true,209204054725⟩⟩,
        ⟨⟨false,18194384414⟩,⟨false,18247495074⟩⟩, ⟨⟨true,1709430000⟩,⟨true,1702215823⟩⟩,
        ⟨⟨false,166169064⟩,⟨false,167122483⟩⟩, ⟨⟨true,16809519⟩,⟨true,16685392⟩⟩,
        ⟨⟨false,1709590⟩,⟨false,1725641⟩⟩, ⟨⟨true,179944⟩,⟨true,177824⟩⟩,
        ⟨⟨false,18687⟩,⟨false,19030⟩⟩, ⟨⟨true,2075⟩,⟨true,1953⟩⟩,
        ⟨⟨false,175⟩,⟨false,274⟩⟩, ⟨⟨true,83⟩,⟨false,14⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,3190644026869⟩,⟨false,3192065967464⟩⟩, [
        ⟨⟨false,3181403067624⟩,⟨false,3182824806093⟩⟩,
        ⟨⟨true,200217450731⟩,⟨true,199827537189⟩⟩,
        ⟨⟨false,18413262854⟩,⟨false,18467667258⟩⟩, ⟨⟨true,1688552917⟩,⟨true,1681282755⟩⟩,
        ⟨⟨false,165877824⟩,⟨false,166832104⟩⟩, ⟨⟨true,16693357⟩,⟨true,16569522⟩⟩,
        ⟨⟨false,1701529⟩,⟨false,1717541⟩⟩, ⟨⟨true,178892⟩,⟨true,176738⟩⟩,
        ⟨⟨false,18568⟩,⟨false,18954⟩⟩, ⟨⟨true,2080⟩,⟨true,1909⟩⟩,
        ⟨⟨false,158⟩,⟨false,305⟩⟩, ⟨⟨true,99⟩,⟨false,46⟩⟩], [
        ⟨⟨false,3190644026869⟩,⟨false,3192065967464⟩⟩,
        ⟨⟨true,201062617989⟩,⟨true,200671451925⟩⟩,
        ⟨⟨false,18496529152⟩,⟨false,18551183919⟩⟩, ⟨⟨true,1696910498⟩,⟨true,1689601125⟩⟩,
        ⟨⟨false,166732138⟩,⟨false,167692020⟩⟩, ⟨⟨true,16782893⟩,⟨true,16658299⟩⟩,
        ⟨⟨false,1710876⟩,⟨false,1726995⟩⟩, ⟨⟨true,179898⟩,⟨true,177730⟩⟩,
        ⟨⟨false,18672⟩,⟨false,19063⟩⟩, ⟨⟨true,2091⟩,⟨true,1921⟩⟩,
        ⟨⟨false,159⟩,⟨false,306⟩⟩, ⟨⟨true,99⟩,⟨false,46⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,3316393696966⟩,⟨false,3317903148622⟩⟩, [
        ⟨⟨false,3306701707645⟩,⟨false,3308211585048⟩⟩,
        ⟨⟨true,189814325571⟩,⟨true,189411250381⟩⟩,
        ⟨⟨false,19311849699⟩,⟨false,19368185940⟩⟩, ⟨⟨true,1607912991⟩,⟨true,1600419069⟩⟩,
        ⟨⟨false,173371511⟩,⟨false,174352604⟩⟩, ⟨⟨true,15975242⟩,⟨true,15847903⟩⟩,
        ⟨⟨false,1772185⟩,⟨false,1788679⟩⟩, ⟨⟨true,171796⟩,⟨true,169550⟩⟩,
        ⟨⟨false,19275⟩,⟨false,19713⟩⟩, ⟨⟨true,2027⟩,⟨true,1807⟩⟩,
        ⟨⟨false,146⟩,⟨false,341⟩⟩, ⟨⟨true,115⟩,⟨false,78⟩⟩], [
        ⟨⟨false,3316393696966⟩,⟨false,3317903148622⟩⟩,
        ⟨⟨true,190619021278⟩,⟨true,190214704651⟩⟩,
        ⟨⟨false,19398878334⟩,⟨false,19455465102⟩⟩, ⟨⟨true,1615909819⟩,⟨true,1608376534⟩⟩,
        ⟨⟨false,174261329⟩,⟨false,175248096⟩⟩, ⟨⟨true,16061202⟩,⟨true,15933092⟩⟩,
        ⟨⟨false,1781897⟩,⟨false,1798502⟩⟩, ⟨⟨true,172765⟩,⟨true,170504⟩⟩,
        ⟨⟨false,19382⟩,⟨false,19827⟩⟩, ⟨⟨true,2037⟩,⟨true,1819⟩⟩,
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
        (hz : (⟨⟨true,257698037760⟩,⟨true,240518168576⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 1 bands d0 d1 θ :=
    enclose (p := 1) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,257698037760⟩,⟨true,240518168576⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z30B1
