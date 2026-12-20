import Discharge.CalEarly.P2Z51D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z51B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P2Z51D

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

private def midA : Iv := ⟨⟨false,14749051136544⟩,⟨false,14751129176750⟩⟩
private def halfA : Iv := ⟨⟨false,3798006410142⟩,⟨false,3798054086123⟩⟩
private def midB : Iv := ⟨⟨false,22558224505097⟩,⟨false,22560418133179⟩⟩
private def halfB : Iv := ⟨⟨false,4011166958407⟩,⟨false,4011234870310⟩⟩
private def midDiff : Iv := ⟨⟨true,7809288956430⟩,⟨true,7809173368550⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3889441434981⟩,⟨true,3889381577059⟩⟩,
    ⟨⟨false,129416403611⟩,⟨false,129416827394⟩⟩, ⟨⟨false,821409873⟩,⟨false,821507813⟩⟩,
    ⟨⟨true,15688399⟩,⟨true,15687382⟩⟩, ⟨⟨true,775352⟩,⟨true,775284⟩⟩,
    ⟨⟨false,14941⟩,⟨false,14947⟩⟩, ⟨⟨false,816⟩,⟨false,819⟩⟩, ⟨⟨true,10⟩,⟨true,8⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3889381553852⟩,⟨false,3889441490660⟩⟩,
    ⟨⟨false,131990645174⟩,⟨false,131991634503⟩⟩, ⟨⟨false,1174102842⟩,⟨false,1174200583⟩⟩,
    ⟨⟨true,13620120⟩,⟨true,13619993⟩⟩, ⟨⟨true,1042435⟩,⟨true,1042337⟩⟩,
    ⟨⟨false,10939⟩,⟨false,10943⟩⟩, ⟨⟨false,1350⟩,⟨false,1353⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1163822876917⟩,⟨false,1164153134648⟩⟩, [
        ⟨⟨false,1157574861006⟩,⟨false,1157908823322⟩⟩,
        ⟨⟨true,119768338883⟩,⟨true,119662350243⟩⟩,
        ⟨⟨false,12448407252⟩,⟨false,12467423005⟩⟩, ⟨⟨true,1305867183⟩,⟨true,1302982429⟩⟩,
        ⟨⟨false,137194434⟩,⟨false,137598498⟩⟩, ⟨⟨true,14581859⟩,⟨true,14527768⟩⟩,
        ⟨⟨false,1546693⟩,⟨false,1553753⟩⟩, ⟨⟨true,166429⟩,⟨true,165500⟩⟩,
        ⟨⟨false,17782⟩,⟨false,17929⟩⟩, ⟨⟨true,1961⟩,⟨true,1900⟩⟩,
        ⟨⟨false,184⟩,⟨false,235⟩⟩, ⟨⟨true,49⟩,⟨false,2⟩⟩], [
        ⟨⟨false,1163822876917⟩,⟨false,1164153134648⟩⟩,
        ⟨⟨true,120422405823⟩,⟨true,120316353200⟩⟩,
        ⟨⟨false,12517270978⟩,⟨false,12536343954⟩⟩, ⟨⟨true,1313171228⟩,⟨true,1310274754⟩⟩,
        ⟨⟨false,137970838⟩,⟨false,138376788⟩⟩, ⟨⟨true,14665219⟩,⟨true,14610855⟩⟩,
        ⟨⟨false,1555629⟩,⟨false,1562723⟩⟩, ⟨⟨true,167398⟩,⟨true,166465⟩⟩,
        ⟨⟨false,17884⟩,⟨false,18034⟩⟩, ⟨⟨true,1970⟩,⟨true,1913⟩⟩,
        ⟨⟨false,185⟩,⟨false,235⟩⟩, ⟨⟨true,49⟩,⟨false,2⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1965345819864⟩,⟨false,1965852553963⟩⟩, [
        ⟨⟨false,1956839721439⟩,⟨false,1957352289403⟩⟩,
        ⟨⟨true,179456473055⟩,⟨true,179287410264⟩⟩,
        ⟨⟨false,16951337708⟩,⟨false,16979237141⟩⟩, ⟨⟨true,1650935094⟩,⟨true,1647029475⟩⟩,
        ⟨⟨false,163769654⟩,⟨false,164281121⟩⟩, ⟨⟨true,16666238⟩,⟨true,16601345⟩⟩,
        ⟨⟨false,1709981⟩,⟨false,1718122⟩⟩, ⟨⟨true,179515⟩,⟨true,178453⟩⟩,
        ⟨⟨false,18797⟩,⟨false,19000⟩⟩, ⟨⟨true,2070⟩,⟨true,1960⟩⟩,
        ⟨⟨false,170⟩,⟨false,269⟩⟩, ⟨⟨true,81⟩,⟨false,18⟩⟩], [
        ⟨⟨false,1965345819864⟩,⟨false,1965852553963⟩⟩,
        ⟨⟨true,180283084536⟩,⟨true,180113946222⟩⟩,
        ⟨⟨false,17033528724⟩,⟨false,17061500687⟩⟩, ⟨⟨true,1659281453⟩,⟨true,1655361719⟩⟩,
        ⟨⟨false,164627955⟩,⟨false,165141603⟩⟩, ⟨⟨true,16756135⟩,⟨true,16690936⟩⟩,
        ⟨⟨false,1719435⟩,⟨false,1727616⟩⟩, ⟨⟨true,180526⟩,⟨true,179460⟩⟩,
        ⟨⟨false,18903⟩,⟨false,19109⟩⟩, ⟨⟨true,2079⟩,⟨true,1973⟩⟩,
        ⟨⟨false,171⟩,⟨false,269⟩⟩, ⟨⟨true,81⟩,⟨false,18⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2501169106346⟩,⟨false,2501760056505⟩⟩, [
        ⟨⟨false,2492085528214⟩,⟨false,2492683225891⟩⟩,
        ⟨⟨true,203916238932⟩,⟨true,203709660007⟩⟩,
        ⟨⟨false,18102904940⟩,⟨false,18134365875⟩⟩, ⟨⟨true,1707098774⟩,⟨true,1702923939⟩⟩,
        ⟨⟨false,166550830⟩,⟨false,167080977⟩⟩, ⟨⟨true,16808799⟩,⟨true,16742638⟩⟩,
        ⟨⟨false,1717270⟩,⟨false,1725525⟩⟩, ⟨⟨true,179926⟩,⟨true,178812⟩⟩,
        ⟨⟨false,18797⟩,⟨false,19048⟩⟩, ⟨⟨true,2102⟩,⟨true,1944⟩⟩,
        ⟨⟨false,154⟩,⟨false,301⟩⟩, ⟨⟨true,113⟩,⟨false,34⟩⟩], [
        ⟨⟨false,2501169106346⟩,⟨false,2501760056505⟩⟩,
        ⟨⟨true,204770885726⟩,⟨true,204564225138⟩⟩,
        ⟨⟨false,18186490631⟩,⟨false,18218027092⟩⟩, ⟨⟨true,1715516295⟩,⟨true,1711327044⟩⟩,
        ⟨⟨false,167412797⟩,⟨false,167945146⟩⟩, ⟨⟨true,16898890⟩,⟨true,16832421⟩⟩,
        ⟨⟨false,1726734⟩,⟨false,1735029⟩⟩, ⟨⟨true,180938⟩,⟨true,179820⟩⟩,
        ⟨⟨false,18903⟩,⟨false,19157⟩⟩, ⟨⟨true,2111⟩,⟨true,1957⟩⟩,
        ⟨⟨false,155⟩,⟨false,301⟩⟩, ⟨⟨true,113⟩,⟨false,34⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2848868335894⟩,⟨false,2849492232121⟩⟩, [
        ⟨⟨false,2839725091747⟩,⟨false,2840355902281⟩⟩,
        ⟨⟨true,209661753565⟩,⟨true,209432585413⟩⟩,
        ⟨⟨false,18221583010⟩,⟨false,18253984930⟩⟩, ⟨⟨true,1709858600⟩,⟨true,1705650243⟩⟩,
        ⟨⟨false,166617086⟩,⟨false,167148425⟩⟩, ⟨⟨true,16810528⟩,⟨true,16744290⟩⟩,
        ⟨⟨false,1717293⟩,⟨false,1725596⟩⟩, ⟨⟨true,179958⟩,⟨true,178796⟩⟩,
        ⟨⟨false,18781⟩,⟨false,19080⟩⟩, ⟨⟨true,2134⟩,⟨true,1928⟩⟩,
        ⟨⟨false,138⟩,⟨false,333⟩⟩, ⟨⟨true,145⟩,⟨false,50⟩⟩], [
        ⟨⟨false,2848868335894⟩,⟨false,2849492232121⟩⟩,
        ⟨⟨true,210517773580⟩,⟨true,210288520791⟩⟩,
        ⟨⟨false,18305202009⟩,⟨false,18337679700⟩⟩, ⟨⟨true,1718276971⟩,⟨true,1714054186⟩⟩,
        ⟨⟨false,167479076⟩,⟨false,168012617⟩⟩, ⟨⟨true,16900621⟩,⟨true,16834074⟩⟩,
        ⟨⟨false,1726757⟩,⟨false,1735100⟩⟩, ⟨⟨true,180970⟩,⟨true,179804⟩⟩,
        ⟨⟨false,18887⟩,⟨false,19189⟩⟩, ⟨⟨true,2143⟩,⟨true,1941⟩⟩,
        ⟨⟨false,139⟩,⟨false,333⟩⟩, ⟨⟨true,145⟩,⟨false,50⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,3067870345940⟩,⟨false,3068515825259⟩⟩, [
        ⟨⟨false,3058701103033⟩,⟨false,3059353614901⟩⟩,
        ⟨⟨true,206852345112⟩,⟨true,206609230746⟩⟩,
        ⟨⟨false,18273259616⟩,⟨false,18306054578⟩⟩, ⟨⟨true,1708772882⟩,⟨true,1704551885⟩⟩,
        ⟨⟨false,166641586⟩,⟨false,167173365⟩⟩, ⟨⟨true,16809967⟩,⟨true,16743674⟩⟩,
        ⟨⟨false,1717288⟩,⟨false,1725639⟩⟩, ⟨⟨true,179974⟩,⟨true,178764⟩⟩,
        ⟨⟨false,18765⟩,⟨false,19112⟩⟩, ⟨⟨true,2150⟩,⟨true,1896⟩⟩,
        ⟨⟨false,122⟩,⟨false,365⟩⟩, ⟨⟨true,161⟩,⟨false,82⟩⟩], [
        ⟨⟨false,3067870345940⟩,⟨false,3068515825259⟩⟩,
        ⟨⟨true,207707817403⟩,⟨true,207464621675⟩⟩,
        ⟨⟨false,18356890946⟩,⟨false,18389761740⟩⟩, ⟨⟨true,1717190960⟩,⟨true,1712955533⟩⟩,
        ⟨⟨false,167503581⟩,⟨false,168037568⟩⟩, ⟨⟨true,16900060⟩,⟨true,16833457⟩⟩,
        ⟨⟨false,1726752⟩,⟨false,1735143⟩⟩, ⟨⟨true,180986⟩,⟨true,179772⟩⟩,
        ⟨⟨false,18871⟩,⟨false,19221⟩⟩, ⟨⟨true,2159⟩,⟨true,1909⟩⟩,
        ⟨⟨false,123⟩,⟨false,365⟩⟩, ⟨⟨true,161⟩,⟨false,82⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩,
        ⟨⟨true,144⟩,⟨false,96⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,3201761591008⟩,⟨false,3202431167441⟩⟩, [
        ⟨⟨false,3192467044670⟩,⟨false,3193143960566⟩⟩,
        ⟨⟨true,201184598895⟩,⟨true,200932618773⟩⟩,
        ⟨⟨false,18523087497⟩,⟨false,18556556357⟩⟩, ⟨⟨true,1697354899⟩,⟨true,1693087324⟩⟩,
        ⟨⟨false,167180405⟩,⟨false,167715326⟩⟩, ⟨⟨true,16783844⟩,⟨true,16717318⟩⟩,
        ⟨⟨false,1718564⟩,⟨false,1726973⟩⟩, ⟨⟨true,179932⟩,⟨true,178674⟩⟩,
        ⟨⟨false,18749⟩,⟨false,19144⟩⟩, ⟨⟨true,2166⟩,⟨true,1864⟩⟩,
        ⟨⟨false,106⟩,⟨false,397⟩⟩, ⟨⟨true,177⟩,⟨false,114⟩⟩], [
        ⟨⟨false,3201761591008⟩,⟨false,3202431167441⟩⟩,
        ⟨⟨true,202034343221⟩,⟨true,201782289846⟩⟩,
        ⟨⟨false,18606989257⟩,⟨false,18640533804⟩⟩, ⟨⟨true,1705759865⟩,⟨true,1701477827⟩⟩,
        ⟨⟨false,168043048⟩,⟨false,168580184⟩⟩, ⟨⟨true,16873904⟩,⟨true,16807067⟩⟩,
        ⟨⟨false,1728029⟩,⟨false,1736479⟩⟩, ⟨⟨true,180944⟩,⟨true,179682⟩⟩,
        ⟨⟨false,18855⟩,⟨false,19253⟩⟩, ⟨⟨true,2175⟩,⟨true,1877⟩⟩,
        ⟨⟨false,107⟩,⟨false,397⟩⟩, ⟨⟨true,177⟩,⟨false,114⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩,
        ⟨⟨true,160⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,3281218649004⟩,⟨false,3281909103276⟩⟩, [
        ⟨⟨false,3271714665337⟩,⟨false,3272412755056⟩⟩,
        ⟨⟨true,195471610089⟩,⟨true,195213872899⟩⟩,
        ⟨⟨false,18940710092⟩,⟨false,18974926151⟩⟩, ⟨⟨true,1666404765⟩,⟨true,1662060688⟩⟩,
        ⟨⟨false,169504374⟩,⟨false,170047064⟩⟩, ⟨⟨true,16607167⟩,⟨true,16539841⟩⟩,
        ⟨⟨false,1732137⟩,⟨false,1740658⟩⟩, ⟨⟨true,178900⟩,⟨true,177588⟩⟩,
        ⟨⟨false,18808⟩,⟨false,19252⟩⟩, ⟨⟨true,2181⟩,⟨true,1831⟩⟩, ⟨⟨false,90⟩,⟨false,429⟩⟩,
        ⟨⟨true,193⟩,⟨false,146⟩⟩], [
        ⟨⟨false,3281218649004⟩,⟨false,3281909103276⟩⟩,
        ⟨⟨true,196305833762⟩,⟨true,196048031951⟩⟩,
        ⟨⟨false,19025777481⟩,⟨false,19060069230⟩⟩, ⟨⟨true,1674721094⟩,⟨true,1670362491⟩⟩,
        ⟨⟨false,170373834⟩,⟨false,170918755⟩⟩, ⟨⟨true,16696697⟩,⟨true,16629060⟩⟩,
        ⟨⟨false,1741647⟩,⟨false,1750204⟩⟩, ⟨⟨true,179907⟩,⟨true,178593⟩⟩,
        ⟨⟨false,18915⟩,⟨false,19361⟩⟩, ⟨⟨true,2190⟩,⟨true,1844⟩⟩, ⟨⟨false,91⟩,⟨false,429⟩⟩,
        ⟨⟨true,193⟩,⟨false,146⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩, ⟨⟨true,176⟩,⟨false,160⟩⟩,
        ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,3326989496412⟩,⟨false,3327695828457⟩⟩, [
        ⟨⟨false,3317246160317⟩,⟨false,3317960338837⟩⟩,
        ⟨⟨true,190828188930⟩,⟨true,190566672405⟩⟩,
        ⟨⟨false,19417581396⟩,⟨false,19452466461⟩⟩, ⟨⟨true,1617084209⟩,⟨true,1612644664⟩⟩,
        ⟨⟨false,174640958⟩,⟨false,175196163⟩⟩, ⟨⟨true,16068608⟩,⟨true,15999606⟩⟩,
        ⟨⟨false,1788965⟩,⟨false,1797725⟩⟩, ⟨⟨true,172885⟩,⟨true,171502⟩⟩,
        ⟨⟨false,19428⟩,⟨false,19923⟩⟩, ⟨⟨true,2134⟩,⟨true,1736⟩⟩, ⟨⟨false,75⟩,⟨false,462⟩⟩,
        ⟨⟨true,209⟩,⟨false,178⟩⟩], [
        ⟨⟨false,3326989496412⟩,⟨false,3327695828457⟩⟩,
        ⟨⟨true,191637657860⟩,⟨true,191376082828⟩⟩,
        ⟨⟨false,19505227020⟩,⟨false,19540188409⟩⟩, ⟨⟨true,1625130171⟩,⟨true,1620675922⟩⟩,
        ⟨⟨false,175538957⟩,⟨false,176096425⟩⟩, ⟨⟨true,16155108⟩,⟨true,16085789⟩⟩,
        ⟨⟨false,1798799⟩,⟨false,1807599⟩⟩, ⟨⟨true,173857⟩,⟨true,172471⟩⟩,
        ⟨⟨false,19538⟩,⟨false,20037⟩⟩, ⟨⟨true,2143⟩,⟨true,1749⟩⟩, ⟨⟨false,76⟩,⟨false,462⟩⟩,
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
    ⟨true, ⟨⟨false,3125190061092⟩,⟨false,3126519687392⟩⟩, [
        ⟨⟨false,3107569864102⟩,⟨false,3108905646174⟩⟩,
        ⟨⟨true,329625435829⟩,⟨true,329273300260⟩⟩,
        ⟨⟨false,35101636576⟩,⟨false,35163183416⟩⟩, ⟨⟨true,3773261903⟩,⟨true,3763920321⟩⟩,
        ⟨⟨false,405872731⟩,⟨false,407193921⟩⟩, ⟨⟨true,44180021⟩,⟨true,44000747⟩⟩,
        ⟨⟨false,4794327⟩,⟨false,4818035⟩⟩, ⟨⟨true,527979⟩,⟨true,524878⟩⟩,
        ⟨⟨false,57707⟩,⟨false,58135⟩⟩, ⟨⟨true,6445⟩,⟨true,6356⟩⟩,
        ⟨⟨false,681⟩,⟨false,735⟩⟩, ⟨⟨true,104⟩,⟨true,54⟩⟩], [
        ⟨⟨false,3125190061092⟩,⟨false,3126519687392⟩⟩,
        ⟨⟨true,331515610993⟩,⟨true,331162759145⟩⟩,
        ⟨⟨false,35305387930⟩,⟨false,35367169067⟩⟩, ⟨⟨true,3795394700⟩,⟨true,3786009744⟩⟩,
        ⟨⟨false,408279683⟩,⟨false,409607654⟩⟩, ⟨⟨true,44444527⟩,⟨true,44264273⟩⟩,
        ⟨⟨false,4823308⟩,⟨false,4847153⟩⟩, ⟨⟨true,531200⟩,⟨true,528076⟩⟩,
        ⟨⟨false,58061⟩,⟨false,58493⟩⟩, ⟨⟨true,6485⟩,⟨true,6395⟩⟩,
        ⟨⟨false,686⟩,⟨false,743⟩⟩, ⟨⟨true,105⟩,⟨true,54⟩⟩, ⟨⟨true,13⟩,⟨false,37⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,4761773249620⟩,⟨false,4763683089623⟩⟩, [
        ⟨⟨false,4739262767014⟩,⟨false,4741181984181⟩⟩,
        ⟨⟨true,455185348732⟩,⟨true,454676929901⟩⟩,
        ⟨⟨false,44852916877⟩,⟨false,44936059934⟩⟩, ⟨⟨true,4542402911⟩,⟨true,4530560347⟩⟩,
        ⟨⟨false,466765191⟩,⟨false,468353665⟩⟩, ⟨⟨true,49089654⟩,⟨true,48883026⟩⟩,
        ⟨⟨false,5189144⟩,⟨false,5215605⟩⟩, ⟨⟨true,560440⟩,⟨true,557042⟩⟩,
        ⟨⟨false,60328⟩,⟨false,60821⟩⟩, ⟨⟨true,6690⟩,⟨true,6548⟩⟩,
        ⟨⟨false,677⟩,⟨false,780⟩⟩, ⟨⟨true,136⟩,⟨true,38⟩⟩], [
        ⟨⟨false,4761773249620⟩,⟨false,4763683089623⟩⟩,
        ⟨⟨true,457460157539⟩,⟨true,456950870482⟩⟩,
        ⟨⟨false,45087207591⟩,⟨false,45170631416⟩⟩, ⟨⟨true,4566991055⟩,⟨true,4555098457⟩⟩,
        ⟨⟨false,469370178⟩,⟨false,470966222⟩⟩, ⟨⟨true,49370387⟩,⟨true,49162692⟩⟩,
        ⟨⟨false,5219451⟩,⟨false,5246058⟩⟩, ⟨⟨true,563773⟩,⟨true,560350⟩⟩,
        ⟨⟨false,60690⟩,⟨false,61188⟩⟩, ⟨⟨true,6731⟩,⟨true,6589⟩⟩,
        ⟨⟨false,682⟩,⟨false,788⟩⟩, ⟨⟨true,137⟩,⟨true,38⟩⟩, ⟨⟨true,29⟩,⟨false,69⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,5590837879546⟩,⟨false,5592983454059⟩⟩, [
        ⟨⟨false,5567362092223⟩,⟨false,5569518201878⟩⟩,
        ⟨⟨true,494568002451⟩,⟨true,493991265476⟩⟩,
        ⟨⟨false,46777879476⟩,⟨false,46867499578⟩⟩, ⟨⟨true,4639723161⟩,⟨true,4627381114⟩⟩,
        ⟨⟨false,471747648⟩,⟨false,473371634⟩⟩, ⟨⟨true,49353451⟩,⟨true,49144366⟩⟩,
        ⟨⟨false,5203057⟩,⟨false,5229710⟩⟩, ⟨⟨true,561225⟩,⟨true,557771⟩⟩,
        ⟨⟨false,60348⟩,⟨false,60889⟩⟩, ⟨⟨true,6722⟩,⟨true,6532⟩⟩,
        ⟨⟨false,661⟩,⟨false,812⟩⟩, ⟨⟨true,168⟩,⟨true,22⟩⟩], [
        ⟨⟨false,5590837879546⟩,⟨false,5592983454059⟩⟩,
        ⟨⟨true,496891394905⟩,⟨true,496313758454⟩⟩,
        ⟨⟨false,47014668769⟩,⟨false,47104576187⟩⟩, ⟨⟨true,4664442993⟩,⟨true,4652050293⟩⟩,
        ⟨⟨false,474359621⟩,⟨false,475991225⟩⟩, ⟨⟨true,49634559⟩,⟨true,49424410⟩⟩,
        ⟨⟨false,5233385⟩,⟨false,5260185⟩⟩, ⟨⟨true,564559⟩,⟨true,561081⟩⟩,
        ⟨⟨false,60710⟩,⟨false,61256⟩⟩, ⟨⟨true,6763⟩,⟨true,6573⟩⟩,
        ⟨⟨false,666⟩,⟨false,820⟩⟩, ⟨⟨true,169⟩,⟨true,22⟩⟩, ⟨⟨true,45⟩,⟨false,101⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,5997119571439⟩,⟨false,5999352450042⟩⟩, [
        ⟨⟨false,5973564268307⟩,⟨false,5975807853914⟩⟩,
        ⟨⟨true,501837554566⟩,⟨true,501231015100⟩⟩,
        ⟨⟨false,46936067710⟩,⟨false,47026982564⟩⟩, ⟨⟨true,4643565666⟩,⟨true,4631175464⟩⟩,
        ⟨⟨false,471843523⟩,⟨false,473469269⟩⟩, ⟨⟨true,49356039⟩,⟨true,49146855⟩⟩,
        ⟨⟨false,5203104⟩,⟨false,5229805⟩⟩, ⟨⟨true,561257⟩,⟨true,557755⟩⟩,
        ⟨⟨false,60332⟩,⟨false,60921⟩⟩, ⟨⟨true,6754⟩,⟨true,6516⟩⟩,
        ⟨⟨false,645⟩,⟨false,844⟩⟩, ⟨⟨true,200⟩,⟨true,6⟩⟩], [
        ⟨⟨false,5997119571439⟩,⟨false,5999352450042⟩⟩,
        ⟨⟨true,504162859192⟩,⟨true,503555414944⟩⟩,
        ⟨⟨false,47172905195⟩,⟨false,47264107754⟩⟩, ⟨⟨true,4668286773⟩,⟨true,4655845900⟩⟩,
        ⟨⟨false,474455530⟩,⟨false,476088893⟩⟩, ⟨⟨true,49637148⟩,⟨true,49426900⟩⟩,
        ⟨⟨false,5233432⟩,⟨false,5260280⟩⟩, ⟨⟨true,564591⟩,⟨true,561065⟩⟩,
        ⟨⟨false,60694⟩,⟨false,61288⟩⟩, ⟨⟨true,6795⟩,⟨true,6557⟩⟩,
        ⟨⟨false,650⟩,⟨false,852⟩⟩, ⟨⟨true,201⟩,⟨true,6⟩⟩, ⟨⟨true,61⟩,⟨false,133⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,6189711601549⟩,⟨false,6191987070124⟩⟩, [
        ⟨⟨false,6166135181218⟩,⟨false,6168421462777⟩⟩,
        ⟨⟨true,499520877339⟩,⟨true,498901109537⟩⟩,
        ⟨⟨false,46978028975⟩,⟨false,47069268243⟩⟩, ⟨⟨true,4642690054⟩,⟨true,4630289730⟩⟩,
        ⟨⟨false,471863245⟩,⟨false,473489352⟩⟩, ⟨⟨true,49355592⟩,⟨true,49146355⟩⟩,
        ⟨⟨false,5203096⟩,⟨false,5229845⟩⟩, ⟨⟨true,561274⟩,⟨true,557724⟩⟩,
        ⟨⟨false,60316⟩,⟨false,60953⟩⟩, ⟨⟨true,6771⟩,⟨true,6485⟩⟩,
        ⟨⟨false,629⟩,⟨false,876⟩⟩, ⟨⟨true,217⟩,⟨false,25⟩⟩], [
        ⟨⟨false,6189711601549⟩,⟨false,6191987070124⟩⟩,
        ⟨⟨true,501845740306⟩,⟨true,501225070256⟩⟩,
        ⟨⟨false,47214876410⟩,⟨false,47306403386⟩⟩, ⟨⟨true,4667410927⟩,⟨true,4654959931⟩⟩,
        ⟨⟨false,474475257⟩,⟨false,476108984⟩⟩, ⟨⟨true,49636701⟩,⟨true,49426400⟩⟩,
        ⟨⟨false,5233424⟩,⟨false,5260320⟩⟩, ⟨⟨true,564608⟩,⟨true,561034⟩⟩,
        ⟨⟨false,60678⟩,⟨false,61320⟩⟩, ⟨⟨true,6812⟩,⟨true,6526⟩⟩,
        ⟨⟨false,634⟩,⟨false,884⟩⟩, ⟨⟨true,218⟩,⟨false,25⟩⟩, ⟨⟨true,77⟩,⟨false,165⟩⟩,
        ⟨⟨true,145⟩,⟨false,95⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,6278022992968⟩,⟨false,6280327157512⟩⟩, [
        ⟨⟨false,6254364388493⟩,⟨false,6256679579698⟩⟩,
        ⟨⟨true,495795724166⟩,⟨true,495169896795⟩⟩,
        ⟨⟨false,47141858176⟩,⟨false,47233570756⟩⟩, ⟨⟨true,4635203799⟩,⟨true,4622773405⟩⟩,
        ⟨⟨false,472217191⟩,⟨false,473845312⟩⟩, ⟨⟨true,49338366⟩,⟨true,49128970⟩⟩,
        ⟨⟨false,5203933⟩,⟨false,5230736⟩⟩, ⟨⟨true,561254⟩,⟨true,557654⟩⟩,
        ⟨⟨false,60300⟩,⟨false,60985⟩⟩, ⟨⟨true,6787⟩,⟨true,6453⟩⟩,
        ⟨⟨false,613⟩,⟨false,908⟩⟩, ⟨⟨true,233⟩,⟨false,57⟩⟩], [
        ⟨⟨false,6278022992968⟩,⟨false,6280327157512⟩⟩,
        ⟨⟨true,498116832067⟩,⟨true,497490106979⟩⟩,
        ⟨⟨false,47378883242⟩,⟨false,47470883440⟩⟩, ⟨⟨true,4659916022⟩,⟨true,4647434943⟩⟩,
        ⟨⟨false,474829633⟩,⟨false,476465381⟩⟩, ⟨⟨true,49619455⟩,⟨true,49408992⟩⟩,
        ⟨⟨false,5234264⟩,⟨false,5261212⟩⟩, ⟨⟨true,564588⟩,⟨true,560964⟩⟩,
        ⟨⟨false,60662⟩,⟨false,61352⟩⟩, ⟨⟨true,6828⟩,⟨true,6494⟩⟩,
        ⟨⟨false,618⟩,⟨false,916⟩⟩, ⟨⟨true,234⟩,⟨false,57⟩⟩, ⟨⟨true,93⟩,⟨false,197⟩⟩,
        ⟨⟨true,161⟩,⟨false,127⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,6317195662468⟩,⟨false,6319516696615⟩⟩, [
        ⟨⟨false,6293432117552⟩,⟨false,6295764326864⟩⟩,
        ⟨⟨true,492956586864⟩,⟨true,492327867835⟩⟩,
        ⟨⟨false,47351097813⟩,⟨false,47443201805⟩⟩, ⟨⟨true,4619564278⟩,⟨true,4607092895⟩⟩,
        ⟨⟨false,473402318⟩,⟨false,475034385⟩⟩, ⟨⟨true,49247395⟩,⟨true,49037580⟩⟩,
        ⟨⟨false,5210985⟩,⟨false,5237866⟩⟩, ⟨⟨true,560719⟩,⟨true,557069⟩⟩,
        ⟨⟨false,60319⟩,⟨false,61053⟩⟩, ⟨⟨true,6803⟩,⟨true,6421⟩⟩,
        ⟨⟨false,597⟩,⟨false,940⟩⟩, ⟨⟨true,249⟩,⟨false,89⟩⟩], [
        ⟨⟨false,6317195662468⟩,⟨false,6319516696615⟩⟩,
        ⟨⟨true,495269851221⟩,⟨true,494640238743⟩⟩,
        ⟨⟨false,47588717254⟩,⟨false,47681108985⟩⟩, ⟨⟨true,4644230862⟩,⟨true,4631708752⟩⟩,
        ⟨⟨false,476018309⟩,⟨false,477658006⟩⟩, ⟨⟨true,49528207⟩,⟨true,49317323⟩⟩,
        ⟨⟨false,5241339⟩,⟨false,5268365⟩⟩, ⟨⟨true,564051⟩,⟨true,560377⟩⟩,
        ⟨⟨false,60682⟩,⟨false,61420⟩⟩, ⟨⟨true,6844⟩,⟨true,6462⟩⟩,
        ⟨⟨false,602⟩,⟨false,948⟩⟩, ⟨⟨true,250⟩,⟨false,89⟩⟩, ⟨⟨true,109⟩,⟨false,229⟩⟩,
        ⟨⟨true,177⟩,⟨false,159⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,6334004494228⟩,⟨false,6336334575966⟩⟩, [
        ⟨⟨false,6310150641813⟩,⟨false,6312491971850⟩⟩,
        ⟨⟨true,491228364414⟩,⟨true,490598050220⟩⟩,
        ⟨⟨false,47531010466⟩,⟨false,47623373827⟩⟩, ⟨⟨true,4600701256⟩,⟨true,4588191485⟩⟩,
        ⟨⟨false,475394184⟩,⟨false,477031404⟩⟩, ⟨⟨true,49035584⟩,⟨true,48825090⟩⟩,
        ⟨⟨false,5233643⟩,⟨false,5260651⟩⟩, ⟨⟨true,558298⟩,⟨true,554590⟩⟩,
        ⟨⟨false,60562⟩,⟨false,61346⟩⟩, ⟨⟨true,6799⟩,⟨true,6369⟩⟩,
        ⟨⟨false,581⟩,⟨false,972⟩⟩, ⟨⟨true,265⟩,⟨false,121⟩⟩], [
        ⟨⟨false,6334004494228⟩,⟨false,6336334575966⟩⟩,
        ⟨⟨true,493532159553⟩,⟨true,492900954995⟩⟩,
        ⟨⟨false,47769629783⟩,⟨false,47862281262⟩⟩, ⟨⟨true,4625261504⟩,⟨true,4612700912⟩⟩,
        ⟨⟨false,478021562⟩,⟨false,479666427⟩⟩, ⟨⟨true,49315169⟩,⟨true,49103605⟩⟩,
        ⟨⟨false,5264131⟩,⟨false,5291285⟩⟩, ⟨⟨true,561616⟩,⟨true,557883⟩⟩,
        ⟨⟨false,60929⟩,⟨false,61715⟩⟩, ⟨⟨true,6840⟩,⟨true,6410⟩⟩,
        ⟨⟨false,586⟩,⟨false,980⟩⟩, ⟨⟨true,266⟩,⟨false,121⟩⟩, ⟨⟨true,125⟩,⟨false,261⟩⟩,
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
        (hz : (⟨⟨true,21144454380⟩,⟨true,10572227190⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 2 bands d0 d1 θ :=
    enclose (p := 2) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,21144454380⟩,⟨true,10572227190⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA112) (ab := accB112)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z51B0
