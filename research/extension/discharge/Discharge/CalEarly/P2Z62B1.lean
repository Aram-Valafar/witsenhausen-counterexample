import Discharge.CalEarly.P2Z62D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z62B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P2Z62D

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

private def midA : Iv := ⟨⟨false,14796850858543⟩,⟨false,14798929416099⟩⟩
private def halfA : Iv := ⟨⟨false,3799104096637⟩,⟨false,3799151895516⟩⟩
private def midB : Iv := ⟨⟨false,22608684779368⟩,⟨false,22610879144049⟩⟩
private def halfB : Iv := ⟨⟨false,4012729824182⟩,⟨false,4012797832440⟩⟩
private def midDiff : Iv := ⟨⟨true,7811949727952⟩,⟨true,7811833920822⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3890819752679⟩,⟨true,3890758634357⟩⟩,
    ⟨⟨false,129426175692⟩,⟨false,129426602296⟩⟩, ⟨⟨false,823661593⟩,⟨false,823759585⟩⟩,
    ⟨⟨true,15665189⟩,⟨true,15664167⟩⟩, ⟨⟨true,776810⟩,⟨true,776741⟩⟩,
    ⟨⟨false,14902⟩,⟨false,14908⟩⟩, ⟨⟨false,818⟩,⟨false,822⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3890759222039⟩,⟨false,3890819197460⟩⟩,
    ⟨⟨false,132013428126⟩,⟨false,132014420538⟩⟩, ⟨⟨false,1176351161⟩,⟨false,1176448951⟩⟩,
    ⟨⟨true,13617400⟩,⟨true,13617267⟩⟩, ⟨⟨true,1044578⟩,⟨true,1044480⟩⟩,
    ⟨⟨false,10921⟩,⟨false,10925⟩⟩, ⟨⟨false,1355⟩,⟨false,1358⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1170436438620⟩,⟨false,1170769302051⟩⟩, [
        ⟨⟨false,1164145034988⟩,⟨false,1164481756523⟩⟩,
        ⟨⟨true,120524460750⟩,⟨true,120416386275⟩⟩,
        ⟨⟨false,12534540861⟩,⟨false,12553971965⟩⟩, ⟨⟨true,1315743605⟩,⟨true,1312793346⟩⟩,
        ⟨⟨false,138310187⟩,⟨false,138723605⟩⟩, ⟨⟨true,14709935⟩,⟨true,14654579⟩⟩,
        ⟨⟨false,1561107⟩,⟨false,1568331⟩⟩, ⟨⟨true,168089⟩,⟨true,167137⟩⟩,
        ⟨⟨false,17966⟩,⟨false,18114⟩⟩, ⟨⟨true,1979⟩,⟨true,1922⟩⟩,
        ⟨⟨false,186⟩,⟨false,237⟩⟩, ⟨⟨true,49⟩,⟨false,1⟩⟩], [
        ⟨⟨false,1170436438620⟩,⟨false,1170769302051⟩⟩,
        ⟨⟨true,121183462619⟩,⟨true,121075329877⟩⟩,
        ⟨⟨false,12603966340⟩,⟨false,12623455219⟩⟩, ⟨⟨true,1323111667⟩,⟨true,1320149511⟩⟩,
        ⟨⟨false,139093848⟩,⟨false,139509184⟩⟩, ⟨⟨true,14794124⟩,⟨true,14738491⟩⟩,
        ⟨⟨false,1570135⟩,⟨false,1577400⟩⟩, ⟨⟨true,169067⟩,⟨true,168116⟩⟩,
        ⟨⟨false,18074⟩,⟨false,18224⟩⟩, ⟨⟨true,1991⟩,⟨true,1932⟩⟩,
        ⟨⟨false,187⟩,⟨false,238⟩⟩, ⟨⟨true,49⟩,⟨false,1⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1975241614753⟩,⟨false,1975752151795⟩⟩, [
        ⟨⟨false,1966678996053⟩,⟨false,1967195596590⟩⟩,
        ⟨⟨true,180508825629⟩,⟨true,180336420342⟩⟩,
        ⟨⟨false,17063516277⟩,⟨false,17092020127⟩⟩, ⟨⟨true,1663105059⟩,⟨true,1659111738⟩⟩,
        ⟨⟨false,165082125⟩,⟨false,165605305⟩⟩, ⟨⟨true,16811530⟩,⟨true,16745130⟩⟩,
        ⟨⟨false,1725857⟩,⟨false,1734183⟩⟩, ⟨⟨true,181301⟩,⟨true,180218⟩⟩,
        ⟨⟨false,18993⟩,⟨false,19196⟩⟩, ⟨⟨true,2088⟩,⟨true,1982⟩⟩,
        ⟨⟨false,172⟩,⟨false,271⟩⟩, ⟨⟨true,81⟩,⟨false,17⟩⟩], [
        ⟨⟨false,1975241614753⟩,⟨false,1975752151795⟩⟩,
        ⟨⟨true,181341514275⟩,⟨true,181169041422⟩⟩,
        ⟨⟨false,17146368112⟩,⟨false,17174945179⟩⟩, ⟨⟨true,1671524016⟩,⟨true,1667516369⟩⟩,
        ⟨⟨false,165948421⟩,⟨false,166473817⟩⟩, ⟨⟨true,16902319⟩,⟨true,16835611⟩⟩,
        ⟨⟨false,1735412⟩,⟨false,1743783⟩⟩, ⟨⟨true,182325⟩,⟨true,181237⟩⟩,
        ⟨⟨false,19103⟩,⟨false,19311⟩⟩, ⟨⟨true,2100⟩,⟨true,1992⟩⟩,
        ⟨⟨false,173⟩,⟨false,272⟩⟩, ⟨⟨true,81⟩,⟨false,17⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2512400531887⟩,⟨false,2512995794255⟩⟩, [
        ⟨⟨false,2503257430651⟩,⟨false,2503859700925⟩⟩,
        ⟨⟨true,205063710201⟩,⟨true,204853042015⟩⟩,
        ⟨⟨false,18221016985⟩,⟨false,18253154628⟩⟩, ⟨⟨true,1719630309⟩,⟨true,1715362278⟩⟩,
        ⟨⟨false,167884257⟩,⟨false,168426500⟩⟩, ⟨⟨true,16955341⟩,⟨true,16887644⟩⟩,
        ⟨⟨false,1733216⟩,⟨false,1741658⟩⟩, ⟨⟨true,181716⟩,⟨true,180582⟩⟩,
        ⟨⟨false,18993⟩,⟨false,19244⟩⟩, ⟨⟨true,2120⟩,⟨true,1966⟩⟩,
        ⟨⟨false,156⟩,⟨false,303⟩⟩, ⟨⟨true,113⟩,⟨false,33⟩⟩], [
        ⟨⟨false,2512400531887⟩,⟨false,2512995794255⟩⟩,
        ⟨⟨true,205924613428⟩,⟨true,205713872129⟩⟩,
        ⟨⟨false,18305274066⟩,⟨false,18337487943⟩⟩, ⟨⟨true,1728121048⟩,⟨true,1723838388⟩⟩,
        ⟨⟨false,168754251⟩,⟨false,169298737⟩⟩, ⟨⟨true,17046327⟩,⟨true,16978319⟩⟩,
        ⟨⟨false,1742783⟩,⟨false,1751268⟩⟩, ⟨⟨true,182740⟩,⟨true,181603⟩⟩,
        ⟨⟨false,19103⟩,⟨false,19359⟩⟩, ⟨⟨true,2132⟩,⟨true,1976⟩⟩,
        ⟨⟨false,157⟩,⟨false,304⟩⟩, ⟨⟨true,113⟩,⟨false,33⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2860404248260⟩,⟨false,2861032668422⟩⟩, [
        ⟨⟨false,2851201070493⟩,⟨false,2851836672871⟩⟩,
        ⟨⟨true,210835870835⟩,⟨true,210602177992⟩⟩,
        ⟨⟨false,18340499719⟩,⟨false,18373595669⟩⟩, ⟨⟨true,1722414883⟩,⟨true,1718112698⟩⟩,
        ⟨⟨false,167951235⟩,⟨false,168494687⟩⟩, ⟨⟨true,16957094⟩,⟨true,16889317⟩⟩,
        ⟨⟨false,1733239⟩,⟨false,1741730⟩⟩, ⟨⟨true,181748⟩,⟨true,180566⟩⟩,
        ⟨⟨false,18977⟩,⟨false,19276⟩⟩, ⟨⟨true,2152⟩,⟨true,1950⟩⟩,
        ⟨⟨false,140⟩,⟨false,335⟩⟩, ⟨⟨true,145⟩,⟨false,49⟩⟩], [
        ⟨⟨false,2860404248260⟩,⟨false,2861032668422⟩⟩,
        ⟨⟨true,211698159478⟩,⟨true,211464390598⟩⟩,
        ⟨⟨false,18424790473⟩,⟨false,18457962902⟩⟩, ⟨⟨true,1730906482⟩,⟨true,1726589657⟩⟩,
        ⟨⟨false,168821252⟩,⟨false,169366949⟩⟩, ⟨⟨true,17048080⟩,⟨true,16979992⟩⟩,
        ⟨⟨false,1742806⟩,⟨false,1751340⟩⟩, ⟨⟨true,182772⟩,⟨true,181587⟩⟩,
        ⟨⟨false,19087⟩,⟨false,19391⟩⟩, ⟨⟨true,2164⟩,⟨true,1960⟩⟩,
        ⟨⟨false,141⟩,⟨false,336⟩⟩, ⟨⟨true,145⟩,⟨false,49⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,3079240736345⟩,⟨false,3079890841340⟩⟩, [
        ⟨⟨false,3070011744368⟩,⟨false,3070669152213⟩⟩,
        ⟨⟨true,208041712324⟩,⟨true,207793826389⟩⟩,
        ⟨⟨false,18391802502⟩,⟨false,18425296298⟩⟩, ⟨⟨true,1721339111⟩,⟨true,1717024197⟩⟩,
        ⟨⟨false,167975463⟩,⟨false,168519360⟩⟩, ⟨⟨true,16956541⟩,⟨true,16888708⟩⟩,
        ⟨⟨false,1733233⟩,⟨false,1741773⟩⟩, ⟨⟨true,181764⟩,⟨true,180534⟩⟩,
        ⟨⟨false,18961⟩,⟨false,19308⟩⟩, ⟨⟨true,2168⟩,⟨true,1918⟩⟩,
        ⟨⟨false,124⟩,⟨false,367⟩⟩, ⟨⟨true,161⟩,⟨false,81⟩⟩], [
        ⟨⟨false,3079240736345⟩,⟨false,3079890841340⟩⟩,
        ⟨⟨true,208903458188⟩,⟨true,208655499502⟩⟩,
        ⟨⟨false,18476105451⟩,⟨false,18509675786⟩⟩, ⟨⟨true,1729830424⟩,⟨true,1725500862⟩⟩,
        ⟨⟨false,168845485⟩,⟨false,169391629⟩⟩, ⟨⟨true,17047526⟩,⟨true,16979383⟩⟩,
        ⟨⟨false,1742800⟩,⟨false,1751383⟩⟩, ⟨⟨true,182788⟩,⟨true,181555⟩⟩,
        ⟨⟨false,19071⟩,⟨false,19423⟩⟩, ⟨⟨true,2180⟩,⟨true,1928⟩⟩,
        ⟨⟨false,125⟩,⟨false,368⟩⟩, ⟨⟨true,161⟩,⟨false,81⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩,
        ⟨⟨true,144⟩,⟨false,96⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,3212810396596⟩,⟨false,3213484627551⟩⟩, [
        ⟨⟨false,3203456719544⟩,⟨false,3204138565703⟩⟩,
        ⟨⟨true,202395218678⟩,⟨true,202138332996⟩⟩,
        ⟨⟨false,18640383888⟩,⟨false,18674562189⟩⟩, ⟨⟨true,1709991152⟩,⟨true,1705629036⟩⟩,
        ⟨⟨false,168510403⟩,⟨false,169057472⟩⟩, ⟨⟨true,16930633⟩,⟨true,16862565⟩⟩,
        ⟨⟨false,1734498⟩,⟨false,1743096⟩⟩, ⟨⟨true,181722⟩,⟨true,180444⟩⟩,
        ⟨⟨false,18945⟩,⟨false,19340⟩⟩, ⟨⟨true,2184⟩,⟨true,1886⟩⟩,
        ⟨⟨false,108⟩,⟨false,399⟩⟩, ⟨⟨true,177⟩,⟨false,113⟩⟩], [
        ⟨⟨false,3212810396596⟩,⟨false,3213484627551⟩⟩,
        ⟨⟨true,203251271411⟩,⟨true,202994321186⟩⟩,
        ⟨⟨false,18724955336⟩,⟨false,18759210028⟩⟩, ⟨⟨true,1718469461⟩,⟨true,1714092658⟩⟩,
        ⟨⟨false,169381070⟩,⟨false,169930388⟩⟩, ⟨⟨true,17021585⟩,⟨true,16953205⟩⟩,
        ⟨⟨false,1744066⟩,⟨false,1752707⟩⟩, ⟨⟨true,182746⟩,⟨true,181465⟩⟩,
        ⟨⟨false,19055⟩,⟨false,19455⟩⟩, ⟨⟨true,2196⟩,⟨true,1896⟩⟩,
        ⟨⟨false,109⟩,⟨false,400⟩⟩, ⟨⟨true,177⟩,⟨false,113⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩,
        ⟨⟨true,160⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,3291944679397⟩,⟨false,3292639763701⟩⟩, [
        ⟨⟨false,3282382717275⟩,⟨false,3283085717940⟩⟩,
        ⟨⟨true,196709691576⟩,⟨true,196446981017⟩⟩,
        ⟨⟨false,19055695969⟩,⟨false,19090631146⟩⟩, ⟨⟨true,1679233993⟩,⟨true,1674794346⟩⟩,
        ⟨⟨false,170818303⟩,⟨false,171373232⟩⟩, ⟨⟨true,16755291⟩,⟨true,16686421⟩⟩,
        ⟨⟨false,1747961⟩,⟨false,1756668⟩⟩, ⟨⟨true,180700⟩,⟨true,179367⟩⟩,
        ⟨⟨false,19004⟩,⟨false,19447⟩⟩, ⟨⟨true,2199⟩,⟨true,1853⟩⟩, ⟨⟨false,92⟩,⟨false,431⟩⟩,
        ⟨⟨true,193⟩,⟨false,145⟩⟩], [
        ⟨⟨false,3291944679397⟩,⟨false,3292639763701⟩⟩,
        ⟨⟨true,197550319961⟩,⟨true,197287553672⟩⟩,
        ⟨⟨false,19141425015⟩,⟨false,19176436594⟩⟩, ⟨⟨true,1687624332⟩,⟨true,1683169934⟩⟩,
        ⟨⟨false,171695732⟩,⟨false,172252926⟩⟩, ⟨⟨true,16845722⟩,⟨true,16776532⟩⟩,
        ⟨⟨false,1757573⟩,⟨false,1766322⟩⟩, ⟨⟨true,181717⟩,⟨true,180385⟩⟩,
        ⟨⟨false,19114⟩,⟨false,19562⟩⟩, ⟨⟨true,2211⟩,⟨true,1863⟩⟩, ⟨⟨false,93⟩,⟨false,432⟩⟩,
        ⟨⟨true,193⟩,⟨false,145⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩, ⟨⟨true,176⟩,⟨false,160⟩⟩,
        ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,3337452939857⟩,⟨false,3338163850804⟩⟩, [
        ⟨⟨false,3327653226080⟩,⟨false,3328372268387⟩⟩,
        ⟨⟨true,192095171478⟩,⟨true,191828650643⟩⟩,
        ⟨⟨false,19529368276⟩,⟨false,19564979068⟩⟩, ⟨⟨true,1630267752⟩,⟨true,1625731616⟩⟩,
        ⟨⟨false,175915587⟩,⟨false,176483169⟩⟩, ⟨⟨true,16221100⟩,⟨true,16150537⟩⟩,
        ⟨⟨false,1804303⟩,⟨false,1813252⟩⟩, ⟨⟨true,174741⟩,⟨true,173335⟩⟩,
        ⟨⟨false,19620⟩,⟨false,20112⟩⟩, ⟨⟨true,2152⟩,⟨true,1758⟩⟩, ⟨⟨false,77⟩,⟨false,464⟩⟩,
        ⟨⟨true,209⟩,⟨false,177⟩⟩], [
        ⟨⟨false,3337452939857⟩,⟨false,3338163850804⟩⟩,
        ⟨⟨true,192911222435⟩,⟨true,192644652251⟩⟩,
        ⟨⟨false,19617655877⟩,⟨false,19653343711⟩⟩, ⟨⟨true,1638389914⟩,⟨true,1633838843⟩⟩,
        ⟨⟨false,176821312⟩,⟨false,177391193⟩⟩, ⟨⟨true,16308526⟩,⟨true,16237638⟩⟩,
        ⟨⟨false,1814237⟩,⟨false,1823227⟩⟩, ⟨⟨true,175721⟩,⟨true,174316⟩⟩,
        ⟨⟨false,19731⟩,⟨false,20231⟩⟩, ⟨⟨true,2164⟩,⟨true,1768⟩⟩, ⟨⟨false,78⟩,⟨false,465⟩⟩,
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
    ⟨true, ⟨⟨false,3146577717178⟩,⟨false,3147920071345⟩⟩, [
        ⟨⟨false,3128847815531⟩,⟨false,3130196348449⟩⟩,
        ⟨⟨true,331780111437⟩,⟨true,331424986360⟩⟩,
        ⟨⟨false,35320205034⟩,⟨false,35382242481⟩⟩, ⟨⟨true,3795625431⟩,⟨true,3786213218⟩⟩,
        ⟨⟨false,408154638⟩,⟨false,409485334⟩⟩, ⟨⟨true,44415529⟩,⟨true,44235030⟩⟩,
        ⟨⟨false,4818440⟩,⟨false,4842299⟩⟩, ⟨⟨true,530487⟩,⟨true,527361⟩⟩,
        ⟨⟨false,57963⟩,⟨false,58393⟩⟩, ⟨⟨true,6468⟩,⟨true,6382⟩⟩,
        ⟨⟨false,685⟩,⟨false,741⟩⟩, ⟨⟨true,105⟩,⟨true,54⟩⟩], [
        ⟨⟨false,3146577717178⟩,⟨false,3147920071345⟩⟩,
        ⟨⟨true,333681483982⟩,⟨true,333325634884⟩⟩,
        ⟨⟨false,35525101795⟩,⟨false,35587375441⟩⟩, ⟨⟨true,3817876145⟩,⟨true,3808420242⟩⟩,
        ⟨⟨false,410573693⟩,⟨false,411911218⟩⟩, ⟨⟨true,44681289⟩,⟨true,44499801⟩⟩,
        ⟨⟨false,4847549⟩,⟨false,4871545⟩⟩, ⟨⟨true,533717⟩,⟨true,530573⟩⟩,
        ⟨⟨false,58317⟩,⟨false,58753⟩⟩, ⟨⟨true,6510⟩,⟨true,6422⟩⟩,
        ⟨⟨false,689⟩,⟨false,746⟩⟩, ⟨⟨true,105⟩,⟨true,54⟩⟩, ⟨⟨true,13⟩,⟨false,37⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,4791262432201⟩,⟨false,4793189694449⟩⟩, [
        ⟨⟨false,4768622614134⟩,⟨false,4770559286361⟩⟩,
        ⟨⟨true,457902482242⟩,⟨true,457390054771⟩⟩,
        ⟨⟨false,45110626274⟩,⟨false,45194386283⟩⟩, ⟨⟨true,4567510098⟩,⟨true,4555583647⟩⟩,
        ⟨⟨false,469236943⟩,⟨false,470836206⟩⟩, ⟨⟨true,49338366⟩,⟨true,49130396⟩⟩,
        ⟨⟨false,5214146⟩,⟨false,5240767⟩⟩, ⟨⟨true,563008⟩,⟨true,559584⟩⟩,
        ⟨⟨false,60587⟩,⟨false,61085⟩⟩, ⟨⟨true,6713⟩,⟨true,6575⟩⟩,
        ⟨⟨false,681⟩,⟨false,786⟩⟩, ⟨⟨true,137⟩,⟨true,38⟩⟩], [
        ⟨⟨false,4791262432201⟩,⟨false,4793189694449⟩⟩,
        ⟨⟨true,460189859291⟩,⟨true,459676554453⟩⟩,
        ⟨⟨false,45346157620⟩,⟨false,45430200554⟩⟩, ⟨⟨true,4592222757⟩,⟨true,4580245922⟩⟩,
        ⟨⟨false,471854480⟩,⟨false,473461363⟩⟩, ⟨⟨true,49620383⟩,⟨true,49411335⟩⟩,
        ⟨⟨false,5244581⟩,⟨false,5271348⟩⟩, ⟨⟨true,566348⟩,⟨true,562906⟩⟩,
        ⟨⟨false,60950⟩,⟨false,61453⟩⟩, ⟨⟨true,6757⟩,⟨true,6615⟩⟩,
        ⟨⟨false,685⟩,⟨false,791⟩⟩, ⟨⟨true,137⟩,⟨true,38⟩⟩, ⟨⟨true,29⟩,⟨false,69⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,5622842924880⟩,⟨false,5625007521739⟩⟩, [
        ⟨⟨false,5599236461975⟩,⟨false,5601411628259⟩⟩,
        ⟨⟨true,497371239652⟩,⟨true,496790189518⟩⟩,
        ⟨⟨false,47038256485⟩,⟨false,47128516110⟩⟩, ⟨⟨true,4664892670⟩,⟨true,4652465419⟩⟩,
        ⟨⟨false,474218905⟩,⟨false,475853750⟩⟩, ⟨⟨true,49601951⟩,⟨true,49391525⟩⟩,
        ⟨⟨false,5228039⟩,⟨false,5254853⟩⟩, ⟨⟨true,563792⟩,⟨true,560313⟩⟩,
        ⟨⟨false,60607⟩,⟨false,61153⟩⟩, ⟨⟨true,6745⟩,⟨true,6559⟩⟩,
        ⟨⟨false,665⟩,⟨false,818⟩⟩, ⟨⟨true,169⟩,⟨true,22⟩⟩], [
        ⟨⟨false,5622842924880⟩,⟨false,5625007521739⟩⟩,
        ⟨⟨true,499707231255⟩,⟨true,499125272306⟩⟩,
        ⟨⟨false,47276286162⟩,⟨false,47366835288⟩⟩, ⟨⟨true,4689736913⟩,⟨true,4677258654⟩⟩,
        ⟨⟨false,476843421⟩,⟨false,478485927⟩⟩, ⟨⟨true,49884344⟩,⟨true,49672841⟩⟩,
        ⟨⟨false,5258494⟩,⟨false,5285454⟩⟩, ⟨⟨true,567133⟩,⟨true,563635⟩⟩,
        ⟨⟨false,60970⟩,⟨false,61521⟩⟩, ⟨⟨true,6789⟩,⟨true,6599⟩⟩,
        ⟨⟨false,669⟩,⟨false,823⟩⟩, ⟨⟨true,169⟩,⟨true,22⟩⟩, ⟨⟨true,45⟩,⟨false,101⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,6029570188978⟩,⟨false,6031822600975⟩⟩, [
        ⟨⟨false,6005884446520⟩,⟨false,6008147599205⟩⟩,
        ⟨⟨true,504630524323⟩,⟨true,504019603569⟩⟩,
        ⟨⟨false,47195972870⟩,⟨false,47287527421⟩⟩, ⟨⟨true,4668718051⟩,⟨true,4656242715⟩⟩,
        ⟨⟨false,474314202⟩,⟨false,475950802⟩⟩, ⟨⟨true,49604520⟩,⟨true,49393994⟩⟩,
        ⟨⟨false,5228086⟩,⟨false,5254948⟩⟩, ⟨⟨true,563824⟩,⟨true,560297⟩⟩,
        ⟨⟨false,60591⟩,⟨false,61185⟩⟩, ⟨⟨true,6777⟩,⟨true,6543⟩⟩,
        ⟨⟨false,649⟩,⟨false,850⟩⟩, ⟨⟨true,201⟩,⟨true,6⟩⟩], [
        ⟨⟨false,6029570188978⟩,⟨false,6031822600975⟩⟩,
        ⟨⟨true,506968419553⟩,⟨true,506356584674⟩⟩,
        ⟨⟨false,47434050452⟩,⟨false,47525894887⟩⟩, ⟨⟨true,4693563565⟩,⟨true,4681037201⟩⟩,
        ⟨⟨false,476938751⟩,⟨false,478583013⟩⟩, ⟨⟨true,49886913⟩,⟨true,49675311⟩⟩,
        ⟨⟨false,5258541⟩,⟨false,5285549⟩⟩, ⟨⟨true,567165⟩,⟨true,563619⟩⟩,
        ⟨⟨false,60954⟩,⟨false,61553⟩⟩, ⟨⟨true,6821⟩,⟨true,6583⟩⟩,
        ⟨⟨false,653⟩,⟨false,855⟩⟩, ⟨⟨true,201⟩,⟨true,6⟩⟩, ⟨⟨true,61⟩,⟨false,133⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,6221995966604⟩,⟨false,6224291131875⟩⟩, [
        ⟨⟨false,6198289007134⟩,⟨false,6200595019690⟩⟩,
        ⟨⟨true,502306240355⟩,⟨true,501682090765⟩⟩,
        ⟨⟨false,47238132810⟩,⟨false,47330012358⟩⟩, ⟨⟨true,4667836693⟩,⟨true,4655351196⟩⟩,
        ⟨⟨false,474334092⟩,⟨false,475971053⟩⟩, ⟨⟨true,49604069⟩,⟨true,49393489⟩⟩,
        ⟨⟨false,5228078⟩,⟨false,5254988⟩⟩, ⟨⟨true,563841⟩,⟨true,560266⟩⟩,
        ⟨⟨false,60575⟩,⟨false,61217⟩⟩, ⟨⟨true,6794⟩,⟨true,6512⟩⟩,
        ⟨⟨false,633⟩,⟨false,882⟩⟩, ⟨⟨true,218⟩,⟨false,25⟩⟩], [
        ⟨⟨false,6221995966604⟩,⟨false,6224291131875⟩⟩,
        ⟨⟨true,504643691036⟩,⟨true,504018629864⟩⟩,
        ⟨⟨false,47476220428⟩,⟨false,47568389861⟩⟩, ⟨⟨true,4692681970⟩,⟨true,4680145444⟩⟩,
        ⟨⟨false,476958648⟩,⟨false,478603271⟩⟩, ⟨⟨true,49886462⟩,⟨true,49674806⟩⟩,
        ⟨⟨false,5258533⟩,⟨false,5285589⟩⟩, ⟨⟨true,567182⟩,⟨true,563588⟩⟩,
        ⟨⟨false,60938⟩,⟨false,61585⟩⟩, ⟨⟨true,6838⟩,⟨true,6552⟩⟩,
        ⟨⟨false,637⟩,⟨false,887⟩⟩, ⟨⟨true,218⟩,⟨false,25⟩⟩, ⟨⟨true,77⟩,⟨false,165⟩⟩,
        ⟨⟨true,145⟩,⟨false,95⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,6310056098955⟩,⟨false,6312379984234⟩⟩, [
        ⟨⟨false,6286266981625⟩,⟨false,6288601927742⟩⟩,
        ⟨⟨true,498586810090⟩,⟨true,497956614476⟩⟩,
        ⟨⟨false,47401909508⟩,⟨false,47494262156⟩⟩, ⟨⟨true,4660344287⟩,⟨true,4647828710⟩⟩,
        ⟨⟨false,474688715⟩,⟨false,476327694⟩⟩, ⟨⟨true,49586792⟩,⟨true,49376053⟩⟩,
        ⟨⟨false,5228919⟩,⟨false,5255883⟩⟩, ⟨⟨true,563821⟩,⟨true,560196⟩⟩,
        ⟨⟨false,60559⟩,⟨false,61249⟩⟩, ⟨⟨true,6810⟩,⟨true,6480⟩⟩,
        ⟨⟨false,617⟩,⟨false,914⟩⟩, ⟨⟨true,234⟩,⟨false,57⟩⟩], [
        ⟨⟨false,6310056098955⟩,⟨false,6312379984234⟩⟩,
        ⟨⟨true,500920502622⟩,⟨true,500289399951⟩⟩,
        ⟨⟨false,47640175095⟩,⟨false,47732817536⟩⟩, ⟨⟨true,4685180886⟩,⟨true,4672614270⟩⟩,
        ⟨⟨false,477313706⟩,⟨false,478960346⟩⟩, ⟨⟨true,49869165⟩,⟨true,49657347⟩⟩,
        ⟨⟨false,5259376⟩,⟨false,5286487⟩⟩, ⟨⟨true,567161⟩,⟨true,563518⟩⟩,
        ⟨⟨false,60922⟩,⟨false,61617⟩⟩, ⟨⟨true,6854⟩,⟨true,6520⟩⟩,
        ⟨⟨false,621⟩,⟨false,919⟩⟩, ⟨⟨true,234⟩,⟨false,57⟩⟩, ⟨⟨true,93⟩,⟨false,197⟩⟩,
        ⟨⟨true,161⟩,⟨false,127⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,6349038827381⟩,⟨false,6351379553641⟩⟩, [
        ⟨⟨false,6325145103781⟩,⟨false,6327497038860⟩⟩,
        ⟨⟨true,495759057197⟩,⟨true,495125981319⟩⟩,
        ⟨⟨false,47610482419⟩,⟨false,47703225232⟩⟩, ⟨⟨true,4644742008⟩,⟨true,4632185526⟩⟩,
        ⟨⟨false,475871956⟩,⟨false,477514875⟩⟩, ⟨⟨true,49495895⟩,⟨true,49284738⟩⟩,
        ⟨⟨false,5235972⟩,⟨false,5263015⟩⟩, ⟨⟨true,563286⟩,⟨true,559611⟩⟩,
        ⟨⟨false,60578⟩,⟨false,61317⟩⟩, ⟨⟨true,6826⟩,⟨true,6448⟩⟩,
        ⟨⟨false,601⟩,⟨false,946⟩⟩, ⟨⟨true,250⟩,⟨false,89⟩⟩], [
        ⟨⟨false,6349038827381⟩,⟨false,6351379553641⟩⟩,
        ⟨⟨true,498084924840⟩,⟨true,497450946162⟩⟩,
        ⟨⟨false,47849341441⟩,⟨false,47942374161⟩⟩, ⟨⟨true,4669533002⟩,⟨true,4656925444⟩⟩,
        ⟨⟨false,478500496⟩,⟨false,480151078⟩⟩, ⟨⟨true,49777990⟩,⟨true,49565753⟩⟩,
        ⟨⟨false,5266449⟩,⟨false,5293640⟩⟩, ⟨⟨true,566625⟩,⟨true,562931⟩⟩,
        ⟨⟨false,60942⟩,⟨false,61685⟩⟩, ⟨⟨true,6870⟩,⟨true,6488⟩⟩,
        ⟨⟨false,605⟩,⟨false,951⟩⟩, ⟨⟨true,250⟩,⟨false,89⟩⟩, ⟨⟨true,109⟩,⟨false,229⟩⟩,
        ⟨⟨true,177⟩,⟨false,159⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,6365732113686⟩,⟨false,6368081850908⟩⟩, [
        ⟨⟨false,6341748586065⟩,⟨false,6344109604762⟩⟩,
        ⟨⟨true,494041595499⟩,⟨true,493406932216⟩⟩,
        ⟨⟨false,47789391460⟩,⟨false,47882392200⟩⟩, ⟨⟨true,4625972119⟩,⟨true,4613377431⟩⟩,
        ⟨⟨false,477855253⟩,⟨false,479503304⟩⟩, ⟨⟨true,49284863⟩,⟨true,49073032⟩⟩,
        ⟨⟨false,5258561⟩,⟨false,5285731⟩⟩, ⟨⟨true,560871⟩,⟨true,557139⟩⟩,
        ⟨⟨false,60819⟩,⟨false,61610⟩⟩, ⟨⟨true,6822⟩,⟨true,6396⟩⟩,
        ⟨⟨false,585⟩,⟨false,978⟩⟩, ⟨⟨true,266⟩,⟨false,121⟩⟩], [
        ⟨⟨false,6365732113686⟩,⟨false,6368081850908⟩⟩,
        ⟨⟨true,496358040642⟩,⟨true,495722477633⟩⟩,
        ⟨⟨false,48029246059⟩,⟨false,48122537088⟩⟩, ⟨⟨true,4650657169⟩,⟨true,4638011313⟩⟩,
        ⟨⟨false,480495144⟩,⟨false,482150874⟩⟩, ⟨⟨true,49565734⟩,⟨true,49352817⟩⟩,
        ⟨⟨false,5289172⟩,⟨false,5316488⟩⟩, ⟨⟨true,564195⟩,⟨true,560443⟩⟩,
        ⟨⟨false,61187⟩,⟨false,61980⟩⟩, ⟨⟨true,6866⟩,⟨true,6436⟩⟩,
        ⟨⟨false,589⟩,⟨false,983⟩⟩, ⟨⟨true,266⟩,⟨false,121⟩⟩, ⟨⟨true,125⟩,⟨false,261⟩⟩,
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
        (hz : (⟨⟨false,222016770993⟩,⟨false,232588998183⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 2 bands d0 d1 θ :=
    enclose (p := 2) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,222016770993⟩,⟨false,232588998183⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA112) (ab := accB112)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z62B1
