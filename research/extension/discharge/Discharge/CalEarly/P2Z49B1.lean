import Discharge.CalEarly.P2Z49D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z49B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P2Z49D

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

private def midA : Iv := ⟨⟨false,14742817326333⟩,⟨false,14744895444138⟩⟩
private def halfA : Iv := ⟨⟨false,3797863455940⟩,⟨false,3797911150353⟩⟩
private def midB : Iv := ⟨⟨false,22551644062780⟩,⟨false,22553837801340⟩⟩
private def halfB : Iv := ⟨⟨false,4010963280503⟩,⟨false,4011031206854⟩⟩
private def midDiff : Iv := ⟨⟨true,7808942357204⟩,⟨true,7808826736445⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3889261913815⟩,⟨true,3889202103858⟩⟩,
    ⟨⟨false,129415134095⟩,⟨false,129415558302⟩⟩, ⟨⟨false,821116064⟩,⟨false,821214012⟩⟩,
    ⟨⟨true,15691435⟩,⟨true,15690417⟩⟩, ⟨⟨true,775162⟩,⟨true,775093⟩⟩,
    ⟨⟨false,14946⟩,⟨false,14952⟩⟩, ⟨⟨false,816⟩,⟨false,819⟩⟩, ⟨⟨true,10⟩,⟨true,8⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3889201935270⟩,⟨false,3889262114878⟩⟩,
    ⟨⟨false,131987679058⟩,⟨false,131988668851⟩⟩, ⟨⟨false,1173809669⟩,⟨false,1173907418⟩⟩,
    ⟨⟨true,13620484⟩,⟨true,13620356⟩⟩, ⟨⟨true,1042156⟩,⟨true,1042058⟩⟩,
    ⟨⟨false,10942⟩,⟨false,10945⟩⟩, ⟨⟨false,1349⟩,⟨false,1353⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1162963480042⟩,⟨false,1163293435655⟩⟩, [
        ⟨⟨false,1156713730106⟩,⟨false,1157047384240⟩⟩,
        ⟨⟨true,119740601096⟩,⟨true,119634734472⟩⟩,
        ⟨⟨false,12451844994⟩,⟨false,12470845873⟩⟩, ⟨⟨true,1306879003⟩,⟨true,1303995205⟩⟩,
        ⟨⟨false,137369082⟩,⟨false,137773202⟩⟩, ⟨⟨true,14607515⟩,⟨true,14553393⟩⟩,
        ⟨⟨false,1550177⟩,⟨false,1557242⟩⟩, ⟨⟨true,166880⟩,⟨true,165953⟩⟩,
        ⟨⟨false,17838⟩,⟨false,17986⟩⟩, ⟨⟨true,1965⟩,⟨true,1908⟩⟩,
        ⟨⟨false,185⟩,⟨false,235⟩⟩, ⟨⟨true,49⟩,⟨false,2⟩⟩], [
        ⟨⟨false,1162963480042⟩,⟨false,1163293435655⟩⟩,
        ⟨⟨true,120395177514⟩,⟨true,120289246676⟩⟩,
        ⟨⟨false,12520796486⟩,⟨false,12539854605⟩⟩, ⟨⟨true,1314195928⟩,⟨true,1311300404⟩⟩,
        ⟨⟨false,138147236⟩,⟨false,138553241⟩⟩, ⟨⟨true,14691103⟩,⟨true,14636706⟩⟩,
        ⟨⟨false,1559139⟩,⟨false,1566240⟩⟩, ⟨⟨true,167856⟩,⟨true,166920⟩⟩,
        ⟨⟨false,17943⟩,⟨false,18090⟩⟩, ⟨⟨true,1977⟩,⟨true,1920⟩⟩,
        ⟨⟨false,186⟩,⟨false,237⟩⟩, ⟨⟨true,49⟩,⟨false,2⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1964059539598⟩,⟨false,1964565833963⟩⟩, [
        ⟨⟨false,1955549740499⟩,⟨false,1956061860600⟩⟩,
        ⟨⟨true,179439146839⟩,⟨true,179270271619⟩⟩,
        ⟨⟨false,16958698036⟩,⟨false,16986578609⟩⟩, ⟨⟨true,1652480851⟩,⟨true,1648575984⟩⟩,
        ⟨⟨false,164003253⟩,⟨false,164514867⟩⟩, ⟨⟨true,16697866⟩,⟨true,16632929⟩⟩,
        ⟨⟨false,1714038⟩,⟨false,1722191⟩⟩, ⟨⟨true,180021⟩,⟨true,178961⟩⟩,
        ⟨⟨false,18859⟩,⟨false,19062⟩⟩, ⟨⟨true,2074⟩,⟨true,1968⟩⟩,
        ⟨⟨false,171⟩,⟨false,269⟩⟩, ⟨⟨true,81⟩,⟨false,18⟩⟩], [
        ⟨⟨false,1964059539598⟩,⟨false,1964565833963⟩⟩,
        ⟨⟨true,180266535492⟩,⟨true,180097584459⟩⟩,
        ⟨⟨false,17041006381⟩,⟨false,17068959520⟩⟩, ⟨⟨true,1660843083⟩,⟨true,1656924090⟩⟩,
        ⟨⟨false,164863594⟩,⟨false,165377385⟩⟩, ⟨⟨true,16788019⟩,⟨true,16722773⟩⟩,
        ⟨⟨false,1723526⟩,⟨false,1731711⟩⟩, ⟨⟨true,181037⟩,⟨true,179969⟩⟩,
        ⟨⟨false,18967⟩,⟨false,19168⟩⟩, ⟨⟨true,2086⟩,⟨true,1980⟩⟩,
        ⟨⟨false,172⟩,⟨false,271⟩⟩, ⟨⟨true,81⟩,⟨false,18⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2499708963121⟩,⟨false,2500299414584⟩⟩, [
        ⟨⟨false,2490620568929⟩,⟨false,2491217759684⟩⟩,
        ⟨⟨true,203919417828⟩,⟨true,203713061132⟩⟩,
        ⟨⟨false,18112493155⟩,⟨false,18143935652⟩⟩, ⟨⟨true,1708810884⟩,⟨true,1704636493⟩⟩,
        ⟨⟨false,166795456⟩,⟨false,167325793⟩⟩, ⟨⟨true,16841127⟩,⟨true,16774917⟩⟩,
        ⟨⟨false,1721368⟩,⟨false,1729639⟩⟩, ⟨⟨true,180435⟩,⟨true,179324⟩⟩,
        ⟨⟨false,18859⟩,⟨false,19110⟩⟩, ⟨⟨true,2106⟩,⟨true,1952⟩⟩,
        ⟨⟨false,155⟩,⟨false,301⟩⟩, ⟨⟨true,113⟩,⟨false,34⟩⟩], [
        ⟨⟨false,2499708963121⟩,⟨false,2500299414584⟩⟩,
        ⟨⟨true,204774924986⟩,⟨true,204568486329⟩⟩,
        ⟨⟨false,18196201699⟩,⟨false,18227719767⟩⟩, ⟨⟨true,1717244629⟩,⟨true,1713055807⟩⟩,
        ⟨⟨false,167659485⟩,⟨false,168192017⟩⟩, ⟨⟨true,16931476⟩,⟨true,16864955⟩⟩,
        ⟨⟨false,1730868⟩,⟨false,1739168⟩⟩, ⟨⟨true,181451⟩,⟨true,180332⟩⟩,
        ⟨⟨false,18967⟩,⟨false,19216⟩⟩, ⟨⟨true,2118⟩,⟨true,1964⟩⟩,
        ⟨⟨false,156⟩,⟨false,303⟩⟩, ⟨⟨true,113⟩,⟨false,34⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2847368524422⟩,⟨false,2847991896059⟩⟩, [
        ⟨⟨false,2838220163587⟩,⟨false,2838850441890⟩⟩,
        ⟨⟨true,209682859337⟩,⟨true,209453931236⟩⟩,
        ⟨⟨false,18231770884⟩,⟨false,18264156102⟩⟩, ⟨⟨true,1711589631⟩,⟨true,1707381593⟩⟩,
        ⟨⟨false,166862291⟩,⟨false,167393825⟩⟩, ⟨⟨true,16842876⟩,⟨true,16776586⟩⟩,
        ⟨⟨false,1721391⟩,⟨false,1729711⟩⟩, ⟨⟨true,180467⟩,⟨true,179308⟩⟩,
        ⟨⟨false,18843⟩,⟨false,19142⟩⟩, ⟨⟨true,2138⟩,⟨true,1936⟩⟩,
        ⟨⟨false,139⟩,⟨false,333⟩⟩, ⟨⟨true,145⟩,⟨false,50⟩⟩], [
        ⟨⟨false,2847368524422⟩,⟨false,2847991896059⟩⟩,
        ⟨⟨true,210539749155⟩,⟨true,210310736107⟩⟩,
        ⟨⟨false,18315513024⟩,⟨false,18347974065⟩⟩, ⟨⟨true,1720024239⟩,⟨true,1715801755⟩⟩,
        ⟨⟨false,167726343⟩,⟨false,168260072⟩⟩, ⟨⟨true,16933226⟩,⟨true,16866624⟩⟩,
        ⟨⟨false,1730891⟩,⟨false,1739240⟩⟩, ⟨⟨true,181483⟩,⟨true,180316⟩⟩,
        ⟨⟨false,18951⟩,⟨false,19248⟩⟩, ⟨⟨true,2150⟩,⟨true,1948⟩⟩,
        ⟨⟨false,140⟩,⟨false,335⟩⟩, ⟨⟨true,145⟩,⟨false,50⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,3066392123900⟩,⟨false,3067037066285⟩⟩, [
        ⟨⟨false,3057217913408⟩,⟨false,3057869879837⟩⟩,
        ⟨⟨true,206884942944⟩,⟨true,206642077221⟩⟩,
        ⟨⟨false,18283150849⟩,⟨false,18315927809⟩⟩, ⟨⟨true,1710512132⟩,⟨true,1706291520⟩⟩,
        ⟨⟨false,166886557⟩,⟨false,167418535⟩⟩, ⟨⟨true,16842322⟩,⟨true,16775977⟩⟩,
        ⟨⟨false,1721385⟩,⟨false,1729754⟩⟩, ⟨⟨true,180483⟩,⟨true,179276⟩⟩,
        ⟨⟨false,18827⟩,⟨false,19174⟩⟩, ⟨⟨true,2154⟩,⟨true,1904⟩⟩,
        ⟨⟨false,123⟩,⟨false,365⟩⟩, ⟨⟨true,161⟩,⟨false,82⟩⟩], [
        ⟨⟨false,3066392123900⟩,⟨false,3067037066285⟩⟩,
        ⟨⟨true,207741289167⟩,⟨true,207498341766⟩⟩,
        ⟨⟨false,18366905203⟩,⟨false,18399758049⟩⟩, ⟨⟨true,1718946450⟩,⟨true,1714711393⟩⟩,
        ⟨⟨false,167750617⟩,⟨false,168284789⟩⟩, ⟨⟨true,16932672⟩,⟨true,16866015⟩⟩,
        ⟨⟨false,1730885⟩,⟨false,1739283⟩⟩, ⟨⟨true,181499⟩,⟨true,180284⟩⟩,
        ⟨⟨false,18935⟩,⟨false,19280⟩⟩, ⟨⟨true,2166⟩,⟨true,1916⟩⟩,
        ⟨⟨false,124⟩,⟨false,367⟩⟩, ⟨⟨true,161⟩,⟨false,82⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩,
        ⟨⟨true,144⟩,⟨false,96⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,3200325348176⟩,⟨false,3200994385704⟩⟩, [
        ⟨⟨false,3191026102231⟩,⟨false,3191702470142⟩⟩,
        ⟨⟨true,201222644955⟩,⟨true,200970916978⟩⟩,
        ⟨⟨false,18532444529⟩,⟨false,18565894182⟩⟩, ⟨⟨true,1699131072⟩,⟨true,1694864005⟩⟩,
        ⟨⟨false,167423075⟩,⟨false,167958186⟩⟩, ⟨⟨true,16816335⟩,⟨true,16749758⟩⟩,
        ⟨⟨false,1722653⟩,⟨false,1731079⟩⟩, ⟨⟨true,180441⟩,⟨true,179186⟩⟩,
        ⟨⟨false,18811⟩,⟨false,19206⟩⟩, ⟨⟨true,2170⟩,⟨true,1872⟩⟩,
        ⟨⟨false,107⟩,⟨false,397⟩⟩, ⟨⟨true,177⟩,⟨false,114⟩⟩], [
        ⟨⟨false,3200325348176⟩,⟨false,3200994385704⟩⟩,
        ⟨⟨true,202073281732⟩,⟨true,201821480168⟩⟩,
        ⟨⟨false,18616468164⟩,⟨false,18649993543⟩⟩, ⟨⟨true,1707552347⟩,⟨true,1703270801⟩⟩,
        ⟨⟨false,168287782⟩,⟨false,168825090⟩⟩, ⟨⟨true,16906653⟩,⟨true,16839764⟩⟩,
        ⟨⟨false,1732155⟩,⟨false,1740608⟩⟩, ⟨⟨true,181457⟩,⟨true,180194⟩⟩,
        ⟨⟨false,18919⟩,⟨false,19312⟩⟩, ⟨⟨true,2182⟩,⟨true,1884⟩⟩,
        ⟨⟨false,108⟩,⟨false,399⟩⟩, ⟨⟨true,177⟩,⟨false,114⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩,
        ⟨⟨true,160⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,3279824579265⟩,⟨false,3280514499672⟩⟩, [
        ⟨⟨false,3270316096834⟩,⟨false,3271013643306⟩⟩,
        ⟨⟨true,195510923336⟩,⟨true,195253439051⟩⟩,
        ⟨⟨false,18949667498⟩,⟨false,18983863604⟩⟩, ⟨⟨true,1668232686⟩,⟨true,1663889252⟩⟩,
        ⟨⟨false,169741538⟩,⟨false,170284403⟩⟩, ⟨⟨true,16640197⟩,⟨true,16572822⟩⟩,
        ⟨⟨false,1736176⟩,⟨false,1744712⟩⟩, ⟨⟨true,179412⟩,⟨true,178105⟩⟩,
        ⟨⟨false,18870⟩,⟨false,19313⟩⟩, ⟨⟨true,2185⟩,⟨true,1839⟩⟩, ⟨⟨false,91⟩,⟨false,429⟩⟩,
        ⟨⟨true,193⟩,⟨false,146⟩⟩], [
        ⟨⟨false,3279824579265⟩,⟨false,3280514499672⟩⟩,
        ⟨⟨true,196346065442⟩,⟨true,196088516187⟩⟩,
        ⟨⟨false,19034854002⟩,⟨false,19069125831⟩⟩, ⟨⟨true,1676565595⟩,⟨true,1672207614⟩⟩,
        ⟨⟨false,170613038⟩,⟨false,171158112⟩⟩, ⟨⟨true,16729986⟩,⟨true,16662299⟩⟩,
        ⟨⟨false,1745720⟩,⟨false,1754282⟩⟩, ⟨⟨true,180425⟩,⟨true,179109⟩⟩,
        ⟨⟨false,18978⟩,⟨false,19420⟩⟩, ⟨⟨true,2197⟩,⟨true,1851⟩⟩, ⟨⟨false,92⟩,⟨false,431⟩⟩,
        ⟨⟨true,193⟩,⟨false,146⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩, ⟨⟨true,176⟩,⟨false,160⟩⟩,
        ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,3325629767788⟩,⟨false,3326335574186⟩⟩, [
        ⟨⟨false,3315882009173⟩,⟨false,3316595652545⟩⟩,
        ⟨⟨true,190866497848⟩,⟨true,190605233760⟩⟩,
        ⟨⟨false,19426388346⟩,⟨false,19461253129⟩⟩, ⟨⟨true,1618953547⟩,⟨true,1614514750⟩⟩,
        ⟨⟨false,174871154⟩,⟨false,175426514⟩⟩, ⟨⟨true,16102644⟩,⟨true,16033597⟩⟩,
        ⟨⟨false,1792868⟩,⟨false,1801645⟩⟩, ⟨⟨true,173415⟩,⟨true,172035⟩⟩,
        ⟨⟨false,19487⟩,⟨false,19982⟩⟩, ⟨⟨true,2138⟩,⟨true,1744⟩⟩, ⟨⟨false,76⟩,⟨false,462⟩⟩,
        ⟨⟨true,209⟩,⟨false,178⟩⟩], [
        ⟨⟨false,3325629767788⟩,⟨false,3326335574186⟩⟩,
        ⟨⟨true,191676906094⟩,⟨true,191415583105⟩⟩,
        ⟨⟨false,19514149575⟩,⟨false,19549090723⟩⟩, ⟨⟨true,1627016596⟩,⟨true,1622563071⟩⟩,
        ⟨⟨false,175771125⟩,⟨false,176328726⟩⟩, ⟨⟨true,16189408⟩,⟨true,16120044⟩⟩,
        ⟨⟨false,1802735⟩,⟨false,1811538⟩⟩, ⟨⟨true,174392⟩,⟨true,173005⟩⟩,
        ⟨⟨false,19600⟩,⟨false,20093⟩⟩, ⟨⟨true,2150⟩,⟨true,1756⟩⟩, ⟨⟨false,77⟩,⟨false,464⟩⟩,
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
    ⟨true, ⟨⟨false,3122413011966⟩,⟨false,3123741119995⟩⟩, [
        ⟨⟨false,3104827270231⟩,⟨false,3106161605108⟩⟩,
        ⟨⟨true,329157067899⟩,⟨true,328804676553⟩⟩,
        ⟨⟨false,35032938573⟩,⟨false,35094529960⟩⟩, ⟨⟨true,3763913458⟩,⟨true,3754568285⟩⟩,
        ⟨⟨false,404652579⟩,⟨false,405973679⟩⟩, ⟨⟨true,44024933⟩,⟨true,43845762⟩⟩,
        ⟨⟨false,4774990⟩,⟨false,4798671⟩⟩, ⟨⟨true,525591⟩,⟨true,522493⟩⟩,
        ⟨⟨false,57416⟩,⟨false,57843⟩⟩, ⟨⟨true,6409⟩,⟨true,6320⟩⟩,
        ⟨⟨false,678⟩,⟨false,733⟩⟩, ⟨⟨true,103⟩,⟨true,54⟩⟩], [
        ⟨⟨false,3122413011966⟩,⟨false,3123741119995⟩⟩,
        ⟨⟨true,331042545499⟩,⟨true,330689443895⟩⟩,
        ⟨⟨false,35236077734⟩,⟨false,35297902756⟩⟩, ⟨⟨true,3785968388⟩,⟨true,3776579936⟩⟩,
        ⟨⟨false,407049824⟩,⟨false,408377696⟩⟩, ⟨⟨true,44288241⟩,⟨true,44108089⟩⟩,
        ⟨⟨false,4803822⟩,⟨false,4827644⟩⟩, ⟨⟨true,528793⟩,⟨true,525675⟩⟩,
        ⟨⟨false,57766⟩,⟨false,58198⟩⟩, ⟨⟨true,6449⟩,⟨true,6358⟩⟩,
        ⟨⟨false,682⟩,⟨false,737⟩⟩, ⟨⟨true,105⟩,⟨true,54⟩⟩, ⟨⟨true,13⟩,⟨false,37⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,4757943162649⟩,⟨false,4759850924874⟩⟩, [
        ⟨⟨false,4735477386529⟩,⟨false,4737394622343⟩⟩,
        ⟨⟨true,454544293747⟩,⟨true,454035412365⟩⟩,
        ⟨⟨false,44763733561⟩,⟨false,44846942741⟩⟩, ⟨⟨true,4530903418⟩,⟨true,4519056322⟩⟩,
        ⟨⟨false,465331953⟩,⟨false,466920256⟩⟩, ⟨⟨true,48914129⟩,⟨true,48707634⟩⟩,
        ⟨⟨false,5167894⟩,⟨false,5194319⟩⟩, ⟨⟨true,557877⟩,⟨true,554480⟩⟩,
        ⟨⟨false,60021⟩,⟨false,60512⟩⟩, ⟨⟨true,6652⟩,⟨true,6511⟩⟩,
        ⟨⟨false,674⟩,⟨false,778⟩⟩, ⟨⟨true,135⟩,⟨true,38⟩⟩], [
        ⟨⟨false,4757943162649⟩,⟨false,4759850924874⟩⟩,
        ⟨⟨true,456813325912⟩,⟨true,456303583860⟩⟩,
        ⟨⟨false,44997305353⟩,⟨false,45080794490⟩⟩, ⟨⟨true,4555403459⟩,⟨true,4543506431⟩⟩,
        ⟨⟨false,467926272⟩,⟨false,469522136⟩⟩, ⟨⟨true,49193575⟩,⟨true,48986012⟩⟩,
        ⟨⟨false,5198041⟩,⟨false,5224620⟩⟩, ⟨⟨true,561187⟩,⟨true,557771⟩⟩,
        ⟨⟨false,60379⟩,⟨false,60876⟩⟩, ⟨⟨true,6693⟩,⟨true,6550⟩⟩,
        ⟨⟨false,678⟩,⟨false,782⟩⟩, ⟨⟨true,137⟩,⟨true,38⟩⟩, ⟨⟨true,29⟩,⟨false,69⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,5586680435588⟩,⟨false,5588823739832⟩⟩, [
        ⟨⟨false,5563251944012⟩,⟨false,5565405887002⟩⟩,
        ⟨⟨true,493865012977⟩,⟨true,493287679419⟩⟩,
        ⟨⟨false,46683513155⟩,⟨false,46773205862⟩⟩, ⟨⟨true,4627860562⟩,⟨true,4615514042⟩⟩,
        ⟨⟨false,470290666⟩,⟨false,471914439⟩⟩, ⟨⟨true,49176412⟩,⟨true,48967473⟩⟩,
        ⟨⟨false,5181712⟩,⟨false,5208332⟩⟩, ⟨⟨true,558655⟩,⟨true,555205⟩⟩,
        ⟨⟨false,60041⟩,⟨false,60580⟩⟩, ⟨⟨true,6684⟩,⟨true,6495⟩⟩,
        ⟨⟨false,658⟩,⟨false,810⟩⟩, ⟨⟨true,167⟩,⟨true,22⟩⟩], [
        ⟨⟨false,5586680435588⟩,⟨false,5588823739832⟩⟩,
        ⟨⟨true,496182446922⟩,⟨true,495604221731⟩⟩,
        ⟨⟨false,46919571648⟩,⟨false,47009550828⟩⟩, ⟨⟨true,4652491533⟩,⟨true,4640094468⟩⟩,
        ⟨⟨false,472891925⟩,⟨false,474523306⟩⟩, ⟨⟨true,49456238⟩,⟨true,49246224⟩⟩,
        ⟨⟨false,5211878⟩,⟨false,5238652⟩⟩, ⟨⟨true,561966⟩,⟨true,558498⟩⟩,
        ⟨⟨false,60399⟩,⟨false,60944⟩⟩, ⟨⟨true,6725⟩,⟨true,6534⟩⟩,
        ⟨⟨false,662⟩,⟨false,814⟩⟩, ⟨⟨true,169⟩,⟨true,22⟩⟩, ⟨⟨true,45⟩,⟨false,101⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,5992904093564⟩,⟨false,5995134638151⟩⟩, [
        ⟨⟨false,5969396500620⟩,⟨false,5971637856591⟩⟩,
        ⟨⟨true,501110966438⟩,⟨true,500503752891⟩⟩,
        ⟨⟨false,46840872156⟩,⟨false,46931859196⟩⟩, ⟨⟨true,4631675997⟩,⟨true,4619281449⟩⟩,
        ⟨⟨false,470385686⟩,⟨false,472011207⟩⟩, ⟨⟨true,49178973⟩,⟨true,48969933⟩⟩,
        ⟨⟨false,5181759⟩,⟨false,5208427⟩⟩, ⟨⟨true,558687⟩,⟨true,555189⟩⟩,
        ⟨⟨false,60025⟩,⟨false,60612⟩⟩, ⟨⟨true,6716⟩,⟨true,6479⟩⟩,
        ⟨⟨false,642⟩,⟨false,842⟩⟩, ⟨⟨true,199⟩,⟨true,6⟩⟩], [
        ⟨⟨false,5992904093564⟩,⟨false,5995134638151⟩⟩,
        ⟨⟨true,503430299029⟩,⟨true,502822188582⟩⟩,
        ⟨⟨false,47076978411⟩,⟨false,47168252310⟩⟩, ⟨⟨true,4656308233⟩,⟨true,4643863118⟩⟩,
        ⟨⟨false,472986978⟩,⟨false,474620107⟩⟩, ⟨⟨true,49458800⟩,⟨true,49248686⟩⟩,
        ⟨⟨false,5211925⟩,⟨false,5238747⟩⟩, ⟨⟨true,561998⟩,⟨true,558482⟩⟩,
        ⟨⟨false,60383⟩,⟨false,60976⟩⟩, ⟨⟨true,6757⟩,⟨true,6518⟩⟩,
        ⟨⟨false,646⟩,⟨false,846⟩⟩, ⟨⟨true,201⟩,⟨true,6⟩⟩, ⟨⟨true,61⟩,⟨false,133⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,6185517808146⟩,⟨false,6187790922449⟩⟩, [
        ⟨⟨false,6161988967153⟩,⟨false,6164272999957⟩⟩,
        ⟨⟨true,498783455942⟩,⟨true,498162972276⟩⟩,
        ⟨⟨false,46883093014⟩,⟨false,46974406311⟩⟩, ⟨⟨true,4630793377⟩,⟨true,4618388632⟩⟩,
        ⟨⟨false,470405602⟩,⟨false,472031489⟩⟩, ⟨⟨true,49178521⟩,⟨true,48969428⟩⟩,
        ⟨⟨false,5181751⟩,⟨false,5208467⟩⟩, ⟨⟨true,558704⟩,⟨true,555158⟩⟩,
        ⟨⟨false,60009⟩,⟨false,60644⟩⟩, ⟨⟨true,6733⟩,⟨true,6448⟩⟩,
        ⟨⟨false,626⟩,⟨false,874⟩⟩, ⟨⟨true,216⟩,⟨false,25⟩⟩], [
        ⟨⟨false,6185517808146⟩,⟨false,6187790922449⟩⟩,
        ⟨⟨true,501102343340⟩,⟨true,500480965327⟩⟩,
        ⟨⟨false,47119209316⟩,⟨false,47210809477⟩⟩, ⟨⟨true,4655425376⟩,⟨true,4642970058⟩⟩,
        ⟨⟨false,473006900⟩,⟨false,474640395⟩⟩, ⟨⟨true,49458348⟩,⟨true,49248181⟩⟩,
        ⟨⟨false,5211917⟩,⟨false,5238787⟩⟩, ⟨⟨true,562015⟩,⟨true,558451⟩⟩,
        ⟨⟨false,60367⟩,⟨false,61008⟩⟩, ⟨⟨true,6774⟩,⟨true,6487⟩⟩,
        ⟨⟨false,630⟩,⟨false,878⟩⟩, ⟨⟨true,218⟩,⟨false,25⟩⟩, ⟨⟨true,77⟩,⟨false,165⟩⟩,
        ⟨⟨true,145⟩,⟨false,95⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,6273862003587⟩,⟨false,6276163812258⟩⟩, [
        ⟨⟨false,6250250744897⟩,⟨false,6252563686920⟩⟩,
        ⟨⟨true,495052145807⟩,⟨true,494425581119⟩⟩,
        ⟨⟨false,47047386485⟩,⟨false,47139175555⟩⟩, ⟨⟨true,4623277720⟩,⟨true,4610842713⟩⟩,
        ⟨⟨false,470761301⟩,⟨false,472389215⟩⟩, ⟨⟨true,49161192⟩,⟨true,48951940⟩⟩,
        ⟨⟨false,5182594⟩,⟨false,5209365⟩⟩, ⟨⟨true,558683⟩,⟨true,555088⟩⟩,
        ⟨⟨false,59993⟩,⟨false,60676⟩⟩, ⟨⟨true,6749⟩,⟨true,6416⟩⟩,
        ⟨⟨false,610⟩,⟨false,906⟩⟩, ⟨⟨true,232⟩,⟨false,57⟩⟩], [
        ⟨⟨false,6273862003587⟩,⟨false,6276163812258⟩⟩,
        ⟨⟨true,497367263364⟩,⟨true,496739808887⟩⟩,
        ⟨⟨false,47283681295⟩,⟨false,47375757144⟩⟩, ⟨⟨true,4647901018⟩,⟨true,4635415426⟩⟩,
        ⟨⟨false,473363034⟩,⟨false,474998560⟩⟩, ⟨⟨true,49440998⟩,⟨true,49230671⟩⟩,
        ⟨⟨false,5212761⟩,⟨false,5239686⟩⟩, ⟨⟨true,561993⟩,⟨true,558381⟩⟩,
        ⟨⟨false,60351⟩,⟨false,61040⟩⟩, ⟨⟨true,6790⟩,⟨true,6455⟩⟩,
        ⟨⟨false,614⟩,⟨false,910⟩⟩, ⟨⟨true,234⟩,⟨false,57⟩⟩, ⟨⟨true,93⟩,⟨false,197⟩⟩,
        ⟨⟨true,161⟩,⟨false,127⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,6313059498998⟩,⟨false,6315378182190⟩⟩, [
        ⟨⟨false,6289343080951⟩,⟨false,6291673046805⟩⟩,
        ⟨⟨true,492209133412⟩,⟨true,491579666235⟩⟩,
        ⟨⟨false,47257061217⟩,⟨false,47349243504⟩⟩, ⟨⟨true,4607594822⟩,⟨true,4595118594⟩⟩,
        ⟨⟨false,471950515⟩,⟨false,473582399⟩⟩, ⟨⟨true,49069847⟩,⟨true,48860175⟩⟩,
        ⟨⟨false,5189678⟩,⟨false,5216530⟩⟩, ⟨⟨true,558146⟩,⟨true,554501⟩⟩,
        ⟨⟨false,60013⟩,⟨false,60744⟩⟩, ⟨⟨true,6765⟩,⟨true,6384⟩⟩,
        ⟨⟨false,594⟩,⟨false,938⟩⟩, ⟨⟨true,248⟩,⟨false,89⟩⟩], [
        ⟨⟨false,6313059498998⟩,⟨false,6315378182190⟩⟩,
        ⟨⟨true,494516385618⟩,⟨true,493886032947⟩⟩,
        ⟨⟨false,47493952456⟩,⟨false,47586421642⟩⟩, ⟨⟨true,4632172288⟩,⟨true,4619645442⟩⟩,
        ⟨⟨false,474555812⟩,⟨false,476195313⟩⟩, ⟨⟨true,49349373⟩,⟨true,49138623⟩⟩,
        ⟨⟨false,5219868⟩,⟨false,5246873⟩⟩, ⟨⟨true,561454⟩,⟨true,557794⟩⟩,
        ⟨⟨false,60371⟩,⟨false,61108⟩⟩, ⟨⟨true,6806⟩,⟨true,6423⟩⟩,
        ⟨⟨false,598⟩,⟨false,942⟩⟩, ⟨⟨true,250⟩,⟨false,89⟩⟩, ⟨⟨true,109⟩,⟨false,229⟩⟩,
        ⟨⟨true,177⟩,⟨false,159⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,6329883450097⟩,⟨false,6332211186396⟩⟩, [
        ⟨⟨false,6306076552031⟩,⟨false,6308415644592⟩⟩,
        ⟨⟨true,490478487008⟩,⟨true,489847419195⟩⟩,
        ⟨⟨false,47437316422⟩,⟨false,47529759228⟩⟩, ⟨⟨true,4588686559⟩,⟨true,4576171751⟩⟩,
        ⟨⟨false,473948126⟩,⟨false,475585195⟩⟩, ⟨⟨true,48857324⟩,⟨true,48646970⟩⟩,
        ⟨⟨false,5212424⟩,⟨false,5239403⟩⟩, ⟨⟨true,555714⟩,⟨true,552012⟩⟩,
        ⟨⟨false,60258⟩,⟨false,61039⟩⟩, ⟨⟨true,6761⟩,⟨true,6332⟩⟩,
        ⟨⟨false,578⟩,⟨false,970⟩⟩, ⟨⟨true,264⟩,⟨false,121⟩⟩], [
        ⟨⟨false,6329883450097⟩,⟨false,6332211186396⟩⟩,
        ⟨⟨true,492776247230⟩,⟨true,492144297029⟩⟩,
        ⟨⟨false,47675210427⟩,⟨false,47767940518⟩⟩, ⟨⟨true,4613157334⟩,⟨true,4600591814⟩⟩,
        ⟨⟨false,476564855⟩,⟨false,478209554⟩⟩, ⟨⟨true,49135619⟩,⟨true,48924182⟩⟩,
        ⟨⟨false,5242747⟩,⟨false,5269879⟩⟩, ⟨⟨true,559008⟩,⟨true,555291⟩⟩,
        ⟨⟨false,60618⟩,⟨false,61403⟩⟩, ⟨⟨true,6802⟩,⟨true,6371⟩⟩,
        ⟨⟨false,582⟩,⟨false,974⟩⟩, ⟨⟨true,266⟩,⟨false,121⟩⟩, ⟨⟨true,125⟩,⟨false,261⟩⟩,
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
        (hz : (⟨⟨true,52861135951⟩,⟨true,42288908761⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 2 bands d0 d1 θ :=
    enclose (p := 2) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,52861135951⟩,⟨true,42288908761⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA112) (ab := accB112)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z49B1
