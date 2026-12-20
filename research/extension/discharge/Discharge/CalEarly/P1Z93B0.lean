import Discharge.CalEarly.P1Z93D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z93B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P1Z93D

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

private def midA : Iv := ⟨⟨false,7487731985846⟩,⟨false,7488547579949⟩⟩
private def halfA : Iv := ⟨⟨false,3668727198753⟩,⟨false,3668737224060⟩⟩
private def midB : Iv := ⟨⟨false,14959316018261⟩,⟨false,14960161250633⟩⟩
private def halfB : Iv := ⟨⟨false,3802856833657⟩,⟨false,3802876446629⟩⟩
private def midDiff : Iv := ⟨⟨true,7471613670687⟩,⟨true,7471584032412⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3711562838254⟩,⟨true,3711545675972⟩⟩,
    ⟨⟨false,128649190679⟩,⟨false,128649214433⟩⟩, ⟨⟨false,449044360⟩,⟨false,449090453⟩⟩,
    ⟨⟨true,20100393⟩,⟨true,20099876⟩⟩, ⟨⟨true,496462⟩,⟨true,496413⟩⟩,
    ⟨⟨false,23503⟩,⟨false,23509⟩⟩, ⟨⟨false,540⟩,⟨false,544⟩⟩, ⟨⟨true,15⟩,⟨true,13⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3711546267296⟩,⟨false,3711562250383⟩⟩,
    ⟨⟨false,129459927199⟩,⟨false,129460104988⟩⟩, ⟨⟨false,831300323⟩,⟨false,831340219⟩⟩,
    ⟨⟨true,15587207⟩,⟨true,15586781⟩⟩, ⟨⟨true,781719⟩,⟨true,781687⟩⟩,
    ⟨⟨false,14772⟩,⟨false,14778⟩⟩, ⟨⟨false,826⟩,⟨false,830⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,957867836748⟩,⟨false,957951900228⟩⟩, [
        ⟨⟨false,953944636226⟩,⟨false,954031490546⟩⟩,
        ⟨⟨true,84953906809⟩,⟨true,84922855350⟩⟩, ⟨⟨false,7821901690⟩,⟨false,7829041714⟩⟩,
        ⟨⟨true,743753231⟩,⟨true,742506644⟩⟩, ⟨⟨false,72336536⟩,⟨false,72528020⟩⟩,
        ⟨⟨true,7230439⟩,⟨true,7202953⟩⟩, ⟨⟨false,730398⟩,⟨false,734208⟩⟩,
        ⟨⟨true,75713⟩,⟨true,75173⟩⟩, ⟨⟨false,7822⟩,⟨false,7921⟩⟩, ⟨⟨true,857⟩,⟨true,805⟩⟩,
        ⟨⟨false,65⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,11⟩⟩], [
        ⟨⟨false,957867836748⟩,⟨false,957951900228⟩⟩,
        ⟨⟨true,85326548538⟩,⟨true,85295150851⟩⟩, ⟨⟨false,7858176121⟩,⟨false,7865382957⟩⟩,
        ⟨⟨true,747376330⟩,⟨true,746119135⟩⟩, ⟨⟨false,72702897⟩,⟨false,72895929⟩⟩,
        ⟨⟨true,7268371⟩,⟨true,7240675⟩⟩, ⟨⟨false,734327⟩,⟨false,738168⟩⟩,
        ⟨⟨true,76130⟩,⟨true,75588⟩⟩, ⟨⟨false,7865⟩,⟨false,7967⟩⟩, ⟨⟨true,860⟩,⟨true,809⟩⟩,
        ⟨⟨false,65⟩,⟨false,115⟩⟩, ⟨⟨true,39⟩,⟨false,10⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1639666859346⟩,⟨false,1639780304872⟩⟩, [
        ⟨⟨false,1635310548588⟩,⟨false,1635426080320⟩⟩,
        ⟨⟨true,106432615829⟩,⟨true,106379584823⟩⟩, ⟨⟨false,8686913905⟩,⟨false,8696957306⟩⟩,
        ⟨⟨true,782703552⟩,⟨true,781221301⟩⟩, ⟨⟨false,74171765⟩,⟨false,74380983⟩⟩,
        ⟨⟨true,7321963⟩,⟨true,7293168⟩⟩, ⟨⟨false,734931⟩,⟨false,738866⟩⟩,
        ⟨⟨true,75976⟩,⟨true,75388⟩⟩, ⟨⟨false,7815⟩,⟨false,7962⟩⟩, ⟨⟨true,889⟩,⟨true,789⟩⟩,
        ⟨⟨false,49⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,27⟩⟩], [
        ⟨⟨false,1639666859346⟩,⟨false,1639780304872⟩⟩,
        ⟨⟨true,106824725205⟩,⟨true,106771267886⟩⟩, ⟨⟨false,8724107575⟩,⟨false,8734224558⟩⟩,
        ⟨⟨true,786372381⟩,⟨true,784878993⟩⟩, ⟨⟨false,74540406⟩,⟨false,74751212⟩⟩,
        ⟨⟨true,7360014⟩,⟨true,7331006⟩⟩, ⟨⟨false,738866⟩,⟨false,742833⟩⟩,
        ⟨⟨true,76394⟩,⟨true,75803⟩⟩, ⟨⟨false,7858⟩,⟨false,8008⟩⟩, ⟨⟨true,892⟩,⟨true,793⟩⟩,
        ⟨⟨false,49⟩,⟨false,147⟩⟩, ⟨⟨true,71⟩,⟨false,26⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2074257622694⟩,⟨false,2074402588917⟩⟩, [
        ⟨⟨false,2069688106226⟩,⟨false,2069835091671⟩⟩,
        ⟨⟨true,94948520836⟩,⟨true,94880301867⟩⟩, ⟨⟨false,9112697937⟩,⟨false,9123715787⟩⟩,
        ⟨⟨true,764631318⟩,⟨true,763065810⟩⟩, ⟨⟨false,74996930⟩,⟨false,75212586⟩⟩,
        ⟨⟨true,7282553⟩,⟨true,7253255⟩⟩, ⟨⟨false,736856⟩,⟨false,740862⟩⟩,
        ⟨⟨true,75898⟩,⟨true,75262⟩⟩, ⟨⟨false,7802⟩,⟨false,7997⟩⟩, ⟨⟨true,905⟩,⟨true,757⟩⟩,
        ⟨⟨false,33⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,59⟩⟩], [
        ⟨⟨false,2074257622694⟩,⟨false,2074402588917⟩⟩,
        ⟨⟨true,95331552250⟩,⟨true,95262939113⟩⟩, ⟨⟨false,9150305100⟩,⟨false,9161398420⟩⟩,
        ⟨⟨true,768280380⟩,⟨true,766703583⟩⟩, ⟨⟨false,75366546⟩,⟨false,75583801⟩⟩,
        ⟨⟨true,7320555⟩,⟨true,7291042⟩⟩, ⟨⟨false,740792⟩,⟨false,744831⟩⟩,
        ⟨⟨true,76316⟩,⟨true,75677⟩⟩, ⟨⟨false,7845⟩,⟨false,8043⟩⟩, ⟨⟨true,908⟩,⟨true,761⟩⟩,
        ⟨⟨false,33⟩,⟨false,179⟩⟩, ⟨⟨true,87⟩,⟨false,58⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2322329860488⟩,⟨false,2322515728351⟩⟩, [
        ⟨⟨false,2316834577363⟩,⟨false,2317022884038⟩⟩,
        ⟨⟨true,73994868048⟩,⟨true,73916911893⟩⟩, ⟨⟨false,10959249365⟩,⟨false,10971418989⟩⟩,
        ⟨⟨true,595956699⟩,⟨true,594245520⟩⟩, ⟨⟨false,90904368⟩,⟨false,91145403⟩⟩,
        ⟨⟨true,5740085⟩,⟨true,5706809⟩⟩, ⟨⟨false,889973⟩,⟨false,894589⟩⟩,
        ⟨⟨true,60409⟩,⟨true,59662⟩⟩, ⟨⟨false,9378⟩,⟨false,9625⟩⟩, ⟨⟨true,763⟩,⟨true,566⟩⟩,
        ⟨⟨false,29⟩,⟨false,223⟩⟩, ⟨⟨true,102⟩,⟨false,91⟩⟩], [
        ⟨⟨false,2322329860488⟩,⟨false,2322515728351⟩⟩,
        ⟨⟨true,74293319771⟩,⟨true,74214994618⟩⟩, ⟨⟨false,11004838452⟩,⟨false,11017078246⟩⟩,
        ⟨⟨true,598831898⟩,⟨true,597108802⟩⟩, ⟨⟨false,91350804⟩,⟨false,91593623⟩⟩,
        ⟨⟨true,5770309⟩,⟨true,5736786⟩⟩, ⟨⟨false,894709⟩,⟨false,899362⟩⟩,
        ⟨⟨true,60744⟩,⟨true,59992⟩⟩, ⟨⟨false,9431⟩,⟨false,9678⟩⟩, ⟨⟨true,766⟩,⟨true,570⟩⟩,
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
    ⟨true, ⟨⟨false,2009091933980⟩,⟨false,2009581401439⟩⟩, [
        ⟨⟨false,2000382183776⟩,⟨false,2000865374394⟩⟩,
        ⟨⟨true,183662016201⟩,⟨true,183529981461⟩⟩,
        ⟨⟨false,17371177507⟩,⟨false,17396057436⟩⟩, ⟨⟨true,1693158816⟩,⟨true,1689177074⟩⟩,
        ⟨⟨false,168053321⟩,⟨false,168638820⟩⟩, ⟨⟨true,17123120⟩,⟨true,17041088⟩⟩,
        ⟨⟨false,1755482⟩,⟨false,1766656⟩⟩, ⟨⟨true,184717⟩,⟨true,183198⟩⟩,
        ⟨⟨false,19311⟩,⟨false,19542⟩⟩, ⟨⟨true,2103⟩,⟨true,2038⟩⟩,
        ⟨⟨false,198⟩,⟨false,248⟩⟩, ⟨⟨true,52⟩,⟨true,3⟩⟩], [
        ⟨⟨false,2009091933980⟩,⟨false,2009581401439⟩⟩,
        ⟨⟨true,184510414074⟩,⟨true,184377029673⟩⟩,
        ⟨⟨false,17455459331⟩,⟨false,17480562748⟩⟩, ⟨⟨true,1701739554⟩,⟨true,1697724510⟩⟩,
        ⟨⟨false,168933940⟩,⟨false,169524134⟩⟩, ⟨⟨true,17215679⟩,⟨true,17133007⟩⟩,
        ⟨⟨false,1765179⟩,⟨false,1776440⟩⟩, ⟨⟨true,185761⟩,⟨true,184232⟩⟩,
        ⟨⟨false,19423⟩,⟨false,19653⟩⟩, ⟨⟨true,2117⟩,⟨true,2050⟩⟩,
        ⟨⟨false,199⟩,⟨false,248⟩⟩, ⟨⟨true,52⟩,⟨true,3⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,2899723562374⟩,⟨false,2900436642762⟩⟩, [
        ⟨⟨false,2890370017136⟩,⟨false,2891075261978⟩⟩,
        ⟨⟨true,214202595611⟩,⟨true,214019325139⟩⟩,
        ⟨⟨false,18656890164⟩,⟨false,18687193779⟩⟩, ⟨⟨true,1752925179⟩,⟨true,1748510918⟩⟩,
        ⟨⟨false,170933133⟩,⟨false,171550991⟩⟩, ⟨⟨true,17269850⟩,⟨true,17185450⟩⟩,
        ⟨⟨false,1762869⟩,⟨false,1774246⟩⟩, ⟨⟨true,185138⟩,⟨true,183566⟩⟩,
        ⟨⟨false,19312⟩,⟨false,19591⟩⟩, ⟨⟨true,2135⟩,⟨true,2022⟩⟩,
        ⟨⟨false,182⟩,⟨false,280⟩⟩, ⟨⟨true,84⟩,⟨false,13⟩⟩], [
        ⟨⟨false,2899723562374⟩,⟨false,2900436642762⟩⟩,
        ⟨⟨true,215080863411⟩,⟨true,214896089922⟩⟩,
        ⟨⟨false,18742614672⟩,⟨false,18773154270⟩⟩, ⟨⟨true,1761579212⟩,⟨true,1757130704⟩⟩,
        ⟨⟨false,171817463⟩,⟨false,172440088⟩⟩, ⟨⟨true,17362606⟩,⟨true,17277563⟩⟩,
        ⟨⟨false,1772576⟩,⟨false,1784040⟩⟩, ⟨⟨true,186182⟩,⟨true,184600⟩⟩,
        ⟨⟨false,19424⟩,⟨false,19702⟩⟩, ⟨⟨true,2149⟩,⟨true,2034⟩⟩,
        ⟨⟨false,183⟩,⟨false,280⟩⟩, ⟨⟨true,84⟩,⟨false,13⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,3250415396620⟩,⟨false,3251239694578⟩⟩, [
        ⟨⟨false,3240912580761⟩,⟨false,3241729095981⟩⟩,
        ⟨⟨true,205805493829⟩,⟨true,205605198638⟩⟩,
        ⟨⟨false,18954867467⟩,⟨false,18985915107⟩⟩, ⟨⟨true,1740591643⟩,⟨true,1736125480⟩⟩,
        ⟨⟨false,171487456⟩,⟨false,172109368⟩⟩, ⟨⟨true,17243651⟩,⟨true,17158919⟩⟩,
        ⟨⟨false,1764134⟩,⟨false,1775570⟩⟩, ⟨⟨true,185092⟩,⟨true,183472⟩⟩,
        ⟨⟨false,19297⟩,⟨false,19624⟩⟩, ⟨⟨true,2151⟩,⟨true,1990⟩⟩,
        ⟨⟨false,166⟩,⟨false,312⟩⟩, ⟨⟨true,100⟩,⟨false,45⟩⟩], [
        ⟨⟨false,3250415396620⟩,⟨false,3251239694578⟩⟩,
        ⟨⟨true,206677569217⟩,⟨true,206475789753⟩⟩,
        ⟨⟨false,19040870658⟩,⟨false,19072153586⟩⟩, ⟨⟨true,1749232527⟩,⟨true,1744732037⟩⟩,
        ⟨⟨false,172372427⟩,⟨false,172999117⟩⟩, ⟨⟨true,17336375⟩,⟨true,17250998⟩⟩,
        ⟨⟨false,1773842⟩,⟨false,1785367⟩⟩, ⟨⟨true,186136⟩,⟨true,184506⟩⟩,
        ⟨⟨false,19409⟩,⟨false,19735⟩⟩, ⟨⟨true,2165⟩,⟨true,2002⟩⟩,
        ⟨⟨false,167⟩,⟨false,312⟩⟩, ⟨⟨true,100⟩,⟨false,45⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,3373066898143⟩,⟨false,3373947750349⟩⟩, [
        ⟨⟨false,3363125265418⟩,⟨false,3363998612252⟩⟩,
        ⟨⟨true,195666215747⟩,⟨true,195461228284⟩⟩,
        ⟨⟨false,19830027016⟩,⟨false,19861815281⟩⟩, ⟨⟨true,1662105072⟩,⟨true,1657560213⟩⟩,
        ⟨⟨false,178777109⟩,⟨false,179408903⟩⟩, ⟨⟨true,16545376⟩,⟨true,16459099⟩⟩,
        ⟨⟨false,1832817⟩,⟨false,1844509⟩⟩, ⟨⟨true,178196⟩,⟨true,176511⟩⟩,
        ⟨⟨false,19983⟩,⟨false,20360⟩⟩, ⟨⟨true,2101⟩,⟨true,1892⟩⟩,
        ⟨⟨false,153⟩,⟨false,347⟩⟩, ⟨⟨true,116⟩,⟨false,77⟩⟩], [
        ⟨⟨false,3373066898143⟩,⟨false,3373947750349⟩⟩,
        ⟨⟨true,196498938900⟩,⟨true,196292470670⟩⟩,
        ⟨⟨false,19919686540⟩,⟨false,19951709251⟩⟩, ⟨⟨true,1670395507⟩,⟨true,1665816439⟩⟩,
        ⟨⟨false,179696565⟩,⟨false,180333157⟩⟩, ⟨⟨true,16634633⟩,⟨true,16547697⟩⟩,
        ⟨⟨false,1842878⟩,⟨false,1854664⟩⟩, ⟨⟨true,179204⟩,⟨true,177508⟩⟩,
        ⟨⟨false,20099⟩,⟨false,20474⟩⟩, ⟨⟨true,2114⟩,⟨true,1902⟩⟩,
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
        (hz : (⟨⟨false,1047972020224⟩,⟨false,1052266987520⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 1 bands d0 d1 θ :=
    enclose (p := 1) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,1047972020224⟩,⟨false,1052266987520⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z93B0
