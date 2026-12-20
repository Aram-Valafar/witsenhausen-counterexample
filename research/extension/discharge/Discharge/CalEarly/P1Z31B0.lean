import Discharge.CalEarly.P1Z31D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z31B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P1Z31D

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

private def midA : Iv := ⟨⟨false,7243151025410⟩,⟨false,7246411752504⟩⟩
private def halfA : Iv := ⟨⟨false,3665768648119⟩,⟨false,3665807917904⟩⟩
private def midB : Iv := ⟨⟨false,14705938366722⟩,⟨false,14709316041137⟩⟩
private def halfB : Iv := ⟨⟨false,3797018693189⟩,⟨false,3797096370732⟩⟩
private def midDiff : Iv := ⟨⟨true,7462904288635⟩,⟨true,7462787341310⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3706861323427⟩,⟨true,3706798614997⟩⟩,
    ⟨⟨false,128642483411⟩,⟨false,128642571457⟩⟩, ⟨⟨false,435297171⟩,⟨false,435480931⟩⟩,
    ⟨⟨true,20252336⟩,⟨true,20250308⟩⟩, ⟨⟨true,483861⟩,⟨true,483685⟩⟩,
    ⟨⟨false,23840⟩,⟨false,23849⟩⟩, ⟨⟨false,529⟩,⟨false,532⟩⟩, ⟨⟨true,16⟩,⟨true,14⟩⟩,
    ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3706797696644⟩,⟨false,3706862297102⟩⟩,
    ⟨⟨false,129407646822⟩,⟨false,129408340149⟩⟩, ⟨⟨false,819377220⟩,⟨false,819536454⟩⟩,
    ⟨⟨true,15709441⟩,⟨true,15707784⟩⟩, ⟨⟨true,774076⟩,⟨true,773968⟩⟩,
    ⟨⟨false,14975⟩,⟨false,14982⟩⟩, ⟨⟨false,814⟩,⟨false,818⟩⟩, ⟨⟨true,10⟩,⟨true,8⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,936147392568⟩,⟨false,936448081143⟩⟩, [
        ⟨⟨false,932319105300⟩,⟨false,932625099870⟩⟩,
        ⟨⟨true,82979178373⟩,⟨true,82890700870⟩⟩, ⟨⟨false,7625773529⟩,⟨false,7641434685⟩⟩,
        ⟨⟨true,725468984⟩,⟨true,723129675⟩⟩, ⟨⟨false,70383217⟩,⟨false,70707050⟩⟩,
        ⟨⟨true,7045770⟩,⟨true,7002660⟩⟩, ⟨⟨false,709561⟩,⟨false,715196⟩⟩,
        ⟨⟨true,73731⟩,⟨true,72981⟩⟩, ⟨⟨false,7587⟩,⟨false,7710⟩⟩, ⟨⟨true,831⟩,⟨true,780⟩⟩,
        ⟨⟨false,63⟩,⟨false,111⟩⟩, ⟨⟨true,38⟩,⟨false,11⟩⟩], [
        ⟨⟨false,936147392568⟩,⟨false,936448081143⟩⟩,
        ⟨⟨true,83342339627⟩,⟨true,83253597641⟩⟩, ⟨⟨false,7661098516⟩,⟨false,7676833178⟩⟩,
        ⟨⟨true,728996586⟩,⟨true,726644649⟩⟩, ⟨⟨false,70739425⟩,⟨false,71065139⟩⟩,
        ⟨⟨true,7082681⟩,⟨true,7039307⟩⟩, ⟨⟨false,713380⟩,⟨false,719046⟩⟩,
        ⟨⟨true,74139⟩,⟨true,73381⟩⟩, ⟨⟨false,7631⟩,⟨false,7756⟩⟩, ⟨⟨true,836⟩,⟨true,783⟩⟩,
        ⟨⟨false,63⟩,⟨false,113⟩⟩, ⟨⟨true,38⟩,⟨false,11⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1612476162472⟩,⟨false,1612857994655⟩⟩, [
        ⟨⟨false,1608219843923⟩,⟨false,1608607367035⟩⟩,
        ⟨⟨true,104230478467⟩,⟨true,104090349518⟩⟩, ⟨⟨false,8478641977⟩,⟨false,8499013416⟩⟩,
        ⟨⟨true,763921962⟩,⟨true,761240087⟩⟩, ⟨⟨false,72187352⟩,⟨false,72535186⟩⟩,
        ⟨⟨true,7136024⟩,⟨true,7091235⟩⟩, ⟨⟨false,714003⟩,⟨false,719790⟩⟩,
        ⟨⟨true,73992⟩,⟨true,73192⟩⟩, ⟨⟨false,7580⟩,⟨false,7751⟩⟩, ⟨⟨true,863⟩,⟨true,764⟩⟩,
        ⟨⟨false,47⟩,⟨false,143⟩⟩, ⟨⟨true,70⟩,⟨false,27⟩⟩], [
        ⟨⟨false,1612476162472⟩,⟨false,1612857994655⟩⟩,
        ⟨⟨true,104612823092⟩,⟨true,104472366899⟩⟩, ⟨⟨false,8514872228⟩,⟨false,8535323904⟩⟩,
        ⟨⟨true,767494574⟩,⟨true,764799524⟩⟩, ⟨⟨false,72545802⟩,⟨false,72895555⟩⟩,
        ⟨⟨true,7173053⟩,⟨true,7127995⟩⟩, ⟨⟨false,717828⟩,⟨false,723646⟩⟩,
        ⟨⟨true,74400⟩,⟨true,73592⟩⟩, ⟨⟨false,7624⟩,⟨false,7797⟩⟩, ⟨⟨true,868⟩,⟨true,767⟩⟩,
        ⟨⟨false,47⟩,⟨false,145⟩⟩, ⟨⟨true,70⟩,⟨false,27⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2050088761409⟩,⟨false,2050530806835⟩⟩, [
        ⟨⟨false,2045616291793⟩,⟨false,2046064414471⟩⟩,
        ⟨⟨true,92630479689⟩,⟨true,92455937649⟩⟩, ⟨⟨false,8909345370⟩,⟨false,8931721299⟩⟩,
        ⟨⟨true,745624488⟩,⟨true,742801869⟩⟩, ⟨⟨false,73023316⟩,⟨false,73380863⟩⟩,
        ⟨⟨true,7096079⟩,⟨true,7050598⟩⟩, ⟨⟨false,715954⟩,⟨false,721824⟩⟩,
        ⟨⟨true,73913⟩,⟨true,73064⟩⟩, ⟨⟨false,7567⟩,⟨false,7786⟩⟩, ⟨⟨true,879⟩,⟨true,732⟩⟩,
        ⟨⟨false,31⟩,⟨false,175⟩⟩, ⟨⟨true,86⟩,⟨false,59⟩⟩], [
        ⟨⟨false,2050088761409⟩,⟨false,2050530806835⟩⟩,
        ⟨⟨true,93003615066⟩,⟨true,92828786400⟩⟩, ⟨⟨false,8945995284⟩,⟨false,8968453436⟩⟩,
        ⟨⟨true,749177028⟩,⟨true,746341063⟩⟩, ⟨⟨false,73382755⟩,⟨false,73742235⟩⟩,
        ⟨⟨true,7133058⟩,⟨true,7087309⟩⟩, ⟨⟨false,719782⟩,⟨false,725682⟩⟩,
        ⟨⟨true,74320⟩,⟨true,73464⟩⟩, ⟨⟨false,7611⟩,⟨false,7832⟩⟩, ⟨⟨true,884⟩,⟨true,735⟩⟩,
        ⟨⟨false,31⟩,⟨false,177⟩⟩, ⟨⟨true,86⟩,⟨false,59⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2303681318674⟩,⟨false,2304219935583⟩⟩, [
        ⟨⟨false,2298260123409⟩,⟨false,2298805903525⟩⟩,
        ⟨⟨true,71193518917⟩,⟨true,70993534801⟩⟩, ⟨⟨false,10799918109⟩,⟨false,10825698676⟩⟩,
        ⟨⟨true,572813892⟩,⟨true,569562073⟩⟩, ⟨⟨false,89330074⟩,⟨false,89746829⟩⟩,
        ⟨⟨true,5514153⟩,⟨true,5460745⟩⟩, ⟨⟨false,873050⟩,⟨false,879983⟩⟩,
        ⟨⟨true,58017⟩,⟨true,57003⟩⟩, ⟨⟨false,9186⟩,⟨false,9462⟩⟩, ⟨⟨true,732⟩,⟨true,537⟩⟩,
        ⟨⟨false,28⟩,⟨false,220⟩⟩, ⟨⟨true,102⟩,⟨false,91⟩⟩], [
        ⟨⟨false,2303681318674⟩,⟨false,2304219935583⟩⟩,
        ⟨⟨true,71479920919⟩,⟨true,71279694698⟩⟩, ⟨⟨false,10844757670⟩,⟨false,10870616985⟩⟩,
        ⟨⟨true,575572086⟩,⟨true,572305727⟩⟩, ⟨⟨false,89768393⟩,⟨false,90187354⟩⟩,
        ⟨⟨true,5543142⟩,⟨true,5489426⟩⟩, ⟨⟨false,877697⟩,⟨false,884668⟩⟩,
        ⟨⟨true,58339⟩,⟨true,57318⟩⟩, ⟨⟨false,9240⟩,⟨false,9515⟩⟩, ⟨⟨true,737⟩,⟨true,539⟩⟩,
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
    ⟨true, ⟨⟨false,1956259125569⟩,⟨false,1957248132864⟩⟩, [
        ⟨⟨false,1947790343595⟩,⟨false,1948778962032⟩⟩,
        ⟨⟨true,178748337897⟩,⟨true,178485037777⟩⟩,
        ⟨⟨false,16874691019⟩,⟨false,16919385253⟩⟩, ⟨⟨true,1645814198⟩,⟨true,1639237597⟩⟩,
        ⟨⟨false,162937078⟩,⟨false,163843265⟩⟩, ⟨⟨true,16629439⟩,⟨true,16508859⟩⟩,
        ⟨⟨false,1699404⟩,⟨false,1715149⟩⟩, ⟨⟨true,179281⟩,⟨true,177229⟩⟩,
        ⟨⟨false,18671⟩,⟨false,18965⟩⟩, ⟨⟨true,2043⟩,⟨true,1967⟩⟩,
        ⟨⟨false,191⟩,⟨false,242⟩⟩, ⟨⟨true,52⟩,⟨true,2⟩⟩], [
        ⟨⟨false,1956259125569⟩,⟨false,1957248132864⟩⟩,
        ⟨⟨true,179572252981⟩,⟨true,179307797283⟩⟩,
        ⟨⟨false,16956480255⟩,⟨false,17001413634⟩⟩, ⟨⟨true,1654140189⟩,⟨true,1647525381⟩⟩,
        ⟨⟨false,163790308⟩,⟨false,164702020⟩⟩, ⟨⟨true,16719196⟩,⟨true,16597857⟩⟩,
        ⟨⟨false,1708791⟩,⟨false,1724635⟩⟩, ⟨⟨true,180293⟩,⟨true,178228⟩⟩,
        ⟨⟨false,18774⟩,⟨false,19072⟩⟩, ⟨⟨true,2054⟩,⟨true,1979⟩⟩,
        ⟨⟨false,193⟩,⟨false,243⟩⟩, ⟨⟨true,52⟩,⟨true,2⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,2838171020005⟩,⟨false,2839459861061⟩⟩, [
        ⟨⟨false,2829066398551⟩,⟨false,2830354587882⟩⟩,
        ⟨⟨true,208941500094⟩,⟨true,208585472335⟩⟩,
        ⟨⟨false,18141839623⟩,⟨false,18194693680⟩⟩, ⟨⟨true,1704821265⟩,⟨true,1697642959⟩⟩,
        ⟨⟨false,165769008⟩,⟨false,166717782⟩⟩, ⟨⟨true,16774258⟩,⟨true,16650699⟩⟩,
        ⟨⟨false,1706656⟩,⟨false,1722638⟩⟩, ⟨⟨true,179697⟩,⟨true,177591⟩⟩,
        ⟨⟨false,18672⟩,⟨false,19014⟩⟩, ⟨⟨true,2075⟩,⟨true,1951⟩⟩,
        ⟨⟨false,175⟩,⟨false,274⟩⟩, ⟨⟨true,84⟩,⟨false,14⟩⟩], [
        ⟨⟨false,2838171020005⟩,⟨false,2839459861061⟩⟩,
        ⟨⟨true,209794849065⟩,⟨true,209437539894⟩⟩,
        ⟨⟨false,18225050164⟩,⟨false,18278155815⟩⟩, ⟨⟨true,1713219467⟩,⟨true,1706001954⟩⟩,
        ⟨⟨false,166625888⟩,⟨false,167580263⟩⟩, ⟨⟨true,16864212⟩,⟨true,16739886⟩⟩,
        ⟨⟨false,1716053⟩,⟨false,1732135⟩⟩, ⟨⟨true,180709⟩,⟨true,178590⟩⟩,
        ⟨⟨false,18775⟩,⟨false,19121⟩⟩, ⟨⟨true,2086⟩,⟨true,1963⟩⟩,
        ⟨⟨false,177⟩,⟨false,275⟩⟩, ⟨⟨true,84⟩,⟨false,14⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,3191417531378⟩,⟨false,3192840242757⟩⟩, [
        ⟨⟨false,3182161827141⟩,⟨false,3183584294954⟩⟩,
        ⟨⟨true,200470103605⟩,⟨true,200080491628⟩⟩,
        ⟨⟨false,18442686511⟩,⟨false,18497080337⟩⟩, ⟨⟨true,1692368715⟩,⟨true,1685095719⟩⟩,
        ⟨⟨false,166328484⟩,⟨false,167283687⟩⟩, ⟨⟨true,16747830⟩,⟨true,16623806⟩⟩,
        ⟨⟨false,1707933⟩,⟨false,1723982⟩⟩, ⟨⟨true,179651⟩,⟨true,177497⟩⟩,
        ⟨⟨false,18657⟩,⟨false,19047⟩⟩, ⟨⟨true,2091⟩,⟨true,1919⟩⟩,
        ⟨⟨false,159⟩,⟨false,306⟩⟩, ⟨⟨true,100⟩,⟨false,46⟩⟩], [
        ⟨⟨false,3191417531378⟩,⟨false,3192840242757⟩⟩,
        ⟨⟨true,201317186833⟩,⟨true,200926318397⟩⟩,
        ⟨⟨false,18526178874⟩,⟨false,18580823665⟩⟩, ⟨⟨true,1700753625⟩,⟨true,1693441330⟩⟩,
        ⟨⟨false,167186016⟩,⟨false,168146826⟩⟩, ⟨⟨true,16837751⟩,⟨true,16712960⟩⟩,
        ⟨⟨false,1717331⟩,⟨false,1733479⟩⟩, ⟨⟨true,180663⟩,⟨true,178496⟩⟩,
        ⟨⟨false,18760⟩,⟨false,19154⟩⟩, ⟨⟨true,2102⟩,⟨true,1931⟩⟩,
        ⟨⟨false,161⟩,⟨false,307⟩⟩, ⟨⟨true,100⟩,⟨false,46⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,3317125618551⟩,⟨false,3318635833465⟩⟩, [
        ⟨⟨false,3307419634401⟩,⟨false,3308930231401⟩⟩,
        ⟨⟨true,190077581039⟩,⟨true,189674833229⟩⟩,
        ⟨⟨false,19339783301⟩,⟨false,19396103403⟩⟩, ⟨⟨true,1611910138⟩,⟨true,1604414208⟩⟩,
        ⟨⟨false,173801185⟩,⟨false,174783095⟩⟩, ⟨⟨true,16032101⟩,⟨true,15904590⟩⟩,
        ⟨⟨false,1778319⟩,⟨false,1794848⟩⟩, ⟨⟨true,172584⟩,⟨true,170341⟩⟩,
        ⟨⟨false,19360⟩,⟨false,19803⟩⟩, ⟨⟨true,2039⟩,⟨true,1818⟩⟩,
        ⟨⟨false,147⟩,⟨false,342⟩⟩, ⟨⟨true,116⟩,⟨false,78⟩⟩], [
        ⟨⟨false,3317125618551⟩,⟨false,3318635833465⟩⟩,
        ⟨⟨true,190884283931⟩,⟨true,190480290684⟩⟩,
        ⟨⟨false,19427027445⟩,⟨false,19483598680⟩⟩, ⟨⟨true,1619935493⟩,⟨true,1612400120⟩⟩,
        ⟨⟨false,174694082⟩,⟨false,175681675⟩⟩, ⟨⟨true,16118464⟩,⟨true,15990172⟩⟩,
        ⟨⟨false,1788080⟩,⟨false,1804713⟩⟩, ⟨⟨true,173558⟩,⟨true,171302⟩⟩,
        ⟨⟨false,19468⟩,⟨false,19913⟩⟩, ⟨⟨true,2049⟩,⟨true,1829⟩⟩,
        ⟨⟨false,149⟩,⟨false,343⟩⟩, ⟨⟨true,116⟩,⟨false,78⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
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
        (hz : (⟨⟨true,240518168576⟩,⟨true,223338299392⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 1 bands d0 d1 θ :=
    enclose (p := 1) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,240518168576⟩,⟨true,223338299392⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z31B0
