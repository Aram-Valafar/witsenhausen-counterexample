import Discharge.CalEarly.P1Z94D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z94B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P1Z94D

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

private def midA : Iv := ⟨⟨false,7489363175889⟩,⟨false,7490178774320⟩⟩
private def halfA : Iv := ⟨⟨false,3668747250135⟩,⟨false,3668757277624⟩⟩
private def midB : Iv := ⟨⟨false,14961006484334⟩,⟨false,14961851725258⟩⟩
private def halfB : Iv := ⟨⟨false,3802896058306⟩,⟨false,3802915673318⟩⟩
private def midDiff : Iv := ⟨⟨true,7471672950939⟩,⟨true,7471643308443⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3711594812016⟩,⟨true,3711577638005⟩⟩,
    ⟨⟨false,128649238157⟩,⟨false,128649261929⟩⟩, ⟨⟨false,449135774⟩,⟨false,449181868⟩⟩,
    ⟨⟨true,20099373⟩,⟨true,20098857⟩⟩, ⟨⟨true,496546⟩,⟨true,496496⟩⟩,
    ⟨⟨false,23501⟩,⟨false,23507⟩⟩, ⟨⟨false,540⟩,⟨false,544⟩⟩, ⟨⟨true,15⟩,⟨true,13⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3711578234128⟩,⟨false,3711594219340⟩⟩,
    ⟨⟨false,129460282768⟩,⟨false,129460460603⟩⟩, ⟨⟨false,831379686⟩,⟨false,831419583⟩⟩,
    ⟨⟨true,15586404⟩,⟨true,15585976⟩⟩, ⟨⟨true,781771⟩,⟨true,781739⟩⟩,
    ⟨⟨false,14771⟩,⟨false,14776⟩⟩, ⟨⟨false,826⟩,⟨false,830⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,958014580300⟩,⟨false,958098643743⟩⟩, [
        ⟨⟨false,954090738494⟩,⟨false,954177592268⟩⟩,
        ⟨⟨true,84967392421⟩,⟨true,84936320686⟩⟩, ⟨⟨false,7823179801⟩,⟨false,7830323564⟩⟩,
        ⟨⟨true,743878218⟩,⟨true,742631071⟩⟩, ⟨⟨false,72348914⟩,⟨false,72540469⟩⟩,
        ⟨⟨true,7231706⟩,⟨true,7204204⟩⟩, ⟨⟨false,730522⟩,⟨false,734338⟩⟩,
        ⟨⟨true,75731⟩,⟨true,75185⟩⟩, ⟨⟨false,7823⟩,⟨false,7923⟩⟩, ⟨⟨true,857⟩,⟨true,805⟩⟩,
        ⟨⟨false,65⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,10⟩⟩], [
        ⟨⟨false,958014580300⟩,⟨false,958098643743⟩⟩,
        ⟨⟨true,85340096689⟩,⟨true,85308678670⟩⟩, ⟨⟨false,7859460447⟩,⟨false,7866671041⟩⟩,
        ⟨⟨true,747501951⟩,⟨true,746244193⟩⟩, ⟨⟨false,72715338⟩,⟨false,72908447⟩⟩,
        ⟨⟨true,7269642⟩,⟨true,7241933⟩⟩, ⟨⟨false,734457⟩,⟨false,738298⟩⟩,
        ⟨⟨true,76146⟩,⟨true,75601⟩⟩, ⟨⟨false,7867⟩,⟨false,7967⟩⟩, ⟨⟨true,860⟩,⟨true,809⟩⟩,
        ⟨⟨false,65⟩,⟨false,115⟩⟩, ⟨⟨true,39⟩,⟨false,10⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1639850316778⟩,⟨false,1639963782246⟩⟩, [
        ⟨⟨false,1635493329766⟩,⟨false,1635608881024⟩⟩,
        ⟨⟨true,106447645132⟩,⟨true,106394582148⟩⟩, ⟨⟨false,8688261399⟩,⟨false,8698309380⟩⟩,
        ⟨⟨true,782831925⟩,⟨true,781349049⟩⟩, ⟨⟨false,74184308⟩,⟨false,74393602⟩⟩,
        ⟨⟨true,7323240⟩,⟨true,7294428⟩⟩, ⟨⟨false,735055⟩,⟨false,738997⟩⟩,
        ⟨⟨true,75995⟩,⟨true,75400⟩⟩, ⟨⟨false,7816⟩,⟨false,7964⟩⟩, ⟨⟨true,889⟩,⟨true,789⟩⟩,
        ⟨⟨false,49⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,26⟩⟩], [
        ⟨⟨false,1639850316778⟩,⟨false,1639963782246⟩⟩,
        ⟨⟨true,106839818731⟩,⟨true,106786329370⟩⟩, ⟨⟨false,8725461366⟩,⟨false,8735582953⟩⟩,
        ⟨⟨true,786501381⟩,⟨true,785007383⟩⟩, ⟨⟨false,74553012⟩,⟨false,74763898⟩⟩,
        ⟨⟨true,7361295⟩,⟨true,7332272⟩⟩, ⟨⟨false,738996⟩,⟨false,742963⟩⟩,
        ⟨⟨true,76410⟩,⟨true,75816⟩⟩, ⟨⟨false,7860⟩,⟨false,8008⟩⟩, ⟨⟨true,892⟩,⟨true,793⟩⟩,
        ⟨⟨false,49⟩,⟨false,147⟩⟩, ⟨⟨true,71⟩,⟨false,26⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2074420796332⟩,⟨false,2074565795735⟩⟩, [
        ⟨⟨false,2069850619988⟩,⟨false,2069997638369⟩⟩,
        ⟨⟨true,94964327704⟩,⟨true,94896071446⟩⟩, ⟨⟨false,9114012447⟩,⟨false,9125035019⟩⟩,
        ⟨⟨true,764761200⟩,⟨true,763195063⟩⟩, ⟨⟨false,75009403⟩,⟨false,75225135⟩⟩,
        ⟨⟨true,7283833⟩,⟨true,7254518⟩⟩, ⟨⟨false,736980⟩,⟨false,740993⟩⟩,
        ⟨⟨true,75917⟩,⟨true,75274⟩⟩, ⟨⟨false,7803⟩,⟨false,7999⟩⟩, ⟨⟨true,905⟩,⟨true,757⟩⟩,
        ⟨⟨false,33⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,58⟩⟩], [
        ⟨⟨false,2074420796332⟩,⟨false,2074565795735⟩⟩,
        ⟨⟨true,95347424100⟩,⟨true,95278773603⟩⟩, ⟨⟨false,9151625867⟩,⟨false,9162723943⟩⟩,
        ⟨⟨true,768410889⟩,⟨true,766833482⟩⟩, ⟨⟨false,75379078⟩,⟨false,75596417⟩⟩,
        ⟨⟨true,7321840⟩,⟨true,7292312⟩⟩, ⟨⟨false,740922⟩,⟨false,744961⟩⟩,
        ⟨⟨true,76332⟩,⟨true,75690⟩⟩, ⟨⟨false,7847⟩,⟨false,8043⟩⟩, ⟨⟨true,908⟩,⟨true,761⟩⟩,
        ⟨⟨false,33⟩,⟨false,179⟩⟩, ⟨⟨true,87⟩,⟨false,58⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2322456223600⟩,⟨false,2322642129303⟩⟩, [
        ⟨⟨false,2316960427415⟩,⟨false,2317148771893⟩⟩,
        ⟨⟨true,74013896928⟩,⟨true,73935902044⟩⟩, ⟨⟨false,10960270511⟩,⟨false,10972445227⟩⟩,
        ⟨⟨true,596114137⟩,⟨true,594402293⟩⟩, ⟨⟨false,90914181⟩,⟨false,91155295⟩⟩,
        ⟨⟨true,5741627⟩,⟨true,5708335⟩⟩, ⟨⟨false,890069⟩,⟨false,894692⟩⟩,
        ⟨⟨true,60431⟩,⟨true,59676⟩⟩, ⟨⟨false,9379⟩,⟨false,9627⟩⟩, ⟨⟨true,763⟩,⟨true,566⟩⟩,
        ⟨⟨false,29⟩,⟨false,223⟩⟩, ⟨⟨true,102⟩,⟨false,90⟩⟩], [
        ⟨⟨false,2322456223600⟩,⟨false,2322642129303⟩⟩,
        ⟨⟨true,74312427438⟩,⟨true,74234063478⟩⟩, ⟨⟨false,11005864520⟩,⟨false,11018109446⟩⟩,
        ⟨⟨true,598990096⟩,⟨true,597266358⟩⟩, ⟨⟨false,91360665⟩,⟨false,91603566⟩⟩,
        ⟨⟨true,5771860⟩,⟨true,5738321⟩⟩, ⟨⟨false,894815⟩,⟨false,899464⟩⟩,
        ⟨⟨true,60763⟩,⟨true,60008⟩⟩, ⟨⟨false,9433⟩,⟨false,9678⟩⟩, ⟨⟨true,766⟩,⟨true,570⟩⟩,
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
    ⟨true, ⟨⟨false,2009449970344⟩,⟨false,2009939645918⟩⟩, [
        ⟨⟨false,2000738531320⟩,⟨false,2001221928018⟩⟩,
        ⟨⟨true,183696262359⟩,⟨true,183564179818⟩⟩,
        ⟨⟨false,17374544452⟩,⟨false,17399432478⟩⟩, ⟨⟨true,1693498826⟩,⟨true,1689515865⟩⟩,
        ⟨⟨false,168088041⟩,⟨false,168673713⟩⟩, ⟨⟨true,17126758⟩,⟨true,17044702⟩⟩,
        ⟨⟨false,1755860⟩,⟨false,1767041⟩⟩, ⟨⟨true,184757⟩,⟨true,183240⟩⟩,
        ⟨⟨false,19316⟩,⟨false,19545⟩⟩, ⟨⟨true,2104⟩,⟨true,2038⟩⟩,
        ⟨⟨false,198⟩,⟨false,248⟩⟩, ⟨⟨true,52⟩,⟨true,3⟩⟩], [
        ⟨⟨false,2009449970344⟩,⟨false,2009939645918⟩⟩,
        ⟨⟨true,184544830583⟩,⟨true,184411397983⟩⟩,
        ⟨⟨false,17458843697⟩,⟨false,17483955276⟩⟩, ⟨⟨true,1702081390⟩,⟨true,1698065118⟩⟩,
        ⟨⟨false,168968849⟩,⟨false,169559221⟩⟩, ⟨⟨true,17219334⟩,⟨true,17136643⟩⟩,
        ⟨⟨false,1765563⟩,⟨false,1776825⟩⟩, ⟨⟨true,185804⟩,⟨true,184272⟩⟩,
        ⟨⟨false,19427⟩,⟨false,19658⟩⟩, ⟨⟨true,2117⟩,⟨true,2051⟩⟩,
        ⟨⟨false,199⟩,⟨false,248⟩⟩, ⟨⟨true,52⟩,⟨true,3⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,2900140245078⟩,⟨false,2900853609376⟩⟩, [
        ⟨⟨false,2890784948484⟩,⟨false,2891490474976⟩⟩,
        ⟨⟨true,214239466535⟩,⟨true,214056136727⟩⟩,
        ⟨⟨false,18660381854⟩,⟨false,18690694517⟩⟩, ⟨⟨true,1753271502⟩,⟨true,1748855944⟩⟩,
        ⟨⟨false,170968176⟩,⟨false,171586211⟩⟩, ⟨⟨true,17273505⟩,⟨true,17189081⟩⟩,
        ⟨⟨false,1763249⟩,⟨false,1774631⟩⟩, ⟨⟨true,185178⟩,⟨true,183608⟩⟩,
        ⟨⟨false,19317⟩,⟨false,19594⟩⟩, ⟨⟨true,2136⟩,⟨true,2022⟩⟩,
        ⟨⟨false,182⟩,⟨false,280⟩⟩, ⟨⟨true,84⟩,⟨false,13⟩⟩], [
        ⟨⟨false,2900140245078⟩,⟨false,2900853609376⟩⟩,
        ⟨⟨true,215117907843⟩,⟨true,214933074585⟩⟩,
        ⟨⟨false,18746123943⟩,⟨false,18776672658⟩⟩, ⟨⟨true,1761927368⟩,⟨true,1757477559⟩⟩,
        ⟨⟨false,171852695⟩,⟨false,172475500⟩⟩, ⟨⟨true,17366278⟩,⟨true,17281215⟩⟩,
        ⟨⟨false,1772960⟩,⟨false,1784426⟩⟩, ⟨⟨true,186225⟩,⟨true,184640⟩⟩,
        ⟨⟨false,19428⟩,⟨false,19707⟩⟩, ⟨⟨true,2149⟩,⟨true,2035⟩⟩,
        ⟨⟨false,183⟩,⟨false,280⟩⟩, ⟨⟨true,84⟩,⟨false,13⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,3250814919237⟩,⟨false,3251639523079⟩⟩, [
        ⟨⟨false,3241310364102⟩,⟨false,3242127182993⟩⟩,
        ⟨⟨true,205842966561⟩,⟨true,205642610991⟩⟩,
        ⟨⟨false,18958334949⟩,⟨false,18989391657⟩⟩, ⟨⟨true,1740939028⟩,⟨true,1736471574⟩⟩,
        ⟨⟨false,171522449⟩,⟨false,172144539⟩⟩, ⟨⟨true,17247308⟩,⟨true,17162553⟩⟩,
        ⟨⟨false,1764514⟩,⟨false,1775955⟩⟩, ⟨⟨true,185132⟩,⟨true,183514⟩⟩,
        ⟨⟨false,19302⟩,⟨false,19627⟩⟩, ⟨⟨true,2152⟩,⟨true,1990⟩⟩,
        ⟨⟨false,166⟩,⟨false,312⟩⟩, ⟨⟨true,100⟩,⟨false,45⟩⟩], [
        ⟨⟨false,3250814919237⟩,⟨false,3251639523079⟩⟩,
        ⟨⟨true,206715215994⟩,⟨true,206513375714⟩⟩,
        ⟨⟨false,19044355699⟩,⟨false,19075647758⟩⟩, ⟨⟨true,1749581745⟩,⟨true,1745079961⟩⟩,
        ⟨⟨false,172407610⟩,⟨false,173034478⟩⟩, ⟨⟨true,17340048⟩,⟨true,17254651⟩⟩,
        ⟨⟨false,1774226⟩,⟨false,1785753⟩⟩, ⟨⟨true,186179⟩,⟨true,184546⟩⟩,
        ⟨⟨false,19413⟩,⟨false,19740⟩⟩, ⟨⟨true,2165⟩,⟨true,2003⟩⟩,
        ⟨⟨false,167⟩,⟨false,312⟩⟩, ⟨⟨true,100⟩,⟨false,45⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,3373446044052⟩,⟨false,3374327204047⟩⟩, [
        ⟨⟨false,3363502748323⟩,⟨false,3364376400719⟩⟩,
        ⟨⟨true,195705412519⟩,⟨true,195500365252⟩⟩,
        ⟨⟨false,19833342319⟩,⟨false,19865139602⟩⟩, ⟨⟨true,1662466373⟩,⟨true,1657920225⟩⟩,
        ⟨⟨false,178810789⟩,⟨false,179442762⟩⟩, ⟨⟨true,16549163⟩,⟨true,16462858⟩⟩,
        ⟨⟨false,1833182⟩,⟨false,1844884⟩⟩, ⟨⟨true,178238⟩,⟨true,176553⟩⟩,
        ⟨⟨false,19988⟩,⟨false,20362⟩⟩, ⟨⟨true,2102⟩,⟨true,1892⟩⟩,
        ⟨⟨false,153⟩,⟨false,347⟩⟩, ⟨⟨true,116⟩,⟨false,77⟩⟩], [
        ⟨⟨false,3373446044052⟩,⟨false,3374327204047⟩⟩,
        ⟨⟨true,196538316690⟩,⟨true,196331788220⟩⟩,
        ⟨⟨false,19923018740⟩,⟨false,19955050541⟩⟩, ⟨⟨true,1670758702⟩,⟨true,1666178342⟩⟩,
        ⟨⟨false,179730429⟩,⟨false,180367198⟩⟩, ⟨⟨true,16638434⟩,⟨true,16551479⟩⟩,
        ⟨⟨false,1843252⟩,⟨false,1855037⟩⟩, ⟨⟨true,179247⟩,⟨true,177549⟩⟩,
        ⟨⟨false,20103⟩,⟨false,20479⟩⟩, ⟨⟨true,2114⟩,⟨true,1903⟩⟩,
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
        (hz : (⟨⟨false,1056561954816⟩,⟨false,1060856922112⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 1 bands d0 d1 θ :=
    enclose (p := 1) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,1056561954816⟩,⟨false,1060856922112⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z94B0
