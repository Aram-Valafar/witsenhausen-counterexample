import Discharge.CalEarly.P2Z65D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z65B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P2Z65D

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

private def midA : Iv := ⟨⟨false,14807243904144⟩,⟨false,14809322591045⟩⟩
private def halfA : Iv := ⟨⟨false,3799343151801⟩,⟨false,3799390981411⟩⟩
private def midB : Iv := ⟨⟨false,22619656968343⟩,⟨false,22621851517205⟩⟩
private def halfB : Iv := ⟨⟨false,4013069912393⟩,⟨false,4013137944754⟩⟩
private def midDiff : Iv := ⟨⟨true,7812528926161⟩,⟨true,7812413064196⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3891119776366⟩,⟨true,3891058326787⟩⟩,
    ⟨⟨false,129428309893⟩,⟨false,129428737204⟩⟩, ⟨⟨false,824150919⟩,⟨false,824248924⟩⟩,
    ⟨⟨true,15660159⟩,⟨true,15659134⟩⟩, ⟨⟨true,777127⟩,⟨true,777058⟩⟩,
    ⟨⟨false,14894⟩,⟨false,14899⟩⟩, ⟨⟨false,819⟩,⟨false,822⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3891059083326⟩,⟨false,3891119052288⟩⟩,
    ⟨⟨false,132018391663⟩,⟨false,132019384846⟩⟩, ⟨⟨false,1176840093⟩,⟨false,1176937896⟩⟩,
    ⟨⟨true,13616823⟩,⟨true,13616690⟩⟩, ⟨⟨true,1045046⟩,⟨true,1044948⟩⟩,
    ⟨⟨false,10917⟩,⟨false,10921⟩⟩, ⟨⟨false,1356⟩,⟨false,1359⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1171880038290⟩,⟨false,1172213475541⟩⟩, [
        ⟨⟨false,1165587161213⟩,⟨false,1165924494887⟩⟩,
        ⟨⟨true,120613025013⟩,⟨true,120504454383⟩⟩,
        ⟨⟨false,12537430737⟩,⟨false,12556951137⟩⟩, ⟨⟨true,1315409409⟩,⟨true,1312446708⟩⟩,
        ⟨⟨false,138206048⟩,⟨false,138621019⟩⟩, ⟨⟨true,14691993⟩,⟨true,14636459⟩⟩,
        ⟨⟨false,1558430⟩,⟨false,1565673⟩⟩, ⟨⟨true,167724⟩,⟨true,166773⟩⟩,
        ⟨⟨false,17917⟩,⟨false,18070⟩⟩, ⟨⟨true,1974⟩,⟨true,1916⟩⟩,
        ⟨⟨false,185⟩,⟨false,235⟩⟩, ⟨⟨true,49⟩,⟨false,1⟩⟩], [
        ⟨⟨false,1171880038290⟩,⟨false,1172213475541⟩⟩,
        ⟨⟨true,121271853551⟩,⟨true,121163226373⟩⟩,
        ⟨⟨false,12606804193⟩,⟨false,12626382373⟩⟩, ⟨⟨true,1322768424⟩,⟨true,1319793799⟩⟩,
        ⟨⟨false,138988369⟩,⟨false,139405254⟩⟩, ⟨⟨true,14775999⟩,⟨true,14720187⟩⟩,
        ⟨⟨false,1567434⟩,⟨false,1574714⟩⟩, ⟨⟨true,168702⟩,⟨true,167747⟩⟩,
        ⟨⟨false,18025⟩,⟨false,18174⟩⟩, ⟨⟨true,1986⟩,⟨true,1927⟩⟩,
        ⟨⟨false,186⟩,⟨false,237⟩⟩, ⟨⟨true,49⟩,⟨false,1⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1977400979427⟩,⟨false,1977912353956⟩⟩, [
        ⟨⟨false,1968838002895⟩,⟨false,1969355497270⟩⟩,
        ⟨⟨true,180609000502⟩,⟨true,180435794115⟩⟩,
        ⟨⟨false,17064149526⟩,⟨false,17092781743⟩⟩, ⟨⟨true,1662369649⟩,⟨true,1658360131⟩⟩,
        ⟨⟨false,164929081⟩,⟨false,165454131⟩⟩, ⟨⟨true,16788444⟩,⟨true,16721843⟩⟩,
        ⟨⟨false,1722669⟩,⟨false,1731016⟩⟩, ⟨⟨true,180890⟩,⟨true,179806⟩⟩,
        ⟨⟨false,18940⟩,⟨false,19146⟩⟩, ⟨⟨true,2083⟩,⟨true,1976⟩⟩,
        ⟨⟨false,171⟩,⟨false,269⟩⟩, ⟨⟨true,81⟩,⟨false,17⟩⟩], [
        ⟨⟨false,1977400979427⟩,⟨false,1977912353956⟩⟩,
        ⟨⟨true,181441313319⟩,⟨true,181268041697⟩⟩,
        ⟨⟨false,17146924908⟩,⟨false,17175630334⟩⟩, ⟨⟨true,1670776975⟩,⟨true,1666753102⟩⟩,
        ⟨⟨false,165793782⟩,⟨false,166321039⟩⟩, ⟨⟨true,16879023⟩,⟨true,16812115⟩⟩,
        ⟨⟨false,1732197⟩,⟨false,1740586⟩⟩, ⟨⟨true,181910⟩,⟨true,180818⟩⟩,
        ⟨⟨false,19051⟩,⟨false,19254⟩⟩, ⟨⟨true,2095⟩,⟨true,1987⟩⟩,
        ⟨⟨false,172⟩,⟨false,271⟩⟩, ⟨⟨true,81⟩,⟨false,17⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2514850886184⟩,⟨false,2515447098045⟩⟩, [
        ⟨⟨false,2505708401380⟩,⟨false,2506311683991⟩⟩,
        ⟨⟨true,205149060811⟩,⟨true,204937406259⟩⟩,
        ⟨⟨false,18219691172⟩,⟨false,18251970434⟩⟩, ⟨⟨true,1718742896⟩,⟨true,1714458010⟩⟩,
        ⟨⟨false,167720864⟩,⟨false,168265004⟩⟩, ⟨⟨true,16931591⟩,⟨true,16863696⟩⟩,
        ⟨⟨false,1729986⟩,⟨false,1738452⟩⟩, ⟨⟨true,181304⟩,⟨true,180168⟩⟩,
        ⟨⟨false,18940⟩,⟨false,19194⟩⟩, ⟨⟨true,2115⟩,⟨true,1960⟩⟩,
        ⟨⟨false,155⟩,⟨false,301⟩⟩, ⟨⟨true,113⟩,⟨false,33⟩⟩], [
        ⟨⟨false,2514850886184⟩,⟨false,2515447098045⟩⟩,
        ⟨⟨true,206009511883⟩,⟨true,205797786702⟩⟩,
        ⟨⟨false,18303866631⟩,⟨false,18336222111⟩⟩, ⟨⟨true,1727221674⟩,⟨true,1722922130⟩⟩,
        ⟨⟨false,168589244⟩,⟨false,169135613⟩⟩, ⟨⟨true,17022366⟩,⟨true,16954160⟩⟩,
        ⟨⟨false,1739526⟩,⟨false,1748033⟩⟩, ⟨⟨true,182324⟩,⟨true,181181⟩⟩,
        ⟨⟨false,19051⟩,⟨false,19302⟩⟩, ⟨⟨true,2127⟩,⟨true,1971⟩⟩,
        ⟨⟨false,156⟩,⟨false,303⟩⟩, ⟨⟨true,113⟩,⟨false,33⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2862920881949⟩,⟨false,2863550297992⟩⟩, [
        ⟨⟨false,2853718613514⟩,⟨false,2854355275485⟩⟩,
        ⟨⟨true,210903932549⟩,⟨true,210669142630⟩⟩,
        ⟨⟨false,18338586712⟩,⟨false,18371825594⟩⟩, ⟨⟨true,1721508941⟩,⟨true,1717189935⟩⟩,
        ⟨⟨false,167787270⟩,⟨false,168332619⟩⟩, ⟨⟨true,16933325⟩,⟨true,16865352⟩⟩,
        ⟨⟨false,1730009⟩,⟨false,1738523⟩⟩, ⟨⟨true,181336⟩,⟨true,180152⟩⟩,
        ⟨⟨false,18924⟩,⟨false,19226⟩⟩, ⟨⟨true,2147⟩,⟨true,1944⟩⟩,
        ⟨⟨false,139⟩,⟨false,333⟩⟩, ⟨⟨true,145⟩,⟨false,49⟩⟩], [
        ⟨⟨false,2862920881949⟩,⟨false,2863550297992⟩⟩,
        ⟨⟨true,211765759764⟩,⟨true,211530896316⟩⟩,
        ⟨⟨false,18422795556⟩,⟨false,18456110906⟩⟩, ⟨⟨true,1729988570⟩,⟨true,1725654898⟩⟩,
        ⟨⟨false,168655673⟩,⟨false,169203249⟩⟩, ⟨⟨true,17024100⟩,⟨true,16955817⟩⟩,
        ⟨⟨false,1739549⟩,⟨false,1748104⟩⟩, ⟨⟨true,182356⟩,⟨true,181165⟩⟩,
        ⟨⟨false,19035⟩,⟨false,19334⟩⟩, ⟨⟨true,2159⟩,⟨true,1955⟩⟩,
        ⟨⟨false,140⟩,⟨false,335⟩⟩, ⟨⟨true,145⟩,⟨false,49⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,3081721387045⟩,⟨false,3082372510182⟩⟩, [
        ⟨⟨false,3072493157613⟩,⟨false,3073151648912⟩⟩,
        ⟨⟨true,208098570890⟩,⟨true,207849523298⟩⟩,
        ⟨⟨false,18390180048⟩,⟨false,18423819511⟩⟩, ⟨⟨true,1720425093⟩,⟨true,1716093240⟩⟩,
        ⟨⟨false,167811726⟩,⟨false,168357522⟩⟩, ⟨⟨true,16932765⟩,⟨true,16864737⟩⟩,
        ⟨⟨false,1730004⟩,⟨false,1738566⟩⟩, ⟨⟨true,181352⟩,⟨true,180120⟩⟩,
        ⟨⟨false,18908⟩,⟨false,19258⟩⟩, ⟨⟨true,2163⟩,⟨true,1912⟩⟩,
        ⟨⟨false,123⟩,⟨false,365⟩⟩, ⟨⟨true,161⟩,⟨false,81⟩⟩], [
        ⟨⟨false,3081721387045⟩,⟨false,3082372510182⟩⟩,
        ⟨⟨true,208959851249⟩,⟨true,208710733434⟩⟩,
        ⟨⟨false,18474401201⟩,⟨false,18508117197⟩⟩, ⟨⟨true,1728904429⟩,⟨true,1724557912⟩⟩,
        ⟨⟨false,168680137⟩,⟨false,169228160⟩⟩, ⟨⟨true,17023539⟩,⟨true,16955202⟩⟩,
        ⟨⟨false,1739544⟩,⟨false,1748147⟩⟩, ⟨⟨true,182372⟩,⟨true,181133⟩⟩,
        ⟨⟨false,19019⟩,⟨false,19366⟩⟩, ⟨⟨true,2175⟩,⟨true,1923⟩⟩,
        ⟨⟨false,124⟩,⟨false,367⟩⟩, ⟨⟨true,161⟩,⟨false,81⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩,
        ⟨⟨true,144⟩,⟨false,96⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,3215221198920⟩,⟨false,3215896454511⟩⟩, [
        ⟨⟨false,3205868042979⟩,⟨false,3206550981050⟩⟩,
        ⟨⟨true,202447854531⟩,⟨true,202189770884⟩⟩,
        ⟨⟨false,18639239788⟩,⟨false,18673567783⟩⟩, ⟨⟨true,1709042829⟩,⟨true,1704663472⟩⟩,
        ⟨⟨false,168348838⟩,⟨false,168897829⟩⟩, ⟨⟨true,16906723⟩,⟨true,16838461⟩⟩,
        ⟨⟨false,1731276⟩,⟨false,1739895⟩⟩, ⟨⟨true,181310⟩,⟨true,180030⟩⟩,
        ⟨⟨false,18892⟩,⟨false,19290⟩⟩, ⟨⟨true,2179⟩,⟨true,1880⟩⟩,
        ⟨⟨false,107⟩,⟨false,397⟩⟩, ⟨⟨true,177⟩,⟨false,113⟩⟩], [
        ⟨⟨false,3215221198920⟩,⟨false,3215896454511⟩⟩,
        ⟨⟨true,203303424495⟩,⟨true,203045278881⟩⟩,
        ⟨⟨false,18723730536⟩,⟨false,18758134912⟩⟩, ⟨⟨true,1717509098⟩,⟨true,1713115034⟩⟩,
        ⟨⟨false,169217898⟩,⟨false,169769119⟩⟩, ⟨⟨true,16997467⟩,⟨true,16928893⟩⟩,
        ⟨⟨false,1740819⟩,⟨false,1749479⟩⟩, ⟨⟨true,182330⟩,⟨true,181043⟩⟩,
        ⟨⟨false,19003⟩,⟨false,19398⟩⟩, ⟨⟨true,2191⟩,⟨true,1891⟩⟩,
        ⟨⟨false,108⟩,⟨false,399⟩⟩, ⟨⟨true,177⟩,⟨false,113⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩,
        ⟨⟨true,160⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,3294285443827⟩,⟨false,3294981547653⟩⟩, [
        ⟨⟨false,3284723874895⟩,⟨false,3285427964018⟩⟩,
        ⟨⟨true,196763077207⟩,⟨true,196499149372⟩⟩,
        ⟨⟨false,19054803149⟩,⟨false,19089891484⟩⟩, ⟨⟨true,1678244968⟩,⟨true,1673787653⟩⟩,
        ⟨⟨false,170661409⟩,⟨false,171218310⟩⟩, ⟨⟨true,16730911⟩,⟨true,16661835⟩⟩,
        ⟨⟨false,1744786⟩,⟨false,1753515⟩⟩, ⟨⟨true,180281⟩,⟨true,178948⟩⟩,
        ⟨⟨false,18951⟩,⟨false,19397⟩⟩, ⟨⟨true,2194⟩,⟨true,1847⟩⟩, ⟨⟨false,91⟩,⟨false,429⟩⟩,
        ⟨⟨true,193⟩,⟨false,145⟩⟩], [
        ⟨⟨false,3294285443827⟩,⟨false,3294981547653⟩⟩,
        ⟨⟨true,197603202276⟩,⟨true,197339221349⟩⟩,
        ⟨⟨false,19140453853⟩,⟨false,19175618572⟩⟩, ⟨⟨true,1686623033⟩,⟨true,1682150942⟩⟩,
        ⟨⟨false,171537254⟩,⟨false,172096401⟩⟩, ⟨⟨true,16821127⟩,⟨true,16751737⟩⟩,
        ⟨⟨false,1754369⟩,⟨false,1763139⟩⟩, ⟨⟨true,181299⟩,⟨true,179958⟩⟩,
        ⟨⟨false,19062⟩,⟨false,19506⟩⟩, ⟨⟨true,2206⟩,⟨true,1858⟩⟩, ⟨⟨false,92⟩,⟨false,431⟩⟩,
        ⟨⟨true,193⟩,⟨false,145⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩, ⟨⟨true,176⟩,⟨false,160⟩⟩,
        ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,3339736783881⟩,⟨false,3340448703433⟩⟩, [
        ⟨⟨false,3329937503717⟩,⟨false,3330657624756⟩⟩,
        ⟨⟨true,192151850367⟩,⟨true,191884102630⟩⟩,
        ⟨⟨false,19528391092⟩,⟨false,19564157451⟩⟩, ⟨⟨true,1629261564⟩,⟨true,1624707330⟩⟩,
        ⟨⟨false,175763145⟩,⟨false,176332760⟩⟩, ⟨⟨true,16195978⟩,⟨true,16125199⟩⟩,
        ⟨⟨false,1801235⟩,⟨false,1810208⟩⟩, ⟨⟨true,174306⟩,⟨true,172902⟩⟩,
        ⟨⟨false,19568⟩,⟨false,20063⟩⟩, ⟨⟨true,2147⟩,⟨true,1752⟩⟩, ⟨⟨false,76⟩,⟨false,462⟩⟩,
        ⟨⟨true,209⟩,⟨false,177⟩⟩], [
        ⟨⟨false,3339736783881⟩,⟨false,3340448703433⟩⟩,
        ⟨⟨true,192967389196⟩,⟨true,192699594807⟩⟩,
        ⟨⟨false,19616602602⟩,⟨false,19652445990⟩⟩, ⟨⟨true,1637371077⟩,⟨true,1632801883⟩⟩,
        ⟨⟨false,176667334⟩,⟨false,177239237⟩⟩, ⟨⟨true,16283182⟩,⟨true,16212085⟩⟩,
        ⟨⟨false,1811138⟩,⟨false,1820155⟩⟩, ⟨⟨true,175289⟩,⟨true,173876⟩⟩,
        ⟨⟨false,19681⟩,⟨false,20177⟩⟩, ⟨⟨true,2159⟩,⟨true,1763⟩⟩, ⟨⟨false,77⟩,⟨false,464⟩⟩,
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
    ⟨true, ⟨⟨false,3151250108085⟩,⟨false,3152595262462⟩⟩, [
        ⟨⟨false,3133474194813⟩,⟨false,3134825528129⟩⟩,
        ⟨⟨true,332456521057⟩,⟨true,332100695132⟩⟩,
        ⟨⟨false,35411778151⟩,⟨false,35473960933⟩⟩, ⟨⟨true,3807542464⟩,⟨true,3798103907⟩⟩,
        ⟨⟨false,409657787⟩,⟨false,410992851⟩⟩, ⟨⟨true,44602883⟩,⟨true,44421696⟩⟩,
        ⟨⟨false,4841338⟩,⟨false,4865301⟩⟩, ⟨⟨true,533285⟩,⟨true,530148⟩⟩,
        ⟨⟨false,58297⟩,⟨false,58733⟩⟩, ⟨⟨true,6510⟩,⟨true,6421⟩⟩,
        ⟨⟨false,690⟩,⟨false,746⟩⟩, ⟨⟨true,105⟩,⟨true,54⟩⟩], [
        ⟨⟨false,3151250108085⟩,⟨false,3152595262462⟩⟩,
        ⟨⟨true,334363870556⟩,⟨true,334007317430⟩⟩,
        ⟨⟨false,35617430020⟩,⟨false,35679849871⟩⟩, ⟨⟨true,3829887118⟩,⟨true,3820404697⟩⟩,
        ⟨⟨false,412088340⟩,⟨false,413430272⟩⟩, ⟨⟨true,44870044⟩,⟨true,44687868⟩⟩,
        ⟨⟨false,4870615⟩,⟨false,4894717⟩⟩, ⟨⟨true,536539⟩,⟨true,533377⟩⟩,
        ⟨⟨false,58657⟩,⟨false,59095⟩⟩, ⟨⟨true,6554⟩,⟨true,6464⟩⟩,
        ⟨⟨false,694⟩,⟨false,749⟩⟩, ⟨⟨true,105⟩,⟨true,55⟩⟩, ⟨⟨true,13⟩,⟨false,37⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,4797702698083⟩,⟨false,4799633792496⟩⟩, [
        ⟨⟨false,4775004206273⟩,⟨false,4776944712970⟩⟩,
        ⟨⟨true,458809964418⟩,⟨true,458296596673⟩⟩,
        ⟨⟨false,45227437285⟩,⟨false,45311387662⟩⟩, ⟨⟨true,4581978954⟩,⟨true,4570019342⟩⟩,
        ⟨⟨false,470985923⟩,⟨false,472590460⟩⟩, ⟨⟨true,49548985⟩,⟨true,49340213⟩⟩,
        ⟨⟨false,5239190⟩,⟨false,5265927⟩⟩, ⟨⟨true,566005⟩,⟨true,562567⟩⟩,
        ⟨⟨false,60940⟩,⟨false,61442⟩⟩, ⟨⟨true,6757⟩,⟨true,6616⟩⟩,
        ⟨⟨false,686⟩,⟨false,791⟩⟩, ⟨⟨true,137⟩,⟨true,38⟩⟩], [
        ⟨⟨false,4797702698083⟩,⟨false,4799633792496⟩⟩,
        ⟨⟨true,461104595863⟩,⟨true,460590346917⟩⟩,
        ⟨⟨false,45463847061⟩,⟨false,45548081411⟩⟩, ⟨⟨true,4606797196⟩,⟨true,4594786998⟩⟩,
        ⟨⟨false,473616031⟩,⟨false,475228238⟩⟩, ⟨⟨true,49832501⟩,⟨true,49622657⟩⟩,
        ⟨⟨false,5269800⟩,⟨false,5296691⟩⟩, ⟨⟨true,569369⟩,⟨true,565906⟩⟩,
        ⟨⟨false,61310⟩,⟨false,61814⟩⟩, ⟨⟨true,6803⟩,⟨true,6660⟩⟩,
        ⟨⟨false,690⟩,⟨false,794⟩⟩, ⟨⟨true,137⟩,⟨true,39⟩⟩, ⟨⟨true,29⟩,⟨false,69⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,5629831567899⟩,⟨false,5632000348076⟩⟩, [
        ⟨⟨false,5606163517577⟩,⟨false,5608342870902⟩⟩,
        ⟨⟨true,498352546139⟩,⟨true,497770484735⟩⟩,
        ⟨⟨false,47160880492⟩,⟨false,47251343454⟩⟩, ⟨⟨true,4679760607⟩,⟨true,4667298686⟩⟩,
        ⟨⟨false,475993545⟩,⟨false,477633808⟩⟩, ⟨⟨true,49814190⟩,⟨true,49602954⟩⟩,
        ⟨⟨false,5253181⟩,⟨false,5280112⟩⟩, ⟨⟨true,566794⟩,⟨true,563303⟩⟩,
        ⟨⟨false,60960⟩,⟨false,61510⟩⟩, ⟨⟨true,6789⟩,⟨true,6600⟩⟩,
        ⟨⟨false,670⟩,⟨false,823⟩⟩, ⟨⟨true,169⟩,⟨true,22⟩⟩], [
        ⟨⟨false,5629831567899⟩,⟨false,5632000348076⟩⟩,
        ⟨⟨true,500695991561⟩,⟨true,500113017391⟩⟩,
        ⟨⟨false,47399801472⟩,⟨false,47490554998⟩⟩, ⟨⟨true,4704711244⟩,⟨true,4692198113⟩⟩,
        ⟨⟨false,478630684⟩,⟨false,480278658⟩⟩, ⟨⟨true,50098089⟩,⟨true,49885779⟩⟩,
        ⟨⟨false,5283813⟩,⟨false,5310898⟩⟩, ⟨⟨true,570160⟩,⟨true,566644⟩⟩,
        ⟨⟨false,61330⟩,⟨false,61882⟩⟩, ⟨⟨true,6835⟩,⟨true,6644⟩⟩,
        ⟨⟨false,674⟩,⟨false,826⟩⟩, ⟨⟨true,169⟩,⟨true,23⟩⟩, ⟨⟨true,45⟩,⟨false,101⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,6036655849103⟩,⟨false,6038912556196⟩⟩, [
        ⟨⟨false,6012908088389⟩,⟨false,6015175540670⟩⟩,
        ⟨⟨true,505636592285⟩,⟨true,505024645095⟩⟩,
        ⟨⟨false,47319455647⟩,⟨false,47411217340⟩⟩, ⟨⟨true,4683614009⟩,⟨true,4671103767⟩⟩,
        ⟨⟨false,476089724⟩,⟨false,477731753⟩⟩, ⟨⟨true,49816785⟩,⟨true,49605451⟩⟩,
        ⟨⟨false,5253228⟩,⟨false,5280207⟩⟩, ⟨⟨true,566826⟩,⟨true,563287⟩⟩,
        ⟨⟨false,60944⟩,⟨false,61542⟩⟩, ⟨⟨true,6821⟩,⟨true,6584⟩⟩,
        ⟨⟨false,654⟩,⟨false,855⟩⟩, ⟨⟨true,201⟩,⟨true,6⟩⟩], [
        ⟨⟨false,6036655849103⟩,⟨false,6038912556196⟩⟩,
        ⟨⟨true,507981955302⟩,⟨true,507369090010⟩⟩,
        ⟨⟨false,47558424971⟩,⟨false,47650477616⟩⟩, ⟨⟨true,4708565925⟩,⟨true,4696004457⟩⟩,
        ⟨⟨false,478726898⟩,⟨false,480376637⟩⟩, ⟨⟨true,50100686⟩,⟨true,49888278⟩⟩,
        ⟨⟨false,5283860⟩,⟨false,5310993⟩⟩, ⟨⟨true,570192⟩,⟨true,566628⟩⟩,
        ⟨⟨false,61314⟩,⟨false,61914⟩⟩, ⟨⟨true,6867⟩,⟨true,6628⟩⟩,
        ⟨⟨false,658⟩,⟨false,858⟩⟩, ⟨⟨true,201⟩,⟨true,7⟩⟩, ⟨⟨true,61⟩,⟨false,133⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,6229045484634⟩,⟨false,6231344980669⟩⟩, [
        ⟨⟨false,6205276639978⟩,⟨false,6207586987170⟩⟩,
        ⟨⟨true,503323425832⟩,⟨true,502698250542⟩⟩,
        ⟨⟨false,47361350561⟩,⟨false,47453436374⟩⟩, ⟨⟨true,4682739777⟩,⟨true,4670219420⟩⟩,
        ⟨⟨false,476109418⟩,⟨false,477751805⟩⟩, ⟨⟨true,49816339⟩,⟨true,49604952⟩⟩,
        ⟨⟨false,5253220⟩,⟨false,5280247⟩⟩, ⟨⟨true,566843⟩,⟨true,563256⟩⟩,
        ⟨⟨false,60928⟩,⟨false,61574⟩⟩, ⟨⟨true,6838⟩,⟨true,6553⟩⟩,
        ⟨⟨false,638⟩,⟨false,887⟩⟩, ⟨⟨true,218⟩,⟨false,25⟩⟩], [
        ⟨⟨false,6229045484634⟩,⟨false,6231344980669⟩⟩,
        ⟨⟨true,505668347884⟩,⟨true,505042257022⟩⟩,
        ⟨⟨false,47600329813⟩,⟨false,47692706593⟩⟩, ⟨⟨true,4707691458⟩,⟨true,4695119874⟩⟩,
        ⟨⟨false,478746599⟩,⟨false,480396695⟩⟩, ⟨⟨true,50100240⟩,⟨true,49887779⟩⟩,
        ⟨⟨false,5283852⟩,⟨false,5311033⟩⟩, ⟨⟨true,570209⟩,⟨true,566597⟩⟩,
        ⟨⟨false,61298⟩,⟨false,61946⟩⟩, ⟨⟨true,6884⟩,⟨true,6597⟩⟩,
        ⟨⟨false,642⟩,⟨false,890⟩⟩, ⟨⟨true,218⟩,⟨false,24⟩⟩, ⟨⟨true,77⟩,⟨false,165⟩⟩,
        ⟨⟨true,145⟩,⟨false,95⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,6317051052577⟩,⟨false,6319379274010⟩⟩, [
        ⟨⟨false,6293200302872⟩,⟨false,6295539588603⟩⟩,
        ⟨⟨true,499611067394⟩,⟨true,498979849824⟩⟩,
        ⟨⟨false,47524622986⟩,⟨false,47617180948⟩⟩, ⟨⟨true,4675278580⟩,⟨true,4662728238⟩⟩,
        ⟨⟨false,476462203⟩,⟨false,478106601⟩⟩, ⟨⟨true,49799169⟩,⟨true,49587623⟩⟩,
        ⟨⟨false,5254054⟩,⟨false,5281136⟩⟩, ⟨⟨true,566823⟩,⟨true,563188⟩⟩,
        ⟨⟨false,60912⟩,⟨false,61606⟩⟩, ⟨⟨true,6854⟩,⟨true,6521⟩⟩,
        ⟨⟨false,622⟩,⟨false,919⟩⟩, ⟨⟨true,234⟩,⟨false,57⟩⟩], [
        ⟨⟨false,6317051052577⟩,⟨false,6319379274010⟩⟩,
        ⟨⟨true,501952246947⟩,⟨true,501320118309⟩⟩,
        ⟨⟨false,47763779286⟩,⟨false,47856628125⟩⟩, ⟨⟨true,4700221637⟩,⟨true,4687620055⟩⟩,
        ⟨⟨false,479099815⟩,⟨false,480751924⟩⟩, ⟨⟨true,50083049⟩,⟨true,49870428⟩⟩,
        ⟨⟨false,5284688⟩,⟨false,5311924⟩⟩, ⟨⟨true,570189⟩,⟨true,566528⟩⟩,
        ⟨⟨false,61282⟩,⟨false,61978⟩⟩, ⟨⟨true,6900⟩,⟨true,6565⟩⟩,
        ⟨⟨false,626⟩,⟨false,922⟩⟩, ⟨⟨true,234⟩,⟨false,56⟩⟩, ⟨⟨true,93⟩,⟨false,197⟩⟩,
        ⟨⟨true,161⟩,⟨false,127⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,6355992581900⟩,⟨false,6358337638224⟩⟩, [
        ⟨⟨false,6332037486160⟩,⟨false,6334393754500⟩⟩,
        ⟨⟨true,496788350087⟩,⟨true,496154255647⟩⟩,
        ⟨⟨false,47732677186⟩,⟨false,47825624591⟩⟩, ⟨⟨true,4659725787⟩,⟨true,4647134646⟩⟩,
        ⟨⟨false,477640903⟩,⟨false,479289230⟩⟩, ⟨⟨true,49708680⟩,⟨true,49496716⟩⟩,
        ⟨⟨false,5261067⟩,⟨false,5288229⟩⟩, ⟨⟨true,566292⟩,⟨true,562605⟩⟩,
        ⟨⟨false,60931⟩,⟨false,61673⟩⟩, ⟨⟨true,6870⟩,⟨true,6489⟩⟩,
        ⟨⟨false,606⟩,⟨false,951⟩⟩, ⟨⟨true,250⟩,⟨false,89⟩⟩], [
        ⟨⟨false,6355992581900⟩,⟨false,6358337638224⟩⟩,
        ⟨⟨true,499121729581⟩,⟨true,498486728313⟩⟩,
        ⟨⟨false,47972424641⟩,⟨false,48065663044⟩⟩, ⟨⟨true,4684623443⟩,⟨true,4671981027⟩⟩,
        ⟨⟨false,480282049⟩,⟨false,481938087⟩⟩, ⟨⟨true,49992283⟩,⟨true,49779242⟩⟩,
        ⟨⟨false,5291725⟩,⟨false,5319040⟩⟩, ⟨⟨true,569656⟩,⟨true,565944⟩⟩,
        ⟨⟨false,61301⟩,⟨false,62046⟩⟩, ⟨⟨true,6916⟩,⟨true,6533⟩⟩,
        ⟨⟨false,610⟩,⟨false,954⟩⟩, ⟨⟨true,250⟩,⟨false,88⟩⟩, ⟨⟨true,109⟩,⟨false,229⟩⟩,
        ⟨⟨true,177⟩,⟨false,159⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,6372660836580⟩,⟨false,6375014895998⟩⟩, [
        ⟨⟨false,6348616159893⟩,⟨false,6350981503840⟩⟩,
        ⟨⟨true,495074309294⟩,⟨true,494438629951⟩⟩,
        ⟨⟨false,47911142198⟩,⟨false,48004346998⟩⟩, ⟨⟨true,4641011533⟩,⟨true,4628382287⟩⟩,
        ⟨⟨false,479617378⟩,⟨false,481270821⟩⟩, ⟨⟨true,49498473⟩,⟨true,49285834⟩⟩,
        ⟨⟨false,5283558⟩,⟨false,5310846⟩⟩, ⟨⟨true,563888⟩,⟨true,560144⟩⟩,
        ⟨⟨false,61170⟩,⟨false,61961⟩⟩, ⟨⟨true,6866⟩,⟨true,6437⟩⟩,
        ⟨⟨false,590⟩,⟨false,983⟩⟩, ⟨⟨true,266⟩,⟨false,121⟩⟩], [
        ⟨⟨false,6372660836580⟩,⟨false,6375014895998⟩⟩,
        ⟨⟨true,497398294240⟩,⟨true,496761711131⟩⟩,
        ⟨⟨false,48151881807⟩,⟨false,48245377979⟩⟩, ⟨⟨true,4665803659⟩,⟨true,4653123047⟩⟩,
        ⟨⟨false,482269824⟩,⟨false,483931000⟩⟩, ⟨⟨true,49780858⟩,⟨true,49567140⟩⟩,
        ⟨⟨false,5314351⟩,⟨false,5341788⟩⟩, ⟨⟨true,567240⟩,⟨true,563468⟩⟩,
        ⟨⟨false,61543⟩,⟨false,62339⟩⟩, ⟨⟨true,6912⟩,⟨true,6481⟩⟩,
        ⟨⟨false,594⟩,⟨false,986⟩⟩, ⟨⟨true,266⟩,⟨false,120⟩⟩, ⟨⟨true,125⟩,⟨false,261⟩⟩,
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
        (hz : (⟨⟨false,274877906944⟩,⟨false,285450134134⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 2 bands d0 d1 θ :=
    enclose (p := 2) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,274877906944⟩,⟨false,285450134134⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA112) (ab := accB112)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z65B0
