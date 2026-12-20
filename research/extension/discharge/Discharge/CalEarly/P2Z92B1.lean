import Discharge.CalEarly.P2Z92D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z92B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P2Z92D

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

private def midA : Iv := ⟨⟨false,14921610052486⟩,⟨false,14923690162616⟩⟩
private def halfA : Iv := ⟨⟨false,3801982870468⟩,⟨false,3802031038458⟩⟩
private def midB : Iv := ⟨⟨false,22740411704014⟩,⟨false,22742608280230⟩⟩
private def halfB : Iv := ⟨⟨false,4016818781055⟩,⟨false,4016887079160⟩⟩
private def midDiff : Iv := ⟨⟨true,7818918117616⟩,⟨true,7818801651526⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3894428325186⟩,⟨true,3894363622278⟩⟩,
    ⟨⟨false,129452019686⟩,⟨false,129452454768⟩⟩, ⟨⟨false,829529370⟩,⟨false,829627515⟩⟩,
    ⟨⟨true,15605190⟩,⟨true,15604154⟩⟩, ⟨⟨true,780609⟩,⟨true,780540⟩⟩,
    ⟨⟨false,14802⟩,⟨false,14807⟩⟩, ⟨⟨false,825⟩,⟨false,828⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3894365844749⟩,⟨false,3894426135103⟩⟩,
    ⟨⟨false,132073243908⟩,⟨false,132074245584⟩⟩, ⟨⟨false,1182222365⟩,⟨false,1182320301⟩⟩,
    ⟨⟨true,13610841⟩,⟨true,13610696⟩⟩, ⟨⟨true,1050213⟩,⟨true,1050113⟩⟩,
    ⟨⟨false,10873⟩,⟨false,10877⟩⟩, ⟨⟨false,1369⟩,⟨false,1373⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1187899321080⟩,⟨false,1188239147240⟩⟩, [
        ⟨⟨false,1181510479774⟩,⟨false,1181854602149⟩⟩,
        ⟨⟨true,122357173104⟩,⟨true,122243275280⟩⟩,
        ⟨⟨false,12727853563⟩,⟨false,12748425359⟩⟩, ⟨⟨true,1336490473⟩,⟨true,1333363855⟩⟩,
        ⟨⟨false,140510919⟩,⟨false,140949021⟩⟩, ⟨⟨true,14949869⟩,⟨true,14891233⟩⟩,
        ⟨⟨false,1586679⟩,⟨false,1594327⟩⟩, ⟨⟨true,170917⟩,⟨true,169915⟩⟩,
        ⟨⟨false,18271⟩,⟨false,18426⟩⟩, ⟨⟨true,2014⟩,⟨true,1954⟩⟩,
        ⟨⟨false,190⟩,⟨false,240⟩⟩, ⟨⟨true,49⟩,⟨true,0⟩⟩], [
        ⟨⟨false,1187899321080⟩,⟨false,1188239147240⟩⟩,
        ⟨⟨true,123026525487⟩,⟨true,122912586674⟩⟩,
        ⟨⟨false,12798388184⟩,⟨false,12819018987⟩⟩, ⟨⟨true,1343978265⟩,⟨true,1340839282⟩⟩,
        ⟨⟨false,141307468⟩,⟨false,141747569⟩⟩, ⟨⟨true,15035467⟩,⟨true,14976547⟩⟩,
        ⟨⟨false,1595861⟩,⟨false,1603543⟩⟩, ⟨⟨true,171914⟩,⟨true,170909⟩⟩,
        ⟨⟨false,18377⟩,⟨false,18533⟩⟩, ⟨⟨true,2027⟩,⟨true,1967⟩⟩,
        ⟨⟨false,191⟩,⟨false,241⟩⟩, ⟨⟨true,49⟩,⟨true,0⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,2001346805479⟩,⟨false,2001867499730⟩⟩, [
        ⟨⟨false,1992660693128⟩,⟨false,1993188103132⟩⟩,
        ⟨⟨true,183008025302⟩,⟨true,182826275345⟩⟩,
        ⟨⟨false,17308388052⟩,⟨false,17338547820⟩⟩, ⟨⟨true,1687960899⟩,⟨true,1683732560⟩⟩,
        ⟨⟨false,167604024⟩,⟨false,168157941⟩⟩, ⟨⟨true,17077744⟩,⟨true,17007474⟩⟩,
        ⟨⟨false,1753499⟩,⟨false,1762310⟩⟩, ⟨⟨true,184307⟩,⟨true,183161⟩⟩,
        ⟨⟨false,19312⟩,⟨false,19521⟩⟩, ⟨⟨true,2123⟩,⟨true,2014⟩⟩,
        ⟨⟨false,176⟩,⟨false,274⟩⟩, ⟨⟨true,81⟩,⟨false,16⟩⟩], [
        ⟨⟨false,2001346805479⟩,⟨false,2001867499730⟩⟩,
        ⟨⟨true,183853104235⟩,⟨true,183671310563⟩⟩,
        ⟨⟨false,17392511262⟩,⟨false,17422745730⟩⟩, ⟨⟨true,1696512643⟩,⟨true,1692269420⟩⟩,
        ⟨⟨false,168484260⟩,⟨false,169040473⟩⟩, ⟨⟨true,17170024⟩,⟨true,17099443⟩⟩,
        ⟨⟨false,1763213⟩,⟨false,1772062⟩⟩, ⟨⟨true,185347⟩,⟨true,184199⟩⟩,
        ⟨⟨false,19422⟩,⟨false,19631⟩⟩, ⟨⟨true,2138⟩,⟨true,2027⟩⟩,
        ⟨⟨false,177⟩,⟨false,275⟩⟩, ⟨⟨true,81⟩,⟨false,16⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2542012664171⟩,⟨false,2542619439361⟩⟩, [
        ⟨⟨false,2532741672535⟩,⟨false,2533356192416⟩⟩,
        ⟨⟨true,207736508230⟩,⟨true,207514395259⟩⟩,
        ⟨⟨false,18474495331⟩,⟨false,18508481924⟩⟩, ⟨⟨true,1744941397⟩,⟨true,1740424449⟩⟩,
        ⟨⟨false,170429211⟩,⟨false,171003110⟩⟩, ⟨⟨true,17222839⟩,⟨true,17151210⟩⟩,
        ⟨⟨false,1760924⟩,⟨false,1769855⟩⟩, ⟨⟨true,184727⟩,⟨true,183528⟩⟩,
        ⟨⟨false,19312⟩,⟨false,19569⟩⟩, ⟨⟨true,2155⟩,⟨true,1998⟩⟩,
        ⟨⟨false,160⟩,⟨false,306⟩⟩, ⟨⟨true,113⟩,⟨false,32⟩⟩], [
        ⟨⟨false,2542012664171⟩,⟨false,2542619439361⟩⟩,
        ⟨⟨true,208610025203⟩,⟨true,208387864652⟩⟩,
        ⟨⟨false,18560035536⟩,⟨false,18594099882⟩⟩, ⟨⟨true,1753565554⟩,⟨true,1749033406⟩⟩,
        ⟨⟨false,171313180⟩,⟨false,171889401⟩⟩, ⟨⟨true,17315316⟩,⟨true,17243375⟩⟩,
        ⟨⟨false,1770648⟩,⟨false,1779617⟩⟩, ⟨⟨true,185768⟩,⟨true,184567⟩⟩,
        ⟨⟨false,19422⟩,⟨false,19679⟩⟩, ⟨⟨true,2170⟩,⟨true,2011⟩⟩,
        ⟨⟨false,161⟩,⟨false,307⟩⟩, ⟨⟨true,113⟩,⟨false,32⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2890813785377⟩,⟨false,2891454278769⟩⟩, [
        ⟨⟨false,2881482460727⟩,⟨false,2882130892138⟩⟩,
        ⟨⟨true,213528976510⟩,⟨true,213282609637⟩⟩,
        ⟨⟨false,18594450874⟩,⟨false,18629437869⟩⟩, ⟨⟨true,1747739586⟩,⟨true,1743187129⟩⟩,
        ⟨⟨false,170496515⟩,⟨false,171071670⟩⟩, ⟨⟨true,17224603⟩,⟨true,17152892⟩⟩,
        ⟨⟨false,1760947⟩,⟨false,1769928⟩⟩, ⟨⟨true,184759⟩,⟨true,183512⟩⟩,
        ⟨⟨false,19296⟩,⟨false,19601⟩⟩, ⟨⟨true,2187⟩,⟨true,1982⟩⟩,
        ⟨⟨false,144⟩,⟨false,338⟩⟩, ⟨⟨true,145⟩,⟨false,48⟩⟩], [
        ⟨⟨false,2890813785377⟩,⟨false,2891454278769⟩⟩,
        ⟨⟨true,214403885281⟩,⟨true,214157468080⟩⟩,
        ⟨⟨false,18680024926⟩,⟨false,18715089925⟩⟩, ⟨⟨true,1756364609⟩,⟨true,1751796941⟩⟩,
        ⟨⟨false,171380507⟩,⟨false,171957983⟩⟩, ⟨⟨true,17317082⟩,⟨true,17245057⟩⟩,
        ⟨⟨false,1770671⟩,⟨false,1779690⟩⟩, ⟨⟨true,185800⟩,⟨true,184551⟩⟩,
        ⟨⟨false,19406⟩,⟨false,19711⟩⟩, ⟨⟨true,2202⟩,⟨true,1995⟩⟩,
        ⟨⟨false,145⟩,⟨false,339⟩⟩, ⟨⟨true,145⟩,⟨false,48⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,3109218479981⟩,⟨false,3109880926520⟩⟩, [
        ⟨⟨false,3099861421998⟩,⟨false,3100531936092⟩⟩,
        ⟨⟨true,210743532378⟩,⟨true,210482272131⟩⟩,
        ⟨⟨false,18645574573⟩,⟨false,18680976319⟩⟩, ⟨⟨true,1746667839⟩,⟨true,1742102187⟩⟩,
        ⟨⟨false,170520648⟩,⟨false,171096260⟩⟩, ⟨⟨true,17224053⟩,⟨true,17152285⟩⟩,
        ⟨⟨false,1760941⟩,⟨false,1769971⟩⟩, ⟨⟨true,184775⟩,⟨true,183480⟩⟩,
        ⟨⟨false,19280⟩,⟨false,19633⟩⟩, ⟨⟨true,2203⟩,⟨true,1950⟩⟩,
        ⟨⟨false,128⟩,⟨false,370⟩⟩, ⟨⟨true,161⟩,⟨false,80⟩⟩], [
        ⟨⟨false,3109218479981⟩,⟨false,3109880926520⟩⟩,
        ⟨⟨true,211617900227⟩,⟨true,211356593018⟩⟩,
        ⟨⟨false,18731160776⟩,⟨false,18766640590⟩⟩, ⟨⟨true,1755292575⟩,⟨true,1750711712⟩⟩,
        ⟨⟨false,171404645⟩,⟨false,171982578⟩⟩, ⟨⟨true,17316532⟩,⟨true,17244450⟩⟩,
        ⟨⟨false,1770665⟩,⟨false,1779733⟩⟩, ⟨⟨true,185816⟩,⟨true,184519⟩⟩,
        ⟨⟨false,19390⟩,⟨false,19743⟩⟩, ⟨⟨true,2218⟩,⟨true,1963⟩⟩,
        ⟨⟨false,129⟩,⟨false,371⟩⟩, ⟨⟨true,161⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩,
        ⟨⟨true,144⟩,⟨false,96⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,3241951408033⟩,⟨false,3242638058431⟩⟩, [
        ⟨⟨false,3232470469178⟩,⟨false,3233165516087⟩⟩,
        ⟨⟨true,205133426265⟩,⟨true,204862783444⟩⟩,
        ⟨⟨false,18892515453⟩,⟨false,18928634508⟩⟩, ⟨⟨true,1735396134⟩,⟨true,1730781192⟩⟩,
        ⟨⟨false,171051945⟩,⟨false,171630858⟩⟩, ⟨⟨true,17198320⟩,⟨true,17126310⟩⟩,
        ⟨⟨false,1762197⟩,⟨false,1771285⟩⟩, ⟨⟨true,184735⟩,⟨true,183390⟩⟩,
        ⟨⟨false,19264⟩,⟨false,19665⟩⟩, ⟨⟨true,2219⟩,⟨true,1918⟩⟩,
        ⟨⟨false,112⟩,⟨false,402⟩⟩, ⟨⟨true,177⟩,⟨false,112⟩⟩], [
        ⟨⟨false,3241951408033⟩,⟨false,3242638058431⟩⟩,
        ⟨⟨true,206002138448⟩,⟨true,205731457206⟩⟩,
        ⟨⟨false,18978368360⟩,⟨false,19014565337⟩⟩, ⟨⟨true,1744007954⟩,⟨true,1739377765⟩⟩,
        ⟨⟨false,171936582⟩,⟨false,172517821⟩⟩, ⟨⟨true,17290767⟩,⟨true,17218444⟩⟩,
        ⟨⟨false,1771921⟩,⟨false,1781047⟩⟩, ⟨⟨true,185776⟩,⟨true,184429⟩⟩,
        ⟨⟨false,19374⟩,⟨false,19775⟩⟩, ⟨⟨true,2234⟩,⟨true,1931⟩⟩,
        ⟨⟨false,113⟩,⟨false,403⟩⟩, ⟨⟨true,177⟩,⟨false,112⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩,
        ⟨⟨true,160⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,3320248310112⟩,⟨false,3320955752525⟩⟩, [
        ⟨⟨false,3310561266950⟩,⟨false,3311277422327⟩⟩,
        ⟨⟨true,199508009646⟩,⟨true,199231345724⟩⟩,
        ⟨⟨false,19303442000⟩,⟨false,19340347430⟩⟩, ⟨⟨true,1704963122⟩,⟨true,1700267381⟩⟩,
        ⟨⟨false,173335590⟩,⟨false,173922683⟩⟩, ⟨⟨true,17024814⟩,⟨true,16951971⟩⟩,
        ⟨⟨false,1775520⟩,⟨false,1784721⟩⟩, ⟨⟨true,183719⟩,⟨true,182324⟩⟩,
        ⟨⟨false,19323⟩,⟨false,19772⟩⟩, ⟨⟨true,2234⟩,⟨true,1885⟩⟩, ⟨⟨false,96⟩,⟨false,434⟩⟩,
        ⟨⟨true,193⟩,⟨false,144⟩⟩], [
        ⟨⟨false,3320248310112⟩,⟨false,3320955752525⟩⟩,
        ⟨⟨true,200361458696⟩,⟨true,200084765714⟩⟩,
        ⟨⟨false,19390440444⟩,⟨false,19427423803⟩⟩, ⟨⟨true,1713487884⟩,⟨true,1708776833⟩⟩,
        ⟨⟨false,174226924⟩,⟨false,174816351⟩⟩, ⟨⟨true,17116742⟩,⟨true,17043585⟩⟩,
        ⟨⟨false,1785285⟩,⟨false,1794524⟩⟩, ⟨⟨true,184759⟩,⟨true,183360⟩⟩,
        ⟨⟨false,19433⟩,⟨false,19882⟩⟩, ⟨⟨true,2249⟩,⟨true,1898⟩⟩, ⟨⟨false,97⟩,⟨false,435⟩⟩,
        ⟨⟨true,193⟩,⟨false,144⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩, ⟨⟨true,176⟩,⟨false,160⟩⟩,
        ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,3365077369973⟩,⟨false,3365800508304⟩⟩, [
        ⟨⟨false,3355156060804⟩,⟨false,3355888138643⟩⟩,
        ⟨⟨true,194961901967⟩,⟨true,194681335822⟩⟩,
        ⟨⟨false,19770139786⟩,⟨false,19807741150⟩⟩, ⟨⟨true,1656712808⟩,⟨true,1651917309⟩⟩,
        ⟨⟨false,178358898⟩,⟨false,178959098⟩⟩, ⟨⟨true,16498315⟩,⟨true,16423723⟩⟩,
        ⟨⟨false,1831056⟩,⟨false,1840507⟩⟩, ⟨⟨true,177843⟩,⟨true,176374⟩⟩,
        ⟨⟨false,19929⟩,⟨false,20431⟩⟩, ⟨⟨true,2189⟩,⟨true,1792⟩⟩, ⟨⟨false,81⟩,⟨false,467⟩⟩,
        ⟨⟨true,209⟩,⟨false,176⟩⟩], [
        ⟨⟨false,3365077369973⟩,⟨false,3365800508304⟩⟩,
        ⟨⟨true,195791131379⟩,⟨true,195510543189⟩⟩,
        ⟨⟨false,19859659813⟩,⟨false,19897339739⟩⟩, ⟨⟨true,1664973239⟩,⟨true,1660162240⟩⟩,
        ⟨⟨false,179278122⟩,⟨false,179880693⟩⟩, ⟨⟨true,16587282⟩,⟨true,16512370⟩⟩,
        ⟨⟨false,1841137⟩,⟨false,1850628⟩⟩, ⟨⟨true,178847⟩,⟨true,177377⟩⟩,
        ⟨⟨false,20045⟩,⟨false,20543⟩⟩, ⟨⟨true,2204⟩,⟨true,1804⟩⟩, ⟨⟨false,82⟩,⟨false,468⟩⟩,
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
    ⟨true, ⟨⟨false,3203192331436⟩,⟨false,3204568724968⟩⟩, [
        ⟨⟨false,3185124240947⟩,⟨false,3186506937378⟩⟩,
        ⟨⟨true,337929690939⟩,⟨true,337565786463⟩⟩,
        ⟨⟨false,35993627195⟩,⟨false,36057203475⟩⟩, ⟨⟨true,3870066824⟩,⟨true,3860419015⟩⟩,
        ⟨⟨false,416369288⟩,⟨false,417733667⟩⟩, ⟨⟨true,45333517⟩,⟨true,45148400⟩⟩,
        ⟨⟨false,4920412⟩,⟨false,4944900⟩⟩, ⟨⟨true,541995⟩,⟨true,538793⟩⟩,
        ⟨⟨false,59248⟩,⟨false,59691⟩⟩, ⟨⟨true,6617⟩,⟨true,6526⟩⟩,
        ⟨⟨false,701⟩,⟨false,758⟩⟩, ⟨⟨true,105⟩,⟨true,56⟩⟩], [
        ⟨⟨false,3203192331436⟩,⟨false,3204568724968⟩⟩,
        ⟨⟨true,339868349946⟩,⟨true,339503701474⟩⟩,
        ⟨⟨false,36202649477⟩,⟨false,36266468022⟩⟩, ⟨⟨true,3892777374⟩,⟨true,3883084757⟩⟩,
        ⟨⟨false,418839558⟩,⟨false,420210942⟩⟩, ⟨⟨true,45605049⟩,⟨true,45418910⟩⟩,
        ⟨⟨false,4950169⟩,⟨false,4974794⟩⟩, ⟨⟨true,545302⟩,⟨true,542078⟩⟩,
        ⟨⟨false,59612⟩,⟨false,60058⟩⟩, ⟨⟨true,6659⟩,⟨true,6568⟩⟩,
        ⟨⟨false,706⟩,⟨false,763⟩⟩, ⟨⟨true,106⟩,⟨true,57⟩⟩, ⟨⟨true,13⟩,⟨false,37⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,4869250287115⟩,⟨false,4871224107931⟩⟩, [
        ⟨⟨false,4846202391254⟩,⟨false,4848185800161⟩⟩,
        ⟨⟨true,465769991798⟩,⟨true,465245672963⟩⟩,
        ⟨⟨false,45923321154⟩,⟨false,46009049622⟩⟩, ⟨⟨true,4653408739⟩,⟨true,4641196435⟩⟩,
        ⟨⟨false,478393230⟩,⟨false,480031616⟩⟩, ⟨⟨true,50335213⟩,⟨true,50122059⟩⟩,
        ⟨⟨false,5322669⟩,⟨false,5349978⟩⟩, ⟨⟨true,575073⟩,⟨true,571568⟩⟩,
        ⟨⟨false,61923⟩,⟨false,62427⟩⟩, ⟨⟨true,6869⟩,⟨true,6724⟩⟩,
        ⟨⟨false,698⟩,⟨false,803⟩⟩, ⟨⟨true,137⟩,⟨true,40⟩⟩], [
        ⟨⟨false,4869250287115⟩,⟨false,4871224107931⟩⟩,
        ⟨⟨true,468100382888⟩,⟨true,467575163334⟩⟩,
        ⟨⟨false,46163450547⟩,⟨false,46249468958⟩⟩, ⟨⟨true,4678620661⟩,⟨true,4666356717⟩⟩,
        ⟨⟨false,481065262⟩,⟨false,482711471⟩⟩, ⟨⟨true,50623284⟩,⟨true,50409014⟩⟩,
        ⟨⟨false,5353777⟩,⟨false,5381233⟩⟩, ⟨⟨true,578491⟩,⟨true,574963⟩⟩,
        ⟨⟨false,62294⟩,⟨false,62804⟩⟩, ⟨⟨true,6911⟩,⟨true,6766⟩⟩,
        ⟨⟨false,703⟩,⟨false,808⟩⟩, ⟨⟨true,138⟩,⟨true,41⟩⟩, ⟨⟨true,29⟩,⟨false,69⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,5707445728185⟩,⟨false,5709661135476⟩⟩, [
        ⟨⟨false,5683422018629⟩,⟨false,5685648188544⟩⟩,
        ⟨⟨true,505583719677⟩,⟨true,504989776830⟩⟩,
        ⟨⟨false,47869213037⟩,⟨false,47961535817⟩⟩, ⟨⟨true,4751785187⟩,⟨true,4739064674⟩⟩,
        ⟨⟨false,483429286⟩,⟨false,485103788⟩⟩, ⟨⟨true,50601841⟩,⟨true,50386193⟩⟩,
        ⟨⟨false,5336730⟩,⟨false,5364235⟩⟩, ⟨⟨true,575866⟩,⟨true,572306⟩⟩,
        ⟨⟨false,61943⟩,⟨false,62495⟩⟩, ⟨⟨true,6901⟩,⟨true,6708⟩⟩,
        ⟨⟨false,682⟩,⟨false,835⟩⟩, ⟨⟨true,169⟩,⟨true,24⟩⟩], [
        ⟨⟨false,5707445728185⟩,⟨false,5709661135476⟩⟩,
        ⟨⟨true,507963221001⟩,⟨true,507368345549⟩⟩,
        ⟨⟨false,48111867921⟩,⟨false,48204487304⟩⟩, ⟨⟨true,4777130215⟩,⟨true,4764357418⟩⟩,
        ⟨⟨false,486108375⟩,⟨false,487790756⟩⟩, ⟨⟨true,50890294⟩,⟨true,50673528⟩⟩,
        ⟨⟨false,5367860⟩,⟨false,5395510⟩⟩, ⟨⟨true,579284⟩,⟨true,575703⟩⟩,
        ⟨⟨false,62314⟩,⟨false,62872⟩⟩, ⟨⟨true,6943⟩,⟨true,6750⟩⟩,
        ⟨⟨false,687⟩,⟨false,840⟩⟩, ⟨⟨true,170⟩,⟨true,25⟩⟩, ⟨⟨true,45⟩,⟨false,101⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,6115340835538⟩,⟨false,6117645408093⟩⟩, [
        ⟨⟨false,6091237429880⟩,⟨false,6093552938327⟩⟩,
        ⟨⟨true,512874094020⟩,⟨true,512250009672⟩⟩,
        ⟨⟨false,48027754450⟩,⟨false,48121383949⟩⟩, ⟨⟨true,4755633857⟩,⟨true,4742864805⟩⟩,
        ⟨⟨false,483525232⟩,⟨false,485201504⟩⟩, ⟨⟨true,50604427⟩,⟨true,50388680⟩⟩,
        ⟨⟨false,5336777⟩,⟨false,5364330⟩⟩, ⟨⟨true,575898⟩,⟨true,572290⟩⟩,
        ⟨⟨false,61927⟩,⟨false,62527⟩⟩, ⟨⟨true,6933⟩,⟨true,6692⟩⟩,
        ⟨⟨false,666⟩,⟨false,867⟩⟩, ⟨⟨true,201⟩,⟨true,8⟩⟩], [
        ⟨⟨false,6115340835538⟩,⟨false,6117645408093⟩⟩,
        ⟨⟨true,515255510524⟩,⟨true,514630488224⟩⟩,
        ⟨⟨false,48270457558⟩,⟨false,48364384060⟩⟩, ⟨⟨true,4780980164⟩,⟨true,4768158805⟩⟩,
        ⟨⟨false,486204356⟩,⟨false,487888503⟩⟩, ⟨⟨true,50892882⟩,⟨true,50676015⟩⟩,
        ⟨⟨false,5367907⟩,⟨false,5395605⟩⟩, ⟨⟨true,579316⟩,⟨true,575687⟩⟩,
        ⟨⟨false,62298⟩,⟨false,62904⟩⟩, ⟨⟨true,6975⟩,⟨true,6734⟩⟩,
        ⟨⟨false,671⟩,⟨false,872⟩⟩, ⟨⟨true,202⟩,⟨true,9⟩⟩, ⟨⟨true,61⟩,⟨false,133⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,6307332904305⟩,⟨false,6309680659551⟩⟩, [
        ⟨⟨false,6283208352302⟩,⟨false,6285567150513⟩⟩,
        ⟨⟨true,510557317658⟩,⟨true,509919962035⟩⟩,
        ⟨⟨false,48069772380⟩,⟨false,48163727303⟩⟩, ⟨⟨true,4754755448⟩,⟨true,4741976237⟩⟩,
        ⟨⟨false,483545058⟩,⟨false,485221691⟩⟩, ⟨⟨true,50603977⟩,⟨true,50388177⟩⟩,
        ⟨⟨false,5336769⟩,⟨false,5364370⟩⟩, ⟨⟨true,575915⟩,⟨true,572259⟩⟩,
        ⟨⟨false,61911⟩,⟨false,62559⟩⟩, ⟨⟨true,6950⟩,⟨true,6661⟩⟩,
        ⟨⟨false,650⟩,⟨false,899⟩⟩, ⟨⟨true,218⟩,⟨false,23⟩⟩], [
        ⟨⟨false,6307332904305⟩,⟨false,6309680659551⟩⟩,
        ⟨⟨true,512938291093⟩,⟨true,512300000052⟩⟩,
        ⟨⟨false,48312485494⟩,⟨false,48406737418⟩⟩, ⟨⟨true,4780101520⟩,⟨true,4767269997⟩⟩,
        ⟨⟨false,486224189⟩,⟨false,487908694⟩⟩, ⟨⟨true,50892432⟩,⟨true,50675512⟩⟩,
        ⟨⟨false,5367899⟩,⟨false,5395645⟩⟩, ⟨⟨true,579333⟩,⟨true,575656⟩⟩,
        ⟨⟨false,62282⟩,⟨false,62936⟩⟩, ⟨⟨true,6992⟩,⟨true,6703⟩⟩,
        ⟨⟨false,655⟩,⟨false,904⟩⟩, ⟨⟨true,219⟩,⟨false,22⟩⟩, ⟨⟨true,77⟩,⟨false,165⟩⟩,
        ⟨⟨true,145⟩,⟨false,95⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,6394739613396⟩,⟨false,6397116153154⟩⟩, [
        ⟨⟨false,6370533499656⟩,⟨false,6372921295596⟩⟩,
        ⟨⟨true,506865239849⟩,⟨true,506221855551⟩⟩,
        ⟨⟨false,48232358205⟩,⟨false,48326785389⟩⟩, ⟨⟨true,4747316663⟩,⟨true,4734507442⟩⟩,
        ⟨⟨false,483897196⟩,⟨false,485575840⟩⟩, ⟨⟨true,50586820⟩,⟨true,50370859⟩⟩,
        ⟨⟨false,5337606⟩,⟨false,5365260⟩⟩, ⟨⟨true,575895⟩,⟨true,572190⟩⟩,
        ⟨⟨false,61895⟩,⟨false,62591⟩⟩, ⟨⟨true,6966⟩,⟨true,6629⟩⟩,
        ⟨⟨false,634⟩,⟨false,931⟩⟩, ⟨⟨true,234⟩,⟨false,55⟩⟩], [
        ⟨⟨false,6394739613396⟩,⟨false,6397116153154⟩⟩,
        ⟨⟨true,509242481988⟩,⟨true,508598166774⟩⟩,
        ⟨⟨false,48475248043⟩,⟨false,48569972141⟩⟩, ⟨⟨true,4772654118⟩,⟨true,4759792572⟩⟩,
        ⟨⟨false,486576760⟩,⟨false,488263276⟩⟩, ⟨⟨true,50875253⟩,⟨true,50658172⟩⟩,
        ⟨⟨false,5368738⟩,⟨false,5396536⟩⟩, ⟨⟨true,579313⟩,⟨true,575587⟩⟩,
        ⟨⟨false,62266⟩,⟨false,62968⟩⟩, ⟨⟨true,7008⟩,⟨true,6671⟩⟩,
        ⟨⟨false,639⟩,⟨false,936⟩⟩, ⟨⟨true,235⟩,⟨false,54⟩⟩, ⟨⟨true,93⟩,⟨false,197⟩⟩,
        ⟨⟨true,161⟩,⟨false,127⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,6433230127912⟩,⟨false,6435623435468⟩⟩, [
        ⟨⟨false,6408920674584⟩,⟨false,6411325385237⟩⟩,
        ⟨⟨true,504072474588⟩,⟨true,503426232812⟩⟩,
        ⟨⟨false,48438403724⟩,⟨false,48533218137⟩⟩, ⟨⟨true,4731899391⟩,⟨true,4719049536⟩⟩,
        ⟨⟨false,485066722⟩,⟨false,486749285⟩⟩, ⟨⟨true,50496949⟩,⟨true,50280576⟩⟩,
        ⟨⟨false,5344581⟩,⟨false,5372313⟩⟩, ⟨⟨true,575367⟩,⟨true,571611⟩⟩,
        ⟨⟨false,61914⟩,⟨false,62658⟩⟩, ⟨⟨true,6982⟩,⟨true,6597⟩⟩,
        ⟨⟨false,618⟩,⟨false,963⟩⟩, ⟨⟨true,250⟩,⟨false,87⟩⟩], [
        ⟨⟨false,6433230127912⟩,⟨false,6435623435468⟩⟩,
        ⟨⟨true,506441984554⟩,⟨true,505794816085⟩⟩,
        ⟨⟨false,48681880123⟩,⟨false,48776991567⟩⟩, ⟨⟨true,4757191756⟩,⟨true,4744289541⟩⟩,
        ⟨⟨false,487749794⟩,⟨false,489440235⟩⟩, ⟨⟨true,50785108⟩,⟨true,50567611⟩⟩,
        ⟨⟨false,5375732⟩,⟨false,5403609⟩⟩, ⟨⟨true,578782⟩,⟨true,575006⟩⟩,
        ⟨⟨false,62285⟩,⟨false,63035⟩⟩, ⟨⟨true,7024⟩,⟨true,6639⟩⟩,
        ⟨⟨false,623⟩,⟨false,968⟩⟩, ⟨⟨true,251⟩,⟨false,86⟩⟩, ⟨⟨true,109⟩,⟨false,229⟩⟩,
        ⟨⟨true,177⟩,⟨false,159⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,6449625075221⟩,⟨false,6452027299586⟩⟩, [
        ⟨⟨false,6425227361174⟩,⟨false,6427641060356⟩⟩,
        ⟨⟨true,502385127128⟩,⟨true,501737315995⟩⟩,
        ⟨⟨false,48614237015⟩,⟨false,48709305924⟩⟩, ⟨⟨true,4713445771⟩,⟨true,4700558175⟩⟩,
        ⟨⟨false,487017281⟩,⟨false,488704921⟩⟩, ⟨⟨true,50289327⟩,⟨true,50072285⟩⟩,
        ⟨⟨false,5366814⟩,⟨false,5394672⟩⟩, ⟨⟨true,572990⟩,⟨true,569177⟩⟩,
        ⟨⟨false,62150⟩,⟨false,62944⟩⟩, ⟨⟨true,6978⟩,⟨true,6545⟩⟩,
        ⟨⟨false,602⟩,⟨false,995⟩⟩, ⟨⟨true,266⟩,⟨false,119⟩⟩], [
        ⟨⟨false,6449625075221⟩,⟨false,6452027299586⟩⟩,
        ⟨⟨true,504745373294⟩,⟨true,504096638497⟩⟩,
        ⟨⟨false,48858692568⟩,⟨false,48954058880⟩⟩, ⟨⟨true,4738633903⟩,⟨true,4725693861⟩⟩,
        ⟨⟨false,489711524⟩,⟨false,491407058⟩⟩, ⟨⟨true,50576283⟩,⟨true,50358111⟩⟩,
        ⟨⟨false,5398096⟩,⟨false,5426097⟩⟩, ⟨⟨true,576390⟩,⟨true,572557⟩⟩,
        ⟨⟨false,62522⟩,⟨false,63322⟩⟩, ⟨⟨true,7020⟩,⟨true,6587⟩⟩,
        ⟨⟨false,607⟩,⟨false,1000⟩⟩, ⟨⟨true,267⟩,⟨false,118⟩⟩, ⟨⟨true,125⟩,⟨false,261⟩⟩,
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
        (hz : (⟨⟨false,856350402402⟩,⟨false,866922629593⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 2 bands d0 d1 θ :=
    enclose (p := 2) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,856350402402⟩,⟨false,866922629593⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA112) (ab := accB112)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z92B1
