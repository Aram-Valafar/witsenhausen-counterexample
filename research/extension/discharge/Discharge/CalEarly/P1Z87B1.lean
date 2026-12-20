import Discharge.CalEarly.P1Z87D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z87B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P1Z87D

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

private def midA : Iv := ⟨⟨false,7478760595292⟩,⟨false,7479576165580⟩⟩
private def halfA : Iv := ⟨⟨false,3668616994091⟩,⟨false,3668627007390⟩⟩
private def midB : Iv := ⟨⟨false,14950018759563⟩,⟨false,14950863944897⟩⟩
private def halfB : Iv := ⟨⟨false,3802641170176⟩,⟨false,3802660771933⟩⟩
private def midDiff : Iv := ⟨⟨true,7471287779320⟩,⟨true,7471258164269⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3711387055496⟩,⟨true,3711369961173⟩⟩,
    ⟨⟨false,128648930219⟩,⟨false,128648953868⟩⟩, ⟨⟨false,448541527⟩,⟨false,448587611⟩⟩,
    ⟨⟨true,20106000⟩,⟨true,20105483⟩⟩, ⟨⟨true,496000⟩,⟨true,495951⟩⟩,
    ⟨⟨false,23515⟩,⟨false,23521⟩⟩, ⟨⟨false,540⟩,⟨false,544⟩⟩, ⟨⟨true,15⟩,⟨true,13⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3711370522637⟩,⟨false,3711386497485⟩⟩,
    ⟨⟨false,129457973250⟩,⟨false,129458150778⟩⟩, ⟨⟨false,830863796⟩,⟨false,830903687⟩⟩,
    ⟨⟨true,15591632⟩,⟨true,15591206⟩⟩, ⟨⟨true,781437⟩,⟨true,781405⟩⟩,
    ⟨⟨false,14780⟩,⟨false,14785⟩⟩, ⟨⟨false,826⟩,⟨false,830⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,957061213239⟩,⟨false,957145276763⟩⟩, [
        ⟨⟨false,953140304779⟩,⟨false,953227161980⟩⟩,
        ⟨⟨true,84893511630⟩,⟨true,84862573710⟩⟩, ⟨⟨false,7817331136⟩,⟨false,7824450948⟩⟩,
        ⟨⟨true,743406066⟩,⟨true,742162305⟩⟩, ⟨⟨false,72311521⟩,⟨false,72502649⟩⟩,
        ⟨⟨true,7228745⟩,⟨true,7201305⟩⟩, ⟨⟨false,730311⟩,⟨false,734122⟩⟩,
        ⟨⟨true,75715⟩,⟨true,75174⟩⟩, ⟨⟨false,7824⟩,⟨false,7923⟩⟩, ⟨⟨true,857⟩,⟨true,806⟩⟩,
        ⟨⟨false,65⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,10⟩⟩], [
        ⟨⟨false,957061213239⟩,⟨false,957145276763⟩⟩,
        ⟨⟨true,85265980139⟩,⟨true,85234696256⟩⟩, ⟨⟨false,7853592999⟩,⟨false,7860779546⟩⟩,
        ⟨⟨true,747028322⟩,⟨true,745773968⟩⟩, ⟨⟨false,72677845⟩,⟨false,72870511⟩⟩,
        ⟨⟨true,7266682⟩,⟨true,7239023⟩⟩, ⟨⟨false,734244⟩,⟨false,738083⟩⟩,
        ⟨⟨true,76133⟩,⟨true,75587⟩⟩, ⟨⟨false,7868⟩,⟨false,7968⟩⟩, ⟨⟨true,860⟩,⟨true,810⟩⟩,
        ⟨⟨false,65⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,10⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1638658368304⟩,⟨false,1638771704181⟩⟩, [
        ⟨⟨false,1634304230194⟩,⟨false,1634419654411⟩⟩,
        ⟨⟨true,106373614410⟩,⟨true,106320763031⟩⟩, ⟨⟨false,8682584648⟩,⟨false,8692603705⟩⟩,
        ⟨⟨true,782375590⟩,⟨true,780896363⟩⟩, ⟨⟨false,74148093⟩,⟨false,74356944⟩⟩,
        ⟨⟨true,7320357⟩,⟨true,7291605⟩⟩, ⟨⟨false,734848⟩,⟨false,738786⟩⟩,
        ⟨⟨true,75979⟩,⟨true,75389⟩⟩, ⟨⟨false,7817⟩,⟨false,7964⟩⟩, ⟨⟨true,889⟩,⟨true,790⟩⟩,
        ⟨⟨false,49⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,26⟩⟩], [
        ⟨⟨false,1638658368304⟩,⟨false,1638771704181⟩⟩,
        ⟨⟨true,106765560231⟩,⟨true,106712282797⟩⟩, ⟨⟨false,8719766418⟩,⟨false,8729858980⟩⟩,
        ⟨⟨true,786043609⟩,⟨true,784553274⟩⟩, ⟨⟨false,74516695⟩,⟨false,74727130⟩⟩,
        ⟨⟨true,7358413⟩,⟨true,7329439⟩⟩, ⟨⟨false,738787⟩,⟨false,742754⟩⟩,
        ⟨⟨true,76398⟩,⟨true,75802⟩⟩, ⟨⟨false,7861⟩,⟨false,8009⟩⟩, ⟨⟨true,892⟩,⟨true,794⟩⟩,
        ⟨⟨false,49⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,26⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2073360708133⟩,⟨false,2073505491781⟩⟩, [
        ⟨⟨false,2068793441249⟩,⟨false,2068940245117⟩⟩,
        ⟨⟨true,94891546751⟩,⟨true,94823537887⟩⟩, ⟨⟨false,9108216535⟩,⟨false,9119209190⟩⟩,
        ⟨⟨true,764313589⟩,⟨true,762751181⟩⟩, ⟨⟨false,74972609⟩,⟨false,75187891⟩⟩,
        ⟨⟨true,7280987⟩,⟨true,7251731⟩⟩, ⟨⟨false,736771⟩,⟨false,740777⟩⟩,
        ⟨⟨true,75901⟩,⟨true,75263⟩⟩, ⟨⟨false,7804⟩,⟨false,7999⟩⟩, ⟨⟨true,905⟩,⟨true,758⟩⟩,
        ⟨⟨false,33⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,58⟩⟩], [
        ⟨⟨false,2073360708133⟩,⟨false,2073505491781⟩⟩,
        ⟨⟨true,95274419761⟩,⟨true,95206016970⟩⟩, ⟨⟨false,9145811470⟩,⟨false,9156879519⟩⟩,
        ⟨⟨true,767961861⟩,⟨true,766388195⟩⟩, ⟨⟨false,75342185⟩,⟨false,75559060⟩⟩,
        ⟨⟨true,7318994⟩,⟨true,7289516⟩⟩, ⟨⟨false,740712⟩,⟨false,744750⟩⟩,
        ⟨⟨true,76320⟩,⟨true,75676⟩⟩, ⟨⟨false,7848⟩,⟨false,8044⟩⟩, ⟨⟨true,908⟩,⟨true,762⟩⟩,
        ⟨⟨false,33⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,58⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2321635490211⟩,⟨false,2321821149875⟩⟩, [
        ⟨⟨false,2316141953557⟩,⟨false,2316330051712⟩⟩,
        ⟨⟨true,73923730989⟩,⟨true,73845993630⟩⟩, ⟨⟨false,10955775548⟩,⟨false,10967917484⟩⟩,
        ⟨⟨true,595567642⟩,⟨true,593859781⟩⟩, ⟨⟨false,90884901⟩,⟨false,91125542⟩⟩,
        ⟨⟨true,5738226⟩,⟨true,5704993⟩⟩, ⟨⟨false,889900⟩,⟨false,894511⟩⟩,
        ⟨⟨true,60411⟩,⟨true,59662⟩⟩, ⟨⟨false,9380⟩,⟨false,9627⟩⟩, ⟨⟨true,763⟩,⟨true,567⟩⟩,
        ⟨⟨false,29⟩,⟨false,223⟩⟩, ⟨⟨true,102⟩,⟨false,90⟩⟩], [
        ⟨⟨false,2321635490211⟩,⟨false,2321821149875⟩⟩,
        ⟨⟨true,74221988663⟩,⟨true,74143882548⟩⟩, ⟨⟨false,11001354835⟩,⟨false,11013566857⟩⟩,
        ⟨⟨true,598441901⟩,⟨true,596722167⟩⟩, ⟨⟨false,91331299⟩,⟨false,91573721⟩⟩,
        ⟨⟨true,5768457⟩,⟨true,5734970⟩⟩, ⟨⟨false,894642⟩,⟨false,899290⟩⟩,
        ⟨⟨true,60748⟩,⟨true,59992⟩⟩, ⟨⟨false,9433⟩,⟨false,9679⟩⟩, ⟨⟨true,766⟩,⟨true,571⟩⟩,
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
    ⟨true, ⟨⟨false,2007124136085⟩,⟨false,2007612460555⟩⟩, [
        ⟨⟨false,1998426330497⟩,⟨false,1998908390821⟩⟩,
        ⟨⟨true,183445022650⟩,⟨true,183313250909⟩⟩,
        ⟨⟨false,17347371642⟩,⟨false,17372204464⟩⟩, ⟨⟨true,1690535637⟩,⟨true,1686561497⟩⟩,
        ⟨⟨false,167764738⟩,⟨false,168349081⟩⟩, ⟨⟨true,17090936⟩,⟨true,17009073⟩⟩,
        ⟨⟨false,1751908⟩,⟨false,1763062⟩⟩, ⟨⟨true,184316⟩,⟨true,182797⟩⟩,
        ⟨⟨false,19265⟩,⟨false,19495⟩⟩, ⟨⟨true,2098⟩,⟨true,2033⟩⟩,
        ⟨⟨false,198⟩,⟨false,247⟩⟩, ⟨⟨true,52⟩,⟨true,2⟩⟩], [
        ⟨⟨false,2007124136085⟩,⟨false,2007612460555⟩⟩,
        ⟨⟨true,184292105523⟩,⟨true,184158986693⟩⟩,
        ⟨⟨false,17431508654⟩,⟨false,17456564531⟩⟩, ⟨⟨true,1699100242⟩,⟨true,1695092866⟩⟩,
        ⟨⟨false,168643565⟩,⟨false,169232590⟩⟩, ⟨⟨true,17183289⟩,⟨true,17100789⟩⟩,
        ⟨⟨false,1761579⟩,⟨false,1772823⟩⟩, ⟨⟨true,185357⟩,⟨true,183827⟩⟩,
        ⟨⟨false,19378⟩,⟨false,19607⟩⟩, ⟨⟨true,2111⟩,⟨true,2044⟩⟩,
        ⟨⟨false,199⟩,⟨false,248⟩⟩, ⟨⟨true,52⟩,⟨true,3⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,2897433333111⟩,⟨false,2898144854198⟩⟩, [
        ⟨⟨false,2888092519047⟩,⟨false,2888796218905⟩⟩,
        ⟨⟨true,213958265843⟩,⟨true,213775322172⟩⟩,
        ⟨⟨false,18631514126⟩,⟨false,18661764114⟩⟩, ⟨⟨true,1750211142⟩,⟨true,1745805106⟩⟩,
        ⟨⟨false,170639339⟩,⟨false,171255988⟩⟩, ⟨⟨true,17237359⟩,⟨true,17153135⟩⟩,
        ⟨⟨false,1759278⟩,⟨false,1770632⟩⟩, ⟨⟨true,184736⟩,⟨true,183164⟩⟩,
        ⟨⟨false,19266⟩,⟨false,19544⟩⟩, ⟨⟨true,2130⟩,⟨true,2017⟩⟩,
        ⟨⟨false,182⟩,⟨false,279⟩⟩, ⟨⟨true,84⟩,⟨false,14⟩⟩], [
        ⟨⟨false,2897433333111⟩,⟨false,2898144854198⟩⟩,
        ⟨⟨true,214835173230⟩,⟨true,214650729317⟩⟩,
        ⟨⟨false,18717091208⟩,⟨false,18747576732⟩⟩, ⟨⟨true,1758848885⟩,⟨true,1754408674⟩⟩,
        ⟨⟨false,171521870⟩,⟨false,172143269⟩⟩, ⟨⟨true,17329909⟩,⟨true,17245042⟩⟩,
        ⟨⟨false,1768960⟩,⟨false,1780404⟩⟩, ⟨⟨true,185777⟩,⟨true,184194⟩⟩,
        ⟨⟨false,19379⟩,⟨false,19656⟩⟩, ⟨⟨true,2143⟩,⟨true,2028⟩⟩,
        ⟨⟨false,183⟩,⟨false,280⟩⟩, ⟨⟨true,84⟩,⟨false,13⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,3248219558156⟩,⟨false,3249042175966⟩⟩, [
        ⟨⟨false,3238729284665⟩,⟨false,3239544134126⟩⟩,
        ⟨⟨true,205552763644⟩,⟨true,205352801155⟩⟩,
        ⟨⟨false,18929868734⟩,⟨false,18960862732⟩⟩, ⟨⟨true,1737858769⟩,⟨true,1733400789⟩⟩,
        ⟨⟨false,171194648⟩,⟨false,171815360⟩⟩, ⟨⟨true,17211105⟩,⟨true,17126551⟩⟩,
        ⟨⟨false,1760544⟩,⟨false,1771960⟩⟩, ⟨⟨true,184690⟩,⟨true,183070⟩⟩,
        ⟨⟨false,19251⟩,⟨false,19577⟩⟩, ⟨⟨true,2146⟩,⟨true,1985⟩⟩,
        ⟨⟨false,166⟩,⟨false,311⟩⟩, ⟨⟨true,100⟩,⟨false,46⟩⟩], [
        ⟨⟨false,3248219558156⟩,⟨false,3249042175966⟩⟩,
        ⟨⟨true,206423469174⟩,⟨true,206222025210⟩⟩,
        ⟨⟨false,19015724993⟩,⟨false,19046953834⟩⟩, ⟨⟨true,1746483338⟩,⟨true,1741991099⟩⟩,
        ⟨⟨false,172077822⟩,⟨false,172703289⟩⟩, ⟨⟨true,17303623⟩,⟨true,17218424⟩⟩,
        ⟨⟨false,1770229⟩,⟨false,1781734⟩⟩, ⟨⟨true,185731⟩,⟨true,184100⟩⟩,
        ⟨⟨false,19364⟩,⟨false,19689⟩⟩, ⟨⟨true,2159⟩,⟨true,1996⟩⟩,
        ⟨⟨false,167⟩,⟨false,312⟩⟩, ⟨⟨true,100⟩,⟨false,45⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,3370983180735⟩,⟨false,3371862342288⟩⟩, [
        ⟨⟨false,3361053523168⟩,⟨false,3361925193882⟩⟩,
        ⟨⟨true,195402234410⟩,⟨true,195197576467⟩⟩,
        ⟨⟨false,19806159376⟩,⟨false,19837894449⟩⟩, ⟨⟨true,1659257554⟩,⟨true,1654720821⟩⟩,
        ⟨⟨false,178496083⟩,⟨false,179126679⟩⟩, ⟨⟨true,16511602⟩,⟨true,16425501⟩⟩,
        ⟨⟨false,1829357⟩,⟨false,1841028⟩⟩, ⟨⟨true,177782⟩,⟨true,176095⟩⟩,
        ⟨⟨false,19941⟩,⟨false,20315⟩⟩, ⟨⟨true,2096⟩,⟨true,1886⟩⟩,
        ⟨⟨false,153⟩,⟨false,346⟩⟩, ⟨⟨true,116⟩,⟨false,78⟩⟩], [
        ⟨⟨false,3370983180735⟩,⟨false,3371862342288⟩⟩,
        ⟨⟨true,196233530210⟩,⟨true,196027394303⟩⟩,
        ⟨⟨false,19895677874⟩,⟨false,19927646948⟩⟩, ⟨⟨true,1667531053⟩,⟨true,1662960184⟩⟩,
        ⟨⟨false,179413802⟩,⟨false,180049185⟩⟩, ⟨⟨true,16600645⟩,⟨true,16513887⟩⟩,
        ⟨⟨false,1839398⟩,⟨false,1851163⟩⟩, ⟨⟨true,178784⟩,⟨true,177087⟩⟩,
        ⟨⟨false,20056⟩,⟨false,20430⟩⟩, ⟨⟨true,2107⟩,⟨true,1896⟩⟩,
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
        (hz : (⟨⟨false,1000727379968⟩,⟨false,1005022347264⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 1 bands d0 d1 θ :=
    enclose (p := 1) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,1000727379968⟩,⟨false,1005022347264⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z87B1
