import Discharge.CalEarly.P1Z86D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z86B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P1Z86D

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

private def midA : Iv := ⟨⟨false,7477129461497⟩,⟨false,7477945027454⟩⟩
private def halfA : Iv := ⟨⟨false,3668596971049⟩,⟨false,3668606982165⟩⟩
private def midB : Iv := ⟨⟨false,14948328404293⟩,⟨false,14949173581076⟩⟩
private def halfB : Iv := ⟨⟨false,3802601971742⟩,⟨false,3802621571461⟩⟩
private def midDiff : Iv := ⟨⟨true,7471228553624⟩,⟨true,7471198942794⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3711355108882⟩,⟨true,3711338026286⟩⟩,
    ⟨⟨false,128648882984⟩,⟨false,128648906614⟩⟩, ⟨⟨false,448450093⟩,⟨false,448496176⟩⟩,
    ⟨⟨true,20107018⟩,⟨true,20106503⟩⟩, ⟨⟨true,495915⟩,⟨true,495867⟩⟩,
    ⟨⟨false,23518⟩,⟨false,23524⟩⟩, ⟨⟨false,540⟩,⟨false,543⟩⟩, ⟨⟨true,15⟩,⟨true,13⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3711338582951⟩,⟨false,3711354555673⟩⟩,
    ⟨⟨false,129457618292⟩,⟨false,129457795773⟩⟩, ⟨⟨false,830784423⟩,⟨false,830824312⟩⟩,
    ⟨⟨true,15592437⟩,⟨true,15592011⟩⟩, ⟨⟨true,781385⟩,⟨true,781354⟩⟩,
    ⟨⟨false,14781⟩,⟨false,14787⟩⟩, ⟨⟨false,826⟩,⟨false,830⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,956914639170⟩,⟨false,956998702641⟩⟩, [
        ⟨⟨false,952994371557⟩,⟨false,953081229225⟩⟩,
        ⟨⟨true,84880038282⟩,⟨true,84849120602⟩⟩, ⟨⟨false,7816053902⟩,⟨false,7823169971⟩⟩,
        ⟨⟨true,743281137⟩,⟨true,742037934⟩⟩, ⟨⟨false,72299150⟩,⟨false,72490197⟩⟩,
        ⟨⟨true,7227486⟩,⟨true,7200054⟩⟩, ⟨⟨false,730184⟩,⟨false,733992⟩⟩,
        ⟨⟨true,75702⟩,⟨true,75159⟩⟩, ⟨⟨false,7822⟩,⟨false,7921⟩⟩, ⟨⟨true,857⟩,⟨true,806⟩⟩,
        ⟨⟨false,65⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,10⟩⟩], [
        ⟨⟨false,956914639170⟩,⟨false,956998702641⟩⟩,
        ⟨⟨true,85252444275⟩,⟨true,85221180700⟩⟩, ⟨⟨false,7852309544⟩,⟨false,7859492345⟩⟩,
        ⟨⟨true,746902762⟩,⟨true,745648967⟩⟩, ⟨⟨false,72665408⟩,⟨false,72858000⟩⟩,
        ⟨⟨true,7265411⟩,⟨true,7237764⟩⟩, ⟨⟨false,734115⟩,⟨false,737952⟩⟩,
        ⟨⟨true,76119⟩,⟨true,75575⟩⟩, ⟨⟨false,7866⟩,⟨false,7966⟩⟩, ⟨⟨true,860⟩,⟨true,809⟩⟩,
        ⟨⟨false,65⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,10⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1638475101751⟩,⟨false,1638588417612⟩⟩, [
        ⟨⟨false,1634121639507⟩,⟨false,1634237044109⟩⟩,
        ⟨⟨true,106358596551⟩,⟨true,106305777114⟩⟩, ⟨⟨false,8681237957⟩,⟨false,8691252427⟩⟩,
        ⟨⟨true,782247274⟩,⟨true,780768661⟩⟩, ⟨⟨false,74135555⟩,⟨false,74344327⟩⟩,
        ⟨⟨true,7319090⟩,⟨true,7290346⟩⟩, ⟨⟨false,734721⟩,⟨false,738656⟩⟩,
        ⟨⟨true,75966⟩,⟨true,75374⟩⟩, ⟨⟨false,7815⟩,⟨false,7962⟩⟩, ⟨⟨true,889⟩,⟨true,790⟩⟩,
        ⟨⟨false,49⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,26⟩⟩], [
        ⟨⟨false,1638475101751⟩,⟨false,1638588417612⟩⟩,
        ⟨⟨true,106750478176⟩,⟨true,106697232753⟩⟩, ⟨⟨false,8718413421⟩,⟨false,8728501393⟩⟩,
        ⟨⟨true,785914658⟩,⟨true,784424939⟩⟩, ⟨⟨false,74504093⟩,⟨false,74714448⟩⟩,
        ⟨⟨true,7357134⟩,⟨true,7328171⟩⟩, ⟨⟨false,738658⟩,⟨false,742623⟩⟩,
        ⟨⟨true,76384⟩,⟨true,75790⟩⟩, ⟨⟨false,7859⟩,⟨false,8007⟩⟩, ⟨⟨true,892⟩,⟨true,793⟩⟩,
        ⟨⟨false,49⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,26⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2073197731043⟩,⟨false,2073342481414⟩⟩, [
        ⟨⟨false,2068631123618⟩,⟨false,2068777894458⟩⟩,
        ⟨⟨true,94875750502⟩,⟨true,94807778888⟩⟩, ⟨⟨false,9106902861⟩,⟨false,9117890788⟩⟩,
        ⟨⟨true,764183761⟩,⟨true,762621971⟩⟩, ⟨⟨false,74960141⟩,⟨false,75175345⟩⟩,
        ⟨⟨true,7279716⟩,⟨true,7250469⟩⟩, ⟨⟨false,736644⟩,⟨false,740647⟩⟩,
        ⟨⟨true,75888⟩,⟨true,75248⟩⟩, ⟨⟨false,7802⟩,⟨false,7997⟩⟩, ⟨⟨true,905⟩,⟨true,758⟩⟩,
        ⟨⟨false,33⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,58⟩⟩], [
        ⟨⟨false,2073197731043⟩,⟨false,2073342481414⟩⟩,
        ⟨⟨true,95258558554⟩,⟨true,95190193089⟩⟩, ⟨⟨false,9144491525⟩,⟨false,9155554847⟩⟩,
        ⟨⟨true,767831395⟩,⟨true,766258351⟩⟩, ⟨⟨false,75329656⟩,⟨false,75546450⟩⟩,
        ⟨⟨true,7317710⟩,⟨true,7288243⟩⟩, ⟨⟨false,740583⟩,⟨false,744619⟩⟩,
        ⟨⟨true,76306⟩,⟨true,75664⟩⟩, ⟨⟨false,7846⟩,⟨false,8042⟩⟩, ⟨⟨true,908⟩,⟨true,761⟩⟩,
        ⟨⟨false,33⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,58⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2321509355060⟩,⟨false,2321694976795⟩⟩, [
        ⟨⟨false,2316016330913⟩,⟨false,2316204391188⟩⟩,
        ⟨⟨true,73904709901⟩,⟨true,73827011235⟩⟩, ⟨⟨false,10954755498⟩,⟨false,10966892334⟩⟩,
        ⟨⟨true,595410233⟩,⟨true,593703025⟩⟩, ⟨⟨false,90875092⟩,⟨false,91115660⟩⟩,
        ⟨⟨true,5736692⟩,⟨true,5703469⟩⟩, ⟨⟨false,889799⟩,⟨false,894408⟩⟩,
        ⟨⟨true,60396⟩,⟨true,59645⟩⟩, ⟨⟨false,9378⟩,⟨false,9625⟩⟩, ⟨⟨true,763⟩,⟨true,567⟩⟩,
        ⟨⟨false,29⟩,⟨false,223⟩⟩, ⟨⟨true,102⟩,⟨false,90⟩⟩], [
        ⟨⟨false,2321509355060⟩,⟨false,2321694976795⟩⟩,
        ⟨⟨true,74202888801⟩,⟨true,74124821458⟩⟩, ⟨⟨false,11000329852⟩,⟨false,11012536769⟩⟩,
        ⟨⟨true,598283725⟩,⟨true,596564643⟩⟩, ⟨⟨false,91321447⟩,⟨false,91563783⟩⟩,
        ⟨⟨true,5766909⟩,⟨true,5733434⟩⟩, ⟨⟨false,894538⟩,⟨false,899187⟩⟩,
        ⟨⟨true,60731⟩,⟨true,59978⟩⟩, ⟨⟨false,9431⟩,⟨false,9678⟩⟩, ⟨⟨true,766⟩,⟨true,570⟩⟩,
        ⟨⟨false,29⟩,⟨false,223⟩⟩, ⟨⟨true,102⟩,⟨false,90⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
    ⟨true, ⟨⟨false,2006766609517⟩,⟨false,2007254726463⟩⟩, [
        ⟨⟨false,1998070489342⟩,⟨false,1998552344113⟩⟩,
        ⟨⟨true,183410836553⟩,⟨true,183279112509⟩⟩,
        ⟨⟨false,17344011619⟩,⟨false,17368836366⟩⟩, ⟨⟨true,1690196421⟩,⟨true,1686223495⟩⟩,
        ⟨⟨false,167730106⟩,⟨false,168314278⟩⟩, ⟨⟨true,17087307⟩,⟨true,17005469⟩⟩,
        ⟨⟨false,1751529⟩,⟨false,1762678⟩⟩, ⟨⟨true,184275⟩,⟨true,182758⟩⟩,
        ⟨⟨false,19263⟩,⟨false,19491⟩⟩, ⟨⟨true,2098⟩,⟨true,2033⟩⟩,
        ⟨⟨false,198⟩,⟨false,247⟩⟩, ⟨⟨true,52⟩,⟨true,2⟩⟩], [
        ⟨⟨false,2006766609517⟩,⟨false,2007254726463⟩⟩,
        ⟨⟨true,184257749474⟩,⟨true,184124678727⟩⟩,
        ⟨⟨false,17428131255⟩,⟨false,17453178993⟩⟩, ⟨⟨true,1698759206⟩,⟨true,1694753062⟩⟩,
        ⟨⟨false,168608746⟩,⟨false,169197597⟩⟩, ⟨⟨true,17179643⟩,⟨true,17097163⟩⟩,
        ⟨⟨false,1761200⟩,⟨false,1772436⟩⟩, ⟨⟨true,185311⟩,⟨true,183788⟩⟩,
        ⟨⟨false,19373⟩,⟨false,19602⟩⟩, ⟨⟨true,2111⟩,⟨true,2044⟩⟩,
        ⟨⟨false,199⟩,⟨false,248⟩⟩, ⟨⟨true,52⟩,⟨true,3⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,2897017205131⟩,⟨false,2897728442994⟩⟩, [
        ⟨⟨false,2887678138879⟩,⟨false,2888381557693⟩⟩,
        ⟨⟨true,213921459811⟩,⟨true,213738575363⟩⟩,
        ⟨⟨false,18628029668⟩,⟨false,18658270632⟩⟩, ⟨⟨true,1749865634⟩,⟨true,1745460884⟩⟩,
        ⟨⟨false,170604387⟩,⟨false,171220861⟩⟩, ⟨⟨true,17233712⟩,⟨true,17149514⟩⟩,
        ⟨⟨false,1758898⟩,⟨false,1770247⟩⟩, ⟨⟨true,184695⟩,⟨true,183125⟩⟩,
        ⟨⟨false,19264⟩,⟨false,19540⟩⟩, ⟨⟨true,2130⟩,⟨true,2017⟩⟩,
        ⟨⟨false,182⟩,⟨false,279⟩⟩, ⟨⟨true,84⟩,⟨false,14⟩⟩], [
        ⟨⟨false,2897017205131⟩,⟨false,2897728442994⟩⟩,
        ⟨⟨true,214798194107⟩,⟨true,214613809824⟩⟩,
        ⟨⟨false,18713589213⟩,⟨false,18744065648⟩⟩, ⟨⟨true,1758501551⟩,⟨true,1754062644⟩⟩,
        ⟨⟨false,171486729⟩,⟨false,172107950⟩⟩, ⟨⟨true,17326246⟩,⟨true,17241399⟩⟩,
        ⟨⟨false,1768580⟩,⟨false,1780017⟩⟩, ⟨⟨true,185731⟩,⟨true,184155⟩⟩,
        ⟨⟨false,19374⟩,⟨false,19651⟩⟩, ⟨⟨true,2143⟩,⟨true,2028⟩⟩,
        ⟨⟨false,183⟩,⟨false,280⟩⟩, ⟨⟨true,84⟩,⟨false,13⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,3247820594031⟩,⟨false,3248642906641⟩⟩, [
        ⟨⟨false,3238332056268⟩,⟨false,3239146602664⟩⟩,
        ⟨⟨true,205515356004⟩,⟨true,205315453783⟩⟩,
        ⟨⟨false,18926408478⟩,⟨false,18957393435⟩⟩, ⟨⟨true,1737512203⟩,⟨true,1733055500⟩⟩,
        ⟨⟨false,171159746⟩,⟨false,171780281⟩⟩, ⟨⟨true,17207457⟩,⟨true,17122926⟩⟩,
        ⟨⟨false,1760164⟩,⟨false,1771575⟩⟩, ⟨⟨true,184649⟩,⟨true,183031⟩⟩,
        ⟨⟨false,19249⟩,⟨false,19573⟩⟩, ⟨⟨true,2146⟩,⟨true,1985⟩⟩,
        ⟨⟨false,166⟩,⟨false,311⟩⟩, ⟨⟨true,100⟩,⟨false,46⟩⟩], [
        ⟨⟨false,3247820594031⟩,⟨false,3248642906641⟩⟩,
        ⟨⟨true,206385887913⟩,⟨true,206184504618⟩⟩,
        ⟨⟨false,19012247226⟩,⟨false,19043466959⟩⟩, ⟨⟨true,1746134940⟩,⟨true,1741644004⟩⟩,
        ⟨⟨false,172042733⟩,⟨false,172668021⟩⟩, ⟨⟨true,17299957⟩,⟨true,17214777⟩⟩,
        ⟨⟨false,1769849⟩,⟨false,1781347⟩⟩, ⟨⟨true,185685⟩,⟨true,184061⟩⟩,
        ⟨⟨false,19359⟩,⟨false,19684⟩⟩, ⟨⟨true,2159⟩,⟨true,1996⟩⟩,
        ⟨⟨false,167⟩,⟨false,312⟩⟩, ⟨⟨true,100⟩,⟨false,45⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,3370604611199⟩,⟨false,3371483465636⟩⟩, [
        ⟨⟨false,3360676613005⟩,⟨false,3361547978759⟩⟩,
        ⟨⟨true,195363101074⟩,⟨true,195158502816⟩⟩,
        ⟨⟨false,19802851461⟩,⟨false,19834577537⟩⟩, ⟨⟨true,1658897054⟩,⟨true,1654361600⟩⟩,
        ⟨⟨false,178462494⟩,⟨false,179092916⟩⟩, ⟨⟨true,16507826⟩,⟨true,16421747⟩⟩,
        ⟨⟨false,1828990⟩,⟨false,1840657⟩⟩, ⟨⟨true,177740⟩,⟨true,176053⟩⟩,
        ⟨⟨false,19939⟩,⟨false,20311⟩⟩, ⟨⟨true,2096⟩,⟨true,1886⟩⟩,
        ⟨⟨false,153⟩,⟨false,346⟩⟩, ⟨⟨true,116⟩,⟨false,78⟩⟩], [
        ⟨⟨false,3370604611199⟩,⟨false,3371483465636⟩⟩,
        ⟨⟨true,196194216266⟩,⟨true,195988140456⟩⟩,
        ⟨⟨false,19892353106⟩,⟨false,19924313120⟩⟩, ⟨⟨true,1667168658⟩,⟨true,1662599094⟩⟩,
        ⟨⟨false,179380033⟩,⟨false,180015237⟩⟩, ⟨⟨true,16596852⟩,⟨true,16510112⟩⟩,
        ⟨⟨false,1839032⟩,⟨false,1850787⟩⟩, ⟨⟨true,178738⟩,⟨true,177047⟩⟩,
        ⟨⟨false,20051⟩,⟨false,20425⟩⟩, ⟨⟨true,2107⟩,⟨true,1896⟩⟩,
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
        (hz : (⟨⟨false,992137445376⟩,⟨false,996432412672⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 1 bands d0 d1 θ :=
    enclose (p := 1) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,992137445376⟩,⟨false,996432412672⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z86B1
