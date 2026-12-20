import Discharge.CalEarly.P0Z18D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P0Z18B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P0Z18D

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

private def midA : Iv := ⟨⟨false,90194313216⟩,⟨false,96636764160⟩⟩
private def halfA : Iv := ⟨⟨false,3622484814631⟩,⟨false,3622485810675⟩⟩
private def midB : Iv := ⟨⟨false,7380092576592⟩,⟨false,7386615104227⟩⟩
private def halfB : Iv := ⟨⟨false,3667413448744⟩,⟨false,3667492529394⟩⟩
private def midDiff : Iv := ⟨⟨true,7289978340067⟩,⟨true,7289898263376⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3611575554249⟩,⟨true,3611530308051⟩⟩,
    ⟨⟨false,128620096769⟩,⟨false,128620098093⟩⟩, ⟨⟨false,5606892⟩,⟨false,6007393⟩⟩,
    ⟨⟨true,22856750⟩,⟨true,22856677⟩⟩, ⟨⟨true,7262⟩,⟨true,6775⟩⟩,
    ⟨⟨false,30108⟩,⟨false,30111⟩⟩, ⟨⟨false,7⟩,⟨false,9⟩⟩, ⟨⟨true,22⟩,⟨true,21⟩⟩,
    ⟨⟨true,1⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3611530386020⟩,⟨false,3611575553371⟩⟩,
    ⟨⟨false,128646139230⟩,⟨false,128646319769⟩⟩, ⟨⟨false,443003550⟩,⟨false,443371448⟩⟩,
    ⟨⟨true,20167500⟩,⟨true,20163437⟩⟩, ⟨⟨true,491192⟩,⟨true,490841⟩⟩,
    ⟨⟨false,23644⟩,⟨false,23658⟩⟩, ⟨⟨false,536⟩,⟨false,540⟩⟩, ⟨⟨true,15⟩,⟨true,13⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,488813754218⟩,⟨false,489108008040⟩⟩, [
        ⟨⟨false,486899831328⟩,⟨false,487194898643⟩⟩,
        ⟨⟨true,42367075596⟩,⟨true,42317319800⟩⟩, ⟨⟨false,3815306676⟩,⟨false,3821648626⟩⟩,
        ⟨⟨true,356438460⟩,⟨true,355527358⟩⟩, ⟨⟨false,34103987⟩,⟨false,34228858⟩⟩,
        ⟨⟨true,3369961⟩,⟨true,3353329⟩⟩, ⟨⟨false,336616⟩,⟨false,338814⟩⟩,
        ⟨⟨true,34676⟩,⟨true,34363⟩⟩, ⟨⟨false,3542⟩,⟨false,3616⟩⟩, ⟨⟨true,401⟩,⟨true,350⟩⟩,
        ⟨⟨false,19⟩,⟨false,68⟩⟩, ⟨⟨true,33⟩,⟨false,15⟩⟩], [
        ⟨⟨false,488813754218⟩,⟨false,489108008040⟩⟩,
        ⟨⟨true,42545452946⟩,⟨true,42495767037⟩⟩, ⟨⟨false,3832416991⟩,⟨false,3838789290⟩⟩,
        ⟨⟨true,358126097⟩,⟨true,357210011⟩⟩, ⟨⟨false,34272926⟩,⟨false,34398531⟩⟩,
        ⟨⟨true,3387316⟩,⟨true,3370588⟩⟩, ⟨⟨false,338403⟩,⟨false,340612⟩⟩,
        ⟨⟨true,34867⟩,⟨true,34550⟩⟩, ⟨⟨false,3563⟩,⟨false,3636⟩⟩, ⟨⟨true,403⟩,⟨true,352⟩⟩,
        ⟨⟨false,19⟩,⟨false,68⟩⟩, ⟨⟨true,33⟩,⟨false,15⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1030232534731⟩,⟨false,1030649120998⟩⟩, [
        ⟨⟨false,1028013766781⟩,⟨false,1028432287744⟩⟩,
        ⟨⟨true,58074110174⟩,⟨true,57996179982⟩⟩, ⟨⟨false,4422270123⟩,⟨false,4431203872⟩⟩,
        ⟨⟨true,383101008⟩,⟨true,381999791⟩⟩, ⟨⟨false,35335819⟩,⟨false,35474157⟩⟩,
        ⟨⟨true,3430610⟩,⟨true,3413010⟩⟩, ⟨⟨false,339574⟩,⟨false,341873⟩⟩,
        ⟨⟨true,34856⟩,⟨true,34495⟩⟩, ⟨⟨false,3532⟩,⟨false,3654⟩⟩, ⟨⟨true,433⟩,⟨true,334⟩⟩,
        ⟨⟨false,3⟩,⟨false,100⟩⟩, ⟨⟨true,65⟩,⟨false,31⟩⟩], [
        ⟨⟨false,1030232534731⟩,⟨false,1030649120998⟩⟩,
        ⟨⟨true,58265748251⟩,⟨true,58187948993⟩⟩, ⟨⟨false,4439998248⟩,⟨false,4448966039⟩⟩,
        ⟨⟨true,384818892⟩,⟨true,383712397⟩⟩, ⟨⟨false,35506255⟩,⟨false,35645345⟩⟩,
        ⟨⟨true,3448044⟩,⟨true,3430346⟩⟩, ⟨⟨false,341365⟩,⟨false,343675⟩⟩,
        ⟨⟨true,35047⟩,⟨true,34682⟩⟩, ⟨⟨false,3553⟩,⟨false,3674⟩⟩, ⟨⟨true,435⟩,⟨true,336⟩⟩,
        ⟨⟨false,3⟩,⟨false,100⟩⟩, ⟨⟨true,65⟩,⟨false,31⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,1568656010746⟩,⟨false,1569193870588⟩⟩, [
        ⟨⟨false,1566134419429⟩,⟨false,1566675322992⟩⟩,
        ⟨⟨true,42493861436⟩,⟨true,42387703201⟩⟩, ⟨⟨false,5025217746⟩,⟨false,5036716435⟩⟩,
        ⟨⟨true,356802608⟩,⟨true,355513110⟩⟩, ⟨⟨false,36559841⟩,⟨false,36711525⟩⟩,
        ⟨⟨true,3371284⟩,⟨true,3352728⟩⟩, ⟨⟨false,342515⟩,⟨false,344916⟩⟩,
        ⟨⟨true,34725⟩,⟨true,34315⟩⟩, ⟨⟨false,3522⟩,⟨false,3692⟩⟩, ⟨⟨true,449⟩,⟨true,302⟩⟩,
        ⟨⟨true,13⟩,⟨false,132⟩⟩, ⟨⟨true,81⟩,⟨false,63⟩⟩], [
        ⟨⟨false,1568656010746⟩,⟨false,1569193870588⟩⟩,
        ⟨⟨true,42672265402⟩,⟨true,42566298858⟩⟩, ⟨⟨false,5043559769⟩,⟨false,5055096144⟩⟩,
        ⟨⟨true,358490722⟩,⟨true,357195646⟩⟩, ⟨⟨false,36731764⟩,⟨false,36884218⟩⟩,
        ⟨⟨true,3388644⟩,⟨true,3369986⟩⟩, ⟨⟨false,344311⟩,⟨false,346721⟩⟩,
        ⟨⟨true,34915⟩,⟨true,34502⟩⟩, ⟨⟨false,3543⟩,⟨false,3712⟩⟩, ⟨⟨true,451⟩,⟨true,304⟩⟩,
        ⟨⟨true,13⟩,⟨false,132⟩⟩, ⟨⟨true,81⟩,⟨false,63⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2049401553788⟩,⟨false,2050228094259⟩⟩, [
        ⟨⟨false,2044998087655⟩,⟨false,2045828458348⟩⟩, ⟨⟨true,880525282⟩,⟨true,725298503⟩⟩,
        ⟨⟨false,8776665768⟩,⟨false,8794373061⟩⟩, ⟨⟨true,7248006⟩,⟨true,5066540⟩⟩,
        ⟨⟨false,70090625⟩,⟨false,70364617⟩⟩, ⟨⟨true,74146⟩,⟨true,39293⟩⟩,
        ⟨⟨false,673524⟩,⟨false,678081⟩⟩, ⟨⟨true,929⟩,⟨true,211⟩⟩,
        ⟨⟨false,7004⟩,⟨false,7250⟩⟩, ⟨⟨true,104⟩,⟨false,93⟩⟩, ⟨⟨false,5⟩,⟨false,200⟩⟩,
        ⟨⟨true,96⟩,⟨false,96⟩⟩], [
        ⟨⟨false,2049401553788⟩,⟨false,2050228094259⟩⟩, ⟨⟨true,883481770⟩,⟨true,728513485⟩⟩,
        ⟨⟨false,8811831403⟩,⟨false,8829604241⟩⟩, ⟨⟨true,7281660⟩,⟨true,5089748⟩⟩,
        ⟨⟨false,70428676⟩,⟨false,70704152⟩⟩, ⟨⟨true,74534⟩,⟨true,39480⟩⟩,
        ⟨⟨false,677081⟩,⟨false,681658⟩⟩, ⟨⟨true,934⟩,⟨true,215⟩⟩,
        ⟨⟨false,7049⟩,⟨false,7288⟩⟩, ⟨⟨true,104⟩,⟨false,92⟩⟩, ⟨⟨false,5⟩,⟨false,200⟩⟩,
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
    ⟨true, ⟨⟨false,948237764727⟩,⟨false,948834372838⟩⟩, [
        ⟨⟨false,944353190896⟩,⟨false,944952599052⟩⟩,
        ⟨⟨true,84154738799⟩,⟨true,84052806389⟩⟩, ⟨⟨false,7740472634⟩,⟨false,7756305947⟩⟩,
        ⟨⟨true,736943191⟩,⟨true,734679554⟩⟩, ⟨⟨false,71567179⟩,⟨false,71875405⟩⟩,
        ⟨⟨true,7166711⟩,⟨true,7125920⟩⟩, ⟨⟨false,722562⟩,⟨false,727892⟩⟩,
        ⟨⟨true,75081⟩,⟨true,74365⟩⟩, ⟨⟨false,7736⟩,⟨false,7858⟩⟩, ⟨⟨true,849⟩,⟨true,793⟩⟩,
        ⟨⟨false,64⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,10⟩⟩], [
        ⟨⟨false,948237764727⟩,⟨false,948834372838⟩⟩,
        ⟨⟨true,84523768312⟩,⟨true,84421377586⟩⟩, ⟨⟨false,7776380298⟩,⟨false,7792301156⟩⟩,
        ⟨⟨true,740532498⟩,⟨true,738255274⟩⟩, ⟨⟨false,71929803⟩,⟨false,72239963⟩⟩,
        ⟨⟨true,7204309⟩,⟨true,7163254⟩⟩, ⟨⟨false,726456⟩,⟨false,731820⟩⟩,
        ⟨⟨true,75496⟩,⟨true,74776⟩⟩, ⟨⟨false,7780⟩,⟨false,7903⟩⟩, ⟨⟨true,855⟩,⟨true,800⟩⟩,
        ⟨⟨false,65⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,10⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,1627620630082⟩,⟨false,1628373696381⟩⟩, [
        ⟨⟨false,1623304350067⟩,⟨false,1624059988747⟩⟩,
        ⟨⟨true,105564994409⟩,⟨true,105418659559⟩⟩, ⟨⟨false,8601545385⟩,⟨false,8621594541⟩⟩,
        ⟨⟨true,775788845⟩,⟨true,773213330⟩⟩, ⟨⟨false,73393801⟩,⟨false,73724192⟩⟩,
        ⟨⟨true,7258075⟩,⟨true,7215715⟩⟩, ⟨⟨false,727072⟩,⟨false,732545⟩⟩,
        ⟨⟨true,75344⟩,⟨true,74579⟩⟩, ⟨⟨false,7729⟩,⟨false,7899⟩⟩, ⟨⟨true,881⟩,⟨true,777⟩⟩,
        ⟨⟨false,48⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,26⟩⟩], [
        ⟨⟨false,1627620630082⟩,⟨false,1628373696381⟩⟩,
        ⟨⟨true,105953417024⟩,⟨true,105806549975⟩⟩, ⟨⟨false,8638368972⟩,⟨false,8658512676⟩⟩,
        ⟨⟨true,779423746⟩,⟨true,776834092⟩⟩, ⟨⟨false,73758697⟩,⟨false,74091061⟩⟩,
        ⟨⟨true,7295791⟩,⟨true,7253164⟩⟩, ⟨⟨false,730972⟩,⟨false,736479⟩⟩,
        ⟨⟨true,75760⟩,⟨true,74990⟩⟩, ⟨⟨false,7773⟩,⟨false,7944⟩⟩, ⟨⟨true,887⟩,⟨true,784⟩⟩,
        ⟨⟨false,49⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,26⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,2063480859022⟩,⟨false,2064335794190⟩⟩, [
        ⟨⟨false,2058950513838⟩,⟨false,2059808192856⟩⟩,
        ⟨⟨true,94050002760⟩,⟨true,93874658904⟩⟩, ⟨⟨false,9028452967⟩,⟨false,9050189301⟩⟩,
        ⟨⟨true,757674451⟩,⟨true,754976992⟩⟩, ⟨⟨false,74220531⟩,⟨false,74559517⟩⟩,
        ⟨⟨true,7218611⟩,⟨true,7175624⟩⟩, ⟨⟨false,728997⟩,⟨false,734549⟩⟩,
        ⟨⟨true,75266⟩,⟨true,74453⟩⟩, ⟨⟨false,7716⟩,⟨false,7934⟩⟩, ⟨⟨true,897⟩,⟨true,745⟩⟩,
        ⟨⟨false,32⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,58⟩⟩], [
        ⟨⟨false,2063480859022⟩,⟨false,2064335794190⟩⟩,
        ⟨⟨true,94429315072⟩,⟨true,94253474335⟩⟩, ⟨⟨false,9065691295⟩,⟨false,9087524213⟩⟩,
        ⟨⟨true,761289536⟩,⟨true,758577771⟩⟩, ⟨⟨false,74586403⟩,⟨false,74927376⟩⟩,
        ⟨⟨true,7256278⟩,⟨true,7213024⟩⟩, ⟨⟨false,732900⟩,⟨false,738485⟩⟩,
        ⟨⟨true,75682⟩,⟨true,74863⟩⟩, ⟨⟨false,7760⟩,⟨false,7979⟩⟩, ⟨⟨true,903⟩,⟨true,752⟩⟩,
        ⟨⟨false,33⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,58⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,2313863362295⟩,⟨false,2314888851814⟩⟩, [
        ⟨⟨false,2308398342116⟩,⟨false,2309427017808⟩⟩,
        ⟨⟨true,72904289926⟩,⟨true,72701263930⟩⟩, ⟨⟨false,10891691212⟩,⟨false,10916718089⟩⟩,
        ⟨⟨true,587498799⟩,⟨true,584411232⟩⟩, ⟨⟨false,90267060⟩,⟨false,90658899⟩⟩,
        ⟨⟨true,5662937⟩,⟨true,5612891⟩⟩, ⟨⟨false,883393⟩,⟨false,889898⟩⟩,
        ⟨⟨true,59653⟩,⟨true,58687⟩⟩, ⟨⟨false,9304⟩,⟨false,9577⟩⟩, ⟨⟨true,754⟩,⟨true,552⟩⟩,
        ⟨⟨false,28⟩,⟨false,223⟩⟩, ⟨⟨true,102⟩,⟨false,90⟩⟩], [
        ⟨⟨false,2313863362295⟩,⟨false,2314888851814⟩⟩,
        ⟨⟨true,73198221435⟩,⟨true,72994699093⟩⟩, ⟨⟨false,10936985723⟩,⟨false,10962108552⟩⟩,
        ⟨⟨true,590332977⟩,⟨true,587229788⟩⟩, ⟨⟨false,90710434⟩,⟨false,91104531⟩⟩,
        ⟨⟨true,5692756⟩,⟨true,5642408⟩⟩, ⟨⟨false,888107⟩,⟨false,894646⟩⟩,
        ⟨⟨true,59984⟩,⟨true,59012⟩⟩, ⟨⟨false,9358⟩,⟨false,9632⟩⟩, ⟨⟨true,758⟩,⟨true,558⟩⟩,
        ⟨⟨false,29⟩,⟨false,224⟩⟩, ⟨⟨true,102⟩,⟨false,90⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
        (hz : (⟨⟨false,481036337152⟩,⟨false,515396075520⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 0 bands d0 d1 θ :=
    enclose (p := 0) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,481036337152⟩,⟨false,515396075520⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P0Z18B0
