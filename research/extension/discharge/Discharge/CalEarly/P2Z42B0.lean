import Discharge.CalEarly.P2Z42D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z42B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P2Z42D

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

private def midA : Iv := ⟨⟨false,14711651767640⟩,⟨false,14713730273458⟩⟩
private def halfA : Iv := ⟨⟨false,3797149514697⟩,⟨false,3797197301283⟩⟩
private def midB : Iv := ⟨⟨false,22518746824106⟩,⟨false,22520941115119⟩⟩
private def halfB : Iv := ⟨⟨false,4009945541765⟩,⟨false,4010013540383⟩⟩
private def midDiff : Iv := ⟨⟨true,7807210841663⟩,⟨true,7807095056464⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3888365102597⟩,⟨true,3888305337717⟩⟩,
    ⟨⟨false,129408805526⟩,⟨false,129409231848⟩⟩, ⟨⟨false,819646671⟩,⟨false,819744658⟩⟩,
    ⟨⟨true,15706647⟩,⟨true,15705626⟩⟩, ⟨⟨true,774211⟩,⟨true,774142⟩⟩,
    ⟨⟨false,14972⟩,⟨false,14978⟩⟩, ⟨⟨false,815⟩,⟨false,818⟩⟩, ⟨⟨true,10⟩,⟨true,8⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3888304636922⟩,⟨false,3888365835873⟩⟩,
    ⟨⟨false,131972869300⟩,⟨false,131973861403⟩⟩, ⟨⟨false,1172344127⟩,⟨false,1172441913⟩⟩,
    ⟨⟨true,13622334⟩,⟨true,13622202⟩⟩, ⟨⟨true,1040763⟩,⟨true,1040664⟩⟩,
    ⟨⟨false,10953⟩,⟨false,10957⟩⟩, ⟨⟨false,1346⟩,⟨false,1349⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1158677727524⟩,⟨false,1159006177446⟩⟩, [
        ⟨⟨false,1152458297650⟩,⟨false,1152790430198⟩⟩,
        ⟨⟨true,119229559531⟩,⟨true,119124201234⟩⟩,
        ⟨⟨false,12391477263⟩,⟨false,12410378022⟩⟩, ⟨⟨true,1299793268⟩,⟨true,1296926098⟩⟩,
        ⟨⟨false,136546679⟩,⟨false,136948266⟩⟩, ⟨⟨true,14511885⟩,⟨true,14458135⟩⟩,
        ⟨⟨false,1539168⟩,⟨false,1546186⟩⟩, ⟨⟨true,165606⟩,⟨true,164684⟩⟩,
        ⟨⟨false,17694⟩,⟨false,17836⟩⟩, ⟨⟨true,1949⟩,⟨true,1890⟩⟩,
        ⟨⟨false,182⟩,⟨false,233⟩⟩, ⟨⟨true,49⟩,⟨false,2⟩⟩], [
        ⟨⟨false,1158677727524⟩,⟨false,1159006177446⟩⟩,
        ⟨⟨true,119880584969⟩,⟨true,119775163080⟩⟩,
        ⟨⟨false,12460015722⟩,⟨false,12478973352⟩⟩, ⟨⟨true,1307062266⟩,⟨true,1304183462⟩⟩,
        ⟨⟨false,137319307⟩,⟨false,137722765⟩⟩, ⟨⟨true,14594835⟩,⟨true,14540810⟩⟩,
        ⟨⟨false,1548060⟩,⟨false,1555111⟩⟩, ⟨⟨true,166568⟩,⟨true,165645⟩⟩,
        ⟨⟨false,17798⟩,⟨false,17942⟩⟩, ⟨⟨true,1962⟩,⟨true,1900⟩⟩,
        ⟨⟨false,184⟩,⟨false,235⟩⟩, ⟨⟨true,49⟩,⟨false,2⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1957643656962⟩,⟨false,1958147759300⟩⟩, [
        ⟨⟨false,1949173801302⟩,⟨false,1949683705694⟩⟩,
        ⟨⟨true,178721203463⟩,⟨true,178553078932⟩⟩,
        ⟨⟨false,16879149770⟩,⟨false,16906890577⟩⟩, ⟨⟨true,1643657546⟩,⟨true,1639774544⟩⟩,
        ⟨⟨false,163026859⟩,⟨false,163535321⟩⟩, ⟨⟨true,16588611⟩,⟨true,16524110⟩⟩,
        ⟨⟨false,1701845⟩,⟨false,1709936⟩⟩, ⟨⟨true,178642⟩,⟨true,177588⟩⟩,
        ⟨⟨false,18705⟩,⟨false,18902⟩⟩, ⟨⟨true,2058⟩,⟨true,1949⟩⟩,
        ⟨⟨false,168⟩,⟨false,267⟩⟩, ⟨⟨true,81⟩,⟨false,18⟩⟩], [
        ⟨⟨false,1957643656962⟩,⟨false,1958147759300⟩⟩,
        ⟨⟨true,179544171895⟩,⟨true,179375972297⟩⟩,
        ⟨⟨false,16960967831⟩,⟨false,16988780737⟩⟩, ⟨⟨true,1651965028⟩,⟨true,1648068015⟩⟩,
        ⟨⟨false,163881081⟩,⟨false,164391697⟩⟩, ⟨⟨true,16678070⟩,⟨true,16613267⟩⟩,
        ⟨⟨false,1711252⟩,⟨false,1719384⟩⟩, ⟨⟨true,179646⟩,⟨true,178591⟩⟩,
        ⟨⟨false,18813⟩,⟨false,19013⟩⟩, ⟨⟨true,2071⟩,⟨true,1960⟩⟩,
        ⟨⟨false,170⟩,⟨false,269⟩⟩, ⟨⟨true,81⟩,⟨false,18⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2492424985596⟩,⟨false,2493012951009⟩⟩, [
        ⟨⟨false,2483378938474⟩,⟨false,2483973616375⟩⟩,
        ⟨⟨true,203129782163⟩,⟨true,202924281772⟩⟩,
        ⟨⟨false,18028152059⟩,⟨false,18059441175⟩⟩, ⟨⟨true,1699688584⟩,⟨true,1695537362⟩⟩,
        ⟨⟨false,165801154⟩,⟨false,166328227⟩⟩, ⟨⟨true,16730800⟩,⟨true,16665039⟩⟩,
        ⟨⟨false,1709112⟩,⟨false,1717321⟩⟩, ⟨⟨true,179052⟩,⟨true,177946⟩⟩,
        ⟨⟨false,18705⟩,⟨false,18950⟩⟩, ⟨⟨true,2090⟩,⟨true,1933⟩⟩,
        ⟨⟨false,152⟩,⟨false,299⟩⟩, ⟨⟨true,113⟩,⟨false,34⟩⟩], [
        ⟨⟨false,2492424985596⟩,⟨false,2493012951009⟩⟩,
        ⟨⟨true,203980719788⟩,⟨true,203775138198⟩⟩,
        ⟨⟨false,18111361341⟩,⟨false,18142725538⟩⟩, ⟨⟨true,1708067041⟩,⟨true,1703901512⟩⟩,
        ⟨⟨false,166659032⟩,⟨false,167188279⟩⟩, ⟨⟨true,16820453⟩,⟨true,16754386⟩⟩,
        ⟨⟨false,1718528⟩,⟨false,1726778⟩⟩, ⟨⟨true,180057⟩,⟨true,178949⟩⟩,
        ⟨⟨false,18813⟩,⟨false,19061⟩⟩, ⟨⟨true,2103⟩,⟨true,1944⟩⟩,
        ⟨⟨false,154⟩,⟨false,301⟩⟩, ⟨⟨true,113⟩,⟨false,34⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2839886372325⟩,⟨false,2840507128735⟩⟩, [
        ⟨⟨false,2830780732137⟩,⟨false,2831408367297⟩⟩,
        ⟨⟨true,208869444202⟩,⟨true,208641410570⟩⟩,
        ⟨⟨false,18146685907⟩,⟨false,18178913766⟩⟩, ⟨⟨true,1702444577⟩,⟨true,1698259916⟩⟩,
        ⟨⟨false,165867310⟩,⟨false,166395570⟩⟩, ⟨⟨true,16732528⟩,⟨true,16666688⟩⟩,
        ⟨⟨false,1709135⟩,⟨false,1717392⟩⟩, ⟨⟨true,179084⟩,⟨true,177930⟩⟩,
        ⟨⟨false,18689⟩,⟨false,18982⟩⟩, ⟨⟨true,2122⟩,⟨true,1917⟩⟩,
        ⟨⟨false,136⟩,⟨false,331⟩⟩, ⟨⟨true,145⟩,⟨false,50⟩⟩], [
        ⟨⟨false,2839886372325⟩,⟨false,2840507128735⟩⟩,
        ⟨⟨true,209721753153⟩,⟨true,209493635348⟩⟩,
        ⟨⟨false,18229928445⟩,⟨false,18262231635⟩⟩, ⟨⟨true,1710823880⟩,⟨true,1706624904⟩⟩,
        ⟨⟨false,166725209⟩,⟨false,167255644⟩⟩, ⟨⟨true,16822182⟩,⟨true,16756035⟩⟩,
        ⟨⟨false,1718551⟩,⟨false,1726849⟩⟩, ⟨⟨true,180089⟩,⟨true,178933⟩⟩,
        ⟨⟨false,18797⟩,⟨false,19093⟩⟩, ⟨⟨true,2135⟩,⟨true,1928⟩⟩,
        ⟨⟨false,138⟩,⟨false,333⟩⟩, ⟨⟨true,145⟩,⟨false,50⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,3059017919138⟩,⟨false,3059660184675⟩⟩, [
        ⟨⟨false,3049886254684⟩,⟨false,3050535517035⟩⟩,
        ⟨⟨true,206057524879⟩,⟨true,205815559916⟩⟩,
        ⟨⟨false,18198413733⟩,⟨false,18231034555⟩⟩, ⟨⟨true,1701357718⟩,⟨true,1697160420⟩⟩,
        ⟨⟨false,165891833⟩,⟨false,166420541⟩⟩, ⟨⟨true,16731967⟩,⟨true,16666071⟩⟩,
        ⟨⟨false,1709130⟩,⟨false,1717435⟩⟩, ⟨⟨true,179100⟩,⟨true,177898⟩⟩,
        ⟨⟨false,18673⟩,⟨false,19014⟩⟩, ⟨⟨true,2138⟩,⟨true,1885⟩⟩,
        ⟨⟨false,120⟩,⟨false,363⟩⟩, ⟨⟨true,161⟩,⟨false,82⟩⟩], [
        ⟨⟨false,3059017919138⟩,⟨false,3059660184675⟩⟩,
        ⟨⟨true,206909285533⟩,⟨true,206667239672⟩⟩,
        ⟨⟨false,18281668617⟩,⟨false,18314364828⟩⟩, ⟨⟨true,1709736729⟩,⟨true,1705525113⟩⟩,
        ⟨⟨false,166749739⟩,⟨false,167280622⟩⟩, ⟨⟨true,16821621⟩,⟨true,16755418⟩⟩,
        ⟨⟨false,1718546⟩,⟨false,1726892⟩⟩, ⟨⟨true,180105⟩,⟨true,178901⟩⟩,
        ⟨⟨false,18781⟩,⟨false,19125⟩⟩, ⟨⟨true,2151⟩,⟨true,1896⟩⟩,
        ⟨⟨false,122⟩,⟨false,365⟩⟩, ⟨⟨true,161⟩,⟨false,82⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩,
        ⟨⟨true,144⟩,⟨false,96⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,3193161158077⟩,⟨false,3193827508922⟩⟩, [
        ⟨⟨false,3183903945020⟩,⟨false,3184577599603⟩⟩,
        ⟨⟨true,200378869031⟩,⟨true,200128034075⟩⟩,
        ⟨⟨false,18448731569⟩,⟨false,18482026509⟩⟩, ⟨⟨true,1689917040⟩,⟨true,1685673122⟩⟩,
        ⟨⟨false,166431731⟩,⟨false,166963584⟩⟩, ⟨⟨true,16705791⟩,⟨true,16639662⟩⟩,
        ⟨⟨false,1710408⟩,⟨false,1718771⟩⟩, ⟨⟨true,179058⟩,⟨true,177808⟩⟩,
        ⟨⟨false,18657⟩,⟨false,19046⟩⟩, ⟨⟨true,2154⟩,⟨true,1853⟩⟩,
        ⟨⟨false,104⟩,⟨false,395⟩⟩, ⟨⟨true,177⟩,⟨false,114⟩⟩], [
        ⟨⟨false,3193161158077⟩,⟨false,3193827508922⟩⟩,
        ⟨⟨true,201224890353⟩,⟨true,200973982622⟩⟩,
        ⟨⟨false,18532257425⟩,⟨false,18565627608⟩⟩, ⟨⟨true,1698282914⟩,⟨true,1694024642⟩⟩,
        ⟨⟨false,167290288⟩,⟨false,167824322⟩⟩, ⟨⟨true,16795412⟩,⟨true,16728976⟩⟩,
        ⟨⟨false,1719827⟩,⟨false,1728228⟩⟩, ⟨⟨true,180063⟩,⟨true,178811⟩⟩,
        ⟨⟨false,18765⟩,⟨false,19157⟩⟩, ⟨⟨true,2167⟩,⟨true,1864⟩⟩,
        ⟨⟨false,106⟩,⟨false,397⟩⟩, ⟨⟨true,177⟩,⟨false,114⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩,
        ⟨⟨true,160⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,3272871507281⟩,⟨false,3273558766203⟩⟩, [
        ⟨⟨false,3263404193822⟩,⟨false,3264099052879⟩⟩,
        ⟨⟨true,194647720818⟩,⟨true,194391116700⟩⟩,
        ⟨⟨false,18867677424⟩,⟨false,18901720853⟩⟩, ⟨⟨true,1658869221⟩,⟨true,1654548669⟩⟩,
        ⟨⟨false,168763000⟩,⟨false,169302637⟩⟩, ⟨⟨true,16528562⟩,⟨true,16461634⟩⟩,
        ⟨⟨false,1724026⟩,⟨false,1732498⟩⟩, ⟨⟨true,178021⟩,⟨true,176717⟩⟩,
        ⟨⟨false,18717⟩,⟨false,19154⟩⟩, ⟨⟨true,2169⟩,⟨true,1820⟩⟩, ⟨⟨false,88⟩,⟨false,427⟩⟩,
        ⟨⟨true,193⟩,⟨false,146⟩⟩], [
        ⟨⟨false,3272871507281⟩,⟨false,3273558766203⟩⟩,
        ⟨⟨true,195478172529⟩,⟨true,195221504290⟩⟩,
        ⟨⟨false,18952372568⟩,⟨false,18986491244⟩⟩, ⟨⟨true,1667146178⟩,⟨true,1662811211⟩⟩,
        ⟨⟨false,169628395⟩,⟨false,170170229⟩⟩, ⟨⟨true,16617651⟩,⟨true,16550414⟩⟩,
        ⟨⟨false,1733487⟩,⟨false,1741996⟩⟩, ⟨⟨true,179024⟩,⟨true,177718⟩⟩,
        ⟨⟨false,18825⟩,⟨false,19265⟩⟩, ⟨⟨true,2182⟩,⟨true,1831⟩⟩, ⟨⟨false,90⟩,⟨false,429⟩⟩,
        ⟨⟨true,193⟩,⟨false,146⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩, ⟨⟨true,176⟩,⟨false,160⟩⟩,
        ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,3318848718489⟩,⟨false,3319551904524⟩⟩, [
        ⟨⟨false,3309140990541⟩,⟨false,3309851988284⟩⟩,
        ⟨⟨true,189983524702⟩,⟨true,189723127504⟩⟩,
        ⟨⟨false,19346665592⟩,⟨false,19381380207⟩⟩, ⟨⟨true,1609331487⟩,⟨true,1604915180⟩⟩,
        ⟨⟨false,173922012⟩,⟨false,174474202⟩⟩, ⟨⟨true,15987673⟩,⟨true,15919062⟩⟩,
        ⟨⟨false,1781097⟩,⟨false,1789809⟩⟩, ⟨⟨true,171981⟩,⟨true,170604⟩⟩,
        ⟨⟨false,19340⟩,⟨false,19830⟩⟩, ⟨⟨true,2122⟩,⟨true,1725⟩⟩, ⟨⟨false,73⟩,⟨false,460⟩⟩,
        ⟨⟨true,209⟩,⟨false,178⟩⟩], [
        ⟨⟨false,3318848718489⟩,⟨false,3319551904524⟩⟩,
        ⟨⟨true,190789112779⟩,⟨true,190528657452⟩⟩,
        ⟨⟨false,19433950220⟩,⟨false,19468740726⟩⟩, ⟨⟨true,1617336908⟩,⟨true,1612906006⟩⟩,
        ⟨⟨false,174816069⟩,⟨false,175370489⟩⟩, ⟨⟨true,16073718⟩,⟨true,16004792⟩⟩,
        ⟨⟨false,1790884⟩,⟨false,1799635⟩⟩, ⟨⟨true,172947⟩,⟨true,171569⟩⟩,
        ⟨⟨false,19453⟩,⟨false,19946⟩⟩, ⟨⟨true,2135⟩,⟨true,1736⟩⟩, ⟨⟨false,75⟩,⟨false,462⟩⟩,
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
    ⟨true, ⟨⟨false,3108571531308⟩,⟨false,3109892078284⟩⟩, [
        ⟨⟨false,3091050392468⟩,⟨false,3092377459452⟩⟩,
        ⟨⟨true,327822427040⟩,⟨true,327468894623⟩⟩,
        ⟨⟨false,34903573336⟩,⟨false,34965496221⟩⟩, ⟨⟨true,3751480333⟩,⟨true,3742076276⟩⟩,
        ⟨⟨false,403452606⟩,⟨false,404782680⟩⟩, ⟨⟨true,43911898⟩,⟨true,43731455⟩⟩,
        ⟨⟨false,4764241⟩,⟨false,4788092⟩⟩, ⟨⟨true,524624⟩,⟨true,521501⟩⟩,
        ⟨⟨false,57326⟩,⟨false,57756⟩⟩, ⟨⟨true,6402⟩,⟨true,6313⟩⟩,
        ⟨⟨false,677⟩,⟨false,732⟩⟩, ⟨⟨true,102⟩,⟨true,54⟩⟩], [
        ⟨⟨false,3108571531308⟩,⟨false,3109892078284⟩⟩,
        ⟨⟨true,329701648690⟩,⟨true,329347426843⟩⟩,
        ⟨⟨false,35106113939⟩,⟨false,35168269411⟩⟩, ⟨⟨true,3773478317⟩,⟨true,3764030955⟩⟩,
        ⟨⟨false,405844496⟩,⟨false,407181363⟩⟩, ⟨⟨true,44174717⟩,⟨true,43993291⟩⟩,
        ⟨⟨false,4793031⟩,⟨false,4817020⟩⟩, ⟨⟨true,527822⟩,⟨true,524678⟩⟩,
        ⟨⟨false,57681⟩,⟨false,58113⟩⟩, ⟨⟨true,6441⟩,⟨true,6351⟩⟩,
        ⟨⟨false,682⟩,⟨false,736⟩⟩, ⟨⟨true,104⟩,⟨true,54⟩⟩, ⟨⟨true,13⟩,⟨false,37⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,4738849273575⟩,⟨false,4740746686919⟩⟩, [
        ⟨⟨false,4716458395182⟩,⟨false,4718365687653⟩⟩,
        ⟨⟨true,452876495898⟩,⟨true,452365546430⟩⟩,
        ⟨⟨false,44613600526⟩,⟨false,44697305489⟩⟩, ⟨⟨true,4517258349⟩,⟨true,4505331773⟩⟩,
        ⟨⟨false,464065248⟩,⟨false,465664810⟩⟩, ⟨⟨true,48798442⟩,⟨true,48590435⟩⟩,
        ⟨⟨false,5157106⟩,⟨false,5183727⟩⟩, ⟨⟨true,556923⟩,⟨true,553501⟩⟩,
        ⟨⟨false,59932⟩,⟨false,60427⟩⟩, ⟨⟨true,6645⟩,⟨true,6504⟩⟩,
        ⟨⟨false,673⟩,⟨false,777⟩⟩, ⟨⟨true,134⟩,⟨true,38⟩⟩], [
        ⟨⟨false,4738849273575⟩,⟨false,4740746686919⟩⟩,
        ⟨⟨true,455138657945⟩,⟨true,454626874022⟩⟩,
        ⟨⟨false,44846541023⟩,⟨false,44930524768⟩⟩, ⟨⟨true,4541700063⟩,⟨true,4529723520⟩⟩,
        ⟨⟨false,466654194⟩,⟨false,468261345⟩⟩, ⟨⟨true,49077408⟩,⟨true,48868330⟩⟩,
        ⟨⟨false,5187213⟩,⟨false,5213984⟩⟩, ⟨⟨true,560231⟩,⟨true,556785⟩⟩,
        ⟨⟨false,60296⟩,⟨false,60796⟩⟩, ⟨⟨true,6685⟩,⟨true,6543⟩⟩,
        ⟨⟨false,678⟩,⟨false,781⟩⟩, ⟨⟨true,136⟩,⟨true,38⟩⟩, ⟨⟨true,29⟩,⟨false,69⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,5565952545550⟩,⟨false,5568084541214⟩⟩, [
        ⟨⟨false,5542599060261⟩,⟨false,5544742136931⟩⟩,
        ⟨⟨true,492157310661⟩,⟨true,491577310610⟩⟩,
        ⟨⟨false,46533092951⟩,⟨false,46623344337⟩⟩, ⟨⟨true,4614286972⟩,⟨true,4601855960⟩⟩,
        ⟨⟨false,469031390⟩,⟨false,470666785⟩⟩, ⟨⟨true,49061349⟩,⟨true,48850867⟩⟩,
        ⟨⟨false,5170968⟩,⟨false,5197784⟩⟩, ⟨⟨true,557707⟩,⟨true,554229⟩⟩,
        ⟨⟨false,59952⟩,⟨false,60495⟩⟩, ⟨⟨true,6677⟩,⟨true,6488⟩⟩,
        ⟨⟨false,657⟩,⟨false,809⟩⟩, ⟨⟨true,166⟩,⟨true,22⟩⟩], [
        ⟨⟨false,5565952545550⟩,⟨false,5568084541214⟩⟩,
        ⟨⟨true,494467908536⟩,⟨true,493887044091⟩⟩,
        ⟨⟨false,46768523956⟩,⟨false,46859060645⟩⟩, ⟨⟨true,4638859928⟩,⟨true,4626378325⟩⟩,
        ⟨⟨false,471627297⟩,⟨false,473270332⟩⟩, ⟨⟨true,49340692⟩,⟨true,49129137⟩⟩,
        ⟨⟨false,5201096⟩,⟨false,5228059⟩⟩, ⟨⟨true,561015⟩,⟨true,557514⟩⟩,
        ⟨⟨false,60316⟩,⟨false,60864⟩⟩, ⟨⟨true,6717⟩,⟨true,6527⟩⟩,
        ⟨⟨false,662⟩,⟨false,813⟩⟩, ⟨⟨true,168⟩,⟨true,22⟩⟩, ⟨⟨true,45⟩,⟨false,101⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,5971886329500⟩,⟨false,5974105247451⟩⟩, [
        ⟨⟨false,5948453448823⟩,⟨false,5950683627980⟩⟩,
        ⟨⟨true,499417811172⟩,⟨true,498807587536⟩⟩,
        ⟨⟨false,46691024869⟩,⟨false,46782585409⟩⟩, ⟨⟨true,4618122778⟩,⟨true,4605643156⟩⟩,
        ⟨⟨false,469127062⟩,⟨false,470764229⟩⟩, ⟨⟨true,49063931⟩,⟨true,48853349⟩⟩,
        ⟨⟨false,5171015⟩,⟨false,5197879⟩⟩, ⟨⟨true,557739⟩,⟨true,554213⟩⟩,
        ⟨⟨false,59936⟩,⟨false,60527⟩⟩, ⟨⟨true,6709⟩,⟨true,6472⟩⟩,
        ⟨⟨false,641⟩,⟨false,841⟩⟩, ⟨⟨true,198⟩,⟨true,6⟩⟩], [
        ⟨⟨false,5971886329500⟩,⟨false,5974105247451⟩⟩,
        ⟨⟨true,501730317702⟩,⟨true,501119224471⟩⟩,
        ⟨⟨false,46926503972⟩,⟨false,47018350194⟩⟩, ⟨⟨true,4642697007⟩,⟨true,4630166779⟩⟩,
        ⟨⟨false,471723002⟩,⟨false,473367809⟩⟩, ⟨⟨true,49343275⟩,⟨true,49131620⟩⟩,
        ⟨⟨false,5201143⟩,⟨false,5228154⟩⟩, ⟨⟨true,561047⟩,⟨true,557498⟩⟩,
        ⟨⟨false,60300⟩,⟨false,60896⟩⟩, ⟨⟨true,6749⟩,⟨true,6511⟩⟩,
        ⟨⟨false,646⟩,⟨false,845⟩⟩, ⟨⟨true,200⟩,⟨true,6⟩⟩, ⟨⟨true,61⟩,⟨false,133⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,6164608465984⟩,⟨false,6166869852480⟩⟩, [
        ⟨⟨false,6141154445337⟩,⟨false,6143427201763⟩⟩,
        ⟨⟨true,497098988386⟩,⟨true,496475311125⟩⟩,
        ⟨⟨false,46733026111⟩,⟨false,46824916697⟩⟩, ⟨⟨true,4617246352⟩,⟨true,4604756451⟩⟩,
        ⟨⟨false,469146803⟩,⟨false,470784334⟩⟩, ⟨⟨true,49063483⟩,⟨true,48852849⟩⟩,
        ⟨⟨false,5171007⟩,⟨false,5197919⟩⟩, ⟨⟨true,557756⟩,⟨true,554182⟩⟩,
        ⟨⟨false,59920⟩,⟨false,60559⟩⟩, ⟨⟨true,6726⟩,⟨true,6441⟩⟩,
        ⟨⟨false,625⟩,⟨false,873⟩⟩, ⟨⟨true,215⟩,⟨false,25⟩⟩], [
        ⟨⟨false,6164608465984⟩,⟨false,6166869852480⟩⟩,
        ⟨⟨true,499411052798⟩,⟨true,498786508502⟩⟩,
        ⟨⟨false,46968515174⟩,⟨false,47060691446⟩⟩, ⟨⟨true,4641820349⟩,⟨true,4629279836⟩⟩,
        ⟨⟨false,471742748⟩,⟨false,473387920⟩⟩, ⟨⟨true,49342827⟩,⟨true,49131120⟩⟩,
        ⟨⟨false,5201135⟩,⟨false,5228194⟩⟩, ⟨⟨true,561064⟩,⟨true,557467⟩⟩,
        ⟨⟨false,60284⟩,⟨false,60928⟩⟩, ⟨⟨true,6766⟩,⟨true,6480⟩⟩,
        ⟨⟨false,630⟩,⟨false,877⟩⟩, ⟨⟨true,217⟩,⟨false,25⟩⟩, ⟨⟨true,77⟩,⟨false,165⟩⟩,
        ⟨⟨true,145⟩,⟨false,95⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,6253116791781⟩,⟨false,6255406864683⟩⟩, [
        ⟨⟨false,6229580405042⟩,⟨false,6231882066256⟩⟩,
        ⟨⟨true,493365646823⟩,⟨true,492735794913⟩⟩,
        ⟨⟨false,46897209562⟩,⟨false,46989582976⟩⟩, ⟨⟨true,4609744243⟩,⟨true,4597223643⟩⟩,
        ⟨⟨false,469501478⟩,⟨false,471141065⟩⟩, ⟨⟨true,49046223⟩,⟨true,48835427⟩⟩,
        ⟨⟨false,5171847⟩,⟨false,5198811⟩⟩, ⟨⟨true,557736⟩,⟨true,554112⟩⟩,
        ⟨⟨false,59904⟩,⟨false,60591⟩⟩, ⟨⟨true,6742⟩,⟨true,6409⟩⟩,
        ⟨⟨false,609⟩,⟨false,905⟩⟩, ⟨⟨true,231⟩,⟨false,57⟩⟩], [
        ⟨⟨false,6253116791781⟩,⟨false,6255406864683⟩⟩,
        ⟨⟨true,495673948025⟩,⟨true,495043233715⟩⟩,
        ⟨⟨false,47132876631⟩,⟨false,47225535633⟩⟩, ⟨⟨true,4634309571⟩,⟨true,4621738347⟩⟩,
        ⟨⟨false,472097856⟩,⟨false,473745084⟩⟩, ⟨⟨true,49325547⟩,⟨true,49113677⟩⟩,
        ⟨⟨false,5201977⟩,⟨false,5229088⟩⟩, ⟨⟨true,561044⟩,⟨true,557397⟩⟩,
        ⟨⟨false,60268⟩,⟨false,60960⟩⟩, ⟨⟨true,6782⟩,⟨true,6448⟩⟩,
        ⟨⟨false,614⟩,⟨false,909⟩⟩, ⟨⟨true,233⟩,⟨false,57⟩⟩, ⟨⟨true,93⟩,⟨false,197⟩⟩,
        ⟨⟨true,161⟩,⟨false,127⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,6292438595492⟩,⟨false,6294745567511⟩⟩, [
        ⟨⟨false,6268796883134⟩,⟨false,6271115595793⟩⟩,
        ⟨⟨true,490515938385⟩,⟨true,489883138618⟩⟩,
        ⟨⟨false,47107210692⟩,⟨false,47199983513⟩⟩, ⟨⟨true,4594049137⟩,⟨true,4581486681⟩⟩,
        ⟨⟨false,470690712⟩,⟨false,472334331⟩⟩, ⟨⟨true,48954945⟩,⟨true,48743724⟩⟩,
        ⟨⟨false,5178923⟩,⟨false,5205966⟩⟩, ⟨⟨true,557200⟩,⟨true,553525⟩⟩,
        ⟨⟨false,59924⟩,⟨false,60659⟩⟩, ⟨⟨true,6758⟩,⟨true,6377⟩⟩,
        ⟨⟨false,593⟩,⟨false,937⟩⟩, ⟨⟨true,247⟩,⟨false,89⟩⟩], [
        ⟨⟨false,6292438595492⟩,⟨false,6294745567511⟩⟩,
        ⟨⟨true,492816367921⟩,⟨true,492182710168⟩⟩,
        ⟨⟨false,47343474215⟩,⟨false,47436532743⟩⟩, ⟨⟨true,4618568670⟩,⟨true,4605955550⟩⟩,
        ⟨⟨false,473290652⟩,⟨false,474941916⟩⟩, ⟨⟨true,49233988⟩,⟨true,49021693⟩⟩,
        ⟨⟨false,5209074⟩,⟨false,5236265⟩⟩, ⟨⟨true,560507⟩,⟨true,556810⟩⟩,
        ⟨⟨false,60288⟩,⟨false,61028⟩⟩, ⟨⟨true,6798⟩,⟨true,6416⟩⟩,
        ⟨⟨false,598⟩,⟨false,941⟩⟩, ⟨⟨true,249⟩,⟨false,89⟩⟩, ⟨⟨true,109⟩,⟨false,229⟩⟩,
        ⟨⟨true,177⟩,⟨false,159⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,6309338311776⟩,⟨false,6311654364519⟩⟩, [
        ⟨⟨false,6285605821248⟩,⟨false,6287933690178⟩⟩,
        ⟨⟨true,488778557995⟩,⟨true,488144136080⟩⟩,
        ⟨⟨false,47288057070⟩,⟨false,47381094674⟩⟩, ⟨⟨true,4575090269⟩,⟨true,4562488605⟩⟩,
        ⟨⟨false,472692481⟩,⟨false,474341365⟩⟩, ⟨⟨true,48742106⟩,⟨true,48530191⟩⟩,
        ⟨⟨false,5201689⟩,⟨false,5228860⟩⟩, ⟨⟨true,554767⟩,⟨true,551035⟩⟩,
        ⟨⟨false,60169⟩,⟨false,60954⟩⟩, ⟨⟨true,6754⟩,⟨true,6325⟩⟩,
        ⟨⟨false,577⟩,⟨false,969⟩⟩, ⟨⟨true,263⟩,⟨false,121⟩⟩], [
        ⟨⟨false,6309338311776⟩,⟨false,6311654364519⟩⟩,
        ⟨⟨true,491069469998⟩,⟨true,490434193298⟩⟩,
        ⟨⟨false,47525325458⟩,⟨false,47618649159⟩⟩, ⟨⟨true,4599502946⟩,⟨true,4586850526⟩⟩,
        ⟨⟨false,475303861⟩,⟨false,476960404⟩⟩, ⟨⟨true,49019916⟩,⟨true,48806926⟩⟩,
        ⟨⟨false,5231974⟩,⟨false,5259294⟩⟩, ⟨⟨true,558058⟩,⟨true,554306⟩⟩,
        ⟨⟨false,60535⟩,⟨false,61323⟩⟩, ⟨⟨true,6794⟩,⟨true,6364⟩⟩,
        ⟨⟨false,582⟩,⟨false,973⟩⟩, ⟨⟨true,265⟩,⟨false,121⟩⟩, ⟨⟨true,125⟩,⟨false,261⟩⟩,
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
        (hz : (⟨⟨true,211444543803⟩,⟨true,200872316613⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 2 bands d0 d1 θ :=
    enclose (p := 2) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,211444543803⟩,⟨true,200872316613⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA112) (ab := accB112)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z42B0
