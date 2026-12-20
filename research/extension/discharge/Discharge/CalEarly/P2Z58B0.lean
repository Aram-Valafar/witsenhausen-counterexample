import Discharge.CalEarly.P2Z58D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z58B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P2Z58D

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

private def midA : Iv := ⟨⟨false,14778145005443⟩,⟨false,14780223330184⟩⟩
private def halfA : Iv := ⟨⟨false,3798674183943⟩,⟨false,3798721927511⟩⟩
private def midB : Iv := ⟨⟨false,22588937157317⟩,⟨false,22591131190505⟩⟩
private def halfB : Iv := ⟨⟨false,4012117967927⟩,⟨false,4012185932815⟩⟩
private def midDiff : Iv := ⟨⟨true,7810907860323⟩,⟨true,7810792151871⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3890280080012⟩,⟨true,3890219467145⟩⟩,
    ⟨⟨false,129422343028⟩,⟨false,129422768362⟩⟩, ⟨⟨false,822780647⟩,⟨false,822878616⟩⟩,
    ⟨⟨true,15674258⟩,⟨true,15673236⟩⟩, ⟨⟨true,776239⟩,⟨true,776170⟩⟩,
    ⟨⟨false,14917⟩,⟨false,14923⟩⟩, ⟨⟨false,818⟩,⟨false,821⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3890219841668⟩,⟨false,3890279737958⟩⟩,
    ⟨⟨false,132004503448⟩,⟨false,132005494473⟩⟩, ⟨⟨false,1175471234⟩,⟨false,1175569003⟩⟩,
    ⟨⟨true,13618450⟩,⟨true,13618320⟩⟩, ⟨⟨true,1043739⟩,⟨true,1043640⟩⟩,
    ⟨⟨false,10928⟩,⟨false,10932⟩⟩, ⟨⟨false,1353⟩,⟨false,1356⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1167843251351⟩,⟨false,1168175084750⟩⟩, [
        ⟨⟨false,1161572855386⟩,⟨false,1161908484545⟩⟩,
        ⟨⟨true,120189774052⟩,⟨true,120082543289⟩⟩,
        ⟨⟨false,12492827945⟩,⟨false,12512086090⟩⟩, ⟨⟨true,1310627046⟩,⟨true,1307704858⟩⟩,
        ⟨⟨false,137699199⟩,⟨false,138108502⟩⟩, ⟨⟨true,14636784⟩,⟨true,14582000⟩⟩,
        ⟨⟨false,1552552⟩,⟨false,1559696⟩⟩, ⟨⟨true,167074⟩,⟨true,166136⟩⟩,
        ⟨⟨false,17850⟩,⟨false,17997⟩⟩, ⟨⟨true,1967⟩,⟨true,1909⟩⟩,
        ⟨⟨false,185⟩,⟨false,235⟩⟩, ⟨⟨true,49⟩,⟨false,2⟩⟩], [
        ⟨⟨false,1167843251351⟩,⟨false,1168175084750⟩⟩,
        ⟨⟨true,120846216655⟩,⟨true,120738925386⟩⟩,
        ⟨⟨false,12561945959⟩,⟨false,12581261609⟩⟩, ⟨⟨true,1317958511⟩,⟨true,1315024507⟩⟩,
        ⟨⟨false,138478552⟩,⟨false,138889759⟩⟩, ⟨⟨true,14720467⟩,⟨true,14665410⟩⟩,
        ⟨⟨false,1561521⟩,⟨false,1568702⟩⟩, ⟨⟨true,168049⟩,⟨true,167103⟩⟩,
        ⟨⟨false,17954⟩,⟨false,18102⟩⟩, ⟨⟨true,1977⟩,⟨true,1921⟩⟩,
        ⟨⟨false,185⟩,⟨false,236⟩⟩, ⟨⟨true,49⟩,⟨false,1⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1971362066408⟩,⟨false,1971871100058⟩⟩, [
        ⟨⟨false,1962827590866⟩,⟨false,1963342594294⟩⟩,
        ⟨⟨true,180031561144⟩,⟨true,179860507680⟩⟩,
        ⟨⟨false,17007634523⟩,⟨false,17035885637⟩⟩, ⟨⟨true,1656639177⟩,⟨true,1652683696⟩⟩,
        ⟨⟨false,164348217⟩,⟨false,164866201⟩⟩, ⟨⟨true,16727182⟩,⟨true,16661473⟩⟩,
        ⟨⟨false,1716312⟩,⟨false,1724553⟩⟩, ⟨⟨true,180201⟩,⟨true,179129⟩⟩,
        ⟨⟨false,18869⟩,⟨false,19071⟩⟩, ⟨⟨true,2076⟩,⟨true,1969⟩⟩,
        ⟨⟨false,171⟩,⟨false,269⟩⟩, ⟨⟨true,81⟩,⟨false,18⟩⟩], [
        ⟨⟨false,1971362066408⟩,⟨false,1971871100058⟩⟩,
        ⟨⟨true,180861017359⟩,⟨true,180689893195⟩⟩,
        ⟨⟨false,17090117076⟩,⟨false,17118441067⟩⟩, ⟨⟨true,1665015950⟩,⟨true,1661046236⟩⟩,
        ⟨⟨false,165209707⟩,⟨false,165729894⟩⟩, ⟨⟨true,16817423⟩,⟨true,16751407⟩⟩,
        ⟨⟨false,1725805⟩,⟨false,1734082⟩⟩, ⟨⟨true,181217⟩,⟨true,180139⟩⟩,
        ⟨⟨false,18976⟩,⟨false,19178⟩⟩, ⟨⟨true,2086⟩,⟨true,1981⟩⟩,
        ⟨⟨false,171⟩,⟨false,270⟩⟩, ⟨⟨true,81⟩,⟨false,17⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2507997774747⟩,⟨false,2508591332506⟩⟩, [
        ⟨⟨false,2498884806983⟩,⟨false,2499485265859⟩⟩,
        ⟨⟨true,204531416086⟩,⟨true,204322401280⟩⟩,
        ⟨⟨false,18161187317⟩,⟨false,18193040807⟩⟩, ⟨⟨true,1712907428⟩,⟨true,1708679794⟩⟩,
        ⟨⟨false,167134694⟩,⟨false,167671553⟩⟩, ⟨⟨true,16870035⟩,⟨true,16803045⟩⟩,
        ⟨⟨false,1723616⟩,⟨false,1731972⟩⟩, ⟨⟨true,180613⟩,⟨true,179490⟩⟩,
        ⟨⟨false,18869⟩,⟨false,19119⟩⟩, ⟨⟨true,2108⟩,⟨true,1953⟩⟩,
        ⟨⟨false,155⟩,⟨false,301⟩⟩, ⟨⟨true,113⟩,⟨false,34⟩⟩], [
        ⟨⟨false,2507997774747⟩,⟨false,2508591332506⟩⟩,
        ⟨⟨true,205388959032⟩,⟨true,205179867729⟩⟩,
        ⟨⟨false,18245067243⟩,⟨false,18276996613⟩⟩, ⟨⟨true,1721355509⟩,⟨true,1717113334⟩⟩,
        ⟨⟨false,167999851⟩,⟨false,168538942⟩⟩, ⟨⟨true,16960471⟩,⟨true,16893174⟩⟩,
        ⟨⟨false,1733118⟩,⟨false,1741511⟩⟩, ⟨⟨true,181631⟩,⟨true,180501⟩⟩,
        ⟨⟨false,18976⟩,⟨false,19226⟩⟩, ⟨⟨true,2118⟩,⟨true,1965⟩⟩,
        ⟨⟨false,155⟩,⟨false,302⟩⟩, ⟨⟨true,113⟩,⟨false,33⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2855882266278⟩,⟨false,2856508898490⟩⟩, [
        ⟨⟨false,2846709573851⟩,⟨false,2847343277953⟩⟩,
        ⟨⟨true,210281599122⟩,⟨true,210049735136⟩⟩,
        ⟨⟨false,18279974237⟩,⟨false,18312777592⟩⟩, ⟨⟨true,1715670355⟩,⟨true,1711408911⟩⟩,
        ⟨⟨false,167201024⟩,⟨false,167739085⟩⟩, ⟨⟨true,16871767⟩,⟨true,16804700⟩⟩,
        ⟨⟨false,1723639⟩,⟨false,1732043⟩⟩, ⟨⟨true,180645⟩,⟨true,179474⟩⟩,
        ⟨⟨false,18853⟩,⟨false,19151⟩⟩, ⟨⟨true,2140⟩,⟨true,1937⟩⟩,
        ⟨⟨false,139⟩,⟨false,333⟩⟩, ⟨⟨true,145⟩,⟨false,50⟩⟩], [
        ⟨⟨false,2855882266278⟩,⟨false,2856508898490⟩⟩,
        ⟨⟨true,211140516755⟩,⟨true,210908573327⟩⟩,
        ⟨⟨false,18363887509⟩,⟨false,18396766992⟩⟩, ⟨⟨true,1724119285⟩,⟨true,1719843291⟩⟩,
        ⟨⟨false,168066202⟩,⟨false,168606496⟩⟩, ⟨⟨true,16962203⟩,⟨true,16894829⟩⟩,
        ⟨⟨false,1733141⟩,⟨false,1741582⟩⟩, ⟨⟨true,181663⟩,⟨true,180485⟩⟩,
        ⟨⟨false,18960⟩,⟨false,19258⟩⟩, ⟨⟨true,2150⟩,⟨true,1949⟩⟩,
        ⟨⟨false,139⟩,⟨false,334⟩⟩, ⟨⟨true,145⟩,⟨false,49⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,3074783523829⟩,⟨false,3075431800824⟩⟩, [
        ⟨⟨false,3065584851576⟩,⟨false,3066240320602⟩⟩,
        ⟨⟨true,207474210512⟩,⟨true,207228252650⟩⟩,
        ⟨⟨false,18331609296⟩,⟨false,18364809254⟩⟩, ⟨⟨true,1714585570⟩,⟨true,1710311386⟩⟩,
        ⟨⟨false,167225500⟩,⟨false,167764008⟩⟩, ⟨⟨true,16871206⟩,⟨true,16804085⟩⟩,
        ⟨⟨false,1723634⟩,⟨false,1732086⟩⟩, ⟨⟨true,180661⟩,⟨true,179442⟩⟩,
        ⟨⟨false,18837⟩,⟨false,19183⟩⟩, ⟨⟨true,2156⟩,⟨true,1905⟩⟩,
        ⟨⟨false,123⟩,⟨false,365⟩⟩, ⟨⟨true,161⟩,⟨false,82⟩⟩], [
        ⟨⟨false,3074783523829⟩,⟨false,3075431800824⟩⟩,
        ⟨⟨true,208332580849⟩,⟨true,208086546846⟩⟩,
        ⟨⟨false,18415534887⟩,⟨false,18448811038⟩⟩, ⟨⟨true,1723034210⟩,⟨true,1718745472⟩⟩,
        ⟨⟨false,168090686⟩,⟨false,168631424⟩⟩, ⟨⟨true,16961642⟩,⟨true,16894213⟩⟩,
        ⟨⟨false,1733136⟩,⟨false,1741625⟩⟩, ⟨⟨true,181679⟩,⟨true,180453⟩⟩,
        ⟨⟨false,18944⟩,⟨false,19290⟩⟩, ⟨⟨true,2166⟩,⟨true,1917⟩⟩,
        ⟨⟨false,123⟩,⟨false,366⟩⟩, ⟨⟨true,161⟩,⟨false,81⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩,
        ⟨⟨true,144⟩,⟨false,96⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,3208478966470⟩,⟨false,3209151357764⟩⟩, [
        ⟨⟨false,3199155179457⟩,⟨false,3199835073200⟩⟩,
        ⟨⟨true,201814981218⟩,⟨true,201560077320⟩⟩,
        ⟨⟨false,18581053085⟩,⟨false,18614933849⟩⟩, ⟨⟨true,1703185445⟩,⟨true,1698864245⟩⟩,
        ⟨⟨false,167763465⟩,⟨false,168305142⟩⟩, ⟨⟨true,16845123⟩,⟨true,16777770⟩⟩,
        ⟨⟨false,1724910⟩,⟨false,1733418⟩⟩, ⟨⟨true,180619⟩,⟨true,179352⟩⟩,
        ⟨⟨false,18821⟩,⟨false,19215⟩⟩, ⟨⟨true,2172⟩,⟨true,1873⟩⟩,
        ⟨⟨false,107⟩,⟨false,397⟩⟩, ⟨⟨true,177⟩,⟨false,114⟩⟩], [
        ⟨⟨false,3208478966470⟩,⟨false,3209151357764⟩⟩,
        ⟨⟨true,202667632380⟩,⟨true,202412660519⟩⟩,
        ⟨⟨false,18665248689⟩,⟨false,18699205491⟩⟩, ⟨⟨true,1711620993⟩,⟨true,1707285208⟩⟩,
        ⟨⟨false,168629297⟩,⟨false,169173211⟩⟩, ⟨⟨true,16935527⟩,⟨true,16867865⟩⟩,
        ⟨⟨false,1734412⟩,⟨false,1742959⟩⟩, ⟨⟨true,181637⟩,⟨true,180363⟩⟩,
        ⟨⟨false,18928⟩,⟨false,19322⟩⟩, ⟨⟨true,2182⟩,⟨true,1885⟩⟩,
        ⟨⟨false,107⟩,⟨false,398⟩⟩, ⟨⟨true,177⟩,⟨false,113⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩,
        ⟨⟨true,160⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,3287739435095⟩,⟨false,3288432688936⟩⟩, [
        ⟨⟨false,3278206723535⟩,⟨false,3278907779025⟩⟩,
        ⟨⟨true,196116110314⟩,⟨true,195855408660⟩⟩,
        ⟨⟨false,18997645241⟩,⟨false,19032279365⟩⟩, ⟨⟨true,1672311506⟩,⟨true,1667913118⟩⟩,
        ⟨⟨false,170081732⟩,⟨false,170631244⟩⟩, ⟨⟨true,16668877⟩,⟨true,16600718⟩⟩,
        ⟨⟨false,1738450⟩,⟨false,1747067⟩⟩, ⟨⟨true,179588⟩,⟨true,178267⟩⟩,
        ⟨⟨false,18880⟩,⟨false,19322⟩⟩, ⟨⟨true,2187⟩,⟨true,1840⟩⟩, ⟨⟨false,91⟩,⟨false,429⟩⟩,
        ⟨⟨true,193⟩,⟨false,146⟩⟩], [
        ⟨⟨false,3287739435095⟩,⟨false,3288432688936⟩⟩,
        ⟨⟨true,196953278743⟩,⟨true,196692517875⟩⟩,
        ⟨⟨false,19083003637⟩,⟨false,19117713801⟩⟩, ⟨⟨true,1680658629⟩,⟨true,1676245589⟩⟩,
        ⟨⟨false,170954365⟩,⟨false,171506128⟩⟩, ⟨⟨true,16758753⟩,⟨true,16690286⟩⟩,
        ⟨⟨false,1747996⟩,⟨false,1756651⟩⟩, ⟨⟨true,180605⟩,⟨true,179276⟩⟩,
        ⟨⟨false,18987⟩,⟨false,19430⟩⟩, ⟨⟨true,2197⟩,⟨true,1852⟩⟩, ⟨⟨false,91⟩,⟨false,430⟩⟩,
        ⟨⟨true,193⟩,⟨false,145⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩, ⟨⟨true,176⟩,⟨false,160⟩⟩,
        ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,3333350299591⟩,⟨false,3334059399756⟩⟩, [
        ⟨⟨false,3323579057481⟩,⟨false,3324296172743⟩⟩,
        ⟨⟨true,191488808767⟩,⟨true,191224309149⟩⟩,
        ⟨⟨false,19472872638⟩,⟨false,19508179949⟩⟩, ⟨⟨true,1623159750⟩,⟨true,1618665216⟩⟩,
        ⟨⟨false,175200870⟩,⟨false,175762989⟩⟩, ⟨⟨true,16132134⟩,⟨true,16062286⟩⟩,
        ⟨⟨false,1795089⟩,⟨false,1803949⟩⟩, ⟨⟨true,173594⟩,⟨true,172201⟩⟩,
        ⟨⟨false,19497⟩,⟨false,19991⟩⟩, ⟨⟨true,2140⟩,⟨true,1745⟩⟩, ⟨⟨false,76⟩,⟨false,462⟩⟩,
        ⟨⟨true,209⟩,⟨false,178⟩⟩], [
        ⟨⟨false,3333350299591⟩,⟨false,3334059399756⟩⟩,
        ⟨⟨true,192301306823⟩,⟨true,192036754279⟩⟩,
        ⟨⟨false,19560800542⟩,⟨false,19596184530⟩⟩, ⟨⟨true,1631237414⟩,⟨true,1626728048⟩⟩,
        ⟨⟨false,176101946⟩,⟨false,176666350⟩⟩, ⟨⟨true,16218989⟩,⟨true,16148825⟩⟩,
        ⟨⟨false,1804958⟩,⟨false,1813857⟩⟩, ⟨⟨true,174574⟩,⟨true,173173⟩⟩,
        ⟨⟨false,19609⟩,⟨false,20104⟩⟩, ⟨⟨true,2150⟩,⟨true,1757⟩⟩, ⟨⟨false,76⟩,⟨false,463⟩⟩,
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
    ⟨true, ⟨⟨false,3138188068927⟩,⟨false,3139525398618⟩⟩, [
        ⟨⟨false,3120490225758⟩,⟨false,3121833705781⟩⟩,
        ⟨⟨true,331037304803⟩,⟨true,330683496417⟩⟩,
        ⟨⟨false,35256319647⟩,⟨false,35318148726⟩⟩, ⟨⟨true,3790353332⟩,⟨true,3780968941⟩⟩,
        ⟨⟨false,407760429⟩,⟨false,409087742⟩⟩, ⟨⟨true,44390797⟩,⟨true,44210684⟩⟩,
        ⟨⟨false,4817772⟩,⟨false,4841594⟩⟩, ⟨⟨true,530623⟩,⟨true,527503⟩⟩,
        ⟨⟨false,58002⟩,⟨false,58433⟩⟩, ⟨⟨true,6479⟩,⟨true,6388⟩⟩,
        ⟨⟨false,685⟩,⟨false,742⟩⟩, ⟨⟨true,105⟩,⟨true,54⟩⟩], [
        ⟨⟨false,3138188068927⟩,⟨false,3139525398618⟩⟩,
        ⟨⟨true,332936044492⟩,⟨true,332581513486⟩⟩,
        ⟨⟨false,35461018632⟩,⟨false,35523083390⟩⟩, ⟨⟨true,3812591753⟩,⟨true,3803163752⟩⟩,
        ⟨⟨false,410179144⟩,⟨false,411513289⟩⟩, ⟨⟨true,44656627⟩,⟨true,44475528⟩⟩,
        ⟨⟨false,4846900⟩,⟨false,4870859⟩⟩, ⟨⟨true,533857⟩,⟨true,530723⟩⟩,
        ⟨⟨false,58358⟩,⟨false,58793⟩⟩, ⟨⟨true,6517⟩,⟨true,6427⟩⟩,
        ⟨⟨false,691⟩,⟨false,748⟩⟩, ⟨⟨true,105⟩,⟨true,55⟩⟩, ⟨⟨true,13⟩,⟨false,37⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,4779696626407⟩,⟨false,4781617011818⟩⟩, [
        ⟨⟨false,4757092387859⟩,⟨false,4759022144483⟩⟩,
        ⟨⟨true,456993152659⟩,⟨true,456482519258⟩⟩,
        ⟨⟨false,45039729209⟩,⟨false,45123226878⟩⟩, ⟨⟨true,4562135599⟩,⟨true,4550241744⟩⟩,
        ⟨⟨false,468870319⟩,⟨false,470465849⟩⟩, ⟨⟨true,49318615⟩,⟨true,49111048⟩⟩,
        ⟨⟨false,5214105⟩,⟨false,5240690⟩⟩, ⟨⟨true,563212⟩,⟨true,559794⟩⟩,
        ⟨⟨false,60634⟩,⟨false,61130⟩⟩, ⟨⟨true,6725⟩,⟨true,6582⟩⟩,
        ⟨⟨false,681⟩,⟨false,787⟩⟩, ⟨⟨true,137⟩,⟨true,38⟩⟩], [
        ⟨⟨false,4779696626407⟩,⟨false,4781617011818⟩⟩,
        ⟨⟨true,459277847412⟩,⟨true,458766338166⟩⟩,
        ⟨⟨false,45275076585⟩,⟨false,45358856619⟩⟩, ⟨⟨true,4586838465⟩,⟨true,4574894309⟩⟩,
        ⟨⟨false,471487826⟩,⟨false,473090986⟩⟩, ⟨⟨true,49600733⟩,⟨true,49392098⟩⟩,
        ⟨⟨false,5244560⟩,⟨false,5271293⟩⟩, ⟨⟨true,566560⟩,⟨true,563126⟩⟩,
        ⟨⟨false,60998⟩,⟨false,61502⟩⟩, ⟨⟨true,6764⟩,⟨true,6622⟩⟩,
        ⟨⟨false,687⟩,⟨false,793⟩⟩, ⟨⟨true,137⟩,⟨true,39⟩⟩, ⟨⟨true,29⟩,⟨false,69⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,5610291347876⟩,⟨false,5612448437138⟩⟩, [
        ⟨⟨false,5586719682028⟩,⟨false,5588887299863⟩⟩,
        ⟨⟨true,496455633579⟩,⟨true,495876537689⟩⟩,
        ⟨⟨false,46968927588⟩,⟨false,47058915957⟩⟩, ⟨⟨true,4659686020⟩,⟨true,4647291569⟩⟩,
        ⟨⟨false,473865346⟩,⟨false,475496476⟩⟩, ⟨⟨true,49583112⟩,⟨true,49373090⟩⟩,
        ⟨⟨false,5228058⟩,⟨false,5254836⟩⟩, ⟨⟨true,563998⟩,⟨true,560529⟩⟩,
        ⟨⟨false,60654⟩,⟨false,61198⟩⟩, ⟨⟨true,6757⟩,⟨true,6566⟩⟩,
        ⟨⟨false,665⟩,⟨false,819⟩⟩, ⟨⟨true,169⟩,⟨true,22⟩⟩], [
        ⟨⟨false,5610291347876⟩,⟨false,5612448437138⟩⟩,
        ⟨⟨true,498789026980⟩,⟨true,498209023791⟩⟩,
        ⟨⟨false,47206779843⟩,⟨false,47297057147⟩⟩, ⟨⟨true,4684520925⟩,⟨true,4672075556⟩⟩,
        ⟨⟨false,476489859⟩,⟨false,478128668⟩⟩, ⟨⟨true,49865613⟩,⟨true,49654519⟩⟩,
        ⟨⟨false,5258534⟩,⟨false,5285460⟩⟩, ⟨⟨true,567348⟩,⟨true,563862⟩⟩,
        ⟨⟨false,61018⟩,⟨false,61570⟩⟩, ⟨⟨true,6796⟩,⟨true,6606⟩⟩,
        ⟨⟨false,671⟩,⟨false,825⟩⟩, ⟨⟨true,169⟩,⟨true,23⟩⟩, ⟨⟨true,45⟩,⟨false,101⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,6016844119613⟩,⟨false,6019088823129⟩⟩, [
        ⟨⟨false,5993192840965⟩,⟨false,5995448244623⟩⟩,
        ⟨⟨true,503732415408⟩,⟨true,503123496389⟩⟩,
        ⟨⟨false,47127309451⟩,⟨false,47218593807⟩⟩, ⟨⟨true,4663533955⟩,⟨true,4651091290⟩⟩,
        ⟨⟨false,473961376⟩,⟨false,475594262⟩⟩, ⟨⟨true,49585703⟩,⟨true,49375583⟩⟩,
        ⟨⟨false,5228105⟩,⟨false,5254931⟩⟩, ⟨⟨true,564030⟩,⟨true,560513⟩⟩,
        ⟨⟨false,60638⟩,⟨false,61230⟩⟩, ⟨⟨true,6789⟩,⟨true,6550⟩⟩,
        ⟨⟨false,649⟩,⟨false,851⟩⟩, ⟨⟨true,201⟩,⟨true,6⟩⟩], [
        ⟨⟨false,6016844119613⟩,⟨false,6019088823129⟩⟩,
        ⟨⟨true,506067723691⟩,⟨true,505457892049⟩⟩,
        ⟨⟨false,47365209970⟩,⟨false,47456783655⟩⟩, ⟨⟨true,4688370141⟩,⟨true,4675876535⟩⟩,
        ⟨⟨false,476585922⟩,⟨false,478226491⟩⟩, ⟨⟨true,49868204⟩,⟨true,49657012⟩⟩,
        ⟨⟨false,5258581⟩,⟨false,5285555⟩⟩, ⟨⟨true,567380⟩,⟨true,563846⟩⟩,
        ⟨⟨false,61002⟩,⟨false,61602⟩⟩, ⟨⟨true,6828⟩,⟨true,6590⟩⟩,
        ⟨⟨false,655⟩,⟨false,857⟩⟩, ⟨⟨true,201⟩,⟨true,7⟩⟩, ⟨⟨true,61⟩,⟨false,133⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,6209334952864⟩,⟨false,6211622345482⟩⟩, [
        ⟨⟨false,6185662573707⟩,⟨false,6187960772329⟩⟩,
        ⟨⟨true,501417488896⟩,⟨true,500795351572⟩⟩,
        ⟨⟨false,47169237651⟩,⟨false,47260846033⟩⟩, ⟨⟨true,4662659029⟩,⟨true,4650206251⟩⟩,
        ⟨⟨false,473981087⟩,⟨false,475614327⟩⟩, ⟨⟨true,49585257⟩,⟨true,49375083⟩⟩,
        ⟨⟨false,5228097⟩,⟨false,5254971⟩⟩, ⟨⟨true,564047⟩,⟨true,560482⟩⟩,
        ⟨⟨false,60622⟩,⟨false,61262⟩⟩, ⟨⟨true,6806⟩,⟨true,6519⟩⟩,
        ⟨⟨false,633⟩,⟨false,883⟩⟩, ⟨⟨true,218⟩,⟨false,25⟩⟩], [
        ⟨⟨false,6209334952864⟩,⟨false,6211622345482⟩⟩,
        ⟨⟨true,503752355864⟩,⟨true,503129308455⟩⟩,
        ⟨⟨false,47407148113⟩,⟨false,47499045828⟩⟩, ⟨⟨true,4687494982⟩,⟨true,4674991262⟩⟩,
        ⟨⟨false,476605637⟩,⟨false,478246564⟩⟩, ⟨⟨true,49867758⟩,⟨true,49656512⟩⟩,
        ⟨⟨false,5258573⟩,⟨false,5285595⟩⟩, ⟨⟨true,567397⟩,⟨true,563815⟩⟩,
        ⟨⟨false,60986⟩,⟨false,61634⟩⟩, ⟨⟨true,6845⟩,⟨true,6559⟩⟩,
        ⟨⟨false,639⟩,⟨false,889⟩⟩, ⟨⟨true,218⟩,⟨false,24⟩⟩, ⟨⟨true,77⟩,⟨false,165⟩⟩,
        ⟨⟨true,145⟩,⟨false,95⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,6297493352656⟩,⟨false,6299809455557⟩⟩, [
        ⟨⟨false,6273738929078⟩,⟨false,6276066051205⟩⟩,
        ⟨⟨true,497698734403⟩,⟨true,497070550720⟩⟩,
        ⟨⟨false,47332788492⟩,⟨false,47424869216⟩⟩, ⟨⟨true,4655185299⟩,⟨true,4642702519⟩⟩,
        ⟨⟨false,474334454⟩,⟨false,475969705⟩⟩, ⟨⟨true,49568060⟩,⟨true,49357726⟩⟩,
        ⟨⟨false,5228933⟩,⟨false,5255862⟩⟩, ⟨⟨true,564027⟩,⟨true,560413⟩⟩,
        ⟨⟨false,60606⟩,⟨false,61294⟩⟩, ⟨⟨true,6822⟩,⟨true,6487⟩⟩,
        ⟨⟨false,617⟩,⟨false,915⟩⟩, ⟨⟨true,234⟩,⟨false,57⟩⟩], [
        ⟨⟨false,6297493352656⟩,⟨false,6299809455557⟩⟩,
        ⟨⟨true,500029852593⟩,⟨true,499400763340⟩⟩,
        ⟨⟨false,47570876294⟩,⟨false,47663246259⟩⟩, ⟨⟨true,4680012615⟩,⟨true,4667478878⟩⟩,
        ⟨⟨false,476959434⟩,⟨false,478602376⟩⟩, ⟨⟨true,49850540⟩,⟨true,49639134⟩⟩,
        ⟨⟨false,5259410⟩,⟨false,5286486⟩⟩, ⟨⟨true,567377⟩,⟨true,563745⟩⟩,
        ⟨⟨false,60970⟩,⟨false,61666⟩⟩, ⟨⟨true,6861⟩,⟨true,6527⟩⟩,
        ⟨⟨false,623⟩,⟨false,921⟩⟩, ⟨⟨true,234⟩,⟨false,56⟩⟩, ⟨⟨true,93⟩,⟨false,197⟩⟩,
        ⟨⟨true,161⟩,⟨false,127⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,6336550322691⟩,⟨false,6338883277526⟩⟩, [
        ⟨⟨false,6312691256276⟩,⟨false,6315035378306⟩⟩,
        ⟨⟨true,494867815241⟩,⟨true,494236749345⟩⟩,
        ⟨⟨false,47541434899⟩,⟨false,47633905754⟩⟩, ⟨⟨true,4639589179⟩,⟨true,4627065527⟩⟩,
        ⟨⟨false,475516366⟩,⟨false,477155551⟩⟩, ⟨⟨true,49477329⟩,⟨true,49266579⟩⟩,
        ⟨⟨false,5235964⟩,⟨false,5262975⟩⟩, ⟨⟨true,563495⟩,⟨true,559829⟩⟩,
        ⟨⟨false,60625⟩,⟨false,61362⟩⟩, ⟨⟨true,6838⟩,⟨true,6455⟩⟩,
        ⟨⟨false,601⟩,⟨false,947⟩⟩, ⟨⟨true,250⟩,⟨false,89⟩⟩], [
        ⟨⟨false,6336550322691⟩,⟨false,6338883277526⟩⟩,
        ⟨⟨true,497191111656⟩,⟨true,496559144440⟩⟩,
        ⟨⟨false,47780115467⟩,⟨false,47872875679⟩⟩, ⟨⟨true,4664370967⟩,⟨true,4651796334⟩⟩,
        ⟨⟨false,478144886⟩,⟨false,479791764⟩⟩, ⟨⟨true,49759531⟩,⟨true,49547708⟩⟩,
        ⟨⟨false,5266464⟩,⟨false,5293620⟩⟩, ⟨⟨true,566842⟩,⟨true,563160⟩⟩,
        ⟨⟨false,60989⟩,⟨false,61734⟩⟩, ⟨⟨true,6877⟩,⟨true,6495⟩⟩,
        ⟨⟨false,607⟩,⟨false,953⟩⟩, ⟨⟨true,250⟩,⟨false,88⟩⟩, ⟨⟨true,109⟩,⟨false,229⟩⟩,
        ⟨⟨true,177⟩,⟨false,159⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,6353288744151⟩,⟨false,6355630724120⟩⟩, [
        ⟨⟨false,6329339734167⟩,⟨false,6331692954066⟩⟩,
        ⟨⟨true,493146695302⟩,⟨true,492514040269⟩⟩,
        ⟨⟨false,47720622603⟩,⟨false,47813351649⟩⟩, ⟨⟨true,4620800649⟩,⟨true,4608238778⟩⟩,
        ⟨⟨false,477500526⟩,⟨false,479144842⟩⟩, ⟨⟨true,49266320⟩,⟨true,49054894⟩⟩,
        ⟨⟨false,5258536⟩,⟨false,5285674⟩⟩, ⟨⟨true,561082⟩,⟨true,557360⟩⟩,
        ⟨⟨false,60864⟩,⟨false,61653⟩⟩, ⟨⟨true,6834⟩,⟨true,6403⟩⟩,
        ⟨⟨false,585⟩,⟨false,979⟩⟩, ⟨⟨true,266⟩,⟨false,121⟩⟩], [
        ⟨⟨false,6353288744151⟩,⟨false,6355630724120⟩⟩,
        ⟨⟨true,495460559902⟩,⟨true,494827006613⟩⟩,
        ⟨⟨false,47960299177⟩,⟨false,48053317969⟩⟩, ⟨⟨true,4645476506⟩,⟨true,4632863562⟩⟩,
        ⟨⟨false,480140388⟩,⟨false,481792414⟩⟩, ⟨⟨true,49547301⟩,⟨true,49334798⟩⟩,
        ⟨⟨false,5289171⟩,⟨false,5316455⟩⟩, ⟨⟨true,564417⟩,⟨true,560675⟩⟩,
        ⟨⟨false,61234⟩,⟨false,62029⟩⟩, ⟨⟨true,6873⟩,⟨true,6443⟩⟩,
        ⟨⟨false,591⟩,⟨false,985⟩⟩, ⟨⟨true,266⟩,⟨false,120⟩⟩, ⟨⟨true,125⟩,⟨false,261⟩⟩,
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
        (hz : (⟨⟨false,126866726282⟩,⟨false,137438953472⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 2 bands d0 d1 θ :=
    enclose (p := 2) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,126866726282⟩,⟨false,137438953472⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA112) (ab := accB112)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z58B0
