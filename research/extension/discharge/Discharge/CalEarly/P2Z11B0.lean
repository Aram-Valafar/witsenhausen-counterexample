import Discharge.CalEarly.P2Z11D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z11B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P2Z11D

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

private def midA : Iv := ⟨⟨false,14582895902290⟩,⟨false,14584976012420⟩⟩
private def halfA : Iv := ⟨⟨false,3794213250785⟩,⟨false,3794261418776⟩⟩
private def midB : Iv := ⟨⟨false,22382859588965⟩,⟨false,22385056165182⟩⟩
private def halfB : Iv := ⟨⟨false,4005750435885⟩,⟨false,4005818733990⟩⟩
private def midDiff : Iv := ⟨⟨true,7800080152763⟩,⟨true,7799963686673⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3884670571645⟩,⟨true,3884611129033⟩⟩,
    ⟨⟨false,129382982586⟩,⟨false,129383417668⟩⟩, ⟨⟨false,813566994⟩,⟨false,813665139⟩⟩,
    ⟨⟨true,15770039⟩,⟨true,15769003⟩⟩, ⟨⟨true,770275⟩,⟨true,770206⟩⟩,
    ⟨⟨false,15079⟩,⟨false,15084⟩⟩, ⟨⟨false,810⟩,⟨false,813⟩⟩, ⟨⟨true,10⟩,⟨true,8⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3884608091292⟩,⟨false,3884673641942⟩⟩,
    ⟨⟨false,131912024468⟩,⟨false,131913026144⟩⟩, ⟨⟨false,1166292185⟩,⟨false,1166390121⟩⟩,
    ⟨⟨true,13630501⟩,⟨true,13630356⟩⟩, ⟨⟨true,1035041⟩,⟨true,1034941⟩⟩,
    ⟨⟨false,11001⟩,⟨false,11005⟩⟩, ⟨⟨false,1333⟩,⟨false,1337⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1141160106242⟩,⟨false,1141482420506⟩⟩, [
        ⟨⟨false,1135037940478⟩,⟨false,1135363862546⟩⟩,
        ⟨⟨true,117395775838⟩,⟨true,117292559720⟩⟩,
        ⟨⟨false,12197771947⟩,⟨false,12216281887⟩⟩, ⟨⟨true,1279133091⟩,⟨true,1276325697⟩⟩,
        ⟨⟨false,134344029⟩,⟨false,134737192⟩⟩, ⟨⟨true,14274030⟩,⟨true,14221408⟩⟩,
        ⟨⟨false,1513607⟩,⟨false,1520470⟩⟩, ⟨⟨true,162814⟩,⟨true,161908⟩⟩,
        ⟨⟨false,17389⟩,⟨false,17532⟩⟩, ⟨⟨true,1915⟩,⟨true,1857⟩⟩,
        ⟨⟨false,179⟩,⟨false,228⟩⟩, ⟨⟨true,47⟩,⟨false,2⟩⟩], [
        ⟨⟨false,1141160106242⟩,⟨false,1141482420506⟩⟩,
        ⟨⟨true,118036455754⟩,⟨true,117933177379⟩⟩,
        ⟨⟨false,12265204354⟩,⟨false,12283769989⟩⟩, ⟨⟨true,1286282979⟩,⟨true,1283464184⟩⟩,
        ⟨⟨false,135103821⟩,⟨false,135498816⟩⟩, ⟨⟨true,14355582⟩,⟨true,14302691⟩⟩,
        ⟨⟨false,1522344⟩,⟨false,1529247⟩⟩, ⟨⟨true,163763⟩,⟨true,162852⟩⟩,
        ⟨⟨false,17493⟩,⟨false,17634⟩⟩, ⟨⟨true,1926⟩,⟨true,1870⟩⟩,
        ⟨⟨false,179⟩,⟨false,230⟩⟩, ⟨⟨true,47⟩,⟨false,2⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1931396748863⟩,⟨false,1931891914434⟩⟩, [
        ⟨⟨false,1923050275019⟩,⟨false,1923551134071⟩⟩,
        ⟨⟨true,176216909122⟩,⟨true,176051976598⟩⟩,
        ⟨⟨false,16633398487⟩,⟨false,16660599694⟩⟩, ⟨⟨true,1618893265⟩,⟨true,1615087216⟩⟩,
        ⟨⟨false,160500275⟩,⟨false,160998496⟩⟩, ⟨⟨true,16324676⟩,⟨true,16261488⟩⟩,
        ⟨⟨false,1674195⟩,⟨false,1682117⟩⟩, ⟨⟨true,175680⟩,⟨true,174641⟩⟩,
        ⟨⟨false,18387⟩,⟨false,18584⟩⟩, ⟨⟨true,2023⟩,⟨true,1914⟩⟩,
        ⟨⟨false,165⟩,⟨false,262⟩⟩, ⟨⟨true,79⟩,⟨false,18⟩⟩], [
        ⟨⟨false,1931396748863⟩,⟨false,1931891914434⟩⟩,
        ⟨⟨true,177027480920⟩,⟨true,176862474875⟩⟩,
        ⟨⟨false,16713947934⟩,⟨false,16741219825⟩⟩, ⟨⟨true,1627068609⟩,⟨true,1623248809⟩⟩,
        ⟨⟨false,161340612⟩,⟨false,161840947⟩⟩, ⟨⟨true,16412651⟩,⟨true,16349166⟩⟩,
        ⟨⟨false,1683446⟩,⟨false,1691408⟩⟩, ⟨⟨true,176669⟩,⟨true,175628⟩⟩,
        ⟨⟨false,18494⟩,⟨false,18692⟩⟩, ⟨⟨true,2034⟩,⟨true,1928⟩⟩,
        ⟨⟨false,165⟩,⟨false,264⟩⟩, ⟨⟨true,79⟩,⟨false,18⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2462611402507⟩,⟨false,2463189229782⟩⟩, [
        ⟨⟨false,2453693141973⟩,⟨false,2454277562185⟩⟩,
        ⟨⟨true,200450373730⟩,⟨true,200248545439⟩⟩,
        ⟨⟨false,17773630696⟩,⟨false,17804335053⟩⟩, ⟨⟨true,1674470991⟩,⟨true,1670400140⟩⟩,
        ⟨⟨false,163251064⟩,⟨false,163767662⟩⟩, ⟨⟨true,16465606⟩,⟨true,16401165⟩⟩,
        ⟨⟨false,1681395⟩,⟨false,1689432⟩⟩, ⟨⟨true,176087⟩,⟨true,174997⟩⟩,
        ⟨⟨false,18386⟩,⟨false,18632⟩⟩, ⟨⟨true,2055⟩,⟨true,1898⟩⟩,
        ⟨⟨false,149⟩,⟨false,294⟩⟩, ⟨⟨true,111⟩,⟨false,34⟩⟩], [
        ⟨⟨false,2462611402507⟩,⟨false,2463189229782⟩⟩,
        ⟨⟨true,201288688735⟩,⟨true,201086780850⟩⟩,
        ⟨⟨false,17855559559⟩,⟨false,17886337551⟩⟩, ⟨⟨true,1682716681⟩,⟨true,1678631782⟩⟩,
        ⟨⟨false,164095021⟩,⟨false,164613754⟩⟩, ⟨⟨true,16553771⟩,⟨true,16489035⟩⟩,
        ⟨⟨false,1690657⟩,⟨false,1698735⟩⟩, ⟨⟨true,177076⟩,⟨true,175985⟩⟩,
        ⟨⟨false,18494⟩,⟨false,18740⟩⟩, ⟨⟨true,2066⟩,⟨true,1912⟩⟩,
        ⟨⟨false,149⟩,⟨false,296⟩⟩, ⟨⟨true,111⟩,⟨false,34⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2809256603508⟩,⟨false,2809866692976⟩⟩, [
        ⟨⟨false,2800278999857⟩,⟨false,2800895846715⟩⟩,
        ⟨⟨true,206169967021⟩,⟨true,205945798129⟩⟩,
        ⟨⟨false,17891670386⟩,⟨false,17923305797⟩⟩, ⟨⟨true,1677213864⟩,⟨true,1673109848⟩⟩,
        ⟨⟨false,163316877⟩,⟨false,163834649⟩⟩, ⟨⟨true,16467323⟩,⟨true,16402805⟩⟩,
        ⟨⟨false,1681418⟩,⟨false,1689503⟩⟩, ⟨⟨true,176119⟩,⟨true,174981⟩⟩,
        ⟨⟨false,18370⟩,⟨false,18664⟩⟩, ⟨⟨true,2087⟩,⟨true,1882⟩⟩,
        ⟨⟨false,133⟩,⟨false,326⟩⟩, ⟨⟨true,143⟩,⟨false,50⟩⟩], [
        ⟨⟨false,2809256603508⟩,⟨false,2809866692976⟩⟩,
        ⟨⟨true,207009646857⟩,⟨true,206785395402⟩⟩,
        ⟨⟨false,17973632327⟩,⟨false,18005341623⟩⟩, ⟨⟨true,1685460398⟩,⟨true,1681342321⟩⟩,
        ⟨⟨false,164160855⟩,⟨false,164680764⟩⟩, ⟨⟨true,16555489⟩,⟨true,16490676⟩⟩,
        ⟨⟨false,1690680⟩,⟨false,1698806⟩⟩, ⟨⟨true,177108⟩,⟨true,175969⟩⟩,
        ⟨⟨false,18478⟩,⟨false,18772⟩⟩, ⟨⟨true,2098⟩,⟨true,1896⟩⟩,
        ⟨⟨false,133⟩,⟨false,328⟩⟩, ⟨⟨true,143⟩,⟨false,50⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,3028834336440⟩,⟨false,3029465681833⟩⟩, [
        ⟨⟨false,3019830620472⟩,⟨false,3020468840697⟩⟩,
        ⟨⟨true,203349386673⟩,⟨true,203111338271⟩⟩,
        ⟨⟨false,17943575060⟩,⟨false,17975603139⟩⟩, ⟨⟨true,1676123072⟩,⟨true,1672006414⟩⟩,
        ⟨⟨false,163341494⟩,⟨false,163859713⟩⟩, ⟨⟨true,16466760⟩,⟨true,16402186⟩⟩,
        ⟨⟨false,1681413⟩,⟨false,1689546⟩⟩, ⟨⟨true,176135⟩,⟨true,174949⟩⟩,
        ⟨⟨false,18354⟩,⟨false,18696⟩⟩, ⟨⟨true,2103⟩,⟨true,1850⟩⟩,
        ⟨⟨false,117⟩,⟨false,358⟩⟩, ⟨⟨true,159⟩,⟨false,82⟩⟩], [
        ⟨⟨false,3028834336440⟩,⟨false,3029465681833⟩⟩,
        ⟨⟨true,204188516241⟩,⟨true,203950388562⟩⟩,
        ⟨⟨false,18025549391⟩,⟨false,18057651417⟩⟩, ⟨⟨true,1684369311⟩,⟨true,1680238593⟩⟩,
        ⟨⟨false,164185476⟩,⟨false,164705833⟩⟩, ⟨⟨true,16554925⟩,⟨true,16490057⟩⟩,
        ⟨⟨false,1690675⟩,⟨false,1698849⟩⟩, ⟨⟨true,177124⟩,⟨true,175937⟩⟩,
        ⟨⟨false,18462⟩,⟨false,18804⟩⟩, ⟨⟨true,2114⟩,⟨true,1864⟩⟩,
        ⟨⟨false,117⟩,⟨false,360⟩⟩, ⟨⟨true,159⟩,⟨false,82⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩,
        ⟨⟨true,144⟩,⟨false,96⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,3163847734584⟩,⟨false,3164503124833⟩⟩, [
        ⟨⟨false,3154717622631⟩,⟨false,3155380194682⟩⟩,
        ⟨⟨true,197633040686⟩,⟨true,197386108160⟩⟩,
        ⟨⟨false,18195586327⟩,⟨false,18228289234⟩⟩, ⟨⟨true,1664603919⟩,⟨true,1660440513⟩⟩,
        ⟨⟨false,163885127⟩,⟨false,164406504⟩⟩, ⟨⟨true,16440403⟩,⟨true,16375594⟩⟩,
        ⟨⟨false,1682701⟩,⟨false,1690890⟩⟩, ⟨⟨true,176093⟩,⟨true,174859⟩⟩,
        ⟨⟨false,18338⟩,⟨false,18728⟩⟩, ⟨⟨true,2119⟩,⟨true,1818⟩⟩,
        ⟨⟨false,101⟩,⟨false,390⟩⟩, ⟨⟨true,175⟩,⟨false,114⟩⟩], [
        ⟨⟨false,3163847734584⟩,⟨false,3164503124833⟩⟩,
        ⟨⟨true,198466391613⟩,⟨true,198219387960⟩⟩,
        ⟨⟨false,18277833509⟩,⟨false,18310610204⟩⟩, ⟨⟨true,1672836930⟩,⟨true,1668659426⟩⟩,
        ⟨⟨false,164729768⟩,⟨false,165253283⟩⟩, ⟨⟨true,16528534⟩,⟨true,16463431⟩⟩,
        ⟨⟨false,1691964⟩,⟨false,1700194⟩⟩, ⟨⟨true,177082⟩,⟨true,175847⟩⟩,
        ⟨⟨false,18446⟩,⟨false,18836⟩⟩, ⟨⟨true,2130⟩,⟨true,1832⟩⟩,
        ⟨⟨false,101⟩,⟨false,392⟩⟩, ⟨⟨true,175⟩,⟨false,114⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩,
        ⟨⟨true,160⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,3244435183018⟩,⟨false,3245111585883⟩⟩, [
        ⟨⟨false,3235092673722⟩,⟨false,3235776556148⟩⟩,
        ⟨⟨true,191838997617⟩,⟨true,191586254413⟩⟩,
        ⟨⟨false,18619116154⟩,⟨false,18652571974⟩⟩, ⟨⟨true,1633217627⟩,⟨true,1628977149⟩⟩,
        ⟨⟨false,166241694⟩,⟨false,166770908⟩⟩, ⟨⟨true,16261263⟩,⟨true,16195648⟩⟩,
        ⟨⟨false,1696465⟩,⟨false,1704763⟩⟩, ⟨⟨true,175045⟩,⟨true,173756⟩⟩,
        ⟨⟨false,18398⟩,⟨false,18836⟩⟩, ⟨⟨true,2134⟩,⟨true,1785⟩⟩, ⟨⟨false,85⟩,⟨false,422⟩⟩,
        ⟨⟨true,191⟩,⟨false,146⟩⟩], [
        ⟨⟨false,3244435183018⟩,⟨false,3245111585883⟩⟩,
        ⟨⟨true,192656609317⟩,⟨true,192403803702⟩⟩,
        ⟨⟨false,18702545305⟩,⟨false,18736074914⟩⟩, ⟨⟨true,1641360767⟩,⟨true,1637106118⟩⟩,
        ⟨⟨false,167093245⟩,⟨false,167624618⟩⟩, ⟨⟨true,16348855⟩,⟨true,16282944⟩⟩,
        ⟨⟨false,1705769⟩,⟨false,1714109⟩⟩, ⟨⟨true,176028⟩,⟨true,174742⟩⟩,
        ⟨⟨false,18506⟩,⟨false,18945⟩⟩, ⟨⟨true,2145⟩,⟨true,1799⟩⟩, ⟨⟨false,85⟩,⟨false,424⟩⟩,
        ⟨⟨true,191⟩,⟨false,146⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩, ⟨⟨true,176⟩,⟨false,160⟩⟩,
        ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,3291129051917⟩,⟨false,3291821552858⟩⟩, [
        ⟨⟨false,3281542439352⟩,⟨false,3282242633300⟩⟩,
        ⟨⟨true,187102649931⟩,⟨true,186846065710⟩⟩,
        ⟨⟨false,19105456714⟩,⟨false,19139591256⟩⟩, ⟨⟨true,1582925529⟩,⟨true,1578588306⟩⟩,
        ⟨⟨false,171478620⟩,⟨false,172020516⟩⟩, ⟨⟨true,15712275⟩,⟨true,15644961⟩⟩,
        ⟨⟨false,1754382⟩,⟨false,1762926⟩⟩, ⟨⟨true,168913⟩,⟨true,167552⟩⟩,
        ⟨⟨false,19032⟩,⟨false,19521⟩⟩, ⟨⟨true,2087⟩,⟨true,1690⟩⟩, ⟨⟨false,70⟩,⟨false,455⟩⟩,
        ⟨⟨true,207⟩,⟨false,178⟩⟩], [
        ⟨⟨false,3291129051917⟩,⟨false,3291821552858⟩⟩,
        ⟨⟨true,187895019554⟩,⟨true,187638378913⟩⟩,
        ⟨⟨false,19191514441⟩,⟨false,19225723422⟩⟩, ⟨⟨true,1590793071⟩,⟨true,1586441495⟩⟩,
        ⟨⟨false,172359257⟩,⟨false,172903344⟩⟩, ⟨⟨true,15796781⟩,⟨true,15729159⟩⟩,
        ⟨⟨false,1764017⟩,⟨false,1772602⟩⟩, ⟨⟨true,169862⟩,⟨true,168505⟩⟩,
        ⟨⟨false,19146⟩,⟨false,19634⟩⟩, ⟨⟨true,2098⟩,⟨true,1703⟩⟩, ⟨⟨false,70⟩,⟨false,457⟩⟩,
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
    ⟨true, ⟨⟨false,3052125817919⟩,⟨false,3053415640218⟩⟩, [
        ⟨⟨false,3034940845077⟩,⟨false,3036238411725⟩⟩,
        ⟨⟨true,321701068209⟩,⟨true,321342879708⟩⟩,
        ⟨⟨false,34231441130⟩,⟨false,34294620066⟩⟩, ⟨⟨true,3677592930⟩,⟨true,3667980334⟩⟩,
        ⟨⟨false,395246955⟩,⟨false,396606644⟩⟩, ⟨⟨true,43003114⟩,⟨true,42818772⟩⟩,
        ⟨⟨false,4662307⟩,⟨false,4686648⟩⟩, ⟨⟨true,513252⟩,⟨true,510073⟩⟩,
        ⟨⟨false,56041⟩,⟨false,56477⟩⟩, ⟨⟨true,6257⟩,⟨true,6168⟩⟩,
        ⟨⟨false,661⟩,⟨false,716⟩⟩, ⟨⟨true,102⟩,⟨true,53⟩⟩], [
        ⟨⟨false,3052125817919⟩,⟨false,3053415640218⟩⟩,
        ⟨⟨true,323543134684⟩,⟨true,323184347126⟩⟩,
        ⟨⟨false,34429876429⟩,⟨false,34493282211⟩⟩, ⟨⟨true,3699133999⟩,⟨true,3689478340⟩⟩,
        ⟨⟨false,397587833⟩,⟨false,398954331⟩⟩, ⟨⟨true,43260214⟩,⟨true,43074893⟩⟩,
        ⟨⟨false,4690458⟩,⟨false,4714935⟩⟩, ⟨⟨true,516378⟩,⟨true,513179⟩⟩,
        ⟨⟨false,56383⟩,⟨false,56825⟩⟩, ⟨⟨true,6296⟩,⟨true,6208⟩⟩,
        ⟨⟨false,666⟩,⟨false,722⟩⟩, ⟨⟨true,102⟩,⟨true,54⟩⟩, ⟨⟨true,13⟩,⟨false,37⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,4660917723670⟩,⟨false,4662773056425⟩⟩, [
        ⟨⟨false,4638932951831⟩,⟨false,4640799853852⟩⟩,
        ⟨⟨true,445032355676⟩,⟨true,444512915077⟩⟩,
        ⟨⟨false,43801044781⟩,⟨false,43886633826⟩⟩, ⟨⟨true,4431928622⟩,⟨true,4419720810⟩⟩,
        ⟨⟨false,454908043⟩,⟨false,456544640⟩⟩, ⟨⟨true,47811177⟩,⟨true,47598559⟩⟩,
        ⟨⟨false,5048535⟩,⟨false,5075714⟩⟩, ⟨⟨true,544997⟩,⟨true,541512⟩⟩,
        ⟨⟨false,58602⟩,⟨false,59103⟩⟩, ⟨⟨true,6496⟩,⟨true,6358⟩⟩,
        ⟨⟨false,657⟩,⟨false,761⟩⟩, ⟨⟨true,134⟩,⟨true,37⟩⟩], [
        ⟨⟨false,4660917723670⟩,⟨false,4662773056425⟩⟩,
        ⟨⟨true,447251601615⟩,⟨true,446731440336⟩⟩,
        ⟨⟨false,44029405679⟩,⟨false,44115266855⟩⟩, ⟨⟨true,4455873931⟩,⟨true,4443616397⟩⟩,
        ⟨⟨false,457442674⟩,⟨false,459086880⟩⟩, ⟨⟨true,48084144⟩,⟨true,47870458⟩⟩,
        ⟨⟨false,5077986⟩,⟨false,5105304⟩⟩, ⟨⟨true,548233⟩,⟨true,544724⟩⟩,
        ⟨⟨false,58951⟩,⟨false,59458⟩⟩, ⟨⟨true,6536⟩,⟨true,6398⟩⟩,
        ⟨⟨false,662⟩,⟨false,767⟩⟩, ⟨⟨true,134⟩,⟨true,38⟩⟩, ⟨⟨true,29⟩,⟨false,69⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,5481316055202⟩,⟨false,5483402051476⟩⟩, [
        ⟨⟨false,5458377887366⟩,⟨false,5460476804403⟩⟩,
        ⟨⟨true,483965260211⟩,⟨true,483374269910⟩⟩,
        ⟨⟨false,45701861383⟩,⟨false,45794233267⟩⟩, ⟨⟨true,4527962139⟩,⟨true,4515233027⟩⟩,
        ⟨⟨false,459818547⟩,⟨false,461492074⟩⟩, ⟨⟨true,48071053⟩,⟨true,47855894⟩⟩,
        ⟨⟨false,5062221⟩,⟨false,5089602⟩⟩, ⟨⟨true,545770⟩,⟨true,542229⟩⟩,
        ⟨⟨false,58622⟩,⟨false,59171⟩⟩, ⟨⟨true,6528⟩,⟨true,6342⟩⟩,
        ⟨⟨false,641⟩,⟨false,793⟩⟩, ⟨⟨true,166⟩,⟨true,21⟩⟩], [
        ⟨⟨false,5481316055202⟩,⟨false,5483402051476⟩⟩,
        ⟨⟨true,486232437586⟩,⟨true,485640701125⟩⟩,
        ⟨⟨false,45932685266⟩,⟨false,46025335713⟩⟩, ⟨⟨true,4552037158⟩,⟨true,4539257696⟩⟩,
        ⟨⟨false,462360054⟩,⟨false,464041234⟩⟩, ⟨⟨true,48344395⟩,⟨true,48128161⟩⟩,
        ⟨⟨false,5091694⟩,⟨false,5119212⟩⟩, ⟨⟨true,549006⟩,⟨true,545442⟩⟩,
        ⟨⟨false,58971⟩,⟨false,59526⟩⟩, ⟨⟨true,6568⟩,⟨true,6382⟩⟩,
        ⟨⟨false,646⟩,⟨false,799⟩⟩, ⟨⟨true,166⟩,⟨true,22⟩⟩, ⟨⟨true,45⟩,⟨false,101⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,5886056900609⟩,⟨false,5888228516379⟩⟩, [
        ⟨⟨false,5863039749566⟩,⟨false,5865224494907⟩⟩,
        ⟨⟨true,491194751988⟩,⟨true,490572091205⟩⟩,
        ⟨⟨false,45858915819⟩,⟨false,45952646207⟩⟩, ⟨⟨true,4531775025⟩,⟨true,4518995762⟩⟩,
        ⟨⟨false,459913521⟩,⟨false,461588865⟩⟩, ⟨⟨true,48073616⟩,⟨true,47858356⟩⟩,
        ⟨⟨false,5062268⟩,⟨false,5089697⟩⟩, ⟨⟨true,545802⟩,⟨true,542213⟩⟩,
        ⟨⟨false,58606⟩,⟨false,59203⟩⟩, ⟨⟨true,6560⟩,⟨true,6326⟩⟩,
        ⟨⟨false,625⟩,⟨false,825⟩⟩, ⟨⟨true,198⟩,⟨true,5⟩⟩], [
        ⟨⟨false,5886056900609⟩,⟨false,5888228516379⟩⟩,
        ⟨⟨true,493463825988⟩,⟨true,492840414206⟩⟩,
        ⟨⟨false,46089787456⟩,⟨false,46183796797⟩⟩, ⟨⟨true,4555851310⟩,⟨true,4543021677⟩⟩,
        ⟨⟨false,462455065⟩,⟨false,464138059⟩⟩, ⟨⟨true,48346958⟩,⟨true,48130623⟩⟩,
        ⟨⟨false,5091741⟩,⟨false,5119307⟩⟩, ⟨⟨true,549038⟩,⟨true,545426⟩⟩,
        ⟨⟨false,58955⟩,⟨false,59558⟩⟩, ⟨⟨true,6600⟩,⟨true,6366⟩⟩,
        ⟨⟨false,630⟩,⟨false,831⟩⟩, ⟨⟨true,198⟩,⟨true,6⟩⟩, ⟨⟨true,61⟩,⟨false,133⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,6079227170962⟩,⟨false,6081440839039⟩⟩, [
        ⟨⟨false,6056188801385⟩,⟨false,6058415717230⟩⟩,
        ⟨⟨true,488868533233⟩,⟨true,488231639799⟩⟩,
        ⟨⟨false,45901054942⟩,⟨false,45995134885⟩⟩, ⟨⟨true,4530895793⟩,⟨true,4518105710⟩⟩,
        ⟨⟨false,459933320⟩,⟨false,461609046⟩⟩, ⟨⟨true,48073168⟩,⟨true,47857855⟩⟩,
        ⟨⟨false,5062260⟩,⟨false,5089737⟩⟩, ⟨⟨true,545819⟩,⟨true,542182⟩⟩,
        ⟨⟨false,58590⟩,⟨false,59235⟩⟩, ⟨⟨true,6577⟩,⟨true,6295⟩⟩,
        ⟨⟨false,609⟩,⟨false,857⟩⟩, ⟨⟨true,215⟩,⟨false,26⟩⟩], [
        ⟨⟨false,6079227170962⟩,⟨false,6081440839039⟩⟩,
        ⟨⟨true,491137163524⟩,⟨true,490499521753⟩⟩,
        ⟨⟨false,46131936573⟩,⟨false,46226295472⟩⟩, ⟨⟨true,4554971842⟩,⟨true,4542131385⟩⟩,
        ⟨⟨false,462474870⟩,⟨false,464158246⟩⟩, ⟨⟨true,48346510⟩,⟨true,48130122⟩⟩,
        ⟨⟨false,5091733⟩,⟨false,5119347⟩⟩, ⟨⟨true,549055⟩,⟨true,545395⟩⟩,
        ⟨⟨false,58939⟩,⟨false,59590⟩⟩, ⟨⟨true,6617⟩,⟨true,6335⟩⟩,
        ⟨⟨false,614⟩,⟨false,863⟩⟩, ⟨⟨true,215⟩,⟨false,25⟩⟩, ⟨⟨true,77⟩,⟨false,165⟩⟩,
        ⟨⟨true,145⟩,⟨false,95⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,6168415850733⟩,⟨false,6170658172131⟩⟩, [
        ⟨⟨false,6145294486159⟩,⟨false,6147550290081⟩⟩,
        ⟨⟨true,485106898148⟩,⟨true,484463429755⟩⟩,
        ⟨⟨false,46066462642⟩,⟨false,46161058492⟩⟩, ⟨⟨true,4523338888⟩,⟨true,4510515906⟩⟩,
        ⟨⟨false,460290518⟩,⟨false,461968436⟩⟩, ⟨⟨true,48055788⟩,⟨true,47840307⟩⟩,
        ⟨⟨false,5063105⟩,⟨false,5090638⟩⟩, ⟨⟨true,545797⟩,⟨true,542112⟩⟩,
        ⟨⟨false,58574⟩,⟨false,59267⟩⟩, ⟨⟨true,6593⟩,⟨true,6263⟩⟩,
        ⟨⟨false,593⟩,⟨false,889⟩⟩, ⟨⟨true,231⟩,⟨false,58⟩⟩], [
        ⟨⟨false,6168415850733⟩,⟨false,6170658172131⟩⟩,
        ⟨⟨true,487371737081⟩,⟨true,486727525358⟩⟩,
        ⟨⟨false,46297523573⟩,⟨false,46392398290⟩⟩, ⟨⟨true,4547406207⟩,⟨true,4534532839⟩⟩,
        ⟨⟨false,462832506⟩,⟨false,464518074⟩⟩, ⟨⟨true,48329109⟩,⟨true,48112552⟩⟩,
        ⟨⟨false,5092579⟩,⟨false,5120249⟩⟩, ⟨⟨true,549033⟩,⟨true,545325⟩⟩,
        ⟨⟨false,58923⟩,⟨false,59622⟩⟩, ⟨⟨true,6633⟩,⟨true,6303⟩⟩,
        ⟨⟨false,598⟩,⟨false,895⟩⟩, ⟨⟨true,231⟩,⟨false,57⟩⟩, ⟨⟨true,93⟩,⟨false,197⟩⟩,
        ⟨⟨true,161⟩,⟨false,127⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,6208254629600⟩,⟨false,6210513951961⟩⟩, [
        ⟨⟨false,6185026604182⟩,⟨false,6187299574784⟩⟩,
        ⟨⟨true,482220546474⟩,⟨true,481573933638⟩⟩,
        ⟨⟨false,46279103245⟩,⟨false,46374126488⟩⟩, ⟨⟨true,4507451124⟩,⟨true,4494583250⟩⟩,
        ⟨⟨false,461493993⟩,⟨false,463176241⟩⟩, ⟨⟨true,47963446⟩,⟨true,47747510⟩⟩,
        ⟨⟨false,5070262⟩,⟨false,5097875⟩⟩, ⟨⟨true,545258⟩,⟨true,541521⟩⟩,
        ⟨⟨false,58594⟩,⟨false,59335⟩⟩, ⟨⟨true,6609⟩,⟨true,6231⟩⟩,
        ⟨⟨false,577⟩,⟨false,921⟩⟩, ⟨⟨true,247⟩,⟨false,90⟩⟩], [
        ⟨⟨false,6208254629600⟩,⟨false,6210513951961⟩⟩,
        ⟨⟨true,484477416278⟩,⟨true,483830065006⟩⟩,
        ⟨⟨false,46510767840⟩,⟨false,46606070061⟩⟩, ⟨⟨true,4531472105⟩,⟨true,4518553810⟩⟩,
        ⟨⟨false,464039580⟩,⟨false,465729486⟩⟩, ⟨⟨true,48236484⟩,⟨true,48019469⟩⟩,
        ⟨⟨false,5099758⟩,⟨false,5127509⟩⟩, ⟨⟨true,548492⟩,⟨true,544733⟩⟩,
        ⟨⟨false,58943⟩,⟨false,59690⟩⟩, ⟨⟨true,6649⟩,⟨true,6271⟩⟩,
        ⟨⟨false,582⟩,⟨false,927⟩⟩, ⟨⟨true,247⟩,⟨false,89⟩⟩, ⟨⟨true,109⟩,⟨false,229⟩⟩,
        ⟨⟨true,177⟩,⟨false,159⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,6225470501958⟩,⟨false,6227739019871⟩⟩, [
        ⟨⟨false,6202150061447⟩,⟨false,6204432311642⟩⟩,
        ⟨⟨true,480451313434⟩,⟨true,479802983566⟩⟩,
        ⟨⟨false,46463196782⟩,⟨false,46558503862⟩⟩, ⟨⟨true,4488158995⟩,⟨true,4475249026⟩⟩,
        ⟨⟨false,463530192⟩,⟨false,465218098⟩⟩, ⟨⟨true,47747027⟩,⟨true,47530347⟩⟩,
        ⟨⟨false,5093404⟩,⟨false,5121149⟩⟩, ⟨⟨true,542786⟩,⟨true,538990⟩⟩,
        ⟨⟨false,58841⟩,⟨false,59631⟩⟩, ⟨⟨true,6605⟩,⟨true,6179⟩⟩,
        ⟨⟨false,561⟩,⟨false,953⟩⟩, ⟨⟨true,263⟩,⟨false,122⟩⟩], [
        ⟨⟨false,6225470501958⟩,⟨false,6227739019871⟩⟩,
        ⟨⟨true,482698497695⟩,⟨true,482049433009⟩⟩,
        ⟨⟨false,46695883603⟩,⟨false,46791470051⟩⟩, ⟨⟨true,4512071318⟩,⟨true,4499110827⟩⟩,
        ⟨⟨false,466087407⟩,⟨false,467782990⟩⟩, ⟨⟨true,48018813⟩,⟨true,47801051⟩⟩,
        ⟨⟨false,5123032⟩,⟨false,5150920⟩⟩, ⟨⟨true,546005⟩,⟨true,542186⟩⟩,
        ⟨⟨false,59191⟩,⟨false,59987⟩⟩, ⟨⟨true,6645⟩,⟨true,6218⟩⟩,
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
        (hz : (⟨⟨true,866922629593⟩,⟨true,856350402402⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 2 bands d0 d1 θ :=
    enclose (p := 2) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,866922629593⟩,⟨true,856350402402⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA112) (ab := accB112)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z11B0
