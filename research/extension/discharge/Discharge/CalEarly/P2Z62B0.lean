import Discharge.CalEarly.P2Z62D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z62B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P2Z62D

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

private def midA : Iv := ⟨⟨false,14794772326990⟩,⟨false,14796850858677⟩⟩
private def halfA : Iv := ⟨⟨false,3799056304012⟩,⟨false,3799104096744⟩⟩
private def midB : Iv := ⟨⟨false,22606490451947⟩,⟨false,22608684779794⟩⟩
private def halfB : Iv := ⟨⟨false,4012661820940⟩,⟨false,4012729824378⟩⟩
private def midDiff : Iv := ⟨⟨true,7811833921119⟩,⟨true,7811718124954⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3890759782862⟩,⟨true,3890698691854⟩⟩,
    ⟨⟨false,129425749276⟩,⟨false,129426175739⟩⟩, ⟨⟨false,823563721⟩,⟨false,823661711⟩⟩,
    ⟨⟨true,15666195⟩,⟨true,15665173⟩⟩, ⟨⟨true,776746⟩,⟨true,776678⟩⟩,
    ⟨⟨false,14904⟩,⟨false,14910⟩⟩, ⟨⟨false,818⟩,⟨false,822⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3890699284700⟩,⟨false,3890759222481⟩⟩,
    ⟨⟨false,132012435879⟩,⟨false,132013428138⟩⟩, ⟨⟨false,1176253382⟩,⟨false,1176351169⟩⟩,
    ⟨⟨true,13617515⟩,⟨true,13617383⟩⟩, ⟨⟨true,1044485⟩,⟨true,1044387⟩⟩,
    ⟨⟨false,10922⟩,⟨false,10926⟩⟩, ⟨⟨false,1355⟩,⟨false,1358⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1170147970893⟩,⟨false,1170480719650⟩⟩, [
        ⟨⟨false,1163864740448⟩,⟨false,1164201342382⟩⟩,
        ⟨⟨true,120431414327⟩,⟨true,120323418933⟩⟩,
        ⟨⟨false,12518291777⟩,⟨false,12537699585⟩⟩, ⟨⟨true,1313357238⟩,⟨true,1310411927⟩⟩,
        ⟨⟨false,137988551⟩,⟨false,138401081⟩⟩, ⟨⟨true,14668305⟩,⟨true,14613085⟩⟩,
        ⟨⟨false,1555908⟩,⟨false,1563106⟩⟩, ⟨⟨true,167444⟩,⟨true,166499⟩⟩,
        ⟨⟨false,17890⟩,⟨false,18038⟩⟩, ⟨⟨true,1970⟩,⟨true,1914⟩⟩,
        ⟨⟨false,185⟩,⟨false,235⟩⟩, ⟨⟨true,49⟩,⟨false,2⟩⟩], [
        ⟨⟨false,1170147970893⟩,⟨false,1170480719650⟩⟩,
        ⟨⟨true,121089219034⟩,⟨true,120981165387⟩⟩,
        ⟨⟨false,12587555616⟩,⟨false,12607021088⟩⟩, ⟨⟨true,1320704425⟩,⟨true,1317747243⟩⟩,
        ⟨⟨false,138769593⟩,⟨false,139184043⟩⟩, ⟨⟨true,14752167⟩,⟨true,14696680⟩⟩,
        ⟨⟨false,1564897⟩,⟨false,1572134⟩⟩, ⟨⟨true,168419⟩,⟨true,167471⟩⟩,
        ⟨⟨false,17995⟩,⟨false,18143⟩⟩, ⟨⟨true,1980⟩,⟨true,1922⟩⟩,
        ⟨⟨false,186⟩,⟨false,236⟩⟩, ⟨⟨true,49⟩,⟨false,1⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1974810090106⟩,⟨false,1975320459808⟩⟩, [
        ⟨⟨false,1966259342674⟩,⟨false,1966775767768⟩⟩,
        ⟨⟨true,180361247101⟩,⟨true,180188964854⟩⟩,
        ⟨⟨false,17039900354⟩,⟨false,17068368971⟩⟩, ⟨⟨true,1659910733⟩,⟨true,1655924406⟩⟩,
        ⟨⟨false,164679831⟩,⟨false,165201838⟩⟩, ⟨⟨true,16762159⟩,⟨true,16695934⟩⟩,
        ⟨⟨false,1719942⟩,⟨false,1728241⟩⟩, ⟨⟨true,180592⟩,⟨true,179514⟩⟩,
        ⟨⟨false,18912⟩,⟨false,19114⟩⟩, ⟨⟨true,2079⟩,⟨true,1974⟩⟩,
        ⟨⟨false,171⟩,⟨false,269⟩⟩, ⟨⟨true,81⟩,⟨false,18⟩⟩], [
        ⟨⟨false,1974810090106⟩,⟨false,1975320459808⟩⟩,
        ⟨⟨true,181192334166⟩,⟨true,181019984337⟩⟩,
        ⟨⟨false,17122550080⟩,⟨false,17151091766⟩⟩, ⟨⟨true,1668304941⟩,⟨true,1664304322⟩⟩,
        ⟨⟨false,165543147⟩,⟨false,166067372⟩⟩, ⟨⟨true,16852586⟩,⟨true,16786063⟩⟩,
        ⟨⟨false,1729453⟩,⟨false,1737798⟩⟩, ⟨⟨true,181608⟩,⟨true,180526⟩⟩,
        ⟨⟨false,19020⟩,⟨false,19221⟩⟩, ⟨⟨true,2089⟩,⟨true,1982⟩⟩,
        ⟨⟨false,172⟩,⟨false,270⟩⟩, ⟨⟨true,81⟩,⟨false,17⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2511910836579⟩,⟨false,2512505909214⟩⟩, [
        ⟨⟨false,2502781016654⟩,⟨false,2503383087184⟩⟩,
        ⟨⟨true,204884064743⟩,⟨true,204673543137⟩⟩,
        ⟨⟨false,18194589009⟩,⟨false,18226685508⟩⟩, ⟨⟨true,1716238949⟩,⟨true,1711978630⟩⟩,
        ⟨⟨false,167469340⟩,⟨false,168010342⟩⟩, ⟨⟨true,16905179⟩,⟨true,16837668⟩⟩,
        ⟨⟨false,1727253⟩,⟨false,1735668⟩⟩, ⟨⟨true,181006⟩,⟨true,179875⟩⟩,
        ⟨⟨false,18912⟩,⟨false,19162⟩⟩, ⟨⟨true,2111⟩,⟨true,1958⟩⟩,
        ⟨⟨false,155⟩,⟨false,301⟩⟩, ⟨⟨true,113⟩,⟨false,34⟩⟩], [
        ⟨⟨false,2511910836579⟩,⟨false,2512505909214⟩⟩,
        ⟨⟨true,205743267965⟩,⟨true,205532673210⟩⟩,
        ⟨⟨false,18278637647⟩,⟨false,18310810230⟩⟩, ⟨⟨true,1724704543⟩,⟨true,1720429633⟩⟩,
        ⟨⟨false,168336330⟩,⟨false,168879575⟩⟩, ⟨⟨true,16995804⟩,⟨true,16927989⟩⟩,
        ⟨⟨false,1736774⟩,⟨false,1745239⟩⟩, ⟨⟨true,182022⟩,⟨true,180889⟩⟩,
        ⟨⟨false,19020⟩,⟨false,19269⟩⟩, ⟨⟨true,2121⟩,⟨true,1966⟩⟩,
        ⟨⟨false,156⟩,⟨false,302⟩⟩, ⟨⟨true,113⟩,⟨false,33⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2859901300795⟩,⟨false,2860529521950⟩⟩, [
        ⟨⟨false,2850711722523⟩,⟨false,2851347114874⟩⟩,
        ⟨⟨true,210636926140⟩,⟨true,210403391851⟩⟩,
        ⟨⟨false,18313437974⟩,⟨false,18346489909⟩⟩, ⟨⟨true,1719003657⟩,⟨true,1714709350⟩⟩,
        ⟨⟨false,167535713⟩,⟨false,168077920⟩⟩, ⟨⟨true,16906912⟩,⟨true,16839323⟩⟩,
        ⟨⟨false,1727276⟩,⟨false,1735739⟩⟩, ⟨⟨true,181038⟩,⟨true,179859⟩⟩,
        ⟨⟨false,18896⟩,⟨false,19194⟩⟩, ⟨⟨true,2143⟩,⟨true,1942⟩⟩,
        ⟨⟨false,139⟩,⟨false,333⟩⟩, ⟨⟨true,145⟩,⟨false,50⟩⟩], [
        ⟨⟨false,2859901300795⟩,⟨false,2860529521950⟩⟩,
        ⟨⟨true,211497504881⟩,⟨true,211263894526⟩⟩,
        ⟨⟨false,18397519978⟩,⟨false,18430648250⟩⟩, ⟨⟨true,1727470104⟩,⟨true,1723161194⟩⟩,
        ⟨⟨false,168402726⟩,⟨false,168947177⟩⟩, ⟨⟨true,16997537⟩,⟨true,16929644⟩⟩,
        ⟨⟨false,1736797⟩,⟨false,1745310⟩⟩, ⟨⟨true,182054⟩,⟨true,180873⟩⟩,
        ⟨⟨false,19004⟩,⟨false,19301⟩⟩, ⟨⟨true,2153⟩,⟨true,1950⟩⟩,
        ⟨⟨false,140⟩,⟨false,334⟩⟩, ⟨⟨true,145⟩,⟨false,49⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,3078744985485⟩,⟨false,3079394887014⟩⟩, [
        ⟨⟨false,3069529438150⟩,⟨false,3070186632210⟩⟩,
        ⟨⟨true,207830695919⟩,⟨true,207582974131⟩⟩,
        ⟨⟨false,18365049184⟩,⟨false,18398500003⟩⟩, ⟨⟨true,1717919408⟩,⟨true,1713612302⟩⟩,
        ⟨⟨false,167560177⟩,⟨false,168102832⟩⟩, ⟨⟨true,16906351⟩,⟨true,16838708⟩⟩,
        ⟨⟨false,1727271⟩,⟨false,1735782⟩⟩, ⟨⟨true,181054⟩,⟨true,179827⟩⟩,
        ⟨⟨false,18880⟩,⟨false,19226⟩⟩, ⟨⟨true,2159⟩,⟨true,1910⟩⟩,
        ⟨⟨false,123⟩,⟨false,365⟩⟩, ⟨⟨true,161⟩,⟨false,82⟩⟩], [
        ⟨⟨false,3078744985485⟩,⟨false,3079394887014⟩⟩,
        ⟨⟨true,208690727616⟩,⟨true,208442933064⟩⟩,
        ⟨⟨false,18449143506⟩,⟨false,18482670716⟩⟩, ⟨⟨true,1726385565⟩,⟨true,1722063850⟩⟩,
        ⟨⟨false,168427197⟩,⟨false,168972096⟩⟩, ⟨⟨true,16996976⟩,⟨true,16929029⟩⟩,
        ⟨⟨false,1736792⟩,⟨false,1745353⟩⟩, ⟨⟨true,182070⟩,⟨true,180841⟩⟩,
        ⟨⟨false,18988⟩,⟨false,19333⟩⟩, ⟨⟨true,2169⟩,⟨true,1918⟩⟩,
        ⟨⟨false,124⟩,⟨false,366⟩⟩, ⟨⟨true,161⟩,⟨false,81⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩,
        ⟨⟨true,144⟩,⟨false,96⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,3212328618040⟩,⟨false,3213002644239⟩⟩, [
        ⟨⟨false,3202988063541⟩,⟨false,3203669694925⟩⟩,
        ⟨⟨true,202176332263⟩,⟨true,201919612958⟩⟩,
        ⟨⟨false,18614273461⟩,⟨false,18648409502⟩⟩, ⟨⟨true,1706529491⟩,⟨true,1702175091⟩⟩,
        ⟨⟨false,168097656⟩,⟨false,168643493⟩⟩, ⟨⟨true,16880292⟩,⟨true,16812415⟩⟩,
        ⟨⟨false,1728545⟩,⟨false,1737113⟩⟩, ⟨⟨true,181012⟩,⟨true,179737⟩⟩,
        ⟨⟨false,18864⟩,⟨false,19258⟩⟩, ⟨⟨true,2175⟩,⟨true,1878⟩⟩,
        ⟨⟨false,107⟩,⟨false,397⟩⟩, ⟨⟨true,177⟩,⟨false,114⟩⟩], [
        ⟨⟨false,3212328618040⟩,⟨false,3213002644239⟩⟩,
        ⟨⟨true,203030649804⟩,⟨true,202773865957⟩⟩,
        ⟨⟨false,18698637558⟩,⟨false,18732849833⟩⟩, ⟨⟨true,1714982572⟩,⟨true,1710613524⟩⟩,
        ⟨⟨false,168965324⟩,⟨false,169513410⟩⟩, ⟨⟨true,16970884⟩,⟨true,16902701⟩⟩,
        ⟨⟨false,1738068⟩,⟨false,1746685⟩⟩, ⟨⟨true,182028⟩,⟨true,180751⟩⟩,
        ⟨⟨false,18972⟩,⟨false,19365⟩⟩, ⟨⟨true,2185⟩,⟨true,1886⟩⟩,
        ⟨⟨false,108⟩,⟨false,398⟩⟩, ⟨⟨true,177⟩,⟨false,113⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩,
        ⟨⟨true,160⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,3291476914021⟩,⟨false,3292171794584⟩⟩, [
        ⟨⟨false,3281927727418⟩,⟨false,3282630514429⟩⟩,
        ⟨⟨true,196485518176⟩,⟨true,196222974549⟩⟩,
        ⟨⟨false,19030277481⟩,⟨false,19065170873⟩⟩, ⟨⟨true,1675699042⟩,⟨true,1671267018⟩⟩,
        ⟨⟨false,170412667⟩,⟨false,170966382⟩⟩, ⟨⟨true,16704293⟩,⟨true,16635609⟩⟩,
        ⟨⟨false,1742066⟩,⟨false,1750746⟩⟩, ⟨⟨true,179983⟩,⟨true,178654⟩⟩,
        ⟨⟨false,18923⟩,⟨false,19365⟩⟩, ⟨⟨true,2190⟩,⟨true,1845⟩⟩, ⟨⟨false,91⟩,⟨false,429⟩⟩,
        ⟨⟨true,193⟩,⟨false,146⟩⟩], [
        ⟨⟨false,3291476914021⟩,⟨false,3292171794584⟩⟩,
        ⟨⟨true,197324374615⟩,⟨true,197061775271⟩⟩,
        ⟨⟨false,19115802748⟩,⟨false,19150772377⟩⟩, ⟨⟨true,1684063826⟩,⟨true,1679617083⟩⟩,
        ⟨⟨false,171287126⟩,⟨false,171843104⟩⟩, ⟨⟨true,16794357⟩,⟨true,16725363⟩⟩,
        ⟨⟨false,1751632⟩,⟨false,1760360⟩⟩, ⟨⟨true,180996⟩,⟨true,179665⟩⟩,
        ⟨⟨false,19031⟩,⟨false,19473⟩⟩, ⟨⟨true,2200⟩,⟨true,1853⟩⟩, ⟨⟨false,92⟩,⟨false,430⟩⟩,
        ⟨⟨true,193⟩,⟨false,145⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩, ⟨⟨true,176⟩,⟨false,160⟩⟩,
        ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,3336996565571⟩,⟨false,3337707274963⟩⟩, [
        ⟨⟨false,3327209316886⟩,⟨false,3327928147756⟩⟩,
        ⟨⟨true,191867407881⟩,⟨true,191601053731⟩⟩,
        ⟨⟨false,19504567459⟩,⟨false,19540136810⟩⟩, ⟨⟨true,1626643548⟩,⟨true,1622114936⟩⟩,
        ⟨⟨false,175521854⟩,⟨false,176088240⟩⟩, ⟨⟨true,16168584⟩,⟨true,16098206⟩⟩,
        ⟨⟨false,1798596⟩,⟨false,1807519⟩⟩, ⟨⟨true,173999⟩,⟨true,172597⟩⟩,
        ⟨⟨false,19540⟩,⟨false,20032⟩⟩, ⟨⟨true,2143⟩,⟨true,1750⟩⟩, ⟨⟨false,76⟩,⟨false,462⟩⟩,
        ⟨⟨true,209⟩,⟨false,178⟩⟩], [
        ⟨⟨false,3336996565571⟩,⟨false,3337707274963⟩⟩,
        ⟨⟨true,192681642055⟩,⟨true,192415238562⟩⟩,
        ⟨⟨false,19592657259⟩,⟨false,19628303484⟩⟩, ⟨⟨true,1634739394⟩,⟨true,1630195875⟩⟩,
        ⟨⟨false,176424701⟩,⟨false,176993386⟩⟩, ⟨⟨true,16255631⟩,⟨true,16184937⟩⟩,
        ⟨⟨false,1808485⟩,⟨false,1817456⟩⟩, ⟨⟨true,174976⟩,⟨true,173575⟩⟩,
        ⟨⟨false,19652⟩,⟨false,20144⟩⟩, ⟨⟨true,2153⟩,⟨true,1758⟩⟩, ⟨⟨false,77⟩,⟨false,463⟩⟩,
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
    ⟨true, ⟨⟨false,3145644223644⟩,⟨false,3146986018272⟩⟩, [
        ⟨⟨false,3127901818935⟩,⟨false,3129249780293⟩⟩,
        ⟨⟨true,331847403524⟩,⟨true,331492443884⟩⟩,
        ⟨⟨false,35345053594⟩,⟨false,35407084501⟩⟩, ⟨⟨true,3800164366⟩,⟨true,3790749071⟩⟩,
        ⟨⟨false,408843352⟩,⟨false,410175087⟩⟩, ⟨⟨true,44511837⟩,⟨true,44331116⟩⟩,
        ⟨⟨false,4831218⟩,⟨false,4855125⟩⟩, ⟨⟨true,532142⟩,⟨true,529014⟩⟩,
        ⟨⟨false,58173⟩,⟨false,58603⟩⟩, ⟨⟨true,6497⟩,⟨true,6407⟩⟩,
        ⟨⟨false,687⟩,⟨false,744⟩⟩, ⟨⟨true,105⟩,⟨true,54⟩⟩], [
        ⟨⟨false,3145644223644⟩,⟨false,3146986018272⟩⟩,
        ⟨⟨true,333751057432⟩,⟨true,333395372565⟩⟩,
        ⟨⟨false,35550296437⟩,⟨false,35612563817⟩⟩, ⟨⟨true,3822463421⟩,⟨true,3813004363⟩⟩,
        ⟨⟨false,411268826⟩,⟨false,412607405⟩⟩, ⟨⟨true,44778434⟩,⟨true,44596714⟩⟩,
        ⟨⟨false,4860436⟩,⟨false,4884477⟩⟩, ⟨⟨true,535390⟩,⟨true,532238⟩⟩,
        ⟨⟨false,58529⟩,⟨false,58964⟩⟩, ⟨⟨true,6536⟩,⟨true,6448⟩⟩,
        ⟨⟨false,692⟩,⟨false,748⟩⟩, ⟨⟨true,105⟩,⟨true,55⟩⟩, ⟨⟨true,13⟩,⟨false,37⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,4789975650383⟩,⟨false,4791902146932⟩⟩, [
        ⟨⟨false,4767317610975⟩,⟨false,4769253502294⟩⟩,
        ⟨⟨true,458030255496⟩,⟨true,457518061723⟩⟩,
        ⟨⟨false,45146875114⟩,⟨false,45230631118⟩⟩, ⟨⟨true,4573461928⟩,⟨true,4561530550⟩⟩,
        ⟨⟨false,470077833⟩,⟨false,471678505⟩⟩, ⟨⟨true,49450094⟩,⟨true,49241845⟩⟩,
        ⟨⟨false,5228419⟩,⟨false,5255094⟩⟩, ⟨⟨true,564806⟩,⟨true,561379⟩⟩,
        ⟨⟨false,60810⟩,⟨false,61310⟩⟩, ⟨⟨true,6744⟩,⟨true,6602⟩⟩,
        ⟨⟨false,683⟩,⟨false,789⟩⟩, ⟨⟨true,137⟩,⟨true,38⟩⟩], [
        ⟨⟨false,4789975650383⟩,⟨false,4791902146932⟩⟩,
        ⟨⟨true,460320621984⟩,⟨true,459807549318⟩⟩,
        ⟨⟨false,45382828870⟩,⟨false,45466868156⟩⟩, ⟨⟨true,4598230650⟩,⟨true,4586248798⟩⟩,
        ⟨⟨false,472702535⟩,⟨false,474310846⟩⟩, ⟨⟨true,49733017⟩,⟨true,49523681⟩⟩,
        ⟨⟨false,5258967⟩,⟨false,5285791⟩⟩, ⟨⟨true,568164⟩,⟨true,564713⟩⟩,
        ⟨⟨false,61178⟩,⟨false,61680⟩⟩, ⟨⟨true,6784⟩,⟨true,6644⟩⟩,
        ⟨⟨false,688⟩,⟨false,793⟩⟩, ⟨⟨true,137⟩,⟨true,39⟩⟩, ⟨⟨true,29⟩,⟨false,69⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,5621446529964⟩,⟨false,5623610290916⟩⟩, [
        ⟨⟨false,5597819846251⟩,⟨false,5599994161323⟩⟩,
        ⟨⟨true,497538480006⟩,⟨true,496957691771⟩⟩,
        ⟨⟨false,47078497499⟩,⟨false,47168756699⟩⟩, ⟨⟨true,4671144389⟩,⟨true,4658711437⟩⟩,
        ⟨⟨false,475080054⟩,⟨false,476716396⟩⟩, ⟨⟨true,49714997⟩,⟨true,49504287⟩⟩,
        ⟨⟨false,5242395⟩,⟨false,5269263⟩⟩, ⟨⟨true,565594⟩,⟨true,562115⟩⟩,
        ⟨⟨false,60830⟩,⟨false,61378⟩⟩, ⟨⟨true,6776⟩,⟨true,6586⟩⟩,
        ⟨⟨false,667⟩,⟨false,821⟩⟩, ⟨⟨true,169⟩,⟨true,22⟩⟩], [
        ⟨⟨false,5621446529964⟩,⟨false,5623610290916⟩⟩,
        ⟨⟨true,499877610993⟩,⟨true,499295912353⟩⟩,
        ⟨⟨false,47316959745⟩,⟨false,47407508809⟩⟩, ⟨⟨true,4696045354⟩,⟨true,4683561303⟩⟩,
        ⟨⟨false,477711774⟩,⟨false,479355801⟩⟩, ⟨⟨true,49998300⟩,⟨true,49786501⟩⟩,
        ⟨⟨false,5272962⟩,⟨false,5299980⟩⟩, ⟨⟨true,568954⟩,⟨true,565449⟩⟩,
        ⟨⟨false,61198⟩,⟨false,61748⟩⟩, ⟨⟨true,6816⟩,⟨true,6628⟩⟩,
        ⟨⟨false,672⟩,⟨false,825⟩⟩, ⟨⟨true,169⟩,⟨true,23⟩⟩, ⟨⟨true,45⟩,⟨false,101⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,6028154397216⟩,⟨false,6030405950971⟩⟩, [
        ⟨⟨false,6004448044969⟩,⟨false,6006710324677⟩⟩,
        ⟨⟨true,504819411196⟩,⟨true,504208764052⟩⟩,
        ⟨⟨false,47236989763⟩,⟨false,47328546518⟩⟩, ⟨⟨true,4674995445⟩,⟨true,4662514222⟩⟩,
        ⟨⟨false,475176170⟩,⟨false,476814271⟩⟩, ⟨⟨true,49717591⟩,⟨true,49506782⟩⟩,
        ⟨⟨false,5242442⟩,⟨false,5269358⟩⟩, ⟨⟨true,565626⟩,⟨true,562099⟩⟩,
        ⟨⟨false,60814⟩,⟨false,61410⟩⟩, ⟨⟨true,6808⟩,⟨true,6570⟩⟩,
        ⟨⟨false,651⟩,⟨false,853⟩⟩, ⟨⟨true,201⟩,⟨true,6⟩⟩], [
        ⟨⟨false,6028154397216⟩,⟨false,6030405950971⟩⟩,
        ⟨⟨true,507160458612⟩,⟨true,506548895738⟩⟩,
        ⟨⟨false,47475500320⟩,⟨false,47567347328⟩⟩, ⟨⟨true,4699897693⟩,⟨true,4687365347⟩⟩,
        ⟨⟨false,477807923⟩,⟨false,479453713⟩⟩, ⟨⟨true,50000894⟩,⟨true,49788996⟩⟩,
        ⟨⟨false,5273009⟩,⟨false,5300075⟩⟩, ⟨⟨true,568986⟩,⟨true,565433⟩⟩,
        ⟨⟨false,61182⟩,⟨false,61780⟩⟩, ⟨⟨true,6848⟩,⟨true,6612⟩⟩,
        ⟨⟨false,656⟩,⟨false,857⟩⟩, ⟨⟨true,201⟩,⟨true,7⟩⟩, ⟨⟨true,61⟩,⟨false,133⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,6220587403264⟩,⟨false,6222881703147⟩⟩, [
        ⟨⟨false,6196859959980⟩,⟨false,6199165091731⟩⟩,
        ⟨⟨true,502505490501⟩,⟨true,501881619456⟩⟩,
        ⟨⟨false,47278898936⟩,⟨false,47370779779⟩⟩, ⟨⟨true,4674120917⟩,⟨true,4661629581⟩⟩,
        ⟨⟨false,475195872⟩,⟨false,476834330⟩⟩, ⟨⟨true,49717145⟩,⟨true,49506283⟩⟩,
        ⟨⟨false,5242434⟩,⟨false,5269398⟩⟩, ⟨⟨true,565643⟩,⟨true,562068⟩⟩,
        ⟨⟨false,60798⟩,⟨false,61442⟩⟩, ⟨⟨true,6825⟩,⟨true,6539⟩⟩,
        ⟨⟨false,635⟩,⟨false,885⟩⟩, ⟨⟨true,218⟩,⟨false,25⟩⟩], [
        ⟨⟨false,6220587403264⟩,⟨false,6222881703147⟩⟩,
        ⟨⟨true,504846096802⟩,⟨true,504221312561⟩⟩,
        ⟨⟨false,47517419432⟩,⟨false,47609590530⟩⟩, ⟨⟨true,4699022927⟩,⟨true,4686480470⟩⟩,
        ⟨⟨false,477827629⟩,⟨false,479473778⟩⟩, ⟨⟨true,50000448⟩,⟨true,49788496⟩⟩,
        ⟨⟨false,5273001⟩,⟨false,5300115⟩⟩, ⟨⟨true,569003⟩,⟨true,565402⟩⟩,
        ⟨⟨false,61166⟩,⟨false,61812⟩⟩, ⟨⟨true,6865⟩,⟨true,6581⟩⟩,
        ⟨⟨false,640⟩,⟨false,889⟩⟩, ⟨⟨true,218⟩,⟨false,24⟩⟩, ⟨⟨true,77⟩,⟨false,165⟩⟩,
        ⟨⟨true,145⟩,⟨false,95⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,6308658450950⟩,⟨false,6310981469761⟩⟩, [
        ⟨⟨false,6284849042906⟩,⟨false,6287183106762⟩⟩,
        ⟨⟨true,498790391775⟩,⟨true,498160476704⟩⟩,
        ⟨⟨false,47442290641⟩,⟨false,47534643719⟩⟩, ⟨⟨true,4666654347⟩,⟨true,4654133024⟩⟩,
        ⟨⟨false,475548909⟩,⟨false,477189373⟩⟩, ⟨⟨true,49699965⟩,⟨true,49488943⟩⟩,
        ⟨⟨false,5243269⟩,⟨false,5270287⟩⟩, ⟨⟨true,565623⟩,⟨true,561999⟩⟩,
        ⟨⟨false,60782⟩,⟨false,61474⟩⟩, ⟨⟨true,6841⟩,⟨true,6507⟩⟩,
        ⟨⟨false,619⟩,⟨false,917⟩⟩, ⟨⟨true,234⟩,⟨false,57⟩⟩], [
        ⟨⟨false,6308658450950⟩,⟨false,6310981469761⟩⟩,
        ⟨⟨true,501127252887⟩,⟨true,500496429131⟩⟩,
        ⟨⟨false,47680988311⟩,⟨false,47773631549⟩⟩, ⟨⟨true,4691547732⟩,⟨true,4678975269⟩⟩,
        ⟨⟨false,478181093⟩,⟨false,479829255⟩⟩, ⟨⟨true,49983245⟩,⟨true,49771134⟩⟩,
        ⟨⟨false,5273838⟩,⟨false,5301006⟩⟩, ⟨⟨true,568983⟩,⟨true,565333⟩⟩,
        ⟨⟨false,61150⟩,⟨false,61844⟩⟩, ⟨⟨true,6881⟩,⟨true,6549⟩⟩,
        ⟨⟨false,624⟩,⟨false,921⟩⟩, ⟨⟨true,234⟩,⟨false,56⟩⟩, ⟨⟨true,93⟩,⟨false,197⟩⟩,
        ⟨⟨true,161⟩,⟨false,127⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,6347649423160⟩,⟨false,6349989284168⟩⟩, [
        ⟨⟨false,6323735541960⟩,⟨false,6326086595841⟩⟩,
        ⟨⟨true,495964161634⟩,⟨true,495331367397⟩⟩,
        ⟨⟨false,47650598482⟩,⟨false,47743341299⟩⟩, ⟨⟨true,4651082994⟩,⟨true,4638520846⟩⟩,
        ⟨⟨false,476728987⟩,⟨false,478373379⟩⟩, ⟨⟨true,49609372⟩,⟨true,49397933⟩⟩,
        ⟨⟨false,5250291⟩,⟨false,5277391⟩⟩, ⟨⟨true,565092⟩,⟨true,561416⟩⟩,
        ⟨⟨false,60801⟩,⟨false,61542⟩⟩, ⟨⟨true,6857⟩,⟨true,6475⟩⟩,
        ⟨⟨false,603⟩,⟨false,949⟩⟩, ⟨⟨true,250⟩,⟨false,89⟩⟩], [
        ⟨⟨false,6347649423160⟩,⟨false,6349989284168⟩⟩,
        ⟨⟨true,498293213383⟩,⟨true,497659514710⟩⟩,
        ⟨⟨false,47889887997⟩,⟨false,47982921091⟩⟩, ⟨⟨true,4675930928⟩,⟨true,4663317605⟩⟩,
        ⟨⟨false,479364706⟩,⟨false,481016799⟩⟩, ⟨⟨true,49892374⟩,⟨true,49679847⟩⟩,
        ⟨⟨false,5280880⟩,⟨false,5308131⟩⟩, ⟨⟨true,568450⟩,⟨true,564748⟩⟩,
        ⟨⟨false,61169⟩,⟨false,61912⟩⟩, ⟨⟨true,6897⟩,⟨true,6517⟩⟩,
        ⟨⟨false,608⟩,⟨false,953⟩⟩, ⟨⟨true,250⟩,⟨false,88⟩⟩, ⟨⟨true,109⟩,⟨false,229⟩⟩,
        ⟨⟨true,177⟩,⟨false,159⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,6364347719511⟩,⟨false,6366696593058⟩⟩, [
        ⟨⟨false,6340344102110⟩,⟨false,6342704241133⟩⟩,
        ⟨⟨true,494247089889⟩,⟨true,493612708936⟩⟩,
        ⟨⟨false,47829372918⟩,⟨false,47922373476⟩⟩, ⟨⟨true,4632336939⟩,⟨true,4619736634⟩⟩,
        ⟨⟨false,478708752⟩,⟨false,480358270⟩⟩, ⟨⟨true,49398822⟩,⟨true,49186709⟩⟩,
        ⟨⟨false,5272819⟩,⟨false,5300043⟩⟩, ⟨⟨true,562686⟩,⟨true,558951⟩⟩,
        ⟨⟨false,61040⟩,⟨false,61833⟩⟩, ⟨⟨true,6853⟩,⟨true,6423⟩⟩,
        ⟨⟨false,587⟩,⟨false,981⟩⟩, ⟨⟨true,266⟩,⟨false,121⟩⟩], [
        ⟨⟨false,6364347719511⟩,⟨false,6366696593058⟩⟩,
        ⟨⟨true,496566731134⟩,⟨true,495931448805⟩⟩,
        ⟨⟨false,48069656240⟩,⟨false,48162947448⟩⟩, ⟨⟨true,4657079171⟩,⟨true,4644427604⟩⟩,
        ⟨⟨false,481355793⟩,⟨false,483013024⟩⟩, ⟨⟨true,49680604⟩,⟨true,49467400⟩⟩,
        ⟨⟨false,5303540⟩,⟨false,5330914⟩⟩, ⟨⟨true,566029⟩,⟨true,562268⟩⟩,
        ⟨⟨false,61412⟩,⟨false,62205⟩⟩, ⟨⟨true,6893⟩,⟨true,6465⟩⟩,
        ⟨⟨false,592⟩,⟨false,985⟩⟩, ⟨⟨true,266⟩,⟨false,120⟩⟩, ⟨⟨true,125⟩,⟨false,261⟩⟩,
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
        (hz : (⟨⟨false,211444543803⟩,⟨false,222016770993⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 2 bands d0 d1 θ :=
    enclose (p := 2) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,211444543803⟩,⟨false,222016770993⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA112) (ab := accB112)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z62B0
