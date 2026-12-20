import Discharge.CalEarly.P2Z76D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z76B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P2Z76D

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

private def midA : Iv := ⟨⟨false,14852980982684⟩,⟨false,14855060238751⟩⟩
private def halfA : Iv := ⟨⟨false,3800396815816⟩,⟨false,3800444780678⟩⟩
private def midB : Iv := ⟨⟨false,22667945522894⟩,⟨false,22670140882288⟩⟩
private def halfB : Iv := ⟨⟨false,4014567724390⟩,⟨false,4014635862863⟩⟩
private def midDiff : Iv := ⟨⟨true,7815080643538⟩,⟨true,7814964540208⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3892441337578⟩,⟨true,3892378573499⟩⟩,
    ⟨⟨false,129437742377⟩,⟨false,129438172789⟩⟩, ⟨⟨false,826303205⟩,⟨false,826401267⟩⟩,
    ⟨⟨true,15638093⟩,⟨true,15637062⟩⟩, ⟨⟨true,778520⟩,⟨true,778451⟩⟩,
    ⟨⟨false,14856⟩,⟨false,14862⟩⟩, ⟨⟨false,821⟩,⟨false,824⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3892379929883⟩,⟨false,3892440013647⟩⟩,
    ⟨⟨false,132040276873⟩,⟨false,132041273449⟩⟩, ⟨⟨false,1178992117⟩,⟨false,1179089973⟩⟩,
    ⟨⟨true,13614353⟩,⟨true,13614214⟩⟩, ⟨⟨true,1047107⟩,⟨true,1047007⟩⟩,
    ⟨⟨false,10900⟩,⟨false,10904⟩⟩, ⟨⟨false,1361⟩,⟨false,1364⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1178256927016⟩,⟨false,1178592902836⟩⟩, [
        ⟨⟨false,1171928526038⟩,⟨false,1172268557901⟩⟩,
        ⟨⟨true,121281732603⟩,⟨true,121171039889⟩⟩,
        ⟨⟨false,12607909487⟩,⟨false,12627845298⟩⟩, ⟨⟨true,1322967427⟩,⟨true,1319940535⟩⟩,
        ⟨⟨false,139007161⟩,⟨false,139431107⟩⟩, ⟨⟨true,14779269⟩,⟨true,14722539⟩⟩,
        ⟨⟨false,1567726⟩,⟨false,1575121⟩⟩, ⟨⟨true,168750⟩,⟨true,167781⟩⟩,
        ⟨⟨false,18030⟩,⟨false,18182⟩⟩, ⟨⟨true,1987⟩,⟨true,1928⟩⟩,
        ⟨⟨false,186⟩,⟨false,238⟩⟩, ⟨⟨true,49⟩,⟨false,1⟩⟩], [
        ⟨⟨false,1178256927016⟩,⟨false,1178592902836⟩⟩,
        ⟨⟨true,121944331800⟩,⟨true,121833588823⟩⟩,
        ⟨⟨false,12677686689⟩,⟨false,12697680736⟩⟩, ⟨⟨true,1330369986⟩,⟨true,1327331011⟩⟩,
        ⟨⟨false,139794168⟩,⟨false,140220058⟩⟩, ⟨⟨true,14863783⟩,⟨true,14806778⟩⟩,
        ⟨⟨false,1576782⟩,⟨false,1584219⟩⟩, ⟨⟨true,169733⟩,⟨true,168762⟩⟩,
        ⟨⟨false,18136⟩,⟨false,18289⟩⟩, ⟨⟨true,1997⟩,⟨true,1939⟩⟩,
        ⟨⟨false,187⟩,⟨false,238⟩⟩, ⟨⟨true,49⟩,⟨false,1⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1986936768753⟩,⟨false,1987451847365⟩⟩, [
        ⟨⟨false,1978328766760⟩,⟨false,1978850202953⟩⟩,
        ⟨⟨true,181521029471⟩,⟨true,181344415812⟩⟩,
        ⟨⟨false,17153429873⟩,⟨false,17182665379⟩⟩, ⟨⟨true,1671424395⟩,⟨true,1667329315⟩⟩,
        ⟨⟨false,165847060⟩,⟨false,166383282⟩⟩, ⟨⟨true,16885268⟩,⟨true,16817262⟩⟩,
        ⟨⟨false,1732718⟩,⟨false,1741237⟩⟩, ⟨⟨true,181979⟩,⟨true,180870⟩⟩,
        ⟨⟨false,19058⟩,⟨false,19265⟩⟩, ⟨⟨true,2096⟩,⟨true,1988⟩⟩,
        ⟨⟨false,172⟩,⟨false,272⟩⟩, ⟨⟨true,81⟩,⟨false,17⟩⟩], [
        ⟨⟨false,1986936768753⟩,⟨false,1987451847365⟩⟩,
        ⟨⟨true,182357855948⟩,⟨true,182181185734⟩⟩,
        ⟨⟨false,17236668032⟩,⟨false,17265977295⟩⟩, ⟨⟨true,1679880010⟩,⟨true,1675770386⟩⟩,
        ⟨⟨false,166716831⟩,⟨false,167255291⟩⟩, ⟨⟨true,16976391⟩,⟨true,16908077⟩⟩,
        ⟨⟨false,1742298⟩,⟨false,1750866⟩⟩, ⟨⟨true,183004⟩,⟨true,181896⟩⟩,
        ⟨⟨false,19167⟩,⟨false,19376⟩⟩, ⟨⟨true,2106⟩,⟨true,1999⟩⟩,
        ⟨⟨false,173⟩,⟨false,272⟩⟩, ⟨⟨true,81⟩,⟨false,17⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2525669735664⟩,⟨false,2526270146538⟩⟩, [
        ⟨⟨false,2516480623420⟩,⟨false,2517088373653⟩⟩,
        ⟨⟨true,206124464677⟩,⟨true,205908635050⟩⟩,
        ⟨⟨false,18312107230⟩,⟨false,18345060260⟩⟩, ⟨⟨true,1727963220⟩,⟨true,1723587704⟩⟩,
        ⟨⟨false,168647214⟩,⟨false,169202858⟩⟩, ⟨⟨true,17028884⟩,⟨true,16959557⟩⟩,
        ⟨⟨false,1740059⟩,⟨false,1748700⟩⟩, ⟨⟨true,182393⟩,⟨true,181233⟩⟩,
        ⟨⟨false,19058⟩,⟨false,19313⟩⟩, ⟨⟨true,2128⟩,⟨true,1972⟩⟩,
        ⟨⟨false,156⟩,⟨false,304⟩⟩, ⟨⟨true,113⟩,⟨false,33⟩⟩], [
        ⟨⟨false,2525669735664⟩,⟨false,2526270146538⟩⟩,
        ⟨⟨true,206989510678⟩,⟨true,206773619717⟩⟩,
        ⟨⟨false,18396749732⟩,⟨false,18429779537⟩⟩, ⟨⟨true,1736490514⟩,⟨true,1732100146⟩⟩,
        ⟨⟨false,169520678⟩,⟨false,170078580⟩⟩, ⟨⟨true,17120205⟩,⟨true,17050567⟩⟩,
        ⟨⟨false,1749651⟩,⟨false,1758338⟩⟩, ⟨⟨true,183419⟩,⟨true,182259⟩⟩,
        ⟨⟨false,19167⟩,⟨false,19424⟩⟩, ⟨⟨true,2138⟩,⟨true,1983⟩⟩,
        ⟨⟨false,157⟩,⟨false,304⟩⟩, ⟨⟨true,113⟩,⟨false,33⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2874031729593⟩,⟨false,2874665549414⟩⟩, [
        ⟨⟨false,2864782740848⟩,⟨false,2865424082149⟩⟩,
        ⟨⟨true,211886719182⟩,⟨true,211647303932⟩⟩,
        ⟨⟨false,18431173870⟩,⟨false,18465101880⟩⟩, ⟨⟨true,1730734181⟩,⟨true,1726324048⟩⟩,
        ⟨⟨false,168713738⟩,⟨false,169270606⟩⟩, ⟨⟨true,17030623⟩,⟨true,16961216⟩⟩,
        ⟨⟨false,1740082⟩,⟨false,1748771⟩⟩, ⟨⟨true,182425⟩,⟨true,181217⟩⟩,
        ⟨⟨false,19042⟩,⟨false,19345⟩⟩, ⟨⟨true,2160⟩,⟨true,1956⟩⟩,
        ⟨⟨false,140⟩,⟨false,336⟩⟩, ⟨⟨true,145⟩,⟨false,49⟩⟩], [
        ⟨⟨false,2874031729593⟩,⟨false,2874665549414⟩⟩,
        ⟨⟨true,212753143632⟩,⟨true,212513664207⟩⟩,
        ⟨⟨false,18515849823⟩,⟨false,18549854855⟩⟩, ⟨⟨true,1739262331⟩,⟨true,1734837332⟩⟩,
        ⟨⟨false,169587223⟩,⟨false,170146349⟩⟩, ⟨⟨true,17121945⟩,⟨true,17052226⟩⟩,
        ⟨⟨false,1749674⟩,⟨false,1758409⟩⟩, ⟨⟨true,183451⟩,⟨true,182243⟩⟩,
        ⟨⟨false,19151⟩,⟨false,19456⟩⟩, ⟨⟨true,2170⟩,⟨true,1967⟩⟩,
        ⟨⟨false,141⟩,⟨false,336⟩⟩, ⟨⟨true,145⟩,⟨false,49⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,3092673909989⟩,⟨false,3093329535080⟩⟩, [
        ⟨⟨false,3083398989796⟩,⟨false,3084062261874⟩⟩,
        ⟨⟨true,209084540614⟩,⟨true,208830610653⟩⟩,
        ⟨⟨false,18482701713⟩,⟨false,18517036541⟩⟩, ⟨⟨true,1729651803⟩,⟨true,1725228661⟩⟩,
        ⟨⟨false,168738157⟩,⟨false,169295479⟩⟩, ⟨⟨true,17030063⟩,⟨true,16960601⟩⟩,
        ⟨⟨false,1740077⟩,⟨false,1748814⟩⟩, ⟨⟨true,182441⟩,⟨true,181185⟩⟩,
        ⟨⟨false,19026⟩,⟨false,19377⟩⟩, ⟨⟨true,2176⟩,⟨true,1924⟩⟩,
        ⟨⟨false,124⟩,⟨false,368⟩⟩, ⟨⟨true,161⟩,⟨false,81⟩⟩], [
        ⟨⟨false,3092673909989⟩,⟨false,3093329535080⟩⟩,
        ⟨⟨true,209950418887⟩,⟨true,209696428086⟩⟩,
        ⟨⟨false,18567389957⟩,⟨false,18601801873⟩⟩, ⟨⟨true,1738179664⟩,⟨true,1733741650⟩⟩,
        ⟨⟨false,169611648⟩,⟨false,170171228⟩⟩, ⟨⟨true,17121385⟩,⟨true,17051611⟩⟩,
        ⟨⟨false,1749669⟩,⟨false,1758452⟩⟩, ⟨⟨true,183467⟩,⟨true,182211⟩⟩,
        ⟨⟨false,19135⟩,⟨false,19488⟩⟩, ⟨⟨true,2186⟩,⟨true,1935⟩⟩,
        ⟨⟨false,125⟩,⟨false,368⟩⟩, ⟨⟨true,161⟩,⟨false,81⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩,
        ⟨⟨true,144⟩,⟨false,96⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,3225866649776⟩,⟨false,3226546435864⟩⟩, [
        ⟨⟨false,3216467098427⟩,⟨false,3217154851950⟩⟩,
        ⟨⟨true,203447183542⟩,⟨true,203184076696⟩⟩,
        ⟨⟨false,18731158904⟩,⟨false,18766194344⟩⟩, ⟨⟨true,1718297561⟩,⟨true,1713826140⟩⟩,
        ⟨⟨false,169273931⟩,⟨false,169834496⟩⟩, ⟨⟨true,17004089⟩,⟨true,16934388⟩⟩,
        ⟨⟨false,1741346⟩,⟨false,1750140⟩⟩, ⟨⟨true,182399⟩,⟨true,181095⟩⟩,
        ⟨⟨false,19010⟩,⟨false,19409⟩⟩, ⟨⟨true,2192⟩,⟨true,1892⟩⟩,
        ⟨⟨false,108⟩,⟨false,400⟩⟩, ⟨⟨true,177⟩,⟨false,113⟩⟩], [
        ⟨⟨false,3225866649776⟩,⟨false,3226546435864⟩⟩,
        ⟨⟨true,204307365183⟩,⟨true,204044205873⟩⟩,
        ⟨⟨false,18816116081⟩,⟨false,18851228460⟩⟩, ⟨⟨true,1726812385⟩,⟨true,1722326054⟩⟩,
        ⟨⟨false,170148069⟩,⟨false,170710895⟩⟩, ⟨⟨true,17095379⟩,⟨true,17025364⟩⟩,
        ⟨⟨false,1750941⟩,⟨false,1759779⟩⟩, ⟨⟨true,183425⟩,⟨true,182121⟩⟩,
        ⟨⟨false,19119⟩,⟨false,19520⟩⟩, ⟨⟨true,2202⟩,⟨true,1903⟩⟩,
        ⟨⟨false,109⟩,⟨false,400⟩⟩, ⟨⟨true,177⟩,⟨false,113⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩,
        ⟨⟨true,160⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,3304623281802⟩,⟨false,3305323893632⟩⟩, [
        ⟨⟨false,3295016119280⟩,⟨false,3295725007008⟩⟩,
        ⟨⟨true,197784498125⟩,⟨true,197515474714⟩⟩,
        ⟨⟨false,19145109755⟩,⟨false,19180916422⟩⟩, ⟨⟨true,1687618940⟩,⟨true,1683068353⟩⟩,
        ⟨⟨false,171577581⟩,⟨false,172146165⟩⟩, ⟨⟨true,16828950⟩,⟨true,16758427⟩⟩,
        ⟨⟨false,1754804⟩,⟨false,1763710⟩⟩, ⟨⟨true,181374⟩,⟨true,180017⟩⟩,
        ⟨⟨false,19069⟩,⟨false,19516⟩⟩, ⟨⟨true,2207⟩,⟨true,1859⟩⟩, ⟨⟨false,92⟩,⟨false,432⟩⟩,
        ⟨⟨true,193⟩,⟨false,145⟩⟩], [
        ⟨⟨false,3304623281802⟩,⟨false,3305323893632⟩⟩,
        ⟨⟨true,198629294170⟩,⟨true,198360227374⟩⟩,
        ⟨⟨false,19231222452⟩,⟨false,19267106059⟩⟩, ⟨⟨true,1696045892⟩,⟨true,1691480327⟩⟩,
        ⟨⟨false,172458476⟩,⟨false,173029340⟩⟩, ⟨⟨true,16919715⟩,⟨true,16848876⟩⟩,
        ⟨⟨false,1764438⟩,⟨false,1773390⟩⟩, ⟨⟨true,182396⟩,⟨true,181039⟩⟩,
        ⟨⟨false,19178⟩,⟨false,19627⟩⟩, ⟨⟨true,2217⟩,⟨true,1870⟩⟩, ⟨⟨false,93⟩,⟨false,432⟩⟩,
        ⟨⟨true,193⟩,⟨false,145⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩, ⟨⟨true,176⟩,⟨false,160⟩⟩,
        ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,3349824865255⟩,⟨false,3350541244808⟩⟩, [
        ⟨⟨false,3339981274190⟩,⟨false,3340706150108⟩⟩,
        ⟨⟨true,193198437506⟩,⟨true,192925560155⟩⟩,
        ⟨⟨false,19616131082⟩,⟨false,19652623301⟩⟩, ⟨⟨true,1638899094⟩,⟨true,1634250378⟩⟩,
        ⟨⟨false,176652073⟩,⟨false,177233540⟩⟩, ⟨⟨true,16296852⟩,⟨true,16224603⟩⟩,
        ⟨⟨false,1810953⟩,⟨false,1820108⟩⟩, ⟨⟨true,175427⟩,⟨true,174000⟩⟩,
        ⟨⟨false,19683⟩,⟨false,20181⟩⟩, ⟨⟨true,2161⟩,⟨true,1764⟩⟩, ⟨⟨false,77⟩,⟨false,465⟩⟩,
        ⟨⟨true,209⟩,⟨false,177⟩⟩], [
        ⟨⟨false,3349824865255⟩,⟨false,3350541244808⟩⟩,
        ⟨⟨true,194018779023⟩,⟨true,193745864965⟩⟩,
        ⟨⟨false,19704790972⟩,⟨false,19741360769⟩⟩, ⟨⟨true,1647058907⟩,⟨true,1642395031⟩⟩,
        ⟨⟨false,177561164⟩,⟨false,178144951⟩⟩, ⟨⟨true,16384621⟩,⟨true,16312052⟩⟩,
        ⟨⟨false,1820911⟩,⟨false,1830110⟩⟩, ⟨⟨true,176416⟩,⟨true,174986⟩⟩,
        ⟨⟨false,19795⟩,⟨false,20294⟩⟩, ⟨⟨true,2170⟩,⟨true,1775⟩⟩, ⟨⟨false,78⟩,⟨false,465⟩⟩,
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
    ⟨true, ⟨⟨false,3171906466160⟩,⟨false,3173264020073⟩⟩, [
        ⟨⟨false,3154007043453⟩,⟨false,3155370821268⟩⟩,
        ⟨⟨true,334701326228⟩,⟨true,334342302903⟩⟩,
        ⟨⟨false,35657717988⟩,⟨false,35720461382⟩⟩, ⟨⟨true,3834741576⟩,⟨true,3825217147⟩⟩,
        ⟨⟨false,412660622⟩,⟨false,414007961⟩⟩, ⟨⟨true,44938592⟩,⟨true,44755728⟩⟩,
        ⟨⟨false,4878648⟩,⟨false,4902839⟩⟩, ⟨⟨true,537502⟩,⟨true,534328⟩⟩,
        ⟨⟨false,58768⟩,⟨false,59208⟩⟩, ⟨⟨true,6566⟩,⟨true,6477⟩⟩,
        ⟨⟨false,697⟩,⟨false,749⟩⟩, ⟨⟨true,105⟩,⟨true,55⟩⟩], [
        ⟨⟨false,3171906466160⟩,⟨false,3173264020073⟩⟩,
        ⟨⟨true,336622299409⟩,⟨true,336262541577⟩⟩,
        ⟨⟨false,35864877917⟩,⟨false,35927860604⟩⟩, ⟨⟨true,3857254397⟩,⟨true,3847685697⟩⟩,
        ⟨⟨false,415109910⟩,⟨false,416464185⟩⟩, ⟨⟨true,45207871⟩,⟨true,45023994⟩⟩,
        ⟨⟨false,4908164⟩,⟨false,4932490⟩⟩, ⟨⟨true,540779⟩,⟨true,537590⟩⟩,
        ⟨⟨false,59131⟩,⟨false,59573⟩⟩, ⟨⟨true,6606⟩,⟨true,6516⟩⟩,
        ⟨⟨false,700⟩,⟨false,757⟩⟩, ⟨⟨true,106⟩,⟨true,56⟩⟩, ⟨⟨true,13⟩,⟨false,37⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,4826166181564⟩,⟨false,4828114240422⟩⟩, [
        ⟨⟨false,4803318613687⟩,⟨false,4805276149361⟩⟩,
        ⟨⟨true,461682761896⟩,⟨true,461165062285⟩⟩,
        ⟨⟨false,45524325929⟩,⟨false,45608993627⟩⟩, ⟨⟨true,4613372244⟩,⟨true,4601308414⟩⟩,
        ⟨⟨false,474333703⟩,⟨false,475952503⟩⟩, ⟨⟨true,49913604⟩,⟨true,49702946⟩⟩,
        ⟨⟨false,5278902⟩,⟨false,5305891⟩⟩, ⟨⟨true,570427⟩,⟨true,566949⟩⟩,
        ⟨⟨false,61427⟩,⟨false,61933⟩⟩, ⟨⟨true,6816⟩,⟨true,6673⟩⟩,
        ⟨⟨false,693⟩,⟨false,794⟩⟩, ⟨⟨true,137⟩,⟨true,39⟩⟩], [
        ⟨⟨false,4826166181564⟩,⟨false,4828114240422⟩⟩,
        ⟨⟨true,463993113748⟩,⟨true,463474524380⟩⟩,
        ⟨⟨false,45762416863⟩,⟨false,45847371109⟩⟩, ⟨⟨true,4638373105⟩,⟨true,4626258234⟩⟩,
        ⟨⟨false,476983752⟩,⟨false,478610294⟩⟩, ⟨⟨true,50199338⟩,⟨true,49987582⟩⟩,
        ⟨⟨false,5309764⟩,⟨false,5336898⟩⟩, ⟨⟨true,573814⟩,⟨true,570323⟩⟩,
        ⟨⟨false,61804⟩,⟨false,62307⟩⟩, ⟨⟨true,6859⟩,⟨true,6713⟩⟩,
        ⟨⟨false,697⟩,⟨false,802⟩⟩, ⟨⟨true,138⟩,⟨true,40⟩⟩, ⟨⟨true,29⟩,⟨false,69⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,5660714091377⟩,⟨false,5662901388002⟩⟩, [
        ⟨⟨false,5636893602580⟩,⟨false,5639091542363⟩⟩,
        ⟨⟨true,501351684254⟩,⟨true,500764925601⟩⟩,
        ⟨⟨false,47464466190⟩,⟨false,47555681061⟩⟩, ⟨⟨true,4711518812⟩,⟨true,4698949958⟩⟩,
        ⟨⟨false,479361214⟩,⟨false,481015930⟩⟩, ⟨⟨true,50179929⟩,⟨true,49966795⟩⟩,
        ⟨⟨false,5292956⟩,⟨false,5320141⟩⟩, ⟨⟨true,571219⟩,⟨true,567687⟩⟩,
        ⟨⟨false,61447⟩,⟨false,62001⟩⟩, ⟨⟨true,6848⟩,⟨true,6657⟩⟩,
        ⟨⟨false,677⟩,⟨false,826⟩⟩, ⟨⟨true,169⟩,⟨true,23⟩⟩], [
        ⟨⟨false,5660714091377⟩,⟨false,5662901388002⟩⟩,
        ⟨⟨true,503711032081⟩,⟨true,503123351943⟩⟩,
        ⟨⟨false,47705078306⟩,⟨false,47796586359⟩⟩, ⟨⟨true,4736652623⟩,⟨true,4724032104⟩⟩,
        ⟨⟨false,482018313⟩,⟨false,483680829⟩⟩, ⟨⟨true,50466049⟩,⟨true,50251810⟩⟩,
        ⟨⟨false,5323839⟩,⟨false,5351167⟩⟩, ⟨⟨true,574607⟩,⟨true,571062⟩⟩,
        ⟨⟨false,61824⟩,⟨false,62375⟩⟩, ⟨⟨true,6891⟩,⟨true,6697⟩⟩,
        ⟨⟨false,681⟩,⟨false,834⟩⟩, ⟨⟨true,170⟩,⟨true,24⟩⟩, ⟨⟨true,45⟩,⟨false,101⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,6067965901731⟩,⟨false,6070241618676⟩⟩, [
        ⟨⟨false,6044065548769⟩,⟨false,6046352081647⟩⟩,
        ⟨⟨true,508647173504⟩,⟨true,508030430155⟩⟩,
        ⟨⟨false,47623345933⟩,⟨false,47715863856⟩⟩, ⟨⟨true,4715380833⟩,⟨true,4702763488⟩⟩,
        ⟨⟨false,479457635⟩,⟨false,481114120⟩⟩, ⟨⟨true,50182532⟩,⟨true,49969300⟩⟩,
        ⟨⟨false,5293003⟩,⟨false,5320237⟩⟩, ⟨⟨true,571251⟩,⟨true,567671⟩⟩,
        ⟨⟨false,61431⟩,⟨false,62033⟩⟩, ⟨⟨true,6880⟩,⟨true,6641⟩⟩,
        ⟨⟨false,661⟩,⟨false,858⟩⟩, ⟨⟨true,201⟩,⟨true,7⟩⟩], [
        ⟨⟨false,6067965901731⟩,⟨false,6070241618676⟩⟩,
        ⟨⟨true,511008443203⟩,⟨true,510390773017⟩⟩,
        ⟨⟨false,47864006511⟩,⟨false,47956818010⟩⟩, ⟨⟨true,4740515930⟩,⟨true,4727846902⟩⟩,
        ⟨⟨false,482114769⟩,⟨false,483779053⟩⟩, ⟨⟨true,50468652⟩,⟨true,50254315⟩⟩,
        ⟨⟨false,5323886⟩,⟨false,5351263⟩⟩, ⟨⟨true,574639⟩,⟨true,571046⟩⟩,
        ⟨⟨false,61808⟩,⟨false,62407⟩⟩, ⟨⟨true,6923⟩,⟨true,6681⟩⟩,
        ⟨⟨false,665⟩,⟨false,866⟩⟩, ⟨⟨true,202⟩,⟨true,8⟩⟩, ⟨⟨true,61⟩,⟨false,133⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,6260196511269⟩,⟨false,6262515174360⟩⟩, [
        ⟨⟨false,6236275100387⟩,⟨false,6238604685543⟩⟩,
        ⟨⟨true,506336771756⟩,⟨true,505706784825⟩⟩,
        ⟨⟨false,47665188570⟩,⟨false,47758030768⟩⟩, ⟨⟨true,4714507687⟩,⟨true,4701880228⟩⟩,
        ⟨⟨false,479477305⟩,⟨false,481134147⟩⟩, ⟨⟨true,50182086⟩,⟨true,49968801⟩⟩,
        ⟨⟨false,5292995⟩,⟨false,5320277⟩⟩, ⟨⟨true,571268⟩,⟨true,567640⟩⟩,
        ⟨⟨false,61415⟩,⟨false,62065⟩⟩, ⟨⟨true,6897⟩,⟨true,6610⟩⟩,
        ⟨⟨false,645⟩,⟨false,890⟩⟩, ⟨⟨true,218⟩,⟨false,24⟩⟩], [
        ⟨⟨false,6260196511269⟩,⟨false,6262515174360⟩⟩,
        ⟨⟨true,508697601035⟩,⟨true,508066689794⟩⟩,
        ⟨⟨false,47905859070⟩,⟨false,47998994851⟩⟩, ⟨⟨true,4739642549⟩,⟨true,4726963408⟩⟩,
        ⟨⟨false,482134446⟩,⟨false,483799087⟩⟩, ⟨⟨true,50468206⟩,⟨true,50253816⟩⟩,
        ⟨⟨false,5323878⟩,⟨false,5351303⟩⟩, ⟨⟨true,574656⟩,⟨true,571015⟩⟩,
        ⟨⟨false,61792⟩,⟨false,62439⟩⟩, ⟨⟨true,6940⟩,⟨true,6650⟩⟩,
        ⟨⟨false,649⟩,⟨false,898⟩⟩, ⟨⟨true,219⟩,⟨false,23⟩⟩, ⟨⟨true,77⟩,⟨false,165⟩⟩,
        ⟨⟨true,145⟩,⟨false,95⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,6347962238680⟩,⟨false,6350309650868⟩⟩, [
        ⟨⟨false,6323959141417⟩,⟨false,6326317688694⟩⟩,
        ⟨⟨true,502634449759⟩,⟨true,501998426932⟩⟩,
        ⟨⟨false,47828024156⟩,⟨false,47921338196⟩⟩, ⟨⟨true,4707066158⟩,⟨true,4694408736⟩⟩,
        ⟨⟨false,479829179⟩,⟨false,481488027⟩⟩, ⟨⟨true,50164957⟩,⟨true,49951514⟩⟩,
        ⟨⟨false,5293827⟩,⟨false,5321165⟩⟩, ⟨⟨true,571249⟩,⟨true,567572⟩⟩,
        ⟨⟨false,61399⟩,⟨false,62097⟩⟩, ⟨⟨true,6913⟩,⟨true,6578⟩⟩,
        ⟨⟨false,629⟩,⟨false,922⟩⟩, ⟨⟨true,234⟩,⟨false,56⟩⟩], [
        ⟨⟨false,6347962238680⟩,⟨false,6350309650868⟩⟩,
        ⟨⟨true,504991546385⟩,⟨true,504354603747⟩⟩,
        ⟨⟨false,48068871249⟩,⟨false,48162478779⟩⟩, ⟨⟨true,4732192413⟩,⟨true,4719483303⟩⟩,
        ⟨⟨false,482486751⟩,⟨false,484153400⟩⟩, ⟨⟨true,50451056⟩,⟨true,50236508⟩⟩,
        ⟨⟨false,5324710⟩,⟨false,5352192⟩⟩, ⟨⟨true,574637⟩,⟨true,570947⟩⟩,
        ⟨⟨false,61776⟩,⟨false,62471⟩⟩, ⟨⟨true,6956⟩,⟨true,6618⟩⟩,
        ⟨⟨false,633⟩,⟨false,930⟩⟩, ⟨⟨true,235⟩,⟨false,55⟩⟩, ⟨⟨true,93⟩,⟨false,197⟩⟩,
        ⟨⟨true,161⟩,⟨false,127⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,6386722883868⟩,⟨false,6389087104129⟩⟩, [
        ⟨⟨false,6362615905640⟩,⟨false,6364991408323⟩⟩,
        ⟨⟨true,499824584104⟩,⟨true,499185692776⟩⟩,
        ⟨⟨false,48035150407⟩,⟨false,48128852810⟩⟩, ⟨⟨true,4691581264⟩,⟨true,4678883141⟩⟩,
        ⟨⟨false,481002846⟩,⟨false,482665617⟩⟩, ⟨⟨true,50074844⟩,⟨true,49860989⟩⟩,
        ⟨⟨false,5300813⟩,⟨false,5328232⟩⟩, ⟨⟨true,570720⟩,⟨true,566993⟩⟩,
        ⟨⟨false,61418⟩,⟨false,62164⟩⟩, ⟨⟨true,6929⟩,⟨true,6546⟩⟩,
        ⟨⟨false,613⟩,⟨false,954⟩⟩, ⟨⟨true,250⟩,⟨false,88⟩⟩], [
        ⟨⟨false,6386722883868⟩,⟨false,6389087104129⟩⟩,
        ⟨⟨true,502173914695⟩,⟨true,501534107791⟩⟩,
        ⟨⟨false,48276586135⟩,⟨false,48370582144⟩⟩, ⟨⟨true,4716662308⟩,⟨true,4703912461⟩⟩,
        ⟨⟨false,483663938⟩,⟨false,485334506⟩⟩, ⟨⟨true,50360666⟩,⟨true,50145703⟩⟩,
        ⟨⟨false,5331718⟩,⟨false,5359281⟩⟩, ⟨⟨true,574106⟩,⟨true,570365⟩⟩,
        ⟨⟨false,61795⟩,⟨false,62538⟩⟩, ⟨⟨true,6972⟩,⟨true,6586⟩⟩,
        ⟨⟨false,617⟩,⟨false,962⟩⟩, ⟨⟨true,251⟩,⟨false,87⟩⟩, ⟨⟨true,109⟩,⟨false,229⟩⟩,
        ⟨⟨true,177⟩,⟨false,159⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,6403281367417⟩,⟨false,6405654556200⟩⟩, [
        ⟨⟨false,6379085375602⟩,⟨false,6381469918974⟩⟩,
        ⟨⟨true,498121618820⟩,⟨true,497481149223⟩⟩,
        ⟨⟨false,48212484690⟩,⟨false,48306443222⟩⟩, ⟨⟨true,4672983234⟩,⟨true,4660247177⟩⟩,
        ⟨⟨false,482967296⟩,⟨false,484635166⟩⟩, ⟨⟨true,49865887⟩,⟨true,49651362⟩⟩,
        ⟨⟨false,5323173⟩,⟨false,5350718⟩⟩, ⟨⟨true,568331⟩,⟨true,564545⟩⟩,
        ⟨⟨false,61654⟩,⟨false,62451⟩⟩, ⟨⟨true,6925⟩,⟨true,6494⟩⟩,
        ⟨⟨false,597⟩,⟨false,986⟩⟩, ⟨⟨true,266⟩,⟨false,120⟩⟩], [
        ⟨⟨false,6403281367417⟩,⟨false,6405654556200⟩⟩,
        ⟨⟨true,500461613182⟩,⟨true,499820231054⟩⟩,
        ⟨⟨false,48454906534⟩,⟨false,48549159051⟩⟩, ⟨⟨true,4697959373⟩,⟨true,4685171502⟩⟩,
        ⟨⟨false,485639626⟩,⟨false,487315307⟩⟩, ⟨⟨true,50150500⟩,⟨true,49934863⟩⟩,
        ⟨⟨false,5354210⟩,⟨false,5381898⟩⟩, ⟨⟨true,571702⟩,⟨true,567902⟩⟩,
        ⟨⟨false,62034⟩,⟨false,62826⟩⟩, ⟨⟨true,6968⟩,⟨true,6534⟩⟩,
        ⟨⟨false,601⟩,⟨false,994⟩⟩, ⟨⟨true,267⟩,⟨false,119⟩⟩, ⟨⟨true,125⟩,⟨false,261⟩⟩,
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
        (hz : (⟨⟨false,507466905127⟩,⟨false,518039132318⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 2 bands d0 d1 θ :=
    enclose (p := 2) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,507466905127⟩,⟨false,518039132318⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA112) (ab := accB112)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z76B0
