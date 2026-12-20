import Discharge.CalEarly.P1Z66D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z66B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P1Z66D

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

private def midA : Iv := ⟨⟨false,7417599000326⟩,⟨false,7419229818365⟩⟩
private def halfA : Iv := ⟨⟨false,3667869114239⟩,⟨false,3667888978226⟩⟩
private def midB : Iv := ⟨⟨false,14886642105486⟩,⟨false,14888331839373⟩⟩
private def halfB : Iv := ⟨⟨false,3801173990915⟩,⟨false,3801213042787⟩⟩
private def midDiff : Iv := ⟨⟨true,7469102021010⟩,⟨true,7469043105157⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3710208190646⟩,⟨true,3710174879133⟩⟩,
    ⟨⟨false,128647184380⟩,⟨false,128647230295⟩⟩, ⟨⟨false,445110500⟩,⟨false,445202545⟩⟩,
    ⟨⟨true,20144158⟩,⟨true,20143136⟩⟩, ⟨⟨true,492881⟩,⟨true,492790⟩⟩,
    ⟨⟨false,23599⟩,⟨false,23606⟩⟩, ⟨⟨false,538⟩,⟨false,541⟩⟩, ⟨⟨true,15⟩,⟨true,13⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3710175644138⟩,⟨false,3710207439473⟩⟩,
    ⟨⟨false,129444726527⟩,⟨false,129445078087⟩⟩, ⟨⟨false,827886106⟩,⟨false,827965815⟩⟩,
    ⟨⟨true,15621920⟩,⟨true,15621080⟩⟩, ⟨⟨true,779533⟩,⟨true,779476⟩⟩,
    ⟨⟨false,14830⟩,⟨false,14835⟩⟩, ⟨⟨false,822⟩,⟨false,826⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,951582119711⟩,⟨false,951739682303⟩⟩, [
        ⟨⟨false,947683910794⟩,⟨false,947845246784⟩⟩,
        ⟨⟨true,84410721363⟩,⟨true,84359281171⟩⟩, ⟨⟨false,7769524333⟩,⟨false,7779720816⟩⟩,
        ⟨⟨true,739145993⟩,⟨true,737504867⟩⟩, ⟨⟨false,71847954⟩,⟨false,72087501⟩⟩,
        ⟨⟨true,7187520⟩,⟨true,7154333⟩⟩, ⟨⟨false,725478⟩,⟨false,729966⟩⟩,
        ⟨⟨true,75291⟩,⟨true,74669⟩⟩, ⟨⟨false,7768⟩,⟨false,7879⟩⟩, ⟨⟨true,853⟩,⟨true,798⟩⟩,
        ⟨⟨false,64⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,10⟩⟩], [
        ⟨⟨false,951582119711⟩,⟨false,951739682303⟩⟩,
        ⟨⟨true,84780939922⟩,⟨true,84729183786⟩⟩, ⟨⟨false,7805564689⟩,⟨false,7815830427⟩⟩,
        ⟨⟨true,742746528⟩,⟨true,741094038⟩⟩, ⟨⟨false,72211961⟩,⟨false,72453176⟩⟩,
        ⟨⟨true,7225230⟩,⟨true,7191810⟩⟩, ⟨⟨false,729386⟩,⟨false,733903⟩⟩,
        ⟨⟨true,75706⟩,⟨true,75082⟩⟩, ⟨⟨false,7815⟩,⟨false,7923⟩⟩, ⟨⟨true,857⟩,⟨true,806⟩⟩,
        ⟨⟨false,65⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,10⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1631805509504⟩,⟨false,1632009977612⟩⟩, [
        ⟨⟨false,1627475063591⟩,⟨false,1627682904317⟩⟩,
        ⟨⟨true,105843842357⟩,⟨true,105759841617⟩⟩, ⟨⟨false,8632162444⟩,⟨false,8645911822⟩⟩,
        ⟨⟨true,778028929⟩,⟨true,776113366⟩⟩, ⟨⟨false,73678276⟩,⟨false,73937852⟩⟩,
        ⟨⟨true,7278948⟩,⟨true,7244315⟩⟩, ⟨⟨false,729998⟩,⟨false,734622⟩⟩,
        ⟨⟨true,75554⟩,⟨true,74883⟩⟩, ⟨⟨false,7761⟩,⟨false,7920⟩⟩, ⟨⟨true,885⟩,⟨true,782⟩⟩,
        ⟨⟨false,48⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,26⟩⟩], [
        ⟨⟨false,1631805509504⟩,⟨false,1632009977612⟩⟩,
        ⟨⟨true,106233482159⟩,⟨true,106149091365⟩⟩, ⟨⟨false,8669120146⟩,⟨false,8682945564⟩⟩,
        ⟨⟨true,781675110⟩,⟨true,779747653⟩⟩, ⟨⟨false,74044557⟩,⟨false,74305841⟩⟩,
        ⟨⟨true,7316779⟩,⟨true,7281908⟩⟩, ⟨⟨false,733913⟩,⟨false,738565⟩⟩,
        ⟨⟨true,75970⟩,⟨true,75297⟩⟩, ⟨⟨false,7808⟩,⟨false,7964⟩⟩, ⟨⟨true,889⟩,⟨true,790⟩⟩,
        ⟨⟨false,49⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,26⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2067259139534⟩,⟨false,2067504724705⟩⟩, [
        ⟨⟨false,2062714952825⟩,⟨false,2062964003390⟩⟩,
        ⟨⟨true,94339386449⟩,⟨true,94233433763⟩⟩, ⟨⟨false,9058676566⟩,⟨false,9073760321⟩⟩,
        ⟨⟨true,759929892⟩,⟨true,757911126⟩⟩, ⟨⟨false,74504397⟩,⟨false,74771549⟩⟩,
        ⟨⟨true,7239507⟩,⟨true,7204304⟩⟩, ⟨⟨false,731922⟩,⟨false,736623⟩⟩,
        ⟨⟨true,75476⟩,⟨true,74757⟩⟩, ⟨⟨false,7748⟩,⟨false,7955⟩⟩, ⟨⟨true,901⟩,⟨true,750⟩⟩,
        ⟨⟨false,32⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,58⟩⟩], [
        ⟨⟨false,2067259139534⟩,⟨false,2067504724705⟩⟩,
        ⟨⟨true,94719928432⟩,⟨true,94613620763⟩⟩, ⟨⟨false,9096048507⟩,⟨false,9111210222⟩⟩,
        ⟨⟨true,763556278⟩,⟨true,761525459⟩⟩, ⟨⟨false,74871655⟩,⟨false,75140521⟩⟩,
        ⟨⟨true,7277291⟩,⟨true,7241849⟩⟩, ⟨⟨false,735841⟩,⟨false,740568⟩⟩,
        ⟨⟨true,75892⟩,⟨true,75171⟩⟩, ⟨⟨false,7795⟩,⟨false,7999⟩⟩, ⟨⟨true,905⟩,⟨true,758⟩⟩,
        ⟨⟨false,33⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,58⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2316900298119⟩,⟨false,2317205097901⟩⟩, [
        ⟨⟨false,2311424382982⟩,⟨false,2311733304459⟩⟩,
        ⟨⟨true,73255642184⟩,⟨true,73134586471⟩⟩, ⟨⟨false,10916502673⟩,⟨false,10933512923⟩⟩,
        ⟨⟨true,590243453⟩,⟨true,587981497⟩⟩, ⟨⟨false,90505382⟩,⟨false,90809528⟩⟩,
        ⟨⟨true,5688179⟩,⟨true,5647642⟩⟩, ⟨⟨false,885895⟩,⟨false,891361⟩⟩,
        ⟨⟨true,59905⟩,⟨true,59054⟩⟩, ⟨⟨false,9334⟩,⟨false,9591⟩⟩, ⟨⟨true,758⟩,⟨true,559⟩⟩,
        ⟨⟨false,28⟩,⟨false,223⟩⟩, ⟨⟨true,102⟩,⟨false,90⟩⟩], [
        ⟨⟨false,2316900298119⟩,⟨false,2317205097901⟩⟩,
        ⟨⟨true,73551069462⟩,⟨true,73429691022⟩⟩, ⟨⟨false,10961906029⟩,⟨false,10978989547⟩⟩,
        ⟨⟨true,593091291⟩,⟨true,590816464⟩⟩, ⟨⟨false,90949913⟩,⟨false,91255987⟩⟩,
        ⟨⟨true,5718139⟩,⟨true,5677329⟩⟩, ⟨⟨false,890619⟩,⟨false,896114⟩⟩,
        ⟨⟨true,60234⟩,⟨true,59384⟩⟩, ⟨⟨false,9389⟩,⟨false,9644⟩⟩, ⟨⟨true,760⟩,⟨true,565⟩⟩,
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
    ⟨true, ⟨⟨false,1993768768486⟩,⟨false,1994429928687⟩⟩, [
        ⟨⟨false,1985133871977⟩,⟨false,1985790673898⟩⟩,
        ⟨⟨true,182185784458⟩,⟨true,182009519411⟩⟩,
        ⟨⟨false,17216632506⟩,⟨false,17248165936⟩⟩, ⟨⟨true,1678045507⟩,⟨true,1673193768⟩⟩,
        ⟨⟨false,166374976⟩,⟨false,167067868⟩⟩, ⟨⟨true,16957461⟩,⟨true,16862537⟩⟩,
        ⟨⟨false,1736273⟩,⟨false,1748974⟩⟩, ⟨⟨true,182808⟩,⟨true,181113⟩⟩,
        ⟨⟨false,19083⟩,⟨false,19336⟩⟩, ⟨⟨true,2083⟩,⟨true,2012⟩⟩,
        ⟨⟨false,194⟩,⟨false,246⟩⟩, ⟨⟨true,52⟩,⟨true,2⟩⟩], [
        ⟨⟨false,1993768768486⟩,⟨false,1994429928687⟩⟩,
        ⟨⟨true,183026356307⟩,⟨true,182848802039⟩⟩,
        ⟨⟨false,17300096870⟩,⟨false,17331859416⟩⟩, ⟨⟨true,1686540779⟩,⟨true,1681654063⟩⟩,
        ⟨⟨false,167246206⟩,⟨false,167944072⟩⟩, ⟨⟨true,17049038⟩,⟨true,16953438⟩⟩,
        ⟨⟨false,1745861⟩,⟨false,1758650⟩⟩, ⟨⟨true,183843⟩,⟨true,182133⟩⟩,
        ⟨⟨false,19195⟩,⟨false,19445⟩⟩, ⟨⟨true,2094⟩,⟨true,2025⟩⟩,
        ⟨⟨false,197⟩,⟨false,247⟩⟩, ⟨⟨true,52⟩,⟨true,2⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,2881884998742⟩,⟨false,2882795984577⟩⟩, [
        ⟨⟨false,2872609424370⟩,⟨false,2873514916356⟩⟩,
        ⟨⟨true,212602348941⟩,⟨true,212361172039⟩⟩,
        ⟨⟨false,18495242258⟩,⟨false,18533099876⟩⟩, ⟨⟨true,1737488961⟩,⟨true,1732149224⟩⟩,
        ⟨⟨false,169234175⟩,⟨false,169962764⟩⟩, ⟨⟨true,17103246⟩,⟨true,17005760⟩⟩,
        ⟨⟨false,1743596⟩,⟨false,1756509⟩⟩, ⟨⟨true,183225⟩,⟨true,181478⟩⟩,
        ⟨⟨false,19084⟩,⟨false,19385⟩⟩, ⟨⟨true,2115⟩,⟨true,1996⟩⟩,
        ⟨⟨false,178⟩,⟨false,278⟩⟩, ⟨⟨true,84⟩,⟨false,14⟩⟩], [
        ⟨⟨false,2881884998742⟩,⟨false,2882795984577⟩⟩,
        ⟨⟨true,213472610749⟩,⟨true,213230000277⟩⟩,
        ⟨⟨false,18580139838⟩,⟨false,18618239046⟩⟩, ⟨⟨true,1746057013⟩,⟨true,1740681344⟩⟩,
        ⟨⟨false,170109087⟩,⟨false,170842719⟩⟩, ⟨⟨true,17195024⟩,⟨true,17096854⟩⟩,
        ⟨⟨false,1753195⟩,⟨false,1766196⟩⟩, ⟨⟨true,184262⟩,⟨true,182498⟩⟩,
        ⟨⟨false,19196⟩,⟨false,19494⟩⟩, ⟨⟨true,2126⟩,⟨true,2009⟩⟩,
        ⟨⟨false,181⟩,⟨false,279⟩⟩, ⟨⟨true,84⟩,⟨false,14⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,3233306670017⟩,⟨false,3234336530739⟩⟩, [
        ⟨⟨false,3223881066179⟩,⟨false,3224905601212⟩⟩,
        ⟨⟨true,204174581843⟩,⟨true,203911014502⟩⟩,
        ⟨⟨false,18794492292⟩,⟨false,18833351591⟩⟩, ⟨⟨true,1725097319⟩,⟨true,1719691810⟩⟩,
        ⟨⟨false,169791298⟩,⟨false,170524717⟩⟩, ⟨⟨true,17076906⟩,⟨true,16979044⟩⟩,
        ⟨⟨false,1744868⟩,⟨false,1757845⟩⟩, ⟨⟨true,183179⟩,⟨true,181384⟩⟩,
        ⟨⟨false,19069⟩,⟨false,19418⟩⟩, ⟨⟨true,2131⟩,⟨true,1964⟩⟩,
        ⟨⟨false,162⟩,⟨false,310⟩⟩, ⟨⟨true,100⟩,⟨false,46⟩⟩], [
        ⟨⟨false,3233306670017⟩,⟨false,3234336530739⟩⟩,
        ⟨⟨true,205038617702⟩,⟨true,204773637537⟩⟩,
        ⟨⟨false,18879670149⟩,⟨false,18918770351⟩⟩, ⟨⟨true,1733652142⟩,⟨true,1728210616⟩⟩,
        ⟨⟨false,170666861⟩,⟨false,171405324⟩⟩, ⟨⟨true,17168653⟩,⟨true,17070106⟩⟩,
        ⟨⟨false,1754469⟩,⟨false,1767533⟩⟩, ⟨⟨true,184216⟩,⟨true,182404⟩⟩,
        ⟨⟨false,19181⟩,⟨false,19527⟩⟩, ⟨⟨true,2142⟩,⟨true,1977⟩⟩,
        ⟨⟨false,165⟩,⟨false,311⟩⟩, ⟨⟨true,100⟩,⟨false,46⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,3356826724615⟩,⟨false,3357923309449⟩⟩, [
        ⟨⟨false,3346958756208⟩,⟨false,3348050402936⟩⟩,
        ⟨⟨true,193960065996⟩,⟨true,193689090762⟩⟩,
        ⟨⟨false,19676430790⟩,⟨false,19716411633⟩⟩, ⟨⟨true,1645979685⟩,⟨true,1640449160⟩⟩,
        ⟨⟨false,177141427⟩,⟨false,177890124⟩⟩, ⟨⟨true,16372689⟩,⟨true,16272655⟩⟩,
        ⟨⟨false,1814147⟩,⟨false,1827454⟩⟩, ⟨⟨true,176222⟩,⟨true,174355⟩⟩,
        ⟨⟨false,19762⟩,⟨false,20160⟩⟩, ⟨⟨true,2079⟩,⟨true,1864⟩⟩,
        ⟨⟨false,149⟩,⟨false,345⟩⟩, ⟨⟨true,116⟩,⟨false,78⟩⟩], [
        ⟨⟨false,3356826724615⟩,⟨false,3357923309449⟩⟩,
        ⟨⟨true,194784420410⟩,⟨true,194512038496⟩⟩,
        ⟨⟨false,19765296474⟩,⟨false,19805517722⟩⟩, ⟨⟨true,1654180964⟩,⟨true,1648614456⟩⟩,
        ⟨⟨false,178051784⟩,⟨false,178805561⟩⟩, ⟨⟨true,16460939⟩,⟨true,16360207⟩⟩,
        ⟨⟨false,1824109⟩,⟨false,1837501⟩⟩, ⟨⟨true,177224⟩,⟨true,175336⟩⟩,
        ⟨⟨false,19878⟩,⟨false,20275⟩⟩, ⟨⟨true,2090⟩,⟨true,1877⟩⟩,
        ⟨⟨false,152⟩,⟨false,347⟩⟩, ⟨⟨true,116⟩,⟨false,78⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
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
        (hz : (⟨⟨false,678604832768⟩,⟨false,687194767360⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 1 bands d0 d1 θ :=
    enclose (p := 1) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,678604832768⟩,⟨false,687194767360⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z66B1
