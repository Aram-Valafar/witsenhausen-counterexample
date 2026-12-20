import Discharge.CalEarly.P1Z65D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z65B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P1Z65D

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

private def midA : Iv := ⟨⟨false,7414337390435⟩,⟨false,7415968191160⟩⟩
private def halfA : Iv := ⟨⟨false,3667829399571⟩,⟨false,3667849254830⟩⟩
private def midB : Iv := ⟨⟨false,14883262690904⟩,⟨false,14884952390629⟩⟩
private def halfB : Iv := ⟨⟨false,3801095900895⟩,⟨false,3801134944645⟩⟩
private def midDiff : Iv := ⟨⟨true,7468984199472⟩,⟨true,7468925300467⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3710144601335⟩,⟨true,3710111336725⟩⟩,
    ⟨⟨false,128647092731⟩,⟨false,128647138574⟩⟩, ⟨⟨false,444927398⟩,⟨false,445019438⟩⟩,
    ⟨⟨true,20146190⟩,⟨true,20145168⟩⟩, ⟨⟨true,492712⟩,⟨true,492621⟩⟩,
    ⟨⟨false,23604⟩,⟨false,23611⟩⟩, ⟨⟨false,538⟩,⟨false,541⟩⟩, ⟨⟨true,15⟩,⟨true,13⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3710112082496⟩,⟨false,3710143869396⟩⟩,
    ⟨⟨false,129444023739⟩,⟨false,129444375111⟩⟩, ⟨⟨false,827727236⟩,⟨false,827806942⟩⟩,
    ⟨⟨true,15623540⟩,⟨true,15622701⟩⟩, ⟨⟨true,779430⟩,⟨true,779374⟩⟩,
    ⟨⟨false,14833⟩,⟨false,14838⟩⟩, ⟨⟨false,822⟩,⟨false,826⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,951290943534⟩,⟨false,951448479149⟩⟩, [
        ⟨⟨false,947394008525⟩,⟨false,947555316499⟩⟩,
        ⟨⟨true,84383943984⟩,⟨true,84332571102⟩⟩, ⟨⟨false,7766989746⟩,⟨false,7777174168⟩⟩,
        ⟨⟨true,738897556⟩,⟨true,737258172⟩⟩, ⟨⟨false,71823422⟩,⟨false,72062735⟩⟩,
        ⟨⟨true,7185009⟩,⟨true,7151846⟩⟩, ⟨⟨false,725227⟩,⟨false,729706⟩⟩,
        ⟨⟨true,75264⟩,⟨true,74641⟩⟩, ⟨⟨false,7767⟩,⟨false,7875⟩⟩, ⟨⟨true,853⟩,⟨true,797⟩⟩,
        ⟨⟨false,64⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,10⟩⟩], [
        ⟨⟨false,951290943534⟩,⟨false,951448479149⟩⟩,
        ⟨⟨true,84754038427⟩,⟨true,84702349637⟩⟩, ⟨⟨false,7803017762⟩,⟨false,7813271403⟩⟩,
        ⟨⟨true,742496830⟩,⟨true,740846093⟩⟩, ⟨⟨false,72187304⟩,⟨false,72428281⟩⟩,
        ⟨⟨true,7222701⟩,⟨true,7189313⟩⟩, ⟨⟨false,729132⟩,⟨false,733642⟩⟩,
        ⟨⟨true,75681⟩,⟨true,75054⟩⟩, ⟨⟨false,7809⟩,⟨false,7920⟩⟩, ⟨⟨true,857⟩,⟨true,806⟩⟩,
        ⟨⟨false,65⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,10⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1631441197471⟩,⟨false,1631645595973⟩⟩, [
        ⟨⟨false,1627112095532⟩,⟨false,1627319864870⟩⟩,
        ⟨⟨true,105813977926⟩,⟨true,105730083545⟩⟩, ⟨⟨false,8629489892⟩,⟨false,8643224512⟩⟩,
        ⟨⟨true,777773708⟩,⟨true,775860065⟩⟩, ⟨⟨false,73653414⟩,⟨false,73912747⟩⟩,
        ⟨⟨true,7276419⟩,⟨true,7241810⟩⟩, ⟨⟨false,729747⟩,⟨false,734361⟩⟩,
        ⟨⟨true,75527⟩,⟨true,74855⟩⟩, ⟨⟨false,7760⟩,⟨false,7916⟩⟩, ⟨⟨true,885⟩,⟨true,781⟩⟩,
        ⟨⟨false,48⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,26⟩⟩], [
        ⟨⟨false,1631441197471⟩,⟨false,1631645595973⟩⟩,
        ⟨⟨true,106203490264⟩,⟨true,106119205869⟩⟩, ⟨⟨false,8666435090⟩,⟨false,8680245715⟩⟩,
        ⟨⟨true,781418620⟩,⟨true,779493092⟩⟩, ⟨⟨false,74019573⟩,⟨false,74280607⟩⟩,
        ⟨⟨true,7314232⟩,⟨true,7279393⟩⟩, ⟨⟨false,733659⟩,⟨false,738304⟩⟩,
        ⟨⟨true,75945⟩,⟨true,75269⟩⟩, ⟨⟨false,7802⟩,⟨false,7961⟩⟩, ⟨⟨true,889⟩,⟨true,790⟩⟩,
        ⟨⟨false,49⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,26⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2066935471841⟩,⟨false,2067180961921⟩⟩, [
        ⟨⟨false,2062392596309⟩,⟨false,2062641549467⟩⟩,
        ⟨⟨true,94307956893⟩,⟨true,94202129879⟩⟩, ⟨⟨false,9056070470⟩,⟨false,9071138733⟩⟩,
        ⟨⟨true,759671626⟩,⟨true,757654814⟩⟩, ⟨⟨false,74479684⟩,⟨false,74746590⟩⟩,
        ⟨⟨true,7236972⟩,⟨true,7201793⟩⟩, ⟨⟨false,731672⟩,⟨false,736362⟩⟩,
        ⟨⟨true,75449⟩,⟨true,74729⟩⟩, ⟨⟨false,7747⟩,⟨false,7951⟩⟩, ⟨⟨true,901⟩,⟨true,749⟩⟩,
        ⟨⟨false,32⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,58⟩⟩], [
        ⟨⟨false,2066935471841⟩,⟨false,2067180961921⟩⟩,
        ⟨⟨true,94688369900⟩,⟨true,94582187940⟩⟩, ⟨⟨false,9093429977⟩,⟨false,9108576172⟩⟩,
        ⟨⟨true,763296743⟩,⟨true,761267882⟩⟩, ⟨⟨false,74846820⟩,⟨false,75115434⟩⟩,
        ⟨⟨true,7274733⟩,⟨true,7239326⟩⟩, ⟨⟨false,735587⟩,⟨false,740307⟩⟩,
        ⟨⟨true,75867⟩,⟨true,75143⟩⟩, ⟨⟨false,7789⟩,⟨false,7996⟩⟩, ⟨⟨true,905⟩,⟨true,758⟩⟩,
        ⟨⟨false,33⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,58⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2316650677863⟩,⟨false,2316955378055⟩⟩, [
        ⟨⟨false,2311175778588⟩,⟨false,2311484597381⟩⟩,
        ⟨⟨true,73217727406⟩,⟨true,73096804103⟩⟩, ⟨⟨false,10914487359⟩,⟨false,10931480685⟩⟩,
        ⟨⟨true,589929673⟩,⟨true,587669824⟩⟩, ⟨⟨false,90486033⟩,⟨false,90789915⟩⟩,
        ⟨⟨true,5685114⟩,⟨true,5644602⟩⟩, ⟨⟨false,885701⟩,⟨false,891152⟩⟩,
        ⟨⟨true,59872⟩,⟨true,59021⟩⟩, ⟨⟨false,9333⟩,⟨false,9589⟩⟩, ⟨⟨true,758⟩,⟨true,557⟩⟩,
        ⟨⟨false,28⟩,⟨false,223⟩⟩, ⟨⟨true,102⟩,⟨false,90⟩⟩], [
        ⟨⟨false,2316650677863⟩,⟨false,2316955378055⟩⟩,
        ⟨⟨true,73512997930⟩,⟨true,73391751921⟩⟩, ⟨⟨false,10959880962⟩,⟨false,10976947528⟩⟩,
        ⟨⟨true,592775979⟩,⟨true,590503264⟩⟩, ⟨⟨false,90930465⟩,⟨false,91236273⟩⟩,
        ⟨⟨true,5715049⟩,⟨true,5674273⟩⟩, ⟨⟨false,890419⟩,⟨false,895907⟩⟩,
        ⟨⟨true,60206⟩,⟨true,59350⟩⟩, ⟨⟨false,9383⟩,⟨false,9643⟩⟩, ⟨⟨true,760⟩,⟨true,565⟩⟩,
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
    ⟨true, ⟨⟨false,1993059643262⟩,⟨false,1993720315013⟩⟩, [
        ⟨⟨false,1984428086982⟩,⟨false,1985084403071⟩⟩,
        ⟨⟨true,182117998806⟩,⟨true,181941853841⟩⟩,
        ⟨⟨false,17209976703⟩,⟨false,17241489995⟩⟩, ⟨⟨true,1677373371⟩,⟨true,1672524604⟩⟩,
        ⟨⟨false,166306453⟩,⟨false,166998932⟩⟩, ⟨⟨true,16950280⟩,⟨true,16855412⟩⟩,
        ⟨⟨false,1735526⟩,⟨false,1748216⟩⟩, ⟨⟨true,182731⟩,⟨true,181032⟩⟩,
        ⟨⟨false,19074⟩,⟨false,19326⟩⟩, ⟨⟨true,2082⟩,⟨true,2010⟩⟩,
        ⟨⟨false,194⟩,⟨false,246⟩⟩, ⟨⟨true,52⟩,⟨true,2⟩⟩], [
        ⟨⟨false,1993059643262⟩,⟨false,1993720315013⟩⟩,
        ⟨⟨true,182958234068⟩,⟨true,182780800612⟩⟩,
        ⟨⟨false,17293406673⟩,⟨false,17325148948⟩⟩, ⟨⟨true,1685865046⟩,⟨true,1680981325⟩⟩,
        ⟨⟨false,167177307⟩,⟨false,167874756⟩⟩, ⟨⟨true,17041820⟩,⟨true,16946271⟩⟩,
        ⟨⟨false,1745107⟩,⟨false,1757888⟩⟩, ⟨⟨true,183762⟩,⟨true,182052⟩⟩,
        ⟨⟨false,19186⟩,⟨false,19435⟩⟩, ⟨⟨true,2091⟩,⟨true,2024⟩⟩,
        ⟨⟨false,197⟩,⟨false,247⟩⟩, ⟨⟨true,52⟩,⟨true,2⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,2881059193859⟩,⟨false,2881969534482⟩⟩, [
        ⟨⟨false,2871787083801⟩,⟨false,2872691933420⟩⟩,
        ⟨⟨true,212529349772⟩,⟨true,212288321267⟩⟩,
        ⟨⟨false,18488339363⟩,⟨false,18526174554⟩⟩, ⟨⟨true,1736804316⟩,⟨true,1731467722⟩⟩,
        ⟨⟨false,169165014⟩,⟨false,169893183⟩⟩, ⟨⟨true,17096032⟩,⟨true,16998601⟩⟩,
        ⟨⟨false,1742847⟩,⟨false,1755749⟩⟩, ⟨⟨true,183148⟩,⟨true,181396⟩⟩,
        ⟨⟨false,19075⟩,⟨false,19375⟩⟩, ⟨⟨true,2114⟩,⟨true,1994⟩⟩,
        ⟨⟨false,178⟩,⟨false,278⟩⟩, ⟨⟨true,84⟩,⟨false,14⟩⟩], [
        ⟨⟨false,2881059193859⟩,⟨false,2881969534482⟩⟩,
        ⟨⟨true,213399268757⟩,⟨true,213156807457⟩⟩,
        ⟨⟨false,18573202225⟩,⟨false,18611278875⟩⟩, ⟨⟨true,1745368756⟩,⟨true,1739996250⟩⟩,
        ⟨⟨false,170039554⟩,⟨false,170772754⟩⟩, ⟨⟨true,17187772⟩,⟨true,17089652⟩⟩,
        ⟨⟨false,1752439⟩,⟨false,1765432⟩⟩, ⟨⟨true,184180⟩,⟨true,182417⟩⟩,
        ⟨⟨false,19187⟩,⟨false,19484⟩⟩, ⟨⟨true,2123⟩,⟨true,2008⟩⟩,
        ⟨⟨false,181⟩,⟨false,279⟩⟩, ⟨⟨true,84⟩,⟨false,14⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,3232515236229⟩,⟨false,3233544408512⟩⟩, [
        ⟨⟨false,3223093072489⟩,⟨false,3224116921846⟩⟩,
        ⟨⟨true,204100376974⟩,⟨true,203836960953⟩⟩,
        ⟨⟨false,18787637923⟩,⟨false,18826474732⟩⟩, ⟨⟨true,1724410543⟩,⟨true,1719008173⟩⟩,
        ⟨⟨false,169722238⟩,⟨false,170455233⟩⟩, ⟨⟨true,17069688⟩,⟨true,16971881⟩⟩,
        ⟨⟨false,1744119⟩,⟨false,1757085⟩⟩, ⟨⟨true,183102⟩,⟨true,181302⟩⟩,
        ⟨⟨false,19060⟩,⟨false,19408⟩⟩, ⟨⟨true,2130⟩,⟨true,1962⟩⟩,
        ⟨⟨false,162⟩,⟨false,310⟩⟩, ⟨⟨true,100⟩,⟨false,46⟩⟩], [
        ⟨⟨false,3232515236229⟩,⟨false,3233544408512⟩⟩,
        ⟨⟨true,204964068940⟩,⟨true,204699240872⟩⟩,
        ⟨⟨false,18872781113⟩,⟨false,18911858688⟩⟩, ⟨⟨true,1732961752⟩,⟨true,1727523384⟩⟩,
        ⟨⟨false,170597427⟩,⟨false,171335458⟩⟩, ⟨⟨true,17161397⟩,⟨true,17062898⟩⟩,
        ⟨⟨false,1753713⟩,⟨false,1766769⟩⟩, ⟨⟨true,184134⟩,⟨true,182323⟩⟩,
        ⟨⟨false,19172⟩,⟨false,19517⟩⟩, ⟨⟨true,2139⟩,⟨true,1976⟩⟩,
        ⟨⟨false,165⟩,⟨false,311⟩⟩, ⟨⟨true,100⟩,⟨false,46⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,3356076286704⟩,⟨false,3357172181979⟩⟩, [
        ⟨⟨false,3346211604818⟩,⟨false,3347302564782⟩⟩,
        ⟨⟨true,193882391276⟩,⟨true,193611565840⟩⟩,
        ⟨⟨false,19669882810⟩,⟨false,19709841295⟩⟩, ⟨⟨true,1645264882⟩,⟨true,1639737485⟩⟩,
        ⟨⟨false,177075012⟩,⟨false,177823286⟩⟩, ⟨⟨true,16365216⟩,⟨true,16265237⟩⟩,
        ⟨⟨false,1813426⟩,⟨false,1826719⟩⟩, ⟨⟨true,176143⟩,⟨true,174268⟩⟩,
        ⟨⟨false,19753⟩,⟨false,20150⟩⟩, ⟨⟨true,2078⟩,⟨true,1862⟩⟩,
        ⟨⟨false,149⟩,⟨false,345⟩⟩, ⟨⟨true,116⟩,⟨false,78⟩⟩], [
        ⟨⟨false,3356076286704⟩,⟨false,3357172181979⟩⟩,
        ⟨⟨true,194706387797⟩,⟨true,194434156362⟩⟩,
        ⟨⟨false,19758715154⟩,⟨false,19798913906⟩⟩, ⟨⟨true,1653462419⟩,⟨true,1647899059⟩⟩,
        ⟨⟨false,177985010⟩,⟨false,178738354⟩⟩, ⟨⟨true,16453424⟩,⟨true,16352742⟩⟩,
        ⟨⟨false,1823379⟩,⟨false,1836764⟩⟩, ⟨⟨true,177137⟩,⟨true,175252⟩⟩,
        ⟨⟨false,19869⟩,⟨false,20265⟩⟩, ⟨⟨true,2087⟩,⟨true,1876⟩⟩,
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
        (hz : (⟨⟨false,661424963584⟩,⟨false,670014898176⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 1 bands d0 d1 θ :=
    enclose (p := 1) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,661424963584⟩,⟨false,670014898176⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z65B1
