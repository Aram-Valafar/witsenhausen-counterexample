import Discharge.CalEarly.P2Z93D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z93B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P2Z93D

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

private def midA : Iv := ⟨⟨false,14925770294218⟩,⟨false,14927850456152⟩⟩
private def halfA : Iv := ⟨⟨false,3802079209129⟩,⟨false,3802127389464⟩⟩
private def midB : Iv := ⟨⟨false,22744804878955⟩,⟨false,22747001529057⟩⟩
private def halfB : Iv := ⟨⟨false,4016955375603⟩,⟨false,4017023683447⟩⟩
private def midDiff : Iv := ⟨⟨true,7819151072908⟩,⟨true,7819034584736⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3894548929181⟩,⟨true,3894484106782⟩⟩,
    ⟨⟨false,129452889947⟩,⟨false,129453325312⟩⟩, ⟨⟨false,829724808⟩,⟨false,829822960⟩⟩,
    ⟨⟨true,15603203⟩,⟨true,15602167⟩⟩, ⟨⟨true,780735⟩,⟨true,780667⟩⟩,
    ⟨⟨false,14799⟩,⟨false,14804⟩⟩, ⟨⟨false,825⟩,⟨false,829⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3894486383629⟩,⟨false,3894546684718⟩⟩,
    ⟨⟨false,132075247269⟩,⟨false,132076249257⟩⟩, ⟨⟨false,1182418224⟩,⟨false,1182516164⟩⟩,
    ⟨⟨true,13610635⟩,⟨true,13610490⟩⟩, ⟨⟨true,1050402⟩,⟨true,1050302⟩⟩,
    ⟨⟨false,10871⟩,⟨false,10876⟩⟩, ⟨⟨false,1369⟩,⟨false,1373⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1188486699715⟩,⟨false,1188826760961⟩⟩, [
        ⟨⟨false,1182094579321⟩,⟨false,1182438951618⟩⟩,
        ⟨⟨true,122418833968⟩,⟨true,122304739318⟩⟩,
        ⟨⟨false,12734358980⟩,⟨false,12754969332⟩⟩, ⟨⟨true,1337188842⟩,⟨true,1334056263⟩⟩,
        ⟨⟨false,140585015⟩,⟨false,141023951⟩⟩, ⟨⟨true,14957948⟩,⟨true,14899204⟩⟩,
        ⟨⟨false,1587539⟩,⟨false,1595199⟩⟩, ⟨⟨true,171013⟩,⟨true,170010⟩⟩,
        ⟨⟨false,18280⟩,⟨false,18437⟩⟩, ⟨⟨true,2018⟩,⟨true,1954⟩⟩,
        ⟨⟨false,190⟩,⟨false,240⟩⟩, ⟨⟨true,49⟩,⟨true,0⟩⟩], [
        ⟨⟨false,1188486699715⟩,⟨false,1188826760961⟩⟩,
        ⟨⟨true,123088534755⟩,⟨true,122974399705⟩⟩,
        ⟨⟨false,12804930939⟩,⟨false,12825600349⟩⟩, ⟨⟨true,1344680671⟩,⟨true,1341535706⟩⟩,
        ⟨⟨false,141381997⟩,⟨false,141822936⟩⟩, ⟨⟨true,15043596⟩,⟨true,14984562⟩⟩,
        ⟨⟨false,1596728⟩,⟨false,1604428⟩⟩, ⟨⟨true,172007⟩,⟨true,171004⟩⟩,
        ⟨⟨false,18390⟩,⟨false,18545⟩⟩, ⟨⟨true,2028⟩,⟨true,1967⟩⟩,
        ⟨⟨false,191⟩,⟨false,241⟩⟩, ⟨⟨true,49⟩,⟨true,0⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,2002224267693⟩,⟨false,2002745304677⟩⟩, [
        ⟨⟨false,1993534001093⟩,⟨false,1994061775885⟩⟩,
        ⟨⟨true,183092064645⟩,⟨true,182909999252⟩⟩,
        ⟨⟨false,17316625157⟩,⟨false,17346840839⟩⟩, ⟨⟨true,1688797322⟩,⟨true,1684561043⟩⟩,
        ⟨⟨false,167688915⟩,⟨false,168243868⟩⟩, ⟨⟨true,17086706⟩,⟨true,17016309⟩⟩,
        ⟨⟨false,1754429⟩,⟨false,1763253⟩⟩, ⟨⟨true,184405⟩,⟨true,183263⟩⟩,
        ⟨⟨false,19321⟩,⟨false,19532⟩⟩, ⟨⟨true,2128⟩,⟨true,2014⟩⟩,
        ⟨⟨false,176⟩,⟨false,274⟩⟩, ⟨⟨true,81⟩,⟨false,16⟩⟩], [
        ⟨⟨false,2002224267693⟩,⟨false,2002745304677⟩⟩,
        ⟨⟨true,183937560515⟩,⟨true,183755452209⟩⟩,
        ⟨⟨false,17400791156⟩,⟨false,17431081602⟩⟩, ⟨⟨true,1697353542⟩,⟨true,1693102358⟩⟩,
        ⟨⟨false,168569615⟩,⟨false,169126874⟩⟩, ⟨⟨true,17179042⟩,⟨true,17108322⟩⟩,
        ⟨⟨false,1764153⟩,⟨false,1773018⟩⟩, ⟨⟨true,185445⟩,⟨true,184302⟩⟩,
        ⟨⟨false,19435⟩,⟨false,19643⟩⟩, ⟨⟨true,2139⟩,⟨true,2027⟩⟩,
        ⟨⟨false,177⟩,⟨false,275⟩⟩, ⟨⟨true,81⟩,⟨false,16⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2543007592764⟩,⟨false,2543614756301⟩⟩, [
        ⟨⟨false,2533732299475⟩,⟨false,2534347232619⟩⟩,
        ⟨⟨true,207826365009⟩,⟨true,207603866133⟩⟩,
        ⟨⟨false,18483020967⟩,⟨false,18517069951⟩⟩, ⟨⟨true,1745793089⟩,⟨true,1741267731⟩⟩,
        ⟨⟨false,170514874⟩,⟨false,171089843⟩⟩, ⟨⟨true,17231845⟩,⟨true,17160087⟩⟩,
        ⟨⟨false,1761857⟩,⟨false,1770798⟩⟩, ⟨⟨true,184825⟩,⟨true,183630⟩⟩,
        ⟨⟨false,19321⟩,⟨false,19580⟩⟩, ⟨⟨true,2160⟩,⟨true,1998⟩⟩,
        ⟨⟨false,160⟩,⟨false,306⟩⟩, ⟨⟨true,113⟩,⟨false,32⟩⟩], [
        ⟨⟨false,2543007592764⟩,⟨false,2543614756301⟩⟩,
        ⟨⟨true,208700306414⟩,⟨true,208477760816⟩⟩,
        ⟨⟨false,18568604351⟩,⟨false,18602731159⟩⟩, ⟨⟨true,1754421740⟩,⟨true,1749881168⟩⟩,
        ⟨⟨false,171399306⟩,⟨false,171976608⟩⟩, ⟨⟨true,17324378⟩,⟨true,17252298⟩⟩,
        ⟨⟨false,1771592⟩,⟨false,1780575⟩⟩, ⟨⟨true,185866⟩,⟨true,184670⟩⟩,
        ⟨⟨false,19435⟩,⟨false,19691⟩⟩, ⟨⟨true,2171⟩,⟨true,2011⟩⟩,
        ⟨⟨false,161⟩,⟨false,307⟩⟩, ⟨⟨true,113⟩,⟨false,32⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2891835371447⟩,⟨false,2892476272018⟩⟩, [
        ⟨⟨false,2882499736561⟩,⟨false,2883148600707⟩⟩,
        ⟨⟨true,213619512556⟩,⟨true,213372718701⟩⟩,
        ⟨⟨false,18602992336⟩,⟨false,18638043128⟩⟩, ⟨⟨true,1748591734⟩,⟨true,1744030822⟩⟩,
        ⟨⟨false,170582190⟩,⟨false,171158415⟩⟩, ⟨⟨true,17233611⟩,⟨true,17161769⟩⟩,
        ⟨⟨false,1761880⟩,⟨false,1770871⟩⟩, ⟨⟨true,184857⟩,⟨true,183614⟩⟩,
        ⟨⟨false,19305⟩,⟨false,19612⟩⟩, ⟨⟨true,2192⟩,⟨true,1982⟩⟩,
        ⟨⟨false,144⟩,⟨false,338⟩⟩, ⟨⟨true,145⟩,⟨false,48⟩⟩], [
        ⟨⟨false,2891835371447⟩,⟨false,2892476272018⟩⟩,
        ⟨⟨true,214494845972⟩,⟨true,214248002650⟩⟩,
        ⟨⟨false,18688609573⟩,⟨false,18723738438⟩⟩, ⟨⟨true,1757221251⟩,⟨true,1752645113⟩⟩,
        ⟨⟨false,171466644⟩,⟨false,172045202⟩⟩, ⟨⟨true,17326144⟩,⟨true,17253981⟩⟩,
        ⟨⟨false,1771615⟩,⟨false,1780648⟩⟩, ⟨⟨true,185898⟩,⟨true,184654⟩⟩,
        ⟨⟨false,19419⟩,⟨false,19723⟩⟩, ⟨⟨true,2203⟩,⟨true,1995⟩⟩,
        ⟨⟨false,145⟩,⟨false,339⟩⟩, ⟨⟨true,145⟩,⟨false,48⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,3110225673024⟩,⟨false,3110888535724⟩⟩, [
        ⟨⟨false,3100864307494⟩,⟨false,3101535263600⟩⟩,
        ⟨⟨true,210834358565⟩,⟨true,210572648046⟩⟩,
        ⟨⟨false,18654110077⟩,⟨false,18689576181⟩⟩, ⟨⟨true,1747520122⟩,⟨true,1742945999⟩⟩,
        ⟨⟨false,170606319⟩,⟨false,171182999⟩⟩, ⟨⟨true,17233061⟩,⟨true,17161162⟩⟩,
        ⟨⟨false,1761874⟩,⟨false,1770914⟩⟩, ⟨⟨true,184873⟩,⟨true,183582⟩⟩,
        ⟨⟨false,19289⟩,⟨false,19644⟩⟩, ⟨⟨true,2208⟩,⟨true,1950⟩⟩,
        ⟨⟨false,128⟩,⟨false,370⟩⟩, ⟨⟨true,161⟩,⟨false,80⟩⟩], [
        ⟨⟨false,3110225673024⟩,⟨false,3110888535724⟩⟩,
        ⟨⟨true,211709151127⟩,⟨true,211447394500⟩⟩,
        ⟨⟨false,18739739466⟩,⟨false,18775283702⟩⟩, ⟨⟨true,1756149351⟩,⟨true,1751560002⟩⟩,
        ⟨⟨false,171490780⟩,⟨false,172069795⟩⟩, ⟨⟨true,17325594⟩,⟨true,17253374⟩⟩,
        ⟨⟨false,1771609⟩,⟨false,1780691⟩⟩, ⟨⟨true,185914⟩,⟨true,184622⟩⟩,
        ⟨⟨false,19403⟩,⟨false,19755⟩⟩, ⟨⟨true,2219⟩,⟨true,1963⟩⟩,
        ⟨⟨false,129⟩,⟨false,371⟩⟩, ⟨⟨true,161⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩,
        ⟨⟨true,144⟩,⟨false,96⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,3242930764399⟩,⟨false,3243617833558⟩⟩, [
        ⟨⟨false,3233445544733⟩,⟨false,3234141036804⟩⟩,
        ⟨⟨true,205225462521⟩,⟨true,204954356762⟩⟩,
        ⟨⟨false,18900996422⟩,⟨false,18937180917⟩⟩, ⟨⟨true,1736250948⟩,⟨true,1731627467⟩⟩,
        ⟨⟨false,171137492⟩,⟨false,171717481⟩⟩, ⟨⟨true,17207337⟩,⟨true,17135194⟩⟩,
        ⟨⟨false,1763130⟩,⟨false,1772228⟩⟩, ⟨⟨true,184833⟩,⟨true,183492⟩⟩,
        ⟨⟨false,19273⟩,⟨false,19676⟩⟩, ⟨⟨true,2224⟩,⟨true,1918⟩⟩,
        ⟨⟨false,112⟩,⟨false,402⟩⟩, ⟨⟨true,177⟩,⟨false,112⟩⟩], [
        ⟨⟨false,3242930764399⟩,⟨false,3243617833558⟩⟩,
        ⟨⟨true,206094600662⟩,⟨true,205823457344⟩⟩,
        ⟨⟨false,18986892457⟩,⟨false,19023154938⟩⟩, ⟨⟨true,1744867267⟩,⟨true,1740228523⟩⟩,
        ⟨⟨false,172022593⟩,⟨false,172604922⟩⟩, ⟨⟨true,17299838⟩,⟨true,17227372⟩⟩,
        ⟨⟨false,1772865⟩,⟨false,1782005⟩⟩, ⟨⟨true,185874⟩,⟨true,184532⟩⟩,
        ⟨⟨false,19387⟩,⟨false,19787⟩⟩, ⟨⟨true,2235⟩,⟨true,1931⟩⟩,
        ⟨⟨false,113⟩,⟨false,403⟩⟩, ⟨⟨true,177⟩,⟨false,112⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩,
        ⟨⟨true,160⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,3321199869108⟩,⟨false,3321907728230⟩⟩, [
        ⟨⟨false,3311508617509⟩,⟨false,3312225216498⟩⟩,
        ⟨⟨true,199602040980⟩,⟨true,199324907666⟩⟩,
        ⟨⟨false,19311777436⟩,⟨false,19348749275⟩⟩, ⟨⟨true,1705828691⟩,⟨true,1701124302⟩⟩,
        ⟨⟨false,173420335⟩,⟨false,174008512⟩⟩, ⟨⟨true,17033894⟩,⟨true,16960916⟩⟩,
        ⟨⟨false,1776449⟩,⟨false,1785661⟩⟩, ⟨⟨true,183817⟩,⟨true,182426⟩⟩,
        ⟨⟨false,19332⟩,⟨false,19783⟩⟩, ⟨⟨true,2239⟩,⟨true,1885⟩⟩, ⟨⟨false,96⟩,⟨false,434⟩⟩,
        ⟨⟨true,193⟩,⟨false,144⟩⟩], [
        ⟨⟨false,3321199869108⟩,⟨false,3321907728230⟩⟩,
        ⟨⟨true,200455921335⟩,⟨true,200178759839⟩⟩,
        ⟨⟨false,19398818607⟩,⟨false,19435868441⟩⟩, ⟨⟨true,1714357985⟩,⟨true,1709638263⟩⟩,
        ⟨⟨false,174312124⟩,⟨false,174902657⟩⟩, ⟨⟨true,17125877⟩,⟨true,17052571⟩⟩,
        ⟨⟨false,1786222⟩,⟨false,1795478⟩⟩, ⟨⟨true,184857⟩,⟨true,183463⟩⟩,
        ⟨⟨false,19446⟩,⟨false,19894⟩⟩, ⟨⟨true,2250⟩,⟨true,1898⟩⟩, ⟨⟨false,97⟩,⟨false,435⟩⟩,
        ⟨⟨true,193⟩,⟨false,144⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩, ⟨⟨true,176⟩,⟨false,160⟩⟩,
        ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,3366006432965⟩,⟨false,3366729983660⟩⟩, [
        ⟨⟨false,3356081030797⟩,⟨false,3356813548283⟩⟩,
        ⟨⟨true,195058199075⟩,⟨true,194777160534⟩⟩,
        ⟨⟨false,19778244246⟩,⟨false,19815912679⟩⟩, ⟨⟨true,1657602085⟩,⟨true,1652797834⟩⟩,
        ⟨⟨false,178441192⟩,⟨false,179042492⟩⟩, ⟨⟨true,16507650⟩,⟨true,16432920⟩⟩,
        ⟨⟨false,1831959⟩,⟨false,1841421⟩⟩, ⟨⟨true,177944⟩,⟨true,176480⟩⟩,
        ⟨⟨false,19938⟩,⟨false,20441⟩⟩, ⟨⟨true,2195⟩,⟨true,1792⟩⟩, ⟨⟨false,81⟩,⟨false,467⟩⟩,
        ⟨⟨true,209⟩,⟨false,176⟩⟩], [
        ⟨⟨false,3366006432965⟩,⟨false,3366729983660⟩⟩,
        ⟨⟨true,195887871644⟩,⟨true,195606811957⟩⟩,
        ⟨⟨false,19867805771⟩,⟨false,19905552843⟩⟩, ⟨⟨true,1665867175⟩,⟨true,1661047398⟩⟩,
        ⟨⟨false,179360862⟩,⟨false,179964553⟩⟩, ⟨⟨true,16596672⟩,⟨true,16521607⟩⟩,
        ⟨⟨false,1842049⟩,⟨false,1851555⟩⟩, ⟨⟨true,178948⟩,⟨true,177483⟩⟩,
        ⟨⟨false,20058⟩,⟨false,20554⟩⟩, ⟨⟨true,2205⟩,⟨true,1804⟩⟩, ⟨⟨false,82⟩,⟨false,468⟩⟩,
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
    ⟨true, ⟨⟨false,3205100153439⟩,⟨false,3206477698406⟩⟩, [
        ⟨⟨false,3187020658659⟩,⟨false,3188404510800⟩⟩,
        ⟨⟨true,338136993672⟩,⟨true,337772791781⟩⟩,
        ⟨⟨false,36016335785⟩,⟨false,36079964221⟩⟩, ⟨⟨true,3872577944⟩,⟨true,3862922153⟩⟩,
        ⟨⟨false,416646478⟩,⟨false,418011997⟩⟩, ⟨⟨true,45364505⟩,⟨true,45179226⟩⟩,
        ⟨⟨false,4923861⟩,⟨false,4948359⟩⟩, ⟨⟨true,542385⟩,⟨true,539177⟩⟩,
        ⟨⟨false,59289⟩,⟨false,59735⟩⟩, ⟨⟨true,6623⟩,⟨true,6531⟩⟩,
        ⟨⟨false,701⟩,⟨false,758⟩⟩, ⟨⟨true,105⟩,⟨true,56⟩⟩], [
        ⟨⟨false,3205100153439⟩,⟨false,3206477698406⟩⟩,
        ⟨⟨true,340076910449⟩,⟨true,339711963894⟩⟩,
        ⟨⟨false,36225497279⟩,⟨false,36289368183⟩⟩, ⟨⟨true,3895304015⟩,⟨true,3885603375⟩⟩,
        ⟨⟨false,419118477⟩,⟨false,420491010⟩⟩, ⟨⟨true,45636229⟩,⟨true,45449937⟩⟩,
        ⟨⟨false,4953637⟩,⟨false,4978279⟩⟩, ⟨⟨true,545692⟩,⟨true,542469⟩⟩,
        ⟨⟨false,59656⟩,⟨false,60100⟩⟩, ⟨⟨true,6661⟩,⟨true,6574⟩⟩,
        ⟨⟨false,707⟩,⟨false,763⟩⟩, ⟨⟨true,106⟩,⟨true,57⟩⟩, ⟨⟨true,13⟩,⟨false,37⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,4871876550721⟩,⟨false,4873851945497⟩⟩, [
        ⟨⟨false,4848814899458⟩,⟨false,4850799888431⟩⟩,
        ⟨⟨true,466035064794⟩,⟨true,465510343311⟩⟩,
        ⟨⟨false,45950714955⟩,⟨false,46036510117⟩⟩, ⟨⟨true,4656305443⟩,⟨true,4644083456⟩⟩,
        ⟨⟨false,478702118⟩,⟨false,480341835⟩⟩, ⟨⟨true,50368858⟩,⟨true,50155522⟩⟩,
        ⟨⟨false,5326338⟩,⟨false,5353661⟩⟩, ⟨⟨true,575481⟩,⟨true,571969⟩⟩,
        ⟨⟨false,61965⟩,⟨false,62473⟩⟩, ⟨⟨true,6875⟩,⟨true,6730⟩⟩,
        ⟨⟨false,698⟩,⟨false,803⟩⟩, ⟨⟨true,137⟩,⟨true,40⟩⟩], [
        ⟨⟨false,4871876550721⟩,⟨false,4873851945497⟩⟩,
        ⟨⟨true,468366906410⟩,⟨true,467841283419⟩⟩,
        ⟨⟨false,46190999475⟩,⟨false,46277084805⟩⟩, ⟨⟨true,4681534214⟩,⟨true,4669260541⟩⟩,
        ⟨⟨false,481375993⟩,⟨false,483023533⟩⟩, ⟨⟨true,50657129⟩,⟨true,50442688⟩⟩,
        ⟨⟨false,5357464⟩,⟨false,5384940⟩⟩, ⟨⟨true,578903⟩,⟨true,575374⟩⟩,
        ⟨⟨false,62341⟩,⟨false,62848⟩⟩, ⟨⟨true,6913⟩,⟨true,6773⟩⟩,
        ⟨⟨false,704⟩,⟨false,808⟩⟩, ⟨⟨true,138⟩,⟨true,41⟩⟩, ⟨⟨true,29⟩,⟨false,69⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,5710293789071⟩,⟨false,5712510913515⟩⟩, [
        ⟨⟨false,5686256016368⟩,⟨false,5688483910061⟩⟩,
        ⟨⟨true,505860365477⟩,⟨true,505265986155⟩⟩,
        ⟨⟨false,47897219741⟩,⟨false,47989612416⟩⟩, ⟨⟨true,4754715267⟩,⟨true,4741984813⟩⟩,
        ⟨⟨false,483739992⟩,⟨false,485415842⟩⟩, ⟨⟨true,50635587⟩,⟨true,50419755⟩⟩,
        ⟨⟨false,5340405⟩,⟨false,5367923⟩⟩, ⟨⟨true,576274⟩,⟨true,572707⟩⟩,
        ⟨⟨false,61985⟩,⟨false,62541⟩⟩, ⟨⟨true,6907⟩,⟨true,6714⟩⟩,
        ⟨⟨false,682⟩,⟨false,835⟩⟩, ⟨⟨true,169⟩,⟨true,24⟩⟩], [
        ⟨⟨false,5710293789071⟩,⟨false,5712510913515⟩⟩,
        ⟨⟨true,508241333971⟩,⟨true,507646021242⟩⟩,
        ⟨⟨false,48140030663⟩,⟨false,48232720172⟩⟩, ⟨⟨true,4780077189⟩,⟨true,4767294415⟩⟩,
        ⟨⟨false,486420928⟩,⟨false,488104654⟩⟩, ⟨⟨true,50924241⟩,⟨true,50707305⟩⟩,
        ⟨⟨false,5371551⟩,⟨false,5399225⟩⟩, ⟨⟨true,579697⟩,⟨true,576114⟩⟩,
        ⟨⟨false,62361⟩,⟨false,62916⟩⟩, ⟨⟨true,6945⟩,⟨true,6757⟩⟩,
        ⟨⟨false,688⟩,⟨false,840⟩⟩, ⟨⟨true,170⟩,⟨true,25⟩⟩, ⟨⟨true,45⟩,⟨false,101⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,6118227961577⟩,⟨false,6120534296613⟩⟩, [
        ⟨⟨false,6094110478828⟩,⟨false,6096427756437⟩⟩,
        ⟨⟨true,513151780529⟩,⟨true,512527250549⟩⟩,
        ⟨⟨false,48055788782⟩,⟨false,48149488581⟩⟩, ⟨⟨true,4758564721⟩,⟨true,4745785705⟩⟩,
        ⟨⟨false,483835959⟩,⟨false,485513580⟩⟩, ⟨⟨true,50638175⟩,⟨true,50422242⟩⟩,
        ⟨⟨false,5340452⟩,⟨false,5368018⟩⟩, ⟨⟨true,576306⟩,⟨true,572691⟩⟩,
        ⟨⟨false,61969⟩,⟨false,62573⟩⟩, ⟨⟨true,6939⟩,⟨true,6698⟩⟩,
        ⟨⟨false,666⟩,⟨false,867⟩⟩, ⟨⟨true,201⟩,⟨true,8⟩⟩], [
        ⟨⟨false,6118227961577⟩,⟨false,6120534296613⟩⟩,
        ⟨⟨true,515534664589⟩,⟨true,514909195857⟩⟩,
        ⟨⟨false,48298647944⟩,⟨false,48392644970⟩⟩, ⟨⟨true,4783927915⟩,⟨true,4771096569⟩⟩,
        ⟨⟨false,486516929⟩,⟨false,488202425⟩⟩, ⟨⟨true,50926829⟩,⟨true,50709792⟩⟩,
        ⟨⟨false,5371598⟩,⟨false,5399320⟩⟩, ⟨⟨true,579729⟩,⟨true,576098⟩⟩,
        ⟨⟨false,62345⟩,⟨false,62948⟩⟩, ⟨⟨true,6977⟩,⟨true,6741⟩⟩,
        ⟨⟨false,672⟩,⟨false,872⟩⟩, ⟨⟨true,202⟩,⟨true,9⟩⟩, ⟨⟨true,61⟩,⟨false,133⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,6310205573279⟩,⟨false,6312555105362⟩⟩, [
        ⟨⟨false,6286066946541⟩,⟨false,6288427528287⟩⟩,
        ⟨⟨true,510835254266⟩,⟨true,510197451564⟩⟩,
        ⟨⟨false,48097801984⟩,⟨false,48191827222⟩⟩, ⟨⟨true,4757686412⟩,⟨true,4744897235⟩⟩,
        ⟨⟨false,483855784⟩,⟨false,485533763⟩⟩, ⟨⟨true,50637726⟩,⟨true,50421739⟩⟩,
        ⟨⟨false,5340444⟩,⟨false,5368058⟩⟩, ⟨⟨true,576323⟩,⟨true,572660⟩⟩,
        ⟨⟨false,61953⟩,⟨false,62605⟩⟩, ⟨⟨true,6956⟩,⟨true,6667⟩⟩,
        ⟨⟨false,650⟩,⟨false,899⟩⟩, ⟨⟨true,218⟩,⟨false,23⟩⟩], [
        ⟨⟨false,6310205573279⟩,⟨false,6312555105362⟩⟩,
        ⟨⟨true,513217695306⟩,⟨true,512578956389⟩⟩,
        ⟨⟨false,48340671147⟩,⟨false,48434993617⟩⟩, ⟨⟨true,4783049368⟩,⟨true,4770207858⟩⟩,
        ⟨⟨false,486536760⟩,⟨false,488222615⟩⟩, ⟨⟨true,50926379⟩,⟨true,50709289⟩⟩,
        ⟨⟨false,5371590⟩,⟨false,5399360⟩⟩, ⟨⟨true,579746⟩,⟨true,576067⟩⟩,
        ⟨⟨false,62329⟩,⟨false,62980⟩⟩, ⟨⟨true,6994⟩,⟨true,6710⟩⟩,
        ⟨⟨false,656⟩,⟨false,904⟩⟩, ⟨⟨true,219⟩,⟨false,22⟩⟩, ⟨⟨true,77⟩,⟨false,165⟩⟩,
        ⟨⟨true,145⟩,⟨false,95⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,6397590552330⟩,⟨false,6399968871066⟩⟩, [
        ⟨⟨false,6373370383674⟩,⟨false,6375759965278⟩⟩,
        ⟨⟨true,507144085950⟩,⟨true,506500255133⟩⟩,
        ⟨⟨false,48260348215⟩,⟨false,48354845691⟩⟩, ⟨⟨true,4750249408⟩,⟨true,4737430229⟩⟩,
        ⟨⟨false,484207839⟩,⟨false,485887829⟩⟩, ⟨⟨true,50620573⟩,⟨true,50404425⟩⟩,
        ⟨⟨false,5341281⟩,⟨false,5368948⟩⟩, ⟨⟨true,576303⟩,⟨true,572591⟩⟩,
        ⟨⟨false,61937⟩,⟨false,62637⟩⟩, ⟨⟨true,6972⟩,⟨true,6635⟩⟩,
        ⟨⟨false,634⟩,⟨false,931⟩⟩, ⟨⟨true,234⟩,⟨false,55⟩⟩], [
        ⟨⟨false,6397590552330⟩,⟨false,6399968871066⟩⟩,
        ⟨⟨true,509522796584⟩,⟨true,508878034059⟩⟩,
        ⟨⟨false,48503394061⟩,⟨false,48598188681⟩⟩, ⟨⟨true,4775603753⟩,⟨true,4762732218⟩⟩,
        ⟨⟨false,486889247⟩,⟨false,488577115⟩⟩, ⟨⟨true,50909204⟩,⟨true,50691954⟩⟩,
        ⟨⟨false,5372428⟩,⟨false,5400251⟩⟩, ⟨⟨true,579726⟩,⟨true,575998⟩⟩,
        ⟨⟨false,62313⟩,⟨false,63012⟩⟩, ⟨⟨true,7010⟩,⟨true,6678⟩⟩,
        ⟨⟨false,640⟩,⟨false,936⟩⟩, ⟨⟨true,235⟩,⟨false,54⟩⟩, ⟨⟨true,93⟩,⟨false,197⟩⟩,
        ⟨⟨true,161⟩,⟨false,127⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,6436064741326⟩,⟨false,6438459825418⟩⟩, [
        ⟨⟨false,6411741275096⟩,⟨false,6414147768933⟩⟩,
        ⟨⟨true,504352481173⟩,⟨true,503705793635⟩⟩,
        ⟨⟨false,48466309900⟩,⟨false,48561194509⟩⟩, ⟨⟨true,4734838272⟩,⟨true,4721978468⟩⟩,
        ⟨⟨false,485376911⟩,⟨false,487060817⟩⟩, ⟨⟨true,50530738⟩,⟨true,50314176⟩⟩,
        ⟨⟨false,5348252⟩,⟨false,5375997⟩⟩, ⟨⟨true,575775⟩,⟨true,572012⟩⟩,
        ⟨⟨false,61956⟩,⟨false,62704⟩⟩, ⟨⟨true,6988⟩,⟨true,6603⟩⟩,
        ⟨⟨false,618⟩,⟨false,963⟩⟩, ⟨⟨true,250⟩,⟨false,87⟩⟩], [
        ⟨⟨false,6436064741326⟩,⟨false,6438459825418⟩⟩,
        ⟨⟨true,506723462714⟩,⟨true,506075847684⟩⟩,
        ⟨⟨false,48709942084⟩,⟨false,48805123948⟩⟩, ⟨⟨true,4760147546⟩,⟨true,4747235349⟩⟩,
        ⟨⟨false,488061826⟩,⟨false,489753617⟩⟩, ⟨⟨true,50819094⟩,⟨true,50601431⟩⟩,
        ⟨⟨false,5379419⟩,⟨false,5407322⟩⟩, ⟨⟨true,579195⟩,⟨true,575418⟩⟩,
        ⟨⟨false,62332⟩,⟨false,63079⟩⟩, ⟨⟨true,7026⟩,⟨true,6646⟩⟩,
        ⟨⟨false,624⟩,⟨false,968⟩⟩, ⟨⟨true,251⟩,⟨false,86⟩⟩, ⟨⟨true,109⟩,⟨false,229⟩⟩,
        ⟨⟨true,177⟩,⟨false,159⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,6452449820415⟩,⟨false,6454853818187⟩⟩, [
        ⟨⟨false,6428038144524⟩,⟨false,6430453623736⟩⟩,
        ⟨⟨true,502666129917⟩,⟨true,502017873617⟩⟩,
        ⟨⟨false,48642041434⟩,⟨false,48737180420⟩⟩, ⟨⟨true,4716395118⟩,⟨true,4703497589⟩⟩,
        ⟨⟨false,487326383⟩,⟨false,489015367⟩⟩, ⟨⟨true,50323231⟩,⟨true,50105999⟩⟩,
        ⟨⟨false,5370471⟩,⟨false,5398341⟩⟩, ⟨⟨true,573401⟩,⟨true,569578⟩⟩,
        ⟨⟨false,62192⟩,⟨false,62989⟩⟩, ⟨⟨true,6984⟩,⟨true,6551⟩⟩,
        ⟨⟨false,602⟩,⟨false,995⟩⟩, ⟨⟨true,266⟩,⟨false,119⟩⟩], [
        ⟨⟨false,6452449820415⟩,⟨false,6454853818187⟩⟩,
        ⟨⟨true,505027852910⟩,⟨true,504378672147⟩⟩,
        ⟨⟨false,48886652224⟩,⟨false,48982088847⟩⟩, ⟨⟨true,4741600214⟩,⟨true,4728650203⟩⟩,
        ⟨⟨false,490022470⟩,⟨false,491719349⟩⟩, ⟨⟨true,50610380⟩,⟨true,50392045⟩⟩,
        ⟨⟨false,5401771⟩,⟨false,5429796⟩⟩, ⟨⟨true,576806⟩,⟨true,572970⟩⟩,
        ⟨⟨false,62569⟩,⟨false,63366⟩⟩, ⟨⟨true,7022⟩,⟨true,6594⟩⟩,
        ⟨⟨false,608⟩,⟨false,1000⟩⟩, ⟨⟨true,267⟩,⟨false,118⟩⟩, ⟨⟨true,125⟩,⟨false,261⟩⟩,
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
        (hz : (⟨⟨false,877494856783⟩,⟨false,888067083973⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 2 bands d0 d1 θ :=
    enclose (p := 2) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,877494856783⟩,⟨false,888067083973⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA112) (ab := accB112)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z93B1
