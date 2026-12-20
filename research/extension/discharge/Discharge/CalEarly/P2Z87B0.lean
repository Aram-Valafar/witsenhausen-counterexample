import Discharge.CalEarly.P2Z87D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z87B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P2Z87D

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

private def midA : Iv := ⟨⟨false,14898730569809⟩,⟨false,14900810395112⟩⟩
private def halfA : Iv := ⟨⟨false,3801453445098⟩,⟨false,3801501545270⟩⟩
private def midB : Iv := ⟨⟨false,22716251866499⟩,⟨false,22718448036654⟩⟩
private def halfB : Iv := ⟨⟨false,4016067851587⟩,⟨false,4016136096277⟩⟩
private def midDiff : Iv := ⟨⟨true,7817637641544⟩,⟨true,7817521296688⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3893765385913⟩,⟨true,3893701307745⟩⟩,
    ⟨⟨false,129447243415⟩,⟨false,129447676936⟩⟩, ⟨⟨false,828454280⟩,⟨false,828552400⟩⟩,
    ⟨⟨true,15616132⟩,⟨true,15615097⟩⟩, ⟨⟨true,779913⟩,⟨true,779845⟩⟩,
    ⟨⟨false,14820⟩,⟨false,14825⟩⟩, ⟨⟨false,823⟩,⟨false,826⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3893703263400⟩,⟨false,3893763462708⟩⟩,
    ⟨⟨false,132062236357⟩,⟨false,132063236330⟩⟩, ⟨⟨false,1181145319⟩,⟨false,1181243229⟩⟩,
    ⟨⟨true,13611986⟩,⟨true,13611842⟩⟩, ⟨⟨true,1049176⟩,⟨true,1049076⟩⟩,
    ⟨⟨false,10883⟩,⟨false,10887⟩⟩, ⟨⟨false,1365⟩,⟨false,1369⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1184674863953⟩,⟨false,1185013400934⟩⟩, [
        ⟨⟨false,1178310697400⟩,⟨false,1178653451527⟩⟩,
        ⟨⟨true,121954868625⟩,⟨true,121842033400⟩⟩,
        ⟨⟨false,12678866549⟩,⟨false,12699221842⟩⟩, ⟨⟨true,1330578208⟩,⟨true,1327486491⟩⟩,
        ⟨⟨false,139813981⟩,⟨false,140246990⟩⟩, ⟨⟨true,14867176⟩,⟨true,14809250⟩⟩,
        ⟨⟨false,1577088⟩,⟨false,1584641⟩⟩, ⟨⟨true,169785⟩,⟨true,168799⟩⟩,
        ⟨⟨false,18143⟩,⟨false,18295⟩⟩, ⟨⟨true,1997⟩,⟨true,1940⟩⟩,
        ⟨⟨false,187⟩,⟨false,238⟩⟩, ⟨⟨true,49⟩,⟨false,1⟩⟩], [
        ⟨⟨false,1184674863953⟩,⟨false,1185013400934⟩⟩,
        ⟨⟨true,122621264759⟩,⟨true,122508385617⟩⟩,
        ⟨⟨false,12749050377⟩,⟨false,12769464370⟩⟩, ⟨⟨true,1338024638⟩,⟨true,1334920664⟩⟩,
        ⟨⟨false,140605706⟩,⟨false,141040694⟩⟩, ⟨⟨true,14952213⟩,⟨true,14894000⟩⟩,
        ⟨⟨false,1586206⟩,⟨false,1593793⟩⟩, ⟨⟨true,170779⟩,⟨true,169784⟩⟩,
        ⟨⟨false,18248⟩,⟨false,18402⟩⟩, ⟨⟨true,2008⟩,⟨true,1950⟩⟩,
        ⟨⟨false,189⟩,⟨false,239⟩⟩, ⟨⟨true,49⟩,⟨false,1⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1996529213034⟩,⟨false,1997048027361⟩⟩, [
        ⟨⟨false,1987875892500⟩,⟨false,1988401304218⟩⟩,
        ⟨⟨true,182438746926⟩,⟨true,182258696334⟩⟩,
        ⟨⟨false,17243289828⟩,⟨false,17273134083⟩⟩, ⟨⟨true,1680540327⟩,⟨true,1676358889⟩⟩,
        ⟨⟨false,166771420⟩,⟨false,167318927⟩⟩, ⟨⟨true,16982790⟩,⟨true,16913367⟩⟩,
        ⟨⟨false,1742834⟩,⟨false,1751536⟩⟩, ⟨⟨true,183078⟩,⟨true,181950⟩⟩,
        ⟨⟨false,19174⟩,⟨false,19383⟩⟩, ⟨⟨true,2106⟩,⟨true,2000⟩⟩,
        ⟨⟨false,173⟩,⟨false,272⟩⟩, ⟨⟨true,81⟩,⟨false,17⟩⟩], [
        ⟨⟨false,1996529213034⟩,⟨false,1997048027361⟩⟩,
        ⟨⟨true,183280117510⟩,⟨true,183100019121⟩⟩,
        ⟨⟨false,17326993986⟩,⟨false,17356912559⟩⟩, ⟨⟨true,1689044588⟩,⟨true,1684848403⟩⟩,
        ⟨⟨false,167646288⟩,⟨false,168196073⟩⟩, ⟨⟨true,17074463⟩,⟨true,17004723⟩⟩,
        ⟨⟨false,1752482⟩,⟨false,1761217⟩⟩, ⟨⟨true,184116⟩,⟨true,182978⟩⟩,
        ⟨⟨false,19284⟩,⟨false,19494⟩⟩, ⟨⟨true,2117⟩,⟨true,2010⟩⟩,
        ⟨⟨false,175⟩,⟨false,273⟩⟩, ⟨⟨true,81⟩,⟨false,17⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2536549664287⟩,⟨false,2537154309151⟩⟩, [
        ⟨⟨false,2527313624984⟩,⟨false,2527925880040⟩⟩,
        ⟨⟨true,207105796432⟩,⟨true,206885758634⟩⟩,
        ⟨⟨false,18405115642⟩,⟨false,18438748224⟩⟩, ⟨⟨true,1737245455⟩,⟨true,1732778481⟩⟩,
        ⟨⟨false,169579983⟩,⟨false,170147249⟩⟩, ⟨⟨true,17126874⟩,⟨true,17056105⟩⟩,
        ⟨⟨false,1750200⟩,⟨false,1759024⟩⟩, ⟨⟨true,183493⟩,⟨true,182315⟩⟩,
        ⟨⟨false,19174⟩,⟨false,19431⟩⟩, ⟨⟨true,2138⟩,⟨true,1984⟩⟩,
        ⟨⟨false,157⟩,⟨false,304⟩⟩, ⟨⟨true,113⟩,⟨false,33⟩⟩], [
        ⟨⟨false,2536549664287⟩,⟨false,2537154309151⟩⟩,
        ⟨⟨true,207975468162⟩,⟨true,207755378413⟩⟩,
        ⟨⟨false,18490228431⟩,⟨false,18523938363⟩⟩, ⟨⟨true,1745821622⟩,⟨true,1741339596⟩⟩,
        ⟨⟨false,170458556⟩,⟨false,171028121⟩⟩, ⟨⟨true,17218741⟩,⟨true,17147657⟩⟩,
        ⟨⟨false,1759856⟩,⟨false,1768713⟩⟩, ⟨⟨true,184531⟩,⟨true,183343⟩⟩,
        ⟨⟨false,19284⟩,⟨false,19542⟩⟩, ⟨⟨true,2149⟩,⟨true,1994⟩⟩,
        ⟨⟨false,159⟩,⟨false,305⟩⟩, ⟨⟨true,113⟩,⟨false,33⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2885204258751⟩,⟨false,2885842518456⟩⟩, [
        ⟨⟨false,2875908249797⟩,⟨false,2876554308783⟩⟩,
        ⟨⟨true,212875451872⟩,⟨true,212631377528⟩⟩,
        ⟨⟨false,18524353888⟩,⟨false,18558976834⟩⟩, ⟨⟨true,1740021347⟩,⟨true,1735519260⟩⟩,
        ⟨⟨false,169646625⟩,⟨false,170215132⟩⟩, ⟨⟨true,17128616⟩,⟨true,17057767⟩⟩,
        ⟨⟨false,1750223⟩,⟨false,1759095⟩⟩, ⟨⟨true,183525⟩,⟨true,182299⟩⟩,
        ⟨⟨false,19158⟩,⟨false,19463⟩⟩, ⟨⟨true,2170⟩,⟨true,1968⟩⟩,
        ⟨⟨false,141⟩,⟨false,336⟩⟩, ⟨⟨true,145⟩,⟨false,49⟩⟩], [
        ⟨⟨false,2885204258751⟩,⟨false,2885842518456⟩⟩,
        ⟨⟨true,213746504360⟩,⟨true,213502375288⟩⟩,
        ⟨⟨false,18609500185⟩,⟨false,18644200736⟩⟩, ⟨⟨true,1748598370⟩,⟨true,1744081219⟩⟩,
        ⟨⟨false,170525220⟩,⟨false,171096026⟩⟩, ⟨⟨true,17220483⟩,⟨true,17149319⟩⟩,
        ⟨⟨false,1759879⟩,⟨false,1768785⟩⟩, ⟨⟨true,184563⟩,⟨true,183327⟩⟩,
        ⟨⟨false,19268⟩,⟨false,19574⟩⟩, ⟨⟨true,2181⟩,⟨true,1978⟩⟩,
        ⟨⟨false,143⟩,⟨false,337⟩⟩, ⟨⟨true,145⟩,⟨false,49⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,3103688115118⟩,⟨false,3104348278596⟩⟩, [
        ⟨⟨false,3094366204222⟩,⟨false,3095034295779⟩⟩,
        ⟨⟨true,210076453797⟩,⟨true,209817608168⟩⟩,
        ⟨⟨false,18575816325⟩,⟨false,18610852314⟩⟩, ⟨⟨true,1738940436⟩,⟨true,1734425173⟩⟩,
        ⟨⟨false,169671010⟩,⟨false,170239975⟩⟩, ⟨⟨true,17128058⟩,⟨true,17057152⟩⟩,
        ⟨⟨false,1750218⟩,⟨false,1759138⟩⟩, ⟨⟨true,183541⟩,⟨true,182267⟩⟩,
        ⟨⟨false,19142⟩,⟨false,19495⟩⟩, ⟨⟨true,2186⟩,⟨true,1936⟩⟩,
        ⟨⟨false,125⟩,⟨false,368⟩⟩, ⟨⟨true,161⟩,⟨false,81⟩⟩], [
        ⟨⟨false,3103688115118⟩,⟨false,3104348278596⟩⟩,
        ⟨⟨true,210946960784⟩,⟨true,210688063796⟩⟩,
        ⟨⟨false,18660974900⟩,⟨false,18696088556⟩⟩, ⟨⟨true,1747517168⟩,⟨true,1742986839⟩⟩,
        ⟨⟨false,170549612⟩,⟨false,171120877⟩⟩, ⟨⟨true,17219925⟩,⟨true,17148704⟩⟩,
        ⟨⟨false,1759874⟩,⟨false,1768828⟩⟩, ⟨⟨true,184579⟩,⟨true,183295⟩⟩,
        ⟨⟨false,19252⟩,⟨false,19606⟩⟩, ⟨⟨true,2197⟩,⟨true,1946⟩⟩,
        ⟨⟨false,127⟩,⟨false,369⟩⟩, ⟨⟨true,161⟩,⟨false,81⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩,
        ⟨⟨true,144⟩,⟨false,96⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,3236574207600⟩,⟨false,3237258560638⟩⟩, [
        ⟨⟨false,3227127960366⟩,⟨false,3227820568010⟩⟩,
        ⟨⟨true,204452433798⟩,⟨true,204184271221⟩⟩,
        ⟨⟨false,18823672119⟩,⟨false,18859420736⟩⟩, ⟨⟨true,1727614154⟩,⟨true,1723049848⟩⟩,
        ⟨⟨false,170205447⟩,⟨false,170777703⟩⟩, ⟨⟨true,17102148⟩,⟨true,17031000⟩⟩,
        ⟨⟨false,1751484⟩,⟨false,1760461⟩⟩, ⟨⟨true,183499⟩,⟨true,182177⟩⟩,
        ⟨⟨false,19126⟩,⟨false,19527⟩⟩, ⟨⟨true,2202⟩,⟨true,1904⟩⟩,
        ⟨⟨false,109⟩,⟨false,400⟩⟩, ⟨⟨true,177⟩,⟨false,113⟩⟩], [
        ⟨⟨false,3236574207600⟩,⟨false,3237258560638⟩⟩,
        ⟨⟨true,205317257888⟩,⟨true,205049052452⟩⟩,
        ⟨⟨false,18909098967⟩,⟨false,18944925108⟩⟩, ⟨⟨true,1736177880⟩,⟨true,1731598474⟩⟩,
        ⟨⟨false,171084695⟩,⟨false,171659252⟩⟩, ⟨⟨true,17193985⟩,⟨true,17122522⟩⟩,
        ⟨⟨false,1761141⟩,⟨false,1770153⟩⟩, ⟨⟨true,184537⟩,⟨true,183205⟩⟩,
        ⟨⟨false,19236⟩,⟨false,19638⟩⟩, ⟨⟨true,2213⟩,⟨true,1914⟩⟩,
        ⟨⟨false,111⟩,⟨false,401⟩⟩, ⟨⟨true,177⟩,⟨false,113⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩,
        ⟨⟨true,160⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,3315024128039⟩,⟨false,3315729284326⟩⟩, [
        ⟨⟨false,3305371068956⟩,⟨false,3306084793906⟩⟩,
        ⟨⟨true,198811773024⟩,⟨true,198537622213⟩⟩,
        ⟨⟨false,19236015553⟩,⟨false,19272546182⟩⟩, ⟨⟨true,1697054384⟩,⟨true,1692409711⟩⟩,
        ⟨⟨false,172500201⟩,⟨false,173080594⟩⟩, ⟨⟨true,16927683⟩,⟨true,16855703⟩⟩,
        ⟨⟨false,1764889⟩,⟨false,1773980⟩⟩, ⟨⟨true,182479⟩,⟨true,181103⟩⟩,
        ⟨⟨false,19185⟩,⟨false,19634⟩⟩, ⟨⟨true,2217⟩,⟨true,1871⟩⟩, ⟨⟨false,93⟩,⟨false,432⟩⟩,
        ⟨⟨true,193⟩,⟨false,145⟩⟩], [
        ⟨⟨false,3315024128039⟩,⟨false,3315729284326⟩⟩,
        ⟨⟨true,199661270629⟩,⟨true,199387086235⟩⟩,
        ⟨⟨false,19322593493⟩,⟨false,19359201648⟩⟩, ⟨⟨true,1705530569⟩,⟨true,1700870734⟩⟩,
        ⟨⟨false,173386182⟩,⟨false,173968892⟩⟩, ⟨⟨true,17018996⟩,⟨true,16946700⟩⟩,
        ⟨⟨false,1774588⟩,⟨false,1783711⟩⟩, ⟨⟨true,183515⟩,⟨true,182127⟩⟩,
        ⟨⟨false,19295⟩,⟨false,19745⟩⟩, ⟨⟨true,2228⟩,⟨true,1881⟩⟩, ⟨⟨false,95⟩,⟨false,433⟩⟩,
        ⟨⟨true,193⟩,⟨false,145⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩, ⟨⟨true,176⟩,⟨false,160⟩⟩,
        ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,3359977081577⟩,⟨false,3360697957690⟩⟩, [
        ⟨⟨false,3350088870788⟩,⟨false,3350818540246⟩⟩,
        ⟨⟨true,194250764066⟩,⟨true,193972725807⟩⟩,
        ⟨⟨false,19704482062⟩,⟨false,19741705649⟩⟩, ⟨⟨true,1648596871⟩,⟨true,1643852878⟩⟩,
        ⟨⟨false,177547575⟩,⟨false,178141022⟩⟩, ⟨⟨true,16398401⟩,⟨true,16324683⟩⟩,
        ⟨⟨false,1820745⟩,⟨false,1830085⟩⟩, ⟨⟨true,176567⟩,⟨true,175119⟩⟩,
        ⟨⟨false,19797⟩,⟨false,20295⟩⟩, ⟨⟨true,2172⟩,⟨true,1776⟩⟩, ⟨⟨false,78⟩,⟨false,465⟩⟩,
        ⟨⟨true,209⟩,⟨false,177⟩⟩], [
        ⟨⟨false,3359977081577⟩,⟨false,3360697957690⟩⟩,
        ⟨⟨true,195075938250⟩,⟨true,194797873314⟩⟩,
        ⟨⟨false,19793593643⟩,⟨false,19830895396⟩⟩, ⟨⟨true,1656807328⟩,⟨true,1652047989⟩⟩,
        ⟨⟨false,178461608⟩,⟨false,179057409⟩⟩, ⟨⟨true,16486739⟩,⟨true,16412691⟩⟩,
        ⟨⟨false,1830761⟩,⟨false,1840135⟩⟩, ⟨⟨true,177568⟩,⟨true,176107⟩⟩,
        ⟨⟨false,19909⟩,⟨false,20410⟩⟩, ⟨⟨true,2182⟩,⟨true,1786⟩⟩, ⟨⟨false,80⟩,⟨false,466⟩⟩,
        ⟨⟨true,209⟩,⟨false,177⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩, ⟨⟨true,192⟩,⟨false,192⟩⟩,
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
    ⟨true, ⟨⟨false,3192723299171⟩,⟨false,3194093380090⟩⟩, [
        ⟨⟨false,3174699346745⟩,⟨false,3176075697139⟩⟩,
        ⟨⟨true,336964126917⟩,⟨true,336601872831⟩⟩,
        ⟨⟨false,35905688239⟩,⟨false,35968998189⟩⟩, ⟨⟨true,3862171911⟩,⟨true,3852560701⟩⟩,
        ⟨⟨false,415689660⟩,⟨false,417049419⟩⟩, ⟨⟨true,45277319⟩,⟨true,45092743⟩⟩,
        ⟨⟨false,4916301⟩,⟨false,4940720⟩⟩, ⟨⟨true,541750⟩,⟨true,538553⟩⟩,
        ⟨⟨false,59245⟩,⟨false,59688⟩⟩, ⟨⟨true,6621⟩,⟨true,6531⟩⟩,
        ⟨⟨false,702⟩,⟨false,757⟩⟩, ⟨⟨true,106⟩,⟨true,56⟩⟩], [
        ⟨⟨false,3192723299171⟩,⟨false,3194093380090⟩⟩,
        ⟨⟨true,338898839562⟩,⟨true,338535843607⟩⟩,
        ⟨⟨false,36114369411⟩,⟨false,36177920879⟩⟩, ⟨⟨true,3884854404⟩,⟨true,3875198508⟩⟩,
        ⟨⟨false,418157863⟩,⟨false,419524619⟩⟩, ⟨⟨true,45548723⟩,⟨true,45363138⟩⟩,
        ⟨⟨false,4946056⟩,⟨false,4970611⟩⟩, ⟨⟨true,545056⟩,⟨true,541839⟩⟩,
        ⟨⟨false,59609⟩,⟨false,60055⟩⟩, ⟨⟨true,6660⟩,⟨true,6572⟩⟩,
        ⟨⟨false,708⟩,⟨false,762⟩⟩, ⟨⟨true,106⟩,⟨true,56⟩⟩, ⟨⟨true,13⟩,⟨false,37⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,4854836781037⟩,⟨false,4856801971589⟩⟩, [
        ⟨⟨false,4831838949371⟩,⟨false,4833813682111⟩⟩,
        ⟨⟨true,464577489792⟩,⟨true,464055415007⟩⟩,
        ⟨⟨false,45823578256⟩,⟨false,45908970620⟩⟩, ⟨⟨true,4645025370⟩,⟨true,4632856248⟩⟩,
        ⟨⟨false,477710119⟩,⟨false,479343355⟩⟩, ⟨⟨true,50281448⟩,⟨true,50068870⟩⟩,
        ⟨⟨false,5318978⟩,⟨false,5346216⟩⟩, ⟨⟨true,574881⟩,⟨true,571380⟩⟩,
        ⟨⟨false,61924⟩,⟨false,62431⟩⟩, ⟨⟨true,6874⟩,⟨true,6729⟩⟩,
        ⟨⟨false,699⟩,⟨false,802⟩⟩, ⟨⟨true,138⟩,⟨true,40⟩⟩], [
        ⟨⟨false,4854836781037⟩,⟨false,4856801971589⟩⟩,
        ⟨⟨true,466903692134⟩,⟨true,466380718976⟩⟩,
        ⟨⟨false,46063364757⟩,⟨false,46149046238⟩⟩, ⟨⟨true,4670210461⟩,⟨true,4657989833⟩⟩,
        ⟨⟨false,480380302⟩,⟨false,482021339⟩⟩, ⟨⟨true,50569413⟩,⟨true,50355741⟩⟩,
        ⟨⟨false,5350085⟩,⟨false,5377469⟩⟩, ⟨⟨true,578300⟩,⟨true,574777⟩⟩,
        ⟨⟨false,62296⟩,⟨false,62807⟩⟩, ⟨⟨true,6913⟩,⟨true,6771⟩⟩,
        ⟨⟨false,705⟩,⟨false,807⟩⟩, ⟨⟨true,138⟩,⟨true,40⟩⟩, ⟨⟨true,29⟩,⟨false,69⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,5691813840530⟩,⟨false,5694019831823⟩⟩, [
        ⟨⟨false,5667839709103⟩,⟨false,5670056414439⟩⟩,
        ⟨⟨true,504373327377⟩,⟨true,503781825562⟩⟩,
        ⟨⟨false,47770448242⟩,⟨false,47862422623⟩⟩, ⟨⟨true,4743538752⟩,⟨true,4730861877⟩⟩,
        ⟨⟨false,482757620⟩,⟨false,484426974⟩⟩, ⟨⟨true,50548899⟩,⟨true,50333828⟩⟩,
        ⟨⟨false,5333095⟩,⟨false,5360529⟩⟩, ⟨⟨true,575676⟩,⟨true,572123⟩⟩,
        ⟨⟨false,61944⟩,⟨false,62499⟩⟩, ⟨⟨true,6906⟩,⟨true,6713⟩⟩,
        ⟨⟨false,683⟩,⟨false,834⟩⟩, ⟨⟨true,170⟩,⟨true,24⟩⟩], [
        ⟨⟨false,5691813840530⟩,⟨false,5694019831823⟩⟩,
        ⟨⟨true,506748708639⟩,⟨true,506156276558⟩⟩,
        ⟨⟨false,48012765966⟩,⟨false,48105036123⟩⟩, ⟨⟨true,4768857355⟩,⟨true,4756128345⟩⟩,
        ⟨⟨false,485434890⟩,⟨false,487112096⟩⟩, ⟨⟨true,50837253⟩,⟨true,50621081⟩⟩,
        ⟨⟨false,5364223⟩,⟨false,5391803⟩⟩, ⟨⟨true,579097⟩,⟨true,575520⟩⟩,
        ⟨⟨false,62316⟩,⟨false,62875⟩⟩, ⟨⟨true,6945⟩,⟨true,6755⟩⟩,
        ⟨⟨false,689⟩,⟨false,839⟩⟩, ⟨⟨true,170⟩,⟨true,24⟩⟩, ⟨⟨true,45⟩,⟨false,101⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,6099494247913⟩,⟨false,6101789155511⟩⟩, [
        ⟨⟨false,6075440098034⟩,⟨false,6077745893191⟩⟩,
        ⟨⟨true,511680293751⟩,⟨true,511058707761⟩⟩,
        ⟨⟨false,47929633598⟩,⟨false,48022915384⟩⟩, ⟨⟨true,4747409426⟩,⟨true,4734683889⟩⟩,
        ⟨⟨false,482854283⟩,⟨false,484525408⟩⟩, ⟨⟨true,50551507⟩,⟨true,50336339⟩⟩,
        ⟨⟨false,5333142⟩,⟨false,5360626⟩⟩, ⟨⟨true,575708⟩,⟨true,572107⟩⟩,
        ⟨⟨false,61928⟩,⟨false,62531⟩⟩, ⟨⟨true,6938⟩,⟨true,6697⟩⟩,
        ⟨⟨false,667⟩,⟨false,866⟩⟩, ⟨⟨true,202⟩,⟨true,8⟩⟩], [
        ⟨⟨false,6099494247913⟩,⟨false,6101789155511⟩⟩,
        ⟨⟨true,514057601173⟩,⟨true,513435079555⟩⟩,
        ⟨⟨false,48171999906⟩,⟨false,48265577863⟩⟩, ⟨⟨true,4772729315⟩,⟨true,4759951627⟩⟩,
        ⟨⟨false,485531587⟩,⟨false,487210567⟩⟩, ⟨⟨true,50839863⟩,⟨true,50623594⟩⟩,
        ⟨⟨false,5364270⟩,⟨false,5391900⟩⟩, ⟨⟨true,579129⟩,⟨true,575504⟩⟩,
        ⟨⟨false,62300⟩,⟨false,62907⟩⟩, ⟨⟨true,6977⟩,⟨true,6739⟩⟩,
        ⟨⟨false,673⟩,⟨false,871⟩⟩, ⟨⟨true,202⟩,⟨true,8⟩⟩, ⟨⟨true,61⟩,⟨false,133⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,6291565830464⟩,⟨false,6293903841796⟩⟩, [
        ⟨⟨false,6267490648658⟩,⟨false,6269839653857⟩⟩,
        ⟨⟨true,509372655358⟩,⟨true,508737810214⟩⟩,
        ⟨⟨false,47971424003⟩,⟨false,48065030224⟩⟩, ⟨⟨true,4746537365⟩,⟨true,4733801718⟩⟩,
        ⟨⟨false,482873932⟩,⟨false,484545410⟩⟩, ⟨⟨true,50551061⟩,⟨true,50335841⟩⟩,
        ⟨⟨false,5333133⟩,⟨false,5360666⟩⟩, ⟨⟨true,575725⟩,⟨true,572076⟩⟩,
        ⟨⟨false,61912⟩,⟨false,62563⟩⟩, ⟨⟨true,6955⟩,⟨true,6666⟩⟩,
        ⟨⟨false,651⟩,⟨false,898⟩⟩, ⟨⟨true,219⟩,⟨false,23⟩⟩], [
        ⟨⟨false,6291565830464⟩,⟨false,6293903841796⟩⟩,
        ⟨⟨true,511749522903⟩,⟨true,511113744655⟩⟩,
        ⟨⟨false,48213800222⟩,⟨false,48307702619⟩⟩, ⟨⟨true,4771857020⟩,⟨true,4759069220⟩⟩,
        ⟨⟨false,485551241⟩,⟨false,487230576⟩⟩, ⟨⟨true,50839417⟩,⟨true,50623096⟩⟩,
        ⟨⟨false,5364261⟩,⟨false,5391940⟩⟩, ⟨⟨true,579146⟩,⟨true,575473⟩⟩,
        ⟨⟨false,62284⟩,⟨false,62939⟩⟩, ⟨⟨true,6994⟩,⟨true,6708⟩⟩,
        ⟨⟨false,657⟩,⟨false,903⟩⟩, ⟨⟨true,219⟩,⟨false,23⟩⟩, ⟨⟨true,77⟩,⟨false,165⟩⟩,
        ⟨⟨true,145⟩,⟨false,95⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,6379092113294⟩,⟨false,6381458897345⟩⟩, [
        ⟨⟨false,6354935463375⟩,⟨false,6357313454188⟩⟩,
        ⟨⟨true,505680352080⟩,⟨true,505039477394⟩⟩,
        ⟨⟨false,48133823567⟩,⟨false,48227901325⟩⟩, ⟨⟨true,4739115462⟩,⟨true,4726349877⟩⟩,
        ⟨⟨false,483224896⟩,⟨false,484898379⟩⟩, ⟨⟨true,50533980⟩,⟨true,50318597⟩⟩,
        ⟨⟨false,5333963⟩,⟨false,5361552⟩⟩, ⟨⟨true,575706⟩,⟨true,572008⟩⟩,
        ⟨⟨false,61896⟩,⟨false,62595⟩⟩, ⟨⟨true,6971⟩,⟨true,6634⟩⟩,
        ⟨⟨false,635⟩,⟨false,930⟩⟩, ⟨⟨true,235⟩,⟨false,55⟩⟩], [
        ⟨⟨false,6379092113294⟩,⟨false,6381458897345⟩⟩,
        ⟨⟨true,508053496802⟩,⟨true,507411693505⟩⟩,
        ⟨⟨false,48376375921⟩,⟨false,48470749767⟩⟩, ⟨⟨true,4764426535⟩,⟨true,4751608786⟩⟩,
        ⟨⟨false,485902636⟩,⟨false,487583977⟩⟩, ⟨⟨true,50822311⟩,⟨true,50605833⟩⟩,
        ⟨⟨false,5365092⟩,⟨false,5392828⟩⟩, ⟨⟨true,579127⟩,⟨true,575405⟩⟩,
        ⟨⟨false,62268⟩,⟨false,62971⟩⟩, ⟨⟨true,7010⟩,⟨true,6676⟩⟩,
        ⟨⟨false,641⟩,⟨false,935⟩⟩, ⟨⟨true,235⟩,⟨false,55⟩⟩, ⟨⟨true,93⟩,⟨false,197⟩⟩,
        ⟨⟨true,161⟩,⟨false,127⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,6417672512162⟩,⟨false,6420056077437⟩⟩, [
        ⟨⟨false,6393412444725⟩,⟨false,6395807363702⟩⟩,
        ⟨⟨true,502883292965⟩,⟨true,502239558122⟩⟩,
        ⟨⟨false,48340025110⟩,⟨false,48434490159⟩⟩, ⟨⟨true,4723698231⟩,⟨true,4710892043⟩⟩,
        ⟨⟨false,484393553⟩,⟨false,486070946⟩⟩, ⟨⟨true,50444242⟩,⟨true,50228448⟩⟩,
        ⟨⟨false,5340923⟩,⟨false,5368589⟩⟩, ⟨⟨true,575181⟩,⟨true,571430⟩⟩,
        ⟨⟨false,61915⟩,⟨false,62662⟩⟩, ⟨⟨true,6987⟩,⟨true,6602⟩⟩,
        ⟨⟨false,619⟩,⟨false,962⟩⟩, ⟨⟨true,251⟩,⟨false,87⟩⟩], [
        ⟨⟨false,6417672512162⟩,⟨false,6420056077437⟩⟩,
        ⟨⟨true,505248705558⟩,⟨true,504604046331⟩⟩,
        ⟨⟨false,48583163584⟩,⟨false,48677924839⟩⟩, ⟨⟨true,4748964279⟩,⟨true,4736105893⟩⟩,
        ⟨⟨false,487074795⟩,⟨false,488760050⟩⟩, ⟨⟨true,50732299⟩,⟨true,50515406⟩⟩,
        ⟨⟨false,5372071⟩,⟨false,5399885⟩⟩, ⟨⟨true,578599⟩,⟨true,574826⟩⟩,
        ⟨⟨false,62287⟩,⟨false,63038⟩⟩, ⟨⟨true,7026⟩,⟨true,6644⟩⟩,
        ⟨⟨false,625⟩,⟨false,967⟩⟩, ⟨⟨true,251⟩,⟨false,87⟩⟩, ⟨⟨true,109⟩,⟨false,229⟩⟩,
        ⟨⟨true,177⟩,⟨false,159⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,6434121822550⟩,⟨false,6436514321849⟩⟩, [
        ⟨⟨false,6409773305880⟩,⟨false,6412177230710⟩⟩,
        ⟨⟨true,501191343674⟩,⟨true,500546037171⟩⟩,
        ⟨⟨false,48516234654⟩,⟨false,48610954577⟩⟩, ⟨⟨true,4705215818⟩,⟨true,4692371860⟩⟩,
        ⟨⟨false,486346040⟩,⟨false,488028508⟩⟩, ⟨⟨true,50236533⟩,⟨true,50020070⟩⟩,
        ⟨⟨false,5363153⟩,⟨false,5390943⟩⟩, ⟨⟨true,572806⟩,⟨true,568996⟩⟩,
        ⟨⟨false,62151⟩,⟨false,62946⟩⟩, ⟨⟨true,6983⟩,⟨true,6550⟩⟩,
        ⟨⟨false,603⟩,⟨false,994⟩⟩, ⟨⟨true,267⟩,⟨false,119⟩⟩], [
        ⟨⟨false,6434121822550⟩,⟨false,6436514321849⟩⟩,
        ⟨⟨true,503547478052⟩,⟨true,502901250195⟩⟩,
        ⟨⟨false,48760353244⟩,⟨false,48855369747⟩⟩, ⟨⟨true,4730377586⟩,⟨true,4717481344⟩⟩,
        ⟨⟨false,489038451⟩,⟨false,490728800⟩⟩, ⟨⟨true,50523386⟩,⟨true,50305822⟩⟩,
        ⟨⟨false,5394432⟩,⟨false,5422370⟩⟩, ⟨⟨true,576210⟩,⟨true,572377⟩⟩,
        ⟨⟨false,62523⟩,⟨false,63325⟩⟩, ⟨⟨true,7022⟩,⟨true,6592⟩⟩,
        ⟨⟨false,609⟩,⟨false,999⟩⟩, ⟨⟨true,267⟩,⟨false,119⟩⟩, ⟨⟨true,125⟩,⟨false,261⟩⟩,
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
        (hz : (⟨⟨false,740055903311⟩,⟨false,750628130501⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 2 bands d0 d1 θ :=
    enclose (p := 2) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,740055903311⟩,⟨false,750628130501⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA112) (ab := accB112)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z87B0
