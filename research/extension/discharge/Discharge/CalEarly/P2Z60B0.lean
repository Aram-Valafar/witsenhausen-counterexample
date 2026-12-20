import Discharge.CalEarly.P2Z60D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z60B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P2Z60D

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

private def midA : Iv := ⟨⟨false,14786458459349⟩,⟨false,14788536887561⟩⟩
private def halfA : Iv := ⟨⟨false,3798865194875⟩,⟨false,3798912963025⟩⟩
private def midB : Iv := ⟨⟨false,22597713510228⟩,⟨false,22599907690741⟩⟩
private def halfB : Iv := ⟨⟨false,4012389855999⟩,⟨false,4012457840160⟩⟩
private def midDiff : Iv := ⟨⟨true,7811370803181⟩,⟨true,7811255050875⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3890519890213⟩,⟨true,3890459038267⟩⟩,
    ⟨⟨false,129424045021⟩,⟨false,129424470921⟩⟩, ⟨⟨false,823172205⟩,⟨false,823270184⟩⟩,
    ⟨⟨true,15670225⟩,⟨true,15669203⟩⟩, ⟨⟨true,776493⟩,⟨true,776424⟩⟩,
    ⟨⟨false,14911⟩,⟨false,14916⟩⟩, ⟨⟨false,818⟩,⟨false,821⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3890459521963⟩,⟨false,3890519438986⟩⟩,
    ⟨⟨false,132008468434⟩,⟨false,132009460075⟩⟩, ⟨⟨false,1175862288⟩,⟨false,1175960067⟩⟩,
    ⟨⟨true,13617981⟩,⟨true,13617850⟩⟩, ⟨⟨true,1044112⟩,⟨true,1044014⟩⟩,
    ⟨⟨false,10925⟩,⟨false,10929⟩⟩, ⟨⟨false,1354⟩,⟨false,1357⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1168994939964⟩,⟨false,1169327230651⟩⟩, [
        ⟨⟨false,1162718130704⟩,⟨false,1163054245860⟩⟩,
        ⟨⟨true,120310521810⟩,⟨true,120202909060⟩⟩,
        ⟨⟨false,12505552045⟩,⟨false,12524884954⟩⟩, ⟨⟨true,1311991279⟩,⟨true,1309057540⟩⟩,
        ⟨⟨false,137843782⟩,⟨false,138254699⟩⟩, ⟨⟨true,14652530⟩,⟨true,14597536⟩⟩,
        ⟨⟨false,1554227⟩,⟨false,1561401⟩⟩, ⟨⟨true,167260⟩,⟨true,166317⟩⟩,
        ⟨⟨false,17869⟩,⟨false,18020⟩⟩, ⟨⟨true,1969⟩,⟨true,1911⟩⟩,
        ⟨⟨false,185⟩,⟨false,235⟩⟩, ⟨⟨true,49⟩,⟨false,2⟩⟩], [
        ⟨⟨false,1168994939964⟩,⟨false,1169327230651⟩⟩,
        ⟨⟨true,120967645031⟩,⟨true,120859972906⟩⟩,
        ⟨⟨false,12574742924⟩,⟨false,12594133420⟩⟩, ⟨⟨true,1319330602⟩,⟨true,1316385015⟩⟩,
        ⟨⟨false,138623984⟩,⟨false,139036803⟩⟩, ⟨⟨true,14736306⟩,⟨true,14681033⟩⟩,
        ⟨⟨false,1563207⟩,⟨false,1570418⟩⟩, ⟨⟨true,168234⟩,⟨true,167288⟩⟩,
        ⟨⟨false,17975⟩,⟨false,18126⟩⟩, ⟨⟨true,1979⟩,⟨true,1922⟩⟩,
        ⟨⟨false,186⟩,⟨false,236⟩⟩, ⟨⟨true,49⟩,⟨false,1⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1973085151344⟩,⟨false,1973594852500⟩⟩, [
        ⟨⟨false,1964542544649⟩,⟨false,1965058258368⟩⟩,
        ⟨⟨true,180196311103⟩,⟨true,180024643729⟩⟩,
        ⟨⟨false,17023757966⟩,⟨false,17052117742⟩⟩, ⟨⟨true,1658273956⟩,⟨true,1654303061⟩⟩,
        ⟨⟨false,164513920⟩,⟨false,165033919⟩⟩, ⟨⟨true,16744653⟩,⟨true,16678696⟩⟩,
        ⟨⟨false,1718124⟩,⟨false,1726395⟩⟩, ⟨⟨true,180400⟩,⟨true,179321⟩⟩,
        ⟨⟨false,18890⟩,⟨false,19095⟩⟩, ⟨⟨true,2078⟩,⟨true,1971⟩⟩,
        ⟨⟨false,171⟩,⟨false,269⟩⟩, ⟨⟨true,81⟩,⟨false,18⟩⟩], [
        ⟨⟨false,1973085151344⟩,⟨false,1973594852500⟩⟩,
        ⟨⟨true,181026582241⟩,⟨true,180854845729⟩⟩,
        ⟨⟨false,17106324049⟩,⟨false,17134756804⟩⟩, ⟨⟨true,1666659444⟩,⟨true,1662674280⟩⟩,
        ⟨⟨false,165376332⟩,⟨false,165898521⟩⟩, ⟨⟨true,16834994⟩,⟨true,16768724⟩⟩,
        ⟨⟨false,1727627⟩,⟨false,1735938⟩⟩, ⟨⟨true,181414⟩,⟨true,180336⟩⟩,
        ⟨⟨false,18997⟩,⟨false,19203⟩⟩, ⟨⟨true,2088⟩,⟨true,1982⟩⟩,
        ⟨⟨false,172⟩,⟨false,270⟩⟩, ⟨⟨true,81⟩,⟨false,17⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2509953306111⟩,⟨false,2510547620710⟩⟩, [
        ⟨⟨false,2500831917162⟩,⟨false,2501433181248⟩⟩,
        ⟨⟨true,204707643466⟩,⟨true,204497875801⟩⟩,
        ⟨⟨false,18177878482⟩,⟨false,18209853381⟩⟩, ⟨⟨true,1714572177⟩,⟨true,1710328211⟩⟩,
        ⟨⟨false,167301914⟩,⟨false,167840844⟩⟩, ⟨⟨true,16887590⟩,⟨true,16820348⟩⟩,
        ⟨⟨false,1725430⟩,⟨false,1733820⟩⟩, ⟨⟨true,180813⟩,⟨true,179682⟩⟩,
        ⟨⟨false,18890⟩,⟨false,19143⟩⟩, ⟨⟨true,2110⟩,⟨true,1955⟩⟩,
        ⟨⟨false,155⟩,⟨false,301⟩⟩, ⟨⟨true,113⟩,⟨false,34⟩⟩], [
        ⟨⟨false,2509953306111⟩,⟨false,2510547620710⟩⟩,
        ⟨⟨true,205566016045⟩,⟨true,205356173551⟩⟩,
        ⟨⟨false,18261842707⟩,⟨false,18293893596⟩⟩, ⟨⟨true,1723029014⟩,⟨true,1718770472⟩⟩,
        ⟨⟨false,168167997⟩,⟨false,168709143⟩⟩, ⟨⟨true,16978125⟩,⟨true,16910570⟩⟩,
        ⟨⟨false,1734944⟩,⟨false,1743372⟩⟩, ⟨⟨true,181828⟩,⟨true,180698⟩⟩,
        ⟨⟨false,18997⟩,⟨false,19251⟩⟩, ⟨⟨true,2120⟩,⟨true,1966⟩⟩,
        ⟨⟨false,156⟩,⟨false,302⟩⟩, ⟨⟨true,113⟩,⟨false,33⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2857890774073⟩,⟨false,2858518200133⟩⟩, [
        ⟨⟨false,2848709643625⟩,⟨false,2849344191203⟩⟩,
        ⟨⟨true,210459165387⟩,⟨true,210226466797⟩⟩,
        ⟨⟨false,18296696416⟩,⟨false,18329623965⟩⟩, ⟨⟨true,1717335994⟩,⟨true,1713058132⟩⟩,
        ⟨⟨false,167368265⟩,⟨false,167908401⟩⟩, ⟨⟨true,16889322⟩,⟨true,16822003⟩⟩,
        ⟨⟨false,1725453⟩,⟨false,1733891⟩⟩, ⟨⟨true,180845⟩,⟨true,179666⟩⟩,
        ⟨⟨false,18874⟩,⟨false,19175⟩⟩, ⟨⟨true,2142⟩,⟨true,1939⟩⟩,
        ⟨⟨false,139⟩,⟨false,333⟩⟩, ⟨⟨true,145⟩,⟨false,50⟩⟩], [
        ⟨⟨false,2857890774073⟩,⟨false,2858518200133⟩⟩,
        ⟨⟨true,211318913066⟩,⟨true,211086136723⟩⟩,
        ⟨⟨false,18380693999⟩,⟨false,18413697786⟩⟩, ⟨⟨true,1725793681⟩,⟨true,1721501232⟩⟩,
        ⟨⟨false,168234370⟩,⟨false,168776721⟩⟩, ⟨⟨true,16979858⟩,⟨true,16912225⟩⟩,
        ⟨⟨false,1734967⟩,⟨false,1743443⟩⟩, ⟨⟨true,181860⟩,⟨true,180682⟩⟩,
        ⟨⟨false,18981⟩,⟨false,19283⟩⟩, ⟨⟨true,2152⟩,⟨true,1950⟩⟩,
        ⟨⟨false,140⟩,⟨false,334⟩⟩, ⟨⟨true,145⟩,⟨false,49⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,3076763245173⟩,⟨false,3077412333817⟩⟩, [
        ⟨⟨false,3067556140285⟩,⟨false,3068212471182⟩⟩,
        ⟨⟨true,207652356013⟩,⟨true,207405516730⟩⟩,
        ⟨⟨false,18348319551⟩,⟨false,18381644840⟩⟩, ⟨⟨true,1716251478⟩,⟨true,1711960846⟩⟩,
        ⟨⟨false,167392735⟩,⟨false,167933316⟩⟩, ⟨⟨true,16888761⟩,⟨true,16821388⟩⟩,
        ⟨⟨false,1725448⟩,⟨false,1733934⟩⟩, ⟨⟨true,180861⟩,⟨true,179634⟩⟩,
        ⟨⟨false,18858⟩,⟨false,19207⟩⟩, ⟨⟨true,2158⟩,⟨true,1907⟩⟩,
        ⟨⟨false,123⟩,⟨false,365⟩⟩, ⟨⟨true,161⟩,⟨false,82⟩⟩], [
        ⟨⟨false,3076763245173⟩,⟨false,3077412333817⟩⟩,
        ⟨⟨true,208511556524⟩,⟨true,208264642785⟩⟩,
        ⟨⟨false,18432329451⟩,⟨false,18465731038⟩⟩, ⟨⟨true,1724708873⟩,⟨true,1720403652⟩⟩,
        ⟨⟨false,168258847⟩,⟨false,168801646⟩⟩, ⟨⟨true,16979297⟩,⟨true,16911610⟩⟩,
        ⟨⟨false,1734962⟩,⟨false,1743486⟩⟩, ⟨⟨true,181876⟩,⟨true,180650⟩⟩,
        ⟨⟨false,18965⟩,⟨false,19315⟩⟩, ⟨⟨true,2168⟩,⟨true,1918⟩⟩,
        ⟨⟨false,124⟩,⟨false,366⟩⟩, ⟨⟨true,161⟩,⟨false,81⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩,
        ⟨⟨true,144⟩,⟨false,96⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,3210402775747⟩,⟨false,3211075983871⟩⟩, [
        ⟨⟨false,3201070609910⟩,⟨false,3201751371820⟩⟩,
        ⟨⟨true,201995559902⟩,⟨true,201739748835⟩⟩,
        ⟨⟨false,18597653564⟩,⟨false,18631661871⟩⟩, ⟨⟨true,1704856458⟩,⟨true,1700518673⟩⟩,
        ⟨⟨false,167930457⟩,⟨false,168474213⟩⟩, ⟨⟨true,16862693⟩,⟨true,16795083⟩⟩,
        ⟨⟨false,1726723⟩,⟨false,1735265⟩⟩, ⟨⟨true,180819⟩,⟨true,179544⟩⟩,
        ⟨⟨false,18842⟩,⟨false,19239⟩⟩, ⟨⟨true,2174⟩,⟨true,1875⟩⟩,
        ⟨⟨false,107⟩,⟨false,397⟩⟩, ⟨⟨true,177⟩,⟨false,114⟩⟩], [
        ⟨⟨false,3210402775747⟩,⟨false,3211075983871⟩⟩,
        ⟨⟨true,202849043753⟩,⟨true,202593166423⟩⟩,
        ⟨⟨false,18681933355⟩,⟨false,18716017806⟩⟩, ⟨⟨true,1713300768⟩,⟨true,1708948356⟩⟩,
        ⟨⟨false,168797214⟩,⟨false,169343196⟩⟩, ⟨⟨true,16953194⟩,⟨true,16885270⟩⟩,
        ⟨⟨false,1736238⟩,⟨false,1744819⟩⟩, ⟨⟨true,181834⟩,⟨true,180560⟩⟩,
        ⟨⟨false,18949⟩,⟨false,19347⟩⟩, ⟨⟨true,2184⟩,⟨true,1886⟩⟩,
        ⟨⟨false,108⟩,⟨false,398⟩⟩, ⟨⟨true,177⟩,⟨false,113⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩,
        ⟨⟨true,160⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,3289607143113⟩,⟨false,3290301209692⟩⟩, [
        ⟨⟨false,3280066198990⟩,⟨false,3280768119591⟩⟩,
        ⟨⟨true,196300718520⟩,⟨true,196039096406⟩⟩,
        ⟨⟨false,19013951569⟩,⟨false,19048715232⟩⟩, ⟨⟨true,1674004274⟩,⟨true,1669589080⟩⟩,
        ⟨⟨false,170247093⟩,⟨false,170798709⟩⟩, ⟨⟨true,16686571⟩,⟨true,16618155⟩⟩,
        ⟨⟨false,1740256⟩,⟨false,1748906⟩⟩, ⟨⟨true,179790⟩,⟨true,178459⟩⟩,
        ⟨⟨false,18901⟩,⟨false,19346⟩⟩, ⟨⟨true,2189⟩,⟨true,1842⟩⟩, ⟨⟨false,91⟩,⟨false,429⟩⟩,
        ⟨⟨true,193⟩,⟨false,146⟩⟩], [
        ⟨⟨false,3289607143113⟩,⟨false,3290301209692⟩⟩,
        ⟨⟨true,197138730461⟩,⟨true,196877050864⟩⟩,
        ⟨⟨false,19099393342⟩,⟨false,19134233151⟩⟩, ⟨⟨true,1682360222⟩,⟨true,1677930334⟩⟩,
        ⟨⟨false,171120650⟩,⟨false,171674500⟩⟩, ⟨⟨true,16776543⟩,⟨true,16707811⟩⟩,
        ⟨⟨false,1749812⟩,⟨false,1758504⟩⟩, ⟨⟨true,180802⟩,⟨true,179474⟩⟩,
        ⟨⟨false,19008⟩,⟨false,19455⟩⟩, ⟨⟨true,2199⟩,⟨true,1853⟩⟩, ⟨⟨false,92⟩,⟨false,430⟩⟩,
        ⟨⟨true,193⟩,⟨false,145⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩, ⟨⟨true,176⟩,⟨false,160⟩⟩,
        ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,3335172382421⟩,⟨false,3335882286570⟩⟩, [
        ⟨⟨false,3325393142078⟩,⟨false,3326111114490⟩⟩,
        ⟨⟨true,191678014506⟩,⟨true,191412588134⟩⟩,
        ⟨⟨false,19488710063⟩,⟨false,19524148294⟩⟩, ⟨⟨true,1624900670⟩,⟨true,1620389110⟩⟩,
        ⟨⟨false,175361252⟩,⟨false,175925509⟩⟩, ⟨⟨true,16150344⟩,⟨true,16080235⟩⟩,
        ⟨⟨false,1796841⟩,⟨false,1805732⟩⟩, ⟨⟨true,173800⟩,⟨true,172399⟩⟩,
        ⟨⟨false,19518⟩,⟨false,20014⟩⟩, ⟨⟨true,2142⟩,⟨true,1747⟩⟩, ⟨⟨false,76⟩,⟨false,462⟩⟩,
        ⟨⟨true,209⟩,⟨false,178⟩⟩], [
        ⟨⟨false,3335172382421⟩,⟨false,3335882286570⟩⟩,
        ⟨⟨true,192491380134⟩,⟨true,192225902619⟩⟩,
        ⟨⟨false,19576718853⟩,⟨false,19612233874⟩⟩, ⟨⟨true,1632987419⟩,⟨true,1628460978⟩⟩,
        ⟨⟨false,176263227⟩,⟨false,176829749⟩⟩, ⟨⟨true,16237301⟩,⟨true,16166868⟩⟩,
        ⟨⟨false,1806718⟩,⟨false,1815656⟩⟩, ⟨⟨true,174779⟩,⟨true,173378⟩⟩,
        ⟨⟨false,19630⟩,⟨false,20127⟩⟩, ⟨⟨true,2152⟩,⟨true,1758⟩⟩, ⟨⟨false,77⟩,⟨false,463⟩⟩,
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
    ⟨true, ⟨⟨false,3141913527153⟩,⟨false,3143253087384⟩⟩, [
        ⟨⟨false,3124193419819⟩,⟨false,3125539138567⟩⟩,
        ⟨⟨true,331442060568⟩,⟨true,331087677087⟩⟩,
        ⟨⟨false,35300653503⟩,⟨false,35362583401⟩⟩, ⟨⟨true,3795255080⟩,⟨true,3785855250⟩⟩,
        ⟨⟨false,408301464⟩,⟨false,409630984⟩⟩, ⟨⟨true,44451272⟩,⟨true,44270848⟩⟩,
        ⟨⟨false,4824490⟩,⟨false,4848351⟩⟩, ⟨⟨true,531381⟩,⟨true,528258⟩⟩,
        ⟨⟨false,58088⟩,⟨false,58519⟩⟩, ⟨⟨true,6488⟩,⟨true,6397⟩⟩,
        ⟨⟨false,686⟩,⟨false,743⟩⟩, ⟨⟨true,105⟩,⟨true,54⟩⟩], [
        ⟨⟨false,3141913527153⟩,⟨false,3143253087384⟩⟩,
        ⟨⟨true,333343255481⟩,⟨true,332988148078⟩⟩,
        ⟨⟨false,35505624204⟩,⟨false,35567790179⟩⟩, ⟨⟨true,3817523796⟩,⟨true,3808080275⟩⟩,
        ⟨⟨false,410723557⟩,⟨false,412059911⟩⟩, ⟨⟨true,44717479⟩,⟨true,44536071⟩⟩,
        ⟨⟨false,4853665⟩,⟨false,4877657⟩⟩, ⟨⟨true,534625⟩,⟨true,531479⟩⟩,
        ⟨⟨false,58443⟩,⟨false,58880⟩⟩, ⟨⟨true,6527⟩,⟨true,6441⟩⟩,
        ⟨⟨false,691⟩,⟨false,748⟩⟩, ⟨⟨true,105⟩,⟨true,55⟩⟩, ⟨⟨true,13⟩,⟨false,37⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,4784832756038⟩,⟨false,4786756194405⟩⟩, [
        ⟨⟨false,4762201636432⟩,⟨false,4764134457758⟩⟩,
        ⟨⟨true,457511346114⟩,⟨true,456999933225⟩⟩,
        ⟨⟨false,45093263595⟩,⟨false,45176890312⟩⟩, ⟨⟨true,4567794524⟩,⟨true,4555881926⟩⟩,
        ⟨⟨false,469473610⟩,⟨false,471071701⟩⟩, ⟨⟨true,49384304⟩,⟨true,49176392⟩⟩,
        ⟨⟨false,5221253⟩,⟨false,5247883⟩⟩, ⟨⟨true,564009⟩,⟨true,560589⟩⟩,
        ⟨⟨false,60723⟩,⟨false,61221⟩⟩, ⟨⟨true,6734⟩,⟨true,6591⟩⟩,
        ⟨⟨false,682⟩,⟨false,788⟩⟩, ⟨⟨true,137⟩,⟨true,38⟩⟩], [
        ⟨⟨false,4784832756038⟩,⟨false,4786756194405⟩⟩,
        ⟨⟨true,459798874613⟩,⟨true,459286584358⟩⟩,
        ⟨⟨false,45328913932⟩,⟨false,45412823471⟩⟩, ⟨⟨true,4592530295⟩,⟨true,4580567303⟩⟩,
        ⟨⟨false,472094715⟩,⟨false,473700439⟩⟩, ⟨⟨true,49666823⟩,⟨true,49457834⟩⟩,
        ⟨⟨false,5251758⟩,⟨false,5278532⟩⟩, ⟨⟨true,567362⟩,⟨true,563917⟩⟩,
        ⟨⟨false,61088⟩,⟨false,61590⟩⟩, ⟨⟨true,6775⟩,⟨true,6637⟩⟩,
        ⟨⟨false,687⟩,⟨false,793⟩⟩, ⟨⟨true,137⟩,⟨true,39⟩⟩, ⟨⟨true,29⟩,⟨false,69⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,5615865390670⟩,⟨false,5618025812989⟩⟩, [
        ⟨⟨false,5592266235541⟩,⟨false,5594437199169⟩⟩,
        ⟨⟨true,496996689402⟩,⟨true,496416748085⟩⟩,
        ⟨⟨false,47023673439⟩,⟨false,47113797102⟩⟩, ⟨⟨true,4665410931⟩,⟨true,4652997254⟩⟩,
        ⟨⟨false,474472236⟩,⟨false,476105952⟩⟩, ⟨⟨true,49649006⟩,⟨true,49438633⟩⟩,
        ⟨⟨false,5235216⟩,⟨false,5262040⟩⟩, ⟨⟨true,564796⟩,⟨true,561325⟩⟩,
        ⟨⟨false,60743⟩,⟨false,61289⟩⟩, ⟨⟨true,6766⟩,⟨true,6575⟩⟩,
        ⟨⟨false,666⟩,⟨false,820⟩⟩, ⟨⟨true,169⟩,⟨true,22⟩⟩], [
        ⟨⟨false,5615865390670⟩,⟨false,5618025812989⟩⟩,
        ⟨⟨true,499332949462⟩,⟨true,498752099291⟩⟩,
        ⟨⟨false,47261830463⟩,⟨false,47352243520⟩⟩, ⟨⟨true,4690278847⟩,⟨true,4677814147⟩⟩,
        ⟨⟨false,477100351⟩,⟨false,478741755⟩⟩, ⟨⟨true,49931905⟩,⟨true,49720454⟩⟩,
        ⟨⟨false,5265743⟩,⟨false,5292712⟩⟩, ⟨⟨true,568150⟩,⟨true,564653⟩⟩,
        ⟨⟨false,61108⟩,⟨false,61658⟩⟩, ⟨⟨true,6807⟩,⟨true,6621⟩⟩,
        ⟨⟨false,671⟩,⟨false,825⟩⟩, ⟨⟨true,169⟩,⟨true,23⟩⟩, ⟨⟨true,45⟩,⟨false,101⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,6022495692592⟩,⟨false,6024743818408⟩⟩, [
        ⟨⟨false,5998816896803⟩,⟨false,6001075735644⟩⟩,
        ⟨⟨true,504275545349⟩,⟨true,503665763027⟩⟩,
        ⟨⟨false,47182110485⟩,⟨false,47273530920⟩⟩, ⟨⟨true,4669260425⟩,⟨true,4656798503⟩⟩,
        ⟨⟨false,474568307⟩,⟨false,476203783⟩⟩, ⟨⟨true,49651597⟩,⟨true,49441126⟩⟩,
        ⟨⟨false,5235263⟩,⟨false,5262135⟩⟩, ⟨⟨true,564828⟩,⟨true,561309⟩⟩,
        ⟨⟨false,60727⟩,⟨false,61321⟩⟩, ⟨⟨true,6798⟩,⟨true,6559⟩⟩,
        ⟨⟨false,650⟩,⟨false,852⟩⟩, ⟨⟨true,201⟩,⟨true,6⟩⟩], [
        ⟨⟨false,6022495692592⟩,⟨false,6024743818408⟩⟩,
        ⟨⟨true,506613721071⟩,⟨true,506003024559⟩⟩,
        ⟨⟨false,47420315799⟩,⟨false,47512026016⟩⟩, ⟨⟨true,4694129621⟩,⟨true,4681616658⟩⟩,
        ⟨⟨false,477196459⟩,⟨false,478839622⟩⟩, ⟨⟨true,49934498⟩,⟨true,49722949⟩⟩,
        ⟨⟨false,5265790⟩,⟨false,5292807⟩⟩, ⟨⟨true,568182⟩,⟨true,564637⟩⟩,
        ⟨⟨false,61092⟩,⟨false,61690⟩⟩, ⟨⟨true,6839⟩,⟨true,6605⟩⟩,
        ⟨⟨false,655⟩,⟨false,857⟩⟩, ⟨⟨true,201⟩,⟨true,7⟩⟩, ⟨⟨true,61⟩,⟨false,133⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,6214957612256⟩,⟨false,6217248455697⟩⟩, [
        ⟨⟨false,6191257720699⟩,⟨false,6193559383045⟩⟩,
        ⟨⟨true,501961121762⟩,⟨true,501338118347⟩⟩,
        ⟨⟨false,47224029172⟩,⟨false,47315773661⟩⟩, ⟨⟨true,4668385697⟩,⟨true,4655913664⟩⟩,
        ⟨⟨false,474588013⟩,⟨false,476223846⟩⟩, ⟨⟨true,49651151⟩,⟨true,49440627⟩⟩,
        ⟨⟨false,5235255⟩,⟨false,5262175⟩⟩, ⟨⟨true,564845⟩,⟨true,561278⟩⟩,
        ⟨⟨false,60711⟩,⟨false,61353⟩⟩, ⟨⟨true,6815⟩,⟨true,6528⟩⟩,
        ⟨⟨false,634⟩,⟨false,884⟩⟩, ⟨⟨true,218⟩,⟨false,25⟩⟩], [
        ⟨⟨false,6214957612256⟩,⟨false,6217248455697⟩⟩,
        ⟨⟨true,504298856278⟩,⟨true,503674941195⟩⟩,
        ⟨⟨false,47462244424⟩,⟨false,47554278705⟩⟩, ⟨⟨true,4693254659⟩,⟨true,4680731581⟩⟩,
        ⟨⟨false,477216171⟩,⟨false,478859691⟩⟩, ⟨⟨true,49934052⟩,⟨true,49722449⟩⟩,
        ⟨⟨false,5265782⟩,⟨false,5292847⟩⟩, ⟨⟨true,568199⟩,⟨true,564606⟩⟩,
        ⟨⟨false,61076⟩,⟨false,61722⟩⟩, ⟨⟨true,6856⟩,⟨true,6574⟩⟩,
        ⟨⟨false,639⟩,⟨false,889⟩⟩, ⟨⟨true,218⟩,⟨false,24⟩⟩, ⟨⟨true,77⟩,⟨false,165⟩⟩,
        ⟨⟨true,145⟩,⟨false,95⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,6303072329450⟩,⟨false,6305391887501⟩⟩, [
        ⟨⟨false,6279290433317⟩,⟨false,6281621023465⟩⟩,
        ⟨⟨true,498244195443⟩,⟨true,497615146838⟩⟩,
        ⟨⟨false,47387500428⟩,⟨false,47479717211⟩⟩, ⟨⟨true,4660915551⟩,⟨true,4648413519⟩⟩,
        ⟨⟨false,474941213⟩,⟨false,476579057⟩⟩, ⟨⟨true,49633962⟩,⟨true,49423276⟩⟩,
        ⟨⟨false,5236090⟩,⟨false,5263066⟩⟩, ⟨⟨true,564825⟩,⟨true,561210⟩⟩,
        ⟨⟨false,60695⟩,⟨false,61385⟩⟩, ⟨⟨true,6831⟩,⟨true,6496⟩⟩,
        ⟨⟨false,618⟩,⟨false,916⟩⟩, ⟨⟨true,234⟩,⟨false,57⟩⟩], [
        ⟨⟨false,6303072329450⟩,⟨false,6305391887501⟩⟩,
        ⟨⟨true,500578182978⟩,⟨true,499948227219⟩⟩,
        ⟨⟨false,47625892940⟩,⟨false,47718399414⟩⟩, ⟨⟨true,4685775879⟩,⟨true,4673222789⟩⟩,
        ⟨⟨false,477569803⟩,⟨false,479215336⟩⟩, ⟨⟨true,49916839⟩,⟨true,49705078⟩⟩,
        ⟨⟨false,5266619⟩,⟨false,5293738⟩⟩, ⟨⟨true,568179⟩,⟨true,564536⟩⟩,
        ⟨⟨false,61060⟩,⟨false,61754⟩⟩, ⟨⟨true,6872⟩,⟨true,6542⟩⟩,
        ⟨⟨false,623⟩,⟨false,921⟩⟩, ⟨⟨true,234⟩,⟨false,56⟩⟩, ⟨⟨true,93⟩,⟨false,197⟩⟩,
        ⟨⟨true,161⟩,⟨false,127⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,6342096289997⟩,⟨false,6344432695122⟩⟩, [
        ⟨⟨false,6318209835899⟩,⟨false,6320557421012⟩⟩,
        ⟨⟨true,495415621541⟩,⟨true,494783692246⟩⟩,
        ⟨⟨false,47595977497⟩,⟨false,47688584216⟩⟩, ⟨⟨true,4645331819⟩,⟨true,4632788939⟩⟩,
        ⟨⟨false,476122207⟩,⟨false,477763980⟩⟩, ⟨⟨true,49543302⟩,⟨true,49332198⟩⟩,
        ⟨⟨false,5243119⟩,⟨false,5270172⟩⟩, ⟨⟨true,564294⟩,⟨true,560627⟩⟩,
        ⟨⟨false,60714⟩,⟨false,61453⟩⟩, ⟨⟨true,6847⟩,⟨true,6464⟩⟩,
        ⟨⟨false,602⟩,⟨false,948⟩⟩, ⟨⟨true,250⟩,⟨false,89⟩⟩], [
        ⟨⟨false,6342096289997⟩,⟨false,6344432695122⟩⟩,
        ⟨⟨true,497741793509⟩,⟨true,497108961308⟩⟩,
        ⟨⟨false,47834962314⟩,⟨false,47927858841⟩⟩, ⟨⟨true,4670146657⟩,⟨true,4657552686⟩⟩,
        ⟨⟨false,478754334⟩,⟨false,480403802⟩⟩, ⟨⟨true,49825900⟩,⟨true,49613723⟩⟩,
        ⟨⟨false,5273669⟩,⟨false,5300866⟩⟩, ⟨⟨true,567644⟩,⟨true,563951⟩⟩,
        ⟨⟨false,61079⟩,⟨false,61822⟩⟩, ⟨⟨true,6888⟩,⟨true,6510⟩⟩,
        ⟨⟨false,607⟩,⟨false,953⟩⟩, ⟨⟨true,250⟩,⟨false,88⟩⟩, ⟨⟨true,109⟩,⟨false,229⟩⟩,
        ⟨⟨true,177⟩,⟨false,159⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,6358814638962⟩,⟨false,6361160062922⟩⟩, [
        ⟨⟨false,6334838345029⟩,⟨false,6337195021647⟩⟩,
        ⟨⟨true,493696526691⟩,⟨true,493063009469⟩⟩,
        ⟨⟨false,47774958467⟩,⟨false,47867823156⟩⟩, ⟨⟨true,4626564539⟩,⟨true,4613983470⟩⟩,
        ⟨⟨false,478104169⟩,⟨false,479751068⟩⟩, ⟨⟨true,49332524⟩,⟨true,49120745⟩⟩,
        ⟨⟨false,5265670⟩,⟨false,5292847⟩⟩, ⟨⟨true,561884⟩,⟨true,558161⟩⟩,
        ⟨⟨false,60953⟩,⟨false,61744⟩⟩, ⟨⟨true,6843⟩,⟨true,6412⟩⟩,
        ⟨⟨false,586⟩,⟨false,980⟩⟩, ⟨⟨true,266⟩,⟨false,121⟩⟩], [
        ⟨⟨false,6358814638962⟩,⟨false,6361160062922⟩⟩,
        ⟨⟨true,496013277501⟩,⟨true,495378860436⟩⟩,
        ⟨⟨false,48014938190⟩,⟨false,48108093064⟩⟩, ⟨⟨true,4651273557⟩,⟨true,4638641309⟩⟩,
        ⟨⟨false,480747628⟩,⟨false,482402239⟩⟩, ⟨⟨true,49613901⟩,⟨true,49401047⟩⟩,
        ⟨⟨false,5296353⟩,⟨false,5323676⟩⟩, ⟨⟨true,565220⟩,⟨true,561470⟩⟩,
        ⟨⟨false,61324⟩,⟨false,62116⟩⟩, ⟨⟨true,6884⟩,⟨true,6458⟩⟩,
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
        (hz : (⟨⟨false,169155635042⟩,⟨false,179727862232⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 2 bands d0 d1 θ :=
    enclose (p := 2) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,169155635042⟩,⟨false,179727862232⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA112) (ab := accB112)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z60B0
