import Discharge.CalEarly.P2Z31D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z31B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P2Z31D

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

private def midA : Iv := ⟨⟨false,14665952812720⟩,⟨false,14668031887682⟩⟩
private def halfA : Iv := ⟨⟨false,3796104904329⟩,⟨false,3796152826150⟩⟩
private def midB : Iv := ⟨⟨false,22470512540817⟩,⟨false,22472707642287⟩⟩
private def halfB : Iv := ⟨⟨false,4008454823763⟩,⟨false,4008522928461⟩⟩
private def midDiff : Iv := ⟨⟨true,7804675754608⟩,⟨true,7804559728093⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3887051859974⟩,⟨true,3886992209175⟩⟩,
    ⟨⟨false,129399580854⟩,⟨false,129400010278⟩⟩, ⟨⟨false,817490512⟩,⟨false,817588555⟩⟩,
    ⟨⟨true,15729047⟩,⟨true,15728020⟩⟩, ⟨⟨true,772815⟩,⟨true,772746⟩⟩,
    ⟨⟨false,15009⟩,⟨false,15015⟩⟩, ⟨⟨false,812⟩,⟨false,816⟩⟩, ⟨⟨true,10⟩,⟨true,8⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3886990679700⟩,⟨false,3887053421931⟩⟩,
    ⟨⟨false,131951211144⟩,⟨false,131952206640⟩⟩, ⟨⟨false,1170195633⟩,⟨false,1170293472⟩⟩,
    ⟨⟨true,13625137⟩,⟨true,13625000⟩⟩, ⟨⟨true,1038725⟩,⟨true,1038627⟩⟩,
    ⟨⟨false,10970⟩,⟨false,10975⟩⟩, ⟨⟨false,1341⟩,⟨false,1345⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1152425667280⟩,⟨false,1152751923940⟩⟩, [
        ⟨⟨false,1146240962119⟩,⟨false,1146570874699⟩⟩,
        ⟨⟨true,118574974809⟩,⟨true,118470381801⟩⟩,
        ⟨⟨false,12322321664⟩,⟨false,12341082802⟩⟩, ⟨⟨true,1292416137⟩,⟨true,1289570327⟩⟩,
        ⟨⟨false,135760061⟩,⟨false,136158642⟩⟩, ⟨⟨true,14426935⟩,⟨true,14373579⟩⟩,
        ⟨⟨false,1530039⟩,⟨false,1537001⟩⟩, ⟨⟨true,164608⟩,⟨true,163693⟩⟩,
        ⟨⟨false,17584⟩,⟨false,17729⟩⟩, ⟨⟨true,1938⟩,⟨true,1877⟩⟩,
        ⟨⟨false,180⟩,⟨false,232⟩⟩, ⟨⟨true,49⟩,⟨false,2⟩⟩], [
        ⟨⟨false,1152425667280⟩,⟨false,1152751923940⟩⟩,
        ⟨⟨true,119222306168⟩,⟨true,119117650058⟩⟩,
        ⟨⟨false,12390465127⟩,⟨false,12409282715⟩⟩, ⟨⟨true,1299642596⟩,⟨true,1296785227⟩⟩,
        ⟨⟨false,136528106⟩,⟨false,136928537⟩⟩, ⟨⟨true,14509381⟩,⟨true,14455761⟩⟩,
        ⟨⟨false,1538875⟩,⟨false,1545873⟩⟩, ⟨⟨true,165567⟩,⟨true,164646⟩⟩,
        ⟨⟨false,17686⟩,⟨false,17832⟩⟩, ⟨⟨true,1949⟩,⟨true,1890⟩⟩,
        ⟨⟨false,182⟩,⟨false,233⟩⟩, ⟨⟨true,49⟩,⟨false,2⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1948280282948⟩,⟨false,1948781191460⟩⟩, [
        ⟨⟨false,1939854464728⟩,⟨false,1940361136573⟩⟩,
        ⟨⟨true,177827584002⟩,⟨true,177660599227⟩⟩,
        ⟨⟨false,16791436268⟩,⟨false,16818984384⟩⟩, ⟨⟨true,1634816743⟩,⟨true,1630961228⟩⟩,
        ⟨⟨false,162124694⟩,⟨false,162629501⟩⟩, ⟨⟨true,16494351⟩,⟨true,16430319⟩⟩,
        ⟨⟨false,1691972⟩,⟨false,1700000⟩⟩, ⟨⟨true,177581⟩,⟨true,176537⟩⟩,
        ⟨⟨false,18593⟩,⟨false,18791⟩⟩, ⟨⟨true,2047⟩,⟨true,1935⟩⟩,
        ⟨⟨false,166⟩,⟨false,266⟩⟩, ⟨⟨true,81⟩,⟨false,18⟩⟩], [
        ⟨⟨false,1948280282948⟩,⟨false,1948781191460⟩⟩,
        ⟨⟨true,178646126854⟩,⟨true,178479067580⟩⟩,
        ⟨⟨false,16872801347⟩,⟨false,16900421058⟩⟩, ⟨⟨true,1643077038⟩,⟨true,1639207597⟩⟩,
        ⟨⟨false,162973958⟩,⟨false,163480901⟩⟩, ⟨⟨true,16583280⟩,⟨true,16518948⟩⟩,
        ⟨⟨false,1701321⟩,⟨false,1709390⟩⟩, ⟨⟨true,178584⟩,⟨true,177531⟩⟩,
        ⟨⟨false,18696⟩,⟨false,18896⟩⟩, ⟨⟨true,2058⟩,⟨true,1949⟩⟩,
        ⟨⟨false,168⟩,⟨false,267⟩⟩, ⟨⟨true,81⟩,⟨false,18⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2481792073127⟩,⟨false,2482376415871⟩⟩, [
        ⟨⟨false,2472791632173⟩,⟨false,2473382644782⟩⟩,
        ⟨⟨true,202173813640⟩,⟨true,201969623925⟩⟩,
        ⟨⟨false,17937315149⟩,⟨false,17968395491⟩⟩, ⟨⟨true,1690686296⟩,⟨true,1686563778⟩⟩,
        ⟨⟨false,164890615⟩,⟨false,165413947⟩⟩, ⟨⟨true,16636091⟩,⟨true,16570800⟩⟩,
        ⟨⟨false,1699217⟩,⟨false,1707359⟩⟩, ⟨⟨true,177989⟩,⟨true,176895⟩⟩,
        ⟨⟨false,18593⟩,⟨false,18839⟩⟩, ⟨⟨true,2079⟩,⟨true,1919⟩⟩,
        ⟨⟨false,150⟩,⟨false,298⟩⟩, ⟨⟨true,113⟩,⟨false,34⟩⟩], [
        ⟨⟨false,2481792073127⟩,⟨false,2482376415871⟩⟩,
        ⟨⟨true,203020245176⟩,⟨true,202815974858⟩⟩,
        ⟨⟨false,18020067241⟩,⟨false,18051222155⟩⟩, ⟨⟨true,1699017345⟩,⟨true,1694880603⟩⟩,
        ⟨⟨false,165743523⟩,⟨false,166269009⟩⟩, ⟨⟨true,16725212⟩,⟨true,16659623⟩⟩,
        ⟨⟨false,1708576⟩,⟨false,1716760⟩⟩, ⟨⟨true,178993⟩,⟨true,177889⟩⟩,
        ⟨⟨false,18696⟩,⟨false,18944⟩⟩, ⟨⟨true,2090⟩,⟨true,1933⟩⟩,
        ⟨⟨false,152⟩,⟨false,299⟩⟩, ⟨⟨true,113⟩,⟨false,34⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2828963305345⟩,⟨false,2829580250517⟩⟩, [
        ⟨⟨false,2819903360243⟩,⟨false,2820527140910⟩⟩,
        ⟨⟨true,207906338541⟩,⟨true,207679683987⟩⟩,
        ⟨⟨false,18055673186⟩,⟨false,18087689543⟩⟩, ⟨⟨true,1693437619⟩,⟨true,1689281760⟩⟩,
        ⟨⟨false,164956649⟩,⟨false,165481165⟩⟩, ⟨⟨true,16637814⟩,⟨true,16572447⟩⟩,
        ⟨⟨false,1699240⟩,⟨false,1707430⟩⟩, ⟨⟨true,178021⟩,⟨true,176879⟩⟩,
        ⟨⟨false,18577⟩,⟨false,18871⟩⟩, ⟨⟨true,2111⟩,⟨true,1903⟩⟩,
        ⟨⟨false,134⟩,⟨false,330⟩⟩, ⟨⟨true,145⟩,⟨false,50⟩⟩], [
        ⟨⟨false,2828963305345⟩,⟨false,2829580250517⟩⟩,
        ⟨⟨true,208754139087⟩,⟨true,208527400966⟩⟩,
        ⟨⟨false,18138458477⟩,⟨false,18170549647⟩⟩, ⟨⟨true,1701769515⟩,⟨true,1697599421⟩⟩,
        ⟨⟨false,165809578⟩,⟨false,166336251⟩⟩, ⟨⟨true,16726936⟩,⟨true,16661270⟩⟩,
        ⟨⟨false,1708599⟩,⟨false,1716831⟩⟩, ⟨⟨true,179025⟩,⟨true,177873⟩⟩,
        ⟨⟨false,18680⟩,⟨false,18976⟩⟩, ⟨⟨true,2122⟩,⟨true,1917⟩⟩,
        ⟨⟨false,136⟩,⟨false,331⟩⟩, ⟨⟨true,145⟩,⟨false,50⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,3048253175559⟩,⟨false,3048891539736⟩⟩, [
        ⟨⟨false,3039167174983⟩,⟨false,3039812492495⟩⟩,
        ⟨⟨true,205091348162⟩,⟨true,204850780576⟩⟩,
        ⟨⟨false,18107463692⟩,⟨false,18139872907⟩⟩, ⟨⟨true,1692349368⟩,⟨true,1688180869⟩⟩,
        ⟨⟨false,164981205⟩,⟨false,165506170⟩⟩, ⟨⟨true,16637253⟩,⟨true,16571830⟩⟩,
        ⟨⟨false,1699235⟩,⟨false,1707473⟩⟩, ⟨⟨true,178037⟩,⟨true,176847⟩⟩,
        ⟨⟨false,18561⟩,⟨false,18903⟩⟩, ⟨⟨true,2127⟩,⟨true,1871⟩⟩,
        ⟨⟨false,118⟩,⟨false,362⟩⟩, ⟨⟨true,161⟩,⟨false,82⟩⟩], [
        ⟨⟨false,3048253175559⟩,⟨false,3048891539736⟩⟩,
        ⟨⟨true,205938599708⟩,⟨true,205697951841⟩⟩,
        ⟨⟨false,18190261339⟩,⟨false,18222745436⟩⟩, ⟨⟨true,1700680973⟩,⟨true,1696498235⟩⟩,
        ⟨⟨false,165834140⟩,⟨false,166361263⟩⟩, ⟨⟨true,16726375⟩,⟨true,16660653⟩⟩,
        ⟨⟨false,1708594⟩,⟨false,1716874⟩⟩, ⟨⟨true,179041⟩,⟨true,177841⟩⟩,
        ⟨⟨false,18664⟩,⟨false,19008⟩⟩, ⟨⟨true,2138⟩,⟨true,1885⟩⟩,
        ⟨⟨false,120⟩,⟨false,363⟩⟩, ⟨⟨true,161⟩,⟨false,82⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩,
        ⟨⟨true,144⟩,⟨false,96⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,3182704793725⟩,⟨false,3183367228812⟩⟩, [
        ⟨⟨false,3173492944372⟩,⟨false,3174162639738⟩⟩,
        ⟨⟨true,199399338372⟩,⟨true,199149895704⟩⟩,
        ⟨⟨false,18358381394⟩,⟨false,18391464984⟩⟩, ⟨⟨true,1680880894⟩,⟨true,1676665736⟩⟩,
        ⟨⟨false,165522424⟩,⟨false,166050543⟩⟩, ⟨⟨true,16611010⟩,⟨true,16545356⟩⟩,
        ⟨⟨false,1700516⟩,⟨false,1708810⟩⟩, ⟨⟨true,177995⟩,⟨true,176757⟩⟩,
        ⟨⟨false,18545⟩,⟨false,18935⟩⟩, ⟨⟨true,2143⟩,⟨true,1839⟩⟩,
        ⟨⟨false,102⟩,⟨false,394⟩⟩, ⟨⟨true,177⟩,⟨false,114⟩⟩], [
        ⟨⟨false,3182704793725⟩,⟨false,3183367228812⟩⟩,
        ⟨⟨true,200240836663⟩,⟨true,199991321845⟩⟩,
        ⟨⟨false,18441450679⟩,⟨false,18474608999⟩⟩, ⟨⟨true,1689199332⟩,⟨true,1684969893⟩⟩,
        ⟨⟨false,166376015⟩,⟨false,166906292⟩⟩, ⟨⟨true,16700101⟩,⟨true,16634147⟩⟩,
        ⟨⟨false,1709879⟩,⟨false,1718214⟩⟩, ⟨⟨true,178999⟩,⟨true,177751⟩⟩,
        ⟨⟨false,18648⟩,⟨false,19040⟩⟩, ⟨⟨true,2154⟩,⟨true,1853⟩⟩,
        ⟨⟨false,104⟩,⟨false,395⟩⟩, ⟨⟨true,177⟩,⟨false,114⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩,
        ⟨⟨true,160⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,3262725545408⟩,⟨false,3263408925600⟩⟩, [
        ⟨⟨false,3253302782928⟩,⟨false,3253993720282⟩⟩,
        ⟨⟨true,193645934061⟩,⟨true,193390707476⟩⟩,
        ⟨⟨false,18778949187⟩,⟨false,18812782839⟩⟩, ⟨⟨true,1649713326⟩,⟨true,1645421375⟩⟩,
        ⟨⟨false,167862644⟩,⟨false,168398566⟩⟩, ⟨⟨true,16433103⟩,⟨true,16366648⟩⟩,
        ⟨⟨false,1714185⟩,⟨false,1722588⟩⟩, ⟨⟨true,176954⟩,⟨true,175662⟩⟩,
        ⟨⟨false,18605⟩,⟨false,19043⟩⟩, ⟨⟨true,2158⟩,⟨true,1806⟩⟩, ⟨⟨false,86⟩,⟨false,426⟩⟩,
        ⟨⟨true,193⟩,⟨false,146⟩⟩], [
        ⟨⟨false,3262725545408⟩,⟨false,3263408925600⟩⟩,
        ⟨⟨true,194471802732⟩,⟨true,194216512670⟩⟩,
        ⟨⟨false,18863192243⟩,⟨false,18897100631⟩⟩, ⟨⟨true,1657942506⟩,⟨true,1653636214⟩⟩,
        ⟨⟨false,168723094⟩,⟨false,169261197⟩⟩, ⟨⟨true,16521660⟩,⟨true,16454905⟩⟩,
        ⟨⟨false,1723589⟩,⟨false,1732033⟩⟩, ⟨⟨true,177954⟩,⟨true,176654⟩⟩,
        ⟨⟨false,18708⟩,⟨false,19148⟩⟩, ⟨⟨true,2169⟩,⟨true,1820⟩⟩, ⟨⟨false,88⟩,⟨false,427⟩⟩,
        ⟨⟨true,193⟩,⟨false,146⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩, ⟨⟨true,176⟩,⟨false,160⟩⟩,
        ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,3308956014583⟩,⟨false,3309655382367⟩⟩, [
        ⟨⟨false,3299291534131⟩,⟨false,3299998671311⟩⟩,
        ⟨⟨true,188956241311⟩,⟨true,188697204689⟩⟩,
        ⟨⟨false,19260535422⟩,⟨false,19295042937⟩⟩, ⟨⟨true,1599909033⟩,⟨true,1595520979⟩⟩,
        ⟨⟨false,173049189⟩,⟨false,173597706⟩⟩, ⟨⟨true,15889352⟩,⟨true,15821210⟩⟩,
        ⟨⟨false,1771558⟩,⟨false,1780199⟩⟩, ⟨⟨true,170882⟩,⟨true,169517⟩⟩,
        ⟨⟨false,19233⟩,⟨false,19722⟩⟩, ⟨⟨true,2111⟩,⟨true,1711⟩⟩, ⟨⟨false,71⟩,⟨false,459⟩⟩,
        ⟨⟨true,209⟩,⟨false,178⟩⟩], [
        ⟨⟨false,3308956014583⟩,⟨false,3309655382367⟩⟩,
        ⟨⟨true,189757112635⟩,⟨true,189498018503⟩⟩,
        ⟨⟨false,19347381779⟩,⟨false,19381964668⟩⟩, ⟨⟨true,1607865245⟩,⟨true,1603462667⟩⟩,
        ⟨⟨false,173938447⟩,⟨false,174489183⟩⟩, ⟨⟨true,15974850⟩,⟨true,15906400⟩⟩,
        ⟨⟨false,1781287⟩,⟨false,1789976⟩⟩, ⟨⟨true,171846⟩,⟨true,170474⟩⟩,
        ⟨⟨false,19341⟩,⟨false,19831⟩⟩, ⟨⟨true,2122⟩,⟨true,1725⟩⟩, ⟨⟨false,73⟩,⟨false,460⟩⟩,
        ⟨⟨true,209⟩,⟨false,178⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩, ⟨⟨true,192⟩,⟨false,192⟩⟩,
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
    ⟨true, ⟨⟨false,3088401943713⟩,⟨false,3089711491632⟩⟩, [
        ⟨⟨false,3071000977753⟩,⟨false,3072317485567⟩⟩,
        ⟨⟨true,325634626000⟩,⟨true,325279414368⟩⟩,
        ⟨⟨false,34663295398⟩,⟨false,34725670824⟩⟩, ⟨⟨true,3725061457⟩,⟨true,3715582250⟩⟩,
        ⟨⟨false,400517935⟩,⟨false,401858690⟩⟩, ⟨⟨true,43586823⟩,⟨true,43404976⟩⟩,
        ⟨⟨false,4727766⟩,⟨false,4751801⟩⟩, ⟨⟨true,520554⟩,⟨true,517412⟩⟩,
        ⟨⟨false,56866⟩,⟨false,57299⟩⟩, ⟨⟨true,6348⟩,⟨true,6260⟩⟩,
        ⟨⟨false,672⟩,⟨false,725⟩⟩, ⟨⟨true,102⟩,⟨true,54⟩⟩], [
        ⟨⟨false,3088401943713⟩,⟨false,3089711491632⟩⟩,
        ⟨⟨true,327500562364⟩,⟨true,327144693755⟩⟩,
        ⟨⟨false,34864367805⟩,⟨false,34926973757⟩⟩, ⟨⟨true,3746896004⟩,⟨true,3737373571⟩⟩,
        ⟨⟨false,402891575⟩,⟨false,404239129⟩⟩, ⟨⟨true,43847595⟩,⟨true,43664763⟩⟩,
        ⟨⟨false,4756329⟩,⟨false,4780495⟩⟩, ⟨⟨true,523728⟩,⟨true,520566⟩⟩,
        ⟨⟨false,57216⟩,⟨false,57651⟩⟩, ⟨⟨true,6387⟩,⟨true,6300⟩⟩,
        ⟨⟨false,677⟩,⟨false,730⟩⟩, ⟨⟨true,102⟩,⟨true,54⟩⟩, ⟨⟨true,13⟩,⟨false,37⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,4711014525964⟩,⟨false,4712896879990⟩⟩, [
        ⟨⟨false,4688768784563⟩,⟨false,4690661624384⟩⟩,
        ⟨⟨true,450073928070⟩,⟨true,449559926333⟩⟩,
        ⟨⟨false,44323199838⟩,⟨false,44407582313⟩⟩, ⟨⟨true,4486754334⟩,⟨true,4474726555⟩⟩,
        ⟨⟨false,460790763⟩,⟨false,462403667⟩⟩, ⟨⟨true,48445332⟩,⟨true,48235669⟩⟩,
        ⟨⟨false,5118263⟩,⟨false,5145091⟩⟩, ⟨⟨true,552656⟩,⟨true,549212⟩⟩,
        ⟨⟨false,59456⟩,⟨false,59952⟩⟩, ⟨⟨true,6589⟩,⟨true,6451⟩⟩,
        ⟨⟨false,668⟩,⟨false,770⟩⟩, ⟨⟨true,134⟩,⟨true,38⟩⟩], [
        ⟨⟨false,4711014525964⟩,⟨false,4712896879990⟩⟩,
        ⟨⟨true,452320748028⟩,⟨true,451805952665⟩⟩,
        ⟨⟨false,44554502769⟩,⟨false,44639161632⟩⟩, ⟨⟨true,4511018509⟩,⟨true,4498940842⟩⟩,
        ⟨⟨false,463360281⟩,⟨false,464980774⟩⟩, ⟨⟨true,48722154⟩,⟨true,48511411⟩⟩,
        ⟨⟨false,5148133⟩,⟨false,5175102⟩⟩, ⟨⟨true,555939⟩,⟨true,552472⟩⟩,
        ⟨⟨false,59815⟩,⟨false,60315⟩⟩, ⟨⟨true,6630⟩,⟨true,6491⟩⟩,
        ⟨⟨false,673⟩,⟨false,775⟩⟩, ⟨⟨true,134⟩,⟨true,38⟩⟩, ⟨⟨true,29⟩,⟨false,69⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,5535729631165⟩,⟨false,5537845168194⟩⟩, [
        ⟨⟨false,5512524565662⟩,⟨false,5514651843764⟩⟩,
        ⟨⟨true,489230783492⟩,⟨true,488646840272⟩⟩,
        ⟨⟨false,46236036030⟩,⟨false,46327049261⟩⟩, ⟨⟨true,4583428196⟩,⟨true,4570889959⟩⟩,
        ⟨⟨false,465737065⟩,⟨false,467386192⟩⟩, ⟨⟨true,48707158⟩,⟨true,48494995⟩⟩,
        ⟨⟨false,5132062⟩,⟨false,5159086⟩⟩, ⟨⟨true,553434⟩,⟨true,549936⟩⟩,
        ⟨⟨false,59476⟩,⟨false,60020⟩⟩, ⟨⟨true,6621⟩,⟨true,6435⟩⟩,
        ⟨⟨false,652⟩,⟨false,802⟩⟩, ⟨⟨true,166⟩,⟨true,22⟩⟩], [
        ⟨⟨false,5535729631165⟩,⟨false,5537845168194⟩⟩,
        ⟨⟨true,491525859458⟩,⟨true,490941094262⟩⟩,
        ⟨⟨false,46469819653⟩,⟨false,46561115763⟩⟩, ⟨⟨true,4607823062⟩,⟨true,4595234321⟩⟩,
        ⟨⟨false,468313513⟩,⟨false,469970278⟩⟩, ⟨⟨true,48984356⟩,⟨true,48771111⟩⟩,
        ⟨⟨false,5161954⟩,⟨false,5189119⟩⟩, ⟨⟨true,556719⟩,⟨true,553198⟩⟩,
        ⟨⟨false,59835⟩,⟨false,60383⟩⟩, ⟨⟨true,6662⟩,⟨true,6475⟩⟩,
        ⟨⟨false,657⟩,⟨false,807⟩⟩, ⟨⟨true,166⟩,⟨true,22⟩⟩, ⟨⟨true,45⟩,⟨false,101⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,5941239156069⟩,⟨false,5943441150911⟩⟩, [
        ⟨⟨false,5917954841886⟩,⟨false,5920168768176⟩⟩,
        ⟨⟨true,496480250959⟩,⟨true,495865570154⟩⟩,
        ⟨⟨false,46393655631⟩,⟨false,46485995567⟩⟩, ⟨⟨true,4587255844⟩,⟨true,4574668443⟩⟩,
        ⟨⟨false,465832490⟩,⟨false,467483400⟩⟩, ⟨⟨true,48709733⟩,⟨true,48497470⟩⟩,
        ⟨⟨false,5132109⟩,⟨false,5159181⟩⟩, ⟨⟨true,553466⟩,⟨true,549920⟩⟩,
        ⟨⟨false,59460⟩,⟨false,60052⟩⟩, ⟨⟨true,6653⟩,⟨true,6419⟩⟩,
        ⟨⟨false,636⟩,⟨false,834⟩⟩, ⟨⟨true,198⟩,⟨true,6⟩⟩], [
        ⟨⟨false,5941239156069⟩,⟨false,5943441150911⟩⟩,
        ⟨⟨true,498777231298⟩,⟨true,498161723440⟩⟩,
        ⟨⟨false,46627487235⟩,⟨false,46720110426⟩⟩, ⟨⟨true,4611651979⟩,⟨true,4599014059⟩⟩,
        ⟨⟨false,468408971⟩,⟨false,470067523⟩⟩, ⟨⟨true,48986931⟩,⟨true,48773587⟩⟩,
        ⟨⟨false,5162001⟩,⟨false,5189214⟩⟩, ⟨⟨true,556751⟩,⟨true,553182⟩⟩,
        ⟨⟨false,59819⟩,⟨false,60415⟩⟩, ⟨⟨true,6694⟩,⟨true,6459⟩⟩,
        ⟨⟨false,641⟩,⟨false,839⟩⟩, ⟨⟨true,198⟩,⟨true,6⟩⟩, ⟨⟨true,61⟩,⟨false,133⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,6134120309773⟩,⟨false,6136364625115⟩⟩, [
        ⟨⟨false,6110814827773⟩,⟨false,6113071186631⟩⟩,
        ⟨⟨true,494158804801⟩,⟨true,493530394504⟩⟩,
        ⟨⟨false,46435705764⟩,⟨false,46528382651⟩⟩, ⟨⟨true,4586378424⟩,⟨true,4573780554⟩⟩,
        ⟨⟨false,465852251⟩,⟨false,467503531⟩⟩, ⟨⟨true,48709285⟩,⟨true,48496970⟩⟩,
        ⟨⟨false,5132101⟩,⟨false,5159221⟩⟩, ⟨⟨true,553483⟩,⟨true,549889⟩⟩,
        ⟨⟨false,59444⟩,⟨false,60084⟩⟩, ⟨⟨true,6670⟩,⟨true,6388⟩⟩,
        ⟨⟨false,620⟩,⟨false,866⟩⟩, ⟨⟨true,215⟩,⟨false,25⟩⟩], [
        ⟨⟨false,6134120309773⟩,⟨false,6136364625115⟩⟩,
        ⟨⟨true,496455342459⟩,⟨true,495826107704⟩⟩,
        ⟨⟨false,46669547343⟩,⟨false,46762507488⟩⟩, ⟨⟨true,4610774324⟩,⟨true,4598125931⟩⟩,
        ⟨⟨false,468428738⟩,⟨false,470087660⟩⟩, ⟨⟨true,48986483⟩,⟨true,48773087⟩⟩,
        ⟨⟨false,5161993⟩,⟨false,5189254⟩⟩, ⟨⟨true,556768⟩,⟨true,553151⟩⟩,
        ⟨⟨false,59803⟩,⟨false,60447⟩⟩, ⟨⟨true,6711⟩,⟨true,6428⟩⟩,
        ⟨⟨false,625⟩,⟨false,871⟩⟩, ⟨⟨true,215⟩,⟨false,25⟩⟩, ⟨⟨true,77⟩,⟨false,165⟩⟩,
        ⟨⟨true,145⟩,⟨false,95⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,6222869692444⟩,⟨false,6225142682476⟩⟩, [
        ⟨⟨false,6199481621579⟩,⟨false,6201766879295⟩⟩,
        ⟨⟨true,490415439401⟩,⟨true,489780713116⟩⟩,
        ⟨⟨false,46600322908⟩,⟨false,46693494301⟩⟩, ⟨⟨true,4578856905⟩,⟨true,4566227560⟩⟩,
        ⟨⟨false,466207819⟩,⟨false,467861204⟩⟩, ⟨⟨true,48691984⟩,⟨true,48479505⟩⟩,
        ⟨⟨false,5132944⟩,⟨false,5160118⟩⟩, ⟨⟨true,553463⟩,⟨true,549819⟩⟩,
        ⟨⟨false,59428⟩,⟨false,60116⟩⟩, ⟨⟨true,6686⟩,⟨true,6356⟩⟩,
        ⟨⟨false,604⟩,⟨false,898⟩⟩, ⟨⟨true,231⟩,⟨false,57⟩⟩], [
        ⟨⟨false,6222869692444⟩,⟨false,6225142682476⟩⟩,
        ⟨⟨true,492708203881⟩,⟨true,492072657903⟩⟩,
        ⟨⟨false,46834342948⟩,⟨false,46927797511⟩⟩, ⟨⟨true,4603244116⟩,⟨true,4590564231⟩⟩,
        ⟨⟨false,468784741⟩,⟨false,470445770⟩⟩, ⟨⟨true,48969158⟩,⟨true,48755597⟩⟩,
        ⟨⟨false,5162837⟩,⟨false,5190152⟩⟩, ⟨⟨true,556748⟩,⟨true,553081⟩⟩,
        ⟨⟨false,59787⟩,⟨false,60479⟩⟩, ⟨⟨true,6727⟩,⟨true,6396⟩⟩,
        ⟨⟨false,609⟩,⟨false,903⟩⟩, ⟨⟨true,231⟩,⟨false,57⟩⟩, ⟨⟨true,93⟩,⟨false,197⟩⟩,
        ⟨⟨true,161⟩,⟨false,127⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,6262374354478⟩,⟨false,6264664279735⟩⟩, [
        ⟨⟨false,6238880485715⟩,⟨false,6241182835695⟩⟩,
        ⟨⟨true,487552769650⟩,⟨true,486915026296⟩⟩,
        ⟨⟨false,46811257684⟩,⟨false,46904838333⟩⟩, ⟨⟨true,4563093651⟩,⟨true,4550421380⟩⟩,
        ⟨⟨false,467402093⟩,⟨false,469059612⟩⟩, ⟨⟨true,48600331⟩,⟨true,48387412⟩⟩,
        ⟨⟨false,5140047⟩,⟨false,5167301⟩⟩, ⟨⟨true,552924⟩,⟨true,549232⟩⟩,
        ⟨⟨false,59448⟩,⟨false,60184⟩⟩, ⟨⟨true,6702⟩,⟨true,6324⟩⟩,
        ⟨⟨false,588⟩,⟨false,930⟩⟩, ⟨⟨true,247⟩,⟨false,89⟩⟩], [
        ⟨⟨false,6262374354478⟩,⟨false,6264664279735⟩⟩,
        ⟨⟨true,489837627994⟩,⟨true,489199069525⟩⟩,
        ⟨⟨false,47045876727⟩,⟨false,47139740668⟩⟩, ⟨⟨true,4587434875⟩,⟨true,4574712022⟩⟩,
        ⟨⟨false,469982588⟩,⟨false,471647759⟩⟩, ⟨⟨true,48877222⟩,⟨true,48663224⟩⟩,
        ⟨⟨false,5169964⟩,⟨false,5197360⟩⟩, ⟨⟨true,556209⟩,⟨true,552493⟩⟩,
        ⟨⟨false,59807⟩,⟨false,60547⟩⟩, ⟨⟨true,6743⟩,⟨true,6364⟩⟩,
        ⟨⟨false,593⟩,⟨false,935⟩⟩, ⟨⟨true,247⟩,⟨false,89⟩⟩, ⟨⟨true,109⟩,⟨false,229⟩⟩,
        ⟨⟨true,177⟩,⟨false,159⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,6279385702206⟩,⟨false,6281684748800⟩⟩, [
        ⟨⟨false,6255800477226⟩,⟨false,6258112027073⟩⟩,
        ⟨⟨true,485804141595⟩,⟨true,485164742774⟩⟩,
        ⟨⟨false,46993250766⟩,⟨false,47087102892⟩⟩, ⟨⟨true,4544017087⟩,⟨true,4531304593⟩⟩,
        ⟨⟨false,469416022⟩,⟨false,471078943⟩⟩, ⟨⟨true,48386229⟩,⟨true,48172597⟩⟩,
        ⟨⟨false,5162948⟩,⟨false,5190332⟩⟩, ⟨⟨true,550478⟩,⟨true,546728⟩⟩,
        ⟨⟨false,59695⟩,⟨false,60479⟩⟩, ⟨⟨true,6698⟩,⟨true,6272⟩⟩,
        ⟨⟨false,572⟩,⟨false,962⟩⟩, ⟨⟨true,263⟩,⟨false,121⟩⟩], [
        ⟨⟨false,6279385702206⟩,⟨false,6281684748800⟩⟩,
        ⟨⟨true,488079423078⟩,⟨true,487439212481⟩⟩,
        ⟨⟨false,47228880805⟩,⟨false,47323016610⟩⟩, ⟨⟨true,4568250817⟩,⟨true,4555487648⟩⟩,
        ⟨⟨false,472008023⟩,⟨false,473678612⟩⟩, ⟨⟨true,48661880⟩,⟨true,48447167⟩⟩,
        ⟨⟨false,5192997⟩,⟨false,5220523⟩⟩, ⟨⟨true,553749⟩,⟨true,549973⟩⟩,
        ⟨⟨false,60054⟩,⟨false,60842⟩⟩, ⟨⟨true,6739⟩,⟨true,6312⟩⟩,
        ⟨⟨false,577⟩,⟨false,967⟩⟩, ⟨⟨true,263⟩,⟨false,121⟩⟩, ⟨⟨true,125⟩,⟨false,261⟩⟩,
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
        (hz : (⟨⟨true,444033541986⟩,⟨true,433461314796⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 2 bands d0 d1 θ :=
    enclose (p := 2) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,444033541986⟩,⟨true,433461314796⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA112) (ab := accB112)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z31B0
