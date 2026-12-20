import Discharge.CalEarly.P2Z102D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z102B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P2Z102D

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

private def midA : Iv := ⟨⟨false,14961136519793⟩,⟨false,14963217122140⟩⟩
private def halfA : Iv := ⟨⟨false,3802899074891⟩,⟨false,3802947360211⟩⟩
private def midB : Iv := ⟨⟨false,22782152792194⟩,⟨false,22784350070573⟩⟩
private def halfB : Iv := ⟨⟨false,4018117197505⟩,⟨false,4018185588228⟩⟩
private def midDiff : Iv := ⟨⟨true,7821132948436⟩,⟨true,7821016272398⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3895574906338⟩,⟨true,3895509035987⟩⟩,
    ⟨⟨false,129460310119⟩,⟨false,129460747906⟩⟩, ⟨⟨false,831385638⟩,⟨false,831483836⟩⟩,
    ⟨⟨true,15586356⟩,⟨true,15585315⟩⟩, ⟨⟨true,781812⟩,⟨true,781743⟩⟩,
    ⟨⟨false,14770⟩,⟨false,14776⟩⟩, ⟨⟨false,826⟩,⟨false,830⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3895511807147⟩,⟨false,3895572167539⟩⟩,
    ⟨⟨false,132092300545⟩,⟨false,132093305173⟩⟩, ⟨⟨false,1184083420⟩,⟨false,1184181404⟩⟩,
    ⟨⟨true,13608925⟩,⟨true,13608774⟩⟩, ⟨⟨true,1052010⟩,⟨true,1051909⟩⟩,
    ⟨⟨false,10858⟩,⟨false,10863⟩⟩, ⟨⟨false,1373⟩,⟨false,1377⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1193493301887⟩,⟨false,1193835368438⟩⟩, [
        ⟨⟨false,1187079971082⟩,⟨false,1187426477285⟩⟩,
        ⟨⟨true,122879980336⟩,⟨true,122764189174⟩⟩,
        ⟨⟨false,12776403754⟩,⟨false,12797337937⟩⟩, ⟨⟨true,1341042387⟩,⟨true,1337861194⟩⟩,
        ⟨⟨false,140923468⟩,⟨false,141368990⟩⟩, ⟨⟨true,14988097⟩,⟨true,14928512⟩⟩,
        ⟨⟨false,1589972⟩,⟨false,1597732⟩⟩, ⟨⟨true,171211⟩,⟨true,170196⟩⟩,
        ⟨⟨false,18292⟩,⟨false,18450⟩⟩, ⟨⟨true,2018⟩,⟨true,1955⟩⟩,
        ⟨⟨false,190⟩,⟨false,239⟩⟩, ⟨⟨true,49⟩,⟨false,1⟩⟩], [
        ⟨⟨false,1193493301887⟩,⟨false,1193835368438⟩⟩,
        ⟨⟨true,123551596820⟩,⟨true,123435770525⟩⟩,
        ⟨⟨false,12847146764⟩,⟨false,12868140271⟩⟩, ⟨⟨true,1348549154⟩,⟨true,1345355474⟩⟩,
        ⟨⟨false,141721680⟩,⟨false,142169233⟩⟩, ⟨⟨true,15073849⟩,⟨true,15013965⟩⟩,
        ⟨⟨false,1599163⟩,⟨false,1606967⟩⟩, ⟨⟨true,172210⟩,⟨true,171188⟩⟩,
        ⟨⟨false,18401⟩,⟨false,18558⟩⟩, ⟨⟨true,2029⟩,⟨true,1967⟩⟩,
        ⟨⟨false,191⟩,⟨false,240⟩⟩, ⟨⟨true,49⟩,⟨false,1⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,2009701844602⟩,⟨false,2010225805090⟩⟩, [
        ⟨⟨false,2000986249679⟩,⟨false,2001517138312⟩⟩,
        ⟨⟨true,183699424117⟩,⟨true,183514636745⟩⟩,
        ⟨⟨false,17366768104⟩,⟨false,17397451696⟩⟩, ⟨⟨true,1693070672⟩,⟨true,1688770112⟩⟩,
        ⟨⟨false,168042297⟩,⟨false,168605365⟩⟩, ⟨⟨true,17116909⟩,⟨true,17045530⟩⟩,
        ⟨⟨false,1756760⟩,⟨false,1765694⟩⟩, ⟨⟨true,184593⟩,⟨true,183430⟩⟩,
        ⟨⟨false,19330⟩,⟨false,19545⟩⟩, ⟨⟨true,2127⟩,⟨true,2015⟩⟩,
        ⟨⟨false,176⟩,⟨false,273⟩⟩, ⟨⟨true,81⟩,⟨false,17⟩⟩], [
        ⟨⟨false,2009701844602⟩,⟨false,2010225805090⟩⟩,
        ⟨⟨true,184547040684⟩,⟨true,184362217623⟩⟩,
        ⟨⟨false,17451112967⟩,⟨false,17481871627⟩⟩, ⟨⟨true,1701641822⟩,⟨true,1697326251⟩⟩,
        ⟨⟨false,168924173⟩,⟨false,169489582⟩⟩, ⟨⟨true,17209342⟩,⟨true,17137629⟩⟩,
        ⟨⟨false,1766482⟩,⟨false,1775464⟩⟩, ⟨⟨true,185635⟩,⟨true,184465⟩⟩,
        ⟨⟨false,19445⟩,⟨false,19655⟩⟩, ⟨⟨true,2139⟩,⟨true,2027⟩⟩,
        ⟨⟨false,177⟩,⟨false,275⟩⟩, ⟨⟨true,81⟩,⟨false,17⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2551485122162⟩,⟨false,2552095598170⟩⟩, [
        ⟨⟨false,2542184604448⟩,⟨false,2542803063954⟩⟩,
        ⟨⟨true,208453608570⟩,⟨true,208227776288⟩⟩,
        ⟨⟨false,18532907910⟩,⟨false,18567476971⟩⟩, ⟨⟨true,1750003742⟩,⟨true,1745410663⟩⟩,
        ⟨⟨false,170862391⟩,⟨false,171445674⟩⟩, ⟨⟨true,17261633⟩,⟨true,17188881⟩⟩,
        ⟨⟨false,1764157⟩,⟨false,1773215⟩⟩, ⟨⟨true,185011⟩,⟨true,183797⟩⟩,
        ⟨⟨false,19330⟩,⟨false,19593⟩⟩, ⟨⟨true,2159⟩,⟨true,1999⟩⟩,
        ⟨⟨false,160⟩,⟨false,305⟩⟩, ⟨⟨true,113⟩,⟨false,33⟩⟩], [
        ⟨⟨false,2551485122162⟩,⟨false,2552095598170⟩⟩,
        ⟨⟨true,209329638164⟩,⟨true,209103766876⟩⟩,
        ⟨⟨false,18618667274⟩,⟨false,18653314457⟩⟩, ⟨⟨true,1758647118⟩,⟨true,1754038709⟩⟩,
        ⟨⟨false,171747985⟩,⟨false,172333639⟩⟩, ⟨⟨true,17354262⟩,⟨true,17281178⟩⟩,
        ⟨⟨false,1773892⟩,⟨false,1782994⟩⟩, ⟨⟨true,186053⟩,⟨true,184832⟩⟩,
        ⟨⟨false,19445⟩,⟨false,19703⟩⟩, ⟨⟨true,2171⟩,⟨true,2011⟩⟩,
        ⟨⟨false,161⟩,⟨false,307⟩⟩, ⟨⟨true,113⟩,⟨false,33⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2900539691512⟩,⟨false,2901184064955⟩⟩, [
        ⟨⟨false,2891179076703⟩,⟨false,2891831632247⟩⟩,
        ⟨⟨true,214233385752⟩,⟨true,213982900660⟩⟩,
        ⟨⟨false,18652380965⟩,⟨false,18687961451⟩⟩, ⟨⟨true,1752786380⟩,⟨true,1748157517⟩⟩,
        ⟨⟨false,170929195⟩,⟨false,171513739⟩⟩, ⟨⟨true,17263380⟩,⟨true,17190548⟩⟩,
        ⟨⟨false,1764180⟩,⟨false,1773287⟩⟩, ⟨⟨true,185043⟩,⟨true,183781⟩⟩,
        ⟨⟨false,19314⟩,⟨false,19625⟩⟩, ⟨⟨true,2191⟩,⟨true,1983⟩⟩,
        ⟨⟨false,144⟩,⟨false,337⟩⟩, ⟨⟨true,145⟩,⟨false,49⟩⟩], [
        ⟨⟨false,2900539691512⟩,⟨false,2901184064955⟩⟩,
        ⟨⟨true,215110799263⟩,⟨true,214860272478⟩⟩,
        ⟨⟨false,18738173926⟩,⟨false,18773832785⟩⟩, ⟨⟨true,1761430613⟩,⟨true,1756786412⟩⟩,
        ⟨⟨false,171814812⟩,⟨false,172401725⟩⟩, ⟨⟨true,17356010⟩,⟨true,17282846⟩⟩,
        ⟨⟨false,1773915⟩,⟨false,1783066⟩⟩, ⟨⟨true,186085⟩,⟨true,184816⟩⟩,
        ⟨⟨false,19429⟩,⟨false,19735⟩⟩, ⟨⟨true,2203⟩,⟨true,1995⟩⟩,
        ⟨⟨false,145⟩,⟨false,339⟩⟩, ⟨⟨true,145⟩,⟨false,49⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,3118807652554⟩,⟨false,3119474064612⟩⟩, [
        ⟨⟨false,3109421175995⟩,⟨false,3110095903401⟩⟩,
        ⟨⟨true,211438720621⟩,⟨true,211173114949⟩⟩,
        ⟨⟨false,18703754352⟩,⟨false,18739756346⟩⟩, ⟨⟨true,1751707467⟩,⟨true,1747065198⟩⟩,
        ⟨⟨false,170953534⟩,⟨false,171538542⟩⟩, ⟨⟨true,17262824⟩,⟨true,17189935⟩⟩,
        ⟨⟨false,1764175⟩,⟨false,1773330⟩⟩, ⟨⟨true,185059⟩,⟨true,183749⟩⟩,
        ⟨⟨false,19298⟩,⟨false,19657⟩⟩, ⟨⟨true,2207⟩,⟨true,1951⟩⟩,
        ⟨⟨false,128⟩,⟨false,369⟩⟩, ⟨⟨true,161⟩,⟨false,81⟩⟩], [
        ⟨⟨false,3118807652554⟩,⟨false,3119474064612⟩⟩,
        ⟨⟨true,212315589557⟩,⟨true,212049945590⟩⟩,
        ⟨⟨false,18789559571⟩,⟨false,18825639996⟩⟩, ⟨⟨true,1760351412⟩,⟨true,1755693799⟩⟩,
        ⟨⟨false,171839159⟩,⟨false,172426534⟩⟩, ⟨⟨true,17355453⟩,⟨true,17282232⟩⟩,
        ⟨⟨false,1773910⟩,⟨false,1783109⟩⟩, ⟨⟨true,186101⟩,⟨true,184784⟩⟩,
        ⟨⟨false,19413⟩,⟨false,19767⟩⟩, ⟨⟨true,2219⟩,⟨true,1963⟩⟩,
        ⟨⟨false,129⟩,⟨false,371⟩⟩, ⟨⟨true,161⟩,⟨false,81⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩,
        ⟨⟨true,144⟩,⟨false,96⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,3251276273807⟩,⟨false,3251966914438⟩⟩, [
        ⟨⟨false,3241765862059⟩,⟨false,3242465152814⟩⟩,
        ⟨⟨true,205832851853⟩,⟨true,205557739362⟩⟩,
        ⟨⟨false,18950791909⟩,⟨false,18987522823⟩⟩, ⟨⟨true,1740419218⟩,⟨true,1735726867⟩⟩,
        ⟨⟨false,171486153⟩,⟨false,172074517⟩⟩, ⟨⟨true,17237004⟩,⟨true,17163868⟩⟩,
        ⟨⟨false,1765435⟩,⟨false,1774649⟩⟩, ⟨⟨true,185018⟩,⟨true,183659⟩⟩,
        ⟨⟨false,19282⟩,⟨false,19689⟩⟩, ⟨⟨true,2223⟩,⟨true,1919⟩⟩,
        ⟨⟨false,112⟩,⟨false,401⟩⟩, ⟨⟨true,177⟩,⟨false,113⟩⟩], [
        ⟨⟨false,3251276273807⟩,⟨false,3251966914438⟩⟩,
        ⟨⟨true,206704056577⟩,⟨true,206428914456⟩⟩,
        ⟨⟨false,19036864509⟩,⟨false,19073673711⟩⟩, ⟨⟨true,1749050199⟩,⟨true,1744342472⟩⟩,
        ⟨⟨false,172372419⟩,⟨false,172963156⟩⟩, ⟨⟨true,17329601⟩,⟨true,17256134⟩⟩,
        ⟨⟨false,1775173⟩,⟨false,1784429⟩⟩, ⟨⟨true,186060⟩,⟨true,184694⟩⟩,
        ⟨⟨false,19397⟩,⟨false,19799⟩⟩, ⟨⟨true,2235⟩,⟨true,1931⟩⟩,
        ⟨⟨false,113⟩,⟨false,403⟩⟩, ⟨⟨true,177⟩,⟨false,113⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩,
        ⟨⟨true,160⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,3329309400514⟩,⟨false,3330020813744⟩⟩, [
        ⟨⟨false,3319593262885⟩,⟨false,3320313647847⟩⟩,
        ⟨⟨true,200222116589⟩,⟨true,199940919205⟩⟩,
        ⟨⟨false,19360951586⟩,⟨false,19398479059⟩⟩, ⟨⟨true,1710020889⟩,⟨true,1705246554⟩⟩,
        ⟨⟨false,173768824⟩,⟨false,174365484⟩⟩, ⟨⟨true,17063453⟩,⟨true,16989471⟩⟩,
        ⟨⟨false,1778771⟩,⟨false,1788099⟩⟩, ⟨⟨true,184001⟩,⟨true,182592⟩⟩,
        ⟨⟨false,19341⟩,⟨false,19796⟩⟩, ⟨⟨true,2238⟩,⟨true,1886⟩⟩, ⟨⟨false,96⟩,⟨false,433⟩⟩,
        ⟨⟨true,193⟩,⟨false,145⟩⟩], [
        ⟨⟨false,3329309400514⟩,⟨false,3330020813744⟩⟩,
        ⟨⟨true,201078075125⟩,⟨true,200796857652⟩⟩,
        ⟨⟨false,19448169270⟩,⟨false,19485775036⟩⟩, ⟨⟨true,1718564785⟩,⟨true,1713775011⟩⟩,
        ⟨⟨false,174661788⟩,⟨false,175260836⟩⟩, ⟨⟨true,17155528⟩,⟨true,17081215⟩⟩,
        ⟨⟨false,1788547⟩,⟨false,1797921⟩⟩, ⟨⟨true,185042⟩,⟨true,183622⟩⟩,
        ⟨⟨false,19456⟩,⟨false,19906⟩⟩, ⟨⟨true,2250⟩,⟨true,1898⟩⟩, ⟨⟨false,97⟩,⟨false,435⟩⟩,
        ⟨⟨true,193⟩,⟨false,145⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩, ⟨⟨true,176⟩,⟨false,160⟩⟩,
        ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,3373925121900⟩,⟨false,3374652189818⟩⟩, [
        ⟨⟨false,3363975564310⟩,⟨false,3364711834297⟩⟩,
        ⟨⟨true,195695085135⟩,⟨true,195409955422⟩⟩,
        ⟨⟨false,19825953162⟩,⟨false,19864183537⟩⟩, ⟨⟨true,1661919149⟩,⟨true,1657043890⟩⟩,
        ⟨⟨false,178779428⟩,⟨false,179389360⟩⟩, ⟨⟨true,16537997⟩,⟨true,16462246⟩⟩,
        ⟨⟨false,1834226⟩,⟨false,1843808⟩⟩, ⟨⟨true,178129⟩,⟨true,176647⟩⟩,
        ⟨⟨false,19947⟩,⟨false,20454⟩⟩, ⟨⟨true,2194⟩,⟨true,1793⟩⟩, ⟨⟨false,81⟩,⟨false,466⟩⟩,
        ⟨⟨true,209⟩,⟨false,177⟩⟩], [
        ⟨⟨false,3373925121900⟩,⟨false,3374652189818⟩⟩,
        ⟨⟨true,196526898053⟩,⟨true,196241755474⟩⟩,
        ⟨⟨false,19915686105⟩,⟨false,19953995410⟩⟩, ⟨⟨true,1670199233⟩,⟨true,1665308340⟩⟩,
        ⟨⟨false,179700241⟩,⟨false,180312604⟩⟩, ⟨⟨true,16627115⟩,⟨true,16551024⟩⟩,
        ⟨⟨false,1844319⟩,⟨false,1853949⟩⟩, ⟨⟨true,179138⟩,⟨true,177643⟩⟩,
        ⟨⟨false,20068⟩,⟨false,20567⟩⟩, ⟨⟨true,2205⟩,⟨true,1804⟩⟩, ⟨⟨false,82⟩,⟨false,468⟩⟩,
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
    ⟨true, ⟨⟨false,3221371042909⟩,⟨false,3222758417492⟩⟩, [
        ⟨⟨false,3203175615630⟩,⟨false,3204569323358⟩⟩,
        ⟨⟨true,340079061602⟩,⟨true,339712340259⟩⟩,
        ⟨⟨false,36247134832⟩,⟨false,36311228519⟩⟩, ⟨⟨true,3899953631⟩,⟨true,3890222325⟩⟩,
        ⟨⟨false,419862848⟩,⟨false,421239791⟩⟩, ⟨⟨true,45744126⟩,⟨true,45557189⟩⟩,
        ⟨⟨false,4968203⟩,⟨false,4992940⟩⟩, ⟨⟨true,547618⟩,⟨true,544376⟩⟩,
        ⟨⟨false,59901⟩,⟨false,60350⟩⟩, ⟨⟨true,6693⟩,⟨true,6606⟩⟩,
        ⟨⟨false,711⟩,⟨false,767⟩⟩, ⟨⟨true,108⟩,⟨true,57⟩⟩], [
        ⟨⟨false,3221371042909⟩,⟨false,3222758417492⟩⟩,
        ⟨⟨true,342032698463⟩,⟨true,341665225125⟩⟩,
        ⟨⟨false,36457911869⟩,⟨false,36522250162⟩⟩, ⟨⟨true,3922869951⟩,⟨true,3913093394⟩⟩,
        ⟨⟨false,422357119⟩,⟨false,423741143⟩⟩, ⟨⟨true,46018468⟩,⟨true,45830509⟩⟩,
        ⟨⟨false,4998288⟩,⟨false,5023165⟩⟩, ⟨⟨true,550959⟩,⟨true,547701⟩⟩,
        ⟨⟨false,60268⟩,⟨false,60719⟩⟩, ⟨⟨true,6734⟩,⟨true,6645⟩⟩,
        ⟨⟨false,717⟩,⟨false,771⟩⟩, ⟨⟨true,109⟩,⟨true,57⟩⟩, ⟨⟨true,13⟩,⟨false,37⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,4894269952133⟩,⟨false,4896258781447⟩⟩, [
        ⟨⟨false,4871065281542⟩,⟨false,4873063744373⟩⟩,
        ⟨⟨true,468560537597⟩,⟨true,468032415116⟩⟩,
        ⟨⟨false,46235496238⟩,⟨false,46321890771⟩⟩, ⟨⟨true,4688611987⟩,⟨true,4676297194⟩⟩,
        ⟨⟨false,482360982⟩,⟨false,484014171⟩⟩, ⟨⟨true,50788306⟩,⟨true,50573083⟩⟩,
        ⟨⟨false,5374214⟩,⟨false,5401793⟩⟩, ⟨⟨true,581033⟩,⟨true,577481⟩⟩,
        ⟨⟨false,62604⟩,⟨false,63116⟩⟩, ⟨⟨true,6946⟩,⟨true,6809⟩⟩,
        ⟨⟨false,708⟩,⟨false,812⟩⟩, ⟨⟨true,140⟩,⟨true,41⟩⟩], [
        ⟨⟨false,4894269952133⟩,⟨false,4896258781447⟩⟩,
        ⟨⟨true,470908566054⟩,⟨true,470379533369⟩⟩,
        ⟨⟨false,46477618314⟩,⟨false,46564305528⟩⟩, ⟨⟨true,4714050930⟩,⟨true,4701683992⟩⟩,
        ⟨⟨false,485058901⟩,⟨false,486719987⟩⟩, ⟨⟨true,51079351⟩,⟨true,50863017⟩⟩,
        ⟨⟨false,5405661⟩,⟨false,5433396⟩⟩, ⟨⟨true,584488⟩,⟨true,580922⟩⟩,
        ⟨⟨false,62978⟩,⟨false,63495⟩⟩, ⟨⟨true,6987⟩,⟨true,6848⟩⟩,
        ⟨⟨false,714⟩,⟨false,816⟩⟩, ⟨⟨true,141⟩,⟨true,41⟩⟩, ⟨⟨true,29⟩,⟨false,69⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,5734575871423⟩,⟨false,5736807651043⟩⟩, [
        ⟨⟨false,5710390266832⟩,⟨false,5712632859554⟩⟩,
        ⟨⟨true,508530373768⟩,⟨true,507932316417⟩⟩,
        ⟨⟨false,48191596019⟩,⟨false,48284620664⟩⟩, ⟨⟨true,4787628664⟩,⟨true,4774802345⟩⟩,
        ⟨⟨false,487435925⟩,⟨false,489125502⟩⟩, ⟨⟨true,51057305⟩,⟨true,50839567⟩⟩,
        ⟨⟨false,5388418⟩,⟨false,5416193⟩⟩, ⟨⟨true,581834⟩,⟨true,578228⟩⟩,
        ⟨⟨false,62624⟩,⟨false,63184⟩⟩, ⟨⟨true,6978⟩,⟨true,6793⟩⟩,
        ⟨⟨false,692⟩,⟨false,844⟩⟩, ⟨⟨true,172⟩,⟨true,25⟩⟩], [
        ⟨⟨false,5734575871423⟩,⟨false,5736807651043⟩⟩,
        ⟨⟨true,510927832151⟩,⟨true,510328832491⟩⟩,
        ⟨⟨false,48436263090⟩,⟨false,48529587128⟩⟩, ⟨⟨true,4813201889⟩,⟨true,4800322796⟩⟩,
        ⟨⟨false,490140973⟩,⟨false,491838500⟩⟩, ⟨⟨true,51348739⟩,⟨true,51129887⟩⟩,
        ⟨⟨false,5419885⟩,⟨false,5447817⟩⟩, ⟨⟨true,585291⟩,⟨true,581670⟩⟩,
        ⟨⟨false,62998⟩,⟨false,63563⟩⟩, ⟨⟨true,7019⟩,⟨true,6832⟩⟩,
        ⟨⟨false,698⟩,⟨false,848⟩⟩, ⟨⟨true,173⟩,⟨true,25⟩⟩, ⟨⟨true,45⟩,⟨false,101⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,6142842456001⟩,⟨false,6145163832454⟩⟩, [
        ⟨⟨false,6118576621709⟩,⟨false,6120908985805⟩⟩,
        ⟨⟨true,515853046225⟩,⟨true,515224767275⟩⟩,
        ⟨⟨false,48351199766⟩,⟨false,48445537825⟩⟩, ⟨⟨true,4791511185⟩,⟨true,4778635979⟩⟩,
        ⟨⟨false,487532918⟩,⟨false,489224280⟩⟩, ⟨⟨true,51059925⟩,⟨true,50842088⟩⟩,
        ⟨⟨false,5388465⟩,⟨false,5416290⟩⟩, ⟨⟨true,581866⟩,⟨true,578212⟩⟩,
        ⟨⟨false,62608⟩,⟨false,63216⟩⟩, ⟨⟨true,7010⟩,⟨true,6777⟩⟩,
        ⟨⟨false,676⟩,⟨false,876⟩⟩, ⟨⟨true,204⟩,⟨true,9⟩⟩], [
        ⟨⟨false,6142842456001⟩,⟨false,6145163832454⟩⟩,
        ⟨⟨true,518252436643⟩,⟨true,517623210011⟩⟩,
        ⟨⟨false,48595915591⟩,⟨false,48690553433⟩⟩, ⟨⟨true,4817085704⟩,⟨true,4804157703⟩⟩,
        ⟨⟨false,490237998⟩,⟨false,491937311⟩⟩, ⟨⟨true,51351359⟩,⟨true,51132409⟩⟩,
        ⟨⟨false,5419932⟩,⟨false,5447914⟩⟩, ⟨⟨true,585323⟩,⟨true,581654⟩⟩,
        ⟨⟨false,62982⟩,⟨false,63595⟩⟩, ⟨⟨true,7051⟩,⟨true,6816⟩⟩,
        ⟨⟨false,682⟩,⟨false,880⟩⟩, ⟨⟨true,205⟩,⟨true,9⟩⟩, ⟨⟨true,61⟩,⟨false,133⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,6334697182463⟩,⟨false,6337061878200⟩⟩, [
        ⟨⟨false,6310410351647⟩,⟨false,6312786141572⟩⟩,
        ⟨⟨true,513549174081⟩,⟨true,512907614177⟩⟩,
        ⟨⟨false,48392919017⟩,⟨false,48487581731⟩⟩, ⟨⟨true,4790640601⟩,⟨true,4777755285⟩⟩,
        ⟨⟨false,487552532⟩,⟨false,489244252⟩⟩, ⟨⟨true,51059479⟩,⟨true,50841592⟩⟩,
        ⟨⟨false,5388456⟩,⟨false,5416330⟩⟩, ⟨⟨true,581883⟩,⟨true,578181⟩⟩,
        ⟨⟨false,62592⟩,⟨false,63248⟩⟩, ⟨⟨true,7027⟩,⟨true,6746⟩⟩,
        ⟨⟨false,660⟩,⟨false,908⟩⟩, ⟨⟨true,221⟩,⟨false,22⟩⟩], [
        ⟨⟨false,6334697182463⟩,⟨false,6337061878200⟩⟩,
        ⟨⟨true,515948125363⟩,⟨true,515305620302⟩⟩,
        ⟨⟨false,48637644735⟩,⟨false,48732607242⟩⟩, ⟨⟨true,4816214887⟩,⟨true,4803276772⟩⟩,
        ⟨⟨false,490257618⟩,⟨false,491957287⟩⟩, ⟨⟨true,51350913⟩,⟨true,51131913⟩⟩,
        ⟨⟨false,5419923⟩,⟨false,5447954⟩⟩, ⟨⟨true,585340⟩,⟨true,581623⟩⟩,
        ⟨⟨false,62966⟩,⟨false,63627⟩⟩, ⟨⟨true,7068⟩,⟨true,6785⟩⟩,
        ⟨⟨false,666⟩,⟨false,912⟩⟩, ⟨⟨true,222⟩,⟨false,22⟩⟩, ⟨⟨true,77⟩,⟨false,165⟩⟩,
        ⟨⟨true,145⟩,⟨false,95⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,6421897588450⟩,⟨false,6424291089032⟩⟩, [
        ⟨⟨false,6397529586485⟩,⟨false,6399934393994⟩⟩,
        ⟨⟨true,509870504238⟩,⟨true,509222923226⟩⟩,
        ⟨⟨false,48554725313⟩,⟨false,48649859167⟩⟩, ⟨⟨true,4783245398⟩,⟨true,4770330183⟩⟩,
        ⟨⟨false,487902260⟩,⟨false,489595984⟩⟩, ⟨⟨true,51042454⟩,⟨true,50824409⟩⟩,
        ⟨⟨false,5389283⟩,⟨false,5417212⟩⟩, ⟨⟨true,581864⟩,⟨true,578113⟩⟩,
        ⟨⟨false,62576⟩,⟨false,63280⟩⟩, ⟨⟨true,7043⟩,⟨true,6714⟩⟩,
        ⟨⟨false,644⟩,⟨false,940⟩⟩, ⟨⟨true,237⟩,⟨false,54⟩⟩], [
        ⟨⟨false,6421897588450⟩,⟨false,6424291089032⟩⟩,
        ⟨⟨true,512265746066⟩,⟨true,511617224386⟩⟩,
        ⟨⟨false,48799626548⟩,⟨false,48895060103⟩⟩, ⟨⟨true,4808811132⟩,⟨true,4795843103⟩⟩,
        ⟨⟨false,490607773⟩,⟨false,492309447⟩⟩, ⟨⟨true,51333865⟩,⟨true,51114707⟩⟩,
        ⟨⟨false,5420750⟩,⟨false,5448839⟩⟩, ⟨⟨true,585321⟩,⟨true,581555⟩⟩,
        ⟨⟨false,62950⟩,⟨false,63659⟩⟩, ⟨⟨true,7084⟩,⟨true,6753⟩⟩,
        ⟨⟨false,650⟩,⟨false,944⟩⟩, ⟨⟨true,238⟩,⟨false,54⟩⟩, ⟨⟨true,93⟩,⟨false,197⟩⟩,
        ⟨⟨true,161⟩,⟨false,127⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,6460233222623⟩,⟨false,6462643467793⟩⟩, [
        ⟨⟨false,6435762432492⟩,⟨false,6438184131008⟩⟩,
        ⟨⟨true,507090836091⟩,⟨true,506440406182⟩⟩,
        ⟨⟨false,48759671100⟩,⟨false,48855190794⟩⟩, ⟨⟨true,4767920051⟩,⟨true,4754964373⟩⟩,
        ⟨⟨false,489064108⟩,⟨false,490761730⟩⟩, ⟨⟨true,50953226⟩,⟨true,50734771⟩⟩,
        ⟨⟨false,5396205⟩,⟨false,5424211⟩⟩, ⟨⟨true,581341⟩,⟨true,577540⟩⟩,
        ⟨⟨false,62595⟩,⟨false,63347⟩⟩, ⟨⟨true,7059⟩,⟨true,6682⟩⟩,
        ⟨⟨false,628⟩,⟨false,972⟩⟩, ⟨⟨true,253⟩,⟨false,86⟩⟩], [
        ⟨⟨false,6460233222623⟩,⟨false,6462643467793⟩⟩,
        ⟨⟨true,509478391842⟩,⟨true,508827025472⟩⟩,
        ⟨⟨false,49005155044⟩,⟨false,49100974556⟩⟩, ⟨⟨true,4793441018⟩,⟨true,4780432491⟩⟩,
        ⟨⟨false,491773104⟩,⟨false,493478680⟩⟩, ⟨⟨true,51244362⟩,⟨true,51024793⟩⟩,
        ⟨⟨false,5427691⟩,⟨false,5455860⟩⟩, ⟨⟨true,584797⟩,⟨true,580979⟩⟩,
        ⟨⟨false,62969⟩,⟨false,63726⟩⟩, ⟨⟨true,7100⟩,⟨true,6721⟩⟩,
        ⟨⟨false,634⟩,⟨false,976⟩⟩, ⟨⟨true,254⟩,⟨false,86⟩⟩, ⟨⟨true,109⟩,⟨false,229⟩⟩,
        ⟨⟨true,177⟩,⟨false,159⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,6476534619930⟩,⟨false,6478953752225⟩⟩, [
        ⟨⟨false,6451976145321⟩,⟨false,6454406802319⟩⟩,
        ⟨⟨true,505413813153⟩,⟨true,504761820508⟩⟩,
        ⟨⟨false,48934356522⟩,⟨false,49030129389⟩⟩, ⟨⟨true,4749594315⟩,⟨true,4736601104⟩⟩,
        ⟨⟨false,491000382⟩,⟨false,492703051⟩⟩, ⟨⟨true,50747205⟩,⟨true,50528085⟩⟩,
        ⟨⟨false,5418256⟩,⟨false,5446387⟩⟩, ⟨⟨true,578984⟩,⟨true,575126⟩⟩,
        ⟨⟨false,62830⟩,⟨false,63631⟩⟩, ⟨⟨true,7055⟩,⟨true,6630⟩⟩,
        ⟨⟨false,612⟩,⟨false,1004⟩⟩, ⟨⟨true,269⟩,⟨false,118⟩⟩], [
        ⟨⟨false,6476534619930⟩,⟨false,6478953752225⟩⟩,
        ⟨⟨true,507792169306⟩,⟨true,507139243215⟩⟩,
        ⟨⟨false,49180812445⟩,⟨false,49276885506⟩⟩, ⟨⟨true,4775011854⟩,⟨true,4761965704⟩⟩,
        ⟨⟨false,493720460⟩,⟨false,495431100⟩⟩, ⟨⟨true,51037147⟩,⟨true,50816909⟩⟩,
        ⟨⟨false,5449873⟩,⟨false,5478167⟩⟩, ⟨⟨true,582425⟩,⟨true,578550⟩⟩,
        ⟨⟨false,63205⟩,⟨false,64010⟩⟩, ⟨⟨true,7096⟩,⟨true,6669⟩⟩,
        ⟨⟨false,618⟩,⟨false,1008⟩⟩, ⟨⟨true,270⟩,⟨false,118⟩⟩, ⟨⟨true,125⟩,⟨false,261⟩⟩,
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
        (hz : (⟨⟨false,1057222719015⟩,⟨false,1067794946206⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 2 bands d0 d1 θ :=
    enclose (p := 2) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,1057222719015⟩,⟨false,1067794946206⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA112) (ab := accB112)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z102B0
