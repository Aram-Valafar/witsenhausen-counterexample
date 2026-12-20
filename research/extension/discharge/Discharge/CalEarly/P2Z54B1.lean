import Discharge.CalEarly.P2Z54D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z54B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P2Z54D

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

private def midA : Iv := ⟨⟨false,14763597456742⟩,⟨false,14765675600414⟩⟩
private def halfA : Iv := ⟨⟨false,3798340151181⟩,⟨false,3798387851738⟩⟩
private def midB : Iv := ⟨⟨false,22573579956824⟩,⟨false,22575773732211⟩⟩
private def halfB : Iv := ⟨⟨false,4011642348896⟩,⟨false,4011710280063⟩⟩
private def midDiff : Iv := ⟨⟨true,7810098131798⟩,⟨true,7809982500079⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3889860594410⟩,⟨true,3889800432425⟩⟩,
    ⟨⟨false,129419369970⟩,⟨false,129419794317⟩⟩, ⟨⟨false,822095325⟩,⟨false,822193275⟩⟩,
    ⟨⟨true,15681322⟩,⟨true,15680303⟩⟩, ⟨⟨true,775795⟩,⟨true,775727⟩⟩,
    ⟨⟨false,14929⟩,⟨false,14935⟩⟩, ⟨⟨false,817⟩,⟨false,820⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3889800583388⟩,⟨false,3889860475918⟩⟩,
    ⟨⟨false,131997570653⟩,⟨false,131998560599⟩⟩, ⟨⟨false,1174786980⟩,⟨false,1174884733⟩⟩,
    ⟨⟨true,13619279⟩,⟨true,13619152⟩⟩, ⟨⟨true,1043086⟩,⟨true,1042988⟩⟩,
    ⟨⟨false,10934⟩,⟨false,10938⟩⟩, ⟨⟨false,1352⟩,⟨false,1355⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1165831021022⟩,⟨false,1166162055834⟩⟩, [
        ⟨⟨false,1159565298069⟩,⟨false,1159900076116⟩⟩,
        ⟨⟨true,120041280790⟩,⟨true,119934733610⟩⟩,
        ⟨⟨false,12483589892⟩,⟨false,12502721933⟩⟩, ⟨⟨true,1310277236⟩,⟨true,1307373211⟩⟩,
        ⟨⟨false,137730479⟩,⟨false,138137432⟩⟩, ⟨⟨true,14646755⟩,⟨true,14592257⟩⟩,
        ⟨⟨false,1554374⟩,⟨false,1561487⟩⟩, ⟨⟨true,167345⟩,⟨true,166409⟩⟩,
        ⟨⟨false,17889⟩,⟨false,18034⟩⟩, ⟨⟨true,1971⟩,⟨true,1915⟩⟩,
        ⟨⟨false,185⟩,⟨false,235⟩⟩, ⟨⟨true,49⟩,⟨false,2⟩⟩], [
        ⟨⟨false,1165831021022⟩,⟨false,1166162055834⟩⟩,
        ⟨⟨true,120697555437⟩,⟨true,120590945475⟩⟩,
        ⟨⟨false,12552723217⟩,⟨false,12571912695⟩⟩, ⟨⟨true,1317613776⟩,⟨true,1314697965⟩⟩,
        ⟨⟨false,138510744⟩,⟨false,138919595⟩⟩, ⟨⟨true,14730573⟩,⟨true,14675799⟩⟩,
        ⟨⟨false,1563365⟩,⟨false,1570510⟩⟩, ⟨⟨true,168320⟩,⟨true,167381⟩⟩,
        ⟨⟨false,17992⟩,⟨false,18141⟩⟩, ⟨⟨true,1982⟩,⟨true,1923⟩⟩,
        ⟨⟨false,186⟩,⟨false,237⟩⟩, ⟨⟨true,49⟩,⟨false,1⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1968351121523⟩,⟨false,1968858989462⟩⟩, [
        ⟨⟨false,1959821067329⟩,⟨false,1960334827502⟩⟩,
        ⟨⟨true,179849494778⟩,⟨true,179679544184⟩⟩,
        ⟨⟨false,16998943270⟩,⟨false,17027012409⟩⟩, ⟨⟨true,1656553538⟩,⟨true,1652621887⟩⟩,
        ⟨⟨false,164417620⟩,⟨false,164932750⟩⟩, ⟨⟨true,16741416⟩,⟨true,16676030⟩⟩,
        ⟨⟨false,1718578⟩,⟨false,1726782⟩⟩, ⟨⟨true,180513⟩,⟨true,179443⟩⟩,
        ⟨⟨false,18912⟩,⟨false,19112⟩⟩, ⟨⟨true,2080⟩,⟨true,1975⟩⟩,
        ⟨⟨false,171⟩,⟨false,269⟩⟩, ⟨⟨true,81⟩,⟨false,18⟩⟩], [
        ⟨⟨false,1968351121523⟩,⟨false,1968858989462⟩⟩,
        ⟨⟨true,180678917494⟩,⟨true,180508893092⟩⟩,
        ⟨⟨false,17081460130⟩,⟨false,17109602068⟩⟩, ⟨⟨true,1664937525⟩,⟨true,1660991688⟩⟩,
        ⟨⟨false,165280243⟩,⟨false,165797564⟩⟩, ⟨⟨true,16831808⟩,⟨true,16766118⟩⟩,
        ⟨⟨false,1728092⟩,⟨false,1736329⟩⟩, ⟨⟨true,181531⟩,⟨true,180460⟩⟩,
        ⟨⟨false,19019⟩,⟨false,19223⟩⟩, ⟨⟨true,2091⟩,⟨true,1983⟩⟩,
        ⟨⟨false,172⟩,⟨false,271⟩⟩, ⟨⟨true,81⟩,⟨false,17⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2504580397926⟩,⟨false,2505172633831⟩⟩, [
        ⟨⟨false,2495471025466⟩,⟨false,2496070075624⟩⟩,
        ⟨⟨true,204358386886⟩,⟨true,204150729096⟩⟩,
        ⟨⟨false,18154164901⟩,⟨false,18185816787⟩⟩, ⟨⟨true,1712958299⟩,⟨true,1708755606⟩⟩,
        ⟨⟨false,167213649⟩,⟨false,167747605⟩⟩, ⟨⟨true,16884886⟩,⟨true,16818223⟩⟩,
        ⟨⟨false,1725920⟩,⟨false,1734240⟩⟩, ⟨⟨true,180927⟩,⟨true,179806⟩⟩,
        ⟨⟨false,18912⟩,⟨false,19160⟩⟩, ⟨⟨true,2112⟩,⟨true,1959⟩⟩,
        ⟨⟨false,155⟩,⟨false,301⟩⟩, ⟨⟨true,113⟩,⟨false,34⟩⟩], [
        ⟨⟨false,2504580397926⟩,⟨false,2505172633831⟩⟩,
        ⟨⟨true,205215965044⟩,⟨true,205008227447⟩⟩,
        ⟨⟨false,18238083904⟩,⟨false,18269811591⟩⟩, ⟨⟨true,1721413901⟩,⟨true,1717196722⟩⟩,
        ⟨⟨false,168079965⟩,⟨false,168616130⟩⟩, ⟨⟨true,16975478⟩,⟨true,16908501⟩⟩,
        ⟨⟨false,1735443⟩,⟨false,1743798⟩⟩, ⟨⟨true,181946⟩,⟨true,180824⟩⟩,
        ⟨⟨false,19019⟩,⟨false,19271⟩⟩, ⟨⟨true,2123⟩,⟨true,1967⟩⟩,
        ⟨⟨false,156⟩,⟨false,303⟩⟩, ⟨⟨true,113⟩,⟨false,33⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2852372228371⟩,⟨false,2852997474046⟩⟩, [
        ⟨⟨false,2843202847443⟩,⟨false,2843835076615⟩⟩,
        ⟨⟨true,210125154966⟩,⟨true,209894799461⟩⟩,
        ⟨⟨false,18273522183⟩,⟨false,18306121200⟩⟩, ⟨⟨true,1715739261⟩,⟨true,1711502774⟩⟩,
        ⟨⟨false,167280539⟩,⟨false,167815697⟩⟩, ⟨⟨true,16886637⟩,⟨true,16819894⟩⟩,
        ⟨⟨false,1725943⟩,⟨false,1734312⟩⟩, ⟨⟨true,180959⟩,⟨true,179790⟩⟩,
        ⟨⟨false,18896⟩,⟨false,19192⟩⟩, ⟨⟨true,2144⟩,⟨true,1943⟩⟩,
        ⟨⟨false,139⟩,⟨false,333⟩⟩, ⟨⟨true,145⟩,⟨false,50⟩⟩], [
        ⟨⟨false,2852372228371⟩,⟨false,2852997474046⟩⟩,
        ⟨⟨true,210984116841⟩,⟨true,210753678565⟩⟩,
        ⟨⟨false,18357474813⟩,⟨false,18390149874⟩⟩, ⟨⟨true,1724195722⟩,⟨true,1719944738⟩⟩,
        ⟨⟨false,168146878⟩,⟨false,168684245⟩⟩, ⟨⟨true,16977230⟩,⟨true,16910173⟩⟩,
        ⟨⟨false,1735466⟩,⟨false,1743870⟩⟩, ⟨⟨true,181978⟩,⟨true,180808⟩⟩,
        ⟨⟨false,19003⟩,⟨false,19303⟩⟩, ⟨⟨true,2155⟩,⟨true,1951⟩⟩,
        ⟨⟨false,140⟩,⟨false,335⟩⟩, ⟨⟨true,145⟩,⟨false,49⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,3071323862248⟩,⟨false,3071970721608⟩⟩, [
        ⟨⟨false,3062128645491⟩,⟨false,3062782606602⟩⟩,
        ⟨⟨true,207328669268⟩,⟨true,207084307982⟩⟩,
        ⟨⟨false,18324872832⟩,⟨false,18357865169⟩⟩, ⟨⟨true,1714662416⟩,⟨true,1710413317⟩⟩,
        ⟨⟨false,167304793⟩,⟨false,167840392⟩⟩, ⟨⟨true,16886083⟩,⟨true,16819285⟩⟩,
        ⟨⟨false,1725937⟩,⟨false,1734355⟩⟩, ⟨⟨true,180975⟩,⟨true,179758⟩⟩,
        ⟨⟨false,18880⟩,⟨false,19224⟩⟩, ⟨⟨true,2160⟩,⟨true,1911⟩⟩,
        ⟨⟨false,123⟩,⟨false,365⟩⟩, ⟨⟨true,161⟩,⟨false,82⟩⟩], [
        ⟨⟨false,3071323862248⟩,⟨false,3071970721608⟩⟩,
        ⟨⟨true,208187087865⟩,⟨true,207942647079⟩⟩,
        ⟨⟨false,18408837669⟩,⟨false,18441906113⟩⟩, ⟨⟨true,1723118592⟩,⟨true,1718854989⟩⟩,
        ⟨⟨false,168171137⟩,⟨false,168708949⟩⟩, ⟨⟨true,16976676⟩,⟨true,16909564⟩⟩,
        ⟨⟨false,1735460⟩,⟨false,1743913⟩⟩, ⟨⟨true,181994⟩,⟨true,180776⟩⟩,
        ⟨⟨false,18987⟩,⟨false,19335⟩⟩, ⟨⟨true,2171⟩,⟨true,1919⟩⟩,
        ⟨⟨false,124⟩,⟨false,367⟩⟩, ⟨⟨true,161⟩,⟨false,81⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩,
        ⟨⟨true,144⟩,⟨false,96⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,3205117184827⟩,⟨false,3205788149405⟩⟩, [
        ⟨⟨false,3195797067855⟩,⟨false,3196475442064⟩⟩,
        ⟨⟨true,201672444285⟩,⟨true,201419186290⟩⟩,
        ⟨⟨false,18573893145⟩,⟨false,18607561158⟩⟩, ⟨⟨true,1703294049⟩,⟨true,1698998303⟩⟩,
        ⟨⟨false,167840707⟩,⟨false,168379446⟩⟩, ⟨⟨true,16860125⟩,⟨true,16793097⟩⟩,
        ⟨⟨false,1727203⟩,⟨false,1735679⟩⟩, ⟨⟨true,180933⟩,⟨true,179668⟩⟩,
        ⟨⟨false,18864⟩,⟨false,19256⟩⟩, ⟨⟨true,2176⟩,⟨true,1879⟩⟩,
        ⟨⟨false,107⟩,⟨false,397⟩⟩, ⟨⟨true,177⟩,⟨false,114⟩⟩], [
        ⟨⟨false,3205117184827⟩,⟨false,3205788149405⟩⟩,
        ⟨⟨true,202525159726⟩,⟨true,202271830351⟩⟩,
        ⟨⟨false,18658126958⟩,⟨false,18691870928⟩⟩, ⟨⟨true,1711737192⟩,⟨true,1707426915⟩⟩,
        ⟨⟨false,168707694⟩,⟨false,169248655⟩⟩, ⟨⟨true,16950688⟩,⟨true,16883342⟩⟩,
        ⟨⟨false,1736728⟩,⟨false,1745238⟩⟩, ⟨⟨true,181952⟩,⟨true,180686⟩⟩,
        ⟨⟨false,18971⟩,⟨false,19367⟩⟩, ⟨⟨true,2187⟩,⟨true,1887⟩⟩,
        ⟨⟨false,108⟩,⟨false,399⟩⟩, ⟨⟨true,177⟩,⟨false,113⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩,
        ⟨⟨true,160⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,3284475902590⟩,⟨false,3285167736868⟩⟩, [
        ⟨⟨false,3274946915866⟩,⟨false,3275646456787⟩⟩,
        ⟨⟨true,195970803083⟩,⟨true,195711773423⟩⟩,
        ⟨⟨false,18990381107⟩,⟨false,19024798005⟩⟩, ⟨⟨true,1672449960⟩,⟨true,1668077568⟩⟩,
        ⟨⟨false,170155112⟩,⟨false,170701627⟩⟩, ⟨⟨true,16684296⟩,⟨true,16616468⟩⟩,
        ⟨⟨false,1740706⟩,⟨false,1749289⟩⟩, ⟨⟨true,179904⟩,⟨true,178588⟩⟩,
        ⟨⟨false,18923⟩,⟨false,19363⟩⟩, ⟨⟨true,2191⟩,⟨true,1846⟩⟩, ⟨⟨false,91⟩,⟨false,429⟩⟩,
        ⟨⟨true,193⟩,⟨false,146⟩⟩], [
        ⟨⟨false,3284475902590⟩,⟨false,3285167736868⟩⟩,
        ⟨⟨true,196808050946⟩,⟨true,196548958570⟩⟩,
        ⟨⟨false,19075775759⟩,⟨false,19110268618⟩⟩, ⟨⟨true,1680804888⟩,⟨true,1676417902⟩⟩,
        ⟨⟨false,171028880⟩,⟨false,171577629⟩⟩, ⟨⟨true,16774331⟩,⟨true,16706182⟩⟩,
        ⟨⟨false,1750270⟩,⟨false,1758888⟩⟩, ⟨⟨true,180922⟩,⟨true,179601⟩⟩,
        ⟨⟨false,19030⟩,⟨false,19474⟩⟩, ⟨⟨true,2202⟩,⟨true,1854⟩⟩, ⟨⟨false,92⟩,⟨false,431⟩⟩,
        ⟨⟨true,193⟩,⟨false,145⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩, ⟨⟨true,176⟩,⟨false,160⟩⟩,
        ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,3330166701321⟩,⟨false,3330874397237⟩⟩, [
        ⟨⟨false,3320399026064⟩,⟨false,3321114640477⟩⟩,
        ⟨⟨true,191337895472⟩,⟨true,191075080721⟩⟩,
        ⟨⟨false,19465928130⟩,⟨false,19501015090⟩⟩, ⟨⟨true,1623291274⟩,⟨true,1618823277⟩⟩,
        ⟨⟨false,175272285⟩,⟨false,175831328⟩⟩, ⟨⟨true,16148037⟩,⟨true,16078531⟩⟩,
        ⟨⟨false,1797263⟩,⟨false,1806086⟩⟩, ⟨⟨true,173922⟩,⟨true,172535⟩⟩,
        ⟨⟨false,19540⟩,⟨false,20029⟩⟩, ⟨⟨true,2144⟩,⟨true,1751⟩⟩, ⟨⟨false,76⟩,⟨false,462⟩⟩,
        ⟨⟨true,209⟩,⟨false,178⟩⟩], [
        ⟨⟨false,3330166701321⟩,⟨false,3330874397237⟩⟩,
        ⟨⟨true,192150469738⟩,⟨true,191887598467⟩⟩,
        ⟨⟨false,19553891278⟩,⟨false,19589054833⟩⟩, ⟨⟨true,1631376987⟩,⟨true,1626894218⟩⟩,
        ⟨⟨false,176174457⟩,⟨false,176735767⟩⟩, ⟨⟨true,16235055⟩,⟨true,16165224⟩⟩,
        ⟨⟨false,1807150⟩,⟨false,1816010⟩⟩, ⟨⟨true,174903⟩,⟨true,173511⟩⟩,
        ⟨⟨false,19651⟩,⟨false,20145⟩⟩, ⟨⟨true,2155⟩,⟨true,1759⟩⟩, ⟨⟨false,77⟩,⟨false,464⟩⟩,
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
    ⟨true, ⟨⟨false,3131681096500⟩,⟨false,3133014532783⟩⟩, [
        ⟨⟨false,3114040105215⟩,⟨false,3115379687887⟩⟩,
        ⟨⟨true,330162701765⟩,⟨true,329809875750⟩⟩,
        ⟨⟨false,35143159880⟩,⟨false,35204794468⟩⟩, ⟨⟨true,3776062760⟩,⟨true,3766712203⟩⟩,
        ⟨⟨false,405996724⟩,⟨false,407318607⟩⟩, ⟨⟨true,44174480⟩,⟨true,43995189⟩⟩,
        ⟨⟨false,4791670⟩,⟨false,4815372⟩⟩, ⟨⟨true,527465⟩,⟨true,524361⟩⟩,
        ⟨⟨false,57628⟩,⟨false,58054⟩⟩, ⟨⟨true,6430⟩,⟨true,6344⟩⟩,
        ⟨⟨false,679⟩,⟨false,736⟩⟩, ⟨⟨true,105⟩,⟨true,54⟩⟩], [
        ⟨⟨false,3131681096500⟩,⟨false,3133014532783⟩⟩,
        ⟨⟨true,332054275654⟩,⟨true,331700730855⟩⟩,
        ⟨⟨false,35346972915⟩,⟨false,35408842110⟩⟩, ⟨⟨true,3798192726⟩,⟨true,3788798774⟩⟩,
        ⟨⟨false,408402334⟩,⟨false,409731002⟩⟩, ⟨⟨true,44438727⟩,⟨true,44258458⟩⟩,
        ⟨⟨false,4820612⟩,⟨false,4844448⟩⟩, ⟨⟨true,530677⟩,⟨true,527559⟩⟩,
        ⟨⟨false,57981⟩,⟨false,58410⟩⟩, ⟨⟨true,6471⟩,⟨true,6385⟩⟩,
        ⟨⟨false,685⟩,⟨false,740⟩⟩, ⟨⟨true,105⟩,⟨true,54⟩⟩, ⟨⟨true,13⟩,⟨false,37⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,4770724646630⟩,⟨false,4772639702303⟩⟩, [
        ⟨⟨false,4748192166961⟩,⟨false,4750116586083⟩⟩,
        ⟨⟨true,455831876629⟩,⟨true,455322565401⟩⟩,
        ⟨⟨false,44896857844⟩,⟨false,44980102206⟩⟩, ⟨⟨true,4544927854⟩,⟨true,4533076254⟩⟩,
        ⟨⟨false,466830968⟩,⟨false,468419988⟩⟩, ⟨⟨true,49076552⟩,⟨true,48869937⟩⟩,
        ⟨⟨false,5185646⟩,⟨false,5212102⟩⟩, ⟨⟨true,559841⟩,⟨true,556439⟩⟩,
        ⟨⟨false,60240⟩,⟨false,60732⟩⟩, ⟨⟨true,6673⟩,⟨true,6536⟩⟩,
        ⟨⟨false,675⟩,⟨false,781⟩⟩, ⟨⟨true,137⟩,⟨true,38⟩⟩], [
        ⟨⟨false,4770724646630⟩,⟨false,4772639702303⟩⟩,
        ⟨⟨true,458107945497⟩,⟨true,457597763037⟩⟩,
        ⟨⟨false,45131180985⟩,⟨false,45214706434⟩⟩, ⟨⟨true,4569509383⟩,⟨true,4557607728⟩⟩,
        ⟨⟨false,469434192⟩,⟨false,471030787⟩⟩, ⟨⟨true,49356982⟩,⟨true,49149304⟩⟩,
        ⟨⟨false,5215911⟩,⟨false,5242506⟩⟩, ⟨⟨true,563162⟩,⟨true,559745⟩⟩,
        ⟨⟨false,60602⟩,⟨false,61097⟩⟩, ⟨⟨true,6716⟩,⟨true,6577⟩⟩,
        ⟨⟨false,681⟩,⟨false,785⟩⟩, ⟨⟨true,137⟩,⟨true,38⟩⟩, ⟨⟨true,29⟩,⟨false,69⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,5600553817536⟩,⟨false,5602705087749⟩⟩, [
        ⟨⟨false,5577057117508⟩,⟨false,5579218906669⟩⟩,
        ⟨⟨true,495209360553⟩,⟨true,494631690312⟩⟩,
        ⟨⟨false,46819659060⟩,⟨false,46909378119⟩⟩, ⟨⟨true,4642047761⟩,⟨true,4629697314⟩⟩,
        ⟨⟨false,471798644⟩,⟨false,473423099⟩⟩, ⟨⟨true,49339333⟩,⟨true,49130272⟩⟩,
        ⟨⟨false,5199492⟩,⟨false,5226143⟩⟩, ⟨⟨true,560622⟩,⟨true,557167⟩⟩,
        ⟨⟨false,60260⟩,⟨false,60800⟩⟩, ⟨⟨true,6705⟩,⟨true,6520⟩⟩,
        ⟨⟨false,659⟩,⟨false,813⟩⟩, ⟨⟨true,169⟩,⟨true,22⟩⟩], [
        ⟨⟨false,5600553817536⟩,⟨false,5602705087749⟩⟩,
        ⟨⟨true,497533912970⟩,⟨true,496955340172⟩⟩,
        ⟨⟨false,47056473368⟩,⟨false,47146480051⟩⟩, ⟨⟨true,4666760476⟩,⟨true,4654359352⟩⟩,
        ⟨⟨false,474408819⟩,⟨false,476040900⟩⟩, ⟨⟨true,49620144⟩,⟨true,49410013⟩⟩,
        ⟨⟨false,5229777⟩,⟨false,5256566⟩⟩, ⟨⟨true,563946⟩,⟨true,560473⟩⟩,
        ⟨⟨false,60622⟩,⟨false,61165⟩⟩, ⟨⟨true,6748⟩,⟨true,6561⟩⟩,
        ⟨⟨false,665⟩,⟨false,817⟩⟩, ⟨⟨true,169⟩,⟨true,22⟩⟩, ⟨⟨true,45⟩,⟨false,101⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,6006970995964⟩,⟨false,6009209724513⟩⟩, [
        ⟨⟨false,5983395126808⟩,⟨false,5985644545043⟩⟩,
        ⟨⟨true,502460397252⟩,⟨true,501852927860⟩⟩,
        ⟨⟨false,46977156720⟩,⟨false,47068167589⟩⟩, ⟨⟨true,4645866971⟩,⟨true,4633468564⟩⟩,
        ⟨⟨false,471893773⟩,⟨false,473519975⟩⟩, ⟨⟨true,49341897⟩,⟨true,49132736⟩⟩,
        ⟨⟨false,5199539⟩,⟨false,5226238⟩⟩, ⟨⟨true,560654⟩,⟨true,557151⟩⟩,
        ⟨⟨false,60244⟩,⟨false,60832⟩⟩, ⟨⟨true,6737⟩,⟨true,6504⟩⟩,
        ⟨⟨false,643⟩,⟨false,845⟩⟩, ⟨⟨true,201⟩,⟨true,6⟩⟩], [
        ⟨⟨false,6006970995964⟩,⟨false,6009209724513⟩⟩,
        ⟨⟨true,504786850237⟩,⟨true,504178472985⟩⟩,
        ⟨⟨false,47214018845⟩,⟨false,47305317723⟩⟩, ⟨⟨true,4670580952⟩,⟨true,4658131846⟩⟩,
        ⟨⟨false,474503980⟩,⟨false,476137808⟩⟩, ⟨⟨true,49622709⟩,⟨true,49412479⟩⟩,
        ⟨⟨false,5229824⟩,⟨false,5256661⟩⟩, ⟨⟨true,563978⟩,⟨true,560457⟩⟩,
        ⟨⟨false,60606⟩,⟨false,61197⟩⟩, ⟨⟨true,6780⟩,⟨true,6545⟩⟩,
        ⟨⟨false,649⟩,⟨false,849⟩⟩, ⟨⟨true,201⟩,⟨true,6⟩⟩, ⟨⟨true,61⟩,⟨false,133⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,6199512427860⟩,⟨false,6201793795653⟩⟩, [
        ⟨⟨false,6175915322818⟩,⟨false,6178207486772⟩⟩,
        ⟨⟨true,500134109658⟩,⟨true,499513422605⟩⟩,
        ⟨⟨false,47019354585⟩,⟨false,47110690336⟩⟩, ⟨⟨true,4644984826⟩,⟨true,4632576257⟩⟩,
        ⟨⟨false,471913679⟩,⟨false,473540246⟩⟩, ⟨⟨true,49341445⟩,⟨true,49132231⟩⟩,
        ⟨⟨false,5199531⟩,⟨false,5226278⟩⟩, ⟨⟨true,560671⟩,⟨true,557120⟩⟩,
        ⟨⟨false,60228⟩,⟨false,60864⟩⟩, ⟨⟨true,6754⟩,⟨true,6473⟩⟩,
        ⟨⟨false,627⟩,⟨false,877⟩⟩, ⟨⟨true,218⟩,⟨false,25⟩⟩], [
        ⟨⟨false,6199512427860⟩,⟨false,6201793795653⟩⟩,
        ⟨⟨true,502460117701⟩,⟨true,501838525335⟩⟩,
        ⟨⟨false,47256226752⟩,⟨false,47347850519⟩⟩, ⟨⟨true,4669698568⟩,⟨true,4657239301⟩⟩,
        ⟨⟨false,474523892⟩,⟨false,476158084⟩⟩, ⟨⟨true,49622257⟩,⟨true,49411974⟩⟩,
        ⟨⟨false,5229816⟩,⟨false,5256701⟩⟩, ⟨⟨true,563995⟩,⟨true,560426⟩⟩,
        ⟨⟨false,60590⟩,⟨false,61229⟩⟩, ⟨⟨true,6797⟩,⟨true,6514⟩⟩,
        ⟨⟨false,633⟩,⟨false,881⟩⟩, ⟨⟨true,218⟩,⟨false,25⟩⟩, ⟨⟨true,77⟩,⟨false,165⟩⟩,
        ⟨⟨true,145⟩,⟨false,95⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,6287747303650⟩,⟨false,6290057374157⟩⟩, [
        ⟨⟨false,6264067881270⟩,⟨false,6266388961579⟩⟩,
        ⟨⟨true,496407363197⟩,⟨true,495780625451⟩⟩,
        ⟨⟨false,47183449875⟩,⟨false,47275258945⟩⟩, ⟨⟨true,4637478071⟩,⟨true,4625039406⟩⟩,
        ⟨⟨false,472268969⟩,⟨false,473897554⟩⟩, ⟨⟨true,49324137⟩,⟨true,49114761⟩⟩,
        ⟨⟨false,5200374⟩,⟨false,5227176⟩⟩, ⟨⟨true,560650⟩,⟨true,557050⟩⟩,
        ⟨⟨false,60212⟩,⟨false,60896⟩⟩, ⟨⟨true,6770⟩,⟨true,6441⟩⟩,
        ⟨⟨false,611⟩,⟨false,909⟩⟩, ⟨⟨true,234⟩,⟨false,57⟩⟩], [
        ⟨⟨false,6287747303650⟩,⟨false,6290057374157⟩⟩,
        ⟨⟨true,498729605903⟩,⟨true,498101967378⟩⟩,
        ⟨⟨false,47420500343⟩,⟨false,47512597340⟩⟩, ⟨⟨true,4662183120⟩,⟨true,4649693744⟩⟩,
        ⟨⟨false,474879615⟩,⟨false,476515827⟩⟩, ⟨⟨true,49604927⟩,⟨true,49394484⟩⟩,
        ⟨⟨false,5230660⟩,⟨false,5257599⟩⟩, ⟨⟨true,563973⟩,⟨true,560356⟩⟩,
        ⟨⟨false,60574⟩,⟨false,61261⟩⟩, ⟨⟨true,6813⟩,⟨true,6482⟩⟩,
        ⟨⟨false,617⟩,⟨false,913⟩⟩, ⟨⟨true,234⟩,⟨false,57⟩⟩, ⟨⟨true,93⟩,⟨false,197⟩⟩,
        ⟨⟨true,161⟩,⟨false,127⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,6326862091174⟩,⟨false,6329189022136⟩⟩, [
        ⟨⟨false,6303077722703⟩,⟨false,6305415811728⟩⟩,
        ⟨⟨true,493570223544⟩,⟨true,492940599426⟩⟩,
        ⟨⟨false,47392700833⟩,⟨false,47484900864⟩⟩, ⟨⟨true,4621826159⟩,⟨true,4609346514⟩⟩,
        ⟨⟨false,473455887⟩,⟨false,475088422⟩⟩, ⟨⟨true,49232963⟩,⟨true,49023171⟩⟩,
        ⟨⟨false,5207446⟩,⟨false,5234328⟩⟩, ⟨⟨true,560114⟩,⟨true,556463⟩⟩,
        ⟨⟨false,60232⟩,⟨false,60964⟩⟩, ⟨⟨true,6786⟩,⟨true,6409⟩⟩,
        ⟨⟨false,595⟩,⟨false,941⟩⟩, ⟨⟨true,250⟩,⟨false,89⟩⟩], [
        ⟨⟨false,6326862091174⟩,⟨false,6329189022136⟩⟩,
        ⟨⟨true,495884616492⟩,⟨true,495254095852⟩⟩,
        ⟨⟨false,47630346578⟩,⟨false,47722834648⟩⟩, ⟨⟨true,4646485464⟩,⟨true,4633955077⟩⟩,
        ⟨⟨false,476070094⟩,⟨false,477710255⟩⟩, ⟨⟨true,49513474⟩,⟨true,49302611⟩⟩,
        ⟨⟨false,5237754⟩,⟨false,5264773⟩⟩, ⟨⟨true,563436⟩,⟨true,559769⟩⟩,
        ⟨⟨false,60594⟩,⟨false,61329⟩⟩, ⟨⟨true,6829⟩,⟨true,6450⟩⟩,
        ⟨⟨false,601⟩,⟨false,945⟩⟩, ⟨⟨true,250⟩,⟨false,89⟩⟩, ⟨⟨true,109⟩,⟨false,229⟩⟩,
        ⟨⟨true,177⟩,⟨false,159⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,6343635687379⟩,⟨false,6345971654505⟩⟩, [
        ⟨⟨false,6319761099553⟩,⟨false,6322108297650⟩⟩,
        ⟨⟨true,491844656445⟩,⟨true,491213440080⟩⟩,
        ⟨⟨false,47572437622⟩,⟨false,47664896500⟩⟩, ⟨⟨true,4602971170⟩,⟨true,4590453188⟩⟩,
        ⟨⟨false,475447988⟩,⟨false,477085674⟩⟩, ⟨⟨true,49021013⟩,⟨true,48810544⟩⟩,
        ⟨⟨false,5230131⟩,⟨false,5257140⟩⟩, ⟨⟨true,557688⟩,⟨true,553981⟩⟩,
        ⟨⟨false,60477⟩,⟨false,61259⟩⟩, ⟨⟨true,6782⟩,⟨true,6357⟩⟩,
        ⟨⟨false,579⟩,⟨false,973⟩⟩, ⟨⟨true,266⟩,⟨false,121⟩⟩], [
        ⟨⟨false,6343635687379⟩,⟨false,6345971654505⟩⟩,
        ⟨⟨true,494149584197⟩,⟨true,493517474377⟩⟩,
        ⟨⟨false,47811083361⟩,⟨false,47903830662⟩⟩, ⟨⟨true,4627524064⟩,⟨true,4614955257⟩⟩,
        ⟨⟨false,478073597⟩,⟨false,479718925⟩⟩, ⟨⟨true,49300296⟩,⟨true,49088752⟩⟩,
        ⟨⟨false,5260574⟩,⟨false,5287719⟩⟩, ⟨⟨true,560994⟩,⟨true,557272⟩⟩,
        ⟨⟨false,60841⟩,⟨false,61624⟩⟩, ⟨⟨true,6825⟩,⟨true,6398⟩⟩,
        ⟨⟨false,585⟩,⟨false,977⟩⟩, ⟨⟨true,266⟩,⟨false,121⟩⟩, ⟨⟨true,125⟩,⟨false,261⟩⟩,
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
        (hz : (⟨⟨false,52861135951⟩,⟨false,63433363141⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 2 bands d0 d1 θ :=
    enclose (p := 2) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,52861135951⟩,⟨false,63433363141⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA112) (ab := accB112)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z54B1
