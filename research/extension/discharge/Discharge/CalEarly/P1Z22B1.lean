import Discharge.CalEarly.P1Z22D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z22B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P1Z22D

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

private def midA : Iv := ⟨⟨false,7187739268260⟩,⟨false,7191000584022⟩⟩
private def halfA : Iv := ⟨⟨false,3665111447219⟩,⟨false,3665151013729⟩⟩
private def midB : Iv := ⟨⟨false,14648558550112⟩,⟨false,14651937385890⟩⟩
private def halfB : Iv := ⟨⟨false,3795707834627⟩,⟨false,3795785788143⟩⟩
private def midDiff : Iv := ⟨⟨true,7460936801870⟩,⟨true,7460819281850⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3705798013871⟩,⟨true,3705735646608⟩⟩,
    ⟨⟨false,128641073357⟩,⟨false,128641163845⟩⟩, ⟨⟨false,432171471⟩,⟨false,432355441⟩⟩,
    ⟨⟨true,20286487⟩,⟨true,20284451⟩⟩, ⟨⟨true,480941⟩,⟨true,480762⟩⟩,
    ⟨⟨false,23917⟩,⟨false,23927⟩⟩, ⟨⟨false,526⟩,⟨false,530⟩⟩, ⟨⟨true,16⟩,⟨true,14⟩⟩,
    ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3705733446535⟩,⟨false,3705800269270⟩⟩,
    ⟨⟨false,129396082713⟩,⟨false,129396782374⟩⟩, ⟨⟨false,816669371⟩,⟨false,816828722⟩⟩,
    ⟨⟨true,15737602⟩,⟨true,15735933⟩⟩, ⟨⟨true,772324⟩,⟨true,772215⟩⟩,
    ⟨⟨false,15022⟩,⟨false,15029⟩⟩, ⟨⟨false,812⟩,⟨false,815⟩⟩, ⟨⟨true,10⟩,⟨true,8⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,931303889522⟩,⟨false,931603500876⟩⟩, [
        ⟨⟨false,927492067478⟩,⟨false,927796920757⟩⟩,
        ⟨⟨true,82586788248⟩,⟨true,82499213451⟩⟩, ⟨⟨false,7593043741⟩,⟨false,7608554024⟩⟩,
        ⟨⟨true,722648229⟩,⟨true,720329596⟩⟩, ⟨⟨false,70140088⟩,⟨false,70461314⟩⟩,
        ⟨⟨true,7024218⟩,⟨true,6981426⟩⟩, ⟨⟨false,707716⟩,⟨false,713310⟩⟩,
        ⟨⟨true,73569⟩,⟨true,72822⟩⟩, ⟨⟨false,7573⟩,⟨false,7699⟩⟩, ⟨⟨true,830⟩,⟨true,778⟩⟩,
        ⟨⟨false,63⟩,⟨false,111⟩⟩, ⟨⟨true,39⟩,⟨false,11⟩⟩], [
        ⟨⟨false,931303889522⟩,⟨false,931603500876⟩⟩,
        ⟨⟨true,82948540860⟩,⟨true,82860703099⟩⟩, ⟨⟨false,7628246527⟩,⟨false,7643829827⟩⟩,
        ⟨⟨true,726165081⟩,⟨true,723833889⟩⟩, ⟨⟨false,70495365⟩,⟨false,70818463⟩⟩,
        ⟨⟨true,7061048⟩,⟨true,7017994⟩⟩, ⟨⟨false,711523⟩,⟨false,717159⟩⟩,
        ⟨⟨true,73976⟩,⟨true,73225⟩⟩, ⟨⟨false,7618⟩,⟨false,7741⟩⟩, ⟨⟨true,836⟩,⟨true,782⟩⟩,
        ⟨⟨false,63⟩,⟨false,112⟩⟩, ⟨⟨true,39⟩,⟨false,11⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1606402837248⟩,⟨false,1606782909444⟩⟩, [
        ⟨⟨false,1602162910852⟩,⟨false,1602548676509⟩⟩,
        ⟨⟨true,103824792961⟩,⟨true,103685973963⟩⟩, ⟨⟨false,8446003187⟩,⟨false,8466199227⟩⟩,
        ⟨⟨true,761134467⟩,⟨true,758474548⟩⟩, ⟨⟨false,71947389⟩,⟨false,72292559⟩⟩,
        ⟨⟨true,7114703⟩,⟨true,7070237⟩⟩, ⟨⟨false,712177⟩,⟨false,717919⟩⟩,
        ⟨⟨true,73830⟩,⟨true,73034⟩⟩, ⟨⟨false,7566⟩,⟨false,7740⟩⟩, ⟨⟨true,862⟩,⟨true,762⟩⟩,
        ⟨⟨false,47⟩,⟨false,143⟩⟩, ⟨⟨true,71⟩,⟨false,27⟩⟩], [
        ⟨⟨false,1606402837248⟩,⟨false,1606782909444⟩⟩,
        ⟨⟨true,104205745809⟩,⟨true,104066601313⟩⟩, ⟨⟨false,8482112825⟩,⟨false,8502388583⟩⟩,
        ⟨⟨true,764696442⟩,⟨true,762023421⟩⟩, ⟨⟨false,72304914⟩,⟨false,72651996⟩⟩,
        ⟨⟨true,7151652⟩,⟨true,7106920⟩⟩, ⟨⟨false,715988⟩,⟨false,721774⟩⟩,
        ⟨⟨true,74237⟩,⟨true,73438⟩⟩, ⟨⟨false,7611⟩,⟨false,7782⟩⟩, ⟨⟨true,868⟩,⟨true,766⟩⟩,
        ⟨⟨false,47⟩,⟨false,144⟩⟩, ⟨⟨true,71⟩,⟨false,27⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2044710019921⟩,⟨false,2045149941960⟩⟩, [
        ⟨⟨false,2040254039629⟩,⟨false,2040700035774⟩⟩,
        ⟨⟨true,92222988488⟩,⟨true,92049884918⟩⟩, ⟨⟨false,8876520065⟩,⟨false,8898717132⟩⟩,
        ⟨⟨true,742858513⟩,⟨true,740058150⟩⟩, ⟨⟨false,72781683⟩,⟨false,73136545⟩⟩,
        ⟨⟨true,7074878⟩,⟨true,7029716⟩⟩, ⟨⟨false,714121⟩,⟨false,719945⟩⟩,
        ⟨⟨true,73751⟩,⟨true,72906⟩⟩, ⟨⟨false,7553⟩,⟨false,7775⟩⟩, ⟨⟨true,878⟩,⟨true,730⟩⟩,
        ⟨⟨false,31⟩,⟨false,175⟩⟩, ⟨⟨true,87⟩,⟨false,59⟩⟩], [
        ⟨⟨false,2044710019921⟩,⟨false,2045149941960⟩⟩,
        ⟨⟨true,92594742942⟩,⟨true,92421354483⟩⟩, ⟨⟨false,8913048521⟩,⟨false,8935327302⟩⟩,
        ⟨⟨true,746400473⟩,⟨true,743586837⟩⟩, ⟨⟨false,73140193⟩,⟨false,73496982⟩⟩,
        ⟨⟨true,7111775⟩,⟨true,7066348⟩⟩, ⟨⟨false,717935⟩,⟨false,723804⟩⟩,
        ⟨⟨true,74158⟩,⟨true,73310⟩⟩, ⟨⟨false,7598⟩,⟨false,7817⟩⟩, ⟨⟨true,884⟩,⟨true,734⟩⟩,
        ⟨⟨false,31⟩,⟨false,176⟩⟩, ⟨⟨true,87⟩,⟨false,59⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2299581675745⟩,⟨false,2300118323845⟩⟩, [
        ⟨⟨false,2294173077694⟩,⟨false,2294716882345⟩⟩,
        ⟨⟨true,70688277544⟩,⟨true,70489690694⟩⟩, ⟨⟨false,10774868081⟩,⟨false,10800467954⟩⟩,
        ⟨⟨true,569410763⟩,⟨true,566180977⟩⟩, ⟨⟨false,89141805⟩,⟨false,89555934⟩⟩,
        ⟨⟨true,5488427⟩,⟨true,5435332⟩⟩, ⟨⟨false,871599⟩,⟨false,878487⟩⟩,
        ⟨⟨true,57823⟩,⟨true,56813⟩⟩, ⟨⟨false,9173⟩,⟨false,9453⟩⟩, ⟨⟨true,731⟩,⟨true,535⟩⟩,
        ⟨⟨false,28⟩,⟨false,220⟩⟩, ⟨⟨true,103⟩,⟨false,91⟩⟩], [
        ⟨⟨false,2299581675745⟩,⟨false,2300118323845⟩⟩,
        ⟨⟨true,70972979352⟩,⟨true,70774152273⟩⟩, ⟨⟨false,10819612957⟩,⟨false,10845291017⟩⟩,
        ⟨⟨true,572156106⟩,⟨true,568911852⟩⟩, ⟨⟨false,89579387⟩,⟨false,89995726⟩⟩,
        ⟨⟨true,5517320⟩,⟨true,5463916⟩⟩, ⟨⟨false,876237⟩,⟨false,883173⟩⟩,
        ⟨⟨true,58146⟩,⟨true,57130⟩⟩, ⟨⟨false,9228⟩,⟨false,9503⟩⟩, ⟨⟨true,737⟩,⟨true,537⟩⟩,
        ⟨⟨false,28⟩,⟨false,221⟩⟩, ⟨⟨true,103⟩,⟨false,91⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
    ⟨true, ⟨⟨false,1944522989636⟩,⟨false,1945502296805⟩⟩, [
        ⟨⟨false,1936119326823⟩,⟨false,1937098647389⟩⟩,
        ⟨⟨true,177519866840⟩,⟨true,177254901445⟩⟩,
        ⟨⟨false,16744265367⟩,⟨false,16789283630⟩⟩, ⟨⟨true,1631903576⟩,⟨true,1625286179⟩⟩,
        ⟨⟨false,161430357⟩,⟨false,162340854⟩⟩, ⟨⟨true,16465610⟩,⟨true,16344641⟩⟩,
        ⟨⟨false,1681359⟩,⟨false,1697130⟩⟩, ⟨⟨true,177284⟩,⟨true,175233⟩⟩,
        ⟨⟨false,18448⟩,⟨false,18742⟩⟩, ⟨⟨true,2019⟩,⟨true,1940⟩⟩,
        ⟨⟨false,188⟩,⟨false,240⟩⟩, ⟨⟨true,51⟩,⟨true,2⟩⟩], [
        ⟨⟨false,1944522989636⟩,⟨false,1945502296805⟩⟩,
        ⟨⟨true,178336780535⟩,⟨true,178070690188⟩⟩,
        ⟨⟨false,16825301340⟩,⟨false,16870556182⟩⟩, ⟨⟨true,1640147183⟩,⟨true,1633491818⟩⟩,
        ⟨⟨false,162274560⟩,⟨false,163190552⟩⟩, ⟨⟨true,16554366⟩,⟨true,16432638⟩⟩,
        ⟨⟨false,1690630⟩,⟨false,1706505⟩⟩, ⟨⟨true,178287⟩,⟨true,176217⟩⟩,
        ⟨⟨false,18553⟩,⟨false,18850⟩⟩, ⟨⟨true,2030⟩,⟨true,1953⟩⟩,
        ⟨⟨false,189⟩,⟨false,240⟩⟩, ⟨⟨true,51⟩,⟨true,2⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,2824479679368⟩,⟨false,2825756147252⟩⟩, [
        ⟨⟨false,2815443931976⟩,⟨false,2816720215739⟩⟩,
        ⟨⟨true,207576660043⟩,⟨true,207217622023⟩⟩,
        ⟨⟨false,18003807151⟩,⟨false,18057060685⟩⟩, ⟨⟨true,1690488791⟩,⟨true,1683266101⟩⟩,
        ⟨⟨false,164238212⟩,⟨false,165191439⟩⟩, ⟨⟨true,16609056⟩,⟨true,16485110⟩⟩,
        ⟨⟨false,1688532⟩,⟨false,1704540⟩⟩, ⟨⟨true,177695⟩,⟨true,175589⟩⟩,
        ⟨⟨false,18449⟩,⟨false,18791⟩⟩, ⟨⟨true,2051⟩,⟨true,1924⟩⟩,
        ⟨⟨false,172⟩,⟨false,272⟩⟩, ⟨⟨true,83⟩,⟨false,14⟩⟩], [
        ⟨⟨false,2824479679368⟩,⟨false,2825756147252⟩⟩,
        ⟨⟨true,208422794510⟩,⟨true,208062507942⟩⟩,
        ⟨⟨false,18086252469⟩,⟨false,18139754922⟩⟩, ⟨⟨true,1698803917⟩,⟨true,1691542272⟩⟩,
        ⟨⟨false,165086025⟩,⟨false,166044822⟩⟩, ⟨⟨true,16698006⟩,⟨true,16573294⟩⟩,
        ⟨⟨false,1697813⟩,⟨false,1713925⟩⟩, ⟨⟨true,178700⟩,⟨true,176573⟩⟩,
        ⟨⟨false,18554⟩,⟨false,18899⟩⟩, ⟨⟨true,2062⟩,⟨true,1937⟩⟩,
        ⟨⟨false,173⟩,⟨false,272⟩⟩, ⟨⟨true,83⟩,⟨false,14⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,3178312881102⟩,⟨false,3179722555378⟩⟩, [
        ⟨⟨false,3169125141316⟩,⟨false,3170535058769⟩⟩,
        ⟨⟨true,199064917407⟩,⟨true,198671565883⟩⟩,
        ⟨⟨false,18306433458⟩,⟨false,18361265822⟩⟩, ⟨⟨true,1677949211⟩,⟨true,1670629452⟩⟩,
        ⟨⟨false,164802173⟩,⟨false,165761967⟩⟩, ⟨⟨true,16582390⟩,⟨true,16457971⟩⟩,
        ⟨⟨false,1689822⟩,⟨false,1705897⟩⟩, ⟨⟨true,177649⟩,⟨true,175494⟩⟩,
        ⟨⟨false,18434⟩,⟨false,18824⟩⟩, ⟨⟨true,2067⟩,⟨true,1892⟩⟩,
        ⟨⟨false,156⟩,⟨false,304⟩⟩, ⟨⟨true,99⟩,⟨false,46⟩⟩], [
        ⟨⟨false,3178312881102⟩,⟨false,3179722555378⟩⟩,
        ⟨⟨true,199904741766⟩,⟨true,199510167099⟩⟩,
        ⟨⟨false,18389162803⟩,⟨false,18444243603⟩⟩, ⟨⟨true,1686250928⟩,⟨true,1678892117⟩⟩,
        ⟨⟨false,165650642⟩,⟨false,166616015⟩⟩, ⟨⟨true,16671306⟩,⟨true,16546122⟩⟩,
        ⟨⟨false,1699104⟩,⟨false,1715284⟩⟩, ⟨⟨true,178654⟩,⟨true,176478⟩⟩,
        ⟨⟨false,18539⟩,⟨false,18932⟩⟩, ⟨⟨true,2078⟩,⟨true,1905⟩⟩,
        ⟨⟨false,157⟩,⟨false,304⟩⟩, ⟨⟨true,99⟩,⟨false,46⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,3304729398418⟩,⟨false,3306226704101⟩⟩, [
        ⟨⟨false,3295088114734⟩,⟨false,3296586313794⟩⟩,
        ⟨⟨true,188605434329⟩,⟨true,188198610765⟩⟩,
        ⟨⟨false,19209990601⟩,⟨false,19266803235⟩⟩, ⟨⟨true,1596855160⟩,⟨true,1589305503⟩⟩,
        ⟨⟨false,172338651⟩,⟨false,173326017⟩⟩, ⟨⟨true,15860132⟩,⟨true,15732120⟩⟩,
        ⟨⟨false,1760887⟩,⟨false,1777457⟩⟩, ⟨⟨true,170513⟩,⟨true,168265⟩⟩,
        ⟨⟨false,19144⟩,⟨false,19588⟩⟩, ⟨⟨true,2013⟩,⟨true,1790⟩⟩,
        ⟨⟨false,144⟩,⟨false,340⟩⟩, ⟨⟨true,115⟩,⟨false,78⟩⟩], [
        ⟨⟨false,3304729398418⟩,⟨false,3306226704101⟩⟩,
        ⟨⟨true,189404557536⟩,⟨true,188996522882⟩⟩,
        ⟨⟨false,19296503924⟩,⟨false,19353565154⟩⟩, ⟨⟨true,1604794027⟩,⟨true,1597205164⟩⟩,
        ⟨⟨false,173222835⟩,⟨false,174215850⟩⟩, ⟨⟨true,15945454⟩,⟨true,15816663⟩⟩,
        ⟨⟨false,1770539⟩,⟨false,1787213⟩⟩, ⟨⟨true,171477⟩,⟨true,169211⟩⟩,
        ⟨⟨false,19255⟩,⟨false,19700⟩⟩, ⟨⟨true,2024⟩,⟨true,1803⟩⟩,
        ⟨⟨false,145⟩,⟨false,340⟩⟩, ⟨⟨true,115⟩,⟨false,78⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
        (hz : (⟨⟨true,532575944704⟩,⟨true,515396075520⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 1 bands d0 d1 θ :=
    enclose (p := 1) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,532575944704⟩,⟨true,515396075520⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z22B1
