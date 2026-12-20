import Discharge.CalEarly.P2Z29D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z29B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P2Z29D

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

private def midA : Iv := ⟨⟨false,14659722107579⟩,⟨false,14661801260156⟩⟩
private def halfA : Iv := ⟨⟨false,3795962688294⟩,⟨false,3796010628561⟩⟩
private def midB : Iv := ⟨⟨false,22463936521328⟩,⟨false,22466131733335⟩⟩
private def halfB : Iv := ⟨⟨false,4008251725451⟩,⟨false,4008319844622⟩⟩
private def midDiff : Iv := ⟨⟨true,7804330473181⟩,⟨true,7804214413748⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3886872959285⟩,⟨true,3886813356591⟩⟩,
    ⟨⟨false,129398328207⟩,⟨false,129398758057⟩⟩, ⟨⟨false,817196393⟩,⟨false,817294445⟩⟩,
    ⟨⟨true,15732110⟩,⟨true,15731081⟩⟩, ⟨⟨true,772625⟩,⟨true,772556⟩⟩,
    ⟨⟨false,15014⟩,⟨false,15020⟩⟩, ⟨⟨false,812⟩,⟨false,816⟩⟩, ⟨⟨true,10⟩,⟨true,8⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3886811681556⟩,⟨false,3886874666806⟩⟩,
    ⟨⟨false,131948263553⟩,⟨false,131949259513⟩⟩, ⟨⟨false,1169902744⟩,⟨false,1170000591⟩⟩,
    ⟨⟨true,13625527⟩,⟨true,13625390⟩⟩, ⟨⟨true,1038448⟩,⟨true,1038350⟩⟩,
    ⟨⟨false,10973⟩,⟨false,10977⟩⟩, ⟨⟨false,1341⟩,⟨false,1344⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1151576205740⟩,⟨false,1151902164680⟩⟩, [
        ⟨⟨false,1145389795447⟩,⟨false,1145719404329⟩⟩,
        ⟨⟨true,118547483638⟩,⟨true,118443011243⟩⟩,
        ⟨⟨false,12325702108⟩,⟨false,12344448494⟩⟩, ⟨⟨true,1293413166⟩,⟨true,1290568318⟩⟩,
        ⟨⟨false,135932217⟩,⟨false,136330846⟩⟩, ⟨⟨true,14452225⟩,⟨true,14398835⟩⟩,
        ⟨⟨false,1533470⟩,⟨false,1540436⟩⟩, ⟨⟨true,165056⟩,⟨true,164139⟩⟩,
        ⟨⟨false,17638⟩,⟨false,17786⟩⟩, ⟨⟨true,1946⟩,⟨true,1887⟩⟩,
        ⟨⟨false,182⟩,⟨false,233⟩⟩, ⟨⟨true,48⟩,⟨false,2⟩⟩], [
        ⟨⟨false,1151576205740⟩,⟨false,1151902164680⟩⟩,
        ⟨⟨true,119195317038⟩,⟨true,119090781305⟩⟩,
        ⟨⟨false,12393932080⟩,⟨false,12412734936⟩⟩, ⟨⟨true,1300652319⟩,⟨true,1297795907⟩⟩,
        ⟨⟨false,136701980⟩,⟨false,137102472⟩⟩, ⟨⟨true,14534895⟩,⟨true,14481243⟩⟩,
        ⟨⟨false,1542330⟩,⟨false,1549342⟩⟩, ⟨⟨true,166017⟩,⟨true,165097⟩⟩,
        ⟨⟨false,17742⟩,⟨false,17891⟩⟩, ⟨⟨true,1956⟩,⟨true,1896⟩⟩,
        ⟨⟨false,184⟩,⟨false,233⟩⟩, ⟨⟨true,49⟩,⟨false,2⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1947007733521⟩,⟨false,1947508208457⟩⟩, [
        ⟨⟨false,1938578265945⟩,⟨false,1939084496162⟩⟩,
        ⟨⟨true,177810355761⟩,⟨true,177643556643⟩⟩,
        ⟨⟨false,16798694636⟩,⟨false,16826224010⟩⟩, ⟨⟨true,1636341686⟩,⟨true,1632486944⟩⟩,
        ⟨⟨false,162355134⟩,⟨false,162860078⟩⟩, ⟨⟨true,16525549⟩,⟨true,16461467⟩⟩,
        ⟨⟨false,1695968⟩,⟨false,1704002⟩⟩, ⟨⟨true,178085⟩,⟨true,177036⟩⟩,
        ⟨⟨false,18650⟩,⟨false,18853⟩⟩, ⟨⟨true,2055⟩,⟨true,1946⟩⟩,
        ⟨⟨false,168⟩,⟨false,267⟩⟩, ⟨⟨true,80⟩,⟨false,18⟩⟩], [
        ⟨⟨false,1947007733521⟩,⟨false,1947508208457⟩⟩,
        ⟨⟨true,178629665336⟩,⟨true,178462791413⟩⟩,
        ⟨⟨false,16880175452⟩,⟨false,16907776454⟩⟩, ⟨⟨true,1644617634⟩,⟨true,1640748954⟩⟩,
        ⟨⟨false,163206401⟩,⟨false,163713491⟩⟩, ⟨⟨true,16614727⟩,⟨true,16550350⟩⟩,
        ⟨⟨false,1705349⟩,⟨false,1713435⟩⟩, ⟨⟨true,179086⟩,⟨true,178035⟩⟩,
        ⟨⟨false,18757⟩,⟨false,18961⟩⟩, ⟨⟨true,2065⟩,⟨true,1956⟩⟩,
        ⟨⟨false,170⟩,⟨false,267⟩⟩, ⟨⟨true,81⟩,⟨false,18⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2480346741816⟩,⟨false,2480930592744⟩⟩, [
        ⟨⟨false,2471341545299⟩,⟨false,2471932057925⟩⟩,
        ⟨⟨true,202176923278⟩,⟨true,201972953750⟩⟩,
        ⟨⟨false,17946783091⟩,⟨false,17977845082⟩⟩, ⟨⟨true,1692376187⟩,⟨true,1688254138⟩⟩,
        ⟨⟨false,165131987⟩,⟨false,165655494⟩⟩, ⟨⟨true,16667982⟩,⟨true,16602642⟩⟩,
        ⟨⟨false,1703255⟩,⟨false,1711405⟩⟩, ⟨⟨true,178497⟩,⟨true,177395⟩⟩,
        ⟨⟨false,18650⟩,⟨false,18901⟩⟩, ⟨⟨true,2087⟩,⟨true,1930⟩⟩,
        ⟨⟨false,152⟩,⟨false,299⟩⟩, ⟨⟨true,112⟩,⟨false,34⟩⟩], [
        ⟨⟨false,2480346741816⟩,⟨false,2480930592744⟩⟩,
        ⟨⟨true,203024204030⟩,⟨true,202820153578⟩⟩,
        ⟨⟨false,18029656396⟩,⟨false,18060793004⟩⟩, ⟨⟨true,1700723232⟩,⟨true,1696586949⟩⟩,
        ⟨⟨false,165986917⟩,⟨false,166512594⟩⟩, ⟨⟨true,16757354⟩,⟨true,16691719⟩⟩,
        ⟨⟨false,1712645⟩,⟨false,1720848⟩⟩, ⟨⟨true,179498⟩,⟨true,178395⟩⟩,
        ⟨⟨false,18757⟩,⟨false,19009⟩⟩, ⟨⟨true,2097⟩,⟨true,1940⟩⟩,
        ⟨⟨false,154⟩,⟨false,299⟩⟩, ⟨⟨true,113⟩,⟨false,34⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2827478453644⟩,⟨false,2828094881340⟩⟩, [
        ⟨⟨false,2818413454074⟩,⟨false,2819036709668⟩⟩,
        ⟨⟨true,207927285427⟩,⟨true,207700868901⟩⟩,
        ⟨⟨false,18065737353⟩,⟨false,18097737082⟩⟩, ⟨⟨true,1695146318⟩,⟨true,1690990798⟩⟩,
        ⟨⟨false,165198595⟩,⟨false,165723293⟩⟩, ⟨⟨true,16669723⟩,⟨true,16604306⟩⟩,
        ⟨⟨false,1703278⟩,⟨false,1711476⟩⟩, ⟨⟨true,178529⟩,⟨true,177379⟩⟩,
        ⟨⟨false,18634⟩,⟨false,18933⟩⟩, ⟨⟨true,2119⟩,⟨true,1914⟩⟩,
        ⟨⟨false,136⟩,⟨false,331⟩⟩, ⟨⟨true,144⟩,⟨false,50⟩⟩], [
        ⟨⟨false,2827478453644⟩,⟨false,2828094881340⟩⟩,
        ⟨⟨true,208775944571⟩,⟨true,208549444139⟩⟩,
        ⟨⟨false,18148644142⟩,⟨false,18180718731⟩⟩, ⟨⟨true,1703494217⟩,⟨true,1699324454⟩⟩,
        ⟨⟨false,166053548⟩,⟨false,166580414⟩⟩, ⟨⟨true,16759095⟩,⟨true,16693383⟩⟩,
        ⟨⟨false,1712668⟩,⟨false,1720919⟩⟩, ⟨⟨true,179530⟩,⟨true,178379⟩⟩,
        ⟨⟨false,18741⟩,⟨false,19041⟩⟩, ⟨⟨true,2129⟩,⟨true,1924⟩⟩,
        ⟨⟨false,138⟩,⟨false,331⟩⟩, ⟨⟨true,145⟩,⟨false,50⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,3046789913476⟩,⟨false,3047427747906⟩⟩, [
        ⟨⟨false,3037699007305⟩,⟨false,3038343786610⟩⟩,
        ⟨⟨true,205123760879⟩,⟨true,204883439980⟩⟩,
        ⟨⟨false,18117231689⟩,⟨false,18149622977⟩⟩, ⟨⟨true,1694066275⟩,⟨true,1689898182⟩⟩,
        ⟨⟨false,165222921⟩,⟨false,165748061⟩⟩, ⟨⟨true,16669168⟩,⟨true,16603697⟩⟩,
        ⟨⟨false,1703272⟩,⟨false,1711519⟩⟩, ⟨⟨true,178545⟩,⟨true,177347⟩⟩,
        ⟨⟨false,18618⟩,⟨false,18965⟩⟩, ⟨⟨true,2135⟩,⟨true,1882⟩⟩,
        ⟨⟨false,120⟩,⟨false,363⟩⟩, ⟨⟨true,160⟩,⟨false,82⟩⟩], [
        ⟨⟨false,3046789913476⟩,⟨false,3047427747906⟩⟩,
        ⟨⟨true,205971875158⟩,⟨true,205731473617⟩⟩,
        ⟨⟨false,18200150718⟩,⟨false,18232616938⟩⟩, ⟨⟨true,1702413885⟩,⟨true,1698231544⟩⟩,
        ⟨⟨false,166077881⟩,⟨false,166605191⟩⟩, ⟨⟨true,16758540⟩,⟨true,16692774⟩⟩,
        ⟨⟨false,1712663⟩,⟨false,1720962⟩⟩, ⟨⟨true,179546⟩,⟨true,178347⟩⟩,
        ⟨⟨false,18725⟩,⟨false,19073⟩⟩, ⟨⟨true,2145⟩,⟨true,1892⟩⟩,
        ⟨⟨false,122⟩,⟨false,363⟩⟩, ⟨⟨true,161⟩,⟨false,82⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩,
        ⟨⟨true,144⟩,⟨false,96⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,3181283616329⟩,⟨false,3181945519702⟩⟩, [
        ⟨⟨false,3172067129466⟩,⟨false,3172736284084⟩⟩,
        ⟨⟨true,199437199034⟩,⟨true,199188006599⟩⟩,
        ⟨⟨false,18367614977⟩,⟨false,18400679426⟩⟩, ⟨⟨true,1682634748⟩,⟨true,1678420114⟩⟩,
        ⟨⟨false,165761838⟩,⟨false,166290121⟩⟩, ⟨⟨true,16643065⟩,⟨true,16577362⟩⟩,
        ⟨⟨false,1704547⟩,⟨false,1712850⟩⟩, ⟨⟨true,178503⟩,⟨true,177257⟩⟩,
        ⟨⟨false,18602⟩,⟨false,18997⟩⟩, ⟨⟨true,2151⟩,⟨true,1850⟩⟩,
        ⟨⟨false,104⟩,⟨false,395⟩⟩, ⟨⟨true,176⟩,⟨false,114⟩⟩], [
        ⟨⟨false,3181283616329⟩,⟨false,3181945519702⟩⟩,
        ⟨⟨true,200279578586⟩,⟨true,200030313630⟩⟩,
        ⟨⟨false,18450804488⟩,⟨false,18483943713⟩⟩, ⟨⟨true,1690969260⟩,⟨true,1686740340⟩⟩,
        ⟨⟨false,166617449⟩,⟨false,167147903⟩⟩, ⟨⟨true,16732403⟩,⟨true,16666405⟩⟩,
        ⟨⟨false,1713939⟩,⟨false,1722297⟩⟩, ⟨⟨true,179504⟩,⟨true,178257⟩⟩,
        ⟨⟨false,18709⟩,⟨false,19105⟩⟩, ⟨⟨true,2161⟩,⟨true,1860⟩⟩,
        ⟨⟨false,106⟩,⟨false,395⟩⟩, ⟨⟨true,177⟩,⟨false,114⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩,
        ⟨⟨true,160⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,3261346765964⟩,⟨false,3262029619504⟩⟩, [
        ⟨⟨false,3251919567310⟩,⟨false,3252609968663⟩⟩,
        ⟨⟨true,193685060680⟩,⟨true,193430085118⟩⟩,
        ⟨⟨false,18787782182⟩,⟨false,18821595936⟩⟩, ⟨⟨true,1651519073⟩,⟨true,1647227784⟩⟩,
        ⟨⟨false,168096533⟩,⟨false,168632602⟩⟩, ⟨⟨true,16465700⟩,⟨true,16399196⟩⟩,
        ⟨⟨false,1718163⟩,⟨false,1726577⟩⟩, ⟨⟨true,177468⟩,⟨true,176168⟩⟩,
        ⟨⟨false,18661⟩,⟨false,19105⟩⟩, ⟨⟨true,2166⟩,⟨true,1817⟩⟩, ⟨⟨false,88⟩,⟨false,427⟩⟩,
        ⟨⟨true,192⟩,⟨false,146⟩⟩], [
        ⟨⟨false,3261346765964⟩,⟨false,3262029619504⟩⟩,
        ⟨⟨true,194511836668⟩,⟨true,194256797248⟩⟩,
        ⟨⟨false,18872142693⟩,⟨false,18906031228⟩⟩, ⟨⟨true,1659764601⟩,⟨true,1655458960⟩⟩,
        ⟨⟨false,168958982⟩,⟨false,169497241⟩⟩, ⟨⟨true,16554506⟩,⟨true,16487705⟩⟩,
        ⟨⟨false,1727601⟩,⟨false,1736065⟩⟩, ⟨⟨true,178465⟩,⟨true,177163⟩⟩,
        ⟨⟨false,18769⟩,⟨false,19213⟩⟩, ⟨⟨true,2176⟩,⟨true,1827⟩⟩, ⟨⟨false,90⟩,⟨false,427⟩⟩,
        ⟨⟨true,193⟩,⟨false,146⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩, ⟨⟨true,176⟩,⟨false,160⟩⟩,
        ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,3307611858773⟩,⟨false,3308310708165⟩⟩, [
        ⟨⟨false,3297943018555⟩,⟨false,3298649627870⟩⟩,
        ⟨⟨true,188994351010⟩,⟨true,188735564914⟩⟩,
        ⟨⟨false,19269217652⟩,⟨false,19303704938⟩⟩, ⟨⟨true,1601756391⟩,⟨true,1597369101⟩⟩,
        ⟨⟨false,173276072⟩,⟨false,173824716⟩⟩, ⟨⟨true,15922959⟩,⟨true,15854771⟩⟩,
        ⟨⟨false,1775398⟩,⟨false,1784056⟩⟩, ⟨⟨true,171413⟩,⟨true,170041⟩⟩,
        ⟨⟨false,19284⟩,⟨false,19781⟩⟩, ⟨⟨true,2119⟩,⟨true,1722⟩⟩, ⟨⟨false,73⟩,⟨false,460⟩⟩,
        ⟨⟨true,208⟩,⟨false,178⟩⟩], [
        ⟨⟨false,3307611858773⟩,⟨false,3308310708165⟩⟩,
        ⟨⟨true,189796150613⟩,⟨true,189537306620⟩⟩,
        ⟨⟨false,19356177937⟩,⟨false,19390740647⟩⟩, ⟨⟨true,1609729455⟩,⟨true,1605327631⟩⟩,
        ⟨⟨false,174167262⟩,⟨false,174718134⟩⟩, ⟨⟨true,16008714⟩,⟨true,15940223⟩⟩,
        ⟨⟨false,1785163⟩,⟨false,1793869⟩⟩, ⟨⟨true,172375⟩,⟨true,170999⟩⟩,
        ⟨⟨false,19397⟩,⟨false,19894⟩⟩, ⟨⟨true,2129⟩,⟨true,1732⟩⟩, ⟨⟨false,75⟩,⟨false,460⟩⟩,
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
    ⟨true, ⟨⟨false,3085663575020⟩,⟨false,3086971631343⟩⟩, [
        ⟨⟨false,3068296541883⟩,⟨false,3069611626881⟩⟩,
        ⟨⟨true,325173119616⟩,⟨true,324817659596⟩⟩,
        ⟨⟨false,34595640751⟩,⟨false,34658058372⟩⟩, ⟨⟨true,3715858822⟩,⟨true,3706376480⟩⟩,
        ⟨⟨false,399317374⟩,⟨false,400657960⟩⟩, ⟨⟨true,43434272⟩,⟨true,43252543⟩⟩,
        ⟨⟨false,4708755⟩,⟨false,4732758⟩⟩, ⟨⟨true,518208⟩,⟨true,515069⟩⟩,
        ⟨⟨false,56580⟩,⟨false,57014⟩⟩, ⟨⟨true,6314⟩,⟨true,6225⟩⟩,
        ⟨⟨false,666⟩,⟨false,721⟩⟩, ⟨⟨true,102⟩,⟨true,54⟩⟩], [
        ⟨⟨false,3085663575020⟩,⟨false,3086971631343⟩⟩,
        ⟨⟨true,327034431860⟩,⟨true,326678320682⟩⟩,
        ⟨⟨false,34796110765⟩,⟨false,34858758281⟩⟩, ⟨⟨true,3737616777⟩,⟨true,3728091305⟩⟩,
        ⟨⟨false,401681471⟩,⟨false,403028844⟩⟩, ⟨⟨true,43693869⟩,⟨true,43511153⟩⟩,
        ⟨⟨false,4737175⟩,⟨false,4761314⟩⟩, ⟨⟨true,521362⟩,⟨true,518203⟩⟩,
        ⟨⟨false,56928⟩,⟨false,57362⟩⟩, ⟨⟨true,6353⟩,⟨true,6265⟩⟩,
        ⟨⟨false,672⟩,⟨false,726⟩⟩, ⟨⟨true,102⟩,⟨true,54⟩⟩, ⟨⟨true,13⟩,⟨false,37⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,4707234429053⟩,⟨false,4709114740477⟩⟩, [
        ⟨⟨false,4685032747288⟩,⟨false,4686923637961⟩⟩,
        ⟨⟨true,449441739784⟩,⟨true,448927286203⟩⟩,
        ⟨⟨false,44235309276⟩,⟨false,44319754644⟩⟩, ⟨⟨true,4475427751⟩,⟨true,4463396023⟩⟩,
        ⟨⟨false,459379909⟩,⟨false,460992539⟩⟩, ⟨⟨true,48272624⟩,⟨true,48063103⟩⟩,
        ⟨⟨false,5097360⟩,⟨false,5124155⟩⟩, ⟨⟨true,550137⟩,⟨true,546693⟩⟩,
        ⟨⟨false,59155⟩,⟨false,59653⟩⟩, ⟨⟨true,6554⟩,⟨true,6415⟩⟩,
        ⟨⟨false,662⟩,⟨false,766⟩⟩, ⟨⟨true,134⟩,⟨true,38⟩⟩], [
        ⟨⟨false,4707234429053⟩,⟨false,4709114740477⟩⟩,
        ⟨⟨true,451682870172⟩,⟨true,451167630275⟩⟩,
        ⟨⟨false,44465904470⟩,⟨false,44550625466⟩⟩, ⟨⟨true,4499605228⟩,⟨true,4487523726⟩⟩,
        ⟨⟨false,461938937⟩,⟨false,463559146⟩⟩, ⟨⟨true,48548176⟩,⟨true,48337586⟩⟩,
        ⟨⟨false,5127086⟩,⟨false,5154020⟩⟩, ⟨⟨true,553396⟩,⟨true,549933⟩⟩,
        ⟨⟨false,59513⟩,⟨false,60010⟩⟩, ⟨⟨true,6594⟩,⟨true,6455⟩⟩,
        ⟨⟨false,668⟩,⟨false,771⟩⟩, ⟨⟨true,134⟩,⟨true,38⟩⟩, ⟨⟨true,29⟩,⟨false,69⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,5531624643847⟩,⟨false,5533737948225⟩⟩, [
        ⟨⟨false,5508466203673⟩,⟨false,5510591349561⟩⟩,
        ⟨⟨true,488537190123⟩,⟨true,487952662112⟩⟩,
        ⟨⟨false,46143009872⟩,⟨false,46234092188⟩⟩, ⟨⟨true,4571741986⟩,⟨true,4559199897⟩⟩,
        ⟨⟨false,464302711⟩,⟨false,465951516⟩⟩, ⟨⟨true,48532956⟩,⟨true,48320941⟩⟩,
        ⟨⟨false,5111066⟩,⟨false,5138059⟩⟩, ⟨⟨true,550910⟩,⟨true,547409⟩⟩,
        ⟨⟨false,59175⟩,⟨false,59721⟩⟩, ⟨⟨true,6586⟩,⟨true,6399⟩⟩,
        ⟨⟨false,646⟩,⟨false,798⟩⟩, ⟨⟨true,166⟩,⟨true,22⟩⟩], [
        ⟨⟨false,5531624643847⟩,⟨false,5533737948225⟩⟩,
        ⟨⟨true,490826396395⟩,⟨true,490241054013⟩⟩,
        ⟨⟨false,46376073994⟩,⟨false,46467438408⟩⟩, ⟨⟨true,4596049412⟩,⟨true,4583456927⟩⟩,
        ⟨⟨false,466868622⟩,⟨false,468525056⟩⟩, ⟨⟨true,48808885⟩,⟨true,48595797⟩⟩,
        ⟨⟨false,5140813⟩,⟨false,5167945⟩⟩, ⟨⟨true,554170⟩,⟨true,550652⟩⟩,
        ⟨⟨false,59533⟩,⟨false,60078⟩⟩, ⟨⟨true,6626⟩,⟨true,6439⟩⟩,
        ⟨⟨false,652⟩,⟨false,803⟩⟩, ⟨⟨true,166⟩,⟨true,22⟩⟩, ⟨⟨true,45⟩,⟨false,101⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,5937076397058⟩,⟨false,5939276096097⟩⟩, [
        ⟨⟨false,5913839120067⟩,⟨false,5916050851717⟩⟩,
        ⟨⟨true,495763185373⟩,⟨true,495147842412⟩⟩,
        ⟨⟨false,46299805493⟩,⟨false,46392213991⟩⟩, ⟨⟨true,4575542748⟩,⟨true,4562951629⟩⟩,
        ⟨⟨false,464397287⟩,⟨false,466047869⟩⟩, ⟨⟨true,48535504⟩,⟨true,48323391⟩⟩,
        ⟨⟨false,5111113⟩,⟨false,5138154⟩⟩, ⟨⟨true,550942⟩,⟨true,547393⟩⟩,
        ⟨⟨false,59159⟩,⟨false,59753⟩⟩, ⟨⟨true,6618⟩,⟨true,6383⟩⟩,
        ⟨⟨false,630⟩,⟨false,830⟩⟩, ⟨⟨true,198⟩,⟨true,6⟩⟩], [
        ⟨⟨false,5937076397058⟩,⟨false,5939276096097⟩⟩,
        ⟨⟨true,498054282585⟩,⟨true,497438120219⟩⟩,
        ⟨⟨false,46532917164⟩,⟨false,46625608142⟩⟩, ⟨⟨true,4599851430⟩,⟨true,4587209900⟩⟩,
        ⟨⟨false,466963229⟩,⟨false,468621443⟩⟩, ⟨⟨true,48811433⟩,⟨true,48598247⟩⟩,
        ⟨⟨false,5140860⟩,⟨false,5168040⟩⟩, ⟨⟨true,554202⟩,⟨true,550636⟩⟩,
        ⟨⟨false,59517⟩,⟨false,60110⟩⟩, ⟨⟨true,6658⟩,⟨true,6423⟩⟩,
        ⟨⟨false,636⟩,⟨false,835⟩⟩, ⟨⟨true,198⟩,⟨true,6⟩⟩, ⟨⟨true,61⟩,⟨false,133⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,6129979234778⟩,⟨false,6132221234147⟩⟩, [
        ⟨⟨false,6106720659272⟩,⟨false,6108974804479⟩⟩,
        ⟨⟨true,493430926254⟩,⟨true,492801811841⟩⟩,
        ⟨⟨false,46342114877⟩,⟨false,46434862212⟩⟩, ⟨⟨true,4574658335⟩,⟨true,4562056660⟩⟩,
        ⟨⟨false,464417240⟩,⟨false,466068198⟩⟩, ⟨⟨true,48535052⟩,⟨true,48322884⟩⟩,
        ⟨⟨false,5111105⟩,⟨false,5138194⟩⟩, ⟨⟨true,550959⟩,⟨true,547362⟩⟩,
        ⟨⟨false,59143⟩,⟨false,59785⟩⟩, ⟨⟨true,6635⟩,⟨true,6352⟩⟩,
        ⟨⟨false,614⟩,⟨false,862⟩⟩, ⟨⟨true,215⟩,⟨false,25⟩⟩], [
        ⟨⟨false,6129979234778⟩,⟨false,6132221234147⟩⟩,
        ⟨⟨true,495721577258⟩,⟨true,495091646053⟩⟩,
        ⟨⟨false,46575236615⟩,⟨false,46668266440⟩⟩, ⟨⟨true,4598966777⟩,⟨true,4586314688⟩⟩,
        ⟨⟨false,466983191⟩,⟨false,468641778⟩⟩, ⟨⟨true,48810981⟩,⟨true,48597740⟩⟩,
        ⟨⟨false,5140852⟩,⟨false,5168080⟩⟩, ⟨⟨true,554219⟩,⟨true,550605⟩⟩,
        ⟨⟨false,59501⟩,⟨false,60142⟩⟩, ⟨⟨true,6675⟩,⟨true,6392⟩⟩,
        ⟨⟨false,620⟩,⟨false,867⟩⟩, ⟨⟨true,215⟩,⟨false,25⟩⟩, ⟨⟨true,77⟩,⟨false,165⟩⟩,
        ⟨⟨true,145⟩,⟨false,95⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,6218761519456⟩,⟨false,6221032191909⟩⟩, [
        ⟨⟨false,6195420121121⟩,⟨false,6197703164773⟩⟩,
        ⟨⟨true,489681392484⟩,⟨true,489045940419⟩⟩,
        ⟨⟨false,46507197052⟩,⟨false,46600441403⟩⟩, ⟨⟨true,4567107374⟩,⟨true,4554474022⟩⟩,
        ⟨⟨false,464774566⟩,⟨false,466427640⟩⟩, ⟨⟨true,48517648⟩,⟨true,48305313⟩⟩,
        ⟨⟨false,5111953⟩,⟨false,5139096⟩⟩, ⟨⟨true,550937⟩,⟨true,547292⟩⟩,
        ⟨⟨false,59127⟩,⟨false,59817⟩⟩, ⟨⟨true,6651⟩,⟨true,6320⟩⟩,
        ⟨⟨false,598⟩,⟨false,894⟩⟩, ⟨⟨true,231⟩,⟨false,57⟩⟩], [
        ⟨⟨false,6218761519456⟩,⟨false,6221032191909⟩⟩,
        ⟨⟨true,491968255506⟩,⟨true,491331991453⟩⟩,
        ⟨⟨false,46740498142⟩,⟨false,46834024885⟩⟩, ⟨⟨true,4591407069⟩,⟨true,4578723296⟩⟩,
        ⟨⟨false,467340955⟩,⟨false,469001660⟩⟩, ⟨⟨true,48793555⟩,⟨true,48580148⟩⟩,
        ⟨⟨false,5141702⟩,⟨false,5168983⟩⟩, ⟨⟨true,554197⟩,⟨true,550535⟩⟩,
        ⟨⟨false,59485⟩,⟨false,60174⟩⟩, ⟨⟨true,6691⟩,⟨true,6360⟩⟩,
        ⟨⟨false,604⟩,⟨false,899⟩⟩, ⟨⟨true,231⟩,⟨false,57⟩⟩, ⟨⟨true,93⟩,⟨false,197⟩⟩,
        ⟨⟨true,161⟩,⟨false,127⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,6258291166474⟩,⟨false,6260578779082⟩⟩, [
        ⟨⟨false,6234843750168⟩,⟨false,6237143891842⟩⟩,
        ⟨⟨true,486814825901⟩,⟨true,486176345776⟩⟩,
        ⟨⟨false,46718569200⟩,⟨false,46812224651⟩⟩, ⟨⟨true,4551300526⟩,⟨true,4538624013⟩⟩,
        ⟨⟨false,465972947⟩,⟨false,467630181⟩⟩, ⟨⟨true,48425617⟩,⟨true,48212846⟩⟩,
        ⟨⟨false,5119088⟩,⟨false,5146314⟩⟩, ⟨⟨true,550398⟩,⟨true,546703⟩⟩,
        ⟨⟨false,59147⟩,⟨false,59885⟩⟩, ⟨⟨true,6667⟩,⟨true,6288⟩⟩,
        ⟨⟨false,582⟩,⟨false,926⟩⟩, ⟨⟨true,247⟩,⟨false,89⟩⟩], [
        ⟨⟨false,6258291166474⟩,⟨false,6260578779082⟩⟩,
        ⟨⟨true,489093760866⟩,⟨true,488454473364⟩⟩,
        ⟨⟨false,46952471362⟩,⟨false,47046409321⟩⟩, ⟨⟨true,4575554043⟩,⟨true,4562827077⟩⟩,
        ⟨⟨false,468542927⟩,⟨false,470207797⟩⟩, ⟨⟨true,48701241⟩,⟨true,48487396⟩⟩,
        ⟨⟨false,5148862⟩,⟨false,5176224⟩⟩, ⟨⟨true,553657⟩,⟨true,549944⟩⟩,
        ⟨⟨false,59505⟩,⟨false,60242⟩⟩, ⟨⟨true,6707⟩,⟨true,6328⟩⟩,
        ⟨⟨false,588⟩,⟨false,931⟩⟩, ⟨⟨true,247⟩,⟨false,89⟩⟩, ⟨⟨true,109⟩,⟨false,229⟩⟩,
        ⟨⟨true,177⟩,⟨false,159⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,6275317783697⟩,⟨false,6277614523192⟩⟩, [
        ⟨⟨false,6251778837110⟩,⟨false,6254088184676⟩⟩,
        ⟨⟨true,485063751291⟩,⟨true,484423610120⟩⟩,
        ⟨⟨false,46900907887⟩,⟨false,46994835990⟩⟩, ⟨⟨true,4532178340⟩,⟨true,4519461402⟩⟩,
        ⟨⟨false,467992670⟩,⟨false,469655337⟩⟩, ⟨⟨true,48210796⟩,⟨true,47997309⟩⟩,
        ⟨⟨false,5142076⟩,⟨false,5169431⟩⟩, ⟨⟨true,547942⟩,⟨true,544188⟩⟩,
        ⟨⟨false,59394⟩,⟨false,60180⟩⟩, ⟨⟨true,6663⟩,⟨true,6236⟩⟩,
        ⟨⟨false,566⟩,⟨false,958⟩⟩, ⟨⟨true,263⟩,⟨false,121⟩⟩], [
        ⟨⟨false,6275317783697⟩,⟨false,6277614523192⟩⟩,
        ⟨⟨true,487333086426⟩,⟨true,486692141250⟩⟩,
        ⟨⟨false,47135823964⟩,⟨false,47230034960⟩⟩, ⟨⟨true,4556324001⟩,⟨true,4543556519⟩⟩,
        ⟨⟨false,470574203⟩,⟨false,472244523⟩⟩, ⟨⟨true,48485174⟩,⟨true,48270610⟩⟩,
        ⟨⟨false,5171984⟩,⟨false,5199479⟩⟩, ⟨⟨true,551185⟩,⟨true,547413⟩⟩,
        ⟨⟨false,59752⟩,⟨false,60538⟩⟩, ⟨⟨true,6703⟩,⟨true,6276⟩⟩,
        ⟨⟨false,572⟩,⟨false,963⟩⟩, ⟨⟨true,263⟩,⟨false,121⟩⟩, ⟨⟨true,125⟩,⟨false,261⟩⟩,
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
        (hz : (⟨⟨true,475750223557⟩,⟨true,465177996367⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 2 bands d0 d1 θ :=
    enclose (p := 2) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,475750223557⟩,⟨true,465177996367⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA112) (ab := accB112)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z29B1
