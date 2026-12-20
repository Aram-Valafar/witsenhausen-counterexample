import Discharge.CalEarly.P1Z59D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z59B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P1Z59D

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

private def midA : Iv := ⟨⟨false,7394768458069⟩,⟨false,7396399154909⟩⟩
private def halfA : Iv := ⟨⟨false,3667591477907⟩,⟨false,3667611280801⟩⟩
private def midB : Iv := ⟨⟨false,14862987636263⟩,⟨false,14864677131016⟩⟩
private def halfB : Iv := ⟨⟨false,3800627700283⟩,⟨false,3800666695312⟩⟩
private def midDiff : Iv := ⟨⟨true,7468277976110⟩,⟨true,7468219178191⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3709763417048⟩,⟨true,3709730433858⟩⟩,
    ⟨⟨false,128646545929⟩,⟨false,128646591341⟩⟩, ⟨⟨false,443828532⟩,⟨false,443920535⟩⟩,
    ⟨⟨true,20158372⟩,⟨true,20157350⟩⟩, ⟨⟨true,491697⟩,⟨true,491605⟩⟩,
    ⟨⟨false,23630⟩,⟨false,23638⟩⟩, ⟨⟨false,537⟩,⟨false,540⟩⟩, ⟨⟨true,15⟩,⟨true,13⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3709731064209⟩,⟨false,3709762800523⟩⟩,
    ⟨⟨false,129439814868⟩,⟨false,129440165121⟩⟩, ⟨⟨false,826773882⟩,⟨false,826853568⟩⟩,
    ⟨⟨true,15633277⟩,⟨true,15632438⟩⟩, ⟨⟨true,778813⟩,⟨true,778755⟩⟩,
    ⟨⟨false,14849⟩,⟨false,14854⟩⟩, ⟨⟨false,821⟩,⟨false,825⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,949546054613⟩,⟨false,949703428172⟩⟩, [
        ⟨⟨false,945656752947⟩,⟨false,945817892598⟩⟩,
        ⟨⟨true,84223486699⟩,⟨true,84172516818⟩⟩, ⟨⟨false,7751802414⟩,⟨false,7761914602⟩⟩,
        ⟨⟨true,737408969⟩,⟨true,735780009⟩⟩, ⟨⟨false,71676431⟩,⟨false,71914356⟩⟩,
        ⟨⟨true,7169947⟩,⟨true,7136968⟩⟩, ⟨⟨false,723694⟩,⟨false,728154⟩⟩,
        ⟨⟨true,75103⟩,⟨true,74483⟩⟩, ⟨⟨false,7749⟩,⟨false,7859⟩⟩, ⟨⟨true,849⟩,⟨true,795⟩⟩,
        ⟨⟨false,64⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,10⟩⟩], [
        ⟨⟨false,949546054613⟩,⟨false,949703428172⟩⟩,
        ⟨⟨true,84592837466⟩,⟨true,84541551906⟩⟩, ⟨⟨false,7787756505⟩,⟨false,7797937694⟩⟩,
        ⟨⟨true,741000719⟩,⟨true,739360448⟩⟩, ⟨⟨false,72039539⟩,⟨false,72279127⟩⟩,
        ⟨⟨true,7207565⟩,⟨true,7174349⟩⟩, ⟨⟨false,727593⟩,⟨false,732082⟩⟩,
        ⟨⟨true,75517⟩,⟨true,74893⟩⟩, ⟨⟨false,7795⟩,⟨false,7903⟩⟩, ⟨⟨true,855⟩,⟨true,802⟩⟩,
        ⟨⟨false,65⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,10⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1629257767859⟩,⟨false,1629461749094⟩⟩, [
        ⟨⟨false,1624936709847⟩,⟨false,1625144070248⟩⟩,
        ⟨⟨true,105635011301⟩,⟨true,105551754053⟩⟩, ⟨⟨false,8613475387⟩,⟨false,8627121653⟩⟩,
        ⟨⟨true,776244462⟩,⟨true,774342303⟩⟩, ⟨⟨false,73504459⟩,⟨false,73762335⟩⟩,
        ⟨⟨true,7261256⟩,⟨true,7226833⟩⟩, ⟨⟨false,728209⟩,⟨false,732806⟩⟩,
        ⟨⟨true,75366⟩,⟨true,74697⟩⟩, ⟨⟨false,7742⟩,⟨false,7900⟩⟩, ⟨⟨true,881⟩,⟨true,779⟩⟩,
        ⟨⟨false,48⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,26⟩⟩], [
        ⟨⟨false,1629257767859⟩,⟨false,1629461749094⟩⟩,
        ⟨⟨true,106023759878⟩,⟨true,105940112860⟩⟩, ⟨⟨false,8650345668⟩,⟨false,8664067701⟩⟩,
        ⟨⟨true,779881798⟩,⟨true,777967798⟩⟩, ⟨⟨false,73869838⟩,⟨false,74129419⟩⟩,
        ⟨⟨true,7298990⟩,⟨true,7264329⟩⟩, ⟨⟨false,732113⟩,⟨false,736738⟩⟩,
        ⟨⟨true,75780⟩,⟨true,75107⟩⟩, ⟨⟨false,7788⟩,⟨false,7944⟩⟩, ⟨⟨true,887⟩,⟨true,786⟩⟩,
        ⟨⟨false,49⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,26⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2064995981661⟩,⟨false,2065240901805⟩⟩, [
        ⟨⟨false,2060460953224⟩,⟨false,2060709341495⟩⟩,
        ⟨⟨true,94119595635⟩,⟨true,94014521697⟩⟩, ⟨⟨false,9040454880⟩,⟨false,9055430405⟩⟩,
        ⟨⟨true,758124096⟩,⟨true,756118976⟩⟩, ⟨⟨false,74331606⟩,⟨false,74597040⟩⟩,
        ⟨⟨true,7221765⟩,⟨true,7186773⟩⟩, ⟨⟨false,730136⟩,⟨false,734809⟩⟩,
        ⟨⟨true,75288⟩,⟨true,74571⟩⟩, ⟨⟨false,7729⟩,⟨false,7935⟩⟩, ⟨⟨true,897⟩,⟨true,747⟩⟩,
        ⟨⟨false,32⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,58⟩⟩], [
        ⟨⟨false,2064995981661⟩,⟨false,2065240901805⟩⟩,
        ⟨⟨true,94499235794⟩,⟨true,94393807142⟩⟩, ⟨⟨false,9077739906⟩,⟨false,9092793124⟩⟩,
        ⟨⟨true,761741612⟩,⟨true,759724492⟩⟩, ⟨⟨false,74697962⟩,⟨false,74965114⟩⟩,
        ⟨⟨true,7259448⟩,⟨true,7224219⟩⟩, ⟨⟨false,734043⟩,⟨false,738743⟩⟩,
        ⟨⟨true,75702⟩,⟨true,74980⟩⟩, ⟨⟨false,7775⟩,⟨false,7979⟩⟩, ⟨⟨true,903⟩,⟨true,754⟩⟩,
        ⟨⟨false,33⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,58⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2315155880723⟩,⟨false,2315459984097⟩⟩, [
        ⟨⟨false,2309687054932⟩,⟨false,2309995277160⟩⟩,
        ⟨⟨true,72990417177⟩,⟨true,72870287465⟩⟩, ⟨⟨false,10902420034⟩,⟨false,10919312009⟩⟩,
        ⟨⟨true,588048714⟩,⟨true,585801482⟩⟩, ⟨⟨false,90370149⟩,⟨false,90672475⟩⟩,
        ⟨⟨true,5666725⟩,⟨true,5626404⟩⟩, ⟨⟨false,884484⟩,⟨false,889918⟩⟩,
        ⟨⟨true,59676⟩,⟨true,58832⟩⟩, ⟨⟨false,9317⟩,⟨false,9577⟩⟩, ⟨⟨true,754⟩,⟨true,554⟩⟩,
        ⟨⟨false,28⟩,⟨false,223⟩⟩, ⟨⟨true,102⟩,⟨false,90⟩⟩], [
        ⟨⟨false,2315155880723⟩,⟨false,2315459984097⟩⟩,
        ⟨⟨true,73284748024⟩,⟨true,73164295737⟩⟩, ⟨⟨false,10947755288⟩,⟨false,10964720235⟩⟩,
        ⟨⟨true,590885828⟩,⟨true,588625773⟩⟩, ⟨⟨false,90813961⟩,⟨false,91118224⟩⟩,
        ⟨⟨true,5696564⟩,⟨true,5655975⟩⟩, ⟨⟨false,889199⟩,⟨false,894665⟩⟩,
        ⟨⟨true,60009⟩,⟨true,59153⟩⟩, ⟨⟨false,9372⟩,⟨false,9631⟩⟩, ⟨⟨true,758⟩,⟨true,560⟩⟩,
        ⟨⟨false,29⟩,⟨false,224⟩⟩, ⟨⟨true,102⟩,⟨false,90⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
    ⟨true, ⟨⟨false,1988811403153⟩,⟨false,1989469152541⟩⟩, [
        ⟨⟨false,1980199854662⟩,⟨false,1980853264278⟩⟩,
        ⟨⟨true,181711938136⟩,⟨true,181536511830⟩⟩,
        ⟨⟨false,17170108691⟩,⟨false,17201501430⟩⟩, ⟨⟨true,1673347558⟩,⟨true,1668516603⟩⟩,
        ⟨⟨false,165896052⟩,⟨false,166586052⟩⟩, ⟨⟨true,16907276⟩,⟨true,16812742⟩⟩,
        ⟨⟨false,1731029⟩,⟨false,1743678⟩⟩, ⟨⟨true,182248⟩,⟨true,180552⟩⟩,
        ⟨⟨false,19023⟩,⟨false,19275⟩⟩, ⟨⟨true,2074⟩,⟨true,2006⟩⟩,
        ⟨⟨false,194⟩,⟨false,245⟩⟩, ⟨⟨true,52⟩,⟨true,2⟩⟩], [
        ⟨⟨false,1988811403153⟩,⟨false,1989469152541⟩⟩,
        ⟨⟨true,182550157372⟩,⟨true,182373446987⟩⟩,
        ⟨⟨false,17253332657⟩,⟨false,17284953614⟩⟩, ⟨⟨true,1681817699⟩,⟨true,1676951901⟩⟩,
        ⟨⟨false,166764652⟩,⟨false,167459605⟩⟩, ⟨⟨true,16998570⟩,⟨true,16903362⟩⟩,
        ⟨⟨false,1740586⟩,⟨false,1753326⟩⟩, ⟨⟨true,183274⟩,⟨true,181572⟩⟩,
        ⟨⟨false,19134⟩,⟨false,19384⟩⟩, ⟨⟨true,2087⟩,⟨true,2018⟩⟩,
        ⟨⟨false,195⟩,⟨false,247⟩⟩, ⟨⟨true,52⟩,⟨true,2⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,2876111451844⟩,⟨false,2877017931371⟩⟩, [
        ⟨⟨false,2866860093251⟩,⟨false,2867761099131⟩⟩,
        ⟨⟨true,212092037414⟩,⟨true,211851897251⟩⟩,
        ⟨⟨false,18446990317⟩,⟨false,18484691253⟩⟩, ⟨⟨true,1732703542⟩,⟨true,1727385776⟩⟩,
        ⟨⟨false,168750807⟩,⟨false,169476423⟩⟩, ⟨⟨true,17052822⟩,⟨true,16955731⟩⟩,
        ⟨⟨false,1738340⟩,⟨false,1751200⟩⟩, ⟨⟨true,182665⟩,⟨true,180916⟩⟩,
        ⟨⟨false,19024⟩,⟨false,19324⟩⟩, ⟨⟨true,2106⟩,⟨true,1990⟩⟩,
        ⟨⟨false,178⟩,⟨false,277⟩⟩, ⟨⟨true,84⟩,⟨false,14⟩⟩], [
        ⟨⟨false,2876111451844⟩,⟨false,2877017931371⟩⟩,
        ⟨⟨true,212959902996⟩,⟨true,212718334698⟩⟩,
        ⟨⟨false,18531645263⟩,⟨false,18569586873⟩⟩, ⟨⟨true,1741246346⟩,⟨true,1735892779⟩⟩,
        ⟨⟨false,169623081⟩,⟨false,170353722⟩⟩, ⟨⟨true,17144315⟩,⟨true,17046545⟩⟩,
        ⟨⟨false,1747908⟩,⟨false,1760858⟩⟩, ⟨⟨true,183691⟩,⟨true,181937⟩⟩,
        ⟨⟨false,19135⟩,⟨false,19433⟩⟩, ⟨⟨true,2119⟩,⟨true,2002⟩⟩,
        ⟨⟨false,179⟩,⟨false,279⟩⟩, ⟨⟨true,84⟩,⟨false,14⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,3227773769334⟩,⟨false,3228798821382⟩⟩, [
        ⟨⟨false,3218372211702⟩,⟨false,3219391957641⟩⟩,
        ⟨⟨true,203655827658⟩,⟨true,203393317486⟩⟩,
        ⟨⟨false,18746580172⟩,⟨false,18785282340⟩⟩, ⟨⟨true,1720296977⟩,⟨true,1714913405⟩⟩,
        ⟨⟨false,169308623⟩,⟨false,170039069⟩⟩, ⟨⟨true,17026452⟩,⟨true,16928984⟩⟩,
        ⟨⟨false,1739613⟩,⟨false,1752537⟩⟩, ⟨⟨true,182619⟩,⟨true,180822⟩⟩,
        ⟨⟨false,19009⟩,⟨false,19357⟩⟩, ⟨⟨true,2122⟩,⟨true,1958⟩⟩,
        ⟨⟨false,162⟩,⟨false,309⟩⟩, ⟨⟨true,100⟩,⟨false,46⟩⟩], [
        ⟨⟨false,3227773769334⟩,⟨false,3228798821382⟩⟩,
        ⟨⟨true,204517459801⟩,⟨true,204253542268⟩⟩,
        ⟨⟨false,18831515740⟩,⟨false,18870457897⟩⟩, ⟨⟨true,1728826538⟩,⟨true,1723407076⟩⟩,
        ⟨⟨false,170181546⟩,⟨false,170917023⟩⟩, ⟨⟨true,17117911⟩,⟨true,17019763⟩⟩,
        ⟨⟨false,1749184⟩,⟨false,1762196⟩⟩, ⟨⟨true,183645⟩,⟨true,181843⟩⟩,
        ⟨⟨false,19120⟩,⟨false,19466⟩⟩, ⟨⟨true,2135⟩,⟨true,1970⟩⟩,
        ⟨⟨false,163⟩,⟨false,311⟩⟩, ⟨⟨true,100⟩,⟨false,46⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,3351581027148⟩,⟨false,3352672795383⟩⟩, [
        ⟨⟨false,3341736028979⟩,⟨false,3342822878872⟩⟩,
        ⟨⟨true,193417002109⟩,⟨true,193147073432⟩⟩,
        ⟨⟨false,19630665304⟩,⟨false,19670489965⟩⟩, ⟨⟨true,1640982983⟩,⟨true,1635474319⟩⟩,
        ⟨⟨false,176677279⟩,⟨false,177423015⟩⟩, ⟨⟨true,16320443⟩,⟨true,16220798⟩⟩,
        ⟨⟨false,1809070⟩,⟨false,1822322⟩⟩, ⟨⟨true,175644⟩,⟨true,173773⟩⟩,
        ⟨⟨false,19703⟩,⟨false,20101⟩⟩, ⟨⟨true,2070⟩,⟨true,1858⟩⟩,
        ⟨⟨false,149⟩,⟨false,345⟩⟩, ⟨⟨true,116⟩,⟨false,78⟩⟩], [
        ⟨⟨false,3351581027148⟩,⟨false,3352672795383⟩⟩,
        ⟨⟨true,194238854725⟩,⟨true,193967524146⟩⟩,
        ⟨⟨false,19719297991⟩,⟨false,19759362139⟩⟩, ⟨⟨true,1649158101⟩,⟨true,1643613576⟩⟩,
        ⟨⟨false,177585082⟩,⟨false,178335895⟩⟩, ⟨⟨true,16408392⟩,⟨true,16308056⟩⟩,
        ⟨⟨false,1819002⟩,⟨false,1832343⟩⟩, ⟨⟨true,176633⟩,⟨true,174756⟩⟩,
        ⟨⟨false,19820⟩,⟨false,20214⟩⟩, ⟨⟨true,2083⟩,⟨true,1870⟩⟩,
        ⟨⟨false,151⟩,⟨false,347⟩⟩, ⟨⟨true,116⟩,⟨false,78⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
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
        (hz : (⟨⟨false,558345748480⟩,⟨false,566935683072⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 1 bands d0 d1 θ :=
    enclose (p := 1) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,558345748480⟩,⟨false,566935683072⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z59B1
