import Discharge.CalEarly.P0Z10D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P0Z10B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P0Z10D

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

private def midA : Iv := ⟨⟨true,64424509440⟩,⟨true,51539607552⟩⟩
private def halfA : Iv := ⟨⟨false,3622480280928⟩,⟨false,3622481517396⟩⟩
private def midB : Iv := ⟨⟨false,7223590973931⟩,⟨false,7236634505584⟩⟩
private def halfB : Iv := ⟨⟨false,3665535202442⟩,⟨false,3665692595741⟩⟩
private def midDiff : Iv := ⟨⟨true,7288174113136⟩,⟨true,7288015483371⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3610555165393⟩,⟨true,3610468526803⟩⟩,
    ⟨⟨false,128620102457⟩,⟨false,128620104100⟩⟩, ⟨⟨true,4004944⟩,⟨true,3203949⟩⟩,
    ⟨⟨true,22857067⟩,⟨true,22856977⟩⟩, ⟨⟨false,3871⟩,⟨false,4841⟩⟩,
    ⟨⟨false,30109⟩,⟨false,30112⟩⟩, ⟨⟨true,6⟩,⟨true,4⟩⟩, ⟨⟨true,22⟩,⟨true,21⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3610465753674⟩,⟨false,3610558246456⟩⟩,
    ⟨⟨false,128641973455⟩,⟨false,128642328199⟩⟩, ⟨⟨false,434194386⟩,⟨false,434929633⟩⟩,
    ⟨⟨true,20264423⟩,⟨true,20256320⟩⟩, ⟨⟨true,483346⟩,⟨true,482655⟩⟩,
    ⟨⟨false,23854⟩,⟨false,23876⟩⟩, ⟨⟨false,528⟩,⟨false,532⟩⟩, ⟨⟨true,16⟩,⟨true,14⟩⟩,
    ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,482126825627⟩,⟨false,482693398477⟩⟩, [
        ⟨⟨false,480237593849⟩,⟨false,480805375657⟩⟩,
        ⟨⟨true,41829423489⟩,⟨true,41737047154⟩⟩, ⟨⟨false,3762946708⟩,⟨false,3774673829⟩⟩,
        ⟨⟨true,352201668⟩,⟨true,350653960⟩⟩, ⟨⟨false,33638452⟩,⟨false,33836604⟩⟩,
        ⟨⟨true,3332884⟩,⟨true,3307900⟩⟩, ⟨⟨false,332102⟩,⟨false,335253⟩⟩,
        ⟨⟨true,34325⟩,⟨true,33911⟩⟩, ⟨⟨false,3499⟩,⟨false,3581⟩⟩, ⟨⟨true,397⟩,⟨true,346⟩⟩,
        ⟨⟨false,18⟩,⟨false,68⟩⟩, ⟨⟨true,33⟩,⟨false,15⟩⟩], [
        ⟨⟨false,482126825627⟩,⟨false,482693398477⟩⟩,
        ⟨⟨true,42005539363⟩,⟨true,41913189982⟩⟩, ⟨⟨false,3779837326⟩,⟨false,3791604223⟩⟩,
        ⟨⟨true,353869449⟩,⟨true,352315103⟩⟩, ⟨⟨false,33805260⟩,⟨false,34004358⟩⟩,
        ⟨⟨true,3350052⟩,⟨true,3324942⟩⟩, ⟨⟨false,333871⟩,⟨false,337035⟩⟩,
        ⟨⟨true,34517⟩,⟨true,34094⟩⟩, ⟨⟨false,3518⟩,⟨false,3603⟩⟩, ⟨⟨true,399⟩,⟨true,348⟩⟩,
        ⟨⟨false,19⟩,⟨false,68⟩⟩, ⟨⟨true,33⟩,⟨false,15⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1021065167281⟩,⟨false,1021856290157⟩⟩, [
        ⟨⟨false,1018872060768⟩,⟨false,1019666009818⟩⟩,
        ⟨⟨true,57483102998⟩,⟨true,57338038167⟩⟩, ⟨⟨false,4366804515⟩,⟨false,4382464087⟩⟩,
        ⟨⟨true,378808707⟩,⟨true,376994978⟩⟩, ⟨⟨false,34864556⟩,⟨false,35080511⟩⟩,
        ⟨⟨true,3393530⟩,⟨true,3367329⟩⟩, ⟨⟨false,335049⟩,⟨false,338314⟩⟩,
        ⟨⟨true,34506⟩,⟨true,34043⟩⟩, ⟨⟨false,3489⟩,⟨false,3619⟩⟩, ⟨⟨true,429⟩,⟨true,330⟩⟩,
        ⟨⟨false,2⟩,⟨false,100⟩⟩, ⟨⟨true,65⟩,⟨false,31⟩⟩], [
        ⟨⟨false,1021065167281⟩,⟨false,1021856290157⟩⟩,
        ⟨⟨true,57672429135⟩,⟨true,57527459651⟩⟩, ⟨⟨false,4384311075⟩,⟨false,4400014284⟩⟩,
        ⟨⟨true,380506684⟩,⟨true,378685999⟩⟩, ⟨⟨false,35032853⟩,⟨false,35249779⟩⟩,
        ⟨⟨true,3410775⟩,⟨true,3384446⟩⟩, ⟨⟨false,336822⟩,⟨false,340099⟩⟩,
        ⟨⟨true,34699⟩,⟨true,34226⟩⟩, ⟨⟨false,3508⟩,⟨false,3641⟩⟩, ⟨⟨true,431⟩,⟨true,332⟩⟩,
        ⟨⟨false,3⟩,⟨false,100⟩⟩, ⟨⟨true,65⟩,⟨false,31⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,1561862420949⟩,⟨false,1562879225979⟩⟩, [
        ⟨⟨false,1559365017870⟩,⟨false,1560386274024⟩⟩,
        ⟨⟨true,41849651359⟩,⟨true,41651854766⟩⟩, ⟨⟨false,4971490025⟩,⟨false,4991098909⟩⟩,
        ⟨⟨true,352456298⟩,⟨true,350375733⟩⟩, ⟨⟨false,36089889⟩,⟨false,36323686⟩⟩,
        ⟨⟨true,3334208⟩,⟨true,3306786⟩⟩, ⟨⟨false,337987⟩,⟨false,341368⟩⟩,
        ⟨⟨true,34375⟩,⟨true,33863⟩⟩, ⟨⟨false,3479⟩,⟨false,3657⟩⟩, ⟨⟨true,445⟩,⟨true,298⟩⟩,
        ⟨⟨true,14⟩,⟨false,132⟩⟩, ⟨⟨true,81⟩,⟨false,63⟩⟩], [
        ⟨⟨false,1561862420949⟩,⟨false,1562879225979⟩⟩,
        ⟨⟨true,42025692782⟩,⟨true,41828060275⟩⟩, ⟨⟨false,4989612140⟩,⟨false,5009268540⟩⟩,
        ⟨⟨true,354124453⟩,⟨true,352036605⟩⟩, ⟨⟨false,36259671⟩,⟨false,36494464⟩⟩,
        ⟨⟨true,3351377⟩,⟨true,3323825⟩⟩, ⟨⟨false,339765⟩,⟨false,343157⟩⟩,
        ⟨⟨true,34568⟩,⟨true,34046⟩⟩, ⟨⟨false,3498⟩,⟨false,3679⟩⟩, ⟨⟨true,447⟩,⟨true,300⟩⟩,
        ⟨⟨true,13⟩,⟨false,132⟩⟩, ⟨⟨true,81⟩,⟨false,63⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2048995567340⟩,⟨false,2050585386677⟩⟩, [
        ⟨⟨false,2044591274486⟩,⟨false,2046186775407⟩⟩,
        ⟨⟨false,298611520⟩,⟨false,589640294⟩⟩, ⟨⟨false,8769594609⟩,⟨false,8801062930⟩⟩,
        ⟨⟨false,1299202⟩,⟨false,4944406⟩⟩, ⟨⟨false,70008875⟩,⟨false,70442875⟩⟩,
        ⟨⟨true,455⟩,⟨false,52194⟩⟩, ⟨⟨false,672507⟩,⟨false,679063⟩⟩,
        ⟨⟨true,237⟩,⟨false,696⟩⟩, ⟨⟨false,6998⟩,⟨false,7260⟩⟩, ⟨⟨true,97⟩,⟨false,101⟩⟩,
        ⟨⟨false,5⟩,⟨false,200⟩⟩, ⟨⟨true,96⟩,⟨false,96⟩⟩], [
        ⟨⟨false,2048995567340⟩,⟨false,2050585386677⟩⟩,
        ⟨⟨false,300271979⟩,⟨false,591108110⟩⟩, ⟨⟨false,8804747678⟩,⟨false,8836304788⟩⟩,
        ⟨⟨false,1305172⟩,⟨false,4964371⟩⟩, ⟨⟨false,70346672⟩,⟨false,70782635⟩⟩,
        ⟨⟨true,468⟩,⟨false,52442⟩⟩, ⟨⟨false,676061⟩,⟨false,682646⟩⟩,
        ⟨⟨true,245⟩,⟨false,706⟩⟩, ⟨⟨false,7037⟩,⟨false,7304⟩⟩, ⟨⟨true,98⟩,⟨false,101⟩⟩,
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
    ⟨true, ⟨⟨false,934430327251⟩,⟨false,935595375065⟩⟩, [
        ⟨⟨false,930609309420⟩,⟨false,931778161803⟩⟩,
        ⟨⟨true,82903614139⟩,⟨true,82710245044⟩⟩, ⟨⟨false,7606744748⟩,⟨false,7634473631⟩⟩,
        ⟨⟨true,724809973⟩,⟨true,721110941⟩⟩, ⟨⟨false,70167146⟩,⟨false,70643233⟩⟩,
        ⟨⟨true,7039473⟩,⟨true,6979313⟩⟩, ⟨⟨false,707015⟩,⟨false,714565⟩⟩,
        ⟨⟨true,73666⟩,⟨true,72700⟩⟩, ⟨⟨false,7558⟩,⟨false,7705⟩⟩, ⟨⟨true,830⟩,⟨true,776⟩⟩,
        ⟨⟨false,63⟩,⟨false,111⟩⟩, ⟨⟨true,38⟩,⟨false,12⟩⟩], [
        ⟨⟨false,934430327251⟩,⟨false,935595375065⟩⟩,
        ⟨⟨true,83266234336⟩,⟨true,83072339247⟩⟩, ⟨⟨false,7641981292⟩,⟨false,7669820099⟩⟩,
        ⟨⟨true,728332467⟩,⟨true,724616143⟩⟩, ⟨⟨false,70522270⟩,⟨false,71000806⟩⟩,
        ⟨⟨true,7076328⟩,⟨true,7015843⟩⟩, ⟨⟨false,710819⟩,⟨false,718411⟩⟩,
        ⟨⟨true,74073⟩,⟨true,73101⟩⟩, ⟨⟨false,7600⟩,⟨false,7750⟩⟩, ⟨⟨true,836⟩,⟨true,780⟩⟩,
        ⟨⟨false,63⟩,⟨false,113⟩⟩, ⟨⟨true,38⟩,⟨false,11⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,1610324055631⟩,⟨false,1611788392244⟩⟩, [
        ⟨⟨false,1606075346261⟩,⟨false,1607544278039⟩⟩,
        ⟨⟨true,104147563099⟩,⟨true,103875128310⟩⟩, ⟨⟨false,8457749939⟩,⟨false,8491748613⟩⟩,
        ⟨⟨true,763249698⟩,⟨true,759119099⟩⟩, ⟨⟨false,71965578⟩,⟨false,72470770⟩⟩,
        ⟨⟨true,7129699⟩,⟨true,7067567⟩⟩, ⟨⟨false,711439⟩,⟨false,719157⟩⟩,
        ⟨⟨true,73927⟩,⟨true,72910⟩⟩, ⟨⟨false,7551⟩,⟨false,7746⟩⟩, ⟨⟨true,862⟩,⟨true,760⟩⟩,
        ⟨⟨false,47⟩,⟨false,143⟩⟩, ⟨⟨true,70⟩,⟨false,28⟩⟩], [
        ⟨⟨false,1610324055631⟩,⟨false,1611788392244⟩⟩,
        ⟨⟨true,104529336432⟩,⟨true,104256315439⟩⟩, ⟨⟨false,8493889942⟩,⟨false,8528005722⟩⟩,
        ⟨⟨true,766817137⟩,⟨true,762668650⟩⟩, ⟨⟨false,72322933⟩,⟨false,72830624⟩⟩,
        ⟨⟨true,7166670⟩,⟨true,7104211⟩⟩, ⟨⟨false,715250⟩,⟨false,723010⟩⟩,
        ⟨⟨true,74334⟩,⟨true,73312⟩⟩, ⟨⟨false,7593⟩,⟨false,7791⟩⟩, ⟨⟨true,868⟩,⟨true,764⟩⟩,
        ⟨⟨false,47⟩,⟨false,145⟩⟩, ⟨⟨true,70⟩,⟨false,27⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,2048059099977⟩,⟨false,2049706197779⟩⟩, [
        ⟨⟨false,2043593848984⟩,⟨false,2045246152830⟩⟩,
        ⟨⟨true,92544011036⟩,⟨true,92220535803⟩⟩, ⟨⟨false,8888591418⟩,⟨false,8925431629⟩⟩,
        ⟨⟨true,744946558⟩,⟨true,740630376⟩⟩, ⟨⟨false,72801781⟩,⟨false,73319157⟩⟩,
        ⟨⟨true,7089744⟩,⟨true,7026782⟩⟩, ⟨⟨false,713391⟩,⟨false,721199⟩⟩,
        ⟨⟨true,73847⟩,⟨true,72782⟩⟩, ⟨⟨false,7538⟩,⟨false,7781⟩⟩, ⟨⟨true,878⟩,⟨true,728⟩⟩,
        ⟨⟨false,31⟩,⟨false,175⟩⟩, ⟨⟨true,86⟩,⟨false,60⟩⟩], [
        ⟨⟨false,2048059099977⟩,⟨false,2049706197779⟩⟩,
        ⟨⟨true,92916560297⟩,⟨true,92592541083⟩⟩, ⟨⟨false,8925151712⟩,⟨false,8962111236⟩⟩,
        ⟨⟨true,748493902⟩,⟨true,744159628⟩⟩, ⟨⟨false,73160124⟩,⟨false,73680018⟩⟩,
        ⟨⟨true,7126665⟩,⟨true,7063374⟩⟩, ⟨⟨false,717204⟩,⟨false,725054⟩⟩,
        ⟨⟨true,74254⟩,⟨true,73184⟩⟩, ⟨⟨false,7580⟩,⟨false,7826⟩⟩, ⟨⟨true,884⟩,⟨true,732⟩⟩,
        ⟨⟨false,31⟩,⟨false,177⟩⟩, ⟨⟨true,86⟩,⟨false,59⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,2301876854040⟩,⟨false,2303846303492⟩⟩, [
        ⟨⟨false,2296461446627⟩,⟨false,2298436870869⟩⟩,
        ⟨⟨true,71088086366⟩,⟨true,70712294928⟩⟩, ⟨⟨false,10780834250⟩,⟨false,10824084055⟩⟩,
        ⟨⟨true,571983973⟩,⟨true,566909474⟩⟩, ⟨⟨false,89122763⟩,⟨false,89735264⟩⟩,
        ⟨⟨true,5506454⟩,⟨true,5431634⟩⟩, ⟨⟨false,870617⟩,⟨false,879924⟩⟩,
        ⟨⟨true,57937⟩,⟨true,56662⟩⟩, ⟨⟨false,9158⟩,⟨false,9461⟩⟩, ⟨⟨true,731⟩,⟨true,532⟩⟩,
        ⟨⟨false,28⟩,⟨false,220⟩⟩, ⟨⟨true,102⟩,⟨false,92⟩⟩], [
        ⟨⟨false,2301876854040⟩,⟨false,2303846303492⟩⟩,
        ⟨⟨true,71373773528⟩,⟨true,70997422953⟩⟩, ⟨⟨false,10825596150⟩,⟨false,10868970120⟩⟩,
        ⟨⟨true,574735829⟩,⟨true,569640988⟩⟩, ⟨⟨false,89560096⟩,⟨false,90175523⟩⟩,
        ⟨⟨true,5535373⟩,⟨true,5460166⟩⟩, ⟨⟨false,875253⟩,⟨false,884608⟩⟩,
        ⟨⟨true,58259⟩,⟨true,56975⟩⟩, ⟨⟨false,9210⟩,⟨false,9517⟩⟩, ⟨⟨true,737⟩,⟨true,535⟩⟩,
        ⟨⟨false,28⟩,⟨false,222⟩⟩, ⟨⟨true,102⟩,⟨false,91⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
        (hz : (⟨⟨true,343597383680⟩,⟨true,274877906944⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 0 bands d0 d1 θ :=
    enclose (p := 0) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,343597383680⟩,⟨true,274877906944⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P0Z10B1
