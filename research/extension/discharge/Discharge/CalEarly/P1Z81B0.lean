import Discharge.CalEarly.P1Z81D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z81B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P1Z81D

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

private def midA : Iv := ⟨⟨false,7464896233800⟩,⟨false,7466527302931⟩⟩
private def halfA : Iv := ⟨⟨false,3668446937166⟩,⟨false,3668466927740⟩⟩
private def midB : Iv := ⟨⟨false,14935651282631⟩,⟨false,14937341512202⟩⟩
private def halfB : Iv := ⟨⟨false,3802308111658⟩,⟨false,3802347281536⟩⟩
private def midDiff : Iv := ⟨⟨true,7470814209274⟩,⟨true,7470755048828⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3711132122620⟩,⟨true,3711098117129⟩⟩,
    ⟨⟨false,128648529908⟩,⟨false,128648576891⟩⟩, ⟨⟨false,447764070⟩,⟨false,447856206⟩⟩,
    ⟨⟨true,20114659⟩,⟨true,20113635⟩⟩, ⟨⟨true,495326⟩,⟨true,495234⟩⟩,
    ⟨⟨false,23533⟩,⟨false,23540⟩⟩, ⟨⟨false,539⟩,⟨false,543⟩⟩, ⟨⟨true,15⟩,⟨true,13⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3711099174646⟩,⟨false,3711131078923⟩⟩,
    ⟨⟨false,129454959094⟩,⟨false,129455313368⟩⟩, ⟨⟨false,830188977⟩,⟨false,830268737⟩⟩,
    ⟨⟨true,15598486⟩,⟨true,15597642⟩⟩, ⟨⟨true,781025⟩,⟨true,780967⟩⟩,
    ⟨⟨false,14791⟩,⟨false,14796⟩⟩, ⟨⟨false,825⟩,⟨false,829⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,955815813852⟩,⟨false,955973765252⟩⟩, [
        ⟨⟨false,951901538187⟩,⟨false,952063278548⟩⟩,
        ⟨⟨true,84772708270⟩,⟨true,84720279378⟩⟩, ⟨⟨false,7801486579⟩,⟨false,7811857933⟩⟩,
        ⟨⟨true,742081221⟩,⟨true,740415324⟩⟩, ⟨⟨false,72118985⟩,⟨false,72361755⟩⟩,
        ⟨⟨true,7213602⟩,⟨true,7180011⟩⟩, ⟨⟨false,727946⟩,⟨false,732475⟩⟩,
        ⟨⟨true,75534⟩,⟨true,74906⟩⟩, ⟨⟨false,7793⟩,⟨false,7902⟩⟩, ⟨⟨true,855⟩,⟨true,802⟩⟩,
        ⟨⟨false,65⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,11⟩⟩], [
        ⟨⟨false,955815813852⟩,⟨false,955973765252⟩⟩,
        ⟨⟨true,85144391686⟩,⟨true,85091646450⟩⟩, ⟨⟨false,7837663333⟩,⟨false,7848104411⟩⟩,
        ⟨⟨true,745694764⟩,⟨true,744017424⟩⟩, ⟨⟨false,72484234⟩,⟨false,72728682⟩⟩,
        ⟨⟨true,7251432⟩,⟨true,7217609⟩⟩, ⟨⟨false,731864⟩,⟨false,736426⟩⟩,
        ⟨⟨true,75951⟩,⟨true,75323⟩⟩, ⟨⟨false,7836⟩,⟨false,7946⟩⟩, ⟨⟨true,858⟩,⟨true,809⟩⟩,
        ⟨⟨false,65⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,10⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1637101144968⟩,⟨false,1637306623399⟩⟩, [
        ⟨⟨false,1632754237291⟩,⟨false,1632963114345⟩⟩,
        ⟨⟨true,106230930534⟩,⟨true,106145366450⟩⟩, ⟨⟨false,8664885319⟩,⟨false,8678847287⟩⟩,
        ⟨⟨true,780987208⟩,⟨true,779044584⟩⟩, ⟨⟨false,73949580⟩,⟨false,74212519⟩⟩,
        ⟨⟨true,7305016⟩,⟨true,7269967⟩⟩, ⟨⟨false,732463⟩,⟨false,737129⟩⟩,
        ⟨⟨true,75797⟩,⟨true,75120⟩⟩, ⟨⟨false,7786⟩,⟨false,7943⟩⟩, ⟨⟨true,887⟩,⟨true,786⟩⟩,
        ⟨⟨false,49⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,27⟩⟩], [
        ⟨⟨false,1637101144968⟩,⟨false,1637306623399⟩⟩,
        ⟨⟨true,106622046121⟩,⟨true,106536091636⟩⟩, ⟨⟨false,8701979583⟩,⟨false,8716018078⟩⟩,
        ⟨⟨true,784646393⟩,⟨true,782691791⟩⟩, ⟨⟨false,74317106⟩,⟨false,74581759⟩⟩,
        ⟨⟨true,7342963⟩,⟨true,7307684⟩⟩, ⟨⟨false,736387⟩,⟨false,741085⟩⟩,
        ⟨⟨true,76214⟩,⟨true,75538⟩⟩, ⟨⟨false,7829⟩,⟨false,7987⟩⟩, ⟨⟨true,890⟩,⟨true,793⟩⟩,
        ⟨⟨false,49⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,26⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2071965824548⟩,⟨false,2072212790316⟩⟩, [
        ⟨⟨false,2067405316923⟩,⟨false,2067655782751⟩⟩,
        ⟨⟨true,94736548807⟩,⟨true,94628747661⟩⟩, ⟨⟨false,9091103464⟩,⟨false,9106411051⟩⟩,
        ⟨⟨true,762895230⟩,⟨true,760848769⟩⟩, ⟨⟨false,74775680⟩,⟨false,75046230⟩⟩,
        ⟨⟨true,7265561⟩,⟨true,7229940⟩⟩, ⟨⟨false,734388⟩,⟨false,739131⟩⟩,
        ⟨⟨true,75719⟩,⟨true,74994⟩⟩, ⟨⟨false,7773⟩,⟨false,7978⟩⟩, ⟨⟨true,903⟩,⟨true,754⟩⟩,
        ⟨⟨false,33⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,59⟩⟩], [
        ⟨⟨false,2071965824548⟩,⟨false,2072212790316⟩⟩,
        ⟨⟨true,95118569923⟩,⟨true,95010413494⟩⟩, ⟨⟨false,9128611967⟩,⟨false,9143998002⟩⟩,
        ⟨⟨true,766534615⟩,⟨true,764476013⟩⟩, ⟨⟨false,75144184⟩,⟨false,75416460⟩⟩,
        ⟨⟨true,7303459⟩,⟨true,7267606⟩⟩, ⟨⟨false,738317⟩,⟨false,743091⟩⟩,
        ⟨⟨true,76136⟩,⟨true,75411⟩⟩, ⟨⟨false,7816⟩,⟨false,8022⟩⟩, ⟨⟨true,906⟩,⟨true,761⟩⟩,
        ⟨⟨false,33⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,58⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2320535476730⟩,⟨false,2320841722125⟩⟩, [
        ⟨⟨false,2315046903340⟩,⟨false,2315357317076⟩⟩,
        ⟨⟨true,73739507103⟩,⟨true,73616502345⟩⟩, ⟨⟨false,10941595712⟩,⟨false,10958851850⟩⟩,
        ⟨⟨true,593851293⟩,⟨true,591559224⟩⟩, ⟨⟨false,90718692⟩,⟨false,91026478⟩⟩,
        ⟨⟨true,5719591⟩,⟨true,5678607⟩⟩, ⟨⟨false,887860⟩,⟨false,893367⟩⟩,
        ⟨⟨true,60195⟩,⟨true,59338⟩⟩, ⟨⟨false,9355⟩,⟨false,9610⟩⟩, ⟨⟨true,761⟩,⟨true,563⟩⟩,
        ⟨⟨false,29⟩,⟨false,223⟩⟩, ⟨⟨true,102⟩,⟨false,91⟩⟩], [
        ⟨⟨false,2320535476730⟩,⟨false,2320841722125⟩⟩,
        ⟨⟨true,74036734705⟩,⟨true,73913407169⟩⟩, ⟨⟨false,10987106615⟩,⟨false,11004436556⟩⟩,
        ⟨⟨true,596714805⟩,⟨true,594409783⟩⟩, ⟨⟨false,91164215⟩,⟨false,91473946⟩⟩,
        ⟨⟨true,5749684⟩,⟨true,5708443⟩⟩, ⟨⟨false,892587⟩,⟨false,898134⟩⟩,
        ⟨⟨true,60528⟩,⟨true,59672⟩⟩, ⟨⟨false,9404⟩,⟨false,9664⟩⟩, ⟨⟨true,763⟩,⟨true,568⟩⟩,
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
    ⟨true, ⟨⟨false,2004086056977⟩,⟨false,2004754340862⟩⟩, [
        ⟨⟨false,1995397234977⟩,⟨false,1996061118074⟩⟩,
        ⟨⟨true,183229596158⟩,⟨true,183051587009⟩⟩,
        ⟨⟨false,17324076850⟩,⟨false,17355909490⟩⟩, ⟨⟨true,1689334516⟩,⟨true,1684437311⟩⟩,
        ⟨⟨false,167567518⟩,⟨false,168266922⟩⟩, ⟨⟨true,17086355⟩,⟨true,16990527⟩⟩,
        ⟨⟨false,1750147⟩,⟨false,1762976⟩⟩, ⟨⟨true,184345⟩,⟨true,182629⟩⟩,
        ⟨⟨false,19251⟩,⟨false,19503⟩⟩, ⟨⟨true,2100⟩,⟨true,2031⟩⟩,
        ⟨⟨false,197⟩,⟨false,247⟩⟩, ⟨⟨true,52⟩,⟨true,2⟩⟩], [
        ⟨⟨false,2004086056977⟩,⟨false,2004754340862⟩⟩,
        ⟨⟨true,184075823005⟩,⟨true,183896513091⟩⟩,
        ⟨⟨false,17408139830⟩,⟨false,17440203639⟩⟩, ⟨⟨true,1697894362⟩,⟨true,1692961861⟩⟩,
        ⟨⟨false,168445715⟩,⟨false,169150143⟩⟩, ⟨⟨true,17178702⟩,⟨true,17082187⟩⟩,
        ⟨⟨false,1759818⟩,⟨false,1772738⟩⟩, ⟨⟨true,185381⟩,⟨true,183663⟩⟩,
        ⟨⟨false,19361⟩,⟨false,19615⟩⟩, ⟨⟨true,2113⟩,⟨true,2043⟩⟩,
        ⟨⟨false,199⟩,⟨false,248⟩⟩, ⟨⟨true,52⟩,⟨true,3⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,2893897232035⟩,⟨false,2894817623557⟩⟩, [
        ⟨⟨false,2884565044937⟩,⟨false,2885479895874⟩⟩,
        ⟨⟨true,213747683017⟩,⟨true,213504353937⟩⟩,
        ⟨⟨false,18608043092⟩,⟨false,18646236217⟩⟩, ⟨⟨true,1749071933⟩,⟨true,1743683754⟩⟩,
        ⟨⟨false,170442819⟩,⟨false,171178151⟩⟩, ⟨⟨true,17233062⟩,⟨true,17134653⟩⟩,
        ⟨⟨false,1757521⟩,⟨false,1770565⟩⟩, ⟨⟨true,184765⟩,⟨true,182996⟩⟩,
        ⟨⟨false,19252⟩,⟨false,19552⟩⟩, ⟨⟨true,2132⟩,⟨true,2015⟩⟩,
        ⟨⟨false,181⟩,⟨false,279⟩⟩, ⟨⟨true,84⟩,⟨false,14⟩⟩], [
        ⟨⟨false,2893897232035⟩,⟨false,2894817623557⟩⟩,
        ⟨⟨true,214623746552⟩,⟨true,214378971600⟩⟩,
        ⟨⟨false,18693547366⟩,⟨false,18731984202⟩⟩, ⟨⟨true,1757705015⟩,⟨true,1752280578⟩⟩,
        ⟨⟨false,171324722⟩,⟨false,172065149⟩⟩, ⟨⟨true,17325609⟩,⟨true,17226504⟩⟩,
        ⟨⟨false,1767204⟩,⟨false,1780338⟩⟩, ⟨⟨true,185802⟩,⟨true,184031⟩⟩,
        ⟨⟨false,19362⟩,⟨false,19664⟩⟩, ⟨⟨true,2145⟩,⟨true,2027⟩⟩,
        ⟨⟨false,183⟩,⟨false,280⟩⟩, ⟨⟨true,84⟩,⟨false,13⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,3244820782728⟩,⟨false,3245860676648⟩⟩, [
        ⟨⟨false,3235339161495⟩,⟨false,3236373683609⟩⟩,
        ⟨⟨true,205347555390⟩,⟨true,205081795674⟩⟩,
        ⟨⟨false,18906102384⟩,⟨false,18945297536⟩⟩, ⟨⟨true,1736737099⟩,⟨true,1731283317⟩⟩,
        ⟨⟨false,170997082⟩,⟨false,171737226⟩⟩, ⟨⟨true,17206872⟩,⟨true,17108086⟩⟩,
        ⟨⟨false,1758786⟩,⟨false,1771892⟩⟩, ⟨⟨true,184719⟩,⟨true,182902⟩⟩,
        ⟨⟨false,19237⟩,⟨false,19585⟩⟩, ⟨⟨true,2148⟩,⟨true,1983⟩⟩,
        ⟨⟨false,165⟩,⟨false,311⟩⟩, ⟨⟨true,100⟩,⟨false,46⟩⟩], [
        ⟨⟨false,3244820782728⟩,⟨false,3245860676648⟩⟩,
        ⟨⟨true,206217421478⟩,⟨true,205950236564⟩⟩,
        ⟨⟨false,18991885495⟩,⟨false,19031323676⟩⟩, ⟨⟨true,1745357028⟩,⟨true,1739866904⟩⟩,
        ⟨⟨false,171879629⟩,⟨false,172624875⟩⟩, ⟨⟨true,17299387⟩,⟨true,17199904⟩⟩,
        ⟨⟨false,1768470⟩,⟨false,1781666⟩⟩, ⟨⟨true,185756⟩,⟨true,183937⟩⟩,
        ⟨⟨false,19347⟩,⟨false,19697⟩⟩, ⟨⟨true,2161⟩,⟨true,1995⟩⟩,
        ⟨⟨false,167⟩,⟨false,312⟩⟩, ⟨⟨true,100⟩,⟨false,45⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,3367747637074⟩,⟨false,3368854271142⟩⟩, [
        ⟨⟨false,3357826168075⟩,⟨false,3358927817315⟩⟩,
        ⟨⟨true,195186771297⟩,⟨true,194913626741⟩⟩,
        ⟨⟨false,19783021074⟩,⟨false,19823335110⟩⟩, ⟨⟨true,1658101005⟩,⟨true,1652522482⟩⟩,
        ⟨⟨false,178299860⟩,⟨false,179055227⟩⟩, ⟨⟨true,16507416⟩,⟨true,16406471⟩⟩,
        ⟨⟨false,1827578⟩,⟨false,1841011⟩⟩, ⟨⟨true,177813⟩,⟨true,175923⟩⟩,
        ⟨⟨false,19926⟩,⟨false,20323⟩⟩, ⟨⟨true,2098⟩,⟨true,1884⟩⟩,
        ⟨⟨false,152⟩,⟨false,346⟩⟩, ⟨⟨true,116⟩,⟨false,78⟩⟩], [
        ⟨⟨false,3367747637074⟩,⟨false,3368854271142⟩⟩,
        ⟨⟨true,196017197298⟩,⟨true,195742633845⟩⟩,
        ⟨⟨false,19872468257⟩,⟨false,19913024831⟩⟩, ⟨⟨true,1666369782⟩,⟨true,1660754950⟩⟩,
        ⟨⟨false,179216956⟩,⟨false,179977460⟩⟩, ⟨⟨true,16596457⟩,⟨true,16494802⟩⟩,
        ⟨⟨false,1837618⟩,⟨false,1851141⟩⟩, ⟨⟨true,178814⟩,⟨true,176920⟩⟩,
        ⟨⟨false,20039⟩,⟨false,20438⟩⟩, ⟨⟨true,2109⟩,⟨true,1895⟩⟩,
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
        (hz : (⟨⟨false,927712935936⟩,⟨false,936302870528⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 1 bands d0 d1 θ :=
    enclose (p := 1) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,927712935936⟩,⟨false,936302870528⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z81B0
