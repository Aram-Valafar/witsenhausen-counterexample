import Discharge.CalEarly.P0Z17D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P0Z17B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P0Z17D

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

private def midA : Iv := ⟨⟨false,77309411328⟩,⟨false,83751862272⟩⟩
private def halfA : Iv := ⟨⟨false,3622483028627⟩,⟨false,3622483887286⟩⟩
private def midB : Iv := ⟨⟨false,7367047937250⟩,⟨false,7373570187863⟩⟩
private def halfB : Iv := ⟨⟨false,3667255497294⟩,⟨false,3667334438306⟩⟩
private def midDiff : Iv := ⟨⟨true,7289818325591⟩,⟨true,7289738525922⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3611485221259⟩,⟨true,3611440129659⟩⟩,
    ⟨⟨false,128620099317⟩,⟨false,128620100459⟩⟩, ⟨⟨false,4805915⟩,⟨false,5206416⟩⟩,
    ⟨⟨true,22856876⟩,⟨true,22856811⟩⟩, ⟨⟨true,6293⟩,⟨true,5807⟩⟩,
    ⟨⟨false,30109⟩,⟨false,30111⟩⟩, ⟨⟨false,6⟩,⟨false,8⟩⟩, ⟨⟨true,22⟩,⟨true,21⟩⟩,
    ⟨⟨true,1⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3611440207193⟩,⟨false,3611485220802⟩⟩,
    ⟨⟨false,128645780256⟩,⟨false,128645959647⟩⟩, ⟨⟨false,442270576⟩,⟨false,442638376⟩⟩,
    ⟨⟨true,20175607⟩,⟨true,20171548⟩⟩, ⟨⟨true,490513⟩,⟨true,490164⟩⟩,
    ⟨⟨false,23663⟩,⟨false,23676⟩⟩, ⟨⟨false,535⟩,⟨false,539⟩⟩, ⟨⟨true,15⟩,⟨true,13⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,488252904230⟩,⟨false,488546766921⟩⟩, [
        ⟨⟨false,486341329210⟩,⟨false,486635997605⟩⟩,
        ⟨⟨true,42316718875⟩,⟨true,42267080926⟩⟩, ⟨⟨false,3810640512⟩,⟨false,3816960822⟩⟩,
        ⟨⟨true,355989520⟩,⟨true,355081426⟩⟩, ⟨⟨false,34060322⟩,⟨false,34184805⟩⟩,
        ⟨⟨true,3365548⟩,⟨true,3348962⟩⟩, ⟨⟨false,336172⟩,⟨false,338362⟩⟩,
        ⟨⟨true,34628⟩,⟨true,34316⟩⟩, ⟨⟨false,3540⟩,⟨false,3611⟩⟩, ⟨⟨true,399⟩,⟨true,349⟩⟩,
        ⟨⟨false,19⟩,⟨false,68⟩⟩, ⟨⟨true,33⟩,⟨false,15⟩⟩], [
        ⟨⟨false,488252904230⟩,⟨false,488546766921⟩⟩,
        ⟨⟨true,42494872201⟩,⟨true,42445303657⟩⟩, ⟨⟨false,3827728867⟩,⟨false,3834079476⟩⟩,
        ⟨⟨true,357674951⟩,⟨true,356761884⟩⟩, ⟨⟨false,34229041⟩,⟨false,34354247⟩⟩,
        ⟨⟨true,3382879⟩,⟨true,3366201⟩⟩, ⟨⟨false,337958⟩,⟨false,340161⟩⟩,
        ⟨⟨true,34817⟩,⟨true,34505⟩⟩, ⟨⟨false,3558⟩,⟨false,3631⟩⟩, ⟨⟨true,401⟩,⟨true,351⟩⟩,
        ⟨⟨false,19⟩,⟨false,68⟩⟩, ⟨⟨true,33⟩,⟨false,15⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1029464406943⟩,⟨false,1029880529265⟩⟩, [
        ⟨⟨false,1027248171309⟩,⟨false,1027666217442⟩⟩,
        ⟨⟨true,58015398071⟩,⟨true,57937659243⟩⟩, ⟨⟨false,4417241593⟩,⟨false,4426147273⟩⟩,
        ⟨⟨true,382634715⟩,⟨true,381536911⟩⟩, ⟨⟨false,35291335⟩,⟨false,35429249⟩⟩,
        ⟨⟨true,3426153⟩,⟨true,3408601⟩⟩, ⟨⟨false,339128⟩,⟨false,341420⟩⟩,
        ⟨⟨true,34808⟩,⟨true,34448⟩⟩, ⟨⟨false,3530⟩,⟨false,3649⟩⟩, ⟨⟨true,431⟩,⟨true,333⟩⟩,
        ⟨⟨false,3⟩,⟨false,100⟩⟩, ⟨⟨true,65⟩,⟨false,31⟩⟩], [
        ⟨⟨false,1029464406943⟩,⟨false,1029880529265⟩⟩,
        ⟨⟨true,58206803382⟩,⟨true,58129195333⟩⟩, ⟨⟨false,4434947343⟩,⟨false,4443887014⟩⟩,
        ⟨⟨true,384350374⟩,⟨true,383247307⟩⟩, ⟨⟨false,35461542⟩,⟨false,35600208⟩⟩,
        ⟨⟨true,3443561⟩,⟨true,3425915⟩⟩, ⟨⟨false,340918⟩,⟨false,343222⟩⟩,
        ⟨⟨true,34997⟩,⟨true,34637⟩⟩, ⟨⟨false,3548⟩,⟨false,3669⟩⟩, ⟨⟨true,433⟩,⟨true,335⟩⟩,
        ⟨⟨false,3⟩,⟨false,100⟩⟩, ⟨⟨true,65⟩,⟨false,31⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,1568093753595⟩,⟨false,1568631222698⟩⟩, [
        ⟨⟨false,1565574513518⟩,⟨false,1566115014152⟩⟩,
        ⟨⟨true,42426846237⟩,⟨true,42320958549⟩⟩, ⟨⟨false,5020553662⟩,⟨false,5032021858⟩⟩,
        ⟨⟨true,356319220⟩,⟨true,355033239⟩⟩, ⟨⟨false,36516193⟩,⟨false,36667446⟩⟩,
        ⟨⟨true,3366787⟩,⟨true,3348275⟩⟩, ⟨⟨false,342070⟩,⟨false,344464⟩⟩,
        ⟨⟨true,34677⟩,⟨true,34268⟩⟩, ⟨⟨false,3520⟩,⟨false,3687⟩⟩, ⟨⟨true,447⟩,⟨true,301⟩⟩,
        ⟨⟨true,13⟩,⟨false,132⟩⟩, ⟨⟨true,81⟩,⟨false,63⟩⟩], [
        ⟨⟨false,1568093753595⟩,⟨false,1568631222698⟩⟩,
        ⟨⟨true,42605008905⟩,⟨true,42499312764⟩⟩, ⟨⟨false,5038873722⟩,⟨false,5050379563⟩⟩,
        ⟨⟨true,358005083⟩,⟨true,356713544⟩⟩, ⟨⟨false,36687886⟩,⟨false,36839912⟩⟩,
        ⟨⟨true,3384118⟩,⟨true,3365514⟩⟩, ⟨⟨false,343867⟩,⟨false,346270⟩⟩,
        ⟨⟨true,34865⟩,⟨true,34457⟩⟩, ⟨⟨false,3538⟩,⟨false,3707⟩⟩, ⟨⟨true,449⟩,⟨true,303⟩⟩,
        ⟨⟨true,13⟩,⟨false,132⟩⟩, ⟨⟨true,81⟩,⟨false,63⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2049391329034⟩,⟨false,2050217856152⟩⟩, [
        ⟨⟨false,2044987909045⟩,⟨false,2045818250153⟩⟩, ⟨⟨true,763993886⟩,⟨true,609058129⟩⟩,
        ⟨⟨false,8776606454⟩,⟨false,8794280588⟩⟩, ⟨⟨true,6324071⟩,⟨true,4146362⟩⟩,
        ⟨⟨false,70090161⟩,⟨false,70363712⟩⟩, ⟨⟨true,65328⟩,⟨true,30519⟩⟩,
        ⟨⟨false,673522⟩,⟨false,678068⟩⟩, ⟨⟨true,834⟩,⟨true,122⟩⟩,
        ⟨⟨false,7008⟩,⟨false,7249⟩⟩, ⟨⟨true,102⟩,⟨false,94⟩⟩, ⟨⟨false,5⟩,⟨false,200⟩⟩,
        ⟨⟨true,96⟩,⟨false,96⟩⟩], [
        ⟨⟨false,2049391329034⟩,⟨false,2050217856152⟩⟩, ⟨⟨true,766488345⟩,⟨true,611810887⟩⟩,
        ⟨⟨false,8811771599⟩,⟨false,8829511581⟩⟩, ⟨⟨true,6353311⟩,⟨true,4165168⟩⟩,
        ⟨⟨false,70428202⟩,⟨false,70703241⟩⟩, ⟨⟨true,65664⟩,⟨true,30665⟩⟩,
        ⟨⟨false,677080⟩,⟨false,681649⟩⟩, ⟨⟨true,838⟩,⟨true,123⟩⟩,
        ⟨⟨false,7048⟩,⟨false,7288⟩⟩, ⟨⟨true,101⟩,⟨false,94⟩⟩, ⟨⟨false,5⟩,⟨false,200⟩⟩,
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
    ⟨true, ⟨⟨false,947078416378⟩,⟨false,947674303995⟩⟩, [
        ⟨⟨false,943198926636⟩,⟨false,943797596506⟩⟩,
        ⟨⟨true,84048031075⟩,⟨true,83946409992⟩⟩, ⟨⟨false,7730372419⟩,⟨false,7746154670⟩⟩,
        ⟨⟨true,735952624⟩,⟨true,733696131⟩⟩, ⟨⟨false,71469347⟩,⟨false,71776639⟩⟩,
        ⟨⟨true,7156683⟩,⟨true,7116013⟩⟩, ⟨⟨false,721546⟩,⟨false,726855⟩⟩,
        ⟨⟨true,74972⟩,⟨true,74261⟩⟩, ⟨⟨false,7723⟩,⟨false,7847⟩⟩, ⟨⟨true,847⟩,⟨true,793⟩⟩,
        ⟨⟨false,64⟩,⟨false,114⟩⟩, ⟨⟨true,38⟩,⟨false,10⟩⟩], [
        ⟨⟨false,947078416378⟩,⟨false,947674303995⟩⟩,
        ⟨⟨true,84416565597⟩,⟨true,84314486689⟩⟩, ⟨⟨false,7766230891⟩,⟨false,7782100518⟩⟩,
        ⟨⟨true,739536918⟩,⟨true,737266865⟩⟩, ⟨⟨false,71831458⟩,⟨false,72140679⟩⟩,
        ⟨⟨true,7194226⟩,⟨true,7153294⟩⟩, ⟨⟨false,725428⟩,⟨false,730781⟩⟩,
        ⟨⟨true,75388⟩,⟨true,74669⟩⟩, ⟨⟨false,7770⟩,⟨false,7891⟩⟩, ⟨⟨true,854⟩,⟨true,798⟩⟩,
        ⟨⟨false,64⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,10⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,1626169417576⟩,⟨false,1626921514831⟩⟩, [
        ⟨⟨false,1621858493432⟩,⟨false,1622613160307⟩⟩,
        ⟨⟨true,105445936740⟩,⟨true,105300055147⟩⟩, ⟨⟨false,8590891857⟩,⟨false,8610880078⟩⟩,
        ⟨⟨true,774771102⟩,⟨true,772203383⟩⟩, ⟨⟨false,73294648⟩,⟨false,73624067⟩⟩,
        ⟨⟨true,7247977⟩,⟨true,7205738⟩⟩, ⟨⟨false,726053⟩,⟨false,731505⟩⟩,
        ⟨⟨true,75235⟩,⟨true,74474⟩⟩, ⟨⟨false,7716⟩,⟨false,7888⟩⟩, ⟨⟨true,879⟩,⟨true,777⟩⟩,
        ⟨⟨false,48⟩,⟨false,146⟩⟩, ⟨⟨true,70⟩,⟨false,26⟩⟩], [
        ⟨⟨false,1626169417576⟩,⟨false,1626921514831⟩⟩,
        ⟨⟨true,105833850922⟩,⟨true,105687437639⟩⟩, ⟨⟨false,8627665586⟩,⟨false,8647748177⟩⟩,
        ⟨⟨true,778400954⟩,⟨true,775819125⟩⟩, ⟨⟨false,73659028⟩,⟨false,73990418⟩⟩,
        ⟨⟨true,7285639⟩,⟨true,7243141⟩⟩, ⟨⟨false,729942⟩,⟨false,735437⟩⟩,
        ⟨⟨true,75652⟩,⟨true,74883⟩⟩, ⟨⟨false,7763⟩,⟨false,7932⟩⟩, ⟨⟨true,886⟩,⟨true,782⟩⟩,
        ⟨⟨false,48⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,26⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,2062192384800⟩,⟨false,2063046270443⟩⟩, [
        ⟨⟨false,2057667263316⟩,⟨false,2058523888255⟩⟩,
        ⟨⟨true,93924660757⟩,⟨true,93749831411⟩⟩, ⟨⟨false,9018066444⟩,⟨false,9039739810⟩⟩,
        ⟨⟨true,756644461⟩,⟨true,753954888⟩⟩, ⟨⟨false,74121967⟩,⟨false,74459978⟩⟩,
        ⟨⟨true,7208484⟩,⟨true,7165619⟩⟩, ⟨⟨false,727981⟩,⟨false,733511⟩⟩,
        ⟨⟨true,75157⟩,⟨true,74347⟩⟩, ⟨⟨false,7703⟩,⟨false,7923⟩⟩, ⟨⟨true,895⟩,⟨true,745⟩⟩,
        ⟨⟨false,32⟩,⟨false,178⟩⟩, ⟨⟨true,86⟩,⟨false,58⟩⟩], [
        ⟨⟨false,2062192384800⟩,⟨false,2063046270443⟩⟩,
        ⟨⟨true,94303458525⟩,⟨true,94128132816⟩⟩, ⟨⟨false,9055255210⟩,⟨false,9077024980⟩⟩,
        ⟨⟨true,760254484⟩,⟨true,757550630⟩⟩, ⟨⟨false,74487325⟩,⟨false,74827321⟩⟩,
        ⟨⟨true,7246098⟩,⟨true,7202971⟩⟩, ⟨⟨false,731872⟩,⟨false,737446⟩⟩,
        ⟨⟨true,75574⟩,⟨true,74756⟩⟩, ⟨⟨false,7750⟩,⟨false,7967⟩⟩, ⟨⟨true,902⟩,⟨true,750⟩⟩,
        ⟨⟨false,32⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,58⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,2312871973358⟩,⟨false,2313896512409⟩⟩, [
        ⟨⟨false,2307410990272⟩,⟨false,2308438708169⟩⟩,
        ⟨⟨true,72752918159⟩,⟨true,72550412215⟩⟩, ⟨⟨false,10883676732⟩,⟨false,10908637745⟩⟩,
        ⟨⟨true,586245853⟩,⟨true,583166441⟩⟩, ⟨⟨false,90190034⟩,⟨false,90580872⟩⟩,
        ⟨⟨true,5650680⟩,⟨true,5600761⟩⟩, ⟨⟨false,882591⟩,⟨false,889074⟩⟩,
        ⟨⟨true,59521⟩,⟨true,58559⟩⟩, ⟨⟨false,9295⟩,⟨false,9569⟩⟩, ⟨⟨true,751⟩,⟨true,552⟩⟩,
        ⟨⟨false,28⟩,⟨false,222⟩⟩, ⟨⟨true,102⟩,⟨false,90⟩⟩], [
        ⟨⟨false,2312871973358⟩,⟨false,2313896512409⟩⟩,
        ⟨⟨true,73046223489⟩,⟨true,72843221632⟩⟩, ⟨⟨false,10928932469⟩,⟨false,10953989256⟩⟩,
        ⟨⟨true,589073905⟩,⟨true,585978893⟩⟩, ⟨⟨false,90632995⟩,⟨false,91026101⟩⟩,
        ⟨⟨true,5680438⟩,⟨true,5630214⟩⟩, ⟨⟨false,887290⟩,⟨false,893823⟩⟩,
        ⟨⟨true,59853⟩,⟨true,58882⟩⟩, ⟨⟨false,9351⟩,⟨false,9622⟩⟩, ⟨⟨true,757⟩,⟨true,556⟩⟩,
        ⟨⟨false,28⟩,⟨false,224⟩⟩, ⟨⟨true,102⟩,⟨false,90⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
        (hz : (⟨⟨false,412316860416⟩,⟨false,446676598784⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 0 bands d0 d1 θ :=
    enclose (p := 0) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,412316860416⟩,⟨false,446676598784⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P0Z17B0
