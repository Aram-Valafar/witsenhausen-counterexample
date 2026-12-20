import Discharge.CalEarly.P2Z46D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z46B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P2Z46D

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

private def midA : Iv := ⟨⟨false,14730350404348⟩,⟨false,14732428677354⟩⟩
private def halfA : Iv := ⟨⟨false,3797577713462⟩,⟨false,3797625444741⟩⟩
private def midB : Iv := ⟨⟨false,22538484172613⟩,⟨false,22540678132142⟩⟩
private def halfB : Iv := ⟨⟨false,4010556054799⟩,⟨false,4010624010052⟩⟩
private def midDiff : Iv := ⟨⟨true,7808249454790⟩,⟨true,7808133768263⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3888903043357⟩,⟨true,3888843264404⟩⟩,
    ⟨⟨false,129412598867⟩,⟨false,129413023919⟩⟩, ⟨⟨false,820528376⟩,⟨false,820626340⟩⟩,
    ⟨⟨true,15697514⟩,⟨true,15696494⟩⟩, ⟨⟨true,774781⟩,⟨true,774713⟩⟩,
    ⟨⟨false,14956⟩,⟨false,14962⟩⟩, ⟨⟨false,815⟩,⟨false,819⟩⟩, ⟨⟨true,10⟩,⟨true,8⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3888842869968⟩,⟨false,3888903470270⟩⟩,
    ⟨⟨false,131981750990⟩,⟨false,131982741707⟩⟩, ⟨⟨false,1173223388⟩,⟨false,1173321153⟩⟩,
    ⟨⟨true,13621218⟩,⟨true,13621089⟩⟩, ⟨⟨true,1041598⟩,⟨true,1041500⟩⟩,
    ⟨⟨false,10946⟩,⟨false,10950⟩⟩, ⟨⟨false,1348⟩,⟨false,1351⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1161246934892⟩,⟨false,1161576287237⟩⟩, [
        ⟨⟨false,1155006735548⟩,⟨false,1155339779085⟩⟩,
        ⟨⟨true,119560722971⟩,⟨true,119455066672⟩⟩,
        ⟨⟨false,12432824745⟩,⟨false,12451787228⟩⟩, ⟨⟨true,1304848309⟩,⟨true,1301970384⟩⟩,
        ⟨⟨false,137152371⟩,⟨false,137555663⟩⟩, ⟨⟨true,14584089⟩,⟨true,14530078⟩⟩,
        ⟨⟨false,1547652⟩,⟨false,1554708⟩⟩, ⟨⟨true,166604⟩,⟨true,165679⟩⟩,
        ⟨⟨false,17810⟩,⟨false,17954⟩⟩, ⟨⟨true,1963⟩,⟨true,1904⟩⟩,
        ⟨⟨false,184⟩,⟨false,235⟩⟩, ⟨⟨true,49⟩,⟨false,2⟩⟩], [
        ⟨⟨false,1161246934892⟩,⟨false,1161576287237⟩⟩,
        ⟨⟨true,120214282520⟩,⟨true,120108562131⟩⟩,
        ⟨⟨false,12501667406⟩,⟨false,12520687026⟩⟩, ⟨⟨true,1312153500⟩,⟨true,1309263879⟩⟩,
        ⟨⟨false,137929258⟩,⟨false,138334432⟩⟩, ⟨⟨true,14667540⟩,⟨true,14613259⟩⟩,
        ⟨⟨false,1556605⟩,⟨false,1563692⟩⟩, ⟨⟨true,167579⟩,⟨true,166646⟩⟩,
        ⟨⟨false,17911⟩,⟨false,18062⟩⟩, ⟨⟨true,1973⟩,⟨true,1916⟩⟩,
        ⟨⟨false,185⟩,⟨false,235⟩⟩, ⟨⟨true,49⟩,⟨false,2⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1961490085787⟩,⟨false,1961995501928⟩⟩, [
        ⟨⟨false,1952992396655⟩,⟨false,1953503627887⟩⟩,
        ⟨⟨true,179193657683⟩,⟨true,179025095513⟩⟩,
        ⟨⟨false,16934577632⟩,⟨false,16962405242⟩⟩, ⟨⟨true,1650047431⟩,⟨true,1646150116⟩⟩,
        ⟨⟨false,163754713⟩,⟨false,164265323⟩⟩, ⟨⟨true,16671875⟩,⟨true,16607065⟩⟩,
        ⟨⟨false,1711307⟩,⟨false,1719446⟩⟩, ⟨⟨true,179728⟩,⟨true,178672⟩⟩,
        ⟨⟨false,18830⟩,⟨false,19028⟩⟩, ⟨⟨true,2072⟩,⟨true,1964⟩⟩,
        ⟨⟨false,170⟩,⟨false,269⟩⟩, ⟨⟨true,81⟩,⟨false,18⟩⟩], [
        ⟨⟨false,1961490085787⟩,⟨false,1961995501928⟩⟩,
        ⟨⟨true,180019828196⟩,⟨true,179851190351⟩⟩,
        ⟨⟨false,17016761178⟩,⟨false,17044661221⟩⟩, ⟨⟨true,1658396642⟩,⟨true,1654485241⟩⟩,
        ⟨⟨false,164613684⟩,⟨false,165126465⟩⟩, ⟨⟨true,16761882⟩,⟨true,16696771⟩⟩,
        ⟨⟨false,1720783⟩,⟨false,1728955⟩⟩, ⟨⟨true,180743⟩,⟨true,179679⟩⟩,
        ⟨⟨false,18934⟩,⟨false,19138⟩⟩, ⟨⟨true,2082⟩,⟨true,1976⟩⟩,
        ⟨⟨false,171⟩,⟨false,269⟩⟩, ⟨⟨true,81⟩,⟨false,18⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2496792027547⟩,⟨false,2497381483038⟩⟩, [
        ⟨⟨false,2487716174591⟩,⟨false,2488312357654⟩⟩,
        ⟨⟨true,203656823673⟩,⟨true,203450826806⟩⟩,
        ⟨⟨false,18087514072⟩,⟨false,18118899199⟩⟩, ⟨⟨true,1706332989⟩,⟨true,1702166477⟩⟩,
        ⟨⟨false,166544609⟩,⟨false,167073913⟩⟩, ⟨⟨true,16815012⟩,⟨true,16748932⟩⟩,
        ⟨⟨false,1718631⟩,⟨false,1726886⟩⟩, ⟨⟨true,180142⟩,⟨true,179035⟩⟩,
        ⟨⟨false,18830⟩,⟨false,19076⟩⟩, ⟨⟨true,2104⟩,⟨true,1948⟩⟩,
        ⟨⟨false,154⟩,⟨false,301⟩⟩, ⟨⟨true,113⟩,⟨false,34⟩⟩], [
        ⟨⟨false,2496792027547⟩,⟨false,2497381483038⟩⟩,
        ⟨⟨true,204511090516⟩,⟨true,204305011835⟩⟩,
        ⟨⟨false,18171096656⟩,⟨false,18202557218⟩⟩, ⟨⟨true,1714753649⟩,⟨true,1710572753⟩⟩,
        ⟨⟨false,167407260⟩,⟨false,167938761⟩⟩, ⟨⟨true,16905213⟩,⟨true,16838829⟩⟩,
        ⟨⟨false,1728118⟩,⟨false,1736406⟩⟩, ⟨⟨true,181157⟩,⟨true,180042⟩⟩,
        ⟨⟨false,18934⟩,⟨false,19186⟩⟩, ⟨⟨true,2114⟩,⟨true,1960⟩⟩,
        ⟨⟨false,155⟩,⟨false,301⟩⟩, ⟨⟨true,113⟩,⟨false,34⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2844372285706⟩,⟨false,2844994609627⟩⟩, [
        ⟨⟨false,2835236490700⟩,⟨false,2835865709387⟩⟩,
        ⟨⟨true,209418299557⟩,⟨true,209189749947⟩⟩,
        ⟨⟨false,18206743170⟩,⟨false,18239070272⟩⟩, ⟨⟨true,1709110444⟩,⟨true,1704910306⟩⟩,
        ⟨⟨false,166611409⟩,⟨false,167141910⟩⟩, ⟨⟨true,16816761⟩,⟨true,16750601⟩⟩,
        ⟨⟨false,1718654⟩,⟨false,1726958⟩⟩, ⟨⟨true,180174⟩,⟨true,179019⟩⟩,
        ⟨⟨false,18814⟩,⟨false,19108⟩⟩, ⟨⟨true,2136⟩,⟨true,1932⟩⟩,
        ⟨⟨false,138⟩,⟨false,333⟩⟩, ⟨⟨true,145⟩,⟨false,50⟩⟩], [
        ⟨⟨false,2844372285706⟩,⟨false,2844994609627⟩⟩,
        ⟨⟨true,210273948414⟩,⟨true,210045314014⟩⟩,
        ⟨⟨false,18290359333⟩,⟨false,18322762125⟩⟩, ⟨⟨true,1717531961⟩,⟨true,1713317430⟩⟩,
        ⟨⟨false,167474084⟩,⟨false,168006780⟩⟩, ⟨⟨true,16906962⟩,⟨true,16840498⟩⟩,
        ⟨⟨false,1728141⟩,⟨false,1736478⟩⟩, ⟨⟨true,181189⟩,⟨true,180026⟩⟩,
        ⟨⟨false,18918⟩,⟨false,19218⟩⟩, ⟨⟨true,2146⟩,⟨true,1944⟩⟩,
        ⟨⟨false,139⟩,⟨false,333⟩⟩, ⟨⟨true,145⟩,⟨false,50⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,3063439064076⟩,⟨false,3064082934083⟩⟩, [
        ⟨⟨false,3054277410882⟩,⟨false,3054928292981⟩⟩,
        ⟨⟨true,206619542472⟩,⟨true,206377060199⟩⟩,
        ⟨⟨false,18258140275⟩,⟨false,18290859088⟩⟩, ⟨⟨true,1708032562⟩,⟨true,1703819853⟩⟩,
        ⟨⟨false,166635685⟩,⟨false,167166628⟩⟩, ⟨⟨true,16816207⟩,⟨true,16749992⟩⟩,
        ⟨⟨false,1718648⟩,⟨false,1727001⟩⟩, ⟨⟨true,180190⟩,⟨true,178987⟩⟩,
        ⟨⟨false,18798⟩,⟨false,19140⟩⟩, ⟨⟨true,2152⟩,⟨true,1900⟩⟩,
        ⟨⟨false,122⟩,⟨false,365⟩⟩, ⟨⟨true,161⟩,⟨false,82⟩⟩], [
        ⟨⟨false,3063439064076⟩,⟨false,3064082934083⟩⟩,
        ⟨⟨true,207474647543⟩,⟨true,207232083750⟩⟩,
        ⟨⟨false,18341768658⟩,⟨false,18374563219⟩⟩, ⟨⟨true,1716453791⟩,⟨true,1712226687⟩⟩,
        ⟨⟨false,167498368⟩,⟨false,168031506⟩⟩, ⟨⟨true,16906408⟩,⟨true,16839889⟩⟩,
        ⟨⟨false,1728135⟩,⟨false,1736521⟩⟩, ⟨⟨true,181205⟩,⟨true,179994⟩⟩,
        ⟨⟨false,18902⟩,⟨false,19250⟩⟩, ⟨⟨true,2162⟩,⟨true,1912⟩⟩,
        ⟨⟨false,123⟩,⟨false,365⟩⟩, ⟨⟨true,161⟩,⟨false,82⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩,
        ⟨⟨true,144⟩,⟨false,96⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,3197456270494⟩,⟨false,3198124231709⟩⟩, [
        ⟨⟨false,3188169500179⟩,⟨false,3188844779828⟩⟩,
        ⟨⟨true,200953609542⟩,⟨true,200702263606⟩⟩,
        ⟨⟨false,18507597158⟩,⟨false,18540988731⟩⟩, ⟨⟨true,1696643943⟩,⟨true,1692384767⟩⟩,
        ⟨⟨false,167172562⟩,⟨false,167706638⟩⟩, ⟨⟨true,16790203⟩,⟨true,16723758⟩⟩,
        ⟨⟨false,1719918⟩,⟨false,1728326⟩⟩, ⟨⟨true,180148⟩,⟨true,178897⟩⟩,
        ⟨⟨false,18782⟩,⟨false,19172⟩⟩, ⟨⟨true,2168⟩,⟨true,1868⟩⟩,
        ⟨⟨false,106⟩,⟨false,397⟩⟩, ⟨⟨true,177⟩,⟨false,114⟩⟩], [
        ⟨⟨false,3197456270494⟩,⟨false,3198124231709⟩⟩,
        ⟨⟨true,201803001386⟩,⟨true,201551582020⟩⟩,
        ⟨⟨false,18591495001⟩,⟨false,18624962170⟩⟩, ⟨⟨true,1705052128⟩,⟨true,1700778511⟩⟩,
        ⟨⟨false,168035889⟩,⟨false,168572168⟩⟩, ⟨⟨true,16880372⟩,⟨true,16813620⟩⟩,
        ⟨⟨false,1729405⟩,⟨false,1737849⟩⟩, ⟨⟨true,181163⟩,⟨true,179904⟩⟩,
        ⟨⟨false,18886⟩,⟨false,19282⟩⟩, ⟨⟨true,2178⟩,⟨true,1880⟩⟩,
        ⟨⟨false,107⟩,⟨false,397⟩⟩, ⟨⟨true,177⟩,⟨false,114⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩,
        ⟨⟨true,160⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,3277039898286⟩,⟨false,3277728752453⟩⟩, [
        ⟨⟨false,3267543670721⟩,⟨false,3268240139145⟩⟩,
        ⟨⟨true,195235839622⟩,⟨true,194978733347⟩⟩,
        ⟨⟨false,18925260694⟩,⟨false,18959399144⟩⟩, ⟨⟨true,1665713049⟩,⟨true,1661377458⟩⟩,
        ⟨⟨false,169493456⟩,⟨false,170035287⟩⟩, ⟨⟨true,16613883⟩,⟨true,16546639⟩⟩,
        ⟨⟨false,1733456⟩,⟨false,1741973⟩⟩, ⟨⟨true,179119⟩,⟨true,177812⟩⟩,
        ⟨⟨false,18841⟩,⟨false,19279⟩⟩, ⟨⟨true,2183⟩,⟨true,1835⟩⟩, ⟨⟨false,90⟩,⟨false,429⟩⟩,
        ⟨⟨true,193⟩,⟨false,146⟩⟩], [
        ⟨⟨false,3277039898286⟩,⟨false,3277728752453⟩⟩,
        ⟨⟨true,196069720499⟩,⟨true,195812549424⟩⟩,
        ⟨⟨false,19010322619⟩,⟨false,19044536671⟩⟩, ⟨⟨true,1674032773⟩,⟨true,1669682676⟩⟩,
        ⟨⟨false,170363581⟩,⟨false,170907632⟩⟩, ⟨⟨true,16703521⟩,⟨true,16635970⟩⟩,
        ⟨⟨false,1742985⟩,⟨false,1751537⟩⟩, ⟨⟨true,180131⟩,⟨true,178817⟩⟩,
        ⟨⟨false,18945⟩,⟨false,19390⟩⟩, ⟨⟨true,2193⟩,⟨true,1847⟩⟩, ⟨⟨false,91⟩,⟨false,429⟩⟩,
        ⟨⟨true,193⟩,⟨false,146⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩, ⟨⟨true,176⟩,⟨false,160⟩⟩,
        ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,3322913832432⟩,⟨false,3323618589027⟩⟩, [
        ⟨⟨false,3313177975132⟩,⟨false,3313890557071⟩⟩,
        ⟨⟨true,190584495849⟩,⟨true,190323605199⟩⟩,
        ⟨⟨false,19402686234⟩,⟨false,19437494091⟩⟩, ⟨⟨true,1616361637⟩,⟨true,1611930584⟩⟩,
        ⟨⟨false,174630534⟩,⟨false,175184868⟩⟩, ⟨⟨true,16075554⟩,⟨true,16006637⟩⟩,
        ⟨⟨false,1790230⟩,⟨false,1798988⟩⟩, ⟨⟨true,173113⟩,⟨true,171735⟩⟩,
        ⟨⟨false,19459⟩,⟨false,19949⟩⟩, ⟨⟨true,2136⟩,⟨true,1740⟩⟩, ⟨⟨false,75⟩,⟨false,462⟩⟩,
        ⟨⟨true,209⟩,⟨false,178⟩⟩], [
        ⟨⟨false,3322913832432⟩,⟨false,3323618589027⟩⟩,
        ⟨⟨true,191393606632⟩,⟨true,191132657202⟩⟩,
        ⟨⟨false,19490326626⟩,⟨false,19525210726⟩⟩, ⟨⟨true,1624411108⟩,⟨true,1619965377⟩⟩,
        ⟨⟨false,175529170⟩,⟨false,176085760⟩⟩, ⟨⟨true,16162164⟩,⟨true,16092931⟩⟩,
        ⟨⟨false,1800081⟩,⟨false,1808875⟩⟩, ⟨⟨true,174091⟩,⟨true,172704⟩⟩,
        ⟨⟨false,19568⟩,⟨false,20065⟩⟩, ⟨⟨true,2146⟩,⟨true,1752⟩⟩, ⟨⟨false,76⟩,⟨false,462⟩⟩,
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
    ⟨true, ⟨⟨false,3116867677136⟩,⟨false,3118192754754⟩⟩, [
        ⟨⟨false,3099314949722⟩,⟨false,3100646375755⟩⟩,
        ⟨⟨true,328555796247⟩,⟨true,328202938079⟩⟩,
        ⟨⟨false,34966927166⟩,⟨false,35028644125⟩⟩, ⟨⟨true,3756658266⟩,⟨true,3747292240⟩⟩,
        ⟨⟨false,403846920⟩,⟨false,405170980⟩⟩, ⟨⟨true,43935727⟩,⟨true,43756166⟩⟩,
        ⟨⟨false,4764984⟩,⟨false,4788716⟩⟩, ⟨⟨true,524476⟩,⟨true,521370⟩⟩,
        ⟨⟨false,57290⟩,⟨false,57720⟩⟩, ⟨⟨true,6396⟩,⟨true,6305⟩⟩,
        ⟨⟨false,676⟩,⟨false,730⟩⟩, ⟨⟨true,103⟩,⟨true,54⟩⟩], [
        ⟨⟨false,3116867677136⟩,⟨false,3118192754754⟩⟩,
        ⟨⟨true,330437625347⟩,⟨true,330084065881⟩⟩,
        ⟨⟨false,35169663267⟩,⟨false,35231613299⟩⟩, ⟨⟨true,3778668343⟩,⟨true,3769259061⟩⟩,
        ⟨⟨false,406239156⟩,⟨false,407569994⟩⟩, ⟨⟨true,44198477⟩,⟨true,44017928⟩⟩,
        ⟨⟨false,4793758⟩,⟨false,4817623⟩⟩, ⟨⟨true,527672⟩,⟨true,524547⟩⟩,
        ⟨⟨false,57643⟩,⟨false,58070⟩⟩, ⟨⟨true,6433⟩,⟨true,6345⟩⟩,
        ⟨⟨false,681⟩,⟨false,736⟩⟩, ⟨⟨true,105⟩,⟨true,54⟩⟩, ⟨⟨true,13⟩,⟨false,37⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,4750294310699⟩,⟨false,4752197925453⟩⟩, [
        ⟨⟨false,4727868390927⟩,⟨false,4729781646799⟩⟩,
        ⟨⟨true,453774423407⟩,⟨true,453264696728⟩⟩,
        ⟨⟨false,44683984279⟩,⟨false,44767381024⟩⟩, ⟨⟨true,4522529253⟩,⟨true,4510654112⟩⟩,
        ⟨⟨false,464433263⟩,⟨false,466025259⟩⟩, ⟨⟨true,48817256⟩,⟨true,48610295⟩⟩,
        ⟨⟨false,5157238⟩,⟨false,5183723⟩⟩, ⟨⟨true,556707⟩,⟨true,553303⟩⟩,
        ⟨⟨false,59890⟩,⟨false,60384⟩⟩, ⟨⟨true,6639⟩,⟨true,6496⟩⟩,
        ⟨⟨false,672⟩,⟨false,775⟩⟩, ⟨⟨true,135⟩,⟨true,38⟩⟩], [
        ⟨⟨false,4750294310699⟩,⟨false,4752197925453⟩⟩,
        ⟨⟨true,456039243667⟩,⟨true,455528667589⟩⟩,
        ⟨⟨false,44917106636⟩,⟨false,45000782701⟩⟩, ⟨⟨true,4546980576⟩,⟨true,4535055537⟩⟩,
        ⟨⟨false,467022249⟩,⟨false,468621811⟩⟩, ⟨⟨true,49096116⟩,⟨true,48888083⟩⟩,
        ⟨⟨false,5187328⟩,⟨false,5213957⟩⟩, ⟨⟨true,560013⟩,⟨true,556588⟩⟩,
        ⟨⟨false,60252⟩,⟨false,60743⟩⟩, ⟨⟨true,6676⟩,⟨true,6537⟩⟩,
        ⟨⟨false,677⟩,⟨false,781⟩⟩, ⟨⟨true,137⟩,⟨true,38⟩⟩, ⟨⟨true,29⟩,⟨false,69⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,5578377426831⟩,⟨false,5580516199193⟩⟩, [
        ⟨⟨false,5554989688512⟩,⟨false,5557139281752⟩⟩,
        ⟨⟨true,493061234123⟩,⟨true,492482810926⟩⟩,
        ⟨⟨false,46601945197⟩,⟨false,46691848588⟩⟩, ⟨⟨true,4619389576⟩,⟨true,4607013361⟩⟩,
        ⟨⟨false,469386565⟩,⟨false,471014139⟩⟩, ⟨⟨true,49079246⟩,⟨true,48869830⟩⟩,
        ⟨⟨false,5171039⟩,⟨false,5197721⟩⟩, ⟨⟨true,557484⟩,⟨true,554026⟩⟩,
        ⟨⟨false,59910⟩,⟨false,60452⟩⟩, ⟨⟨true,6671⟩,⟨true,6480⟩⟩,
        ⟨⟨false,656⟩,⟨false,807⟩⟩, ⟨⟨true,167⟩,⟨true,22⟩⟩], [
        ⟨⟨false,5578377426831⟩,⟨false,5580516199193⟩⟩,
        ⟨⟨true,495374407078⟩,⟨true,494795103962⟩⟩,
        ⟨⟨false,46837551574⟩,⟨false,46927740801⟩⟩, ⟨⟨true,4643971684⟩,⟨true,4631544952⟩⟩,
        ⟨⟨false,471982481⟩,⟨false,473617671⟩⟩, ⟨⟨true,49358484⟩,⟨true,49147993⟩⟩,
        ⟨⟨false,5201150⟩,⟨false,5227974⟩⟩, ⟨⟨true,560792⟩,⟨true,557312⟩⟩,
        ⟨⟨false,60272⟩,⟨false,60811⟩⟩, ⟨⟨true,6708⟩,⟨true,6521⟩⟩,
        ⟨⟨false,661⟩,⟨false,813⟩⟩, ⟨⟨true,169⟩,⟨true,22⟩⟩, ⟨⟨true,45⟩,⟨false,101⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,5984485076097⟩,⟨false,5986710961434⟩⟩, [
        ⟨⟨false,5961018276198⟩,⟨false,5963255157826⟩⟩,
        ⟨⟨true,500304186897⟩,⟨true,499695743324⟩⟩,
        ⟨⟨false,46759219472⟩,⟨false,46850421982⟩⟩, ⟨⟨true,4623202807⟩,⟨true,4610778408⟩⟩,
        ⟨⟨false,469481515⟩,⟨false,471110845⟩⟩, ⟨⟨true,49081804⟩,⟨true,48872290⟩⟩,
        ⟨⟨false,5171086⟩,⟨false,5197816⟩⟩, ⟨⟨true,557516⟩,⟨true,554010⟩⟩,
        ⟨⟨false,59894⟩,⟨false,60484⟩⟩, ⟨⟨true,6703⟩,⟨true,6464⟩⟩,
        ⟨⟨false,640⟩,⟨false,839⟩⟩, ⟨⟨true,199⟩,⟨true,6⟩⟩], [
        ⟨⟨false,5984485076097⟩,⟨false,5986710961434⟩⟩,
        ⟨⟨true,502619257342⟩,⟨true,502009928610⟩⟩,
        ⟨⟨false,46994873577⟩,⟨false,47086362308⟩⟩, ⟨⟨true,4647786175⟩,⟨true,4635311245⟩⟩,
        ⟨⟨false,472077465⟩,⟨false,473714410⟩⟩, ⟨⟨true,49361043⟩,⟨true,49150453⟩⟩,
        ⟨⟨false,5201197⟩,⟨false,5228069⟩⟩, ⟨⟨true,560824⟩,⟨true,557296⟩⟩,
        ⟨⟨false,60256⟩,⟨false,60843⟩⟩, ⟨⟨true,6740⟩,⟨true,6505⟩⟩,
        ⟨⟨false,645⟩,⟨false,845⟩⟩, ⟨⟨true,201⟩,⟨true,6⟩⟩, ⟨⟨true,61⟩,⟨false,133⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,6177142159539⟩,⟨false,6179410574106⟩⟩, [
        ⟨⟨false,6153654104024⟩,⟨false,6155933622916⟩⟩,
        ⟨⟨true,497975964328⟩,⟨true,497354175557⟩⟩,
        ⟨⟨false,46801453601⟩,⟨false,46892984249⟩⟩, ⟨⟨true,4622319918⟩,⟨true,4609885269⟩⟩,
        ⟨⟨false,469501438⟩,⟨false,471131133⟩⟩, ⟨⟨true,49081352⟩,⟨true,48871785⟩⟩,
        ⟨⟨false,5171078⟩,⟨false,5197856⟩⟩, ⟨⟨true,557533⟩,⟨true,553979⟩⟩,
        ⟨⟨false,59878⟩,⟨false,60516⟩⟩, ⟨⟨true,6720⟩,⟨true,6433⟩⟩,
        ⟨⟨false,624⟩,⟨false,871⟩⟩, ⟨⟨true,216⟩,⟨false,25⟩⟩], [
        ⟨⟨false,6177142159539⟩,⟨false,6179410574106⟩⟩,
        ⟨⟨true,500290589429⟩,⟨true,499667918063⟩⟩,
        ⟨⟨false,47037117759⟩,⟨false,47128934633⟩⟩, ⟨⟨true,4646903052⟩,⟨true,4634417863⟩⟩,
        ⟨⟨false,472097393⟩,⟨false,473734704⟩⟩, ⟨⟨true,49360591⟩,⟨true,49149948⟩⟩,
        ⟨⟨false,5201189⟩,⟨false,5228109⟩⟩, ⟨⟨true,560841⟩,⟨true,557265⟩⟩,
        ⟨⟨false,60240⟩,⟨false,60875⟩⟩, ⟨⟨true,6757⟩,⟨true,6474⟩⟩,
        ⟨⟨false,629⟩,⟨false,877⟩⟩, ⟨⟨true,218⟩,⟨false,25⟩⟩, ⟨⟨true,77⟩,⟨false,165⟩⟩,
        ⟨⟨true,145⟩,⟨false,95⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,6265551985071⟩,⟨false,6267849090821⟩⟩, [
        ⟨⟨false,6241981451179⟩,⟨false,6244289877675⟩⟩,
        ⟨⟨true,494241924301⟩,⟨true,493614016173⟩⟩,
        ⟨⟨false,46965865211⟩,⟨false,47057874807⟩⟩, ⟨⟨true,4614798977⟩,⟨true,4602333851⟩⟩,
        ⟨⟨false,469857381⟩,⟨false,471489118⟩⟩, ⟨⟨true,49064013⟩,⟨true,48854284⟩⟩,
        ⟨⟨false,5171922⟩,⟨false,5198755⟩⟩, ⟨⟨true,557511⟩,⟨true,553909⟩⟩,
        ⟨⟨false,59862⟩,⟨false,60548⟩⟩, ⟨⟨true,6736⟩,⟨true,6401⟩⟩,
        ⟨⟨false,608⟩,⟨false,903⟩⟩, ⟨⟨true,232⟩,⟨false,57⟩⟩], [
        ⟨⟨false,6265551985071⟩,⟨false,6267849090821⟩⟩,
        ⟨⟨true,496552776841⟩,⟨true,495923990717⟩⟩,
        ⟨⟨false,47201708004⟩,⟨false,47294003734⟩⟩, ⟨⟨true,4639373398⟩,⟨true,4626857726⟩⟩,
        ⟨⟨false,472453768⟩,⟨false,474093127⟩⟩, ⟨⟨true,49343230⟩,⟨true,49132426⟩⟩,
        ⟨⟨false,5202033⟩,⟨false,5229010⟩⟩, ⟨⟨true,560819⟩,⟨true,557195⟩⟩,
        ⟨⟨false,60224⟩,⟨false,60907⟩⟩, ⟨⟨true,6773⟩,⟨true,6442⟩⟩,
        ⟨⟨false,613⟩,⟨false,909⟩⟩, ⟨⟨true,234⟩,⟨false,57⟩⟩, ⟨⟨true,93⟩,⟨false,197⟩⟩,
        ⟨⟨true,161⟩,⟨false,127⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,6304799168042⟩,⟨false,6307113158150⟩⟩, [
        ⟨⟨false,6281123346346⟩,⟨false,6283448807796⟩⟩,
        ⟨⟨true,491395388289⟩,⟨true,490764558956⟩⟩,
        ⟨⟨false,47175793876⟩,⟨false,47268199353⟩⟩, ⟨⟨true,4599097538⟩,⟨true,4586590898⟩⟩,
        ⟨⟨false,471047965⟩,⟨false,472683701⟩⟩, ⟨⟨true,48972564⟩,⟨true,48762414⟩⟩,
        ⟨⟨false,5179015⟩,⟨false,5205929⟩⟩, ⟨⟨true,556974⟩,⟨true,553322⟩⟩,
        ⟨⟨false,59882⟩,⟨false,60616⟩⟩, ⟨⟨true,6752⟩,⟨true,6369⟩⟩,
        ⟨⟨false,592⟩,⟨false,935⟩⟩, ⟨⟨true,248⟩,⟨false,89⟩⟩], [
        ⟨⟨false,6304799168042⟩,⟨false,6307113158150⟩⟩,
        ⟨⟨true,493698366089⟩,⟨true,493066663113⟩⟩,
        ⟨⟨false,47412233791⟩,⟨false,47504925522⟩⟩, ⟨⟨true,4623626073⟩,⟨true,4611068858⟩⟩,
        ⟨⟨false,473647922⟩,⟨false,475291285⟩⟩, ⟨⟨true,49251499⟩,⟨true,49040273⟩⟩,
        ⟨⟨false,5209150⟩,⟨false,5236206⟩⟩, ⟨⟨true,560280⟩,⟨true,556608⟩⟩,
        ⟨⟨false,60244⟩,⟨false,60975⟩⟩, ⟨⟨true,6789⟩,⟨true,6410⟩⟩,
        ⟨⟨false,597⟩,⟨false,941⟩⟩, ⟨⟨true,250⟩,⟨false,89⟩⟩, ⟨⟨true,109⟩,⟨false,229⟩⟩,
        ⟨⟨true,177⟩,⟨false,159⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,6321653391503⟩,⟨false,6323976445751⟩⟩, [
        ⟨⟨false,6297886932891⟩,⟨false,6300221532891⟩⟩,
        ⟨⟨true,489661690320⟩,⟨true,489029251364⟩⟩,
        ⟨⟨false,47356360335⟩,⟨false,47449028132⟩⟩, ⟨⟨true,4580157315⟩,⟨true,4567611822⟩⟩,
        ⟨⟨false,473048881⟩,⟨false,474689837⟩⟩, ⟨⟨true,48759698⟩,⟨true,48548860⟩⟩,
        ⟨⟨false,5201796⟩,⟨false,5228839⟩⟩, ⟨⟨true,554539⟩,⟨true,550830⟩⟩,
        ⟨⟨false,60129⟩,⟨false,60911⟩⟩, ⟨⟨true,6748⟩,⟨true,6317⟩⟩,
        ⟨⟨false,576⟩,⟨false,967⟩⟩, ⟨⟨true,264⟩,⟨false,121⟩⟩], [
        ⟨⟨false,6321653391503⟩,⟨false,6323976445751⟩⟩,
        ⟨⟨true,491955160023⟩,⟨true,491321850572⟩⟩,
        ⟨⟨false,47593804678⟩,⟨false,47686759118⟩⟩, ⟨⟨true,4604578982⟩,⟨true,4591982822⟩⟩,
        ⟨⟨false,475660288⟩,⟨false,477308884⟩⟩, ⟨⟨true,49037398⟩,⟨true,48825480⟩⟩,
        ⟨⟨false,5232068⟩,⟨false,5259246⟩⟩, ⟨⟨true,557831⟩,⟨true,554097⟩⟩,
        ⟨⟨false,60491⟩,⟨false,61270⟩⟩, ⟨⟨true,6785⟩,⟨true,6358⟩⟩,
        ⟨⟨false,581⟩,⟨false,973⟩⟩, ⟨⟨true,266⟩,⟨false,121⟩⟩, ⟨⟨true,125⟩,⟨false,261⟩⟩,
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
        (hz : (⟨⟨true,116294499092⟩,⟨true,105722271902⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 2 bands d0 d1 θ :=
    enclose (p := 2) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,116294499092⟩,⟨true,105722271902⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA112) (ab := accB112)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z46B1
