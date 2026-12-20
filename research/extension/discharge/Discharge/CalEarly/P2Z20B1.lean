import Discharge.CalEarly.P2Z20D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z20B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P2Z20D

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

private def midA : Iv := ⟨⟨false,14622342769340⟩,⟨false,14624422387640⟩⟩
private def halfA : Iv := ⟨⟨false,3795110556409⟩,⟨false,3795158607372⟩⟩
private def midB : Iv := ⟨⟨false,22424487377411⟩,⟨false,22426683252717⟩⟩
private def halfB : Iv := ⟨⟨false,4007034051656⟩,⟨false,4007102257709⟩⟩
private def midDiff : Iv := ⟨⟨true,7802260865079⟩,⟨true,7802144608069⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3885800632230⟩,⟨true,3885741123227⟩⟩,
    ⟨⟨false,129390838834⟩,⟨false,129391271226⟩⟩, ⟨⟨false,815431188⟩,⟨false,815529285⟩⟩,
    ⟨⟨true,15750525⟩,⟨true,15749493⟩⟩, ⟨⟨true,771481⟩,⟨true,771413⟩⟩,
    ⟨⟨false,15045⟩,⟨false,15051⟩⟩, ⟨⟨false,810⟩,⟨false,814⟩⟩, ⟨⟨true,10⟩,⟨true,8⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3885738769691⟩,⟨false,3885803018259⟩⟩,
    ⟨⟨false,131930607248⟩,⟨false,131931605987⟩⟩, ⟨⟨false,1168145858⟩,⟨false,1168243748⟩⟩,
    ⟨⟨true,13627909⟩,⟨true,13627768⟩⟩, ⟨⟨true,1036788⟩,⟨true,1036689⟩⟩,
    ⟨⟨false,10987⟩,⟨false,10991⟩⟩, ⟨⟨false,1337⟩,⟨false,1340⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1146494944984⟩,⟨false,1146819124634⟩⟩, [
        ⟨⟨false,1140336785116⟩,⟨false,1140664593021⟩⟩,
        ⟨⟨true,118015212459⟩,⟨true,117911361414⟩⟩,
        ⟨⟨false,12269440409⟩,⟨false,12288073371⟩⟩, ⟨⟨true,1287408555⟩,⟨true,1284581065⟩⟩,
        ⟨⟨false,135291634⟩,⟨false,135687822⟩⟩, ⟨⟨true,14383007⟩,⟨true,14329951⟩⟩,
        ⟨⟨false,1526024⟩,⟨false,1532954⟩⟩, ⟨⟨true,164242⟩,⟨true,163328⟩⟩,
        ⟨⟨false,17554⟩,⟨false,17696⟩⟩, ⟨⟨true,1935⟩,⟨true,1874⟩⟩,
        ⟨⟨false,180⟩,⟨false,232⟩⟩, ⟨⟨true,48⟩,⟨false,2⟩⟩], [
        ⟨⟨false,1146494944984⟩,⟨false,1146819124634⟩⟩,
        ⟨⟨true,118660039051⟩,⟨true,118556125058⟩⟩,
        ⟨⟨false,12337348713⟩,⟨false,12356037813⟩⟩, ⟨⟨true,1294613050⟩,⟨true,1291774062⟩⟩,
        ⟨⟨false,136057665⟩,⟨false,136455696⟩⟩, ⟨⟨true,14465271⟩,⟨true,14411950⟩⟩,
        ⟨⟨false,1534843⟩,⟨false,1541807⟩⟩, ⟨⟨true,165199⟩,⟨true,164285⟩⟩,
        ⟨⟨false,17657⟩,⟨false,17799⟩⟩, ⟨⟨true,1946⟩,⟨true,1888⟩⟩,
        ⟨⟨false,182⟩,⟨false,233⟩⟩, ⟨⟨true,49⟩,⟨false,2⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1939393880715⟩,⟨false,1939891763968⟩⟩, [
        ⟨⟨false,1931000256051⟩,⟨false,1931503863105⟩⟩,
        ⟨⟨true,177083355461⟩,⟨true,176917482292⟩⟩,
        ⟨⟨false,16727303013⟩,⟨false,16754675758⟩⟩, ⟨⟨true,1629142886⟩,⟨true,1625310490⟩⟩,
        ⟨⟨false,161620207⟩,⟨false,162122182⟩⟩, ⟨⟨true,16448734⟩,⟨true,16385030⟩⟩,
        ⟨⟨false,1687915⟩,⟨false,1695908⟩⟩, ⟨⟨true,177220⟩,⟨true,176176⟩⟩,
        ⟨⟨false,18563⟩,⟨false,18758⟩⟩, ⟨⟨true,2044⟩,⟨true,1933⟩⟩,
        ⟨⟨false,166⟩,⟨false,266⟩⟩, ⟨⟨true,80⟩,⟨false,18⟩⟩], [
        ⟨⟨false,1939393880715⟩,⟨false,1939891763968⟩⟩,
        ⟨⟨true,177899061402⟩,⟨true,177733113885⟩⟩,
        ⟨⟨false,16808414819⟩,⟨false,16835858786⟩⟩, ⟨⟨true,1637380377⟩,⟨true,1633534119⟩⟩,
        ⟨⟨false,162467439⟩,⟨false,162971539⟩⟩, ⟨⟨true,16537477⟩,⟨true,16473482⟩⟩,
        ⟨⟨false,1697249⟩,⟨false,1705280⟩⟩, ⟨⟨true,178218⟩,⟨true,177174⟩⟩,
        ⟨⟨false,18667⟩,⟨false,18864⟩⟩, ⟨⟨true,2055⟩,⟨true,1947⟩⟩,
        ⟨⟨false,168⟩,⟨false,267⟩⟩, ⟨⟨true,81⟩,⟨false,18⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2471697891167⟩,⟨false,2472278801915⟩⟩, [
        ⟨⟨false,2462729820478⟩,⟨false,2463317358247⟩⟩,
        ⟨⟨true,201399008675⟩,⟨true,201196104448⟩⟩,
        ⟨⟨false,17872837127⟩,⟨false,17903729368⟩⟩, ⟨⟨true,1685045150⟩,⟨true,1680946437⟩⟩,
        ⟨⟨false,164390192⟩,⟨false,164910661⟩⟩, ⟨⟨true,16590800⟩,⟨true,16525837⟩⟩,
        ⟨⟨false,1695185⟩,⟨false,1703289⟩⟩, ⟨⟨true,177630⟩,⟨true,176535⟩⟩,
        ⟨⟨false,18563⟩,⟨false,18806⟩⟩, ⟨⟨true,2076⟩,⟨true,1917⟩⟩,
        ⟨⟨false,150⟩,⟨false,298⟩⟩, ⟨⟨true,112⟩,⟨false,34⟩⟩], [
        ⟨⟨false,2471697891167⟩,⟨false,2472278801915⟩⟩,
        ⟨⟨true,202242619867⟩,⟨true,202039635195⟩⟩,
        ⟨⟨false,17955337973⟩,⟨false,17986304411⟩⟩, ⟨⟨true,1693353553⟩,⟨true,1689240687⟩⟩,
        ⟨⟨false,165241076⟩,⟨false,165763698⟩⟩, ⟨⟨true,16679735⟩,⟨true,16614483⟩⟩,
        ⟨⟨false,1704528⟩,⟨false,1712674⟩⟩, ⟨⟨true,178629⟩,⟨true,177533⟩⟩,
        ⟨⟨false,18667⟩,⟨false,18912⟩⟩, ⟨⟨true,2087⟩,⟨true,1931⟩⟩,
        ⟨⟨false,152⟩,⟨false,299⟩⟩, ⟨⟨true,113⟩,⟨false,34⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2818592712559⟩,⟨false,2819206046681⟩⟩, [
        ⟨⟨false,2809564912154⟩,⟨false,2810185038975⟩⟩,
        ⟨⟨true,207143504107⟩,⟨true,206918208833⟩⟩,
        ⟨⟨false,17991646382⟩,⟨false,18023474121⟩⟩, ⟨⟨true,1687811418⟩,⟨true,1683679316⟩⟩,
        ⟨⟨false,164456699⟩,⟨false,164978354⟩⟩, ⟨⟨true,16592539⟩,⟨true,16527498⟩⟩,
        ⟨⟨false,1695208⟩,⟨false,1703360⟩⟩, ⟨⟨true,177662⟩,⟨true,176519⟩⟩,
        ⟨⟨false,18547⟩,⟨false,18838⟩⟩, ⟨⟨true,2108⟩,⟨true,1901⟩⟩,
        ⟨⟨false,134⟩,⟨false,330⟩⟩, ⟨⟨true,144⟩,⟨false,50⟩⟩], [
        ⟨⟨false,2818592712559⟩,⟨false,2819206046681⟩⟩,
        ⟨⟨true,207988491774⟩,⟨true,207763113084⟩⟩,
        ⟨⟨false,18074180663⟩,⟨false,18106082841⟩⟩, ⟨⟨true,1696120674⟩,⟨true,1691974412⟩⟩,
        ⟨⟨false,165307606⟩,⟨false,165831413⟩⟩, ⟨⟨true,16681474⟩,⟨true,16616145⟩⟩,
        ⟨⟨false,1704551⟩,⟨false,1712745⟩⟩, ⟨⟨true,178661⟩,⟨true,177517⟩⟩,
        ⟨⟨false,18651⟩,⟨false,18944⟩⟩, ⟨⟨true,2119⟩,⟨true,1915⟩⟩,
        ⟨⟨false,136⟩,⟨false,331⟩⟩, ⟨⟨true,145⟩,⟨false,50⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,3038033710367⟩,⟨false,3038668377753⟩⟩, [
        ⟨⟨false,3028979977681⟩,⟨false,3029621554578⟩⟩,
        ⟨⟨true,204337453183⟩,⟨true,204098268616⟩⟩,
        ⟨⟨false,18043192274⟩,⟨false,18075411489⟩⟩, ⟨⟨true,1686730228⟩,⟨true,1682585551⟩⟩,
        ⟨⟨false,164481052⟩,⟨false,165003150⟩⟩, ⟨⟨true,16591984⟩,⟨true,16526887⟩⟩,
        ⟨⟨false,1695203⟩,⟨false,1703403⟩⟩, ⟨⟨true,177678⟩,⟨true,176487⟩⟩,
        ⟨⟨false,18531⟩,⟨false,18870⟩⟩, ⟨⟨true,2124⟩,⟨true,1869⟩⟩,
        ⟨⟨false,118⟩,⟨false,362⟩⟩, ⟨⟨true,160⟩,⟨false,82⟩⟩], [
        ⟨⟨false,3038033710367⟩,⟨false,3038668377753⟩⟩,
        ⟨⟨true,205181895408⟩,⟨true,204942630695⟩⟩,
        ⟨⟨false,18125738812⟩,⟨false,18158032532⟩⟩, ⟨⟨true,1695039194⟩,⟨true,1690880353⟩⟩,
        ⟨⟨false,165331965⟩,⟨false,165856218⟩⟩, ⟨⟨true,16680919⟩,⟨true,16615534⟩⟩,
        ⟨⟨false,1704546⟩,⟨false,1712788⟩⟩, ⟨⟨true,178677⟩,⟨true,177485⟩⟩,
        ⟨⟨false,18635⟩,⟨false,18976⟩⟩, ⟨⟨true,2135⟩,⟨true,1883⟩⟩,
        ⟨⟨false,120⟩,⟨false,363⟩⟩, ⟨⟨true,161⟩,⟨false,82⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩,
        ⟨⟨true,144⟩,⟨false,96⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,3172780087529⟩,⟨false,3173438812120⟩⟩, [
        ⟨⟨false,3163600528186⟩,⟨false,3164266468666⟩⟩,
        ⟨⟨true,198639948836⟩,⟨true,198391888662⟩⟩,
        ⟨⟨false,18294067115⟩,⟨false,18326959686⟩⟩, ⟨⟨true,1675275929⟩,⟨true,1671084673⟩⟩,
        ⟨⟨false,165021056⟩,⟨false,165546297⟩⟩, ⟨⟨true,16565828⟩,⟨true,16500497⟩⟩,
        ⟨⟨false,1696479⟩,⟨false,1704739⟩⟩, ⟨⟨true,177636⟩,⟨true,176397⟩⟩,
        ⟨⟨false,18515⟩,⟨false,18902⟩⟩, ⟨⟨true,2140⟩,⟨true,1837⟩⟩,
        ⟨⟨false,102⟩,⟨false,394⟩⟩, ⟨⟨true,176⟩,⟨false,114⟩⟩], [
        ⟨⟨false,3172780087529⟩,⟨false,3173438812120⟩⟩,
        ⟨⟨true,199478644924⟩,⟨true,199230512736⟩⟩,
        ⟨⟨false,18376884676⟩,⟨false,18409851607⟩⟩, ⟨⟨true,1683571767⟩,⟨true,1679366309⟩⟩,
        ⟨⟨false,165872620⟩,⟨false,166400020⟩⟩, ⟨⟨true,16654731⟩,⟨true,16589113⟩⟩,
        ⟨⟨false,1705824⟩,⟨false,1714124⟩⟩, ⟨⟨true,178635⟩,⟨true,177395⟩⟩,
        ⟨⟨false,18619⟩,⟨false,19008⟩⟩, ⟨⟨true,2151⟩,⟨true,1851⟩⟩,
        ⟨⟨false,104⟩,⟨false,395⟩⟩, ⟨⟨true,177⟩,⟨false,114⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩,
        ⟨⟨true,160⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,3253097979887⟩,⟨false,3253777684997⟩⟩, [
        ⟨⟨false,3243707042113⟩,⟨false,3244394260079⟩⟩,
        ⟨⟨true,192869550114⟩,⟨true,192615694782⟩⟩,
        ⟨⟨false,18715564718⟩,⟨false,18749207878⟩⟩, ⟨⟨true,1644062056⟩,⟨true,1639794013⟩⟩,
        ⟨⟨false,167363090⟩,⟨false,167896132⟩⟩, ⟨⟨true,16387910⟩,⟨true,16321774⟩⟩,
        ⟨⟨false,1710141⟩,⟨false,1718509⟩⟩, ⟨⟨true,176597⟩,⟨true,175304⟩⟩,
        ⟨⟨false,18575⟩,⟨false,19010⟩⟩, ⟨⟨true,2155⟩,⟨true,1804⟩⟩, ⟨⟨false,86⟩,⟨false,426⟩⟩,
        ⟨⟨true,192⟩,⟨false,146⟩⟩], [
        ⟨⟨false,3253097979887⟩,⟨false,3253777684997⟩⟩,
        ⟨⟨true,193692593425⟩,⟨true,193438674760⟩⟩,
        ⟨⟨false,18799556962⟩,⟨false,18833274482⟩⟩, ⟨⟨true,1652268630⟩,⟨true,1647986324⟩⟩,
        ⟨⟨false,168221509⟩,⟨false,168756735⟩⟩, ⟨⟨true,16476278⟩,⟨true,16409857⟩⟩,
        ⟨⟨false,1719528⟩,⟨false,1727934⟩⟩, ⟨⟨true,177592⟩,⟨true,176299⟩⟩,
        ⟨⟨false,18679⟩,⟨false,19116⟩⟩, ⟨⟨true,2166⟩,⟨true,1818⟩⟩, ⟨⟨false,88⟩,⟨false,427⟩⟩,
        ⟨⟨true,193⟩,⟨false,146⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩, ⟨⟨true,176⟩,⟨false,160⟩⟩,
        ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,3299571261334⟩,⟨false,3300267011960⟩⟩, [
        ⟨⟨false,3289937611133⟩,⟨false,3290641087268⟩⟩,
        ⟨⟨true,188157887590⟩,⟨true,187900207802⟩⟩,
        ⟨⟨false,19199134611⟩,⟨false,19233453487⟩⟩, ⟨⟨true,1594080453⟩,⟨true,1589716119⟩⟩,
        ⟨⟨false,172565232⟩,⟨false,173110889⟩⟩, ⟨⟨true,15842819⟩,⟨true,15774996⟩⟩,
        ⟨⟨false,1767621⟩,⟨false,1776232⟩⟩, ⟨⟨true,170516⟩,⟨true,169151⟩⟩,
        ⟨⟨false,19203⟩,⟨false,19691⟩⟩, ⟨⟨true,2108⟩,⟨true,1709⟩⟩, ⟨⟨false,71⟩,⟨false,459⟩⟩,
        ⟨⟨true,208⟩,⟨false,178⟩⟩], [
        ⟨⟨false,3299571261334⟩,⟨false,3300267011960⟩⟩,
        ⟨⟨true,188955844680⟩,⟨true,188698107534⟩⟩,
        ⟨⟨false,19285737973⟩,⟨false,19320131847⟩⟩, ⟨⟨true,1602013384⟩,⟨true,1597634606⟩⟩,
        ⟨⟨false,173452518⟩,⟨false,174000391⟩⟩, ⟨⟨true,15928126⟩,⟨true,15860006⟩⟩,
        ⟨⟨false,1777338⟩,⟨false,1785984⟩⟩, ⟨⟨true,171475⟩,⟨true,170110⟩⟩,
        ⟨⟨false,19311⟩,⟨false,19800⟩⟩, ⟨⟨true,2119⟩,⟨true,1723⟩⟩, ⟨⟨false,73⟩,⟨false,460⟩⟩,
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
    ⟨true, ⟨⟨false,3069293649970⟩,⟨false,3070592798134⟩⟩, [
        ⟨⟨false,3052023978853⟩,⟨false,3053330510256⟩⟩,
        ⟨⟨true,323399041079⟩,⟨true,323042233155⟩⟩,
        ⟨⟨false,34400974095⟩,⟨false,34463755214⟩⟩, ⟨⟨true,3694472974⟩,⟨true,3684930308⟩⟩,
        ⟨⟨false,396943856⟩,⟨false,398293007⟩⟩, ⟨⟨true,43171567⟩,⟨true,42988708⟩⟩,
        ⟨⟨false,4679308⟩,⟨false,4703455⟩⟩, ⟨⟨true,514926⟩,⟨true,511768⟩⟩,
        ⟨⟨false,56207⟩,⟨false,56646⟩⟩, ⟨⟨true,6271⟩,⟨true,6186⟩⟩,
        ⟨⟨false,661⟩,⟨false,717⟩⟩, ⟨⟨true,102⟩,⟨true,53⟩⟩], [
        ⟨⟨false,3069293649970⟩,⟨false,3070592798134⟩⟩,
        ⟨⟨true,325249599232⟩,⟨true,324892166313⟩⟩,
        ⟨⟨false,34600256642⟩,⟨false,34663265983⟩⟩, ⟨⟨true,3716098844⟩,⟨true,3706513130⟩⟩,
        ⟨⟨false,399293221⟩,⟨false,400649151⟩⟩, ⟨⟨true,43429513⟩,⟨true,43245670⟩⟩,
        ⟨⟨false,4707542⟩,⟨false,4731821⟩⟩, ⟨⟨true,518055⟩,⟨true,514886⟩⟩,
        ⟨⟨false,56556⟩,⟨false,56991⟩⟩, ⟨⟨true,6311⟩,⟨true,6223⟩⟩,
        ⟨⟨false,666⟩,⟨false,722⟩⟩, ⟨⟨true,102⟩,⟨true,54⟩⟩, ⟨⟨true,13⟩,⟨false,37⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,4684631800863⟩,⟨false,4686499910938⟩⟩, [
        ⟨⟨false,4662547730650⟩,⟨false,4664426909433⟩⟩,
        ⟨⟨true,447168399805⟩,⟨true,446651486705⟩⟩,
        ⟨⟨false,43999986319⟩,⟨false,44084977084⟩⟩, ⟨⟨true,4450732069⟩,⟨true,4438618970⟩⟩,
        ⟨⟨false,456731380⟩,⟨false,458354727⟩⟩, ⟨⟨true,47987256⟩,⟨true,47776401⟩⟩,
        ⟨⟨false,5066003⟩,⟨false,5092954⟩⟩, ⟨⟨true,546694⟩,⟨true,543230⟩⟩,
        ⟨⟨false,58769⟩,⟨false,59272⟩⟩, ⟨⟨true,6510⟩,⟨true,6376⟩⟩,
        ⟨⟨false,657⟩,⟨false,762⟩⟩, ⟨⟨true,134⟩,⟨true,37⟩⟩], [
        ⟨⟨false,4684631800863⟩,⟨false,4686499910938⟩⟩,
        ⟨⟨true,449397109682⟩,⟨true,448879443199⟩⟩,
        ⟨⟨false,44229256968⟩,⟨false,44314521425⟩⟩, ⟨⟨true,4474766055⟩,⟨true,4462603270⟩⟩,
        ⟨⟨false,459274719⟩,⟨false,460905640⟩⟩, ⟨⟨true,48261080⟩,⟨true,48049152⟩⟩,
        ⟨⟨false,5095529⟩,⟨false,5122627⟩⟩, ⟨⟨true,549929⟩,⟨true,546454⟩⟩,
        ⟨⟨false,59125⟩,⟨false,59625⟩⟩, ⟨⟨true,6551⟩,⟨true,6413⟩⟩,
        ⟨⟨false,662⟩,⟨false,767⟩⟩, ⟨⟨true,134⟩,⟨true,38⟩⟩, ⟨⟨true,29⟩,⟨false,69⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,5507076534949⟩,⟨false,5509176501304⟩⟩, [
        ⟨⟨false,5484038369882⟩,⟨false,5486150710562⟩⟩,
        ⟨⟨true,486163081467⟩,⟨true,485575369022⟩⟩,
        ⟨⟨false,45902286157⟩,⟨false,45993982365⟩⟩, ⟨⟨true,4546758969⟩,⟨true,4534130616⟩⟩,
        ⟨⟨false,461638138⟩,⟨false,463297975⟩⟩, ⟨⟨true,48246716⟩,⟨true,48033348⟩⟩,
        ⟨⟨false,5079661⟩,⟨false,5106808⟩⟩, ⟨⟨true,547465⟩,⟨true,543944⟩⟩,
        ⟨⟨false,58788⟩,⟨false,59340⟩⟩, ⟨⟨true,6542⟩,⟨true,6360⟩⟩,
        ⟨⟨false,641⟩,⟨false,794⟩⟩, ⟨⟨true,166⟩,⟨true,21⟩⟩], [
        ⟨⟨false,5507076534949⟩,⟨false,5509176501304⟩⟩,
        ⟨⟨true,488439721580⟩,⟨true,487851228985⟩⟩,
        ⟨⟨false,46134017796⟩,⟨false,46225994142⟩⟩, ⟨⟨true,4570922454⟩,⟨true,4558243804⟩⟩,
        ⟨⟨false,464188335⟩,⟨false,465855797⟩⟩, ⟨⟨true,48520913⟩,⟨true,48306468⟩⟩,
        ⟨⟨false,5109206⟩,⟨false,5136502⟩⟩, ⟨⟨true,550702⟩,⟨true,547170⟩⟩,
        ⟨⟨false,59145⟩,⟨false,59693⟩⟩, ⟨⟨true,6583⟩,⟨true,6397⟩⟩,
        ⟨⟨false,646⟩,⟨false,799⟩⟩, ⟨⟨true,166⟩,⟨true,22⟩⟩, ⟨⟨true,45⟩,⟨false,101⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,5912182069470⟩,⟨false,5914368052532⟩⟩, [
        ⟨⟨false,5889065186105⟩,⟨false,5891263742857⟩⟩,
        ⟨⟨true,493380130985⟩,⟨true,492761183651⟩⟩,
        ⟨⟨false,46058829383⟩,⟨false,46151866052⟩⟩, ⟨⟨true,4550553162⟩,⟨true,4537875330⟩⟩,
        ⟨⟨false,461732513⟩,⟨false,463394143⟩⟩, ⟨⟨true,48249259⟩,⟨true,48035792⟩⟩,
        ⟨⟨false,5079708⟩,⟨false,5106903⟩⟩, ⟨⟨true,547497⟩,⟨true,543928⟩⟩,
        ⟨⟨false,58772⟩,⟨false,59372⟩⟩, ⟨⟨true,6574⟩,⟨true,6344⟩⟩,
        ⟨⟨false,625⟩,⟨false,826⟩⟩, ⟨⟨true,198⟩,⟨true,5⟩⟩], [
        ⟨⟨false,5912182069470⟩,⟨false,5914368052532⟩⟩,
        ⟨⟨true,495658658592⟩,⟨true,495038926176⟩⟩,
        ⟨⟨false,46290608473⟩,⟨false,46383925664⟩⟩, ⟨⟨true,4574717900⟩,⟨true,4561989755⟩⟩,
        ⟨⟨false,464282744⟩,⟨false,465951998⟩⟩, ⟨⟨true,48523457⟩,⟨true,48308912⟩⟩,
        ⟨⟨false,5109253⟩,⟨false,5136597⟩⟩, ⟨⟨true,550734⟩,⟨true,547154⟩⟩,
        ⟨⟨false,59129⟩,⟨false,59725⟩⟩, ⟨⟨true,6615⟩,⟨true,6381⟩⟩,
        ⟨⟨false,630⟩,⟨false,831⟩⟩, ⟨⟨true,198⟩,⟨true,6⟩⟩, ⟨⟨true,61⟩,⟨false,133⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,6105215010383⟩,⟨false,6107443172981⟩⟩, [
        ⟨⟨false,6082076805760⟩,⟨false,6084317658035⟩⟩,
        ⟨⟨true,491045733851⟩,⟨true,490412788846⟩⟩,
        ⟨⟨false,46101178636⟩,⟨false,46194559836⟩⟩, ⟨⟨true,4549667936⟩,⟨true,4536979391⟩⟩,
        ⟨⟨false,461752484⟩,⟨false,463414493⟩⟩, ⟨⟨true,48248807⟩,⟨true,48035285⟩⟩,
        ⟨⟨false,5079700⟩,⟨false,5106943⟩⟩, ⟨⟨true,547514⟩,⟨true,543897⟩⟩,
        ⟨⟨false,58756⟩,⟨false,59404⟩⟩, ⟨⟨true,6591⟩,⟨true,6313⟩⟩,
        ⟨⟨false,609⟩,⟨false,858⟩⟩, ⟨⟨true,215⟩,⟨false,26⟩⟩], [
        ⟨⟨false,6105215010383⟩,⟨false,6107443172981⟩⟩,
        ⟨⟨true,493323814790⟩,⟨true,492690087345⟩⟩,
        ⟨⟨false,46332967809⟩,⟨false,46426629530⟩⟩, ⟨⟨true,4573832433⟩,⟨true,4561093577⟩⟩,
        ⟨⟨false,464302722⟩,⟨false,465972354⟩⟩, ⟨⟨true,48523005⟩,⟨true,48308405⟩⟩,
        ⟨⟨false,5109245⟩,⟨false,5136637⟩⟩, ⟨⟨true,550751⟩,⟨true,547123⟩⟩,
        ⟨⟨false,59113⟩,⟨false,59757⟩⟩, ⟨⟨true,6632⟩,⟨true,6350⟩⟩,
        ⟨⟨false,614⟩,⟨false,863⟩⟩, ⟨⟨true,215⟩,⟨false,25⟩⟩, ⟨⟨true,77⟩,⟨false,165⟩⟩,
        ⟨⟨true,145⟩,⟨false,95⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,6194194861291⟩,⟨false,6196451687379⟩⟩, [
        ⟨⟨false,6170973651083⟩,⟨false,6173243396961⟩⟩,
        ⟨⟨true,487287980740⟩,⟨true,486648581791⟩⟩,
        ⟨⟨false,46266616580⟩,⟨false,46360504421⟩⟩, ⟨⟨true,4542101044⟩,⟨true,4529380183⟩⟩,
        ⟨⟨false,462110543⟩,⟨false,463774709⟩⟩, ⟨⟨true,48231368⟩,⟨true,48017678⟩⟩,
        ⟨⟨false,5080550⟩,⟨false,5107846⟩⟩, ⟨⟨true,547492⟩,⟨true,543827⟩⟩,
        ⟨⟨false,58740⟩,⟨false,59436⟩⟩, ⟨⟨true,6607⟩,⟨true,6281⟩⟩,
        ⟨⟨false,593⟩,⟨false,890⟩⟩, ⟨⟨true,231⟩,⟨false,58⟩⟩], [
        ⟨⟨false,6194194861291⟩,⟨false,6196451687379⟩⟩,
        ⟨⟨true,489562265518⟩,⟨true,488922089031⟩⟩,
        ⟨⟨false,46498585479⟩,⟨false,46592753746⟩⟩, ⟨⟨true,4566256779⟩,⟨true,4553485597⟩⟩,
        ⟨⟨false,464661219⟩,⟨false,466333009⟩⟩, ⟨⟨true,48505544⟩,⟨true,48290776⟩⟩,
        ⟨⟨false,5110096⟩,⟨false,5137540⟩⟩, ⟨⟨true,550729⟩,⟨true,547052⟩⟩,
        ⟨⟨false,59097⟩,⟨false,59789⟩⟩, ⟨⟨true,6648⟩,⟨true,6318⟩⟩,
        ⟨⟨false,598⟩,⟨false,895⟩⟩, ⟨⟨true,231⟩,⟨false,57⟩⟩, ⟨⟨true,93⟩,⟨false,197⟩⟩,
        ⟨⟨true,161⟩,⟨false,127⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,6233874669341⟩,⟨false,6236148465150⟩⟩, [
        ⟨⟨false,6210547052996⟩,⟨false,6212833930352⟩⟩,
        ⟨⟨true,484410766033⟩,⟨true,483768281885⟩⟩,
        ⟨⟨false,46478756050⟩,⟨false,46573063132⟩⟩, ⟨⟨true,4526238160⟩,⟨true,4513473267⟩⟩,
        ⟨⟨false,463313066⟩,⟨false,464981479⟩⟩, ⟨⟨true,48139029⟩,⟨true,47924891⟩⟩,
        ⟨⟨false,5087710⟩,⟨false,5115090⟩⟩, ⟨⟨true,546953⟩,⟨true,543235⟩⟩,
        ⟨⟨false,58760⟩,⟨false,59504⟩⟩, ⟨⟨true,6623⟩,⟨true,6249⟩⟩,
        ⟨⟨false,577⟩,⟨false,922⟩⟩, ⟨⟨true,247⟩,⟨false,90⟩⟩], [
        ⟨⟨false,6233874669341⟩,⟨false,6236148465150⟩⟩,
        ⟨⟨true,486677094408⟩,⟨true,486033837474⟩⟩,
        ⟨⟨false,46711328116⟩,⟨false,46805915740⟩⟩, ⟨⟨true,4550347564⟩,⟨true,4537532306⟩⟩,
        ⟨⟨false,465867342⟩,⟨false,467543390⟩⟩, ⟨⟨true,48412921⟩,⟨true,48197703⟩⟩,
        ⟨⟨false,5117279⟩,⟨false,5144807⟩⟩, ⟨⟨true,550186⟩,⟨true,546458⟩⟩,
        ⟨⟨false,59117⟩,⟨false,59857⟩⟩, ⟨⟨true,6664⟩,⟨true,6286⟩⟩,
        ⟨⟨false,582⟩,⟨false,927⟩⟩, ⟨⟨true,247⟩,⟨false,89⟩⟩, ⟨⟨true,109⟩,⟨false,229⟩⟩,
        ⟨⟨true,177⟩,⟨false,159⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,6250993141142⟩,⟨false,6253276097189⟩⟩, [
        ⟨⟨false,6227573518586⟩,⟨false,6229869637657⟩⟩,
        ⟨⟨true,482650433724⟩,⟨true,482006260938⟩⟩,
        ⟨⟨false,46662038833⟩,⟨false,46756624114⟩⟩, ⟨⟨true,4507019047⟩,⟨true,4494212886⟩⟩,
        ⟨⟨false,465342803⟩,⟨false,467016766⟩⟩, ⟨⟨true,47923165⟩,⟨true,47708298⟩⟩,
        ⟨⟨false,5110804⟩,⟨false,5138318⟩⟩, ⟨⟨true,544483⟩,⟨true,540709⟩⟩,
        ⟨⟨false,59007⟩,⟨false,59799⟩⟩, ⟨⟨true,6619⟩,⟨true,6197⟩⟩,
        ⟨⟨false,561⟩,⟨false,954⟩⟩, ⟨⟨true,263⟩,⟨false,122⟩⟩], [
        ⟨⟨false,6250993141142⟩,⟨false,6253276097189⟩⟩,
        ⟨⟨true,484907113402⟩,⟨true,484262171326⟩⟩,
        ⟨⟨false,46895629864⟩,⟨false,46990496072⟩⟩, ⟨⟨true,4531020070⟩,⟨true,4518163450⟩⟩,
        ⟨⟨false,467908686⟩,⟨false,469590302⟩⟩, ⟨⟨true,48195807⟩,⟨true,47979855⟩⟩,
        ⟨⟨false,5140512⟩,⟨false,5168171⟩⟩, ⟨⟨true,547702⟩,⟨true,543917⟩⟩,
        ⟨⟨false,59365⟩,⟨false,60154⟩⟩, ⟨⟨true,6660⟩,⟨true,6233⟩⟩,
        ⟨⟨false,566⟩,⟨false,959⟩⟩, ⟨⟨true,263⟩,⟨false,121⟩⟩, ⟨⟨true,125⟩,⟨false,261⟩⟩,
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
        (hz : (⟨⟨true,666050312980⟩,⟨true,655478085790⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 2 bands d0 d1 θ :=
    enclose (p := 2) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,666050312980⟩,⟨true,655478085790⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA112) (ab := accB112)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z20B1
