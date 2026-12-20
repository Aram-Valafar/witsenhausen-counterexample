import Discharge.CalEarly.P2Z73D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z73B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P2Z73D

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

private def midA : Iv := ⟨⟨false,14842585093556⟩,⟨false,14844664220262⟩⟩
private def halfA : Iv := ⟨⟨false,3800157086207⟩,⟨false,3800205020326⟩⟩
private def midB : Iv := ⟨⟨false,22656969288793⟩,⟨false,22659164463954⟩⟩
private def halfB : Iv := ⟨⟨false,4014227109025⟩,⟨false,4014295223371⟩⟩
private def midDiff : Iv := ⟨⟨true,7814500243694⟩,⟨true,7814384195233⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3892140747976⟩,⟨true,3892078315039⟩⟩,
    ⟨⟨false,129435592616⟩,⟨false,129436022324⟩⟩, ⟨⟨false,825814156⟩,⟨false,825912204⟩⟩,
    ⟨⟨true,15643098⟩,⟨true,15642071⟩⟩, ⟨⟨true,778204⟩,⟨true,778135⟩⟩,
    ⟨⟨false,14865⟩,⟨false,14871⟩⟩, ⟨⟨false,820⟩,⟨false,824⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3892079502719⟩,⟨false,3892139592753⟩⟩,
    ⟨⟨false,132035296435⟩,⟨false,132036292240⟩⟩, ⟨⟨false,1178502917⟩,⟨false,1178600762⟩⟩,
    ⟨⟨true,13614905⟩,⟨true,13614768⟩⟩, ⟨⟨true,1046638⟩,⟨true,1046539⟩⟩,
    ⟨⟨false,10904⟩,⟨false,10908⟩⟩, ⟨⟨false,1360⟩,⟨false,1363⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1176804040580⟩,⟨false,1177139437516⟩⟩, [
        ⟨⟨false,1170477118853⟩,⟨false,1170816533155⟩⟩,
        ⟨⟨true,121192627381⟩,⟨true,121082435415⟩⟩,
        ⟨⟨false,12605008449⟩,⟨false,12624854260⟩⟩, ⟨⟨true,1323305106⟩,⟨true,1320290742⟩⟩,
        ⟨⟨false,139112179⟩,⟨false,139534573⟩⟩, ⟨⟨true,14797356⟩,⟨true,14740807⟩⟩,
        ⟨⟨false,1570424⟩,⟨false,1577798⟩⟩, ⟨⟨true,169116⟩,⟨true,168151⟩⟩,
        ⟨⟨false,18077⟩,⟨false,18229⟩⟩, ⟨⟨true,1992⟩,⟨true,1932⟩⟩,
        ⟨⟨false,187⟩,⟨false,238⟩⟩, ⟨⟨true,49⟩,⟨false,1⟩⟩], [
        ⟨⟨false,1176804040580⟩,⟨false,1177139437516⟩⟩,
        ⟨⟨true,121855401691⟩,⟨true,121745157749⟩⟩,
        ⟨⟨false,12674838114⟩,⟨false,12694742151⟩⟩, ⟨⟨true,1330716798⟩,⟨true,1327690363⟩⟩,
        ⟨⟨false,139900535⟩,⟨false,140324873⟩⟩, ⟨⟨true,14882059⟩,⟨true,14825230⟩⟩,
        ⟨⟨false,1579507⟩,⟨false,1586922⟩⟩, ⟨⟨true,170104⟩,⟨true,169136⟩⟩,
        ⟨⟨false,18184⟩,⟨false,18336⟩⟩, ⟨⟨true,2004⟩,⟨true,1945⟩⟩,
        ⟨⟨false,188⟩,⟨false,239⟩⟩, ⟨⟨true,49⟩,⟨true,0⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1984764583291⟩,⟨false,1985278817310⟩⟩, [
        ⟨⟨false,1976156937115⟩,⟨false,1976677471880⟩⟩,
        ⟨⟨true,181420281413⟩,⟨true,181244475540⟩⟩,
        ⟨⟨false,17152801187⟩,⟨false,17181907450⟩⟩, ⟨⟨true,1672165886⟩,⟨true,1668087093⟩⟩,
        ⟨⟨false,166001292⟩,⟨false,166535647⟩⟩, ⟨⟨true,16908535⟩,⟨true,16840729⟩⟩,
        ⟨⟨false,1735929⟩,⟨false,1744428⟩⟩, ⟨⟨true,182394⟩,⟨true,181290⟩⟩,
        ⟨⟨false,19108⟩,⟨false,19317⟩⟩, ⟨⟨true,2101⟩,⟨true,1992⟩⟩,
        ⟨⟨false,173⟩,⟨false,272⟩⟩, ⟨⟨true,81⟩,⟨false,17⟩⟩], [
        ⟨⟨false,1984764583291⟩,⟨false,1985278817310⟩⟩,
        ⟨⟨true,182257486810⟩,⟨true,182081622047⟩⟩,
        ⟨⟨false,17236116398⟩,⟨false,17265296416⟩⟩, ⟨⟨true,1680633235⟩,⟨true,1676539912⟩⟩,
        ⟨⟨false,166872662⟩,⟨false,167409268⟩⟩, ⟨⟨true,16999869⟩,⟨true,16931751⟩⟩,
        ⟨⟨false,1745541⟩,⟨false,1754084⟩⟩, ⟨⟨true,183427⟩,⟨true,182320⟩⟩,
        ⟨⟨false,19219⟩,⟨false,19426⟩⟩, ⟨⟨true,2113⟩,⟨true,2005⟩⟩,
        ⟨⟨false,174⟩,⟨false,273⟩⟩, ⟨⟨true,81⟩,⟨false,16⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2523205557841⟩,⟨false,2523805011344⟩⟩, [
        ⟨⟨false,2514015822643⟩,⟨false,2514622552178⟩⟩,
        ⟨⟨true,206038611571⟩,⟨true,205823775770⟩⟩,
        ⟨⟨false,18313446596⟩,⟨false,18346257135⟩⟩, ⟨⟨true,1728857434⟩,⟨true,1724498855⟩⟩,
        ⟨⟨false,168811845⟩,⟨false,169365597⟩⟩, ⟨⟨true,17052817⟩,⟨true,16983688⟩⟩,
        ⟨⟨false,1743314⟩,⟨false,1751928⟩⟩, ⟨⟨true,182810⟩,⟨true,181656⟩⟩,
        ⟨⟨false,19108⟩,⟨false,19365⟩⟩, ⟨⟨true,2133⟩,⟨true,1976⟩⟩,
        ⟨⟨false,157⟩,⟨false,304⟩⟩, ⟨⟨true,113⟩,⟨false,33⟩⟩], [
        ⟨⟨false,2523205557841⟩,⟨false,2523805011344⟩⟩,
        ⟨⟨true,206904113178⟩,⟨true,206689213552⟩⟩,
        ⟨⟨false,18398171344⟩,⟨false,18431058668⟩⟩, ⟨⟨true,1737396795⟩,⟨true,1733023379⟩⟩,
        ⟨⟨false,169686923⟩,⟨false,170242954⟩⟩, ⟨⟨true,17144346⟩,⟨true,17074902⟩⟩,
        ⟨⟨false,1752936⟩,⟨false,1761596⟩⟩, ⟨⟨true,183845⟩,⟨true,182686⟩⟩,
        ⟨⟨false,19219⟩,⟨false,19474⟩⟩, ⟨⟨true,2145⟩,⟨true,1989⟩⟩,
        ⟨⟨false,158⟩,⟨false,305⟩⟩, ⟨⟨true,113⟩,⟨false,32⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2871501135725⟩,⟨false,2872133951533⟩⟩, [
        ⟨⟨false,2862251230185⟩,⟨false,2862891503298⟩⟩,
        ⟨⟨true,211818202616⟩,⟨true,211579892036⟩⟩,
        ⟨⟨false,18433102257⟩,⟨false,18466886506⟩⟩, ⟨⟨true,1731646987⟩,⟨true,1727253753⟩⟩,
        ⟨⟨false,168878943⟩,⟨false,169433921⟩⟩, ⟨⟨true,17054573⟩,⟨true,16985364⟩⟩,
        ⟨⟨false,1743337⟩,⟨false,1752000⟩⟩, ⟨⟨true,182842⟩,⟨true,181640⟩⟩,
        ⟨⟨false,19092⟩,⟨false,19397⟩⟩, ⟨⟨true,2165⟩,⟨true,1960⟩⟩,
        ⟨⟨false,141⟩,⟨false,336⟩⟩, ⟨⟨true,145⟩,⟨false,49⟩⟩], [
        ⟨⟨false,2871501135725⟩,⟨false,2872133951533⟩⟩,
        ⟨⟨true,212685091970⟩,⟨true,212446714707⟩⟩,
        ⟨⟨false,18517860745⟩,⟨false,18551722022⟩⟩, ⟨⟨true,1740187212⟩,⟨true,1735779132⟩⟩,
        ⟨⟨false,169754043⟩,⟨false,170311301⟩⟩, ⟨⟨true,17146103⟩,⟨true,17076579⟩⟩,
        ⟨⟨false,1752959⟩,⟨false,1761669⟩⟩, ⟨⟨true,183877⟩,⟨true,182670⟩⟩,
        ⟨⟨false,19203⟩,⟨false,19506⟩⟩, ⟨⟨true,2177⟩,⟨true,1973⟩⟩,
        ⟨⟨false,142⟩,⟨false,337⟩⟩, ⟨⟨true,145⟩,⟨false,48⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,3090179298940⟩,⟨false,3090833897689⟩⟩, [
        ⟨⟨false,3080903608875⟩,⟨false,3081565788837⟩⟩,
        ⟨⟨true,209027241677⟩,⟨true,208774480855⟩⟩,
        ⟨⟨false,18484339299⟩,⟨false,18518527606⟩⟩, ⟨⟨true,1730572695⟩,⟨true,1726166559⟩⟩,
        ⟨⟨false,168903135⟩,⟨false,169458564⟩⟩, ⟨⟨true,17054021⟩,⟨true,16984756⟩⟩,
        ⟨⟨false,1743331⟩,⟨false,1752043⟩⟩, ⟨⟨true,182858⟩,⟨true,181608⟩⟩,
        ⟨⟨false,19076⟩,⟨false,19429⟩⟩, ⟨⟨true,2181⟩,⟨true,1928⟩⟩,
        ⟨⟨false,125⟩,⟨false,368⟩⟩, ⟨⟨true,161⟩,⟨false,81⟩⟩], [
        ⟨⟨false,3090179298940⟩,⟨false,3090833897689⟩⟩,
        ⟨⟨true,209893588934⟩,⟨true,209640764742⟩⟩,
        ⟨⟨false,18569109968⟩,⟨false,18603375358⟩⟩, ⟨⟨true,1739112632⟩,⟨true,1734691649⟩⟩,
        ⟨⟨false,169778241⟩,⟨false,170335950⟩⟩, ⟨⟨true,17145550⟩,⟨true,17075971⟩⟩,
        ⟨⟨false,1752953⟩,⟨false,1761712⟩⟩, ⟨⟨true,183893⟩,⟨true,182638⟩⟩,
        ⟨⟨false,19187⟩,⟨false,19538⟩⟩, ⟨⟨true,2193⟩,⟨true,1941⟩⟩,
        ⟨⟨false,126⟩,⟨false,369⟩⟩, ⟨⟨true,161⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩,
        ⟨⟨true,144⟩,⟨false,96⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,3223441790533⟩,⟨false,3224120543791⟩⟩, [
        ⟨⟨false,3214041710744⟩,⟨false,3214728363680⟩⟩,
        ⟨⟨true,203394109361⟩,⟨true,203132207767⟩⟩,
        ⟨⟨false,18732318164⟩,⟨false,18767203061⟩⟩, ⟨⟨true,1719252751⟩,⟨true,1714798636⟩⟩,
        ⟨⟨false,169436734⟩,⟨false,169995387⟩⟩, ⟨⟨true,17028177⟩,⟨true,16958676⟩⟩,
        ⟨⟨false,1744591⟩,⟨false,1753363⟩⟩, ⟨⟨true,182817⟩,⟨true,181518⟩⟩,
        ⟨⟨false,19060⟩,⟨false,19461⟩⟩, ⟨⟨true,2197⟩,⟨true,1896⟩⟩,
        ⟨⟨false,109⟩,⟨false,400⟩⟩, ⟨⟨true,177⟩,⟨false,113⟩⟩], [
        ⟨⟨false,3223441790533⟩,⟨false,3224120543791⟩⟩,
        ⟨⟨true,204254777246⟩,⟨true,203992820616⟩⟩,
        ⟨⟨false,18817356672⟩,⟨false,18852318506⟩⟩, ⟨⟨true,1727779712⟩,⟨true,1723310725⟩⟩,
        ⟨⟨false,170312484⟩,⟨false,170873418⟩⟩, ⟨⟨true,17119673⟩,⟨true,17049857⟩⟩,
        ⟨⟨false,1754215⟩,⟨false,1763032⟩⟩, ⟨⟨true,183852⟩,⟨true,182548⟩⟩,
        ⟨⟨false,19171⟩,⟨false,19570⟩⟩, ⟨⟨true,2209⟩,⟨true,1909⟩⟩,
        ⟨⟨false,110⟩,⟨false,401⟩⟩, ⟨⟨true,177⟩,⟨false,112⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩,
        ⟨⟨true,160⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,3302268255371⟩,⟨false,3302967839485⟩⟩, [
        ⟨⟨false,3292660692279⟩,⟨false,3293368482889⟩⟩,
        ⟨⟨true,197730680881⟩,⟨true,197462881859⟩⟩,
        ⟨⟨false,19146017815⟩,⟨false,19181670494⟩⟩, ⟨⟨true,1688614784⟩,⟨true,1684081931⟩⟩,
        ⟨⟨false,171735715⟩,⟨false,172302344⟩⟩, ⟨⟨true,16853515⟩,⟨true,16783195⟩⟩,
        ⟨⟨false,1758004⟩,⟨false,1766886⟩⟩, ⟨⟨true,181797⟩,⟨true,180444⟩⟩,
        ⟨⟨false,19119⟩,⟨false,19568⟩⟩, ⟨⟨true,2212⟩,⟨true,1863⟩⟩, ⟨⟨false,93⟩,⟨false,432⟩⟩,
        ⟨⟨true,193⟩,⟨false,145⟩⟩], [
        ⟨⟨false,3302268255371⟩,⟨false,3302967839485⟩⟩,
        ⟨⟨true,198575983696⟩,⟨true,198308138650⟩⟩,
        ⟨⟨false,19232209489⟩,⟨false,19267939110⟩⟩, ⟨⟨true,1697054108⟩,⟨true,1692506322⟩⟩,
        ⟨⟨false,172618199⟩,⟨false,173187128⟩⟩, ⟨⟨true,16944487⟩,⟨true,16873852⟩⟩,
        ⟨⟨false,1767668⟩,⟨false,1776597⟩⟩, ⟨⟨true,182830⟩,⟨true,181471⟩⟩,
        ⟨⟨false,19230⟩,⟨false,19677⟩⟩, ⟨⟨true,2224⟩,⟨true,1876⟩⟩, ⟨⟨false,94⟩,⟨false,433⟩⟩,
        ⟨⟨true,193⟩,⟨false,144⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩, ⟨⟨true,176⟩,⟨false,160⟩⟩,
        ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,3347526502612⟩,⟨false,3348241865348⟩⟩, [
        ⟨⟨false,3337682470989⟩,⟨false,3338406259507⟩⟩,
        ⟨⟨true,193141344267⟩,⟨true,192869700800⟩⟩,
        ⟨⟨false,19617122617⟩,⟨false,19653458455⟩⟩, ⟨⟨true,1639912105⟩,⟨true,1635281548⟩⟩,
        ⟨⟨false,176805767⟩,⟨false,177385214⟩⟩, ⟨⟨true,16322155⟩,⟨true,16250124⟩⟩,
        ⟨⟨false,1814050⟩,⟨false,1823175⟩⟩, ⟨⟨true,175867⟩,⟨true,174442⟩⟩,
        ⟨⟨false,19731⟩,⟨false,20231⟩⟩, ⟨⟨true,2166⟩,⟨true,1768⟩⟩, ⟨⟨false,78⟩,⟨false,465⟩⟩,
        ⟨⟨true,209⟩,⟨false,177⟩⟩], [
        ⟨⟨false,3347526502612⟩,⟨false,3348241865348⟩⟩,
        ⟨⟨true,193962201369⟩,⟨true,193690518494⟩⟩,
        ⟨⟨false,19705859239⟩,⟨false,19742272651⟩⟩, ⟨⟨true,1648084665⟩,⟨true,1643438993⟩⟩,
        ⟨⟨false,177716397⟩,⟨false,178298181⟩⟩, ⟨⟨true,16410141⟩,⟨true,16337784⟩⟩,
        ⟨⟨false,1824031⟩,⟨false,1833208⟩⟩, ⟨⟨true,176866⟩,⟨true,175436⟩⟩,
        ⟨⟨false,19846⟩,⟨false,20342⟩⟩, ⟨⟨true,2177⟩,⟨true,1781⟩⟩, ⟨⟨false,79⟩,⟨false,466⟩⟩,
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
    ⟨true, ⟨⟨false,3167197798234⟩,⟨false,3168552522954⟩⟩, [
        ⟨⟨false,3149344774006⟩,⟨false,3150705722661⟩⟩,
        ⟨⟨true,334019423634⟩,⟨true,333661108920⟩⟩,
        ⟨⟨false,35565375121⟩,⟨false,35627971550⟩⟩, ⟨⟨true,3822721274⟩,⟨true,3813223494⟩⟩,
        ⟨⟨false,411144102⟩,⟨false,412487025⟩⟩, ⟨⟨true,44749536⟩,⟨true,44567356⟩⟩,
        ⟨⟨false,4855540⟩,⟨false,4879618⟩⟩, ⟨⟨true,534673⟩,⟨true,531516⟩⟩,
        ⟨⟨false,58430⟩,⟨false,58867⟩⟩, ⟨⟨true,6523⟩,⟨true,6436⟩⟩,
        ⟨⟨false,690⟩,⟨false,747⟩⟩, ⟨⟨true,105⟩,⟨true,55⟩⟩], [
        ⟨⟨false,3167197798234⟩,⟨false,3168552522954⟩⟩,
        ⟨⟨true,335934368060⟩,⟨true,335575322074⟩⟩,
        ⟨⟨false,35771773229⟩,⟨false,35834608053⟩⟩, ⟨⟨true,3845139295⟩,⟨true,3835597417⟩⟩,
        ⟨⟨false,413581785⟩,⟨false,414931605⟩⟩, ⟨⟨true,45017394⟩,⟨true,44834215⟩⟩,
        ⟨⟨false,4884881⟩,⟨false,4909103⟩⟩, ⟨⟨true,537933⟩,⟨true,534757⟩⟩,
        ⟨⟨false,58789⟩,⟨false,59228⟩⟩, ⟨⟨true,6563⟩,⟨true,6475⟩⟩,
        ⟨⟨false,696⟩,⟨false,751⟩⟩, ⟨⟨true,105⟩,⟨true,56⟩⟩, ⟨⟨true,13⟩,⟨false,37⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,4819679082859⟩,⟨false,4821623271592⟩⟩, [
        ⟨⟨false,4796890660564⟩,⟨false,4798844324080⟩⟩,
        ⟨⟨true,460768306498⟩,⟨true,460251557269⟩⟩,
        ⟨⟨false,45406575739⟩,⟨false,45491051001⟩⟩, ⟨⟨true,4598782281⟩,⟨true,4586751987⟩⟩,
        ⟨⟨false,472569575⟩,⟨false,474183042⟩⟩, ⟨⟨true,49701105⟩,⟨true,49491246⟩⟩,
        ⟨⟨false,5253628⟩,⟨false,5280498⟩⟩, ⟨⟨true,567396⟩,⟨true,563940⟩⟩,
        ⟨⟨false,61072⟩,⟨false,61576⟩⟩, ⟨⟨true,6770⟩,⟨true,6631⟩⟩,
        ⟨⟨false,686⟩,⟨false,792⟩⟩, ⟨⟨true,137⟩,⟨true,39⟩⟩], [
        ⟨⟨false,4819679082859⟩,⟨false,4821623271592⟩⟩,
        ⟨⟨true,463071343225⟩,⟨true,462553708150⟩⟩,
        ⟨⟨false,45643780637⟩,⟨false,45728541369⟩⟩, ⟨⟨true,4623676611⟩,⟨true,4611595478⟩⟩,
        ⟨⟨false,475206930⟩,⟨false,476828100⟩⟩, ⟨⟨true,49985322⟩,⟨true,49774378⟩⟩,
        ⟨⟨false,5284307⟩,⟨false,5311323⟩⟩, ⟨⟨true,570770⟩,⟨true,567289⟩⟩,
        ⟨⟨false,61440⟩,⟨false,61946⟩⟩, ⟨⟨true,6810⟩,⟨true,6671⟩⟩,
        ⟨⟨false,693⟩,⟨false,796⟩⟩, ⟨⟨true,137⟩,⟨true,40⟩⟩, ⟨⟨true,29⟩,⟨false,69⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,5653676324956⟩,⟨false,5655859397745⟩⟩, [
        ⟨⟨false,5629917910054⟩,⟨false,5632111622561⟩⟩,
        ⟨⟨true,500363057475⟩,⟨true,499777320839⟩⟩,
        ⟨⟨false,47340873767⟩,⟨false,47431883139⟩⟩, ⟨⟨true,4696527641⟩,⟨true,4683993840⟩⟩,
        ⟨⟨false,477571278⟩,⟨false,479220521⟩⟩, ⟨⟨true,49965796⟩,⟨true,49753473⟩⟩,
        ⟨⟨false,5267582⟩,⟨false,5294645⟩⟩, ⟨⟨true,568182⟩,⟨true,564674⟩⟩,
        ⟨⟨false,61092⟩,⟨false,61644⟩⟩, ⟨⟨true,6802⟩,⟨true,6615⟩⟩,
        ⟨⟨false,670⟩,⟨false,824⟩⟩, ⟨⟨true,169⟩,⟨true,23⟩⟩], [
        ⟨⟨false,5653676324956⟩,⟨false,5655859397745⟩⟩,
        ⟨⟨true,502714889691⟩,⟨true,502128235603⟩⟩,
        ⟨⟨false,47580586911⟩,⟨false,47671888351⟩⟩, ⟨⟨true,4721554106⟩,⟨true,4708968846⟩⟩,
        ⟨⟨false,480215640⟩,⟨false,481872634⟩⟩, ⟨⟨true,50250395⟩,⟨true,50036984⟩⟩,
        ⟨⟨false,5298283⟩,⟨false,5325492⟩⟩, ⟨⟨true,571557⟩,⟨true,568024⟩⟩,
        ⟨⟨false,61460⟩,⟨false,62014⟩⟩, ⟨⟨true,6842⟩,⟨true,6655⟩⟩,
        ⟨⟨false,677⟩,⟨false,828⟩⟩, ⟨⟨true,169⟩,⟨true,24⟩⟩, ⟨⟨true,45⟩,⟨false,101⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,6060830875951⟩,⟨false,6063102256679⟩⟩, [
        ⟨⟨false,6036993029216⟩,⟨false,6039275221641⟩⟩,
        ⟨⟨true,507633712327⟩,⟨true,507018006310⟩⟩,
        ⟨⟨false,47498891779⟩,⟨false,47591200382⟩⟩, ⟨⟨true,4700361537⟩,⟨true,4687779478⟩⟩,
        ⟨⟨false,477666813⟩,⟨false,479317815⟩⟩, ⟨⟨true,49968371⟩,⟨true,49755949⟩⟩,
        ⟨⟨false,5267629⟩,⟨false,5294740⟩⟩, ⟨⟨true,568214⟩,⟨true,564658⟩⟩,
        ⟨⟨false,61076⟩,⟨false,61676⟩⟩, ⟨⟨true,6834⟩,⟨true,6599⟩⟩,
        ⟨⟨false,654⟩,⟨false,856⟩⟩, ⟨⟨true,201⟩,⟨true,7⟩⟩], [
        ⟨⟨false,6060830875951⟩,⟨false,6063102256679⟩⟩,
        ⟨⟨true,509987452387⟩,⟨true,509370823608⟩⟩,
        ⟨⟨false,47738652946⟩,⟨false,47831254001⟩⟩, ⟨⟨true,4725389270⟩,⟨true,4712755742⟩⟩,
        ⟨⟨false,480311206⟩,⟨false,481969964⟩⟩, ⟨⟨true,50252972⟩,⟨true,50039460⟩⟩,
        ⟨⟨false,5298330⟩,⟨false,5325587⟩⟩, ⟨⟨true,571589⟩,⟨true,568008⟩⟩,
        ⟨⟨false,61444⟩,⟨false,62046⟩⟩, ⟨⟨true,6874⟩,⟨true,6639⟩⟩,
        ⟨⟨false,661⟩,⟨false,860⟩⟩, ⟨⟨true,201⟩,⟨true,8⟩⟩, ⟨⟨true,61⟩,⟨false,133⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,6253097627850⟩,⟨false,6255411918970⟩⟩, [
        ⟨⟨false,6229238590031⟩,⟨false,6231563799619⟩⟩,
        ⟨⟨true,505312182229⟩,⟨true,504683231938⟩⟩,
        ⟨⟨false,47540999617⟩,⟨false,47633633366⟩⟩, ⟨⟨true,4699481265⟩,⟨true,4686889039⟩⟩,
        ⟨⟨false,477686678⟩,⟨false,479338042⟩⟩, ⟨⟨true,49967920⟩,⟨true,49755445⟩⟩,
        ⟨⟨false,5267621⟩,⟨false,5294780⟩⟩, ⟨⟨true,568231⟩,⟨true,564627⟩⟩,
        ⟨⟨false,61060⟩,⟨false,61708⟩⟩, ⟨⟨true,6851⟩,⟨true,6568⟩⟩,
        ⟨⟨false,638⟩,⟨false,888⟩⟩, ⟨⟨true,218⟩,⟨false,24⟩⟩], [
        ⟨⟨false,6253097627850⟩,⟨false,6255411918970⟩⟩,
        ⟨⟨true,507665478287⟩,⟨true,507035607772⟩⟩,
        ⟨⟨false,47780770804⟩,⟨false,47873697012⟩⟩, ⟨⟨true,4724508760⟩,⟨true,4711865065⟩⟩,
        ⟨⟨false,480331078⟩,⟨false,481990197⟩⟩, ⟨⟨true,50252521⟩,⟨true,50038956⟩⟩,
        ⟨⟨false,5298322⟩,⟨false,5325627⟩⟩, ⟨⟨true,571606⟩,⟨true,567977⟩⟩,
        ⟨⟨false,61428⟩,⟨false,62078⟩⟩, ⟨⟨true,6891⟩,⟨true,6608⟩⟩,
        ⟨⟨false,645⟩,⟨false,892⟩⟩, ⟨⟨true,218⟩,⟨false,23⟩⟩, ⟨⟨true,77⟩,⟨false,165⟩⟩,
        ⟨⟨true,145⟩,⟨false,95⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,6340917829711⟩,⟨false,6343260864547⟩⟩, [
        ⟨⟨false,6316976852962⟩,⟨false,6319331019697⟩⟩,
        ⟨⟨true,501602796455⟩,⟨true,500967806543⟩⟩,
        ⟨⟨false,47704338962⟩,⟨false,47797445497⟩⟩, ⟨⟨true,4692008554⟩,⟨true,4679386272⟩⟩,
        ⟨⟨false,478040390⟩,⟨false,479693765⟩⟩, ⟨⟨true,49950689⟩,⟨true,49738052⟩⟩,
        ⟨⟨false,5268462⟩,⟨false,5295672⟩⟩, ⟨⟨true,568211⟩,⟨true,564557⟩⟩,
        ⟨⟨false,61044⟩,⟨false,61740⟩⟩, ⟨⟨true,6867⟩,⟨true,6536⟩⟩,
        ⟨⟨false,622⟩,⟨false,920⟩⟩, ⟨⟨true,234⟩,⟨false,56⟩⟩], [
        ⟨⟨false,6340917829711⟩,⟨false,6343260864547⟩⟩,
        ⟨⟨true,503952344229⟩,⟨true,503316438609⟩⟩,
        ⟨⟨false,47944287662⟩,⟨false,48037686565⟩⟩, ⟨⟨true,4717027389⟩,⟨true,4704353635⟩⟩,
        ⟨⟨false,480685220⟩,⟨false,482346357⟩⟩, ⟨⟨true,50235268⟩,⟨true,50021542⟩⟩,
        ⟨⟨false,5299163⟩,⟨false,5326521⟩⟩, ⟨⟨true,571586⟩,⟨true,567907⟩⟩,
        ⟨⟨false,61412⟩,⟨false,62110⟩⟩, ⟨⟨true,6907⟩,⟨true,6576⟩⟩,
        ⟨⟨false,629⟩,⟨false,924⟩⟩, ⟨⟨true,234⟩,⟨false,55⟩⟩, ⟨⟨true,93⟩,⟨false,197⟩⟩,
        ⟨⟨true,161⟩,⟨false,127⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,6379719528881⟩,⟨false,6382079377885⟩⟩, [
        ⟨⟨false,6355674411717⟩,⟨false,6358045540204⟩⟩,
        ⟨⟨true,498787911306⟩,⟨true,498150049518⟩⟩,
        ⟨⟨false,47911982366⟩,⟨false,48005477981⟩⟩, ⟨⟨true,4676474312⟩,⟨true,4663811228⟩⟩,
        ⟨⟨false,479218587⟩,⟨false,480875895⟩⟩, ⟨⟨true,49860168⟩,⟨true,49647119⟩⟩,
        ⟨⟨false,5275483⟩,⟨false,5302773⟩⟩, ⟨⟨true,567680⟩,⟨true,563974⟩⟩,
        ⟨⟨false,61063⟩,⟨false,61808⟩⟩, ⟨⟨true,6883⟩,⟨true,6504⟩⟩,
        ⟨⟨false,606⟩,⟨false,952⟩⟩, ⟨⟨true,250⟩,⟨false,88⟩⟩], [
        ⟨⟨false,6379719528881⟩,⟨false,6382079377885⟩⟩,
        ⟨⟨true,501129668290⟩,⟨true,500490895035⟩⟩,
        ⟨⟨false,48152521971⟩,⟨false,48246310072⟩⟩, ⟨⟨true,4701447733⟩,⟨true,4688733138⟩⟩,
        ⟨⟨false,481866952⟩,⟨false,483532024⟩⟩, ⟨⟨true,50144471⟩,⟨true,49930327⟩⟩,
        ⟨⟨false,5306207⟩,⟨false,5333644⟩⟩, ⟨⟨true,571051⟩,⟨true,567323⟩⟩,
        ⟨⟨false,61431⟩,⟨false,62178⟩⟩, ⟨⟨true,6923⟩,⟨true,6544⟩⟩,
        ⟨⟨false,613⟩,⟨false,956⟩⟩, ⟨⟨true,250⟩,⟨false,87⟩⟩, ⟨⟨true,109⟩,⟨false,229⟩⟩,
        ⟨⟨true,177⟩,⟨false,159⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,6396302907820⟩,⟨false,6398671733196⟩⟩, [
        ⟨⟨false,6372168555110⟩,⟨false,6374548732284⟩⟩,
        ⟨⟨true,497081542895⟩,⟨true,496442100345⟩⟩,
        ⟨⟨false,48089758456⟩,⟨false,48183510735⟩⟩, ⟨⟨true,4657820912⟩,⟨true,4645119799⟩⟩,
        ⟨⟨false,481189826⟩,⟨false,482852245⟩⟩, ⟨⟨true,49650394⟩,⟨true,49436668⟩⟩,
        ⟨⟨false,5297942⟩,⟨false,5325356⟩⟩, ⟨⟨true,565279⟩,⟨true,561515⟩⟩,
        ⟨⟨false,61302⟩,⟨false,62097⟩⟩, ⟨⟨true,6879⟩,⟨true,6452⟩⟩,
        ⟨⟨false,590⟩,⟨false,984⟩⟩, ⟨⟨true,266⟩,⟨false,120⟩⟩], [
        ⟨⟨false,6396302907820⟩,⟨false,6398671733196⟩⟩,
        ⟨⟨true,499413935832⟩,⟨true,498773584873⟩⟩,
        ⟨⟨false,48331287591⟩,⟨false,48425332730⟩⟩, ⟨⟨true,4682689018⟩,⟨true,4669936301⟩⟩,
        ⟨⟨false,483849477⟩,⟨false,485519675⟩⟩, ⟨⟨true,49933481⟩,⟨true,49718657⟩⟩,
        ⟨⟨false,5328795⟩,⟨false,5356358⟩⟩, ⟨⟨true,568636⟩,⟨true,564849⟩⟩,
        ⟨⟨false,61673⟩,⟨false,62471⟩⟩, ⟨⟨true,6919⟩,⟨true,6492⟩⟩,
        ⟨⟨false,597⟩,⟨false,988⟩⟩, ⟨⟨true,266⟩,⟨false,119⟩⟩, ⟨⟨true,125⟩,⟨false,261⟩⟩,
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
        (hz : (⟨⟨false,454605769176⟩,⟨false,465177996367⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 2 bands d0 d1 θ :=
    enclose (p := 2) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,454605769176⟩,⟨false,465177996367⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA112) (ab := accB112)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z73B1
