import Discharge.CalEarly.P1Z64D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z64B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P1Z64D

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

private def midA : Iv := ⟨⟨false,7409445040505⟩,⟨false,7411075815259⟩⟩
private def halfA : Iv := ⟨⟨false,3667769860275⟩,⟨false,3667789702443⟩⟩
private def midB : Iv := ⟨⟨false,14878193696959⟩,⟨false,14879883345441⟩⟩
private def halfB : Iv := ⟨⟨false,3800978796173⟩,⟨false,3801017827742⟩⟩
private def midDiff : Iv := ⟨⟨true,7468807530184⟩,⟨true,7468748656451⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3710049255668⟩,⟨true,3710016047590⟩⟩,
    ⟨⟨false,128646955533⟩,⟨false,128647001269⟩⟩, ⟨⟨false,444652724⟩,⟨false,444744754⟩⟩,
    ⟨⟨true,20149236⟩,⟨true,20148215⟩⟩, ⟨⟨true,492459⟩,⟨true,492368⟩⟩,
    ⟨⟨false,23611⟩,⟨false,23617⟩⟩, ⟨⟨false,537⟩,⟨false,541⟩⟩, ⟨⟨true,15⟩,⟨true,13⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3710016778326⟩,⟨false,3710048538758⟩⟩,
    ⟨⟨false,129442970256⟩,⟨false,129443321351⟩⟩, ⟨⟨false,827488920⟩,⟨false,827568622⟩⟩,
    ⟨⟨true,15625972⟩,⟨true,15625133⟩⟩, ⟨⟨true,779276⟩,⟨true,779220⟩⟩,
    ⟨⟨false,14837⟩,⟨false,14842⟩⟩, ⟨⟨false,822⟩,⟨false,825⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,950854372943⟩,⟨false,951011868114⟩⟩, [
        ⟨⟨false,946961783397⟩,⟨false,947123049701⟩⟩,
        ⟨⟨true,84316663721⟩,⟨true,84265383560⟩⟩, ⟨⟨false,7758340055⟩,⟨false,7768505593⟩⟩,
        ⟨⟨true,737853776⟩,⟨true,736217580⟩⟩, ⟨⟨false,71701711⟩,⟨false,71940523⟩⟩,
        ⟨⟨true,7170865⟩,⟨true,7137780⟩⟩, ⟨⟨false,723608⟩,⟨false,728075⟩⟩,
        ⟨⟨true,75076⟩,⟨true,74455⟩⟩, ⟨⟨false,7742⟩,⟨false,7854⟩⟩, ⟨⟨true,849⟩,⟨true,794⟩⟩,
        ⟨⟨false,64⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,11⟩⟩], [
        ⟨⟨false,950854372943⟩,⟨false,951011868114⟩⟩,
        ⟨⟨true,84686235176⟩,⟨true,84634639359⟩⟩, ⟨⟨false,7794306941⟩,⟨false,7804541592⟩⟩,
        ⟨⟨true,741445962⟩,⟨true,739798438⟩⟩, ⟨⟨false,72064778⟩,⟨false,72305255⟩⟩,
        ⟨⟨true,7208468⟩,⟨true,7175148⟩⟩, ⟨⟨false,727500⟩,⟨false,732000⟩⟩,
        ⟨⟨true,75491⟩,⟨true,74867⟩⟩, ⟨⟨false,7788⟩,⟨false,7896⟩⟩, ⟨⟨true,855⟩,⟨true,800⟩⟩,
        ⟨⟨false,65⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,11⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1630894947612⟩,⟨false,1631099241778⟩⟩, [
        ⟨⟨false,1626570914443⟩,⟨false,1626778577136⟩⟩,
        ⟨⟨true,105722461456⟩,⟨true,105638711085⟩⟩, ⟨⟨false,8619398583⟩,⟨false,8633108957⟩⟩,
        ⟨⟨true,776644836⟩,⟨true,774734919⟩⟩, ⟨⟨false,73526758⟩,⟨false,73785543⟩⟩,
        ⟨⟨true,7261985⟩,⟨true,7227456⟩⟩, ⟨⟨false,728112⟩,⟨false,732713⟩⟩,
        ⟨⟨true,75339⟩,⟨true,74668⟩⟩, ⟨⟨false,7735⟩,⟨false,7895⟩⟩, ⟨⟨true,881⟩,⟨true,778⟩⟩,
        ⟨⟨false,48⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,27⟩⟩], [
        ⟨⟨false,1630894947612⟩,⟨false,1631099241778⟩⟩,
        ⟨⟨true,106111408315⟩,⟨true,106027268267⟩⟩, ⟨⟨false,8656280170⟩,⟨false,8670066430⟩⟩,
        ⟨⟨true,780282512⟩,⟨true,778360741⟩⟩, ⟨⟨false,73892094⟩,⟨false,74152579⟩⟩,
        ⟨⟨true,7299705⟩,⟨true,7264939⟩⟩, ⟨⟨false,732010⟩,⟨false,736645⟩⟩,
        ⟨⟨true,75754⟩,⟨true,75081⟩⟩, ⟨⟨false,7781⟩,⟨false,7937⟩⟩, ⟨⟨true,887⟩,⟨true,784⟩⟩,
        ⟨⟨false,49⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,27⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2066450195029⟩,⟨false,2066695542596⟩⟩, [
        ⟨⟨false,2061912005725⟩,⟨false,2062160813967⟩⟩,
        ⟨⟨true,94201529407⟩,⟨true,94095869825⟩⟩, ⟨⟨false,9046743977⟩,⟨false,9061787564⟩⟩,
        ⟨⟨true,758501207⟩,⟨true,756488041⟩⟩, ⟨⟨false,74355341⟩,⟨false,74621703⟩⟩,
        ⟨⟨true,7222406⟩,⟨true,7187308⟩⟩, ⟨⟨false,730045⟩,⟨false,734721⟩⟩,
        ⟨⟨true,75261⟩,⟨true,74541⟩⟩, ⟨⟨false,7722⟩,⟨false,7930⟩⟩, ⟨⟨true,897⟩,⟨true,746⟩⟩,
        ⟨⟨false,32⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,59⟩⟩], [
        ⟨⟨false,2066450195029⟩,⟨false,2066695542596⟩⟩,
        ⟨⟨true,94581356105⟩,⟨true,94475341952⟩⟩, ⟨⟨false,9084041030⟩,⟨false,9099162431⟩⟩,
        ⟨⟨true,762119017⟩,⟨true,760093841⟩⟩, ⟨⟨false,74721657⟩,⟨false,74989730⟩⟩,
        ⟨⟨true,7260076⟩,⟨true,7224740⟩⟩, ⟨⟨false,733945⟩,⟨false,738655⟩⟩,
        ⟨⟨true,75676⟩,⟨true,74954⟩⟩, ⟨⟨false,7768⟩,⟨false,7972⟩⟩, ⟨⟨true,903⟩,⟨true,752⟩⟩,
        ⟨⟨false,33⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,59⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2316276508652⟩,⟨false,2316581059621⟩⟩, [
        ⟨⟨false,2310805242313⟩,⟨false,2311113908788⟩⟩,
        ⟨⟨true,73094432612⟩,⟨true,72973683223⟩⟩, ⟨⟨false,10907261589⟩,⟨false,10924229493⟩⟩,
        ⟨⟨true,588515232⟩,⟨true,586259055⟩⟩, ⟨⟨false,90389318⟩,⟨false,90692672⟩⟩,
        ⟨⟨true,5667444⟩,⟨true,5627006⟩⟩, ⟨⟨false,884421⟩,⟨false,889859⟩⟩,
        ⟨⟨true,59643⟩,⟨true,58793⟩⟩, ⟨⟨false,9311⟩,⟨false,9572⟩⟩, ⟨⟨true,753⟩,⟨true,553⟩⟩,
        ⟨⟨false,28⟩,⟨false,223⟩⟩, ⟨⟨true,102⟩,⟨false,91⟩⟩], [
        ⟨⟨false,2316276508652⟩,⟨false,2316581059621⟩⟩,
        ⟨⟨true,73388994443⟩,⟨true,73267922707⟩⟩, ⟨⟨false,10952606608⟩,⟨false,10969647621⟩⟩,
        ⟨⟨true,591352670⟩,⟨true,589083668⟩⟩, ⟨⟨false,90833108⟩,⟨false,91138391⟩⟩,
        ⟨⟨true,5697267⟩,⟨true,5656560⟩⟩, ⟨⟨false,889126⟩,⟨false,894608⟩⟩,
        ⟨⟨true,59972⟩,⟨true,59121⟩⟩, ⟨⟨false,9367⟩,⟨false,9624⟩⟩, ⟨⟨true,758⟩,⟨true,558⟩⟩,
        ⟨⟨false,29⟩,⟨false,224⟩⟩, ⟨⟨true,102⟩,⟨false,91⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
    ⟨true, ⟨⟨false,1991996537189⟩,⟨false,1992656477189⟩⟩, [
        ⟨⟨false,1983364733219⟩,⟨false,1984020317648⟩⟩,
        ⟨⟨true,182073189087⟩,⟨true,181897230830⟩⟩,
        ⟨⟨false,17210461746⟩,⟨false,17241950316⟩⟩, ⟨⟨true,1677854612⟩,⟨true,1673008241⟩⟩,
        ⟨⟨false,166396545⟩,⟨false,167088874⟩⟩, ⟨⟨true,16963584⟩,⟨true,16868711⟩⟩,
        ⟨⟨false,1737315⟩,⟨false,1750015⟩⟩, ⟨⟨true,182961⟩,⟨true,181263⟩⟩,
        ⟨⟨false,19106⟩,⟨false,19355⟩⟩, ⟨⟨true,2084⟩,⟨true,2013⟩⟩,
        ⟨⟨false,196⟩,⟨false,247⟩⟩, ⟨⟨true,52⟩,⟨true,2⟩⟩], [
        ⟨⟨false,1991996537189⟩,⟨false,1992656477189⟩⟩,
        ⟨⟨true,182913667091⟩,⟨true,182736420640⟩⟩,
        ⟨⟨false,17293936954⟩,⟨false,17325654496⟩⟩, ⟨⟨true,1686352972⟩,⟨true,1681471635⟩⟩,
        ⟨⟨false,167268295⟩,⟨false,167965605⟩⟩, ⟨⟨true,17055236⟩,⟨true,16959683⟩⟩,
        ⟨⟨false,1746915⟩,⟨false,1759699⟩⟩, ⟨⟨true,183996⟩,⟨true,182286⟩⟩,
        ⟨⟨false,19214⟩,⟨false,19466⟩⟩, ⟨⟨true,2095⟩,⟨true,2027⟩⟩,
        ⟨⟨false,197⟩,⟨false,247⟩⟩, ⟨⟨true,52⟩,⟨true,2⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,2879821119745⟩,⟨false,2880730493690⟩⟩, [
        ⟨⟨false,2870548070535⟩,⟨false,2871451953257⟩⟩,
        ⟨⟨true,212502318683⟩,⟨true,212261523461⟩⟩,
        ⟨⟨false,18490206356⟩,⟨false,18528016372⟩⟩, ⟨⟨true,1737378089⟩,⟨true,1732043644⟩⟩,
        ⟨⟨false,169260968⟩,⟨false,169989018⟩⟩, ⟨⟨true,17109705⟩,⟨true,17012263⟩⟩,
        ⟨⟨false,1744659⟩,⟨false,1757573⟩⟩, ⟨⟨true,183380⟩,⟨true,181628⟩⟩,
        ⟨⟨false,19107⟩,⟨false,19404⟩⟩, ⟨⟨true,2116⟩,⟨true,1997⟩⟩,
        ⟨⟨false,180⟩,⟨false,279⟩⟩, ⟨⟨true,84⟩,⟨false,14⟩⟩], [
        ⟨⟨false,2879821119745⟩,⟨false,2880730493690⟩⟩,
        ⟨⟨true,213372526709⟩,⟨true,213130298885⟩⟩,
        ⟨⟨false,18575117394⟩,⟨false,18613168867⟩⟩, ⟨⟨true,1745949396⟩,⟨true,1740579026⟩⟩,
        ⟨⟨false,170136411⟩,⟨false,170869511⟩⟩, ⟨⟨true,17201554⟩,⟨true,17103429⟩⟩,
        ⟨⟨false,1754269⟩,⟨false,1767266⟩⟩, ⟨⟨true,184416⟩,⟨true,182651⟩⟩,
        ⟨⟨false,19215⟩,⟨false,19515⟩⟩, ⟨⟨true,2127⟩,⟨true,2011⟩⟩,
        ⟨⟨false,181⟩,⟨false,279⟩⟩, ⟨⟨true,84⟩,⟨false,14⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,3231328723081⟩,⟨false,3232356863874⟩⟩, [
        ⟨⟨false,3221905827969⟩,⟨false,3222928644762⟩⟩,
        ⟨⟨true,204081680191⟩,⟨true,203818504028⟩⟩,
        ⟨⟨false,18789090868⟩,⟨false,18827901817⟩⟩, ⟨⟨true,1725007030⟩,⟨true,1719606888⟩⟩,
        ⟨⟨false,169816905⟩,⟨false,170549781⟩⟩, ⟨⟨true,17083437⟩,⟨true,16985616⟩⟩,
        ⟨⟨false,1745927⟩,⟨false,1758903⟩⟩, ⟨⟨true,183334⟩,⟨true,181534⟩⟩,
        ⟨⟨false,19092⟩,⟨false,19437⟩⟩, ⟨⟨true,2132⟩,⟨true,1965⟩⟩,
        ⟨⟨false,164⟩,⟨false,311⟩⟩, ⟨⟨true,100⟩,⟨false,46⟩⟩], [
        ⟨⟨false,3231328723081⟩,⟨false,3232356863874⟩⟩,
        ⟨⟨true,204945672589⟩,⟨true,204681084563⟩⟩,
        ⟨⟨false,18874281586⟩,⟨false,18913333307⟩⟩, ⟨⟨true,1733565143⟩,⟨true,1728128992⟩⟩,
        ⟨⟨false,170692996⟩,⟨false,171430926⟩⟩, ⟨⟨true,17175254⟩,⟨true,17076748⟩⟩,
        ⟨⟨false,1755538⟩,⟨false,1768599⟩⟩, ⟨⟨true,184370⟩,⟨true,182557⟩⟩,
        ⟨⟨false,19200⟩,⟨false,19548⟩⟩, ⟨⟨true,2143⟩,⟨true,1979⟩⟩,
        ⟨⟨false,165⟩,⟨false,311⟩⟩, ⟨⟨true,100⟩,⟨false,46⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,3354951288082⟩,⟨false,3356046150181⟩⟩, [
        ⟨⟨false,3345085939918⟩,⟨false,3346175865432⟩⟩,
        ⟨⟨true,193862021569⟩,⟨true,193591434854⟩⟩,
        ⟨⟨false,19671207307⟩,⟨false,19711139454⟩⟩, ⟨⟨true,1645895570⟩,⟨true,1640370512⟩⟩,
        ⟨⟨false,177164521⟩,⟨false,177912664⟩⟩, ⟨⟨true,16379641⟩,⟨true,16279650⟩⟩,
        ⟨⟨false,1815150⟩,⟨false,1828451⟩⟩, ⟨⟨true,176385⟩,⟨true,174511⟩⟩,
        ⟨⟨false,19784⟩,⟨false,20179⟩⟩, ⟨⟨true,2080⟩,⟨true,1865⟩⟩,
        ⟨⟨false,151⟩,⟨false,346⟩⟩, ⟨⟨true,116⟩,⟨false,78⟩⟩], [
        ⟨⟨false,3354951288082⟩,⟨false,3356046150181⟩⟩,
        ⟨⟨true,194686335860⟩,⟨true,194414343076⟩⟩,
        ⟨⟨false,19760084588⟩,⟨false,19800257005⟩⟩, ⟨⟨true,1654100356⟩,⟨true,1648539315⟩⟩,
        ⟨⟨false,178075374⟩,⟨false,178828611⟩⟩, ⟨⟨true,16467960⟩,⟨true,16367274⟩⟩,
        ⟨⟨false,1825117⟩,⟨false,1838508⟩⟩, ⟨⟨true,177385⟩,⟨true,175496⟩⟩,
        ⟨⟨false,19895⟩,⟨false,20294⟩⟩, ⟨⟨true,2091⟩,⟨true,1879⟩⟩,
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
        (hz : (⟨⟨false,635655159808⟩,⟨false,644245094400⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 1 bands d0 d1 θ :=
    enclose (p := 1) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,635655159808⟩,⟨false,644245094400⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z64B0
