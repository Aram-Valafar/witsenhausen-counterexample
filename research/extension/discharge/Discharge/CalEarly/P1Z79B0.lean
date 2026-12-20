import Discharge.CalEarly.P1Z79D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z79B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P1Z79D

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

private def midA : Iv := ⟨⟨false,7458372044764⟩,⟨false,7460003079257⟩⟩
private def halfA : Iv := ⟨⟨false,3668367019420⟩,⟨false,3668386992529⟩⟩
private def midB : Iv := ⟨⟨false,14928890543542⟩,⟨false,14930580704711⟩⟩
private def halfB : Iv := ⟨⟨false,3802151479353⟩,⟨false,3802190632929⟩⟩
private def midDiff : Iv := ⟨⟨true,7470577625456⟩,⟨true,7470518498777⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3711004475643⟩,⟨true,3710970563974⟩⟩,
    ⟨⟨false,128648342463⟩,⟨false,128648389295⟩⟩, ⟨⟨false,447398216⟩,⟨false,447490339⟩⟩,
    ⟨⟨true,20118733⟩,⟨true,20117708⟩⟩, ⟨⟨true,494990⟩,⟨true,494899⟩⟩,
    ⟨⟨false,23542⟩,⟨false,23549⟩⟩, ⟨⟨false,539⟩,⟨false,543⟩⟩, ⟨⟨true,15⟩,⟨true,13⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3710971583072⟩,⟨false,3711003470370⟩⟩,
    ⟨⟨false,129453543015⟩,⟨false,129453896915⟩⟩, ⟨⟨false,829871421⟩,⟨false,829951174⟩⟩,
    ⟨⟨true,15601710⟩,⟨true,15600868⟩⟩, ⟨⟨true,780818⟩,⟨true,780762⟩⟩,
    ⟨⟨false,14796⟩,⟨false,14801⟩⟩, ⟨⟨false,825⟩,⟨false,829⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,955230558822⟩,⟨false,955388456828⟩⟩, [
        ⟨⟨false,951318841792⟩,⟨false,951480526583⟩⟩,
        ⟨⟨true,84718907491⟩,⟨true,84666614369⟩⟩, ⟨⟨false,7796396046⟩,⟨false,7806743076⟩⟩,
        ⟨⟨true,741582410⟩,⟨true,739920025⟩⟩, ⟨⟨false,72069745⟩,⟨false,72312050⟩⟩,
        ⟨⟨true,7208556⟩,⟨true,7175027⟩⟩, ⟨⟨false,727433⟩,⟨false,731960⟩⟩,
        ⟨⟨true,75480⟩,⟨true,74854⟩⟩, ⟨⟨false,7787⟩,⟨false,7894⟩⟩, ⟨⟨true,855⟩,⟨true,801⟩⟩,
        ⟨⟨false,64⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,11⟩⟩], [
        ⟨⟨false,955230558822⟩,⟨false,955388456828⟩⟩,
        ⟨⟨true,85090341714⟩,⟨true,85037732323⟩⟩, ⟨⟨false,7832548036⟩,⟨false,7842964718⟩⟩,
        ⟨⟨true,745193435⟩,⟨true,743519620⟩⟩, ⟨⟨false,72434734⟩,⟨false,72678719⟩⟩,
        ⟨⟨true,7246362⟩,⟨true,7212596⟩⟩, ⟨⟨false,731348⟩,⟨false,735904⟩⟩,
        ⟨⟨true,75896⟩,⟨true,75271⟩⟩, ⟨⟨false,7832⟩,⟨false,7943⟩⟩, ⟨⟨true,858⟩,⟨true,807⟩⟩,
        ⟨⟨false,65⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,10⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1636369251402⟩,⟨false,1636574590323⟩⟩, [
        ⟨⟨false,1632025042399⟩,⟨false,1632233776323⟩⟩,
        ⟨⟨true,106170952873⟩,⟨true,106085602942⟩⟩, ⟨⟨false,8659519016⟩,⟨false,8673451264⟩⟩,
        ⟨⟨true,780474854⟩,⟨true,778536096⟩⟩, ⟨⟨false,73899687⟩,⟨false,74162138⟩⟩,
        ⟨⟨true,7299932⟩,⟨true,7264953⟩⟩, ⟨⟨false,731949⟩,⟨false,736612⟩⟩,
        ⟨⟨true,75743⟩,⟨true,75068⟩⟩, ⟨⟨false,7780⟩,⟨false,7935⟩⟩, ⟨⟨true,887⟩,⟨true,785⟩⟩,
        ⟨⟨false,48⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,27⟩⟩], [
        ⟨⟨false,1636369251402⟩,⟨false,1636574590323⟩⟩,
        ⟨⟨true,106561812580⟩,⟨true,106476072321⟩⟩, ⟨⟨false,8696588190⟩,⟨false,8710596881⟩⟩,
        ⟨⟨true,784131498⟩,⟨true,782180782⟩⟩, ⟨⟨false,74266949⟩,⟨false,74531119⟩⟩,
        ⟨⟨true,7337858⟩,⟨true,7302637⟩⟩, ⟨⟨false,735870⟩,⟨false,740562⟩⟩,
        ⟨⟨true,76159⟩,⟨true,75486⟩⟩, ⟨⟨false,7825⟩,⟨false,7984⟩⟩, ⟨⟨true,890⟩,⟨true,791⟩⟩,
        ⟨⟨false,49⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,26⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2071315121919⟩,⟨false,2071561897001⟩⟩, [
        ⟨⟨false,2066757247596⟩,⟨false,2067007518040⟩⟩,
        ⟨⟨true,94673450348⟩,⟨true,94565901865⟩⟩, ⟨⟨false,9085869639⟩,⟨false,9101146052⟩⟩,
        ⟨⟨true,762376808⟩,⟨true,760334283⟩⟩, ⟨⟨false,74726080⟩,⟨false,74996136⟩⟩,
        ⟨⟨true,7260462⟩,⟨true,7224912⟩⟩, ⟨⟨false,733877⟩,⟨false,738614⟩⟩,
        ⟨⟨true,75665⟩,⟨true,74942⟩⟩, ⟨⟨false,7767⟩,⟨false,7970⟩⟩, ⟨⟨true,903⟩,⟨true,753⟩⟩,
        ⟨⟨false,32⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,59⟩⟩], [
        ⟨⟨false,2071315121919⟩,⟨false,2071561897001⟩⟩,
        ⟨⟨true,95055212563⟩,⟨true,94947308878⟩⟩, ⟨⟨false,9123353200⟩,⟨false,9138707969⟩⟩,
        ⟨⟨true,766013642⟩,⟨true,763958996⟩⟩, ⟨⟨false,75094319⟩,⟨false,75366107⟩⟩,
        ⟨⟨true,7298339⟩,⟨true,7262546⟩⟩, ⟨⟨false,737800⟩,⟨false,742568⟩⟩,
        ⟨⟨true,76081⟩,⟨true,75359⟩⟩, ⟨⟨false,7812⟩,⟨false,8019⟩⟩, ⟨⟨true,906⟩,⟨true,759⟩⟩,
        ⟨⟨false,33⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,58⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2320032325731⟩,⟨false,2320338371470⟩⟩, [
        ⟨⟨false,2314545797349⟩,⟨false,2314856005162⟩⟩,
        ⟨⟨true,73663487787⟩,⟨true,73540748997⟩⟩, ⟨⟨false,10937538789⟩,⟨false,10954760920⟩⟩,
        ⟨⟨true,593222290⟩,⟨true,590934462⟩⟩, ⟨⟨false,90679769⟩,⟨false,90987034⟩⟩,
        ⟨⟨true,5713435⟩,⟨true,5672525⟩⟩, ⟨⟨false,887451⟩,⟨false,892954⟩⟩,
        ⟨⟨true,60129⟩,⟨true,59273⟩⟩, ⟨⟨false,9351⟩,⟨false,9604⟩⟩, ⟨⟨true,761⟩,⟨true,562⟩⟩,
        ⟨⟨false,28⟩,⟨false,223⟩⟩, ⟨⟨true,102⟩,⟨false,91⟩⟩], [
        ⟨⟨false,2320032325731⟩,⟨false,2320338371470⟩⟩,
        ⟨⟨true,73960401158⟩,⟨true,73837339640⟩⟩, ⟨⟨false,10983030098⟩,⟨false,11000325937⟩⟩,
        ⟨⟨true,596082723⟩,⟨true,593781962⟩⟩, ⟨⟨false,91125081⟩,⟨false,91434292⟩⟩,
        ⟨⟨true,5743507⟩,⟨true,5702323⟩⟩, ⟨⟨false,892180⟩,⟨false,897717⟩⟩,
        ⟨⟨true,60463⟩,⟨true,59608⟩⟩, ⟨⟨false,9402⟩,⟨false,9661⟩⟩, ⟨⟨true,762⟩,⟨true,566⟩⟩,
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
    ⟨true, ⟨⟨false,2002659083451⟩,⟨false,2003326380035⟩⟩, [
        ⟨⟨false,1993976993625⟩,⟨false,1994639894734⟩⟩,
        ⟨⟨true,183093078660⟩,⟨true,182915312104⟩⟩,
        ⟨⟨false,17310662305⟩,⟨false,17342454251⟩⟩, ⟨⟨true,1687978892⟩,⟨true,1683087701⟩⟩,
        ⟨⟨false,167429223⟩,⟨false,168127792⟩⟩, ⟨⟨true,17071853⟩,⟨true,16976140⟩⟩,
        ⟨⟨false,1748634⟩,⟨false,1761443⟩⟩, ⟨⟨true,184179⟩,⟨true,182468⟩⟩,
        ⟨⟨false,19233⟩,⟨false,19485⟩⟩, ⟨⟨true,2097⟩,⟨true,2028⟩⟩,
        ⟨⟨false,197⟩,⟨false,247⟩⟩, ⟨⟨true,52⟩,⟨true,2⟩⟩], [
        ⟨⟨false,2002659083451⟩,⟨false,2003326380035⟩⟩,
        ⟨⟨true,183938626651⟩,⟨true,183759560801⟩⟩,
        ⟨⟨false,17394655868⟩,⟨false,17426678726⟩⟩, ⟨⟨true,1696531474⟩,⟨true,1691605024⟩⟩,
        ⟨⟨false,168306658⟩,⟨false,169010248⟩⟩, ⟨⟨true,17164118⟩,⟨true,17067716⟩⟩,
        ⟨⟨false,1758297⟩,⟨false,1771196⟩⟩, ⟨⟨true,185221⟩,⟨true,183501⟩⟩,
        ⟨⟨false,19343⟩,⟨false,19598⟩⟩, ⟨⟨true,2112⟩,⟨true,2041⟩⟩,
        ⟨⟨false,199⟩,⟨false,248⟩⟩, ⟨⟨true,52⟩,⟨true,3⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,2892236128805⟩,⟨false,2893155217269⟩⟩, [
        ⟨⟨false,2882910923820⟩,⟨false,2883824477517⟩⟩,
        ⟨⟨true,213600678819⟩,⟨true,213357649341⟩⟩,
        ⟨⟨false,18594130784⟩,⟨false,18632278605⟩⟩, ⟨⟨true,1747691076⟩,⟨true,1742309257⟩⟩,
        ⟨⟨false,170303243⟩,⟨false,171037710⟩⟩, ⟨⟨true,17218492⟩,⟨true,17120196⟩⟩,
        ⟨⟨false,1756006⟩,⟨false,1769029⟩⟩, ⟨⟨true,184599⟩,⟨true,182835⟩⟩,
        ⟨⟨false,19234⟩,⟨false,19534⟩⟩, ⟨⟨true,2129⟩,⟨true,2012⟩⟩,
        ⟨⟨false,181⟩,⟨false,279⟩⟩, ⟨⟨true,84⟩,⟨false,14⟩⟩], [
        ⟨⟨false,2892236128805⟩,⟨false,2893155217269⟩⟩,
        ⟨⟨true,214476050916⟩,⟨true,214231577130⟩⟩,
        ⟨⟨false,18679564998⟩,⟨false,18717956269⟩⟩, ⟨⟨true,1756316862⟩,⟨true,1750898824⟩⟩,
        ⟨⟨false,171184383⟩,⟨false,171923947⟩⟩, ⟨⟨true,17310954⟩,⟨true,17211964⟩⟩,
        ⟨⟨false,1765678⟩,⟨false,1778790⟩⟩, ⟨⟨true,185642⟩,⟨true,183868⟩⟩,
        ⟨⟨false,19344⟩,⟨false,19647⟩⟩, ⟨⟨true,2144⟩,⟨true,2025⟩⟩,
        ⟨⟨false,183⟩,⟨false,280⟩⟩, ⟨⟨true,84⟩,⟨false,13⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,3243228356857⟩,⟨false,3244266861054⟩⟩, [
        ⟨⟨false,3233753669347⟩,⟨false,3234786807376⟩⟩,
        ⟨⟨true,205198140132⟩,⟨true,204932685870⟩⟩,
        ⟨⟨false,18892287061⟩,⟨false,18931436786⟩⟩, ⟨⟨true,1735351987⟩,⟨true,1729904553⟩⟩,
        ⟨⟨false,170857704⟩,⟨false,171596983⟩⟩, ⟨⟨true,17192294⟩,⟨true,17093621⟩⟩,
        ⟨⟨false,1757271⟩,⟨false,1770356⟩⟩, ⟨⟨true,184553⟩,⟨true,182741⟩⟩,
        ⟨⟨false,19219⟩,⟨false,19567⟩⟩, ⟨⟨true,2145⟩,⟨true,1980⟩⟩,
        ⟨⟨false,165⟩,⟨false,311⟩⟩, ⟨⟨true,100⟩,⟨false,46⟩⟩], [
        ⟨⟨false,3243228356857⟩,⟨false,3244266861054⟩⟩,
        ⟨⟨true,206067312645⟩,⟨true,205800434758⟩⟩,
        ⟨⟨false,18978000209⟩,⟨false,19017392700⟩⟩, ⟨⟨true,1743964615⟩,⟨true,1738480877⟩⟩,
        ⟨⟨false,171739487⟩,⟨false,172483872⟩⟩, ⟨⟨true,17284724⟩,⟨true,17185354⟩⟩,
        ⟨⟨false,1766944⟩,⟨false,1780119⟩⟩, ⟨⟨true,185596⟩,⟨true,183774⟩⟩,
        ⟨⟨false,19329⟩,⟨false,19680⟩⟩, ⟨⟨true,2160⟩,⟨true,1993⟩⟩,
        ⟨⟨false,167⟩,⟨false,312⟩⟩, ⟨⟨true,100⟩,⟨false,45⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,3366236894119⟩,⟨false,3367342136296⟩⟩, [
        ⟨⟨false,3356322053030⟩,⟨false,3357422316061⟩⟩,
        ⟨⟨true,195030444394⟩,⟨true,194757602272⟩⟩,
        ⟨⟨false,19769815883⟩,⟨false,19810084763⟩⟩, ⟨⟨true,1656660096⟩,⟨true,1651087904⟩⟩,
        ⟨⟨false,178165745⟩,⟨false,178920253⟩⟩, ⟨⟨true,16492330⟩,⟨true,16391497⟩⟩,
        ⟨⟨false,1826114⟩,⟨false,1839525⟩⟩, ⟨⟨true,177643⟩,⟨true,175757⟩⟩,
        ⟨⟨false,19909⟩,⟨false,20305⟩⟩, ⟨⟨true,2095⟩,⟨true,1881⟩⟩,
        ⟨⟨false,152⟩,⟨false,346⟩⟩, ⟨⟨true,116⟩,⟨false,78⟩⟩], [
        ⟨⟨false,3366236894119⟩,⟨false,3367342136296⟩⟩,
        ⟨⟨true,195860148855⟩,⟨true,195585889403⟩⟩,
        ⟨⟨false,19859195747⟩,⟨false,19899706895⟩⟩, ⟨⟨true,1664921314⟩,⟨true,1659312850⟩⟩,
        ⟨⟨false,179082103⟩,⟨false,179841752⟩⟩, ⟨⟨true,16581284⟩,⟨true,16479738⟩⟩,
        ⟨⟨false,1836145⟩,⟨false,1849645⟩⟩, ⟨⟨true,178648⟩,⟨true,176751⟩⟩,
        ⟨⟨false,20021⟩,⟨false,20421⟩⟩, ⟨⟨true,2108⟩,⟨true,1893⟩⟩,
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
        (hz : (⟨⟨false,893353197568⟩,⟨false,901943132160⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 1 bands d0 d1 θ :=
    enclose (p := 1) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,893353197568⟩,⟨false,901943132160⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z79B0
