import Discharge.CalEarly.P2Z3D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z3B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P2Z3D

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

private def midA : Iv := ⟨⟨false,14549684739704⟩,⟨false,14551765264321⟩⟩
private def halfA : Iv := ⟨⟨false,3793459352747⟩,⟨false,3793507619533⟩⟩
private def midB : Iv := ⟨⟨false,22347814951215⟩,⟨false,22350012118690⟩⟩
private def halfB : Iv := ⟨⟨false,4004670858760⟩,⟨false,4004739234842⟩⟩
private def midDiff : Iv := ⟨⟨true,7798246854372⟩,⟨true,7798130211509⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3883720383194⟩,⟨true,3883661023751⟩⟩,
    ⟨⟨false,129376405915⟩,⟨false,129376843274⟩⟩, ⟨⟨false,811996405⟩,⟨false,812094595⟩⟩,
    ⟨⟨true,15786530⟩,⟨true,15785491⟩⟩, ⟨⟨true,769257⟩,⟨true,769188⟩⟩,
    ⟨⟨false,15106⟩,⟨false,15112⟩⟩, ⟨⟨false,808⟩,⟨false,812⟩⟩, ⟨⟨true,10⟩,⟨true,8⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3883657381827⟩,⟨false,3883724057683⟩⟩,
    ⟨⟨false,131896419228⟩,⟨false,131897423388⟩⟩, ⟨⟨false,1164731844⟩,⟨false,1164829819⟩⟩,
    ⟨⟨true,13632745⟩,⟨true,13632595⟩⟩, ⟨⟨true,1033574⟩,⟨true,1033474⟩⟩,
    ⟨⟨false,11013⟩,⟨false,11018⟩⟩, ⟨⟨false,1330⟩,⟨false,1334⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1136690348256⟩,⟨false,1137011101931⟩⟩, [
        ⟨⟨false,1130592984695⟩,⟨false,1130917327150⟩⟩,
        ⟨⟨true,116928018866⟩,⟨true,116825347859⟩⟩,
        ⟨⟨false,12148377162⟩,⟨false,12166787660⟩⟩, ⟨⟨true,1273866373⟩,⟨true,1271074183⟩⟩,
        ⟨⟨false,133782688⟩,⟨false,134173712⟩⟩, ⟨⟨true,14213433⟩,⟨true,14161095⟩⟩,
        ⟨⟨false,1507092⟩,⟨false,1513924⟩⟩, ⟨⟨true,162104⟩,⟨true,161204⟩⟩,
        ⟨⟨false,17313⟩,⟨false,17456⟩⟩, ⟨⟨true,1906⟩,⟨true,1848⟩⟩,
        ⟨⟨false,179⟩,⟨false,228⟩⟩, ⟨⟨true,47⟩,⟨false,2⟩⟩], [
        ⟨⟨false,1136690348256⟩,⟨false,1137011101931⟩⟩,
        ⟨⟨true,117566061483⟩,⟨true,117463328561⟩⟩,
        ⟨⟨false,12215527693⟩,⟨false,12233993596⟩⟩, ⟨⟨true,1280985910⟩,⟨true,1278182385⟩⟩,
        ⟨⟨false,134539207⟩,⟨false,134932056⟩⟩, ⟨⟨true,14294626⟩,⟨true,14242029⟩⟩,
        ⟨⟨false,1515791⟩,⟨false,1522660⟩⟩, ⟨⟨true,163047⟩,⟨true,162142⟩⟩,
        ⟨⟨false,17416⟩,⟨false,17558⟩⟩, ⟨⟨true,1920⟩,⟨true,1860⟩⟩,
        ⟨⟨false,179⟩,⟨false,228⟩⟩, ⟨⟨true,47⟩,⟨false,2⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1924693779412⟩,⟨false,1925186670885⟩⟩, [
        ⟨⟨false,1916378784131⟩,⟨false,1916877341422⟩⟩,
        ⟨⟨true,175577685439⟩,⟨true,175413565921⟩⟩,
        ⟨⟨false,16570699366⟩,⟨false,16597763173⟩⟩, ⟨⟨true,1612577832⟩,⟨true,1608791364⟩⟩,
        ⟨⟨false,159856189⟩,⟨false,160351805⟩⟩, ⟨⟨true,16257417⟩,⟨true,16194563⟩⟩,
        ⟨⟨false,1667147⟩,⟨false,1675034⟩⟩, ⟨⟨true,174925⟩,⟨true,173894⟩⟩,
        ⟨⟨false,18304⟩,⟨false,18505⟩⟩, ⟨⟨true,2012⟩,⟨true,1905⟩⟩,
        ⟨⟨false,165⟩,⟨false,262⟩⟩, ⟨⟨true,79⟩,⟨false,18⟩⟩], [
        ⟨⟨false,1924693779412⟩,⟨false,1925186670885⟩⟩,
        ⟨⟨true,176385095822⟩,⟨true,176220903171⟩⟩,
        ⟨⟨false,16650925415⟩,⟨false,16678059551⟩⟩, ⟨⟨true,1620719491⟩,⟨true,1616919358⟩⟩,
        ⟨⟨false,160692985⟩,⟨false,161190713⟩⟩, ⟨⟨true,16345014⟩,⟨true,16281868⟩⟩,
        ⟨⟨false,1676355⟩,⟨false,1684283⟩⟩, ⟨⟨true,175911⟩,⟨true,174873⟩⟩,
        ⟨⟨false,18414⟩,⟨false,18610⟩⟩, ⟨⟨true,2027⟩,⟨true,1918⟩⟩,
        ⟨⟨false,165⟩,⟨false,262⟩⟩, ⟨⟨true,79⟩,⟨false,18⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2454993573000⟩,⟨false,2455568819717⟩⟩, [
        ⟨⟨false,2446107919634⟩,⟨false,2446689728801⟩⟩,
        ⟨⟨true,199766258549⟩,⟨true,199565366170⟩⟩,
        ⟨⟨false,17708684477⟩,⟨false,17739239880⟩⟩, ⟨⟨true,1668039466⟩,⟨true,1663989069⟩⟩,
        ⟨⟨false,162600965⟩,⟨false,163114889⟩⟩, ⟨⟨true,16398020⟩,⟨true,16333923⟩⟩,
        ⟨⟨false,1674329⟩,⟨false,1682334⟩⟩, ⟨⟨true,175331⟩,⟨true,174249⟩⟩,
        ⟨⟨false,18302⟩,⟨false,18553⟩⟩, ⟨⟨true,2044⟩,⟨true,1889⟩⟩,
        ⟨⟨false,149⟩,⟨false,294⟩⟩, ⟨⟨true,111⟩,⟨false,34⟩⟩], [
        ⟨⟨false,2454993573000⟩,⟨false,2455568819717⟩⟩,
        ⟨⟨true,200601354262⟩,⟨true,200400382688⟩⟩,
        ⟨⟨false,17790286923⟩,⟨false,17820915595⟩⟩, ⟨⟨true,1676251311⟩,⟨true,1672186955⟩⟩,
        ⟨⟨false,163441369⟩,⟨false,163957433⟩⟩, ⟨⟨true,16485810⟩,⟨true,16421417⟩⟩,
        ⟨⟨false,1683549⟩,⟨false,1691591⟩⟩, ⟨⟨true,176318⟩,⟨true,175228⟩⟩,
        ⟨⟨false,18412⟩,⟨false,18658⟩⟩, ⟨⟨true,2059⟩,⟨true,1902⟩⟩,
        ⟨⟨false,149⟩,⟨false,294⟩⟩, ⟨⟨true,111⟩,⟨false,34⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2801428909514⟩,⟨false,2802036283297⟩⟩, [
        ⟨⟨false,2792483977210⟩,⟨false,2793098077422⟩⟩,
        ⟨⟨true,205480695450⟩,⟨true,205257511983⟩⟩,
        ⟨⟨false,17826597289⟩,⟨false,17858081773⟩⟩, ⟨⟨true,1670778968⟩,⟨true,1666695480⟩⟩,
        ⟨⟨false,162666690⟩,⟨false,163181786⟩⟩, ⟨⟨true,16399734⟩,⟨true,16335561⟩⟩,
        ⟨⟨false,1674352⟩,⟨false,1682405⟩⟩, ⟨⟨true,175363⟩,⟨true,174233⟩⟩,
        ⟨⟨false,18286⟩,⟨false,18585⟩⟩, ⟨⟨true,2076⟩,⟨true,1873⟩⟩,
        ⟨⟨false,133⟩,⟨false,326⟩⟩, ⟨⟨true,143⟩,⟨false,50⟩⟩], [
        ⟨⟨false,2801428909514⟩,⟨false,2802036283297⟩⟩,
        ⟨⟨true,206317154325⟩,⟨true,206093888700⟩⟩,
        ⟨⟨false,17908232778⟩,⟨false,17939790769⟩⟩, ⟨⟨true,1678991655⟩,⟨true,1674894199⟩⟩,
        ⟨⟨false,163507117⟩,⟨false,164024352⟩⟩, ⟨⟨true,16487524⟩,⟨true,16423055⟩⟩,
        ⟨⟨false,1683572⟩,⟨false,1691662⟩⟩, ⟨⟨true,176350⟩,⟨true,175212⟩⟩,
        ⟨⟨false,18396⟩,⟨false,18690⟩⟩, ⟨⟨true,2091⟩,⟨true,1886⟩⟩,
        ⟨⟨false,133⟩,⟨false,326⟩⟩, ⟨⟨true,143⟩,⟨false,50⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,3021121788262⟩,⟨false,3021750353050⟩⟩, [
        ⟨⟨false,3012150720868⟩,⟨false,3012786129369⟩⟩,
        ⟨⟨true,202657876906⟩,⟨true,202420827340⟩⟩,
        ⟨⟨false,17878547707⟩,⟨false,17910424782⟩⟩, ⟨⟨true,1669687155⟩,⟨true,1665591033⟩⟩,
        ⟨⟨false,162691329⟩,⟨false,163206870⟩⟩, ⟨⟨true,16399169⟩,⟨true,16334942⟩⟩,
        ⟨⟨false,1674347⟩,⟨false,1682448⟩⟩, ⟨⟨true,175379⟩,⟨true,174201⟩⟩,
        ⟨⟨false,18270⟩,⟨false,18617⟩⟩, ⟨⟨true,2092⟩,⟨true,1841⟩⟩,
        ⟨⟨false,117⟩,⟨false,358⟩⟩, ⟨⟨true,159⟩,⟨false,82⟩⟩], [
        ⟨⟨false,3021121788262⟩,⟨false,3021750353050⟩⟩,
        ⟨⟨true,203493785001⟩,⟨true,203256656570⟩⟩,
        ⟨⟨false,17960195595⟩,⟨false,17992146241⟩⟩, ⟨⟨true,1677899554⟩,⟨true,1673789450⟩⟩,
        ⟨⟨false,163531766⟩,⟨false,164049444⟩⟩, ⟨⟨true,16486959⟩,⟨true,16422436⟩⟩,
        ⟨⟨false,1683567⟩,⟨false,1691705⟩⟩, ⟨⟨true,176366⟩,⟨true,175180⟩⟩,
        ⟨⟨false,18380⟩,⟨false,18722⟩⟩, ⟨⟨true,2107⟩,⟨true,1854⟩⟩,
        ⟨⟨false,117⟩,⟨false,358⟩⟩, ⟨⟨true,159⟩,⟨false,82⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩,
        ⟨⟨true,144⟩,⟨false,96⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,3156360292595⟩,⟨false,3157012891875⟩⟩, [
        ⟨⟨false,3147262609814⟩,⟨false,3147922359773⟩⟩,
        ⟨⟨true,196931776097⟩,⟨true,196685838820⟩⟩,
        ⟨⟨false,18130997456⟩,⟨false,18163549524⟩⟩, ⟨⟨true,1658147671⟩,⟨true,1654004769⟩⟩,
        ⟨⟨false,163235933⟩,⟨false,163754634⟩⟩, ⟨⟨true,16372760⟩,⟨true,16308303⟩⟩,
        ⟨⟨false,1675636⟩,⟨false,1683793⟩⟩, ⟨⟨true,175337⟩,⟨true,174111⟩⟩,
        ⟨⟨false,18254⟩,⟨false,18649⟩⟩, ⟨⟨true,2108⟩,⟨true,1809⟩⟩,
        ⟨⟨false,101⟩,⟨false,390⟩⟩, ⟨⟨true,175⟩,⟨false,114⟩⟩], [
        ⟨⟨false,3156360292595⟩,⟨false,3157012891875⟩⟩,
        ⟨⟨true,197761895369⟩,⟨true,197515887389⟩⟩,
        ⟨⟨false,18212918673⟩,⟨false,18245544164⟩⟩, ⟨⟨true,1666346822⟩,⟨true,1662189900⟩⟩,
        ⟨⟨false,164077027⟩,⟨false,164597868⟩⟩, ⟨⟨true,16460521⟩,⟨true,16395763⟩⟩,
        ⟨⟨false,1684859⟩,⟨false,1693053⟩⟩, ⟨⟨true,176324⟩,⟨true,175090⟩⟩,
        ⟨⟨false,18364⟩,⟨false,18754⟩⟩, ⟨⟨true,2123⟩,⟨true,1822⟩⟩,
        ⟨⟨false,101⟩,⟨false,390⟩⟩, ⟨⟨true,175⟩,⟨false,114⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩,
        ⟨⟨true,160⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,3237175262960⟩,⟨false,3237848901933⟩⟩, [
        ⟨⟨false,3227864586784⟩,⟨false,3228545674545⟩⟩,
        ⟨⟨true,191121414827⟩,⟨true,190869656166⟩⟩,
        ⟨⟨false,18555716825⟩,⟨false,18589022945⟩⟩, ⟨⟨true,1626673530⟩,⟨true,1622453437⟩⟩,
        ⟨⟨false,165599065⟩,⟨false,166125622⟩⟩, ⟨⟨true,16193121⟩,⟨true,16127859⟩⟩,
        ⟨⟨false,1689437⟩,⟨false,1697705⟩⟩, ⟨⟨true,174286⟩,⟨true,173006⟩⟩,
        ⟨⟨false,18314⟩,⟨false,18758⟩⟩, ⟨⟨true,2123⟩,⟨true,1776⟩⟩, ⟨⟨false,85⟩,⟨false,422⟩⟩,
        ⟨⟨true,191⟩,⟨false,146⟩⟩], [
        ⟨⟨false,3237175262960⟩,⟨false,3237848901933⟩⟩,
        ⟨⟨true,191935750854⟩,⟨true,191683930214⟩⟩,
        ⟨⟨false,18638823305⟩,⟨false,18672202844⟩⟩, ⟨⟨true,1634782557⟩,⟨true,1630548385⟩⟩,
        ⟨⟨false,166447092⟩,⟨false,166975799⟩⟩, ⟨⟨true,16280344⟩,⟨true,16214779⟩⟩,
        ⟨⟨false,1698702⟩,⟨false,1707007⟩⟩, ⟨⟨true,175270⟩,⟨true,173982⟩⟩,
        ⟨⟨false,18424⟩,⟨false,18863⟩⟩, ⟨⟨true,2138⟩,⟨true,1789⟩⟩, ⟨⟨false,85⟩,⟨false,422⟩⟩,
        ⟨⟨true,191⟩,⟨false,146⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩, ⟨⟨true,176⟩,⟨false,160⟩⟩,
        ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,3284055554949⟩,⟨false,3284745336386⟩⟩, [
        ⟨⟨false,3274499815830⟩,⟨false,3275197259979⟩⟩,
        ⟨⟨true,186366297252⟩,⟨true,186110685132⟩⟩,
        ⟨⟨false,19043970204⟩,⟨false,19077956994⟩⟩, ⟨⟨true,1576185162⟩,⟨true,1571868068⟩⟩,
        ⟨⟨false,170856266⟩,⟨false,171395533⟩⟩, ⟨⟨true,15642027⟩,⟨true,15575058⟩⟩,
        ⟨⟨false,1747577⟩,⟨false,1756088⟩⟩, ⟨⟨true,168130⟩,⟨true,166782⟩⟩,
        ⟨⟨false,18951⟩,⟨false,19447⟩⟩, ⟨⟨true,2076⟩,⟨true,1681⟩⟩, ⟨⟨false,70⟩,⟨false,455⟩⟩,
        ⟨⟨true,207⟩,⟨false,178⟩⟩], [
        ⟨⟨false,3284055554949⟩,⟨false,3284745336386⟩⟩,
        ⟨⟨true,187155292725⟩,⟨true,186899624637⟩⟩,
        ⟨⟨false,19129715428⟩,⟨false,19163776294⟩⟩, ⟨⟨true,1584017531⟩,⟨true,1579686177⟩⟩,
        ⟨⟨false,171733487⟩,⟨false,172274943⟩⟩, ⟨⟨true,15726150⟩,⟨true,15658874⟩⟩,
        ⟨⟨false,1757176⟩,⟨false,1765725⟩⟩, ⟨⟨true,169082⟩,⟨true,167721⟩⟩,
        ⟨⟨false,19065⟩,⟨false,19552⟩⟩, ⟨⟨true,2091⟩,⟨true,1693⟩⟩, ⟨⟨false,70⟩,⟨false,455⟩⟩,
        ⟨⟨true,207⟩,⟨false,178⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩, ⟨⟨true,192⟩,⟨false,192⟩⟩,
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
    ⟨true, ⟨⟨false,3037756925031⟩,⟨false,3039038955459⟩⟩, [
        ⟨⟨false,3020657454798⟩,⟨false,3021947538171⟩⟩,
        ⟨⟨true,320143470446⟩,⟨true,319784115564⟩⟩,
        ⟨⟨false,34060491390⟩,⟨false,34123985441⟩⟩, ⟨⟨true,3658807723⟩,⟨true,3649142845⟩⟩,
        ⟨⟨false,393161694⟩,⟨false,394528804⟩⟩, ⟨⟨true,42772246⟩,⟨true,42586938⟩⟩,
        ⟨⟨false,4636425⟩,⟨false,4660891⟩⟩, ⟨⟨true,510370⟩,⟨true,507172⟩⟩,
        ⟨⟨false,55716⟩,⟨false,56154⟩⟩, ⟨⟨true,6222⟩,⟨true,6130⟩⟩,
        ⟨⟨false,657⟩,⟨false,710⟩⟩, ⟨⟨true,102⟩,⟨true,53⟩⟩], [
        ⟨⟨false,3037756925031⟩,⟨false,3039038955459⟩⟩,
        ⟨⟨true,321976090843⟩,⟨true,321616159702⟩⟩,
        ⟨⟨false,34257883404⟩,⟨false,34321602842⟩⟩, ⟨⟨true,3680232716⟩,⟨true,3670524845⟩⟩,
        ⟨⟨false,395489621⟩,⟨false,396863538⟩⟩, ⟨⟨true,43027898⟩,⟨true,42841601⟩⟩,
        ⟨⟨false,4664411⟩,⟨false,4689010⟩⟩, ⟨⟨true,513474⟩,⟨true,510259⟩⟩,
        ⟨⟨false,56055⟩,⟨false,56499⟩⟩, ⟨⟨true,6258⟩,⟨true,6169⟩⟩,
        ⟨⟨false,661⟩,⟨false,716⟩⟩, ⟨⟨true,102⟩,⟨true,53⟩⟩, ⟨⟨true,13⟩,⟨false,37⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,4641062123972⟩,⟨false,4642906778055⟩⟩, [
        ⟨⟨false,4619180697304⟩,⟨false,4621037347552⟩⟩,
        ⟨⟨true,443035043487⟩,⟨true,442513462593⟩⟩,
        ⟨⟨false,43594272409⟩,⟨false,43680335888⟩⟩, ⟨⟨true,4410225736⟩,⟨true,4397947225⟩⟩,
        ⟨⟨false,452580269⟩,⟨false,454226169⟩⟩, ⟨⟨true,47560317⟩,⟨true,47346547⟩⟩,
        ⟨⟨false,5020966⟩,⟨false,5048289⟩⟩, ⟨⟨true,541976⟩,⟨true,538469⟩⟩,
        ⟨⟨false,58264⟩,⟨false,58768⟩⟩, ⟨⟨true,6461⟩,⟨true,6319⟩⟩,
        ⟨⟨false,652⟩,⟨false,755⟩⟩, ⟨⟨true,134⟩,⟨true,37⟩⟩], [
        ⟨⟨false,4641062123972⟩,⟨false,4642906778055⟩⟩,
        ⟨⟨true,445243374409⟩,⟨true,444721101579⟩⟩,
        ⟨⟨false,43821469143⟩,⟨false,43907803057⟩⟩, ⟨⟨true,4434044907⟩,⟨true,4421716748⟩⟩,
        ⟨⟨false,455101105⟩,⟨false,456754606⟩⟩, ⟨⟨true,47831763⟩,⟨true,47616921⟩⟩,
        ⟨⟨false,5050241⟩,⟨false,5077704⟩⟩, ⟨⟨true,545188⟩,⟨true,541661⟩⟩,
        ⟨⟨false,58612⟩,⟨false,59121⟩⟩, ⟨⟨true,6497⟩,⟨true,6359⟩⟩,
        ⟨⟨false,657⟩,⟨false,761⟩⟩, ⟨⟨true,134⟩,⟨true,37⟩⟩, ⟨⟨true,29⟩,⟨false,69⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,5459742850338⟩,⟨false,5461817169249⟩⟩, [
        ⟨⟨false,5436910384315⟩,⟨false,5438998089097⟩⟩,
        ⟨⟨true,481878881411⟩,⟨true,481285110957⟩⟩,
        ⟨⟨false,45490310808⟩,⟨false,45583217578⟩⟩, ⟨⟨true,4506004798⟩,⟨true,4493200673⟩⟩,
        ⟨⟨false,457476555⟩,⟨false,459159662⟩⟩, ⟨⟨true,47819421⟩,⟨true,47603091⟩⟩,
        ⟨⟨false,5034608⟩,⟨false,5062133⟩⟩, ⟨⟨true,542747⟩,⟨true,539182⟩⟩,
        ⟨⟨false,58283⟩,⟨false,58836⟩⟩, ⟨⟨true,6493⟩,⟨true,6303⟩⟩,
        ⟨⟨false,636⟩,⟨false,787⟩⟩, ⟨⟨true,166⟩,⟨true,21⟩⟩], [
        ⟨⟨false,5459742850338⟩,⟨false,5461817169249⟩⟩,
        ⟨⟨true,484135014789⟩,⟨true,483540528071⟩⟩,
        ⟨⟨false,45719963497⟩,⟨false,45813147105⟩⟩, ⟨⟨true,4529953280⟩,⟨true,4517098893⟩⟩,
        ⟨⟨false,460004245⟩,⟨false,461694996⟩⟩, ⟨⟨true,48091239⟩,⟨true,47873836⟩⟩,
        ⟨⟨false,5063905⟩,⟨false,5091569⟩⟩, ⟨⟨true,545960⟩,⟨true,542376⟩⟩,
        ⟨⟨false,58631⟩,⟨false,59189⟩⟩, ⟨⟨true,6529⟩,⟨true,6343⟩⟩,
        ⟨⟨false,641⟩,⟨false,793⟩⟩, ⟨⟨true,166⟩,⟨true,21⟩⟩, ⟨⟨true,45⟩,⟨false,101⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,5864177196173⟩,⟨false,5866336801519⟩⟩, [
        ⟨⟨false,5841265852674⟩,⟨false,5843439060039⟩⟩,
        ⟨⟨true,489100413469⟩,⟨true,488474599617⟩⟩,
        ⟨⟨false,45647140127⟩,⟨false,45741418112⟩⟩, ⟨⟨true,4509811812⟩,⟨true,4496957134⟩⟩,
        ⟨⟨false,457571353⟩,⟨false,459256287⟩⟩, ⟨⟨true,47821980⟩,⟨true,47605548⟩⟩,
        ⟨⟨false,5034655⟩,⟨false,5062228⟩⟩, ⟨⟨true,542779⟩,⟨true,539166⟩⟩,
        ⟨⟨false,58267⟩,⟨false,58868⟩⟩, ⟨⟨true,6525⟩,⟨true,6287⟩⟩,
        ⟨⟨false,620⟩,⟨false,819⟩⟩, ⟨⟨true,198⟩,⟨true,5⟩⟩], [
        ⟨⟨false,5864177196173⟩,⟨false,5866336801519⟩⟩,
        ⟨⟨true,491358440386⟩,⟨true,490731905528⟩⟩,
        ⟨⟨false,45876840489⟩,⟨false,45971395690⟩⟩, ⟨⟨true,4533761558⟩,⟨true,4520856599⟩⟩,
        ⟨⟨false,460099075⟩,⟨false,461791653⟩⟩, ⟨⟨true,48093798⟩,⟨true,47876294⟩⟩,
        ⟨⟨false,5063952⟩,⟨false,5091664⟩⟩, ⟨⟨true,545992⟩,⟨true,542360⟩⟩,
        ⟨⟨false,58615⟩,⟨false,59221⟩⟩, ⟨⟨true,6561⟩,⟨true,6327⟩⟩,
        ⟨⟨false,625⟩,⟨false,825⟩⟩, ⟨⟨true,198⟩,⟨true,5⟩⟩, ⟨⟨true,61⟩,⟨false,133⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,6057463110868⟩,⟨false,6059664661626⟩⟩, [
        ⟨⟨false,6034530528527⟩,⟨false,6036745801953⟩⟩,
        ⟨⟨true,486772284734⟩,⟨true,486132036233⟩⟩,
        ⟨⟨false,45689314875⟩,⟨false,45783947482⟩⟩, ⟨⟨true,4508931858⟩,⟨true,4496066215⟩⟩,
        ⟨⟨false,457591167⟩,⟨false,459276488⟩⟩, ⟨⟨true,47821532⟩,⟨true,47605047⟩⟩,
        ⟨⟨false,5034647⟩,⟨false,5062268⟩⟩, ⟨⟨true,542796⟩,⟨true,539135⟩⟩,
        ⟨⟨false,58251⟩,⟨false,58900⟩⟩, ⟨⟨true,6542⟩,⟨true,6256⟩⟩,
        ⟨⟨false,604⟩,⟨false,851⟩⟩, ⟨⟨true,215⟩,⟨false,26⟩⟩], [
        ⟨⟨false,6057463110868⟩,⟨false,6059664661626⟩⟩,
        ⟨⟨true,489029867532⟩,⟨true,488388900712⟩⟩,
        ⟨⟨false,45919025243⟩,⟨false,46013935063⟩⟩, ⟨⟨true,4532881366⟩,⟨true,4519965442⟩⟩,
        ⟨⟨false,460118897⟩,⟨false,461811860⟩⟩, ⟨⟨true,48093350⟩,⟨true,47875793⟩⟩,
        ⟨⟨false,5063944⟩,⟨false,5091704⟩⟩, ⟨⟨true,546009⟩,⟨true,542329⟩⟩,
        ⟨⟨false,58599⟩,⟨false,59253⟩⟩, ⟨⟨true,6578⟩,⟨true,6296⟩⟩,
        ⟨⟨false,609⟩,⟨false,857⟩⟩, ⟨⟨true,215⟩,⟨false,26⟩⟩, ⟨⟨true,77⟩,⟨false,165⟩⟩,
        ⟨⟨true,145⟩,⟨false,95⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,6146827874803⟩,⟨false,6149058070326⟩⟩, [
        ⟨⟨false,6123812134613⟩,⟨false,6126056291828⟩⟩,
        ⟨⟨true,483003325723⟩,⟨true,482356397870⟩⟩,
        ⟨⟨false,45855039525⟩,⟨false,45950196673⟩⟩, ⟨⟨true,4501360766⟩,⟨true,4488461649⟩⟩,
        ⟨⟨false,457949023⟩,⟨false,459636566⟩⟩, ⟨⟨true,47804121⟩,⟨true,47587465⟩⟩,
        ⟨⟨false,5035494⟩,⟨false,5063170⟩⟩, ⟨⟨true,542774⟩,⟨true,539065⟩⟩,
        ⟨⟨false,58235⟩,⟨false,58932⟩⟩, ⟨⟨true,6558⟩,⟨true,6224⟩⟩,
        ⟨⟨false,588⟩,⟨false,883⟩⟩, ⟨⟨true,231⟩,⟨false,58⟩⟩], [
        ⟨⟨false,6146827874803⟩,⟨false,6149058070326⟩⟩,
        ⟨⟨true,485257109872⟩,⟨true,484609468810⟩⟩,
        ⟨⟨false,46084929527⟩,⟨false,46180363801⟩⟩, ⟨⟨true,4525301528⟩,⟨true,4512352115⟩⟩,
        ⟨⟨false,460477188⟩,⟨false,462172377⟩⟩, ⟨⟨true,48075920⟩,⟨true,47858188⟩⟩,
        ⟨⟨false,5064792⟩,⟨false,5092607⟩⟩, ⟨⟨true,545987⟩,⟨true,542259⟩⟩,
        ⟨⟨false,58583⟩,⟨false,59285⟩⟩, ⟨⟨true,6594⟩,⟨true,6264⟩⟩,
        ⟨⟨false,593⟩,⟨false,889⟩⟩, ⟨⟨true,231⟩,⟨false,58⟩⟩, ⟨⟨true,93⟩,⟨false,197⟩⟩,
        ⟨⟨true,161⟩,⟨false,127⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,6186800896786⟩,⟨false,6189048119608⟩⟩, [
        ⟨⟨false,6163678149027⟩,⟨false,6165939502774⟩⟩,
        ⟨⟨true,480107459320⟩,⟨true,479457335483⟩⟩,
        ⟨⟨false,46068365465⟩,⟨false,46163957335⟩⟩, ⟨⟨true,4485422981⟩,⟨true,4472478176⟩⟩,
        ⟨⟨false,459156196⟩,⟨false,460848146⟩⟩, ⟨⟨true,47711501⟩,⟨true,47494384⟩⟩,
        ⟨⟨false,5042671⟩,⟨false,5070430⟩⟩, ⟨⟨true,542233⟩,⟨true,538473⟩⟩,
        ⟨⟨false,58255⟩,⟨false,59000⟩⟩, ⟨⟨true,6574⟩,⟨true,6192⟩⟩,
        ⟨⟨false,572⟩,⟨false,915⟩⟩, ⟨⟨true,247⟩,⟨false,90⟩⟩], [
        ⟨⟨false,6186800896786⟩,⟨false,6189048119608⟩⟩,
        ⟨⟨true,482353249039⟩,⟨true,481702417002⟩⟩,
        ⟨⟨false,46298860998⟩,⟨false,46394730110⟩⟩, ⟨⟨true,4509317263⟩,⟨true,4496322129⟩⟩,
        ⟨⟨false,461687971⟩,⟨false,463387576⟩⟩, ⟨⟨true,47983019⟩,⟨true,47764823⟩⟩,
        ⟨⟨false,5071990⟩,⟨false,5099889⟩⟩, ⟨⟨true,545444⟩,⟨true,541664⟩⟩,
        ⟨⟨false,58603⟩,⟨false,59353⟩⟩, ⟨⟨true,6610⟩,⟨true,6232⟩⟩,
        ⟨⟨false,577⟩,⟨false,921⟩⟩, ⟨⟨true,247⟩,⟨false,90⟩⟩, ⟨⟨true,109⟩,⟨false,229⟩⟩,
        ⟨⟨true,177⟩,⟨false,159⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,6204099144625⟩,⟨false,6206355592820⟩⟩, [
        ⟨⟨false,6180883555357⟩,⟨false,6183154220755⟩⟩,
        ⟨⟨true,478329928146⟩,⟨true,477678062277⟩⟩,
        ⟨⟨false,46253304822⟩,⟨false,46349185548⟩⟩, ⟨⟨true,4466044060⟩,⟨true,4453056393⟩⟩,
        ⟨⟨false,461201358⟩,⟨false,462899072⟩⟩, ⟨⟨true,47494151⟩,⟨true,47276273⟩⟩,
        ⟨⟨false,5065910⟩,⟨false,5093804⟩⟩, ⟨⟨true,539750⟩,⟨true,535934⟩⟩,
        ⟨⟨false,58503⟩,⟨false,59296⟩⟩, ⟨⟨true,6570⟩,⟨true,6140⟩⟩,
        ⟨⟨false,556⟩,⟨false,947⟩⟩, ⟨⟨true,263⟩,⟨false,122⟩⟩], [
        ⟨⟨false,6204099144625⟩,⟨false,6206355592820⟩⟩,
        ⟨⟨true,480565988556⟩,⟨true,479913418227⟩⟩,
        ⟨⟨false,46484827101⟩,⟨false,46580985464⟩⟩, ⟨⟨true,4489829209⟩,⟨true,4476791118⟩⟩,
        ⟨⟨false,463744811⟩,⟨false,465450199⟩⟩, ⟨⟨true,47764411⟩,⟨true,47545454⟩⟩,
        ⟨⟨false,5095364⟩,⟨false,5123400⟩⟩, ⟨⟨true,542947⟩,⟨true,539107⟩⟩,
        ⟨⟨false,58852⟩,⟨false,59653⟩⟩, ⟨⟨true,6606⟩,⟨true,6177⟩⟩,
        ⟨⟨false,561⟩,⟨false,953⟩⟩, ⟨⟨true,263⟩,⟨false,122⟩⟩, ⟨⟨true,125⟩,⟨false,261⟩⟩,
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
        (hz : (⟨⟨true,1036078264635⟩,⟨true,1025506037445⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 2 bands d0 d1 θ :=
    enclose (p := 2) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,1036078264635⟩,⟨true,1025506037445⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA112) (ab := accB112)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z3B0
