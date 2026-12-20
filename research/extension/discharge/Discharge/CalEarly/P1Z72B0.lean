import Discharge.CalEarly.P1Z72D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z72B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P1Z72D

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

private def midA : Iv := ⟨⟨false,7435538473518⟩,⟨false,7437169386786⟩⟩
private def halfA : Iv := ⟨⟨false,3668087856738⟩,⟨false,3668107768728⟩⟩
private def midB : Iv := ⟨⟨false,14905230105160⟩,⟨false,14906920026955⟩⟩
private def halfB : Iv := ⟨⟨false,3801603774900⟩,⟨false,3801642871444⟩⟩
private def midDiff : Iv := ⟨⟨true,7469750640170⟩,⟨true,7469691631640⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3710558237893⟩,⟨true,3710524654606⟩⟩,
    ⟨⟨false,128647691084⟩,⟨false,128647737399⟩⟩, ⟨⟨false,446117333⟩,⟨false,446209413⟩⟩,
    ⟨⟨true,20132977⟩,⟨true,20131954⟩⟩, ⟨⟨true,493810⟩,⟨true,493719⟩⟩,
    ⟨⟨false,23573⟩,⟨false,23581⟩⟩, ⟨⟨false,538⟩,⟨false,542⟩⟩, ⟨⟨true,15⟩,⟨true,13⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3710525539202⟩,⟨false,3710557367124⟩⟩,
    ⟨⟨false,129448598564⟩,⟨false,129448951151⟩⟩, ⟨⟨false,828759769⟩,⟨false,828839498⟩⟩,
    ⟨⟨true,15613017⟩,⟨true,15612175⟩⟩, ⟨⟨true,780099⟩,⟨true,780042⟩⟩,
    ⟨⟨false,14815⟩,⟨false,14821⟩⟩, ⟨⟨false,823⟩,⟨false,828⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,953185437830⟩,⟨false,953343148340⟩⟩, [
        ⟨⟨false,949282660560⟩,⟨false,949444150475⟩⟩,
        ⟨⟨true,84530916947⟩,⟨true,84479097708⟩⟩, ⟨⟨false,7778609608⟩,⟨false,7788871739⟩⟩,
        ⟨⟨true,739839657⟩,⟨true,738189521⟩⟩, ⟨⟨false,71897719⟩,⟨false,72138395⟩⟩,
        ⟨⟨true,7190938⟩,⟨true,7157615⟩⟩, ⟨⟨false,725647⟩,⟨false,730142⟩⟩,
        ⟨⟨true,75292⟩,⟨true,74668⟩⟩, ⟨⟨false,7768⟩,⟨false,7877⟩⟩, ⟨⟨true,853⟩,⟨true,796⟩⟩,
        ⟨⟨false,64⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,11⟩⟩], [
        ⟨⟨false,953185437830⟩,⟨false,953343148340⟩⟩,
        ⟨⟨true,84901480511⟩,⟨true,84849345308⟩⟩, ⟨⟨false,7814675081⟩,⟨false,7825006607⟩⟩,
        ⟨⟨true,743441876⟩,⟨true,741780358⟩⟩, ⟨⟨false,72261811⟩,⟨false,72504154⟩⟩,
        ⟨⟨true,7228651⟩,⟨true,7195091⟩⟩, ⟨⟨false,729552⟩,⟨false,734080⟩⟩,
        ⟨⟨true,75705⟩,⟨true,75081⟩⟩, ⟨⟨false,7811⟩,⟨false,7922⟩⟩, ⟨⟨true,857⟩,⟨true,805⟩⟩,
        ⟨⟨false,65⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,10⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1633811308664⟩,⟨false,1634016159716⟩⟩, [
        ⟨⟨false,1629476529068⟩,⟨false,1629684762705⟩⟩,
        ⟨⟨true,105961362764⟩,⟨true,105876760748⟩⟩, ⟨⟨false,8640768335⟩,⟨false,8654596817⟩⟩,
        ⟨⟨true,778684743⟩,⟨true,776759475⟩⟩, ⟨⟨false,73725376⟩,⟨false,73986113⟩⟩,
        ⟨⟨true,7282194⟩,⟨true,7247421⟩⟩, ⟨⟨false,730157⟩,⟨false,734788⟩⟩,
        ⟨⟨true,75555⟩,⟨true,74882⟩⟩, ⟨⟨false,7761⟩,⟨false,7918⟩⟩, ⟨⟨true,885⟩,⟨true,780⟩⟩,
        ⟨⟨false,48⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,27⟩⟩], [
        ⟨⟨false,1633811308664⟩,⟨false,1634016159716⟩⟩,
        ⟨⟨true,106351328421⟩,⟨true,106266336399⟩⟩, ⟨⟨false,8677749835⟩,⟨false,8691654490⟩⟩,
        ⟨⟨true,782332521⟩,⟨true,780395342⟩⟩, ⟨⟨false,74091735⟩,⟨false,74354183⟩⟩,
        ⟨⟨true,7320028⟩,⟨true,7285014⟩⟩, ⟨⟨false,734068⟩,⟨false,738732⟩⟩,
        ⟨⟨true,75968⟩,⟨true,75295⟩⟩, ⟨⟨false,7804⟩,⟨false,7963⟩⟩, ⟨⟨true,889⟩,⟨true,789⟩⟩,
        ⟨⟨false,49⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,26⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2069041457310⟩,⟨false,2069287565663⟩⟩, [
        ⟨⟨false,2064492783470⟩,⟨false,2064742370932⟩⟩,
        ⟨⟨true,94452931619⟩,⟨true,94346265992⟩⟩, ⟨⟨false,9067582926⟩,⟨false,9082750470⟩⟩,
        ⟨⟨true,760565438⟩,⟨true,758536642⟩⟩, ⟨⟨false,74552788⟩,⟨false,74821118⟩⟩,
        ⟨⟨true,7242673⟩,⟨true,7207329⟩⟩, ⟨⟨false,732087⟩,⟨false,736794⟩⟩,
        ⟨⟨true,75477⟩,⟨true,74755⟩⟩, ⟨⟨false,7748⟩,⟨false,7953⟩⟩, ⟨⟨true,901⟩,⟨true,748⟩⟩,
        ⟨⟨false,32⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,59⟩⟩], [
        ⟨⟨false,2069041457310⟩,⟨false,2069287565663⟩⟩,
        ⟨⟨true,94833789216⟩,⟨true,94726768692⟩⟩, ⟨⟨false,9104979319⟩,⟨false,9120224952⟩⟩,
        ⟨⟨true,764193378⟩,⟨true,762152517⟩⟩, ⟨⟨false,74920128⟩,⟨false,75190180⟩⟩,
        ⟨⟨true,7280460⟩,⟨true,7244873⟩⟩, ⟨⟨false,736001⟩,⟨false,740740⟩⟩,
        ⟨⟨true,75890⟩,⟨true,75168⟩⟩, ⟨⟨false,7791⟩,⟨false,7998⟩⟩, ⟨⟨true,905⟩,⟨true,757⟩⟩,
        ⟨⟨false,33⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,58⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2318275702262⟩,⟨false,2318581049880⟩⟩, [
        ⟨⟨false,2312796312676⟩,⟨false,2313105800584⟩⟩,
        ⟨⟨true,73397689820⟩,⟨true,73275880639⟩⟩, ⟨⟨false,10923376595⟩,⟨false,10940479899⟩⟩,
        ⟨⟨true,591023370⟩,⟨true,588750341⟩⟩, ⟨⟨false,90543897⟩,⟨false,90849338⟩⟩,
        ⟨⟨true,5691944⟩,⟨true,5651255⟩⟩, ⟨⟨false,886037⟩,⟨false,891508⟩⟩,
        ⟨⟨true,59905⟩,⟨true,59051⟩⟩, ⟨⟨false,9334⟩,⟨false,9591⟩⟩, ⟨⟨true,759⟩,⟨true,556⟩⟩,
        ⟨⟨false,28⟩,⟨false,223⟩⟩, ⟨⟨true,102⟩,⟨false,91⟩⟩], [
        ⟨⟨false,2318275702262⟩,⟨false,2318581049880⟩⟩,
        ⟨⟨true,73693504662⟩,⟨true,73571372935⟩⟩, ⟨⟨false,10968799481⟩,⟨false,10985976198⟩⟩,
        ⟨⟨true,593873060⟩,⟨true,591587148⟩⟩, ⟨⟨false,90988500⟩,⟨false,91295874⟩⟩,
        ⟨⟨true,5721908⟩,⟨true,5680941⟩⟩, ⟨⟨false,890755⟩,⟨false,896263⟩⟩,
        ⟨⟨true,60234⟩,⟨true,59378⟩⟩, ⟨⟨false,9385⟩,⟨false,9644⟩⟩, ⟨⟨true,760⟩,⟨true,564⟩⟩,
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
    ⟨true, ⟨⟨false,1997674511507⟩,⟨false,1998338364419⟩⟩, [
        ⟨⟨false,1989015933440⟩,⟨false,1989675409543⟩⟩,
        ⟨⟨true,182616254957⟩,⟨true,182439334828⟩⟩,
        ⟨⟨false,17263812490⟩,⟨false,17295462439⟩⟩, ⟨⟨true,1683244819⟩,⟨true,1678374607⟩⟩,
        ⟨⟨false,166946317⟩,⟨false,167641967⟩⟩, ⟨⟨true,17021222⟩,⟨true,16925901⟩⟩,
        ⟨⟨false,1743343⟩,⟨false,1756098⟩⟩, ⟨⟨true,183614⟩,⟨true,181904⟩⟩,
        ⟨⟨false,19173⟩,⟨false,19424⟩⟩, ⟨⟨true,2091⟩,⟨true,2023⟩⟩,
        ⟨⟨false,197⟩,⟨false,247⟩⟩, ⟨⟨true,52⟩,⟨true,2⟩⟩], [
        ⟨⟨false,1997674511507⟩,⟨false,1998338364419⟩⟩,
        ⟨⟨true,183459432238⟩,⟨true,183281218016⟩⟩,
        ⟨⟨false,17347563659⟩,⟨false,17379443609⟩⟩, ⟨⟨true,1691772045⟩,⟨true,1686866712⟩⟩,
        ⟨⟨false,167821096⟩,⟨false,168521742⟩⟩, ⟨⟨true,17113198⟩,⟨true,17017193⟩⟩,
        ⟨⟨false,1752971⟩,⟨false,1765822⟩⟩, ⟨⟨true,184646⟩,⟨true,182930⟩⟩,
        ⟨⟨false,19283⟩,⟨false,19537⟩⟩, ⟨⟨true,2103⟩,⟨true,2034⟩⟩,
        ⟨⟨false,198⟩,⟨false,248⟩⟩, ⟨⟨true,52⟩,⟨true,3⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,2886432970879⟩,⟨false,2887347512975⟩⟩, [
        ⟨⟨false,2877132151316⟩,⟨false,2878041179015⟩⟩,
        ⟨⟨true,213087196077⟩,⟨true,212845212219⟩⟩,
        ⟨⟨false,18545541116⟩,⟨false,18583530840⟩⟩, ⟨⟨true,1742868828⟩,⟨true,1737509181⟩⟩,
        ⟨⟨false,169815854⟩,⟨false,170547318⟩⟩, ⟨⟨true,17167616⟩,⟨true,17069724⟩⟩,
        ⟨⟨false,1750702⟩,⟨false,1763668⟩⟩, ⟨⟨true,184034⟩,⟨true,182269⟩⟩,
        ⟨⟨false,19174⟩,⟨false,19473⟩⟩, ⟨⟨true,2123⟩,⟨true,2007⟩⟩,
        ⟨⟨false,181⟩,⟨false,279⟩⟩, ⟨⟨true,84⟩,⟨false,14⟩⟩], [
        ⟨⟨false,2886432970879⟩,⟨false,2887347512975⟩⟩,
        ⟨⟨true,213960153498⟩,⟨true,213716730822⟩⟩,
        ⟨⟨false,18630730686⟩,⟨false,18668962920⟩⟩, ⟨⟨true,1751469139⟩,⟨true,1746073408⟩⟩,
        ⟨⟨false,170694329⟩,⟨false,171430864⟩⟩, ⟨⟨true,17259790⟩,⟨true,17161208⟩⟩,
        ⟨⟨false,1760340⟩,⟨false,1773404⟩⟩, ⟨⟨true,185066⟩,⟨true,183297⟩⟩,
        ⟨⟨false,19284⟩,⟨false,19586⟩⟩, ⟨⟨true,2135⟩,⟨true,2018⟩⟩,
        ⟨⟨false,182⟩,⟨false,280⟩⟩, ⟨⟨true,84⟩,⟨false,13⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,3237665642573⟩,⟨false,3238699297392⟩⟩, [
        ⟨⟨false,3228215171001⟩,⟨false,3229243479386⟩⟩,
        ⟨⟨true,204676214504⟩,⟨true,204411826357⟩⟩,
        ⟨⟨false,18844037053⟩,⟨false,18883028224⟩⟩, ⟨⟨true,1730514830⟩,⟨true,1725089527⟩⟩,
        ⟨⟨false,170371003⟩,⟨false,171107285⟩⟩, ⟨⟨true,17141384⟩,⟨true,17043115⟩⟩,
        ⟨⟨false,1751968⟩,⟨false,1764996⟩⟩, ⟨⟨true,183988⟩,⟨true,182175⟩⟩,
        ⟨⟨false,19159⟩,⟨false,19506⟩⟩, ⟨⟨true,2139⟩,⟨true,1975⟩⟩,
        ⟨⟨false,165⟩,⟨false,311⟩⟩, ⟨⟨true,100⟩,⟨false,46⟩⟩], [
        ⟨⟨false,3237665642573⟩,⟨false,3238699297392⟩⟩,
        ⟨⟨true,205542964858⟩,⟨true,205277158601⟩⟩,
        ⟨⟨false,18929505908⟩,⟨false,18968738903⟩⟩, ⟨⟨true,1739101964⟩,⟨true,1733640497⟩⟩,
        ⟨⟨false,171250125⟩,⟨false,171991485⟩⟩, ⟨⟨true,17233526⟩,⟨true,17134567⟩⟩,
        ⟨⟨false,1761608⟩,⟨false,1774734⟩⟩, ⟨⟨true,185020⟩,⟨true,183203⟩⟩,
        ⟨⟨false,19269⟩,⟨false,19619⟩⟩, ⟨⟨true,2151⟩,⟨true,1986⟩⟩,
        ⟨⟨false,166⟩,⟨false,312⟩⟩, ⟨⟨true,100⟩,⟨false,45⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,3360960417201⟩,⟨false,3362060802274⟩⟩, [
        ⟨⟨false,3351068720241⟩,⟨false,3352164146087⟩⟩,
        ⟨⟨true,194484297007⟩,⟨true,194212510426⟩⟩,
        ⟨⟨false,19723704209⟩,⟨false,19763815485⟩⟩, ⟨⟨true,1651627385⟩,⟨true,1646077247⟩⟩,
        ⟨⟨false,177697487⟩,⟨false,178449018⟩⟩, ⟨⟨true,16439633⟩,⟨true,16339200⟩⟩,
        ⟨⟨false,1820986⟩,⟨false,1834342⟩⟩, ⟨⟨true,177059⟩,⟨true,175174⟩⟩,
        ⟨⟨false,19849⟩,⟨false,20245⟩⟩, ⟨⟨true,2088⟩,⟨true,1875⟩⟩,
        ⟨⟨false,152⟩,⟨false,346⟩⟩, ⟨⟨true,116⟩,⟨false,78⟩⟩], [
        ⟨⟨false,3360960417201⟩,⟨false,3362060802274⟩⟩,
        ⟨⟨true,195311481279⟩,⟨true,195038282904⟩⟩,
        ⟨⟨false,19812849028⟩,⟨false,19853201633⟩⟩, ⟨⟨true,1659862215⟩,⟨true,1654275943⟩⟩,
        ⟨⟨false,178611273⟩,⟨false,179367918⟩⟩, ⟨⟨true,16528290⟩,⟨true,16427156⟩⟩,
        ⟨⟨false,1830985⟩,⟨false,1844439⟩⟩, ⟨⟨true,178053⟩,⟨true,176164⟩⟩,
        ⟨⟨false,19962⟩,⟨false,20361⟩⟩, ⟨⟨true,2099⟩,⟨true,1886⟩⟩,
        ⟨⟨false,153⟩,⟨false,348⟩⟩, ⟨⟨true,116⟩,⟨false,77⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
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
        (hz : (⟨⟨false,773094113280⟩,⟨false,781684047872⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 1 bands d0 d1 θ :=
    enclose (p := 1) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,773094113280⟩,⟨false,781684047872⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z72B0
