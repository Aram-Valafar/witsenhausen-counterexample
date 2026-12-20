import Discharge.CalEarly.P2Z88D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z88B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P2Z88D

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

private def midA : Iv := ⟨⟨false,14904970118758⟩,⟨false,14907050021694⟩⟩
private def halfA : Iv := ⟨⟨false,3801597760446⟩,⟨false,3801645879077⟩⟩
private def midB : Iv := ⟨⟨false,22722840472581⟩,⟨false,22725036753329⟩⟩
private def halfB : Iv := ⟨⟨false,4016272593374⟩,⟨false,4016340852563⟩⟩
private def midDiff : Iv := ⟨⟨true,7817986731637⟩,⟨true,7817870353822⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3893946114203⟩,⟨true,3893881889263⟩⟩,
    ⟨⟨false,129448544331⟩,⟨false,129448978276⟩⟩, ⟨⟨false,828747516⟩,⟨false,828845643⟩⟩,
    ⟨⟨true,15613145⟩,⟨true,15612110⟩⟩, ⟨⟨true,780103⟩,⟨true,780034⟩⟩,
    ⟨⟨false,14815⟩,⟨false,14821⟩⟩, ⟨⟨false,823⟩,⟨false,828⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3893883894179⟩,⟨false,3893944141712⟩⟩,
    ⟨⟨false,132065236579⟩,⟨false,132066237015⟩⟩, ⟨⟨false,1181439030⟩,⟨false,1181536946⟩⟩,
    ⟨⟨true,13611672⟩,⟨true,13611527⟩⟩, ⟨⟨true,1049458⟩,⟨true,1049359⟩⟩,
    ⟨⟨false,10879⟩,⟨false,10885⟩⟩, ⟨⟨false,1366⟩,⟨false,1371⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1185553234432⟩,⟨false,1185892122397⟩⟩, [
        ⟨⟨false,1179177489224⟩,⟨false,1179520614251⟩⟩,
        ⟨⟨true,122110899915⟩,⟨true,121997787583⟩⟩,
        ⟨⟨false,12701871937⟩,⟨false,12722289829⟩⟩, ⟨⟨true,1333701406⟩,⟨true,1330598586⟩⟩,
        ⟨⟨false,140215019⟩,⟨false,140649792⟩⟩, ⟨⟨true,14917600⟩,⟨true,14859409⟩⟩,
        ⟨⟨false,1583239⟩,⟨false,1590829⟩⟩, ⟨⟨true,170536⟩,⟨true,169542⟩⟩,
        ⟨⟨false,18229⟩,⟨false,18384⟩⟩, ⟨⟨true,2009⟩,⟨true,1949⟩⟩,
        ⟨⟨false,190⟩,⟨false,239⟩⟩, ⟨⟨true,49⟩,⟨true,0⟩⟩], [
        ⟨⟨false,1185553234432⟩,⟨false,1185892122397⟩⟩,
        ⟨⟨true,122778860878⟩,⟨true,122665705216⟩⟩,
        ⟨⟨false,12772257423⟩,⟨false,12792734161⟩⟩, ⟨⟨true,1341173097⟩,⟨true,1338057975⟩⟩,
        ⟨⟨false,141009835⟩,⟨false,141446593⟩⟩, ⟨⟨true,15003009⟩,⟨true,14944534⟩⟩,
        ⟨⟨false,1592400⟩,⟨false,1600031⟩⟩, ⟨⟨true,171531⟩,⟨true,170532⟩⟩,
        ⟨⟨false,18337⟩,⟨false,18490⟩⟩, ⟨⟨true,2023⟩,⟨true,1958⟩⟩,
        ⟨⟨false,191⟩,⟨false,239⟩⟩, ⟨⟨true,49⟩,⟨true,0⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1997841685239⟩,⟨false,1998361011369⟩⟩, [
        ⟨⟨false,1989172165311⟩,⟨false,1989698119217⟩⟩,
        ⟨⟨true,182672343368⟩,⟨true,182491852562⟩⟩,
        ⟨⟨false,17275488137⟩,⟨false,17305424679⟩⟩, ⟨⟨true,1684620326⟩,⟨true,1680423679⟩⟩,
        ⟨⟨false,167265012⟩,⟨false,167814780⟩⟩, ⟨⟨true,17041942⟩,⟨true,16972204⟩⟩,
        ⟨⟨false,1749781⟩,⟨false,1758526⟩⟩, ⟨⟨true,183904⟩,⟨true,182766⟩⟩,
        ⟨⟨false,19268⟩,⟨false,19477⟩⟩, ⟨⟨true,2118⟩,⟨true,2009⟩⟩,
        ⟨⟨false,176⟩,⟨false,273⟩⟩, ⟨⟨true,81⟩,⟨false,16⟩⟩], [
        ⟨⟨false,1997841685239⟩,⟨false,1998361011369⟩⟩,
        ⟨⟨true,183515757116⟩,⟨true,183335219354⟩⟩,
        ⟨⟨false,17359440430⟩,⟨false,17389451484⟩⟩, ⟨⟨true,1693154211⟩,⟨true,1688942765⟩⟩,
        ⟨⟨false,168143368⟩,⟨false,168695428⟩⟩, ⟨⟨true,17134028⟩,⟨true,17063969⟩⟩,
        ⟨⟨false,1759476⟩,⟨false,1768262⟩⟩, ⟨⟨true,184940⟩,⟨true,183800⟩⟩,
        ⟨⟨false,19380⟩,⟨false,19585⟩⟩, ⟨⟨true,2134⟩,⟨true,2018⟩⟩,
        ⟨⟨false,177⟩,⟨false,273⟩⟩, ⟨⟨true,81⟩,⟨false,16⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2538038046403⟩,⟨false,2538643271277⟩⟩, [
        ⟨⟨false,2528784236241⟩,⟨false,2529397106509⟩⟩,
        ⟨⟨true,207377576504⟩,⟨true,207157004277⟩⟩,
        ⟨⟨false,18440442371⟩,⟨false,18474179847⟩⟩, ⟨⟨true,1741539814⟩,⟨true,1737056418⟩⟩,
        ⟨⟨false,170087108⟩,⟨false,170656736⟩⟩, ⟨⟨true,17186865⟩,⟨true,17115776⟩⟩,
        ⟨⟨false,1757198⟩,⟨false,1766060⟩⟩, ⟨⟨true,184324⟩,⟨true,183133⟩⟩,
        ⟨⟨false,19268⟩,⟨false,19525⟩⟩, ⟨⟨true,2150⟩,⟨true,1993⟩⟩,
        ⟨⟨false,160⟩,⟨false,305⟩⟩, ⟨⟨true,113⟩,⟨false,32⟩⟩], [
        ⟨⟨false,2538038046403⟩,⟨false,2538643271277⟩⟩,
        ⟨⟨true,208249398345⟩,⟨true,208028775072⟩⟩,
        ⟨⟨false,18525810080⟩,⟨false,18559625119⟩⟩, ⟨⟨true,1750146026⟩,⟨true,1745647523⟩⟩,
        ⟨⟨false,170969192⟩,⟨false,171541137⟩⟩, ⟨⟨true,17279148⟩,⟨true,17207736⟩⟩,
        ⟨⟨false,1766903⟩,⟨false,1775807⟩⟩, ⟨⟨true,185360⟩,⟨true,184167⟩⟩,
        ⟨⟨false,19380⟩,⟨false,19633⟩⟩, ⟨⟨true,2166⟩,⟨true,2002⟩⟩,
        ⟨⟨false,161⟩,⟨false,305⟩⟩, ⟨⟨true,113⟩,⟨false,32⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2886732587707⟩,⟨false,2887371455585⟩⟩, [
        ⟨⟨false,2877418478851⟩,⟨false,2878065182892⟩⟩,
        ⟨⟨true,213167329236⟩,⟨true,212922667352⟩⟩,
        ⟨⟨false,18560334659⟩,⟨false,18595066900⟩⟩, ⟨⟨true,1744336181⟩,⟨true,1739817457⟩⟩,
        ⟨⟨false,170154369⟩,⟨false,170725248⟩⟩, ⟨⟨true,17188627⟩,⟨true,17117457⟩⟩,
        ⟨⟨false,1757221⟩,⟨false,1766133⟩⟩, ⟨⟨true,184356⟩,⟨true,183117⟩⟩,
        ⟨⟨false,19252⟩,⟨false,19557⟩⟩, ⟨⟨true,2182⟩,⟨true,1977⟩⟩,
        ⟨⟨false,144⟩,⟨false,337⟩⟩, ⟨⟨true,145⟩,⟨false,48⟩⟩], [
        ⟨⟨false,2886732587707⟩,⟨false,2887371455585⟩⟩,
        ⟨⟨true,214040542017⟩,⟨true,213795826319⟩⟩,
        ⟨⟨false,18645736188⟩,⟨false,18680546248⟩⟩, ⟨⟨true,1752943260⟩,⟨true,1748409417⟩⟩,
        ⟨⟨false,171036475⟩,⟨false,171609671⟩⟩, ⟨⟨true,17280911⟩,⟨true,17209418⟩⟩,
        ⟨⟨false,1766926⟩,⟨false,1775880⟩⟩, ⟨⟨true,185392⟩,⟨true,184151⟩⟩,
        ⟨⟨false,19364⟩,⟨false,19665⟩⟩, ⟨⟨true,2198⟩,⟨true,1986⟩⟩,
        ⟨⟨false,145⟩,⟨false,337⟩⟩, ⟨⟨true,145⟩,⟨false,48⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,3105194854491⟩,⟨false,3105855639599⟩⟩, [
        ⟨⟨false,3095855001533⟩,⟨false,3096523751155⟩⟩,
        ⟨⟨true,210380724314⟩,⟨true,210121262269⟩⟩,
        ⟨⟨false,18611482196⟩,⟨false,18646626942⟩⟩, ⟨⟨true,1743263898⟩,⟨true,1738732042⟩⟩,
        ⟨⟨false,170178515⟩,⟨false,170749851⟩⟩, ⟨⟨true,17188077⟩,⟨true,17116849⟩⟩,
        ⟨⟨false,1757215⟩,⟨false,1766176⟩⟩, ⟨⟨true,184372⟩,⟨true,183085⟩⟩,
        ⟨⟨false,19236⟩,⟨false,19589⟩⟩, ⟨⟨true,2198⟩,⟨true,1945⟩⟩,
        ⟨⟨false,128⟩,⟨false,369⟩⟩, ⟨⟨true,161⟩,⟨false,80⟩⟩], [
        ⟨⟨false,3105194854491⟩,⟨false,3105855639599⟩⟩,
        ⟨⟨true,211253395928⟩,⟨true,210993883423⟩⟩,
        ⟨⟨false,18696895884⟩,⟨false,18732118506⟩⟩, ⟨⟨true,1751870691⟩,⟨true,1747323713⟩⟩,
        ⟨⟨false,171060628⟩,⟨false,171634281⟩⟩, ⟨⟨true,17280360⟩,⟨true,17208810⟩⟩,
        ⟨⟨false,1766920⟩,⟨false,1775923⟩⟩, ⟨⟨true,185408⟩,⟨true,184119⟩⟩,
        ⟨⟨false,19348⟩,⟨false,19697⟩⟩, ⟨⟨true,2214⟩,⟨true,1954⟩⟩,
        ⟨⟨false,129⟩,⟨false,369⟩⟩, ⟨⟨true,161⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩,
        ⟨⟨true,144⟩,⟨false,96⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,3238039164328⟩,⟨false,3238724142896⟩⟩, [
        ⟨⟨false,3228575323508⟩,⟨false,3229268593338⟩⟩,
        ⟨⟨true,204765776086⟩,⟨true,204496982206⟩⟩,
        ⟨⟨false,18858641314⟩,⟨false,18894499016⟩⟩, ⟨⟨true,1731982054⟩,⟨true,1727401179⟩⟩,
        ⟨⟨false,170710295⟩,⟨false,171284917⟩⟩, ⟨⟨true,17162321⟩,⟨true,17090852⟩⟩,
        ⟨⟨false,1758471⟩,⟨false,1767490⟩⟩, ⟨⟨true,184332⟩,⟨true,182995⟩⟩,
        ⟨⟨false,19220⟩,⟨false,19621⟩⟩, ⟨⟨true,2214⟩,⟨true,1913⟩⟩,
        ⟨⟨false,112⟩,⟨false,401⟩⟩, ⟨⟨true,177⟩,⟨false,112⟩⟩], [
        ⟨⟨false,3238039164328⟩,⟨false,3238724142896⟩⟩,
        ⟨⟨true,205632787049⟩,⟨true,205363951205⟩⟩,
        ⟨⟨false,18944321944⟩,⟨false,18980257380⟩⟩, ⟨⟨true,1740575914⟩,⟨true,1735979892⟩⟩,
        ⟨⟨false,171593051⟩,⟨false,172169989⟩⟩, ⟨⟨true,17254573⟩,⟨true,17182779⟩⟩,
        ⟨⟨false,1768177⟩,⟨false,1777240⟩⟩, ⟨⟨true,185367⟩,⟨true,184029⟩⟩,
        ⟨⟨false,19332⟩,⟨false,19729⟩⟩, ⟨⟨true,2230⟩,⟨true,1922⟩⟩,
        ⟨⟨false,113⟩,⟨false,401⟩⟩, ⟨⟨true,177⟩,⟨false,112⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩,
        ⟨⟨true,160⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,3316447330195⟩,⟨false,3317153108949⟩⟩, [
        ⟨⟨false,3306777095371⟩,⟨false,3307491479823⟩⟩,
        ⟨⟨true,199132373619⟩,⟨true,198857584510⟩⟩,
        ⟨⟨false,19270150413⟩,⟨false,19306790597⟩⟩, ⟨⟨true,1701505991⟩,⟨true,1696844748⟩⟩,
        ⟨⟨false,172997163⟩,⟨false,173579922⟩⟩, ⟨⟨true,16988574⟩,⟨true,16916274⟩⟩,
        ⟨⟨false,1771812⟩,⟨false,1780942⟩⟩, ⟨⟨true,183315⟩,⟨true,181927⟩⟩,
        ⟨⟨false,19279⟩,⟨false,19728⟩⟩, ⟨⟨true,2229⟩,⟨true,1880⟩⟩, ⟨⟨false,96⟩,⟨false,433⟩⟩,
        ⟨⟨true,193⟩,⟨false,144⟩⟩], [
        ⟨⟨false,3316447330195⟩,⟨false,3317153108949⟩⟩,
        ⟨⟨true,199984100035⟩,⟨true,199709278250⟩⟩,
        ⟨⟨false,19356978182⟩,⟨false,19393696109⟩⟩, ⟨⟨true,1710012674⟩,⟨true,1705336214⟩⟩,
        ⟨⟨false,173886621⟩,⟨false,174471707⟩⟩, ⟨⟨true,17080304⟩,⟨true,17007678⟩⟩,
        ⟨⟨false,1781561⟩,⟨false,1790735⟩⟩, ⟨⟨true,184349⟩,⟨true,182959⟩⟩,
        ⟨⟨false,19391⟩,⟨false,19836⟩⟩, ⟨⟨true,2245⟩,⟨true,1889⟩⟩, ⟨⟨false,97⟩,⟨false,433⟩⟩,
        ⟨⟨true,193⟩,⟨false,144⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩, ⟨⟨true,176⟩,⟨false,160⟩⟩,
        ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,3361366466736⟩,⟨false,3362087958790⟩⟩, [
        ⟨⟨false,3351461503659⟩,⟨false,3352191826449⟩⟩,
        ⟨⟨true,194577193428⟩,⟨true,194298514135⟩⟩,
        ⟨⟨false,19737773077⟩,⟨false,19775106538⟩⟩, ⟨⟨true,1653160745⟩,⟨true,1648400173⟩⟩,
        ⟨⟨false,178030281⟩,⟨false,178626089⟩⟩, ⟨⟨true,16461053⟩,⟨true,16387015⟩⟩,
        ⟨⟨false,1827454⟩,⟨false,1836836⟩⟩, ⟨⟨true,177429⟩,⟨true,175967⟩⟩,
        ⟨⟨false,19888⟩,⟨false,20388⟩⟩, ⟨⟨true,2184⟩,⟨true,1787⟩⟩, ⟨⟨false,81⟩,⟨false,466⟩⟩,
        ⟨⟨true,209⟩,⟨false,176⟩⟩], [
        ⟨⟨false,3361366466736⟩,⟨false,3362087958790⟩⟩,
        ⟨⟨true,195404652760⟩,⟨true,195125947725⟩⟩,
        ⟨⟨false,19827127331⟩,⟨false,19864539166⟩⟩, ⟨⟨true,1661402586⟩,⟨true,1656626606⟩⟩,
        ⟨⟨false,178947683⟩,⟨false,179545854⟩⟩, ⟨⟨true,16549816⟩,⟨true,16475444⟩⟩,
        ⟨⟨false,1837520⟩,⟨false,1846945⟩⟩, ⟨⟨true,178429⟩,⟨true,176964⟩⟩,
        ⟨⟨false,20003⟩,⟨false,20498⟩⟩, ⟨⟨true,2200⟩,⟨true,1794⟩⟩, ⟨⟨false,82⟩,⟨false,466⟩⟩,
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
    ⟨true, ⟨⟨false,3195574468928⟩,⟨false,3196946268024⟩⟩, [
        ⟨⟨false,3177551910035⟩,⟨false,3178929995158⟩⟩,
        ⟨⟨true,337101985176⟩,⟨true,336739267265⟩⟩,
        ⟨⟨false,35902962548⟩,⟨false,35966330769⟩⟩, ⟨⟨true,3860041667⟩,⟨true,3850425721⟩⟩,
        ⟨⟨false,415262723⟩,⟨false,416622539⟩⟩, ⟨⟨true,45209827⟩,⟨true,45025326⟩⟩,
        ⟨⟨false,4906673⟩,⟨false,4931068⟩⟩, ⟨⟨true,540444⟩,⟨true,537250⟩⟩,
        ⟨⟨false,59077⟩,⟨false,59515⟩⟩, ⟨⟨true,6598⟩,⟨true,6507⟩⟩,
        ⟨⟨false,698⟩,⟨false,754⟩⟩, ⟨⟨true,105⟩,⟨true,56⟩⟩], [
        ⟨⟨false,3195574468928⟩,⟨false,3196946268024⟩⟩,
        ⟨⟨true,339035622773⟩,⟨true,338672163564⟩⟩,
        ⟨⟨false,36111429095⟩,⟨false,36175038751⟩⟩, ⟨⟨true,3882690259⟩,⟨true,3873029648⟩⟩,
        ⟨⟨false,417726084⟩,⟨false,419092897⟩⟩, ⟨⟨true,45480575⟩,⟨true,45295067⟩⟩,
        ⟨⟨false,4936340⟩,⟨false,4960874⟩⟩, ⟨⟨true,543742⟩,⟨true,540526⟩⟩,
        ⟨⟨false,59439⟩,⟨false,59884⟩⟩, ⟨⟨true,6637⟩,⟨true,6548⟩⟩,
        ⟨⟨false,704⟩,⟨false,759⟩⟩, ⟨⟨true,105⟩,⟨true,56⟩⟩, ⟨⟨true,13⟩,⟨false,37⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,4858762550382⟩,⟨false,4860730090116⟩⟩, [
        ⟨⟨false,4835769576733⟩,⟨false,4837746680321⟩⟩,
        ⟨⟨true,464711533197⟩,⟨true,464188820947⟩⟩,
        ⟨⟨false,45813943417⟩,⟨false,45899405827⟩⟩, ⟨⟨true,4641843632⟩,⟨true,4629669984⟩⟩,
        ⟨⟨false,477160062⟩,⟨false,478793157⟩⟩, ⟨⟨true,50200917⟩,⟨true,49988456⟩⟩,
        ⟨⟨false,5308049⟩,⟨false,5335259⟩⟩, ⟨⟨true,573448⟩,⟨true,569951⟩⟩,
        ⟨⟨false,61745⟩,⟨false,62245⟩⟩, ⟨⟨true,6847⟩,⟨true,6704⟩⟩,
        ⟨⟨false,695⟩,⟨false,799⟩⟩, ⟨⟨true,137⟩,⟨true,40⟩⟩], [
        ⟨⟨false,4858762550382⟩,⟨false,4860730090116⟩⟩,
        ⟨⟨true,467036133051⟩,⟨true,466512523231⟩⟩,
        ⟨⟨false,46053453549⟩,⟨false,46139204935⟩⟩, ⟨⟨true,4666988294⟩,⟨true,4654763162⟩⟩,
        ⟨⟨false,479824746⟩,⟨false,481465648⟩⟩, ⟨⟨true,50488165⟩,⟨true,50274608⟩⟩,
        ⟨⟨false,5339061⟩,⟨false,5366420⟩⟩, ⟨⟨true,576858⟩,⟨true,573337⟩⟩,
        ⟨⟨false,62117⟩,⟨false,62626⟩⟩, ⟨⟨true,6889⟩,⟨true,6746⟩⟩,
        ⟨⟨false,701⟩,⟨false,804⟩⟩, ⟨⟨true,137⟩,⟨true,40⟩⟩, ⟨⟨true,29⟩,⟨false,69⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,5696071643585⟩,⟨false,5698280198069⟩⟩, [
        ⟨⟨false,5672104085825⟩,⟨false,5674323376658⟩⟩,
        ⟨⟨true,504479017649⟩,⟨true,503886816416⟩⟩,
        ⟨⟨false,47757386393⟩,⟨false,47849430343⟩⟩, ⟨⟨true,4740086751⟩,⟨true,4727405882⟩⟩,
        ⟨⟨false,482188858⟩,⟨false,483858002⟩⟩, ⟨⟨true,50467135⟩,⟨true,50252186⟩⟩,
        ⟨⟨false,5322088⟩,⟨false,5349491⟩⟩, ⟨⟨true,574239⟩,⟨true,570689⟩⟩,
        ⟨⟨false,61765⟩,⟨false,62313⟩⟩, ⟨⟨true,6879⟩,⟨true,6688⟩⟩,
        ⟨⟨false,679⟩,⟨false,831⟩⟩, ⟨⟨true,169⟩,⟨true,24⟩⟩], [
        ⟨⟨false,5696071643585⟩,⟨false,5698280198069⟩⟩,
        ⟨⟨true,506852661242⟩,⟨true,506259530606⟩⟩,
        ⟨⟨false,47999418373⟩,⟨false,48091757943⟩⟩, ⟨⟨true,4765364305⟩,⟨true,4752631330⟩⟩,
        ⟨⟨false,484860591⟩,⟨false,486537588⟩⟩, ⟨⟨true,50754767⟩,⟨true,50538719⟩⟩,
        ⟨⟨false,5353120⟩,⟨false,5380675⟩⟩, ⟨⟨true,577651⟩,⟨true,574075⟩⟩,
        ⟨⟨false,62137⟩,⟨false,62694⟩⟩, ⟨⟨true,6921⟩,⟨true,6730⟩⟩,
        ⟨⟨false,685⟩,⟨false,836⟩⟩, ⟨⟨true,169⟩,⟨true,24⟩⟩, ⟨⟨true,45⟩,⟨false,101⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,6103810578937⟩,⟨false,6106108117547⟩⟩, [
        ⟨⟨false,6079763380845⟩,⟨false,6082071828797⟩⟩,
        ⟨⟨true,511765231988⟩,⟨true,511142925808⟩⟩,
        ⟨⟨false,47915817361⟩,⟨false,48009166452⟩⟩, ⟨⟨true,4743932302⟩,⟨true,4731202953⟩⟩,
        ⟨⟨false,482284715⟩,⟨false,483955629⟩⟩, ⟨⟨true,50469720⟩,⟨true,50254671⟩⟩,
        ⟨⟨false,5322135⟩,⟨false,5349586⟩⟩, ⟨⟨true,574271⟩,⟨true,570673⟩⟩,
        ⟨⟨false,61749⟩,⟨false,62345⟩⟩, ⟨⟨true,6911⟩,⟨true,6672⟩⟩,
        ⟨⟨false,663⟩,⟨false,863⟩⟩, ⟨⟨true,201⟩,⟨true,8⟩⟩], [
        ⟨⟨false,6103810578937⟩,⟨false,6106108117547⟩⟩,
        ⟨⟨true,514140789215⟩,⟨true,513517548287⟩⟩,
        ⟨⟨false,48157897530⟩,⟨false,48251542623⟩⟩, ⟨⟨true,4769211134⟩,⟨true,4756429659⟩⟩,
        ⟨⟨false,484956484⟩,⟨false,486635248⟩⟩, ⟨⟨true,50757352⟩,⟨true,50541204⟩⟩,
        ⟨⟨false,5353167⟩,⟨false,5380770⟩⟩, ⟨⟨true,577683⟩,⟨true,574059⟩⟩,
        ⟨⟨false,62121⟩,⟨false,62726⟩⟩, ⟨⟨true,6953⟩,⟨true,6714⟩⟩,
        ⟨⟨false,669⟩,⟨false,868⟩⟩, ⟨⟨true,201⟩,⟨true,8⟩⟩, ⟨⟨true,61⟩,⟨false,133⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,6295860475928⟩,⟨false,6298201139794⟩⟩, [
        ⟨⟨false,6271792122075⟩,⟨false,6274143802299⟩⟩,
        ⟨⟨true,509447455114⟩,⟨true,508811883447⟩⟩,
        ⟨⟨false,47957854208⟩,⟨false,48051528663⟩⟩, ⟨⟨true,4743053501⟩,⟨true,4730313989⟩⟩,
        ⟨⟨false,482304551⟩,⟨false,483975823⟩⟩, ⟨⟨true,50469270⟩,⟨true,50254168⟩⟩,
        ⟨⟨false,5322127⟩,⟨false,5349626⟩⟩, ⟨⟨true,574288⟩,⟨true,570642⟩⟩,
        ⟨⟨false,61733⟩,⟨false,62377⟩⟩, ⟨⟨true,6928⟩,⟨true,6641⟩⟩,
        ⟨⟨false,647⟩,⟨false,895⟩⟩, ⟨⟨true,218⟩,⟨false,23⟩⟩], [
        ⟨⟨false,6295860475928⟩,⟨false,6298201139794⟩⟩,
        ⟨⟨true,511822569073⟩,⟨true,511186065201⟩⟩,
        ⟨⟨false,48199944385⟩,⟨false,48293914845⟩⟩, ⟨⟨true,4768332098⟩,⟨true,4755540458⟩⟩,
        ⟨⟨false,484976324⟩,⟨false,486655447⟩⟩, ⟨⟨true,50756902⟩,⟨true,50540701⟩⟩,
        ⟨⟨false,5353159⟩,⟨false,5380810⟩⟩, ⟨⟨true,577700⟩,⟨true,574028⟩⟩,
        ⟨⟨false,62105⟩,⟨false,62758⟩⟩, ⟨⟨true,6970⟩,⟨true,6683⟩⟩,
        ⟨⟨false,653⟩,⟨false,900⟩⟩, ⟨⟨true,218⟩,⟨false,23⟩⟩, ⟨⟨true,77⟩,⟨false,165⟩⟩,
        ⟨⟨true,145⟩,⟨false,95⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,6383354137919⟩,⟨false,6385723577719⟩⟩, [
        ⟨⟨false,6359204143023⟩,⟨false,6361584812441⟩⟩,
        ⟨⟨true,505751737886⟩,⟨true,505110135282⟩⟩,
        ⟨⟨false,48120598465⟩,⟨false,48214745300⟩⟩, ⟨⟨true,4735607582⟩,⟨true,4722838055⟩⟩,
        ⟨⟨false,482657021⟩,⟨false,484330304⟩⟩, ⟨⟨true,50452097⟩,⟨true,50236834⟩⟩,
        ⟨⟨false,5322965⟩,⟨false,5350517⟩⟩, ⟨⟨true,574268⟩,⟨true,570573⟩⟩,
        ⟨⟨false,61717⟩,⟨false,62409⟩⟩, ⟨⟨true,6944⟩,⟨true,6609⟩⟩,
        ⟨⟨false,631⟩,⟨false,927⟩⟩, ⟨⟨true,234⟩,⟨false,55⟩⟩], [
        ⟨⟨false,6383354137919⟩,⟨false,6385723577719⟩⟩,
        ⟨⟨true,508123116979⟩,⟨true,507480586674⟩⟩,
        ⟨⟨false,48362865534⟩,⟨false,48457308276⟩⟩, ⟨⟨true,4760877555⟩,⟨true,4748055882⟩⟩,
        ⟨⟨false,485329223⟩,⟨false,487010359⟩⟩, ⟨⟨true,50739704⟩,⟨true,50523345⟩⟩,
        ⟨⟨false,5353998⟩,⟨false,5381702⟩⟩, ⟨⟨true,577680⟩,⟨true,573958⟩⟩,
        ⟨⟨false,62089⟩,⟨false,62790⟩⟩, ⟨⟨true,6986⟩,⟨true,6651⟩⟩,
        ⟨⟨false,637⟩,⟨false,932⟩⟩, ⟨⟨true,234⟩,⟨false,55⟩⟩, ⟨⟨true,93⟩,⟨false,197⟩⟩,
        ⟨⟨true,161⟩,⟨false,127⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,6421910007095⟩,⟨false,6424296224460⟩⟩, [
        ⟨⟨false,6397656504413⟩,⟨false,6400054098459⟩⟩,
        ⟨⟨true,502954326961⟩,⟨true,502309863873⟩⟩,
        ⟨⟨false,48326979580⟩,⟨false,48421514026⟩⟩, ⟨⟨true,4720165741⟩,⟨true,4707355549⟩⟩,
        ⟨⟨false,483828368⟩,⟨false,485505573⟩⟩, ⟨⟨true,50362092⟩,⟨true,50146415⟩⟩,
        ⟨⟨false,5329949⟩,⟨false,5357580⟩⟩, ⟨⟨true,573739⟩,⟨true,569993⟩⟩,
        ⟨⟨false,61736⟩,⟨false,62476⟩⟩, ⟨⟨true,6960⟩,⟨true,6577⟩⟩,
        ⟨⟨false,615⟩,⟨false,959⟩⟩, ⟨⟨true,250⟩,⟨false,87⟩⟩], [
        ⟨⟨false,6421910007095⟩,⟨false,6424296224460⟩⟩,
        ⟨⟨true,505317961568⟩,⟨true,504672575012⟩⟩,
        ⟨⟨false,48569834124⟩,⟨false,48664664597⟩⟩, ⟨⟨true,4745390561⟩,⟨true,4732528180⟩⟩,
        ⟨⟨false,486504087⟩,⟨false,488189146⟩⟩, ⟨⟨true,50649420⟩,⟨true,50432647⟩⟩,
        ⟨⟨false,5361004⟩,⟨false,5388789⟩⟩, ⟨⟨true,577149⟩,⟨true,573375⟩⟩,
        ⟨⟨false,62108⟩,⟨false,62857⟩⟩, ⟨⟨true,7002⟩,⟨true,6619⟩⟩,
        ⟨⟨false,621⟩,⟨false,964⟩⟩, ⟨⟨true,250⟩,⟨false,87⟩⟩, ⟨⟨true,109⟩,⟨false,229⟩⟩,
        ⟨⟨true,177⟩,⟨false,159⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,6438344476431⟩,⟨false,6440739623127⟩⟩, [
        ⟨⟨false,6414002508550⟩,⟨false,6416409103766⟩⟩,
        ⟨⟨true,501262989797⟩,⟨true,500616954962⟩⟩,
        ⟨⟨false,48503220402⟩,⟨false,48598009795⟩⟩, ⟨⟨true,4701670214⟩,⟨true,4688822220⟩⟩,
        ⟨⟨false,485783267⟩,⟨false,487465554⟩⟩, ⟨⟨true,50154020⟩,⟨true,49937674⟩⟩,
        ⟨⟨false,5352228⟩,⟨false,5379988⟩⟩, ⟨⟨true,571355⟩,⟨true,567553⟩⟩,
        ⟨⟨false,61972⟩,⟨false,62762⟩⟩, ⟨⟨true,6956⟩,⟨true,6525⟩⟩,
        ⟨⟨false,599⟩,⟨false,991⟩⟩, ⟨⟨true,266⟩,⟨false,119⟩⟩], [
        ⟨⟨false,6438344476431⟩,⟨false,6440739623127⟩⟩,
        ⟨⟨true,503617339574⟩,⟨true,502970384310⟩⟩,
        ⟨⟨false,48747056275⟩,⟨false,48842142074⟩⟩, ⟨⟨true,4726790572⟩,⟨true,4713890300⟩⟩,
        ⟨⟨false,488470181⟩,⟨false,490160337⟩⟩, ⟨⟨true,50440140⟩,⟨true,50222693⟩⟩,
        ⟨⟨false,5383415⟩,⟨false,5411324⟩⟩, ⟨⟨true,574750⟩,⟨true,570920⟩⟩,
        ⟨⟨false,62347⟩,⟨false,63145⟩⟩, ⟨⟨true,6998⟩,⟨true,6567⟩⟩,
        ⟨⟨false,605⟩,⟨false,996⟩⟩, ⟨⟨true,266⟩,⟨false,119⟩⟩, ⟨⟨true,125⟩,⟨false,261⟩⟩,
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
        (hz : (⟨⟨false,771772584881⟩,⟨false,782344812071⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 2 bands d0 d1 θ :=
    enclose (p := 2) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,771772584881⟩,⟨false,782344812071⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA112) (ab := accB112)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z88B1
