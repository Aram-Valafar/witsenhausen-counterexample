import Discharge.CalEarly.P1Z23D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z23B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P1Z23D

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

private def midA : Iv := ⟨⟨false,7190998506343⟩,⟨false,7194259787477⟩⟩
private def halfA : Iv := ⟨⟨false,3665149966437⟩,⟨false,3665189515491⟩⟩
private def midB : Iv := ⟨⟨false,14651933286670⟩,⟨false,14655312054127⟩⟩
private def halfB : Iv := ⟨⟨false,3795784813886⟩,⟨false,3795862751164⟩⟩
private def midDiff : Iv := ⟨⟨true,7461052266653⟩,⟨true,7460934780325⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3705860452806⟩,⟨true,3705798013387⟩⟩,
    ⟨⟨false,128641155180⟩,⟨false,128641245526⟩⟩, ⟨⟨false,432355434⟩,⟨false,432539392⟩⟩,
    ⟨⟨true,20284481⟩,⟨true,20282446⟩⟩, ⟨⟨true,481112⟩,⟨true,480934⟩⟩,
    ⟨⟨false,23912⟩,⟨false,23922⟩⟩, ⟨⟨false,526⟩,⟨false,530⟩⟩, ⟨⟨true,16⟩,⟨true,14⟩⟩,
    ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3705795940800⟩,⟨false,3705862580717⟩⟩,
    ⟨⟨false,129396759991⟩,⟨false,129397459277⟩⟩, ⟨⟨false,816828712⟩,⟨false,816988056⟩⟩,
    ⟨⟨true,15735941⟩,⟨true,15734272⟩⟩, ⟨⟨true,772427⟩,⟨true,772318⟩⟩,
    ⟨⟨false,15019⟩,⟨false,15026⟩⟩, ⟨⟨false,812⟩,⟨false,815⟩⟩, ⟨⟨true,10⟩,⟨true,8⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,931587997104⟩,⟨false,931887671945⟩⟩, [
        ⟨⟨false,927779616398⟩,⟨false,928084539049⟩⟩,
        ⟨⟨true,82560669081⟩,⟨true,82473011603⟩⟩, ⟨⟨false,7586186436⟩,⟨false,7601704126⟩⟩,
        ⟨⟨true,721599349⟩,⟨true,719280893⟩⟩, ⟨⟨false,70000866⟩,⟨false,70321890⟩⟩,
        ⟨⟨true,7006729⟩,⟨true,6963985⟩⟩, ⟨⟨false,705590⟩,⟨false,711176⟩⟩,
        ⟨⟨true,73312⟩,⟨true,72569⟩⟩, ⟨⟨false,7544⟩,⟨false,7668⟩⟩, ⟨⟨true,827⟩,⟨true,775⟩⟩,
        ⟨⟨false,62⟩,⟨false,111⟩⟩, ⟨⟨true,38⟩,⟨false,11⟩⟩], [
        ⟨⟨false,931587997104⟩,⟨false,931887671945⟩⟩,
        ⟨⟨true,82921894948⟩,⟨true,82833974824⟩⟩, ⟨⟨false,7621319326⟩,⟨false,7636909960⟩⟩,
        ⟨⟨true,725107428⟩,⟨true,722776433⟩⟩, ⟨⟨false,70355077⟩,⟨false,70677965⟩⟩,
        ⟨⟨true,7043431⟩,⟨true,7000428⟩⟩, ⟨⟨false,709387⟩,⟨false,715008⟩⟩,
        ⟨⟨true,73716⟩,⟨true,72969⟩⟩, ⟨⟨false,7588⟩,⟨false,7711⟩⟩, ⟨⟨true,831⟩,⟨true,780⟩⟩,
        ⟨⟨false,63⟩,⟨false,111⟩⟩, ⟨⟨true,38⟩,⟨false,11⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1606759184636⟩,⟨false,1607139360232⟩⟩, [
        ⟨⟨false,1602523836133⟩,⟨false,1602909706702⟩⟩,
        ⟨⟨true,103763474678⟩,⟨true,103624521271⟩⟩, ⟨⟨false,8436880227⟩,⟨false,8457081665⟩⟩,
        ⟨⟨true,759946548⟩,⟨true,757287362⟩⟩, ⟨⟨false,71799852⟩,⟨false,72144753⟩⟩,
        ⟨⟨true,7096714⟩,⟨true,7052298⟩⟩, ⟨⟨false,710019⟩,⟨false,715756⟩⟩,
        ⟨⟨true,73572⟩,⟨true,72780⟩⟩, ⟨⟨false,7537⟩,⟨false,7709⟩⟩, ⟨⟨true,859⟩,⟨true,759⟩⟩,
        ⟨⟨false,46⟩,⟨false,143⟩⟩, ⟨⟨true,70⟩,⟨false,27⟩⟩], [
        ⟨⟨false,1606759184636⟩,⟨false,1607139360232⟩⟩,
        ⟨⟨true,104143831280⟩,⟨true,104004552812⟩⟩, ⟨⟨false,8472915800⟩,⟨false,8493196863⟩⟩,
        ⟨⟨true,763499503⟩,⟨true,760827232⟩⟩, ⟨⟨false,72156296⟩,⟨false,72503099⟩⟩,
        ⟨⟨true,7133533⟩,⟨true,7088855⟩⟩, ⟨⟨false,713822⟩,⟨false,719595⟩⟩,
        ⟨⟨true,73977⟩,⟨true,73180⟩⟩, ⟨⟨false,7581⟩,⟨false,7752⟩⟩, ⟨⟨true,863⟩,⟨true,764⟩⟩,
        ⟨⟨false,47⟩,⟨false,143⟩⟩, ⟨⟨true,70⟩,⟨false,27⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2045025481149⟩,⟨false,2045465527889⟩⟩, [
        ⟨⟨false,2040573450736⟩,⟨false,2041019575640⟩⟩,
        ⟨⟨true,92138412298⟩,⟨true,91965144637⟩⟩, ⟨⟨false,8868647896⟩,⟨false,8890853710⟩⟩,
        ⟨⟨true,741600319⟩,⟨true,738800289⟩⟩, ⟨⟨false,72638153⟩,⟨false,72992781⟩⟩,
        ⟨⟨true,7056655⟩,⟨true,7011544⟩⟩, ⟨⟨false,711975⟩,⟨false,717796⟩⟩,
        ⟨⟨true,73492⟩,⟨true,72652⟩⟩, ⟨⟨false,7524⟩,⟨false,7744⟩⟩, ⟨⟨true,875⟩,⟨true,727⟩⟩,
        ⟨⟨false,30⟩,⟨false,175⟩⟩, ⟨⟨true,86⟩,⟨false,59⟩⟩], [
        ⟨⟨false,2045025481149⟩,⟨false,2045465527889⟩⟩,
        ⟨⟨true,92509535193⟩,⟨true,92335983170⟩⟩, ⟨⟨false,8905104301⟩,⟨false,8927391736⟩⟩,
        ⟨⟨true,745133147⟩,⟨true,742319859⟩⟩, ⟨⟨false,72995590⟩,⟨false,73352132⟩⟩,
        ⟨⟨true,7093422⟩,⟨true,7048052⟩⟩, ⟨⟨false,715783⟩,⟨false,721637⟩⟩,
        ⟨⟨true,73897⟩,⟨true,73052⟩⟩, ⟨⟨false,7568⟩,⟨false,7787⟩⟩, ⟨⟨true,879⟩,⟨true,732⟩⟩,
        ⟨⟨false,31⟩,⟨false,175⟩⟩, ⟨⟨true,86⟩,⟨false,59⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2299821737715⟩,⟨false,2300358501379⟩⟩, [
        ⟨⟨false,2294416167146⟩,⟨false,2294960093272⟩⟩,
        ⟨⟨true,70596010792⟩,⟨true,70397247169⟩⟩, ⟨⟨false,10768827930⟩,⟨false,10794441417⟩⟩,
        ⟨⟨true,567886801⟩,⟨true,564656604⟩⟩, ⟨⟨false,89032108⟩,⟨false,89446128⟩⟩,
        ⟨⟨true,5466109⟩,⟨true,5413045⟩⟩, ⟨⟨false,869936⟩,⟨false,876825⟩⟩,
        ⟨⟨true,57503⟩,⟨true,56504⟩⟩, ⟨⟨false,9153⟩,⟨false,9428⟩⟩, ⟨⟨true,728⟩,⟨true,531⟩⟩,
        ⟨⟨false,27⟩,⟨false,220⟩⟩, ⟨⟨true,102⟩,⟨false,91⟩⟩], [
        ⟨⟨false,2299821737715⟩,⟨false,2300358501379⟩⟩,
        ⟨⟨true,70879947438⟩,⟨true,70680944152⟩⟩, ⟨⟨false,10813517754⟩,⟨false,10839209354⟩⟩,
        ⟨⟨true,570620952⟩,⟨true,567376304⟩⟩, ⟨⟨false,89468861⟩,⟨false,89885076⟩⟩,
        ⟨⟨true,5494842⟩,⟨true,5441476⟩⟩, ⟨⟨false,874574⟩,⟨false,881498⟩⟩,
        ⟨⟨true,57824⟩,⟨true,56815⟩⟩, ⟨⟨false,9204⟩,⟨false,9480⟩⟩, ⟨⟨true,730⟩,⟨true,535⟩⟩,
        ⟨⟨false,28⟩,⟨false,220⟩⟩, ⟨⟨true,102⟩,⟨false,91⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
    ⟨true, ⟨⟨false,1945210948077⟩,⟨false,1946190822739⟩⟩, [
        ⟨⟨false,1936793994823⟩,⟨false,1937773849683⟩⟩,
        ⟨⟨true,177694405559⟩,⟨true,177429578910⟩⟩,
        ⟨⟨false,16770774166⟩,⟨false,16815784684⟩⟩, ⟨⟨true,1635401130⟩,⟨true,1628781327⟩⟩,
        ⟨⟨false,161865522⟩,⟨false,162776861⟩⟩, ⟨⟨true,16518510⟩,⟨true,16397358⟩⟩,
        ⟨⟨false,1687658⟩,⟨false,1703459⟩⟩, ⟨⟨true,178037⟩,⟨true,175978⟩⟩,
        ⟨⟨false,18537⟩,⟨false,18829⟩⟩, ⟨⟨true,2028⟩,⟨true,1954⟩⟩,
        ⟨⟨false,188⟩,⟨false,240⟩⟩, ⟨⟨true,51⟩,⟨true,2⟩⟩], [
        ⟨⟨false,1945210948077⟩,⟨false,1946190822739⟩⟩,
        ⟨⟨true,178513075740⟩,⟨true,178247120756⟩⟩,
        ⟨⟨false,16852028474⟩,⟨false,16897276072⟩⟩, ⟨⟨true,1643671277⟩,⟨true,1637013428⟩⟩,
        ⟨⟨false,162712882⟩,⟨false,163629737⟩⟩, ⟨⟨true,16607640⟩,⟨true,16485734⟩⟩,
        ⟨⟨false,1696973⟩,⟨false,1712879⟩⟩, ⟨⟨true,179039⟩,⟨true,176970⟩⟩,
        ⟨⟨false,18641⟩,⟨false,18937⟩⟩, ⟨⟨true,2039⟩,⟨true,1965⟩⟩,
        ⟨⟨false,190⟩,⟨false,241⟩⟩, ⟨⟨true,52⟩,⟨true,2⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,2825282434675⟩,⟨false,2826559626639⟩⟩, [
        ⟨⟨false,2816231572387⟩,⟨false,2817508542660⟩⟩,
        ⟨⟨true,207806100979⟩,⟨true,207447306779⟩⟩,
        ⟨⟨false,18033964385⟩,⟨false,18087212920⟩⟩, ⟨⟨true,1694214294⟩,⟨true,1686988269⟩⟩,
        ⟨⟨false,164687198⟩,⟨false,165641377⟩⟩, ⟨⟨true,16662800⟩,⟨true,16538658⟩⟩,
        ⟨⟨false,1694880⟩,⟨false,1710920⟩⟩, ⟨⟨true,178451⟩,⟨true,176336⟩⟩,
        ⟨⟨false,18538⟩,⟨false,18878⟩⟩, ⟨⟨true,2060⟩,⟨true,1938⟩⟩,
        ⟨⟨false,172⟩,⟨false,272⟩⟩, ⟨⟨true,83⟩,⟨false,14⟩⟩], [
        ⟨⟨false,2825282434675⟩,⟨false,2826559626639⟩⟩,
        ⟨⟨true,208654105979⟩,⟨true,208294059443⟩⟩,
        ⟨⟨false,18116634963⟩,⟨false,18170132961⟩⟩, ⟨⟨true,1702556380⟩,⟨true,1695291316⟩⟩,
        ⟨⟨false,165538192⟩,⟨false,166497965⟩⟩, ⟨⟨true,16752124⟩,⟨true,16627224⟩⟩,
        ⟨⟨false,1704206⟩,⟨false,1720350⟩⟩, ⟨⟨true,179454⟩,⟨true,177328⟩⟩,
        ⟨⟨false,18642⟩,⟨false,18986⟩⟩, ⟨⟨true,2071⟩,⟨true,1949⟩⟩,
        ⟨⟨false,174⟩,⟨false,273⟩⟩, ⟨⟨true,84⟩,⟨false,14⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,3179081106657⟩,⟨false,3180491544001⟩⟩, [
        ⟨⟨false,3169878761544⟩,⟨false,3171289401274⟩⟩,
        ⟨⟨true,199315603072⟩,⟨true,198922552106⟩⟩,
        ⟨⟨false,18335578011⟩,⟨false,18390400386⟩⟩, ⟨⟨true,1681728205⟩,⟨true,1674405527⟩⟩,
        ⟨⟨false,165248222⟩,⟨false,166208942⟩⟩, ⟨⟨true,16636297⟩,⟨true,16511685⟩⟩,
        ⟨⟨false,1696158⟩,⟨false,1712268⟩⟩, ⟨⟨true,178405⟩,⟨true,176242⟩⟩,
        ⟨⟨false,18523⟩,⟨false,18911⟩⟩, ⟨⟨true,2076⟩,⟨true,1906⟩⟩,
        ⟨⟨false,156⟩,⟨false,304⟩⟩, ⟨⟨true,99⟩,⟨false,46⟩⟩], [
        ⟨⟨false,3179081106657⟩,⟨false,3180491544001⟩⟩,
        ⟨⟨true,200157324876⟩,⟨true,199763046899⟩⟩,
        ⟨⟨false,18418531139⟩,⟨false,18473602496⟩⟩, ⟨⟨true,1690056961⟩,⟨true,1682695151⟩⟩,
        ⟨⟨false,166099866⟩,⟨false,167066189⟩⟩, ⟨⟨true,16725590⟩,⟨true,16600216⟩⟩,
        ⟨⟨false,1705486⟩,⟨false,1721699⟩⟩, ⟨⟨true,179408⟩,⟨true,177234⟩⟩,
        ⟨⟨false,18627⟩,⟨false,19019⟩⟩, ⟨⟨true,2087⟩,⟨true,1917⟩⟩,
        ⟨⟨false,158⟩,⟨false,305⟩⟩, ⟨⟨true,100⟩,⟨false,46⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,3305455862084⟩,⟨false,3306953923321⟩⟩, [
        ⟨⟨false,3295800724660⟩,⟨false,3297299636214⟩⟩,
        ⟨⟨true,188866745420⟩,⟨true,188460248457⟩⟩,
        ⟨⟨false,19237642336⟩,⟨false,19294439365⟩⟩, ⟨⟨true,1600815827⟩,⟨true,1593264088⟩⟩,
        ⟨⟨false,172763676⟩,⟨false,173751862⟩⟩, ⟨⟨true,15916429⟩,⟨true,15788240⟩⟩,
        ⟨⟨false,1766951⟩,⟨false,1783553⟩⟩, ⟨⟨true,171297⟩,⟨true,169043⟩⟩,
        ⟨⟨false,19231⟩,⟨false,19670⟩⟩, ⟨⟨true,2023⟩,⟨true,1804⟩⟩,
        ⟨⟨false,144⟩,⟨false,340⟩⟩, ⟨⟨true,115⟩,⟨false,78⟩⟩], [
        ⟨⟨false,3305455862084⟩,⟨false,3306953923321⟩⟩,
        ⟨⟨true,189667857454⟩,⟨true,189260145457⟩⟩,
        ⟨⟨false,19324368867⟩,⟨false,19381415037⟩⟩, ⟨⟨true,1608782933⟩,⟨true,1601191917⟩⟩,
        ⟨⟨false,173650899⟩,⟨false,174644756⟩⟩, ⟨⟨true,16002144⟩,⟨true,15873177⟩⟩,
        ⟨⟨false,1776647⟩,⟨false,1793354⟩⟩, ⟨⟨true,172262⟩,⟨true,169998⟩⟩,
        ⟨⟨false,19338⟩,⟨false,19783⟩⟩, ⟨⟨true,2033⟩,⟨true,1815⟩⟩,
        ⟨⟨false,146⟩,⟨false,341⟩⟩, ⟨⟨true,116⟩,⟨false,78⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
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
        (hz : (⟨⟨true,515396075520⟩,⟨true,498216206336⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 1 bands d0 d1 θ :=
    enclose (p := 1) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,515396075520⟩,⟨true,498216206336⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z23B0
