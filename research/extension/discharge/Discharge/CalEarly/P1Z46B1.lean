import Discharge.CalEarly.P1Z46D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z46B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P1Z46D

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

private def midA : Iv := ⟨⟨false,7344221151336⟩,⟨false,7347482016940⟩⟩
private def halfA : Iv := ⟨⟨false,3666979754026⟩,⟨false,3667019093628⟩⟩
private def midB : Iv := ⟨⟨false,14810621783062⟩,⟨false,14813999730722⟩⟩
private def halfB : Iv := ⟨⟨false,3799420877693⟩,⟨false,3799498620160⟩⟩
private def midDiff : Iv := ⟨⟨true,7466517713784⟩,⟨true,7466400631722⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3708813406473⟩,⟨true,3708748884576⟩⟩,
    ⟨⟨false,128645157717⟩,⟨false,128645246338⟩⟩, ⟨⟨false,440987626⟩,⟨false,441171436⟩⟩,
    ⟨⟨true,20189781⟩,⟨true,20187751⟩⟩, ⟨⟨true,489154⟩,⟨true,488977⟩⟩,
    ⟨⟨false,23699⟩,⟨false,23708⟩⟩, ⟨⟨false,534⟩,⟨false,538⟩⟩, ⟨⟨true,15⟩,⟨true,13⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3708749558387⟩,⟨false,3708812787969⟩⟩,
    ⟨⟨false,129429004257⟩,⟨false,129429699075⟩⟩, ⟨⟨false,824309890⟩,⟨false,824469152⟩⟩,
    ⟨⟨true,15658530⟩,⟨true,15656869⟩⟩, ⟨⟨true,777269⟩,⟨true,777161⟩⟩,
    ⟨⟨false,14890⟩,⟨false,14897⟩⟩, ⟨⟨false,819⟩,⟨false,822⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,945054865908⟩,⟨false,945357723088⟩⟩, [
        ⟨⟨false,941182799102⟩,⟨false,941491176481⟩⟩,
        ⟨⟨true,83851305277⟩,⟨true,83760065000⟩⟩, ⟨⟨false,7712642413⟩,⟨false,7728795544⟩⟩,
        ⟨⟨true,734376907⟩,⟨true,731966398⟩⟩, ⟨⟨false,71296967⟩,⟨false,71630356⟩⟩,
        ⟨⟨true,7142871⟩,⟨true,7098522⟩⟩, ⟨⟨false,719744⟩,⟨false,725538⟩⟩,
        ⟨⟨true,74846⟩,⟨true,74072⟩⟩, ⟨⟨false,7704⟩,⟨false,7833⟩⟩, ⟨⟨true,845⟩,⟨true,790⟩⟩,
        ⟨⟨false,64⟩,⟨false,114⟩⟩, ⟨⟨true,39⟩,⟨false,10⟩⟩], [
        ⟨⟨false,945054865908⟩,⟨false,945357723088⟩⟩,
        ⟨⟨true,84218914492⟩,⟨true,84127410273⟩⟩, ⟨⟨false,7748427340⟩,⟨false,7764655201⟩⟩,
        ⟨⟨true,737953026⟩,⟨true,735529620⟩⟩, ⟨⟨false,71658298⟩,⟨false,71993608⟩⟩,
        ⟨⟨true,7180335⟩,⟨true,7135723⟩⟩, ⟨⟨false,723620⟩,⟨false,729452⟩⟩,
        ⟨⟨true,75261⟩,⟨true,74481⟩⟩, ⟨⟨false,7750⟩,⟨false,7878⟩⟩, ⟨⟨true,852⟩,⟨true,795⟩⟩,
        ⟨⟨false,64⟩,⟨false,115⟩⟩, ⟨⟨true,39⟩,⟨false,10⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1623635771912⟩,⟨false,1624021186633⟩⟩, [
        ⟨⟨false,1619332376456⟩,⟨false,1619723574616⟩⟩,
        ⟨⟨true,105236341438⟩,⟨true,105091950710⟩⟩, ⟨⟨false,8572168447⟩,⟨false,8593140088⟩⟩,
        ⟨⟨true,773186207⟩,⟨true,770425668⟩⟩, ⟨⟨false,73119868⟩,⟨false,73477763⟩⟩,
        ⟨⟨true,7234186⟩,⟨true,7188125⟩⟩, ⟨⟨false,724245⟩,⟨false,730189⟩⟩,
        ⟨⟨true,75109⟩,⟨true,74285⟩⟩, ⟨⟨false,7697⟩,⟨false,7874⟩⟩, ⟨⟨true,877⟩,⟨true,774⟩⟩,
        ⟨⟨false,48⟩,⟨false,146⟩⟩, ⟨⟨true,71⟩,⟨false,26⟩⟩], [
        ⟨⟨false,1623635771912⟩,⟨false,1624021186633⟩⟩,
        ⟨⟨true,105623310560⟩,⟨true,105478592903⟩⟩, ⟨⟨false,8608868105⟩,⟨false,8629921308⟩⟩,
        ⟨⟨true,776807865⟩,⟨true,774033870⟩⟩, ⟨⟨false,73483465⟩,⟨false,73843323⟩⟩,
        ⟨⟨true,7271770⟩,⟨true,7225440⟩⟩, ⟨⟨false,728127⟩,⟨false,734110⟩⟩,
        ⟨⟨true,75525⟩,⟨true,74695⟩⟩, ⟨⟨false,7743⟩,⟨false,7919⟩⟩, ⟨⟨true,884⟩,⟨true,779⟩⟩,
        ⟨⟨false,48⟩,⟨false,147⟩⟩, ⟨⟨true,71⟩,⟨false,26⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2059984385126⟩,⟨false,2060430713967⟩⟩, [
        ⟨⟨false,2055466522200⟩,⟨false,2055919038553⟩⟩,
        ⟨⟨true,93710072582⟩,⟨true,93530564774⟩⟩, ⟨⟨false,8999476454⟩,⟨false,9022477833⟩⟩,
        ⟨⟨true,755057366⟩,⟨true,752155106⟩⟩, ⟨⟨false,73947100⟩,⟨false,74314740⟩⟩,
        ⟨⟨true,7194706⟩,⟨true,7147952⟩⟩, ⟨⟨false,726171⟩,⟨false,732198⟩⟩,
        ⟨⟨true,75031⟩,⟨true,74158⟩⟩, ⟨⟨false,7684⟩,⟨false,7909⟩⟩, ⟨⟨true,893⟩,⟨true,742⟩⟩,
        ⟨⟨false,32⟩,⟨false,178⟩⟩, ⟨⟨true,87⟩,⟨false,58⟩⟩], [
        ⟨⟨false,2059984385126⟩,⟨false,2060430713967⟩⟩,
        ⟨⟨true,94087916591⟩,⟨true,93908122462⟩⟩, ⟨⟨false,9036591427⟩,⟨false,9059676332⟩⟩,
        ⟨⟨true,758659186⟩,⟨true,755743299⟩⟩, ⟨⟨false,74311673⟩,⟨false,74681290⟩⟩,
        ⟨⟨true,7232243⟩,⟨true,7185218⟩⟩, ⟨⟨false,730056⟩,⟨false,736121⟩⟩,
        ⟨⟨true,75447⟩,⟨true,74568⟩⟩, ⟨⟨false,7730⟩,⟨false,7954⟩⟩, ⟨⟨true,900⟩,⟨true,747⟩⟩,
        ⟨⟨false,32⟩,⟨false,179⟩⟩, ⟨⟨true,87⟩,⟨false,58⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2311259084336⟩,⟨false,2311801769618⟩⟩, [
        ⟨⟨false,2305802969929⟩,⟨false,2306352955837⟩⟩,
        ⟨⟨true,72490518114⟩,⟨true,72285373414⟩⟩, ⟨⟨false,10869104704⟩,⟨false,10895552513⟩⟩,
        ⟨⟨true,584309042⟩,⟨true,580973278⟩⟩, ⟨⟨false,90046510⟩,⟨false,90473709⟩⟩,
        ⟨⟨true,5634028⟩,⟨true,5579322⟩⟩, ⟨⟨false,881049⟩,⟨false,888144⟩⟩,
        ⟨⟨true,59369⟩,⟨true,58331⟩⟩, ⟨⟨false,9278⟩,⟨false,9560⟩⟩, ⟨⟨true,748⟩,⟨true,549⟩⟩,
        ⟨⟨false,28⟩,⟨false,223⟩⟩, ⟨⟨true,103⟩,⟨false,90⟩⟩], [
        ⟨⟨false,2311259084336⟩,⟨false,2311801769618⟩⟩,
        ⟨⟨true,72782661107⟩,⟨true,72577275331⟩⟩, ⟨⟨false,10914305418⟩,⟨false,10940833359⟩⟩,
        ⟨⟨true,587127160⟩,⟨true,583776577⟩⟩, ⟨⟨false,90488850⟩,⟨false,90918312⟩⟩,
        ⟨⟨true,5663689⟩,⟨true,5608677⟩⟩, ⟨⟨false,885744⟩,⟨false,892880⟩⟩,
        ⟨⟨true,59701⟩,⟨true,58655⟩⟩, ⟨⟨false,9334⟩,⟨false,9611⟩⟩, ⟨⟨true,754⟩,⟨true,553⟩⟩,
        ⟨⟨false,28⟩,⟨false,224⟩⟩, ⟨⟨true,103⟩,⟨false,90⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
    ⟨true, ⟨⟨false,1977885119386⟩,⟨false,1978893000727⟩⟩, [
        ⟨⟨false,1969324959616⟩,⟨false,1970332147765⟩⟩,
        ⟨⟨true,180702506675⟩,⟨true,180437515314⟩⟩,
        ⟨⟨false,17057217585⟩,⟨false,17102119339⟩⟩, ⟨⟨true,1663344866⟩,⟨true,1656739499⟩⟩,
        ⟨⟨false,164650198⟩,⟨false,165560439⟩⟩, ⟨⟨true,16800477⟩,⟨true,16679331⟩⟩,
        ⟨⟨false,1716598⟩,⟨false,1732412⟩⟩, ⟨⟨true,181047⟩,⟨true,178982⟩⟩,
        ⟨⟨false,18850⟩,⟨false,19146⟩⟩, ⟨⟨true,2061⟩,⟨true,1986⟩⟩,
        ⟨⟨false,193⟩,⟨false,243⟩⟩, ⟨⟨true,52⟩,⟨true,2⟩⟩], [
        ⟨⟨false,1977885119386⟩,⟨false,1978893000727⟩⟩,
        ⟨⟨true,181535217608⟩,⟨true,181269038048⟩⟩,
        ⟨⟨false,17139864691⟩,⟨false,17185009315⟩⟩, ⟨⟨true,1671756680⟩,⟨true,1665112658⟩⟩,
        ⟨⟨false,165512035⟩,⟨false,166427862⟩⟩, ⟨⟨true,16891118⟩,⟨true,16769210⟩⟩,
        ⟨⟨false,1726072⟩,⟨false,1741988⟩⟩, ⟨⟨true,182068⟩,⟨true,179985⟩⟩,
        ⟨⟨false,18958⟩,⟨false,19257⟩⟩, ⟨⟨true,2072⟩,⟨true,1999⟩⟩,
        ⟨⟨false,194⟩,⟨false,245⟩⟩, ⟨⟨true,52⟩,⟨true,2⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,2863382425868⟩,⟨false,2864695221378⟩⟩, [
        ⟨⟨false,2854184365926⟩,⟨false,2855496156660⟩⟩,
        ⟨⟨true,211004744600⟩,⟨true,210647368623⟩⟩,
        ⟨⟨false,18328544839⟩,⟨false,18381586175⟩⟩, ⟨⟨true,1722514183⟩,⟨true,1715308281⟩⟩,
        ⟨⟨false,167488387⟩,⟨false,168441150⟩⟩, ⟨⟨true,16945514⟩,⟨true,16821395⟩⟩,
        ⟨⟨false,1723856⟩,⟨false,1739907⟩⟩, ⟨⟨true,181463⟩,⟨true,179343⟩⟩,
        ⟨⟨false,18851⟩,⟨false,19195⟩⟩, ⟨⟨true,2093⟩,⟨true,1970⟩⟩,
        ⟨⟨false,177⟩,⟨false,275⟩⟩, ⟨⟨true,84⟩,⟨false,14⟩⟩], [
        ⟨⟨false,2863382425868⟩,⟨false,2864695221378⟩⟩,
        ⟨⟨true,211866971791⟩,⟨true,211508279939⟩⟩,
        ⟨⟨false,18412616329⟩,⟨false,18465913054⟩⟩, ⟨⟨true,1730998320⟩,⟨true,1723752766⟩⟩,
        ⟨⟨false,168353877⟩,⟨false,169312303⟩⟩, ⟨⟨true,17036352⟩,⟨true,16911464⟩⟩,
        ⟨⟨false,1733340⟩,⟨false,1749493⟩⟩, ⟨⟨true,182485⟩,⟨true,180346⟩⟩,
        ⟨⟨false,18959⟩,⟨false,19306⟩⟩, ⟨⟨true,2104⟩,⟨true,1983⟩⟩,
        ⟨⟨false,178⟩,⟨false,277⟩⟩, ⟨⟨true,84⟩,⟨false,14⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,3215560793374⟩,⟨false,3217008720088⟩⟩, [
        ⟨⟨false,3206211926075⟩,⟨false,3207659247122⟩⟩,
        ⟨⟨true,202550454308⟩,⟨true,202159965046⟩⟩,
        ⟨⟨false,18628861753⟩,⟨false,18683419320⟩⟩, ⟨⟨true,1710075754⟩,⟨true,1702776588⟩⟩,
        ⟨⟨false,168047677⟩,⟨false,169006784⟩⟩, ⟨⟨true,16919072⟩,⟨true,16794493⟩⟩,
        ⟨⟨false,1725135⟩,⟨false,1741253⟩⟩, ⟨⟨true,181417⟩,⟨true,179249⟩⟩,
        ⟨⟨false,18836⟩,⟨false,19228⟩⟩, ⟨⟨true,2109⟩,⟨true,1938⟩⟩,
        ⟨⟨false,161⟩,⟨false,307⟩⟩, ⟨⟨true,100⟩,⟨false,46⟩⟩], [
        ⟨⟨false,3215560793374⟩,⟨false,3217008720088⟩⟩,
        ⟨⟨true,203406423323⟩,⟨true,203014642836⟩⟩,
        ⟨⟨false,18713214965⟩,⟨false,18768027262⟩⟩, ⟨⟨true,1718546597⟩,⟨true,1711207679⟩⟩,
        ⟨⟨false,168913817⟩,⟨false,169878598⟩⟩, ⟨⟨true,17009877⟩,⟨true,16884526⟩⟩,
        ⟨⟨false,1734619⟩,⟨false,1750840⟩⟩, ⟨⟨true,182439⟩,⟨true,180252⟩⟩,
        ⟨⟨false,18944⟩,⟨false,19339⟩⟩, ⟨⟨true,2120⟩,⟨true,1951⟩⟩,
        ⟨⟨false,162⟩,⟨false,309⟩⟩, ⟨⟨true,100⟩,⟨false,46⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,3339985308833⟩,⟨false,3341520561416⟩⟩, [
        ⟨⟨false,3330190391451⟩,⟨false,3331725645792⟩⟩,
        ⟨⟨true,192259429596⟩,⟨true,191856098422⟩⟩,
        ⟨⟨false,19517554205⟩,⟨false,19573996211⟩⟩, ⟨⟨true,1630340517⟩,⟨true,1622823467⟩⟩,
        ⟨⟨false,175456050⟩,⟨false,176441229⟩⟩, ⟨⟨true,16209218⟩,⟨true,16081230⟩⟩,
        ⟨⟨false,1794973⟩,⟨false,1811561⟩⟩, ⟨⟨true,174404⟩,⟨true,172147⟩⟩,
        ⟨⟨false,19536⟩,⟨false,19978⟩⟩, ⟨⟨true,2057⟩,⟨true,1838⟩⟩,
        ⟨⟨false,149⟩,⟨false,343⟩⟩, ⟨⟨true,116⟩,⟨false,78⟩⟩], [
        ⟨⟨false,3339985308833⟩,⟨false,3341520561416⟩⟩,
        ⟨⟨true,193075382360⟩,⟨true,192670770156⟩⟩,
        ⟨⟨false,19605626795⟩,⟨false,19662323727⟩⟩, ⟨⟨true,1638454771⟩,⟨true,1630897824⟩⟩,
        ⟨⟨false,176357282⟩,⟨false,177348203⟩⟩, ⟨⟨true,16296492⟩,⟨true,16167718⟩⟩,
        ⟨⟨false,1804817⟩,⟨false,1821512⟩⟩, ⟨⟨true,175386⟩,⟨true,173111⟩⟩,
        ⟨⟨false,19646⟩,⟨false,20094⟩⟩, ⟨⟨true,2068⟩,⟨true,1850⟩⟩,
        ⟨⟨false,150⟩,⟨false,345⟩⟩, ⟨⟨true,116⟩,⟨false,78⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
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
        (hz : (⟨⟨false,292057776128⟩,⟨false,309237645312⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 1 bands d0 d1 θ :=
    enclose (p := 1) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,292057776128⟩,⟨false,309237645312⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z46B1
