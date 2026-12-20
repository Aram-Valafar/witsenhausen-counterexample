import Discharge.CalEarly.P1Z35D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z35B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P1Z35D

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

private def midA : Iv := ⟨⟨false,7269230609328⟩,⟨false,7272491059410⟩⟩
private def halfA : Iv := ⟨⟨false,3666079664726⟩,⟨false,3666118794884⟩⟩
private def midB : Iv := ⟨⟨false,14732947466553⟩,⟨false,14736324594507⟩⟩
private def halfB : Iv := ⟨⟨false,3797637192494⟩,⟨false,3797714740218⟩⟩
private def midDiff : Iv := ⟨⟨true,7463833535100⟩,⟨true,7463716857223⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3707363374186⟩,⟨true,3707300531301⟩⟩,
    ⟨⟨false,128643161062⟩,⟨false,128643247962⟩⟩, ⟨⟨false,436766862⟩,⟨false,436950524⟩⟩,
    ⟨⟨true,20236226⟩,⟨true,20234202⟩⟩, ⟨⟨true,485231⟩,⟨true,485055⟩⟩,
    ⟨⟨false,23804⟩,⟨false,23813⟩⟩, ⟨⟨false,530⟩,⟨false,534⟩⟩, ⟨⟨true,16⟩,⟨true,14⟩⟩,
    ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3707300189961⟩,⟨false,3707363770844⟩⟩,
    ⟨⟨false,129413125865⟩,⟨false,129413816213⟩⟩, ⟨⟨false,820650817⟩,⟨false,820809998⟩⟩,
    ⟨⟨true,15696247⟩,⟨true,15694595⟩⟩, ⟨⟨true,774900⟩,⟨true,774792⟩⟩,
    ⟨⟨false,14953⟩,⟨false,14960⟩⟩, ⟨⟨false,816⟩,⟨false,819⟩⟩, ⟨⟨true,10⟩,⟨true,8⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,938436776841⟩,⟨false,938737971225⟩⟩, [
        ⟨⟨false,934598491016⟩,⟨false,934905020700⟩⟩,
        ⟨⟨true,83189355125⟩,⟨true,83100465081⟩⟩, ⟨⟨false,7645656998⟩,⟨false,7661390325⟩⟩,
        ⟨⟨true,727412839⟩,⟨true,725063047⟩⟩, ⟨⟨false,70575301⟩,⟨false,70900555⟩⟩,
        ⟨⟨true,7065384⟩,⟨true,7022091⟩⟩, ⟨⟨false,711556⟩,⟨false,717215⟩⟩,
        ⟨⟨true,73941⟩,⟨true,73187⟩⟩, ⟨⟨false,7609⟩,⟨false,7735⟩⟩, ⟨⟨true,833⟩,⟨true,782⟩⟩,
        ⟨⟨false,63⟩,⟨false,113⟩⟩, ⟨⟨true,38⟩,⟨false,11⟩⟩], [
        ⟨⟨false,938436776841⟩,⟨false,938737971225⟩⟩,
        ⟨⟨true,83553488596⟩,⟨true,83464333133⟩⟩, ⟨⟨false,7681078492⟩,⟨false,7696885604⟩⟩,
        ⟨⟨true,730950260⟩,⟨true,728587782⟩⟩, ⟨⟨false,70932511⟩,⟨false,71259652⟩⟩,
        ⟨⟨true,7102397⟩,⟨true,7058846⟩⟩, ⟨⟨false,715386⟩,⟨false,721077⟩⟩,
        ⟨⟨true,74353⟩,⟨true,73589⟩⟩, ⟨⟨false,7653⟩,⟨false,7778⟩⟩, ⟨⟨true,838⟩,⟨true,787⟩⟩,
        ⟨⟨false,64⟩,⟨false,113⟩⟩, ⟨⟨true,38⟩,⟨false,11⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1615345573339⟩,⟨false,1615728235010⟩⟩, [
        ⟨⟨false,1611078723142⟩,⟨false,1611467073773⟩⟩,
        ⟨⟨true,104464960448⟩,⟨true,104324240638⟩⟩, ⟨⟨false,8499615586⟩,⟨false,8520072514⟩⟩,
        ⟨⟨true,765918857⟩,⟨true,763225576⟩⟩, ⟨⟨false,72382021⟩,⟨false,72731338⟩⟩,
        ⟨⟨true,7155774⟩,⟨true,7110796⟩⟩, ⟨⟨false,716005⟩,⟨false,721815⟩⟩,
        ⟨⟨true,74202⟩,⟨true,73398⟩⟩, ⟨⟨false,7602⟩,⟨false,7776⟩⟩, ⟨⟨true,865⟩,⟨true,766⟩⟩,
        ⟨⟨false,47⟩,⟨false,145⟩⟩, ⟨⟨true,70⟩,⟨false,27⟩⟩], [
        ⟨⟨false,1615345573339⟩,⟨false,1615728235010⟩⟩,
        ⟨⟨true,104848303672⟩,⟨true,104707255530⟩⟩, ⟨⟨false,8535943644⟩,⟨false,8556481106⟩⟩,
        ⟨⟨true,769501352⟩,⟨true,766794839⟩⟩, ⟨⟨false,72741471⟩,⟨false,73092716⟩⟩,
        ⟨⟨true,7192904⟩,⟨true,7147666⟩⟩, ⟨⟨false,719841⟩,⟨false,725683⟩⟩,
        ⟨⟨true,74614⟩,⟨true,73801⟩⟩, ⟨⟨false,7646⟩,⟨false,7819⟩⟩, ⟨⟨true,870⟩,⟨true,771⟩⟩,
        ⟨⟨false,48⟩,⟨false,145⟩⟩, ⟨⟨true,70⟩,⟨false,27⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2052631662561⟩,⟨false,2053074709344⟩⟩, [
        ⟨⟨false,2048148926292⟩,⟨false,2048598049898⟩⟩,
        ⟨⟨true,92877475749⟩,⟨true,92702293601⟩⟩, ⟨⟨false,8929787720⟩,⟨false,8952249187⟩⟩,
        ⟨⟨true,747645711⟩,⟨true,744811742⟩⟩, ⟨⟨false,73216818⟩,⟨false,73575840⟩⟩,
        ⟨⟨true,7115888⟩,⟨true,7070217⟩⟩, ⟨⟨false,717954⟩,⟨false,723846⟩⟩,
        ⟨⟨true,74123⟩,⟨true,73270⟩⟩, ⟨⟨false,7589⟩,⟨false,7811⟩⟩, ⟨⟨true,881⟩,⟨true,734⟩⟩,
        ⟨⟨false,31⟩,⟨false,177⟩⟩, ⟨⟨true,86⟩,⟨false,59⟩⟩], [
        ⟨⟨false,2052631662561⟩,⟨false,2053074709344⟩⟩,
        ⟨⟨true,93251621935⟩,⟨true,93076152021⟩⟩, ⟨⟨false,8966534855⟩,⟨false,8989078846⟩⟩,
        ⟨⟨true,751208168⟩,⟨true,748360788⟩⟩, ⟨⟨false,73577256⟩,⟨false,73938220⟩⟩,
        ⟨⟨true,7152969⟩,⟨true,7107036⟩⟩, ⟨⟨false,721792⟩,⟨false,727717⟩⟩,
        ⟨⟨true,74535⟩,⟨true,73673⟩⟩, ⟨⟨false,7633⟩,⟨false,7854⟩⟩, ⟨⟨true,886⟩,⟨true,739⟩⟩,
        ⟨⟨false,32⟩,⟨false,177⟩⟩, ⟨⟨true,86⟩,⟨false,59⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2305624263926⟩,⟨false,2306163809841⟩⟩, [
        ⟨⟨false,2300195200971⟩,⟨false,2300741910468⟩⟩,
        ⟨⟨true,71493061046⟩,⟨true,71292463872⟩⟩, ⟨⟨false,10815573384⟩,⟨false,10841437938⟩⟩,
        ⟨⟨true,575284965⟩,⟨true,572022278⟩⟩, ⟨⟨false,89480140⟩,⟨false,89898271⟩⟩,
        ⟨⟨true,5538258⟩,⟨true,5484668⟩⟩, ⟨⟨false,874616⟩,⟨false,881565⟩⟩,
        ⟨⟨true,58269⟩,⟨true,57254⟩⟩, ⟨⟨false,9203⟩,⟨false,9481⟩⟩, ⟨⟨true,735⟩,⟨true,539⟩⟩,
        ⟨⟨false,28⟩,⟨false,222⟩⟩, ⟨⟨true,102⟩,⟨false,91⟩⟩], [
        ⟨⟨false,2305624263926⟩,⟨false,2306163809841⟩⟩,
        ⟨⟨true,71780699487⟩,⟨true,71579858974⟩⟩, ⟨⟨false,10860488360⟩,⟨false,10886431985⟩⟩,
        ⟨⟨true,578055226⟩,⟨true,574777941⟩⟩, ⟨⟨false,89919234⟩,⟨false,90339593⟩⟩,
        ⟨⟨true,5567368⟩,⟨true,5513480⟩⟩, ⟨⟨false,879273⟩,⟨false,886263⟩⟩,
        ⟨⟨true,58598⟩,⟨true,57571⟩⟩, ⟨⟨false,9255⟩,⟨false,9532⟩⟩, ⟨⟨true,739⟩,⟨true,543⟩⟩,
        ⟨⟨false,29⟩,⟨false,222⟩⟩, ⟨⟨true,102⟩,⟨false,91⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
    ⟨true, ⟨⟨false,1961812168705⟩,⟨false,1962805779698⟩⟩, [
        ⟨⟨false,1953317323974⟩,⟨false,1954310359939⟩⟩,
        ⟨⟨true,179278199819⟩,⟨true,179015670708⟩⟩,
        ⟨⟨false,16926947793⟩,⟨false,16971482186⟩⟩, ⟨⟨true,1651051645⟩,⟨true,1644496908⟩⟩,
        ⟨⟨false,163476158⟩,⟨false,164379734⟩⟩, ⟨⟨true,16685253⟩,⟨true,16564963⟩⟩,
        ⟨⟨false,1705319⟩,⟨false,1721031⟩⟩, ⟨⟨true,179909⟩,⟨true,177860⟩⟩,
        ⟨⟨false,18738⟩,⟨false,19032⟩⟩, ⟨⟨true,2049⟩,⟨true,1975⟩⟩,
        ⟨⟨false,191⟩,⟨false,243⟩⟩, ⟨⟨true,52⟩,⟨true,2⟩⟩], [
        ⟨⟨false,1961812168705⟩,⟨false,1962805779698⟩⟩,
        ⟨⟨true,180104752986⟩,⟨true,179841054557⟩⟩,
        ⟨⟨false,17009006140⟩,⟨false,17053780711⟩⟩, ⟨⟨true,1659405742⟩,⟨true,1652812708⟩⟩,
        ⟨⟨false,164332342⟩,⟨false,165241452⟩⟩, ⟨⟨true,16775326⟩,⟨true,16654281⟩⟩,
        ⟨⟨false,1714736⟩,⟨false,1730552⟩⟩, ⟨⟨true,180926⟩,⟨true,178860⟩⟩,
        ⟨⟨false,18845⟩,⟨false,19143⟩⟩, ⟨⟨true,2061⟩,⟨true,1987⟩⟩,
        ⟨⟨false,194⟩,⟨false,243⟩⟩, ⟨⟨true,52⟩,⟨true,2⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,2844646856042⟩,⟨false,2845941566729⟩⟩, [
        ⟨⟨false,2835515203240⟩,⟨false,2836809045414⟩⟩,
        ⟨⟨true,209512226328⟩,⟨true,209157591134⟩⟩,
        ⟨⟨false,18196082583⟩,⟨false,18248737557⟩⟩, ⟨⟨true,1710156034⟩,⟨true,1703001853⟩⟩,
        ⟨⟨false,166313234⟩,⟨false,167259274⟩⟩, ⟨⟨true,16830336⟩,⟨true,16707075⟩⟩,
        ⟨⟨false,1712586⟩,⟨false,1728535⟩⟩, ⟨⟨true,180325⟩,⟨true,178222⟩⟩,
        ⟨⟨false,18739⟩,⟨false,19081⟩⟩, ⟨⟨true,2081⟩,⟨true,1959⟩⟩,
        ⟨⟨false,175⟩,⟨false,275⟩⟩, ⟨⟨true,84⟩,⟨false,14⟩⟩], [
        ⟨⟨false,2844646856042⟩,⟨false,2845941566729⟩⟩,
        ⟨⟨true,210368263108⟩,⟨true,210012331836⟩⟩,
        ⟨⟨false,18279564765⟩,⟨false,18332472396⟩⟩, ⟨⟨true,1718582474⟩,⟨true,1711389002⟩⟩,
        ⟨⟨false,167173077⟩,⟨false,168124720⟩⟩, ⟨⟨true,16920604⟩,⟨true,16796584⟩⟩,
        ⟨⟨false,1722011⟩,⟨false,1738067⟩⟩, ⟨⟨true,181343⟩,⟨true,179222⟩⟩,
        ⟨⟨false,18846⟩,⟨false,19192⟩⟩, ⟨⟨true,2093⟩,⟨true,1971⟩⟩,
        ⟨⟨false,178⟩,⟨false,275⟩⟩, ⟨⟨true,84⟩,⟨false,14⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,3197617509823⟩,⟨false,3199046404045⟩⟩, [
        ⟨⟨false,3188334973935⟩,⟨false,3189763399861⟩⟩,
        ⟨⟨true,201050368136⟩,⟨true,200662484188⟩⟩,
        ⟨⟨false,18496546685⟩,⟨false,18550724505⟩⟩, ⟨⟨true,1697720221⟩,⟨true,1690472330⟩⟩,
        ⟨⟨false,166871941⟩,⟨false,167824351⟩⟩, ⟨⟨true,16803946⟩,⟨true,16680219⟩⟩,
        ⟨⟨false,1713858⟩,⟨false,1729876⟩⟩, ⟨⟨true,180279⟩,⟨true,178128⟩⟩,
        ⟨⟨false,18724⟩,⟨false,19114⟩⟩, ⟨⟨true,2097⟩,⟨true,1927⟩⟩,
        ⟨⟨false,159⟩,⟨false,307⟩⟩, ⟨⟨true,100⟩,⟨false,46⟩⟩], [
        ⟨⟨false,3197617509823⟩,⟨false,3199046404045⟩⟩,
        ⟨⟨true,201900147887⟩,⟨true,201510992622⟩⟩,
        ⟨⟨false,18580310311⟩,⟨false,18634740115⟩⟩, ⟨⟨true,1706133388⟩,⟨true,1698846114⟩⟩,
        ⟨⟨false,167732435⟩,⟨false,168690453⟩⟩, ⟨⟨true,16894179⟩,⟨true,16769697⟩⟩,
        ⟨⟨false,1723287⟩,⟨false,1739411⟩⟩, ⟨⟨true,181297⟩,⟨true,179128⟩⟩,
        ⟨⟨false,18831⟩,⟨false,19225⟩⟩, ⟨⟨true,2109⟩,⟨true,1939⟩⟩,
        ⟨⟨false,162⟩,⟨false,307⟩⟩, ⟨⟨true,100⟩,⟨false,46⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,3322993335352⟩,⟨false,3324509672961⟩⟩, [
        ⟨⟨false,3313261771255⟩,⟨false,3314778255155⟩⟩,
        ⟨⟨true,190685917673⟩,⟨true,190285051919⟩⟩,
        ⟨⟨false,19391168508⟩,⟨false,19447248603⟩⟩, ⟨⟨true,1617487708⟩,⟨true,1610019920⟩⟩,
        ⟨⟨false,174323348⟩,⟨false,175302083⟩⟩, ⟨⟨true,16090275⟩,⟨true,15963110⟩⟩,
        ⟨⟨false,1784038⟩,⟨false,1800531⟩⟩, ⟨⟨true,173234⟩,⟨true,170992⟩⟩,
        ⟨⟨false,19425⟩,⟨false,19867⟩⟩, ⟨⟨true,2045⟩,⟨true,1826⟩⟩,
        ⟨⟨false,147⟩,⟨false,343⟩⟩, ⟨⟨true,116⟩,⟨false,78⟩⟩], [
        ⟨⟨false,3322993335352⟩,⟨false,3324509672961⟩⟩,
        ⟨⟨true,191495431374⟩,⟨true,191093304849⟩⟩,
        ⟨⟨false,19478673149⟩,⟨false,19535005395⟩⟩, ⟨⟨true,1625542364⟩,⟨true,1618035051⟩⟩,
        ⟨⟨false,175219105⟩,⟨false,176203524⟩⟩, ⟨⟨true,16176962⟩,⟨true,16049025⟩⟩,
        ⟨⟨false,1793832⟩,⟨false,1810434⟩⟩, ⟨⟨true,174215⟩,⟨true,171954⟩⟩,
        ⟨⟨false,19537⟩,⟨false,19983⟩⟩, ⟨⟨true,2056⟩,⟨true,1838⟩⟩,
        ⟨⟨false,150⟩,⟨false,343⟩⟩, ⟨⟨true,116⟩,⟨false,78⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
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
        (hz : (⟨⟨true,103079215104⟩,⟨true,85899345920⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 1 bands d0 d1 θ :=
    enclose (p := 1) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,103079215104⟩,⟨true,85899345920⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z35B0
