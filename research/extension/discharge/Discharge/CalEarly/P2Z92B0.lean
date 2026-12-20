import Discharge.CalEarly.P2Z92D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z92B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P2Z92D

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

private def midA : Iv := ⟨⟨false,14919529970363⟩,⟨false,14921610054592⟩⟩
private def halfA : Iv := ⟨⟨false,3801934710310⟩,⟨false,3801982872128⟩⟩
private def midB : Iv := ⟨⟨false,22738215171601⟩,⟨false,22740411710875⟩⟩
private def halfB : Iv := ⟨⟨false,4016750490922⟩,⟨false,4016818784160⟩⟩
private def midDiff : Iv := ⟨⟨true,7818801656285⟩,⟨true,7818685201235⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3894368047068⟩,⟨true,3894303371516⟩⟩,
    ⟨⟨false,129451584770⟩,⟨false,129452019710⟩⟩, ⟨⟨false,829431647⟩,⟨false,829529790⟩⟩,
    ⟨⟨true,15606183⟩,⟨true,15605147⟩⟩, ⟨⟨true,780546⟩,⟨true,780477⟩⟩,
    ⟨⟨false,14804⟩,⟨false,14809⟩⟩, ⟨⟨false,824⟩,⟨false,828⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3894305599187⟩,⟨false,3894365851788⟩⟩,
    ⟨⟨false,132072242455⟩,⟨false,132073243976⟩⟩, ⟨⟨false,1182124440⟩,⟨false,1182222372⟩⟩,
    ⟨⟨true,13610943⟩,⟨true,13610799⟩⟩, ⟨⟨true,1050119⟩,⟨true,1050019⟩⟩,
    ⟨⟨false,10874⟩,⟨false,10878⟩⟩, ⟨⟨false,1368⟩,⟨false,1372⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1187605760327⟩,⟨false,1187945469128⟩⟩, [
        ⟨⟨false,1181225256284⟩,⟨false,1181569256040⟩⟩,
        ⟨⟨true,122262312837⟩,⟨true,122148496687⟩⟩,
        ⟨⟨false,12711278878⟩,⟨false,12731826257⟩⟩, ⟨⟨true,1334055220⟩,⟨true,1330933816⟩⟩,
        ⟨⟨false,140182616⟩,⟨false,140619776⟩⟩, ⟨⟨true,14907349⟩,⟨true,14848872⟩⟩,
        ⟨⟨false,1581368⟩,⟨false,1588990⟩⟩, ⟨⟨true,170257⟩,⟨true,169263⟩⟩,
        ⟨⟨false,18190⟩,⟨false,18346⟩⟩, ⟨⟨true,2004⟩,⟨true,1945⟩⟩,
        ⟨⟨false,189⟩,⟨false,238⟩⟩, ⟨⟨true,49⟩,⟨false,1⟩⟩], [
        ⟨⟨false,1187605760327⟩,⟨false,1187945469128⟩⟩,
        ⟨⟨true,122930443589⟩,⟨true,122816586435⟩⟩,
        ⟨⟨false,12781648497⟩,⟨false,12802254781⟩⟩, ⟨⟨true,1341521697⟩,⟨true,1338387960⟩⟩,
        ⟨⟨false,140976494⟩,⟨false,141415653⟩⟩, ⟨⟨true,14992622⟩,⟨true,14933857⟩⟩,
        ⟨⟨false,1590509⟩,⟨false,1598172⟩⟩, ⟨⟨true,171254⟩,⟨true,170249⟩⟩,
        ⟨⟨false,18297⟩,⟨false,18452⟩⟩, ⟨⟨true,2018⟩,⟨true,1956⟩⟩,
        ⟨⟨false,190⟩,⟨false,239⟩⟩, ⟨⟨true,49⟩,⟨false,1⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,2000908251733⟩,⟨false,2001428774816⟩⟩, [
        ⟨⟨false,1992234234402⟩,⟨false,1992761464619⟩⟩,
        ⟨⟨true,182857783286⟩,⟨true,182676160166⟩⟩,
        ⟨⟨false,17284328036⟩,⟨false,17314450893⟩⟩, ⟨⟨true,1684704302⟩,⟨true,1680483328⟩⟩,
        ⟨⟨false,167193711⟩,⟨false,167746380⟩⟩, ⟨⟨true,17027343⟩,⟨true,16957282⟩⟩,
        ⟨⟨false,1747459⟩,⟨false,1756240⟩⟩, ⟨⟨true,183579⟩,⟨true,182443⟩⟩,
        ⟨⟨false,19224⟩,⟨false,19436⟩⟩, ⟨⟨true,2113⟩,⟨true,2005⟩⟩,
        ⟨⟨false,175⟩,⟨false,272⟩⟩, ⟨⟨true,81⟩,⟨false,17⟩⟩], [
        ⟨⟨false,2000908251733⟩,⟨false,2001428774816⟩⟩,
        ⟨⟨true,183701229497⟩,⟨true,183519562593⟩⟩,
        ⟨⟨false,17368245090⟩,⟨false,17398442508⟩⟩, ⟨⟨true,1693230788⟩,⟨true,1688994979⟩⟩,
        ⟨⟨false,168070904⟩,⟨false,168625879⟩⟩, ⟨⟨true,17119273⟩,⟨true,17048882⟩⟩,
        ⟨⟨false,1757132⟩,⟨false,1765953⟩⟩, ⟨⟨true,184618⟩,⟨true,183471⟩⟩,
        ⟨⟨false,19334⟩,⟨false,19545⟩⟩, ⟨⟨true,2127⟩,⟨true,2016⟩⟩,
        ⟨⟨false,176⟩,⟨false,273⟩⟩, ⟨⟨true,81⟩,⟨false,17⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2541515391047⟩,⟨false,2542121972278⟩⟩, [
        ⟨⟨false,2532257921640⟩,⟨false,2532872236962⟩⟩,
        ⟨⟨true,207553827897⟩,⟨true,207331865770⟩⟩,
        ⟨⟨false,18447589200⟩,⟨false,18481532683⟩⟩, ⟨⟨true,1741485256⟩,⟨true,1736976429⟩⟩,
        ⟨⟨false,170006109⟩,⟨false,170578691⟩⟩, ⟨⟨true,17171641⟩,⟨true,17100224⟩⟩,
        ⟨⟨false,1754834⟩,⟨false,1763737⟩⟩, ⟨⟨true,183995⟩,⟨true,182808⟩⟩,
        ⟨⟨false,19224⟩,⟨false,19484⟩⟩, ⟨⟨true,2145⟩,⟨true,1989⟩⟩,
        ⟨⟨false,159⟩,⟨false,304⟩⟩, ⟨⟨true,113⟩,⟨false,33⟩⟩], [
        ⟨⟨false,2541515391047⟩,⟨false,2542121972278⟩⟩,
        ⟨⟨true,208425612478⟩,⟨true,208203602684⟩⟩,
        ⟨⟨false,18532916831⟩,⟨false,18566937924⟩⟩, ⟨⟨true,1750083758⟩,⟨true,1745559783⟩⟩,
        ⟨⟨false,170887011⟩,⟨false,171461923⟩⟩, ⟨⟨true,17263767⟩,⟨true,17192018⟩⟩,
        ⟨⟨false,1764519⟩,⟨false,1773460⟩⟩, ⟨⟨true,185035⟩,⟨true,183837⟩⟩,
        ⟨⟨false,19334⟩,⟨false,19593⟩⟩, ⟨⟨true,2159⟩,⟨true,2000⟩⟩,
        ⟨⟨false,160⟩,⟨false,305⟩⟩, ⟨⟨true,113⟩,⟨false,33⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2890303185382⟩,⟨false,2890943475423⟩⟩, [
        ⟨⟨false,2880985703905⟩,⟨false,2881633920281⟩⟩,
        ⟨⟨true,213326853458⟩,⟨true,213080649533⟩⟩,
        ⟨⟨false,18566905613⟩,⟨false,18601846471⟩⟩, ⟨⟨true,1744263393⟩,⟨true,1739719228⟩⟩,
        ⟨⟨false,170072806⟩,⟨false,170646634⟩⟩, ⟨⟨true,17173386⟩,⟨true,17101886⟩⟩,
        ⟨⟨false,1754857⟩,⟨false,1763809⟩⟩, ⟨⟨true,184027⟩,⟨true,182792⟩⟩,
        ⟨⟨false,19208⟩,⟨false,19516⟩⟩, ⟨⟨true,2177⟩,⟨true,1973⟩⟩,
        ⟨⟨false,143⟩,⟨false,336⟩⟩, ⟨⟨true,145⟩,⟨false,49⟩⟩], [
        ⟨⟨false,2890303185382⟩,⟨false,2890943475423⟩⟩,
        ⟨⟨true,214200019849⟩,⟨true,213953765512⟩⟩,
        ⟨⟨false,18652266782⟩,⟨false,18687285503⟩⟩, ⟨⟨true,1752862750⟩,⟨true,1748303431⟩⟩,
        ⟨⟨false,170953728⟩,⟨false,171529889⟩⟩, ⟨⟨true,17265512⟩,⟨true,17193681⟩⟩,
        ⟨⟨false,1764542⟩,⟨false,1773532⟩⟩, ⟨⟨true,185067⟩,⟨true,183821⟩⟩,
        ⟨⟨false,19318⟩,⟨false,19625⟩⟩, ⟨⟨true,2191⟩,⟨true,1984⟩⟩,
        ⟨⟨false,144⟩,⟨false,337⟩⟩, ⟨⟨true,145⟩,⟨false,49⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,3108715076506⟩,⟨false,3109377315205⟩⟩, [
        ⟨⟨false,3099371706497⟩,⟨false,3100042001805⟩⟩,
        ⟨⟨true,210529300221⟩,⟨true,210268208509⟩⟩,
        ⟨⟨false,18618338352⟩,⟨false,18653695074⟩⟩, ⟨⟨true,1743183146⟩,⟨true,1738625729⟩⟩,
        ⟨⟨false,170097176⟩,⟨false,170671464⟩⟩, ⟨⟨true,17172828⟩,⟨true,17101272⟩⟩,
        ⟨⟨false,1754852⟩,⟨false,1763852⟩⟩, ⟨⟨true,184043⟩,⟨true,182760⟩⟩,
        ⟨⟨false,19192⟩,⟨false,19548⟩⟩, ⟨⟨true,2193⟩,⟨true,1941⟩⟩,
        ⟨⟨false,127⟩,⟨false,368⟩⟩, ⟨⟨true,161⟩,⟨false,81⟩⟩], [
        ⟨⟨false,3108715076506⟩,⟨false,3109377315205⟩⟩,
        ⟨⟨true,211401921424⟩,⟨true,211140782672⟩⟩,
        ⟨⟨false,18703711791⟩,⟨false,18739146436⟩⟩, ⟨⟨true,1751782217⟩,⟨true,1747209641⟩⟩,
        ⟨⟨false,170978104⟩,⟨false,171554725⟩⟩, ⟨⟨true,17264954⟩,⟨true,17193067⟩⟩,
        ⟨⟨false,1764537⟩,⟨false,1773575⟩⟩, ⟨⟨true,185083⟩,⟨true,183789⟩⟩,
        ⟨⟨false,19302⟩,⟨false,19657⟩⟩, ⟨⟨true,2207⟩,⟨true,1952⟩⟩,
        ⟨⟨false,128⟩,⟨false,369⟩⟩, ⟨⟨true,161⟩,⟨false,81⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩,
        ⟨⟨true,144⟩,⟨false,96⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,3241461924213⟩,⟨false,3242148365476⟩⟩, [
        ⟨⟨false,3231994351692⟩,⟨false,3232689178852⟩⟩,
        ⟨⟨true,204911335209⟩,⟨true,204640863110⟩⟩,
        ⟨⟨false,18865921161⟩,⟨false,18901995957⟩⟩, ⟨⟨true,1731869553⟩,⟨true,1727262749⟩⟩,
        ⟨⟨false,170631006⟩,⟨false,171208607⟩⟩, ⟨⟨true,17146946⟩,⟨true,17075147⟩⟩,
        ⟨⟨false,1756116⟩,⟨false,1765173⟩⟩, ⟨⟨true,184001⟩,⟨true,182670⟩⟩,
        ⟨⟨false,19176⟩,⟨false,19580⟩⟩, ⟨⟨true,2209⟩,⟨true,1909⟩⟩,
        ⟨⟨false,111⟩,⟨false,400⟩⟩, ⟨⟨true,177⟩,⟨false,113⟩⟩], [
        ⟨⟨false,3241461924213⟩,⟨false,3242148365476⟩⟩,
        ⟨⟨true,205778279751⟩,⟨true,205507769164⟩⟩,
        ⟨⟨false,18951562581⟩,⟨false,18987715147⟩⟩, ⟨⟨true,1740455635⟩,⟨true,1735833632⟩⟩,
        ⟨⟨false,171512578⟩,⟨false,172092516⟩⟩, ⟨⟨true,17239043⟩,⟨true,17166912⟩⟩,
        ⟨⟨false,1765803⟩,⟨false,1774898⟩⟩, ⟨⟨true,185041⟩,⟨true,183699⟩⟩,
        ⟨⟨false,19286⟩,⟨false,19689⟩⟩, ⟨⟨true,2223⟩,⟨true,1920⟩⟩,
        ⟨⟨false,112⟩,⟨false,401⟩⟩, ⟨⟨true,177⟩,⟨false,113⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩,
        ⟨⟨true,160⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,3319772727768⟩,⟨false,3320479962065⟩⟩, [
        ⟨⟨false,3310098705905⟩,⟨false,3310814642678⟩⟩,
        ⟨⟨true,199280663447⟩,⟨true,199004170762⟩⟩,
        ⟨⟨false,19277535630⟩,⟨false,19314397302⟩⟩, ⟨⟨true,1701363674⟩,⟨true,1696675966⟩⟩,
        ⟨⟨false,172921722⟩,⟨false,173507519⟩⟩, ⟨⟨true,16972787⟩,⟨true,16900151⟩⟩,
        ⟨⟨false,1769498⟩,⟨false,1778666⟩⟩, ⟨⟨true,182983⟩,⟨true,181597⟩⟩,
        ⟨⟨false,19235⟩,⟨false,19687⟩⟩, ⟨⟨true,2224⟩,⟨true,1876⟩⟩, ⟨⟨false,95⟩,⟨false,432⟩⟩,
        ⟨⟨true,193⟩,⟨false,145⟩⟩], [
        ⟨⟨false,3319772727768⟩,⟨false,3320479962065⟩⟩,
        ⟨⟨true,200132308314⟩,⟨true,199855786497⟩⟩,
        ⟨⟨false,19364326133⟩,⟨false,19401265585⟩⟩, ⟨⟨true,1709862369⟩,⟨true,1705159396⟩⟩,
        ⟨⟨false,173810018⟩,⟨false,174398163⟩⟩, ⟨⟨true,17064359⟩,⟨true,16991392⟩⟩,
        ⟨⟨false,1779226⟩,⟨false,1788434⟩⟩, ⟨⟨true,184020⟩,⟨true,182623⟩⟩,
        ⟨⟨false,19345⟩,⟨false,19796⟩⟩, ⟨⟨true,2238⟩,⟨true,1887⟩⟩, ⟨⟨false,96⟩,⟨false,433⟩⟩,
        ⟨⟨true,193⟩,⟨false,145⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩, ⟨⟨true,176⟩,⟨false,160⟩⟩,
        ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,3364613039108⟩,⟨false,3365335971490⟩⟩, [
        ⟨⟨false,3354704443987⟩,⟨false,3355436305426⟩⟩,
        ⟨⟨true,194731003852⟩,⟨true,194450608659⟩⟩,
        ⟨⟨false,19744844742⟩,⟨false,19782402706⟩⟩, ⟨⟨true,1653025005⟩,⟨true,1648237434⟩⟩,
        ⟨⟨false,177956813⟩,⟨false,178555736⟩⟩, ⟨⟨true,16444784⟩,⟨true,16370395⟩⟩,
        ⟨⟨false,1825219⟩,⟨false,1834639⟩⟩, ⟨⟨true,177083⟩,⟨true,175623⟩⟩,
        ⟨⟨false,19845⟩,⟨false,20348⟩⟩, ⟨⟨true,2179⟩,⟨true,1782⟩⟩, ⟨⟨false,80⟩,⟨false,465⟩⟩,
        ⟨⟨true,209⟩,⟨false,177⟩⟩], [
        ⟨⟨false,3364613039108⟩,⟨false,3365335971490⟩⟩,
        ⟨⟨true,195558384693⟩,⟨true,195277967374⟩⟩,
        ⟨⟨false,19834162744⟩,⟨false,19871799126⟩⟩, ⟨⟨true,1661258609⟩,⟨true,1656455590⟩⟩,
        ⟨⟨false,178873094⟩,⟨false,179474403⟩⟩, ⟨⟨true,16533384⟩,⟨true,16458658⟩⟩,
        ⟨⟨false,1835266⟩,⟨false,1844727⟩⟩, ⟨⟨true,178086⟩,⟨true,176618⟩⟩,
        ⟨⟨false,19957⟩,⟨false,20460⟩⟩, ⟨⟨true,2192⟩,⟨true,1792⟩⟩, ⟨⟨false,81⟩,⟨false,466⟩⟩,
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
    ⟨true, ⟨⟨false,3202238924252⟩,⟨false,3203614742634⟩⟩, [
        ⟨⟨false,3184158027555⟩,⟨false,3185540136511⟩⟩,
        ⟨⟨true,337998666212⟩,⟨true,337634930835⟩⟩,
        ⟨⟨false,36019078118⟩,⟨false,36082647899⟩⟩, ⟨⟨true,3874717304⟩,⟨true,3865066280⟩⟩,
        ⟨⟨false,417075224⟩,⟨false,418440678⟩⟩, ⟨⟨true,45432289⟩,⟨true,45246930⟩⟩,
        ⟨⟨false,4933531⟩,⟨false,4958051⟩⟩, ⟨⟨true,543696⟩,⟨true,540486⟩⟩,
        ⟨⟨false,59462⟩,⟨false,59908⟩⟩, ⟨⟨true,6644⟩,⟨true,6557⟩⟩,
        ⟨⟨false,706⟩,⟨false,760⟩⟩, ⟨⟨true,106⟩,⟨true,56⟩⟩], [
        ⟨⟨false,3202238924252⟩,⟨false,3203614742634⟩⟩,
        ⟨⟨true,339939662631⟩,⟨true,339575182026⟩⟩,
        ⟨⟨false,36228455145⟩,⟨false,36292267471⟩⟩, ⟨⟨true,3897477424⟩,⟨true,3887781526⟩⟩,
        ⟨⟨false,419552084⟩,⟨false,420924559⟩⟩, ⟨⟨true,45704668⟩,⟨true,45518296⟩⟩,
        ⟨⟨false,4963393⟩,⟨false,4988058⟩⟩, ⟨⟨true,547016⟩,⟨true,543788⟩⟩,
        ⟨⟨false,59826⟩,⟨false,60275⟩⟩, ⟨⟨true,6686⟩,⟨true,6595⟩⟩,
        ⟨⟨false,710⟩,⟨false,766⟩⟩, ⟨⟨true,107⟩,⟨true,57⟩⟩, ⟨⟨true,13⟩,⟨false,37⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,4867937805181⟩,⟨false,4869910839805⟩⟩, [
        ⟨⟨false,4844871276198⟩,⟨false,4846853883307⟩⟩,
        ⟨⟨true,465900577580⟩,⟨true,465376497173⟩⟩,
        ⟨⟨false,45960388951⟩,⟨false,46046113604⟩⟩, ⟨⟨true,4659499742⟩,⟨true,4647282321⟩⟩,
        ⟨⟨false,479254400⟩,⟨false,480894245⟩⟩, ⟨⟨true,50449719⟩,⟨true,50236272⟩⟩,
        ⟨⟨false,5337312⟩,⟨false,5364665⟩⟩, ⟨⟨true,576923⟩,⟨true,573406⟩⟩,
        ⟨⟨false,62149⟩,⟨false,62659⟩⟩, ⟨⟨true,6897⟩,⟨true,6756⟩⟩,
        ⟨⟨false,703⟩,⟨false,805⟩⟩, ⟨⟨true,138⟩,⟨true,40⟩⟩], [
        ⟨⟨false,4867937805181⟩,⟨false,4869910839805⟩⟩,
        ⟨⟨true,468234028014⟩,⟨true,467709045299⟩⟩,
        ⟨⟨false,46200950959⟩,⟨false,46286965909⟩⟩, ⟨⟨true,4684769109⟩,⟨true,4672499973⟩⟩,
        ⟨⟨false,481933794⟩,⟨false,483581471⟩⟩, ⟨⟨true,50738712⟩,⟨true,50524155⟩⟩,
        ⟨⟨false,5368534⟩,⟨false,5396036⟩⟩, ⟨⟨true,580354⟩,⟨true,576821⟩⟩,
        ⟨⟨false,62522⟩,⟨false,63036⟩⟩, ⟨⟨true,6939⟩,⟨true,6797⟩⟩,
        ⟨⟨false,707⟩,⟨false,811⟩⟩, ⟨⟨true,139⟩,⟨true,41⟩⟩, ⟨⟨true,29⟩,⟨false,69⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,5706022379161⟩,⟨false,5708236928730⟩⟩, [
        ⟨⟨false,5681978009097⟩,⟨false,5684203305566⟩⟩,
        ⟨⟨true,505754294884⟩,⟨true,505160618904⟩⟩,
        ⟨⟨false,47910328735⟩,⟨false,48002651364⟩⟩, ⟨⟨true,4758180491⟩,⟨true,4745454066⟩⟩,
        ⟨⟨false,484311025⟩,⟨false,485987078⟩⟩, ⟨⟨true,50717686⟩,⟨true,50501738⟩⟩,
        ⟨⟨false,5351458⟩,⟨false,5379008⟩⟩, ⟨⟨true,577721⟩,⟨true,574150⟩⟩,
        ⟨⟨false,62169⟩,⟨false,62727⟩⟩, ⟨⟨true,6929⟩,⟨true,6740⟩⟩,
        ⟨⟨false,687⟩,⟨false,837⟩⟩, ⟨⟨true,170⟩,⟨true,24⟩⟩], [
        ⟨⟨false,5706022379161⟩,⟨false,5708236928730⟩⟩,
        ⟨⟨true,508137007708⟩,⟨true,507542397461⟩⟩,
        ⟨⟨false,48153426544⟩,⟨false,48246046149⟩⟩, ⟨⟨true,4783583629⟩,⟨true,4770804855⟩⟩,
        ⟨⟨false,486997523⟩,⟨false,488681457⟩⟩, ⟨⟨true,51007064⟩,⟨true,50790005⟩⟩,
        ⟨⟨false,5382702⟩,⟨false,5410397⟩⟩, ⟨⟨true,581152⟩,⟨true,577566⟩⟩,
        ⟨⟨false,62542⟩,⟨false,63104⟩⟩, ⟨⟨true,6971⟩,⟨true,6781⟩⟩,
        ⟨⟨false,691⟩,⟨false,843⟩⟩, ⟨⟨true,171⟩,⟨true,25⟩⟩, ⟨⟨true,45⟩,⟨false,101⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,6113897957269⟩,⟨false,6116201649424⟩⟩, [
        ⟨⟨false,6089773498446⟩,⟨false,6092088111357⟩⟩,
        ⟨⟨true,513066489512⟩,⟨true,512442683760⟩⟩,
        ⟨⟨false,48069653343⟩,⟨false,48163285371⟩⟩, ⟨⟨true,4762055106⟩,⟨true,4749279945⟩⟩,
        ⟨⟨false,484407799⟩,⟨false,486085627⟩⟩, ⟨⟨true,50720298⟩,⟨true,50504252⟩⟩,
        ⟨⟨false,5351505⟩,⟨false,5379105⟩⟩, ⟨⟨true,577753⟩,⟨true,574134⟩⟩,
        ⟨⟨false,62153⟩,⟨false,62759⟩⟩, ⟨⟨true,6961⟩,⟨true,6724⟩⟩,
        ⟨⟨false,671⟩,⟨false,869⟩⟩, ⟨⟨true,202⟩,⟨true,8⟩⟩], [
        ⟨⟨false,6113897957269⟩,⟨false,6116201649424⟩⟩,
        ⟨⟨true,515451130450⟩,⟨true,514826385065⟩⟩,
        ⟨⟨false,48312799794⟩,⟨false,48406729190⟩⟩, ⟨⟨true,4787459533⟩,⟨true,4774632007⟩⟩,
        ⟨⟨false,487094330⟩,⟨false,488780041⟩⟩, ⟨⟨true,51009676⟩,⟨true,50792520⟩⟩,
        ⟨⟨false,5382749⟩,⟨false,5410494⟩⟩, ⟨⟨true,581184⟩,⟨true,577550⟩⟩,
        ⟨⟨false,62526⟩,⟨false,63136⟩⟩, ⟨⟨true,7003⟩,⟨true,6765⟩⟩,
        ⟨⟨false,675⟩,⟨false,875⟩⟩, ⟨⟨true,203⟩,⟨true,9⟩⟩, ⟨⟨true,61⟩,⟨false,133⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,6305897254572⟩,⟨false,6308244122229⟩⟩, [
        ⟨⟨false,6281751775620⟩,⟨false,6284109670434⟩⟩,
        ⟨⟨true,510760106795⟩,⟨true,510123034679⟩⟩,
        ⟨⟨false,48111420018⟩,⟨false,48205376558⟩⟩, ⟨⟨true,4761183537⟩,⟨true,4748398268⟩⟩,
        ⟨⟨false,484427435⟩,⟨false,486105621⟩⟩, ⟨⟨true,50719852⟩,⟨true,50503754⟩⟩,
        ⟨⟨false,5351496⟩,⟨false,5379145⟩⟩, ⟨⟨true,577770⟩,⟨true,574103⟩⟩,
        ⟨⟨false,62137⟩,⟨false,62791⟩⟩, ⟨⟨true,6978⟩,⟨true,6693⟩⟩,
        ⟨⟨false,655⟩,⟨false,901⟩⟩, ⟨⟨true,219⟩,⟨false,23⟩⟩], [
        ⟨⟨false,6305897254572⟩,⟨false,6308244122229⟩⟩,
        ⟨⟨true,513144308105⟩,⟨true,512506298880⟩⟩,
        ⟨⟨false,48354576378⟩,⟨false,48448830286⟩⟩, ⟨⟨true,4786587732⟩,⟨true,4773750091⟩⟩,
        ⟨⟨false,487113971⟩,⟨false,488800040⟩⟩, ⟨⟨true,51009230⟩,⟨true,50792022⟩⟩,
        ⟨⟨false,5382740⟩,⟨false,5410534⟩⟩, ⟨⟨true,581201⟩,⟨true,577519⟩⟩,
        ⟨⟨false,62510⟩,⟨false,63168⟩⟩, ⟨⟨true,7020⟩,⟨true,6734⟩⟩,
        ⟨⟨false,659⟩,⟨false,907⟩⟩, ⟨⟨true,220⟩,⟨false,22⟩⟩, ⟨⟨true,77⟩,⟨false,165⟩⟩,
        ⟨⟨true,145⟩,⟨false,95⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,6393314829909⟩,⟨false,6395690481003⟩⟩, [
        ⟨⟨false,6369087981915⟩,⟨false,6371474873009⟩⟩,
        ⟨⟨true,507072351647⟩,⟨true,506429252825⟩⟩,
        ⟨⟨false,48273621657⟩,⟨false,48368049599⟩⟩, ⟨⟨true,4753770540⟩,⟨true,4740955346⟩⟩,
        ⟨⟨false,484777987⟩,⟨false,486458179⟩⟩, ⟨⟨true,50702788⟩,⟨true,50486533⟩⟩,
        ⟨⟨false,5352323⟩,⟨false,5380030⟩⟩, ⟨⟨true,577751⟩,⟨true,574035⟩⟩,
        ⟨⟨false,62121⟩,⟨false,62823⟩⟩, ⟨⟨true,6994⟩,⟨true,6661⟩⟩,
        ⟨⟨false,639⟩,⟨false,933⟩⟩, ⟨⟨true,235⟩,⟨false,55⟩⟩], [
        ⟨⟨false,6393314829909⟩,⟨false,6395690481003⟩⟩,
        ⟨⟨true,509452834594⟩,⟨true,508808803155⟩⟩,
        ⟨⟨false,48516953948⟩,⟨false,48611679169⟩⟩, ⟨⟨true,4779166164⟩,⟨true,4766298588⟩⟩,
        ⟨⟨false,487464952⟩,⟨false,489153026⟩⟩, ⟨⟨true,50992146⟩,⟨true,50774777⟩⟩,
        ⟨⟨false,5383570⟩,⟨false,5411421⟩⟩, ⟨⟨true,581182⟩,⟨true,577451⟩⟩,
        ⟨⟨false,62494⟩,⟨false,63200⟩⟩, ⟨⟨true,7036⟩,⟨true,6702⟩⟩,
        ⟨⟨false,643⟩,⟨false,939⟩⟩, ⟨⟨true,236⟩,⟨false,54⟩⟩, ⟨⟨true,93⟩,⟨false,197⟩⟩,
        ⟨⟨true,161⟩,⟨false,127⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,6431813509159⟩,⟨false,6434205929271⟩⟩, [
        ⟨⟨false,6407483453765⟩,⟨false,6409887260641⟩⟩,
        ⟨⟨true,504281098809⟩,⟨true,503635143597⟩⟩,
        ⟨⟨false,48479403948⟩,⟨false,48574218694⟩⟩, ⟨⟨true,4738383985⟩,⟨true,4725528235⟩⟩,
        ⟨⟨false,485944372⟩,⟨false,487628469⟩⟩, ⟨⟨true,50613222⟩,⟨true,50396553⟩⟩,
        ⟨⟨false,5359269⟩,⟨false,5387054⟩⟩, ⟨⟨true,577227⟩,⟨true,573459⟩⟩,
        ⟨⟨false,62140⟩,⟨false,62890⟩⟩, ⟨⟨true,7010⟩,⟨true,6629⟩⟩,
        ⟨⟨false,623⟩,⟨false,965⟩⟩, ⟨⟨true,251⟩,⟨false,87⟩⟩], [
        ⟨⟨false,6431813509159⟩,⟨false,6434205929271⟩⟩,
        ⟨⟨true,506653865001⟩,⟨true,506006981394⟩⟩,
        ⟨⟨false,48723321220⟩,⟨false,48818433366⟩⟩, ⟨⟨true,4763734671⟩,⟨true,4750826503⟩⟩,
        ⟨⟨false,488634829⟩,⟨false,490326814⟩⟩, ⟨⟨true,50902304⟩,⟨true,50684523⟩⟩,
        ⟨⟨false,5390536⟩,⟨false,5418467⟩⟩, ⟨⟨true,580656⟩,⟨true,576872⟩⟩,
        ⟨⟨false,62513⟩,⟨false,63267⟩⟩, ⟨⟨true,7052⟩,⟨true,6670⟩⟩,
        ⟨⟨false,627⟩,⟨false,971⟩⟩, ⟨⟨true,252⟩,⟨false,86⟩⟩, ⟨⟨true,109⟩,⟨false,229⟩⟩,
        ⟨⟨true,177⟩,⟨false,159⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,6448213392420⟩,⟨false,6450614730906⟩⟩, [
        ⟨⟨false,6423795143332⟩,⟨false,6426207940246⟩⟩,
        ⟨⟨true,502594137184⟩,⟨true,501946613296⟩⟩,
        ⟨⟨false,48655104221⟩,⟨false,48750173273⟩⟩, ⟨⟨true,4719953924⟩,⟨true,4707060482⟩⟩,
        ⟨⟨false,487891440⟩,⟨false,489580605⟩⟩, ⟨⟨true,50406078⟩,⟨true,50188741⟩⟩,
        ⟨⟨false,5381439⟩,⟨false,5409347⟩⟩, ⟨⟨true,574858⟩,⟨true,571032⟩⟩,
        ⟨⟨false,62376⟩,⟨false,63174⟩⟩, ⟨⟨true,7006⟩,⟨true,6577⟩⟩,
        ⟨⟨false,607⟩,⟨false,997⟩⟩, ⟨⟨true,267⟩,⟨false,119⟩⟩], [
        ⟨⟨false,6448213392420⟩,⟨false,6450614730906⟩⟩,
        ⟨⟨true,504957651430⟩,⟨true,504309202171⟩⟩,
        ⟨⟨false,48899998892⟩,⟨false,48995365714⟩⟩, ⟨⟨true,4745200611⟩,⟨true,4732254668⟩⟩,
        ⟨⟨false,490593038⟩,⟨false,492290108⟩⟩, ⟨⟨true,50693957⟩,⟨true,50475507⟩⟩,
        ⟨⟨false,5412836⟩,⟨false,5440891⟩⟩, ⟨⟨true,578271⟩,⟨true,574432⟩⟩,
        ⟨⟨false,62749⟩,⟨false,63554⟩⟩, ⟨⟨true,7048⟩,⟨true,6618⟩⟩,
        ⟨⟨false,611⟩,⟨false,1003⟩⟩, ⟨⟨true,268⟩,⟨false,118⟩⟩, ⟨⟨true,125⟩,⟨false,261⟩⟩,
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
        (hz : (⟨⟨false,845778175212⟩,⟨false,856350402402⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 2 bands d0 d1 θ :=
    enclose (p := 2) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,845778175212⟩,⟨false,856350402402⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA112) (ab := accB112)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z92B0
