import Discharge.CalEarly.P0Z16D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P0Z16B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P0Z16D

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

private def midA : Iv := ⟨⟨false,70866960384⟩,⟨false,77309411328⟩⟩
private def halfA : Iv := ⟨⟨false,3622482238664⟩,⟨false,3622483028630⟩⟩
private def midB : Iv := ⟨⟨false,7360525825304⟩,⟨false,7367047937407⟩⟩
private def halfB : Iv := ⟨⟨false,3667176626255⟩,⟨false,3667255497450⟩⟩
private def midDiff : Iv := ⟨⟨true,7289738526079⟩,⟨true,7289658864920⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3611440131596⟩,⟨true,3611395194441⟩⟩,
    ⟨⟨false,128620100455⟩,⟨false,128620101506⟩⟩, ⟨⟨false,4405425⟩,⟨false,4805925⟩⟩,
    ⟨⟨true,22856930⟩,⟨true,22856872⟩⟩, ⟨⟨true,5809⟩,⟨true,5323⟩⟩,
    ⟨⟨false,30109⟩,⟨false,30112⟩⟩, ⟨⟨false,6⟩,⟨false,8⟩⟩, ⟨⟨true,22⟩,⟨true,21⟩⟩,
    ⟨⟨true,1⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3611395194605⟩,⟨false,3611440208502⟩⟩,
    ⟨⟨false,128645601646⟩,⟨false,128645780460⟩⟩, ⟨⟨false,441904016⟩,⟨false,442271766⟩⟩,
    ⟨⟨true,20179658⟩,⟨true,20175601⟩⟩, ⟨⟨true,490174⟩,⟨true,489825⟩⟩,
    ⟨⟨false,23672⟩,⟨false,23685⟩⟩, ⟨⟨false,535⟩,⟨false,539⟩⟩, ⟨⟨true,15⟩,⟨true,13⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,487972726524⟩,⟨false,488266393749⟩⟩, [
        ⟨⟨false,486060596768⟩,⟨false,486355062448⟩⟩,
        ⟨⟨true,42311283862⟩,⟨true,42261727178⟩⟩, ⟨⟨false,3811754882⟩,⟨false,3818061790⟩⟩,
        ⟨⟨true,356231771⟩,⟨true,355325210⟩⟩, ⟨⟨false,34096517⟩,⟨false,34220856⟩⟩,
        ⟨⟨true,3370315⟩,⟨true,3353743⟩⟩, ⟨⟨false,336769⟩,⟨false,338964⟩⟩,
        ⟨⟨true,34703⟩,⟨true,34391⟩⟩, ⟨⟨false,3548⟩,⟨false,3620⟩⟩, ⟨⟨true,401⟩,⟨true,351⟩⟩,
        ⟨⟨false,19⟩,⟨false,68⟩⟩, ⟨⟨true,33⟩,⟨false,15⟩⟩], [
        ⟨⟨false,487972726524⟩,⟨false,488266393749⟩⟩,
        ⟨⟨true,42489559499⟩,⟨true,42440071807⟩⟩, ⟨⟨false,3828861375⟩,⟨false,3835198580⟩⟩,
        ⟨⟨true,357919600⟩,⟨true,357008061⟩⟩, ⟨⟨false,34265542⟩,⟨false,34390599⟩⟩,
        ⟨⟨true,3387687⟩,⟨true,3371014⟩⟩, ⟨⟨false,338561⟩,⟨false,340766⟩⟩,
        ⟨⟨true,34893⟩,⟨true,34580⟩⟩, ⟨⟨false,3569⟩,⟨false,3638⟩⟩, ⟨⟨true,404⟩,⟨true,353⟩⟩,
        ⟨⟨false,19⟩,⟨false,68⟩⟩, ⟨⟨true,33⟩,⟨false,15⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1029080629705⟩,⟨false,1029496520079⟩⟩, [
        ⟨⟨false,1026863289884⟩,⟨false,1027281094844⟩⟩,
        ⟨⟨true,58027869312⟩,⟨true,57950281001⟩⟩, ⟨⟨false,4419457544⟩,⟨false,4428346433⟩⟩,
        ⟨⟨true,382942990⟩,⟨true,381846736⟩⟩, ⟨⟨false,35331447⟩,⟨false,35469235⟩⟩,
        ⟨⟨true,3431154⟩,⟨true,3413613⟩⟩, ⟨⟨false,339737⟩,⟨false,342034⟩⟩,
        ⟨⟨true,34885⟩,⟨true,34523⟩⟩, ⟨⟨false,3538⟩,⟨false,3658⟩⟩, ⟨⟨true,433⟩,⟨true,335⟩⟩,
        ⟨⟨false,3⟩,⟨false,100⟩⟩, ⟨⟨true,65⟩,⟨false,31⟩⟩], [
        ⟨⟨false,1029080629705⟩,⟨false,1029496520079⟩⟩,
        ⟨⟨true,58219429975⟩,⟨true,58141972037⟩⟩, ⟨⟨false,4437183392⟩,⟨false,4446106277⟩⟩,
        ⟨⟨true,384661159⟩,⟨true,383559639⟩⟩, ⟨⟨false,35501971⟩,⟨false,35640498⟩⟩,
        ⟨⟨true,3448604⟩,⟨true,3430961⟩⟩, ⟨⟨false,341533⟩,⟨false,343840⟩⟩,
        ⟨⟨true,35076⟩,⟨true,34712⟩⟩, ⟨⟨false,3559⟩,⟨false,3676⟩⟩, ⟨⟨true,436⟩,⟨true,337⟩⟩,
        ⟨⟨false,3⟩,⟨false,100⟩⟩, ⟨⟨true,65⟩,⟨false,31⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,1567812950522⟩,⟨false,1568350224231⟩⟩, [
        ⟨⟨false,1565293154495⟩,⟨false,1565833448083⟩⟩,
        ⟨⟨true,42457144222⟩,⟨true,42351489551⟩⟩, ⟨⟨false,5021679249⟩,⟨false,5033125249⟩⟩,
        ⟨⟨true,356692806⟩,⟨true,355408870⟩⟩, ⟨⟨false,36552431⟩,⟨false,36703514⟩⟩,
        ⟨⟨true,3372016⟩,⟨true,3353521⟩⟩, ⟨⟨false,342667⟩,⟨false,345065⟩⟩,
        ⟨⟨true,34754⟩,⟨true,34343⟩⟩, ⟨⟨false,3528⟩,⟨false,3696⟩⟩, ⟨⟨true,449⟩,⟨true,303⟩⟩,
        ⟨⟨true,13⟩,⟨false,132⟩⟩, ⟨⟨true,81⟩,⟨false,63⟩⟩], [
        ⟨⟨false,1567812950522⟩,⟨false,1568350224231⟩⟩,
        ⟨⟨true,42635495098⟩,⟨true,42530031468⟩⟩, ⟨⟨false,5040017463⟩,⟨false,5051501099⟩⟩,
        ⟨⟨true,358381293⟩,⟨true,357091800⟩⟩, ⟨⟨false,36724436⟩,⟨false,36876279⟩⟩,
        ⟨⟨true,3389390⟩,⟨true,3370792⟩⟩, ⟨⟨false,344468⟩,⟨false,346875⟩⟩,
        ⟨⟨true,34945⟩,⟨true,34532⟩⟩, ⟨⟨false,3549⟩,⟨false,3714⟩⟩, ⟨⟨true,452⟩,⟨true,305⟩⟩,
        ⟨⟨true,13⟩,⟨false,132⟩⟩, ⟨⟨true,81⟩,⟨false,63⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2049386785047⟩,⟨false,2050213305577⟩⟩, [
        ⟨⟨false,2044983362523⟩,⟨false,2045813680842⟩⟩, ⟨⟨true,788961647⟩,⟨true,634314910⟩⟩,
        ⟨⟨false,8776643952⟩,⟨false,8794285328⟩⟩, ⟨⟨true,6936386⟩,⟨true,4762396⟩⟩,
        ⟨⟨false,70090933⟩,⟨false,70364061⟩⟩, ⟨⟨true,75242⟩,⟨true,40485⟩⟩,
        ⟨⟨false,673531⟩,⟨false,678078⟩⟩, ⟨⟨true,984⟩,⟨true,269⟩⟩,
        ⟨⟨false,7008⟩,⟨false,7250⟩⟩, ⟨⟨true,104⟩,⟨false,92⟩⟩, ⟨⟨false,5⟩,⟨false,199⟩⟩,
        ⟨⟨true,96⟩,⟨false,96⟩⟩], [
        ⟨⟨false,2049386785047⟩,⟨false,2050213305577⟩⟩, ⟨⟨true,791764743⟩,⟨true,637375683⟩⟩,
        ⟨⟨false,8811809294⟩,⟨false,8829516685⟩⟩, ⟨⟨true,6970612⟩,⟨true,4786191⟩⟩,
        ⟨⟨false,70428992⟩,⟨false,70703590⟩⟩, ⟨⟨true,75657⟩,⟨true,40700⟩⟩,
        ⟨⟨false,677087⟩,⟨false,681656⟩⟩, ⟨⟨true,988⟩,⟨true,272⟩⟩,
        ⟨⟨false,7048⟩,⟨false,7287⟩⟩, ⟨⟨true,106⟩,⟨false,91⟩⟩, ⟨⟨false,5⟩,⟨false,200⟩⟩,
        ⟨⟨true,96⟩,⟨false,96⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,96⟩⟩,
        ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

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
    ⟨true, ⟨⟨false,946499358482⟩,⟨false,947094886139⟩⟩, [
        ⟨⟨false,942625837614⟩,⟨false,943224144801⟩⟩,
        ⟨⟨true,83956505141⟩,⟨true,83854995872⟩⟩, ⟨⟨false,7718490622⟩,⟨false,7734250975⟩⟩,
        ⟨⟨true,734512171⟩,⟨true,732259536⟩⟩, ⟨⟨false,71300793⟩,⟨false,71607455⟩⟩,
        ⟨⟨true,7137062⟩,⟨true,7096487⟩⟩, ⟨⟨false,719295⟩,⟨false,724593⟩⟩,
        ⟨⟨true,74714⟩,⟨true,74001⟩⟩, ⟨⟨false,7696⟩,⟨false,7813⟩⟩, ⟨⟨true,841⟩,⟨true,790⟩⟩,
        ⟨⟨false,64⟩,⟨false,114⟩⟩, ⟨⟨true,38⟩,⟨false,11⟩⟩], [
        ⟨⟨false,946499358482⟩,⟨false,947094886139⟩⟩,
        ⟨⟨true,84324317491⟩,⟨true,84222351313⟩⟩, ⟨⟨false,7754264469⟩,⟨false,7770112015⟩⟩,
        ⟨⟨true,738086632⟩,⟨true,735820468⟩⟩, ⟨⟨false,71661775⟩,⟨false,71970363⟩⟩,
        ⟨⟨true,7174474⟩,⟨true,7133636⟩⟩, ⟨⟨false,723165⟩,⟨false,728500⟩⟩,
        ⟨⟨true,75124⟩,⟨true,74409⟩⟩, ⟨⟨false,7739⟩,⟨false,7858⟩⟩, ⟨⟨true,849⟩,⟨true,794⟩⟩,
        ⟨⟨false,64⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,11⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,1625444505722⟩,⟨false,1626196118940⟩⟩, [
        ⟨⟨false,1621140559310⟩,⟨false,1621894747869⟩⟩,
        ⟨⟨true,105320538624⟩,⟨true,105174798351⟩⟩, ⟨⟨false,8576988408⟩,⟨false,8596949196⟩⟩,
        ⟨⟨true,773211265⟩,⟨true,770648064⟩⟩, ⟨⟨false,73119147⟩,⟨false,73447867⟩⟩,
        ⟨⟨true,7227942⟩,⟨true,7185807⟩⟩, ⟨⟨false,723779⟩,⟨false,729218⟩⟩,
        ⟨⟨true,74976⟩,⟨true,74214⟩⟩, ⟨⟨false,7689⟩,⟨false,7854⟩⟩, ⟨⟨true,873⟩,⟨true,774⟩⟩,
        ⟨⟨false,48⟩,⟨false,146⟩⟩, ⟨⟨true,70⟩,⟨false,27⟩⟩], [
        ⟨⟨false,1625444505722⟩,⟨false,1626196118940⟩⟩,
        ⟨⟨true,105707670983⟩,⟨true,105561400081⟩⟩, ⟨⟨false,8613674028⟩,⟨false,8633728979⟩⟩,
        ⟨⟨true,776831081⟩,⟨true,774253799⟩⟩, ⟨⟨false,73482386⟩,⟨false,73813075⟩⟩,
        ⟨⟨true,7265478⟩,⟨true,7223071⟩⟩, ⟨⟨false,727655⟩,⟨false,733132⟩⟩,
        ⟨⟨true,75386⟩,⟨true,74622⟩⟩, ⟨⟨false,7732⟩,⟨false,7899⟩⟩, ⟨⟨true,881⟩,⟨true,778⟩⟩,
        ⟨⟨false,48⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,27⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,2061548863111⟩,⟨false,2062402224539⟩⟩, [
        ⟨⟨false,2057030180037⟩,⟨false,2057886287312⟩⟩,
        ⟨⟨true,93778321955⟩,⟨true,93603631344⟩⟩, ⟨⟨false,9005239135⟩,⟨false,9026886779⟩⟩,
        ⟨⟨true,755026089⟩,⟨true,752340775⟩⟩, ⟨⟨false,73949730⟩,⟨false,74287059⟩⟩,
        ⟨⟨true,7188263⟩,⟨true,7145502⟩⟩, ⟨⟨false,725717⟩,⟨false,731234⟩⟩,
        ⟨⟨true,74898⟩,⟨true,74087⟩⟩, ⟨⟨false,7676⟩,⟨false,7889⟩⟩, ⟨⟨true,889⟩,⟨true,742⟩⟩,
        ⟨⟨false,32⟩,⟨false,178⟩⟩, ⟨⟨true,86⟩,⟨false,59⟩⟩], [
        ⟨⟨false,2061548863111⟩,⟨false,2062402224539⟩⟩,
        ⟨⟨true,94156308515⟩,⟨true,93981122662⟩⟩, ⟨⟨false,9042341428⟩,⟨false,9064085271⟩⟩,
        ⟨⟨true,758625983⟩,⟨true,755926418⟩⟩, ⟨⟨false,74313947⟩,⟨false,74653265⟩⟩,
        ⟨⟨true,7225752⟩,⟨true,7182716⟩⟩, ⟨⟨false,729596⟩,⟨false,735150⟩⟩,
        ⟨⟨true,75307⟩,⟨true,74495⟩⟩, ⟨⟨false,7719⟩,⟨false,7934⟩⟩, ⟨⟨true,897⟩,⟨true,746⟩⟩,
        ⟨⟨false,32⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,59⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,2312377111338⟩,⟨false,2313401175762⟩⟩, [
        ⟨⟨false,2306921104770⟩,⟨false,2307948354739⟩⟩,
        ⟨⟨true,72583416625⟩,⟨true,72381029330⟩⟩, ⟨⟨false,10873761473⟩,⟨false,10898700569⟩⟩,
        ⟨⟨true,584287553⟩,⟨true,581211788⟩⟩, ⟨⟨false,90056399⟩,⟨false,90446666⟩⟩,
        ⟨⟨true,5626111⟩,⟨true,5576280⟩⟩, ⟨⟨false,880819⟩,⟨false,887287⟩⟩,
        ⟨⟨true,59205⟩,⟨true,58244⟩⟩, ⟨⟨false,9274⟩,⟨false,9541⟩⟩, ⟨⟨true,744⟩,⟨true,548⟩⟩,
        ⟨⟨false,28⟩,⟨false,223⟩⟩, ⟨⟨true,102⟩,⟨false,91⟩⟩], [
        ⟨⟨false,2312377111338⟩,⟨false,2313401175762⟩⟩,
        ⟨⟨true,72875740090⟩,⟨true,72672857985⟩⟩, ⟨⟨false,10918950129⟩,⟨false,10943984785⟩⟩,
        ⟨⟨true,587103289⟩,⟨true,584011955⟩⟩, ⟨⟨false,90498473⟩,⟨false,90890998⟩⟩,
        ⟨⟨true,5655716⟩,⟨true,5605570⟩⟩, ⟨⟨false,885509⟩,⟨false,892022⟩⟩,
        ⟨⟨true,59530⟩,⟨true,58568⟩⟩, ⟨⟨false,9325⟩,⟨false,9596⟩⟩, ⟨⟨true,751⟩,⟨true,552⟩⟩,
        ⟨⟨false,28⟩,⟨false,224⟩⟩, ⟨⟨true,102⟩,⟨false,91⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
        (hz : (⟨⟨false,377957122048⟩,⟨false,412316860416⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 0 bands d0 d1 θ :=
    enclose (p := 0) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,377957122048⟩,⟨false,412316860416⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P0Z16B1
