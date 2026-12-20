import Discharge.CalEarly.P1Z24D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z24B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P1Z24D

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

private def midA : Iv := ⟨⟨false,7197517086402⟩,⟨false,7200778298280⟩⟩
private def halfA : Iv := ⟨⟨false,3665227057246⟩,⟨false,3665266571391⟩⟩
private def midB : Iv := ⟨⟨false,14658682964850⟩,⟨false,14662061595669⟩⟩
private def halfB : Iv := ⟨⟨false,3795938821198⟩,⟨false,3796016726003⟩⟩
private def midDiff : Iv := ⟨⟨true,7461283297392⟩,⟨true,7461165878447⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3705985325884⟩,⟨true,3705922852830⟩⟩,
    ⟨⟨false,128641319247⟩,⟨false,128641409305⟩⟩, ⟨⟨false,432723321⟩,⟨false,432907256⟩⟩,
    ⟨⟨true,20280468⟩,⟨true,20278434⟩⟩, ⟨⟨true,481457⟩,⟨true,481279⟩⟩,
    ⟨⟨false,23903⟩,⟨false,23913⟩⟩, ⟨⟨false,527⟩,⟨false,530⟩⟩, ⟨⟨true,16⟩,⟨true,14⟩⟩,
    ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3705920924538⟩,⟨false,3705987309499⟩⟩,
    ⟨⟨false,129398115655⟩,⟨false,129398814197⟩⟩, ⟨⟨false,817147371⟩,⟨false,817306701⟩⟩,
    ⟨⟨true,15732621⟩,⟨true,15730953⟩⟩, ⟨⟨true,772634⟩,⟨true,772524⟩⟩,
    ⟨⟨false,15014⟩,⟨false,15021⟩⟩, ⟨⟨false,812⟩,⟨false,816⟩⟩, ⟨⟨true,10⟩,⟨true,8⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,932156513394⟩,⟨false,932456315121⟩⟩, [
        ⟨⟨false,928345650937⟩,⟨false,928650707736⟩⟩,
        ⟨⟨true,82612848721⟩,⟨true,82525089095⟩⟩, ⟨⟨false,7591121750⟩,⟨false,7606657317⟩⟩,
        ⟨⟨true,722081739⟩,⟨true,719760689⟩⟩, ⟨⟨false,70048528⟩,⟨false,70369899⟩⟩,
        ⟨⟨true,7011595⟩,⟨true,6968809⟩⟩, ⟨⟨false,706087⟩,⟨false,711678⟩⟩,
        ⟨⟨true,73365⟩,⟨true,72619⟩⟩, ⟨⟨false,7550⟩,⟨false,7674⟩⟩, ⟨⟨true,827⟩,⟨true,775⟩⟩,
        ⟨⟨false,62⟩,⟨false,111⟩⟩, ⟨⟨true,38⟩,⟨false,11⟩⟩], [
        ⟨⟨false,932156513394⟩,⟨false,932456315121⟩⟩,
        ⟨⟨true,82974315849⟩,⟨true,82886293359⟩⟩, ⟨⟨false,7626278587⟩,⟨false,7641887165⟩⟩,
        ⟨⟨true,725592256⟩,⟨true,723258644⟩⟩, ⟨⟨false,70402985⟩,⟨false,70726229⟩⟩,
        ⟨⟨true,7048324⟩,⟨true,7005273⟩⟩, ⟨⟨false,709883⟩,⟨false,715513⟩⟩,
        ⟨⟨true,73768⟩,⟨true,73023⟩⟩, ⟨⟨false,7591⟩,⟨false,7716⟩⟩, ⟨⟨true,832⟩,⟨true,780⟩⟩,
        ⟨⟨false,63⟩,⟨false,112⟩⟩, ⟨⟨true,38⟩,⟨false,11⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1607472218937⟩,⟨false,1607852601474⟩⟩, [
        ⟨⟨false,1603234255960⟩,⟨false,1603620332949⟩⟩,
        ⟨⟨true,103821707698⟩,⟨true,103682607780⟩⟩, ⟨⟨false,8442086966⟩,⟨false,8462309586⟩⟩,
        ⟨⟨true,760442138⟩,⟨true,757780131⟩⟩, ⟨⟨false,71848157⟩,⟨false,72193420⟩⟩,
        ⟨⟨true,7101612⟩,⟨true,7057154⟩⟩, ⟨⟨false,710517⟩,⟨false,716260⟩⟩,
        ⟨⟨true,73625⟩,⟨true,72830⟩⟩, ⟨⟨false,7543⟩,⟨false,7715⟩⟩, ⟨⟨true,859⟩,⟨true,759⟩⟩,
        ⟨⟨false,46⟩,⟨false,143⟩⟩, ⟨⟨true,70⟩,⟨false,27⟩⟩], [
        ⟨⟨false,1607472218937⟩,⟨false,1607852601474⟩⟩,
        ⟨⟨true,104202312127⟩,⟨true,104062886896⟩⟩, ⟨⟨false,8478146806⟩,⟨false,8498449129⟩⟩,
        ⟨⟨true,763997546⟩,⟨true,761322433⟩⟩, ⟨⟨false,72204847⟩,⟨false,72552021⟩⟩,
        ⟨⟨true,7138459⟩,⟨true,7093733⟩⟩, ⟨⟨false,714319⟩,⟨false,720101⟩⟩,
        ⟨⟨true,74029⟩,⟨true,73234⟩⟩, ⟨⟨false,7584⟩,⟨false,7757⟩⟩, ⟨⟨true,864⟩,⟨true,764⟩⟩,
        ⟨⟨false,47⟩,⟨false,144⟩⟩, ⟨⟨true,70⟩,⟨false,27⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2045656753731⟩,⟨false,2046097050062⟩⟩, [
        ⟨⟨false,2041202175259⟩,⟨false,2041648549632⟩⟩,
        ⟨⟨true,92199780853⟩,⟨true,92026354304⟩⟩, ⟨⟨false,8873721473⟩,⟨false,8895948480⟩⟩,
        ⟨⟨true,742102011⟩,⟨true,739299171⟩⟩, ⟨⟨false,72686163⟩,⟨false,73041154⟩⟩,
        ⟨⟨true,7061567⟩,⟨true,7016414⟩⟩, ⟨⟨false,712473⟩,⟨false,718298⟩⟩,
        ⟨⟨true,73545⟩,⟨true,72702⟩⟩, ⟨⟨false,7530⟩,⟨false,7750⟩⟩, ⟨⟨true,875⟩,⟨true,727⟩⟩,
        ⟨⟨false,30⟩,⟨false,175⟩⟩, ⟨⟨true,86⟩,⟨false,59⟩⟩], [
        ⟨⟨false,2045656753731⟩,⟨false,2046097050062⟩⟩,
        ⟨⟨true,92571154637⟩,⟨true,92397443463⟩⟩, ⟨⟨false,8910201997⟩,⟨false,8932510704⟩⟩,
        ⟨⟨true,745637299⟩,⟨true,742821179⟩⟩, ⟨⟨false,73043849⟩,⟨false,73400760⟩⟩,
        ⟨⟨true,7098364⟩,⟨true,7052945⟩⟩, ⟨⟨false,716278⟩,⟨false,722142⟩⟩,
        ⟨⟨true,73949⟩,⟨true,73106⟩⟩, ⟨⟨false,7571⟩,⟨false,7792⟩⟩, ⟨⟨true,880⟩,⟨true,732⟩⟩,
        ⟨⟨false,31⟩,⟨false,176⟩⟩, ⟨⟨true,86⟩,⟨false,59⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2300302271168⟩,⟨false,2300839266203⟩⟩, [
        ⟨⟨false,2294894755564⟩,⟨false,2295438913144⟩⟩,
        ⟨⟨true,70670584911⟩,⟨true,70471669116⟩⟩, ⟨⟨false,10772698170⟩,⟨false,10798332480⟩⟩,
        ⟨⟨true,568501595⟩,⟨true,565268709⟩⟩, ⟨⟨false,89069196⟩,⟨false,89483555⟩⟩,
        ⟨⟨true,5472100⟩,⟨true,5418997⟩⟩, ⟨⟨false,870328⟩,⟨false,877217⟩⟩,
        ⟨⟨true,57572⟩,⟨true,56564⟩⟩, ⟨⟨false,9158⟩,⟨false,9433⟩⟩, ⟨⟨true,728⟩,⟨true,531⟩⟩,
        ⟨⟨false,27⟩,⟨false,220⟩⟩, ⟨⟨true,102⟩,⟨false,91⟩⟩], [
        ⟨⟨false,2300302271168⟩,⟨false,2300839266203⟩⟩,
        ⟨⟨true,70954829171⟩,⟨true,70755673431⟩⟩, ⟨⟨false,10817406635⟩,⟨false,10843119132⟩⟩,
        ⟨⟨true,571238748⟩,⟨true,567991391⟩⟩, ⟨⟨false,89506146⟩,⟨false,89922699⟩⟩,
        ⟨⟨true,5500871⟩,⟨true,5447454⟩⟩, ⟨⟨false,874959⟩,⟨false,881894⟩⟩,
        ⟨⟨true,57889⟩,⟨true,56878⟩⟩, ⟨⟨false,9206⟩,⟨false,9485⟩⟩, ⟨⟨true,733⟩,⟨true,535⟩⟩,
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
    ⟨true, ⟨⟨false,1946587763755⟩,⟨false,1947568774612⟩⟩, [
        ⟨⟨false,1938164353422⟩,⟨false,1939145298622⟩⟩,
        ⟨⟨true,177825726484⟩,⟨true,177561089516⟩⟩,
        ⟨⟨false,16783720441⟩,⟨false,16828691675⟩⟩, ⟨⟨true,1636698276⟩,⟨true,1630083836⟩⟩,
        ⟨⟨false,161998985⟩,⟨false,162909689⟩⟩, ⟨⟨true,16532326⟩,⟨true,16411244⟩⟩,
        ⟨⟨false,1689118⟩,⟨false,1704915⟩⟩, ⟨⟨true,178192⟩,⟨true,176135⟩⟩,
        ⟨⟨false,18553⟩,⟨false,18846⟩⟩, ⟨⟨true,2030⟩,⟨true,1955⟩⟩,
        ⟨⟨false,188⟩,⟨false,240⟩⟩, ⟨⟨true,52⟩,⟨true,2⟩⟩], [
        ⟨⟨false,1946587763755⟩,⟨false,1947568774612⟩⟩,
        ⟨⟨true,178645050005⟩,⟨true,178379281325⟩⟩,
        ⟨⟨false,16865041377⟩,⟨false,16910249946⟩⟩, ⟨⟨true,1644975376⟩,⟨true,1638322870⟩⟩,
        ⟨⟨false,162847080⟩,⟨false,163763291⟩⟩, ⟨⟨true,16621535⟩,⟨true,16499697⟩⟩,
        ⟨⟨false,1698443⟩,⟨false,1714345⟩⟩, ⟨⟨true,179198⟩,⟨true,177125⟩⟩,
        ⟨⟨false,18658⟩,⟨false,18954⟩⟩, ⟨⟨true,2042⟩,⟨true,1966⟩⟩,
        ⟨⟨false,190⟩,⟨false,242⟩⟩, ⟨⟨true,52⟩,⟨true,2⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,2826888924651⟩,⟨false,2828167566264⟩⟩, [
        ⟨⟨false,2817831364482⟩,⟨false,2819109730926⟩⟩,
        ⟨⟨true,207947586210⟩,⟨true,207589136442⟩⟩,
        ⟨⟨false,18047404440⟩,⟨false,18100603941⟩⟩, ⟨⟨true,1695535625⟩,⟨true,1688315522⟩⟩,
        ⟨⟨false,164821939⟩,⟨false,165775454⟩⟩, ⟨⟨true,16676680⟩,⟨true,16552611⟩⟩,
        ⟨⟨false,1696344⟩,⟨false,1712380⟩⟩, ⟨⟨true,178606⟩,⟨true,176493⟩⟩,
        ⟨⟨false,18554⟩,⟨false,18895⟩⟩, ⟨⟨true,2062⟩,⟨true,1939⟩⟩,
        ⟨⟨false,172⟩,⟨false,272⟩⟩, ⟨⟨true,84⟩,⟨false,14⟩⟩], [
        ⟨⟨false,2826888924651⟩,⟨false,2828167566264⟩⟩,
        ⟨⟨true,208796256907⟩,⟨true,208436551199⟩⟩,
        ⟨⟨false,18130142275⟩,⟨false,18183591500⟩⟩, ⟨⟨true,1703884698⟩,⟨true,1696625541⟩⟩,
        ⟨⟨false,165673672⟩,⟨false,166632764⟩⟩, ⟨⟨true,16766084⟩,⟨true,16641254⟩⟩,
        ⟨⟨false,1705679⟩,⟨false,1721820⟩⟩, ⟨⟨true,179613⟩,⟨true,177484⟩⟩,
        ⟨⟨false,18659⟩,⟨false,19003⟩⟩, ⟨⟨true,2074⟩,⟨true,1950⟩⟩,
        ⟨⟨false,174⟩,⟨false,274⟩⟩, ⟨⟨true,84⟩,⟨false,14⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,3180618544062⟩,⟨false,3182030509078⟩⟩, [
        ⟨⟨false,3171409551118⟩,⟨false,3172821663052⟩⟩,
        ⟨⟨true,199459477789⟩,⟨true,199066855443⟩⟩,
        ⟨⟨false,18348922144⟩,⟨false,18403691198⟩⟩, ⟨⟨true,1683053734⟩,⟨true,1675737221⟩⟩,
        ⟨⟨false,165382770⟩,⟨false,166342809⟩⟩, ⟨⟨true,16650186⟩,⟨true,16525647⟩⟩,
        ⟨⟨false,1697622⟩,⟨false,1713728⟩⟩, ⟨⟨true,178560⟩,⟨true,176399⟩⟩,
        ⟨⟨false,18539⟩,⟨false,18928⟩⟩, ⟨⟨true,2078⟩,⟨true,1907⟩⟩,
        ⟨⟨false,156⟩,⟨false,304⟩⟩, ⟨⟨true,100⟩,⟨false,46⟩⟩], [
        ⟨⟨false,3180618544062⟩,⟨false,3182030509078⟩⟩,
        ⟨⟨true,200301867471⟩,⟨true,199908014470⟩⟩,
        ⟨⟨false,18431942423⟩,⟨false,18486960730⟩⟩, ⟨⟨true,1691389484⟩,⟨true,1684033821⟩⟩,
        ⟨⟨false,166235154⟩,⟨false,167200782⟩⟩, ⟨⟨true,16739559⟩,⟨true,16614257⟩⟩,
        ⟨⟨false,1706959⟩,⟨false,1723169⟩⟩, ⟨⟨true,179567⟩,⟨true,177390⟩⟩,
        ⟨⟨false,18644⟩,⟨false,19036⟩⟩, ⟨⟨true,2090⟩,⟨true,1918⟩⟩,
        ⟨⟨false,158⟩,⟨false,306⟩⟩, ⟨⟨true,100⟩,⟨false,46⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,3306909809313⟩,⟨false,3308409383179⟩⟩, [
        ⟨⟨false,3297248338765⟩,⟨false,3298748704683⟩⟩,
        ⟨⟨true,189017675965⟩,⟨true,188611646546⟩⟩,
        ⟨⟨false,19250364241⟩,⟨false,19307101875⟩⟩, ⟨⟨true,1602198204⟩,⟨true,1594653401⟩⟩,
        ⟨⟨false,172892871⟩,⟨false,173880278⟩⟩, ⟨⟨true,15930837⟩,⟨true,15802730⟩⟩,
        ⟨⟨false,1768365⟩,⟨false,1784960⟩⟩, ⟨⟨true,171457⟩,⟨true,169208⟩⟩,
        ⟨⟨false,19246⟩,⟨false,19687⟩⟩, ⟨⟨true,2025⟩,⟨true,1805⟩⟩,
        ⟨⟨false,144⟩,⟨false,340⟩⟩, ⟨⟨true,116⟩,⟨false,78⟩⟩], [
        ⟨⟨false,3306909809313⟩,⟨false,3308409383179⟩⟩,
        ⟨⟨true,189819484622⟩,⟨true,189412236401⟩⟩,
        ⟨⟨false,19337155219⟩,⟨false,19394142264⟩⟩, ⟨⟨true,1610172569⟩,⟨true,1602588464⟩⟩,
        ⟨⟨false,173780805⟩,⟨false,174773871⟩⟩, ⟨⟨true,16016636⟩,⟨true,15887749⟩⟩,
        ⟨⟨false,1778069⟩,⟨false,1794770⟩⟩, ⟨⟨true,172426⟩,⟨true,170157⟩⟩,
        ⟨⟨false,19354⟩,⟨false,19800⟩⟩, ⟨⟨true,2036⟩,⟨true,1816⟩⟩,
        ⟨⟨false,146⟩,⟨false,342⟩⟩, ⟨⟨true,116⟩,⟨false,78⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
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
        (hz : (⟨⟨true,481036337152⟩,⟨true,463856467968⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 1 bands d0 d1 θ :=
    enclose (p := 1) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,481036337152⟩,⟨true,463856467968⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z24B0
