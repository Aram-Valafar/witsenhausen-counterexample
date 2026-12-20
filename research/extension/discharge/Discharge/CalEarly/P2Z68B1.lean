import Discharge.CalEarly.P2Z68D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z68B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P2Z68D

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

private def midA : Iv := ⟨⟨false,14821795253842⟩,⟨false,14823874121833⟩⟩
private def halfA : Iv := ⟨⟨false,3799678086660⟩,⟨false,3799725959299⟩⟩
private def midB : Iv := ⟨⟨false,22635019577888⟩,⟨false,22637214384621⟩⟩
private def halfB : Iv := ⟨⟨false,4013546237382⟩,⟨false,4013614303493⟩⟩
private def midDiff : Iv := ⟨⟨true,7813340262788⟩,⟨true,7813224324043⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3891539986824⟩,⟨true,3891478151387⟩⟩,
    ⟨⟨false,129431303710⟩,⟨false,129431732008⟩⟩, ⟨⟨false,824835870⟩,⟨false,824933893⟩⟩,
    ⟨⟨true,15653126⟩,⟨true,15652100⟩⟩, ⟨⟨true,777570⟩,⟨true,777502⟩⟩,
    ⟨⟨false,14882⟩,⟨false,14888⟩⟩, ⟨⟨false,819⟩,⟨false,823⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3891479066413⟩,⟨false,3891539104259⟩⟩,
    ⟨⟨false,132025347073⟩,⟨false,132026341336⟩⟩, ⟨⟨false,1177524701⟩,⟨false,1177622521⟩⟩,
    ⟨⟨true,13616025⟩,⟨true,13615890⟩⟩, ⟨⟨true,1045700⟩,⟨true,1045602⟩⟩,
    ⟨⟨false,10912⟩,⟨false,10916⟩⟩, ⟨⟨false,1357⟩,⟨false,1361⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1173904614309⟩,⟨false,1174238856845⟩⟩, [
        ⟨⟨false,1167593866998⟩,⟨false,1167932054315⟩⟩,
        ⟨⟨true,120888368884⟩,⟨true,120779141928⟩⟩,
        ⟨⟨false,12572918674⟩,⟨false,12592575486⟩⟩, ⟨⟨true,1319861540⟩,⟨true,1316876398⟩⟩,
        ⟨⟨false,138746930⟩,⟨false,139165236⟩⟩, ⟨⟨true,14757542⟩,⟨true,14701532⟩⟩,
        ⟨⟨false,1566183⟩,⟨false,1573487⟩⟩, ⟨⟨true,168651⟩,⟨true,167690⟩⟩,
        ⟨⟨false,18028⟩,⟨false,18177⟩⟩, ⟨⟨true,1987⟩,⟨true,1928⟩⟩,
        ⟨⟨false,186⟩,⟨false,238⟩⟩, ⟨⟨true,49⟩,⟨false,1⟩⟩], [
        ⟨⟨false,1173904614309⟩,⟨false,1174238856845⟩⟩,
        ⟨⟨true,121549425198⟩,⟨true,121440143407⟩⟩,
        ⟨⟨false,12642564266⟩,⟨false,12662279095⟩⟩, ⟨⟨true,1327253362⟩,⟨true,1324256224⟩⟩,
        ⟨⟨false,139533148⟩,⟨false,139953384⟩⟩, ⟨⟨true,14842009⟩,⟨true,14785723⟩⟩,
        ⟨⟨false,1575236⟩,⟨false,1582586⟩⟩, ⟨⟨true,169633⟩,⟨true,168672⟩⟩,
        ⟨⟨false,18134⟩,⟨false,18286⟩⟩, ⟨⟨true,1997⟩,⟨true,1941⟩⟩,
        ⟨⟨false,188⟩,⟨false,238⟩⟩, ⟨⟨true,49⟩,⟨true,0⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1980428972974⟩,⟨false,1980941522624⟩⟩, [
        ⟨⟨false,1971841829987⟩,⟨false,1972360572309⟩⟩,
        ⟨⟨true,181005281265⟩,⟨true,180831024759⟩⟩,
        ⟨⟨false,17112145560⟩,⟨false,17140977331⟩⟩, ⟨⟨true,1668039766⟩,⟨true,1663999929⟩⟩,
        ⟨⟨false,165582696⟩,⟨false,166111963⟩⟩, ⟨⟨true,16864357⟩,⟨true,16797190⟩⟩,
        ⟨⟨false,1731345⟩,⟨false,1739764⟩⟩, ⟨⟨true,181900⟩,⟨true,180803⟩⟩,
        ⟨⟨false,19056⟩,⟨false,19262⟩⟩, ⟨⟨true,2096⟩,⟨true,1988⟩⟩,
        ⟨⟨false,172⟩,⟨false,272⟩⟩, ⟨⟨true,81⟩,⟨false,17⟩⟩], [
        ⟨⟨false,1980428972974⟩,⟨false,1980941522624⟩⟩,
        ⟨⟨true,181840429825⟩,⟨true,181666110488⟩⟩,
        ⟨⟨false,17195249751⟩,⟨false,17224155026⟩⟩, ⟨⟨true,1676485075⟩,⟨true,1672430797⟩⟩,
        ⟨⟨false,166451759⟩,⟨false,166983253⟩⟩, ⟨⟨true,16955439⟩,⟨true,16887966⟩⟩,
        ⟨⟨false,1740925⟩,⟨false,1749394⟩⟩, ⟨⟨true,182926⟩,⟨true,181827⟩⟩,
        ⟨⟨false,19167⟩,⟨false,19374⟩⟩, ⟨⟨true,2106⟩,⟨true,2001⟩⟩,
        ⟨⟨false,174⟩,⟨false,272⟩⟩, ⟨⟨true,81⟩,⟨false,16⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2518286647456⟩,⟨false,2518884191543⟩⟩, [
        ⟨⟨false,2509118146478⟩,⟨false,2509722844462⟩⟩,
        ⟨⟨true,205594742893⟩,⟨true,205381805534⟩⟩,
        ⟨⟨false,18271359980⟩,⟨false,18303863947⟩⟩, ⟨⟨true,1724655635⟩,⟨true,1720338322⟩⟩,
        ⟨⟨false,168389416⟩,⟨false,168937928⟩⟩, ⟨⟨true,17008422⟩,⟨true,16939949⟩⟩,
        ⟨⟨false,1738719⟩,⟨false,1747253⟩⟩, ⟨⟨true,182316⟩,⟨true,181169⟩⟩,
        ⟨⟨false,19056⟩,⟨false,19310⟩⟩, ⟨⟨true,2128⟩,⟨true,1972⟩⟩,
        ⟨⟨false,156⟩,⟨false,304⟩⟩, ⟨⟨true,113⟩,⟨false,33⟩⟩], [
        ⟨⟨false,2518286647456⟩,⟨false,2518884191543⟩⟩,
        ⟨⟨true,206458150516⟩,⟨true,206245145117⟩⟩,
        ⟨⟨false,18355871757⟩,⟨false,18388452255⟩⟩, ⟨⟨true,1733172853⟩,⟨true,1728840790⟩⟩,
        ⟨⟨false,169262185⟩,⟨false,169812949⟩⟩, ⟨⟨true,17099705⟩,⟨true,17030914⟩⟩,
        ⟨⟨false,1748309⟩,⟨false,1756893⟩⟩, ⟨⟨true,183342⟩,⟨true,182193⟩⟩,
        ⟨⟨false,19167⟩,⟨false,19422⟩⟩, ⟨⟨true,2138⟩,⟨true,1985⟩⟩,
        ⟨⟨false,158⟩,⟨false,304⟩⟩, ⟨⟨true,113⟩,⟨false,32⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2866449486497⟩,⟨false,2867080299793⟩⟩, [
        ⟨⟨false,2857220857851⟩,⟨false,2857859003147⟩⟩,
        ⟨⟨true,211370954227⟩,⟨true,211134746777⟩⟩,
        ⟨⟨false,18390936974⟩,⟨false,18424407646⟩⟩, ⟨⟨true,1727442924⟩,⟨true,1723091181⟩⟩,
        ⟨⟨false,168456459⟩,⟨false,169006191⟩⟩, ⟨⟨true,17010178⟩,⟨true,16941623⟩⟩,
        ⟨⟨false,1738742⟩,⟨false,1747325⟩⟩, ⟨⟨true,182348⟩,⟨true,181153⟩⟩,
        ⟨⟨false,19040⟩,⟨false,19342⟩⟩, ⟨⟨true,2160⟩,⟨true,1956⟩⟩,
        ⟨⟨false,140⟩,⟨false,336⟩⟩, ⟨⟨true,145⟩,⟨false,49⟩⟩], [
        ⟨⟨false,2866449486497⟩,⟨false,2867080299793⟩⟩,
        ⟨⟨true,212235748540⟩,⟨true,211999470158⟩⟩,
        ⟨⟨false,18475482461⟩,⟨false,18509029909⟩⟩, ⟨⟨true,1735961004⟩,⟨true,1731594501⟩⟩,
        ⟨⟨false,169329249⟩,⟨false,169881232⟩⟩, ⟨⟨true,17101461⟩,⟨true,17032588⟩⟩,
        ⟨⟨false,1748332⟩,⟨false,1756965⟩⟩, ⟨⟨true,183374⟩,⟨true,182177⟩⟩,
        ⟨⟨false,19151⟩,⟨false,19454⟩⟩, ⟨⟨true,2170⟩,⟨true,1969⟩⟩,
        ⟨⟨false,142⟩,⟨false,336⟩⟩, ⟨⟨true,145⟩,⟨false,48⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,3085199615472⟩,⟨false,3085852167077⟩⟩, [
        ⟨⟨false,3075945188809⟩,⟨false,3076605194836⟩⟩,
        ⟨⟨true,208578540178⟩,⟨true,208327999313⟩⟩,
        ⟨⟨false,18442203887⟩,⟨false,18476075793⟩⟩, ⟨⟨true,1726367958⟩,⟨true,1722003393⟩⟩,
        ⟨⟨false,168480666⟩,⟨false,169030848⟩⟩, ⟨⟨true,17009625⟩,⟨true,16941015⟩⟩,
        ⟨⟨false,1738736⟩,⟨false,1747368⟩⟩, ⟨⟨true,182364⟩,⟨true,181121⟩⟩,
        ⟨⟨false,19024⟩,⟨false,19374⟩⟩, ⟨⟨true,2176⟩,⟨true,1924⟩⟩,
        ⟨⟨false,124⟩,⟨false,368⟩⟩, ⟨⟨true,161⟩,⟨false,81⟩⟩], [
        ⟨⟨false,3085199615472⟩,⟨false,3085852167077⟩⟩,
        ⟨⟨true,209442792084⟩,⟨true,209192183589⟩⟩,
        ⟨⟨false,18526761559⟩,⟨false,18560710305⟩⟩, ⟨⟨true,1734885753⟩,⟨true,1730506424⟩⟩,
        ⟨⟨false,169353464⟩,⟨false,169905896⟩⟩, ⟨⟨true,17100908⟩,⟨true,17031980⟩⟩,
        ⟨⟨false,1748326⟩,⟨false,1757008⟩⟩, ⟨⟨true,183390⟩,⟨true,182145⟩⟩,
        ⟨⟨false,19135⟩,⟨false,19486⟩⟩, ⟨⟨true,2186⟩,⟨true,1937⟩⟩,
        ⟨⟨false,126⟩,⟨false,368⟩⟩, ⟨⟨true,161⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩,
        ⟨⟨true,144⟩,⟨false,96⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,3218601676507⟩,⟨false,3219278369647⟩⟩, [
        ⟨⟨false,3209222725942⟩,⟨false,3209907189187⟩⟩,
        ⟨⟨true,202939337294⟩,⟨true,202679719665⟩⟩,
        ⟨⟨false,18690456484⟩,⟨false,18725019489⟩⟩, ⟨⟨true,1715035285⟩,⟨true,1710623096⟩⟩,
        ⟨⟨false,169014873⟩,⟨false,169568258⟩⟩, ⟨⟨true,16983753⟩,⟨true,16914904⟩⟩,
        ⟨⟨false,1739998⟩,⟨false,1748688⟩⟩, ⟨⟨true,182323⟩,⟨true,181031⟩⟩,
        ⟨⟨false,19008⟩,⟨false,19406⟩⟩, ⟨⟨true,2192⟩,⟨true,1892⟩⟩,
        ⟨⟨false,108⟩,⟨false,400⟩⟩, ⟨⟨true,177⟩,⟨false,113⟩⟩], [
        ⟨⟨false,3218601676507⟩,⟨false,3219278369647⟩⟩,
        ⟨⟨true,203797903577⟩,⟨true,203538226596⟩⟩,
        ⟨⟨false,18775282293⟩,⟨false,18809921992⟩⟩, ⟨⟨true,1723540094⟩,⟨true,1719113107⟩⟩,
        ⟨⟨false,169888319⟩,⟨false,170443949⟩⟩, ⟨⟨true,17075006⟩,⟨true,17005837⟩⟩,
        ⟨⟨false,1749591⟩,⟨false,1758331⟩⟩, ⟨⟨true,183348⟩,⟨true,182055⟩⟩,
        ⟨⟨false,19119⟩,⟨false,19518⟩⟩, ⟨⟨true,2202⟩,⟨true,1905⟩⟩,
        ⟨⟨false,110⟩,⟨false,400⟩⟩, ⟨⟨true,177⟩,⟨false,112⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩,
        ⟨⟨true,160⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,3297567946720⟩,⟨false,3298265480935⟩⟩, [
        ⟨⟨false,3287981148726⟩,⟨false,3288686757289⟩⟩,
        ⟨⟨true,197265872342⟩,⟨true,197000390169⟩⟩,
        ⟨⟨false,19104888425⟩,⟨false,19140214268⟩⟩, ⟨⟨true,1684343183⟩,⟨true,1679852810⟩⟩,
        ⟨⟨false,171317905⟩,⟨false,171879214⟩⟩, ⟨⟨true,16808780⟩,⟨true,16739121⟩⟩,
        ⟨⟨false,1753433⟩,⟨false,1762231⟩⟩, ⟨⟨true,181302⟩,⟨true,179954⟩⟩,
        ⟨⟨false,19067⟩,⟨false,19513⟩⟩, ⟨⟨true,2207⟩,⟨true,1859⟩⟩, ⟨⟨false,92⟩,⟨false,432⟩⟩,
        ⟨⟨true,193⟩,⟨false,145⟩⟩], [
        ⟨⟨false,3297567946720⟩,⟨false,3298265480935⟩⟩,
        ⟨⟨true,198109046635⟩,⟨true,197843514036⟩⟩,
        ⟨⟨false,19190869412⟩,⟨false,19226271956⟩⟩, ⟨⟨true,1692760209⟩,⟨true,1688254969⟩⟩,
        ⟨⟨false,172198097⟩,⟨false,172761668⟩⟩, ⟨⟨true,16899512⟩,⟨true,16829526⟩⟩,
        ⟨⟨false,1763068⟩,⟨false,1771917⟩⟩, ⟨⟨true,182321⟩,⟨true,180976⟩⟩,
        ⟨⟨false,19178⟩,⟨false,19625⟩⟩, ⟨⟨true,2217⟩,⟨true,1872⟩⟩, ⟨⟨false,94⟩,⟨false,432⟩⟩,
        ⟨⟨true,193⟩,⟨false,144⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩, ⟨⟨true,176⟩,⟨false,160⟩⟩,
        ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,3342939696312⟩,⟨false,3343653030968⟩⟩, [
        ⟨⟨false,3333115847275⟩,⟨false,3333837473624⟩⟩,
        ⟨⟨true,192665102928⟩,⟨true,192395791775⟩⟩,
        ⟨⟨false,19577158811⟩,⟨false,19613164396⟩⟩, ⟨⟨true,1635520855⟩,⟨true,1630933328⟩⟩,
        ⟨⟨false,176400321⟩,⟨false,176974372⟩⟩, ⟨⟨true,16276133⟩,⟨true,16204773⟩⟩,
        ⟨⟨false,1809612⟩,⟨false,1818656⟩⟩, ⟨⟨true,175356⟩,⟨true,173939⟩⟩,
        ⟨⟨false,19680⟩,⟨false,20178⟩⟩, ⟨⟨true,2161⟩,⟨true,1764⟩⟩, ⟨⟨false,77⟩,⟨false,465⟩⟩,
        ⟨⟨true,209⟩,⟨false,177⟩⟩], [
        ⟨⟨false,3342939696312⟩,⟨false,3343653030968⟩⟩,
        ⟨⟨true,193483771714⟩,⟨true,193214416642⟩⟩,
        ⟨⟨false,19665690921⟩,⟨false,19701773848⟩⟩, ⟨⟨true,1643670473⟩,⟨true,1639067900⟩⟩,
        ⟨⟨false,177308724⟩,⟨false,177885074⟩⟩, ⟨⟨true,16363869⟩,⟨true,16292174⟩⟩,
        ⟨⟨false,1819566⟩,⟨false,1828662⟩⟩, ⟨⟨true,176341⟩,⟨true,174926⟩⟩,
        ⟨⟨false,19795⟩,⟨false,20291⟩⟩, ⟨⟨true,2170⟩,⟨true,1777⟩⟩, ⟨⟨false,79⟩,⟨false,465⟩⟩,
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
    ⟨true, ⟨⟨false,3157805263666⟩,⟨false,3159154349427⟩⟩, [
        ⟨⟨false,3140008329712⟩,⟨false,3141363618797⟩⟩,
        ⟨⟨true,332999339257⟩,⟨true,332642478509⟩⟩,
        ⟨⟨false,35453684447⟩,⟨false,35516026059⟩⟩, ⟨⟨true,3810376567⟩,⟨true,3800917793⟩⟩,
        ⟨⟨false,409782037⟩,⟨false,411119385⟩⟩, ⟨⟨true,44597341⟩,⟨true,44415934⟩⟩,
        ⟨⟨false,4838632⟩,⟨false,4862615⟩⟩, ⟨⟨true,532765⟩,⟨true,529624⟩⟩,
        ⟨⟨false,58218⟩,⟨false,58650⟩⟩, ⟨⟨true,6500⟩,⟨true,6411⟩⟩,
        ⟨⟨false,687⟩,⟨false,744⟩⟩, ⟨⟨true,105⟩,⟨true,55⟩⟩], [
        ⟨⟨false,3157805263666⟩,⟨false,3159154349427⟩⟩,
        ⟨⟨true,334908100424⟩,⟨true,334550511699⟩⟩,
        ⟨⟨false,35659398510⟩,⟨false,35721977516⟩⟩, ⟨⟨true,3832718355⟩,⟨true,3823215669⟩⟩,
        ⟨⟨false,412211231⟩,⟨false,413555449⟩⟩, ⟨⟨true,44864247⟩,⟨true,44681840⟩⟩,
        ⟨⟨false,4867866⟩,⟨false,4891992⟩⟩, ⟨⟨true,536012⟩,⟨true,532849⟩⟩,
        ⟨⟨false,58576⟩,⟨false,59012⟩⟩, ⟨⟨true,6537⟩,⟨true,6452⟩⟩,
        ⟨⟨false,691⟩,⟨false,748⟩⟩, ⟨⟨true,105⟩,⟨true,56⟩⟩, ⟨⟨true,13⟩,⟨false,37⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,4806736899236⟩,⟨false,4808673373207⟩⟩, [
        ⟨⟨false,4784016170378⟩,⟨false,4785962089543⟩⟩,
        ⟨⟨true,459462959041⟩,⟨true,458948179609⟩⟩,
        ⟨⟨false,45271762511⟩,⟨false,45355911749⟩⟩, ⟨⟨true,4584535720⟩,⟨true,4572552759⟩⟩,
        ⟨⟨false,471051221⟩,⟨false,472658216⟩⟩, ⟨⟨true,49535828⟩,⟨true,49326830⟩⟩,
        ⟨⟨false,5235639⟩,⟨false,5262393⟩⟩, ⟨⟨true,565398⟩,⟨true,561956⟩⟩,
        ⟨⟨false,60851⟩,⟨false,61350⟩⟩, ⟨⟨true,6747⟩,⟨true,6604⟩⟩,
        ⟨⟨false,683⟩,⟨false,789⟩⟩, ⟨⟨true,137⟩,⟨true,39⟩⟩], [
        ⟨⟨false,4806736899236⟩,⟨false,4808673373207⟩⟩,
        ⟨⟨true,461758861759⟩,⟨true,461243200327⟩⟩,
        ⟨⟨false,45508204937⟩,⟨false,45592638490⟩⟩, ⟨⟨true,4609347275⟩,⟨true,4597313683⟩⟩,
        ⟨⟨false,473679546⟩,⟨false,475294211⟩⟩, ⟨⟨true,49819042⟩,⟨true,49608963⟩⟩,
        ⟨⟨false,5266199⟩,⟨false,5293113⟩⟩, ⟨⟨true,568754⟩,⟨true,565291⟩⟩,
        ⟨⟨false,61218⟩,⟨false,61721⟩⟩, ⟨⟨true,6784⟩,⟨true,6646⟩⟩,
        ⟨⟨false,687⟩,⟨false,793⟩⟩, ⟨⟨true,137⟩,⟨true,40⟩⟩, ⟨⟨true,29⟩,⟨false,69⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,5639634370021⟩,⟨false,5641809022443⟩⟩, [
        ⟨⟨false,5615945172304⟩,⟨false,5618130432353⟩⟩,
        ⟨⟨true,499000369361⟩,⟨true,498416768636⟩⟩,
        ⟨⟨false,47203025689⟩,⟨false,47293693329⟩⟩, ⟨⟨true,4682115940⟩,⟨true,4669630713⟩⟩,
        ⟨⟨false,476043935⟩,⟨false,477686620⟩⟩, ⟨⟨true,49800015⟩,⟨true,49588560⟩⟩,
        ⟨⟨false,5249566⟩,⟨false,5276511⟩⟩, ⟨⟨true,566184⟩,⟨true,562686⟩⟩,
        ⟨⟨false,60871⟩,⟨false,61418⟩⟩, ⟨⟨true,6779⟩,⟨true,6588⟩⟩,
        ⟨⟨false,667⟩,⟨false,821⟩⟩, ⟨⟨true,169⟩,⟨true,23⟩⟩], [
        ⟨⟨false,5639634370021⟩,⟨false,5641809022443⟩⟩,
        ⟨⟨true,501344985205⟩,⟨true,500760470946⟩⟩,
        ⟨⟨false,47441971853⟩,⟨false,47532930388⟩⟩, ⟨⟨true,4707059382⟩,⟨true,4694522893⟩⟩,
        ⟨⟨false,478679255⟩,⟨false,480329654⟩⟩, ⟨⟨true,50083609⟩,⟨true,49871068⟩⟩,
        ⟨⟨false,5280145⟩,⟨false,5307251⟩⟩, ⟨⟨true,569540⟩,⟨true,566023⟩⟩,
        ⟨⟨false,61238⟩,⟨false,61789⟩⟩, ⟨⟨true,6816⟩,⟨true,6630⟩⟩,
        ⟨⟨false,671⟩,⟨false,825⟩⟩, ⟨⟨true,169⟩,⟨true,24⟩⟩, ⟨⟨true,45⟩,⟨false,101⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,6046594567590⟩,⟨false,6048857303652⟩⟩, [
        ⟨⟨false,6022826007320⟩,⟨false,6025099522666⟩⟩,
        ⟨⟨true,506265851749⟩,⟨true,505652326607⟩⟩,
        ⟨⟨false,47360906472⟩,⟨false,47452871382⟩⟩, ⟨⟨true,4685945961⟩,⟨true,4673412555⟩⟩,
        ⟨⟨false,476139361⟩,⟨false,477783805⟩⟩, ⟨⟨true,49802587⟩,⟨true,49591033⟩⟩,
        ⟨⟨false,5249613⟩,⟨false,5276606⟩⟩, ⟨⟨true,566216⟩,⟨true,562670⟩⟩,
        ⟨⟨false,60855⟩,⟨false,61450⟩⟩, ⟨⟨true,6811⟩,⟨true,6572⟩⟩,
        ⟨⟨false,651⟩,⟨false,853⟩⟩, ⟨⟨true,201⟩,⟨true,7⟩⟩], [
        ⟨⟨false,6046594567590⟩,⟨false,6048857303652⟩⟩,
        ⟨⟨true,508612373522⟩,⟨true,507997929528⟩⟩,
        ⟨⟨false,47599900604⟩,⟨false,47692156792⟩⟩, ⟨⟨true,4710890671⟩,⟨true,4698305988⟩⟩,
        ⟨⟨false,478774714⟩,⟨false,480426872⟩⟩, ⟨⟨true,50086182⟩,⟨true,49873542⟩⟩,
        ⟨⟨false,5280192⟩,⟨false,5307346⟩⟩, ⟨⟨true,569572⟩,⟨true,566007⟩⟩,
        ⟨⟨false,61222⟩,⟨false,61821⟩⟩, ⟨⟨true,6848⟩,⟨true,6614⟩⟩,
        ⟨⟨false,655⟩,⟨false,857⟩⟩, ⟨⟨true,201⟩,⟨true,8⟩⟩, ⟨⟨true,61⟩,⟨false,133⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,6238933604070⟩,⟨false,6241239179046⟩⟩, [
        ⟨⟨false,6215143840931⟩,⟨false,6217460301891⟩⟩,
        ⟨⟨true,503943070050⟩,⟨true,503316307662⟩⟩,
        ⟨⟨false,47403037984⟩,⟨false,47495327976⟩⟩, ⟨⟨true,4685065194⟩,⟨true,4672521626⟩⟩,
        ⟨⟨false,476159240⟩,⟨false,477804042⟩⟩, ⟨⟨true,49802136⟩,⟨true,49590528⟩⟩,
        ⟨⟨false,5249605⟩,⟨false,5276646⟩⟩, ⟨⟨true,566233⟩,⟨true,562639⟩⟩,
        ⟨⟨false,60839⟩,⟨false,61482⟩⟩, ⟨⟨true,6828⟩,⟨true,6541⟩⟩,
        ⟨⟨false,635⟩,⟨false,885⟩⟩, ⟨⟨true,218⟩,⟨false,24⟩⟩], [
        ⟨⟨false,6238933604070⟩,⟨false,6241239179046⟩⟩,
        ⟨⟨true,506289147568⟩,⟨true,505661468874⟩⟩,
        ⟨⟨false,47642042152⟩,⟨false,47734623415⟩⟩, ⟨⟨true,4710009668⟩,⟨true,4697414821⟩⟩,
        ⟨⟨false,478794597⟩,⟨false,480447117⟩⟩, ⟨⟨true,50085731⟩,⟨true,49873037⟩⟩,
        ⟨⟨false,5280184⟩,⟨false,5307386⟩⟩, ⟨⟨true,569589⟩,⟨true,565976⟩⟩,
        ⟨⟨false,61206⟩,⟨false,61853⟩⟩, ⟨⟨true,6865⟩,⟨true,6583⟩⟩,
        ⟨⟨false,639⟩,⟨false,889⟩⟩, ⟨⟨true,218⟩,⟨false,23⟩⟩, ⟨⟨true,77⟩,⟨false,165⟩⟩,
        ⟨⟨true,145⟩,⟨false,95⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,6326862816172⟩,⟨false,6329197124106⟩⟩, [
        ⟨⟨false,6302991014646⟩,⟨false,6305336422040⟩⟩,
        ⟨⟨true,500229120789⟩,⟨true,499596315876⟩⟩,
        ⟨⟨false,47566576025⟩,⟨false,47659338945⟩⟩, ⟨⟨true,4677583535⟩,⟨true,4665009902⟩⟩,
        ⟨⟨false,476513364⟩,⟨false,478160184⟩⟩, ⟨⟨true,49784885⟩,⟨true,49573116⟩⟩,
        ⟨⟨false,5250446⟩,⟨false,5277540⟩⟩, ⟨⟨true,566213⟩,⟨true,562569⟩⟩,
        ⟨⟨false,60823⟩,⟨false,61514⟩⟩, ⟨⟨true,6844⟩,⟨true,6509⟩⟩,
        ⟨⟨false,619⟩,⟨false,917⟩⟩, ⟨⟨true,234⟩,⟨false,56⟩⟩], [
        ⟨⟨false,6326862816172⟩,⟨false,6329197124106⟩⟩,
        ⟨⟨true,502571445543⟩,⟨true,501937728836⟩⟩,
        ⟨⟨false,47805757911⟩,⟨false,47898812014⟩⟩, ⟨⟨true,4702519342⟩,⟨true,4689894420⟩⟩,
        ⟨⟨false,479149154⟩,⟨false,480803693⟩⟩, ⟨⟨true,50068456⟩,⟨true,49855603⟩⟩,
        ⟨⟨false,5281025⟩,⟨false,5308281⟩⟩, ⟨⟨true,569569⟩,⟨true,565906⟩⟩,
        ⟨⟨false,61190⟩,⟨false,61885⟩⟩, ⟨⟨true,6881⟩,⟨true,6551⟩⟩,
        ⟨⟨false,623⟩,⟨false,921⟩⟩, ⟨⟨true,234⟩,⟨false,55⟩⟩, ⟨⟨true,93⟩,⟨false,197⟩⟩,
        ⟨⟨true,161⟩,⟨false,127⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,6365746722194⟩,⟨false,6368097856489⟩⟩, [
        ⟨⟨false,6341770568703⟩,⟨false,6344132950224⟩⟩,
        ⟨⟨true,497408392261⟩,⟨true,496772711671⟩⟩,
        ⟨⟨false,47774641528⟩,⟨false,47867794024⟩⟩, ⟨⟨true,4662018397⟩,⟨true,4649403912⟩⟩,
        ⟨⟨false,477693851⟩,⟨false,479344608⟩⟩, ⟨⟨true,49694195⟩,⟨true,49482011⟩⟩,
        ⟨⟨false,5257482⟩,⟨false,5284655⟩⟩, ⟨⟨true,565680⟩,⟨true,561985⟩⟩,
        ⟨⟨false,60842⟩,⟨false,61582⟩⟩, ⟨⟨true,6860⟩,⟨true,6477⟩⟩,
        ⟨⟨false,603⟩,⟨false,949⟩⟩, ⟨⟨true,250⟩,⟨false,88⟩⟩], [
        ⟨⟨false,6365746722194⟩,⟨false,6368097856489⟩⟩,
        ⟨⟨true,499742910745⟩,⟨true,499106322601⟩⟩,
        ⟨⟨false,48014415467⟩,⟨false,48107859264⟩⟩, ⟨⟨true,4686908701⟩,⟨true,4674242897⟩⟩,
        ⟨⟨false,480333186⟩,⟨false,481991660⟩⟩, ⟨⟨true,49977487⟩,⟨true,49764216⟩⟩,
        ⟨⟨false,5288083⟩,⟨false,5315420⟩⟩, ⟨⟨true,569034⟩,⟨true,565321⟩⟩,
        ⟨⟨false,61210⟩,⟨false,61953⟩⟩, ⟨⟨true,6897⟩,⟨true,6519⟩⟩,
        ⟨⟨false,607⟩,⟨false,953⟩⟩, ⟨⟨true,250⟩,⟨false,87⟩⟩, ⟨⟨true,109⟩,⟨false,229⟩⟩,
        ⟨⟨true,177⟩,⟨false,159⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,6382379984691⟩,⟨false,6384740111068⟩⟩, [
        ⟨⟨false,6358314337629⟩,⟨false,6360685783705⟩⟩,
        ⟨⟨true,495696988847⟩,⟨true,495059724478⟩⟩,
        ⟨⟨false,47952931855⟩,⟨false,48046341581⟩⟩, ⟨⟨true,4643312123⟩,⟨true,4630659528⟩⟩,
        ⟨⟨false,479670561⟩,⟨false,481326440⟩⟩, ⟨⟨true,49483849⟩,⟨true,49270989⟩⟩,
        ⟨⟨false,5280000⟩,⟨false,5307298⟩⟩, ⟨⟨true,563273⟩,⟨true,559519⟩⟩,
        ⟨⟨false,61081⟩,⟨false,61873⟩⟩, ⟨⟨true,6856⟩,⟨true,6425⟩⟩,
        ⟨⟨false,587⟩,⟨false,981⟩⟩, ⟨⟨true,266⟩,⟨false,120⟩⟩], [
        ⟨⟨false,6382379984691⟩,⟨false,6384740111068⟩⟩,
        ⟨⟨true,498022116753⟩,⟨true,497383947893⟩⟩,
        ⟨⟨false,48193698063⟩,⟨false,48287399477⟩⟩, ⟨⟨true,4668096823⟩,⟨true,4655392823⟩⟩,
        ⟨⟨false,482321215⟩,⟨false,483984825⟩⟩, ⟨⟨true,49765919⟩,⟨true,49551974⟩⟩,
        ⟨⟨false,5310733⟩,⟨false,5338195⟩⟩, ⟨⟨true,566612⟩,⟨true,562841⟩⟩,
        ⟨⟨false,61453⟩,⟨false,62247⟩⟩, ⟨⟨true,6893⟩,⟨true,6467⟩⟩,
        ⟨⟨false,591⟩,⟨false,985⟩⟩, ⟨⟨true,266⟩,⟨false,119⟩⟩, ⟨⟨true,125⟩,⟨false,261⟩⟩,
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
        (hz : (⟨⟨false,348883497275⟩,⟨false,359455724465⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 2 bands d0 d1 θ :=
    enclose (p := 2) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,348883497275⟩,⟨false,359455724465⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA112) (ab := accB112)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z68B1
