import Discharge.CalEarly.P2Z14D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z14B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P2Z14D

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

private def midA : Iv := ⟨⟨false,14597427870966⟩,⟨false,14599507799795⟩⟩
private def halfA : Iv := ⟨⟨false,3794543578036⟩,⟨false,3794591702831⟩⟩
private def midB : Iv := ⟨⟨false,22398194591839⟩,⟨false,22400390909499⟩⟩
private def halfB : Iv := ⟨⟨false,4006223142834⟩,⟨false,4006291406878⟩⟩
private def midDiff : Iv := ⟨⟨true,7800883109706⟩,⟨true,7800766720872⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3885086681301⟩,⟨true,3885027234878⟩⟩,
    ⟨⟨false,129385871122⟩,⟨false,129386305209⟩⟩, ⟨⟨false,814253911⟩,⟨false,814352041⟩⟩,
    ⟨⟨true,15762842⟩,⟨true,15761807⟩⟩, ⟨⟨true,770719⟩,⟨true,770650⟩⟩,
    ⟨⟨false,15067⟩,⟨false,15072⟩⟩, ⟨⟨false,810⟩,⟨false,814⟩⟩, ⟨⟨true,10⟩,⟨true,8⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3885024428805⟩,⟨false,3885089519922⟩⟩,
    ⟨⟨false,131918864248⟩,⟨false,131919864839⟩⟩, ⟨⟨false,1166975020⟩,⟨false,1167072939⟩⟩,
    ⟨⟨true,13629537⟩,⟨true,13629393⟩⟩, ⟨⟨true,1035684⟩,⟨true,1035585⟩⟩,
    ⟨⟨false,10995⟩,⟨false,11000⟩⟩, ⟨⟨false,1335⟩,⟨false,1339⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1143122153694⟩,⟨false,1143445153666⟩⟩, [
        ⟨⟨false,1136982741149⟩,⟨false,1137309354955⟩⟩,
        ⟨⟨true,117661949249⟩,⟨true,117558510337⟩⟩,
        ⟨⟨false,12232104475⟩,⟨false,12250662202⟩⟩, ⟨⟨true,1283424290⟩,⟨true,1280608314⟩⟩,
        ⟨⟨false,134866636⟩,⟨false,135261199⟩⟩, ⟨⟨true,14337092⟩,⟨true,14284251⟩⟩,
        ⟨⟨false,1521083⟩,⟨false,1527987⟩⟩, ⟨⟨true,163702⟩,⟨true,162795⟩⟩,
        ⟨⟨false,17494⟩,⟨false,17638⟩⟩, ⟨⟨true,1927⟩,⟨true,1870⟩⟩,
        ⟨⟨false,180⟩,⟨false,230⟩⟩, ⟨⟨true,48⟩,⟨false,2⟩⟩], [
        ⟨⟨false,1143122153694⟩,⟨false,1143445153666⟩⟩,
        ⟨⟨true,118304780716⟩,⟨true,118201279122⟩⟩,
        ⟨⟨false,12299799362⟩,⟨false,12318413005⟩⟩, ⟨⟨true,1290605791⟩,⟨true,1287778362⟩⟩,
        ⟨⟨false,135630183⟩,⟨false,136026587⟩⟩, ⟨⟨true,14419085⟩,⟨true,14365981⟩⟩,
        ⟨⟨false,1529878⟩,⟨false,1536810⟩⟩, ⟨⟨true,164655⟩,⟨true,163744⟩⟩,
        ⟨⟨false,17597⟩,⟨false,17741⟩⟩, ⟨⟨true,1939⟩,⟨true,1880⟩⟩,
        ⟨⟨false,182⟩,⟨false,232⟩⟩, ⟨⟨true,48⟩,⟨false,2⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1934338330493⟩,⟨false,1934834495128⟩⟩, [
        ⟨⟨false,1925968496394⟩,⟨false,1926470363866⟩⟩,
        ⟨⟨true,176600726381⟩,⟨true,176435467627⟩⟩,
        ⟨⟨false,16679917208⟩,⟨false,16707186029⟩⟩, ⟨⟨true,1624365509⟩,⟨true,1620547944⟩⟩,
        ⟨⟨false,161132560⟩,⟨false,161632559⟩⟩, ⟨⟨true,16397768⟩,⟨true,16334318⟩⟩,
        ⟨⟨false,1682569⟩,⟨false,1690537⟩⟩, ⟨⟨true,176648⟩,⟨true,175610⟩⟩,
        ⟨⟨false,18499⟩,⟨false,18697⟩⟩, ⟨⟨true,2036⟩,⟨true,1928⟩⟩,
        ⟨⟨false,166⟩,⟨false,264⟩⟩, ⟨⟨true,80⟩,⟨false,18⟩⟩], [
        ⟨⟨false,1934338330493⟩,⟨false,1934834495128⟩⟩,
        ⟨⟨true,177414040820⟩,⟨true,177248708021⟩⟩,
        ⟨⟨false,16760784151⟩,⟨false,16788123933⟩⟩, ⟨⟨true,1632577483⟩,⟨true,1628746105⟩⟩,
        ⟨⟨false,161977104⟩,⟨false,162479227⟩⟩, ⟨⟨true,16486226⟩,⟨true,16422484⟩⟩,
        ⟨⟨false,1691880⟩,⟨false,1699875⟩⟩, ⟨⟨true,177641⟩,⟨true,176597⟩⟩,
        ⟨⟨false,18606⟩,⟨false,18803⟩⟩, ⟨⟨true,2048⟩,⟨true,1939⟩⟩,
        ⟨⟨false,168⟩,⟨false,266⟩⟩, ⟨⟨true,80⟩,⟨false,18⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2465953951612⟩,⟨false,2466532912440⟩⟩, [
        ⟨⟨false,2457010524418⟩,⟨false,2457596089162⟩⟩,
        ⟨⟨true,200882523264⟩,⟨true,200680326124⟩⟩,
        ⟨⟨false,17823753108⟩,⟨false,17854532702⟩⟩, ⟨⟨true,1680179874⟩,⟨true,1676096654⟩⟩,
        ⟨⟨false,163897979⟩,⟨false,164416430⟩⟩, ⟨⟨true,16539589⟩,⟨true,16474882⟩⟩,
        ⟨⟨false,1689822⟩,⟨false,1697906⟩⟩, ⟨⟨true,177058⟩,⟨true,175968⟩⟩,
        ⟨⟨false,18499⟩,⟨false,18745⟩⟩, ⟨⟨true,2068⟩,⟨true,1912⟩⟩,
        ⟨⟨false,150⟩,⟨false,296⟩⟩, ⟨⟨true,112⟩,⟨false,34⟩⟩], [
        ⟨⟨false,2465953951612⟩,⟨false,2466532912440⟩⟩,
        ⟨⟨true,201723699134⟩,⟨true,201521421862⟩⟩,
        ⟨⟨false,17906006805⟩,⟨false,17936860321⟩⟩, ⟨⟨true,1688462639⟩,⟨true,1684365312⟩⟩,
        ⟨⟨false,164746170⟩,⟨false,165266769⟩⟩, ⟨⟨true,16628240⟩,⟨true,16563242⟩⟩,
        ⟨⟨false,1699146⟩,⟨false,1707254⟩⟩, ⟨⟨true,178051⟩,⟨true,176955⟩⟩,
        ⟨⟨false,18606⟩,⟨false,18851⟩⟩, ⟨⟨true,2080⟩,⟨true,1923⟩⟩,
        ⟨⟨false,152⟩,⟨false,298⟩⟩, ⟨⟨true,112⟩,⟨false,34⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2812691066647⟩,⟨false,2813302348954⟩⟩, [
        ⟨⟨false,2803687958545⟩,⟨false,2804306010079⟩⟩,
        ⟨⟨true,206623114074⟩,⟨true,206398563170⟩⟩,
        ⟨⟨false,17942465886⟩,⟨false,17974179478⟩⟩, ⟨⟨true,1682943574⟩,⟨true,1678827016⟩⟩,
        ⟨⟨false,163964417⟩,⟨false,164484053⟩⟩, ⟨⟨true,16541327⟩,⟨true,16476541⟩⟩,
        ⟨⟨false,1689845⟩,⟨false,1697977⟩⟩, ⟨⟨true,177090⟩,⟨true,175952⟩⟩,
        ⟨⟨false,18483⟩,⟨false,18777⟩⟩, ⟨⟨true,2100⟩,⟨true,1896⟩⟩,
        ⟨⟨false,134⟩,⟨false,328⟩⟩, ⟨⟨true,144⟩,⟨false,50⟩⟩], [
        ⟨⟨false,2812691066647⟩,⟨false,2813302348954⟩⟩,
        ⟨⟨true,207465665146⟩,⟨true,207241031146⟩⟩,
        ⟨⟨false,18024752979⟩,⟨false,18056540740⟩⟩, ⟨⟨true,1691227193⟩,⟨true,1687096518⟩⟩,
        ⟨⟨false,164812629⟩,⟨false,165334417⟩⟩, ⟨⟨true,16629979⟩,⟨true,16564903⟩⟩,
        ⟨⟨false,1699169⟩,⟨false,1707325⟩⟩, ⟨⟨true,178083⟩,⟨true,176939⟩⟩,
        ⟨⟨false,18590⟩,⟨false,18883⟩⟩, ⟨⟨true,2112⟩,⟨true,1907⟩⟩,
        ⟨⟨false,136⟩,⟨false,330⟩⟩, ⟨⟨true,144⟩,⟨false,50⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,3032218423406⟩,⟨false,3032850990108⟩⟩, [
        ⟨⟨false,3023189365900⟩,⟨false,3023828818516⟩⟩,
        ⟨⟨true,203815377964⟩,⟨true,203576947861⟩⟩,
        ⟨⟨false,17994046184⟩,⟨false,18026151193⟩⟩, ⟨⟨true,1681861620⟩,⟨true,1677732484⟩⟩,
        ⟨⟨false,163988787⟩,⟨false,164508868⟩⟩, ⟨⟨true,16540772⟩,⟨true,16475930⟩⟩,
        ⟨⟨false,1689840⟩,⟨false,1698020⟩⟩, ⟨⟨true,177106⟩,⟨true,175920⟩⟩,
        ⟨⟨false,18467⟩,⟨false,18809⟩⟩, ⟨⟨true,2116⟩,⟨true,1864⟩⟩,
        ⟨⟨false,118⟩,⟨false,360⟩⟩, ⟨⟨true,160⟩,⟨false,82⟩⟩], [
        ⟨⟨false,3032218423406⟩,⟨false,3032850990108⟩⟩,
        ⟨⟨true,204657383212⟩,⟨true,204418873281⟩⟩,
        ⟨⟨false,18076345538⟩,⟨false,18108524787⟩⟩, ⟨⟨true,1690144950⟩,⟨true,1686001692⟩⟩,
        ⟨⟨false,164837007⟩,⟨false,165359238⟩⟩, ⟨⟨true,16629424⟩,⟨true,16564292⟩⟩,
        ⟨⟨false,1699164⟩,⟨false,1707368⟩⟩, ⟨⟨true,178099⟩,⟨true,176907⟩⟩,
        ⟨⟨false,18574⟩,⟨false,18915⟩⟩, ⟨⟨true,2128⟩,⟨true,1875⟩⟩,
        ⟨⟨false,120⟩,⟨false,362⟩⟩, ⟨⟨true,160⟩,⟨false,82⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩,
        ⟨⟨true,144⟩,⟨false,96⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,3167133408444⟩,⟨false,3167790024548⟩⟩, [
        ⟨⟨false,3157978360087⟩,⟨false,3158642168498⟩⟩,
        ⟨⟨true,198110570412⟩,⟨true,197863262017⟩⟩,
        ⟨⟨false,18245249144⟩,⟨false,18278027651⟩⟩, ⟨⟨true,1670392115⟩,⟨true,1666216374⟩⟩,
        ⟨⟨false,164529512⟩,⟨false,165052739⟩⟩, ⟨⟨true,16514580⟩,⟨true,16449505⟩⟩,
        ⟨⟨false,1691118⟩,⟨false,1699356⟩⟩, ⟨⟨true,177064⟩,⟨true,175830⟩⟩,
        ⟨⟨false,18451⟩,⟨false,18841⟩⟩, ⟨⟨true,2132⟩,⟨true,1832⟩⟩,
        ⟨⟨false,102⟩,⟨false,392⟩⟩, ⟨⟨true,176⟩,⟨false,114⟩⟩], [
        ⟨⟨false,3167133408444⟩,⟨false,3167790024548⟩⟩,
        ⟨⟨true,198946821908⟩,⟨true,198699441822⟩⟩,
        ⟨⟨false,18327819891⟩,⟨false,18360672477⟩⟩, ⟨⟨true,1678662302⟩,⟨true,1674472403⟩⟩,
        ⟨⟨false,165378386⟩,⟨false,165903765⟩⟩, ⟨⟨true,16603199⟩,⟨true,16537834⟩⟩,
        ⟨⟨false,1700442⟩,⟨false,1708705⟩⟩, ⟨⟨true,178057⟩,⟨true,176817⟩⟩,
        ⟨⟨false,18558⟩,⟨false,18947⟩⟩, ⟨⟨true,2144⟩,⟨true,1843⟩⟩,
        ⟨⟨false,104⟩,⟨false,394⟩⟩, ⟨⟨true,176⟩,⟨false,114⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩,
        ⟨⟨true,160⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,3247621467697⟩,⟨false,3248299084581⟩⟩, [
        ⟨⟨false,3238254595534⟩,⟨false,3238939701957⟩⟩,
        ⟨⟨true,192327972931⟩,⟨true,192074861370⟩⟩,
        ⟨⟨false,18667635578⟩,⟨false,18701165531⟩⟩, ⟨⟨true,1639112628⟩,⟨true,1634860019⟩⟩,
        ⟨⟨false,166876448⟩,⟨false,167407488⟩⟩, ⟨⟨true,16336290⟩,⟨true,16270412⟩⟩,
        ⟨⟨false,1704808⟩,⟨false,1713152⟩⟩, ⟨⟨true,176022⟩,⟨true,174735⟩⟩,
        ⟨⟨false,18511⟩,⟨false,18949⟩⟩, ⟨⟨true,2147⟩,⟨true,1799⟩⟩, ⟨⟨false,86⟩,⟨false,424⟩⟩,
        ⟨⟨true,192⟩,⟨false,146⟩⟩], [
        ⟨⟨false,3247621467697⟩,⟨false,3248299084581⟩⟩,
        ⟨⟨true,193148538773⟩,⟨true,192895364210⟩⟩,
        ⟨⟨false,18751383466⟩,⟨false,18784987492⟩⟩, ⟨⟨true,1647293370⟩,⟨true,1643026534⟩⟩,
        ⟨⟨false,167732194⟩,⟨false,168265404⟩⟩, ⟨⟨true,16424376⟩,⟨true,16358204⟩⟩,
        ⟨⟨false,1714175⟩,⟨false,1722545⟩⟩, ⟨⟨true,177012⟩,⟨true,175719⟩⟩,
        ⟨⟨false,18618⟩,⟨false,19055⟩⟩, ⟨⟨true,2159⟩,⟨true,1810⟩⟩, ⟨⟨false,88⟩,⟨false,426⟩⟩,
        ⟨⟨true,192⟩,⟨false,146⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩, ⟨⟨true,176⟩,⟨false,160⟩⟩,
        ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,3294233967873⟩,⟨false,3294927663447⟩⟩, [
        ⟨⟨false,3284623667146⟩,⟨false,3285325065275⟩⟩,
        ⟨⟨true,187602298561⟩,⟨true,187345353258⟩⟩,
        ⟨⟨false,19152632862⟩,⟨false,19186839992⟩⟩, ⟨⟨true,1588984617⟩,⟨true,1584635522⟩⟩,
        ⟨⟨false,172093707⟩,⟨false,172637385⟩⟩, ⟨⟨true,15789630⟩,⟨true,15722057⟩⟩,
        ⟨⟨false,1762454⟩,⟨false,1771038⟩⟩, ⟨⟨true,169923⟩,⟨true,168567⟩⟩,
        ⟨⟨false,19141⟩,⟨false,19630⟩⟩, ⟨⟨true,2100⟩,⟨true,1704⟩⟩, ⟨⟨false,71⟩,⟨false,457⟩⟩,
        ⟨⟨true,208⟩,⟨false,178⟩⟩], [
        ⟨⟨false,3294233967873⟩,⟨false,3294927663447⟩⟩,
        ⟨⟨true,188397704731⟩,⟨true,188140702407⟩⟩,
        ⟨⟨false,19238999452⟩,⟨false,19273281298⟩⟩, ⟨⟨true,1596890927⟩,⟨true,1592527432⟩⟩,
        ⟨⟨false,172978401⟩,⟨false,173524284⟩⟩, ⟨⟨true,15874646⟩,⟨true,15806772⟩⟩,
        ⟨⟨false,1772149⟩,⟨false,1780762⟩⟩, ⟨⟨true,170880⟩,⟨true,169515⟩⟩,
        ⟨⟨false,19252⟩,⟨false,19742⟩⟩, ⟨⟨true,2112⟩,⟨true,1715⟩⟩, ⟨⟨false,73⟩,⟨false,459⟩⟩,
        ⟨⟨true,208⟩,⟨false,178⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩, ⟨⟨true,192⟩,⟨false,192⟩⟩,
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
    ⟨true, ⟨⟨false,3058437534457⟩,⟨false,3059730783136⟩⟩, [
        ⟨⟨false,3041232410529⟩,⟨false,3042533276540⟩⟩,
        ⟨⟨true,322222708997⟩,⟨true,321865013518⟩⟩,
        ⟨⟨false,34271919348⟩,⟨false,34334940009⟩⟩, ⟨⟨true,3680297245⟩,⟨true,3670714849⟩⟩,
        ⟨⟨false,395370840⟩,⟨false,396725623⟩⟩, ⟨⟨true,42997483⟩,⟨true,42813885⟩⟩,
        ⟨⟨false,4659799⟩,⟨false,4684035⟩⟩, ⟨⟨true,512748⟩,⟨true,509587⟩⟩,
        ⟨⟨false,55963⟩,⟨false,56399⟩⟩, ⟨⟨true,6244⟩,⟨true,6157⟩⟩,
        ⟨⟨false,661⟩,⟨false,714⟩⟩, ⟨⟨true,102⟩,⟨true,52⟩⟩], [
        ⟨⟨false,3058437534457⟩,⟨false,3059730783136⟩⟩,
        ⟨⟨true,324066138835⟩,⟨true,323707835647⟩⟩,
        ⟨⟨false,34470414902⟩,⟨false,34533662688⟩⟩, ⟨⟨true,3701835600⟩,⟨true,3692210185⟩⟩,
        ⟨⟨false,397710434⟩,⟨false,399072011⟩⟩, ⟨⟨true,43254334⟩,⟨true,43069753⟩⟩,
        ⟨⟨false,4687909⟩,⟨false,4712279⟩⟩, ⟨⟨true,515871⟩,⟨true,512683⟩⟩,
        ⟨⟨false,56309⟩,⟨false,56746⟩⟩, ⟨⟨true,6284⟩,⟨true,6194⟩⟩,
        ⟨⟨false,661⟩,⟨false,718⟩⟩, ⟨⟨true,102⟩,⟨true,53⟩⟩, ⟨⟨true,13⟩,⟨false,37⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,4669637317397⟩,⟨false,4671497345089⟩⟩, [
        ⟨⟨false,4647631234495⟩,⟨false,4649502654369⟩⟩,
        ⟨⟨true,445660633775⟩,⟨true,445142097036⟩⟩,
        ⟨⟨false,43843947307⟩,⟨false,43929298025⟩⟩, ⟨⟨true,4434359914⟩,⟨true,4422193168⟩⟩,
        ⟨⟨false,454975903⟩,⟨false,456606300⟩⟩, ⟨⟨true,47798134⟩,⟨true,47586409⟩⟩,
        ⟨⟨false,5045220⟩,⟨false,5072279⟩⟩, ⟨⟨true,544411⟩,⟨true,540939⟩⟩,
        ⟨⟨false,58515⟩,⟨false,59017⟩⟩, ⟨⟨true,6483⟩,⟨true,6346⟩⟩,
        ⟨⟨false,657⟩,⟨false,759⟩⟩, ⟨⟨true,134⟩,⟨true,36⟩⟩], [
        ⟨⟨false,4669637317397⟩,⟨false,4671497345089⟩⟩,
        ⟨⟨true,447881109498⟩,⟨true,447361841155⟩⟩,
        ⟨⟨false,44072340022⟩,⟨false,44157963150⟩⟩, ⟨⟨true,4458298823⟩,⟨true,4446082416⟩⟩,
        ⟨⟨false,457508840⟩,⟨false,459146826⟩⟩, ⟨⟨true,48070812⟩,⟨true,47858014⟩⟩,
        ⟨⟨false,5074622⟩,⟨false,5101821⟩⟩, ⟨⟨true,547640⟩,⟨true,544144⟩⟩,
        ⟨⟨false,58869⟩,⟨false,59371⟩⟩, ⟨⟨true,6523⟩,⟨true,6383⟩⟩,
        ⟨⟨false,657⟩,⟨false,763⟩⟩, ⟨⟨true,134⟩,⟨true,37⟩⟩, ⟨⟨true,29⟩,⟨false,69⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,5490788733053⟩,⟨false,5492879862860⟩⟩, [
        ⟨⟨false,5467830325153⟩,⟨false,5469934181554⟩⟩,
        ⟨⟨true,484588342891⟩,⟨true,483998525207⟩⟩,
        ⟨⟨false,45742658560⟩,⟨false,45834760203⟩⟩, ⟨⟨true,4530195921⟩,⟨true,4517510690⟩⟩,
        ⟨⟨false,459872007⟩,⟨false,461539101⟩⟩, ⟨⟨true,48057016⟩,⟨true,47842764⟩⟩,
        ⟨⟨false,5058844⟩,⟨false,5086100⟩⟩, ⟨⟨true,545180⟩,⟨true,541651⟩⟩,
        ⟨⟨false,58534⟩,⟨false,59085⟩⟩, ⟨⟨true,6515⟩,⟨true,6330⟩⟩,
        ⟨⟨false,641⟩,⟨false,791⟩⟩, ⟨⟨true,166⟩,⟨true,20⟩⟩], [
        ⟨⟨false,5490788733053⟩,⟨false,5492879862860⟩⟩,
        ⟨⟨true,486856652085⟩,⟨true,486266076898⟩⟩,
        ⟨⟨false,45973506995⟩,⟨false,46065887475⟩⟩, ⟨⟨true,4554264044⟩,⟨true,4541528528⟩⟩,
        ⟨⟨false,462411783⟩,⟨false,464086519⟩⟩, ⟨⟨true,48330066⟩,⟨true,48114739⟩⟩,
        ⟨⟨false,5088265⟩,⟨false,5115664⟩⟩, ⟨⟨true,548410⟩,⟨true,544857⟩⟩,
        ⟨⟨false,58888⟩,⟨false,59439⟩⟩, ⟨⟨true,6555⟩,⟨true,6367⟩⟩,
        ⟨⟨false,641⟩,⟨false,795⟩⟩, ⟨⟨true,166⟩,⟨true,21⟩⟩, ⟨⟨true,45⟩,⟨false,101⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,5895663846445⟩,⟨false,5897840741889⟩⟩, [
        ⟨⟨false,5872626799080⟩,⟨false,5874816625985⟩⟩,
        ⟨⟨true,491799440788⟩,⟨true,491178108496⟩⟩,
        ⟨⟨false,45899033907⟩,⟨false,45992485519⟩⟩, ⟨⟨true,4533985744⟩,⟨true,4521250738⟩⟩,
        ⟨⟨false,459966249⟩,⟨false,461635145⟩⟩, ⟨⟨true,48059555⟩,⟨true,47845202⟩⟩,
        ⟨⟨false,5058891⟩,⟨false,5086195⟩⟩, ⟨⟨true,545212⟩,⟨true,541635⟩⟩,
        ⟨⟨false,58518⟩,⟨false,59117⟩⟩, ⟨⟨true,6547⟩,⟨true,6314⟩⟩,
        ⟨⟨false,625⟩,⟨false,823⟩⟩, ⟨⟨true,198⟩,⟨true,4⟩⟩], [
        ⟨⟨false,5895663846445⟩,⟨false,5897840741889⟩⟩,
        ⟨⟨true,494069635178⟩,⟨true,493447540523⟩⟩,
        ⟨⟨false,46129929729⟩,⟨false,46223660561⟩⟩, ⟨⟨true,4558055120⟩,⟨true,4545269813⟩⟩,
        ⟨⟨false,462506059⟩,⟨false,464182596⟩⟩, ⟨⟨true,48332606⟩,⟨true,48117179⟩⟩,
        ⟨⟨false,5088312⟩,⟨false,5115759⟩⟩, ⟨⟨true,548442⟩,⟨true,544841⟩⟩,
        ⟨⟨false,58872⟩,⟨false,59471⟩⟩, ⟨⟨true,6587⟩,⟨true,6351⟩⟩,
        ⟨⟨false,625⟩,⟨false,827⟩⟩, ⟨⟨true,198⟩,⟨true,5⟩⟩, ⟨⟨true,61⟩,⟨false,133⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,6088783521957⟩,⟨false,6091002516545⟩⟩, [
        ⟨⟨false,6065725138162⟩,⟨false,6067957182043⟩⟩,
        ⟨⟨true,489463617922⟩,⟨true,488828136919⟩⟩,
        ⟨⟨false,45941409759⟩,⟨false,46035209690⟩⟩, ⟨⟨true,4533099977⟩,⟨true,4520354156⟩⟩,
        ⟨⟨false,459986232⟩,⟨false,461655509⟩⟩, ⟨⟨true,48059103⟩,⟨true,47844695⟩⟩,
        ⟨⟨false,5058883⟩,⟨false,5086235⟩⟩, ⟨⟨true,545229⟩,⟨true,541604⟩⟩,
        ⟨⟨false,58502⟩,⟨false,59149⟩⟩, ⟨⟨true,6564⟩,⟨true,6283⟩⟩,
        ⟨⟨false,609⟩,⟨false,855⟩⟩, ⟨⟨true,215⟩,⟨false,27⟩⟩], [
        ⟨⟨false,6088783521957⟩,⟨false,6091002516545⟩⟩,
        ⟨⟨true,491733365338⟩,⟨true,491097124635⟩⟩,
        ⟨⟨false,46172315666⟩,⟨false,46266394824⟩⟩, ⟨⟨true,4557169113⟩,⟨true,4544372990⟩⟩,
        ⟨⟨false,462526048⟩,⟨false,464202966⟩⟩, ⟨⟨true,48332153⟩,⟨true,48116672⟩⟩,
        ⟨⟨false,5088304⟩,⟨false,5115799⟩⟩, ⟨⟨true,548459⟩,⟨true,544810⟩⟩,
        ⟨⟨false,58856⟩,⟨false,59503⟩⟩, ⟨⟨true,6604⟩,⟨true,6320⟩⟩,
        ⟨⟨false,609⟩,⟨false,859⟩⟩, ⟨⟨true,215⟩,⟨false,26⟩⟩, ⟨⟨true,77⟩,⟨false,165⟩⟩,
        ⟨⟨true,145⟩,⟨false,95⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,6177895230528⟩,⟨false,6180142882184⟩⟩, [
        ⟨⟨false,6154753719146⟩,⟨false,6157014653395⟩⟩,
        ⟨⟨true,485700378801⟩,⟨true,485058366029⟩⟩,
        ⟨⟨false,46107085176⟩,⟨false,46201398184⟩⟩, ⟨⟨true,4525522450⟩,⟨true,4512743888⟩⟩,
        ⟨⟨false,460344780⟩,⟨false,462016243⟩⟩, ⟨⟨true,48041639⟩,⟨true,47827062⟩⟩,
        ⟨⟨false,5059734⟩,⟨false,5087138⟩⟩, ⟨⟨true,545207⟩,⟨true,541533⟩⟩,
        ⟨⟨false,58486⟩,⟨false,59181⟩⟩, ⟨⟨true,6580⟩,⟨true,6251⟩⟩,
        ⟨⟨false,593⟩,⟨false,887⟩⟩, ⟨⟨true,231⟩,⟨false,59⟩⟩], [
        ⟨⟨false,6177895230528⟩,⟨false,6180142882184⟩⟩,
        ⟨⟨true,487966324595⟩,⟨true,487323557102⟩⟩,
        ⟨⟨false,46338171061⟩,⟨false,46432763200⟩⟩, ⟨⟨true,4549582817⟩,⟨true,4536753934⟩⟩,
        ⟨⟨false,462885035⟩,⟨false,464564136⟩⟩, ⟨⟨true,48314669⟩,⟨true,48099018⟩⟩,
        ⟨⟨false,5089157⟩,⟨false,5116703⟩⟩, ⟨⟨true,548437⟩,⟨true,544739⟩⟩,
        ⟨⟨false,58840⟩,⟨false,59535⟩⟩, ⟨⟨true,6620⟩,⟨true,6288⟩⟩,
        ⟨⟨false,593⟩,⟨false,891⟩⟩, ⟨⟨true,231⟩,⟨false,58⟩⟩, ⟨⟨true,93⟩,⟨false,197⟩⟩,
        ⟨⟨true,161⟩,⟨false,127⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,6217675385291⟩,⟨false,6219940026394⟩⟩, [
        ⟨⟨false,6194427208376⟩,⟨false,6196705296444⟩⟩,
        ⟨⟨true,482816048503⟩,⟨true,482170912216⟩⟩,
        ⟨⟨false,46319737404⟩,⟨false,46414475105⟩⟩, ⟨⟨true,4509622127⟩,⟨true,4496798936⟩⟩,
        ⟨⟨false,461550068⟩,⟨false,463225843⟩⟩, ⟨⟨true,47949093⟩,⟨true,47734060⟩⟩,
        ⟨⟨false,5066911⟩,⟨false,5094398⟩⟩, ⟨⟨true,544666⟩,⟨true,540940⟩⟩,
        ⟨⟨false,58506⟩,⟨false,59249⟩⟩, ⟨⟨true,6596⟩,⟨true,6219⟩⟩,
        ⟨⟨false,577⟩,⟨false,919⟩⟩, ⟨⟨true,247⟩,⟨false,91⟩⟩], [
        ⟨⟨false,6217675385291⟩,⟨false,6219940026394⟩⟩,
        ⟨⟨true,485074018951⟩,⟨true,484428132793⟩⟩,
        ⟨⟨false,46551427851⟩,⟨false,46646444806⟩⟩, ⟨⟨true,4533636055⟩,⟨true,4520762507⟩⟩,
        ⟨⟨false,464093936⟩,⟨false,465777351⟩⟩, ⟨⟨true,48221840⟩,⟨true,48005732⟩⟩,
        ⟨⟨false,5096356⟩,⟨false,5123983⟩⟩, ⟨⟨true,547894⟩,⟨true,544143⟩⟩,
        ⟨⟨false,58860⟩,⟨false,59603⟩⟩, ⟨⟨true,6636⟩,⟨true,6256⟩⟩,
        ⟨⟨false,577⟩,⟨false,923⟩⟩, ⟨⟨true,247⟩,⟨false,90⟩⟩, ⟨⟨true,109⟩,⟨false,229⟩⟩,
        ⟨⟨true,177⟩,⟨false,159⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,6234855320212⟩,⟨false,6237129143845⟩⟩, [
        ⟨⟨false,6211514818653⟩,⟨false,6213802172387⟩⟩,
        ⟨⟨true,481049521883⟩,⟨true,480402678424⟩⟩,
        ⟨⟨false,46503651849⟩,⟨false,46598671469⟩⟩, ⟨⟨true,4490338166⟩,⟨true,4477473145⟩⟩,
        ⟨⟨false,463586507⟩,⟨false,465267909⟩⟩, ⟨⟨true,47732535⟩,⟨true,47516759⟩⟩,
        ⟨⟨false,5090080⟩,⟨false,5117700⟩⟩, ⟨⟨true,542191⟩,⟨true,538405⟩⟩,
        ⟨⟨false,58753⟩,⟨false,59545⟩⟩, ⟨⟨true,6592⟩,⟨true,6167⟩⟩,
        ⟨⟨false,561⟩,⟨false,951⟩⟩, ⟨⟨true,263⟩,⟨false,123⟩⟩], [
        ⟨⟨false,6234855320212⟩,⟨false,6237129143845⟩⟩,
        ⟨⟨true,483297810940⟩,⟨true,482650221187⟩⟩,
        ⟨⟨false,46736364632⟩,⟨false,46831663900⟩⟩, ⟨⟨true,4514243362⟩,⟨true,4501327888⟩⟩,
        ⟨⟨false,466142019⟩,⟨false,467831078⟩⟩, ⟨⟨true,48004026⟩,⟨true,47787172⟩⟩,
        ⟨⟨false,5119661⟩,⟨false,5147421⟩⟩, ⟨⟨true,545405⟩,⟨true,541593⟩⟩,
        ⟨⟨false,59108⟩,⟨false,59901⟩⟩, ⟨⟨true,6632⟩,⟨true,6201⟩⟩,
        ⟨⟨false,561⟩,⟨false,955⟩⟩, ⟨⟨true,263⟩,⟨false,122⟩⟩, ⟨⟨true,125⟩,⟨false,261⟩⟩,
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
        (hz : (⟨⟨true,792917039262⟩,⟨true,782344812071⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 2 bands d0 d1 θ :=
    enclose (p := 2) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,792917039262⟩,⟨true,782344812071⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA112) (ab := accB112)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z14B1
