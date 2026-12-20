import Discharge.CalEarly.P2Z33D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z33B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P2Z33D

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

private def midA : Iv := ⟨⟨false,14674260781942⟩,⟨false,14676339753418⟩⟩
private def halfA : Iv := ⟨⟨false,3796294611914⟩,⟨false,3796342509144⟩⟩
private def midB : Iv := ⟨⟨false,22479281083156⟩,⟨false,22481476037254⟩⟩
private def halfB : Iv := ⟨⟨false,4008725689294⟩,⟨false,4008793774697⟩⟩
private def midDiff : Iv := ⟨⟨true,7805136283839⟩,⟨true,7805020301211⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3887290445052⟩,⟨true,3887230773482⟩⟩,
    ⟨⟨false,129401253010⟩,⟨false,129401681872⟩⟩, ⟨⟨false,817882635⟩,⟨false,817980668⟩⟩,
    ⟨⟨true,15724966⟩,⟨true,15723940⟩⟩, ⟨⟨true,773069⟩,⟨true,773000⟩⟩,
    ⟨⟨false,15002⟩,⟨false,15008⟩⟩, ⟨⟨false,813⟩,⟨false,816⟩⟩, ⟨⟨true,10⟩,⟨true,8⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3887229394716⟩,⟨false,3887291856298⟩⟩,
    ⟨⟨false,131955143429⟩,⟨false,131956138309⟩⟩, ⟨⟨false,1170586183⟩,⟨false,1170684013⟩⟩,
    ⟨⟨true,13624618⟩,⟨true,13624482⟩⟩, ⟨⟨true,1039096⟩,⟨true,1038996⟩⟩,
    ⟨⟨false,10967⟩,⟨false,10971⟩⟩, ⟨⟨false,1342⟩,⟨false,1346⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1153559434819⟩,⟨false,1153886088960⟩⟩, [
        ⟨⟨false,1147368433460⟩,⟨false,1147698748384⟩⟩,
        ⟨⟨true,118693670548⟩,⟨true,118588938810⟩⟩,
        ⟨⟨false,12334860741⟩,⟨false,12353647197⟩⟩, ⟨⟨true,1293753642⟩,⟨true,1290903958⟩⟩,
        ⟨⟨false,135902671⟩,⟨false,136301792⟩⟩, ⟨⟨true,14442336⟩,⟨true,14388906⟩⟩,
        ⟨⟨false,1531694⟩,⟨false,1538666⟩⟩, ⟨⟨true,164789⟩,⟨true,163872⟩⟩,
        ⟨⟨false,17605⟩,⟨false,17748⟩⟩, ⟨⟨true,1939⟩,⟨true,1879⟩⟩,
        ⟨⟨false,180⟩,⟨false,232⟩⟩, ⟨⟨true,49⟩,⟨false,2⟩⟩], [
        ⟨⟨false,1153559434819⟩,⟨false,1153886088960⟩⟩,
        ⟨⟨true,119341671660⟩,⟨true,119236876732⟩⟩,
        ⟨⟨false,12403075816⟩,⟨false,12421918792⟩⟩, ⟨⟨true,1300987812⟩,⟨true,1298126556⟩⟩,
        ⟨⟨false,136671545⟩,⟨false,137072523⟩⟩, ⟨⟨true,14524870⟩,⟨true,14471177⟩⟩,
        ⟨⟨false,1540538⟩,⟨false,1547547⟩⟩, ⟨⟨true,165747⟩,⟨true,164829⟩⟩,
        ⟨⟨false,17707⟩,⟨false,17853⟩⟩, ⟨⟨true,1951⟩,⟨true,1892⟩⟩,
        ⟨⟨false,183⟩,⟨false,233⟩⟩, ⟨⟨true,49⟩,⟨false,2⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1949978608269⟩,⟨false,1950480095668⟩⟩, [
        ⟨⟨false,1941544804341⟩,⟨false,1942052062117⟩⟩,
        ⟨⟨true,177989649279⟩,⟨true,177822457841⟩⟩,
        ⟨⟨false,16807342112⟩,⟨false,16834925177⟩⟩, ⟨⟨true,1636419761⟩,⟨true,1632559267⟩⟩,
        ⟨⟨false,162288264⟩,⟨false,162793724⟩⟩, ⟨⟨true,16511443⟩,⟨true,16447320⟩⟩,
        ⟨⟨false,1693759⟩,⟨false,1701798⟩⟩, ⟨⟨true,177776⟩,⟨true,176727⟩⟩,
        ⟨⟨false,18614⟩,⟨false,18810⟩⟩, ⟨⟨true,2048⟩,⟨true,1937⟩⟩,
        ⟨⟨false,166⟩,⟨false,266⟩⟩, ⟨⟨true,81⟩,⟨false,18⟩⟩], [
        ⟨⟨false,1949978608269⟩,⟨false,1950480095668⟩⟩,
        ⟨⟨true,178808994579⟩,⟨true,178641728540⟩⟩,
        ⟨⟨false,16888789320⟩,⟨false,16916444066⟩⟩, ⟨⟨true,1644688612⟩,⟨true,1640814171⟩⟩,
        ⟨⟨false,163138424⟩,⟨false,163646029⟩⟩, ⟨⟨true,16600464⟩,⟨true,16536044⟩⟩,
        ⟨⟨false,1703122⟩,⟨false,1711203⟩⟩, ⟨⟨true,178774⟩,⟨true,177726⟩⟩,
        ⟨⟨false,18717⟩,⟨false,18917⟩⟩, ⟨⟨true,2060⟩,⟨true,1951⟩⟩,
        ⟨⟨false,169⟩,⟨false,267⟩⟩, ⟨⟨true,81⟩,⟨false,18⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2483720899943⟩,⟨false,2484305899354⟩⟩, [
        ⟨⟨false,2474712188530⟩,⟨false,2475303865559⟩⟩,
        ⟨⟨true,202347197725⟩,⟨true,202142770312⟩⟩,
        ⟨⟨false,17953787946⟩,⟨false,17984906155⟩⟩, ⟨⟨true,1692318622⟩,⟨true,1688190908⟩⟩,
        ⟨⟨false,165055705⟩,⟨false,165579704⟩⟩, ⟨⟨true,16653266⟩,⟨true,16587885⟩⟩,
        ⟨⟨false,1701007⟩,⟨false,1709162⟩⟩, ⟨⟨true,178184⟩,⟨true,177085⟩⟩,
        ⟨⟨false,18614⟩,⟨false,18858⟩⟩, ⟨⟨true,2080⟩,⟨true,1921⟩⟩,
        ⟨⟨false,150⟩,⟨false,298⟩⟩, ⟨⟨true,113⟩,⟨false,34⟩⟩], [
        ⟨⟨false,2483720899943⟩,⟨false,2484305899354⟩⟩,
        ⟨⟨true,203194446323⟩,⟨true,202989938199⟩⟩,
        ⟨⟨false,18036622927⟩,⟨false,18067815800⟩⟩, ⟨⟨true,1700658267⟩,⟨true,1696516307⟩⟩,
        ⟨⟨false,165909507⟩,⟨false,166435679⟩⟩, ⟨⟨true,16742478⟩,⟨true,16676801⟩⟩,
        ⟨⟨false,1710379⟩,⟨false,1718576⟩⟩, ⟨⟨true,179184⟩,⟨true,178084⟩⟩,
        ⟨⟨false,18717⟩,⟨false,18965⟩⟩, ⟨⟨true,2092⟩,⟨true,1935⟩⟩,
        ⟨⟨false,153⟩,⟨false,299⟩⟩, ⟨⟨true,113⟩,⟨false,34⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2830944843240⟩,⟨false,2831562479271⟩⟩, [
        ⟨⟨false,2821876611533⟩,⟨false,2822501090922⟩⟩,
        ⟨⟨true,208081018977⟩,⟨true,207854114295⟩⟩,
        ⟨⟨false,18072177911⟩,⟨false,18104232632⟩⟩, ⟨⟨true,1695070794⟩,⟨true,1690909720⟩⟩,
        ⟨⟨false,165121760⟩,⟨false,165646944⟩⟩, ⟨⟨true,16654990⟩,⟨true,16589532⟩⟩,
        ⟨⟨false,1701030⟩,⟨false,1709233⟩⟩, ⟨⟨true,178216⟩,⟨true,177069⟩⟩,
        ⟨⟨false,18598⟩,⟨false,18890⟩⟩, ⟨⟨true,2112⟩,⟨true,1905⟩⟩,
        ⟨⟨false,134⟩,⟨false,330⟩⟩, ⟨⟨true,145⟩,⟨false,50⟩⟩], [
        ⟨⟨false,2830944843240⟩,⟨false,2831562479271⟩⟩,
        ⟨⟨true,208929637008⟩,⟨true,208702648644⟩⟩,
        ⟨⟨false,18155046100⟩,⟨false,18187175728⟩⟩, ⟨⟨true,1703411287⟩,⟨true,1699235955⟩⟩,
        ⟨⟨false,165975584⟩,⟨false,166502942⟩⟩, ⟨⟨true,16744204⟩,⟨true,16678448⟩⟩,
        ⟨⟨false,1710402⟩,⟨false,1718647⟩⟩, ⟨⟨true,179216⟩,⟨true,178068⟩⟩,
        ⟨⟨false,18701⟩,⟨false,18997⟩⟩, ⟨⟨true,2124⟩,⟨true,1919⟩⟩,
        ⟨⟨false,137⟩,⟨false,331⟩⟩, ⟨⟨true,145⟩,⟨false,50⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,3050205927331⟩,⟨false,3050844998719⟩⟩, [
        ⟨⟨false,3041111645827⟩,⟨false,3041757678458⟩⟩,
        ⟨⟨true,205266587151⟩,⟨true,205025766101⟩⟩,
        ⟨⟨false,18123957016⟩,⟨false,18156404614⟩⟩, ⟨⟨true,1693982797⟩,⟨true,1689809084⟩⟩,
        ⟨⟨false,165146310⟩,⟨false,165671940⟩⟩, ⟨⟨true,16654429⟩,⟨true,16588915⟩⟩,
        ⟨⟨false,1701025⟩,⟨false,1709276⟩⟩, ⟨⟨true,178232⟩,⟨true,177037⟩⟩,
        ⟨⟨false,18582⟩,⟨false,18922⟩⟩, ⟨⟨true,2128⟩,⟨true,1873⟩⟩,
        ⟨⟨false,118⟩,⟨false,362⟩⟩, ⟨⟨true,161⟩,⟨false,82⟩⟩], [
        ⟨⟨false,3050205927331⟩,⟨false,3050844998719⟩⟩,
        ⟨⟨true,206114656311⟩,⟨true,205873754868⟩⟩,
        ⟨⟨false,18206837562⟩,⟨false,18239360130⟩⟩, ⟨⟨true,1702322998⟩,⟨true,1698135021⟩⟩,
        ⟨⟨false,166000141⟩,⟨false,166527948⟩⟩, ⟨⟨true,16743643⟩,⟨true,16677831⟩⟩,
        ⟨⟨false,1710397⟩,⟨false,1718690⟩⟩, ⟨⟨true,179232⟩,⟨true,178036⟩⟩,
        ⟨⟨false,18685⟩,⟨false,19029⟩⟩, ⟨⟨true,2140⟩,⟨true,1887⟩⟩,
        ⟨⟨false,121⟩,⟨false,363⟩⟩, ⟨⟨true,161⟩,⟨false,82⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩,
        ⟨⟨true,144⟩,⟨false,96⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,3184601444904⟩,⟨false,3185264589804⟩⟩, [
        ⟨⟨false,3175381369240⟩,⟨false,3176051782329⟩⟩,
        ⟨⟨true,199577006985⟩,⟨true,199327311772⟩⟩,
        ⟨⟨false,18374765569⟩,⟨false,18407887496⟩⟩, ⟨⟨true,1682519378⟩,⟨true,1678299016⟩⟩,
        ⟨⟨false,165687288⟩,⟨false,166216071⟩⟩, ⟨⟨true,16628201⟩,⟨true,16562454⟩⟩,
        ⟨⟨false,1702306⟩,⟨false,1710612⟩⟩, ⟨⟨true,178190⟩,⟨true,176947⟩⟩,
        ⟨⟨false,18566⟩,⟨false,18954⟩⟩, ⟨⟨true,2144⟩,⟨true,1841⟩⟩,
        ⟨⟨false,102⟩,⟨false,394⟩⟩, ⟨⟨true,177⟩,⟨false,114⟩⟩], [
        ⟨⟨false,3184601444904⟩,⟨false,3185264589804⟩⟩,
        ⟨⟨true,200419325423⟩,⟨true,200169557948⟩⟩,
        ⟨⟨false,18457917630⟩,⟨false,18491114373⟩⟩, ⟨⟨true,1690846419⟩,⟨true,1686611750⟩⟩,
        ⟨⟨false,166541775⟩,⟨false,167072736⟩⟩, ⟨⟨true,16717382⟩,⟨true,16651335⟩⟩,
        ⟨⟨false,1711680⟩,⟨false,1720029⟩⟩, ⟨⟨true,179190⟩,⟨true,177946⟩⟩,
        ⟨⟨false,18669⟩,⟨false,19061⟩⟩, ⟨⟨true,2156⟩,⟨true,1855⟩⟩,
        ⟨⟨false,105⟩,⟨false,395⟩⟩, ⟨⟨true,177⟩,⟨false,114⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩,
        ⟨⟨true,160⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,3264565692255⟩,⟨false,3265249775522⟩⟩, [
        ⟨⟨false,3255134851426⟩,⟨false,3255826499669⟩⟩,
        ⟨⟨true,193827654255⟩,⟨true,193572177806⟩⟩,
        ⟨⟨false,18795038087⟩,⟨false,18828909787⟩⟩, ⟨⟨true,1651373610⟩,⟨true,1647076486⟩⟩,
        ⟨⟨false,168025877⟩,⟨false,168562460⟩⟩, ⟨⟨true,16450416⟩,⟨true,16383869⟩⟩,
        ⟨⟨false,1715965⟩,⟨false,1724379⟩⟩, ⟨⟨true,177150⟩,⟨true,175854⟩⟩,
        ⟨⟨false,18626⟩,⟨false,19062⟩⟩, ⟨⟨true,2159⟩,⟨true,1808⟩⟩, ⟨⟨false,86⟩,⟨false,426⟩⟩,
        ⟨⟨true,193⟩,⟨false,146⟩⟩], [
        ⟨⟨false,3264565692255⟩,⟨false,3265249775522⟩⟩,
        ⟨⟨true,194654353999⟩,⟨true,194398813957⟩⟩,
        ⟨⟨false,18879363105⟩,⟨false,18913309626⟩⟩, ⟨⟨true,1659611457⟩,⟨true,1655299964⟩⟩,
        ⟨⟨false,168887221⟩,⟨false,169426003⟩⟩, ⟨⟨true,16539067⟩,⟨true,16472215⟩⟩,
        ⟨⟨false,1725382⟩,⟨false,1733840⟩⟩, ⟨⟨true,178146⟩,⟨true,176849⟩⟩,
        ⟨⟨false,18729⟩,⟨false,19169⟩⟩, ⟨⟨true,2171⟩,⟨true,1822⟩⟩, ⟨⟨false,89⟩,⟨false,427⟩⟩,
        ⟨⟨true,193⟩,⟨false,146⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩, ⟨⟨true,176⟩,⟨false,160⟩⟩,
        ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,3310750029637⟩,⟨false,3311450089490⟩⟩, [
        ⟨⟨false,3301077708277⟩,⟨false,3301785545218⟩⟩,
        ⟨⟨true,189142605868⟩,⟨true,188883322474⟩⟩,
        ⟨⟨false,19276151062⟩,⟨false,19310696136⟩⟩, ⟨⟨true,1601617874⟩,⟨true,1597224713⟩⟩,
        ⟨⟨false,173207404⟩,⟨false,173756579⟩⟩, ⟨⟨true,15907184⟩,⟨true,15838953⟩⟩,
        ⟨⟨false,1773282⟩,⟨false,1781937⟩⟩, ⟨⟨true,171085⟩,⟨true,169716⟩⟩,
        ⟨⟨false,19254⟩,⟨false,19741⟩⟩, ⟨⟨true,2112⟩,⟨true,1713⟩⟩, ⟨⟨false,71⟩,⟨false,459⟩⟩,
        ⟨⟨true,209⟩,⟨false,178⟩⟩], [
        ⟨⟨false,3310750029637⟩,⟨false,3311450089490⟩⟩,
        ⟨⟨true,189944332627⟩,⟨true,189684991603⟩⟩,
        ⟨⟨false,19363076861⟩,⟨false,19397697400⟩⟩, ⟨⟨true,1609583011⟩,⟨true,1605175297⟩⟩,
        ⟨⟨false,174097532⟩,⟨false,174648939⟩⟩, ⟨⟨true,15992780⟩,⟨true,15924234⟩⟩,
        ⟨⟨false,1783023⟩,⟨false,1791725⟩⟩, ⟨⟨true,172047⟩,⟨true,170677⟩⟩,
        ⟨⟨false,19361⟩,⟨false,19851⟩⟩, ⟨⟨true,2124⟩,⟨true,1727⟩⟩, ⟨⟨false,74⟩,⟨false,460⟩⟩,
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
    ⟨true, ⟨⟨false,3092057582472⟩,⟨false,3093369122290⟩⟩, [
        ⟨⟨false,3074634840039⟩,⟨false,3075953260239⟩⟩,
        ⟨⟨true,326031115375⟩,⟨true,325676206756⟩⟩,
        ⟨⟨false,34706835816⟩,⟨false,34769129534⟩⟩, ⟨⟨true,3729848362⟩,⟨true,3720382720⟩⟩,
        ⟨⟨false,401049620⟩,⟨false,402388442⟩⟩, ⟨⟨true,43645711⟩,⟨true,43464120⟩⟩,
        ⟨⟨false,4734374⟩,⟨false,4758378⟩⟩, ⟨⟨true,521292⟩,⟨true,518153⟩⟩,
        ⟨⟨false,56948⟩,⟨false,57381⟩⟩, ⟨⟨true,6359⟩,⟨true,6270⟩⟩,
        ⟨⟨false,672⟩,⟨false,726⟩⟩, ⟨⟨true,102⟩,⟨true,54⟩⟩], [
        ⟨⟨false,3092057582472⟩,⟨false,3093369122290⟩⟩,
        ⟨⟨true,327899458906⟩,⟨true,327543887449⟩⟩,
        ⟨⟨false,34908174212⟩,⟨false,34970698849⟩⟩, ⟨⟨true,3751712513⟩,⟨true,3742203635⟩⟩,
        ⟨⟨false,403426563⟩,⟨false,404772189⟩⟩, ⟨⟨true,43906857⟩,⟨true,43724281⟩⟩,
        ⟨⟨false,4762975⟩,⟨false,4787112⟩⟩, ⟨⟨true,524469⟩,⟨true,521310⟩⟩,
        ⟨⟨false,57300⟩,⟨false,57734⟩⟩, ⟨⟨true,6398⟩,⟨true,6311⟩⟩,
        ⟨⟨false,677⟩,⟨false,732⟩⟩, ⟨⟨true,102⟩,⟨true,54⟩⟩, ⟨⟨true,13⟩,⟨false,37⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,4716060447662⟩,⟨false,4717945529334⟩⟩, [
        ⟨⟨false,4693788402960⟩,⟨false,4695683860681⟩⟩,
        ⟨⟨true,450581909036⟩,⟨true,450068458917⟩⟩,
        ⟨⟨false,44375829223⟩,⟨false,44460089264⟩⟩, ⟨⟨true,4492281940⟩,⟨true,4480272442⟩⟩,
        ⟨⟨false,461384049⟩,⟨false,462994545⟩⟩, ⟨⟨true,48509304⟩,⟨true,48299939⟩⟩,
        ⟨⟨false,5125300⟩,⟨false,5152092⟩⟩, ⟨⟨true,553430⟩,⟨true,549986⟩⟩,
        ⟨⟨false,59542⟩,⟨false,60039⟩⟩, ⟨⟨true,6601⟩,⟨true,6461⟩⟩,
        ⟨⟨false,668⟩,⟨false,771⟩⟩, ⟨⟨true,134⟩,⟨true,38⟩⟩], [
        ⟨⟨false,4716060447662⟩,⟨false,4717945529334⟩⟩,
        ⟨⟨true,452831509086⟩,⟨true,452317257958⟩⟩,
        ⟨⟨false,44607428845⟩,⟨false,44691965733⟩⟩, ⟨⟨true,4516578271⟩,⟨true,4504518877⟩⟩,
        ⟨⟨false,463957091⟩,⟨false,465575175⟩⟩, ⟨⟨true,48786511⟩,⟨true,48576080⟩⟩,
        ⟨⟨false,5155212⟩,⟨false,5182144⟩⟩, ⟨⟨true,556718⟩,⟨true,553253⟩⟩,
        ⟨⟨false,59903⟩,⟨false,60401⟩⟩, ⟨⟨true,6641⟩,⟨true,6502⟩⟩,
        ⟨⟨false,673⟩,⟨false,777⟩⟩, ⟨⟨true,134⟩,⟨true,38⟩⟩, ⟨⟨true,29⟩,⟨false,69⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,5541209026679⟩,⟨false,5543327545039⟩⟩, [
        ⟨⟨false,5517977062183⟩,⟨false,5520107202196⟩⟩,
        ⟨⟨true,489761260875⟩,⟨true,489178030901⟩⟩,
        ⟨⟨false,46289873227⟩,⟨false,46380748732⟩⟩, ⟨⟨true,4589020171⟩,⟨true,4576501302⟩⟩,
        ⟨⟨false,466333950⟩,⟨false,467980599⟩⟩, ⟨⟨true,48771325⟩,⟨true,48559465⟩⟩,
        ⟨⟨false,5139111⟩,⟨false,5166101⟩⟩, ⟨⟨true,554209⟩,⟨true,550711⟩⟩,
        ⟨⟨false,59562⟩,⟨false,60107⟩⟩, ⟨⟨true,6633⟩,⟨true,6445⟩⟩,
        ⟨⟨false,652⟩,⟨false,803⟩⟩, ⟨⟨true,166⟩,⟨true,22⟩⟩], [
        ⟨⟨false,5541209026679⟩,⟨false,5543327545039⟩⟩,
        ⟨⟨true,492059149556⟩,⟨true,491475089936⟩⟩,
        ⟨⟨false,46523955324⟩,⟨false,46615114171⟩⟩, ⟨⟨true,4613447289⟩,⟨true,4600877909⟩⟩,
        ⟨⟨false,468913928⟩,⟨false,470568211⟩⟩, ⟨⟨true,49048911⟩,⟨true,48835982⟩⟩,
        ⟨⟨false,5169042⟩,⟨false,5196172⟩⟩, ⟨⟨true,557500⟩,⟨true,553980⟩⟩,
        ⟨⟨false,59923⟩,⟨false,60469⟩⟩, ⟨⟨true,6673⟩,⟨true,6486⟩⟩,
        ⟨⟨false,657⟩,⟨false,809⟩⟩, ⟨⟨true,166⟩,⟨true,22⟩⟩, ⟨⟨true,45⟩,⟨false,101⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,5946795611038⟩,⟨false,5949000671469⟩⟩, [
        ⟨⟨false,5923484371235⟩,⟨false,5925701241838⟩⟩,
        ⟨⟨true,497012731897⟩,⟨true,496398857738⟩⟩,
        ⟨⟨false,46447549539⟩,⟨false,46539748557⟩⟩, ⟨⟨true,4592849299⟩,⟨true,4580281371⟩⟩,
        ⟨⟨false,466429418⟩,⟨false,468077852⟩⟩, ⟨⟨true,48773901⟩,⟨true,48561941⟩⟩,
        ⟨⟨false,5139158⟩,⟨false,5166196⟩⟩, ⟨⟨true,554241⟩,⟨true,550695⟩⟩,
        ⟨⟨false,59546⟩,⟨false,60139⟩⟩, ⟨⟨true,6665⟩,⟨true,6429⟩⟩,
        ⟨⟨false,636⟩,⟨false,835⟩⟩, ⟨⟨true,198⟩,⟨true,6⟩⟩], [
        ⟨⟨false,5946795611038⟩,⟨false,5949000671469⟩⟩,
        ⟨⟨true,499312525726⟩,⟨true,498697816827⟩⟩,
        ⟨⟨false,46681679631⟩,⟨false,46774162375⟩⟩, ⟨⟨true,4617277687⟩,⟨true,4604659230⟩⟩,
        ⟨⟨false,469009433⟩,⟨false,470665497⟩⟩, ⟨⟨true,49051490⟩,⟨true,48838459⟩⟩,
        ⟨⟨false,5169089⟩,⟨false,5196267⟩⟩, ⟨⟨true,557532⟩,⟨true,553964⟩⟩,
        ⟨⟨false,59907⟩,⟨false,60501⟩⟩, ⟨⟨true,6705⟩,⟨true,6470⟩⟩,
        ⟨⟨false,641⟩,⟨false,841⟩⟩, ⟨⟨true,198⟩,⟨true,6⟩⟩, ⟨⟨true,61⟩,⟨false,133⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,6139647852669⟩,⟨false,6141895260481⟩⟩, [
        ⟨⟨false,6116315450111⟩,⟨false,6118574779559⟩⟩,
        ⟨⟨true,494691762800⟩,⟨true,494064209345⟩⟩,
        ⟨⟨false,46489590782⟩,⟨false,46582125494⟩⟩, ⟨⟨true,4591972060⟩,⟨true,4579393695⟩⟩,
        ⟨⟨false,466449175⟩,⟨false,468097979⟩⟩, ⟨⟨true,48773453⟩,⟨true,48561441⟩⟩,
        ⟨⟨false,5139150⟩,⟨false,5166236⟩⟩, ⟨⟨true,554258⟩,⟨true,550664⟩⟩,
        ⟨⟨false,59530⟩,⟨false,60171⟩⟩, ⟨⟨true,6682⟩,⟨true,6398⟩⟩,
        ⟨⟨false,620⟩,⟨false,867⟩⟩, ⟨⟨true,215⟩,⟨false,25⟩⟩], [
        ⟨⟨false,6139647852669⟩,⟨false,6141895260481⟩⟩,
        ⟨⟨true,496991114046⟩,⟨true,496362728448⟩⟩,
        ⟨⟨false,46723730844⟩,⟨false,46816549285⟩⟩, ⟨⟨true,4616400212⟩,⟨true,4603771315⟩⟩,
        ⟨⟨false,469029196⟩,⟨false,470685629⟩⟩, ⟨⟨true,49051042⟩,⟨true,48837959⟩⟩,
        ⟨⟨false,5169081⟩,⟨false,5196307⟩⟩, ⟨⟨true,557549⟩,⟨true,553933⟩⟩,
        ⟨⟨false,59891⟩,⟨false,60533⟩⟩, ⟨⟨true,6722⟩,⟨true,6439⟩⟩,
        ⟨⟨false,625⟩,⟨false,873⟩⟩, ⟨⟨true,215⟩,⟨false,25⟩⟩, ⟨⟨true,77⟩,⟨false,165⟩⟩,
        ⟨⟨true,145⟩,⟨false,95⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,6228353377430⟩,⟨false,6230629462064⟩⟩, [
        ⟨⟨false,6204938426546⟩,⟨false,6207226655927⟩⟩,
        ⟨⟨true,490950221210⟩,⟨true,490316377520⟩⟩,
        ⟨⟨false,46654129013⟩,⟨false,46747156101⟩⟩, ⟨⟨true,4584454075⟩,⟨true,4571844370⟩⟩,
        ⟨⟨false,466804582⟩,⟨false,468455478⟩⟩, ⟨⟨true,48756161⟩,⟨true,48543984⟩⟩,
        ⟨⟨false,5139993⟩,⟨false,5167132⟩⟩, ⟨⟨true,554238⟩,⟨true,550594⟩⟩,
        ⟨⟨false,59514⟩,⟨false,60203⟩⟩, ⟨⟨true,6698⟩,⟨true,6366⟩⟩,
        ⟨⟨false,604⟩,⟨false,899⟩⟩, ⟨⟨true,231⟩,⟨false,57⟩⟩], [
        ⟨⟨false,6228353377430⟩,⟨false,6230629462064⟩⟩,
        ⟨⟨true,493245801091⟩,⟨true,492611130001⟩⟩,
        ⟨⟨false,46888447459⟩,⟨false,46981758180⟩⟩, ⟨⟨true,4608873537⟩,⟨true,4596213293⟩⟩,
        ⟨⟨false,469385036⟩,⟨false,471043565⟩⟩, ⟨⟨true,49033725⟩,⟨true,48820477⟩⟩,
        ⟨⟨false,5169924⟩,⟨false,5197205⟩⟩, ⟨⟨true,557529⟩,⟨true,553863⟩⟩,
        ⟨⟨false,59875⟩,⟨false,60565⟩⟩, ⟨⟨true,6738⟩,⟨true,6407⟩⟩,
        ⟨⟨false,609⟩,⟨false,905⟩⟩, ⟨⟨true,231⟩,⟨false,57⟩⟩, ⟨⟨true,93⟩,⟨false,197⟩⟩,
        ⟨⟨true,161⟩,⟨false,127⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,6267824744732⟩,⟨false,6270117758024⟩⟩, [
        ⟨⟨false,6244304081945⟩,⟨false,6246609396166⟩⟩,
        ⟨⟨true,488089911422⟩,⟨true,487453063291⟩⟩,
        ⟨⟨false,46864893793⟩,⟨false,46958328343⟩⟩, ⟨⟨true,4568703228⟩,⟨true,4556050795⟩⟩,
        ⟨⟨false,467997935⟩,⟨false,469652949⟩⟩, ⟨⟨true,48664573⟩,⟨true,48451964⟩⟩,
        ⟨⟨false,5147090⟩,⟨false,5174310⟩⟩, ⟨⟨true,553701⟩,⟨true,550007⟩⟩,
        ⟨⟨false,59534⟩,⟨false,60271⟩⟩, ⟨⟨true,6714⟩,⟨true,6334⟩⟩,
        ⟨⟨false,588⟩,⟨false,931⟩⟩, ⟨⟨true,247⟩,⟨false,89⟩⟩], [
        ⟨⟨false,6267824744732⟩,⟨false,6270117758024⟩⟩,
        ⟨⟨true,490377591441⟩,⟨true,489739920461⟩⟩,
        ⟨⟨false,47099810781⟩,⟨false,47193529078⟩⟩, ⟨⟨true,4593076739⟩,⟨true,4580373725⟩⟩,
        ⟨⟨false,470581964⟩,⟨false,472244613⟩⟩, ⟨⟨true,48941858⟩,⟨true,48728174⟩⟩,
        ⟨⟨false,5177044⟩,⟨false,5204407⟩⟩, ⟨⟨true,556990⟩,⟨true,553276⟩⟩,
        ⟨⟨false,59895⟩,⟨false,60633⟩⟩, ⟨⟨true,6754⟩,⟨true,6375⟩⟩,
        ⟨⟨false,593⟩,⟨false,937⟩⟩, ⟨⟨true,247⟩,⟨false,89⟩⟩, ⟨⟨true,109⟩,⟨false,229⟩⟩,
        ⟨⟨true,177⟩,⟨false,159⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,6284815750708⟩,⟨false,6287117877943⟩⟩, [
        ⟨⟨false,6261203837034⟩,⟨false,6263518343179⟩⟩,
        ⟨⟨true,486343332881⟩,⟨true,485704835360⟩⟩,
        ⟨⟨false,47046677935⟩,⟨false,47140382738⟩⟩, ⟨⟨true,4549648109⟩,⟨true,4536955638⟩⟩,
        ⟨⟨false,470009647⟩,⟨false,471670040⟩⟩, ⟨⟨true,48450702⟩,⟨true,48237383⟩⟩,
        ⟨⟨false,5169966⟩,⟨false,5197314⟩⟩, ⟨⟨true,551257⟩,⟨true,547506⟩⟩,
        ⟨⟨false,59781⟩,⟨false,60566⟩⟩, ⟨⟨true,6710⟩,⟨true,6282⟩⟩,
        ⟨⟨false,572⟩,⟨false,963⟩⟩, ⟨⟨true,263⟩,⟨false,121⟩⟩], [
        ⟨⟨false,6284815750708⟩,⟨false,6287117877943⟩⟩,
        ⟨⟨true,488621446844⟩,⟨true,487982129797⟩⟩,
        ⟨⟨false,47282604802⟩,⟨false,47376593740⟩⟩, ⟨⟨true,4573914241⟩,⟨true,4561171099⟩⟩,
        ⟨⟨false,472605175⟩,⟨false,474273216⟩⟩, ⟨⟨true,48726748⟩,⟨true,48512351⟩⟩,
        ⟨⟨false,5200054⟩,⟨false,5227546⟩⟩, ⟨⟨true,554531⟩,⟨true,550758⟩⟩,
        ⟨⟨false,60142⟩,⟨false,60928⟩⟩, ⟨⟨true,6750⟩,⟨true,6323⟩⟩,
        ⟨⟨false,577⟩,⟨false,969⟩⟩, ⟨⟨true,263⟩,⟨false,121⟩⟩, ⟨⟨true,125⟩,⟨false,261⟩⟩,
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
        (hz : (⟨⟨true,401744633226⟩,⟨true,391172406036⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 2 bands d0 d1 θ :=
    enclose (p := 2) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,401744633226⟩,⟨true,391172406036⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA112) (ab := accB112)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z33B0
