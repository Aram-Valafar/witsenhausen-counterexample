import Discharge.CalEarly.P2Z67D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z67B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P2Z67D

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

private def midA : Iv := ⟨⟨false,14817637596095⟩,⟨false,14819716412346⟩⟩
private def halfA : Iv := ⟨⟨false,3799582360322⟩,⟨false,3799630220666⟩⟩
private def midB : Iv := ⟨⟨false,22630630076973⟩,⟨false,22632824810026⟩⟩
private def halfB : Iv := ⟨⟨false,4013410120551⟩,⟨false,4013478177019⟩⟩
private def midDiff : Iv := ⟨⟨true,7813108397681⟩,⟨true,7812992480875⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3891419896324⟩,⟨true,3891358180398⟩⟩,
    ⟨⟨false,129430447628⟩,⟨false,129430875642⟩⟩, ⟨⟨false,824640182⟩,⟨false,824738200⟩⟩,
    ⟨⟨true,15655134⟩,⟨true,15654109⟩⟩, ⟨⟨true,777444⟩,⟨true,777375⟩⟩,
    ⟨⟨false,14885⟩,⟨false,14891⟩⟩, ⟨⟨false,819⟩,⟨false,823⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3891359040878⟩,⟨false,3891419068306⟩⟩,
    ⟨⟨false,132023359044⟩,⟨false,132024353000⟩⟩, ⟨⟨false,1177329087⟩,⟨false,1177426901⟩⟩,
    ⟨⟨true,13616252⟩,⟨true,13616117⟩⟩, ⟨⟨true,1045513⟩,⟨true,1045415⟩⟩,
    ⟨⟨false,10913⟩,⟨false,10917⟩⟩, ⟨⟨false,1357⟩,⟨false,1361⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1173325742509⟩,⟨false,1173659754757⟩⟩, [
        ⟨⟨false,1167018224137⟩,⟨false,1167356166684⟩⟩,
        ⟨⟨true,120827626591⟩,⟨true,120718592131⟩⟩,
        ⟨⟨false,12566512545⟩,⟨false,12586131655⟩⟩, ⟨⟨true,1319174130⟩,⟨true,1316194820⟩⟩,
        ⟨⟨false,138674026⟩,⟨false,139091507⟩⟩, ⟨⟨true,14749592⟩,⟨true,14693699⟩⟩,
        ⟨⟨false,1565336⟩,⟨false,1572625⟩⟩, ⟨⟨true,168556⟩,⟨true,167599⟩⟩,
        ⟨⟨false,18019⟩,⟨false,18169⟩⟩, ⟨⟨true,1987⟩,⟨true,1927⟩⟩,
        ⟨⟨false,186⟩,⟨false,238⟩⟩, ⟨⟨true,49⟩,⟨false,1⟩⟩], [
        ⟨⟨false,1173325742509⟩,⟨false,1173659754757⟩⟩,
        ⟨⟨true,121488339956⟩,⟨true,121379250088⟩⟩,
        ⟨⟨false,12636121391⟩,⟨false,12655798476⟩⟩, ⟨⟨true,1326561986⟩,⟨true,1323570694⟩⟩,
        ⟨⟨false,139459811⟩,⟨false,139879234⟩⟩, ⟨⟨true,14834018⟩,⟨true,14777838⟩⟩,
        ⟨⟨false,1574387⟩,⟨false,1581722⟩⟩, ⟨⟨true,169538⟩,⟨true,168577⟩⟩,
        ⟨⟨false,18125⟩,⟨false,18275⟩⟩, ⟨⟨true,1995⟩,⟨true,1939⟩⟩,
        ⟨⟨false,187⟩,⟨false,238⟩⟩, ⟨⟨true,49⟩,⟨true,0⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1979563250004⟩,⟨false,1980075463608⟩⟩, [
        ⟨⟨false,1970980200451⟩,⟨false,1971498585140⟩⟩,
        ⟨⟨true,180922421806⟩,⟨true,180748474442⟩⟩,
        ⟨⟨false,17104028768⟩,⟨false,17132805770⟩⟩, ⟨⟨true,1667216054⟩,⟨true,1663183991⟩⟩,
        ⟨⟨false,165499141⟩,⟨false,166027383⟩⟩, ⟨⟨true,16855535⟩,⟨true,16788506⟩⟩,
        ⟨⟨false,1730428⟩,⟨false,1738832⟩⟩, ⟨⟨true,181800⟩,⟨true,180705⟩⟩,
        ⟨⟨false,19047⟩,⟨false,19253⟩⟩, ⟨⟨true,2096⟩,⟨true,1987⟩⟩,
        ⟨⟨false,172⟩,⟨false,272⟩⟩, ⟨⟨true,81⟩,⟨false,17⟩⟩], [
        ⟨⟨false,1979563250004⟩,⟨false,1980075463608⟩⟩,
        ⟨⟨true,181757159752⟩,⟨true,181583148764⟩⟩,
        ⟨⟨false,17187090834⟩,⟨false,17215941292⟩⟩, ⟨⟨true,1675656964⟩,⟨true,1671610476⟩⟩,
        ⟨⟨false,166367732⟩,⟨false,166898220⟩⟩, ⟨⟨true,16946574⟩,⟨true,16879227⟩⟩,
        ⟨⟨false,1740008⟩,⟨false,1748461⟩⟩, ⟨⟨true,182825⟩,⟨true,181726⟩⟩,
        ⟨⟨false,19157⟩,⟨false,19363⟩⟩, ⟨⟨true,2104⟩,⟨true,1999⟩⟩,
        ⟨⟨false,173⟩,⟨false,272⟩⟩, ⟨⟨true,81⟩,⟨false,16⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2517304373897⟩,⟨false,2517901537020⟩⟩, [
        ⟨⟨false,2508140112398⟩,⟨false,2508744405026⟩⟩,
        ⟨⟨true,205506115658⟩,⟨true,205293557174⟩⟩,
        ⟨⟨false,18262957306⟩,⟨false,18295400097⟩⟩, ⟨⟨true,1723816805⟩,⟨true,1719507727⟩⟩,
        ⟨⟨false,168305094⟩,⟨false,168852558⟩⟩, ⟨⟨true,16999557⟩,⟨true,16931222⟩⟩,
        ⟨⟨false,1737801⟩,⟨false,1746319⟩⟩, ⟨⟨true,182216⟩,⟨true,181071⟩⟩,
        ⟨⟨false,19047⟩,⟨false,19301⟩⟩, ⟨⟨true,2128⟩,⟨true,1971⟩⟩,
        ⟨⟨false,156⟩,⟨false,304⟩⟩, ⟨⟨true,113⟩,⟨false,33⟩⟩], [
        ⟨⟨false,2517304373897⟩,⟨false,2517901537020⟩⟩,
        ⟨⟨true,206369105250⟩,⟨true,206156477865⟩⟩,
        ⟨⟨false,18347426567⟩,⟨false,18379945838⟩⟩, ⟨⟨true,1732329599⟩,⟨true,1728005794⟩⟩,
        ⟨⟨false,169177391⟩,⟨false,169727118⟩⟩, ⟨⟨true,17090796⟩,⟨true,17022135⟩⟩,
        ⟨⟨false,1747389⟩,⟨false,1755960⟩⟩, ⟨⟨true,183241⟩,⟨true,182092⟩⟩,
        ⟨⟨false,19157⟩,⟨false,19411⟩⟩, ⟨⟨true,2136⟩,⟨true,1983⟩⟩,
        ⟨⟨false,157⟩,⟨false,304⟩⟩, ⟨⟨true,113⟩,⟨false,32⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2865440680081⟩,⟨false,2866071093836⟩⟩, [
        ⟨⟨false,2856216299451⟩,⟨false,2856854020168⟩⟩,
        ⟨⟨true,211281651504⟩,⟨true,211045863843⟩⟩,
        ⟨⟨false,18382518584⟩,⟨false,18415926672⟩⟩, ⟨⟨true,1726603639⟩,⟨true,1722260180⟩⟩,
        ⟨⟨false,168372126⟩,⟨false,168920807⟩⟩, ⟨⟨true,17001312⟩,⟨true,16932896⟩⟩,
        ⟨⟨false,1737824⟩,⟨false,1746391⟩⟩, ⟨⟨true,182248⟩,⟨true,181055⟩⟩,
        ⟨⟨false,19031⟩,⟨false,19333⟩⟩, ⟨⟨true,2160⟩,⟨true,1955⟩⟩,
        ⟨⟨false,140⟩,⟨false,336⟩⟩, ⟨⟨true,145⟩,⟨false,49⟩⟩], [
        ⟨⟨false,2865440680081⟩,⟨false,2866071093836⟩⟩,
        ⟨⟨true,212146027567⟩,⟨true,211910168115⟩⟩,
        ⟨⟨false,18467021544⟩,⟨false,18500506368⟩⟩, ⟨⟨true,1735117297⟩,⟨true,1730759099⟩⟩,
        ⟨⟨false,169244446⟩,⟨false,169795391⟩⟩, ⟨⟨true,17092552⟩,⟨true,17023809⟩⟩,
        ⟨⟨false,1747412⟩,⟨false,1756032⟩⟩, ⟨⟨true,183273⟩,⟨true,182076⟩⟩,
        ⟨⟨false,19141⟩,⟨false,19443⟩⟩, ⟨⟨true,2168⟩,⟨true,1967⟩⟩,
        ⟨⟨false,141⟩,⟨false,336⟩⟩, ⟨⟨true,145⟩,⟨false,48⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,3084205202235⟩,⟨false,3084857345368⟩⟩, [
        ⟨⟨false,3074955020891⟩,⟨false,3075614593110⟩⟩,
        ⟨⟨true,208488946769⟩,⟨true,208238849070⟩⟩,
        ⟨⟨false,18433791473⟩,⟨false,18467600230⟩⟩, ⟨⟨true,1725528540⟩,⟨true,1721172271⟩⟩,
        ⟨⟨false,168396336⟩,⟨false,168945468⟩⟩, ⟨⟨true,17000759⟩,⟨true,16932288⟩⟩,
        ⟨⟨false,1737818⟩,⟨false,1746434⟩⟩, ⟨⟨true,182264⟩,⟨true,181023⟩⟩,
        ⟨⟨false,19015⟩,⟨false,19365⟩⟩, ⟨⟨true,2176⟩,⟨true,1923⟩⟩,
        ⟨⟨false,124⟩,⟨false,368⟩⟩, ⟨⟨true,161⟩,⟨false,81⟩⟩], [
        ⟨⟨false,3084205202235⟩,⟨false,3084857345368⟩⟩,
        ⟨⟨true,209352780361⟩,⟨true,209102614171⟩⟩,
        ⟨⟨false,18518306619⟩,⟨false,18552192178⟩⟩, ⟨⟨true,1734041912⟩,⟨true,1729670903⟩⟩,
        ⟨⟨false,169268663⟩,⟨false,169820058⟩⟩, ⟨⟨true,17091999⟩,⟨true,17023200⟩⟩,
        ⟨⟨false,1747406⟩,⟨false,1756075⟩⟩, ⟨⟨true,183289⟩,⟨true,182044⟩⟩,
        ⟨⟨false,19125⟩,⟨false,19475⟩⟩, ⟨⟨true,2184⟩,⟨true,1935⟩⟩,
        ⟨⟨false,125⟩,⟨false,368⟩⟩, ⟨⟨true,161⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩,
        ⟨⟨true,144⟩,⟨false,96⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,3217635187694⟩,⟨false,3218311469757⟩⟩, [
        ⟨⟨false,3208260455597⟩,⟨false,3208944481876⟩⟩,
        ⟨⟨true,202848529218⟩,⟨true,202589367574⟩⟩,
        ⟨⟨false,18682098841⟩,⟨false,18716597606⟩⟩, ⟨⟨true,1714193323⟩,⟨true,1709789500⟩⟩,
        ⟨⟨false,168930666⟩,⟨false,169482994⟩⟩, ⟨⟨true,16974879⟩,⟨true,16906173⟩⟩,
        ⟨⟨false,1739080⟩,⟨false,1747754⟩⟩, ⟨⟨true,182223⟩,⟨true,180933⟩⟩,
        ⟨⟨false,18999⟩,⟨false,19397⟩⟩, ⟨⟨true,2192⟩,⟨true,1891⟩⟩,
        ⟨⟨false,108⟩,⟨false,400⟩⟩, ⟨⟨true,177⟩,⟨false,113⟩⟩], [
        ⟨⟨false,3217635187694⟩,⟨false,3218311469757⟩⟩,
        ⟨⟨true,203706675938⟩,⟨true,203447454068⟩⟩,
        ⟨⟨false,18766882187⟩,⟨false,18801457601⟩⟩, ⟨⟨true,1722693705⟩,⟨true,1718275106⟩⟩,
        ⟨⟨false,169803639⟩,⟨false,170358230⟩⟩, ⟨⟨true,17066088⟩,⟨true,16997052⟩⟩,
        ⟨⟨false,1748671⟩,⟨false,1757398⟩⟩, ⟨⟨true,183247⟩,⟨true,181954⟩⟩,
        ⟨⟨false,19109⟩,⟨false,19507⟩⟩, ⟨⟨true,2200⟩,⟨true,1903⟩⟩,
        ⟨⟨false,109⟩,⟨false,400⟩⟩, ⟨⟨true,177⟩,⟨false,112⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩,
        ⟨⟨true,160⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,3296629441350⟩,⟨false,3297326566537⟩⟩, [
        ⟨⟨false,3287046788937⟩,⟨false,3287751962066⟩⟩,
        ⟨⟨true,197173055303⟩,⟨true,196908035710⟩⟩,
        ⟨⟨false,19096677364⟩,⟨false,19131937977⟩⟩, ⟨⟨true,1683490388⟩,⟨true,1679008490⟩⟩,
        ⟨⟨false,171234509⟩,⟨false,171794750⟩⟩, ⟨⟨true,16799849⟩,⟨true,16730331⟩⟩,
        ⟨⟨false,1752520⟩,⟨false,1761302⟩⟩, ⟨⟨true,181202⟩,⟨true,179856⟩⟩,
        ⟨⟨false,19058⟩,⟨false,19504⟩⟩, ⟨⟨true,2207⟩,⟨true,1858⟩⟩, ⟨⟨false,92⟩,⟨false,432⟩⟩,
        ⟨⟨true,193⟩,⟨false,145⟩⟩], [
        ⟨⟨false,3296629441350⟩,⟨false,3297326566537⟩⟩,
        ⟨⟨true,198015804643⟩,⟨true,197750733728⟩⟩,
        ⟨⟨false,19182616294⟩,⟨false,19217953562⟩⟩, ⟨⟨true,1691902953⟩,⟨true,1687406212⟩⟩,
        ⟨⟨false,172114229⟩,⟨false,172676751⟩⟩, ⟨⟨true,16890533⟩,⟨true,16820683⟩⟩,
        ⟨⟨false,1762151⟩,⟨false,1770990⟩⟩, ⟨⟨true,182220⟩,⟨true,180875⟩⟩,
        ⟨⟨false,19168⟩,⟨false,19614⟩⟩, ⟨⟨true,2215⟩,⟨true,1870⟩⟩, ⟨⟨false,93⟩,⟨false,432⟩⟩,
        ⟨⟨true,193⟩,⟨false,144⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩, ⟨⟨true,176⟩,⟨false,160⟩⟩,
        ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,3342023919398⟩,⟨false,3342736849393⟩⟩, [
        ⟨⟨false,3332204099299⟩,⟨false,3332925294190⟩⟩,
        ⟨⟨true,192569996481⟩,⟨true,192301151017⟩⟩,
        ⟨⟨false,19569181159⟩,⟨false,19605120830⟩⟩, ⟨⟨true,1634644100⟩,⟨true,1630065159⟩⟩,
        ⟨⟨false,176319399⟩,⟨false,176892370⟩⟩, ⟨⟨true,16266948⟩,⟨true,16195725⟩⟩,
        ⟨⟨false,1808727⟩,⟨false,1817753⟩⟩, ⟨⟨true,175255⟩,⟨true,173836⟩⟩,
        ⟨⟨false,19671⟩,⟨false,20169⟩⟩, ⟨⟨true,2161⟩,⟨true,1763⟩⟩, ⟨⟨false,77⟩,⟨false,465⟩⟩,
        ⟨⟨true,209⟩,⟨false,177⟩⟩], [
        ⟨⟨false,3342023919398⟩,⟨false,3342736849393⟩⟩,
        ⟨⟨true,193388228343⟩,⟨true,193119338039⟩⟩,
        ⟨⟨false,19657672453⟩,⟨false,19693689411⟩⟩, ⟨⟨true,1642789130⟩,⟨true,1638195163⟩⟩,
        ⟨⟨false,177227347⟩,⟨false,177802631⟩⟩, ⟨⟨true,16354632⟩,⟨true,16283074⟩⟩,
        ⟨⟨false,1818678⟩,⟨false,1827761⟩⟩, ⟨⟨true,176240⟩,⟨true,174821⟩⟩,
        ⟨⟨false,19785⟩,⟨false,20280⟩⟩, ⟨⟨true,2168⟩,⟨true,1775⟩⟩, ⟨⟨false,78⟩,⟨false,465⟩⟩,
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
    ⟨true, ⟨⟨false,3155930716027⟩,⟨false,3157278677372⟩⟩, [
        ⟨⟨false,3138144975059⟩,⟨false,3139499135612⟩⟩,
        ⟨⟨true,332795766054⟩,⟨true,332439195241⟩⟩,
        ⟨⟨false,35431396330⟩,⟨false,35493687124⟩⟩, ⟨⟨true,3807913319⟩,⟨true,3798462323⟩⟩,
        ⟨⟨false,409510269⟩,⟨false,410846506⟩⟩, ⟨⟨true,44566981⟩,⟨true,44385717⟩⟩,
        ⟨⟨false,4835256⟩,⟨false,4859223⟩⟩, ⟨⟨true,532380⟩,⟨true,529247⟩⟩,
        ⟨⟨false,58174⟩,⟨false,58609⟩⟩, ⟨⟨true,6496⟩,⟨true,6404⟩⟩,
        ⟨⟨false,686⟩,⟨false,744⟩⟩, ⟨⟨true,105⟩,⟨true,55⟩⟩], [
        ⟨⟨false,3155930716027⟩,⟨false,3157278677372⟩⟩,
        ⟨⟨true,334703293409⟩,⟨true,334345995287⟩⟩,
        ⟨⟨false,35636973899⟩,⟨false,35699501902⟩⟩, ⟨⟨true,3830239895⟩,⟨true,3820745025⟩⟩,
        ⟨⟨false,411937766⟩,⟨false,413280870⟩⟩, ⟨⟨true,44833690⟩,⟨true,44651441⟩⟩,
        ⟨⟨false,4864475⟩,⟨false,4888576⟩⟩, ⟨⟨true,535629⟩,⟨true,532469⟩⟩,
        ⟨⟨false,58531⟩,⟨false,58967⟩⟩, ⟨⟨true,6534⟩,⟨true,6447⟩⟩,
        ⟨⟨false,691⟩,⟨false,748⟩⟩, ⟨⟨true,105⟩,⟨true,55⟩⟩, ⟨⟨true,13⟩,⟨false,37⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,4804153573738⟩,⟨false,4806088509191⟩⟩, [
        ⟨⟨false,4781446354385⟩,⟨false,4783390729137⟩⟩,
        ⟨⟨true,459202430314⟩,⟨true,458688043721⟩⟩,
        ⟨⟨false,45244858094⟩,⟨false,45328942311⟩⟩, ⟨⟨true,4581692803⟩,⟨true,4569719286⟩⟩,
        ⟨⟨false,470748258⟩,⟨false,472353964⟩⟩, ⟨⟨true,49502850⟩,⟨true,49294024⟩⟩,
        ⟨⟨false,5232044⟩,⟨false,5258781⟩⟩, ⟨⟨true,564991⟩,⟨true,561560⟩⟩,
        ⟨⟨false,60807⟩,⟨false,61307⟩⟩, ⟨⟨true,6743⟩,⟨true,6597⟩⟩,
        ⟨⟨false,682⟩,⟨false,789⟩⟩, ⟨⟨true,137⟩,⟨true,39⟩⟩], [
        ⟨⟨false,4804153573738⟩,⟨false,4806088509191⟩⟩,
        ⟨⟨true,461496909413⟩,⟨true,460981641613⟩⟩,
        ⟨⟨false,45481148373⟩,⟨false,45565516686⟩⟩, ⟨⟨true,4606487841⟩,⟨true,4594463735⟩⟩,
        ⟨⟨false,473374780⟩,⟨false,474988142⟩⟩, ⟨⟨true,49785862⟩,⟨true,49575966⟩⟩,
        ⟨⟨false,5262593⟩,⟨false,5289477⟩⟩, ⟨⟨true,568353⟩,⟨true,564894⟩⟩,
        ⟨⟨false,61173⟩,⟨false,61674⟩⟩, ⟨⟨true,6781⟩,⟨true,6641⟩⟩,
        ⟨⟨false,687⟩,⟨false,793⟩⟩, ⟨⟨true,137⟩,⟨true,39⟩⟩, ⟨⟨true,29⟩,⟨false,69⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,5636831340239⟩,⟨false,5639004313262⟩⟩, [
        ⟨⟨false,5613155956363⟩,⟨false,5615339530613⟩⟩,
        ⟨⟨true,498728386681⟩,⟨true,498145211956⟩⟩,
        ⟨⟨false,47175515110⟩,⟨false,47266114588⟩⟩, ⟨⟨true,4679240042⟩,⟨true,4666764503⟩⟩,
        ⟨⟨false,475739180⟩,⟨false,477380555⟩⟩, ⟨⟨true,49766938⟩,⟨true,49555652⟩⟩,
        ⟨⟨false,5245965⟩,⟨false,5272894⟩⟩, ⟨⟨true,565776⟩,⟨true,562290⟩⟩,
        ⟨⟨false,60827⟩,⟨false,61375⟩⟩, ⟨⟨true,6775⟩,⟨true,6581⟩⟩,
        ⟨⟨false,666⟩,⟨false,821⟩⟩, ⟨⟨true,169⟩,⟨true,23⟩⟩], [
        ⟨⟨false,5636831340239⟩,⟨false,5639004313262⟩⟩,
        ⟨⟨true,501071562463⟩,⟨true,500487475007⟩⟩,
        ⟨⟨false,47414308221⟩,⟨false,47505198381⟩⟩, ⟨⟨true,4704166919⟩,⟨true,4691640157⟩⟩,
        ⟨⟨false,478372691⟩,⟨false,480021772⟩⟩, ⟨⟨true,50050330⟩,⟨true,49837974⟩⟩,
        ⟨⟨false,5276536⟩,⟨false,5303611⟩⟩, ⟨⟨true,569139⟩,⟨true,565626⟩⟩,
        ⟨⟨false,61193⟩,⟨false,61742⟩⟩, ⟨⟨true,6813⟩,⟨true,6625⟩⟩,
        ⟨⟨false,671⟩,⟨false,825⟩⟩, ⟨⟨true,169⟩,⟨true,23⟩⟩, ⟨⟨true,45⟩,⟨false,101⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,6043752693546⟩,⟨false,6046013705403⟩⟩, [
        ⟨⟨false,6019997960962⟩,⟨false,6022269745633⟩⟩,
        ⟨⟨true,505992835416⟩,⟨true,505379745253⟩⟩,
        ⟨⟨false,47333368477⟩,⟨false,47425264826⟩⟩, ⟨⟨true,4683069289⟩,⟨true,4670545586⟩⟩,
        ⟨⟨false,475834585⟩,⟨false,477477718⟩⟩, ⟨⟨true,49769510⟩,⟨true,49558125⟩⟩,
        ⟨⟨false,5246012⟩,⟨false,5272989⟩⟩, ⟨⟨true,565808⟩,⟨true,562274⟩⟩,
        ⟨⟨false,60811⟩,⟨false,61407⟩⟩, ⟨⟨true,6807⟩,⟨true,6565⟩⟩,
        ⟨⟨false,650⟩,⟨false,853⟩⟩, ⟨⟨true,201⟩,⟨true,7⟩⟩], [
        ⟨⟨false,6043752693546⟩,⟨false,6046013705403⟩⟩,
        ⟨⟨true,508337916743⟩,⟨true,507723908528⟩⟩,
        ⟨⟨false,47572209546⟩,⟨false,47664396962⟩⟩, ⟨⟨true,4707997436⟩,⟨true,4695422495⟩⟩,
        ⟨⟨false,478468130⟩,⟨false,480118968⟩⟩, ⟨⟨true,50052903⟩,⟨true,49840448⟩⟩,
        ⟨⟨false,5276583⟩,⟨false,5303706⟩⟩, ⟨⟨true,569171⟩,⟨true,565610⟩⟩,
        ⟨⟨false,61177⟩,⟨false,61774⟩⟩, ⟨⟨true,6845⟩,⟨true,6609⟩⟩,
        ⟨⟨false,655⟩,⟨false,857⟩⟩, ⟨⟨true,201⟩,⟨true,7⟩⟩, ⟨⟨true,61⟩,⟨false,133⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,6236106186902⟩,⟨false,6238410023407⟩⟩, [
        ⟨⟨false,6212330249094⟩,⟨false,6214644965089⟩⟩,
        ⟨⟨true,503669803366⟩,⟨true,503043477360⟩⟩,
        ⟨⟨false,47375504730⟩,⟨false,47467726141⟩⟩, ⟨⟨true,4682188426⟩,⟨true,4669654557⟩⟩,
        ⟨⟨false,475854465⟩,⟨false,477497960⟩⟩, ⟨⟨true,49769059⟩,⟨true,49557620⟩⟩,
        ⟨⟨false,5246004⟩,⟨false,5273029⟩⟩, ⟨⟨true,565825⟩,⟨true,562243⟩⟩,
        ⟨⟨false,60795⟩,⟨false,61439⟩⟩, ⟨⟨true,6824⟩,⟨true,6534⟩⟩,
        ⟨⟨false,634⟩,⟨false,885⟩⟩, ⟨⟨true,218⟩,⟨false,24⟩⟩], [
        ⟨⟨false,6236106186902⟩,⟨false,6238410023407⟩⟩,
        ⟨⟨true,506014440392⟩,⟨true,505387198879⟩⟩,
        ⟨⟨false,47614355827⟩,⟨false,47706868312⟩⟩, ⟨⟨true,4707116334⟩,⟨true,4694531230⟩⟩,
        ⟨⟨false,478488015⟩,⟨false,480139214⟩⟩, ⟨⟨true,50052452⟩,⟨true,49839943⟩⟩,
        ⟨⟨false,5276575⟩,⟨false,5303746⟩⟩, ⟨⟨true,569188⟩,⟨true,565579⟩⟩,
        ⟨⟨false,61161⟩,⟨false,61806⟩⟩, ⟨⟨true,6862⟩,⟨true,6578⟩⟩,
        ⟨⟨false,639⟩,⟨false,889⟩⟩, ⟨⟨true,218⟩,⟨false,24⟩⟩, ⟨⟨true,77⟩,⟨false,165⟩⟩,
        ⟨⟨true,145⟩,⟨false,95⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,6324057210873⟩,⟨false,6326389778173⟩⟩, [
        ⟨⟨false,6300199214771⟩,⟨false,6302542875057⟩⟩,
        ⟨⟨true,499954940970⟩,⟨true,499322571855⟩⟩,
        ⟨⟨false,47539082530⟩,⟨false,47631776900⟩⟩, ⟨⟨true,4674704976⟩,⟨true,4662141039⟩⟩,
        ⟨⟨false,476208673⟩,⟨false,477854184⟩⟩, ⟨⟨true,49751804⟩,⟨true,49540203⟩⟩,
        ⟨⟨false,5246845⟩,⟨false,5273923⟩⟩, ⟨⟨true,565805⟩,⟨true,562173⟩⟩,
        ⟨⟨false,60779⟩,⟨false,61471⟩⟩, ⟨⟨true,6840⟩,⟨true,6502⟩⟩,
        ⟨⟨false,618⟩,⟨false,917⟩⟩, ⟨⟨true,234⟩,⟨false,56⟩⟩], [
        ⟨⟨false,6324057210873⟩,⟨false,6326389778173⟩⟩,
        ⟨⟨true,502295824335⟩,⟨true,501662544233⟩⟩,
        ⟨⟨false,47778111386⟩,⟨false,47871096740⟩⟩, ⟨⟨true,4699624216⟩,⟨true,4687009034⟩⟩,
        ⟨⟨false,478842658⟩,⟨false,480495874⟩⟩, ⟨⟨true,50035173⟩,⟨true,49822505⟩⟩,
        ⟨⟨false,5277416⟩,⟨false,5304642⟩⟩, ⟨⟨true,569168⟩,⟨true,565509⟩⟩,
        ⟨⟨false,61145⟩,⟨false,61838⟩⟩, ⟨⟨true,6878⟩,⟨true,6546⟩⟩,
        ⟨⟨false,623⟩,⟨false,921⟩⟩, ⟨⟨true,234⟩,⟨false,56⟩⟩, ⟨⟨true,93⟩,⟨false,197⟩⟩,
        ⟨⟨true,161⟩,⟨false,127⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,6362957574097⟩,⟨false,6365306970195⟩⟩, [
        ⟨⟨false,6338995183682⟩,⟨false,6341355820564⟩⟩,
        ⟨⟨true,497133042652⟩,⟨true,496497797088⟩⟩,
        ⟨⟨false,47747232533⟩,⟨false,47840316579⟩⟩, ⟨⟨true,4659133654⟩,⟨true,4646528855⟩⟩,
        ⟨⟨false,477389619⟩,⟨false,479039064⟩⟩, ⟨⟨true,49661077⟩,⟨true,49449062⟩⟩,
        ⟨⟨false,5253884⟩,⟨false,5281041⟩⟩, ⟨⟨true,565272⟩,⟨true,561589⟩⟩,
        ⟨⟨false,60798⟩,⟨false,61539⟩⟩, ⟨⟨true,6856⟩,⟨true,6470⟩⟩,
        ⟨⟨false,602⟩,⟨false,949⟩⟩, ⟨⟨true,250⟩,⟨false,88⟩⟩], [
        ⟨⟨false,6362957574097⟩,⟨false,6365306970195⟩⟩,
        ⟨⟨true,499466116645⟩,⟨true,498829964343⟩⟩,
        ⟨⟨false,47986853672⟩,⟨false,48080228820⟩⟩, ⟨⟨true,4684007372⟩,⟨true,4671351299⟩⟩,
        ⟨⟨false,480027146⟩,⟨false,481684301⟩⟩, ⟨⟨true,49944169⟩,⟨true,49731084⟩⟩,
        ⟨⟨false,5284474⟩,⟨false,5311782⟩⟩, ⟨⟨true,568632⟩,⟨true,564924⟩⟩,
        ⟨⟨false,61165⟩,⟨false,61906⟩⟩, ⟨⟨true,6894⟩,⟨true,6514⟩⟩,
        ⟨⟨false,607⟩,⟨false,953⟩⟩, ⟨⟨true,250⟩,⟨false,88⟩⟩, ⟨⟨true,109⟩,⟨false,229⟩⟩,
        ⟨⟨true,177⟩,⟨false,159⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,6379600828164⟩,⟨false,6381959219490⟩⟩, [
        ⟨⟨false,6355548892494⟩,⟨false,6357918597113⟩⟩,
        ⟨⟨true,495420630756⟩,⟨true,494783800812⟩⟩,
        ⟨⟨false,47925625848⟩,⟨false,48018967252⟩⟩, ⟨⟨true,4640416789⟩,⟨true,4627773867⟩⟩,
        ⟨⟨false,479367426⟩,⟨false,481021995⟩⟩, ⟨⟨true,49450617⟩,⟨true,49237927⟩⟩,
        ⟨⟨false,5276413⟩,⟨false,5303697⟩⟩, ⟨⟨true,562863⟩,⟨true,559123⟩⟩,
        ⟨⟨false,61037⟩,⟨false,61830⟩⟩, ⟨⟨true,6852⟩,⟨true,6418⟩⟩,
        ⟨⟨false,586⟩,⟨false,981⟩⟩, ⟨⟨true,266⟩,⟨false,120⟩⟩], [
        ⟨⟨false,6379600828164⟩,⟨false,6381959219490⟩⟩,
        ⟨⟨true,497744308861⟩,⟨true,497106575235⟩⟩,
        ⟨⟨false,48166239812⟩,⟨false,48259872692⟩⟩, ⟨⟨true,4665184848⟩,⟨true,4652490564⟩⟩,
        ⟨⟨false,482016276⟩,⟨false,483678570⟩⟩, ⟨⟨true,49732489⟩,⟨true,49518726⟩⟩,
        ⟨⟨false,5307137⟩,⟨false,5334570⟩⟩, ⟨⟨true,566209⟩,⟨true,562443⟩⟩,
        ⟨⟨false,61410⟩,⟨false,62201⟩⟩, ⟨⟨true,6890⟩,⟨true,6462⟩⟩,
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
        (hz : (⟨⟨false,327739042895⟩,⟨false,338311270085⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 2 bands d0 d1 θ :=
    enclose (p := 2) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,327739042895⟩,⟨false,338311270085⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA112) (ab := accB112)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z67B1
