import Discharge.CalEarly.P2Z47D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z47B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P2Z47D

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

private def midA : Iv := ⟨⟨false,14732428160005⟩,⟨false,14734506407144⟩⟩
private def halfA : Iv := ⟨⟨false,3797625321843⟩,⟨false,3797673046976⟩⟩
private def midB : Iv := ⟨⟨false,22540677395551⟩,⟨false,22542871318250⟩⟩
private def halfB : Iv := ⟨⟨false,4010623913699⟩,⟨false,4010691864133⟩⟩
private def midDiff : Iv := ⟨⟨true,7808364911107⟩,⟨true,7808249235543⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3888962858431⟩,⟨true,3888903041827⟩⟩,
    ⟨⟨false,129413021052⟩,⟨false,129413445965⟩⟩, ⟨⟨false,820626331⟩,⟨false,820724291⟩⟩,
    ⟨⟨true,15696500⟩,⟨true,15695480⟩⟩, ⟨⟨true,774845⟩,⟨true,774776⟩⟩,
    ⟨⟨false,14955⟩,⟨false,14961⟩⟩, ⟨⟨false,816⟩,⟨false,819⟩⟩, ⟨⟨true,10⟩,⟨true,8⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3888902717516⟩,⟨false,3888963215217⟩⟩,
    ⟨⟨false,131982738617⟩,⟨false,131983729179⟩⟩, ⟨⟨false,1173321095⟩,⟨false,1173418857⟩⟩,
    ⟨⟨true,13621095⟩,⟨true,13620966⟩⟩, ⟨⟨true,1041691⟩,⟨true,1041593⟩⟩,
    ⟨⟨false,10946⟩,⟨false,10949⟩⟩, ⟨⟨false,1348⟩,⟨false,1352⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1161532817745⟩,⟨false,1161862270561⟩⟩, [
        ⟨⟨false,1155297526232⟩,⟨false,1155630673863⟩⟩,
        ⟨⟨true,119528523401⟩,⟨true,119422815376⟩⟩,
        ⟨⟨false,12423066204⟩,⟨false,12442030767⟩⟩, ⟨⟨true,1303163416⟩,⟨true,1300286489⟩⟩,
        ⟨⟨false,136906079⟩,⟨false,137309042⟩⟩, ⟨⟨true,14550711⟩,⟨true,14496764⟩⟩,
        ⟨⟨false,1543344⟩,⟨false,1550384⟩⟩, ⟨⟨true,166060⟩,⟨true,165137⟩⟩,
        ⟨⟨false,17740⟩,⟨false,17887⟩⟩, ⟨⟨true,1956⟩,⟨true,1895⟩⟩,
        ⟨⟨false,184⟩,⟨false,234⟩⟩, ⟨⟨true,49⟩,⟨false,2⟩⟩], [
        ⟨⟨false,1161532817745⟩,⟨false,1161862270561⟩⟩,
        ⟨⟨true,120181236433⟩,⟨true,120075464600⟩⟩,
        ⟨⟨false,12491785136⟩,⟨false,12510806760⟩⟩, ⟨⟨true,1310451864⟩,⟨true,1307563254⟩⟩,
        ⟨⟨false,137680804⟩,⟨false,138085641⟩⟩, ⟨⟨true,14633884⟩,⟨true,14579673⟩⟩,
        ⟨⟨false,1552262⟩,⟨false,1559335⟩⟩, ⟨⟨true,167030⟩,⟨true,166100⟩⟩,
        ⟨⟨false,17847⟩,⟨false,17993⟩⟩, ⟨⟨true,1967⟩,⟨true,1908⟩⟩,
        ⟨⟨false,185⟩,⟨false,235⟩⟩, ⟨⟨true,49⟩,⟨false,2⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1961918040700⟩,⟨false,1962423603084⟩⟩, [
        ⟨⟨false,1953428073818⟩,⟨false,1953939455905⟩⟩,
        ⟨⟨true,179129226454⟩,⟨true,178960581298⟩⟩,
        ⟨⟨false,16919207076⟩,⟨false,16947035906⟩⟩, ⟨⟨true,1647695697⟩,⟨true,1643800152⟩⟩,
        ⟨⟨false,163439005⟩,⟨false,163949134⟩⟩, ⟨⟨true,16631684⟩,⟨true,16566955⟩⟩,
        ⟨⟨false,1706359⟩,⟨false,1714477⟩⟩, ⟨⟨true,179123⟩,⟨true,178069⟩⟩,
        ⟨⟨false,18753⟩,⟨false,18957⟩⟩, ⟨⟨true,2065⟩,⟨true,1955⟩⟩,
        ⟨⟨false,170⟩,⟨false,268⟩⟩, ⟨⟨true,81⟩,⟨false,18⟩⟩], [
        ⟨⟨false,1961918040700⟩,⟨false,1962423603084⟩⟩,
        ⟨⟨true,179954216332⟩,⟨true,179785495859⟩⟩,
        ⟨⟨false,17001232078⟩,⟨false,17029133240⟩⟩, ⟨⟨true,1656024759⟩,⟨true,1652115138⟩⟩,
        ⟨⟨false,164295493⟩,⟨false,164807783⟩⟩, ⟨⟨true,16721378⟩,⟨true,16656363⟩⟩,
        ⟨⟨false,1715795⟩,⟨false,1723951⟩⟩, ⟨⟨true,180134⟩,⟨true,179073⟩⟩,
        ⟨⟨false,18862⟩,⟨false,19064⟩⟩, ⟨⟨true,2076⟩,⟨true,1968⟩⟩,
        ⟨⟨false,171⟩,⟨false,269⟩⟩, ⟨⟨true,81⟩,⟨false,18⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2497277873498⟩,⟨false,2497867494828⟩⟩, [
        ⟨⟨false,2488211000000⟩,⟨false,2488807353236⟩⟩,
        ⟨⟨true,203566223062⟩,⟨true,203360124158⟩⟩,
        ⟨⟨false,18069633283⟩,⟨false,18101017747⟩⟩, ⟨⟨true,1703800366⟩,⟨true,1699636052⟩⟩,
        ⟨⟨false,166217119⟩,⟨false,166745900⟩⟩, ⟨⟨true,16774079⟩,⟨true,16708088⟩⟩,
        ⟨⟨false,1713636⟩,⟨false,1721871⟩⟩, ⟨⟨true,179534⟩,⟨true,178427⟩⟩,
        ⟨⟨false,18753⟩,⟨false,19005⟩⟩, ⟨⟨true,2097⟩,⟨true,1939⟩⟩,
        ⟨⟨false,154⟩,⟨false,300⟩⟩, ⟨⟨true,113⟩,⟨false,34⟩⟩], [
        ⟨⟨false,2497277873498⟩,⟨false,2497867494828⟩⟩,
        ⟨⟨true,204419218836⟩,⟨true,204213038485⟩⟩,
        ⟨⟨false,18153051421⟩,⟨false,18184511211⟩⟩, ⟨⟨true,1712200505⟩,⟨true,1708021817⟩⟩,
        ⟨⟨false,167077268⟩,⟨false,167608230⟩⟩, ⟨⟨true,16863968⟩,⟨true,16797684⟩⟩,
        ⟨⟨false,1723084⟩,⟨false,1731356⟩⟩, ⟨⟨true,180545⟩,⟨true,179433⟩⟩,
        ⟨⟨false,18862⟩,⟨false,19112⟩⟩, ⟨⟨true,2108⟩,⟨true,1952⟩⟩,
        ⟨⟨false,155⟩,⟨false,301⟩⟩, ⟨⟨true,113⟩,⟨false,34⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2844871345762⟩,⟨false,2845493844140⟩⟩, [
        ⟨⟨false,2835744838687⟩,⟨false,2836374235538⟩⟩,
        ⟨⟨true,209309135080⟩,⟨true,209080471838⟩⟩,
        ⟨⟨false,18188247213⟩,⟨false,18220571665⟩⟩, ⟨⟨true,1706558488⟩,⟨true,1702360688⟩⟩,
        ⟨⟨false,166283333⟩,⟨false,166813302⟩⟩, ⟨⟨true,16775808⟩,⟨true,16709740⟩⟩,
        ⟨⟨false,1713659⟩,⟨false,1721942⟩⟩, ⟨⟨true,179566⟩,⟨true,178411⟩⟩,
        ⟨⟨false,18737⟩,⟨false,19037⟩⟩, ⟨⟨true,2129⟩,⟨true,1923⟩⟩,
        ⟨⟨false,138⟩,⟨false,332⟩⟩, ⟨⟨true,145⟩,⟨false,50⟩⟩], [
        ⟨⟨false,2844871345762⟩,⟨false,2845493844140⟩⟩,
        ⟨⟨true,210163503234⟩,⟨true,209934755568⟩⟩,
        ⟨⟨false,18271698638⟩,⟨false,18304098659⟩⟩, ⟨⟨true,1714959477⟩,⟨true,1710747291⟩⟩,
        ⟨⟨false,167143503⟩,⟨false,167675653⟩⟩, ⟨⟨true,16865697⟩,⟨true,16799336⟩⟩,
        ⟨⟨false,1723107⟩,⟨false,1731427⟩⟩, ⟨⟨true,180577⟩,⟨true,179417⟩⟩,
        ⟨⟨false,18846⟩,⟨false,19144⟩⟩, ⟨⟨true,2140⟩,⟨true,1936⟩⟩,
        ⟨⟨false,139⟩,⟨false,333⟩⟩, ⟨⟨true,145⟩,⟨false,50⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,3063930927647⟩,⟨false,3064574976215⟩⟩, [
        ⟨⟨false,3054778410480⟩,⟨false,3055429475688⟩⟩,
        ⟨⟨true,206498610885⟩,⟨true,206256008038⟩⟩,
        ⟨⟨false,18239946579⟩,⟨false,18272664035⟩⟩, ⟨⟨true,1705472265⟩,⟨true,1701261825⟩⟩,
        ⟨⟨false,166307843⟩,⟨false,166838257⟩⟩, ⟨⟨true,16775247⟩,⟨true,16709123⟩⟩,
        ⟨⟨false,1713654⟩,⟨false,1721985⟩⟩, ⟨⟨true,179582⟩,⟨true,178379⟩⟩,
        ⟨⟨false,18721⟩,⟨false,19069⟩⟩, ⟨⟨true,2145⟩,⟨true,1891⟩⟩,
        ⟨⟨false,122⟩,⟨false,364⟩⟩, ⟨⟨true,161⟩,⟨false,82⟩⟩], [
        ⟨⟨false,3063930927647⟩,⟨false,3064574976215⟩⟩,
        ⟨⟨true,207352431061⟩,⟨true,207109747062⟩⟩,
        ⟨⟨false,18323410340⟩,⟨false,18356203426⟩⟩, ⟨⟨true,1713872962⟩,⟨true,1709648132⟩⟩,
        ⟨⟨false,167168021⟩,⟨false,167700616⟩⟩, ⟨⟨true,16865136⟩,⟨true,16798719⟩⟩,
        ⟨⟨false,1723102⟩,⟨false,1731470⟩⟩, ⟨⟨true,180593⟩,⟨true,179385⟩⟩,
        ⟨⟨false,18830⟩,⟨false,19176⟩⟩, ⟨⟨true,2156⟩,⟨true,1904⟩⟩,
        ⟨⟨false,123⟩,⟨false,365⟩⟩, ⟨⟨true,161⟩,⟨false,82⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩,
        ⟨⟨true,144⟩,⟨false,96⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,3197934134844⟩,⟨false,3198602275272⟩⟩, [
        ⟨⟨false,3188656205327⟩,⟨false,3189331669315⟩⟩,
        ⟨⟨true,200826017754⟩,⟨true,200574547267⟩⟩,
        ⟨⟨false,18489992125⟩,⟨false,18523383582⟩⟩, ⟨⟨true,1694044197⟩,⟨true,1689787165⟩⟩,
        ⟨⟨false,166847139⟩,⟨false,167380699⟩⟩, ⟨⟨true,16749099⟩,⟨true,16682742⟩⟩,
        ⟨⟨false,1714931⟩,⟨false,1723320⟩⟩, ⟨⟨true,179540⟩,⟨true,178289⟩⟩,
        ⟨⟨false,18705⟩,⟨false,19101⟩⟩, ⟨⟨true,2161⟩,⟨true,1859⟩⟩,
        ⟨⟨false,106⟩,⟨false,396⟩⟩, ⟨⟨true,177⟩,⟨false,114⟩⟩], [
        ⟨⟨false,3197934134844⟩,⟨false,3198602275272⟩⟩,
        ⟨⟨true,201674104916⟩,⟨true,201422561389⟩⟩,
        ⟨⟨false,18573726555⟩,⟨false,18607193491⟩⟩, ⟨⟨true,1702431775⟩,⟨true,1698160311⟩⟩,
        ⟨⟨false,167707968⟩,⟨false,168243714⟩⟩, ⟨⟨true,16838956⟩,⟨true,16772306⟩⟩,
        ⟨⟨false,1724381⟩,⟨false,1732806⟩⟩, ⟨⟨true,180551⟩,⟨true,179295⟩⟩,
        ⟨⟨false,18814⟩,⟨false,19208⟩⟩, ⟨⟨true,2172⟩,⟨true,1872⟩⟩,
        ⟨⟨false,107⟩,⟨false,397⟩⟩, ⟨⟨true,177⟩,⟨false,114⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩,
        ⟨⟨true,160⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,3277503691840⟩,⟨false,3278192723545⟩⟩, [
        ⟨⟨false,3268016030508⟩,⟨false,3268712681933⟩⟩,
        ⟨⟨true,195104963663⟩,⟨true,194847730734⟩⟩,
        ⟨⟨false,18908202416⟩,⟨false,18942341644⟩⟩, ⟨⟨true,1663050677⟩,⟨true,1658717090⟩⟩,
        ⟨⟨false,169174352⟩,⟨false,169715686⟩⟩, ⟨⟨true,16572176⟩,⟨true,16505019⟩⟩,
        ⟨⟨false,1728523⟩,⟨false,1737023⟩⟩, ⟨⟨true,178503⟩,⟨true,177201⟩⟩,
        ⟨⟨false,18764⟩,⟨false,19209⟩⟩, ⟨⟨true,2176⟩,⟨true,1826⟩⟩, ⟨⟨false,90⟩,⟨false,428⟩⟩,
        ⟨⟨true,193⟩,⟨false,146⟩⟩], [
        ⟨⟨false,3277503691840⟩,⟨false,3278192723545⟩⟩,
        ⟨⟨true,195937508429⟩,⟨true,195680211099⟩⟩,
        ⟨⟨false,18993104102⟩,⟨false,19027318810⟩⟩, ⟨⟨true,1671349496⟩,⟨true,1667001407⟩⟩,
        ⟨⟨false,170042003⟩,⟨false,170585544⟩⟩, ⟨⟨true,16661504⟩,⟨true,16594052⟩⟩,
        ⟨⟨false,1738016⟩,⟨false,1746550⟩⟩, ⟨⟨true,179513⟩,⟨true,178202⟩⟩,
        ⟨⟨false,18874⟩,⟨false,19316⟩⟩, ⟨⟨true,2187⟩,⟨true,1839⟩⟩, ⟨⟨false,91⟩,⟨false,429⟩⟩,
        ⟨⟨true,193⟩,⟨false,146⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩, ⟨⟨true,176⟩,⟨false,160⟩⟩,
        ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,3323366162511⟩,⟨false,3324071093903⟩⟩, [
        ⟨⟨false,3313638677217⟩,⟨false,3314351439598⟩⟩,
        ⟨⟨true,190452318729⟩,⟨true,190191300355⟩⟩,
        ⟨⟨false,19386013570⟩,⟨false,19420822770⟩⟩, ⟨⟨true,1613633699⟩,⟨true,1609204515⟩⟩,
        ⟨⟨false,174320896⟩,⟨false,174874760⟩⟩, ⟨⟨true,16032581⟩,⟨true,15963748⟩⟩,
        ⟨⟨false,1785458⟩,⟨false,1794200⟩⟩, ⟨⟨true,172476⟩,⟨true,171104⟩⟩,
        ⟨⟨false,19386⟩,⟨false,19881⟩⟩, ⟨⟨true,2129⟩,⟨true,1731⟩⟩, ⟨⟨false,75⟩,⟨false,461⟩⟩,
        ⟨⟨true,209⟩,⟨false,178⟩⟩], [
        ⟨⟨false,3323366162511⟩,⟨false,3324071093903⟩⟩,
        ⟨⟨true,191260060403⟩,⟨true,190998983692⟩⟩,
        ⟨⟨false,19473498484⟩,⟨false,19508383805⟩⟩, ⟨⟨true,1621661632⟩,⟨true,1617217767⟩⟩,
        ⟨⟨false,175217139⟩,⟨false,175773244⟩⟩, ⟨⟨true,16118872⟩,⟨true,16049736⟩⟩,
        ⟨⟨false,1795277⟩,⟨false,1804053⟩⟩, ⟨⟨true,173452⟩,⟨true,172070⟩⟩,
        ⟨⟨false,19501⟩,⟨false,19993⟩⟩, ⟨⟨true,2140⟩,⟨true,1744⟩⟩, ⟨⟨false,76⟩,⟨false,462⟩⟩,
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
    ⟨true, ⟨⟨false,3117791088926⟩,⟨false,3119116671168⟩⟩, [
        ⟨⟨false,3100214999760⟩,⟨false,3101546900174⟩⟩,
        ⟨⟨true,328822649040⟩,⟨true,328469890060⟩⟩,
        ⟨⟨false,35013444162⟩,⟨false,35075158783⟩⟩, ⟨⟨true,3763562665⟩,⟨true,3754193203⟩⟩,
        ⟨⟨false,404794998⟩,⟨false,406120149⟩⟩, ⟨⟨true,44060616⟩,⟨true,43880820⟩⟩,
        ⟨⟨false,4780926⟩,⟨false,4804701⟩⟩, ⟨⟨true,526485⟩,⟨true,523373⟩⟩,
        ⟨⟨false,57536⟩,⟨false,57965⟩⟩, ⟨⟨true,6424⟩,⟨true,6338⟩⟩,
        ⟨⟨false,679⟩,⟨false,734⟩⟩, ⟨⟨true,103⟩,⟨true,54⟩⟩], [
        ⟨⟨false,3117791088926⟩,⟨false,3119116671168⟩⟩,
        ⟨⟨true,330707946628⟩,⟨true,330354483345⟩⟩,
        ⟨⟨false,35216656344⟩,⟨false,35278604501⟩⟩, ⟨⟨true,3785635417⟩,⟨true,3776222620⟩⟩,
        ⟨⟨false,407195236⟩,⟨false,408527186⟩⟩, ⟨⟨true,44324370⟩,⟨true,44143593⟩⟩,
        ⟨⟨false,4809822⟩,⟨false,4833733⟩⟩, ⟨⟨true,529696⟩,⟨true,526563⟩⟩,
        ⟨⟨false,57891⟩,⟨false,58324⟩⟩, ⟨⟨true,6464⟩,⟨true,6376⟩⟩,
        ⟨⟨false,684⟩,⟨false,739⟩⟩, ⟨⟨true,105⟩,⟨true,54⟩⟩, ⟨⟨true,13⟩,⟨false,37⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,4751568071956⟩,⟨false,4753472377354⟩⟩, [
        ⟨⟨false,4729110842248⟩,⟨false,4731024748546⟩⟩,
        ⟨⟨true,454157424267⟩,⟨true,453647876962⟩⟩,
        ⟨⟨false,44746362581⟩,⟨false,44829756231⟩⟩, ⟨⟨true,4531206711⟩,⟨true,4519326672⟩⟩,
        ⟨⟨false,465562895⟩,⟨false,467156312⟩⟩, ⟨⟨true,48959967⟩,⟨true,48752729⟩⟩,
        ⟨⟨false,5174873⟩,⟨false,5201411⟩⟩, ⟨⟨true,558875⟩,⟨true,555463⟩⟩,
        ⟨⟨false,60150⟩,⟨false,60645⟩⟩, ⟨⟨true,6668⟩,⟨true,6530⟩⟩,
        ⟨⟨false,675⟩,⟨false,779⟩⟩, ⟨⟨true,135⟩,⟨true,38⟩⟩], [
        ⟨⟨false,4751568071956⟩,⟨false,4753472377354⟩⟩,
        ⟨⟨true,456426601784⟩,⟨true,455916201314⟩⟩,
        ⟨⟨false,44980052048⟩,⟨false,45063725573⟩⟩, ⟨⟨true,4555729640⟩,⟨true,4543799602⟩⟩,
        ⟨⟨false,468160728⟩,⟨false,469761743⟩⟩, ⟨⟨true,49239914⟩,⟨true,49031603⟩⟩,
        ⟨⟨false,5205090⟩,⟨false,5231775⟩⟩, ⟨⟨true,562196⟩,⟨true,558763⟩⟩,
        ⟨⟨false,60514⟩,⟨false,61016⟩⟩, ⟨⟨true,6709⟩,⟨true,6569⟩⟩,
        ⟨⟨false,680⟩,⟨false,784⟩⟩, ⟨⟨true,137⟩,⟨true,38⟩⟩, ⟨⟨true,29⟩,⟨false,69⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,5579760162655⟩,⟨false,5581899689694⟩⟩, [
        ⟨⟨false,5556338828583⟩,⟨false,5558489134038⟩⟩,
        ⟨⟨true,493494769704⟩,⟨true,492916578330⟩⟩,
        ⟨⟨false,46668891302⟩,⟨false,46758792870⟩⟩, ⟨⟨true,4628397196⟩,⟨true,4616015472⟩⟩,
        ⟨⟨false,470538092⟩,⟨false,472167163⟩⟩, ⟨⟨true,49223366⟩,⟨true,49013668⟩⟩,
        ⟨⟨false,5188765⟩,⟨false,5215498⟩⟩, ⟨⟨true,559659⟩,⟨true,556192⟩⟩,
        ⟨⟨false,60170⟩,⟨false,60713⟩⟩, ⟨⟨true,6700⟩,⟨true,6514⟩⟩,
        ⟨⟨false,659⟩,⟨false,811⟩⟩, ⟨⟨true,167⟩,⟨true,22⟩⟩], [
        ⟨⟨false,5579760162655⟩,⟨false,5581899689694⟩⟩,
        ⟨⟨true,495812465091⟩,⟨true,495233389889⟩⟩,
        ⟨⟨false,46905075754⟩,⟨false,46995263739⟩⟩, ⟨⟨true,4653051612⟩,⟨true,4640619271⟩⟩,
        ⟨⟨false,473142899⟩,⟨false,474779618⟩⟩, ⟨⟨true,49503692⟩,⟨true,49292915⟩⟩,
        ⟨⟨false,5219002⟩,⟨false,5245880⟩⟩, ⟨⟨true,562981⟩,⟨true,559492⟩⟩,
        ⟨⟨false,60534⟩,⟨false,61084⟩⟩, ⟨⟨true,6741⟩,⟨true,6553⟩⟩,
        ⟨⟨false,664⟩,⟨false,816⟩⟩, ⟨⟨true,169⟩,⟨true,22⟩⟩, ⟨⟨true,45⟩,⟨false,101⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,5985887141229⟩,⟨false,5988113802463⟩⟩, [
        ⟨⟨false,5962386344911⟩,⟨false,5964623960129⟩⟩,
        ⟨⟨true,500760296151⟩,⟨true,500152115070⟩⟩,
        ⟨⟨false,46826965537⟩,⟨false,46918168251⟩⟩, ⟨⟨true,4632236719⟩,⟨true,4619806638⟩⟩,
        ⟨⟨false,470633878⟩,⟨false,472264711⟩⟩, ⟨⟨true,49225949⟩,⟨true,49016153⟩⟩,
        ⟨⟨false,5188812⟩,⟨false,5215593⟩⟩, ⟨⟨true,559691⟩,⟨true,556176⟩⟩,
        ⟨⟨false,60154⟩,⟨false,60745⟩⟩, ⟨⟨true,6732⟩,⟨true,6498⟩⟩,
        ⟨⟨false,643⟩,⟨false,843⟩⟩, ⟨⟨true,199⟩,⟨true,6⟩⟩], [
        ⟨⟨false,5985887141229⟩,⟨false,5988113802463⟩⟩,
        ⟨⟨true,503079902147⟩,⟨true,502470831975⟩⟩,
        ⟨⟨false,47063198133⟩,⟨false,47154687658⟩⟩, ⟨⟨true,4656892412⟩,⟨true,4644411695⟩⟩,
        ⟨⟨false,473238719⟩,⟨false,474877202⟩⟩, ⟨⟨true,49506278⟩,⟨true,49295402⟩⟩,
        ⟨⟨false,5219049⟩,⟨false,5245975⟩⟩, ⟨⟨true,563013⟩,⟨true,559476⟩⟩,
        ⟨⟨false,60518⟩,⟨false,61116⟩⟩, ⟨⟨true,6773⟩,⟨true,6537⟩⟩,
        ⟨⟨false,648⟩,⟨false,848⟩⟩, ⟨⟨true,201⟩,⟨true,6⟩⟩, ⟨⟨true,61⟩,⟨false,133⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,6178536996538⟩,⟨false,6180806193737⟩⟩, [
        ⟨⟨false,6155015072900⟩,⟨false,6157295331284⟩⟩,
        ⟨⟨true,498442665435⟩,⟨true,497821155936⟩⟩,
        ⟨⟨false,46868944568⟩,⟨false,46960474196⟩⟩, ⟨⟨true,4631360744⟩,⟨true,4618920472⟩⟩,
        ⟨⟨false,470653606⟩,⟨false,472284805⟩⟩, ⟨⟨true,49225501⟩,⟨true,49015653⟩⟩,
        ⟨⟨false,5188804⟩,⟨false,5215633⟩⟩, ⟨⟨true,559708⟩,⟨true,556145⟩⟩,
        ⟨⟨false,60138⟩,⟨false,60777⟩⟩, ⟨⟨true,6749⟩,⟨true,6467⟩⟩,
        ⟨⟨false,627⟩,⟨false,875⟩⟩, ⟨⟨true,216⟩,⟨false,25⟩⟩], [
        ⟨⟨false,6178536996538⟩,⟨false,6180806193737⟩⟩,
        ⟨⟨true,500761829568⟩,⟨true,500139433526⟩⟩,
        ⟨⟨false,47105187114⟩,⟨false,47197003563⟩⟩, ⟨⟨true,4656016203⟩,⟨true,4643525291⟩⟩,
        ⟨⟨false,473258452⟩,⟨false,474897303⟩⟩, ⟨⟨true,49505830⟩,⟨true,49294902⟩⟩,
        ⟨⟨false,5219041⟩,⟨false,5246015⟩⟩, ⟨⟨true,563030⟩,⟨true,559445⟩⟩,
        ⟨⟨false,60502⟩,⟨false,61148⟩⟩, ⟨⟨true,6790⟩,⟨true,6506⟩⟩,
        ⟨⟨false,632⟩,⟨false,880⟩⟩, ⟨⟨true,218⟩,⟨false,25⟩⟩, ⟨⟨true,77⟩,⟨false,165⟩⟩,
        ⟨⟨true,145⟩,⟨false,95⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,6266935881672⟩,⟨false,6269233770597⟩⟩, [
        ⟨⟨false,6243331693063⟩,⟨false,6245640858936⟩⟩,
        ⟨⟨true,494713874413⟩,⟨true,494086254263⟩⟩,
        ⟨⟨false,47032931147⟩,⟨false,47124938313⟩⟩, ⟨⟨true,4623867450⟩,⟨true,4611396823⟩⟩,
        ⟨⟨false,471007878⟩,⟨false,472641109⟩⟩, ⟨⟨true,49208261⟩,⟨true,48998251⟩⟩,
        ⟨⟨false,5189643⟩,⟨false,5216525⟩⟩, ⟨⟨true,559688⟩,⟨true,556075⟩⟩,
        ⟨⟨false,60122⟩,⟨false,60809⟩⟩, ⟨⟨true,6765⟩,⟨true,6435⟩⟩,
        ⟨⟨false,611⟩,⟨false,907⟩⟩, ⟨⟨true,232⟩,⟨false,57⟩⟩], [
        ⟨⟨false,6266935881672⟩,⟨false,6269233770597⟩⟩,
        ⟨⟨true,497029279861⟩,⟨true,496400777743⟩⟩,
        ⟨⟨false,47269351492⟩,⟨false,47361645382⟩⟩, ⟨⟨true,4648514245⟩,⟨true,4635992975⟩⟩,
        ⟨⟨false,473613154⟩,⟨false,475254043⟩⟩, ⟨⟨true,49488569⟩,⟨true,49277477⟩⟩,
        ⟨⟨false,5219881⟩,⟨false,5246907⟩⟩, ⟨⟨true,563010⟩,⟨true,559375⟩⟩,
        ⟨⟨false,60486⟩,⟨false,61180⟩⟩, ⟨⟨true,6806⟩,⟨true,6474⟩⟩,
        ⟨⟨false,616⟩,⟨false,912⟩⟩, ⟨⟨true,234⟩,⟨false,57⟩⟩, ⟨⟨true,93⟩,⟨false,197⟩⟩,
        ⟨⟨true,161⟩,⟨false,127⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,6306174780076⟩,⟨false,6308489551717⟩⟩, [
        ⟨⟨false,6282465479971⟩,⟨false,6284791678764⟩⟩,
        ⟨⟨true,491870042558⟩,⟨true,491239505817⟩⟩,
        ⟨⟨false,47242508956⟩,⟨false,47334911082⟩⟩, ⟨⟨true,4608203247⟩,⟨true,4595691241⟩⟩,
        ⟨⟨false,472194827⟩,⟨false,473832044⟩⟩, ⟨⟨true,49117155⟩,⟨true,48906721⟩⟩,
        ⟨⟨false,5196705⟩,⟨false,5223666⟩⟩, ⟨⟨true,559152⟩,⟨true,555490⟩⟩,
        ⟨⟨false,60142⟩,⟨false,60877⟩⟩, ⟨⟨true,6781⟩,⟨true,6403⟩⟩,
        ⟨⟨false,595⟩,⟨false,939⟩⟩, ⟨⟨true,248⟩,⟨false,89⟩⟩], [
        ⟨⟨false,6306174780076⟩,⟨false,6308489551717⟩⟩,
        ⟨⟨true,494177591970⟩,⟨true,493546177597⟩⟩,
        ⟨⟨false,47479524603⟩,⟨false,47572213570⟩⟩, ⟨⟨true,4632804330⟩,⟨true,4620241646⟩⟩,
        ⟨⟨false,474803659⟩,⟨false,476448535⟩⟩, ⟨⟨true,49397183⟩,⟨true,49185668⟩⟩,
        ⟨⟨false,5226964⟩,⟨false,5254072⟩⟩, ⟨⟨true,562473⟩,⟨true,558788⟩⟩,
        ⟨⟨false,60506⟩,⟨false,61248⟩⟩, ⟨⟨true,6822⟩,⟨true,6442⟩⟩,
        ⟨⟨false,600⟩,⟨false,944⟩⟩, ⟨⟨true,250⟩,⟨false,89⟩⟩, ⟨⟨true,109⟩,⟨false,229⟩⟩,
        ⟨⟨true,177⟩,⟨false,159⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,6323023955021⟩,⟨false,6325347788968⟩⟩, [
        ⟨⟨false,6299224138484⟩,⟨false,6301559473783⟩⟩,
        ⟨⟨true,490137754869⟩,⟨true,489505611002⟩⟩,
        ⟨⟨false,47422836098⟩,⟨false,47515499996⟩⟩, ⟨⟨true,4589297677⟩,⟨true,4576746920⟩⟩,
        ⟨⟨false,474191088⟩,⟨false,475833509⟩⟩, ⟨⟨true,48904889⟩,⟨true,48693770⟩⟩,
        ⟨⟨false,5219412⟩,⟨false,5246498⟩⟩, ⟨⟨true,556726⟩,⟨true,553007⟩⟩,
        ⟨⟨false,60387⟩,⟨false,61172⟩⟩, ⟨⟨true,6777⟩,⟨true,6351⟩⟩,
        ⟨⟨false,579⟩,⟨false,971⟩⟩, ⟨⟨true,264⟩,⟨false,121⟩⟩], [
        ⟨⟨false,6323023955021⟩,⟨false,6325347788968⟩⟩,
        ⟨⟨true,492435813620⟩,⟨true,491802795250⟩⟩,
        ⟨⟨false,47660853839⟩,⟨false,47753804955⟩⟩, ⟨⟨true,4613792195⟩,⟨true,4601190667⟩⟩,
        ⟨⟨false,476811331⟩,⟨false,478461427⟩⟩, ⟨⟨true,49183688⟩,⟨true,48971484⟩⟩,
        ⟨⟨false,5249805⟩,⟨false,5277039⟩⟩, ⟨⟨true,560031⟩,⟨true,556291⟩⟩,
        ⟨⟨false,60753⟩,⟨false,61543⟩⟩, ⟨⟨true,6818⟩,⟨true,6390⟩⟩,
        ⟨⟨false,584⟩,⟨false,976⟩⟩, ⟨⟨true,266⟩,⟨false,121⟩⟩, ⟨⟨true,125⟩,⟨false,261⟩⟩,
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
        (hz : (⟨⟨true,105722271902⟩,⟨true,95150044712⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 2 bands d0 d1 θ :=
    enclose (p := 2) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,105722271902⟩,⟨true,95150044712⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA112) (ab := accB112)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z47B0
