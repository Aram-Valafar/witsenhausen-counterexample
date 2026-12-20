import Discharge.CalEarly.P2Z95D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z95B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P2Z95D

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

private def midA : Iv := ⟨⟨false,14934091087614⟩,⟨false,14936171353162⟩⟩
private def halfA : Iv := ⟨⟨false,3802271959818⟩,⟨false,3802320164845⟩⟩
private def midB : Iv := ⟨⟨false,22753591669255⟩,⟨false,22755788467147⟩⟩
private def halfB : Iv := ⟨⟨false,4017228621819⟩,⟨false,4017296949145⟩⟩
private def midDiff : Iv := ⟨⟨true,7819617113988⟩,⟨true,7819500581639⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3894790198642⟩,⟨true,3894725137272⟩⟩,
    ⟨⟨false,129454632172⟩,⟨false,129455068107⟩⟩, ⟨⟨false,830115654⟩,⟨false,830213817⟩⟩,
    ⟨⟨true,15599233⟩,⟨true,15598196⟩⟩, ⟨⟨true,780989⟩,⟨true,780920⟩⟩,
    ⟨⟨false,14792⟩,⟨false,14797⟩⟩, ⟨⟨false,825⟩,⟨false,829⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3894727522854⟩,⟨false,3894787845444⟩⟩,
    ⟨⟨false,132079255830⟩,⟨false,132080258437⟩⟩, ⟨⟨false,1182809972⟩,⟨false,1182907921⟩⟩,
    ⟨⟨true,13610227⟩,⟨true,13610081⟩⟩, ⟨⟨true,1050779⟩,⟨true,1050679⟩⟩,
    ⟨⟨false,10868⟩,⟨false,10873⟩⟩, ⟨⟨false,1370⟩,⟨false,1374⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1189662487177⟩,⟨false,1190003019034⟩⟩, [
        ⟨⟨false,1183263802519⟩,⟨false,1183608675093⟩⟩,
        ⟨⟨true,122542266937⟩,⟨true,122427778153⟩⟩,
        ⟨⟨false,12747381832⟩,⟨false,12768069415⟩⟩, ⟨⟨true,1338586916⟩,⟨true,1335442396⟩⟩,
        ⟨⟨false,140733348⟩,⟨false,141173954⟩⟩, ⟨⟨true,14974123⟩,⟨true,14915157⟩⟩,
        ⟨⟨false,1589265⟩,⟨false,1596953⟩⟩, ⟨⟨true,171203⟩,⟨true,170198⟩⟩,
        ⟨⟨false,18301⟩,⟨false,18456⟩⟩, ⟨⟨true,2021⟩,⟨true,1957⟩⟩,
        ⟨⟨false,190⟩,⟨false,240⟩⟩, ⟨⟨true,49⟩,⟨true,0⟩⟩], [
        ⟨⟨false,1189662487177⟩,⟨false,1190003019034⟩⟩,
        ⟨⟨true,123212665203⟩,⟨true,123098137188⟩⟩,
        ⟨⟨false,12818028555⟩,⟨false,12838775277⟩⟩, ⟨⟨true,1346086816⟩,⟨true,1342929879⟩⟩,
        ⟨⟨false,141531198⟩,⟨false,141973816⟩⟩, ⟨⟨true,15059870⟩,⟨true,15000610⟩⟩,
        ⟨⟨false,1598463⟩,⟨false,1606191⟩⟩, ⟨⟨true,172203⟩,⟨true,171190⟩⟩,
        ⟨⟨false,18410⟩,⟨false,18564⟩⟩, ⟨⟨true,2030⟩,⟨true,1968⟩⟩,
        ⟨⟨false,191⟩,⟨false,241⟩⟩, ⟨⟨true,49⟩,⟨true,0⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,2003980612971⟩,⟨false,2004502336134⟩⟩, [
        ⟨⟨false,1995282030509⟩,⟨false,1995810535594⟩⟩,
        ⟨⟨true,183260286164⟩,⟨true,183077589182⟩⟩,
        ⟨⟨false,17333113931⟩,⟨false,17363441596⟩⟩, ⟨⟨true,1690471715⟩,⟨true,1686219534⟩⟩,
        ⟨⟨false,167858856⟩,⟨false,168415883⟩⟩, ⟨⟨true,17104650⟩,⟨true,17033989⟩⟩,
        ⟨⟨false,1756296⟩,⟨false,1765151⟩⟩, ⟨⟨true,184610⟩,⟨true,183461⟩⟩,
        ⟨⟨false,19343⟩,⟨false,19551⟩⟩, ⟨⟨true,2131⟩,⟨true,2017⟩⟩,
        ⟨⟨false,176⟩,⟨false,274⟩⟩, ⟨⟨true,81⟩,⟨false,16⟩⟩], [
        ⟨⟨false,2003980612971⟩,⟨false,2004502336134⟩⟩,
        ⟨⟨true,184106616677⟩,⟨true,183923878400⟩⟩,
        ⟨⟨false,17417365603⟩,⟨false,17447768135⟩⟩, ⟨⟨true,1699036878⟩,⟨true,1694769770⟩⟩,
        ⟨⟨false,168740492⟩,⟨false,169299836⟩⟩, ⟨⟨true,17197095⟩,⟨true,17126102⟩⟩,
        ⟨⟨false,1766028⟩,⟨false,1774926⟩⟩, ⟨⟨true,185656⟩,⟨true,184495⟩⟩,
        ⟨⟨false,19456⟩,⟨false,19663⟩⟩, ⟨⟨true,2141⟩,⟨true,2028⟩⟩,
        ⟨⟨false,177⟩,⟨false,276⟩⟩, ⟨⟨true,81⟩,⟨false,16⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2544998981279⟩,⟨false,2545606922321⟩⟩, [
        ⟨⟨false,2535715077170⟩,⟨false,2536330837593⟩⟩,
        ⟨⟨true,208006227400⟩,⟨true,207782955896⟩⟩,
        ⟨⟨false,18500087111⟩,⟨false,18534261053⟩⟩, ⟨⟨true,1747498038⟩,⟨true,1742955841⟩⟩,
        ⟨⟨false,170686365⟩,⟨false,171263467⟩⟩, ⟨⟨true,17249872⟩,⟨true,17177849⟩⟩,
        ⟨⟨false,1763728⟩,⟨false,1772702⟩⟩, ⟨⟨true,185030⟩,⟨true,183828⟩⟩,
        ⟨⟨false,19343⟩,⟨false,19599⟩⟩, ⟨⟨true,2163⟩,⟨true,2001⟩⟩,
        ⟨⟨false,160⟩,⟨false,306⟩⟩, ⟨⟨true,113⟩,⟨false,32⟩⟩], [
        ⟨⟨false,2544998981279⟩,⟨false,2545606922321⟩⟩,
        ⟨⟨true,208881018446⟩,⟨true,208657701951⟩⟩,
        ⟨⟨false,18585756959⟩,⟨false,18620008825⟩⟩, ⟨⟨true,1756135678⟩,⟨true,1751578241⟩⟩,
        ⟨⟨false,171571735⟩,⟨false,172151182⟩⟩, ⟨⟨true,17342515⟩,⟨true,17270158⟩⟩,
        ⟨⟨false,1773469⟩,⟨false,1782488⟩⟩, ⟨⟨true,186077⟩,⟨true,184863⟩⟩,
        ⟨⟨false,19456⟩,⟨false,19711⟩⟩, ⟨⟨true,2173⟩,⟨true,2012⟩⟩,
        ⟨⟨false,161⟩,⟨false,308⟩⟩, ⟨⟨true,113⟩,⟨false,32⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2893880089916⟩,⟨false,2894521805666⟩⟩, [
        ⟨⟨false,2884535827032⟩,⟨false,2885185557409⟩⟩,
        ⟨⟨true,213800733935⟩,⟨true,213553085276⟩⟩,
        ⟨⟨false,18620090142⟩,⟨false,18655268709⟩⟩, ⟨⟨true,1750297596⟩,⟨true,1745719753⟩⟩,
        ⟨⟨false,170753704⟩,⟨false,171332064⟩⟩, ⟨⟨true,17251638⟩,⟨true,17179532⟩⟩,
        ⟨⟨false,1763751⟩,⟨false,1772775⟩⟩, ⟨⟨true,185062⟩,⟨true,183812⟩⟩,
        ⟨⟨false,19327⟩,⟨false,19631⟩⟩, ⟨⟨true,2195⟩,⟨true,1985⟩⟩,
        ⟨⟨false,144⟩,⟨false,338⟩⟩, ⟨⟨true,145⟩,⟨false,48⟩⟩], [
        ⟨⟨false,2893880089916⟩,⟨false,2894521805666⟩⟩,
        ⟨⟨true,214676917416⟩,⟨true,214429221038⟩⟩,
        ⟨⟨false,18705793856⟩,⟨false,18741050594⟩⟩, ⟨⟨true,1758936103⟩,⟨true,1754343008⟩⟩,
        ⟨⟨false,171639093⟩,⟨false,172219802⟩⟩, ⟨⟨true,17344282⟩,⟨true,17271842⟩⟩,
        ⟨⟨false,1773492⟩,⟨false,1782561⟩⟩, ⟨⟨true,186109⟩,⟨true,184847⟩⟩,
        ⟨⟨false,19440⟩,⟨false,19743⟩⟩, ⟨⟨true,2205⟩,⟨true,1996⟩⟩,
        ⟨⟨false,145⟩,⟨false,340⟩⟩, ⟨⟨true,145⟩,⟨false,48⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,3112241605449⟩,⟨false,3112905301312⟩⟩, [
        ⟨⟨false,3102871617299⟩,⟨false,3103543458213⟩⟩,
        ⟨⟨true,211016160164⟩,⟨true,210753548260⟩⟩,
        ⟨⟨false,18671195969⟩,⟨false,18706790972⟩⟩, ⟨⟨true,1749226250⟩,⟨true,1744635166⟩⟩,
        ⟨⟨false,170777827⟩,⟨false,171356645⟩⟩, ⟨⟨true,17251088⟩,⟨true,17178926⟩⟩,
        ⟨⟨false,1763745⟩,⟨false,1772818⟩⟩, ⟨⟨true,185078⟩,⟨true,183780⟩⟩,
        ⟨⟨false,19311⟩,⟨false,19663⟩⟩, ⟨⟨true,2211⟩,⟨true,1953⟩⟩,
        ⟨⟨false,128⟩,⟨false,370⟩⟩, ⟨⟨true,161⟩,⟨false,80⟩⟩], [
        ⟨⟨false,3112241605449⟩,⟨false,3112905301312⟩⟩,
        ⟨⟨true,211891802913⟩,⟨true,211629146654⟩⟩,
        ⟨⟨false,18756911830⟩,⟨false,18792585063⟩⟩, ⟨⟨true,1757864472⟩,⟨true,1753258134⟩⟩,
        ⟨⟨false,171663223⟩,⟨false,172244390⟩⟩, ⟨⟨true,17343732⟩,⟨true,17271235⟩⟩,
        ⟨⟨false,1773486⟩,⟨false,1782604⟩⟩, ⟨⟨true,186125⟩,⟨true,184815⟩⟩,
        ⟨⟨false,19424⟩,⟨false,19775⟩⟩, ⟨⟨true,2221⟩,⟨true,1964⟩⟩,
        ⟨⟨false,129⟩,⟨false,372⟩⟩, ⟨⟨true,161⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩,
        ⟨⟨true,144⟩,⟨false,96⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,3244891033992⟩,⟨false,3245578941525⟩⟩, [
        ⟨⟨false,3235397245167⟩,⟨false,3236093628352⟩⟩,
        ⟨⟨true,205409683711⟩,⟨true,205137651243⟩⟩,
        ⟨⟨false,18917973271⟩,⟨false,18954288837⟩⟩, ⟨⟨true,1737962143⟩,⟨true,1733321566⟩⟩,
        ⟨⟨false,171308760⟩,⟨false,171890892⟩⟩, ⟨⟨true,17225376⟩,⟨true,17152968⟩⟩,
        ⟨⟨false,1764999⟩,⟨false,1774130⟩⟩, ⟨⟨true,185038⟩,⟨true,183690⟩⟩,
        ⟨⟨false,19295⟩,⟨false,19695⟩⟩, ⟨⟨true,2227⟩,⟨true,1921⟩⟩,
        ⟨⟨false,112⟩,⟨false,402⟩⟩, ⟨⟨true,177⟩,⟨false,112⟩⟩], [
        ⟨⟨false,3244891033992⟩,⟨false,3245578941525⟩⟩,
        ⟨⟨true,206279674526⟩,⟨true,206007606278⟩⟩,
        ⟨⟨false,19003955661⟩,⟨false,19040349306⟩⟩, ⟨⟨true,1746587461⟩,⟨true,1741931589⟩⟩,
        ⟨⟨false,172194795⟩,⟨false,172779281⟩⟩, ⟨⟨true,17317987⟩,⟨true,17245248⟩⟩,
        ⟨⟨false,1774742⟩,⟨false,1783918⟩⟩, ⟨⟨true,186085⟩,⟨true,184725⟩⟩,
        ⟨⟨false,19408⟩,⟨false,19807⟩⟩, ⟨⟨true,2237⟩,⟨true,1932⟩⟩,
        ⟨⟨false,113⟩,⟨false,404⟩⟩, ⟨⟨true,177⟩,⟨false,112⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩,
        ⟨⟨true,160⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,3323104566222⟩,⟨false,3323813259639⟩⟩, [
        ⟨⟨false,3313404890150⟩,⟨false,3314122377173⟩⟩,
        ⟨⟨true,199790250659⟩,⟨true,199512177743⟩⟩,
        ⟨⟨false,19328463347⟩,⟨false,19365568194⟩⟩, ⟨⟨true,1707561388⟩,⟨true,1702839690⟩⟩,
        ⟨⟨false,173589993⟩,⟨false,174180335⟩⟩, ⟨⟨true,17052054⟩,⟨true,16978808⟩⟩,
        ⟨⟨false,1778308⟩,⟨false,1787552⟩⟩, ⟨⟨true,184022⟩,⟨true,182624⟩⟩,
        ⟨⟨false,19354⟩,⟨false,19802⟩⟩, ⟨⟨true,2242⟩,⟨true,1888⟩⟩, ⟨⟨false,96⟩,⟨false,434⟩⟩,
        ⟨⟨true,193⟩,⟨false,144⟩⟩], [
        ⟨⟨false,3323104566222⟩,⟨false,3323813259639⟩⟩,
        ⟨⟨true,200644994383⟩,⟨true,200366895104⟩⟩,
        ⟨⟨false,19415590071⟩,⟨false,19452773004⟩⟩, ⟨⟨true,1716099740⟩,⟨true,1711362680⟩⟩,
        ⟨⟨false,174482713⟩,⟨false,175075423⟩⟩, ⟨⟨true,17144146⟩,⟨true,17070566⟩⟩,
        ⟨⟨false,1788089⟩,⟨false,1797381⟩⟩, ⟨⟨true,185068⟩,⟨true,183656⟩⟩,
        ⟨⟨false,19467⟩,⟨false,19914⟩⟩, ⟨⟨true,2252⟩,⟨true,1899⟩⟩, ⟨⟨false,97⟩,⟨false,436⟩⟩,
        ⟨⟨true,193⟩,⟨false,144⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩, ⟨⟨true,176⟩,⟨false,160⟩⟩,
        ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,3367866165845⟩,⟨false,3368590542154⟩⟩, [
        ⟨⟨false,3357932569938⟩,⟨false,3358665967530⟩⟩,
        ⟨⟨true,195250937478⟩,⟨true,194968953347⟩⟩,
        ⟨⟨false,19794468491⟩,⟨false,19832271258⟩⟩, ⟨⟨true,1659382171⟩,⟨true,1654560392⟩⟩,
        ⟨⟨false,178605955⟩,⟨false,179209452⟩⟩, ⟨⟨true,16526319⟩,⟨true,16451315⟩⟩,
        ⟨⟨false,1833765⟩,⟨false,1843258⟩⟩, ⟨⟨true,178154⟩,⟨true,176683⟩⟩,
        ⟨⟨false,19960⟩,⟨false,20460⟩⟩, ⟨⟨true,2198⟩,⟨true,1795⟩⟩, ⟨⟨false,81⟩,⟨false,467⟩⟩,
        ⟨⟨true,209⟩,⟨false,176⟩⟩], [
        ⟨⟨false,3367866165845⟩,⟨false,3368590542154⟩⟩,
        ⟨⟨true,196081497095⟩,⟨true,195799493684⟩⟩,
        ⟨⟨false,19884113122⟩,⟨false,19921994618⟩⟩, ⟨⟨true,1667656570⟩,⟨true,1662819241⟩⟩,
        ⟨⟨false,179526526⟩,⟨false,180132425⟩⟩, ⟨⟨true,16615455⟩,⟨true,16540112⟩⟩,
        ⟨⟨false,1843860⟩,⟨false,1853406⟩⟩, ⟨⟨true,179167⟩,⟨true,177680⟩⟩,
        ⟨⟨false,20077⟩,⟨false,20574⟩⟩, ⟨⟨true,2207⟩,⟨true,1805⟩⟩, ⟨⟨false,82⟩,⟨false,469⟩⟩,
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
    ⟨true, ⟨⟨false,3208919833077⟩,⟨false,3210299683765⟩⟩, [
        ⟨⟨false,3190817504138⟩,⟨false,3192203670607⟩⟩,
        ⟨⟨true,338552051527⟩,⟨true,338187253981⟩⟩,
        ⟨⟨false,36061803998⟩,⟨false,36125536890⟩⟩, ⟨⟨true,3877605997⟩,⟨true,3867934206⟩⟩,
        ⟨⟨false,417201511⟩,⟨false,418569322⟩⟩, ⟨⟨true,45426556⟩,⟨true,45240963⟩⟩,
        ⟨⟨false,4930753⟩,⟨false,4955297⟩⟩, ⟨⟨true,543164⟩,⟨true,539952⟩⟩,
        ⟨⟨false,59379⟩,⟨false,59823⟩⟩, ⟨⟨true,6632⟩,⟨true,6543⟩⟩,
        ⟨⟨false,703⟩,⟨false,759⟩⟩, ⟨⟨true,105⟩,⟨true,56⟩⟩], [
        ⟨⟨false,3208919833077⟩,⟨false,3210299683765⟩⟩,
        ⟨⟨true,340494486743⟩,⟨true,340128943209⟩⟩,
        ⟨⟨false,36271244243⟩,⟨false,36335220011⟩⟩, ⟨⟨true,3900363153⟩,⟨true,3890646432⟩⟩,
        ⟨⟨false,419676974⟩,⟨false,421051813⟩⟩, ⟨⟨true,45698670⟩,⟨true,45512054⟩⟩,
        ⟨⟨false,4960575⟩,⟨false,4985260⟩⟩, ⟨⟨true,546475⟩,⟨true,543245⟩⟩,
        ⟨⟨false,59745⟩,⟨false,60188⟩⟩, ⟨⟨true,6670⟩,⟨true,6584⟩⟩,
        ⟨⟨false,707⟩,⟨false,764⟩⟩, ⟨⟨true,106⟩,⟨true,57⟩⟩, ⟨⟨true,13⟩,⟨false,37⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,4877134282871⟩,⟨false,4879112829339⟩⟩, [
        ⟨⟨false,4854045090984⟩,⟨false,4856033243890⟩⟩,
        ⟨⟨true,466565761772⟩,⟨true,466040233902⟩⟩,
        ⟨⟨false,46005561943⟩,⟨false,46091490663⟩⟩, ⟨⟨true,4662105379⟩,⟨true,4649863988⟩⟩,
        ⟨⟨false,479320610⟩,⟨false,480962992⟩⟩, ⟨⟨true,50436226⟩,⟨true,50222536⟩⟩,
        ⟨⟨false,5333671⟩,⟨false,5361045⟩⟩, ⟨⟨true,576298⟩,⟨true,572781⟩⟩,
        ⟨⟨false,62059⟩,⟨false,62565⟩⟩, ⟨⟨true,6884⟩,⟨true,6742⟩⟩,
        ⟨⟨false,700⟩,⟨false,804⟩⟩, ⟨⟨true,137⟩,⟨true,40⟩⟩], [
        ⟨⟨false,4877134282871⟩,⟨false,4879112829339⟩⟩,
        ⟨⟨true,468900507693⟩,⟨true,468374076762⟩⟩,
        ⟨⟨false,46246157057⟩,⟨false,46332376426⟩⟩, ⟨⟨true,4687367889⟩,⟨true,4675074728⟩⟩,
        ⟨⟨false,481998173⟩,⟨false,483648392⟩⟩, ⟨⟨true,50724903⟩,⟨true,50510104⟩⟩,
        ⟨⟨false,5364846⟩,⟨false,5392367⟩⟩, ⟨⟨true,579723⟩,⟨true,576188⟩⟩,
        ⟨⟨false,62431⟩,⟨false,62939⟩⟩, ⟨⟨true,6922⟩,⟨true,6785⟩⟩,
        ⟨⟨false,704⟩,⟨false,809⟩⟩, ⟨⟨true,138⟩,⟨true,41⟩⟩, ⟨⟨true,29⟩,⟨false,69⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,5715995368500⟩,⟨false,5718215931220⟩⟩, [
        ⟨⟨false,5691929439305⟩,⟨false,5694160784531⟩⟩,
        ⟨⟨true,506414222407⟩,⟨true,505818968979⟩⟩,
        ⟨⟨false,47953293354⟩,⟨false,48045825988⟩⟩, ⟨⟨true,4760581996⟩,⟨true,4747831637⟩⟩,
        ⟨⟨false,484362118⟩,⟨false,486040675⟩⟩, ⟨⟨true,50703158⟩,⟨true,50486972⟩⟩,
        ⟨⟨false,5347749⟩,⟨false,5375321⟩⟩, ⟨⟨true,577091⟩,⟨true,573521⟩⟩,
        ⟨⟨false,62079⟩,⟨false,62633⟩⟩, ⟨⟨true,6916⟩,⟨true,6726⟩⟩,
        ⟨⟨false,684⟩,⟨false,836⟩⟩, ⟨⟨true,169⟩,⟨true,24⟩⟩], [
        ⟨⟨false,5715995368500⟩,⟨false,5718215931220⟩⟩,
        ⟨⟨true,508798128519⟩,⟨true,508201940097⟩⟩,
        ⟨⟨false,48196416696⟩,⟨false,48289246651⟩⟩, ⟨⟨true,4785977762⟩,⟨true,4773174999⟩⟩,
        ⟨⟨false,487046750⟩,⟨false,488733191⟩⟩, ⟨⟨true,50992220⟩,⟨true,50774924⟩⟩,
        ⟨⟨false,5378944⟩,⟨false,5406660⟩⟩, ⟨⟨true,580518⟩,⟨true,576929⟩⟩,
        ⟨⟨false,62451⟩,⟨false,63007⟩⟩, ⟨⟨true,6954⟩,⟨true,6769⟩⟩,
        ⟨⟨false,688⟩,⟨false,841⟩⟩, ⟨⟨true,170⟩,⟨true,25⟩⟩, ⟨⟨true,45⟩,⟨false,101⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,6124007697917⟩,⟨false,6126317561986⟩⟩, [
        ⟨⟨false,6099862030758⟩,⟨false,6102182850803⟩⟩,
        ⟨⟨true,513707719720⟩,⟨true,513082297308⟩⟩,
        ⟨⟨false,48111917682⟩,⟨false,48205758244⟩⟩, ⟨⟨true,4764433011⟩,⟨true,4751634062⟩⟩,
        ⟨⟨false,484458130⟩,⟨false,486138456⟩⟩, ⟨⟨true,50705747⟩,⟨true,50489460⟩⟩,
        ⟨⟨false,5347796⟩,⟨false,5375416⟩⟩, ⟨⟨true,577123⟩,⟨true,573505⟩⟩,
        ⟨⟨false,62063⟩,⟨false,62665⟩⟩, ⟨⟨true,6948⟩,⟨true,6710⟩⟩,
        ⟨⟨false,668⟩,⟨false,868⟩⟩, ⟨⟨true,201⟩,⟨true,8⟩⟩], [
        ⟨⟨false,6124007697917⟩,⟨false,6126317561986⟩⟩,
        ⟨⟨true,516093542169⟩,⟨true,515467179417⟩⟩,
        ⟨⟨false,48355089284⟩,⟨false,48449227555⟩⟩, ⟨⟨true,4789830055⟩,⟨true,4776978684⟩⟩,
        ⟨⟨false,487142795⟩,⟨false,488831006⟩⟩, ⟨⟨true,50994810⟩,⟨true,50777414⟩⟩,
        ⟨⟨false,5378991⟩,⟨false,5406755⟩⟩, ⟨⟨true,580550⟩,⟨true,576913⟩⟩,
        ⟨⟨false,62435⟩,⟨false,63039⟩⟩, ⟨⟨true,6986⟩,⟨true,6753⟩⟩,
        ⟨⟨false,672⟩,⟨false,873⟩⟩, ⟨⟨true,202⟩,⟨true,9⟩⟩, ⟨⟨true,61⟩,⟨false,133⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,6315956395473⟩,⟨false,6318309485323⟩⟩, [
        ⟨⟨false,6291789589025⟩,⟨false,6294153741980⟩⟩,
        ⟨⟨true,511391693633⟩,⟨true,510752995584⟩⟩,
        ⟨⟨false,48153921430⟩,⟨false,48248087457⟩⟩, ⟨⟨true,4763554899⟩,⟨true,4750745787⟩⟩,
        ⟨⟨false,484477950⟩,⟨false,486158636⟩⟩, ⟨⟨true,50705298⟩,⟨true,50488957⟩⟩,
        ⟨⟨false,5347788⟩,⟨false,5375456⟩⟩, ⟨⟨true,577140⟩,⟨true,573474⟩⟩,
        ⟨⟨false,62047⟩,⟨false,62697⟩⟩, ⟨⟨true,6965⟩,⟨true,6679⟩⟩,
        ⟨⟨false,652⟩,⟨false,900⟩⟩, ⟨⟨true,218⟩,⟨false,23⟩⟩], [
        ⟨⟨false,6315956395473⟩,⟨false,6318309485323⟩⟩,
        ⟨⟨true,513777073156⟩,⟨true,513137437316⟩⟩,
        ⟨⟨false,48397103031⟩,⟨false,48491566774⟩⟩, ⟨⟨true,4788951704⟩,⟨true,4776090171⟩⟩,
        ⟨⟨false,487162621⟩,⟨false,488851192⟩⟩, ⟨⟨true,50994360⟩,⟨true,50776911⟩⟩,
        ⟨⟨false,5378983⟩,⟨false,5406795⟩⟩, ⟨⟨true,580567⟩,⟨true,576882⟩⟩,
        ⟨⟨false,62419⟩,⟨false,63071⟩⟩, ⟨⟨true,7003⟩,⟨true,6722⟩⟩,
        ⟨⟨false,656⟩,⟨false,905⟩⟩, ⟨⟨true,219⟩,⟨false,22⟩⟩, ⟨⟨true,77⟩,⟨false,165⟩⟩,
        ⟨⟨true,145⟩,⟨false,95⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,6403297924278⟩,⟨false,6405679805062⟩⟩, [
        ⟨⟨false,6379049615537⟩,⟨false,6381442772615⟩⟩,
        ⟨⟨true,507702343857⟩,⟨true,507057618826⟩⟩,
        ⟨⟨false,48316388498⟩,⟨false,48411026711⟩⟩, ⟨⟨true,4756121461⟩,⟨true,4743282347⟩⟩,
        ⟨⟨false,484829841⟩,⟨false,486512536⟩⟩, ⟨⟨true,50688150⟩,⟨true,50471648⟩⟩,
        ⟨⟨false,5348625⟩,⟨false,5376346⟩⟩, ⟨⟨true,577120⟩,⟨true,573405⟩⟩,
        ⟨⟨false,62031⟩,⟨false,62729⟩⟩, ⟨⟨true,6981⟩,⟨true,6647⟩⟩,
        ⟨⟨false,636⟩,⟨false,932⟩⟩, ⟨⟨true,234⟩,⟨false,55⟩⟩], [
        ⟨⟨false,6403297924278⟩,⟨false,6405679805062⟩⟩,
        ⟨⟨true,510083994767⟩,⟨true,509438336432⟩⟩,
        ⟨⟨false,48559746697⟩,⟨false,48654682537⟩⟩, ⟨⟨true,4781509654⟩,⟨true,4768618103⟩⟩,
        ⟨⟨false,487514941⟩,⟨false,489205527⟩⟩, ⟨⟨true,50977192⟩,⟨true,50759583⟩⟩,
        ⟨⟨false,5379820⟩,⟨false,5407685⟩⟩, ⟨⟨true,580547⟩,⟨true,576813⟩⟩,
        ⟨⟨false,62403⟩,⟨false,63103⟩⟩, ⟨⟨true,7019⟩,⟨true,6690⟩⟩,
        ⟨⟨false,640⟩,⟨false,937⟩⟩, ⟨⟨true,235⟩,⟨false,54⟩⟩, ⟨⟨true,93⟩,⟨false,197⟩⟩,
        ⟨⟨true,161⟩,⟨false,127⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,6441739477999⟩,⟨false,6444138119254⟩⟩, [
        ⟨⟨false,6417387955668⟩,⟨false,6419798020032⟩⟩,
        ⟨⟨true,504913058943⟩,⟨true,504265478684⟩⟩,
        ⟨⟨false,48522182599⟩,⟨false,48617207754⟩⟩, ⟨⟨true,4740722593⟩,⟨true,4727842875⟩⟩,
        ⟨⟨false,485998005⟩,⟨false,487684610⟩⟩, ⟨⟨true,50598382⟩,⟨true,50381467⟩⟩,
        ⟨⟨false,5355590⟩,⟨false,5383393⟩⟩, ⟨⟨true,576593⟩,⟨true,572826⟩⟩,
        ⟨⟨false,62050⟩,⟨false,62796⟩⟩, ⟨⟨true,6997⟩,⟨true,6615⟩⟩,
        ⟨⟨false,620⟩,⟨false,964⟩⟩, ⟨⟨true,250⟩,⟨false,87⟩⟩], [
        ⟨⟨false,6441739477999⟩,⟨false,6444138119254⟩⟩,
        ⟨⟨true,507286986900⟩,⟨true,506638477565⟩⟩,
        ⟨⟨false,48766126677⟩,⟨false,48861449574⟩⟩, ⟨⟨true,4766065750⟩,⟨true,4753133553⟩⟩,
        ⟨⟨false,488686606⟩,⟨false,490381115⟩⟩, ⟨⟨true,50887149⟩,⟨true,50669125⟩⟩,
        ⟨⟨false,5386809⟩,⟨false,5414752⟩⟩, ⟨⟨true,580017⟩,⟨true,576233⟩⟩,
        ⟨⟨false,62422⟩,⟨false,63170⟩⟩, ⟨⟨true,7035⟩,⟨true,6658⟩⟩,
        ⟨⟨false,624⟩,⟨false,969⟩⟩, ⟨⟨true,251⟩,⟨false,86⟩⟩, ⟨⟨true,109⟩,⟨false,229⟩⟩,
        ⟨⟨true,177⟩,⟨false,159⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,6458104835373⟩,⟨false,6460512384060⟩⟩, [
        ⟨⟨false,6433665205432⟩,⟨false,6436084248849⟩⟩,
        ⟨⟨true,503228698625⟩,⟨true,502579550799⟩⟩,
        ⟨⟨false,48697710756⟩,⟨false,48792990074⟩⟩, ⟨⟨true,4722300352⟩,⟨true,4709382944⟩⟩,
        ⟨⟨false,487945315⟩,⟨false,489636991⟩⟩, ⟨⟨true,50391099⟩,⟨true,50173516⟩⟩,
        ⟨⟨false,5377789⟩,⟨false,5405714⟩⟩, ⟨⟨true,574219⟩,⟨true,570394⟩⟩,
        ⟨⟨false,62286⟩,⟨false,63081⟩⟩, ⟨⟨true,6993⟩,⟨true,6563⟩⟩,
        ⟨⟨false,604⟩,⟨false,996⟩⟩, ⟨⟨true,266⟩,⟨false,119⟩⟩], [
        ⟨⟨false,6458104835373⟩,⟨false,6460512384060⟩⟩,
        ⟨⟨true,505593378527⟩,⟨true,504943304653⟩⟩,
        ⟨⟨false,48942632363⟩,⟨false,49038209790⟩⟩, ⟨⟨true,4747539447⟩,⟨true,4734569467⟩⟩,
        ⟨⟨false,490645071⟩,⟨false,492344666⟩⟩, ⟨⟨true,50678663⟩,⟨true,50459968⟩⟩,
        ⟨⟨false,5409135⟩,⟨false,5437207⟩⟩, ⟨⟨true,577630⟩,⟨true,573785⟩⟩,
        ⟨⟨false,62659⟩,⟨false,63457⟩⟩, ⟨⟨true,7031⟩,⟨true,6606⟩⟩,
        ⟨⟨false,608⟩,⟨false,1001⟩⟩, ⟨⟨true,267⟩,⟨false,118⟩⟩, ⟨⟨true,125⟩,⟨false,261⟩⟩,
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
        (hz : (⟨⟨false,919783765544⟩,⟨false,930355992734⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 2 bands d0 d1 θ :=
    enclose (p := 2) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,919783765544⟩,⟨false,930355992734⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA112) (ab := accB112)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z95B1
