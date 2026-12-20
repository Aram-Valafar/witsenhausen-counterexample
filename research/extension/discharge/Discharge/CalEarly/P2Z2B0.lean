import Discharge.CalEarly.P2Z2D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z2B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P2Z2D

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

private def midA : Iv := ⟨⟨false,14545533810663⟩,⟨false,14547614387099⟩⟩
private def halfA : Iv := ⟨⟨false,3793365226641⟩,⟨false,3793413505784⟩⟩
private def midB : Iv := ⟨⟨false,22343435036665⟩,⟨false,22345632278075⟩⟩
private def halfB : Iv := ⟨⟨false,4004535999357⟩,⟨false,4004604385198⟩⟩
private def midDiff : Iv := ⟨⟨true,7798017890978⟩,⟨true,7797901226000⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3883601703277⟩,⟨true,3883542354237⟩⟩,
    ⟨⟨false,129375586343⟩,⟨false,129376023987⟩⟩, ⟨⟨false,811800034⟩,⟨false,811898229⟩⟩,
    ⟨⟨true,15788596⟩,⟨true,15787555⟩⟩, ⟨⟨true,769130⟩,⟨true,769060⟩⟩,
    ⟨⟨false,15109⟩,⟨false,15116⟩⟩, ⟨⟨false,808⟩,⟨false,812⟩⟩, ⟨⟨true,10⟩,⟨true,8⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3883538636764⟩,⟨false,3883605453316⟩⟩,
    ⟨⟨false,131894471367⟩,⟨false,131895475838⟩⟩, ⟨⟨false,1164536843⟩,⟨false,1164634823⟩⟩,
    ⟨⟨true,13633029⟩,⟨true,13632878⟩⟩, ⟨⟨true,1033391⟩,⟨true,1033291⟩⟩,
    ⟨⟨false,11015⟩,⟨false,11019⟩⟩, ⟨⟨false,1329⟩,⟨false,1334⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1136133084157⟩,⟨false,1136453643441⟩⟩, [
        ⟨⟨false,1130038812351⟩,⟨false,1130362958057⟩⟩,
        ⟨⟨true,116869705795⟩,⟨true,116767102704⟩⟩,
        ⟨⟨false,12142219782⟩,⟨false,12160617888⟩⟩, ⟨⟨true,1273209886⟩,⟨true,1270419591⟩⟩,
        ⟨⟨false,133712724⟩,⟨false,134103479⟩⟩, ⟨⟨true,14205882⟩,⟨true,14153576⟩⟩,
        ⟨⟨false,1506284⟩,⟨false,1513107⟩⟩, ⟨⟨true,162016⟩,⟨true,161113⟩⟩,
        ⟨⟨false,17303⟩,⟨false,17445⟩⟩, ⟨⟨true,1905⟩,⟨true,1848⟩⟩,
        ⟨⟨false,179⟩,⟨false,228⟩⟩, ⟨⟨true,47⟩,⟨false,2⟩⟩], [
        ⟨⟨false,1136133084157⟩,⟨false,1136453643441⟩⟩,
        ⟨⟨true,117507419669⟩,⟨true,117404754718⟩⟩,
        ⟨⟨false,12209335179⟩,⟨false,12227788645⟩⟩, ⟨⟨true,1280325645⟩,⟨true,1277524017⟩⟩,
        ⟨⟨false,134468834⟩,⟨false,134861414⟩⟩, ⟨⟨true,14287028⟩,⟨true,14234463⟩⟩,
        ⟨⟨false,1514979⟩,⟨false,1521836⟩⟩, ⟨⟨true,162958⟩,⟨true,162055⟩⟩,
        ⟨⟨false,17406⟩,⟨false,17547⟩⟩, ⟨⟨true,1917⟩,⟨true,1858⟩⟩,
        ⟨⟨false,179⟩,⟨false,228⟩⟩, ⟨⟨true,47⟩,⟨false,2⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1923857922581⟩,⟨false,1924350530700⟩⟩, [
        ⟨⟨false,1915546851767⟩,⟨false,1916045122290⟩⟩,
        ⟨⟨true,175497983928⟩,⟨true,175333965727⟩⟩,
        ⟨⟨false,16562882580⟩,⟨false,16589929258⟩⟩, ⟨⟨true,1611790553⟩,⟨true,1608006524⟩⟩,
        ⟨⟨false,159775906⟩,⟨false,160271197⟩⟩, ⟨⟨true,16249037⟩,⟨true,16186219⟩⟩,
        ⟨⟨false,1666272⟩,⟨false,1674152⟩⟩, ⟨⟨true,174831⟩,⟨true,173801⟩⟩,
        ⟨⟨false,18293⟩,⟨false,18493⟩⟩, ⟨⟨true,2011⟩,⟨true,1905⟩⟩,
        ⟨⟨false,165⟩,⟨false,262⟩⟩, ⟨⟨true,79⟩,⟨false,18⟩⟩], [
        ⟨⟨false,1923857922581⟩,⟨false,1924350530700⟩⟩,
        ⟨⟨true,176305000197⟩,⟨true,176140908927⟩⟩,
        ⟨⟨false,16643068314⟩,⟨false,16670185267⟩⟩, ⟨⟨true,1619928020⟩,⟨true,1616130331⟩⟩,
        ⟨⟨false,160612261⟩,⟨false,161109660⟩⟩, ⟨⟨true,16336584⟩,⟨true,16273473⟩⟩,
        ⟨⟨false,1675476⟩,⟨false,1683392⟩⟩, ⟨⟨true,175815⟩,⟨true,174782⟩⟩,
        ⟨⟨false,18403⟩,⟨false,18599⟩⟩, ⟨⟨true,2024⟩,⟨true,1916⟩⟩,
        ⟨⟨false,165⟩,⟨false,262⟩⟩, ⟨⟨true,79⟩,⟨false,18⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2454043518528⟩,⟨false,2454618443705⟩⟩, [
        ⟨⟨false,2445161930461⟩,⟨false,2445743414326⟩⟩,
        ⟨⟨true,199680954179⟩,⟨true,199480178454⟩⟩,
        ⟨⟨false,17700587266⟩,⟨false,17731124097⟩⟩, ⟨⟨true,1667237699⟩,⟨true,1663189855⟩⟩,
        ⟨⟨false,162519931⟩,⟨false,163033520⟩⟩, ⟨⟨true,16389602⟩,⟨true,16325540⟩⟩,
        ⟨⟨false,1673451⟩,⟨false,1681445⟩⟩, ⟨⟨true,175237⟩,⟨true,174156⟩⟩,
        ⟨⟨false,18291⟩,⟨false,18541⟩⟩, ⟨⟨true,2043⟩,⟨true,1889⟩⟩,
        ⟨⟨false,149⟩,⟨false,294⟩⟩, ⟨⟨true,111⟩,⟨false,34⟩⟩], [
        ⟨⟨false,2454043518528⟩,⟨false,2454618443705⟩⟩,
        ⟨⟨true,200515648561⟩,⟨true,200314793706⟩⟩,
        ⟨⟨false,17782149020⟩,⟨false,17812759066⟩⟩, ⟨⟨true,1675445334⟩,⟨true,1671383527⟩⟩,
        ⟨⟨false,163359894⟩,⟨false,163875620⟩⟩, ⟨⟨true,16477339⟩,⟨true,16412980⟩⟩,
        ⟨⟨false,1682667⟩,⟨false,1690696⟩⟩, ⟨⟨true,176221⟩,⟨true,175137⟩⟩,
        ⟨⟨false,18401⟩,⟨false,18647⟩⟩, ⟨⟨true,2056⟩,⟨true,1900⟩⟩,
        ⟨⟨false,149⟩,⟨false,294⟩⟩, ⟨⟨true,111⟩,⟨false,34⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2800452643944⟩,⟨false,2801059679334⟩⟩, [
        ⟨⟨false,2791511784954⟩,⟨false,2792125542944⟩⟩,
        ⟨⟨true,205394747181⟩,⟨true,205171686553⟩⟩,
        ⟨⟨false,17818484239⟩,⟨false,17849949906⟩⟩, ⟨⟨true,1669976784⟩,⟨true,1665895850⟩⟩,
        ⟨⟨false,162585643⟩,⟨false,163100406⟩⟩, ⟨⟨true,16391316⟩,⟨true,16327178⟩⟩,
        ⟨⟨false,1673474⟩,⟨false,1681516⟩⟩, ⟨⟨true,175269⟩,⟨true,174140⟩⟩,
        ⟨⟨false,18275⟩,⟨false,18573⟩⟩, ⟨⟨true,2075⟩,⟨true,1873⟩⟩,
        ⟨⟨false,133⟩,⟨false,326⟩⟩, ⟨⟨true,143⟩,⟨false,50⟩⟩], [
        ⟨⟨false,2800452643944⟩,⟨false,2801059679334⟩⟩,
        ⟨⟨true,206230804514⟩,⟨true,206007661794⟩⟩,
        ⟨⟨false,17900079026⟩,⟨false,17931618150⟩⟩, ⟨⟨true,1678185259⟩,⟨true,1674090358⟩⟩,
        ⟨⟨false,163425630⟩,⟨false,163942528⟩⟩, ⟨⟨true,16479053⟩,⟨true,16414618⟩⟩,
        ⟨⟨false,1682690⟩,⟨false,1690767⟩⟩, ⟨⟨true,176253⟩,⟨true,175121⟩⟩,
        ⟨⟨false,18385⟩,⟨false,18679⟩⟩, ⟨⟨true,2088⟩,⟨true,1884⟩⟩,
        ⟨⟨false,133⟩,⟨false,326⟩⟩, ⟨⟨true,143⟩,⟨false,50⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,3020159915954⟩,⟨false,3020788134231⟩⟩, [
        ⟨⟨false,3011192919026⟩,⟨false,3011827977163⟩⟩,
        ⟨⟨true,202571648772⟩,⟨true,202334723726⟩⟩,
        ⟨⟨false,17870440377⟩,⟨false,17902298627⟩⟩, ⟨⟨true,1668884843⟩,⟨true,1664791273⟩⟩,
        ⟨⟨false,162610287⟩,⟨false,163125495⟩⟩, ⟨⟨true,16390751⟩,⟨true,16326559⟩⟩,
        ⟨⟨false,1673469⟩,⟨false,1681559⟩⟩, ⟨⟨true,175285⟩,⟨true,174108⟩⟩,
        ⟨⟨false,18259⟩,⟨false,18605⟩⟩, ⟨⟨true,2091⟩,⟨true,1841⟩⟩,
        ⟨⟨false,117⟩,⟨false,358⟩⟩, ⟨⟨true,159⟩,⟨false,82⟩⟩], [
        ⟨⟨false,3020159915954⟩,⟨false,3020788134231⟩⟩,
        ⟨⟨true,203407155260⟩,⟨true,203170151416⟩⟩,
        ⟨⟨false,17952047565⟩,⟨false,17983979337⟩⟩, ⟨⟨true,1677093027⟩,⟨true,1672985484⟩⟩,
        ⟨⟨false,163450280⟩,⟨false,163967624⟩⟩, ⟨⟨true,16478488⟩,⟨true,16413999⟩⟩,
        ⟨⟨false,1682685⟩,⟨false,1690810⟩⟩, ⟨⟨true,176269⟩,⟨true,175089⟩⟩,
        ⟨⟨false,18369⟩,⟨false,18711⟩⟩, ⟨⟨true,2104⟩,⟨true,1852⟩⟩,
        ⟨⟨false,117⟩,⟨false,358⟩⟩, ⟨⟨true,159⟩,⟨false,82⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩,
        ⟨⟨true,144⟩,⟨false,96⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,3155426574414⟩,⟨false,3156078825885⟩⟩, [
        ⟨⟨false,3146332934644⟩,⟨false,3146992332954⟩⟩,
        ⟨⟨true,196844327791⟩,⟨true,196598514590⟩⟩,
        ⟨⟨false,18122944975⟩,⟨false,18155478247⟩⟩, ⟨⟨true,1657342815⟩,⟨true,1653202464⟩⟩,
        ⟨⟨false,163155009⟩,⟨false,163673380⟩⟩, ⟨⟨true,16364339⟩,⟨true,16299913⟩⟩,
        ⟨⟨false,1674758⟩,⟨false,1682905⟩⟩, ⟨⟨true,175243⟩,⟨true,174018⟩⟩,
        ⟨⟨false,18243⟩,⟨false,18637⟩⟩, ⟨⟨true,2107⟩,⟨true,1809⟩⟩,
        ⟨⟨false,101⟩,⟨false,390⟩⟩, ⟨⟨true,175⟩,⟨false,114⟩⟩], [
        ⟨⟨false,3155426574414⟩,⟨false,3156078825885⟩⟩,
        ⟨⟨true,197674044181⟩,⟨true,197428160342⟩⟩,
        ⟨⟨false,18204825558⟩,⟨false,18237432195⟩⟩, ⟨⟨true,1665537747⟩,⟨true,1661383385⟩⟩,
        ⟨⟨false,163995662⟩,⟨false,164516170⟩⟩, ⟨⟨true,16452043⟩,⟨true,16387320⟩⟩,
        ⟨⟨false,1683977⟩,⟨false,1692158⟩⟩, ⟨⟨true,176227⟩,⟨true,174999⟩⟩,
        ⟨⟨false,18353⟩,⟨false,18743⟩⟩, ⟨⟨true,2120⟩,⟨true,1820⟩⟩,
        ⟨⟨false,101⟩,⟨false,390⟩⟩, ⟨⟨true,175⟩,⟨false,114⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩,
        ⟨⟨true,160⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,3236270018958⟩,⟨false,3236943313511⟩⟩, [
        ⟨⟨false,3226963311198⟩,⟨false,3227644050732⟩⟩,
        ⟨⟨true,191031924224⟩,⟨true,190780288298⟩⟩,
        ⟨⟨false,18547813225⟩,⟨false,18581100696⟩⟩, ⟨⟨true,1625857682⟩,⟨true,1621640123⟩⟩,
        ⟨⟨false,165518960⟩,⟨false,166045192⟩⟩, ⟨⟨true,16184639⟩,⟨true,16119406⟩⟩,
        ⟨⟨false,1688563⟩,⟨false,1696820⟩⟩, ⟨⟨true,174191⟩,⟨true,172913⟩⟩,
        ⟨⟨false,18303⟩,⟨false,18746⟩⟩, ⟨⟨true,2122⟩,⟨true,1776⟩⟩, ⟨⟨false,85⟩,⟨false,422⟩⟩,
        ⟨⟨true,191⟩,⟨false,146⟩⟩], [
        ⟨⟨false,3236270018958⟩,⟨false,3236943313511⟩⟩,
        ⟨⟨true,191845851857⟩,⟨true,191594154021⟩⟩,
        ⟨⟨false,18630879486⟩,⟨false,18664240313⟩⟩, ⟨⟨true,1633962458⟩,⟨true,1629730823⟩⟩,
        ⟨⟨false,166366550⟩,⟨false,166894927⟩⟩, ⟨⟨true,16271802⟩,⟨true,16206270⟩⟩,
        ⟨⟨false,1697826⟩,⟨false,1706118⟩⟩, ⟨⟨true,175173⟩,⟨true,173891⟩⟩,
        ⟨⟨false,18413⟩,⟨false,18853⟩⟩, ⟨⟨true,2135⟩,⟨true,1787⟩⟩, ⟨⟨false,85⟩,⟨false,422⟩⟩,
        ⟨⟨true,191⟩,⟨false,146⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩, ⟨⟨true,176⟩,⟨false,160⟩⟩,
        ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,3283173656683⟩,⟨false,3283863099259⟩⟩, [
        ⟨⟨false,3273621765792⟩,⟨false,3274318867335⟩⟩,
        ⟨⟨true,186274456059⟩,⟨true,186018965124⟩⟩,
        ⟨⟨false,19036306154⟩,⟨false,19070274539⟩⟩, ⟨⟨true,1575344734⟩,⟨true,1571030140⟩⟩,
        ⟨⟨false,170778701⟩,⟨false,171317644⟩⟩, ⟨⟨true,15633280⟩,⟨true,15566343⟩⟩,
        ⟨⟨false,1746731⟩,⟨false,1755231⟩⟩, ⟨⟨true,168035⟩,⟨true,166686⟩⟩,
        ⟨⟨false,18940⟩,⟨false,19435⟩⟩, ⟨⟨true,2075⟩,⟨true,1681⟩⟩, ⟨⟨false,70⟩,⟨false,455⟩⟩,
        ⟨⟨true,207⟩,⟨false,178⟩⟩], [
        ⟨⟨false,3283173656683⟩,⟨false,3283863099259⟩⟩,
        ⟨⟨true,187063030814⟩,⟨true,186807483969⟩⟩,
        ⟨⟨false,19122012435⟩,⟨false,19156054827⟩⟩, ⟨⟨true,1583172718⟩,⟨true,1578843871⟩⟩,
        ⟨⟨false,171655498⟩,⟨false,172196629⟩⟩, ⟨⟨true,15717341⟩,⟨true,15650099⟩⟩,
        ⟨⟨false,1756324⟩,⟨false,1764863⟩⟩, ⟨⟨true,168983⟩,⟨true,167629⟩⟩,
        ⟨⟨false,19054⟩,⟨false,19544⟩⟩, ⟨⟨true,2087⟩,⟨true,1691⟩⟩, ⟨⟨false,70⟩,⟨false,455⟩⟩,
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
    ⟨true, ⟨⟨false,3035966457838⟩,⟨false,3037247518134⟩⟩, [
        ⟨⟨false,3018877639644⟩,⟨false,3020166791372⟩⟩,
        ⟨⟨true,319949401557⟩,⟨true,319589901928⟩⟩,
        ⟨⟨false,34039194097⟩,⟨false,34102727273⟩⟩, ⟨⟨true,3656467625⟩,⟨true,3646796264⟩⟩,
        ⟨⟨false,392901958⟩,⟨false,394269987⟩⟩, ⟨⟨true,42743491⟩,⟨true,42558063⟩⟩,
        ⟨⟨false,4633202⟩,⟨false,4657682⟩⟩, ⟨⟨true,510008⟩,⟨true,506811⟩⟩,
        ⟨⟨false,55674⟩,⟨false,56114⟩⟩, ⟨⟨true,6215⟩,⟨true,6126⟩⟩,
        ⟨⟨false,657⟩,⟨false,710⟩⟩, ⟨⟨true,102⟩,⟨true,53⟩⟩], [
        ⟨⟨false,3035966457838⟩,⟨false,3037247518134⟩⟩,
        ⟨⟨true,321780845255⟩,⟨true,321420772210⟩⟩,
        ⟨⟨false,34236456168⟩,⟨false,34300214541⟩⟩, ⟨⟨true,3677878166⟩,⟨true,3668163812⟩⟩,
        ⟨⟨false,395228271⟩,⟨false,396603110⟩⟩, ⟨⟨true,42998967⟩,⟨true,42812543⟩⟩,
        ⟨⟨false,4661165⟩,⟨false,4685782⟩⟩, ⟨⟨true,513114⟩,⟨true,509897⟩⟩,
        ⟨⟨false,56015⟩,⟨false,56457⟩⟩, ⟨⟨true,6255⟩,⟨true,6163⟩⟩,
        ⟨⟨false,661⟩,⟨false,716⟩⟩, ⟨⟨true,102⟩,⟨true,53⟩⟩, ⟨⟨true,13⟩,⟨false,37⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,4638587478420⟩,⟨false,4640430802755⟩⟩, [
        ⟨⟨false,4616718928230⟩,⟨false,4618574301940⟩⟩,
        ⟨⟨true,442786149684⟩,⟨true,442264302780⟩⟩,
        ⟨⟨false,43568509177⟩,⟨false,43654631608⟩⟩, ⟨⟨true,4407521936⟩,⟨true,4395234644⟩⟩,
        ⟨⟨false,452290309⟩,⟨false,453937356⟩⟩, ⟨⟨true,47529067⟩,⟨true,47315161⟩⟩,
        ⟨⟨false,5017533⟩,⟨false,5044872⟩⟩, ⟨⟨true,541597⟩,⟨true,538092⟩⟩,
        ⟨⟨false,58222⟩,⟨false,58727⟩⟩, ⟨⟨true,6454⟩,⟨true,6315⟩⟩,
        ⟨⟨false,652⟩,⟨false,755⟩⟩, ⟨⟨true,134⟩,⟨true,37⟩⟩], [
        ⟨⟨false,4638587478420⟩,⟨false,4640430802755⟩⟩,
        ⟨⟨true,444993120795⟩,⟨true,444470585541⟩⟩,
        ⟨⟨false,43795560899⟩,⟨false,43881953549⟩⟩, ⟨⟨true,4431325402⟩,⟨true,4418988463⟩⟩,
        ⟨⟨false,454809422⟩,⟨false,456464082⟩⟩, ⟨⟨true,47800328⟩,⟨true,47585343⟩⟩,
        ⟨⟨false,5046784⟩,⟨false,5074264⟩⟩, ⟨⟨true,544810⟩,⟨true,541281⟩⟩,
        ⟨⟨false,58571⟩,⟨false,59078⟩⟩, ⟨⟨true,6494⟩,⟨true,6353⟩⟩,
        ⟨⟨false,657⟩,⟨false,761⟩⟩, ⟨⟨true,134⟩,⟨true,37⟩⟩, ⟨⟨true,29⟩,⟨false,69⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,5457053868341⟩,⟨false,5459126733032⟩⟩, [
        ⟨⟨false,5434234572793⟩,⟨false,5436320881325⟩⟩,
        ⟨⟨true,481618874815⟩,⟨true,481024758528⟩⟩,
        ⟨⟨false,45463951489⟩,⟨false,45556924746⟩⟩, ⟨⟨true,4503269256⟩,⟨true,4490455818⟩⟩,
        ⟨⟨false,457184825⟩,⟨false,458869106⟩⟩, ⟨⟨true,47788074⟩,⟨true,47571606⟩⟩,
        ⟨⟨false,5031170⟩,⟨false,5058709⟩⟩, ⟨⟨true,542367⟩,⟨true,538805⟩⟩,
        ⟨⟨false,58241⟩,⟨false,58795⟩⟩, ⟨⟨true,6486⟩,⟨true,6299⟩⟩,
        ⟨⟨false,636⟩,⟨false,787⟩⟩, ⟨⟨true,166⟩,⟨true,21⟩⟩], [
        ⟨⟨false,5457053868341⟩,⟨false,5459126733032⟩⟩,
        ⟨⟨true,483873632297⟩,⟨true,483278803472⟩⟩,
        ⟨⟨false,45693458287⟩,⟨false,45786708167⟩⟩, ⟨⟨true,4527201990⟩,⟨true,4514338277⟩⟩,
        ⟨⟨false,459710788⟩,⟨false,461402730⟩⟩, ⟨⟨true,48059708⟩,⟨true,47842157⟩⟩,
        ⟨⟨false,5060440⟩,⟨false,5088124⟩⟩, ⟨⟨true,545582⟩,⟨true,541995⟩⟩,
        ⟨⟨false,58590⟩,⟨false,59146⟩⟩, ⟨⟨true,6526⟩,⟨true,6337⟩⟩,
        ⟨⟨false,641⟩,⟨false,793⟩⟩, ⟨⟨true,166⟩,⟨true,21⟩⟩, ⟨⟨true,45⟩,⟨false,101⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,5861449940689⟩,⟨false,5863608050266⟩⟩, [
        ⟨⟨false,5838551780852⟩,⟨false,5840723551352⟩⟩,
        ⟨⟨true,488839413126⟩,⟨true,488213206846⟩⟩,
        ⟨⟨false,45620752706⟩,⟨false,45715098763⟩⟩, ⟨⟨true,4507075536⟩,⟨true,4494211498⟩⟩,
        ⟨⟨false,457279600⟩,⟨false,458965711⟩⟩, ⟨⟨true,47790633⟩,⟨true,47574060⟩⟩,
        ⟨⟨false,5031217⟩,⟨false,5058804⟩⟩, ⟨⟨true,542399⟩,⟨true,538789⟩⟩,
        ⟨⟨false,58225⟩,⟨false,58827⟩⟩, ⟨⟨true,6518⟩,⟨true,6283⟩⟩,
        ⟨⟨false,620⟩,⟨false,819⟩⟩, ⟨⟨true,198⟩,⟨true,5⟩⟩], [
        ⟨⟨false,5861449940689⟩,⟨false,5863608050266⟩⟩,
        ⟨⟨true,491096063760⟩,⟨true,490469140216⟩⟩,
        ⟨⟨false,45850307167⟩,⟨false,45944930225⟩⟩, ⟨⟨true,4531009531⟩,⟨true,4518095201⟩⟩,
        ⟨⟨false,459805596⟩,⟨false,461499368⟩⟩, ⟨⟨true,48062267⟩,⟨true,47844613⟩⟩,
        ⟨⟨false,5060487⟩,⟨false,5088219⟩⟩, ⟨⟨true,545614⟩,⟨true,541979⟩⟩,
        ⟨⟨false,58574⟩,⟨false,59178⟩⟩, ⟨⟨true,6558⟩,⟨true,6321⟩⟩,
        ⟨⟨false,625⟩,⟨false,825⟩⟩, ⟨⟨true,198⟩,⟨true,5⟩⟩, ⟨⟨true,61⟩,⟨false,133⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,6054750310823⟩,⟨false,6056950352462⟩⟩, [
        ⟨⟨false,6031830909603⟩,⟨false,6034044733124⟩⟩,
        ⟨⟨true,486511045602⟩,⟨true,485870379400⟩⟩,
        ⟨⟨false,45662931914⟩,⟨false,45757633216⟩⟩, ⟨⟨true,4506195488⟩,⟨true,4493320471⟩⟩,
        ⟨⟨false,457299415⟩,⟨false,458985914⟩⟩, ⟨⟨true,47790185⟩,⟨true,47573559⟩⟩,
        ⟨⟨false,5031209⟩,⟨false,5058844⟩⟩, ⟨⟨true,542416⟩,⟨true,538758⟩⟩,
        ⟨⟨false,58209⟩,⟨false,58859⟩⟩, ⟨⟨true,6535⟩,⟨true,6252⟩⟩,
        ⟨⟨false,604⟩,⟨false,851⟩⟩, ⟨⟨true,215⟩,⟨false,26⟩⟩], [
        ⟨⟨false,6054750310823⟩,⟨false,6056950352462⟩⟩,
        ⟨⟨true,488767252068⟩,⟨true,488125871289⟩⟩,
        ⟨⟨false,45892496377⟩,⟨false,45987474690⟩⟩, ⟨⟨true,4530129250⟩,⟨true,4517203934⟩⟩,
        ⟨⟨false,459825418⟩,⟨false,461519577⟩⟩, ⟨⟨true,48061819⟩,⟨true,47844112⟩⟩,
        ⟨⟨false,5060479⟩,⟨false,5088259⟩⟩, ⟨⟨true,545631⟩,⟨true,541948⟩⟩,
        ⟨⟨false,58558⟩,⟨false,59210⟩⟩, ⟨⟨true,6575⟩,⟨true,6290⟩⟩,
        ⟨⟨false,609⟩,⟨false,857⟩⟩, ⟨⟨true,215⟩,⟨false,26⟩⟩, ⟨⟨true,77⟩,⟨false,165⟩⟩,
        ⟨⟨true,145⟩,⟨false,95⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,6144137099955⟩,⟨false,6146365785287⟩⟩, [
        ⟨⟨false,6121134520512⟩,⟨false,6123377227293⟩⟩,
        ⟨⟨true,482741170454⟩,⟨true,482093811822⟩⟩,
        ⟨⟨false,45828696214⟩,⟨false,45923923134⟩⟩, ⟨⟨true,4498622622⟩,⟨true,4485714059⟩⟩,
        ⟨⟨false,457657351⟩,⟨false,459346080⟩⟩, ⟨⟨true,47772772⟩,⟨true,47555973⟩⟩,
        ⟨⟨false,5032056⟩,⟨false,5059746⟩⟩, ⟨⟨true,542394⟩,⟨true,538688⟩⟩,
        ⟨⟨false,58193⟩,⟨false,58891⟩⟩, ⟨⟨true,6551⟩,⟨true,6220⟩⟩,
        ⟨⟨false,588⟩,⟨false,883⟩⟩, ⟨⟨true,231⟩,⟨false,58⟩⟩], [
        ⟨⟨false,6144137099955⟩,⟨false,6146365785287⟩⟩,
        ⟨⟨true,484993577358⟩,⟨true,484345509271⟩⟩,
        ⟨⟨false,46058440358⟩,⟨false,46153944195⟩⟩, ⟨⟨true,4522547633⟩,⟨true,4509588759⟩⟩,
        ⟨⟨false,460183792⟩,⟨false,461880182⟩⟩, ⟨⟨true,48044386⟩,⟨true,47826502⟩⟩,
        ⟨⟨false,5061327⟩,⟨false,5089162⟩⟩, ⟨⟨true,545609⟩,⟨true,541878⟩⟩,
        ⟨⟨false,58542⟩,⟨false,59242⟩⟩, ⟨⟨true,6591⟩,⟨true,6258⟩⟩,
        ⟨⟨false,593⟩,⟨false,889⟩⟩, ⟨⟨true,231⟩,⟨false,58⟩⟩, ⟨⟨true,93⟩,⟨false,197⟩⟩,
        ⟨⟨true,161⟩,⟨false,127⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,6184126926325⟩,⟨false,6186372642259⟩⟩, [
        ⟨⟨false,6161017295909⟩,⟨false,6163277202964⟩⟩,
        ⟨⟨true,479844113025⟩,⟨true,479193551936⟩⟩,
        ⟨⟨false,46042107942⟩,⟨false,46137770501⟩⟩, ⟨⟨true,4482678577⟩,⟨true,4469724223⟩⟩,
        ⟨⟨false,458864987⟩,⟨false,460558134⟩⟩, ⟨⟨true,47680118⟩,⟨true,47462856⟩⟩,
        ⟨⟨false,5039235⟩,⟨false,5067009⟩⟩, ⟨⟨true,541853⟩,⟨true,538095⟩⟩,
        ⟨⟨false,58213⟩,⟨false,58959⟩⟩, ⟨⟨true,6567⟩,⟨true,6188⟩⟩,
        ⟨⟨false,572⟩,⟨false,915⟩⟩, ⟨⟨true,247⟩,⟨false,90⟩⟩], [
        ⟨⟨false,6184126926325⟩,⟨false,6186372642259⟩⟩,
        ⟨⟨true,482088522332⟩,⟨true,481437256811⟩⟩,
        ⟨⟨false,46272457854⟩,⟨false,46368397446⟩⟩, ⟨⟨true,4506557087⟩,⟨true,4493552395⟩⟩,
        ⟨⟨false,461395039⟩,⟨false,463095856⟩⟩, ⟨⟨true,47951450⟩,⟨true,47733101⟩⟩,
        ⟨⟨false,5068528⟩,⟨false,5096447⟩⟩, ⟨⟨true,545066⟩,⟨true,541283⟩⟩,
        ⟨⟨false,58562⟩,⟨false,59310⟩⟩, ⟨⟨true,6607⟩,⟨true,6226⟩⟩,
        ⟨⟨false,577⟩,⟨false,921⟩⟩, ⟨⟨true,247⟩,⟨false,90⟩⟩, ⟨⟨true,109⟩,⟨false,229⟩⟩,
        ⟨⟨true,177⟩,⟨false,159⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,6201435493903⟩,⟨false,6203690438942⟩⟩, [
        ⟨⟨false,6178232968563⟩,⟨false,6180502191280⟩⟩,
        ⟨⟨true,478065542316⟩,⟨true,477413236064⟩⟩,
        ⟨⟨false,46227153255⟩,⟨false,46323105301⟩⟩, ⟨⟨true,4463288782⟩,⟨true,4450291471⟩⟩,
        ⟨⟨false,460911271⟩,⟨false,462610195⟩⟩, ⟨⟨true,47462650⟩,⟨true,47244627⟩⟩,
        ⟨⟨false,5062485⟩,⟨false,5090395⟩⟩, ⟨⟨true,539369⟩,⟨true,535553⟩⟩,
        ⟨⟨false,58461⟩,⟨false,59256⟩⟩, ⟨⟨true,6563⟩,⟨true,6136⟩⟩,
        ⟨⟨false,556⟩,⟨false,947⟩⟩, ⟨⟨true,263⟩,⟨false,122⟩⟩], [
        ⟨⟨false,6201435493903⟩,⟨false,6203690438942⟩⟩,
        ⟨⟨true,480300216834⟩,⟨true,479647209899⟩⟩,
        ⟨⟨false,46458530476⟩,⟨false,46554759949⟩⟩, ⟨⟨true,4487058106⟩,⟨true,4474010356⟩⟩,
        ⟨⟨false,463453009⟩,⟨false,465159619⟩⟩, ⟨⟨true,47732725⟩,⟨true,47513611⟩⟩,
        ⟨⟨false,5091917⟩,⟨false,5119972⟩⟩, ⟨⟨true,542568⟩,⟨true,538725⟩⟩,
        ⟨⟨false,58811⟩,⟨false,59610⟩⟩, ⟨⟨true,6603⟩,⟨true,6171⟩⟩,
        ⟨⟨false,561⟩,⟨false,953⟩⟩, ⟨⟨true,263⟩,⟨false,122⟩⟩, ⟨⟨true,125⟩,⟨false,261⟩⟩,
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
        (hz : (⟨⟨true,1057222719015⟩,⟨true,1046650491825⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 2 bands d0 d1 θ :=
    enclose (p := 2) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,1057222719015⟩,⟨true,1046650491825⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA112) (ab := accB112)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z2B0
