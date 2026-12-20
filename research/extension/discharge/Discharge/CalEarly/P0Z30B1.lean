import Discharge.CalEarly.P0Z30D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P0Z30B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P0Z30D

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

private def midA : Iv := ⟨⟨false,191662915584⟩,⟨false,193273528320⟩⟩
private def halfA : Iv := ⟨⟨false,3622508481285⟩,⟨false,3622508994336⟩⟩
private def midB : Iv := ⟨⟨false,7482838467566⟩,⟨false,7484469631950⟩⟩
private def halfB : Iv := ⟨⟨false,3668667070696⟩,⟨false,3668687109296⟩⟩
private def midDiff : Iv := ⟨⟨true,7291196103630⟩,⟨true,7291175551982⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3612262850374⟩,⟨true,3612251252511⟩⟩,
    ⟨⟨false,128620066088⟩,⟨false,128620066771⟩⟩, ⟨⟨false,11914412⟩,⟨false,12014544⟩⟩,
    ⟨⟨true,22855106⟩,⟨true,22855067⟩⟩, ⟨⟨true,14520⟩,⟨true,14396⟩⟩,
    ⟨⟨false,30103⟩,⟨false,30106⟩⟩, ⟨⟨false,16⟩,⟨false,18⟩⟩, ⟨⟨true,22⟩,⟨true,21⟩⟩,
    ⟨⟨true,1⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3612251254231⟩,⟨false,3612262853493⟩⟩,
    ⟨⟨false,128649048465⟩,⟨false,128649095858⟩⟩, ⟨⟨false,448769915⟩,⟨false,448862085⟩⟩,
    ⟨⟨true,20103451⟩,⟨true,20102425⟩⟩, ⟨⟨true,496253⟩,⟨true,496160⟩⟩,
    ⟨⟨false,23509⟩,⟨false,23516⟩⟩, ⟨⟨false,540⟩,⟨false,544⟩⟩, ⟨⟨true,15⟩,⟨true,13⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,493253649047⟩,⟨false,493338383773⟩⟩, [
        ⟨⟨false,491320684963⟩,⟨false,491405826711⟩⟩,
        ⟨⟨true,42751675806⟩,⟨true,42735844022⟩⟩, ⟨⟨false,3855871139⟩,⟨false,3857871088⟩⟩,
        ⟨⟨true,359942927⟩,⟨true,359548412⟩⟩, ⟨⟨false,34510719⟩,⟨false,34575939⟩⟩,
        ⟨⟨true,3405022⟩,⟨true,3395207⟩⟩, ⟨⟨false,340995⟩,⟨false,342415⟩⟩,
        ⟨⟨true,35049⟩,⟨true,34828⟩⟩, ⟨⟨false,3593⟩,⟨false,3656⟩⟩, ⟨⟨true,405⟩,⟨true,357⟩⟩,
        ⟨⟨false,20⟩,⟨false,68⟩⟩, ⟨⟨true,33⟩,⟨false,15⟩⟩], [
        ⟨⟨false,493253649047⟩,⟨false,493338383773⟩⟩,
        ⟨⟨true,42931925361⟩,⟨true,42916191612⟩⟩, ⟨⟨false,3873174414⟩,⟨false,3875196717⟩⟩,
        ⟨⟨true,361649197⟩,⟨true,361251006⟩⟩, ⟨⟨false,34681751⟩,⟨false,34747519⟩⟩,
        ⟨⟨true,3422581⟩,⟨true,3412686⟩⟩, ⟨⟨false,342806⟩,⟨false,344239⟩⟩,
        ⟨⟨true,35242⟩,⟨true,35018⟩⟩, ⟨⟨false,3614⟩,⟨false,3675⟩⟩, ⟨⟨true,406⟩,⟨true,358⟩⟩,
        ⟨⟨false,20⟩,⟨false,68⟩⟩, ⟨⟨true,33⟩,⟨false,15⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1036308432478⟩,⟨false,1036437971212⟩⟩, [
        ⟨⟨false,1034069003945⟩,⟨false,1034199658463⟩⟩,
        ⟨⟨true,58527225143⟩,⟨true,58503011490⟩⟩, ⟨⟨false,4467027488⟩,⟨false,4470530883⟩⟩,
        ⟨⟨true,386755275⟩,⟨true,386232121⟩⟩, ⟨⟨false,35753584⟩,⟨false,35828763⟩⟩,
        ⟨⟨true,3466060⟩,⟨true,3455477⟩⟩, ⟨⟨false,343985⟩,⟨false,345493⟩⟩,
        ⟨⟨true,35232⟩,⟨true,34962⟩⟩, ⟨⟨false,3583⟩,⟨false,3694⟩⟩, ⟨⟨true,437⟩,⟨true,341⟩⟩,
        ⟨⟨false,4⟩,⟨false,100⟩⟩, ⟨⟨true,65⟩,⟨false,31⟩⟩], [
        ⟨⟨false,1036308432478⟩,⟨false,1036437971212⟩⟩,
        ⟨⟨true,58720828715⟩,⟨true,58696768258⟩⟩, ⟨⟨false,4484953272⟩,⟨false,4488482603⟩⟩,
        ⟨⟨true,388492027⟩,⟨true,387964925⟩⟩, ⟨⟨false,35926124⟩,⟨false,36001869⟩⟩,
        ⟨⟨true,3483698⟩,⟨true,3473032⟩⟩, ⟨⟨false,345798⟩,⟨false,347321⟩⟩,
        ⟨⟨true,35425⟩,⟨true,35153⟩⟩, ⟨⟨false,3604⟩,⟨false,3713⟩⟩, ⟨⟨true,438⟩,⟨true,342⟩⟩,
        ⟨⟨false,4⟩,⟨false,100⟩⟩, ⟨⟨true,65⟩,⟨false,31⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,1573191175930⟩,⟨false,1573364517875⟩⟩, [
        ⟨⟨false,1570650937221⟩,⟨false,1570826083531⟩⟩,
        ⟨⟨true,43014731040⟩,⟨true,42981807260⟩⟩, ⟨⟨false,5066923014⟩,⟨false,5071887949⟩⟩,
        ⟨⟨true,360603621⟩,⟨true,359955155⟩⟩, ⟨⟨false,36970267⟩,⟨false,37055154⟩⟩,
        ⟨⟨true,3407113⟩,⟨true,3395784⟩⟩, ⟨⟨false,346907⟩,⟨false,348504⟩⟩,
        ⟨⟨true,35101⟩,⟨true,34783⟩⟩, ⟨⟨false,3573⟩,⟨false,3732⟩⟩, ⟨⟨true,453⟩,⟨true,309⟩⟩,
        ⟨⟨true,12⟩,⟨false,132⟩⟩, ⟨⟨true,81⟩,⟨false,63⟩⟩], [
        ⟨⟨false,1573191175930⟩,⟨false,1573364517875⟩⟩,
        ⟨⟨true,43195193021⟩,⟨true,43162476472⟩⟩, ⟨⟨false,5085458201⟩,⟨false,5090452547⟩⟩,
        ⟨⟨true,362310825⟩,⟨true,361658150⟩⟩, ⟨⟨false,37144280⟩,⟨false,37229754⟩⟩,
        ⟨⟨true,3424675⟩,⟨true,3413262⟩⟩, ⟨⟨false,348724⟩,⟨false,350335⟩⟩,
        ⟨⟨true,35294⟩,⟨true,34974⟩⟩, ⟨⟨false,3594⟩,⟨false,3751⟩⟩, ⟨⟨true,454⟩,⟨true,310⟩⟩,
        ⟨⟨true,12⟩,⟨false,132⟩⟩, ⟨⟨true,81⟩,⟨false,63⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2049817044837⟩,⟨false,2050071062485⟩⟩, [
        ⟨⟨false,2045413871590⟩,⟨false,2045670058677⟩⟩,
        ⟨⟨true,1775680363⟩,⟨true,1727165305⟩⟩, ⟨⟨false,8783168883⟩,⟨false,8790010184⟩⟩,
        ⟨⟨true,14450301⟩,⟨true,13429079⟩⟩, ⟨⟨false,70164662⟩,⟨false,70311446⟩⟩,
        ⟨⟨true,143912⟩,⟨true,123237⟩⟩, ⟨⟨false,674439⟩,⟨false,677391⟩⟩,
        ⟨⟨true,1667⟩,⟨true,1134⟩⟩, ⟨⟨false,7019⟩,⟨false,7237⟩⟩, ⟨⟨true,114⟩,⟨false,80⟩⟩,
        ⟨⟨false,5⟩,⟨false,198⟩⟩, ⟨⟨true,96⟩,⟨false,96⟩⟩], [
        ⟨⟨false,2049817044837⟩,⟨false,2050071062485⟩⟩,
        ⟨⟨true,1782517981⟩,⟨true,1734300823⟩⟩, ⟨⟨false,8818348970⟩,⟨false,8825237424⟩⟩,
        ⟨⟨true,14521105⟩,⟨true,13492199⟩⟩, ⟨⟨false,70502951⟩,⟨false,70650847⟩⟩,
        ⟨⟨true,144691⟩,⟨true,123860⟩⟩, ⟨⟨false,677992⟩,⟨false,680970⟩⟩,
        ⟨⟨true,1674⟩,⟨true,1141⟩⟩, ⟨⟨false,7062⟩,⟨false,7276⟩⟩, ⟨⟨true,111⟩,⟨false,82⟩⟩,
        ⟨⟨false,6⟩,⟨false,199⟩⟩, ⟨⟨true,96⟩,⟨false,96⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
    ⟨true, ⟨⟨false,957427411678⟩,⟨false,957585509647⟩⟩, [
        ⟨⟨false,953506178663⟩,⟨false,953666321510⟩⟩,
        ⟨⟨true,84919713707⟩,⟨true,84886727012⟩⟩, ⟨⟨false,7818827950⟩,⟨false,7825751538⟩⟩,
        ⟨⟨true,743428962⟩,⟨true,742238444⟩⟩, ⟨⟨false,72312709⟩,⟨false,72495397⟩⟩,
        ⟨⟨true,7227101⟩,⟨true,7200813⟩⟩, ⟨⟨false,730202⟩,⟨false,733861⟩⟩,
        ⟨⟨true,75679⟩,⟨true,75155⟩⟩, ⟨⟨false,7821⟩,⟨false,7918⟩⟩, ⟨⟨true,857⟩,⟨true,805⟩⟩,
        ⟨⟨false,65⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,11⟩⟩], [
        ⟨⟨false,957427411678⟩,⟨false,957585509647⟩⟩,
        ⟨⟨true,85292232411⟩,⟨true,85258848628⟩⟩, ⟨⟨false,7855086694⟩,⟨false,7862080178⟩⟩,
        ⟨⟨true,747050752⟩,⟨true,745849501⟩⟩, ⟨⟨false,72678937⟩,⟨false,72863165⟩⟩,
        ⟨⟨true,7265017⟩,⟨true,7238521⟩⟩, ⟨⟨false,734132⟩,⟨false,737817⟩⟩,
        ⟨⟨true,76095⟩,⟨true,75569⟩⟩, ⟨⟨false,7863⟩,⟨false,7963⟩⟩, ⟨⟨true,860⟩,⟨true,809⟩⟩,
        ⟨⟨false,65⟩,⟨false,115⟩⟩, ⟨⟨true,39⟩,⟨false,10⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,1639116269801⟩,⟨false,1639322132133⟩⟩, [
        ⟨⟨false,1634762041920⟩,⟨false,1634969120339⟩⟩,
        ⟨⟨true,106394204991⟩,⟨true,106341928146⟩⟩, ⟨⟨false,8683825260⟩,⟨false,8693469004⟩⟩,
        ⟨⟨true,782369468⟩,⟨true,780954830⟩⟩, ⟨⟨false,74148141⟩,⟨false,74347859⟩⟩,
        ⟨⟨true,7318597⟩,⟨true,7291043⟩⟩, ⟨⟨false,734735⟩,⟨false,738519⟩⟩,
        ⟨⟨true,75942⟩,⟨true,75370⟩⟩, ⟨⟨false,7814⟩,⟨false,7959⟩⟩, ⟨⟨true,889⟩,⟨true,789⟩⟩,
        ⟨⟨false,49⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,27⟩⟩], [
        ⟨⟨false,1639116269801⟩,⟨false,1639322132133⟩⟩,
        ⟨⟨true,106786190791⟩,⟨true,106733433832⟩⟩, ⟨⟨false,8721003148⟩,⟨false,8730723599⟩⟩,
        ⟨⟨true,786036975⟩,⟨true,784611090⟩⟩, ⟨⟨false,74516649⟩,⟨false,74717941⟩⟩,
        ⟨⟨true,7356636⟩,⟨true,7328867⟩⟩, ⟨⟨false,738673⟩,⟨false,742481⟩⟩,
        ⟨⟨true,76359⟩,⟨true,75784⟩⟩, ⟨⟨false,7856⟩,⟨false,8004⟩⟩, ⟨⟨true,892⟩,⟨true,793⟩⟩,
        ⟨⟨false,49⟩,⟨false,147⟩⟩, ⟨⟨true,71⟩,⟨false,26⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,2073757746175⟩,⟨false,2074005236754⟩⟩, [
        ⟨⟨false,2069190323088⟩,⟨false,2069438896994⟩⟩,
        ⟨⟨true,94907938506⟩,⟨true,94842283064⟩⟩, ⟨⟨false,9109703710⟩,⟨false,9120222582⟩⟩,
        ⟨⟨true,764292790⟩,⟨true,762800583⟩⟩, ⟨⟨false,74973527⟩,⟨false,75179354⟩⟩,
        ⟨⟨true,7279175⟩,⟨true,7251135⟩⟩, ⟨⟨false,736660⟩,⟨false,740514⟩⟩,
        ⟨⟨true,75864⟩,⟨true,75244⟩⟩, ⟨⟨false,7801⟩,⟨false,7994⟩⟩, ⟨⟨true,905⟩,⟨true,757⟩⟩,
        ⟨⟨false,33⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,59⟩⟩], [
        ⟨⟨false,2073757746175⟩,⟨false,2074005236754⟩⟩,
        ⟨⟨true,95290846258⟩,⟨true,95224741419⟩⟩, ⟨⟨false,9147295103⟩,⟨false,9157892601⟩⟩,
        ⟨⟨true,767940527⟩,⟨true,766436923⟩⟩, ⟨⟨false,75343008⟩,⟨false,75550419⟩⟩,
        ⟨⟨true,7317167⟩,⟨true,7288912⟩⟩, ⟨⟨false,740600⟩,⟨false,744479⟩⟩,
        ⟨⟨true,76281⟩,⟨true,75658⟩⟩, ⟨⟨false,7843⟩,⟨false,8039⟩⟩, ⟨⟨true,908⟩,⟨true,761⟩⟩,
        ⟨⟨false,33⟩,⟨false,179⟩⟩, ⟨⟨true,87⟩,⟨false,58⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,2321922030555⟩,⟨false,2322228825425⟩⟩, [
        ⟨⟨false,2316428568105⟩,⟨false,2316736686553⟩⟩,
        ⟨⟨true,73946097361⟩,⟨true,73870337244⟩⟩, ⟨⟨false,10957010288⟩,⟨false,10968617178⟩⟩,
        ⟨⟨true,595546464⟩,⟨true,593922512⟩⟩, ⟨⟨false,90887956⟩,⟨false,91117123⟩⟩,
        ⟨⟨true,5736011⟩,⟨true,5704259⟩⟩, ⟨⟨false,889849⟩,⟨false,894279⟩⟩,
        ⟨⟨true,60369⟩,⟨true,59642⟩⟩, ⟨⟨false,9378⟩,⟨false,9623⟩⟩, ⟨⟨true,763⟩,⟨true,566⟩⟩,
        ⟨⟨false,29⟩,⟨false,223⟩⟩, ⟨⟨true,102⟩,⟨false,91⟩⟩], [
        ⟨⟨false,2321922030555⟩,⟨false,2322228825425⟩⟩,
        ⟨⟨true,74244398770⟩,⟨true,74168202845⟩⟩, ⟨⟨false,11002586264⟩,⟨false,11014267152⟩⟩,
        ⟨⟨true,598420067⟩,⟨true,596784069⟩⟩, ⟨⟨false,91334282⟩,⟨false,91565222⟩⟩,
        ⟨⟨true,5766221⟩,⟨true,5734222⟩⟩, ⟨⟨false,894589⟩,⟨false,899046⟩⟩,
        ⟨⟨true,60703⟩,⟨true,59972⟩⟩, ⟨⟨false,9430⟩,⟨false,9675⟩⟩, ⟨⟨true,766⟩,⟨true,570⟩⟩,
        ⟨⟨false,29⟩,⟨false,223⟩⟩, ⟨⟨true,103⟩,⟨false,90⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
        (hz : (⟨⟨false,1022202216448⟩,⟨false,1030792151040⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 0 bands d0 d1 θ :=
    enclose (p := 0) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,1022202216448⟩,⟨false,1030792151040⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P0Z30B1
