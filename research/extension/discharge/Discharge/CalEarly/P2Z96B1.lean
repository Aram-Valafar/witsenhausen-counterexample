import Discharge.CalEarly.P2Z96D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z96B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P2Z96D

set_option maxHeartbeats 4000000
set_option maxRecDepth 12000
set_option Elab.async false

private def grid : List SN := [
    ⟨true,1099511627776⟩, ⟨true,1082331758592⟩, ⟨true,1065151889408⟩, ⟨true,1047972020224⟩,
    ⟨true,1030792151040⟩, ⟨true,1013612281856⟩, ⟨true,996432412672⟩, ⟨true,979252543488⟩,
    ⟨true,962072674304⟩, ⟨true,944892805120⟩, ⟨true,927712935936⟩, ⟨true,910533066752⟩,
    ⟨true,893353197568⟩, ⟨true,876173328384⟩, ⟨true,858993459200⟩, ⟨true,841813590016⟩,
    ⟨true,824633720832⟩, ⟨true,807453851648⟩, ⟨true,790273982464⟩, ⟨true,773094113280⟩,
    ⟨true,755914244096⟩, ⟨true,738734374912⟩, ⟨true,721554505728⟩, ⟨true,704374636544⟩,
    ⟨true,687194767360⟩, ⟨true,670014898176⟩, ⟨true,652835028992⟩, ⟨true,635655159808⟩,
    ⟨true,618475290624⟩, ⟨true,601295421440⟩, ⟨true,584115552256⟩, ⟨true,566935683072⟩,
    ⟨true,549755813888⟩, ⟨true,532575944704⟩, ⟨true,515396075520⟩, ⟨true,498216206336⟩,
    ⟨true,481036337152⟩, ⟨true,463856467968⟩, ⟨true,446676598784⟩, ⟨true,429496729600⟩,
    ⟨true,412316860416⟩, ⟨true,395136991232⟩, ⟨true,377957122048⟩, ⟨true,360777252864⟩,
    ⟨true,343597383680⟩, ⟨true,326417514496⟩, ⟨true,309237645312⟩, ⟨true,292057776128⟩,
    ⟨true,274877906944⟩, ⟨true,257698037760⟩, ⟨true,240518168576⟩, ⟨true,223338299392⟩,
    ⟨true,206158430208⟩, ⟨true,188978561024⟩, ⟨true,171798691840⟩, ⟨true,154618822656⟩,
    ⟨true,137438953472⟩, ⟨true,120259084288⟩, ⟨true,103079215104⟩, ⟨true,85899345920⟩,
    ⟨true,68719476736⟩, ⟨true,51539607552⟩, ⟨true,34359738368⟩, ⟨true,17179869184⟩,
    ⟨false,0⟩, ⟨false,17179869184⟩, ⟨false,34359738368⟩, ⟨false,51539607552⟩,
    ⟨false,68719476736⟩, ⟨false,85899345920⟩, ⟨false,103079215104⟩, ⟨false,120259084288⟩,
    ⟨false,137438953472⟩, ⟨false,154618822656⟩, ⟨false,171798691840⟩, ⟨false,188978561024⟩,
    ⟨false,206158430208⟩, ⟨false,223338299392⟩, ⟨false,240518168576⟩, ⟨false,257698037760⟩,
    ⟨false,274877906944⟩, ⟨false,292057776128⟩, ⟨false,309237645312⟩, ⟨false,326417514496⟩,
    ⟨false,343597383680⟩, ⟨false,360777252864⟩, ⟨false,377957122048⟩, ⟨false,395136991232⟩,
    ⟨false,412316860416⟩, ⟨false,429496729600⟩, ⟨false,446676598784⟩, ⟨false,463856467968⟩,
    ⟨false,481036337152⟩, ⟨false,498216206336⟩, ⟨false,515396075520⟩, ⟨false,532575944704⟩,
    ⟨false,549755813888⟩, ⟨false,566935683072⟩, ⟨false,584115552256⟩, ⟨false,601295421440⟩,
    ⟨false,618475290624⟩, ⟨false,635655159808⟩, ⟨false,652835028992⟩, ⟨false,670014898176⟩,
    ⟨false,687194767360⟩, ⟨false,704374636544⟩, ⟨false,721554505728⟩, ⟨false,738734374912⟩,
    ⟨false,755914244096⟩, ⟨false,773094113280⟩, ⟨false,790273982464⟩, ⟨false,807453851648⟩,
    ⟨false,824633720832⟩, ⟨false,841813590016⟩, ⟨false,858993459200⟩, ⟨false,876173328384⟩,
    ⟨false,893353197568⟩, ⟨false,910533066752⟩, ⟨false,927712935936⟩, ⟨false,944892805120⟩,
    ⟨false,962072674304⟩, ⟨false,979252543488⟩, ⟨false,996432412672⟩,
    ⟨false,1013612281856⟩, ⟨false,1030792151040⟩, ⟨false,1047972020224⟩,
    ⟨false,1065151889408⟩, ⟨false,1082331758592⟩, ⟨false,1099511627776⟩]

