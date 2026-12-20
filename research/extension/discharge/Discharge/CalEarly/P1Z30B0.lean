import Discharge.CalEarly.P1Z30D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z30B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P1Z30D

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

private def midA : Iv := ⟨⟨false,7236631475712⟩,⟨false,7239892272061⟩⟩
private def halfA : Iv := ⟨⟨false,3665691068518⟩,⟨false,3665730373211⟩⟩
private def midB : Iv := ⟨⟨false,14699186774991⟩,⟨false,14702564586028⟩⟩
private def halfB : Iv := ⟨⟨false,3796864230757⟩,⟨false,3796941940761⟩⟩
private def midDiff : Iv := ⟨⟨true,7462672313971⟩,⟨true,7462555299278⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3706735978941⟩,⟨true,3706673304128⟩⟩,
    ⟨⟨false,128642315414⟩,⟨false,128642403746⟩⟩, ⟨⟨false,434929625⟩,⟨false,435113411⟩⟩,
    ⟨⟨true,20256360⟩,⟨true,20254331⟩⟩, ⟨⟨true,483518⟩,⟨true,483342⟩⟩,
    ⟨⟨false,23849⟩,⟨false,23858⟩⟩, ⟨⟨false,529⟩,⟨false,532⟩⟩, ⟨⟨true,16⟩,⟨true,14⟩⟩,
    ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3706672241510⟩,⟨false,3706737096878⟩⟩,
    ⟨⟨false,129406280777⟩,⟨false,129406974847⟩⟩, ⟨⟨false,819058751⟩,⟨false,819218000⟩⟩,
    ⟨⟨true,15712746⟩,⟨true,15711087⟩⟩, ⟨⟨true,773870⟩,⟨true,773762⟩⟩,
    ⟨⟨false,14981⟩,⟨false,14988⟩⟩, ⟨⟨false,814⟩,⟨false,817⟩⟩, ⟨⟨true,10⟩,⟨true,8⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,935576057552⟩,⟨false,935876619563⟩⟩, [
        ⟨⟨false,931750265192⟩,⟨false,932056125915⟩⟩,
        ⟨⟨true,82926730445⟩,⟨true,82838355809⟩⟩, ⟨⟨false,7620812047⟩,⟨false,7636455210⟩⟩,
        ⟨⟨true,724983959⟩,⟨true,722647272⟩⟩, ⟨⟨false,70335287⟩,⟨false,70658775⟩⟩,
        ⟨⟨true,7040878⟩,⟨true,6997812⟩⟩, ⟨⟨false,709065⟩,⟨false,714691⟩⟩,
        ⟨⟨true,73678⟩,⟨true,72932⟩⟩, ⟨⟨false,7580⟩,⟨false,7706⟩⟩, ⟨⟨true,830⟩,⟨true,778⟩⟩,
        ⟨⟨false,63⟩,⟨false,111⟩⟩, ⟨⟨true,38⟩,⟨false,11⟩⟩], [
        ⟨⟨false,935576057552⟩,⟨false,935876619563⟩⟩,
        ⟨⟨true,83289649115⟩,⟨true,83201010228⟩⟩, ⟨⟨false,7656112958⟩,⟨false,7671829555⟩⟩,
        ⟨⟨true,728509121⟩,⟨true,726159806⟩⟩, ⟨⟨false,70691244⟩,⟨false,71016607⟩⟩,
        ⟨⟨true,7077756⟩,⟨true,7034438⟩⟩, ⟨⟨false,712878⟩,⟨false,718540⟩⟩,
        ⟨⟨true,74085⟩,⟨true,73330⟩⟩, ⟨⟨false,7624⟩,⟨false,7750⟩⟩, ⟨⟨true,836⟩,⟨true,783⟩⟩,
        ⟨⟨false,63⟩,⟨false,113⟩⟩, ⟨⟨true,38⟩,⟨false,11⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1611759949670⟩,⟨false,1612141574606⟩⟩, [
        ⟨⟨false,1607506259170⟩,⟨false,1607893575546⟩⟩,
        ⟨⟨true,104171960281⟩,⟨true,104031978723⟩⟩, ⟨⟨false,8473408250⟩,⟨false,8493758375⟩⟩,
        ⟨⟨true,763423697⟩,⟨true,760744670⟩⟩, ⟨⟨false,72138777⟩,⟨false,72486248⟩⟩,
        ⟨⟨true,7131098⟩,⟨true,7086354⟩⟩, ⟨⟨false,713506⟩,⟨false,719283⟩⟩,
        ⟨⟨true,73939⟩,⟨true,73143⟩⟩, ⟨⟨false,7573⟩,⟨false,7747⟩⟩, ⟨⟨true,862⟩,⟨true,762⟩⟩,
        ⟨⟨false,47⟩,⟨false,143⟩⟩, ⟨⟨true,70⟩,⟨false,27⟩⟩], [
        ⟨⟨false,1611759949670⟩,⟨false,1612141574606⟩⟩,
        ⟨⟨true,104554055731⟩,⟨true,104413747206⟩⟩, ⟨⟨false,8509614108⟩,⟨false,8530044384⟩⟩,
        ⟨⟨true,766993848⟩,⟨true,764301650⟩⟩, ⟨⟨false,72496973⟩,⟨false,72846362⟩⟩,
        ⟨⟨true,7168093⟩,⟨true,7123096⟩⟩, ⟨⟨false,717323⟩,⟨false,723139⟩⟩,
        ⟨⟨true,74346⟩,⟨true,73541⟩⟩, ⟨⟨false,7617⟩,⟨false,7791⟩⟩, ⟨⟨true,868⟩,⟨true,767⟩⟩,
        ⟨⟨false,47⟩,⟨false,145⟩⟩, ⟨⟨true,70⟩,⟨false,27⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2049454211321⟩,⟨false,2049896006633⟩⟩, [
        ⟨⟨false,2044984303469⟩,⟨false,2045432176149⟩⟩,
        ⟨⟨true,92568831139⟩,⟨true,92394448822⟩⟩, ⟨⟨false,8904244550⟩,⟨false,8926599149⟩⟩,
        ⟨⟨true,745120134⟩,⟨true,742300356⟩⟩, ⟨⟨false,72975036⟩,⟨false,73332218⟩⟩,
        ⟨⟨true,7091140⟩,⟨true,7045702⟩⟩, ⟨⟨false,715458⟩,⟨false,721319⟩⟩,
        ⟨⟨true,73860⟩,⟨true,73015⟩⟩, ⟨⟨false,7560⟩,⟨false,7782⟩⟩, ⟨⟨true,878⟩,⟨true,730⟩⟩,
        ⟨⟨false,31⟩,⟨false,175⟩⟩, ⟨⟨true,86⟩,⟨false,59⟩⟩], [
        ⟨⟨false,2049454211321⟩,⟨false,2049896006633⟩⟩,
        ⟨⟨true,92941714288⟩,⟨true,92767045625⟩⟩, ⟨⟨false,8940870217⟩,⟨false,8963306957⟩⟩,
        ⟨⟨true,748670206⟩,⟨true,745837083⟩⟩, ⟨⟨false,73334217⟩,⟨false,73693337⟩⟩,
        ⟨⟨true,7128085⟩,⟨true,7082394⟩⟩, ⟨⟨false,719277⟩,⟨false,725177⟩⟩,
        ⟨⟨true,74266⟩,⟨true,73413⟩⟩, ⟨⟨false,7604⟩,⟨false,7826⟩⟩, ⟨⟨true,884⟩,⟨true,735⟩⟩,
        ⟨⟨false,31⟩,⟨false,177⟩⟩, ⟨⟨true,86⟩,⟨false,59⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2303196954581⟩,⟨false,2303735339511⟩⟩, [
        ⟨⟨false,2297777720477⟩,⟨false,2298323268520⟩⟩,
        ⟨⟨true,71118715714⟩,⟨true,70918884573⟩⟩, ⟨⟨false,10796015782⟩,⟨false,10821775401⟩⟩,
        ⟨⟨true,572196913⟩,⟨true,568947807⟩⟩, ⟨⟨false,89292669⟩,⟨false,89709080⟩⟩,
        ⟨⟨true,5508140⟩,⟨true,5454769⟩⟩, ⟨⟨false,872662⟩,⟨false,879585⟩⟩,
        ⟨⟨true,57953⟩,⟨true,56943⟩⟩, ⟨⟨false,9180⟩,⟨false,9458⟩⟩, ⟨⟨true,731⟩,⟨true,534⟩⟩,
        ⟨⟨false,28⟩,⟨false,220⟩⟩, ⟨⟨true,102⟩,⟨false,91⟩⟩], [
        ⟨⟨false,2303196954581⟩,⟨false,2303735339511⟩⟩,
        ⟨⟨true,71404809001⟩,⟨true,71204736054⟩⟩, ⟨⟨false,10840836556⟩,⟨false,10866674840⟩⟩,
        ⟨⟨true,574952094⟩,⟨true,571688456⟩⟩, ⟨⟨false,89730783⟩,⟨false,90149412⟩⟩,
        ⟨⟨true,5537088⟩,⟨true,5483424⟩⟩, ⟨⟨false,877303⟩,⟨false,884272⟩⟩,
        ⟨⟨true,58273⟩,⟨true,57256⟩⟩, ⟨⟨false,9234⟩,⟨false,9510⟩⟩, ⟨⟨true,737⟩,⟨true,539⟩⟩,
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
    ⟨true, ⟨⟨false,1954873888118⟩,⟨false,1955861748441⟩⟩, [
        ⟨⟨false,1946411606332⟩,⟨false,1947399124151⟩⟩,
        ⟨⟨true,178616174818⟩,⟨true,178352682753⟩⟩,
        ⟨⟨false,16861657985⟩,⟨false,16906392004⟩⟩, ⟨⟨true,1644508062⟩,⟨true,1637926032⟩⟩,
        ⟨⟨false,162802652⟩,⟨false,163709489⟩⟩, ⟨⟨true,16615522⟩,⟨true,16494873⟩⟩,
        ⟨⟨false,1697933⟩,⟨false,1713680⟩⟩, ⟨⟨true,179124⟩,⟨true,177071⟩⟩,
        ⟨⟨false,18653⟩,⟨false,18948⟩⟩, ⟨⟨true,2041⟩,⟨true,1966⟩⟩,
        ⟨⟨false,190⟩,⟨false,242⟩⟩, ⟨⟨true,52⟩,⟨true,2⟩⟩], [
        ⟨⟨false,1954873888118⟩,⟨false,1955861748441⟩⟩,
        ⟨⟨true,179439432022⟩,⟨true,179174787794⟩⟩,
        ⟨⟨false,16943380114⟩,⟨false,16988353020⟩⟩, ⟨⟨true,1652827051⟩,⟨true,1646206825⟩⟩,
        ⟨⟨false,163655148⟩,⟨false,164567506⟩⟩, ⟨⟨true,16705202⟩,⟨true,16583790⟩⟩,
        ⟨⟨false,1707307⟩,⟨false,1723158⟩⟩, ⟨⟨true,180135⟩,⟨true,178070⟩⟩,
        ⟨⟨false,18760⟩,⟨false,19057⟩⟩, ⟨⟨true,2051⟩,⟨true,1978⟩⟩,
        ⟨⟨false,192⟩,⟨false,243⟩⟩, ⟨⟨true,52⟩,⟨true,2⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,2836555354388⟩,⟨false,2837842732836⟩⟩, [
        ⟨⟨false,2827457474926⟩,⟨false,2828744255655⟩⟩,
        ⟨⟨true,208799134599⟩,⟨true,208442759667⟩⟩,
        ⟨⟨false,18128310770⟩,⟨false,18181214412⟩⟩, ⟨⟨true,1703490838⟩,⟨true,1696306534⟩⟩,
        ⟨⟨false,165633298⟩,⟨false,166582752⟩⟩, ⟨⟨true,16760274⟩,⟨true,16636646⟩⟩,
        ⟨⟨false,1705181⟩,⟨false,1721166⟩⟩, ⟨⟨true,179540⟩,⟨true,177433⟩⟩,
        ⟨⟨false,18654⟩,⟨false,18997⟩⟩, ⟨⟨true,2073⟩,⟨true,1950⟩⟩,
        ⟨⟨false,174⟩,⟨false,274⟩⟩, ⟨⟨true,84⟩,⟨false,14⟩⟩], [
        ⟨⟨false,2836555354388⟩,⟨false,2837842732836⟩⟩,
        ⟨⟨true,209651813278⟩,⟨true,209294160581⟩⟩,
        ⟨⟨false,18211453574⟩,⟨false,18264608541⟩⟩, ⟨⟨true,1711882006⟩,⟨true,1704658508⟩⟩,
        ⟨⟨false,166489438⟩,⟨false,167444494⟩⟩, ⟨⟨true,16850151⟩,⟨true,16725751⟩⟩,
        ⟨⟨false,1714567⟩,⟨false,1730654⟩⟩, ⟨⟨true,180551⟩,⟨true,178432⟩⟩,
        ⟨⟨false,18761⟩,⟨false,19106⟩⟩, ⟨⟨true,2083⟩,⟨true,1962⟩⟩,
        ⟨⟨false,176⟩,⟨false,275⟩⟩, ⟨⟨true,84⟩,⟨false,14⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,3189870853359⟩,⟨false,3191292023909⟩⟩, [
        ⟨⟨false,3180621841159⟩,⟨false,3182042824133⟩⟩,
        ⟨⟨true,200325352242⟩,⟨true,199935309139⟩⟩,
        ⟨⟨false,18429253418⟩,⟨false,18483701067⟩⟩, ⟨⟨true,1691034099⟩,⟨true,1683754863⟩⟩,
        ⟨⟨false,166192972⟩,⟨false,167148864⟩⟩, ⟨⟨true,16733837⟩,⟨true,16609744⟩⟩,
        ⟨⟨false,1706458⟩,⟨false,1722510⟩⟩, ⟨⟨true,179494⟩,⟨true,177339⟩⟩,
        ⟨⟨false,18639⟩,⟨false,19030⟩⟩, ⟨⟨true,2089⟩,⟨true,1918⟩⟩,
        ⟨⟨false,158⟩,⟨false,306⟩⟩, ⟨⟨true,100⟩,⟨false,46⟩⟩], [
        ⟨⟨false,3189870853359⟩,⟨false,3191292023909⟩⟩,
        ⟨⟨true,201171762999⟩,⟨true,200780467132⟩⟩,
        ⟨⟨false,18512678127⟩,⟨false,18567376505⟩⟩, ⟨⟨true,1699411973⟩,⟨true,1692093444⟩⟩,
        ⟨⟨false,167049760⟩,⟨false,168011265⟩⟩, ⟨⟨true,16823680⟩,⟨true,16698814⟩⟩,
        ⟨⟨false,1715845⟩,⟨false,1732000⟩⟩, ⟨⟨true,180505⟩,⟨true,178338⟩⟩,
        ⟨⟨false,18746⟩,⟨false,19139⟩⟩, ⟨⟨true,2099⟩,⟨true,1930⟩⟩,
        ⟨⟨false,160⟩,⟨false,307⟩⟩, ⟨⟨true,100⟩,⟨false,46⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,3315662117545⟩,⟨false,3317170806685⟩⟩, [
        ⟨⟨false,3305962512041⟩,⟨false,3307471642021⟩⟩,
        ⟨⟨true,189925801720⟩,⟨true,189522584167⟩⟩,
        ⟨⟨false,19326969862⟩,⟨false,19383349813⟩⟩, ⟨⟨true,1610518919⟩,⟨true,1603015986⟩⟩,
        ⟨⟨false,173671006⟩,⟨false,174653700⟩⟩, ⟨⟨true,16017589⟩,⟨true,15890000⟩⟩,
        ⟨⟨false,1776896⟩,⟨false,1793429⟩⟩, ⟨⟨true,172423⟩,⟨true,170178⟩⟩,
        ⟨⟨false,19342⟩,⟨false,19786⟩⟩, ⟨⟨true,2037⟩,⟨true,1817⟩⟩,
        ⟨⟨false,146⟩,⟨false,342⟩⟩, ⟨⟨true,116⟩,⟨false,78⟩⟩], [
        ⟨⟨false,3315662117545⟩,⟨false,3317170806685⟩⟩,
        ⟨⟨true,190731803524⟩,⟨true,190327344342⟩⟩,
        ⟨⟨false,19414149051⟩,⟨false,19470779896⟩⟩, ⟨⟨true,1618536975⟩,⟨true,1610994606⟩⟩,
        ⟨⟨false,174563188⟩,⟨false,175551565⟩⟩, ⟨⟨true,16103874⟩,⟨true,15975494⟩⟩,
        ⟨⟨false,1786645⟩,⟨false,1803284⟩⟩, ⟨⟨true,173396⟩,⟨true,171139⟩⟩,
        ⟨⟨false,19455⟩,⟨false,19899⟩⟩, ⟨⟨true,2046⟩,⟨true,1828⟩⟩,
        ⟨⟨false,148⟩,⟨false,343⟩⟩, ⟨⟨true,116⟩,⟨false,78⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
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
        (hz : (⟨⟨true,274877906944⟩,⟨true,257698037760⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 1 bands d0 d1 θ :=
    enclose (p := 1) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,274877906944⟩,⟨true,257698037760⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z30B0
