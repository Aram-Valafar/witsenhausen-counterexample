import Discharge.CalEarly.P2Z36D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z36B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P2Z36D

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

private def midA : Iv := ⟨⟨false,14686723512220⟩,⟨false,14688802328471⟩⟩
private def halfA : Iv := ⟨⟨false,3796579357978⟩,⟨false,3796627218322⟩⟩
private def midB : Iv := ⟨⟨false,22492435002959⟩,⟨false,22494629736012⟩⟩
private def halfB : Iv := ⟨⟨false,4009132132756⟩,⟨false,4009200189223⟩⟩
private def midDiff : Iv := ⟨⟨true,7805827407542⟩,⟨true,7805711490736⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3887648477978⟩,⟨true,3887588775276⟩⟩,
    ⟨⟨false,129403765459⟩,⟨false,129404193473⟩⟩, ⟨⟨false,818470740⟩,⟨false,818568758⟩⟩,
    ⟨⟨true,15718852⟩,⟨true,15717827⟩⟩, ⟨⟨true,773450⟩,⟨true,773381⟩⟩,
    ⟨⟨false,14992⟩,⟨false,14998⟩⟩, ⟨⟨false,813⟩,⟨false,817⟩⟩, ⟨⟨true,10⟩,⟨true,8⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3887587622543⟩,⟨false,3887649663193⟩⟩,
    ⟨⟨false,131961046492⟩,⟨false,131962040448⟩⟩, ⟨⟨false,1171172080⟩,⟨false,1171269894⟩⟩,
    ⟨⟨true,13623850⟩,⟨true,13623715⟩⟩, ⟨⟨true,1039650⟩,⟨true,1039552⟩⟩,
    ⟨⟨false,10963⟩,⟨false,10967⟩⟩, ⟨⟨false,1343⟩,⟨false,1347⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1155262558343⟩,⟨false,1155589809758⟩⟩, [
        ⟨⟨false,1149062098280⟩,⟨false,1149393017717⟩⟩,
        ⟨⟨true,118871980171⟩,⟨true,118767040001⟩⟩,
        ⟨⟨false,12353698212⟩,⟨false,12372522689⟩⟩, ⟨⟨true,1295763052⟩,⟨true,1292907555⟩⟩,
        ⟨⟨false,136116928⟩,⟨false,136516865⟩⟩, ⟨⟨true,14465473⟩,⟨true,14411937⟩⟩,
        ⟨⟨false,1534180⟩,⟨false,1541168⟩⟩, ⟨⟨true,165059⟩,⟨true,164140⟩⟩,
        ⟨⟨false,17636⟩,⟨false,17778⟩⟩, ⟨⟨true,1943⟩,⟨true,1883⟩⟩,
        ⟨⟨false,182⟩,⟨false,232⟩⟩, ⟨⟨true,49⟩,⟨false,2⟩⟩], [
        ⟨⟨false,1155262558343⟩,⟨false,1155589809758⟩⟩,
        ⟨⟨true,119520987486⟩,⟨true,119415983995⟩⟩,
        ⟨⟨false,12422020871⟩,⟨false,12440901991⟩⟩, ⟨⟨true,1303008811⟩,⟨true,1300141716⟩⟩,
        ⟨⟨false,136887048⟩,⟨false,137288854⟩⟩, ⟨⟨true,14548150⟩,⟨true,14494343⟩⟩,
        ⟨⟨false,1543041⟩,⟨false,1550066⟩⟩, ⟨⟨true,166022⟩,⟨true,165099⟩⟩,
        ⟨⟨false,17737⟩,⟨false,17884⟩⟩, ⟨⟨true,1956⟩,⟨true,1895⟩⟩,
        ⟨⟨false,184⟩,⟨false,234⟩⟩, ⟨⟨true,49⟩,⟨false,2⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1952529513813⟩,⟨false,1953031870980⟩⟩, [
        ⟨⟨false,1944083713826⟩,⟨false,1944591851865⟩⟩,
        ⟨⟨true,178233089218⟩,⟨true,178065587332⟩⟩,
        ⟨⟨false,16831235896⟩,⟨false,16858871434⟩⟩, ⟨⟨true,1638827950⟩,⟨true,1634959973⟩⟩,
        ⟨⟨false,162534002⟩,⟨false,163040457⟩⟩, ⟨⟨true,16537112⟩,⟨true,16472868⟩⟩,
        ⟨⟨false,1696452⟩,⟨false,1704508⟩⟩, ⟨⟨true,178062⟩,⟨true,177012⟩⟩,
        ⟨⟨false,18645⟩,⟨false,18841⟩⟩, ⟨⟨true,2052⟩,⟨true,1942⟩⟩,
        ⟨⟨false,168⟩,⟨false,266⟩⟩, ⟨⟨true,81⟩,⟨false,18⟩⟩], [
        ⟨⟨false,1952529513813⟩,⟨false,1953031870980⟩⟩,
        ⟨⟨true,179053640022⟩,⟨true,178886063379⟩⟩,
        ⟨⟨false,16912806486⟩,⟨false,16940513852⟩⟩, ⟨⟨true,1647109654⟩,⟨true,1643227705⟩⟩,
        ⟨⟨false,163385507⟩,⟨false,163894121⟩⟩, ⟨⟨true,16626287⟩,⟨true,16561734⟩⟩,
        ⟨⟨false,1705827⟩,⟨false,1713927⟩⟩, ⟨⟨true,179066⟩,⟨true,178012⟩⟩,
        ⟨⟨false,18750⟩,⟨false,18951⟩⟩, ⟨⟨true,2065⟩,⟨true,1955⟩⟩,
        ⟨⟨false,170⟩,⟨false,268⟩⟩, ⟨⟨true,81⟩,⟨false,18⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2486617827247⟩,⟨false,2487203813244⟩⟩, [
        ⟨⟨false,2477596692255⟩,⟨false,2478189367430⟩⟩,
        ⟨⟨true,202607630355⟩,⟨true,202402845903⟩⟩,
        ⟨⟨false,17978532942⟩,⟨false,18009708005⟩⟩, ⟨⟨true,1694770820⟩,⟨true,1690635290⟩⟩,
        ⟨⟨false,165303728⟩,⟨false,165828744⟩⟩, ⟨⟨true,16679054⟩,⟨true,16613553⟩⟩,
        ⟨⟨false,1703707⟩,⟨false,1711878⟩⟩, ⟨⟨true,178472⟩,⟨true,177370⟩⟩,
        ⟨⟨false,18645⟩,⟨false,18889⟩⟩, ⟨⟨true,2084⟩,⟨true,1926⟩⟩,
        ⟨⟨false,152⟩,⟨false,298⟩⟩, ⟨⟨true,113⟩,⟨false,34⟩⟩], [
        ⟨⟨false,2486617827247⟩,⟨false,2487203813244⟩⟩,
        ⟨⟨true,203456106389⟩,⟨true,203251241072⟩⟩,
        ⟨⟨false,18061492453⟩,⟨false,18092742330⟩⟩, ⟨⟨true,1703123377⟩,⟨true,1698973575⟩⟩,
        ⟨⟨false,166158877⟩,⟨false,166686076⟩⟩, ⟨⟨true,16768423⟩,⟨true,16702611⟩⟩,
        ⟨⟨false,1713091⟩,⟨false,1721308⟩⟩, ⟨⟨true,179476⟩,⟨true,178370⟩⟩,
        ⟨⟨false,18750⟩,⟨false,18999⟩⟩, ⟨⟨true,2097⟩,⟨true,1939⟩⟩,
        ⟨⟨false,154⟩,⟨false,300⟩⟩, ⟨⟨true,113⟩,⟨false,34⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2833920874041⟩,⟨false,2834539548050⟩⟩, [
        ⟨⟨false,2824840194513⟩,⟨false,2825465723617⟩⟩,
        ⟨⟨true,208343397227⟩,⟨true,208116116849⟩⟩,
        ⟨⟨false,18096970832⟩,⟨false,18129083147⟩⟩, ⟨⟨true,1697524264⟩,⟨true,1693355348⟩⟩,
        ⟨⟨false,165369818⟩,⟨false,165896019⟩⟩, ⟨⟨true,16680780⟩,⟨true,16615200⟩⟩,
        ⟨⟨false,1703730⟩,⟨false,1711949⟩⟩, ⟨⟨true,178504⟩,⟨true,177354⟩⟩,
        ⟨⟨false,18629⟩,⟨false,18921⟩⟩, ⟨⟨true,2116⟩,⟨true,1910⟩⟩,
        ⟨⟨false,136⟩,⟨false,330⟩⟩, ⟨⟨true,145⟩,⟨false,50⟩⟩], [
        ⟨⟨false,2833920874041⟩,⟨false,2834539548050⟩⟩,
        ⟨⟨true,209193243320⟩,⟨true,208965879114⟩⟩,
        ⟨⟨false,18179963566⟩,⟨false,18212150944⟩⟩, ⟨⟨true,1705877670⟩,⟨true,1701694471⟩⟩,
        ⟨⟨false,166224988⟩,⟨false,166753373⟩⟩, ⟨⟨true,16770149⟩,⟨true,16704259⟩⟩,
        ⟨⟨false,1713114⟩,⟨false,1721379⟩⟩, ⟨⟨true,179508⟩,⟨true,178354⟩⟩,
        ⟨⟨false,18734⟩,⟨false,19031⟩⟩, ⟨⟨true,2129⟩,⟨true,1923⟩⟩,
        ⟨⟨false,138⟩,⟨false,332⟩⟩, ⟨⟨true,145⟩,⟨false,50⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,3053138778987⟩,⟨false,3053778912925⟩⟩, [
        ⟨⟨false,3044032058177⟩,⟨false,3044679165151⟩⟩,
        ⟨⟨true,205529803085⟩,⟨true,205288601339⟩⟩,
        ⟨⟨false,18148732839⟩,⟨false,18181238059⟩⟩, ⟨⟨true,1696436644⟩,⟨true,1692255092⟩⟩,
        ⟨⟨false,165394360⟩,⟨false,165921007⟩⟩, ⟨⟨true,16680219⟩,⟨true,16614583⟩⟩,
        ⟨⟨false,1703725⟩,⟨false,1711992⟩⟩, ⟨⟨true,178520⟩,⟨true,177322⟩⟩,
        ⟨⟨false,18613⟩,⟨false,18953⟩⟩, ⟨⟨true,2132⟩,⟨true,1878⟩⟩,
        ⟨⟨false,120⟩,⟨false,362⟩⟩, ⟨⟨true,161⟩,⟨false,82⟩⟩], [
        ⟨⟨false,3053138778987⟩,⟨false,3053778912925⟩⟩,
        ⟨⟨true,206379100501⟩,⟨true,206137818207⟩⟩,
        ⟨⟨false,18231737924⟩,⟨false,18264318270⟩⟩, ⟨⟨true,1704789762⟩,⟨true,1700593919⟩⟩,
        ⟨⟨false,166249537⟩,⟨false,166778367⟩⟩, ⟨⟨true,16769588⟩,⟨true,16703642⟩⟩,
        ⟨⟨false,1713109⟩,⟨false,1721422⟩⟩, ⟨⟨true,179524⟩,⟨true,178322⟩⟩,
        ⟨⟨false,18718⟩,⟨false,19063⟩⟩, ⟨⟨true,2145⟩,⟨true,1891⟩⟩,
        ⟨⟨false,122⟩,⟨false,364⟩⟩, ⟨⟨true,161⟩,⟨false,82⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩,
        ⟨⟨true,144⟩,⟨false,96⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,3187450172032⟩,⟨false,3188114383410⟩⟩, [
        ⟨⟨false,3178217738953⟩,⟨false,3178889230312⟩⟩,
        ⟨⟨true,199843865989⟩,⟨true,199593791467⟩⟩,
        ⟨⟨false,18399377732⟩,⟨false,18432557215⟩⟩, ⟨⟨true,1684980811⟩,⟨true,1680752616⟩⟩,
        ⟨⟨false,165934975⟩,⟨false,166464776⟩⟩, ⟨⟨true,16654008⟩,⟨true,16588138⟩⟩,
        ⟨⟨false,1705006⟩,⟨false,1713328⟩⟩, ⟨⟨true,178478⟩,⟨true,177232⟩⟩,
        ⟨⟨false,18597⟩,⟨false,18985⟩⟩, ⟨⟨true,2148⟩,⟨true,1846⟩⟩,
        ⟨⟨false,104⟩,⟨false,394⟩⟩, ⟨⟨true,177⟩,⟨false,114⟩⟩], [
        ⟨⟨false,3187450172032⟩,⟨false,3188114383410⟩⟩,
        ⟨⟨true,200687416486⟩,⟨true,200437269537⟩⟩,
        ⟨⟨false,18482654158⟩,⟨false,18515908607⟩⟩, ⟨⟨true,1693320776⟩,⟨true,1689078257⟩⟩,
        ⟨⟨false,166790808⟩,⟨false,167322790⟩⟩, ⟨⟨true,16743342⟩,⟨true,16677166⟩⟩,
        ⟨⟨false,1714391⟩,⟨false,1722759⟩⟩, ⟨⟨true,179482⟩,⟨true,178232⟩⟩,
        ⟨⟨false,18702⟩,⟨false,19095⟩⟩, ⟨⟨true,2161⟩,⟨true,1859⟩⟩,
        ⟨⟨false,106⟩,⟨false,396⟩⟩, ⟨⟨true,177⟩,⟨false,114⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩,
        ⟨⟨true,160⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,3267329719169⟩,⟨false,3268014858813⟩⟩, [
        ⟨⟨false,3257886742704⟩,⟨false,3258579458983⟩⟩,
        ⟨⟨true,194100586446⟩,⟨true,193844734717⟩⟩,
        ⟨⟨false,18819207649⟩,⟨false,18853136483⟩⟩, ⟨⟨true,1653867721⟩,⟨true,1649562807⟩⟩,
        ⟨⟨false,168271122⟩,⟨false,168808717⟩⟩, ⟨⟨true,16476410⟩,⟨true,16409740⟩⟩,
        ⟨⟨false,1718651⟩,⟨false,1727082⟩⟩, ⟨⟨true,177439⟩,⟨true,176139⟩⟩,
        ⟨⟨false,18657⟩,⟨false,19093⟩⟩, ⟨⟨true,2163⟩,⟨true,1813⟩⟩, ⟨⟨false,88⟩,⟨false,426⟩⟩,
        ⟨⟨true,193⟩,⟨false,146⟩⟩], [
        ⟨⟨false,3267329719169⟩,⟨false,3268014858813⟩⟩,
        ⟨⟨true,194928534626⟩,⟨true,194672619130⟩⟩,
        ⟨⟨false,18903655811⟩,⟨false,18937659606⟩⟩, ⟨⟨true,1662118585⟩,⟨true,1657799283⟩⟩,
        ⟨⟨false,169133809⟩,⟨false,169673599⟩⟩, ⟨⟨true,16565212⟩,⟨true,16498231⟩⟩,
        ⟨⟨false,1728079⟩,⟨false,1736557⟩⟩, ⟨⟨true,178440⟩,⟨true,177135⟩⟩,
        ⟨⟨false,18762⟩,⟨false,19203⟩⟩, ⟨⟨true,2176⟩,⟨true,1826⟩⟩, ⟨⟨false,90⟩,⟨false,428⟩⟩,
        ⟨⟨true,193⟩,⟨false,146⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩, ⟨⟨true,176⟩,⟨false,160⟩⟩,
        ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,3313444929655⟩,⟨false,3314146029369⟩⟩, [
        ⟨⟨false,3303760828448⟩,⟨false,3304469716734⟩⟩,
        ⟨⟨true,189422497424⟩,⟨true,189162843379⟩⟩,
        ⟨⟨false,19299611471⟩,⟨false,19334212949⟩⟩, ⟨⟨true,1604184744⟩,⟨true,1599783882⟩⟩,
        ⟨⟨false,173445136⟩,⟨false,173995305⟩⟩, ⟨⟨true,15933960⟩,⟨true,15865606⟩⟩,
        ⟨⟨false,1775887⟩,⟨false,1784558⟩⟩, ⟨⟨true,171381⟩,⟨true,170011⟩⟩,
        ⟨⟨false,19283⟩,⟨false,19770⟩⟩, ⟨⟨true,2116⟩,⟨true,1718⟩⟩, ⟨⟨false,73⟩,⟨false,459⟩⟩,
        ⟨⟨true,209⟩,⟨false,178⟩⟩], [
        ⟨⟨false,3313444929655⟩,⟨false,3314146029369⟩⟩,
        ⟨⟨true,190225509117⟩,⟨true,189965797273⟩⟩,
        ⟨⟨false,19386656644⟩,⟨false,19421333726⟩⟩, ⟨⟨true,1612163290⟩,⟨true,1607747862⟩⟩,
        ⟨⟨false,174336566⟩,⟨false,174888965⟩⟩, ⟨⟨true,16019711⟩,⟨true,15951036⟩⟩,
        ⟨⟨false,1785641⟩,⟨false,1794360⟩⟩, ⟨⟨true,172347⟩,⟨true,170972⟩⟩,
        ⟨⟨false,19391⟩,⟨false,19884⟩⟩, ⟨⟨true,2129⟩,⟨true,1731⟩⟩, ⟨⟨false,75⟩,⟨false,461⟩⟩,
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
    ⟨true, ⟨⟨false,3097550657820⟩,⟨false,3098865192052⟩⟩, [
        ⟨⟨false,3080095189778⟩,⟨false,3081416484741⟩⟩,
        ⟨⟨true,326626924853⟩,⟨true,326272472679⟩⟩,
        ⟨⟨false,34772268296⟩,⟨false,34834438987⟩⟩, ⟨⟨true,3737042467⟩,⟨true,3727597256⟩⟩,
        ⟨⟨false,401848719⟩,⟨false,403184641⟩⟩, ⟨⟨true,43734228⟩,⟨true,43553015⟩⟩,
        ⟨⟨false,4744304⟩,⟨false,4768254⟩⟩, ⟨⟨true,522400⟩,⟨true,519263⟩⟩,
        ⟨⟨false,57076⟩,⟨false,57506⟩⟩, ⟨⟨true,6374⟩,⟨true,6286⟩⟩,
        ⟨⟨false,675⟩,⟨false,728⟩⟩, ⟨⟨true,102⟩,⟨true,54⟩⟩], [
        ⟨⟨false,3097550657820⟩,⟨false,3098865192052⟩⟩,
        ⟨⟨true,328498886080⟩,⟨true,328143762242⟩⟩,
        ⟨⟨false,34974006488⟩,⟨false,35036408638⟩⟩, ⟨⟨true,3758951124⟩,⟨true,3749462649⟩⟩,
        ⟨⟨false,404230634⟩,⟨false,405573354⟩⟩, ⟨⟨true,43995929⟩,⟨true,43813730⟩⟩,
        ⟨⟨false,4772969⟩,⟨false,4797060⟩⟩, ⟨⟨true,525585⟩,⟨true,522431⟩⟩,
        ⟨⟨false,57425⟩,⟨false,57859⟩⟩, ⟨⟨true,6412⟩,⟨true,6325⟩⟩,
        ⟨⟨false,677⟩,⟨false,734⟩⟩, ⟨⟨true,103⟩,⟨true,54⟩⟩, ⟨⟨true,13⟩,⟨false,37⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,4723641762668⟩,⟨false,4725530944373⟩⟩, [
        ⟨⟨false,4701330191973⟩,⟨false,4703229584719⟩⟩,
        ⟨⟨true,451345192408⟩,⟨true,450832572515⟩⟩,
        ⟨⟨false,44454915347⟩,⟨false,44538991118⟩⟩, ⟨⟨true,4500588805⟩,⟨true,4488606824⟩⟩,
        ⟨⟨false,462275711⟩,⟨false,463882577⟩⟩, ⟨⟨true,48605458⟩,⟨true,48396536⟩⟩,
        ⟨⟨false,5135873⟩,⟨false,5162607⟩⟩, ⟨⟨true,554590⟩,⟨true,551150⟩⟩,
        ⟨⟨false,59675⟩,⟨false,60168⟩⟩, ⟨⟨true,6616⟩,⟨true,6477⟩⟩,
        ⟨⟨false,671⟩,⟨false,773⟩⟩, ⟨⟨true,134⟩,⟨true,38⟩⟩], [
        ⟨⟨false,4723641762668⟩,⟨false,4725530944373⟩⟩,
        ⟨⟨true,453598970410⟩,⟨true,453085538407⟩⟩,
        ⟨⟨false,44686960895⟩,⟨false,44771314150⟩⟩, ⟨⟨true,4524933486⟩,⟨true,4512901582⟩⟩,
        ⟨⟨false,464854038⟩,⟨false,466468496⟩⟩, ⟨⟨true,48883247⟩,⟨true,48673259⟩⟩,
        ⟨⟨false,5165852⟩,⟨false,5192735⟩⟩, ⟨⟨true,557885⟩,⟨true,554429⟩⟩,
        ⟨⟨false,60030⟩,⟨false,60530⟩⟩, ⟨⟨true,6655⟩,⟨true,6516⟩⟩,
        ⟨⟨false,673⟩,⟨false,779⟩⟩, ⟨⟨true,135⟩,⟨true,38⟩⟩, ⟨⟨true,29⟩,⟨false,69⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,5549441167098⟩,⟨false,5551564166676⟩⟩, [
        ⟨⟨false,5526168782089⟩,⟨false,5528303223760⟩⟩,
        ⟨⟨true,490558323542⟩,⟨true,489976166533⟩⟩,
        ⟨⟨false,46370773084⟩,⟨false,46461441338⟩⟩, ⟨⟨true,4597423694⟩,⟨true,4584933990⟩⟩,
        ⟨⟨false,467231019⟩,⟨false,468873931⟩⟩, ⟨⟨true,48867774⟩,⟨true,48656366⟩⟩,
        ⟨⟨false,5149702⟩,⟨false,5176632⟩⟩, ⟨⟨true,555372⟩,⟨true,551877⟩⟩,
        ⟨⟨false,59695⟩,⟨false,60236⟩⟩, ⟨⟨true,6648⟩,⟨true,6461⟩⟩,
        ⟨⟨false,655⟩,⟨false,805⟩⟩, ⟨⟨true,166⟩,⟨true,22⟩⟩], [
        ⟨⟨false,5549441167098⟩,⟨false,5551564166676⟩⟩,
        ⟨⟨true,492860439168⟩,⟨true,492277440982⟩⟩,
        ⟨⟨false,46605303778⟩,⟨false,46696256024⟩⟩, ⟨⟨true,4621899314⟩,⟨true,4609359066⟩⟩,
        ⟨⟨false,469816286⟩,⟨false,471466843⟩⟩, ⟨⟨true,49145939⟩,⟨true,48933466⟩⟩,
        ⟨⟨false,5179700⟩,⟨false,5206776⟩⟩, ⟨⟨true,558668⟩,⟨true,555157⟩⟩,
        ⟨⟨false,60050⟩,⟨false,60598⟩⟩, ⟨⟨true,6687⟩,⟨true,6500⟩⟩,
        ⟨⟨false,657⟩,⟨false,811⟩⟩, ⟨⟨true,167⟩,⟨true,22⟩⟩, ⟨⟨true,45⟩,⟨false,101⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,5955143406048⟩,⟨false,5957353074267⟩⟩, [
        ⟨⟨false,5931791705734⟩,⟨false,5934013001801⟩⟩,
        ⟨⟨true,497812801937⟩,⟨true,497200140893⟩⟩,
        ⟨⟨false,46528534519⟩,⟨false,46620521500⟩⟩, ⟨⟨true,4601255042⟩,⟨true,4588716434⟩⟩,
        ⟨⟨false,467326556⟩,⟨false,468971248⟩⟩, ⟨⟨true,48870353⟩,⟨true,48658846⟩⟩,
        ⟨⟨false,5149749⟩,⟨false,5176727⟩⟩, ⟨⟨true,555404⟩,⟨true,551861⟩⟩,
        ⟨⟨false,59679⟩,⟨false,60268⟩⟩, ⟨⟨true,6680⟩,⟨true,6445⟩⟩,
        ⟨⟨false,639⟩,⟨false,837⟩⟩, ⟨⟨true,198⟩,⟨true,6⟩⟩], [
        ⟨⟨false,5955143406048⟩,⟨false,5957353074267⟩⟩,
        ⟨⟨true,500116823884⟩,⟨true,499503316528⟩⟩,
        ⟨⟨false,46763113242⟩,⟨false,46855384602⟩⟩, ⟨⟨true,4625731937⟩,⟨true,4613142763⟩⟩,
        ⟨⟨false,469911855⟩,⟨false,471564195⟩⟩, ⟨⟨true,49148518⟩,⟨true,48935946⟩⟩,
        ⟨⟨false,5179747⟩,⟨false,5206871⟩⟩, ⟨⟨true,558700⟩,⟨true,555141⟩⟩,
        ⟨⟨false,60034⟩,⟨false,60630⟩⟩, ⟨⟨true,6719⟩,⟨true,6484⟩⟩,
        ⟨⟨false,641⟩,⟨false,843⟩⟩, ⟨⟨true,199⟩,⟨true,6⟩⟩, ⟨⟨true,61⟩,⟨false,133⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,6147952279445⟩,⟨false,6150204335397⟩⟩, [
        ⟨⟨false,6124579423969⟩,⟨false,6126843218317⟩⟩,
        ⟨⟨true,495492548362⟩,⟨true,494866283285⟩⟩,
        ⟨⟨false,46570562425⟩,⟨false,46662883217⟩⟩, ⟨⟨true,4600378077⟩,⟨true,4587829082⟩⟩,
        ⟨⟨false,467346308⟩,⟨false,468991367⟩⟩, ⟨⟨true,48869905⟩,⟨true,48658346⟩⟩,
        ⟨⟨false,5149741⟩,⟨false,5176767⟩⟩, ⟨⟨true,555421⟩,⟨true,551830⟩⟩,
        ⟨⟨false,59663⟩,⟨false,60300⟩⟩, ⟨⟨true,6697⟩,⟨true,6414⟩⟩,
        ⟨⟨false,623⟩,⟨false,869⟩⟩, ⟨⟨true,215⟩,⟨false,25⟩⟩], [
        ⟨⟨false,6147952279445⟩,⟨false,6150204335397⟩⟩,
        ⟨⟨true,497796127883⟩,⟨true,497169019078⟩⟩,
        ⟨⟨false,46805151114⟩,⟨false,46897756290⟩⟩, ⟨⟨true,4624854734⟩,⟨true,4612255172⟩⟩,
        ⟨⟨false,469931612⟩,⟨false,471584321⟩⟩, ⟨⟨true,49148070⟩,⟨true,48935446⟩⟩,
        ⟨⟨false,5179739⟩,⟨false,5206911⟩⟩, ⟨⟨true,558717⟩,⟨true,555110⟩⟩,
        ⟨⟨false,60018⟩,⟨false,60662⟩⟩, ⟨⟨true,6736⟩,⟨true,6453⟩⟩,
        ⟨⟨false,625⟩,⟨false,875⟩⟩, ⟨⟨true,216⟩,⟨false,25⟩⟩, ⟨⟨true,77⟩,⟨false,165⟩⟩,
        ⟨⟨true,145⟩,⟨false,95⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,6236592041827⟩,⟨false,6238872777802⟩⟩, [
        ⟨⟨false,6213136698799⟩,⟨false,6215429394704⟩⟩,
        ⟨⟨true,491753741407⟩,⟨true,491121224680⟩⟩,
        ⟨⟨false,46734982341⟩,⟨false,46827792317⟩⟩, ⟨⟨true,4592865388⟩,⟨true,4580285267⟩⟩,
        ⟨⟨false,467701472⟩,⟨false,469348612⟩⟩, ⟨⟨true,48852622⟩,⟨true,48640900⟩⟩,
        ⟨⟨false,5150583⟩,⟨false,5177662⟩⟩, ⟨⟨true,555401⟩,⟨true,551760⟩⟩,
        ⟨⟨false,59647⟩,⟨false,60332⟩⟩, ⟨⟨true,6713⟩,⟨true,6382⟩⟩,
        ⟨⟨false,607⟩,⟨false,901⟩⟩, ⟨⟨true,231⟩,⟨false,57⟩⟩], [
        ⟨⟨false,6236592041827⟩,⟨false,6238872777802⟩⟩,
        ⟨⟨true,494053552282⟩,⟨true,493420196536⟩⟩,
        ⟨⟨false,46969749283⟩,⟨false,47062843553⟩⟩, ⟨⟨true,4617333361⟩,⟨true,4604702665⟩⟩,
        ⟨⟨false,470287210⟩,⟨false,471941999⟩⟩, ⟨⟨true,49130765⟩,⟨true,48917979⟩⟩,
        ⟨⟨false,5180582⟩,⟨false,5207808⟩⟩, ⟨⟨true,558697⟩,⟨true,555040⟩⟩,
        ⟨⟨false,60002⟩,⟨false,60694⟩⟩, ⟨⟨true,6752⟩,⟨true,6421⟩⟩,
        ⟨⟨false,609⟩,⟨false,907⟩⟩, ⟨⟨true,232⟩,⟨false,57⟩⟩, ⟨⟨true,93⟩,⟨false,197⟩⟩,
        ⟨⟨true,161⟩,⟨false,127⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,6276013506851⟩,⟨false,6278311161633⟩⟩, [
        ⟨⟨false,6252452580803⟩,⟨false,6254762350408⟩⟩,
        ⟨⟨true,488896968762⟩,⟨true,488261466500⟩⟩,
        ⟨⟨false,46945492330⟩,⟨false,47038707080⟩⟩, ⟨⟨true,4577133139⟩,⟨true,4564510580⟩⟩,
        ⟨⟨false,468893453⟩,⟨false,470544680⟩⟩, ⟨⟨true,48761138⟩,⟨true,48548986⟩⟩,
        ⟨⟨false,5157673⟩,⟨false,5184831⟩⟩, ⟨⟨true,554864⟩,⟨true,551173⟩⟩,
        ⟨⟨false,59667⟩,⟨false,60400⟩⟩, ⟨⟨true,6729⟩,⟨true,6350⟩⟩,
        ⟨⟨false,591⟩,⟨false,933⟩⟩, ⟨⟨true,247⟩,⟨false,89⟩⟩], [
        ⟨⟨false,6276013506851⟩,⟨false,6278311161633⟩⟩,
        ⟨⟨true,491188889183⟩,⟨true,490552552404⟩⟩,
        ⟨⟨false,47180857118⟩,⟨false,47274356277⟩⟩, ⟨⟨true,4601555212⟩,⟨true,4588882037⟩⟩,
        ⟨⟨false,471482758⟩,⟨false,473141641⟩⟩, ⟨⟨true,49039000⟩,⟨true,48825783⟩⟩,
        ⟨⟨false,5187692⟩,⟨false,5215001⟩⟩, ⟨⟨true,558158⟩,⟨true,554453⟩⟩,
        ⟨⟨false,60022⟩,⟨false,60762⟩⟩, ⟨⟨true,6768⟩,⟨true,6389⟩⟩,
        ⟨⟨false,593⟩,⟨false,939⟩⟩, ⟨⟨true,248⟩,⟨false,89⟩⟩, ⟨⟨true,109⟩,⟨false,229⟩⟩,
        ⟨⟨true,177⟩,⟨false,159⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,6292974037832⟩,⟨false,6295280795470⟩⟩, [
        ⟨⟨false,6269322018697⟩,⟨false,6271640968327⟩⟩,
        ⟨⟨true,487153460747⟩,⟨true,486516318207⟩⟩,
        ⟨⟨false,47126963434⟩,⟨false,47220446606⟩⟩, ⟨⟨true,4558110148⟩,⟨true,4545447832⟩⟩,
        ⟨⟨false,470901847⟩,⟨false,472558415⟩⟩, ⟨⟨true,48547611⟩,⟨true,48334755⟩⟩,
        ⟨⟨false,5180511⟩,⟨false,5207799⟩⟩, ⟨⟨true,552422⟩,⟨true,548676⟩⟩,
        ⟨⟨false,59914⟩,⟨false,60695⟩⟩, ⟨⟨true,6725⟩,⟨true,6298⟩⟩,
        ⟨⟨false,575⟩,⟨false,965⟩⟩, ⟨⟨true,263⟩,⟨false,121⟩⟩], [
        ⟨⟨false,6292974037832⟩,⟨false,6295280795470⟩⟩,
        ⟨⟨true,489435831310⟩,⟨true,488797857534⟩⟩,
        ⟨⟨false,47363336425⟩,⟨false,47457104401⟩⟩, ⟨⟨true,4582425018⟩,⟨true,4569711992⟩⟩,
        ⟨⟨false,473502627⟩,⟨false,475166868⟩⟩, ⟨⟨true,48824236⟩,⟨true,48610312⟩⟩,
        ⟨⟨false,5210666⟩,⟨false,5238102⟩⟩, ⟨⟨true,555706⟩,⟨true,551939⟩⟩,
        ⟨⟨false,60269⟩,⟨false,61057⟩⟩, ⟨⟨true,6764⟩,⟨true,6337⟩⟩,
        ⟨⟨false,577⟩,⟨false,971⟩⟩, ⟨⟨true,264⟩,⟨false,121⟩⟩, ⟨⟨true,125⟩,⟨false,261⟩⟩,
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
        (hz : (⟨⟨true,338311270085⟩,⟨true,327739042895⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 2 bands d0 d1 θ :=
    enclose (p := 2) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,338311270085⟩,⟨true,327739042895⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA112) (ab := accB112)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z36B0
