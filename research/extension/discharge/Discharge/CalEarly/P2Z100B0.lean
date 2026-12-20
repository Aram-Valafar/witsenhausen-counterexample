import Discharge.CalEarly.P2Z100D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z100B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P2Z100D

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

private def midA : Iv := ⟨⟨false,14952814383544⟩,⟨false,14954894882250⟩⟩
private def halfA : Iv := ⟨⟨false,3802706006425⟩,⟨false,3802754267033⟩⟩
private def midB : Iv := ⟨⟨false,22773364094026⟩,⟨false,22775561224536⟩⟩
private def halfB : Iv := ⟨⟨false,4017843704053⟩,⟨false,4017912075257⟩⟩
private def midDiff : Iv := ⟨⟨true,7820666342287⟩,⟨true,7820549710481⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3895333370673⟩,⟨true,3895267739269⟩⟩,
    ⟨⟨false,129458560498⟩,⟨false,129458997713⟩⟩, ⟨⟨false,830994917⟩,⟨false,831093105⟩⟩,
    ⟨⟨true,15590314⟩,⟨true,15589274⟩⟩, ⟨⟨true,781560⟩,⟨true,781490⟩⟩,
    ⟨⟨false,14776⟩,⟨false,14783⟩⟩, ⟨⟨false,826⟩,⟨false,830⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3895270401780⟩,⟨false,3895330740529⟩⟩,
    ⟨⟨false,132088284036⟩,⟨false,132089288041⟩⟩, ⟨⟨false,1183691545⟩,⟨false,1183789519⟩⟩,
    ⟨⟨true,13609322⟩,⟨true,13609173⟩⟩, ⟨⟨true,1051631⟩,⟨true,1051531⟩⟩,
    ⟨⟨false,10861⟩,⟨false,10866⟩⟩, ⟨⟨false,1372⟩,⟨false,1376⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1192313038969⟩,⟨false,1192654632429⟩⟩, [
        ⟨⟨false,1185906289736⟩,⟨false,1186252293000⟩⟩,
        ⟨⟨true,122756149504⟩,⟨true,122640754740⟩⟩,
        ⟨⟨false,12763346652⟩,⟨false,12784203196⟩⟩, ⟨⟨true,1339641404⟩,⟨true,1336472220⟩⟩,
        ⟨⟨false,140774916⟩,⟨false,141218759⟩⟩, ⟨⟨true,14971904⟩,⟨true,14912540⟩⟩,
        ⟨⟨false,1588244⟩,⟨false,1595982⟩⟩, ⟨⟨true,171021⟩,⟨true,170008⟩⟩,
        ⟨⟨false,18272⟩,⟨false,18430⟩⟩, ⟨⟨true,2014⟩,⟨true,1954⟩⟩,
        ⟨⟨false,190⟩,⟨false,239⟩⟩, ⟨⟨true,49⟩,⟨false,1⟩⟩], [
        ⟨⟨false,1192313038969⟩,⟨false,1192654632429⟩⟩,
        ⟨⟨true,123427067077⟩,⟨true,123311636006⟩⟩,
        ⟨⟨false,12834014790⟩,⟨false,12854930574⟩⟩, ⟨⟨true,1347140096⟩,⟨true,1343958446⟩⟩,
        ⟨⟨false,141572260⟩,⟨false,142018122⟩⟩, ⟨⟨true,15057560⟩,⟨true,14997900⟩⟩,
        ⟨⟨false,1597426⟩,⟨false,1605204⟩⟩, ⟨⟨true,172018⟩,⟨true,171000⟩⟩,
        ⟨⟨false,18380⟩,⟨false,18538⟩⟩, ⟨⟨true,2027⟩,⟨true,1965⟩⟩,
        ⟨⟨false,191⟩,⟨false,240⟩⟩, ⟨⟨true,49⟩,⟨false,1⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,2007939327217⟩,⟨false,2008462598051⟩⟩, [
        ⟨⟨false,1999232067477⟩,⟨false,1999762222082⟩⟩,
        ⟨⟨true,183530714250⟩,⟨true,183346561761⟩⟩,
        ⟨⟨false,17350241180⟩,⟨false,17380812249⟩⟩, ⟨⟨true,1691393282⟩,⟨true,1687108705⟩⟩,
        ⟨⟨false,167872150⟩,⟨false,168433136⟩⟩, ⟨⟨true,17098948⟩,⟨true,17027832⟩⟩,
        ⟨⟨false,1754892⟩,⟨false,1763801⟩⟩, ⟨⟨true,184388⟩,⟨true,183232⟩⟩,
        ⟨⟨false,19310⟩,⟨false,19523⟩⟩, ⟨⟨true,2123⟩,⟨true,2014⟩⟩,
        ⟨⟨false,176⟩,⟨false,273⟩⟩, ⟨⟨true,81⟩,⟨false,17⟩⟩], [
        ⟨⟨false,2007939327217⟩,⟨false,2008462598051⟩⟩,
        ⟨⟨true,184377494705⟩,⟨true,184193304898⟩⟩,
        ⟨⟨false,17434500263⟩,⟨false,17465146304⟩⟩, ⟨⟨true,1699955486⟩,⟨true,1695655912⟩⟩,
        ⟨⟨false,168753090⟩,⟨false,169316402⟩⟩, ⟨⟨true,17191280⟩,⟨true,17119834⟩⟩,
        ⟨⟨false,1764605⟩,⟨false,1773558⟩⟩, ⟨⟨true,185429⟩,⟨true,184269⟩⟩,
        ⟨⟨false,19422⟩,⟨false,19633⟩⟩, ⟨⟨true,2136⟩,⟨true,2025⟩⟩,
        ⟨⟨false,177⟩,⟨false,275⟩⟩, ⟨⟨true,81⟩,⟨false,17⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2549487081989⟩,⟨false,2550096776626⟩⟩, [
        ⟨⟨false,2540195194040⟩,⟨false,2540812822110⟩⟩,
        ⟨⟨true,208273254748⟩,⟨true,208048198762⟩⟩,
        ⟨⟨false,18515804405⟩,⟨false,18550247954⟩⟩, ⟨⟨true,1748295881⟩,⟨true,1743719715⟩⟩,
        ⟨⟨false,170690700⟩,⟨false,171271844⟩⟩, ⟨⟨true,17243586⟩,⟨true,17171102⟩⟩,
        ⟨⟨false,1762287⟩,⟨false,1771317⟩⟩, ⟨⟨true,184806⟩,⟨true,183598⟩⟩,
        ⟨⟨false,19310⟩,⟨false,19571⟩⟩, ⟨⟨true,2155⟩,⟨true,1998⟩⟩,
        ⟨⟨false,160⟩,⟨false,305⟩⟩, ⟨⟨true,113⟩,⟨false,33⟩⟩], [
        ⟨⟨false,2549487081989⟩,⟨false,2550096776626⟩⟩,
        ⟨⟨true,209148433273⟩,⟨true,208923336545⟩⟩,
        ⟨⟨false,18601477203⟩,⟨false,18635998781⟩⟩, ⟨⟨true,1756930263⟩,⟨true,1752338796⟩⟩,
        ⟨⟨false,171575359⟩,⟨false,172158853⟩⟩, ⟨⟨true,17336113⟩,⟨true,17263300⟩⟩,
        ⟨⟨false,1772010⟩,⟨false,1781083⟩⟩, ⟨⟨true,185847⟩,⟨true,184636⟩⟩,
        ⟨⟨false,19422⟩,⟨false,19681⟩⟩, ⟨⟨true,2168⟩,⟨true,2009⟩⟩,
        ⟨⟨false,161⟩,⟨false,307⟩⟩, ⟨⟨true,113⟩,⟨false,33⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2898488256261⟩,⟨false,2899131810536⟩⟩, [
        ⟨⟨false,2889136288239⟩,⟨false,2889787973274⟩⟩,
        ⟨⟨true,214051680393⟩,⟨true,213802053845⟩⟩,
        ⟨⟨false,18635246098⟩,⟨false,18670698261⟩⟩, ⟨⟨true,1751077617⟩,⟨true,1746465757⟩⟩,
        ⟨⟨false,170757483⟩,⟨false,171339886⟩⟩, ⟨⟨true,17245332⟩,⟨true,17172769⟩⟩,
        ⟨⟨false,1762310⟩,⟨false,1771389⟩⟩, ⟨⟨true,184838⟩,⟨true,183582⟩⟩,
        ⟨⟨false,19294⟩,⟨false,19603⟩⟩, ⟨⟨true,2187⟩,⟨true,1982⟩⟩,
        ⟨⟨false,144⟩,⟨false,337⟩⟩, ⟨⟨true,145⟩,⟨false,49⟩⟩], [
        ⟨⟨false,2898488256261⟩,⟨false,2899131810536⟩⟩,
        ⟨⟨true,214928242414⟩,⟨true,214678572426⟩⟩,
        ⟨⟨false,18720952482⟩,⟨false,18756482924⟩⟩, ⟨⟨true,1759712860⟩,⟨true,1755085686⟩⟩,
        ⟨⟨false,171642164⟩,⟨false,172226917⟩⟩, ⟨⟨true,17337860⟩,⟨true,17264967⟩⟩,
        ⟨⟨false,1772033⟩,⟨false,1781155⟩⟩, ⟨⟨true,185879⟩,⟨true,184620⟩⟩,
        ⟨⟨false,19406⟩,⟨false,19713⟩⟩, ⟨⟨true,2200⟩,⟨true,1993⟩⟩,
        ⟨⟨false,145⟩,⟨false,339⟩⟩, ⟨⟨true,145⟩,⟨false,49⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,3116785003275⟩,⟨false,3117450578158⟩⟩, [
        ⟨⟨false,3107407168151⟩,⟨false,3108081006442⟩⟩,
        ⟨⟨true,211256437810⟩,⟨true,210991737215⟩⟩,
        ⟨⟨false,18686631350⟩,⟨false,18722503891⟩⟩, ⟨⟨true,1749998439⟩,⟨true,1745373201⟩⟩,
        ⟨⟨false,170781829⟩,⟨false,171364693⟩⟩, ⟨⟨true,17244775⟩,⟨true,17172155⟩⟩,
        ⟨⟨false,1762305⟩,⟨false,1771432⟩⟩, ⟨⟨true,184854⟩,⟨true,183550⟩⟩,
        ⟨⟨false,19278⟩,⟨false,19635⟩⟩, ⟨⟨true,2203⟩,⟨true,1950⟩⟩,
        ⟨⟨false,128⟩,⟨false,369⟩⟩, ⟨⟨true,161⟩,⟨false,81⟩⟩], [
        ⟨⟨false,3116785003275⟩,⟨false,3117450578158⟩⟩,
        ⟨⟨true,212132455132⟩,⟨true,211867714493⟩⟩,
        ⟨⟨false,18772349992⟩,⟨false,18808300875⟩⟩, ⟨⟨true,1758633390⟩,⟨true,1753992839⟩⟩,
        ⟨⟨false,171666516⟩,⟨false,172251731⟩⟩, ⟨⟨true,17337303⟩,⟨true,17264353⟩⟩,
        ⟨⟨false,1772028⟩,⟨false,1781198⟩⟩, ⟨⟨true,185895⟩,⟨true,184588⟩⟩,
        ⟨⟨false,19390⟩,⟨false,19745⟩⟩, ⟨⟨true,2216⟩,⟨true,1961⟩⟩,
        ⟨⟨false,129⟩,⟨false,371⟩⟩, ⟨⟨true,161⟩,⟨false,81⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩,
        ⟨⟨true,144⟩,⟨false,96⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,3249309241763⟩,⟨false,3249999040004⟩⟩, [
        ⟨⟨false,3239807418022⟩,⟨false,3240505813345⟩⟩,
        ⟨⟨true,205648151256⟩,⟨true,205373969080⟩⟩,
        ⟨⟨false,18933777881⟩,⟨false,18970377180⟩⟩, ⟨⟨true,1738705124⟩,⟨true,1734029941⟩⟩,
        ⟨⟨false,171314690⟩,⟨false,171900903⟩⟩, ⟨⟨true,17218943⟩,⟨true,17146078⟩⟩,
        ⟨⟨false,1763566⟩,⟨false,1772751⟩⟩, ⟨⟨true,184813⟩,⟨true,183460⟩⟩,
        ⟨⟨false,19262⟩,⟨false,19667⟩⟩, ⟨⟨true,2219⟩,⟨true,1918⟩⟩,
        ⟨⟨false,112⟩,⟨false,401⟩⟩, ⟨⟨true,177⟩,⟨false,113⟩⟩], [
        ⟨⟨false,3249309241763⟩,⟨false,3249999040004⟩⟩,
        ⟨⟨true,206518501884⟩,⟨true,206244288301⟩⟩,
        ⟨⟨false,19019764021⟩,⟨false,19056441519⟩⟩, ⟨⟨true,1747327106⟩,⟨true,1742636578⟩⟩,
        ⟨⟨false,172200020⟩,⟨false,172788585⟩⟩, ⟨⟨true,17311439⟩,⟨true,17238243⟩⟩,
        ⟨⟨false,1773292⟩,⟨false,1782519⟩⟩, ⟨⟨true,185853⟩,⟨true,184498⟩⟩,
        ⟨⟨false,19374⟩,⟨false,19777⟩⟩, ⟨⟨true,2232⟩,⟨true,1929⟩⟩,
        ⟨⟨false,113⟩,⟨false,403⟩⟩, ⟨⟨true,177⟩,⟨false,113⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩,
        ⟨⟨true,160⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,3327397844481⟩,⟨false,3328108419406⟩⟩, [
        ⟨⟨false,3317690150331⟩,⟨false,3318409642941⟩⟩,
        ⟨⟨true,200033433121⟩,⟨true,199753178865⟩⟩,
        ⟨⟨false,19344228185⟩,⟨false,19381622111⟩⟩, ⟨⟨true,1708285311⟩,⟨true,1703528359⟩⟩,
        ⟨⟨false,173598968⟩,⟨false,174193457⟩⟩, ⟨⟨true,17045270⟩,⟨true,16971562⟩⟩,
        ⟨⟨false,1776914⟩,⟨false,1786210⟩⟩, ⟨⟨true,183796⟩,⟨true,182391⟩⟩,
        ⟨⟨false,19321⟩,⟨false,19774⟩⟩, ⟨⟨true,2234⟩,⟨true,1885⟩⟩, ⟨⟨false,96⟩,⟨false,433⟩⟩,
        ⟨⟨true,193⟩,⟨false,145⟩⟩], [
        ⟨⟨false,3327397844481⟩,⟨false,3328108419406⟩⟩,
        ⟨⟨true,200888526876⟩,⟨true,200608250719⟩⟩,
        ⟨⟨false,19431360203⟩,⟨false,19468832336⟩⟩, ⟨⟨true,1716820148⟩,⟨true,1712047786⟩⟩,
        ⟨⟨false,174491001⟩,⟨false,175087856⟩⟩, ⟨⟨true,17137245⟩,⟨true,17063202⟩⟩,
        ⟨⟨false,1786677⟩,⟨false,1796018⟩⟩, ⟨⟨true,184835⟩,⟨true,183424⟩⟩,
        ⟨⟨false,19433⟩,⟨false,19884⟩⟩, ⟨⟨true,2247⟩,⟨true,1896⟩⟩, ⟨⟨false,97⟩,⟨false,435⟩⟩,
        ⟨⟨true,193⟩,⟨false,145⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩, ⟨⟨true,176⟩,⟨false,160⟩⟩,
        ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,3372058409882⟩,⟨false,3372784648168⟩⟩, [
        ⟨⟨false,3362117065499⟩,⟨false,3362852451052⟩⟩,
        ⟨⟨true,195501883554⟩,⟨true,195217702901⟩⟩,
        ⟨⟨false,19809690496⟩,⟨false,19847786006⟩⟩, ⟨⟨true,1660136266⟩,⟨true,1655278599⟩⟩,
        ⟨⟨false,178614460⟩,⟨false,179222192⟩⟩, ⟨⟨true,16519305⟩,⟨true,16443832⟩⟩,
        ⟨⟨false,1832424⟩,⟨false,1841974⟩⟩, ⟨⟨true,177922⟩,⟨true,176443⟩⟩,
        ⟨⟨false,19927⟩,⟨false,20434⟩⟩, ⟨⟨true,2189⟩,⟨true,1792⟩⟩, ⟨⟨false,81⟩,⟨false,466⟩⟩,
        ⟨⟨true,209⟩,⟨false,177⟩⟩], [
        ⟨⟨false,3372058409882⟩,⟨false,3372784648168⟩⟩,
        ⟨⟨true,196332808052⟩,⟨true,196048612677⟩⟩,
        ⟨⟨false,19899340217⟩,⟨false,19937514577⟩⟩, ⟨⟨true,1668407034⟩,⟨true,1663533771⟩⟩,
        ⟨⟨false,179534373⟩,⟨false,180144509⟩⟩, ⟨⟨true,16608320⟩,⟨true,16532504⟩⟩,
        ⟨⟨false,1842504⟩,⟨false,1852096⟩⟩, ⟨⟨true,178923⟩,⟨true,177442⟩⟩,
        ⟨⟨false,20045⟩,⟨false,20546⟩⟩, ⟨⟨true,2202⟩,⟨true,1801⟩⟩, ⟨⟨false,82⟩,⟨false,468⟩⟩,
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
    ⟨true, ⟨⟨false,3217533822886⟩,⟨false,3218918877420⟩⟩, [
        ⟨⟨false,3199361370391⟩,⟨false,3200752749549⟩⟩,
        ⟨⟨true,339661771174⟩,⟨true,339295649408⟩⟩,
        ⟨⟨false,36201386771⟩,⟨false,36265375249⟩⟩, ⟨⟨true,3894890788⟩,⟨true,3885175599⟩⟩,
        ⟨⟨false,419303555⟩,⟨false,420678193⟩⟩, ⟨⟨true,45681558⟩,⟨true,45494934⟩⟩,
        ⟨⟨false,4961247⟩,⟨false,4985936⟩⟩, ⟨⟨true,546829⟩,⟨true,543594⟩⟩,
        ⟨⟨false,59812⟩,⟨false,60259⟩⟩, ⟨⟨true,6682⟩,⟨true,6593⟩⟩,
        ⟨⟨false,709⟩,⟨false,764⟩⟩, ⟨⟨true,107⟩,⟨true,56⟩⟩], [
        ⟨⟨false,3217533822886⟩,⟨false,3218918877420⟩⟩,
        ⟨⟨true,341612872140⟩,⟨true,341245999751⟩⟩,
        ⟨⟨false,36411882917⟩,⟨false,36476115588⟩⟩, ⟨⟨true,3917775762⟩,⟨true,3908015406⟩⟩,
        ⟨⟨false,421794334⟩,⟨false,423176040⟩⟩, ⟨⟨true,45955500⟩,⟨true,45767862⟩⟩,
        ⟨⟨false,4991288⟩,⟨false,5016116⟩⟩, ⟨⟨true,550169⟩,⟨true,546916⟩⟩,
        ⟨⟨false,60181⟩,⟨false,60631⟩⟩, ⟨⟨true,6726⟩,⟨true,6636⟩⟩,
        ⟨⟨false,715⟩,⟨false,769⟩⟩, ⟨⟨true,109⟩,⟨true,57⟩⟩, ⟨⟨true,13⟩,⟨false,37⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,4888989600112⟩,⟨false,4890975258978⟩⟩, [
        ⟨⟨false,4865812637758⟩,⟨false,4867807917908⟩⟩,
        ⟨⟨true,468027070321⟩,⟨true,467499759366⟩⟩,
        ⟨⟨false,46180315704⟩,⟨false,46266575730⟩⟩, ⟨⟨true,4682772041⟩,⟨true,4670476791⟩⟩,
        ⟨⟨false,481737735⟩,⟨false,483388243⟩⟩, ⟨⟨true,50720374⟩,⟨true,50505502⟩⟩,
        ⟨⟨false,5366809⟩,⟨false,5394342⟩⟩, ⟨⟨true,580207⟩,⟨true,576663⟩⟩,
        ⟨⟨false,62510⟩,⟨false,63023⟩⟩, ⟨⟨true,6935⟩,⟨true,6796⟩⟩,
        ⟨⟨false,706⟩,⟨false,809⟩⟩, ⟨⟨true,139⟩,⟨true,40⟩⟩], [
        ⟨⟨false,4888989600112⟩,⟨false,4890975258978⟩⟩,
        ⟨⟨true,470372174404⟩,⟨true,469843954848⟩⟩,
        ⟨⟨false,46422124796⟩,⟨false,46508677026⟩⟩, ⟨⟨true,4708176954⟩,⟨true,4695829658⟩⟩,
        ⟨⟨false,484431938⟩,⟨false,486090330⟩⟩, ⟨⟨true,51011002⟩,⟨true,50795026⟩⟩,
        ⟨⟨false,5398212⟩,⟨false,5425895⟩⟩, ⟨⟨true,583660⟩,⟨true,580096⟩⟩,
        ⟨⟨false,62888⟩,⟨false,63404⟩⟩, ⟨⟨true,6979⟩,⟨true,6839⟩⟩,
        ⟨⟨false,712⟩,⟨false,814⟩⟩, ⟨⟨true,141⟩,⟨true,41⟩⟩, ⟨⟨true,29⟩,⟨false,69⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,5728850575276⟩,⟨false,5731078896628⟩⟩, [
        ⟨⟨false,5704693298614⟩,⟨false,5706932419789⟩⟩,
        ⟨⟨true,507973644316⟩,⟨true,507376466557⟩⟩,
        ⟨⟨false,48135181302⟩,⟨false,48228064998⟩⟩, ⟨⟨true,4781721403⟩,⟨true,4768915138⟩⟩,
        ⟨⟨false,486809006⟩,⟨false,488495871⟩⟩, ⟨⟨true,50989166⟩,⟨true,50771782⟩⟩,
        ⟨⟨false,5380998⟩,⟨false,5408730⟩⟩, ⟨⟨true,581008⟩,⟨true,577410⟩⟩,
        ⟨⟨false,62530⟩,⟨false,63091⟩⟩, ⟨⟨true,6967⟩,⟨true,6780⟩⟩,
        ⟨⟨false,690⟩,⟨false,841⟩⟩, ⟨⟨true,171⟩,⟨true,24⟩⟩], [
        ⟨⟨false,5728850575276⟩,⟨false,5731078896628⟩⟩,
        ⟨⟨true,510368144755⟩,⟨true,509770026314⟩⟩,
        ⟨⟨false,48379533549⟩,⟨false,48472716148⟩⟩, ⟨⟨true,4807260500⟩,⟨true,4794401552⟩⟩,
        ⟨⟨false,489510333⟩,⟨false,491205133⟩⟩, ⟨⟨true,51280184⟩,⟨true,51061690⟩⟩,
        ⟨⟨false,5412426⟩,⟨false,5440306⟩⟩, ⟨⟨true,584462⟩,⟨true,580844⟩⟩,
        ⟨⟨false,62908⟩,⟨false,63472⟩⟩, ⟨⟨true,7011⟩,⟨true,6823⟩⟩,
        ⟨⟨false,696⟩,⟨false,846⟩⟩, ⟨⟨true,173⟩,⟨true,25⟩⟩, ⟨⟨true,45⟩,⟨false,101⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,6137038887538⟩,⟨false,6139356714690⟩⟩, [
        ⟨⟨false,6112801409395⟩,⟨false,6115130210777⟩⟩,
        ⟨⟨true,515294218942⟩,⟨true,514666837994⟩⟩,
        ⟨⟨false,48294729153⟩,⟨false,48388925456⟩⟩, ⟨⟨true,4785602343⟩,⟨true,4772747215⟩⟩,
        ⟨⟨false,486905955⟩,⟨false,488594603⟩⟩, ⟨⟨true,50991782⟩,⟨true,50774300⟩⟩,
        ⟨⟨false,5381045⟩,⟨false,5408827⟩⟩, ⟨⟨true,581040⟩,⟨true,577394⟩⟩,
        ⟨⟨false,62514⟩,⟨false,63123⟩⟩, ⟨⟨true,6999⟩,⟨true,6764⟩⟩,
        ⟨⟨false,674⟩,⟨false,873⟩⟩, ⟨⟨true,203⟩,⟨true,8⟩⟩], [
        ⟨⟨false,6137038887538⟩,⟨false,6139356714690⟩⟩,
        ⟨⟨true,517690650626⟩,⟨true,517062323631⟩⟩,
        ⟨⟨false,48539130131⟩,⟨false,48633625728⟩⟩, ⟨⟨true,4811142730⟩,⟨true,4798234905⟩⟩,
        ⟨⟨false,489607315⟩,⟨false,491303900⟩⟩, ⟨⟨true,51282804⟩,⟨true,51064210⟩⟩,
        ⟨⟨false,5412473⟩,⟨false,5440403⟩⟩, ⟨⟨true,584494⟩,⟨true,580828⟩⟩,
        ⟨⟨false,62892⟩,⟨false,63504⟩⟩, ⟨⟨true,7043⟩,⟨true,6807⟩⟩,
        ⟨⟨false,680⟩,⟨false,878⟩⟩, ⟨⟨true,205⟩,⟨true,9⟩⟩, ⟨⟨true,61⟩,⟨false,133⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,6328922528196⟩,⟨false,6331283645845⟩⟩, [
        ⟨⟨false,6304664048809⟩,⟨false,6307036247206⟩⟩,
        ⟨⟨true,512989844771⟩,⟨true,512349185797⟩⟩,
        ⟨⟨false,48336457884⟩,⟨false,48430978816⟩⟩, ⟨⟨true,4784731562⟩,⟨true,4771866323⟩⟩,
        ⟨⟨false,486925575⟩,⟨false,488614578⟩⟩, ⟨⟨true,50991336⟩,⟨true,50773804⟩⟩,
        ⟨⟨false,5381036⟩,⟨false,5408867⟩⟩, ⟨⟨true,581057⟩,⟨true,577363⟩⟩,
        ⟨⟨false,62498⟩,⟨false,63155⟩⟩, ⟨⟨true,7016⟩,⟨true,6733⟩⟩,
        ⟨⟨false,658⟩,⟨false,905⟩⟩, ⟨⟨true,220⟩,⟨false,23⟩⟩], [
        ⟨⟨false,6328922528196⟩,⟨false,6331283645845⟩⟩,
        ⟨⟨true,515385837222⟩,⟨true,514744234725⟩⟩,
        ⟨⟨false,48580868759⟩,⟨false,48675688993⟩⟩, ⟨⟨true,4810271714⟩,⟨true,4797353779⟩⟩,
        ⟨⟨false,489626940⟩,⟨false,491323882⟩⟩, ⟨⟨true,51282358⟩,⟨true,51063713⟩⟩,
        ⟨⟨false,5412464⟩,⟨false,5440443⟩⟩, ⟨⟨true,584511⟩,⟨true,580797⟩⟩,
        ⟨⟨false,62876⟩,⟨false,63536⟩⟩, ⟨⟨true,7060⟩,⟨true,6776⟩⟩,
        ⟨⟨false,664⟩,⟨false,910⟩⟩, ⟨⟨true,222⟩,⟨false,22⟩⟩, ⟨⟨true,77⟩,⟨false,165⟩⟩,
        ⟨⟨true,145⟩,⟨false,95⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,6416166341853⟩,⟨false,6418556260060⟩⟩, [
        ⟨⟨false,6391826651763⟩,⟨false,6394227863481⟩⟩,
        ⟨⟨true,509309359036⟩,⟨true,508662677841⟩⟩,
        ⟨⟨false,48498343197⟩,⟨false,48593335319⟩⟩, ⟨⟨true,4777332799⟩,⟨true,4764437660⟩⟩,
        ⟨⟨false,487275466⟩,⟨false,488966473⟩⟩, ⟨⟨true,50974303⟩,⟨true,50756612⟩⟩,
        ⟨⟨false,5381863⟩,⟨false,5409751⟩⟩, ⟨⟨true,581038⟩,⟨true,577295⟩⟩,
        ⟨⟨false,62482⟩,⟨false,63187⟩⟩, ⟨⟨true,7032⟩,⟨true,6701⟩⟩,
        ⟨⟨false,642⟩,⟨false,937⟩⟩, ⟨⟨true,236⟩,⟨false,55⟩⟩], [
        ⟨⟨false,6416166341853⟩,⟨false,6418556260060⟩⟩,
        ⟨⟨true,511701640254⟩,⟨true,511054020020⟩⟩,
        ⟨⟨false,48742929671⟩,⟨false,48838221005⟩⟩, ⟨⟨true,4802864402⟩,⟨true,4789916545⟩⟩,
        ⟨⟨false,489977262⟩,⟨false,491676207⟩⟩, ⟨⟨true,51265302⟩,⟨true,51046500⟩⟩,
        ⟨⟨false,5413291⟩,⟨false,5441328⟩⟩, ⟨⟨true,584492⟩,⟨true,580729⟩⟩,
        ⟨⟨false,62860⟩,⟨false,63568⟩⟩, ⟨⟨true,7076⟩,⟨true,6744⟩⟩,
        ⟨⟨false,648⟩,⟨false,942⟩⟩, ⟨⟨true,238⟩,⟨false,54⟩⟩, ⟨⟨true,93⟩,⟨false,197⟩⟩,
        ⟨⟨true,161⟩,⟨false,127⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,6454534543027⟩,⟨false,6456941210709⟩⟩, [
        ⟨⟨false,6430091981029⟩,⟨false,6432510088713⟩⟩,
        ⟨⟨true,506527376922⟩,⟨true,505877845330⟩⟩,
        ⟨⟨false,48703456074⟩,⟨false,48798834223⟩⟩, ⟨⟨true,4761995230⟩,⟨true,4749059604⟩⟩,
        ⟨⟨false,488438220⟩,⟨false,490133126⟩⟩, ⟨⟨true,50885009⟩,⟨true,50666905⟩⟩,
        ⟨⟨false,5388786⟩,⟨false,5416756⟩⟩, ⟨⟨true,580515⟩,⟨true,576722⟩⟩,
        ⟨⟨false,62501⟩,⟨false,63254⟩⟩, ⟨⟨true,7048⟩,⟨true,6669⟩⟩,
        ⟨⟨false,626⟩,⟨false,969⟩⟩, ⟨⟨true,252⟩,⟨false,87⟩⟩], [
        ⟨⟨false,6454534543027⟩,⟨false,6456941210709⟩⟩,
        ⟨⟨true,508911965930⟩,⟨true,508261499515⟩⟩,
        ⟨⟨false,48948625707⟩,⟨false,49044303192⟩⟩, ⟨⟨true,4787482027⟩,⟨true,4774493654⟩⟩,
        ⟨⟨false,491143504⟩,⟨false,492846349⟩⟩, ⟨⟨true,51175733⟩,⟨true,50956518⟩⟩,
        ⟨⟨false,5420237⟩,⟨false,5448352⟩⟩, ⟨⟨true,583968⟩,⟨true,580152⟩⟩,
        ⟨⟨false,62879⟩,⟨false,63635⟩⟩, ⟨⟨true,7092⟩,⟨true,6712⟩⟩,
        ⟨⟨false,632⟩,⟨false,974⟩⟩, ⟨⟨true,254⟩,⟨false,86⟩⟩, ⟨⟨true,109⟩,⟨false,229⟩⟩,
        ⟨⟨true,177⟩,⟨false,159⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,6470855598304⟩,⟨false,6473271159352⟩⟩, [
        ⟨⟨false,6446325250174⟩,⟨false,6448752322651⟩⟩,
        ⟨⟨true,504848370148⟩,⟨true,504197274636⟩⟩,
        ⟨⟨false,48878344070⟩,⟨false,48973975624⟩⟩, ⟨⟨true,4743648669⟩,⟨true,4730675479⟩⟩,
        ⟨⟨false,490376648⟩,⟨false,492076607⟩⟩, ⟨⟨true,50678763⟩,⟨true,50459994⟩⟩,
        ⟨⟨false,5410862⟩,⟨false,5438957⟩⟩, ⟨⟨true,578154⟩,⟨true,574306⟩⟩,
        ⟨⟨false,62736⟩,⟨false,63538⟩⟩, ⟨⟨true,7044⟩,⟨true,6617⟩⟩,
        ⟨⟨false,610⟩,⟨false,1001⟩⟩, ⟨⟨true,268⟩,⟨false,119⟩⟩], [
        ⟨⟨false,6470855598304⟩,⟨false,6473271159352⟩⟩,
        ⟨⟨true,507223749108⟩,⟨true,506571721790⟩⟩,
        ⟨⟨false,49124486765⟩,⟨false,49220418028⟩⟩, ⟨⟨true,4769031921⟩,⟨true,4756005895⟩⟩,
        ⟨⟨false,493093025⟩,⟨false,494800939⟩⟩, ⟨⟨true,50968293⟩,⟨true,50748407⟩⟩,
        ⟨⟨false,5442442⟩,⟨false,5470683⟩⟩, ⟨⟨true,581596⟩,⟨true,577718⟩⟩,
        ⟨⟨false,63115⟩,⟨false,63919⟩⟩, ⟨⟨true,7088⟩,⟨true,6660⟩⟩,
        ⟨⟨false,616⟩,⟨false,1006⟩⟩, ⟨⟨true,270⟩,⟨false,118⟩⟩, ⟨⟨true,125⟩,⟨false,261⟩⟩,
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
        (hz : (⟨⟨false,1014933810255⟩,⟨false,1025506037445⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 2 bands d0 d1 θ :=
    enclose (p := 2) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,1014933810255⟩,⟨false,1025506037445⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA112) (ab := accB112)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z100B0
