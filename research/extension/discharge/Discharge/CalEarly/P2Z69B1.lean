import Discharge.CalEarly.P2Z69D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z69B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P2Z69D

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

private def midA : Iv := ⟨⟨false,14825953014991⟩,⟨false,14828031934725⟩⟩
private def halfA : Iv := ⟨⟨false,3799773837526⟩,⟨false,3799821722460⟩⟩
private def midB : Iv := ⟨⟨false,22639409225907⟩,⟨false,22641604106321⟩⟩
private def halfB : Iv := ⟨⟨false,4013682373384⟩,⟨false,4013750449141⟩⟩
private def midDiff : Iv := ⟨⟨true,7813572171598⟩,⟨true,7813456210912⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3891660097905⟩,⟨true,3891598142962⟩⟩,
    ⟨⟨false,129432160359⟩,⟨false,129432588940⟩⟩, ⟨⟨false,825031548⟩,⟨false,825129575⟩⟩,
    ⟨⟨true,15651118⟩,⟨true,15650092⟩⟩, ⟨⟨true,777696⟩,⟨true,777629⟩⟩,
    ⟨⟨false,14878⟩,⟨false,14884⟩⟩, ⟨⟨false,820⟩,⟨false,823⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3891599112526⟩,⟨false,3891659160800⟩⟩,
    ⟨⟨false,132027335716⟩,⟨false,132028330289⟩⟩, ⟨⟨false,1177720324⟩,⟨false,1177818149⟩⟩,
    ⟨⟨true,13615799⟩,⟨true,13615664⟩⟩, ⟨⟨true,1045889⟩,⟨true,1045789⟩⟩,
    ⟨⟨false,10910⟩,⟨false,10914⟩⟩, ⟨⟨false,1358⟩,⟨false,1361⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1174483823589⟩,⟨false,1174818296670⟩⟩, [
        ⟨⟨false,1168169845387⟩,⟨false,1168508277732⟩⟩,
        ⟨⟨true,120949147614⟩,⟨true,120839727989⟩⟩,
        ⟨⟨false,12579328743⟩,⟨false,12599023290⟩⟩, ⟨⟨true,1320549384⟩,⟨true,1317558407⟩⟩,
        ⟨⟨false,138819886⟩,⟨false,139239008⟩⟩, ⟨⟨true,14765489⟩,⟨true,14709381⟩⟩,
        ⟨⟨false,1567029⟩,⟨false,1574349⟩⟩, ⟨⟨true,168742⟩,⟨true,167782⟩⟩,
        ⟨⟨false,18039⟩,⟨false,18188⟩⟩, ⟨⟨true,1989⟩,⟨true,1929⟩⟩,
        ⟨⟨false,186⟩,⟨false,238⟩⟩, ⟨⟨true,49⟩,⟨false,1⟩⟩], [
        ⟨⟨false,1174483823589⟩,⟨false,1174818296670⟩⟩,
        ⟨⟨true,121610547098⟩,⟨true,121501073205⟩⟩,
        ⟨⟨false,12649011104⟩,⟨false,12668763704⟩⟩, ⟨⟨true,1327945173⟩,⟨true,1324942186⟩⟩,
        ⟨⟨false,139606531⟩,⟨false,140027586⟩⟩, ⟨⟨true,14850009⟩,⟨true,14793616⟩⟩,
        ⟨⟨false,1576090⟩,⟨false,1583451⟩⟩, ⟨⟨true,169727⟩,⟨true,168762⟩⟩,
        ⟨⟨false,18144⟩,⟨false,18296⟩⟩, ⟨⟨true,1998⟩,⟨true,1942⟩⟩,
        ⟨⟨false,188⟩,⟨false,238⟩⟩, ⟨⟨true,49⟩,⟨true,0⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1981295161849⟩,⟨false,1981808047945⟩⟩, [
        ⟨⟨false,1972703923076⟩,⟨false,1973223023407⟩⟩,
        ⟨⟨true,181088187543⟩,⟨true,180913621648⟩⟩,
        ⟨⟨false,17120267128⟩,⟨false,17149153708⟩⟩, ⟨⟨true,1668863980⟩,⟨true,1664816365⟩⟩,
        ⟨⟨false,165666311⟩,⟨false,166196594⟩⟩, ⟨⟨true,16873175⟩,⟨true,16805894⟩⟩,
        ⟨⟨false,1732258⟩,⟨false,1740698⟩⟩, ⟨⟨true,181997⟩,⟨true,180900⟩⟩,
        ⟨⟨false,19068⟩,⟨false,19275⟩⟩, ⟨⟨true,2098⟩,⟨true,1989⟩⟩,
        ⟨⟨false,172⟩,⟨false,272⟩⟩, ⟨⟨true,81⟩,⟨false,17⟩⟩], [
        ⟨⟨false,1981295161849⟩,⟨false,1981808047945⟩⟩,
        ⟨⟨true,181923746973⟩,⟨true,181749119030⟩⟩,
        ⟨⟨false,17203413472⟩,⟨false,17232373601⟩⟩, ⟨⟨true,1677313691⟩,⟨true,1673251618⟩⟩,
        ⟨⟨false,166535833⟩,⟨false,167068349⟩⟩, ⟨⟨true,16964315⟩,⟨true,16896714⟩⟩,
        ⟨⟨false,1741848⟩,⟨false,1750330⟩⟩, ⟨⟨true,183024⟩,⟨true,181924⟩⟩,
        ⟨⟨false,19177⟩,⟨false,19384⟩⟩, ⟨⟨true,2107⟩,⟨true,2002⟩⟩,
        ⟨⟨false,174⟩,⟨false,272⟩⟩, ⟨⟨true,81⟩,⟨false,16⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2519269423405⟩,⟨false,2519867348860⟩⟩, [
        ⟨⟨false,2510096680545⟩,⟨false,2510701784265⟩⟩,
        ⟨⟨true,205683418924⟩,⟨true,205470102417⟩⟩,
        ⟨⟨false,18279767537⟩,⟨false,18312332719⟩⟩, ⟨⟨true,1725494974⟩,⟨true,1721169419⟩⟩,
        ⟨⟨false,168473798⟩,⟨false,169023356⟩⟩, ⟨⟨true,17017283⟩,⟨true,16948693⟩⟩,
        ⟨⟨false,1739634⟩,⟨false,1748191⟩⟩, ⟨⟨true,182413⟩,⟨true,181266⟩⟩,
        ⟨⟨false,19068⟩,⟨false,19323⟩⟩, ⟨⟨true,2130⟩,⟨true,1973⟩⟩,
        ⟨⟨false,156⟩,⟨false,304⟩⟩, ⟨⟨true,113⟩,⟨false,33⟩⟩], [
        ⟨⟨false,2519269423405⟩,⟨false,2519867348860⟩⟩,
        ⟨⟨true,206547244840⟩,⟨true,206333861129⟩⟩,
        ⟨⟨false,18364321852⟩,⟨false,18396963615⟩⟩, ⟨⟨true,1734016614⟩,⟨true,1729676294⟩⟩,
        ⟨⟨false,169347026⟩,⟨false,169898839⟩⟩, ⟨⟨true,17108625⟩,⟨true,17039702⟩⟩,
        ⟨⟨false,1749233⟩,⟨false,1757832⟩⟩, ⟨⟨true,183441⟩,⟨true,182290⟩⟩,
        ⟨⟨false,19177⟩,⟨false,19432⟩⟩, ⟨⟨true,2139⟩,⟨true,1986⟩⟩,
        ⟨⟨false,158⟩,⟨false,304⟩⟩, ⟨⟨true,113⟩,⟨false,32⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2867458800274⟩,⟨false,2868090013546⟩⟩, [
        ⟨⟨false,2858225921218⟩,⟨false,2858864491485⟩⟩,
        ⟨⟨true,211460305902⟩,⟨true,211223678374⟩⟩,
        ⟨⟨false,18399360257⟩,⟨false,18432893546⟩⟩, ⟨⟨true,1728282715⟩,⟨true,1723922689⟩⟩,
        ⟨⟨false,168540850⟩,⟨false,169091631⟩⟩, ⟨⟨true,17019039⟩,⟨true,16950367⟩⟩,
        ⟨⟨false,1739657⟩,⟨false,1748263⟩⟩, ⟨⟨true,182445⟩,⟨true,181250⟩⟩,
        ⟨⟨false,19052⟩,⟨false,19355⟩⟩, ⟨⟨true,2162⟩,⟨true,1957⟩⟩,
        ⟨⟨false,140⟩,⟨false,336⟩⟩, ⟨⟨true,145⟩,⟨false,49⟩⟩], [
        ⟨⟨false,2867458800274⟩,⟨false,2868090013546⟩⟩,
        ⟨⟨true,212325518715⟩,⟨true,212088821105⟩⟩,
        ⟨⟨false,18483948286⟩,⟨false,18517558402⟩⟩, ⟨⟨true,1736805220⟩,⟨true,1732430413⟩⟩,
        ⟨⟨false,169414103⟩,⟨false,169967137⟩⟩, ⟨⟨true,17110381⟩,⟨true,17041376⟩⟩,
        ⟨⟨false,1749256⟩,⟨false,1757904⟩⟩, ⟨⟨true,183473⟩,⟨true,182274⟩⟩,
        ⟨⟨false,19161⟩,⟨false,19464⟩⟩, ⟨⟨true,2171⟩,⟨true,1970⟩⟩,
        ⟨⟨false,142⟩,⟨false,336⟩⟩, ⟨⟨true,145⟩,⟨false,48⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,3086194536086⟩,⟨false,3086847496587⟩⟩, [
        ⟨⟨false,3076935861717⟩,⟨false,3077596301929⟩⟩,
        ⟨⟨true,208668182518⟩,⟨true,208417198204⟩⟩,
        ⟨⟨false,18450621193⟩,⟨false,18484556285⟩⟩, ⟨⟨true,1727207883⟩,⟨true,1722835021⟩⟩,
        ⟨⟨false,168565054⟩,⟨false,169116286⟩⟩, ⟨⟨true,17018486⟩,⟨true,16949759⟩⟩,
        ⟨⟨false,1739651⟩,⟨false,1748306⟩⟩, ⟨⟨true,182461⟩,⟨true,181218⟩⟩,
        ⟨⟨false,19036⟩,⟨false,19387⟩⟩, ⟨⟨true,2178⟩,⟨true,1925⟩⟩,
        ⟨⟨false,124⟩,⟨false,368⟩⟩, ⟨⟨true,161⟩,⟨false,81⟩⟩], [
        ⟨⟨false,3086194536086⟩,⟨false,3086847496587⟩⟩,
        ⟨⟨true,209532852986⟩,⟨true,209281801897⟩⟩,
        ⟨⟨false,18535221407⟩,⟨false,18569233388⟩⟩, ⟨⟨true,1735730102⟩,⟨true,1731342453⟩⟩,
        ⟨⟨false,169438314⟩,⟨false,169991800⟩⟩, ⟨⟨true,17109828⟩,⟨true,17040768⟩⟩,
        ⟨⟨false,1749250⟩,⟨false,1757947⟩⟩, ⟨⟨true,183489⟩,⟨true,182242⟩⟩,
        ⟨⟨false,19145⟩,⟨false,19496⟩⟩, ⟨⟨true,2187⟩,⟨true,1938⟩⟩,
        ⟨⟨false,126⟩,⟨false,368⟩⟩, ⟨⟨true,161⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩,
        ⟨⟨true,144⟩,⟨false,96⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,3219568676211⟩,⟨false,3220245780841⟩⟩, [
        ⟨⟨false,3210185504786⟩,⟨false,3210870405369⟩⟩,
        ⟨⟨true,203030194117⟩,⟨true,202770120221⟩⟩,
        ⟨⟨false,18698819021⟩,⟨false,18733446320⟩⟩, ⟨⟨true,1715877758⟩,⟨true,1711457198⟩⟩,
        ⟨⟨false,169099140⟩,⟨false,169653576⟩⟩, ⟨⟨true,16992619⟩,⟨true,16923655⟩⟩,
        ⟨⟨false,1740912⟩,⟨false,1749626⟩⟩, ⟨⟨true,182420⟩,⟨true,181128⟩⟩,
        ⟨⟨false,19020⟩,⟨false,19419⟩⟩, ⟨⟨true,2194⟩,⟨true,1893⟩⟩,
        ⟨⟨false,108⟩,⟨false,400⟩⟩, ⟨⟨true,177⟩,⟨false,113⟩⟩], [
        ⟨⟨false,3219568676211⟩,⟨false,3220245780841⟩⟩,
        ⟨⟨true,203889180214⟩,⟨true,203629047831⟩⟩,
        ⟨⟨false,18783687318⟩,⟨false,18818391351⟩⟩, ⟨⟨true,1724386992⟩,⟨true,1719951613⟩⟩,
        ⟨⟨false,169973047⟩,⟨false,170529736⟩⟩, ⟨⟨true,17083928⟩,⟨true,17014630⟩⟩,
        ⟨⟨false,1750515⟩,⟨false,1759269⟩⟩, ⟨⟨true,183447⟩,⟨true,182152⟩⟩,
        ⟨⟨false,19129⟩,⟨false,19528⟩⟩, ⟨⟨true,2203⟩,⟨true,1906⟩⟩,
        ⟨⟨false,110⟩,⟨false,400⟩⟩, ⟨⟨true,177⟩,⟨false,112⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩,
        ⟨⟨true,160⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,3298506970430⟩,⟨false,3299204914101⟩⟩, [
        ⟨⟨false,3288916024449⟩,⟨false,3289622068826⟩⟩,
        ⟨⟨true,197358737571⟩,⟨true,197092792545⟩⟩,
        ⟨⟨false,19113104422⟩,⟨false,19148495544⟩⟩, ⟨⟨true,1685196490⟩,⟨true,1680697636⟩⟩,
        ⟨⟨false,171401361⟩,⟨false,171963729⟩⟩, ⟨⟨true,16817711⟩,⟨true,16747933⟩⟩,
        ⟨⟨false,1754343⟩,⟨false,1763167⟩⟩, ⟨⟨true,181399⟩,⟨true,180052⟩⟩,
        ⟨⟨false,19079⟩,⟨false,19526⟩⟩, ⟨⟨true,2209⟩,⟨true,1860⟩⟩, ⟨⟨false,92⟩,⟨false,432⟩⟩,
        ⟨⟨true,193⟩,⟨false,145⟩⟩], [
        ⟨⟨false,3298506970430⟩,⟨false,3299204914101⟩⟩,
        ⟨⟨true,198202337068⟩,⟨true,197936342494⟩⟩,
        ⟨⟨false,19199127493⟩,⟨false,19234595362⟩⟩, ⟨⟨true,1693617968⟩,⟨true,1689104227⟩⟩,
        ⟨⟨false,172282011⟩,⟨false,172846654⟩⟩, ⟨⟨true,16908496⟩,⟨true,16838383⟩⟩,
        ⟨⟨false,1763985⟩,⟨false,1772853⟩⟩, ⟨⟨true,182422⟩,⟨true,181075⟩⟩,
        ⟨⟨false,19188⟩,⟨false,19635⟩⟩, ⟨⟨true,2218⟩,⟨true,1873⟩⟩, ⟨⟨false,94⟩,⟨false,432⟩⟩,
        ⟨⟨true,193⟩,⟨false,144⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩, ⟨⟨true,176⟩,⟨false,160⟩⟩,
        ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,3343856000896⟩,⟨false,3344569740641⟩⟩, [
        ⟨⟨false,3334028120474⟩,⟨false,3334750178658⟩⟩,
        ⟨⟨true,192760256615⟩,⟨true,192490479504⟩⟩,
        ⟨⟨false,19585141498⟩,⟨false,19621213048⟩⟩, ⟨⟨true,1636398112⟩,⟨true,1631801996⟩⟩,
        ⟨⟨false,176481301⟩,⟨false,177056427⟩⟩, ⟨⟨true,16285320⟩,⟨true,16213840⟩⟩,
        ⟨⟨false,1810494⟩,⟨false,1819562⟩⟩, ⟨⟨true,175457⟩,⟨true,174039⟩⟩,
        ⟨⟨false,19692⟩,⟨false,20190⟩⟩, ⟨⟨true,2163⟩,⟨true,1765⟩⟩, ⟨⟨false,77⟩,⟨false,465⟩⟩,
        ⟨⟨true,209⟩,⟨false,177⟩⟩], [
        ⟨⟨false,3343856000896⟩,⟨false,3344569740641⟩⟩,
        ⟨⟨true,193579362571⟩,⟨true,193309542448⟩⟩,
        ⟨⟨false,19673714457⟩,⟨false,19709863388⟩⟩, ⟨⟨true,1644552313⟩,⟨true,1639941124⟩⟩,
        ⟨⟨false,177390149⟩,⟨false,177967588⟩⟩, ⟨⟨true,16373112⟩,⟨true,16301289⟩⟩,
        ⟨⟨false,1820457⟩,⟨false,1829570⟩⟩, ⟨⟨true,176447⟩,⟨true,175027⟩⟩,
        ⟨⟨false,19805⟩,⟨false,20301⟩⟩, ⟨⟨true,2171⟩,⟨true,1778⟩⟩, ⟨⟨false,79⟩,⟨false,465⟩⟩,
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
    ⟨true, ⟨⟨false,3159681129524⟩,⟨false,3161031341216⟩⟩, [
        ⟨⟨false,3141872994270⟩,⟨false,3143229413400⟩⟩,
        ⟨⟨true,333203060243⟩,⟨true,332845909206⟩⟩,
        ⟨⟨false,35475989215⟩,⟨false,35538381703⟩⟩, ⟨⟨true,3812841710⟩,⟨true,3803375153⟩⟩,
        ⟨⟨false,410054020⟩,⟨false,411392479⟩⟩, ⟨⟨true,44627736⟩,⟨true,44446167⟩⟩,
        ⟨⟨false,4842003⟩,⟨false,4866012⟩⟩, ⟨⟨true,533143⟩,⟨true,530000⟩⟩,
        ⟨⟨false,58259⟩,⟨false,58693⟩⟩, ⟨⟨true,6506⟩,⟨true,6415⟩⟩,
        ⟨⟨false,689⟩,⟨false,744⟩⟩, ⟨⟨true,105⟩,⟨true,55⟩⟩], [
        ⟨⟨false,3159681129524⟩,⟨false,3161031341216⟩⟩,
        ⟨⟨true,335113056157⟩,⟨true,334755176496⟩⟩,
        ⟨⟨false,35681839873⟩,⟨false,35744469953⟩⟩, ⟨⟨true,3835198724⟩,⟨true,3825688211⟩⟩,
        ⟨⟨false,412484906⟩,⟨false,413830244⟩⟩, ⟨⟨true,44894826⟩,⟨true,44712265⟩⟩,
        ⟨⟨false,4871263⟩,⟨false,4895409⟩⟩, ⟨⟨true,536397⟩,⟨true,533231⟩⟩,
        ⟨⟨false,58618⟩,⟨false,59054⟩⟩, ⟨⟨true,6544⟩,⟨true,6456⟩⟩,
        ⟨⟨false,692⟩,⟨false,749⟩⟩, ⟨⟨true,105⟩,⟨true,56⟩⟩, ⟨⟨true,13⟩,⟨false,37⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,4809321926637⟩,⟨false,4811259941070⟩⟩, [
        ⟨⟨false,4786587678603⟩,⟨false,4788535144139⟩⟩,
        ⟨⟨true,459723667907⟩,⟨true,459208495173⟩⟩,
        ⟨⟨false,45298686306⟩,⟨false,45382900647⟩⟩, ⟨⟨true,4587380764⟩,⟨true,4575388358⟩⟩,
        ⟨⟨false,471354423⟩,⟨false,472962707⟩⟩, ⟨⟨true,49568833⟩,⟨true,49359662⟩⟩,
        ⟨⟨false,5239224⟩,⟨false,5266010⟩⟩, ⟨⟨true,565792⟩,⟨true,562348⟩⟩,
        ⟨⟨false,60894⟩,⟨false,61394⟩⟩, ⟨⟨true,6753⟩,⟨true,6608⟩⟩,
        ⟨⟨false,685⟩,⟨false,789⟩⟩, ⟨⟨true,137⟩,⟨true,39⟩⟩], [
        ⟨⟨false,4809321926637⟩,⟨false,4811259941070⟩⟩,
        ⟨⟨true,462020995283⟩,⟨true,461504939795⟩⟩,
        ⟨⟨false,45535280995⟩,⟨false,45619779876⟩⟩, ⟨⟨true,4612208851⟩,⟨true,4600165766⟩⟩,
        ⟨⟨false,473984552⟩,⟨false,475600510⟩⟩, ⟨⟨true,49852246⟩,⟨true,49641994⟩⟩,
        ⟨⟨false,5269817⟩,⟨false,5296749⟩⟩, ⟨⟨true,569159⟩,⟨true,565690⟩⟩,
        ⟨⟨false,61264⟩,⟨false,61767⟩⟩, ⟨⟨true,6791⟩,⟨true,6650⟩⟩,
        ⟨⟨false,688⟩,⟨false,794⟩⟩, ⟨⟨true,137⟩,⟨true,40⟩⟩, ⟨⟨true,29⟩,⟨false,69⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,5642439184988⟩,⟨false,5644615518813⟩⟩, [
        ⟨⟨false,5618736163619⟩,⟨false,5620923111477⟩⟩,
        ⟨⟨true,499272536899⟩,⟨true,498688509690⟩⟩,
        ⟨⟨false,47230555917⟩,⟨false,47321291796⟩⟩, ⟨⟨true,4684993983⟩,⟨true,4672499056⟩⟩,
        ⟨⟨false,476348934⟩,⟨false,477992925⟩⟩, ⟨⟨true,49833122⟩,⟨true,49621488⟩⟩,
        ⟨⟨false,5253156⟩,⟨false,5280135⟩⟩, ⟨⟨true,566578⟩,⟨true,563078⟩⟩,
        ⟨⟨false,60914⟩,⟨false,61462⟩⟩, ⟨⟨true,6785⟩,⟨true,6592⟩⟩,
        ⟨⟨false,669⟩,⟨false,821⟩⟩, ⟨⟨true,169⟩,⟨true,23⟩⟩], [
        ⟨⟨false,5642439184988⟩,⟨false,5644615518813⟩⟩,
        ⟨⟨true,501618593859⟩,⟨true,501033652350⟩⟩,
        ⟨⟨false,47469655241⟩,⟨false,47560682251⟩⟩, ⟨⟨true,4709954005⟩,⟨true,4697407777⟩⟩,
        ⟨⟨false,478986058⟩,⟨false,480637774⟩⟩, ⟨⟨true,50116917⟩,⟨true,49904199⟩⟩,
        ⟨⟨false,5283769⟩,⟨false,5310893⟩⟩, ⟨⟨true,569945⟩,⟨true,566423⟩⟩,
        ⟨⟨false,61284⟩,⟨false,61835⟩⟩, ⟨⟨true,6823⟩,⟨true,6634⟩⟩,
        ⟨⟨false,672⟩,⟨false,826⟩⟩, ⟨⟨true,169⟩,⟨true,24⟩⟩, ⟨⟨true,45⟩,⟨false,101⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,6049438235618⟩,⟨false,6051702697893⟩⟩, [
        ⟨⟨false,6025655837848⟩,⟨false,6027931085879⟩⟩,
        ⟨⟨true,506539053218⟩,⟨true,505925092610⟩⟩,
        ⟨⟨false,47388464130⟩,⟨false,47480497668⟩⟩, ⟨⟨true,4688824780⟩,⟨true,4676281658⟩⟩,
        ⟨⟨false,476444383⟩,⟨false,478090131⟩⟩, ⟨⟨true,49835695⟩,⟨true,49623962⟩⟩,
        ⟨⟨false,5253203⟩,⟨false,5280230⟩⟩, ⟨⟨true,566610⟩,⟨true,563062⟩⟩,
        ⟨⟨false,60898⟩,⟨false,61494⟩⟩, ⟨⟨true,6817⟩,⟨true,6576⟩⟩,
        ⟨⟨false,653⟩,⟨false,853⟩⟩, ⟨⟨true,201⟩,⟨true,7⟩⟩], [
        ⟨⟨false,6049438235618⟩,⟨false,6051702697893⟩⟩,
        ⟨⟨true,508887016492⟩,⟨true,508272136260⟩⟩,
        ⟨⟨false,47627611433⟩,⟨false,47719936489⟩⟩, ⟨⟨true,4713786068⟩,⟨true,4701191632⟩⟩,
        ⟨⟨false,479081541⟩,⟨false,480735014⟩⟩, ⟨⟨true,50119490⟩,⟨true,49906673⟩⟩,
        ⟨⟨false,5283816⟩,⟨false,5310988⟩⟩, ⟨⟨true,569977⟩,⟨true,566407⟩⟩,
        ⟨⟨false,61268⟩,⟨false,61867⟩⟩, ⟨⟨true,6855⟩,⟨true,6618⟩⟩,
        ⟨⟨false,656⟩,⟨false,858⟩⟩, ⟨⟨true,201⟩,⟨true,8⟩⟩, ⟨⟨true,61⟩,⟨false,133⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,6241762815200⟩,⟨false,6244070130673⟩⟩, [
        ⟨⟨false,6217959216918⟩,⟨false,6220277424863⟩⟩,
        ⟨⟨true,504216521860⟩,⟨true,503589322605⟩⟩,
        ⟨⟨false,47430590908⟩,⟨false,47522949540⟩⟩, ⟨⟨true,4687944112⟩,⟨true,4675390827⟩⟩,
        ⟨⟨false,476464259⟩,⟨false,478110368⟩⟩, ⟨⟨true,49835244⟩,⟨true,49623458⟩⟩,
        ⟨⟨false,5253195⟩,⟨false,5280270⟩⟩, ⟨⟨true,566627⟩,⟨true,563031⟩⟩,
        ⟨⟨false,60882⟩,⟨false,61526⟩⟩, ⟨⟨true,6834⟩,⟨true,6545⟩⟩,
        ⟨⟨false,637⟩,⟨false,885⟩⟩, ⟨⟨true,218⟩,⟨false,24⟩⟩], [
        ⟨⟨false,6241762815200⟩,⟨false,6244070130673⟩⟩,
        ⟨⟨true,506564040934⟩,⟨true,505935924592⟩⟩,
        ⟨⟨false,47669748238⟩,⟨false,47762398393⟩⟩, ⟨⟨true,4712905164⟩,⟨true,4700300562⟩⟩,
        ⟨⟨false,479101423⟩,⟨false,480755258⟩⟩, ⟨⟨true,50119039⟩,⟨true,49906168⟩⟩,
        ⟨⟨false,5283808⟩,⟨false,5311028⟩⟩, ⟨⟨true,569994⟩,⟨true,566376⟩⟩,
        ⟨⟨false,61252⟩,⟨false,61899⟩⟩, ⟨⟨true,6872⟩,⟨true,6587⟩⟩,
        ⟨⟨false,640⟩,⟨false,890⟩⟩, ⟨⟨true,218⟩,⟨false,23⟩⟩, ⟨⟨true,77⟩,⟨false,165⟩⟩,
        ⟨⟨true,145⟩,⟨false,95⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,6329670218718⟩,⟨false,6332006269294⟩⟩, [
        ⟨⟨false,6305784601942⟩,⟨false,6308131758462⟩⟩,
        ⟨⟨true,500503485592⟩,⟨true,499870244388⟩⟩,
        ⟨⟨false,47594089192⟩,⟨false,47686920731⟩⟩, ⟨⟨true,4680464243⟩,⟨true,4667880896⟩⟩,
        ⟨⟨false,476818300⟩,⟨false,478466427⟩⟩, ⟨⟨true,49817997⟩,⟨true,49606050⟩⟩,
        ⟨⟨false,5254036⟩,⟨false,5281164⟩⟩, ⟨⟨true,566607⟩,⟨true,562961⟩⟩,
        ⟨⟨false,60866⟩,⟨false,61558⟩⟩, ⟨⟨true,6850⟩,⟨true,6513⟩⟩,
        ⟨⟨false,621⟩,⟨false,917⟩⟩, ⟨⟨true,234⟩,⟨false,56⟩⟩], [
        ⟨⟨false,6329670218718⟩,⟨false,6332006269294⟩⟩,
        ⟨⟨true,502847252793⟩,⟨true,502213099026⟩⟩,
        ⟨⟨false,47833424201⟩,⟨false,47926547168⟩⟩, ⟨⟨true,4705416627⟩,⟨true,4692781956⟩⟩,
        ⟨⟨false,479455899⟩,⟨false,481111752⟩⟩, ⟨⟨true,50101767⟩,⟨true,49888738⟩⟩,
        ⟨⟨false,5284649⟩,⟨false,5311923⟩⟩, ⟨⟨true,569974⟩,⟨true,566306⟩⟩,
        ⟨⟨false,61236⟩,⟨false,61931⟩⟩, ⟨⟨true,6888⟩,⟨true,6555⟩⟩,
        ⟨⟨false,624⟩,⟨false,922⟩⟩, ⟨⟨true,234⟩,⟨false,55⟩⟩, ⟨⟨true,93⟩,⟨false,197⟩⟩,
        ⟨⟨true,161⟩,⟨false,127⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,6368537672816⟩,⟨false,6370890547319⟩⟩, [
        ⟨⟨false,6344547746417⟩,⟨false,6346911874584⟩⟩,
        ⟨⟨true,497683926491⟩,⟨true,497047810361⟩⟩,
        ⟨⟨false,47802070221⟩,⟨false,47895291237⟩⟩, ⟨⟨true,4664905287⟩,⟨true,4652281100⟩⟩,
        ⟨⟨false,477998330⟩,⟨false,479650391⟩⟩, ⟨⟨true,49727341⟩,⟨true,49514976⟩⟩,
        ⟨⟨false,5261067⟩,⟨false,5288277⟩⟩, ⟨⟨true,566074⟩,⟨true,562377⟩⟩,
        ⟨⟨false,60885⟩,⟨false,61626⟩⟩, ⟨⟨true,6866⟩,⟨true,6481⟩⟩,
        ⟨⟨false,605⟩,⟨false,949⟩⟩, ⟨⟨true,250⟩,⟨false,88⟩⟩], [
        ⟨⟨false,6368537672816⟩,⟨false,6370890547319⟩⟩,
        ⟨⟨true,500019890516⟩,⟨true,499382866073⟩⟩,
        ⟨⟨false,48041997055⟩,⟨false,48135509613⟩⟩, ⟨⟨true,4689812187⟩,⟨true,4677136644⟩⟩,
        ⟨⟨false,480639469⟩,⟨false,482299258⟩⟩, ⟨⟨true,50010833⟩,⟨true,49797387⟩⟩,
        ⟨⟨false,5291707⟩,⟨false,5319060⟩⟩, ⟨⟨true,569439⟩,⟨true,565721⟩⟩,
        ⟨⟨false,61256⟩,⟨false,61999⟩⟩, ⟨⟨true,6904⟩,⟨true,6523⟩⟩,
        ⟨⟨false,608⟩,⟨false,954⟩⟩, ⟨⟨true,250⟩,⟨false,87⟩⟩, ⟨⟨true,109⟩,⟨false,229⟩⟩,
        ⟨⟨true,177⟩,⟨false,159⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,6385160948698⟩,⟨false,6387522812140⟩⟩, [
        ⟨⟨false,6361081580383⟩,⟨false,6363454769928⟩⟩,
        ⟨⟨true,495973531059⟩,⟨true,495335831760⟩⟩,
        ⟨⟨false,47980257595⟩,⟨false,48073735735⟩⟩, ⟨⟨true,4646209600⟩,⟨true,4633547316⟩⟩,
        ⟨⟨false,479973945⟩,⟨false,481631128⟩⟩, ⟨⟨true,49517109⟩,⟨true,49304070⟩⟩,
        ⟨⟨false,5283574⟩,⟨false,5310909⟩⟩, ⟨⟨true,563667⟩,⟨true,559911⟩⟩,
        ⟨⟨false,61124⟩,⟨false,61916⟩⟩, ⟨⟨true,6862⟩,⟨true,6429⟩⟩,
        ⟨⟨false,589⟩,⟨false,981⟩⟩, ⟨⟨true,266⟩,⟨false,120⟩⟩], [
        ⟨⟨false,6385160948698⟩,⟨false,6387522812140⟩⟩,
        ⟨⟨true,498300109820⟩,⟨true,497661505265⟩⟩,
        ⟨⟨false,48221176156⟩,⟨false,48314946214⟩⟩, ⟨⟨true,4671010953⟩,⟨true,4658297225⟩⟩,
        ⟨⟨false,482626395⟩,⟨false,484291320⟩⟩, ⟨⟨true,49799382⟩,⟨true,49585259⟩⟩,
        ⟨⟨false,5314343⟩,⟨false,5341825⟩⟩, ⟨⟨true,567018⟩,⟨true,563242⟩⟩,
        ⟨⟨false,61499⟩,⟨false,62293⟩⟩, ⟨⟨true,6900⟩,⟨true,6471⟩⟩,
        ⟨⟨false,592⟩,⟨false,986⟩⟩, ⟨⟨true,266⟩,⟨false,119⟩⟩, ⟨⟨true,125⟩,⟨false,261⟩⟩,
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
        (hz : (⟨⟨false,370027951656⟩,⟨false,380600178846⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 2 bands d0 d1 θ :=
    enclose (p := 2) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,370027951656⟩,⟨false,380600178846⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA112) (ab := accB112)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z69B1
