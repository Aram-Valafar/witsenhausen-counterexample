import Discharge.CalEarly.P0Z7D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P0Z7B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P0Z7D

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

private def midA : Iv := ⟨⟨true,135291469824⟩,⟨true,128849018880⟩⟩
private def halfA : Iv := ⟨⟨false,3622491821257⟩,⟨false,3622493229456⟩⟩
private def midB : Iv := ⟨⟨false,7151888532610⟩,⟨false,7158411891323⟩⟩
private def halfB : Iv := ⟨⟨false,3664688181176⟩,⟨false,3664767680749⟩⟩
private def midDiff : Iv := ⟨⟨true,7287260910203⟩,⟨true,7287180002434⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3610039167991⟩,⟨true,3609996692587⟩⟩,
    ⟨⟨false,128620086945⟩,⟨false,128620088815⟩⟩, ⟨⟨true,8410299⟩,⟨true,8009796⟩⟩,
    ⟨⟨true,22856263⟩,⟨true,22856161⟩⟩, ⟨⟨false,9678⟩,⟨false,10165⟩⟩,
    ⟨⟨false,30107⟩,⟨false,30109⟩⟩, ⟨⟨true,13⟩,⟨true,11⟩⟩, ⟨⟨true,22⟩,⟨true,21⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3609993537066⟩,⟨false,3610042400445⟩⟩,
    ⟨⟨false,128640176647⟩,⟨false,128640360648⟩⟩, ⟨⟨false,430147075⟩,⟨false,430515270⟩⟩,
    ⟨⟨true,20308538⟩,⟨true,20304467⟩⟩, ⟨⟨true,479214⟩,⟨true,478864⟩⟩,
    ⟨⟨false,23962⟩,⟨false,23976⟩⟩, ⟨⟨false,524⟩,⟨false,528⟩⟩, ⟨⟨true,16⟩,⟨true,14⟩⟩,
    ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,479093323739⟩,⟨false,479380874446⟩⟩, [
        ⟨⟨false,477218469246⟩,⟨false,477506696477⟩⟩,
        ⟨⟨true,41512870066⟩,⟨true,41465156569⟩⟩, ⟨⟨false,3737668828⟩,⟨false,3743640094⟩⟩,
        ⟨⟨true,349095923⟩,⟨true,348236395⟩⟩, ⟨⟨false,33401569⟩,⟨false,33519802⟩⟩,
        ⟨⟨true,3300011⟩,⟨true,3284210⟩⟩, ⟨⟨false,329695⟩,⟨false,331792⟩⟩,
        ⟨⟨true,33960⟩,⟨true,33661⟩⟩, ⟨⟨false,3468⟩,⟨false,3542⟩⟩, ⟨⟨true,393⟩,⟨true,344⟩⟩,
        ⟨⟨false,18⟩,⟨false,67⟩⟩, ⟨⟨true,33⟩,⟨false,15⟩⟩], [
        ⟨⟨false,479093323739⟩,⟨false,479380874446⟩⟩,
        ⟨⟨true,41687584550⟩,⟨true,41639932531⟩⟩, ⟨⟨false,3754427147⟩,⟨false,3760425273⟩⟩,
        ⟨⟨true,350748611⟩,⟨true,349884282⟩⟩, ⟨⟨false,33567030⟩,⟨false,33685962⟩⟩,
        ⟨⟨true,3317013⟩,⟨true,3301111⟩⟩, ⟨⟨false,331448⟩,⟨false,333555⟩⟩,
        ⟨⟨true,34146⟩,⟨true,33846⟩⟩, ⟨⟨false,3488⟩,⟨false,3563⟩⟩, ⟨⟨true,395⟩,⟨true,345⟩⟩,
        ⟨⟨false,18⟩,⟨false,68⟩⟩, ⟨⟨true,33⟩,⟨false,15⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1016899808643⟩,⟨false,1017308412495⟩⟩, [
        ⟨⟨false,1014722719150⟩,⟨false,1015133066649⟩⟩,
        ⟨⟨true,57095121123⟩,⟨true,57020525838⟩⟩, ⟨⟨false,4339524515⟩,⟨false,4347976218⟩⟩,
        ⟨⟨true,375526369⟩,⟨true,374483572⟩⟩, ⟨⟨false,34623091⟩,⟨false,34754366⟩⟩,
        ⟨⟨true,3360149⟩,⟨true,3343408⟩⟩, ⟨⟨false,332629⟩,⟨false,334827⟩⟩,
        ⟨⟨true,34140⟩,⟨true,33792⟩⟩, ⟨⟨false,3458⟩,⟨false,3580⟩⟩, ⟨⟨true,425⟩,⟨true,328⟩⟩,
        ⟨⟨false,2⟩,⟨false,99⟩⟩, ⟨⟨true,65⟩,⟨false,31⟩⟩], [
        ⟨⟨false,1016899808643⟩,⟨false,1017308412495⟩⟩,
        ⟨⟨true,57282982546⟩,⟨true,57208508565⟩⟩, ⟨⟨false,4356895409⟩,⟨false,4365377609⟩⟩,
        ⟨⟨true,377209053⟩,⟨true,376161168⟩⟩, ⟨⟨false,34790034⟩,⟨false,34922028⟩⟩,
        ⟨⟨true,3377227⟩,⟨true,3360386⟩⟩, ⟨⟨false,334387⟩,⟨false,336592⟩⟩,
        ⟨⟨true,34326⟩,⟨true,33977⟩⟩, ⟨⟨false,3478⟩,⟨false,3601⟩⟩, ⟨⟨true,427⟩,⟨true,329⟩⟩,
        ⟨⟨false,2⟩,⟨false,100⟩⟩, ⟨⟨true,65⟩,⟨false,31⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,1558941053337⟩,⟨false,1559472207271⟩⟩, [
        ⟨⟨false,1556458564761⟩,⟨false,1556992546649⟩⟩,
        ⟨⟨true,41389795052⟩,⟨true,41288396423⟩⟩, ⟨⟨false,4947668795⟩,⟨false,4958639140⟩⟩,
        ⟨⟨true,348997664⟩,⟨true,347768906⟩⟩, ⟨⟨false,35857716⟩,⟨false,36002219⟩⟩,
        ⟨⟨true,3300326⟩,⟨true,3282629⟩⟩, ⟨⟨false,335594⟩,⟨false,337893⟩⟩,
        ⟨⟨true,34008⟩,⟨true,33612⟩⟩, ⟨⟨false,3448⟩,⟨false,3618⟩⟩, ⟨⟨true,441⟩,⟨true,296⟩⟩,
        ⟨⟨true,14⟩,⟨false,131⟩⟩, ⟨⟨true,81⟩,⟨false,63⟩⟩], [
        ⟨⟨false,1558941053337⟩,⟨false,1559472207271⟩⟩,
        ⟨⟨true,41564307881⟩,⟨true,41463091006⟩⟩, ⟨⟨false,4965658831⟩,⟨false,4976663381⟩⟩,
        ⟨⟨true,350650324⟩,⟨true,349416188⟩⟩, ⟨⟨false,36026158⟩,⟨false,36171400⟩⟩,
        ⟨⟨true,3317326⟩,⟨true,3299532⟩⟩, ⟨⟨false,337356⟩,⟨false,339663⟩⟩,
        ⟨⟨true,34194⟩,⟨true,33796⟩⟩, ⟨⟨false,3468⟩,⟨false,3639⟩⟩, ⟨⟨true,443⟩,⟨true,297⟩⟩,
        ⟨⟨true,14⟩,⟨false,132⟩⟩, ⟨⟨true,81⟩,⟨false,63⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2049441321870⟩,⟨false,2050267904961⟩⟩, [
        ⟨⟨false,2045037849236⟩,⟨false,2045867972246⟩⟩,
        ⟨⟨false,1080043985⟩,⟨false,1230104473⟩⟩, ⟨⟨false,8777258593⟩,⟨false,8794385104⟩⟩,
        ⟨⟨false,7904678⟩,⟨false,10019678⟩⟩, ⟨⟨false,70097240⟩,⟨false,70363574⟩⟩,
        ⟨⟨false,66636⟩,⟨false,100602⟩⟩, ⟨⟨false,673607⟩,⟨false,678060⟩⟩,
        ⟨⟨false,500⟩,⟨false,1205⟩⟩, ⟨⟨false,7006⟩,⟨false,7248⟩⟩, ⟨⟨true,90⟩,⟨false,105⟩⟩,
        ⟨⟨false,5⟩,⟨false,199⟩⟩, ⟨⟨true,96⟩,⟨false,96⟩⟩], [
        ⟨⟨false,2049441321870⟩,⟨false,2050267904961⟩⟩,
        ⟨⟨false,1084659268⟩,⟨false,1234472302⟩⟩, ⟨⟨false,8812426041⟩,⟨false,8829617274⟩⟩,
        ⟨⟨false,7941422⟩,⟨false,10066773⟩⟩, ⟨⟨false,70435314⟩,⟨false,70703111⟩⟩,
        ⟨⟨false,66962⟩,⟨false,101130⟩⟩, ⟨⟨false,677164⟩,⟨false,681637⟩⟩,
        ⟨⟨false,503⟩,⟨false,1211⟩⟩, ⟨⟨false,7048⟩,⟨false,7288⟩⟩, ⟨⟨true,89⟩,⟨false,108⟩⟩,
        ⟨⟨false,6⟩,⟨false,200⟩⟩, ⟨⟨true,96⟩,⟨false,96⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
    ⟨true, ⟨⟨false,928183779933⟩,⟨false,928768852133⟩⟩, [
        ⟨⟨false,924390014491⟩,⟨false,924978057029⟩⟩,
        ⟨⟨true,82277101932⟩,⟨true,82175021125⟩⟩, ⟨⟨false,7559095649⟩,⟨false,7575014918⟩⟩,
        ⟨⟨true,719020182⟩,⟨true,716747424⟩⟩, ⟨⟨false,69758376⟩,⟨false,70067041⟩⟩,
        ⟨⟨true,6981076⟩,⟨true,6940338⟩⟩, ⟨⟨false,703250⟩,⟨false,708554⟩⟩,
        ⟨⟨true,73037⟩,⟨true,72336⟩⟩, ⟨⟨false,7520⟩,⟨false,7638⟩⟩, ⟨⟨true,824⟩,⟨true,771⟩⟩,
        ⟨⟨false,62⟩,⟨false,111⟩⟩, ⟨⟨true,38⟩,⟨false,11⟩⟩], [
        ⟨⟨false,928183779933⟩,⟨false,928768852133⟩⟩,
        ⟨⟨true,82637129371⟩,⟨true,82534620306⟩⟩, ⟨⟨false,7594098052⟩,⟨false,7610101964⟩⟩,
        ⟨⟨true,722516274⟩,⟨true,720230238⟩⟩, ⟨⟨false,70111327⟩,⟨false,70421892⟩⟩,
        ⟨⟨true,7017651⟩,⟨true,6976652⟩⟩, ⟨⟨false,707036⟩,⟨false,712372⟩⟩,
        ⟨⟨true,73442⟩,⟨true,72734⟩⟩, ⟨⟨false,7563⟩,⟨false,7683⟩⟩, ⟨⟨true,828⟩,⟨true,777⟩⟩,
        ⟨⟨false,63⟩,⟨false,111⟩⟩, ⟨⟨true,38⟩,⟨false,11⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,1602488713964⟩,⟨false,1603226376369⟩⟩, [
        ⟨⟨false,1598268704010⟩,⟨false,1599009527599⟩⟩,
        ⟨⟨true,103448590846⟩,⟨true,103300642232⟩⟩, ⟨⟨false,8408797622⟩,⟨false,8429005148⟩⟩,
        ⟨⟨true,757302245⟩,⟨true,754714476⟩⟩, ⟨⟨false,71555794⟩,⟨false,71886728⟩⟩,
        ⟨⟨true,7070901⟩,⟨true,7028590⟩⟩, ⟨⟨false,707676⟩,⟨false,713127⟩⟩,
        ⟨⟨true,73297⟩,⟨true,72547⟩⟩, ⟨⟨false,7513⟩,⟨false,7679⟩⟩, ⟨⟨true,856⟩,⟨true,755⟩⟩,
        ⟨⟨false,46⟩,⟨false,143⟩⟩, ⟨⟨true,70⟩,⟨false,27⟩⟩], [
        ⟨⟨false,1602488713964⟩,⟨false,1603226376369⟩⟩,
        ⟨⟨true,103827726893⟩,⟨true,103679279579⟩⟩, ⟨⟨false,8444701454⟩,⟨false,8465000436⟩⟩,
        ⟨⟨true,760843151⟩,⟨true,758241572⟩⟩, ⟨⟨false,71910973⟩,⟨false,72243849⟩⟩,
        ⟨⟨true,7107595⟩,⟨true,7065019⟩⟩, ⟨⟨false,711468⟩,⟨false,716951⟩⟩,
        ⟨⟨true,73702⟩,⟨true,72945⟩⟩, ⟨⟨false,7556⟩,⟨false,7724⟩⟩, ⟨⟨true,860⟩,⟨true,761⟩⟩,
        ⟨⟨false,47⟩,⟨false,143⟩⟩, ⟨⟨true,70⟩,⟨false,27⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,2041204914397⟩,⟨false,2042043207997⟩⟩, [
        ⟨⟨false,2036768031067⟩,⟨false,2037609694226⟩⟩,
        ⟨⟨true,91807532857⟩,⟨true,91629093481⟩⟩, ⟨⟨false,8841230936⟩,⟨false,8863226643⟩⟩,
        ⟨⟨true,738926176⟩,⟨true,736210245⟩⟩, ⟨⟨false,72395493⟩,⟨false,72735411⟩⟩,
        ⟨⟨true,7030773⟩,⟨true,6987813⟩⟩, ⟨⟨false,709638⟩,⟨false,715167⟩⟩,
        ⟨⟨true,73217⟩,⟨true,72419⟩⟩, ⟨⟨false,7500⟩,⟨false,7714⟩⟩, ⟨⟨true,872⟩,⟨true,723⟩⟩,
        ⟨⟨false,30⟩,⟨false,175⟩⟩, ⟨⟨true,86⟩,⟨false,59⟩⟩], [
        ⟨⟨false,2041204914397⟩,⟨false,2042043207997⟩⟩,
        ⟨⟨true,92177425455⟩,⟨true,91998524038⟩⟩, ⟨⟨false,8877556071⟩,⟨false,8899645315⟩⟩,
        ⟨⟨true,742446928⟩,⟨true,739717015⟩⟩, ⟨⟨false,72751668⟩,⟨false,73093537⟩⟩,
        ⟨⟨true,7067417⟩,⟨true,7024192⟩⟩, ⟨⟨false,713431⟩,⟨false,718993⟩⟩,
        ⟨⟨true,73622⟩,⟨true,72817⟩⟩, ⟨⟨false,7543⟩,⟨false,7759⟩⟩, ⟨⟨true,876⟩,⟨true,729⟩⟩,
        ⟨⟨false,31⟩,⟨false,175⟩⟩, ⟨⟨true,86⟩,⟨false,59⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,2296831573185⟩,⟨false,2297842475491⟩⟩, [
        ⟨⟨false,2291438152213⟩,⟨false,2292452941513⟩⟩,
        ⟨⟨true,70193105831⟩,⟨true,69985563202⟩⟩, ⟨⟨false,10747914779⟩,⟨false,10773406221⟩⟩,
        ⟨⟨true,564606339⟩,⟨true,561471187⟩⟩, ⟨⟨false,88847572⟩,⟨false,89244168⟩⟩,
        ⟨⟨true,5434521⟩,⟨true,5384031⟩⟩, ⟨⟨false,868172⟩,⟨false,874710⟩⟩,
        ⟨⟨true,57173⟩,⟨true,56219⟩⟩, ⟨⟨false,9133⟩,⟨false,9403⟩⟩, ⟨⟨true,725⟩,⟨true,526⟩⟩,
        ⟨⟨false,27⟩,⟨false,220⟩⟩, ⟨⟨true,102⟩,⟨false,91⟩⟩], [
        ⟨⟨false,2296831573185⟩,⟨false,2297842475491⟩⟩,
        ⟨⟨true,70475531137⟩,⟨true,70267531027⟩⟩, ⟨⟨false,10792500410⟩,⟨false,10818084633⟩⟩,
        ⟨⟨true,567325766⟩,⟨true,564175228⟩⟩, ⟨⟨false,89283329⟩,⟨false,89682167⟩⟩,
        ⟨⟨true,5463104⟩,⟨true,5412304⟩⟩, ⟨⟨false,872796⟩,⟨false,879370⟩⟩,
        ⟨⟨true,57492⟩,⟨true,56528⟩⟩, ⟨⟨false,9188⟩,⟨false,9458⟩⟩, ⟨⟨true,727⟩,⟨true,530⟩⟩,
        ⟨⟨false,28⟩,⟨false,221⟩⟩, ⟨⟨true,102⟩,⟨false,91⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
        (hz : (⟨⟨true,721554505728⟩,⟨true,687194767360⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 0 bands d0 d1 θ :=
    enclose (p := 0) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,721554505728⟩,⟨true,687194767360⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P0Z7B1