private def midA : Iv := ⟨⟨false,14938251639271⟩,⟨false,14940331956629⟩⟩
private def halfA : Iv := ⟨⟨false,3802368371839⟩,⟨false,3802416589215⟩⟩
private def midB : Iv := ⟨⟨false,22757985284590⟩,⟨false,22760182156385⟩⟩
private def halfB : Iv := ⟨⟨false,4017365273474⟩,⟨false,4017433610546⟩⟩
private def midDiff : Iv := ⟨⟨true,7819850199759⟩,⟨true,7819733645317⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3894910864105⟩,⟨true,3894845683252⟩⟩,
    ⟨⟨false,129455504137⟩,⟨false,129455940358⟩⟩, ⟨⟨false,830311064⟩,⟨false,830409232⟩⟩,
    ⟨⟨true,15597250⟩,⟨true,15596212⟩⟩, ⟨⟨true,781117⟩,⟨true,781046⟩⟩,
    ⟨⟨false,14788⟩,⟨false,14794⟩⟩, ⟨⟨false,825⟩,⟨false,829⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3894848123189⟩,⟨false,3894908456544⟩⟩,
    ⟨⟨false,132081261027⟩,⟨false,132082263945⟩⟩, ⟨⟨false,1183005859⟩,⟨false,1183103815⟩⟩,
    ⟨⟨true,13610025⟩,⟨true,13609877⟩⟩, ⟨⟨true,1050969⟩,⟨true,1050868⟩⟩,
    ⟨⟨false,10867⟩,⟨false,10871⟩⟩, ⟨⟨false,1370⟩,⟨false,1374⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1190250896401⟩,⟨false,1190591663862⟩⟩, [
        ⟨⟨false,1183848926554⟩,⟨false,1184194049619⟩⟩,
        ⟨⟨true,122604039107⟩,⟨true,122489352987⟩⟩,
        ⟨⟨false,12753899281⟩,⟨false,12774625530⟩⟩, ⟨⟨true,1339286620⟩,⟨true,1336136116⟩⟩,
        ⟨⟨false,140807586⟩,⟨false,141249030⟩⟩, ⟨⟨true,14982217⟩,⟨true,14923147⟩⟩,
        ⟨⟨false,1590129⟩,⟨false,1597831⟩⟩, ⟨⟨true,171298⟩,⟨true,170291⟩⟩,
        ⟨⟨false,18312⟩,⟨false,18467⟩⟩, ⟨⟨true,2021⟩,⟨true,1958⟩⟩,
        ⟨⟨false,190⟩,⟨false,240⟩⟩, ⟨⟨true,49⟩,⟨true,0⟩⟩], [
        ⟨⟨false,1190250896401⟩,⟨false,1190591663862⟩⟩,
        ⟨⟨true,123274786440⟩,⟨true,123160061681⟩⟩,
        ⟨⟨false,12824583418⟩,⟨false,12845368851⟩⟩, ⟨⟨true,1346790558⟩,⟨true,1343627627⟩⟩,
        ⟨⟨false,141605870⟩,⟨false,142049330⟩⟩, ⟨⟨true,15068012⟩,⟨true,15008647⟩⟩,
        ⟨⟨false,1599331⟩,⟨false,1607072⟩⟩, ⟨⟨true,172300⟩,⟨true,171284⟩⟩,
        ⟨⟨false,18420⟩,⟨false,18576⟩⟩, ⟨⟨true,2031⟩,⟨true,1971⟩⟩,
        ⟨⟨false,191⟩,⟨false,241⟩⟩, ⟨⟨true,49⟩,⟨true,0⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,2004859496624⟩,⟨false,2005381563277⟩⟩, [
        ⟨⟨false,1996156752546⟩,⟨false,1996685623224⟩⟩,
        ⟨⟨true,183344468425⟩,⟨true,183161455262⟩⟩,
        ⟨⟨false,17341365611⟩,⟨false,17371749340⟩⟩, ⟨⟨true,1691309684⟩,⟨true,1687049539⟩⟩,
        ⟨⟨false,167943903⟩,⟨false,168501972⟩⟩, ⟨⟨true,17113628⟩,⟨true,17042846⟩⟩,
        ⟨⟨false,1757230⟩,⟨false,1766098⟩⟩, ⟨⟨true,184711⟩,⟨true,183560⟩⟩,
        ⟨⟨false,19356⟩,⟨false,19562⟩⟩, ⟨⟨true,2132⟩,⟨true,2018⟩⟩,
        ⟨⟨false,176⟩,⟨false,274⟩⟩, ⟨⟨true,81⟩,⟨false,16⟩⟩], [
        ⟨⟨false,2004859496624⟩,⟨false,2005381563277⟩⟩,
        ⟨⟨true,184191216644⟩,⟨true,184008162989⟩⟩,
        ⟨⟨false,17425660163⟩,⟨false,17456118807⟩⟩, ⟨⟨true,1699879325⟩,⟨true,1695604235⟩⟩,
        ⟨⟨false,168826006⟩,⟨false,169386404⟩⟩, ⟨⟨true,17206121⟩,⟨true,17135011⟩⟩,
        ⟨⟨false,1766963⟩,⟨false,1775876⟩⟩, ⟨⟨true,185755⟩,⟨true,184595⟩⟩,
        ⟨⟨false,19466⟩,⟨false,19677⟩⟩, ⟨⟨true,2142⟩,⟨true,2031⟩⟩,
        ⟨⟨false,177⟩,⟨false,276⟩⟩, ⟨⟨true,81⟩,⟨false,16⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2545995441826⟩,⟨false,2546603772070⟩⟩, [
        ⟨⟨false,2536707228525⟩,⟨false,2537323403113⟩⟩,
        ⟨⟨true,208096233099⟩,⟨true,207872574849⟩⟩,
        ⟨⟨false,18508627639⟩,⟨false,18542864132⟩⟩, ⟨⟨true,1748351290⟩,⟨true,1743800665⟩⟩,
        ⟨⟨false,170772184⟩,⟨false,171350360⟩⟩, ⟨⟨true,17258894⟩,⟨true,17186748⟩⟩,
        ⟨⟨false,1764664⟩,⟨false,1773653⟩⟩, ⟨⟨true,185132⟩,⟨true,183927⟩⟩,
        ⟨⟨false,19356⟩,⟨false,19610⟩⟩, ⟨⟨true,2164⟩,⟨true,2002⟩⟩,
        ⟨⟨false,160⟩,⟨false,306⟩⟩, ⟨⟨true,113⟩,⟨false,32⟩⟩], [
        ⟨⟨false,2545995441826⟩,⟨false,2546603772070⟩⟩,
        ⟨⟨true,208971449348⟩,⟨true,208747746975⟩⟩,
        ⟨⟨false,18594340762⟩,⟨false,18628655232⟩⟩, ⟨⟨true,1756993431⟩,⟨true,1752427547⟩⟩,
        ⟨⟨false,171658026⟩,⟨false,172238556⟩⟩, ⟨⟨true,17351584⟩,⟨true,17279110⟩⟩,
        ⟨⟨false,1774404⟩,⟨false,1783439⟩⟩, ⟨⟨true,186176⟩,⟨true,184963⟩⟩,
        ⟨⟨false,19466⟩,⟨false,19725⟩⟩, ⟨⟨true,2174⟩,⟨true,2015⟩⟩,
        ⟨⟨false,161⟩,⟨false,308⟩⟩, ⟨⟨true,113⟩,⟨false,32⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2894903222960⟩,⟨false,2895545346766⟩⟩, [
        ⟨⟨false,2885554642298⟩,⟨false,2886204806322⟩⟩,
        ⟨⟨true,213891419355⟩,⟨true,213643342855⟩⟩,
        ⟨⟨false,18628646511⟩,⟨false,18663889031⟩⟩, ⟨⟨true,1751151303⟩,⟨true,1746564986⟩⟩,
        ⟨⟨false,170839532⟩,⟨false,171418969⟩⟩, ⟨⟨true,17260661⟩,⟨true,17188432⟩⟩,
        ⟨⟨false,1764687⟩,⟨false,1773726⟩⟩, ⟨⟨true,185164⟩,⟨true,183911⟩⟩,
        ⟨⟨false,19340⟩,⟨false,19642⟩⟩, ⟨⟨true,2196⟩,⟨true,1986⟩⟩,
        ⟨⟨false,144⟩,⟨false,338⟩⟩, ⟨⟨true,145⟩,⟨false,48⟩⟩], [
        ⟨⟨false,2894903222960⟩,⟨false,2895545346766⟩⟩,
        ⟨⟨true,214768028255⟩,⟨true,214519904908⟩⟩,
        ⟨⟨false,18714393499⟩,⟨false,18749714255⟩⟩, ⟨⟨true,1759794314⟩,⟨true,1755192722⟩⟩,
        ⟨⟨false,171725396⟩,⟨false,172307188⟩⟩, ⟨⟨true,17353351⟩,⟨true,17280795⟩⟩,
        ⟨⟨false,1774427⟩,⟨false,1783512⟩⟩, ⟨⟨true,186208⟩,⟨true,184947⟩⟩,
        ⟨⟨false,19450⟩,⟨false,19757⟩⟩, ⟨⟨true,2206⟩,⟨true,1999⟩⟩,
        ⟨⟨false,145⟩,⟨false,340⟩⟩, ⟨⟨true,145⟩,⟨false,48⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,3113250345478⟩,⟨false,3113914458384⟩⟩, [
        ⟨⟨false,3103876042242⟩,⟨false,3104548326088⟩⟩,
        ⟨⟨true,211107135663⟩,⟨true,210844072634⟩⟩,
        ⟨⟨false,18679746381⟩,⟨false,18715405902⟩⟩, ⟨⟨true,1750080089⟩,⟨true,1745480520⟩⟩,
        ⟨⟨false,170863651⟩,⟨false,171443547⟩⟩, ⟨⟨true,17260111⟩,⟨true,17187826⟩⟩,
        ⟨⟨false,1764681⟩,⟨false,1773769⟩⟩, ⟨⟨true,185180⟩,⟨true,183879⟩⟩,
        ⟨⟨false,19324⟩,⟨false,19674⟩⟩, ⟨⟨true,2212⟩,⟨true,1954⟩⟩,
        ⟨⟨false,128⟩,⟨false,370⟩⟩, ⟨⟨true,161⟩,⟨false,80⟩⟩], [
        ⟨⟨false,3113250345478⟩,⟨false,3113914458384⟩⟩,
        ⟨⟨true,211983203888⟩,⟨true,211720097385⟩⟩,
        ⟨⟨false,18765505516⟩,⟨false,18801243328⟩⟩, ⟨⟨true,1758722816⟩,⟨true,1754107965⟩⟩,
        ⟨⟨false,171749524⟩,⟨false,172331772⟩⟩, ⟨⟨true,17352801⟩,⟨true,17280188⟩⟩,
        ⟨⟨false,1774421⟩,⟨false,1783555⟩⟩, ⟨⟨true,186224⟩,⟨true,184915⟩⟩,
        ⟨⟨false,19434⟩,⟨false,19789⟩⟩, ⟨⟨true,2222⟩,⟨true,1967⟩⟩,
        ⟨⟨false,129⟩,⟨false,372⟩⟩, ⟨⟨true,161⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩,
        ⟨⟨true,144⟩,⟨false,96⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,3245871947873⟩,⟨false,3246560275042⟩⟩, [
        ⟨⟨false,3236373870686⟩,⟨false,3237070699945⟩⟩,
        ⟨⟨true,205501868728⟩,⟨true,205229372487⟩⟩,
        ⟨⟨false,18926469175⟩,⟨false,18962850343⟩⟩, ⟨⟨true,1738818516⟩,⟨true,1734169383⟩⟩,
        ⟨⟨false,171394463⟩,⟨false,171977679⟩⟩, ⟨⟨true,17234403⟩,⟨true,17161874⟩⟩,
        ⟨⟨false,1765935⟩,⟨false,1775081⟩⟩, ⟨⟨true,185140⟩,⟨true,183789⟩⟩,
        ⟨⟨false,19308⟩,⟨false,19706⟩⟩, ⟨⟨true,2228⟩,⟨true,1922⟩⟩,
        ⟨⟨false,112⟩,⟨false,402⟩⟩, ⟨⟨true,177⟩,⟨false,112⟩⟩], [
        ⟨⟨false,3245871947873⟩,⟨false,3246560275042⟩⟩,
        ⟨⟨true,206372286265⟩,⟨true,206099755134⟩⟩,
        ⟨⟨false,19012494779⟩,⟨false,19048954090⟩⟩, ⟨⟨true,1747448339⟩,⟨true,1742783889⟩⟩,
        ⟨⟨false,172280976⟩,⟨false,172866550⟩⟩, ⟨⟨true,17327061⟩,⟨true,17254204⟩⟩,
        ⟨⟨false,1775677⟩,⟨false,1784869⟩⟩, ⟨⟨true,186184⟩,⟨true,184825⟩⟩,
        ⟨⟨false,19418⟩,⟨false,19821⟩⟩, ⟨⟨true,2238⟩,⟨true,1935⟩⟩,
        ⟨⟨false,113⟩,⟨false,404⟩⟩, ⟨⟨true,177⟩,⟨false,112⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩,
        ⟨⟨true,160⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,3324057705005⟩,⟨false,3324766816011⟩⟩, [
        ⟨⟨false,3314353812877⟩,⟨false,3315071744436⟩⟩,
        ⟨⟨true,199884429092⟩,⟨true,199605885966⟩⟩,
        ⟨⟨false,19336813843⟩,⟨false,19373985261⟩⟩, ⟨⟨true,1708428504⟩,⟨true,1703698145⟩⟩,
        ⟨⟨false,173674891⟩,⟨false,174266328⟩⟩, ⟨⟨true,17061141⟩,⟨true,16987777⟩⟩,
        ⟨⟨false,1779240⟩,⟨false,1788497⟩⟩, ⟨⟨true,184125⟩,⟨true,182723⟩⟩,
        ⟨⟨false,19367⟩,⟨false,19813⟩⟩, ⟨⟨true,2243⟩,⟨true,1889⟩⟩, ⟨⟨false,96⟩,⟨false,434⟩⟩,
        ⟨⟨true,193⟩,⟨false,144⟩⟩], [
        ⟨⟨false,3324057705005⟩,⟨false,3324766816011⟩⟩,
        ⟨⟨true,200739604884⟩,⟨true,200461036298⟩⟩,
        ⟨⟨false,19423983384⟩,⟨false,19461232950⟩⟩, ⟨⟨true,1716971394⟩,⟨true,1712225646⟩⟩,
        ⟨⟨false,174568090⟩,⟨false,175161897⟩⟩, ⟨⟨true,17153278⟩,⟨true,17079584⟩⟩,
        ⟨⟨false,1789022⟩,⟨false,1798328⟩⟩, ⟨⟨true,185167⟩,⟨true,183757⟩⟩,
        ⟨⟨false,19477⟩,⟨false,19928⟩⟩, ⟨⟨true,2253⟩,⟨true,1902⟩⟩, ⟨⟨false,97⟩,⟨false,436⟩⟩,
        ⟨⟨true,193⟩,⟨false,144⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩, ⟨⟨true,176⟩,⟨false,160⟩⟩,
        ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,3368796836394⟩,⟨false,3369521625946⟩⟩, [
        ⟨⟨false,3358859139727⟩,⟨false,3359592977890⟩⟩,
        ⟨⟨true,195347378864⟩,⟨true,195064921536⟩⟩,
        ⟨⟨false,19802588299⟩,⟨false,19840458301⟩⟩, ⟨⟨true,1660272963⟩,⟨true,1655442418⟩⟩,
        ⟨⟨false,178688408⟩,⟨false,179293011⟩⟩, ⟨⟨true,16535659⟩,⟨true,16460540⟩⟩,
        ⟨⟨false,1834670⟩,⟨false,1844179⟩⟩, ⟨⟨true,178262⟩,⟨true,176786⟩⟩,
        ⟨⟨false,19971⟩,⟨false,20470⟩⟩, ⟨⟨true,2199⟩,⟨true,1796⟩⟩, ⟨⟨false,81⟩,⟨false,467⟩⟩,
        ⟨⟨true,209⟩,⟨false,176⟩⟩], [
        ⟨⟨false,3368796836394⟩,⟨false,3369521625946⟩⟩,
        ⟨⟨true,196178382385⟩,⟨true,195895906693⟩⟩,
        ⟨⟨false,19892274527⟩,⟨false,19930223312⟩⟩, ⟨⟨true,1668552029⟩,⟨true,1663705909⟩⟩,
        ⟨⟨false,179609445⟩,⟨false,180216454⟩⟩, ⟨⟨true,16624842⟩,⟨true,16549381⟩⟩,
        ⟨⟨false,1844767⟩,⟨false,1854326⟩⟩, ⟨⟨true,179268⟩,⟨true,177786⟩⟩,
        ⟨⟨false,20087⟩,⟨false,20588⟩⟩, ⟨⟨true,2208⟩,⟨true,1808⟩⟩, ⟨⟨false,82⟩,⟨false,469⟩⟩,
        ⟨⟨true,209⟩,⟨false,176⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩, ⟨⟨true,192⟩,⟨false,192⟩⟩,
        ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 (grid.drop 112) = accA112 := by
    decide +kernel

private theorem integralA :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R BandAcc.zero (grid.drop 0) = accA112 :=
    joinBand grid 0 stepA0 <|
    joinBand grid 16 stepA16 <|
    joinBand grid 32 stepA32 <|
    joinBand grid 48 stepA48 <|
    joinBand grid 64 stepA64 <|
    joinBand grid 80 stepA80 <|
    joinBand grid 96 stepA96 <|
    stepA112

private def accB0 : BandAcc :=
    ⟨true, ⟨⟨false,3210831692509⟩,⟨false,3212212697773⟩⟩, [
        ⟨⟨false,3192717933701⟩,⟨false,3194105258921⟩⟩,
        ⟨⟨true,338759806888⟩,⟨true,338394711072⟩⟩,
        ⟨⟨false,36084563641⟩,⟨false,36148348843⟩⟩, ⟨⟨true,3880122934⟩,⟨true,3870443127⟩⟩,
        ⟨⟨false,417479362⟩,⟨false,418848313⟩⟩, ⟨⟨true,45457619⟩,⟨true,45271866⟩⟩,
        ⟨⟨false,4934208⟩,⟨false,4958770⟩⟩, ⟨⟨true,543553⟩,⟨true,540339⟩⟩,
        ⟨⟨false,59422⟩,⟨false,59867⟩⟩, ⟨⟨true,6636⟩,⟨true,6548⟩⟩,
        ⟨⟨false,704⟩,⟨false,759⟩⟩, ⟨⟨true,105⟩,⟨true,56⟩⟩], [
        ⟨⟨false,3210831692509⟩,⟨false,3212212697773⟩⟩,
        ⟨⟨true,340703502794⟩,⟨true,340337660304⟩⟩,
        ⟨⟨false,36294143426⟩,⟨false,36358171712⟩⟩, ⟨⟨true,3902895647⟩,⟨true,3893170875⟩⟩,
        ⟨⟨false,419956555⟩,⟨false,421332547⟩⟩, ⟨⟨true,45729925⟩,⟨true,45543156⟩⟩,
        ⟨⟨false,4964046⟩,⟨false,4988756⟩⟩, ⟨⟨true,546869⟩,⟨true,543632⟩⟩,
        ⟨⟨false,59787⟩,⟨false,60237⟩⟩, ⟨⟨true,6679⟩,⟨true,6588⟩⟩,
        ⟨⟨false,708⟩,⟨false,765⟩⟩, ⟨⟨true,106⟩,⟨true,57⟩⟩, ⟨⟨true,13⟩,⟨false,37⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,4879765753642⟩,⟨false,4881745878244⟩⟩, [
        ⟨⟨false,4856662776583⟩,⟨false,4858652513666⟩⟩,
        ⟨⟨true,466831386046⟩,⟨true,466305454392⟩⟩,
        ⟨⟨false,46033015149⟩,⟨false,46119010749⟩⟩, ⟨⟨true,4665008616⟩,⟨true,4652757503⟩⟩,
        ⟨⟨false,479630228⟩,⟨false,481273925⟩⟩, ⟨⟨true,50469949⟩,⟨true,50256085⟩⟩,
        ⟨⟨false,5337348⟩,⟨false,5364741⟩⟩, ⟨⟨true,576705⟩,⟨true,573187⟩⟩,
        ⟨⟨false,62102⟩,⟨false,62609⟩⟩, ⟨⟨true,6888⟩,⟨true,6747⟩⟩,
        ⟨⟨false,701⟩,⟨false,804⟩⟩, ⟨⟨true,137⟩,⟨true,40⟩⟩], [
        ⟨⟨false,4879765753642⟩,⟨false,4881745878244⟩⟩,
        ⟨⟨true,469167585768⟩,⟨true,468640750253⟩⟩,
        ⟨⟨false,46273765740⟩,⟨false,46360052232⟩⟩, ⟨⟨true,4690288015⟩,⟨true,4677985089⟩⟩,
        ⟨⟨false,482309629⟩,⟨false,483961185⟩⟩, ⟨⟨true,50758832⟩,⟨true,50543857⟩⟩,
        ⟨⟨false,5368542⟩,⟨false,5396087⟩⟩, ⟨⟨true,580135⟩,⟨true,576591⟩⟩,
        ⟨⟨false,62476⟩,⟨false,62989⟩⟩, ⟨⟨true,6931⟩,⟨true,6789⟩⟩,
        ⟨⟨false,705⟩,⟨false,810⟩⟩, ⟨⟨true,138⟩,⟨true,41⟩⟩, ⟨⟨true,29⟩,⟨false,69⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,5718848889323⟩,⟨false,5721071173639⟩⟩, [
        ⟨⟨false,5694768866811⟩,⟨false,5697001940183⟩⟩,
        ⟨⟨true,506691433839⟩,⟨true,506095742729⟩⟩,
        ⟨⟨false,47981360280⟩,⟨false,48073963002⟩⟩, ⟨⟨true,4763518655⟩,⟨true,4750758321⟩⟩,
        ⟨⟨false,484673559⟩,⟨false,486353443⟩⟩, ⟨⟨true,50736983⟩,⟨true,50520623⟩⟩,
        ⟨⟨false,5351432⟩,⟨false,5379020⟩⟩, ⟨⟨true,577498⟩,⟨true,573927⟩⟩,
        ⟨⟨false,62122⟩,⟨false,62677⟩⟩, ⟨⟨true,6920⟩,⟨true,6731⟩⟩,
        ⟨⟨false,685⟩,⟨false,836⟩⟩, ⟨⟨true,169⟩,⟨true,24⟩⟩], [
        ⟨⟨false,5718848889323⟩,⟨false,5721071173639⟩⟩,
        ⟨⟨true,509076810418⟩,⟨true,508480183503⟩⟩,
        ⟨⟨false,48224640011⟩,⟨false,48317540304⟩⟩, ⟨⟨true,4788931359⟩,⟨true,4776118579⟩⟩,
        ⟨⟨false,487360031⟩,⟨false,489047823⟩⟩, ⟨⟨true,51026249⟩,⟨true,50808780⟩⟩,
        ⟨⟨false,5382647⟩,⟨false,5410387⟩⟩, ⟨⟨true,580930⟩,⟨true,577332⟩⟩,
        ⟨⟨false,62496⟩,⟨false,63057⟩⟩, ⟨⟨true,6963⟩,⟨true,6773⟩⟩,
        ⟨⟨false,689⟩,⟨false,842⟩⟩, ⟨⟨true,170⟩,⟨true,25⟩⟩, ⟨⟨true,45⟩,⟨false,101⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,6126900310509⟩,⟨false,6129211941555⟩⟩, [
        ⟨⟨false,6102740536071⟩,⟨false,6105063129698⟩⟩,
        ⟨⟨true,513985972707⟩,⟨true,513360103436⟩⟩,
        ⟨⟨false,48140012265⟩,⟨false,48233923309⟩⟩, ⟨⟨true,4767370451⟩,⟨true,4754561512⟩⟩,
        ⟨⟨false,484769591⟩,⟨false,486451246⟩⟩, ⟨⟨true,50739572⟩,⟨true,50523112⟩⟩,
        ⟨⟨false,5351479⟩,⟨false,5379115⟩⟩, ⟨⟨true,577530⟩,⟨true,573911⟩⟩,
        ⟨⟨false,62106⟩,⟨false,62709⟩⟩, ⟨⟨true,6952⟩,⟨true,6715⟩⟩,
        ⟨⟨false,669⟩,⟨false,868⟩⟩, ⟨⟨true,201⟩,⟨true,8⟩⟩], [
        ⟨⟨false,6126900310509⟩,⟨false,6129211941555⟩⟩,
        ⟨⟨true,516373266009⟩,⟨true,515746455592⟩⟩,
        ⟨⟨false,48383340266⟩,⟨false,48477549277⟩⟩, ⟨⟨true,4792784431⟩,⟨true,4779923032⟩⟩,
        ⟨⟨false,487456098⟩,⟨false,489145660⟩⟩, ⟨⟨true,51028839⟩,⟨true,50811271⟩⟩,
        ⟨⟨false,5382694⟩,⟨false,5410482⟩⟩, ⟨⟨true,580962⟩,⟨true,577316⟩⟩,
        ⟨⟨false,62480⟩,⟨false,63089⟩⟩, ⟨⟨true,6995⟩,⟨true,6757⟩⟩,
        ⟨⟨false,673⟩,⟨false,874⟩⟩, ⟨⟨true,202⟩,⟨true,9⟩⟩, ⟨⟨true,61⟩,⟨false,133⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,6318834550982⟩,⟨false,6321189422194⟩⟩, [
        ⟨⟨false,6294653639612⟩,⟨false,6297019580543⟩⟩,
        ⟨⟨true,511670196689⟩,⟨true,511031050332⟩⟩,
        ⟨⟨false,48182011282⟩,⟨false,48276247810⟩⟩, ⟨⟨true,4766492437⟩,⟨true,4753673335⟩⟩,
        ⟨⟨false,484789409⟩,⟨false,486471425⟩⟩, ⟨⟨true,50739124⟩,⟨true,50522609⟩⟩,
        ⟨⟨false,5351471⟩,⟨false,5379155⟩⟩, ⟨⟨true,577547⟩,⟨true,573880⟩⟩,
        ⟨⟨false,62090⟩,⟨false,62741⟩⟩, ⟨⟨true,6969⟩,⟨true,6684⟩⟩,
        ⟨⟨false,653⟩,⟨false,900⟩⟩, ⟨⟨true,218⟩,⟨false,23⟩⟩], [
        ⟨⟨false,6318834550982⟩,⟨false,6321189422194⟩⟩,
        ⟨⟨true,514057047120⟩,⟨true,513416962152⟩⟩,
        ⟨⟨false,48425349282⟩,⟨false,48519883782⟩⟩, ⟨⟨true,4791906178⟩,⟨true,4779034616⟩⟩,
        ⟨⟨false,487475921⟩,⟨false,489165842⟩⟩, ⟨⟨true,51028390⟩,⟨true,50810768⟩⟩,
        ⟨⟨false,5382686⟩,⟨false,5410522⟩⟩, ⟨⟨true,580979⟩,⟨true,577285⟩⟩,
        ⟨⟨false,62464⟩,⟨false,63121⟩⟩, ⟨⟨true,7012⟩,⟨true,6726⟩⟩,
        ⟨⟨false,657⟩,⟨false,906⟩⟩, ⟨⟨true,219⟩,⟨false,22⟩⟩, ⟨⟨true,77⟩,⟨false,165⟩⟩,
        ⟨⟨true,145⟩,⟨false,95⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,6406154359575⟩,⟨false,6408538023863⟩⟩, [
        ⟨⟨false,6381891965721⟩,⟨false,6384286912906⟩⟩,
        ⟨⟨true,507981755966⟩,⟨true,507336583185⟩⟩,
        ⟨⟨false,48344438776⟩,⟨false,48439147464⟩⟩, ⟨⟨true,4759060779⟩,⟨true,4746211680⟩⟩,
        ⟨⟨false,485141217⟩,⟨false,486825243⟩⟩, ⟨⟨true,50721979⟩,⟨true,50505307⟩⟩,
        ⟨⟨false,5352308⟩,⟨false,5380045⟩⟩, ⟨⟨true,577527⟩,⟨true,573811⟩⟩,
        ⟨⟨false,62074⟩,⟨false,62773⟩⟩, ⟨⟨true,6985⟩,⟨true,6652⟩⟩,
        ⟨⟨false,637⟩,⟨false,932⟩⟩, ⟨⟨true,234⟩,⟨false,55⟩⟩], [
        ⟨⟨false,6406154359575⟩,⟨false,6408538023863⟩⟩,
        ⟨⟨true,510364878674⟩,⟨true,509718771777⟩⟩,
        ⟨⟨false,48587953334⟩,⟨false,48682959906⟩⟩, ⟨⟨true,4784465911⟩,⟨true,4771564339⟩⟩,
        ⟨⟨false,487828161⟩,⟨false,489520092⟩⟩, ⟨⟨true,51011228⟩,⟨true,50793442⟩⟩,
        ⟨⟨false,5383523⟩,⟨false,5411412⟩⟩, ⟨⟨true,580959⟩,⟨true,577216⟩⟩,
        ⟨⟨false,62448⟩,⟨false,63153⟩⟩, ⟨⟨true,7028⟩,⟨true,6694⟩⟩,
        ⟨⟨false,641⟩,⟨false,938⟩⟩, ⟨⟨true,235⟩,⟨false,54⟩⟩, ⟨⟨true,93⟩,⟨false,197⟩⟩,
        ⟨⟨true,161⟩,⟨false,127⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,6444579603535⟩,⟨false,6446980025855⟩⟩, [
        ⟨⟨false,6420214038070⟩,⟨false,6422625890063⟩⟩,
        ⟨⟨true,505193630423⟩,⟨true,504545603168⟩⟩,
        ⟨⟨false,48550149128⟩,⟨false,48645244659⟩⟩, ⟨⟨true,4743668042⟩,⟨true,4730778343⟩⟩,
        ⟨⟨false,486308924⟩,⟨false,487996864⟩⟩, ⟨⟨true,50632245⟩,⟨true,50415161⟩⟩,
        ⟨⟨false,5359269⟩,⟨false,5387087⟩⟩, ⟨⟨true,577000⟩,⟨true,573232⟩⟩,
        ⟨⟨false,62093⟩,⟨false,62840⟩⟩, ⟨⟨true,7001⟩,⟨true,6620⟩⟩,
        ⟨⟨false,621⟩,⟨false,964⟩⟩, ⟨⟨true,250⟩,⟨false,87⟩⟩], [
        ⟨⟨false,6444579603535⟩,⟨false,6446980025855⟩⟩,
        ⟨⟨true,507569033252⟩,⟨true,506920076103⟩⟩,
        ⟨⟨false,48794249337⟩,⟨false,48889642864⟩⟩, ⟨⟨true,4769028154⟩,⟨true,4756085946⟩⟩,
        ⟨⟨false,488999373⟩,⟨false,490695222⟩⟩, ⟨⟨true,50921221⟩,⟨true,50703020⟩⟩,
        ⟨⟨false,5390507⟩,⟨false,5418478⟩⟩, ⟨⟨true,580430⟩,⟨true,576636⟩⟩,
        ⟨⟨false,62467⟩,⟨false,63220⟩⟩, ⟨⟨true,7044⟩,⟨true,6662⟩⟩,
        ⟨⟨false,625⟩,⟨false,970⟩⟩, ⟨⟨true,251⟩,⟨false,86⟩⟩, ⟨⟨true,109⟩,⟨false,229⟩⟩,
        ⟨⟨true,177⟩,⟨false,159⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,6460935107418⟩,⟨false,6463344434038⟩⟩, [
        ⟨⟨false,6436481485326⟩,⟨false,6438902313216⟩⟩,
        ⟨⟨true,503510264843⟩,⟨true,502860670615⟩⟩,
        ⟨⟨false,48725575681⟩,⟨false,48820925250⟩⟩, ⟨⟨true,4725256251⟩,⟨true,4712328878⟩⟩,
        ⟨⟨false,488255151⟩,⟨false,489948163⟩⟩, ⟨⟨true,50425074⟩,⟨true,50207322⟩⟩,
        ⟨⟨false,5381453⟩,⟨false,5409397⟩⟩, ⟨⟨true,574628⟩,⟨true,570802⟩⟩,
        ⟨⟨false,62329⟩,⟨false,63124⟩⟩, ⟨⟨true,6997⟩,⟨true,6568⟩⟩,
        ⟨⟨false,605⟩,⟨false,996⟩⟩, ⟨⟨true,266⟩,⟨false,119⟩⟩], [
        ⟨⟨false,6460935107418⟩,⟨false,6463344434038⟩⟩,
        ⟨⟨true,505876424861⟩,⟨true,505225903767⟩⟩,
        ⟨⟨false,48970652865⟩,⟨false,49066300815⟩⟩, ⟨⟨true,4750512356⟩,⟨true,4737532379⟩⟩,
        ⟨⟨false,490956750⟩,⟨false,492657686⟩⟩, ⟨⟨true,50712848⟩,⟨true,50493975⟩⟩,
        ⟨⟨false,5412824⟩,⟨false,5440918⟩⟩, ⟨⟨true,578043⟩,⟨true,574190⟩⟩,
        ⟨⟨false,62703⟩,⟨false,63507⟩⟩, ⟨⟨true,7040⟩,⟨true,6610⟩⟩,
        ⟨⟨false,609⟩,⟨false,1002⟩⟩, ⟨⟨true,267⟩,⟨false,118⟩⟩, ⟨⟨true,125⟩,⟨false,261⟩⟩,
        ⟨⟨true,193⟩,⟨false,191⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 (grid.drop 112) = accB112 := by
    decide +kernel

private theorem integralB :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R BandAcc.zero (grid.drop 0) = accB112 :=
    joinBand grid 0 stepB0 <|
    joinBand grid 16 stepB16 <|
    joinBand grid 32 stepB32 <|
    joinBand grid 48 stepB48 <|
    joinBand grid 64 stepB64 <|
    joinBand grid 80 stepB80 <|
    joinBand grid 96 stepB96 <|
    stepB112

theorem enclosed {θ : ℝ}
        (hz : (⟨⟨false,940928219924⟩,⟨false,951500447114⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 2 bands d0 d1 θ :=
    enclose (p := 2) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,940928219924⟩,⟨false,951500447114⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA112) (ab := accB112)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z96B1
