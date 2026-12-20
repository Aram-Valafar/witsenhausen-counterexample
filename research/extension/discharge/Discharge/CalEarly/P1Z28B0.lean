import Discharge.CalEarly.P1Z28D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z28B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P1Z28D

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

private def midA : Iv := ⟨⟨false,7223592791864⟩,⟨false,7226853726722⟩⟩
private def halfA : Iv := ⟨⟨false,3665536118786⟩,⟨false,3665575493296⟩⟩
private def midB : Iv := ⟨⟨false,14685684411507⟩,⟨false,14689062495795⟩⟩
private def halfB : Iv := ⟨⟨false,3796555500852⟩,⟨false,3796633275782⟩⟩
private def midDiff : Iv := ⟨⟨true,7462208769075⟩,⟨true,7462091619641⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3706485491892⟩,⟨true,3706422884324⟩⟩,
    ⟨⟨false,128641981112⟩,⟨false,128642070020⟩⟩, ⟨⟨false,434194387⟩,⟨false,434378222⟩⟩,
    ⟨⟨true,20264402⟩,⟨true,20262371⟩⟩, ⟨⟨true,482832⟩,⟨true,482655⟩⟩,
    ⟨⟨false,23867⟩,⟨false,23876⟩⟩, ⟨⟨false,528⟩,⟨false,532⟩⟩, ⟨⟨true,16⟩,⟨true,14⟩⟩,
    ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3706421533167⟩,⟨false,3706486898375⟩⟩,
    ⟨⟨false,129403553137⟩,⟨false,129404248697⟩⟩, ⟨⟨false,818421734⟩,⟨false,818581010⟩⟩,
    ⟨⟨true,15719361⟩,⟨true,15717699⟩⟩, ⟨⟨true,773458⟩,⟨true,773350⟩⟩,
    ⟨⟨false,14992⟩,⟨false,14999⟩⟩, ⟨⟨false,813⟩,⟨false,817⟩⟩, ⟨⟨true,10⟩,⟨true,8⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,934434598325⟩,⟨false,934734907079⟩⟩, [
        ⟨⟨false,930613790120⟩,⟨false,930919382999⟩⟩,
        ⟨⟨true,82821949841⟩,⟨true,82733780630⟩⟩, ⟨⟨false,7610900327⟩,⟨false,7626507550⟩⟩,
        ⟨⟨true,724015047⟩,⟨true,721683584⟩⟩, ⟨⟨false,70239549⟩,⟨false,70562330⟩⟩,
        ⟨⟨true,7031102⟩,⟨true,6988129⟩⟩, ⟨⟨false,708070⟩,⟨false,713685⟩⟩,
        ⟨⟨true,73573⟩,⟨true,72827⟩⟩, ⟨⟨false,7570⟩,⟨false,7697⟩⟩, ⟨⟨true,830⟩,⟨true,778⟩⟩,
        ⟨⟨false,63⟩,⟨false,111⟩⟩, ⟨⟨true,38⟩,⟨false,11⟩⟩], [
        ⟨⟨false,934434598325⟩,⟨false,934734907079⟩⟩,
        ⟨⟨true,83184383917⟩,⟨true,83095950913⟩⟩, ⟨⟨false,7646153135⟩,⟨false,7661833653⟩⟩,
        ⟨⟨true,727535320⟩,⟨true,725191254⟩⟩, ⟨⟨false,70595005⟩,⟨false,70919661⟩⟩,
        ⟨⟨true,7067929⟩,⟨true,7024698⟩⟩, ⟨⟨false,711879⟩,⟨false,717528⟩⟩,
        ⟨⟨true,73980⟩,⟨true,73228⟩⟩, ⟨⟨false,7614⟩,⟨false,7739⟩⟩, ⟨⟨true,835⟩,⟨true,782⟩⟩,
        ⟨⟨false,63⟩,⟨false,113⟩⟩, ⟨⟨true,38⟩,⟨false,11⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1610328889304⟩,⟨false,1610710099878⟩⟩, [
        ⟨⟨false,1606080449088⟩,⟨false,1606467352018⟩⟩,
        ⟨⟨true,104055046401⟩,⟨true,103915359250⟩⟩, ⟨⟨false,8462952406⟩,⟨false,8483259936⟩⟩,
        ⟨⟨true,762428313⟩,⟨true,759754973⟩⟩, ⟨⟨false,72041751⟩,⟨false,72388485⟩⟩,
        ⟨⟨true,7121256⟩,⟨true,7076605⟩⟩, ⟨⟨false,712507⟩,⟨false,718273⟩⟩,
        ⟨⟨true,73834⟩,⟨true,73038⟩⟩, ⟨⟨false,7563⟩,⟨false,7738⟩⟩, ⟨⟨true,862⟩,⟨true,762⟩⟩,
        ⟨⟨false,47⟩,⟨false,143⟩⟩, ⟨⟨true,70⟩,⟨false,27⟩⟩], [
        ⟨⟨false,1610328889304⟩,⟨false,1610710099878⟩⟩,
        ⟨⟨true,104436644091⟩,⟨true,104296630510⟩⟩, ⟨⟨false,8499109504⟩,⟨false,8519497051⟩⟩,
        ⟨⟨true,765993548⟩,⟨true,763307057⟩⟩, ⟨⟨false,72399443⟩,⟨false,72748096⟩⟩,
        ⟨⟨true,7158198⟩,⟨true,7113291⟩⟩, ⟨⟨false,716322⟩,⟨false,722123⟩⟩,
        ⟨⟨true,74241⟩,⟨true,73439⟩⟩, ⟨⟨false,7607⟩,⟨false,7780⟩⟩, ⟨⟨true,867⟩,⟨true,766⟩⟩,
        ⟨⟨false,47⟩,⟨false,145⟩⟩, ⟨⟨true,70⟩,⟨false,27⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2048186518766⟩,⟨false,2048627814058⟩⟩, [
        ⟨⟨false,2043721728554⟩,⟨false,2044169101349⟩⟩,
        ⟨⟨true,92445654312⟩,⟨true,92271591085⟩⟩, ⟨⟨false,8894054629⟩,⟨false,8916366605⟩⟩,
        ⟨⟨true,744112570⟩,⟨true,741298449⟩⟩, ⟨⟨false,72878594⟩,⟨false,73235044⟩⟩,
        ⟨⟨true,7081270⟩,⟨true,7035924⟩⟩, ⟨⟨false,714461⟩,⟨false,720309⟩⟩,
        ⟨⟨true,73754⟩,⟨true,72910⟩⟩, ⟨⟨false,7550⟩,⟨false,7773⟩⟩, ⟨⟨true,878⟩,⟨true,730⟩⟩,
        ⟨⟨false,31⟩,⟨false,175⟩⟩, ⟨⟨true,86⟩,⟨false,59⟩⟩], [
        ⟨⟨false,2048186518766⟩,⟨false,2048627814058⟩⟩,
        ⟨⟨true,92818033593⟩,⟨true,92643684575⟩⟩, ⟨⟨false,8930631825⟩,⟨false,8953025813⟩⟩,
        ⟨⟨true,747657710⟩,⟨true,744830270⟩⟩, ⟨⟨false,73237275⟩,⟨false,73595657⟩⟩,
        ⟨⟨true,7118161⟩,⟨true,7072562⟩⟩, ⟨⟨false,718278⟩,⟨false,724161⟩⟩,
        ⟨⟨true,74161⟩,⟨true,73311⟩⟩, ⟨⟨false,7594⟩,⟨false,7815⟩⟩, ⟨⟨true,883⟩,⟨true,734⟩⟩,
        ⟨⟨false,31⟩,⟨false,177⟩⟩, ⟨⟨true,86⟩,⟨false,59⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2302229870734⟩,⟨false,2302767791944⟩⟩, [
        ⟨⟨false,2296814552020⟩,⟨false,2297359636080⟩⟩,
        ⟨⟨true,70969207801⟩,⟨true,70769682261⟩⟩, ⟨⟨false,10788224918⟩,⟨false,10813942680⟩⟩,
        ⟨⟨true,570963886⟩,⟨true,567720198⟩⟩, ⟨⟨false,89218002⟩,⟨false,89633727⟩⟩,
        ⟨⟨true,5496116⟩,⟨true,5442831⟩⟩, ⟨⟨false,871880⟩,⟨false,878791⟩⟩,
        ⟨⟨true,57826⟩,⟨true,56816⟩⟩, ⟨⟨false,9172⟩,⟨false,9451⟩⟩, ⟨⟨true,731⟩,⟨true,534⟩⟩,
        ⟨⟨false,28⟩,⟨false,220⟩⟩, ⟨⟨true,102⟩,⟨false,91⟩⟩], [
        ⟨⟨false,2302229870734⟩,⟨false,2302767791944⟩⟩,
        ⟨⟨true,71254684129⟩,⟨true,71054917389⟩⟩, ⟨⟨false,10833008154⟩,⟨false,10858804433⟩⟩,
        ⟨⟨true,573713054⟩,⟨true,570454861⟩⟩, ⟨⟨false,89655726⟩,⟨false,90073660⟩⟩,
        ⟨⟨true,5524996⟩,⟨true,5471425⟩⟩, ⟨⟨false,876521⟩,⟨false,883475⟩⟩,
        ⟨⟨true,58143⟩,⟨true,57130⟩⟩, ⟨⟨false,9224⟩,⟨false,9504⟩⟩, ⟨⟨true,736⟩,⟨true,537⟩⟩,
        ⟨⟨false,28⟩,⟨false,222⟩⟩, ⟨⟨true,102⟩,⟨false,91⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
    ⟨true, ⟨⟨false,1952107032605⟩,⟨false,1953092603464⟩⟩, [
        ⟨⟨false,1943657732662⟩,⟨false,1944643053517⟩⟩,
        ⟨⟨true,178352210622⟩,⟨true,178088335650⟩⟩,
        ⟨⟨false,16835629211⟩,⟨false,16880442583⟩⟩, ⟨⟨true,1641899659⟩,⟨true,1635306787⟩⟩,
        ⟨⟨false,162534213⟩,⟨false,163442349⟩⟩, ⟨⟨true,16587729⟩,⟨true,16466941⟩⟩,
        ⟨⟨false,1694989⟩,⟨false,1710753⟩⟩, ⟨⟨true,178818⟩,⟨true,176757⟩⟩,
        ⟨⟨false,18621⟩,⟨false,18913⟩⟩, ⟨⟨true,2038⟩,⟨true,1962⟩⟩,
        ⟨⟨false,190⟩,⟨false,242⟩⟩, ⟨⟨true,52⟩,⟨true,2⟩⟩], [
        ⟨⟨false,1952107032605⟩,⟨false,1953092603464⟩⟩,
        ⟨⟨true,179174154002⟩,⟨true,178909133699⟩⟩,
        ⟨⟨false,16917217336⟩,⟨false,16962269075⟩⟩, ⟨⟨true,1650204660⟩,⟨true,1643573631⟩⟩,
        ⟨⟨false,163385236⟩,⟨false,164298891⟩⟩, ⟨⟨true,16677254⟩,⟨true,16555700⟩⟩,
        ⟨⟨false,1704346⟩,⟨false,1720216⟩⟩, ⟨⟨true,179824⟩,⟨true,177755⟩⟩,
        ⟨⟨false,18724⟩,⟨false,19024⟩⟩, ⟨⟨true,2048⟩,⟨true,1973⟩⟩,
        ⟨⟨false,191⟩,⟨false,243⟩⟩, ⟨⟨true,52⟩,⟨true,2⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,2833327966221⟩,⟨false,2834612424790⟩⟩, [
        ⟨⟨false,2824243551777⟩,⟨false,2825527520393⟩⟩,
        ⟨⟨true,208514781932⟩,⟨true,208157713849⟩⟩,
        ⟨⟨false,18101291239⟩,⟨false,18154293799⟩⟩, ⟨⟨true,1700833895⟩,⟨true,1693637622⟩⟩,
        ⟨⟨false,165362291⟩,⟨false,166313109⟩⟩, ⟨⟨true,16732347⟩,⟨true,16608580⟩⟩,
        ⟨⟨false,1702229⟩,⟨false,1718230⟩⟩, ⟨⟨true,179233⟩,⟨true,177118⟩⟩,
        ⟨⟨false,18622⟩,⟨false,18962⟩⟩, ⟨⟨true,2070⟩,⟨true,1946⟩⟩,
        ⟨⟨false,174⟩,⟨false,274⟩⟩, ⟨⟨true,84⟩,⟨false,14⟩⟩], [
        ⟨⟨false,2833327966221⟩,⟨false,2834612424790⟩⟩,
        ⟨⟨true,209366121987⟩,⟨true,209007783432⟩⟩,
        ⟨⟨false,18184298777⟩,⟨false,18237552131⟩⟩, ⟨⟨true,1709211008⟩,⟨true,1701975580⟩⟩,
        ⟨⟨false,166216958⟩,⟨false,167173369⟩⟩, ⟨⟨true,16822071⟩,⟨true,16697528⟩⟩,
        ⟨⟨false,1711597⟩,⟨false,1727705⟩⟩, ⟨⟨true,180240⟩,⟨true,178117⟩⟩,
        ⟨⟨false,18725⟩,⟨false,19073⟩⟩, ⟨⟨true,2080⟩,⟨true,1957⟩⟩,
        ⟨⟨false,175⟩,⟨false,275⟩⟩, ⟨⟨true,84⟩,⟨false,14⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,3186781468214⟩,⟨false,3188199562518⟩⟩, [
        ⟨⟨false,3177545821076⟩,⟨false,3178963839543⟩⟩,
        ⟨⟨true,200036226290⟩,⟨true,199645322036⟩⟩,
        ⟨⟨false,18402425481⟩,⟨false,18456980531⟩⟩, ⟨⟨true,1688368776⟩,⟨true,1681077081⟩⟩,
        ⟨⟨false,165922349⟩,⟨false,166879633⟩⟩, ⟨⟨true,16705891⟩,⟨true,16581657⟩⟩,
        ⟨⟨false,1703506⟩,⟨false,1719574⟩⟩, ⟨⟨true,179187⟩,⟨true,177024⟩⟩,
        ⟨⟨false,18607⟩,⟨false,18995⟩⟩, ⟨⟨true,2086⟩,⟨true,1914⟩⟩,
        ⟨⟨false,158⟩,⟨false,306⟩⟩, ⟨⟨true,100⟩,⟨false,46⟩⟩], [
        ⟨⟨false,3186781468214⟩,⟨false,3188199562518⟩⟩,
        ⟨⟨true,200881294062⟩,⟨true,200489144431⟩⟩,
        ⟨⟨false,18485715094⟩,⟨false,18540520406⟩⟩, ⟨⟨true,1696732584⟩,⟨true,1689401637⟩⟩,
        ⟨⟨false,166777666⟩,⟨false,167740554⟩⟩, ⟨⟨true,16795584⟩,⟨true,16670571⟩⟩,
        ⟨⟨false,1712875⟩,⟨false,1729053⟩⟩, ⟨⟨true,180194⟩,⟨true,178023⟩⟩,
        ⟨⟨false,18710⟩,⟨false,19106⟩⟩, ⟨⟨true,2096⟩,⟨true,1925⟩⟩,
        ⟨⟨false,159⟩,⟨false,307⟩⟩, ⟨⟨true,100⟩,⟨false,46⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,3312739220499⟩,⟨false,3314244863483⟩⟩, [
        ⟨⟨false,3303052352710⟩,⟨false,3304558553834⟩⟩,
        ⟨⟨true,189622607921⟩,⟨true,189218451854⟩⟩,
        ⟨⟨false,19301382338⟩,⟨false,19357881757⟩⟩, ⟨⟨true,1607740282⟩,⟨true,1600223365⟩⟩,
        ⟨⟨false,173411056⟩,⟨false,174395330⟩⟩, ⟨⟨true,15988614⟩,⟨true,15860854⟩⟩,
        ⟨⟨false,1774045⟩,⟨false,1790598⟩⟩, ⟨⟨true,172107⟩,⟨true,169852⟩⟩,
        ⟨⟨false,19312⟩,⟨false,19751⟩⟩, ⟨⟨true,2033⟩,⟨true,1813⟩⟩,
        ⟨⟨false,146⟩,⟨false,342⟩⟩, ⟨⟨true,116⟩,⟨false,78⟩⟩], [
        ⟨⟨false,3312739220499⟩,⟨false,3314244863483⟩⟩,
        ⟨⟨true,190427209454⟩,⟨true,190021819387⟩⟩,
        ⟨⟨false,19388431829⟩,⟨false,19445181675⟩⟩, ⟨⟨true,1615743752⟩,⟨true,1608187440⟩⟩,
        ⟨⟨false,174301821⟩,⟨false,175291767⟩⟩, ⟨⟨true,16074740⟩,⟨true,15946191⟩⟩,
        ⟨⟨false,1783778⟩,⟨false,1800444⟩⟩, ⟨⟨true,173075⟩,⟨true,170812⟩⟩,
        ⟨⟨false,19420⟩,⟨false,19867⟩⟩, ⟨⟨true,2043⟩,⟨true,1823⟩⟩,
        ⟨⟨false,147⟩,⟨false,343⟩⟩, ⟨⟨true,116⟩,⟨false,78⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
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
        (hz : (⟨⟨true,343597383680⟩,⟨true,326417514496⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 1 bands d0 d1 θ :=
    enclose (p := 1) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,343597383680⟩,⟨true,326417514496⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z28B0
