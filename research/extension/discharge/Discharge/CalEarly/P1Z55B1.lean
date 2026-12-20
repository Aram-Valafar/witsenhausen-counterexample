import Discharge.CalEarly.P1Z55D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z55B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P1Z55D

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

private def midA : Iv := ⟨⟨false,7381723195542⟩,⟨false,7383353823125⟩⟩
private def halfA : Iv := ⟨⟨false,3667433212387⟩,⟨false,3667452980371⟩⟩
private def midB : Iv := ⟨⟨false,14849472297928⟩,⟨false,14851161656039⟩⟩
private def halfB : Iv := ⟨⟨false,3800315889995⟩,⟨false,3800354852547⟩⟩
private def midDiff : Iv := ⟨⟨true,7467807832915⟩,⟨true,7467749102383⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3709509629139⟩,⟨true,3709476833567⟩⟩,
    ⟨⟨false,128646184332⟩,⟨false,128646229454⟩⟩, ⟨⟨false,443095707⟩,⟨false,443187685⟩⟩,
    ⟨⟨true,20166486⟩,⟨true,20165466⟩⟩, ⟨⟨true,491020⟩,⟨true,490929⟩⟩,
    ⟨⟨false,23649⟩,⟨false,23656⟩⟩, ⟨⟨false,536⟩,⟨false,539⟩⟩, ⟨⟨true,15⟩,⟨true,13⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3709477386962⟩,⟨false,3709509089569⟩⟩,
    ⟨⟨false,129437016440⟩,⟨false,129437365947⟩⟩, ⟨⟨false,826138181⟩,⟨false,826217854⟩⟩,
    ⟨⟨true,15639779⟩,⟨true,15638942⟩⟩, ⟨⟨true,778402⟩,⟨true,778345⟩⟩,
    ⟨⟨false,14859⟩,⟨false,14865⟩⟩, ⟨⟨false,821⟩,⟨false,824⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,948384853172⟩,⟨false,948542126261⟩⟩, [
        ⟨⟨false,944500634719⟩,⟨false,944661661815⟩⟩,
        ⟨⟨true,84116711956⟩,⟨true,84066009959⟩⟩, ⟨⟨false,7741696723⟩,⟨false,7751760887⟩⟩,
        ⟨⟨true,736418518⟩,⟨true,734796484⟩⟩, ⟨⟨false,71578634⟩,⟨false,71815629⟩⟩,
        ⟨⟨true,7159930⟩,⟨true,7127067⟩⟩, ⟨⟨false,722682⟩,⟨false,727121⟩⟩,
        ⟨⟨true,74994⟩,⟨true,74379⟩⟩, ⟨⟨false,7737⟩,⟨false,7848⟩⟩, ⟨⟨true,847⟩,⟨true,794⟩⟩,
        ⟨⟨false,64⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,10⟩⟩], [
        ⟨⟨false,948384853172⟩,⟨false,948542126261⟩⟩,
        ⟨⟨true,84485567912⟩,⟨true,84434550382⟩⟩, ⟨⟨false,7777601618⟩,⟨false,7787734656⟩⟩,
        ⟨⟨true,740005257⟩,⟨true,738371948⟩⟩, ⟨⟨false,71941230⟩,⟨false,72179888⟩⟩,
        ⟨⟨true,7197489⟩,⟨true,7164395⟩⟩, ⟨⟨false,726570⟩,⟨false,731044⟩⟩,
        ⟨⟨true,75409⟩,⟨true,74786⟩⟩, ⟨⟨false,7781⟩,⟨false,7891⟩⟩, ⟨⟨true,854⟩,⟨true,800⟩⟩,
        ⟨⟨false,65⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,10⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1627804467013⟩,⟨false,1628008178230⟩⟩, [
        ⟨⟨false,1623488763231⟩,⟨false,1623695856023⟩⟩,
        ⟨⟨true,105515909337⟩,⟨true,105433075879⟩⟩, ⟨⟨false,8602818846⟩,⟨false,8616406354⟩⟩,
        ⟨⟨true,775226932⟩,⟨true,773332406⟩⟩, ⟨⟨false,73405353⟩,⟨false,73662257⟩⟩,
        ⟨⟨true,7251168⟩,⟨true,7216867⟩⟩, ⟨⟨false,727193⟩,⟨false,731768⟩⟩,
        ⟨⟨true,75257⟩,⟨true,74593⟩⟩, ⟨⟨false,7730⟩,⟨false,7889⟩⟩, ⟨⟨true,879⟩,⟨true,778⟩⟩,
        ⟨⟨false,48⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,26⟩⟩], [
        ⟨⟨false,1627804467013⟩,⟨false,1628008178230⟩⟩,
        ⟨⟨true,105904149732⟩,⟨true,105820926651⟩⟩, ⟨⟨false,8639639265⟩,⟨false,8653302413⟩⟩,
        ⟨⟨true,778859225⟩,⟨true,776952895⟩⟩, ⟨⟨false,73770220⟩,⟨false,74028821⟩⟩,
        ⟨⟨true,7288846⟩,⟨true,7254310⟩⟩, ⟨⟨false,731086⟩,⟨false,735697⟩⟩,
        ⟨⟨true,75672⟩,⟨true,75000⟩⟩, ⟨⟨false,7774⟩,⟨false,7932⟩⟩, ⟨⟨true,886⟩,⟨true,784⟩⟩,
        ⟨⟨false,49⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,26⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2063705377065⟩,⟨false,2063949925586⟩⟩, [
        ⟨⟨false,2059175571558⟩,⟨false,2059423588417⟩⟩,
        ⟨⟨true,93994226865⟩,⟨true,93889654089⟩⟩, ⟨⟨false,9030064468⟩,⟨false,9044978309⟩⟩,
        ⟨⟨true,757094369⟩,⟨true,755097020⟩⟩, ⟨⟨false,74233087⟩,⟨false,74497542⟩⟩,
        ⟨⟨true,7211645⟩,⟨true,7176779⟩⟩, ⟨⟨false,729122⟩,⟨false,733772⟩⟩,
        ⟨⟨true,75179⟩,⟨true,74467⟩⟩, ⟨⟨false,7717⟩,⟨false,7924⟩⟩, ⟨⟨true,895⟩,⟨true,746⟩⟩,
        ⟨⟨false,32⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,58⟩⟩], [
        ⟨⟨false,2063705377065⟩,⟨false,2063949925586⟩⟩,
        ⟨⟨true,94373352779⟩,⟨true,94268425430⟩⟩, ⟨⟨false,9067299925⟩,⟨false,9082291332⟩⟩,
        ⟨⟨true,760706823⟩,⟨true,758697519⟩⟩, ⟨⟨false,74598931⟩,⟨false,74865097⟩⟩,
        ⟨⟨true,7249274⟩,⟨true,7214170⟩⟩, ⟨⟨false,733017⟩,⟨false,737703⟩⟩,
        ⟨⟨true,75594⟩,⟨true,74873⟩⟩, ⟨⟨false,7761⟩,⟨false,7967⟩⟩, ⟨⟨true,902⟩,⟨true,752⟩⟩,
        ⟨⟨false,33⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,58⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2314162127516⟩,⟨false,2314465841340⟩⟩, [
        ⟨⟨false,2308697340548⟩,⟨false,2309005170235⟩⟩,
        ⟨⟨true,72839046522⟩,⟨true,72719445111⟩⟩, ⟨⟨false,10894398553⟩,⟨false,10911223072⟩⟩,
        ⟨⟨true,586796373⟩,⟨true,584557525⟩⟩, ⟨⟨false,90293129⟩,⟨false,90594416⟩⟩,
        ⟨⟨true,5654480⟩,⟨true,5614291⟩⟩, ⟨⟨false,883680⟩,⟨false,889097⟩⟩,
        ⟨⟨true,59547⟩,⟨true,58706⟩⟩, ⟨⟨false,9308⟩,⟨false,9567⟩⟩, ⟨⟨true,751⟩,⟨true,553⟩⟩,
        ⟨⟨false,28⟩,⟨false,223⟩⟩, ⟨⟨true,102⟩,⟨false,90⟩⟩], [
        ⟨⟨false,2314162127516⟩,⟨false,2314465841340⟩⟩,
        ⟨⟨true,73132751739⟩,⟨true,73012827822⟩⟩, ⟨⟨false,10939695004⟩,⟨false,10956592360⟩⟩,
        ⟨⟨true,589627353⟩,⟨true,587375741⟩⟩, ⟨⟨false,90736537⟩,⟨false,91039755⟩⟩,
        ⟨⟨true,5684253⟩,⟨true,5643800⟩⟩, ⟨⟨false,888385⟩,⟨false,893839⟩⟩,
        ⟨⟨true,59877⟩,⟨true,59027⟩⟩, ⟨⟨false,9362⟩,⟨false,9620⟩⟩, ⟨⟨true,757⟩,⟨true,558⟩⟩,
        ⟨⟨false,29⟩,⟨false,224⟩⟩, ⟨⟨true,102⟩,⟨false,90⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
    ⟨true, ⟨⟨false,1985985432492⟩,⟨false,1986641241000⟩⟩, [
        ⟨⟨false,1977387190617⟩,⟨false,1978038669881⟩⟩,
        ⟨⟨true,181441851815⟩,⟨true,181266903028⟩⟩,
        ⟨⟨false,17143593517⟩,⟨false,17174906144⟩⟩, ⟨⟨true,1670670350⟩,⟨true,1665851221⟩⟩,
        ⟨⟨false,165623153⟩,⟨false,166311505⟩⟩, ⟨⟨true,16878681⟩,⟨true,16784369⟩⟩,
        ⟨⟨false,1728041⟩,⟨false,1740663⟩⟩, ⟨⟨true,181927⟩,⟨true,180237⟩⟩,
        ⟨⟨false,18990⟩,⟨false,19241⟩⟩, ⟨⟨true,2070⟩,⟨true,2001⟩⟩,
        ⟨⟨false,194⟩,⟨false,244⟩⟩, ⟨⟨true,52⟩,⟨true,2⟩⟩], [
        ⟨⟨false,1985985432492⟩,⟨false,1986641241000⟩⟩,
        ⟨⟨true,182278730379⟩,⟨true,182102500430⟩⟩,
        ⟨⟨false,17226680498⟩,⟨false,17258220836⟩⟩, ⟨⟨true,1679126172⟩,⟨true,1674272279⟩⟩,
        ⟨⟨false,166490249⟩,⟨false,167183551⟩⟩, ⟨⟨true,16969818⟩,⟨true,16874826⟩⟩,
        ⟨⟨false,1737581⟩,⟨false,1750293⟩⟩, ⟨⟨true,182950⟩,⟨true,181253⟩⟩,
        ⟨⟨false,19101⟩,⟨false,19351⟩⟩, ⟨⟨true,2084⟩,⟨true,2012⟩⟩,
        ⟨⟨false,195⟩,⟨false,246⟩⟩, ⟨⟨true,52⟩,⟨true,2⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,2872819694580⟩,⟨false,2873723609050⟩⟩, [
        ⟨⟨false,2863582137671⟩,⟨false,2864480589976⟩⟩,
        ⟨⟨true,211801144612⟩,⟨true,211561594883⟩⟩,
        ⟨⟨false,18419489240⟩,⟨false,18457100954⟩⟩, ⟨⟨true,1729976438⟩,⟨true,1724671179⟩⟩,
        ⟨⟨false,168475375⟩,⟨false,169199293⟩⟩, ⟨⟨true,17024094⟩,⟨true,16927223⟩⟩,
        ⟨⟨false,1735346⟩,⟨false,1748177⟩⟩, ⟨⟨true,182344⟩,⟨true,180600⟩⟩,
        ⟨⟨false,18991⟩,⟨false,19290⟩⟩, ⟨⟨true,2102⟩,⟨true,1985⟩⟩,
        ⟨⟨false,178⟩,⟨false,276⟩⟩, ⟨⟨true,84⟩,⟨false,14⟩⟩], [
        ⟨⟨false,2872819694580⟩,⟨false,2873723609050⟩⟩,
        ⟨⟨true,212667644649⟩,⟨true,212426669857⟩⟩,
        ⟨⟨false,18504005933⟩,⟨false,18541857788⟩⟩, ⟨⟨true,1738504854⟩,⟨true,1733163873⟩⟩,
        ⟨⟨false,169346143⟩,⟨false,170075080⟩⟩, ⟨⟨true,17115425⟩,⟨true,17017874⟩⟩,
        ⟨⟨false,1744896⟩,⟨false,1757818⟩⟩, ⟨⟨true,183367⟩,⟨true,181617⟩⟩,
        ⟨⟨false,19102⟩,⟨false,19400⟩⟩, ⟨⟨true,2116⟩,⟨true,1996⟩⟩,
        ⟨⟨false,179⟩,⟨false,278⟩⟩, ⟨⟨true,84⟩,⟨false,14⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,3224619575130⟩,⟨false,3225641889513⟩⟩, [
        ⟨⟨false,3215231722214⟩,⟨false,3216248741597⟩⟩,
        ⟨⟨true,203360107571⟩,⟨true,203098199517⟩⟩,
        ⟨⟨false,18719273428⟩,⟨false,18757886109⟩⟩, ⟨⟨true,1717561344⟩,⟨true,1712190250⟩⟩,
        ⟨⟨false,169033585⟩,⟨false,169762334⟩⟩, ⟨⟨true,16997703⟩,⟨true,16900455⟩⟩,
        ⟨⟨false,1736622⟩,⟨false,1749514⟩⟩, ⟨⟨true,182298⟩,⟨true,180506⟩⟩,
        ⟨⟨false,18976⟩,⟨false,19323⟩⟩, ⟨⟨true,2118⟩,⟨true,1953⟩⟩,
        ⟨⟨false,162⟩,⟨false,308⟩⟩, ⟨⟨true,100⟩,⟨false,46⟩⟩], [
        ⟨⟨false,3224619575130⟩,⟨false,3225641889513⟩⟩,
        ⟨⟨true,204220369892⟩,⟨true,203957057559⟩⟩,
        ⟨⟨false,18804070938⟩,⟨false,18842923074⟩⟩, ⟨⟨true,1726076503⟩,⟨true,1720669610⟩⟩,
        ⟨⟨false,169905001⟩,⟨false,170638778⟩⟩, ⟨⟨true,17089000⟩,⟨true,16991074⟩⟩,
        ⟨⟨false,1746173⟩,⟨false,1759158⟩⟩, ⟨⟨true,183321⟩,⟨true,181523⟩⟩,
        ⟨⟨false,19087⟩,⟨false,19433⟩⟩, ⟨⟨true,2132⟩,⟨true,1964⟩⟩,
        ⟨⟨false,163⟩,⟨false,310⟩⟩, ⟨⟨true,100⟩,⟨false,46⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,3348591192358⟩,⟨false,3349680218329⟩⟩, [
        ⟨⟨false,3338759283055⟩,⟨false,3339843401903⟩⟩,
        ⟨⟨true,193107369033⟩,⟨true,192838036417⟩⟩,
        ⟨⟨false,19604587213⟩,⟨false,19644322939⟩⟩, ⟨⟨true,1638134950⟩,⟨true,1632638726⟩⟩,
        ⟨⟨false,176412847⟩,⟨false,177156896⟩⟩, ⟨⟨true,16290666⟩,⟨true,16191237⟩⟩,
        ⟨⟨false,1806181⟩,⟨false,1819401⟩⟩, ⟨⟨true,175314⟩,⟨true,173447⟩⟩,
        ⟨⟨false,19670⟩,⟨false,20069⟩⟩, ⟨⟨true,2066⟩,⟨true,1853⟩⟩,
        ⟨⟨false,149⟩,⟨false,344⟩⟩, ⟨⟨true,116⟩,⟨false,78⟩⟩], [
        ⟨⟨false,3348591192358⟩,⟨false,3349680218329⟩⟩,
        ⟨⟨true,193927795690⟩,⟨true,193657063851⟩⟩,
        ⟨⟨false,19693087166⟩,⟨false,19733061834⟩⟩, ⟨⟨true,1646295152⟩,⟨true,1640763161⟩⟩,
        ⟨⟨false,177319194⟩,⟨false,178068313⟩⟩, ⟨⟨true,16378447⟩,⟨true,16278332⟩⟩,
        ⟨⟨false,1816090⟩,⟨false,1829407⟩⟩, ⟨⟨true,176298⟩,⟨true,174426⟩⟩,
        ⟨⟨false,19787⟩,⟨false,20183⟩⟩, ⟨⟨true,2080⟩,⟨true,1864⟩⟩,
        ⟨⟨false,151⟩,⟨false,346⟩⟩, ⟨⟨true,116⟩,⟨false,78⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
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
        (hz : (⟨⟨false,489626271744⟩,⟨false,498216206336⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 1 bands d0 d1 θ :=
    enclose (p := 1) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,489626271744⟩,⟨false,498216206336⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z55B1
