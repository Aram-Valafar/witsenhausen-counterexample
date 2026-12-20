import Discharge.CalEarly.P1Z87D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z87B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P1Z87D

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

private def midA : Iv := ⟨⟨false,7477945027313⟩,⟨false,7478760595435⟩⟩
private def halfA : Iv := ⟨⟨false,3668606982025⟩,⟨false,3668616994232⟩⟩
private def midB : Iv := ⟨⟨false,14949173579797⟩,⟨false,14950018760856⟩⟩
private def halfB : Iv := ⟨⟨false,3802621570455⟩,⟨false,3802641171193⟩⟩
private def midDiff : Iv := ⟨⟨true,7471258165423⟩,⟨true,7471228552483⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3711371083394⟩,⟨true,3711353991481⟩⟩,
    ⟨⟨false,128648906596⟩,⟨false,128648930236⟩⟩, ⟨⟨false,448495811⟩,⟨false,448541893⟩⟩,
    ⟨⟨true,20106510⟩,⟨true,20105994⟩⟩, ⟨⟨true,495958⟩,⟨true,495909⟩⟩,
    ⟨⟨false,23517⟩,⟨false,23523⟩⟩, ⟨⟨false,540⟩,⟨false,544⟩⟩, ⟨⟨true,15⟩,⟨true,13⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3711354553999⟩,⟨false,3711370524330⟩⟩,
    ⟨⟨false,129457795758⟩,⟨false,129457973263⟩⟩, ⟨⟨false,830824109⟩,⟨false,830864000⟩⟩,
    ⟨⟨true,15592034⟩,⟨true,15591608⟩⟩, ⟨⟨true,781411⟩,⟨true,781379⟩⟩,
    ⟨⟨false,14780⟩,⟨false,14786⟩⟩, ⟨⟨false,826⟩,⟨false,830⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,956987922955⟩,⟨false,957071986429⟩⟩, [
        ⟨⟨false,953068567577⟩,⟨false,953155425031⟩⟩,
        ⟨⟨true,84873045373⟩,⟨true,84842115433⟩⟩, ⟨⟨false,7814238142⟩,⟨false,7821355733⟩⟩,
        ⟨⟨true,743003817⟩,⟨true,741760575⟩⟩, ⟨⟨false,72262330⟩,⟨false,72453352⟩⟩,
        ⟨⟨true,7222865⟩,⟨true,7195439⟩⟩, ⟨⟨false,729623⟩,⟨false,733426⟩⟩,
        ⟨⟨true,75633⟩,⟨true,75092⟩⟩, ⟨⟨false,7814⟩,⟨false,7913⟩⟩, ⟨⟨true,856⟩,⟨true,805⟩⟩,
        ⟨⟨false,65⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,11⟩⟩], [
        ⟨⟨false,956987922955⟩,⟨false,957071986429⟩⟩,
        ⟨⟨true,85245312091⟩,⟨true,85214036306⟩⟩, ⟨⟨false,7850475309⟩,⟨false,7857659611⟩⟩,
        ⟨⟨true,746623125⟩,⟨true,745369293⟩⟩, ⟨⟨false,72628303⟩,⟨false,72820870⟩⟩,
        ⟨⟨true,7260754⟩,⟨true,7233118⟩⟩, ⟨⟨false,733550⟩,⟨false,737386⟩⟩,
        ⟨⟨true,76050⟩,⟨true,75507⟩⟩, ⟨⟨false,7856⟩,⟨false,7959⟩⟩, ⟨⟨true,860⟩,⟨true,809⟩⟩,
        ⟨⟨false,65⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,10⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1638566731373⟩,⟨false,1638680057233⟩⟩, [
        ⟨⟨false,1634214475559⟩,⟨false,1634329890074⟩⟩,
        ⟨⟨true,106342495513⟩,⟨true,106289656204⟩⟩, ⟨⟨false,8678834225⟩,⟨false,8688850142⟩⟩,
        ⟨⟨true,781933865⟩,⟨true,780455302⟩⟩, ⟨⟨false,74096568⟩,⟨false,74305306⟩⟩,
        ⟨⟨true,7314337⟩,⟨true,7285601⟩⟩, ⟨⟨false,734151⟩,⟨false,738083⟩⟩,
        ⟨⟨true,75896⟩,⟨true,75307⟩⟩, ⟨⟨false,7807⟩,⟨false,7954⟩⟩, ⟨⟨true,888⟩,⟨true,789⟩⟩,
        ⟨⟨false,49⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,27⟩⟩], [
        ⟨⟨false,1638566731373⟩,⟨false,1638680057233⟩⟩,
        ⟨⟨true,106734219801⟩,⟨true,106680954601⟩⟩, ⟨⟨false,8715990130⟩,⟨false,8726079523⟩⟩,
        ⟨⟨true,785598866⟩,⟨true,784109198⟩⟩, ⟨⟨false,74464820⟩,⟨false,74675139⟩⟩,
        ⟨⟨true,7352345⟩,⟨true,7323398⟩⟩, ⟨⟨false,738086⟩,⟨false,742047⟩⟩,
        ⟨⟨true,76313⟩,⟨true,75722⟩⟩, ⟨⟨false,7849⟩,⟨false,8000⟩⟩, ⟨⟨true,892⟩,⟨true,793⟩⟩,
        ⟨⟨false,49⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,26⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2073279215828⟩,⟨false,2073423982815⟩⟩, [
        ⟨⟨false,2068713655964⟩,⟨false,2068860443676⟩⟩,
        ⟨⟨true,94853734163⟩,⟨true,94785738777⟩⟩, ⟨⟨false,9104816203⟩,⟨false,9115805710⟩⟩,
        ⟨⟨true,763852569⟩,⟨true,762290780⟩⟩, ⟨⟨false,74922168⟩,⟨false,75137344⟩⟩,
        ⟨⟨true,7274907⟩,⟨true,7245665⟩⟩, ⟨⟨false,736076⟩,⟨false,740080⟩⟩,
        ⟨⟨true,75818⟩,⟨true,75181⟩⟩, ⟨⟨false,7794⟩,⟨false,7989⟩⟩, ⟨⟨true,904⟩,⟨true,757⟩⟩,
        ⟨⟨false,33⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,59⟩⟩], [
        ⟨⟨false,2073279215828⟩,⟨false,2073423982815⟩⟩,
        ⟨⟨true,95236375957⟩,⟨true,95167986831⟩⟩, ⟨⟨false,9142385815⟩,⟨false,9153450691⟩⟩,
        ⟨⟨true,767497789⟩,⟨true,765924746⟩⟩, ⟨⟨false,75291393⟩,⟨false,75508164⟩⟩,
        ⟨⟨true,7312863⟩,⟨true,7283413⟩⟩, ⟨⟨false,740016⟩,⟨false,744045⟩⟩,
        ⟨⟨true,76235⟩,⟨true,75596⟩⟩, ⟨⟨false,7836⟩,⟨false,8035⟩⟩, ⟨⟨true,908⟩,⟨true,761⟩⟩,
        ⟨⟨false,33⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,58⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2321572418261⟩,⟨false,2321758058956⟩⟩, [
        ⟨⟨false,2316080210390⟩,⟨false,2316268290150⟩⟩,
        ⟨⟨true,73880739965⟩,⟨true,73803016064⟩⟩, ⟨⟨false,10953128716⟩,⟨false,10965267732⟩⟩,
        ⟨⟨true,595012537⟩,⟨true,593305265⟩⟩, ⟨⟨false,90845569⟩,⟨false,91086121⟩⟩,
        ⟨⟨true,5730862⟩,⟨true,5697641⟩⟩, ⟨⟨false,889353⟩,⟨false,893963⟩⟩,
        ⟨⟨true,60313⟩,⟨true,59566⟩⟩, ⟨⟨false,9373⟩,⟨false,9618⟩⟩, ⟨⟨true,762⟩,⟨true,566⟩⟩,
        ⟨⟨false,29⟩,⟨false,223⟩⟩, ⟨⟨true,102⟩,⟨false,91⟩⟩], [
        ⟨⟨false,2321572418261⟩,⟨false,2321758058956⟩⟩,
        ⟨⟨true,74178719214⟩,⟨true,74100626739⟩⟩, ⟨⟨false,10998688259⟩,⟨false,11010897336⟩⟩,
        ⟨⟨true,597883102⟩,⟨true,596163953⟩⟩, ⟨⟨false,91291695⟩,⟨false,91534023⟩⟩,
        ⟨⟨true,5761034⟩,⟨true,5727572⟩⟩, ⟨⟨false,894094⟩,⟨false,898732⟩⟩,
        ⟨⟨true,60647⟩,⟨true,59893⟩⟩, ⟨⟨false,9423⟩,⟨false,9671⟩⟩, ⟨⟨true,766⟩,⟨true,569⟩⟩,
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
    ⟨true, ⟨⟨false,2006945363002⟩,⟨false,2007433583644⟩⟩, [
        ⟨⟨false,1998245737439⟩,⟨false,1998727693270⟩⟩,
        ⟨⟨true,183456704621⟩,⟨true,183324956347⟩⟩,
        ⟨⟨false,17350992764⟩,⟨false,17375824170⟩⟩, ⟨⟨true,1691120525⟩,⟨true,1687146079⟩⟩,
        ⟨⟨false,167845185⟩,⟨false,168429651⟩⟩, ⟨⟨true,17101321⟩,⟨true,17019433⟩⟩,
        ⟨⟨false,1753195⟩,⟨false,1764356⟩⟩, ⟨⟨true,184469⟩,⟨true,182954⟩⟩,
        ⟨⟨false,19287⟩,⟨false,19515⟩⟩, ⟨⟨true,2101⟩,⟨true,2034⟩⟩,
        ⟨⟨false,198⟩,⟨false,248⟩⟩, ⟨⟨true,52⟩,⟨true,2⟩⟩], [
        ⟨⟨false,2006945363002⟩,⟨false,2007433583644⟩⟩,
        ⟨⟨true,184304081268⟩,⟨true,184170985697⟩⟩,
        ⟨⟨false,17435170165⟩,⟨false,17460224680⟩⟩, ⟨⟨true,1699690343⟩,⟨true,1695682652⟩⟩,
        ⟨⟨false,168724661⟩,⟨false,169313814⟩⟩, ⟨⟨true,17193756⟩,⟨true,17111229⟩⟩,
        ⟨⟨false,1762883⟩,⟨false,1774126⟩⟩, ⟨⟨true,185513⟩,⟨true,183985⟩⟩,
        ⟨⟨false,19398⟩,⟨false,19626⟩⟩, ⟨⟨true,2115⟩,⟨true,2045⟩⟩,
        ⟨⟨false,199⟩,⟨false,248⟩⟩, ⟨⟨true,52⟩,⟨true,3⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,2897225258475⟩,⟨false,2897936637859⟩⟩, [
        ⟨⟨false,2887882212936⟩,⟨false,2888585770102⟩⟩,
        ⟨⟨true,213981542840⟩,⟨true,213798628043⟩⟩,
        ⟨⟨false,18635957329⟩,⟨false,18666206724⟩⟩, ⟨⟨true,1750849046⟩,⟨true,1746442515⟩⟩,
        ⟨⟨false,170723068⟩,⟨false,171339861⟩⟩, ⟨⟨true,17247948⟩,⟨true,17163694⟩⟩,
        ⟨⟨false,1760578⟩,⟨false,1771939⟩⟩, ⟨⟨true,184889⟩,⟨true,183322⟩⟩,
        ⟨⟨false,19288⟩,⟨false,19564⟩⟩, ⟨⟨true,2133⟩,⟨true,2018⟩⟩,
        ⟨⟨false,182⟩,⟨false,280⟩⟩, ⟨⟨true,84⟩,⟨false,14⟩⟩], [
        ⟨⟨false,2897225258475⟩,⟨false,2897936637859⟩⟩,
        ⟨⟨true,214858770526⟩,⟨true,214674355201⟩⟩,
        ⟨⟨false,18721576449⟩,⟨false,18752061433⟩⟩, ⟨⟨true,1759492105⟩,⟨true,1755051385⟩⟩,
        ⟨⟨false,171606254⟩,⟨false,172227801⟩⟩, ⟨⟨true,17340583⟩,⟨true,17255682⟩⟩,
        ⟨⟨false,1770276⟩,⟨false,1781720⟩⟩, ⟨⟨true,185934⟩,⟨true,184353⟩⟩,
        ⟨⟨false,19399⟩,⟨false,19675⟩⟩, ⟨⟨true,2147⟩,⟨true,2029⟩⟩,
        ⟨⟨false,183⟩,⟨false,280⟩⟩, ⟨⟨true,84⟩,⟨false,13⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,3248020065382⟩,⟨false,3248842530490⟩⟩, [
        ⟨⟨false,3238527676688⟩,⟨false,3239342372173⟩⟩,
        ⟨⟨true,205580829500⟩,⟨true,205380896258⟩⟩,
        ⟨⟨false,18934079895⟩,⟨false,18965073210⟩⟩, ⟨⟨true,1738509133⟩,⟨true,1734050686⟩⟩,
        ⟨⟨false,171277687⟩,⟨false,171898533⟩⟩, ⟨⟨true,17221735⟩,⟨true,17137147⟩⟩,
        ⟨⟨false,1761844⟩,⟨false,1773264⟩⟩, ⟨⟨true,184843⟩,⟨true,183228⟩⟩,
        ⟨⟨false,19273⟩,⟨false,19597⟩⟩, ⟨⟨true,2149⟩,⟨true,1986⟩⟩,
        ⟨⟨false,166⟩,⟨false,312⟩⟩, ⟨⟨true,100⟩,⟨false,46⟩⟩], [
        ⟨⟨false,3248020065382⟩,⟨false,3248842530490⟩⟩,
        ⟨⟨true,206451861577⟩,⟨true,206250446558⟩⟩,
        ⟨⟨false,19019977851⟩,⟨false,19051206058⟩⟩, ⟨⟨true,1747139038⟩,⟨true,1742646316⟩⟩,
        ⟨⟨false,172161514⟩,⟨false,172787125⟩⟩, ⟨⟨true,17314338⟩,⟨true,17229102⟩⟩,
        ⟨⟨false,1771542⟩,⟨false,1783047⟩⟩, ⟨⟨true,185888⟩,⟨true,184259⟩⟩,
        ⟨⟨false,19384⟩,⟨false,19708⟩⟩, ⟨⟨true,2163⟩,⟨true,1997⟩⟩,
        ⟨⟨false,167⟩,⟨false,312⟩⟩, ⟨⟨true,100⟩,⟨false,45⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,3370793884908⟩,⟨false,3371672892805⟩⟩, [
        ⟨⟨false,3360862221473⟩,⟨false,3361733737188⟩⟩,
        ⟨⟨true,195431202030⟩,⟨true,195226573054⟩⟩,
        ⟨⟨false,19810153003⟩,⟨false,19841887219⟩⟩, ⟨⟨true,1659939022⟩,⟨true,1655401861⟩⟩,
        ⟨⟨false,178575218⟩,⟨false,179205950⟩⟩, ⟨⟨true,16522695⟩,⟨true,16436564⟩⟩,
        ⟨⟨false,1830604⟩,⟨false,1842279⟩⟩, ⟨⟨true,177940⟩,⟨true,176261⟩⟩,
        ⟨⟨false,19961⟩,⟨false,20335⟩⟩, ⟨⟨true,2099⟩,⟨true,1887⟩⟩,
        ⟨⟨false,153⟩,⟨false,347⟩⟩, ⟨⟨true,116⟩,⟨false,78⟩⟩], [
        ⟨⟨false,3370793884908⟩,⟨false,3371672892805⟩⟩,
        ⟨⟨true,196262839986⟩,⟨true,196056732763⟩⟩,
        ⟨⟨false,19899711244⟩,⟨false,19931679512⟩⟩, ⟨⟨true,1668218096⟩,⟨true,1663646775⟩⟩,
        ⟨⟨false,179493567⟩,⟨false,180129088⟩⟩, ⟨⟨true,16611830⟩,⟨true,16525035⟩⟩,
        ⟨⟨false,1840657⟩,⟨false,1852420⟩⟩, ⟨⟨true,178947⟩,⟨true,177254⟩⟩,
        ⟨⟨false,20075⟩,⟨false,20448⟩⟩, ⟨⟨true,2111⟩,⟨true,1897⟩⟩,
        ⟨⟨false,154⟩,⟨false,347⟩⟩, ⟨⟨true,116⟩,⟨false,77⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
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
        (hz : (⟨⟨false,996432412672⟩,⟨false,1000727379968⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 1 bands d0 d1 θ :=
    enclose (p := 1) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,996432412672⟩,⟨false,1000727379968⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z87B0
