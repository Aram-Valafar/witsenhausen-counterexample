import Discharge.CalEarly.P1Z98D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z98B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P1Z98D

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

private def midA : Iv := ⟨⟨false,7495888022588⟩,⟨false,7496703638340⟩⟩
private def halfA : Iv := ⟨⟨false,3668827499259⟩,⟨false,3668837535482⟩⟩
private def midB : Iv := ⟨⟨false,14967768519077⟩,⟨false,14968613794212⟩⟩
private def halfB : Iv := ⟨⟨false,3803052997225⟩,⟨false,3803072620396⟩⟩
private def midDiff : Iv := ⟨⟨true,7471910155875⟩,⟨true,7471880496486⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3711722748804⟩,⟨true,3711705527883⟩⟩,
    ⟨⟨false,128649428445⟩,⟨false,128649452293⟩⟩, ⟨⟨false,449501398⟩,⟨false,449547499⟩⟩,
    ⟨⟨true,20095294⟩,⟨true,20094777⟩⟩, ⟨⟨true,496882⟩,⟨true,496832⟩⟩,
    ⟨⟨false,23492⟩,⟨false,23498⟩⟩, ⟨⟨false,540⟩,⟨false,544⟩⟩, ⟨⟨true,15⟩,⟨true,13⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3711706143206⟩,⟨false,3711722136925⟩⟩,
    ⟨⟨false,129461705985⟩,⟨false,129461884009⟩⟩, ⟨⟨false,831697122⟩,⟨false,831737023⟩⟩,
    ⟨⟨true,15583189⟩,⟨true,15582761⟩⟩, ⟨⟨true,781977⟩,⟨true,781945⟩⟩,
    ⟨⟨false,14765⟩,⟨false,14771⟩⟩, ⟨⟨false,826⟩,⟨false,830⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,958601815544⟩,⟨false,958685878767⟩⟩, [
        ⟨⟨false,954675407378⟩,⟨false,954762258828⟩⟩,
        ⟨⟨true,85021359747⟩,⟨true,84990206864⟩⟩, ⟨⟨false,7828294670⟩,⟨false,7835453413⟩⟩,
        ⟨⟨true,744378415⟩,⟨true,743129037⟩⟩, ⟨⟨false,72398443⟩,⟨false,72590310⟩⟩,
        ⟨⟨true,7236757⟩,⟨true,7209224⟩⟩, ⟨⟨false,731040⟩,⟨false,734854⟩⟩,
        ⟨⟨true,75782⟩,⟨true,75240⟩⟩, ⟨⟨false,7831⟩,⟨false,7929⟩⟩, ⟨⟨true,857⟩,⟨true,807⟩⟩,
        ⟨⟨false,65⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,10⟩⟩], [
        ⟨⟨false,958601815544⟩,⟨false,958685878767⟩⟩,
        ⟨⟨true,85394314320⟩,⟨true,85362814884⟩⟩, ⟨⟨false,7864600185⟩,⟨false,7871825830⟩⟩,
        ⟨⟨true,748004679⟩,⟨true,746744676⟩⟩, ⟨⟨false,72765130⟩,⟨false,72958543⟩⟩,
        ⟨⟨true,7274725⟩,⟨true,7246974⟩⟩, ⟨⟨false,734977⟩,⟨false,738823⟩⟩,
        ⟨⟨true,76201⟩,⟨true,75654⟩⟩, ⟨⟨false,7873⟩,⟨false,7974⟩⟩, ⟨⟨true,860⟩,⟨true,811⟩⟩,
        ⟨⟨false,65⟩,⟨false,115⟩⟩, ⟨⟨true,39⟩,⟨false,10⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1640584440397⟩,⟨false,1640697985612⟩⟩, [
        ⟨⟨false,1636224747060⟩,⟨false,1636340376420⟩⟩,
        ⟨⟨true,106507788768⟩,⟨true,106454597813⟩⟩, ⟨⟨false,8693653870⟩,⟨false,8703720200⟩⟩,
        ⟨⟨true,783345650⟩,⟨true,781860311⟩⟩, ⟨⟨false,74234497⟩,⟨false,74444118⟩⟩,
        ⟨⟨true,7328325⟩,⟨true,7299479⟩⟩, ⟨⟨false,735574⟩,⟨false,739514⟩⟩,
        ⟨⟨true,76046⟩,⟨true,75455⟩⟩, ⟨⟨false,7824⟩,⟨false,7970⟩⟩, ⟨⟨true,889⟩,⟨true,791⟩⟩,
        ⟨⟨false,49⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,26⟩⟩], [
        ⟨⟨false,1640584440397⟩,⟨false,1640697985612⟩⟩,
        ⟨⟨true,106900219390⟩,⟨true,106846601770⟩⟩, ⟨⟨false,8730879037⟩,⟨false,8741019051⟩⟩,
        ⟨⟨true,787017657⟩,⟨true,785521178⟩⟩, ⟨⟨false,74603462⟩,⟨false,74814674⟩⟩,
        ⟨⟨true,7366412⟩,⟨true,7337345⟩⟩, ⟨⟨false,739518⟩,⟨false,743489⟩⟩,
        ⟨⟨true,76465⟩,⟨true,75869⟩⟩, ⟨⟨false,7866⟩,⟨false,8015⟩⟩, ⟨⟨true,892⟩,⟨true,795⟩⟩,
        ⟨⟨false,49⟩,⟨false,147⟩⟩, ⟨⟨true,71⟩,⟨false,26⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2075073793443⟩,⟨false,2075218925682⟩⟩, [
        ⟨⟨false,2070500976307⟩,⟨false,2070648126509⟩⟩,
        ⟨⟨true,95027581141⟩,⟨true,94959175672⟩⟩, ⟨⟨false,9119273010⟩,⟨false,9130314501⟩⟩,
        ⟨⟨true,765280964⟩,⟨true,763712343⟩⟩, ⟨⟨false,75059298⟩,⟨false,75275361⟩⟩,
        ⟨⟨true,7288933⟩,⟨true,7259583⟩⟩, ⟨⟨false,737497⟩,⟨false,741508⟩⟩,
        ⟨⟨true,75968⟩,⟨true,75329⟩⟩, ⟨⟨false,7811⟩,⟨false,8005⟩⟩, ⟨⟨true,905⟩,⟨true,759⟩⟩,
        ⟨⟨false,33⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,58⟩⟩], [
        ⟨⟨false,2075073793443⟩,⟨false,2075218925682⟩⟩,
        ⟨⟨true,95410937579⟩,⟨true,95342137574⟩⟩, ⟨⟨false,9156911487⟩,⟨false,9168028555⟩⟩,
        ⟨⟨true,768933211⟩,⟨true,767353300⟩⟩, ⟨⟨false,75429241⟩,⟨false,75646900⟩⟩,
        ⟨⟨true,7326971⟩,⟨true,7297399⟩⟩, ⟨⟨false,741443⟩,⟨false,745486⟩⟩,
        ⟨⟨true,76387⟩,⟨true,75743⟩⟩, ⟨⟨false,7853⟩,⟨false,8050⟩⟩, ⟨⟨true,908⟩,⟨true,763⟩⟩,
        ⟨⟨false,33⟩,⟨false,179⟩⟩, ⟨⟨true,87⟩,⟨false,58⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2322962026897⟩,⟨false,2323148084058⟩⟩, [
        ⟨⟨false,2317464176986⟩,⟨false,2317652672734⟩⟩,
        ⟨⟨true,74090033961⟩,⟨true,74011884106⟩⟩, ⟨⟨false,10964358028⟩,⟨false,10976553177⟩⟩,
        ⟨⟨true,596744076⟩,⟨true,595029626⟩⟩, ⟨⟨false,90953443⟩,⟨false,91194893⟩⟩,
        ⟨⟨true,5747781⟩,⟨true,5714449⟩⟩, ⟨⟨false,890482⟩,⟨false,895100⟩⟩,
        ⟨⟨true,60493⟩,⟨true,59744⟩⟩, ⟨⟨false,9384⟩,⟨false,9632⟩⟩, ⟨⟨true,763⟩,⟨true,568⟩⟩,
        ⟨⟨false,29⟩,⟨false,223⟩⟩, ⟨⟨true,102⟩,⟨false,90⟩⟩], [
        ⟨⟨false,2322962026897⟩,⟨false,2323148084058⟩⟩,
        ⟨⟨true,74388879705⟩,⟨true,74310360478⟩⟩, ⟨⟨false,11009971767⟩,⟨false,11022237198⟩⟩,
        ⟨⟨true,599623119⟩,⟨true,597896754⟩⟩, ⟨⟨false,91400139⟩,⟨false,91643367⟩⟩,
        ⟨⟨true,5778049⟩,⟨true,5744461⟩⟩, ⟨⟨false,895228⟩,⟨false,899881⟩⟩,
        ⟨⟨true,60829⟩,⟨true,60074⟩⟩, ⟨⟨false,9438⟩,⟨false,9685⟩⟩, ⟨⟨true,766⟩,⟨true,572⟩⟩,
        ⟨⟨false,29⟩,⟨false,223⟩⟩, ⟨⟨true,103⟩,⟨false,90⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
    ⟨true, ⟨⟨false,2010882901464⟩,⟨false,2011373410267⟩⟩, [
        ⟨⟨false,2002164702959⟩,⟨false,2002648924854⟩⟩,
        ⟨⟨true,183833325848⟩,⟨true,183701051923⟩⟩,
        ⟨⟨false,17388020320⟩,⟨false,17412940762⟩⟩, ⟨⟨true,1694859720⟩,⟨true,1690871879⟩⟩,
        ⟨⟨false,168227013⟩,⟨false,168813372⟩⟩, ⟨⟨true,17141313⟩,⟨true,17059162⟩⟩,
        ⟨⟨false,1757383⟩,⟨false,1768578⟩⟩, ⟨⟨true,184923⟩,⟨true,183402⟩⟩,
        ⟨⟨false,19333⟩,⟨false,19562⟩⟩, ⟨⟨true,2106⟩,⟨true,2040⟩⟩,
        ⟨⟨false,198⟩,⟨false,248⟩⟩, ⟨⟨true,52⟩,⟨true,3⟩⟩], [
        ⟨⟨false,2010882901464⟩,⟨false,2011373410267⟩⟩,
        ⟨⟨true,184682575909⟩,⟨true,184548950346⟩⟩,
        ⟨⟨false,17472389287⟩,⟨false,17497533532⟩⟩, ⟨⟨true,1703449571⟩,⟨true,1699428387⟩⟩,
        ⟨⟨false,169108589⟩,⟨false,169699650⟩⟩, ⟨⟨true,17233972⟩,⟨true,17151183⟩⟩,
        ⟨⟨false,1767094⟩,⟨false,1778371⟩⟩, ⟨⟨true,185965⟩,⟨true,184438⟩⟩,
        ⟨⟨false,19444⟩,⟨false,19676⟩⟩, ⟨⟨true,2117⟩,⟨true,2051⟩⟩,
        ⟨⟨false,199⟩,⟨false,248⟩⟩, ⟨⟨true,52⟩,⟨true,3⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,2901807830683⟩,⟨false,2902522331461⟩⟩, [
        ⟨⟨false,2892445524343⟩,⟨false,2893152178412⟩⟩,
        ⟨⟨true,214387032627⟩,⟨true,214203465248⟩⟩,
        ⟨⟨false,18674356884⟩,⟨false,18704705780⟩⟩, ⟨⟨true,1754657646⟩,⟨true,1750236924⟩⟩,
        ⟨⟨false,171108435⟩,⟨false,171727176⟩⟩, ⟨⟨true,17288130⟩,⟨true,17203609⟩⟩,
        ⟨⟨false,1764776⟩,⟨false,1776172⟩⟩, ⟨⟨true,185344⟩,⟨true,183770⟩⟩,
        ⟨⟨false,19334⟩,⟨false,19611⟩⟩, ⟨⟨true,2138⟩,⟨true,2024⟩⟩,
        ⟨⟨false,182⟩,⟨false,280⟩⟩, ⟨⟨true,84⟩,⟨false,13⟩⟩], [
        ⟨⟨false,2901807830683⟩,⟨false,2902522331461⟩⟩,
        ⟨⟨true,215266168380⟩,⟨true,215081095880⟩⟩,
        ⟨⟨false,18760169343⟩,⟨false,18790754544⟩⟩, ⟨⟨true,1763320832⟩,⟨true,1758865825⟩⟩,
        ⟨⟨false,171993725⟩,⟨false,172617236⟩⟩, ⟨⟨true,17380988⟩,⟨true,17295825⟩⟩,
        ⟨⟨false,1774494⟩,⟨false,1785976⟩⟩, ⟨⟨true,186386⟩,⟨true,184806⟩⟩,
        ⟨⟨false,19445⟩,⟨false,19725⟩⟩, ⟨⟨true,2149⟩,⟨true,2035⟩⟩,
        ⟨⟨false,183⟩,⟨false,280⟩⟩, ⟨⟨true,84⟩,⟨false,13⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,3252413870289⟩,⟨false,3253239698563⟩⟩, [
        ⟨⟨false,3242902353750⟩,⟨false,3243720388324⟩⟩,
        ⟨⟨true,205992939565⟩,⟨true,205792342242⟩⟩,
        ⟨⟨false,18972213174⟩,⟨false,19003306184⟩⟩, ⟨⟨true,1742329421⟩,⟨true,1737856816⟩⟩,
        ⟨⟨false,171662511⟩,⟨false,172285305⟩⟩, ⟨⟨true,17261941⟩,⟨true,17177089⟩⟩,
        ⟨⟨false,1766041⟩,⟨false,1777496⟩⟩, ⟨⟨true,185298⟩,⟨true,183676⟩⟩,
        ⟨⟨false,19319⟩,⟨false,19644⟩⟩, ⟨⟨true,2154⟩,⟨true,1992⟩⟩,
        ⟨⟨false,166⟩,⟨false,312⟩⟩, ⟨⟨true,100⟩,⟨false,45⟩⟩], [
        ⟨⟨false,3252413870289⟩,⟨false,3253239698563⟩⟩,
        ⟨⟨true,206865885574⟩,⟨true,206663801860⟩⟩,
        ⟨⟨false,19058304194⟩,⟨false,19089632813⟩⟩, ⟨⟨true,1750979463⟩,⟨true,1746472491⟩⟩,
        ⟨⟨false,172548443⟩,⟨false,173176016⟩⟩, ⟨⟨true,17354769⟩,⟨true,17269272⟩⟩,
        ⟨⟨false,1775760⟩,⟨false,1787302⟩⟩, ⟨⟨true,186340⟩,⟨true,184712⟩⟩,
        ⟨⟨false,19430⟩,⟨false,19758⟩⟩, ⟨⟨true,2165⟩,⟨true,2003⟩⟩,
        ⟨⟨false,167⟩,⟨false,312⟩⟩, ⟨⟨true,100⟩,⟨false,45⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,3374963515745⟩,⟨false,3375845907801⟩⟩, [
        ⟨⟨false,3365013563593⟩,⟨false,3365888439243⟩⟩,
        ⟨⟨true,195862279225⟩,⟨true,195656992512⟩⟩,
        ⟨⟨false,19846612051⟩,⟨false,19878445447⟩⟩, ⟨⟨true,1663912405⟩,⟨true,1659361121⟩⟩,
        ⟨⟨false,178945604⟩,⟨false,179578276⟩⟩, ⟨⟨true,16564304⟩,⟨true,16477904⟩⟩,
        ⟨⟨false,1834661⟩,⟨false,1846374⟩⟩, ⟨⟨true,178409⟩,⟨true,176721⟩⟩,
        ⟨⟨false,20005⟩,⟨false,20379⟩⟩, ⟨⟨true,2104⟩,⟨true,1894⟩⟩,
        ⟨⟨false,153⟩,⟨false,347⟩⟩, ⟨⟨true,116⟩,⟨false,77⟩⟩], [
        ⟨⟨false,3374963515745⟩,⟨false,3375845907801⟩⟩,
        ⟨⟨true,196695907866⟩,⟨true,196489138255⟩⟩,
        ⟨⟨false,19936356112⟩,⟨false,19968424282⟩⟩, ⟨⟨true,1672212313⟩,⟨true,1667626784⟩⟩,
        ⟨⟨false,179865990⟩,⟨false,180503460⟩⟩, ⟨⟨true,16653666⟩,⟨true,16566611⟩⟩,
        ⟨⟨false,1844734⟩,⟨false,1856532⟩⟩, ⟨⟨true,179415⟩,⟨true,177720⟩⟩,
        ⟨⟨false,20120⟩,⟨false,20496⟩⟩, ⟨⟨true,2114⟩,⟨true,1903⟩⟩,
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
        (hz : (⟨⟨false,1090921693184⟩,⟨false,1095216660480⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 1 bands d0 d1 θ :=
    enclose (p := 1) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,1090921693184⟩,⟨false,1095216660480⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z98B0
