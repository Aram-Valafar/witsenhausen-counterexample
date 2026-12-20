import Discharge.CalEarly.P2Z5D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z5B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P2Z5D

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

private def midA : Iv := ⟨⟨false,14560062515663⟩,⟨false,14562142910739⟩⟩
private def halfA : Iv := ⟨⟨false,3793694776095⟩,⟨false,3793743011996⟩⟩
private def midB : Iv := ⟨⟨false,22358765384372⟩,⟨false,22360962367034⟩⟩
private def halfB : Iv := ⟨⟨false,4005008092609⟩,⟨false,4005076444304⟩⟩
private def midDiff : Iv := ⟨⟨true,7798819456298⟩,⟨true,7798702868707⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3884017157768⟩,⟨true,3883957804891⟩⟩,
    ⟨⟨false,129378457287⟩,⟨false,129378893934⟩⟩, ⟨⟨false,812487287⟩,⟨false,812585463⟩⟩,
    ⟨⟨true,15781371⟩,⟨true,15780334⟩⟩, ⟨⟨true,769574⟩,⟨true,769506⟩⟩,
    ⟨⟨false,15097⟩,⟨false,15104⟩⟩, ⟨⟨false,809⟩,⟨false,813⟩⟩, ⟨⟨true,10⟩,⟨true,8⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3883954319250⟩,⟨false,3884020675971⟩⟩,
    ⟨⟨false,131901291599⟩,⟨false,131902294981⟩⟩, ⟨⟨false,1165219388⟩,⟨false,1165317351⟩⟩,
    ⟨⟨true,13632038⟩,⟨true,13631890⟩⟩, ⟨⟨true,1034031⟩,⟨true,1033931⟩⟩,
    ⟨⟨false,11009⟩,⟨false,11014⟩⟩, ⟨⟨false,1331⟩,⟨false,1335⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1138084921951⟩,⟨false,1138406162325⟩⟩, [
        ⟨⟨false,1131973501602⟩,⟨false,1132298334341⟩⟩,
        ⟨⟨true,117134417918⟩,⟨true,117031593543⟩⟩,
        ⟨⟨false,12176356841⟩,⟨false,12194802408⟩⟩, ⟨⟨true,1277475954⟩,⟨true,1274677136⟩⟩,
        ⟨⟨false,134232202⟩,⟨false,134624344⟩⟩, ⟨⟨true,14268554⟩,⟨true,14216038⟩⟩,
        ⟨⟨false,1513717⟩,⟨false,1520574⟩⟩, ⟨⟨true,162897⟩,⟨true,161994⟩⟩,
        ⟨⟨false,17406⟩,⟨false,17550⟩⟩, ⟨⟨true,1917⟩,⟨true,1859⟩⟩,
        ⟨⟨false,179⟩,⟨false,228⟩⟩, ⟨⟨true,48⟩,⟨false,2⟩⟩], [
        ⟨⟨false,1138084921951⟩,⟨false,1138406162325⟩⟩,
        ⟨⟨true,117774270760⟩,⟨true,117671384079⟩⟩,
        ⟨⟨false,12243733152⟩,⟨false,12262234299⟩⟩, ⟨⟨true,1284623129⟩,⟨true,1281812934⟩⟩,
        ⟨⟨false,134992047⟩,⟨false,135386021⟩⟩, ⟨⟨true,14350142⟩,⟨true,14297367⟩⟩,
        ⟨⟨false,1522464⟩,⟨false,1529356⟩⟩, ⟨⟨true,163848⟩,⟨true,162938⟩⟩,
        ⟨⟨false,17509⟩,⟨false,17653⟩⟩, ⟨⟨true,1928⟩,⟨true,1874⟩⟩,
        ⟨⟨false,180⟩,⟨false,231⟩⟩, ⟨⟨true,48⟩,⟨false,2⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1926785377608⟩,⟨false,1927278978329⟩⟩, [
        ⟨⟨false,1918451072999⟩,⟨false,1918950345383⟩⟩,
        ⟨⟨true,175879823691⟩,⟨true,175715481347⟩⟩,
        ⟨⟨false,16609149595⟩,⟨false,16636263446⟩⟩, ⟨⟨true,1617232010⟩,⟨true,1613436544⟩⟩,
        ⟨⟨false,160404521⟩,⟨false,160901579⟩⟩, ⟨⟨true,16321691⟩,⟨true,16258617⟩⟩,
        ⟨⟨false,1674598⟩,⟨false,1682514⟩⟩, ⟨⟨true,175795⟩,⟨true,174758⟩⟩,
        ⟨⟨false,18407⟩,⟨false,18607⟩⟩, ⟨⟨true,2024⟩,⟨true,1917⟩⟩,
        ⟨⟨false,165⟩,⟨false,262⟩⟩, ⟨⟨true,80⟩,⟨false,18⟩⟩], [
        ⟨⟨false,1926785377608⟩,⟨false,1927278978329⟩⟩,
        ⟨⟨true,176689567196⟩,⟨true,176525151233⟩⟩,
        ⟨⟨false,16689650991⟩,⟨false,16716835394⟩⟩, ⟨⟨true,1625405890⟩,⟨true,1621596700⟩⟩,
        ⟨⟨false,161245061⟩,⟨false,161744228⟩⟩, ⟨⟨true,16409722⟩,⟨true,16346354⟩⟩,
        ⟨⟨false,1683859⟩,⟨false,1691811⟩⟩, ⟨⟨true,176783⟩,⟨true,175745⟩⟩,
        ⟨⟨false,18513⟩,⟨false,18712⟩⟩, ⟨⟨true,2036⟩,⟨true,1932⟩⟩,
        ⟨⟨false,166⟩,⟨false,265⟩⟩, ⟨⟨true,80⟩,⟨false,18⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2457370820613⟩,⟨false,2457946872212⟩⟩, [
        ⟨⟨false,2448464198783⟩,⟨false,2449046819942⟩⟩,
        ⟨⟨true,200110965555⟩,⟨true,199909823256⟩⟩,
        ⟨⟨false,17750445167⟩,⟨false,17781056751⟩⟩, ⟨⟨true,1672914913⟩,⟨true,1668854778⟩⟩,
        ⟨⟨false,163163112⟩,⟨false,163678558⟩⟩, ⟨⟨true,16463143⟩,⟨true,16398818⟩⟩,
        ⟨⟨false,1681832⟩,⟨false,1689862⟩⟩, ⟨⟨true,176202⟩,⟨true,175116⟩⟩,
        ⟨⟨false,18406⟩,⟨false,18655⟩⟩, ⟨⟨true,2056⟩,⟨true,1901⟩⟩,
        ⟨⟨false,149⟩,⟨false,294⟩⟩, ⟨⟨true,112⟩,⟨false,34⟩⟩], [
        ⟨⟨false,2457370820613⟩,⟨false,2457946872212⟩⟩,
        ⟨⟨true,200948504956⟩,⟨true,200747282959⟩⟩,
        ⟨⟨false,17832329887⟩,⟨false,17863014980⟩⟩, ⟨⟨true,1681159402⟩,⟨true,1677085253⟩⟩,
        ⟨⟨false,164007295⟩,⟨false,164524866⟩⟩, ⟨⟨true,16551369⟩,⟨true,16486746⟩⟩,
        ⟨⟨false,1691102⟩,⟨false,1699170⟩⟩, ⟨⟨true,177191⟩,⟨true,176103⟩⟩,
        ⟨⟨false,18513⟩,⟨false,18760⟩⟩, ⟨⟨true,2068⟩,⟨true,1916⟩⟩,
        ⟨⟨false,150⟩,⟨false,297⟩⟩, ⟨⟨true,112⟩,⟨false,34⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2803871706224⟩,⟨false,2804479927058⟩⟩, [
        ⟨⟨false,2794905476537⟩,⟨false,2795520431721⟩⟩,
        ⟨⟨true,205845709279⟩,⟨true,205622268957⟩⟩,
        ⟨⟨false,17869013504⟩,⟨false,17900556854⟩⟩, ⟨⟨true,1675674764⟩,⟨true,1671581380⟩⟩,
        ⟨⟨false,163229452⟩,⟨false,163746077⟩⟩, ⟨⟨true,16464876⟩,⟨true,16400473⟩⟩,
        ⟨⟨false,1681855⟩,⟨false,1689933⟩⟩, ⟨⟨true,176234⟩,⟨true,175100⟩⟩,
        ⟨⟨false,18390⟩,⟨false,18687⟩⟩, ⟨⟨true,2088⟩,⟨true,1885⟩⟩,
        ⟨⟨false,133⟩,⟨false,326⟩⟩, ⟨⟨true,144⟩,⟨false,50⟩⟩], [
        ⟨⟨false,2803871706224⟩,⟨false,2804479927058⟩⟩,
        ⟨⟨true,206684621978⟩,⟨true,206461098991⟩⟩,
        ⟨⟨false,17950931572⟩,⟨false,17982548674⟩⟩, ⟨⟨true,1683920107⟩,⟨true,1679812694⟩⟩,
        ⟨⟨false,164073656⟩,⟨false,164592409⟩⟩, ⟨⟨true,16553103⟩,⟨true,16488401⟩⟩,
        ⟨⟨false,1691125⟩,⟨false,1699241⟩⟩, ⟨⟨true,177223⟩,⟨true,176087⟩⟩,
        ⟨⟨false,18497⟩,⟨false,18792⟩⟩, ⟨⟨true,2100⟩,⟨true,1900⟩⟩,
        ⟨⟨false,134⟩,⟨false,329⟩⟩, ⟨⟨true,144⟩,⟨false,50⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,3023528601851⟩,⟨false,3024158033959⟩⟩, [
        ⟨⟨false,3014536397037⟩,⟨false,3015172680005⟩⟩,
        ⟨⟨true,203035444046⟩,⟨true,202798139610⟩⟩,
        ⟨⟨false,17920645446⟩,⟨false,17952580136⟩⟩, ⟨⟨true,1674591658⟩,⟨true,1670485697⟩⟩,
        ⟨⟨false,163253850⟩,⟨false,163770917⟩⟩, ⟨⟨true,16464321⟩,⟨true,16399860⟩⟩,
        ⟨⟨false,1681850⟩,⟨false,1689976⟩⟩, ⟨⟨true,176250⟩,⟨true,175068⟩⟩,
        ⟨⟨false,18374⟩,⟨false,18719⟩⟩, ⟨⟨true,2104⟩,⟨true,1853⟩⟩,
        ⟨⟨false,117⟩,⟨false,358⟩⟩, ⟨⟨true,160⟩,⟨false,82⟩⟩], [
        ⟨⟨false,3023528601851⟩,⟨false,3024158033959⟩⟩,
        ⟨⟨true,203873810339⟩,⟨true,203636426519⟩⟩,
        ⟨⟨false,18002575793⟩,⟨false,18034584296⟩⟩, ⟨⟨true,1682836711⟩,⟨true,1678716719⟩⟩,
        ⟨⟨false,164098063⟩,⟨false,164617256⟩⟩, ⟨⟨true,16552546⟩,⟨true,16487788⟩⟩,
        ⟨⟨false,1691120⟩,⟨false,1699284⟩⟩, ⟨⟨true,177239⟩,⟨true,176055⟩⟩,
        ⟨⟨false,18481⟩,⟨false,18824⟩⟩, ⟨⟨true,2116⟩,⟨true,1868⟩⟩,
        ⟨⟨false,118⟩,⟨false,361⟩⟩, ⟨⟨true,160⟩,⟨false,82⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩,
        ⟨⟨true,144⟩,⟨false,96⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,3158696736297⟩,⟨false,3159350206125⟩⟩, [
        ⟨⟨false,3149578294033⟩,⟨false,3150238921119⟩⟩,
        ⟨⟨true,197319669402⟩,⟨true,197073482640⟩⟩,
        ⟨⟨false,18172341225⟩,⟨false,18204949611⟩⟩, ⟨⟨true,1663099317⟩,⟨true,1658946710⟩⟩,
        ⟨⟨false,163795665⟩,⟨false,164315880⟩⟩, ⟨⟨true,16438077⟩,⟨true,16373382⟩⟩,
        ⟨⟨false,1683128⟩,⟨false,1691313⟩⟩, ⟨⟨true,176208⟩,⟨true,174978⟩⟩,
        ⟨⟨false,18358⟩,⟨false,18751⟩⟩, ⟨⟨true,2120⟩,⟨true,1821⟩⟩,
        ⟨⟨false,101⟩,⟨false,390⟩⟩, ⟨⟨true,176⟩,⟨false,114⟩⟩], [
        ⟨⟨false,3158696736297⟩,⟨false,3159350206125⟩⟩,
        ⟨⟨true,198152270506⟩,⟨true,197906012503⟩⟩,
        ⟨⟨false,18254543507⟩,⟨false,18287225552⟩⟩, ⟨⟨true,1671331197⟩,⟨true,1667164526⟩⟩,
        ⟨⟨false,164640532⟩,⟨false,165162877⟩⟩, ⟨⟨true,16526269⟩,⟨true,16461278⟩⟩,
        ⟨⟨false,1692404⟩,⟨false,1700624⟩⟩, ⟨⟨true,177197⟩,⟨true,175965⟩⟩,
        ⟨⟨false,18465⟩,⟨false,18856⟩⟩, ⟨⟨true,2132⟩,⟨true,1836⟩⟩,
        ⟨⟨false,102⟩,⟨false,393⟩⟩, ⟨⟨true,176⟩,⟨false,114⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩,
        ⟨⟨true,160⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,3239440554218⟩,⟨false,3240115055277⟩⟩, [
        ⟨⟨false,3230109618658⟩,⟨false,3230791574604⟩⟩,
        ⟨⟨true,191518735988⟩,⟨true,191266734011⟩⟩,
        ⟨⟨false,18596063762⟩,⟨false,18629424871⟩⟩, ⟨⟨true,1631721195⟩,⟨true,1627491591⟩⟩,
        ⟨⟨false,166149968⟩,⟨false,166678016⟩⟩, ⟨⟨true,16259231⟩,⟨true,16193732⟩⟩,
        ⟨⟨false,1696858⟩,⟨false,1705154⟩⟩, ⟨⟨true,175163⟩,⟨true,173880⟩⟩,
        ⟨⟨false,18418⟩,⟨false,18859⟩⟩, ⟨⟨true,2135⟩,⟨true,1788⟩⟩, ⟨⟨false,85⟩,⟨false,422⟩⟩,
        ⟨⟨true,192⟩,⟨false,146⟩⟩], [
        ⟨⟨false,3239440554218⟩,⟨false,3240115055277⟩⟩,
        ⟨⟨true,192335602009⟩,⟨true,192083537500⟩⟩,
        ⟨⟨false,18679446879⟩,⟨false,18712881643⟩⟩, ⟨⟨true,1639863350⟩,⟨true,1635619615⟩⟩,
        ⟨⟨false,167001734⟩,⟨false,167531924⟩⟩, ⟨⟨true,16346885⟩,⟨true,16281088⟩⟩,
        ⟨⟨false,1706178⟩,⟨false,1714506⟩⟩, ⟨⟨true,176150⟩,⟨true,174863⟩⟩,
        ⟨⟨false,18525⟩,⟨false,18964⟩⟩, ⟨⟨true,2147⟩,⟨true,1803⟩⟩, ⟨⟨false,86⟩,⟨false,425⟩⟩,
        ⟨⟨true,192⟩,⟨false,146⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩, ⟨⟨true,176⟩,⟨false,160⟩⟩,
        ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,3286262523553⟩,⟨false,3286953153191⟩⟩, [
        ⟨⟨false,3276687081875⟩,⟨false,3277385379955⟩⟩,
        ⟨⟨true,186771978787⟩,⟨true,186516129094⟩⟩,
        ⟨⟨false,19083208822⟩,⟨false,19117249304⟩⟩, ⟨⟨true,1581372881⟩,⟨true,1577046507⟩⟩,
        ⟨⟨false,171389975⟩,⟨false,171930700⟩⟩, ⟨⟨true,15710206⟩,⟨true,15643009⟩⟩,
        ⟨⟨false,1754748⟩,⟨false,1763290⟩⟩, ⟨⟨true,169039⟩,⟨true,167686⟩⟩,
        ⟨⟨false,19051⟩,⟨false,19544⟩⟩, ⟨⟨true,2088⟩,⟨true,1693⟩⟩, ⟨⟨false,70⟩,⟨false,455⟩⟩,
        ⟨⟨true,208⟩,⟨false,178⟩⟩], [
        ⟨⟨false,3286262523553⟩,⟨false,3286953153191⟩⟩,
        ⟨⟨true,187563574610⟩,⟨true,187307668379⟩⟩,
        ⟨⟨false,19169222056⟩,⟨false,19203336831⟩⟩, ⟨⟨true,1589239417⟩,⟨true,1584898732⟩⟩,
        ⟨⟨false,172270815⟩,⟨false,172813715⟩⟩, ⟨⟨true,15794776⟩,⟨true,15727275⟩⟩,
        ⟨⟨false,1764400⟩,⟨false,1772973⟩⟩, ⟨⟨true,169991⟩,⟨true,168631⟩⟩,
        ⟨⟨false,19163⟩,⟨false,19653⟩⟩, ⟨⟨true,2100⟩,⟨true,1708⟩⟩, ⟨⟨false,71⟩,⟨false,458⟩⟩,
        ⟨⟨true,208⟩,⟨false,178⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩, ⟨⟨true,192⟩,⟨false,192⟩⟩,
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
    ⟨true, ⟨⟨false,3042238572753⟩,⟨false,3043523032106⟩⟩, [
        ⟨⟨false,3025129731513⟩,⟨false,3026422156493⟩⟩,
        ⟨⟨true,320467731347⟩,⟨true,320108717242⟩⟩,
        ⟨⟨false,34079414203⟩,⟨false,34142790799⟩⟩, ⟨⟨true,3659155158⟩,⟨true,3649513728⟩⟩,
        ⟨⟨false,393025190⟩,⟨false,394388351⟩⟩, ⟨⟨true,42737931⟩,⟨true,42553232⟩⟩,
        ⟨⟨false,4630713⟩,⟨false,4655092⟩⟩, ⟨⟨true,509510⟩,⟨true,506327⟩⟩,
        ⟨⟨false,55599⟩,⟨false,56033⟩⟩, ⟨⟨true,6206⟩,⟨true,6117⟩⟩,
        ⟨⟨false,654⟩,⟨false,709⟩⟩, ⟨⟨true,102⟩,⟨true,52⟩⟩], [
        ⟨⟨false,3042238572753⟩,⟨false,3043523032106⟩⟩,
        ⟨⟨true,322300529935⟩,⟨true,321940933826⟩⟩,
        ⟨⟨false,34276736211⟩,⟨false,34340338290⟩⟩, ⟨⟨true,3680563013⟩,⟨true,3670878638⟩⟩,
        ⟨⟨false,395350235⟩,⟨false,396720183⟩⟩, ⟨⟨true,42993151⟩,⟨true,42807473⟩⟩,
        ⟨⟨false,4658642⟩,⟨false,4683151⟩⟩, ⟨⟨true,512605⟩,⟨true,509406⟩⟩,
        ⟨⟨false,55939⟩,⟨false,56381⟩⟩, ⟨⟨true,6241⟩,⟨true,6151⟩⟩,
        ⟨⟨false,661⟩,⟨false,714⟩⟩, ⟨⟨true,102⟩,⟨true,52⟩⟩, ⟨⟨true,13⟩,⟨false,37⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,4647255829715⟩,⟨false,4649103812913⟩⟩, [
        ⟨⟨false,4625366100659⟩,⟨false,4627225957668⟩⟩,
        ⟨⟨true,443410605847⟩,⟨true,442889651905⟩⟩,
        ⟨⟨false,43611144590⟩,⟨false,43697030847⟩⟩, ⟨⟨true,4409938331⟩,⟨true,4397691787⟩⟩,
        ⟨⟨false,452357871⟩,⟨false,453998764⟩⟩, ⟨⟨true,47516147⟩,⟨true,47303114⟩⟩,
        ⟨⟨false,5014240⟩,⟨false,5041460⟩⟩, ⟨⟨true,541013⟩,⟨true,537521⟩⟩,
        ⟨⟨false,58137⟩,⟨false,58638⟩⟩, ⟨⟨true,6445⟩,⟨true,6305⟩⟩,
        ⟨⟨false,650⟩,⟨false,754⟩⟩, ⟨⟨true,134⟩,⟨true,36⟩⟩], [
        ⟨⟨false,4647255829715⟩,⟨false,4649103812913⟩⟩,
        ⟨⟨true,445618799207⟩,⟨true,445097146061⟩⟩,
        ⟨⟨false,43838227988⟩,⟨false,43924384760⟩⟩, ⟨⟨true,4433735443⟩,⟨true,4421439323⟩⟩,
        ⟨⟨false,454875315⟩,⟨false,456523783⟩⟩, ⟨⟨true,47787111⟩,⟨true,47573014⟩⟩,
        ⟨⟨false,5043455⟩,⟨false,5070812⟩⟩, ⟨⟨true,544218⟩,⟨true,540708⟩⟩,
        ⟨⟨false,58486⟩,⟨false,58993⟩⟩, ⟨⟨true,6480⟩,⟨true,6340⟩⟩,
        ⟨⟨false,657⟩,⟨false,759⟩⟩, ⟨⟨true,134⟩,⟨true,36⟩⟩, ⟨⟨true,29⟩,⟨false,69⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,5466472750978⟩,⟨false,5468550710562⟩⟩, [
        ⟨⟨false,5443633342931⟩,⟨false,5445724553759⟩⟩,
        ⟨⟨true,482238165325⟩,⟨true,481645209615⟩⟩,
        ⟨⟨false,45504490733⟩,⟨false,45597195963⟩⟩, ⟨⟨true,4505489015⟩,⟨true,4492719142⟩⟩,
        ⟨⟨false,457238051⟩,⟨false,458915952⟩⟩, ⟨⟨true,47774161⟩,⟨true,47558585⟩⟩,
        ⟨⟨false,5027817⟩,⟨false,5055233⟩⟩, ⟨⟨true,541778⟩,⟨true,538231⟩⟩,
        ⟨⟨false,58156⟩,⟨false,58706⟩⟩, ⟨⟨true,6477⟩,⟨true,6289⟩⟩,
        ⟨⟨false,634⟩,⟨false,786⟩⟩, ⟨⟨true,166⟩,⟨true,20⟩⟩], [
        ⟨⟨false,5466472750978⟩,⟨false,5468550710562⟩⟩,
        ⟨⟨true,484494047532⟩,⟨true,483900368004⟩⟩,
        ⟨⟨false,45734021979⟩,⟨false,45827004119⟩⟩, ⟨⟨true,4529414904⟩,⟨true,4516594830⟩⟩,
        ⟨⟨false,459762311⟩,⟨false,461447837⟩⟩, ⟨⟨true,48045498⟩,⟨true,47828853⟩⟩,
        ⟨⟨false,5057049⟩,⟨false,5084607⟩⟩, ⟨⟨true,544984⟩,⟨true,541418⟩⟩,
        ⟨⟨false,58505⟩,⟨false,59061⟩⟩, ⟨⟨true,6512⟩,⟨true,6324⟩⟩,
        ⟨⟨false,641⟩,⟨false,791⟩⟩, ⟨⟨true,166⟩,⟨true,20⟩⟩, ⟨⟨true,45⟩,⟨false,101⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,5871002818392⟩,⟨false,5873166168359⟩⟩, [
        ⟨⟨false,5848084888827⟩,⟨false,5850261703169⟩⟩,
        ⟨⟨true,489440354288⟩,⟨true,488815464294⟩⟩,
        ⟨⟨false,45660614830⟩,⟨false,45754684286⟩⟩, ⟨⟨true,4509272303⟩,⟨true,4496452205⟩⟩,
        ⟨⟨false,457332094⟩,⟨false,459011812⟩⟩, ⟨⟨true,47776696⟩,⟨true,47561018⟩⟩,
        ⟨⟨false,5027863⟩,⟨false,5055328⟩⟩, ⟨⟨true,541810⟩,⟨true,538215⟩⟩,
        ⟨⟨false,58140⟩,⟨false,58738⟩⟩, ⟨⟨true,6509⟩,⟨true,6273⟩⟩,
        ⟨⟨false,618⟩,⟨false,818⟩⟩, ⟨⟨true,198⟩,⟨true,4⟩⟩], [
        ⟨⟨false,5871002818392⟩,⟨false,5873166168359⟩⟩,
        ⟨⟨true,491698118257⟩,⟨true,491072499691⟩⟩,
        ⟨⟨false,45890193369⟩,⟨false,45984540115⟩⟩, ⟨⟨true,4533199441⟩,⟨true,4520329128⟩⟩,
        ⟨⟨false,459856389⟩,⟨false,461543730⟩⟩, ⟨⟨true,48048033⟩,⟨true,47831288⟩⟩,
        ⟨⟨false,5057095⟩,⟨false,5084702⟩⟩, ⟨⟨true,545016⟩,⟨true,541402⟩⟩,
        ⟨⟨false,58489⟩,⟨false,59093⟩⟩, ⟨⟨true,6544⟩,⟨true,6308⟩⟩,
        ⟨⟨false,625⟩,⟨false,823⟩⟩, ⟨⟨true,198⟩,⟨true,4⟩⟩, ⟨⟨true,61⟩,⟨false,133⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,6064252594376⟩,⟨false,6066457923151⟩⟩, [
        ⟨⟨false,6041313305615⟩,⟨false,6043532219363⟩⟩,
        ⟨⟨true,487102392360⟩,⟨true,486463126537⟩⟩,
        ⟨⟨false,45703030588⟩,⟨false,45797454080⟩⟩, ⟨⟨true,4508385726⟩,⟨true,4495554648⟩⟩,
        ⟨⟨false,457352096⟩,⟨false,459032198⟩⟩, ⟨⟨true,47776243⟩,⟨true,47560511⟩⟩,
        ⟨⟨false,5027855⟩,⟨false,5055368⟩⟩, ⟨⟨true,541827⟩,⟨true,538184⟩⟩,
        ⟨⟨false,58124⟩,⟨false,58770⟩⟩, ⟨⟨true,6526⟩,⟨true,6242⟩⟩,
        ⟨⟨false,602⟩,⟨false,850⟩⟩, ⟨⟨true,215⟩,⟨false,27⟩⟩], [
        ⟨⟨false,6064252594376⟩,⟨false,6066457923151⟩⟩,
        ⟨⟨true,489359708891⟩,⟨true,488719717189⟩⟩,
        ⟨⟨false,45932619222⟩,⟨false,46027320009⟩⟩, ⟨⟨true,4532312624⟩,⟨true,4519431332⟩⟩,
        ⟨⟨false,459876395⟩,⟨false,461564123⟩⟩, ⟨⟨true,48047580⟩,⟨true,47830781⟩⟩,
        ⟨⟨false,5057087⟩,⟨false,5084742⟩⟩, ⟨⟨true,545033⟩,⟨true,541371⟩⟩,
        ⟨⟨false,58473⟩,⟨false,59125⟩⟩, ⟨⟨true,6561⟩,⟨true,6277⟩⟩,
        ⟨⟨false,609⟩,⟨false,855⟩⟩, ⟨⟨true,215⟩,⟨false,27⟩⟩, ⟨⟨true,77⟩,⟨false,165⟩⟩,
        ⟨⟨true,145⟩,⟨false,95⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,6153562309590⟩,⟨false,6155796285812⟩⟩, [
        ⟨⟨false,6130539709998⟩,⟨false,6132787509295⟩⟩,
        ⟨⟨true,483330914606⟩,⟨true,482684999748⟩⟩,
        ⟨⟨false,45869062646⟩,⟨false,45964008923⟩⟩, ⟨⟨true,4500792234⟩,⟨true,4487927766⟩⟩,
        ⟨⟨false,457711382⟩,⟨false,459393707⟩⟩, ⟨⟨true,47758746⟩,⟨true,47542843⟩⟩,
        ⟨⟨false,5028709⟩,⟨false,5056273⟩⟩, ⟨⟨true,541805⟩,⟨true,538113⟩⟩,
        ⟨⟨false,58108⟩,⟨false,58802⟩⟩, ⟨⟨true,6542⟩,⟨true,6210⟩⟩,
        ⟨⟨false,586⟩,⟨false,882⟩⟩, ⟨⟨true,231⟩,⟨false,59⟩⟩], [
        ⟨⟨false,6153562309590⟩,⟨false,6155796285812⟩⟩,
        ⟨⟨true,485584421309⟩,⟨true,484937785657⟩⟩,
        ⟨⟨false,46098831638⟩,⟨false,46194055114⟩⟩, ⟨⟨true,4524710341⟩,⟨true,4511795644⟩⟩,
        ⟨⟨false,460236119⟩,⟨false,461926072⟩⟩, ⟨⟨true,48030060⟩,⟨true,47813089⟩⟩,
        ⟨⟨false,5057941⟩,⟨false,5085649⟩⟩, ⟨⟨true,545011⟩,⟨true,541300⟩⟩,
        ⟨⟨false,58457⟩,⟨false,59157⟩⟩, ⟨⟨true,6577⟩,⟨true,6245⟩⟩,
        ⟨⟨false,593⟩,⟨false,887⟩⟩, ⟨⟨true,231⟩,⟨false,59⟩⟩, ⟨⟨true,93⟩,⟨false,197⟩⟩,
        ⟨⟨true,161⟩,⟨false,127⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,6193493343936⟩,⟨false,6195744339230⟩⟩, [
        ⟨⟨false,6170363688784⟩,⟨false,6172628675468⟩⟩,
        ⟨⟨true,480435885644⟩,⟨true,479786789422⟩⟩,
        ⟨⟨false,46082485807⟩,⟨false,46177865026⟩⟩, ⟨⟨true,4484835620⟩,⟨true,4471925629⟩⟩,
        ⟨⟨false,458920833⟩,⟨false,460607555⟩⟩, ⟨⟨true,47665889⟩,⟨true,47449523⟩⟩,
        ⟨⟨false,5035906⟩,⟨false,5063558⟩⟩, ⟨⟨true,541262⟩,⟨true,537517⟩⟩,
        ⟨⟨false,58128⟩,⟨false,58870⟩⟩, ⟨⟨true,6558⟩,⟨true,6178⟩⟩,
        ⟨⟨false,570⟩,⟨false,914⟩⟩, ⟨⟨true,247⟩,⟨false,91⟩⟩], [
        ⟨⟨false,6193493343936⟩,⟨false,6195744339230⟩⟩,
        ⟨⟨true,482681388523⟩,⟨true,482031576496⟩⟩,
        ⟨⟨false,46312861474⟩,⟨false,46408518002⟩⟩, ⟨⟨true,4508707131⟩,⟨true,4495746875⟩⟩,
        ⟨⟨false,461449193⟩,⟨false,463143549⟩⟩, ⟨⟨true,47936918⟩,⟨true,47719485⟩⟩,
        ⟨⟨false,5065165⟩,⟨false,5092954⟩⟩, ⟨⟨true,544465⟩,⟨true,540703⟩⟩,
        ⟨⟨false,58477⟩,⟨false,59225⟩⟩, ⟨⟨true,6593⟩,⟨true,6213⟩⟩,
        ⟨⟨false,577⟩,⟨false,919⟩⟩, ⟨⟨true,247⟩,⟨false,91⟩⟩, ⟨⟨true,109⟩,⟨false,229⟩⟩,
        ⟨⟨true,177⟩,⟨false,159⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,6210765814610⟩,⟨false,6213026025954⟩⟩, [
        ⟨⟨false,6187543355436⟩,⟨false,6189817643814⟩⟩,
        ⟨⟨true,478660033709⟩,⟨true,478009202275⟩⟩,
        ⟨⟨false,46267351134⟩,⟨false,46363017913⟩⟩, ⟨⟨true,4465454044⟩,⟨true,4452501369⟩⟩,
        ⟨⟨false,460967361⟩,⟨false,462659824⟩⟩, ⟨⟨true,47448280⟩,⟨true,47231157⟩⟩,
        ⟨⟨false,5059186⟩,⟨false,5086973⟩⟩, ⟨⟨true,538773⟩,⟨true,534970⟩⟩,
        ⟨⟨false,58376⟩,⟨false,59167⟩⟩, ⟨⟨true,6554⟩,⟨true,6124⟩⟩,
        ⟨⟨false,554⟩,⟨false,946⟩⟩, ⟨⟨true,263⟩,⟨false,123⟩⟩], [
        ⟨⟨false,6210765814610⟩,⟨false,6213026025954⟩⟩,
        ⟨⟨true,480895805980⟩,⟨true,480244262448⟩⟩,
        ⟨⟨false,46498754230⟩,⟨false,46594698707⟩⟩, ⟨⟨true,4489216297⟩,⟨true,4476213255⟩⟩,
        ⟨⟨false,463507417⟩,⟨false,465207536⟩⟩, ⟨⟨true,47718047⟩,⟨true,47499857⟩⟩,
        ⟨⟨false,5088582⟩,⟨false,5116506⟩⟩, ⟨⟨true,541963⟩,⟨true,538141⟩⟩,
        ⟨⟨false,58726⟩,⟨false,59525⟩⟩, ⟨⟨true,6587⟩,⟨true,6158⟩⟩,
        ⟨⟨false,561⟩,⟨false,951⟩⟩, ⟨⟨true,263⟩,⟨false,123⟩⟩, ⟨⟨true,125⟩,⟨false,261⟩⟩,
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
        (hz : (⟨⟨true,983217128684⟩,⟨true,972644901494⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 2 bands d0 d1 θ :=
    enclose (p := 2) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,983217128684⟩,⟨true,972644901494⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA112) (ab := accB112)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z5B1
