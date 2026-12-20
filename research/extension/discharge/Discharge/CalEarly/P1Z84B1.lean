import Discharge.CalEarly.P1Z84D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z84B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P1Z84D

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

private def midA : Iv := ⟨⟨false,7473867219865⟩,⟨false,7474682777163⟩⟩
private def halfA : Iv := ⟨⟨false,3668556938048⟩,⟨false,3668566944797⟩⟩
private def midB : Iv := ⟨⟨false,14944947744895⟩,⟨false,14945792904575⟩⟩
private def halfB : Iv := ⟨⟨false,3802523586977⟩,⟨false,3802543182618⟩⟩
private def midDiff : Iv := ⟨⟨true,7471110127414⟩,⟨true,7471080525028⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3711291228184⟩,⟨true,3711274169045⟩⟩,
    ⟨⟨false,128648788626⟩,⟨false,128648812219⟩⟩, ⟨⟨false,448267215⟩,⟨false,448313294⟩⟩,
    ⟨⟨true,20109057⟩,⟨true,20108541⟩⟩, ⟨⟨true,495748⟩,⟨true,495699⟩⟩,
    ⟨⟨false,23522⟩,⟨false,23528⟩⟩, ⟨⟨false,539⟩,⟨false,543⟩⟩, ⟨⟨true,15⟩,⟨true,13⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3711274716106⟩,⟨false,3711290684579⟩⟩,
    ⟨⟨false,129456908657⟩,⟨false,129457086043⟩⟩, ⟨⟨false,830625671⟩,⟨false,830665559⟩⟩,
    ⟨⟨true,15594047⟩,⟨true,15593621⟩⟩, ⟨⟨true,781282⟩,⟨true,781252⟩⟩,
    ⟨⟨false,14784⟩,⟨false,14789⟩⟩, ⟨⟨false,825⟩,⟨false,829⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,956621569031⟩,⟨false,956705632516⟩⟩, [
        ⟨⟨false,952702582757⟩,⟨false,952789441459⟩⟩,
        ⟨⟨true,84853099047⟩,⟨true,84822221808⟩⟩, ⟨⟨false,7813500148⟩,⟨false,7820608754⟩⟩,
        ⟨⟨true,743031354⟩,⟨true,741789262⟩⟩, ⟨⟨false,72274408⟩,⟨false,72465304⟩⟩,
        ⟨⟨true,7224960⟩,⟨true,7197547⟩⟩, ⟨⟨false,729928⟩,⟨false,733731⟩⟩,
        ⟨⟨true,75674⟩,⟨true,75131⟩⟩, ⟨⟨false,7819⟩,⟨false,7918⟩⟩, ⟨⟨true,857⟩,⟨true,806⟩⟩,
        ⟨⟨false,65⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,10⟩⟩], [
        ⟨⟨false,956621569031⟩,⟨false,956705632516⟩⟩,
        ⟨⟨true,85225380050⟩,⟨true,85194157039⟩⟩, ⟨⟨false,7849743372⟩,⟨false,7856918667⟩⟩,
        ⟨⟨true,746651715⟩,⟨true,745399038⟩⟩, ⟨⟨false,72640540⟩,⟨false,72832974⟩⟩,
        ⟨⟨true,7262870⟩,⟨true,7235246⟩⟩, ⟨⟨false,733858⟩,⟨false,737691⟩⟩,
        ⟨⟨true,76089⟩,⟨true,75547⟩⟩, ⟨⟨false,7862⟩,⟨false,7963⟩⟩, ⟨⟨true,860⟩,⟨true,809⟩⟩,
        ⟨⟨false,65⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,10⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1638108656479⟩,⟨false,1638221932567⟩⟩, [
        ⟨⟨false,1633756545581⟩,⟨false,1633871911229⟩⟩,
        ⟨⟨true,106328568776⟩,⟨true,106275813149⟩⟩, ⟨⟨false,8678545308⟩,⟨false,8688550630⟩⟩,
        ⟨⟨true,781990716⟩,⟨true,780513334⟩⟩, ⟨⟨false,74110481⟩,⟨false,74319097⟩⟩,
        ⟨⟨true,7316546⟩,⟨true,7287823⟩⟩, ⟨⟨false,734465⟩,⟨false,738395⟩⟩,
        ⟨⟨true,75938⟩,⟨true,75346⟩⟩, ⟨⟨false,7812⟩,⟨false,7959⟩⟩, ⟨⟨true,889⟩,⟨true,790⟩⟩,
        ⟨⟨false,49⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,26⟩⟩], [
        ⟨⟨false,1638108656479⟩,⟨false,1638221932567⟩⟩,
        ⟨⟨true,106720322039⟩,⟨true,106667140572⟩⟩, ⟨⟨false,8715708186⟩,⟨false,8725786970⟩⟩,
        ⟨⟨true,785656835⟩,⟨true,784168344⟩⟩, ⟨⟨false,74478892⟩,⟨false,74689086⟩⟩,
        ⟨⟨true,7354576⟩,⟨true,7325637⟩⟩, ⟨⟨false,738400⟩,⟨false,742361⟩⟩,
        ⟨⟨true,76354⟩,⟨true,75762⟩⟩, ⟨⟨false,7855⟩,⟨false,8004⟩⟩, ⟨⟨true,892⟩,⟨true,793⟩⟩,
        ⟨⟨false,49⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,26⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2072871867309⟩,⟨false,2073016551405⟩⟩, [
        ⟨⟨false,2068306578419⟩,⟨false,2068453283482⟩⟩,
        ⟨⟨true,94844165800⟩,⟨true,94776268626⟩⟩, ⟨⟨false,9104276258⟩,⟨false,9115254748⟩⟩,
        ⟨⟨true,763924176⟩,⟨true,762363633⟩⟩, ⟨⟨false,74935215⟩,⟨false,75150257⟩⟩,
        ⟨⟨true,7277165⟩,⟨true,7247940⟩⟩, ⟨⟨false,736388⟩,⟨false,740387⟩⟩,
        ⟨⟨true,75860⟩,⟨true,75220⟩⟩, ⟨⟨false,7799⟩,⟨false,7994⟩⟩, ⟨⟨true,905⟩,⟨true,758⟩⟩,
        ⟨⟨false,33⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,58⟩⟩], [
        ⟨⟨false,2072871867309⟩,⟨false,2073016551405⟩⟩,
        ⟨⟨true,95226843980⟩,⟨true,95158553102⟩⟩, ⟨⟨false,9141852405⟩,⟨false,9152906255⟩⟩,
        ⟨⟨true,767570546⟩,⟨true,765998736⟩⟩, ⟨⟨false,75304598⟩,⟨false,75521233⟩⟩,
        ⟨⟨true,7315145⟩,⟨true,7285704⟩⟩, ⟨⟨false,740325⟩,⟨false,744357⟩⟩,
        ⟨⟨true,76276⟩,⟨true,75636⟩⟩, ⟨⟨false,7842⟩,⟨false,8039⟩⟩, ⟨⟨true,908⟩,⟨true,761⟩⟩,
        ⟨⟨false,33⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,58⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2321257189719⟩,⟨false,2321442735858⟩⟩, [
        ⟨⟨false,2315765190144⟩,⟨false,2315953174906⟩⟩,
        ⟨⟨true,73866674179⟩,⟨true,73789052852⟩⟩, ⟨⟨false,10952716279⟩,⟨false,10964842923⟩⟩,
        ⟨⟨true,595095478⟩,⟨true,593389578⟩⟩, ⟨⟨false,90855494⟩,⟨false,91095889⟩⟩,
        ⟨⟨true,5733617⟩,⟨true,5700414⟩⟩, ⟨⟨false,889597⟩,⟨false,894201⟩⟩,
        ⟨⟨true,60363⟩,⟨true,59613⟩⟩, ⟨⟨false,9375⟩,⟨false,9623⟩⟩, ⟨⟨true,763⟩,⟨true,567⟩⟩,
        ⟨⟨false,29⟩,⟨false,223⟩⟩, ⟨⟨true,102⟩,⟨false,90⟩⟩], [
        ⟨⟨false,2321257189719⟩,⟨false,2321442735858⟩⟩,
        ⟨⟨true,74164695574⟩,⟨true,74086705713⟩⟩, ⟨⟨false,10998280784⟩,⟨false,11010477468⟩⟩,
        ⟨⟨true,597967447⟩,⟨true,596249653⟩⟩, ⟨⟨false,91301739⟩,⟨false,91543916⟩⟩,
        ⟨⟨true,5763818⟩,⟨true,5730366⟩⟩, ⟨⟨false,894335⟩,⟨false,898977⟩⟩,
        ⟨⟨true,60696⟩,⟨true,59944⟩⟩, ⟨⟨false,9428⟩,⟨false,9675⟩⟩, ⟨⟨true,766⟩,⟨true,570⟩⟩,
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
    ⟨true, ⟨⟨false,2006051791423⟩,⟨false,2006539493441⟩⟩, [
        ⟨⟨false,1997359040781⟩,⟨false,1997840484606⟩⟩,
        ⟨⟨true,183342487936⟩,⟨true,183210859233⟩⟩,
        ⟨⟨false,17337293985⟩,⟨false,17362102586⟩⟩, ⟨⟨true,1689518241⟩,⟨true,1685547743⟩⟩,
        ⟨⟨false,167660874⟩,⟨false,168244698⟩⟩, ⟨⟨true,17080058⟩,⟨true,16998265⟩⟩,
        ⟨⟨false,1750767⟩,⟨false,1761912⟩⟩, ⟨⟨true,184192⟩,⟨true,182678⟩⟩,
        ⟨⟨false,19253⟩,⟨false,19483⟩⟩, ⟨⟨true,2096⟩,⟨true,2032⟩⟩,
        ⟨⟨false,198⟩,⟨false,247⟩⟩, ⟨⟨true,52⟩,⟨true,2⟩⟩], [
        ⟨⟨false,2006051791423⟩,⟨false,2006539493441⟩⟩,
        ⟨⟨true,184189061077⟩,⟨true,184056086461⟩⟩,
        ⟨⟨false,17421378885⟩,⟨false,17446410353⟩⟩, ⟨⟨true,1698077398⟩,⟨true,1694073694⟩⟩,
        ⟨⟨false,168539128⟩,⟨false,169127635⟩⟩, ⟨⟨true,17172350⟩,⟨true,17089925⟩⟩,
        ⟨⟨false,1760438⟩,⟨false,1771668⟩⟩, ⟨⟨true,185228⟩,⟨true,183709⟩⟩,
        ⟨⟨false,19364⟩,⟨false,19594⟩⟩, ⟨⟨true,2110⟩,⟨true,2042⟩⟩,
        ⟨⟨false,199⟩,⟨false,248⟩⟩, ⟨⟨true,52⟩,⟨true,3⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,2896185204901⟩,⟨false,2896895876624⟩⟩, [
        ⟨⟨false,2886849632937⟩,⟨false,2887552490002⟩⟩,
        ⟨⟨true,213847872383⟩,⟨true,213665106318⟩⟩,
        ⟨⟨false,18621063218⟩,⟨false,18651286140⟩⟩, ⟨⟨true,1749174876⟩,⟨true,1744772696⟩⟩,
        ⟨⟨false,170534516⟩,⟨false,171150628⟩⟩, ⟨⟨true,17226431⟩,⟨true,17142276⟩⟩,
        ⟨⟨false,1758136⟩,⟨false,1769480⟩⟩, ⟨⟨true,184612⟩,⟨true,183045⟩⟩,
        ⟨⟨false,19254⟩,⟨false,19532⟩⟩, ⟨⟨true,2128⟩,⟨true,2016⟩⟩,
        ⟨⟨false,182⟩,⟨false,279⟩⟩, ⟨⟨true,84⟩,⟨false,14⟩⟩], [
        ⟨⟨false,2896185204901⟩,⟨false,2896895876624⟩⟩,
        ⟨⟨true,214724260614⟩,⟨true,214539995557⟩⟩,
        ⟨⟨false,18706587713⟩,⟨false,18737045965⟩⟩, ⟨⟨true,1757807147⟩,⟨true,1753370824⟩⟩,
        ⟨⟨false,171416472⟩,⟨false,172037336⟩⟩, ⟨⟨true,17318919⟩,⟨true,17234129⟩⟩,
        ⟨⟨false,1767814⟩,⟨false,1779246⟩⟩, ⟨⟨true,185648⟩,⟨true,184076⟩⟩,
        ⟨⟨false,19365⟩,⟨false,19643⟩⟩, ⟨⟨true,2142⟩,⟨true,2026⟩⟩,
        ⟨⟨false,183⟩,⟨false,280⟩⟩, ⟨⟨true,84⟩,⟨false,13⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,3247022923224⟩,⟨false,3247844625754⟩⟩, [
        ⟨⟨false,3237537855576⟩,⟨false,3238351796216⟩⟩,
        ⟨⟨true,205440565260⟩,⟨true,205240783515⟩⟩,
        ⟨⟨false,18919490434⟩,⟨false,18950457316⟩⟩, ⟨⟨true,1736819319⟩,⟨true,1732365182⟩⟩,
        ⟨⟨false,171089972⟩,⟨false,171710147⟩⟩, ⟨⟨true,17200169⟩,⟨true,17115685⟩⟩,
        ⟨⟨false,1759403⟩,⟨false,1770808⟩⟩, ⟨⟨true,184566⟩,⟨true,182951⟩⟩,
        ⟨⟨false,19239⟩,⟨false,19565⟩⟩, ⟨⟨true,2144⟩,⟨true,1984⟩⟩,
        ⟨⟨false,166⟩,⟨false,311⟩⟩, ⟨⟨true,100⟩,⟨false,46⟩⟩], [
        ⟨⟨false,3247022923224⟩,⟨false,3247844625754⟩⟩,
        ⟨⟨true,206310750037⟩,⟨true,206109488064⟩⟩,
        ⟨⟨false,19005294186⟩,⟨false,19036495698⟩⟩, ⟨⟨true,1745438411⟩,⟨true,1740950048⟩⟩,
        ⟨⟨false,171972572⟩,⟨false,172597505⟩⟩, ⟨⟨true,17292628⟩,⟨true,17207503⟩⟩,
        ⟨⟨false,1769083⟩,⟨false,1780577⟩⟩, ⟨⟨true,185602⟩,⟨true,183982⟩⟩,
        ⟨⟨false,19350⟩,⟨false,19676⟩⟩, ⟨⟨true,2158⟩,⟨true,1994⟩⟩,
        ⟨⟨false,167⟩,⟨false,312⟩⟩, ⟨⟨true,100⟩,⟨false,45⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,3369847737815⟩,⟨false,3370725978340⟩⟩, [
        ⟨⟨false,3359923056998⟩,⟨false,3360793813191⟩⟩,
        ⟨⟨true,195284858194⟩,⟨true,195080379268⟩⟩,
        ⟨⟨false,19796238162⟩,⟨false,19827946260⟩⟩, ⟨⟨true,1658176297⟩,⟨true,1653643408⟩⟩,
        ⟨⟨false,178395346⟩,⟨false,179025412⟩⟩, ⟨⟨true,16500285⟩,⟨true,16414252⟩⟩,
        ⟨⟨false,1828254⟩,⟨false,1839915⟩⟩, ⟨⟨true,177655⟩,⟨true,175971⟩⟩,
        ⟨⟨false,19929⟩,⟨false,20303⟩⟩, ⟨⟨true,2094⟩,⟨true,1885⟩⟩,
        ⟨⟨false,153⟩,⟨false,346⟩⟩, ⟨⟨true,116⟩,⟨false,78⟩⟩], [
        ⟨⟨false,3369847737815⟩,⟨false,3370725978340⟩⟩,
        ⟨⟨true,196115612288⟩,⟨true,195909656651⟩⟩,
        ⟨⟨false,19885706130⟩,⟨false,19917648019⟩⟩, ⟨⟨true,1666444132⟩,⟨true,1661877133⟩⟩,
        ⟨⟨false,179312512⟩,⟨false,179947364⟩⟩, ⟨⟨true,16589266⟩,⟨true,16502580⟩⟩,
        ⟨⟨false,1838289⟩,⟨false,1850044⟩⟩, ⟨⟨true,178652⟩,⟨true,176964⟩⟩,
        ⟨⟨false,20042⟩,⟨false,20417⟩⟩, ⟨⟨true,2106⟩,⟨true,1894⟩⟩,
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
        (hz : (⟨⟨false,974957576192⟩,⟨false,979252543488⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 1 bands d0 d1 θ :=
    enclose (p := 1) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,974957576192⟩,⟨false,979252543488⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z84B1
