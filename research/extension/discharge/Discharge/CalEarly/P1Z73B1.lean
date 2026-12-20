import Discharge.CalEarly.P1Z73D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z73B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P1Z73D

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

private def midA : Iv := ⟨⟨false,7440431238852⟩,⟨false,7442062178096⟩⟩
private def halfA : Iv := ⟨⟨false,3668147605361⟩,⟨false,3668167530447⟩⟩
private def midB : Iv := ⟨⟨false,14910299917737⟩,⟨false,14911989890819⟩⟩
private def halfB : Iv := ⟨⟨false,3801721073520⟩,⟨false,3801760182280⟩⟩
private def midDiff : Iv := ⟨⟨true,7469927712725⟩,⟨true,7469868678883⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3710653784373⟩,⟨true,3710620144537⟩⟩,
    ⟨⟨false,128647830053⟩,⟨false,128647876478⟩⟩, ⟨⟨false,446391859⟩,⟨false,446483948⟩⟩,
    ⟨⟨true,20129927⟩,⟨true,20128904⟩⟩, ⟨⟨true,494063⟩,⟨true,493972⟩⟩,
    ⟨⟨false,23567⟩,⟨false,23574⟩⟩, ⟨⟨false,538⟩,⟨false,542⟩⟩, ⟨⟨true,15⟩,⟨true,13⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3710621044140⟩,⟨false,3710652898593⟩⟩,
    ⟨⟨false,129449656542⟩,⟨false,129450009409⟩⟩, ⟨⟨false,828998008⟩,⟨false,829077741⟩⟩,
    ⟨⟨true,15610592⟩,⟨true,15609750⟩⟩, ⟨⟨true,780253⟩,⟨true,780196⟩⟩,
    ⟨⟨false,14812⟩,⟨false,14817⟩⟩, ⟨⟨false,824⟩,⟨false,828⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,953623250078⟩,⟨false,953781000853⟩⟩, [
        ⟨⟨false,949716110204⟩,⟨false,949877641596⟩⟩,
        ⟨⟨true,84598439545⟩,⟨true,84546527086⟩⟩, ⟨⟨false,7787293399⟩,⟨false,7797574531⟩⟩,
        ⟨⟨true,740887786⟩,⟨true,739234437⟩⟩, ⟨⟨false,72019959⟩,⟨false,72261130⟩⟩,
        ⟨⟨true,7205145⟩,⟨true,7171747⟩⟩, ⟨⟨false,727270⟩,⟨false,731783⟩⟩,
        ⟨⟨true,75481⟩,⟨true,74856⟩⟩, ⟨⟨false,7789⟩,⟨false,7901⟩⟩, ⟨⟨true,855⟩,⟨true,804⟩⟩,
        ⟨⟨false,65⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,10⟩⟩], [
        ⟨⟨false,953623250078⟩,⟨false,953781000853⟩⟩,
        ⟨⟨true,84969528270⟩,⟨true,84917299604⟩⟩, ⟨⟨false,7823420267⟩,⟨false,7833770898⟩⟩,
        ⟨⟨true,744497122⟩,⟨true,742832370⟩⟩, ⟨⟨false,72384864⟩,⟨false,72627718⟩⟩,
        ⟨⟨true,7242950⟩,⟨true,7209319⟩⟩, ⟨⟨false,731189⟩,⟨false,735727⟩⟩,
        ⟨⟨true,75897⟩,⟨true,75268⟩⟩, ⟨⟨false,7835⟩,⟨false,7943⟩⟩, ⟨⟨true,858⟩,⟨true,808⟩⟩,
        ⟨⟨false,65⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,10⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1634358957212⟩,⟨false,1634563912779⟩⟩, [
        ⟨⟨false,1630019089517⟩,⟨false,1630227429955⟩⟩,
        ⟨⟨true,106053187232⟩,⟨true,105968440578⟩⟩, ⟨⟨false,8650898110⟩,⟨false,8664750995⟩⟩,
        ⟨⟨true,779818239⟩,⟨true,777889213⟩⟩, ⟨⟨false,73852575⟩,⟨false,74113859⟩⟩,
        ⟨⟨true,7296695⟩,⟨true,7261846⟩⟩, ⟨⟨false,731798⟩,⟨false,736446⟩⟩,
        ⟨⟨true,75745⟩,⟨true,75071⟩⟩, ⟨⟨false,7782⟩,⟨false,7942⟩⟩, ⟨⟨true,887⟩,⟨true,788⟩⟩,
        ⟨⟨false,49⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,26⟩⟩], [
        ⟨⟨false,1634358957212⟩,⟨false,1634563912779⟩⟩,
        ⟨⟨true,106443720674⟩,⟨true,106358583691⟩⟩, ⟨⟨false,8687943491⟩,⟨false,8701872669⟩⟩,
        ⟨⟨true,783473284⟩,⟨true,781532324⟩⟩, ⟨⟨false,74219759⟩,⟨false,74482764⟩⟩,
        ⟨⟨true,7334621⟩,⟨true,7299534⟩⟩, ⟨⟨false,735723⟩,⟨false,740394⟩⟩,
        ⟨⟨true,76161⟩,⟨true,75483⟩⟩, ⟨⟨false,7828⟩,⟨false,7984⟩⟩, ⟨⟨true,890⟩,⟨true,792⟩⟩,
        ⟨⟨false,49⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,26⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2069528174726⟩,⟨false,2069774425879⟩⟩, [
        ⟨⟨false,2064974795627⟩,⟨false,2065224528262⟩⟩,
        ⟨⟨true,94559681983⟩,⟨true,94452848320⟩⟩, ⟨⟨false,9076947316⟩,⟨false,9092139683⟩⟩,
        ⟨⟨true,761740510⟩,⟨true,759708034⟩⟩, ⟨⟨false,74677679⟩,⟨false,74946537⟩⟩,
        ⟨⟨true,7257305⟩,⟨true,7221885⟩⟩, ⟨⟨false,733722⟩,⟨false,738443⟩⟩,
        ⟨⟨true,75667⟩,⟨true,74945⟩⟩, ⟨⟨false,7769⟩,⟨false,7977⟩⟩, ⟨⟨true,903⟩,⟨true,756⟩⟩,
        ⟨⟨false,33⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,58⟩⟩], [
        ⟨⟨false,2069528174726⟩,⟨false,2069774425879⟩⟩,
        ⟨⟨true,94941128207⟩,⟨true,94833939286⟩⟩, ⟨⟨false,9114406430⟩,⟨false,9129677005⟩⟩,
        ⟨⟨true,765375784⟩,⟨true,763331216⟩⟩, ⟨⟨false,75045836⟩,⟨false,75316432⟩⟩,
        ⟨⟨true,7295182⟩,⟨true,7259524⟩⟩, ⟨⟨false,737648⟩,⟨false,742395⟩⟩,
        ⟨⟨true,76083⟩,⟨true,75357⟩⟩, ⟨⟨false,7815⟩,⟨false,8019⟩⟩, ⟨⟨true,906⟩,⟨true,760⟩⟩,
        ⟨⟨false,33⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,58⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2318651545156⟩,⟨false,2318957042300⟩⟩, [
        ⟨⟨false,2313168502386⟩,⟨false,2313478142860⟩⟩,
        ⟨⟨true,73521284123⟩,⟨true,73399300463⟩⟩, ⟨⟨false,10930642739⟩,⟨false,10947771590⟩⟩,
        ⟨⟨true,592442197⟩,⟨true,590165459⟩⟩, ⟨⟨false,90641185⟩,⟨false,90947143⟩⟩,
        ⟨⟨true,5709681⟩,⟨true,5668917⟩⟩, ⟨⟨false,887323⟩,⟨false,892808⟩⟩,
        ⟨⟨true,60132⟩,⟨true,59283⟩⟩, ⟨⟨false,9351⟩,⟨false,9611⟩⟩, ⟨⟨true,761⟩,⟨true,565⟩⟩,
        ⟨⟨false,29⟩,⟨false,223⟩⟩, ⟨⟨true,102⟩,⟨false,90⟩⟩], [
        ⟨⟨false,2318651545156⟩,⟨false,2318957042300⟩⟩,
        ⟨⟨true,73817809837⟩,⟨true,73695503300⟩⟩, ⟨⟨false,10976114492⟩,⟨false,10993316888⟩⟩,
        ⟨⟨true,595300777⟩,⟨true,593011134⟩⟩, ⟨⟨false,91086432⟩,⟨false,91394336⟩⟩,
        ⟨⟨true,5739751⟩,⟨true,5698718⟩⟩, ⟨⟨false,892050⟩,⟨false,897565⟩⟩,
        ⟨⟨true,60466⟩,⟨true,59609⟩⟩, ⟨⟨false,9404⟩,⟨false,9661⟩⟩, ⟨⟨true,763⟩,⟨true,567⟩⟩,
        ⟨⟨false,29⟩,⟨false,223⟩⟩, ⟨⟨true,102⟩,⟨false,90⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
    ⟨true, ⟨⟨false,1998741347656⟩,⟨false,1999405937085⟩⟩, [
        ⟨⟨false,1990083024748⟩,⟨false,1990743237344⟩⟩,
        ⟨⟨true,182661157085⟩,⟨true,182484049222⟩⟩,
        ⟨⟨false,17263312448⟩,⟨false,17294987232⟩⟩, ⟨⟨true,1682759834⟩,⟨true,1677887211⟩⟩,
        ⟨⟨false,166855621⟩,⟨false,167551420⟩⟩, ⟨⟨true,17007830⟩,⟨true,16912520⟩⟩,
        ⟨⟨false,1741537⟩,⟨false,1754289⟩⟩, ⟨⟨true,183375⟩,⟨true,181672⟩⟩,
        ⟨⟨false,19145⟩,⟨false,19397⟩⟩, ⟨⟨true,2088⟩,⟨true,2020⟩⟩,
        ⟨⟨false,195⟩,⟨false,247⟩⟩, ⟨⟨true,52⟩,⟨true,2⟩⟩], [
        ⟨⟨false,1998741347656⟩,⟨false,1999405937085⟩⟩,
        ⟨⟨true,183504089745⟩,⟨true,183325687488⟩⟩,
        ⟨⟨false,17347018071⟩,⟨false,17378922874⟩⟩, ⟨⟨true,1691280332⟩,⟨true,1686372599⟩⟩,
        ⟨⟨false,167729497⟩,⟨false,168430287⟩⟩, ⟨⟨true,17099697⟩,⟨true,17003694⟩⟩,
        ⟨⟨false,1751152⟩,⟨false,1763998⟩⟩, ⟨⟨true,184414⟩,⟨true,182695⟩⟩,
        ⟨⟨false,19253⟩,⟨false,19507⟩⟩, ⟨⟨true,2100⟩,⟨true,2032⟩⟩,
        ⟨⟨false,197⟩,⟨false,248⟩⟩, ⟨⟨true,52⟩,⟨true,3⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,2887675104774⟩,⟨false,2888590619302⟩⟩, [
        ⟨⟨false,2878375234431⟩,⟨false,2879285234866⟩⟩,
        ⟨⟨true,213114255505⟩,⟨true,212872037215⟩⟩,
        ⟨⟨false,18543653903⟩,⟨false,18581668911⟩⟩, ⟨⟨true,1742290951⟩,⟨true,1736929143⟩⟩,
        ⟨⟨false,169719270⟩,⟨false,170450854⟩⟩, ⟨⟨true,17153858⟩,⟨true,17055978⟩⟩,
        ⟨⟨false,1748872⟩,⟨false,1761837⟩⟩, ⟨⟨true,183794⟩,⟨true,182037⟩⟩,
        ⟨⟨false,19146⟩,⟨false,19446⟩⟩, ⟨⟨true,2120⟩,⟨true,2004⟩⟩,
        ⟨⟨false,179⟩,⟨false,279⟩⟩, ⟨⟨true,84⟩,⟨false,14⟩⟩], [
        ⟨⟨false,2887675104774⟩,⟨false,2888590619302⟩⟩,
        ⟨⟨true,213986921828⟩,⟨true,213743264516⟩⟩,
        ⟨⟨false,18628794972⟩,⟨false,18667052505⟩⟩, ⟨⟨true,1750884353⟩,⟨true,1745486467⟩⟩,
        ⟨⟨false,170596836⟩,⟨false,171333477⟩⟩, ⟨⟨true,17245922⟩,⟨true,17147344⟩⟩,
        ⟨⟨false,1758498⟩,⟨false,1771557⟩⟩, ⟨⟨true,184833⟩,⟨true,183060⟩⟩,
        ⟨⟨false,19254⟩,⟨false,19556⟩⟩, ⟨⟨true,2132⟩,⟨true,2016⟩⟩,
        ⟨⟨false,181⟩,⟨false,280⟩⟩, ⟨⟨true,84⟩,⟨false,13⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,3238856243284⟩,⟨false,3239890935437⟩⟩, [
        ⟨⟨false,3229406512883⟩,⟨false,3230435859745⟩⟩,
        ⟨⟨true,204694924610⟩,⟨true,204430295454⟩⟩,
        ⟨⟨false,18842564437⟩,⟨false,18881581579⟩⟩, ⟨⟨true,1729914211⟩,⟨true,1724486673⟩⟩,
        ⟨⟨false,170275706⟩,⟨false,171012111⟩⟩, ⟨⟨true,17127551⟩,⟨true,17029294⟩⟩,
        ⟨⟨false,1750142⟩,⟨false,1763172⟩⟩, ⟨⟨true,183748⟩,⟨true,181943⟩⟩,
        ⟨⟨false,19131⟩,⟨false,19479⟩⟩, ⟨⟨true,2136⟩,⟨true,1972⟩⟩,
        ⟨⟨false,163⟩,⟨false,311⟩⟩, ⟨⟨true,100⟩,⟨false,46⟩⟩], [
        ⟨⟨false,3238856243284⟩,⟨false,3239890935437⟩⟩,
        ⟨⟨true,205561372457⟩,⟨true,205295325010⟩⟩,
        ⟨⟨false,18927985432⟩,⟨false,18967244414⟩⟩, ⟨⟨true,1738494402⟩,⟨true,1733030703⟩⟩,
        ⟨⟨false,171153919⟩,⟨false,171895390⟩⟩, ⟨⟨true,17219584⟩,⟨true,17120629⟩⟩,
        ⟨⟨false,1759770⟩,⟨false,1772893⟩⟩, ⟨⟨true,184787⟩,⟨true,182966⟩⟩,
        ⟨⟨false,19239⟩,⟨false,19589⟩⟩, ⟨⟨true,2148⟩,⟨true,1984⟩⟩,
        ⟨⟨false,165⟩,⟨false,312⟩⟩, ⟨⟨true,100⟩,⟨false,45⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,3362089635853⟩,⟨false,3363191059924⟩⟩, [
        ⟨⟨false,3352198614602⟩,⟨false,3353295080789⟩⟩,
        ⟨⟨true,194504670140⟩,⟨true,194232643695⟩⟩,
        ⟨⟨false,19722360774⟩,⟨false,19762498504⟩⟩, ⟨⟨true,1650992510⟩,⟨true,1645440032⟩⟩,
        ⟨⟨false,177607356⟩,⟨false,178359017⟩⟩, ⟨⟨true,16425126⟩,⟨true,16324702⟩⟩,
        ⟨⟨false,1819245⟩,⟨false,1832601⟩⟩, ⟨⟨true,176810⟩,⟨true,174931⟩⟩,
        ⟨⟨false,19821⟩,⟨false,20220⟩⟩, ⟨⟨true,2085⟩,⟨true,1872⟩⟩,
        ⟨⟨false,150⟩,⟨false,346⟩⟩, ⟨⟨true,116⟩,⟨false,78⟩⟩], [
        ⟨⟨false,3362089635853⟩,⟨false,3363191059924⟩⟩,
        ⟨⟨true,195331534669⟩,⟨true,195058096244⟩⟩,
        ⟨⟨false,19811460331⟩,⟨false,19851839401⟩⟩, ⟨⟨true,1659220057⟩,⟨true,1653631449⟩⟩,
        ⟨⟨false,178520270⟩,⟨false,179277039⟩⟩, ⟨⟨true,16513667⟩,⟨true,16412533⟩⟩,
        ⟨⟨false,1829231⟩,⟨false,1842681⟩⟩, ⟨⟨true,177811⟩,⟨true,175915⟩⟩,
        ⟨⟨false,19933⟩,⟨false,20335⟩⟩, ⟨⟨true,2096⟩,⟨true,1884⟩⟩,
        ⟨⟨false,152⟩,⟨false,348⟩⟩, ⟨⟨true,116⟩,⟨false,77⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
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
        (hz : (⟨⟨false,798863917056⟩,⟨false,807453851648⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 1 bands d0 d1 θ :=
    enclose (p := 1) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,798863917056⟩,⟨false,807453851648⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z73B1
