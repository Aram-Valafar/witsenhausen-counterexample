import Discharge.CalEarly.P1Z57D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z57B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P1Z57D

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

private def midA : Iv := ⟨⟨false,7388245757566⟩,⟨false,7389876419778⟩⟩
private def halfA : Iv := ⟨⟨false,3667512310254⟩,⟨false,3667532095693⟩⟩
private def midB : Iv := ⟨⟨false,14856229830609⟩,⟨false,14857919257041⟩⟩
private def halfB : Iv := ⟨⟨false,3800471762785⟩,⟨false,3800510741575⟩⟩
private def midDiff : Iv := ⟨⟨true,7468042837265⟩,⟨true,7467984073040⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3709636489588⟩,⟨true,3709603600208⟩⟩,
    ⟨⟨false,128646364838⟩,⟨false,128646410104⟩⟩, ⟨⟨false,443462145⟩,⟨false,443554135⟩⟩,
    ⟨⟨true,20162430⟩,⟨true,20161408⟩⟩, ⟨⟨true,491359⟩,⟨true,491267⟩⟩,
    ⟨⟨false,23639⟩,⟨false,23647⟩⟩, ⟨⟨false,536⟩,⟨false,540⟩⟩, ⟨⟨true,15⟩,⟨true,13⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3709604192082⟩,⟨false,3709635911542⟩⟩,
    ⟨⟨false,129438414904⟩,⟨false,129438764787⟩⟩, ⟨⟨false,826456044⟩,⟨false,826535724⟩⟩,
    ⟨⟨true,15636527⟩,⟨true,15635688⟩⟩, ⟨⟨true,778607⟩,⟨true,778550⟩⟩,
    ⟨⟨false,14854⟩,⟨false,14860⟩⟩, ⟨⟨false,821⟩,⟨false,824⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,948965249929⟩,⟨false,949122569329⟩⟩, [
        ⟨⟨false,945078488849⟩,⟨false,945239572265⟩⟩,
        ⟨⟨true,84170079673⟩,⟨true,84119243811⟩⟩, ⟨⟨false,7746747652⟩,⟨false,7756835814⟩⟩,
        ⟨⟨true,736913550⟩,⟨true,735288057⟩⟩, ⟨⟨false,71627515⟩,⟨false,71864972⟩⟩,
        ⟨⟨true,7164933⟩,⟨true,7132016⟩⟩, ⟨⟨false,723187⟩,⟨false,727636⟩⟩,
        ⟨⟨true,75048⟩,⟨true,74431⟩⟩, ⟨⟨false,7743⟩,⟨false,7854⟩⟩, ⟨⟨true,849⟩,⟨true,794⟩⟩,
        ⟨⟨false,64⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,10⟩⟩], [
        ⟨⟨false,948965249929⟩,⟨false,949122569329⟩⟩,
        ⟨⟨true,84539182938⟩,⟨true,84488031470⟩⟩, ⟨⟨false,7782677138⟩,⟨false,7792834234⟩⟩,
        ⟨⟨true,740502792⟩,⟨true,738866003⟩⟩, ⟨⟨false,71990364⟩,⟨false,72229487⟩⟩,
        ⟨⟨true,7202523⟩,⟨true,7169371⟩⟩, ⟨⟨false,727083⟩,⟨false,731565⟩⟩,
        ⟨⟨true,75464⟩,⟨true,74841⟩⟩, ⟨⟨false,7787⟩,⟨false,7896⟩⟩, ⟨⟨true,855⟩,⟨true,801⟩⟩,
        ⟨⟨false,65⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,10⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1628530887357⟩,⟨false,1628734729643⟩⟩, [
        ⟨⟨false,1624212505453⟩,⟨false,1624419732102⟩⟩,
        ⟨⟨true,105575439433⟩,⟨true,105492394172⟩⟩, ⟨⟨false,8608145142⟩,⟨false,8621762010⟩⟩,
        ⟨⟨true,775735502⟩,⟨true,773837161⟩⟩, ⟨⟨false,73454889⟩,⟨false,73712272⟩⟩,
        ⟨⟨true,7256205⟩,⟨true,7221847⟩⟩, ⟨⟨false,727700⟩,⟨false,732285⟩⟩,
        ⟨⟨true,75311⟩,⟨true,74645⟩⟩, ⟨⟨false,7736⟩,⟨false,7895⟩⟩, ⟨⟨true,881⟩,⟨true,778⟩⟩,
        ⟨⟨false,48⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,26⟩⟩], [
        ⟨⟨false,1628530887357⟩,⟨false,1628734729643⟩⟩,
        ⟨⟨true,105963933818⟩,⟨true,105880498864⟩⟩, ⟨⟨false,8644990482⟩,⟨false,8658683056⟩⟩,
        ⟨⟨true,779370312⟩,⟨true,777460148⟩⟩, ⟨⟨false,73820007⟩,⟨false,74079098⟩⟩,
        ⟨⟨true,7293915⟩,⟨true,7259320⟩⟩, ⟨⟨false,731602⟩,⟨false,736220⟩⟩,
        ⟨⟨true,75727⟩,⟨true,75055⟩⟩, ⟨⟨false,7780⟩,⟨false,7937⟩⟩, ⟨⟨true,887⟩,⟨true,785⟩⟩,
        ⟨⟨false,49⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,26⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2064350442280⟩,⟨false,2064595172669⟩⟩, [
        ⟨⟨false,2059818024311⟩,⟨false,2060066226915⟩⟩,
        ⟨⟨true,94056890735⟩,⟨true,93952067465⟩⟩, ⟨⟨false,9035257679⟩,⟨false,9050202346⟩⟩,
        ⟨⟨true,757609039⟩,⟨true,755607804⟩⟩, ⟨⟨false,74282330⟩,⟨false,74547269⟩⟩,
        ⟨⟨true,7216697⟩,⟨true,7181771⟩⟩, ⟨⟨false,729628⟩,⟨false,734289⟩⟩,
        ⟨⟨true,75233⟩,⟨true,74519⟩⟩, ⟨⟨false,7723⟩,⟨false,7930⟩⟩, ⟨⟨true,897⟩,⟨true,746⟩⟩,
        ⟨⟨false,32⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,58⟩⟩], [
        ⟨⟨false,2064350442280⟩,⟨false,2064595172669⟩⟩,
        ⟨⟨true,94436273672⟩,⟨true,94331095760⟩⟩, ⟨⟨false,9072517912⟩,⟨false,9087540207⟩⟩,
        ⟨⟨true,761224020⟩,⟨true,759210807⟩⟩, ⟨⟨false,74648424⟩,⟨false,74915083⟩⟩,
        ⟨⟨true,7254358⟩,⟨true,7219194⟩⟩, ⟨⟨false,733533⟩,⟨false,738226⟩⟩,
        ⟨⟨true,75649⟩,⟨true,74928⟩⟩, ⟨⟨false,7767⟩,⟨false,7972⟩⟩, ⟨⟨true,903⟩,⟨true,753⟩⟩,
        ⟨⟨false,33⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,58⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2314658728071⟩,⟨false,2314962632728⟩⟩, [
        ⟨⟨false,2309191920864⟩,⟨false,2309499946865⟩⟩,
        ⟨⟨true,72914714927⟩,⟨true,72794849440⟩⟩, ⟨⟨false,10898406960⟩,⟨false,10915265186⟩⟩,
        ⟨⟨true,587422389⟩,⟨true,585179341⟩⟩, ⟨⟨false,90331619⟩,⟨false,90633420⟩⟩,
        ⟨⟨true,5660595⟩,⟨true,5620344⟩⟩, ⟨⟨false,884082⟩,⟨false,889505⟩⟩,
        ⟨⟨true,59610⟩,⟨true,58767⟩⟩, ⟨⟨false,9313⟩,⟨false,9572⟩⟩, ⟨⟨true,754⟩,⟨true,553⟩⟩,
        ⟨⟨false,28⟩,⟨false,223⟩⟩, ⟨⟨true,102⟩,⟨false,90⟩⟩], [
        ⟨⟨false,2314658728071⟩,⟨false,2314962632728⟩⟩,
        ⟨⟨true,73208732877⟩,⟨true,73088544850⟩⟩, ⟨⟨false,10943722796⟩,⟨false,10960653936⟩⟩,
        ⟨⟨true,590256425⟩,⟨true,588000592⟩⟩, ⟨⟨false,90775227⟩,⟨false,91078962⟩⟩,
        ⟨⟨true,5690407⟩,⟨true,5649888⟩⟩, ⟨⟨false,888794⟩,⟨false,894257⟩⟩,
        ⟨⟨true,59942⟩,⟨true,59090⟩⟩, ⟨⟨false,9367⟩,⟨false,9624⟩⟩, ⟨⟨true,758⟩,⟨true,559⟩⟩,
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
    ⟨true, ⟨⟨false,1987397799725⟩,⟨false,1988054577999⟩⟩, [
        ⟨⟨false,1978792907712⟩,⟨false,1979445351467⟩⟩,
        ⟨⟨true,181576832986⟩,⟨true,181401645595⟩⟩,
        ⟨⟨false,17156844763⟩,⟨false,17188197422⟩⟩, ⟨⟨true,1672008291⟩,⟨true,1667183249⟩⟩,
        ⟨⟨false,165759533⟩,⟨false,166448708⟩⟩, ⟨⟨true,16892972⟩,⟨true,16798548⟩⟩,
        ⟨⟨false,1729537⟩,⟨false,1742172⟩⟩, ⟨⟨true,182088⟩,⟨true,180397⟩⟩,
        ⟨⟨false,19008⟩,⟨false,19258⟩⟩, ⟨⟨true,2074⟩,⟨true,2004⟩⟩,
        ⟨⟨false,194⟩,⟨false,245⟩⟩, ⟨⟨true,52⟩,⟨true,2⟩⟩], [
        ⟨⟨false,1987397799725⟩,⟨false,1988054577999⟩⟩,
        ⟨⟨true,182414381559⟩,⟨true,182237911537⟩⟩,
        ⟨⟨false,17240000201⟩,⟨false,17271580823⟩⟩, ⟨⟨true,1680471264⟩,⟨true,1675611425⟩⟩,
        ⟨⟨false,166627379⟩,⟨false,167321509⟩⟩, ⟨⟨true,16984185⟩,⟨true,16889084⟩⟩,
        ⟨⟨false,1739082⟩,⟨false,1751810⟩⟩, ⟨⟨true,183112⟩,⟨true,181416⟩⟩,
        ⟨⟨false,19115⟩,⟨false,19369⟩⟩, ⟨⟨true,2086⟩,⟨true,2013⟩⟩,
        ⟨⟨false,195⟩,⟨false,246⟩⟩, ⟨⟨true,52⟩,⟨true,2⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,2874464900334⟩,⟨false,2875370096507⟩⟩, [
        ⟨⟨false,2865220445836⟩,⟨false,2866120174095⟩⟩,
        ⟨⟨true,211946526226⟩,⟨true,211706681460⟩⟩,
        ⟨⟨false,18433233291⟩,⟨false,18470889594⟩⟩, ⟨⟨true,1731339320⟩,⟨true,1726027810⟩⟩,
        ⟨⟨false,168613023⟩,⟨false,169337783⟩⟩, ⟨⟨true,17038450⟩,⟨true,16941470⟩⟩,
        ⟨⟨false,1736845⟩,⟨false,1749691⟩⟩, ⟨⟨true,182505⟩,⟨true,180760⟩⟩,
        ⟨⟨false,19009⟩,⟨false,19307⟩⟩, ⟨⟨true,2106⟩,⟨true,1988⟩⟩,
        ⟨⟨false,178⟩,⟨false,277⟩⟩, ⟨⟨true,84⟩,⟨false,14⟩⟩], [
        ⟨⟨false,2874464900334⟩,⟨false,2875370096507⟩⟩,
        ⟨⟨true,212813708709⟩,⟨true,212572437324⟩⟩,
        ⟨⟨false,18517819076⟩,⟨false,18555715782⟩⟩, ⟨⟨true,1739874921⟩,⟨true,1734527654⟩⟩,
        ⟨⟨false,169484540⟩,⟨false,170214330⟩⟩, ⟨⟨true,17129861⟩,⟨true,17032198⟩⟩,
        ⟨⟨false,1746400⟩,⟨false,1759337⟩⟩, ⟨⟨true,183529⟩,⟨true,181780⟩⟩,
        ⟨⟨false,19116⟩,⟨false,19418⟩⟩, ⟨⟨true,2118⟩,⟨true,1997⟩⟩,
        ⟨⟨false,179⟩,⟨false,278⟩⟩, ⟨⟨true,84⟩,⟨false,14⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,3226195994720⟩,⟨false,3227219677099⟩⟩, [
        ⟨⟨false,3216801292702⟩,⟨false,3217819674522⟩⟩,
        ⟨⟨true,203507903092⟩,⟨true,203245694160⟩⟩,
        ⟨⟨false,18732920296⟩,⟨false,18771577705⟩⟩, ⟨⟨true,1718928493⟩,⟨true,1713551163⟩⟩,
        ⟨⟨false,169171036⟩,⟨false,169900626⟩⟩, ⟨⟨true,17012069⟩,⟨true,16914711⟩⟩,
        ⟨⟨false,1738119⟩,⟨false,1751028⟩⟩, ⟨⟨true,182459⟩,⟨true,180666⟩⟩,
        ⟨⟨false,18994⟩,⟨false,19340⟩⟩, ⟨⟨true,2122⟩,⟨true,1956⟩⟩,
        ⟨⟨false,162⟩,⟨false,309⟩⟩, ⟨⟨true,100⟩,⟨false,46⟩⟩], [
        ⟨⟨false,3226195994720⟩,⟨false,3227219677099⟩⟩,
        ⟨⟨true,204368850000⟩,⟨true,204105235223⟩⟩,
        ⟨⟨false,18817786808⟩,⟨false,18856683921⟩⟩, ⟨⟨true,1727450844⟩,⟨true,1722037670⟩⟩,
        ⟨⟨false,170043203⟩,⟨false,170777830⟩⟩, ⟨⟨true,17103448⟩,⟨true,17005407⟩⟩,
        ⟨⟨false,1747676⟩,⟨false,1760676⟩⟩, ⟨⟨true,183483⟩,⟨true,181686⟩⟩,
        ⟨⟨false,19101⟩,⟨false,19451⟩⟩, ⟨⟨true,2134⟩,⟨true,1965⟩⟩,
        ⟨⟨false,163⟩,⟨false,310⟩⟩, ⟨⟨true,100⟩,⟨false,46⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,3350085410112⟩,⟨false,3351175806374⟩⟩, [
        ⟨⟨false,3340246959718⟩,⟨false,3341332443256⟩⟩,
        ⟨⟨true,193262123022⟩,⟨true,192992492560⟩⟩,
        ⟨⟨false,19617619574⟩,⟨false,19657399750⟩⟩, ⟨⟨true,1639558319⟩,⟨true,1634055873⟩⟩,
        ⟨⟨false,176544993⟩,⟨false,177289878⟩⟩, ⟨⟨true,16305546⟩,⟨true,16206012⟩⟩,
        ⟨⟨false,1807626⟩,⟨false,1820865⟩⟩, ⟨⟨true,175481⟩,⟨true,173612⟩⟩,
        ⟨⟨false,19688⟩,⟨false,20086⟩⟩, ⟨⟨true,2070⟩,⟨true,1856⟩⟩,
        ⟨⟨false,149⟩,⟨false,345⟩⟩, ⟨⟨true,116⟩,⟨false,78⟩⟩], [
        ⟨⟨false,3350085410112⟩,⟨false,3351175806374⟩⟩,
        ⟨⟨true,194083262347⟩,⟨true,193812231294⟩⟩,
        ⟨⟨false,19706185866⟩,⟨false,19746205237⟩⟩, ⟨⟨true,1647725966⟩,⟨true,1642187713⟩⟩,
        ⟨⟨false,177452065⟩,⟨false,178202027⟩⟩, ⟨⟨true,16393413⟩,⟨true,16293182⟩⟩,
        ⟨⟨false,1817545⟩,⟨false,1830875⟩⟩, ⟨⟨true,176465⟩,⟨true,174594⟩⟩,
        ⟨⟨false,19801⟩,⟨false,20200⟩⟩, ⟨⟨true,2082⟩,⟨true,1865⟩⟩,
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
        (hz : (⟨⟨false,523986010112⟩,⟨false,532575944704⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 1 bands d0 d1 θ :=
    enclose (p := 1) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,523986010112⟩,⟨false,532575944704⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z57B1
