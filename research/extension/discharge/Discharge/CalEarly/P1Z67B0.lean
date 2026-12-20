import Discharge.CalEarly.P1Z67D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z67B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P1Z67D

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

private def midA : Iv := ⟨⟨false,7419229818254⟩,⟨false,7420860644951⟩⟩
private def halfA : Iv := ⟨⟨false,3667888978115⟩,⟨false,3667908846467⟩⟩
private def midB : Iv := ⟨⟨false,14888331838361⟩,⟨false,14890021589331⟩⟩
private def halfB : Iv := ⟨⟨false,3801213041986⟩,⟨false,3801252097918⟩⟩
private def midDiff : Iv := ⟨⟨true,7469160944383⟩,⟨true,7469102020105⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3710239998488⟩,⟨true,3710206649705⟩⟩,
    ⟨⟨false,128647230259⟩,⟨false,128647276211⟩⟩, ⟨⟨false,445202045⟩,⟨false,445294094⟩⟩,
    ⟨⟨true,20143141⟩,⟨true,20142119⟩⟩, ⟨⟨true,492966⟩,⟨true,492875⟩⟩,
    ⟨⟨false,23597⟩,⟨false,23604⟩⟩, ⟨⟨false,538⟩,⟨false,541⟩⟩, ⟨⟨true,15⟩,⟨true,13⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3710207438144⟩,⟨false,3710239223876⟩⟩,
    ⟨⟨false,129445078061⟩,⟨false,129445429715⟩⟩, ⟨⟨false,827965537⟩,⟨false,828045249⟩⟩,
    ⟨⟨true,15621109⟩,⟨true,15620270⟩⟩, ⟨⟨true,779585⟩,⟨true,779528⟩⟩,
    ⟨⟨false,14828⟩,⟨false,14833⟩⟩, ⟨⟨false,822⟩,⟨false,826⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,951727746576⟩,⟨false,951885322657⟩⟩, [
        ⟨⟨false,947831340243⟩,⟨false,947992690584⟩⟩,
        ⟨⟨true,84396934684⟩,⟨true,84345452665⟩⟩, ⟨⟨false,7765933925⟩,⟨false,7776135634⟩⟩,
        ⟨⟨true,738597749⟩,⟨true,736956337⟩⟩, ⟨⟨false,71775142⟩,⟨false,72014650⟩⟩,
        ⟨⟨true,7178388⟩,⟨true,7145208⟩⟩, ⟨⟨false,724369⟩,⟨false,728851⟩⟩,
        ⟨⟨true,75156⟩,⟨true,74536⟩⟩, ⟨⟨false,7751⟩,⟨false,7864⟩⟩, ⟨⟨true,849⟩,⟨true,795⟩⟩,
        ⟨⟨false,64⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,11⟩⟩], [
        ⟨⟨false,951727746576⟩,⟨false,951885322657⟩⟩,
        ⟨⟨true,84766877821⟩,⟨true,84715080028⟩⟩, ⟨⟨false,7801937747⟩,⟨false,7812208670⟩⟩,
        ⟨⟨true,742193695⟩,⟨true,740540933⟩⟩, ⟨⟨false,72138590⟩,⟨false,72379766⟩⟩,
        ⟨⟨true,7216023⟩,⟨true,7182623⟩⟩, ⟨⟨false,728270⟩,⟨false,732779⟩⟩,
        ⟨⟨true,75573⟩,⟨true,74946⟩⟩, ⟨⟨false,7797⟩,⟨false,7905⟩⟩, ⟨⟨true,855⟩,⟨true,802⟩⟩,
        ⟨⟨false,65⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,11⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1631987709207⟩,⟨false,1632192212138⟩⟩, [
        ⟨⟨false,1627659649849⟩,⟨false,1627867526603⟩⟩,
        ⟨⟨true,105811970817⟩,⟨true,105727901447⟩⟩, ⟨⟨false,8627404804⟩,⟨false,8641159409⟩⟩,
        ⟨⟨true,777409058⟩,⟨true,775493394⟩⟩, ⟨⟨false,73601169⟩,⟨false,73860680⟩⟩,
        ⟨⟨true,7269558⟩,⟨true,7234933⟩⟩, ⟨⟨false,728875⟩,⟨false,733492⟩⟩,
        ⟨⟨true,75419⟩,⟨true,74749⟩⟩, ⟨⟨false,7744⟩,⟨false,7905⟩⟩, ⟨⟨true,881⟩,⟨true,779⟩⟩,
        ⟨⟨false,48⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,27⟩⟩], [
        ⟨⟨false,1631987709207⟩,⟨false,1632192212138⟩⟩,
        ⟨⟨true,106201299362⟩,⟨true,106116840186⟩⟩, ⟨⟨false,8664323825⟩,⟨false,8678154419⟩⟩,
        ⟨⟨true,781050521⟩,⟨true,779122979⟩⟩, ⟨⟨false,73966883⟩,⟨false,74228102⟩⟩,
        ⟨⟨true,7307312⟩,⟨true,7272464⟩⟩, ⟨⟨false,732781⟩,⟨false,737426⟩⟩,
        ⟨⟨true,75836⟩,⟨true,75160⟩⟩, ⟨⟨false,7790⟩,⟨false,7946⟩⟩, ⟨⟨true,887⟩,⟨true,786⟩⟩,
        ⟨⟨false,49⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,27⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2067421018379⟩,⟨false,2067666651095⟩⟩, [
        ⟨⟨false,2062878901130⟩,⟨false,2063128001462⟩⟩,
        ⟨⟨true,94295727992⟩,⟨true,94189691484⟩⟩, ⟨⟨false,9054551075⟩,⟨false,9069641093⟩⟩,
        ⟨⟨true,759274553⟩,⟨true,757255536⟩⟩, ⟨⟨false,74429313⟩,⟨false,74696406⟩⟩,
        ⟨⟨true,7230001⟩,⟨true,7194808⟩⟩, ⟨⟨false,730808⟩,⟨false,735499⟩⟩,
        ⟨⟨true,75341⟩,⟨true,74622⟩⟩, ⟨⟨false,7731⟩,⟨false,7940⟩⟩, ⟨⟨true,897⟩,⟨true,747⟩⟩,
        ⟨⟨false,32⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,59⟩⟩], [
        ⟨⟨false,2067421018379⟩,⟨false,2067666651095⟩⟩,
        ⟨⟨true,94675940917⟩,⟨true,94569549710⟩⟩, ⟨⟨false,9091885349⟩,⟨false,9107053275⟩⟩,
        ⟨⟨true,762896166⟩,⟨true,760865109⟩⟩, ⟨⟨false,74796007⟩,⟨false,75064819⟩⟩,
        ⟨⟨true,7267705⟩,⟨true,7232285⟩⟩, ⟨⟨false,734716⟩,⟨false,739436⟩⟩,
        ⟨⟨true,75758⟩,⟨true,75033⟩⟩, ⟨⟨false,7777⟩,⟨false,7981⟩⟩, ⟨⟨true,903⟩,⟨true,754⟩⟩,
        ⟨⟨false,33⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,59⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2317025160535⟩,⟨false,2317330010103⟩⟩, [
        ⟨⟨false,2311550852374⟩,⟨false,2311859826765⟩⟩,
        ⟨⟨true,73208090249⟩,⟨true,73086943735⟩⟩, ⟨⟨false,10913295933⟩,⟨false,10930314563⟩⟩,
        ⟨⟨true,589455172⟩,⟨true,587192679⟩⟩, ⟨⟨false,90447201⟩,⟨false,90751332⟩⟩,
        ⟨⟨true,5676627⟩,⟨true,5636093⟩⟩, ⟨⟨false,885024⟩,⟨false,890479⟩⟩,
        ⟨⟨true,59739⟩,⟨true,58890⟩⟩, ⟨⟨false,9318⟩,⟨false,9581⟩⟩, ⟨⟨true,754⟩,⟨true,554⟩⟩,
        ⟨⟨false,28⟩,⟨false,223⟩⟩, ⟨⟨true,102⟩,⟨false,91⟩⟩], [
        ⟨⟨false,2317025160535⟩,⟨false,2317330010103⟩⟩,
        ⟨⟨true,73503121658⟩,⟨true,73381652718⟩⟩, ⟨⟨false,10958670110⟩,⟨false,10975761961⟩⟩,
        ⟨⟨true,592297202⟩,⟨true,590021866⟩⟩, ⟨⟨false,90891289⟩,⟨false,91197355⟩⟩,
        ⟨⟨true,5706493⟩,⟨true,5665700⟩⟩, ⟨⟨false,889737⟩,⟨false,895226⟩⟩,
        ⟨⟨true,60073⟩,⟨true,59214⟩⟩, ⟨⟨false,9374⟩,⟨false,9632⟩⟩, ⟨⟨true,758⟩,⟨true,561⟩⟩,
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
    ⟨true, ⟨⟨false,1994123447484⟩,⟨false,1994784851999⟩⟩, [
        ⟨⟨false,1985481615236⟩,⟨false,1986138656288⟩⟩,
        ⟨⟨true,182276604895⟩,⟨true,182100286543⟩⟩,
        ⟨⟨false,17230444331⟩,⟨false,17261993325⟩⟩, ⟨⟨true,1679873428⟩,⟨true,1675018128⟩⟩,
        ⟨⟨false,166602445⟩,⟨false,167296018⟩⟩, ⟨⟨true,16985169⟩,⟨true,16890131⟩⟩,
        ⟨⟨false,1739571⟩,⟨false,1752291⟩⟩, ⟨⟨true,183204⟩,⟨true,181504⟩⟩,
        ⟨⟨false,19128⟩,⟨false,19381⟩⟩, ⟨⟨true,2087⟩,⟨true,2017⟩⟩,
        ⟨⟨false,196⟩,⟨false,247⟩⟩, ⟨⟨true,52⟩,⟨true,2⟩⟩], [
        ⟨⟨false,1994123447484⟩,⟨false,1994784851999⟩⟩,
        ⟨⟨true,183118093866⟩,⟨true,182940485119⟩⟩,
        ⟨⟨false,17314022895⟩,⟨false,17345801247⟩⟩, ⟨⟨true,1688382595⟩,⟨true,1683492278⟩⟩,
        ⟨⟨false,167475334⟩,⟨false,168173883⟩⟩, ⟨⟨true,17076945⟩,⟨true,16981224⟩⟩,
        ⟨⟨false,1749181⟩,⟨false,1761993⟩⟩, ⟨⟨true,184243⟩,⟨true,182527⟩⟩,
        ⟨⟨false,19240⟩,⟨false,19493⟩⟩, ⟨⟨true,2098⟩,⟨true,2029⟩⟩,
        ⟨⟨false,197⟩,⟨false,247⟩⟩, ⟨⟨true,52⟩,⟨true,2⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,2882298027859⟩,⟨false,2883209336403⟩⟩, [
        ⟨⟨false,2873014577044⟩,⟨false,2873920385744⟩⟩,
        ⟨⟨true,212721403268⟩,⟨true,212480163006⟩⟩,
        ⟨⟨false,18510932399⟩,⟨false,18548809705⟩⟩, ⟨⟨true,1739434574⟩,⟨true,1734090696⟩⟩,
        ⟨⟨false,169468784⟩,⟨false,170198114⟩⟩, ⟨⟨true,17131392⟩,⟨true,17033783⟩⟩,
        ⟨⟨false,1746920⟩,⟨false,1759854⟩⟩, ⟨⟨true,183624⟩,⟨true,181869⟩⟩,
        ⟨⟨false,19129⟩,⟨false,19430⟩⟩, ⟨⟨true,2119⟩,⟨true,2001⟩⟩,
        ⟨⟨false,180⟩,⟨false,279⟩⟩, ⟨⟨true,84⟩,⟨false,14⟩⟩], [
        ⟨⟨false,2882298027859⟩,⟨false,2883209336403⟩⟩,
        ⟨⟨true,213592641046⟩,⟨true,213349965858⟩⟩,
        ⟨⟨false,18595947754⟩,⟨false,18634066915⟩⟩, ⟨⟨true,1748016740⟩,⟨true,1742636879⟩⟩,
        ⟨⟨false,170345365⟩,⟨false,171079744⟩⟩, ⟨⟨true,17223366⟩,⟨true,17125071⟩⟩,
        ⟨⟨false,1756541⟩,⟨false,1769565⟩⟩, ⟨⟨true,184663⟩,⟨true,182893⟩⟩,
        ⟨⟨false,19241⟩,⟨false,19542⟩⟩, ⟨⟨true,2130⟩,⟨true,2013⟩⟩,
        ⟨⟨false,181⟩,⟨false,279⟩⟩, ⟨⟨true,84⟩,⟨false,14⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,3233702514460⟩,⟨false,3234732719504⟩⟩, [
        ⟨⟨false,3224269290484⟩,⟨false,3225294163177⟩⟩,
        ⟨⟨true,204304387111⟩,⟨true,204040757158⟩⟩,
        ⟨⟨false,18809671144⟩,⟨false,18848549580⟩⟩, ⟨⟨true,1727069918⟩,⟨true,1721660354⟩⟩,
        ⟨⟨false,170024428⟩,⟨false,170758578⟩⟩, ⟨⟨true,17105138⟩,⟨true,17007149⟩⟩,
        ⟨⟨false,1748186⟩,⟨false,1761184⟩⟩, ⟨⟨true,183578⟩,⟨true,181775⟩⟩,
        ⟨⟨false,19114⟩,⟨false,19463⟩⟩, ⟨⟨true,2135⟩,⟨true,1969⟩⟩,
        ⟨⟨false,164⟩,⟨false,311⟩⟩, ⟨⟨true,100⟩,⟨false,46⟩⟩], [
        ⟨⟨false,3233702514460⟩,⟨false,3234732719504⟩⟩,
        ⟨⟨true,205169412475⟩,⟨true,204904368318⟩⟩,
        ⟨⟨false,18894966035⟩,⟨false,18934085629⟩⟩, ⟨⟨true,1735638892⟩,⟨true,1730193266⟩⟩,
        ⟨⟨false,170901654⟩,⟨false,171640862⟩⟩, ⟨⟨true,17197079⟩,⟨true,17098405⟩⟩,
        ⟨⟨false,1757810⟩,⟨false,1770897⟩⟩, ⟨⟨true,184617⟩,⟨true,182799⟩⟩,
        ⟨⟨false,19226⟩,⟨false,19575⟩⟩, ⟨⟨true,2146⟩,⟨true,1981⟩⟩,
        ⟨⟨false,165⟩,⟨false,311⟩⟩, ⟨⟨true,100⟩,⟨false,46⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,3357202075259⟩,⟨false,3358299004980⟩⟩, [
        ⟨⟨false,3347326858944⟩,⟨false,3348418843658⟩⟩,
        ⟨⟨true,194095138810⟩,⟨true,193824102843⟩⟩,
        ⟨⟨false,19690868416⟩,⟨false,19730867640⟩⟩, ⟨⟨true,1648042531⟩,⟨true,1642508080⟩⟩,
        ⟨⟨false,177364117⟩,⟨false,178113522⟩⟩, ⟨⟨true,16402108⟩,⟨true,16301954⟩⟩,
        ⟨⟨false,1817331⟩,⟨false,1830656⟩⟩, ⟨⟨true,176637⟩,⟨true,174760⟩⟩,
        ⟨⟨false,19805⟩,⟨false,20204⟩⟩, ⟨⟨true,2083⟩,⟨true,1869⟩⟩,
        ⟨⟨false,151⟩,⟨false,346⟩⟩, ⟨⟨true,116⟩,⟨false,78⟩⟩], [
        ⟨⟨false,3357202075259⟩,⟨false,3358299004980⟩⟩,
        ⟨⟨true,194920528061⟩,⟨true,194648083980⟩⟩,
        ⟨⟨false,19779845896⟩,⟨false,19820085776⟩⟩, ⟨⟨true,1656258556⟩,⟨true,1650688076⟩⟩,
        ⟨⟨false,178276069⟩,⟨false,179030568⟩⟩, ⟨⟨true,16490557⟩,⟨true,16389704⟩⟩,
        ⟨⟨false,1827315⟩,⟨false,1840731⟩⟩, ⟨⟨true,177638⟩,⟨true,175747⟩⟩,
        ⟨⟨false,19919⟩,⟨false,20320⟩⟩, ⟨⟨true,2094⟩,⟨true,1881⟩⟩,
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
        (hz : (⟨⟨false,687194767360⟩,⟨false,695784701952⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 1 bands d0 d1 θ :=
    enclose (p := 1) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,687194767360⟩,⟨false,695784701952⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z67B0
