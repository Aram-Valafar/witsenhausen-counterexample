import Discharge.CalEarly.P2Z63D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z63B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P2Z63D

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

private def midA : Iv := ⟨⟨false,14798929415953⟩,⟨false,14801007999377⟩⟩
private def halfA : Iv := ⟨⟨false,3799151895400⟩,⟨false,3799199700424⟩⟩
private def midB : Iv := ⟨⟨false,22610879143582⟩,⟨false,22613073545099⟩⟩
private def halfB : Iv := ⟨⟨false,4012797832225⟩,⟨false,4012865845302⟩⟩
private def midDiff : Iv := ⟨⟨true,7812065545722⟩,⟨true,7811949727626⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3890879760095⟩,⟨true,3890818549561⟩⟩,
    ⟨⟨false,129426602250⟩,⟨false,129427028995⟩⟩, ⟨⟨false,823759463⟩,⟨false,823857458⟩⟩,
    ⟨⟨true,15664182⟩,⟨true,15663160⟩⟩, ⟨⟨true,776873⟩,⟨true,776804⟩⟩,
    ⟨⟨false,14900⟩,⟨false,14906⟩⟩, ⟨⟨false,818⟩,⟨false,822⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3890819196977⟩,⟨false,3890879145145⟩⟩,
    ⟨⟨false,132014420527⟩,⟨false,132015413092⟩⟩, ⟨⟨false,1176448942⟩,⟨false,1176546736⟩⟩,
    ⟨⟨true,13617284⟩,⟨true,13617151⟩⟩, ⟨⟨true,1044672⟩,⟨true,1044573⟩⟩,
    ⟨⟨false,10920⟩,⟨false,10924⟩⟩, ⟨⟨false,1355⟩,⟨false,1359⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1170724990371⟩,⟨false,1171057968415⟩⟩, [
        ⟨⟨false,1164438546350⟩,⟨false,1164775392007⟩⟩,
        ⟨⟨true,120491914951⟩,⟨true,120383727974⟩⟩,
        ⟨⟨false,12524667513⟩,⟨false,12544112816⟩⟩, ⟨⟨true,1314040862⟩,⟨true,1311089764⟩⟩,
        ⟨⟨false,138061003⟩,⟨false,138474345⟩⟩, ⟨⟨true,14676193⟩,⟨true,14620873⟩⟩,
        ⟨⟨false,1556748⟩,⟨false,1563960⟩⟩, ⟨⟨true,167539⟩,⟨true,166591⟩⟩,
        ⟨⟨false,17900⟩,⟨false,18048⟩⟩, ⟨⟨true,1970⟩,⟨true,1914⟩⟩,
        ⟨⟨false,185⟩,⟨false,235⟩⟩, ⟨⟨true,49⟩,⟨false,2⟩⟩], [
        ⟨⟨false,1170724990371⟩,⟨false,1171057968415⟩⟩,
        ⟨⟨true,121150060713⟩,⟨true,121041816064⟩⟩,
        ⟨⟨false,12593967868⟩,⟨false,12613470877⟩⟩, ⟨⟨true,1321391992⟩,⟨true,1318429000⟩⟩,
        ⟨⟨false,138842473⟩,⟨false,139257732⟩⟩, ⟨⟨true,14760106⟩,⟨true,14704508⟩⟩,
        ⟨⟨false,1565742⟩,⟨false,1572994⟩⟩, ⟨⟨true,168513⟩,⟨true,167563⟩⟩,
        ⟨⟨false,18004⟩,⟨false,18156⟩⟩, ⟨⟨true,1980⟩,⟨true,1926⟩⟩,
        ⟨⟨false,186⟩,⟨false,237⟩⟩, ⟨⟨true,49⟩,⟨false,1⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1975673255445⟩,⟨false,1976183959814⟩⟩, [
        ⟨⟨false,1967118434047⟩,⟨false,1967635215298⟩⟩,
        ⟨⟨true,180443784957⟩,⟨true,180271194906⟩⟩,
        ⟨⟨false,17047978661⟩,⟨false,17076501768⟩⟩, ⟨⟨true,1660729869⟩,⟨true,1656735822⟩⟩,
        ⟨⟨false,164762861⟩,⟨false,165285883⟩⟩, ⟨⟨true,16770910⟩,⟨true,16704567⟩⟩,
        ⟨⟨false,1720850⟩,⟨false,1729166⟩⟩, ⟨⟨true,180693⟩,⟨true,179611⟩⟩,
        ⟨⟨false,18922⟩,⟨false,19124⟩⟩, ⟨⟨true,2079⟩,⟨true,1974⟩⟩,
        ⟨⟨false,171⟩,⟨false,269⟩⟩, ⟨⟨true,81⟩,⟨false,18⟩⟩], [
        ⟨⟨false,1975673255445⟩,⟨false,1976183959814⟩⟩,
        ⟨⟨true,181275280351⟩,⟨true,181102623507⟩⟩,
        ⟨⟨false,17130670249⟩,⟨false,17159266468⟩⟩, ⟨⟨true,1669128452⟩,⟨true,1665120085⟩⟩,
        ⟨⟨false,165626642⟩,⟨false,166151875⟩⟩, ⟨⟨true,16861393⟩,⟨true,16794738⟩⟩,
        ⟨⟨false,1730367⟩,⟨false,1738726⟩⟩, ⟨⟨true,181711⟩,⟨true,180625⟩⟩,
        ⟨⟨false,19030⟩,⟨false,19236⟩⟩, ⟨⟨true,2089⟩,⟨true,1986⟩⟩,
        ⟨⟨false,172⟩,⟨false,271⟩⟩, ⟨⟨true,81⟩,⟨false,17⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2512890352312⟩,⟨false,2513485804372⟩⟩, [
        ⟨⟨false,2503756313199⟩,⟨false,2504358787451⟩⟩,
        ⟨⟨true,204972348187⟩,⟨true,204761449204⟩⟩,
        ⟨⟨false,18202951541⟩,⟨false,18235108916⟩⟩, ⟨⟨true,1717073087⟩,⟨true,1712804592⟩⟩,
        ⟨⟨false,167553124⟩,⟨false,168095176⟩⟩, ⟨⟨true,16913974⟩,⟨true,16846341⟩⟩,
        ⟨⟨false,1728163⟩,⟨false,1736596⟩⟩, ⟨⟨true,181107⟩,⟨true,179973⟩⟩,
        ⟨⟨false,18922⟩,⟨false,19172⟩⟩, ⟨⟨true,2111⟩,⟨true,1958⟩⟩,
        ⟨⟨false,155⟩,⟨false,301⟩⟩, ⟨⟨true,113⟩,⟨false,34⟩⟩], [
        ⟨⟨false,2512890352312⟩,⟨false,2513485804372⟩⟩,
        ⟨⟨true,205831967102⟩,⟨true,205620995814⟩⟩,
        ⟨⟨false,18287042433⟩,⟨false,18319275927⟩⟩, ⟨⟨true,1725543080⟩,⟨true,1721259964⟩⟩,
        ⟨⟨false,168420586⟩,⟨false,168964868⟩⟩, ⟨⟨true,17004651⟩,⟨true,16936704⟩⟩,
        ⟨⟨false,1737690⟩,⟨false,1746168⟩⟩, ⟨⟨true,182125⟩,⟨true,180988⟩⟩,
        ⟨⟨false,19030⟩,⟨false,19284⟩⟩, ⟨⟨true,2121⟩,⟨true,1970⟩⟩,
        ⟨⟨false,156⟩,⟨false,303⟩⟩, ⟨⟨true,113⟩,⟨false,33⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2860907322081⟩,⟨false,2861535941213⟩⟩, [
        ⟨⟨false,2851713516194⟩,⟨false,2852349331449⟩⟩,
        ⟨⟨true,210725879549⟩,⟨true,210491926991⟩⟩,
        ⟨⟨false,18321816029⟩,⟨false,18354930230⟩⟩, ⟨⟨true,1719838241⟩,⟨true,1715535716⟩⟩,
        ⟨⟨false,167619509⟩,⟨false,168162767⟩⟩, ⟨⟨true,16915707⟩,⟨true,16847996⟩⟩,
        ⟨⟨false,1728186⟩,⟨false,1736667⟩⟩, ⟨⟨true,181139⟩,⟨true,179957⟩⟩,
        ⟨⟨false,18906⟩,⟨false,19204⟩⟩, ⟨⟨true,2143⟩,⟨true,1942⟩⟩,
        ⟨⟨false,139⟩,⟨false,333⟩⟩, ⟨⟨true,145⟩,⟨false,50⟩⟩], [
        ⟨⟨false,2860907322081⟩,⟨false,2861535941213⟩⟩,
        ⟨⟨true,211586874193⟩,⟨true,211352846419⟩⟩,
        ⟨⟨false,18405940293⟩,⟨false,18439130863⟩⟩, ⟨⟨true,1728309085⟩,⟨true,1723991929⟩⟩,
        ⟨⟨false,168486994⟩,⟨false,169032482⟩⟩, ⟨⟨true,17006385⟩,⟨true,16938360⟩⟩,
        ⟨⟨false,1737713⟩,⟨false,1746239⟩⟩, ⟨⟨true,182157⟩,⟨true,180972⟩⟩,
        ⟨⟨false,19014⟩,⟨false,19316⟩⟩, ⟨⟨true,2153⟩,⟨true,1954⟩⟩,
        ⟨⟨false,140⟩,⟨false,335⟩⟩, ⟨⟨true,145⟩,⟨false,49⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,3079736613567⟩,⟨false,3080386921979⟩⟩, [
        ⟨⟨false,3070516841306⟩,⟨false,3071174467471⟩⟩,
        ⟨⟨true,207919938872⟩,⟨true,207671775415⟩⟩,
        ⟨⟨false,18373421284⟩,⟨false,18406934929⟩⟩, ⟨⟨true,1718754125⟩,⟨true,1714438784⟩⟩,
        ⟨⟨false,167643971⟩,⟨false,168187678⟩⟩, ⟨⟨true,16915147⟩,⟨true,16847381⟩⟩,
        ⟨⟨false,1728181⟩,⟨false,1736710⟩⟩, ⟨⟨true,181155⟩,⟨true,179925⟩⟩,
        ⟨⟨false,18890⟩,⟨false,19236⟩⟩, ⟨⟨true,2159⟩,⟨true,1910⟩⟩,
        ⟨⟨false,123⟩,⟨false,365⟩⟩, ⟨⟨true,161⟩,⟨false,82⟩⟩], [
        ⟨⟨false,3079736613567⟩,⟨false,3080386921979⟩⟩,
        ⟨⟨true,208780386530⟩,⟨true,208532151167⟩⟩,
        ⟨⟨false,18457557857⟩,⟨false,18491147936⟩⟩, ⟨⟨true,1727224680⟩,⟨true,1722894703⟩⟩,
        ⟨⟨false,168511463⟩,⟨false,169057397⟩⟩, ⟨⟨true,17005824⟩,⟨true,16937745⟩⟩,
        ⟨⟨false,1737708⟩,⟨false,1746282⟩⟩, ⟨⟨true,182173⟩,⟨true,180940⟩⟩,
        ⟨⟨false,18998⟩,⟨false,19348⟩⟩, ⟨⟨true,2169⟩,⟨true,1922⟩⟩,
        ⟨⟨false,124⟩,⟨false,367⟩⟩, ⟨⟨true,161⟩,⟨false,81⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩,
        ⟨⟨true,144⟩,⟨false,96⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,3213292302381⟩,⟨false,3213966738059⟩⟩, [
        ⟨⟨false,3203947549849⟩,⟨false,3204629616486⟩⟩,
        ⟨⟨true,202266791163⟩,⟨true,202009617343⟩⟩,
        ⟨⟨false,18622590710⟩,⟨false,18656790676⟩⟩, ⟨⟨true,1707366762⟩,⟨true,1703004053⟩⟩,
        ⟨⟨false,168181327⟩,⟨false,168728222⟩⟩, ⟨⟨true,16889097⟩,⟨true,16821094⟩⟩,
        ⟨⟨false,1729454⟩,⟨false,1738041⟩⟩, ⟨⟨true,181113⟩,⟨true,179835⟩⟩,
        ⟨⟨false,18874⟩,⟨false,19268⟩⟩, ⟨⟨true,2175⟩,⟨true,1878⟩⟩,
        ⟨⟨false,107⟩,⟨false,397⟩⟩, ⟨⟨true,177⟩,⟨false,114⟩⟩], [
        ⟨⟨false,3213292302381⟩,⟨false,3213966738059⟩⟩,
        ⟨⟨true,203121525923⟩,⟨true,202864288422⟩⟩,
        ⟨⟨false,18706996993⟩,⟨false,18741273246⟩⟩, ⟨⟨true,1715824242⟩,⟨true,1711446860⟩⟩,
        ⟨⟨false,169049466⟩,⟨false,169598594⟩⟩, ⟨⟨true,16979738⟩,⟨true,16911422⟩⟩,
        ⟨⟨false,1738984⟩,⟨false,1747614⟩⟩, ⟨⟨true,182131⟩,⟨true,180850⟩⟩,
        ⟨⟨false,18982⟩,⟨false,19380⟩⟩, ⟨⟨true,2185⟩,⟨true,1890⟩⟩,
        ⟨⟨false,108⟩,⟨false,399⟩⟩, ⟨⟨true,177⟩,⟨false,113⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩,
        ⟨⟨true,160⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,3292412573874⟩,⟨false,3293107861872⟩⟩, [
        ⟨⟨false,3282859262294⟩,⟨false,3283562483036⟩⟩,
        ⟨⟨true,196577989889⟩,⟨true,196314985116⟩⟩,
        ⟨⟨false,19038447801⟩,⟨false,19073406119⟩⟩, ⟨⟨true,1676547180⟩,⟨true,1672106734⟩⟩,
        ⟨⟨false,170495523⟩,⟨false,171050306⟩⟩, ⟨⟨true,16713159⟩,⟨true,16644346⟩⟩,
        ⟨⟨false,1742972⟩,⟨false,1751669⟩⟩, ⟨⟨true,180084⟩,⟨true,178753⟩⟩,
        ⟨⟨false,18933⟩,⟨false,19375⟩⟩, ⟨⟨true,2190⟩,⟨true,1845⟩⟩, ⟨⟨false,91⟩,⟨false,429⟩⟩,
        ⟨⟨true,193⟩,⟨false,146⟩⟩], [
        ⟨⟨false,3292412573874⟩,⟨false,3293107861872⟩⟩,
        ⟨⟨true,197417268950⟩,⟨true,197154209339⟩⟩,
        ⟨⟨false,19124014848⟩,⟨false,19159049461⟩⟩, ⟨⟨true,1684916393⟩,⟨true,1680461205⟩⟩,
        ⟨⟨false,171370454⟩,⟨false,171927484⟩⟩, ⟨⟨true,16803273⟩,⟨true,16734145⟩⟩,
        ⟨⟨false,1752544⟩,⟨false,1761286⟩⟩, ⟨⟨true,181099⟩,⟨true,179764⟩⟩,
        ⟨⟨false,19041⟩,⟨false,19488⟩⟩, ⟨⟨true,2200⟩,⟨true,1857⟩⟩, ⟨⟨false,92⟩,⟨false,431⟩⟩,
        ⟨⟨true,193⟩,⟨false,145⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩, ⟨⟨true,176⟩,⟨false,160⟩⟩,
        ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,3337909445578⟩,⟨false,3338620558034⟩⟩, [
        ⟨⟨false,3328118188913⟩,⟨false,3328837449535⟩⟩,
        ⟨⟨true,191962175030⟩,⟨true,191695356603⟩⟩,
        ⟨⟨false,19512503673⟩,⟨false,19548138629⟩⟩, ⟨⟨true,1627515728⟩,⟨true,1622978581⟩⟩,
        ⟨⟨false,175602224⟩,⟨false,176169693⟩⟩, ⟨⟨true,16177708⟩,⟨true,16107199⟩⟩,
        ⟨⟨false,1799475⟩,⟨false,1808415⟩⟩, ⟨⟨true,174102⟩,⟨true,172699⟩⟩,
        ⟨⟨false,19550⟩,⟨false,20042⟩⟩, ⟨⟨true,2143⟩,⟨true,1750⟩⟩, ⟨⟨false,76⟩,⟨false,462⟩⟩,
        ⟨⟨true,209⟩,⟨false,178⟩⟩], [
        ⟨⟨false,3337909445578⟩,⟨false,3338620558034⟩⟩,
        ⟨⟨true,192776843838⟩,⟨true,192509976968⟩⟩,
        ⟨⟨false,19600634010⟩,⟨false,19636345906⟩⟩, ⟨⟨true,1635616128⟩,⟨true,1631064057⟩⟩,
        ⟨⟨false,176505528⟩,⟨false,177075284⟩⟩, ⟨⟨true,16264810⟩,⟨true,16193976⟩⟩,
        ⟨⟨false,1809367⟩,⟨false,1818354⟩⟩, ⟨⟨true,175082⟩,⟨true,173677⟩⟩,
        ⟨⟨false,19662⟩,⟨false,20159⟩⟩, ⟨⟨true,2153⟩,⟨true,1762⟩⟩, ⟨⟨false,77⟩,⟨false,464⟩⟩,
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
    ⟨true, ⟨⟨false,3147511538836⟩,⟨false,3148854452356⟩⟩, [
        ⟨⟨false,3129757972969⟩,⟨false,3131107057247⟩⟩,
        ⟨⟨true,332050295503⟩,⟨true,331695047385⟩⟩,
        ⟨⟨false,35367278508⟩,⟨false,35429359990⟩⟩, ⟨⟨true,3802621843⟩,⟨true,3793198800⟩⟩,
        ⟨⟨false,409114617⟩,⟨false,410447460⟩⟩, ⟨⟨true,44542165⟩,⟨true,44361283⟩⟩,
        ⟨⟨false,4834587⟩,⟨false,4858514⟩⟩, ⟨⟨true,532521⟩,⟨true,529392⟩⟩,
        ⟨⟨false,58214⟩,⟨false,58648⟩⟩, ⟨⟨true,6501⟩,⟨true,6414⟩⟩,
        ⟨⟨false,688⟩,⟨false,744⟩⟩, ⟨⟨true,105⟩,⟨true,54⟩⟩], [
        ⟨⟨false,3147511538836⟩,⟨false,3148854452356⟩⟩,
        ⟨⟨true,333955180332⟩,⟨true,333599206318⟩⟩,
        ⟨⟨false,35572657588⟩,⟨false,35634975744⟩⟩, ⟨⟨true,3824936084⟩,⟨true,3815469250⟩⟩,
        ⟨⟨false,411541780⟩,⟨false,412881480⟩⟩, ⟨⟨true,44808947⟩,⟨true,44627073⟩⟩,
        ⟨⟨false,4863826⟩,⟨false,4887885⟩⟩, ⟨⟨true,535771⟩,⟨true,532617⟩⟩,
        ⟨⟨false,58573⟩,⟨false,59007⟩⟩, ⟨⟨true,6540⟩,⟨true,6454⟩⟩,
        ⟨⟨false,692⟩,⟨false,748⟩⟩, ⟨⟨true,105⟩,⟨true,55⟩⟩, ⟨⟨true,13⟩,⟨false,37⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,4792549637594⟩,⟨false,4794477665432⟩⟩, [
        ⟨⟨false,4769878123800⟩,⟨false,4771815552212⟩⟩,
        ⟨⟨true,458289979022⟩,⟨true,457777394290⟩⟩,
        ⟨⟨false,45173709837⟩,⟨false,45257530567⟩⟩, ⟨⟨true,4576298813⟩,⟨true,4564358032⟩⟩,
        ⟨⟨false,470380297⟩,⟨false,471982255⟩⟩, ⟨⟨true,49483033⟩,⟨true,49274607⟩⟩,
        ⟨⟨false,5232004⟩,⟨false,5258702⟩⟩, ⟨⟨true,565204⟩,⟨true,561776⟩⟩,
        ⟨⟨false,60856⟩,⟨false,61355⟩⟩, ⟨⟨true,6748⟩,⟨true,6609⟩⟩,
        ⟨⟨false,684⟩,⟨false,789⟩⟩, ⟨⟨true,137⟩,⟨true,38⟩⟩], [
        ⟨⟨false,4792549637594⟩,⟨false,4794477665432⟩⟩,
        ⟨⟨true,460581766101⟩,⟨true,460068301694⟩⟩,
        ⟨⟨false,45409815484⟩,⟨false,45493919731⟩⟩, ⟨⟨true,4601084027⟩,⟨true,4589092741⟩⟩,
        ⟨⟨false,473006799⟩,⟨false,474616409⟩⟩, ⟨⟨true,49766152⟩,⟨true,49556648⟩⟩,
        ⟨⟨false,5262575⟩,⟨false,5289420⟩⟩, ⟨⟨true,568564⟩,⟨true,565112⟩⟩,
        ⟨⟨false,61223⟩,⟨false,61723⟩⟩, ⟨⟨true,6788⟩,⟨true,6650⟩⟩,
        ⟨⟨false,688⟩,⟨false,793⟩⟩, ⟨⟨true,137⟩,⟨true,39⟩⟩, ⟨⟨true,29⟩,⟨false,69⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,5624239764160⟩,⟨false,5626405196783⟩⟩, [
        ⟨⟨false,5600599301442⟩,⟨false,5602775294510⟩⟩,
        ⟨⟨true,497809651216⟩,⟨true,497228438976⟩⟩,
        ⟨⟨false,47105938898⟩,⟨false,47196265947⟩⟩, ⟨⟨true,4674014317⟩,⟨true,4661571726⟩⟩,
        ⟨⟨false,475384318⟩,⟨false,477021964⟩⟩, ⟨⟨true,49748035⟩,⟨true,49537148⟩⟩,
        ⟨⟨false,5245986⟩,⟨false,5272878⟩⟩, ⟨⟨true,565992⟩,⟨true,562512⟩⟩,
        ⟨⟨false,60876⟩,⟨false,61423⟩⟩, ⟨⟨true,6780⟩,⟨true,6593⟩⟩,
        ⟨⟨false,668⟩,⟨false,821⟩⟩, ⟨⟨true,169⟩,⟨true,22⟩⟩], [
        ⟨⟨false,5624239764160⟩,⟨false,5626405196783⟩⟩,
        ⟨⟨true,500150219275⟩,⟨true,499568095833⟩⟩,
        ⟨⟨false,47344553937⟩,⟨false,47435171089⟩⟩, ⟨⟨true,4698931829⟩,⟨true,4686438101⟩⟩,
        ⟨⟨false,478017840⟩,⟨false,479663185⟩⟩, ⟨⟨true,50031538⟩,⟨true,49819567⟩⟩,
        ⟨⟨false,5276576⟩,⟨false,5303616⟩⟩, ⟨⟨true,569355⟩,⟨true,565849⟩⟩,
        ⟨⟨false,61243⟩,⟨false,61791⟩⟩, ⟨⟨true,6820⟩,⟨true,6634⟩⟩,
        ⟨⟨false,672⟩,⟨false,825⟩⟩, ⟨⟨true,169⟩,⟨true,23⟩⟩, ⟨⟨true,45⟩,⟨false,101⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,6030986427287⟩,⟨false,6033239697382⟩⟩, [
        ⟨⟨false,6007266282086⟩,⟨false,6009530284526⟩⟩,
        ⟨⟨true,505091620441⟩,⟨true,504480540342⟩⟩,
        ⟨⟨false,47264458781⟩,⟨false,47356083780⟩⟩, ⟨⟨true,4677866156⟩,⟨true,4665375272⟩⟩,
        ⟨⟨false,475480456⟩,⟨false,477119862⟩⟩, ⟨⟨true,49750629⟩,⟨true,49539643⟩⟩,
        ⟨⟨false,5246033⟩,⟨false,5272973⟩⟩, ⟨⟨true,566024⟩,⟨true,562496⟩⟩,
        ⟨⟨false,60860⟩,⟨false,61455⟩⟩, ⟨⟨true,6812⟩,⟨true,6577⟩⟩,
        ⟨⟨false,652⟩,⟨false,853⟩⟩, ⟨⟨true,201⟩,⟨true,6⟩⟩], [
        ⟨⟨false,6030986427287⟩,⟨false,6033239697382⟩⟩,
        ⟨⟨true,507434105325⟩,⟨true,506822108685⟩⟩,
        ⟨⟨false,47503122142⟩,⟨false,47595037634⟩⟩, ⟨⟨true,4702784947⟩,⟨true,4690242915⟩⟩,
        ⟨⟨false,478114009⟩,⟨false,479761120⟩⟩, ⟨⟨true,50034132⟩,⟨true,49822063⟩⟩,
        ⟨⟨false,5276623⟩,⟨false,5303711⟩⟩, ⟨⟨true,569387⟩,⟨true,565833⟩⟩,
        ⟨⟨false,61227⟩,⟨false,61823⟩⟩, ⟨⟨true,6852⟩,⟨true,6618⟩⟩,
        ⟨⟨false,656⟩,⟨false,857⟩⟩, ⟨⟨true,201⟩,⟨true,7⟩⟩, ⟨⟨true,61⟩,⟨false,133⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,6223404976507⟩,⟨false,6225701006996⟩⟩, [
        ⟨⟨false,6199663742633⟩,⟨false,6201970611400⟩⟩,
        ⟨⟨true,502777951174⟩,⟨true,502153645769⟩⟩,
        ⟨⟨false,47306363200⟩,⟨false,47398312296⟩⟩, ⟨⟨true,4676991726⟩,⟨true,4664490729⟩⟩,
        ⟨⟨false,475500157⟩,⟨false,477139918⟩⟩, ⟨⟨true,49750183⟩,⟨true,49539144⟩⟩,
        ⟨⟨false,5246025⟩,⟨false,5273013⟩⟩, ⟨⟨true,566041⟩,⟨true,562465⟩⟩,
        ⟨⟨false,60844⟩,⟨false,61487⟩⟩, ⟨⟨true,6829⟩,⟨true,6546⟩⟩,
        ⟨⟨false,636⟩,⟨false,885⟩⟩, ⟨⟨true,218⟩,⟨false,25⟩⟩], [
        ⟨⟨false,6223404976507⟩,⟨false,6225701006996⟩⟩,
        ⟨⟨true,505119994993⟩,⟨true,504494775580⟩⟩,
        ⟨⟨false,47545036499⟩,⟨false,47637276094⟩⟩, ⟨⟨true,4701910281⟩,⟨true,4689358136⟩⟩,
        ⟨⟨false,478133715⟩,⟨false,479781182⟩⟩, ⟨⟨true,50033686⟩,⟨true,49821564⟩⟩,
        ⟨⟨false,5276615⟩,⟨false,5303751⟩⟩, ⟨⟨true,569404⟩,⟨true,565802⟩⟩,
        ⟨⟨false,61211⟩,⟨false,61855⟩⟩, ⟨⟨true,6869⟩,⟨true,6587⟩⟩,
        ⟨⟨false,640⟩,⟨false,889⟩⟩, ⟨⟨true,218⟩,⟨false,24⟩⟩, ⟨⟨true,77⟩,⟨false,165⟩⟩,
        ⟨⟨true,145⟩,⟨false,95⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,6311454194339⟩,⟨false,6313778945913⟩⟩, [
        ⟨⟨false,6287631015613⟩,⟨false,6289966818629⟩⟩,
        ⟨⟨true,499063766026⟩,⟨true,498433417172⟩⟩,
        ⟨⟨false,47469715138⟩,⟨false,47562136442⟩⟩, ⟨⟨true,4669526950⟩,⟨true,4656995963⟩⟩,
        ⟨⟨false,475853109⟩,⟨false,477494881⟩⟩, ⟨⟨true,49733005⟩,⟨true,49521806⟩⟩,
        ⟨⟨false,5246860⟩,⟨false,5273902⟩⟩, ⟨⟨true,566021⟩,⟨true,562397⟩⟩,
        ⟨⟨false,60828⟩,⟨false,61519⟩⟩, ⟨⟨true,6845⟩,⟨true,6514⟩⟩,
        ⟨⟨false,620⟩,⟨false,917⟩⟩, ⟨⟨true,234⟩,⟨false,57⟩⟩], [
        ⟨⟨false,6311454194339⟩,⟨false,6313778945913⟩⟩,
        ⟨⟨true,501402065549⟩,⟨true,500770807206⟩⟩,
        ⟨⟨false,47708565570⟩,⟨false,47801277277⟩⟩, ⟨⟨true,4694436876⟩,⟨true,4681854730⟩⟩,
        ⟨⟨false,478487098⟩,⟨false,480136576⟩⟩, ⟨⟨true,50016488⟩,⟨true,49804205⟩⟩,
        ⟨⟨false,5277452⟩,⟨false,5304642⟩⟩, ⟨⟨true,569384⟩,⟨true,565733⟩⟩,
        ⟨⟨false,61195⟩,⟨false,61887⟩⟩, ⟨⟨true,6885⟩,⟨true,6555⟩⟩,
        ⟨⟨false,624⟩,⟨false,921⟩⟩, ⟨⟨true,234⟩,⟨false,56⟩⟩, ⟨⟨true,93⟩,⟨false,197⟩⟩,
        ⟨⟨true,161⟩,⟨false,127⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,6350428680303⟩,⟨false,6352770271639⟩⟩, [
        ⟨⟨false,6326501070811⟩,⟨false,6328853861379⟩⟩,
        ⟨⟨true,496238707203⟩,⟨true,495605479950⟩⟩,
        ⟨⟨false,47677938402⟩,⟨false,47770749352⟩⟩, ⟨⟨true,4653961788⟩,⟨true,4641389980⟩⟩,
        ⟨⟨false,477032726⟩,⟨false,478678428⟩⟩, ⟨⟨true,49642448⟩,⟨true,49430830⟩⟩,
        ⟨⟨false,5253880⟩,⟨false,5281003⟩⟩, ⟨⟨true,565490⟩,⟨true,561814⟩⟩,
        ⟨⟨false,60847⟩,⟨false,61587⟩⟩, ⟨⟨true,6861⟩,⟨true,6482⟩⟩,
        ⟨⟨false,604⟩,⟨false,949⟩⟩, ⟨⟨true,250⟩,⟨false,89⟩⟩], [
        ⟨⟨false,6350428680303⟩,⟨false,6352770271639⟩⟩,
        ⟨⟨true,498569200462⟩,⟨true,497935067970⟩⟩,
        ⟨⟨false,47917380453⟩,⟨false,48010481918⟩⟩, ⟨⟨true,4678826274⟩,⟨true,4666203280⟩⟩,
        ⟨⟨false,479670252⟩,⟨false,481323662⟩⟩, ⟨⟨true,49925653⟩,⟨true,49712951⟩⟩,
        ⟨⟨false,5284494⟩,⟨false,5311764⟩⟩, ⟨⟨true,568851⟩,⟨true,565149⟩⟩,
        ⟨⟨false,61214⟩,⟨false,61955⟩⟩, ⟨⟨true,6901⟩,⟨true,6523⟩⟩,
        ⟨⟨false,608⟩,⟨false,953⟩⟩, ⟨⟨true,250⟩,⟨false,88⟩⟩, ⟨⟨true,109⟩,⟨false,229⟩⟩,
        ⟨⟨true,177⟩,⟨false,159⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,6367116957799⟩,⟨false,6369467558525⟩⟩, [
        ⟨⟨false,6343099663877⟩,⟨false,6345461536416⟩⟩,
        ⟨⟨true,494522646269⟩,⟨true,493887832907⟩⟩,
        ⟨⟨false,47856609651⟩,⟨false,47949678222⟩⟩, ⟨⟨true,4635226338⟩,⟨true,4622616391⟩⟩,
        ⟨⟨false,479011393⟩,⟨false,480662217⟩⟩, ⟨⟨true,49432013⟩,⟨true,49219719⟩⟩,
        ⟨⟨false,5276394⟩,⟨false,5303643⟩⟩, ⟨⟨true,563086⟩,⟨true,559351⟩⟩,
        ⟨⟨false,61086⟩,⟨false,61877⟩⟩, ⟨⟨true,6857⟩,⟨true,6430⟩⟩,
        ⟨⟨false,588⟩,⟨false,981⟩⟩, ⟨⟨true,266⟩,⟨false,121⟩⟩], [
        ⟨⟨false,6367116957799⟩,⟨false,6369467558525⟩⟩,
        ⟨⟨true,496843734347⟩,⟨true,496208018802⟩⟩,
        ⟨⟨false,48097044951⟩,⟨false,48190404418⟩⟩, ⟨⟨true,4659985178⟩,⟨true,4647323955⟩⟩,
        ⟨⟨false,481660234⟩,⟨false,483318781⟩⟩, ⟨⟨true,49713998⟩,⟨true,49500620⟩⟩,
        ⟨⟨false,5307142⟩,⟨false,5334537⟩⟩, ⟨⟨true,566431⟩,⟨true,562671⟩⟩,
        ⟨⟨false,61456⟩,⟨false,62248⟩⟩, ⟨⟨true,6897⟩,⟨true,6471⟩⟩,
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
        (hz : (⟨⟨false,232588998183⟩,⟨false,243161225374⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 2 bands d0 d1 θ :=
    enclose (p := 2) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,232588998183⟩,⟨false,243161225374⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA112) (ab := accB112)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z63B0
