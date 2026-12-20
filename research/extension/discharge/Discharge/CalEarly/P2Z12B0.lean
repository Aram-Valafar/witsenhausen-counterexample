import Discharge.CalEarly.P2Z12D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z12B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P2Z12D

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

private def midA : Iv := ⟨⟨false,14587047763846⟩,⟨false,14589127822175⟩⟩
private def halfA : Iv := ⟨⟨false,3794307599149⟩,⟨false,3794355754796⟩⟩
private def midB : Iv := ⟨⟨false,22387240833687⟩,⟨false,22389437336022⟩⟩
private def halfB : Iv := ⟨⟨false,4005885470687⟩,⟨false,4005953759058⟩⟩
private def midDiff : Iv := ⟨⟨true,7800309513851⟩,⟨true,7800193069839⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3884789438790⟩,⟨true,3884729985787⟩⟩,
    ⟨⟨false,129383807183⟩,⟨false,129384241981⟩⟩, ⟨⟨false,813763269⟩,⟨false,813861410⟩⟩,
    ⟨⟨true,15767982⟩,⟨true,15766945⟩⟩, ⟨⟨true,770402⟩,⟨true,770333⟩⟩,
    ⟨⟨false,15075⟩,⟨false,15081⟩⟩, ⟨⟨false,810⟩,⟨false,814⟩⟩, ⟨⟨true,10⟩,⟨true,8⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3884727023542⟩,⟨false,3884792433586⟩⟩,
    ⟨⟨false,131913977915⟩,⟨false,131914979283⟩⟩, ⟨⟨false,1166487270⟩,⟨false,1166585201⟩⟩,
    ⟨⟨true,13630224⟩,⟨true,13630079⟩⟩, ⟨⟨true,1035224⟩,⟨true,1035126⟩⟩,
    ⟨⟨false,10999⟩,⟨false,11004⟩⟩, ⟨⟨false,1334⟩,⟨false,1338⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1141720284949⟩,⟨false,1142042794898⟩⟩, [
        ⟨⟨false,1135595010366⟩,⟨false,1135921130504⟩⟩,
        ⟨⟨true,117454402371⟩,⟨true,117351117894⟩⟩,
        ⟨⟨false,12203963299⟩,⟨false,12222485707⟩⟩, ⟨⟨true,1279793290⟩,⟨true,1276983989⟩⟩,
        ⟨⟨false,134414399⟩,⟨false,134807833⟩⟩, ⟨⟨true,14281629⟩,⟨true,14228970⟩⟩,
        ⟨⟨false,1514422⟩,⟨false,1521291⟩⟩, ⟨⟨true,162902⟩,⟨true,161999⟩⟩,
        ⟨⟨false,17401⟩,⟨false,17541⟩⟩, ⟨⟨true,1916⟩,⟨true,1858⟩⟩,
        ⟨⟨false,179⟩,⟨false,228⟩⟩, ⟨⟨true,47⟩,⟨false,2⟩⟩], [
        ⟨⟨false,1141720284949⟩,⟨false,1142042794898⟩⟩,
        ⟨⟨true,118095412878⟩,⟨true,117992066108⟩⟩,
        ⟨⟨false,12271431042⟩,⟨false,12290009185⟩⟩, ⟨⟨true,1286946984⟩,⟨true,1284126272⟩⟩,
        ⟨⟨false,135174600⟩,⟨false,135569868⟩⟩, ⟨⟨true,14363226⟩,⟨true,14310296⟩⟩,
        ⟨⟨false,1523163⟩,⟨false,1530074⟩⟩, ⟨⟨true,163850⟩,⟨true,162941⟩⟩,
        ⟨⟨false,17502⟩,⟨false,17644⟩⟩, ⟨⟨true,1927⟩,⟨true,1871⟩⟩,
        ⟨⟨false,180⟩,⟨false,230⟩⟩, ⟨⟨true,47⟩,⟨false,2⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1932236638657⟩,⟨false,1932732089392⟩⟩, [
        ⟨⟨false,1923886219622⟩,⟨false,1924387367304⟩⟩,
        ⟨⟨true,176297013979⟩,⟨true,176131979513⟩⟩,
        ⟨⟨false,16641256517⟩,⟨false,16668474952⟩⟩, ⟨⟨true,1619684853⟩,⟨true,1615876346⟩⟩,
        ⟨⟨false,160581016⟩,⟨false,161079561⟩⟩, ⟨⟨true,16333105⟩,⟨true,16269877⟩⟩,
        ⟨⟨false,1675077⟩,⟨false,1683001⟩⟩, ⟨⟨true,175772⟩,⟨true,174739⟩⟩,
        ⟨⟨false,18399⟩,⟨false,18593⟩⟩, ⟨⟨true,2024⟩,⟨true,1916⟩⟩,
        ⟨⟨false,165⟩,⟨false,262⟩⟩, ⟨⟨true,79⟩,⟨false,18⟩⟩], [
        ⟨⟨false,1932236638657⟩,⟨false,1932732089392⟩⟩,
        ⟨⟨true,177107982028⟩,⟨true,176942874008⟩⟩,
        ⟨⟨false,16721846505⟩,⟨false,16749135667⟩⟩, ⟨⟨true,1627864414⟩,⟨true,1624042151⟩⟩,
        ⟨⟨false,161421795⟩,⟨false,161922457⟩⟩, ⟨⟨true,16421134⟩,⟨true,16357602⟩⟩,
        ⟨⟨false,1684329⟩,⟨false,1692301⟩⟩, ⟨⟨true,176761⟩,⟨true,175722⟩⟩,
        ⟨⟨false,18504⟩,⟨false,18702⟩⟩, ⟨⟨true,2035⟩,⟨true,1929⟩⟩,
        ⟨⟨false,166⟩,⟨false,264⟩⟩, ⟨⟨true,79⟩,⟨false,18⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2463565809908⟩,⟨false,2464143960722⟩⟩, [
        ⟨⟨false,2454643462873⟩,⟨false,2455228210439⟩⟩,
        ⟨⟨true,200536098619⟩,⟨true,200334152992⟩⟩,
        ⟨⟨false,17781770078⟩,⟨false,17812493105⟩⟩, ⟨⟨true,1675277115⟩,⟨true,1671203698⟩⟩,
        ⟨⟨false,163332558⟩,⟨false,163849486⟩⟩, ⟨⟨true,16474075⟩,⟨true,16409595⟩⟩,
        ⟨⟨false,1682279⟩,⟨false,1690319⟩⟩, ⟨⟨true,176179⟩,⟨true,175095⟩⟩,
        ⟨⟨false,18398⟩,⟨false,18641⟩⟩, ⟨⟨true,2056⟩,⟨true,1900⟩⟩,
        ⟨⟨false,149⟩,⟨false,294⟩⟩, ⟨⟨true,111⟩,⟨false,34⟩⟩], [
        ⟨⟨false,2463565809908⟩,⟨false,2464143960722⟩⟩,
        ⟨⟨true,201374817123⟩,⟨true,201172791865⟩⟩,
        ⟨⟨false,17863739862⟩,⟨false,17894536569⟩⟩, ⟨⟨true,1683527041⟩,⟨true,1679439573⟩⟩,
        ⟨⟨false,164176960⟩,⟨false,164696026⟩⟩, ⟨⟨true,16562293⟩,⟨true,16497511⟩⟩,
        ⟨⟨false,1691541⟩,⟨false,1699629⟩⟩, ⟨⟨true,177168⟩,⟨true,176079⟩⟩,
        ⟨⟨false,18504⟩,⟨false,18750⟩⟩, ⟨⟨true,2067⟩,⟨true,1913⟩⟩,
        ⟨⟨false,150⟩,⟨false,296⟩⟩, ⟨⟨true,111⟩,⟨false,34⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2810237265953⟩,⟨false,2810847695890⟩⟩, [
        ⟨⟨false,2801255567773⟩,⟨false,2801872758964⟩⟩,
        ⟨⟨true,206256337113⟩,⟨true,206032044684⟩⟩,
        ⟨⟨false,17899825645⟩,⟨false,17931479972⟩⟩, ⟨⟨true,1678020408⟩,⟨true,1673913818⟩⟩,
        ⟨⟨false,163398383⟩,⟨false,163916485⟩⟩, ⟨⟨true,16475793⟩,⟨true,16411236⟩⟩,
        ⟨⟨false,1682302⟩,⟨false,1690390⟩⟩, ⟨⟨true,176211⟩,⟨true,175079⟩⟩,
        ⟨⟨false,18382⟩,⟨false,18673⟩⟩, ⟨⟨true,2088⟩,⟨true,1884⟩⟩,
        ⟨⟨false,133⟩,⟨false,326⟩⟩, ⟨⟨true,143⟩,⟨false,50⟩⟩], [
        ⟨⟨false,2810237265953⟩,⟨false,2810847695890⟩⟩,
        ⟨⟨true,207096420653⟩,⟨true,206872045631⟩⟩,
        ⟨⟨false,17981828517⟩,⟨false,18013556771⟩⟩, ⟨⟨true,1686271177⟩,⟨true,1682150528⟩⟩,
        ⟨⟨false,164242806⟩,⟨false,164763047⟩⟩, ⟨⟨true,16564012⟩,⟨true,16499154⟩⟩,
        ⟨⟨false,1691564⟩,⟨false,1699700⟩⟩, ⟨⟨true,177200⟩,⟨true,176063⟩⟩,
        ⟨⟨false,18488⟩,⟨false,18782⟩⟩, ⟨⟨true,2099⟩,⟨true,1897⟩⟩,
        ⟨⟨false,134⟩,⟨false,328⟩⟩, ⟨⟨true,143⟩,⟨false,50⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,3029800605683⟩,⟨false,3030432299683⟩⟩, [
        ⟨⟨false,3020792798028⟩,⟨false,3021431370751⟩⟩,
        ⟨⟨true,203436036452⟩,⟨true,203197862834⟩⟩,
        ⟨⟨false,17951724605⟩,⟨false,17983771610⟩⟩, ⟨⟨true,1676929741⟩,⟨true,1672810512⟩⟩,
        ⟨⟨false,163422995⟩,⟨false,163941545⟩⟩, ⟨⟨true,16475230⟩,⟨true,16410617⟩⟩,
        ⟨⟨false,1682297⟩,⟨false,1690433⟩⟩, ⟨⟨true,176227⟩,⟨true,175047⟩⟩,
        ⟨⟨false,18366⟩,⟨false,18705⟩⟩, ⟨⟨true,2104⟩,⟨true,1852⟩⟩,
        ⟨⟨false,117⟩,⟨false,358⟩⟩, ⟨⟨true,159⟩,⟨false,82⟩⟩], [
        ⟨⟨false,3029800605683⟩,⟨false,3030432299683⟩⟩,
        ⟨⟨true,204275569787⟩,⟨true,204037316864⟩⟩,
        ⟨⟨false,18033739864⟩,⟨false,18065860860⟩⟩, ⟨⟨true,1685180217⟩,⟨true,1681046927⟩⟩,
        ⟨⟨false,164267426⟩,⟨false,164788114⟩⟩, ⟨⟨true,16563449⟩,⟨true,16498535⟩⟩,
        ⟨⟨false,1691559⟩,⟨false,1699743⟩⟩, ⟨⟨true,177216⟩,⟨true,176031⟩⟩,
        ⟨⟨false,18472⟩,⟨false,18814⟩⟩, ⟨⟨true,2115⟩,⟨true,1865⟩⟩,
        ⟨⟨false,118⟩,⟨false,360⟩⟩, ⟨⟨true,159⟩,⟨false,82⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩,
        ⟨⟨true,144⟩,⟨false,96⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,3164785881398⟩,⟨false,3165441621559⟩⟩, [
        ⟨⟨false,3155651705163⟩,⟨false,3156314631010⟩⟩,
        ⟨⟨true,197720908999⟩,⟨true,197473851707⟩⟩,
        ⟨⟨false,18203681106⟩,⟨false,18236402915⟩⟩, ⟨⟨true,1665413124⟩,⟨true,1661247152⟩⟩,
        ⟨⟨false,163966510⟩,⟨false,164488215⟩⟩, ⟨⟨true,16448878⟩,⟨true,16384030⟩⟩,
        ⟨⟨false,1683585⟩,⟨false,1691777⟩⟩, ⟨⟨true,176185⟩,⟨true,174957⟩⟩,
        ⟨⟨false,18350⟩,⟨false,18737⟩⟩, ⟨⟨true,2120⟩,⟨true,1820⟩⟩,
        ⟨⟨false,101⟩,⟨false,390⟩⟩, ⟨⟨true,175⟩,⟨false,114⟩⟩], [
        ⟨⟨false,3164785881398⟩,⟨false,3165441621559⟩⟩,
        ⟨⟨true,198554664964⟩,⟨true,198307536520⟩⟩,
        ⟨⟨false,18285969154⟩,⟨false,18318764794⟩⟩, ⟨⟨true,1673650377⟩,⟨true,1669470307⟩⟩,
        ⟨⟨false,164811597⟩,⟨false,165335442⟩⟩, ⟨⟨true,16537064⟩,⟨true,16471915⟩⟩,
        ⟨⟨false,1692848⟩,⟨false,1701088⟩⟩, ⟨⟨true,177174⟩,⟨true,175941⟩⟩,
        ⟨⟨false,18456⟩,⟨false,18846⟩⟩, ⟨⟨true,2131⟩,⟨true,1833⟩⟩,
        ⟨⟨false,102⟩,⟨false,392⟩⟩, ⟨⟨true,175⟩,⟨false,114⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩,
        ⟨⟨true,160⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,3245344923505⟩,⟨false,3246021672903⟩⟩, [
        ⟨⟨false,3235998424343⟩,⟨false,3236682657138⟩⟩,
        ⟨⟨true,191928903181⟩,⟨true,191676036555⟩⟩,
        ⟨⟨false,18627062429⟩,⟨false,18660537008⟩⟩, ⟨⟨true,1634037802⟩,⟨true,1629794765⟩⟩,
        ⟨⟨false,166322256⟩,⟨false,166851797⟩⟩, ⟨⟨true,16269799⟩,⟨true,16204146⟩⟩,
        ⟨⟨false,1697343⟩,⟨false,1705646⟩⟩, ⟨⟨true,175137⟩,⟨true,173855⟩⟩,
        ⟨⟨false,18410⟩,⟨false,18845⟩⟩, ⟨⟨true,2135⟩,⟨true,1787⟩⟩, ⟨⟨false,85⟩,⟨false,422⟩⟩,
        ⟨⟨true,191⟩,⟨false,146⟩⟩], [
        ⟨⟨false,3245344923505⟩,⟨false,3246021672903⟩⟩,
        ⟨⟨true,192746925423⟩,⟨true,192493996344⟩⟩,
        ⟨⟨false,18710532039⟩,⟨false,18744080444⟩⟩, ⟨⟨true,1642185211⟩,⟨true,1637928013⟩⟩,
        ⟨⟨false,167174252⟩,⟨false,167705951⟩⟩, ⟨⟨true,16357448⟩,⟨true,16291490⟩⟩,
        ⟨⟨false,1706650⟩,⟨false,1714998⟩⟩, ⟨⟨true,176123⟩,⟨true,174836⟩⟩,
        ⟨⟨false,18516⟩,⟨false,18955⟩⟩, ⟨⟨true,2146⟩,⟨true,1800⟩⟩, ⟨⟨false,86⟩,⟨false,424⟩⟩,
        ⟨⟨true,191⟩,⟨false,146⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩, ⟨⟨true,176⟩,⟨false,160⟩⟩,
        ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,3292015532324⟩,⟨false,3292708374253⟩⟩, [
        ⟨⟨false,3282425049630⟩,⟨false,3283125588339⟩⟩,
        ⟨⟨true,187194897384⟩,⟨true,186938191297⟩⟩,
        ⟨⟨false,19113164333⟩,⟨false,19147317390⟩⟩, ⟨⟨true,1583770192⟩,⟨true,1579430444⟩⟩,
        ⟨⟨false,171556652⟩,⟨false,172098871⟩⟩, ⟨⟨true,15721074⟩,⟨true,15653722⟩⟩,
        ⟨⟨false,1755233⟩,⟨false,1763782⟩⟩, ⟨⟨true,169011⟩,⟨true,167656⟩⟩,
        ⟨⟨false,19044⟩,⟨false,19530⟩⟩, ⟨⟨true,2088⟩,⟨true,1692⟩⟩, ⟨⟨false,70⟩,⟨false,455⟩⟩,
        ⟨⟨true,207⟩,⟨false,178⟩⟩], [
        ⟨⟨false,3292015532324⟩,⟨false,3292708374253⟩⟩,
        ⟨⟨true,187987689831⟩,⟨true,187730927286⟩⟩,
        ⟨⟨false,19199261250⟩,⟨false,19233488781⟩⟩, ⟨⟨true,1591642133⟩,⟨true,1587288040⟩⟩,
        ⟨⟨false,172437722⟩,⟨false,172982131⟩⟩, ⟨⟨true,15805637⟩,⟨true,15737971⟩⟩,
        ⟨⟨false,1764871⟩,⟨false,1773463⟩⟩, ⟨⟨true,169960⟩,⟨true,168601⟩⟩,
        ⟨⟨false,19155⟩,⟨false,19644⟩⟩, ⟨⟨true,2099⟩,⟨true,1704⟩⟩, ⟨⟨false,71⟩,⟨false,457⟩⟩,
        ⟨⟨true,207⟩,⟨false,178⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩, ⟨⟨true,192⟩,⟨false,192⟩⟩,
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
    ⟨true, ⟨⟨false,3053927588737⟩,⟨false,3055218388880⟩⟩, [
        ⟨⟨false,3036731892339⟩,⟨false,3038030398091⟩⟩,
        ⟨⟨true,321896400474⟩,⟨true,321538358823⟩⟩,
        ⟨⟨false,34252881472⟩,⟨false,34316020759⟩⟩, ⟨⟨true,3679949161⟩,⟨true,3670343149⟩⟩,
        ⟨⟨false,395508534⟩,⟨false,396867294⟩⟩, ⟨⟨true,43032072⟩,⟨true,42847864⟩⟩,
        ⟨⟨false,4665557⟩,⟨false,4689881⟩⟩, ⟨⟨true,513616⟩,⟨true,510435⟩⟩,
        ⟨⟨false,56082⟩,⟨false,56520⟩⟩, ⟨⟨true,6261⟩,⟨true,6170⟩⟩,
        ⟨⟨false,661⟩,⟨false,717⟩⟩, ⟨⟨true,102⟩,⟨true,53⟩⟩], [
        ⟨⟨false,3053927588737⟩,⟨false,3055218388880⟩⟩,
        ⟨⟨true,323739651771⟩,⟨true,323381008204⟩⟩,
        ⟨⟨false,34451447648⟩,⟨false,34514813951⟩⟩, ⟨⟨true,3701504792⟩,⟨true,3691855702⟩⟩,
        ⟨⟨false,397851039⟩,⟨false,399216602⟩⟩, ⟨⟨true,43289360⟩,⟨true,43104159⟩⟩,
        ⟨⟨false,4693722⟩,⟨false,4718186⟩⟩, ⟨⟨true,516745⟩,⟨true,513544⟩⟩,
        ⟨⟨false,56427⟩,⟨false,56866⟩⟩, ⟨⟨true,6298⟩,⟨true,6212⟩⟩,
        ⟨⟨false,666⟩,⟨false,722⟩⟩, ⟨⟨true,102⟩,⟨true,54⟩⟩, ⟨⟨true,13⟩,⟨false,37⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,4663406996231⟩,⟨false,4665263668939⟩⟩, [
        ⟨⟨false,4641409264607⟩,⟨false,4643277452979⟩⟩,
        ⟨⟨true,445282791926⟩,⟨true,444763620398⟩⟩,
        ⟨⟨false,43826974862⟩,⟨false,43912504260⟩⟩, ⟨⟨true,4434650570⟩,⟨true,4422451657⟩⟩,
        ⟨⟨false,455200023⟩,⟨false,456835457⟩⟩, ⟨⟨true,47842641⟩,⟨true,47630178⟩⟩,
        ⟨⟨false,5052001⟩,⟨false,5079161⟩⟩, ⟨⟨true,545382⟩,⟨true,541893⟩⟩,
        ⟨⟨false,58644⟩,⟨false,59146⟩⟩, ⟨⟨true,6500⟩,⟨true,6360⟩⟩,
        ⟨⟨false,657⟩,⟨false,762⟩⟩, ⟨⟨true,134⟩,⟨true,37⟩⟩], [
        ⟨⟨false,4663406996231⟩,⟨false,4665263668939⟩⟩,
        ⟨⟨true,447503406811⟩,⟨true,446983511001⟩⟩,
        ⟨⟨false,44055481793⟩,⟨false,44141283520⟩⟩, ⟨⟨true,4458611702⟩,⟨true,4446363050⟩⟩,
        ⟨⟨false,457736385⟩,⟨false,459379417⟩⟩, ⟨⟨true,48115802⟩,⟨true,47902268⟩⟩,
        ⟨⟨false,5081461⟩,⟨false,5108767⟩⟩, ⟨⟨true,548618⟩,⟨true,545108⟩⟩,
        ⟨⟨false,58998⟩,⟨false,59500⟩⟩, ⟨⟨true,6538⟩,⟨true,6402⟩⟩,
        ⟨⟨false,662⟩,⟨false,767⟩⟩, ⟨⟨true,134⟩,⟨true,38⟩⟩, ⟨⟨true,29⟩,⟨false,69⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,5484020393169⟩,⟨false,5486107854620⟩⟩, [
        ⟨⟨false,5461068970378⟩,⟨false,5463169294189⟩⟩,
        ⟨⟨true,484226850359⟩,⟨true,483636209265⟩⟩,
        ⟨⟨false,45728389926⟩,⟨false,45820694589⟩⟩, ⟨⟨true,4530715961⟩,⟨true,4517996285⟩⟩,
        ⟨⟨false,460112314⟩,⟨false,461784634⟩⟩, ⟨⟨true,48102614⟩,⟨true,47887611⟩⟩,
        ⟨⟨false,5065693⟩,⟨false,5093053⟩⟩, ⟨⟨true,546155⟩,⟨true,542610⟩⟩,
        ⟨⟨false,58664⟩,⟨false,59214⟩⟩, ⟨⟨true,6532⟩,⟨true,6344⟩⟩,
        ⟨⟨false,641⟩,⟨false,794⟩⟩, ⟨⟨true,166⟩,⟨true,21⟩⟩], [
        ⟨⟨false,5484020393169⟩,⟨false,5486107854620⟩⟩,
        ⟨⟨true,486495412833⟩,⟨true,485904021839⟩⟩,
        ⟨⟨false,45959360724⟩,⟨false,46051944150⟩⟩, ⟨⟨true,4554806848⟩,⟨true,4542036813⟩⟩,
        ⟨⟨false,462655549⟩,⟨false,464335519⟩⟩, ⟨⟨true,48376150⟩,⟨true,48160074⟩⟩,
        ⟨⟨false,5095173⟩,⟨false,5122681⟩⟩, ⟨⟨true,549391⟩,⟨true,545827⟩⟩,
        ⟨⟨false,59018⟩,⟨false,59568⟩⟩, ⟨⟨true,6570⟩,⟨true,6386⟩⟩,
        ⟨⟨false,646⟩,⟨false,799⟩⟩, ⟨⟨true,166⟩,⟨true,22⟩⟩, ⟨⟨true,45⟩,⟨false,101⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,5888799590003⟩,⟨false,5890972712691⟩⟩, [
        ⟨⟨false,5865769170772⟩,⟨false,5867955363705⟩⟩,
        ⟨⟨true,491457338324⟩,⟨true,490835073379⟩⟩,
        ⟨⟨false,45885472535⟩,⟨false,45979134122⟩⟩, ⟨⟨true,4534529587⟩,⟨true,4521759802⟩⟩,
        ⟨⟨false,460207313⟩,⟨false,461881446⟩⟩, ⟨⟨true,48105177⟩,⟨true,47890073⟩⟩,
        ⟨⟨false,5065740⟩,⟨false,5093148⟩⟩, ⟨⟨true,546187⟩,⟨true,542594⟩⟩,
        ⟨⟨false,58648⟩,⟨false,59246⟩⟩, ⟨⟨true,6564⟩,⟨true,6328⟩⟩,
        ⟨⟨false,625⟩,⟨false,826⟩⟩, ⟨⟨true,198⟩,⟨true,5⟩⟩], [
        ⟨⟨false,5888799590003⟩,⟨false,5890972712691⟩⟩,
        ⟨⟨true,493727797803⟩,⟨true,493104778117⟩⟩,
        ⟨⟨false,46116491104⟩,⟨false,46210431835⟩⟩, ⟨⟨true,4558621736⟩,⟨true,4545801581⟩⟩,
        ⟨⟨false,462750581⟩,⟨false,464432366⟩⟩, ⟨⟨true,48378713⟩,⟨true,48162537⟩⟩,
        ⟨⟨false,5095220⟩,⟨false,5122776⟩⟩, ⟨⟨true,549423⟩,⟨true,545811⟩⟩,
        ⟨⟨false,59002⟩,⟨false,59600⟩⟩, ⟨⟨true,6602⟩,⟨true,6370⟩⟩,
        ⟨⟨false,630⟩,⟨false,831⟩⟩, ⟨⟨true,198⟩,⟨true,6⟩⟩, ⟨⟨true,61⟩,⟨false,133⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,6081955404711⟩,⟨false,6084170593084⟩⟩, [
        ⟨⟨false,6058903769486⟩,⟨false,6061132145991⟩⟩,
        ⟨⟨true,489131358274⟩,⟨true,488494885904⟩⟩,
        ⟨⟨false,45927607208⟩,⟨false,46021617711⟩⟩, ⟨⟨true,4533650445⟩,⟨true,4520869858⟩⟩,
        ⟨⟨false,460227109⟩,⟨false,461901625⟩⟩, ⟨⟨true,48104729⟩,⟨true,47889572⟩⟩,
        ⟨⟨false,5065732⟩,⟨false,5093188⟩⟩, ⟨⟨true,546204⟩,⟨true,542563⟩⟩,
        ⟨⟨false,58632⟩,⟨false,59278⟩⟩, ⟨⟨true,6581⟩,⟨true,6297⟩⟩,
        ⟨⟨false,609⟩,⟨false,858⟩⟩, ⟨⟨true,215⟩,⟨false,26⟩⟩], [
        ⟨⟨false,6081955404711⟩,⟨false,6084170593084⟩⟩,
        ⟨⟨true,491401374097⟩,⟨true,490764149645⟩⟩,
        ⟨⟨false,46158635771⟩,⟨false,46252925423⟩⟩, ⟨⟨true,4557742362⟩,⟨true,4544911398⟩⟩,
        ⟨⟨false,462770383⟩,⟨false,464452550⟩⟩, ⟨⟨true,48378265⟩,⟨true,48162036⟩⟩,
        ⟨⟨false,5095212⟩,⟨false,5122816⟩⟩, ⟨⟨true,549440⟩,⟨true,545780⟩⟩,
        ⟨⟨false,58986⟩,⟨false,59632⟩⟩, ⟨⟨true,6619⟩,⟨true,6339⟩⟩,
        ⟨⟨false,614⟩,⟨false,863⟩⟩, ⟨⟨true,215⟩,⟨false,25⟩⟩, ⟨⟨true,77⟩,⟨false,165⟩⟩,
        ⟨⟨true,145⟩,⟨false,95⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,6171122088632⟩,⟨false,6173365931395⟩⟩, [
        ⟨⟨false,6147987478750⟩,⟨false,6150244743874⟩⟩,
        ⟨⟨true,485370638035⟩,⟨true,484727603723⟩⟩,
        ⟨⟨false,46092975316⟩,⟨false,46187500653⟩⟩, ⟨⟨true,4526095313⟩,⟨true,4513281898⟩⟩,
        ⟨⟨false,460584229⟩,⟨false,462260927⟩⟩, ⟨⟨true,48087355⟩,⟨true,47872027⟩⟩,
        ⟨⟨false,5066576⟩,⟨false,5094089⟩⟩, ⟨⟨true,546182⟩,⟨true,542493⟩⟩,
        ⟨⟨false,58616⟩,⟨false,59310⟩⟩, ⟨⟨true,6597⟩,⟨true,6265⟩⟩,
        ⟨⟨false,593⟩,⟨false,890⟩⟩, ⟨⟨true,231⟩,⟨false,58⟩⟩], [
        ⟨⟨false,6171122088632⟩,⟨false,6173365931395⟩⟩,
        ⟨⟨true,487636863408⟩,⟨true,486993082015⟩⟩,
        ⟨⟨false,46324183141⟩,⟨false,46418987534⟩⟩, ⟨⟨true,4550178503⟩,⟨true,4537314698⟩⟩,
        ⟨⟨false,463127936⟩,⟨false,464812293⟩⟩, ⟨⟨true,48360870⟩,⟨true,48144471⟩⟩,
        ⟨⟨false,5096058⟩,⟨false,5123718⟩⟩, ⟨⟨true,549418⟩,⟨true,545710⟩⟩,
        ⟨⟨false,58970⟩,⟨false,59664⟩⟩, ⟨⟨true,6635⟩,⟨true,6307⟩⟩,
        ⟨⟨false,598⟩,⟨false,895⟩⟩, ⟨⟨true,231⟩,⟨false,57⟩⟩, ⟨⟨true,93⟩,⟨false,197⟩⟩,
        ⟨⟨true,161⟩,⟨false,127⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,6210944111096⟩,⟨false,6213204951529⟩⟩, [
        ⟨⟨false,6187702883648⟩,⟨false,6189977311723⟩⟩,
        ⟨⟨true,482485474013⟩,⟨true,481839301679⟩⟩,
        ⟨⟨false,46305530376⟩,⟨false,46400482185⟩⟩, ⟨⟨true,4510213791⟩,⟨true,4497355585⟩⟩,
        ⟨⟨false,461787241⟩,⟨false,463468260⟩⟩, ⟨⟨true,47995047⟩,⟨true,47779265⟩⟩,
        ⟨⟨false,5073728⟩,⟨false,5101324⟩⟩, ⟨⟨true,545643⟩,⟨true,541902⟩⟩,
        ⟨⟨false,58636⟩,⟨false,59378⟩⟩, ⟨⟨true,6613⟩,⟨true,6233⟩⟩,
        ⟨⟨false,577⟩,⟨false,922⟩⟩, ⟨⟨true,247⟩,⟨false,90⟩⟩], [
        ⟨⟨false,6210944111096⟩,⟨false,6213204951529⟩⟩,
        ⟨⟨true,484743733420⟩,⟨true,484096818878⟩⟩,
        ⟨⟨false,46537341630⟩,⟨false,46632572611⟩⟩, ⟨⟨true,4534250660⟩,⟨true,4521342032⟩⟩,
        ⟨⟨false,464334548⟩,⟨false,466023230⟩⟩, ⟨⟨true,48268280⟩,⟨true,48051422⟩⟩,
        ⟨⟨false,5103234⟩,⟨false,5130975⟩⟩, ⟨⟨true,548877⟩,⟨true,545118⟩⟩,
        ⟨⟨false,58990⟩,⟨false,59732⟩⟩, ⟨⟨true,6651⟩,⟨true,6275⟩⟩,
        ⟨⟨false,582⟩,⟨false,927⟩⟩, ⟨⟨true,247⟩,⟨false,89⟩⟩, ⟨⟨true,109⟩,⟨false,229⟩⟩,
        ⟨⟨true,177⟩,⟨false,159⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,6228149709299⟩,⟨false,6230419741558⟩⟩, [
        ⟨⟨false,6204816119944⟩,⟨false,6207099823607⟩⟩,
        ⟨⟨true,480717275977⟩,⟨true,480069389723⟩⟩,
        ⟨⟨false,46489518414⟩,⟨false,46584753436⟩⟩, ⟨⟨true,4490932491⟩,⟨true,4478032281⟩⟩,
        ⟨⟨false,463822319⟩,⟨false,465508985⟩⟩, ⟨⟨true,47778747⟩,⟨true,47562221⟩⟩,
        ⟨⟨false,5096855⟩,⟨false,5124588⟩⟩, ⟨⟨true,543171⟩,⟨true,539373⟩⟩,
        ⟨⟨false,58883⟩,⟨false,59674⟩⟩, ⟨⟨true,6609⟩,⟨true,6181⟩⟩,
        ⟨⟨false,561⟩,⟨false,954⟩⟩, ⟨⟨true,263⟩,⟨false,122⟩⟩], [
        ⟨⟨false,6228149709299⟩,⟨false,6230419741558⟩⟩,
        ⟨⟨true,482965855299⟩,⟨true,482317230443⟩⟩,
        ⟨⟨false,46722351328⟩,⟨false,46817865913⟩⟩, ⟨⟨true,4514860759⟩,⟨true,4501910028⟩⟩,
        ⟨⟨false,466381248⟩,⟨false,468075597⟩⟩, ⟨⟨true,48050727⟩,⟨true,47833122⟩⟩,
        ⟨⟨false,5126498⟩,⟨false,5154377⟩⟩, ⟨⟨true,546390⟩,⟨true,542575⟩⟩,
        ⟨⟨false,59238⟩,⟨false,60029⟩⟩, ⟨⟨true,6647⟩,⟨true,6222⟩⟩,
        ⟨⟨false,566⟩,⟨false,959⟩⟩, ⟨⟨true,263⟩,⟨false,121⟩⟩, ⟨⟨true,125⟩,⟨false,261⟩⟩,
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
        (hz : (⟨⟨true,845778175212⟩,⟨true,835205948022⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 2 bands d0 d1 θ :=
    enclose (p := 2) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,845778175212⟩,⟨true,835205948022⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA112) (ab := accB112)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z12B0
