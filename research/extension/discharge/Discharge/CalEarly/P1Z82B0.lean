import Discharge.CalEarly.P1Z82D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z82B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P1Z82D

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

private def midA : Iv := ⟨⟨false,7468158380240⟩,⟨false,7469789466688⟩⟩
private def halfA : Iv := ⟨⟨false,3668486922203⟩,⟨false,3668506921507⟩⟩
private def midB : Iv := ⟨⟨false,14939031754470⟩,⟨false,14940722018244⟩⟩
private def halfB : Iv := ⟨⟨false,3802386452023⟩,⟨false,3802425630052⟩⟩
private def midDiff : Iv := ⟨⟨true,7470932551558⟩,⟨true,7470873374228⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3711195971180⟩,⟨true,3711161918778⟩⟩,
    ⟨⟨false,128648623855⟩,⟨false,128648670912⟩⟩, ⟨⟨false,447946979⟩,⟨false,448039120⟩⟩,
    ⟨⟨true,20112622⟩,⟨true,20111597⟩⟩, ⟨⟨true,495496⟩,⟨true,495403⟩⟩,
    ⟨⟨false,23528⟩,⟨false,23536⟩⟩, ⟨⟨false,539⟩,⟨false,543⟩⟩, ⟨⟨true,15⟩,⟨true,13⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3711162995502⟩,⟨false,3711194908274⟩⟩,
    ⟨⟨false,129455667696⟩,⟨false,129456022158⟩⟩, ⟨⟨false,830347746⟩,⟨false,830427508⟩⟩,
    ⟨⟨true,15596874⟩,⟨true,15596030⟩⟩, ⟨⟨true,781129⟩,⟨true,781070⟩⟩,
    ⟨⟨false,14788⟩,⟨false,14794⟩⟩, ⟨⟨false,825⟩,⟨false,829⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,956108597382⟩,⟨false,956266575447⟩⟩, [
        ⟨⟨false,952193041690⟩,⟨false,952354809778⟩⟩,
        ⟨⟨true,84799623542⟩,⟨true,84747126710⟩⟩, ⟨⟨false,7804033295⟩,⟨false,7814416827⟩⟩,
        ⟨⟨true,742330770⟩,⟨true,740663119⟩⟩, ⟨⟨false,72143619⟩,⟨false,72386622⟩⟩,
        ⟨⟨true,7216126⟩,⟨true,7182502⟩⟩, ⟨⟨false,728202⟩,⟨false,732734⟩⟩,
        ⟨⟨true,75562⟩,⟨true,74937⟩⟩, ⟨⟨false,7796⟩,⟨false,7907⟩⟩, ⟨⟨true,855⟩,⟨true,802⟩⟩,
        ⟨⟨false,65⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,11⟩⟩], [
        ⟨⟨false,956108597382⟩,⟨false,956266575447⟩⟩,
        ⟨⟨true,85171431634⟩,⟨true,85118618410⟩⟩, ⟨⟨false,7840222443⟩,⟨false,7850675721⟩⟩,
        ⟨⟨true,745945575⟩,⟨true,744266472⟩⟩, ⟨⟨false,72508990⟩,⟨false,72753682⟩⟩,
        ⟨⟨true,7253973⟩,⟨true,7220113⟩⟩, ⟨⟨false,732123⟩,⟨false,736687⟩⟩,
        ⟨⟨true,75978⟩,⟨true,75350⟩⟩, ⟨⟨false,7840⟩,⟨false,7949⟩⟩, ⟨⟨true,858⟩,⟨true,809⟩⟩,
        ⟨⟨false,65⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,10⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1637467267482⟩,⟨false,1637672815661⟩⟩, [
        ⟨⟨false,1633119009732⟩,⟨false,1633327958331⟩⟩,
        ⟨⟨true,106260935182⟩,⟨true,106175263948⟩⟩, ⟨⟨false,8667569962⟩,⟨false,8681546811⟩⟩,
        ⟨⟨true,781243531⟩,⟨true,779298978⟩⟩, ⟨⟨false,73974542⟩,⟨false,74237723⟩⟩,
        ⟨⟨true,7307557⟩,⟨true,7272476⟩⟩, ⟨⟨false,732721⟩,⟨false,737389⟩⟩,
        ⟨⟨true,75825⟩,⟨true,75151⟩⟩, ⟨⟨false,7789⟩,⟨false,7948⟩⟩, ⟨⟨true,887⟩,⟨true,786⟩⟩,
        ⟨⟨false,49⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,27⟩⟩], [
        ⟨⟨false,1637467267482⟩,⟨false,1637672815661⟩⟩,
        ⟨⟨true,106652178785⟩,⟨true,106566117106⟩⟩, ⟨⟨false,8704676788⟩,⟨false,8718730184⟩⟩,
        ⟨⟨true,784903983⟩,⟨true,782947446⟩⟩, ⟨⟨false,74342188⟩,⟨false,74607095⟩⟩,
        ⟨⟨true,7345522⟩,⟨true,7310204⟩⟩, ⟨⟨false,736646⟩,⟨false,741347⟩⟩,
        ⟨⟨true,76241⟩,⟨true,75565⟩⟩, ⟨⟨false,7833⟩,⟨false,7990⟩⟩, ⟨⟨true,890⟩,⟨true,793⟩⟩,
        ⟨⟨false,49⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,26⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2072291356818⟩,⟨false,2072538417945⟩⟩, [
        ⟨⟨false,2067729531792⟩,⟨false,2067980095325⟩⟩,
        ⟨⟨true,94768113584⟩,⟨true,94660186030⟩⟩, ⟨⟨false,9093721877⟩,⟨false,9109045078⟩⟩,
        ⟨⟨true,763154585⟩,⟨true,761106165⟩⟩, ⟨⟨false,74800499⟩,⟨false,75071289⟩⟩,
        ⟨⟨true,7268108⟩,⟨true,7232455⟩⟩, ⟨⟨false,734645⟩,⟨false,739391⟩⟩,
        ⟨⟨true,75747⟩,⟨true,75025⟩⟩, ⟨⟨false,7776⟩,⟨false,7983⟩⟩, ⟨⟨true,903⟩,⟨true,754⟩⟩,
        ⟨⟨false,33⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,59⟩⟩], [
        ⟨⟨false,2072291356818⟩,⟨false,2072538417945⟩⟩,
        ⟨⟨true,95150264224⟩,⟨true,95041981346⟩⟩, ⟨⟨false,9131242874⟩,⟨false,9146644536⟩⟩,
        ⟨⟨true,766795242⟩,⟨true,764734674⟩⟩, ⟨⟨false,75169121⟩,⟨false,75441650⟩⟩,
        ⟨⟨true,7306025⟩,⟨true,7270132⟩⟩, ⟨⟨false,738576⟩,⟨false,743352⟩⟩,
        ⟨⟨true,76163⟩,⟨true,75438⟩⟩, ⟨⟨false,7820⟩,⟨false,8025⟩⟩, ⟨⟨true,906⟩,⟨true,761⟩⟩,
        ⟨⟨false,33⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,58⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2320787262224⟩,⟨false,2321093607466⟩⟩, [
        ⟨⟨false,2315297665456⟩,⟨false,2315608182166⟩⟩,
        ⟨⟨true,73777529633⟩,⟨true,73654391821⟩⟩, ⟨⟨false,10943625927⟩,⟨false,10960899096⟩⟩,
        ⟨⟨true,594165913⟩,⟨true,591871733⟩⟩, ⟨⟨false,90738175⟩,⟨false,91046218⟩⟩,
        ⟨⟨true,5722663⟩,⟨true,5681648⟩⟩, ⟨⟨false,888064⟩,⟨false,893572⟩⟩,
        ⟨⟨true,60229⟩,⟨true,59374⟩⟩, ⟨⟨false,9357⟩,⟨false,9615⟩⟩, ⟨⟨true,761⟩,⟨true,563⟩⟩,
        ⟨⟨false,29⟩,⟨false,223⟩⟩, ⟨⟨true,102⟩,⟨false,91⟩⟩], [
        ⟨⟨false,2320787262224⟩,⟨false,2321093607466⟩⟩,
        ⟨⟨true,74074914409⟩,⟨true,73951453799⟩⟩, ⟨⟨false,10989146652⟩,⟨false,11006493639⟩⟩,
        ⟨⟨true,597030961⟩,⟨true,594723821⟩⟩, ⟨⟨false,91183788⟩,⟨false,91493788⟩⟩,
        ⟨⟨true,5752782⟩,⟨true,5711497⟩⟩, ⟨⟨false,892796⟩,⟨false,898341⟩⟩,
        ⟨⟨true,60561⟩,⟨true,59705⟩⟩, ⟨⟨false,9408⟩,⟨false,9667⟩⟩, ⟨⟨true,763⟩,⟨true,568⟩⟩,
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
    ⟨true, ⟨⟨false,2004800012976⟩,⟨false,2005468791090⟩⟩, [
        ⟨⟨false,1996107822466⟩,⟨false,1996772197142⟩⟩,
        ⟨⟨true,183297902025⟩,⟨true,183119771453⟩⟩,
        ⟨⟨false,17330788949⟩,⟨false,17362641949⟩⟩, ⟨⟨true,1690012834⟩,⟨true,1685112621⟩⟩,
        ⟨⟨false,167636719⟩,⟨false,168336541⟩⟩, ⟨⟨true,17093609⟩,⟨true,16997730⟩⟩,
        ⟨⟨false,1750910⟩,⟨false,1763740⟩⟩, ⟨⟨true,184425⟩,⟨true,182711⟩⟩,
        ⟨⟨false,19259⟩,⟨false,19512⟩⟩, ⟨⟨true,2100⟩,⟨true,2033⟩⟩,
        ⟨⟨false,197⟩,⟨false,248⟩⟩, ⟨⟨true,52⟩,⟨true,2⟩⟩], [
        ⟨⟨false,2004800012976⟩,⟨false,2005468791090⟩⟩,
        ⟨⟨true,184144468558⟩,⟨true,183965036471⟩⟩,
        ⟨⟨false,17414886658⟩,⟨false,17446970970⟩⟩, ⟨⟨true,1698576316⟩,⟨true,1693640785⟩⟩,
        ⟨⟨false,168515291⟩,⟨false,169220148⟩⟩, ⟨⟨true,17186000⟩,⟨true,17089424⟩⟩,
        ⟨⟨false,1760582⟩,⟨false,1773509⟩⟩, ⟨⟨true,185470⟩,⟨true,183742⟩⟩,
        ⟨⟨false,19369⟩,⟨false,19624⟩⟩, ⟨⟨true,2115⟩,⟨true,2044⟩⟩,
        ⟨⟨false,199⟩,⟨false,248⟩⟩, ⟨⟨true,52⟩,⟨true,3⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,2894728294234⟩,⟨false,2895649337986⟩⟩, [
        ⟨⟨false,2885392613570⟩,⟨false,2886308113858⟩⟩,
        ⟨⟨true,213821234354⟩,⟨true,213577755318⟩⟩,
        ⟨⟨false,18615004184⟩,⟨false,18653219967⟩⟩, ⟨⟨true,1749762868⟩,⟨true,1744371513⟩⟩,
        ⟨⟨false,170512663⟩,⟨false,171248423⟩⟩, ⟨⟨true,17240350⟩,⟨true,17141889⟩⟩,
        ⟨⟨false,1758286⟩,⟨false,1771331⟩⟩, ⟨⟨true,184846⟩,⟨true,183078⟩⟩,
        ⟨⟨false,19260⟩,⟨false,19561⟩⟩, ⟨⟨true,2132⟩,⟨true,2017⟩⟩,
        ⟨⟨false,181⟩,⟨false,280⟩⟩, ⟨⟨true,84⟩,⟨false,14⟩⟩], [
        ⟨⟨false,2894728294234⟩,⟨false,2895649337986⟩⟩,
        ⟨⟨true,214697643862⟩,⟨true,214452718174⟩⟩,
        ⟨⟨false,18700543504⟩,⟨false,18739003158⟩⟩, ⟨⟨true,1758399608⟩,⟨true,1752971969⟩⟩,
        ⟨⟨false,171394944⟩,⟨false,172135808⟩⟩, ⟨⟨true,17332940⟩,⟨true,17233775⟩⟩,
        ⟨⟨false,1767968⟩,⟨false,1781111⟩⟩, ⟨⟨true,185891⟩,⟨true,184110⟩⟩,
        ⟨⟨false,19370⟩,⟨false,19673⟩⟩, ⟨⟨true,2147⟩,⟨true,2028⟩⟩,
        ⟨⟨false,183⟩,⟨false,280⟩⟩, ⟨⟨true,84⟩,⟨false,13⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,3245617509718⟩,⟨false,3246658099196⟩⟩, [
        ⟨⟨false,3236132419113⟩,⟨false,3237167633999⟩⟩,
        ⟨⟨true,205422312060⟩,⟨true,205156399459⟩⟩,
        ⟨⟨false,18913014993⟩,⟨false,18952232868⟩⟩, ⟨⟨true,1737430163⟩,⟨true,1731973209⟩⟩,
        ⟨⟨false,171066827⟩,⟨false,171807399⟩⟩, ⟨⟨true,17214165⟩,⟨true,17115329⟩⟩,
        ⟨⟨false,1759550⟩,⟨false,1772658⟩⟩, ⟨⟨true,184800⟩,⟨true,182984⟩⟩,
        ⟨⟨false,19245⟩,⟨false,19594⟩⟩, ⟨⟨true,2148⟩,⟨true,1985⟩⟩,
        ⟨⟨false,165⟩,⟨false,312⟩⟩, ⟨⟨true,100⟩,⟨false,46⟩⟩], [
        ⟨⟨false,3245617509718⟩,⟨false,3246658099196⟩⟩,
        ⟨⟨true,206292525186⟩,⟨true,206025186607⟩⟩,
        ⟨⟨false,18998833099⟩,⟨false,19038294168⟩⟩, ⟨⟨true,1746053751⟩,⟨true,1740560431⟩⟩,
        ⟨⟨false,171949750⟩,⟨false,172695436⟩⟩, ⟨⟨true,17306724⟩,⟨true,17207182⟩⟩,
        ⟨⟨false,1769234⟩,⟨false,1782438⟩⟩, ⟨⟨true,185845⟩,⟨true,184016⟩⟩,
        ⟨⟨false,19355⟩,⟨false,19706⟩⟩, ⟨⟨true,2163⟩,⟨true,1996⟩⟩,
        ⟨⟨false,167⟩,⟨false,312⟩⟩, ⟨⟨true,100⟩,⟨false,45⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,3368503539116⟩,⟨false,3369610869834⟩⟩, [
        ⟨⟨false,3358578753589⟩,⟨false,3359681096664⟩⟩,
        ⟨⟨true,195264982313⟩,⟨true,194991686385⟩⟩,
        ⟨⟨false,19789628753⟩,⟨false,19829965372⟩⟩, ⟨⟨true,1658821953⟩,⟨true,1653240269⟩⟩,
        ⟨⟨false,178366977⟩,⟨false,179122768⟩⟩, ⟨⟨true,16514964⟩,⟨true,16413971⟩⟩,
        ⟨⟨false,1828315⟩,⟨false,1841752⟩⟩, ⟨⟨true,177895⟩,⟨true,176009⟩⟩,
        ⟨⟨false,19934⟩,⟨false,20332⟩⟩, ⟨⟨true,2098⟩,⟨true,1886⟩⟩,
        ⟨⟨false,152⟩,⟨false,347⟩⟩, ⟨⟨true,116⟩,⟨false,78⟩⟩], [
        ⟨⟨false,3368503539116⟩,⟨false,3369610869834⟩⟩,
        ⟨⟨true,196095769333⟩,⟨true,195821053717⟩⟩,
        ⟨⟨false,19879109615⟩,⟨false,19919688933⟩⟩, ⟨⟨true,1667094513⟩,⟨true,1661476503⟩⟩,
        ⟨⟨false,179284435⟩,⟨false,180045377⟩⟩, ⟨⟨true,16604051⟩,⟨true,16502337⟩⟩,
        ⟨⟨false,1838356⟩,⟨false,1851888⟩⟩, ⟨⟨true,178905⟩,⟨true,177000⟩⟩,
        ⟨⟨false,20047⟩,⟨false,20447⟩⟩, ⟨⟨true,2111⟩,⟨true,1896⟩⟩,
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
        (hz : (⟨⟨false,944892805120⟩,⟨false,953482739712⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 1 bands d0 d1 θ :=
    enclose (p := 1) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,944892805120⟩,⟨false,953482739712⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z82B0
