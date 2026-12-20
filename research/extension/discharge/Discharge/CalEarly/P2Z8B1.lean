import Discharge.CalEarly.P2Z8D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z8B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P2Z8D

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

private def midA : Iv := ⟨⟨false,14572516701655⟩,⟨false,14574596941299⟩⟩
private def halfA : Iv := ⟨⟨false,3793977487878⟩,⟨false,3794025686731⟩⟩
private def midB : Iv := ⟨⟨false,22371907123602⟩,⟨false,22374103884545⟩⟩
private def halfB : Iv := ⟨⟨false,4005412934065⟩,⟨false,4005481256520⟩⟩
private def midDiff : Iv := ⟨⟨true,7799506943249⟩,⟨true,7799390421946⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3884373478467⟩,⟨true,3884314094393⟩⟩,
    ⟨⟨false,129380923537⟩,⟨false,129381359329⟩⟩, ⟨⟨false,813076258⟩,⟨false,813174417⟩⟩,
    ⟨⟨true,15775187⟩,⟨true,15774151⟩⟩, ⟨⟨true,769957⟩,⟨true,769889⟩⟩,
    ⟨⟨false,15087⟩,⟨false,15093⟩⟩, ⟨⟨false,809⟩,⟨false,813⟩⟩, ⟨⟨true,10⟩,⟨true,8⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3884310835327⟩,⟨false,3884376770090⟩⟩,
    ⟨⟨false,131907143563⟩,⟨false,131908146015⟩⟩, ⟨⟨false,1165804515⟩,⟨false,1165902464⟩⟩,
    ⟨⟨true,13631195⟩,⟨true,13631049⟩⟩, ⟨⟨true,1034583⟩,⟨true,1034483⟩⟩,
    ⟨⟨false,11004⟩,⟨false,11009⟩⟩, ⟨⟨false,1332⟩,⟨false,1336⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1139761079674⟩,⟨false,1140082905300⟩⟩, [
        ⟨⟨false,1133640345712⟩,⟨false,1133965770848⟩⟩,
        ⟨⟨true,117309947467⟩,⟨true,117206918672⟩⟩,
        ⟨⟨false,12194905305⟩,⟨false,12213388185⟩⟩, ⟨⟨true,1279455006⟩,⟨true,1276650477⟩⟩,
        ⟨⟨false,134443271⟩,⟨false,134836219⟩⟩, ⟨⟨true,14291350⟩,⟨true,14238732⟩⟩,
        ⟨⟨false,1516171⟩,⟨false,1523038⟩⟩, ⟨⟨true,163164⟩,⟨true,162260⟩⟩,
        ⟨⟨false,17436⟩,⟨false,17580⟩⟩, ⟨⟨true,1922⟩,⟨true,1864⟩⟩,
        ⟨⟨false,179⟩,⟨false,228⟩⟩, ⟨⟨true,48⟩,⟨false,2⟩⟩], [
        ⟨⟨false,1139761079674⟩,⟨false,1140082905300⟩⟩,
        ⟨⟨true,117950791318⟩,⟨true,117847700087⟩⟩,
        ⟨⟨false,12262387606⟩,⟨false,12280926172⟩⟩, ⟨⟨true,1286613600⟩,⟨true,1283797668⟩⟩,
        ⟨⟨false,135204349⟩,⟨false,135599132⟩⟩, ⟨⟨true,14373076⟩,⟨true,14320193⟩⟩,
        ⟨⟨false,1524931⟩,⟨false,1531836⟩⟩, ⟨⟨true,164118⟩,⟨true,163206⟩⟩,
        ⟨⟨false,17541⟩,⟨false,17682⟩⟩, ⟨⟨true,1932⟩,⟨true,1874⟩⟩,
        ⟨⟨false,180⟩,⟨false,231⟩⟩, ⟨⟨true,48⟩,⟨false,2⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1929298989157⟩,⟨false,1929793442725⟩⟩, [
        ⟨⟨false,1920952862153⟩,⟨false,1921452997790⟩⟩,
        ⟨⟨true,176119720262⟩,⟨true,175955073034⟩⟩,
        ⟨⟨false,16632697426⟩,⟨false,16659862832⟩⟩, ⟨⟨true,1619605519⟩,⟨true,1615802694⟩⟩,
        ⟨⟨false,160646745⟩,⟨false,161144778⟩⟩, ⟨⟨true,16346996⟩,⟨true,16283805⟩⟩,
        ⟨⟨false,1677255⟩,⟨false,1685181⟩⟩, ⟨⟨true,176077⟩,⟨true,175041⟩⟩,
        ⟨⟨false,18438⟩,⟨false,18638⟩⟩, ⟨⟨true,2030⟩,⟨true,1922⟩⟩,
        ⟨⟨false,165⟩,⟨false,262⟩⟩, ⟨⟨true,80⟩,⟨false,18⟩⟩], [
        ⟨⟨false,1929298989157⟩,⟨false,1929793442725⟩⟩,
        ⟨⟨true,176930651911⟩,⟨true,176765930920⟩⟩,
        ⟨⟨false,16713320445⟩,⟨false,16740556530⟩⟩, ⟨⟨true,1627792072⟩,⟨true,1623975500⟩⟩,
        ⟨⟨false,161488613⟩,⟨false,161988772⟩⟩, ⟨⟨true,16435170⟩,⟨true,16371683⟩⟩,
        ⟨⟨false,1686528⟩,⟨false,1694496⟩⟩, ⟨⟨true,177072⟩,⟨true,176028⟩⟩,
        ⟨⟨false,18547⟩,⟨false,18742⟩⟩, ⟨⟨true,2041⟩,⟨true,1932⟩⟩,
        ⟨⟨false,166⟩,⟨false,265⟩⟩, ⟨⟨true,80⟩,⟨false,18⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2460227504601⟩,⟨false,2460804523927⟩⟩, [
        ⟨⟨false,2451308635558⟩,⟨false,2451892235901⟩⟩,
        ⟨⟨true,200367729913⟩,⟨true,200166236638⟩⟩,
        ⟨⟨false,17774838847⟩,⟨false,17805506322⟩⟩, ⟨⟨true,1675332189⟩,⟨true,1671264373⟩⟩,
        ⟨⟨false,163407613⟩,⟨false,163924053⟩⟩, ⟨⟨true,16488572⟩,⟨true,16424127⟩⟩,
        ⟨⟨false,1684494⟩,⟨false,1692536⟩⟩, ⟨⟨true,176484⟩,⟨true,175399⟩⟩,
        ⟨⟨false,18437⟩,⟨false,18686⟩⟩, ⟨⟨true,2062⟩,⟨true,1906⟩⟩,
        ⟨⟨false,149⟩,⟨false,294⟩⟩, ⟨⟨true,112⟩,⟨false,34⟩⟩], [
        ⟨⟨false,2460227504601⟩,⟨false,2460804523927⟩⟩,
        ⟨⟨true,201206479279⟩,⟨true,201004906157⟩⟩,
        ⟨⟨false,17856846329⟩,⟨false,17887587444⟩⟩, ⟨⟨true,1683589414⟩,⟨true,1679507553⟩⟩,
        ⟨⟨false,164253120⟩,⟨false,164771710⟩⟩, ⟨⟨true,16576936⟩,⟨true,16512199⟩⟩,
        ⟨⟨false,1693778⟩,⟨false,1701861⟩⟩, ⟨⟨true,177482⟩,⟨true,176386⟩⟩,
        ⟨⟨false,18547⟩,⟨false,18790⟩⟩, ⟨⟨true,2073⟩,⟨true,1916⟩⟩,
        ⟨⟨false,150⟩,⟨false,297⟩⟩, ⟨⟨true,112⟩,⟨false,34⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2806807089392⟩,⟨false,2807416328618⟩⟩, [
        ⟨⟨false,2797828588163⟩,⟨false,2798444573371⟩⟩,
        ⟨⟨true,206104421365⟩,⟨true,205880611494⟩⟩,
        ⟨⟨false,17893455292⟩,⟨false,17925055279⟩⟩, ⟨⟨true,1678093320⟩,⟨true,1673992227⟩⟩,
        ⟨⟨false,163473986⟩,⟨false,163991606⟩⟩, ⟨⟨true,16490307⟩,⟨true,16425782⟩⟩,
        ⟨⟨false,1684517⟩,⟨false,1692607⟩⟩, ⟨⟨true,176516⟩,⟨true,175383⟩⟩,
        ⟨⟨false,18421⟩,⟨false,18718⟩⟩, ⟨⟨true,2094⟩,⟨true,1890⟩⟩,
        ⟨⟨false,133⟩,⟨false,326⟩⟩, ⟨⟨true,144⟩,⟨false,50⟩⟩], [
        ⟨⟨false,2806807089392⟩,⟨false,2807416328618⟩⟩,
        ⟨⟨true,206944544665⟩,⟨true,206720651979⟩⟩,
        ⟨⟨false,17975496139⟩,⟨false,18007170010⟩⟩, ⟨⟨true,1686351395⟩,⟨true,1682236252⟩⟩,
        ⟨⟨false,164319511⟩,⟨false,164839286⟩⟩, ⟨⟨true,16578671⟩,⟨true,16513854⟩⟩,
        ⟨⟨false,1693801⟩,⟨false,1701932⟩⟩, ⟨⟨true,177514⟩,⟨true,176370⟩⟩,
        ⟨⟨false,18531⟩,⟨false,18822⟩⟩, ⟨⟨true,2105⟩,⟨true,1900⟩⟩,
        ⟨⟨false,134⟩,⟨false,329⟩⟩, ⟨⟨true,144⟩,⟨false,50⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,3026420805344⟩,⟨false,3027051280196⟩⟩, [
        ⟨⟨false,3017416337567⟩,⟨false,3018053674966⟩⟩,
        ⟨⟨true,203294999362⟩,⟨true,203057320339⟩⟩,
        ⟨⟨false,17945070015⟩,⟨false,17977061363⟩⟩, ⟨⟨true,1677010599⟩,⟨true,1672896928⟩⟩,
        ⟨⟨false,163498376⟩,⟨false,164016438⟩⟩, ⟨⟨true,16489752⟩,⟨true,16425170⟩⟩,
        ⟨⟨false,1684512⟩,⟨false,1692650⟩⟩, ⟨⟨true,176532⟩,⟨true,175351⟩⟩,
        ⟨⟨false,18405⟩,⟨false,18750⟩⟩, ⟨⟨true,2110⟩,⟨true,1858⟩⟩,
        ⟨⟨false,117⟩,⟨false,358⟩⟩, ⟨⟨true,160⟩,⟨false,82⟩⟩], [
        ⟨⟨false,3026420805344⟩,⟨false,3027051280196⟩⟩,
        ⟨⟨true,204134576450⟩,⟨true,203896817887⟩⟩,
        ⟨⟨false,18027123138⟩,⟨false,18059188431⟩⟩, ⟨⟨true,1685268385⟩,⟨true,1681140660⟩⟩,
        ⟨⟨false,164343908⟩,⟨false,164864125⟩⟩, ⟨⟨true,16578116⟩,⟨true,16513242⟩⟩,
        ⟨⟨false,1693796⟩,⟨false,1701975⟩⟩, ⟨⟨true,177530⟩,⟨true,176338⟩⟩,
        ⟨⟨false,18515⟩,⟨false,18854⟩⟩, ⟨⟨true,2121⟩,⟨true,1868⟩⟩,
        ⟨⟨false,118⟩,⟨false,361⟩⟩, ⟨⟨true,160⟩,⟨false,82⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩,
        ⟨⟨true,144⟩,⟨false,96⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,3161504524963⟩,⟨false,3162159041436⟩⟩, [
        ⟨⟨false,3152373901985⟩,⟨false,3153035587391⟩⟩,
        ⟨⟨true,197582882057⟩,⟨true,197336322048⟩⟩,
        ⟨⟨false,18196601432⟩,⟨false,18229266415⟩⟩, ⟨⟨true,1665525873⟩,⟨true,1661365569⟩⟩,
        ⟨⟨false,164039827⟩,⟨false,164561038⟩⟩, ⟨⟨true,16463527⟩,⟨true,16398713⟩⟩,
        ⟨⟨false,1685790⟩,⟨false,1693987⟩⟩, ⟨⟨true,176490⟩,⟨true,175261⟩⟩,
        ⟨⟨false,18389⟩,⟨false,18782⟩⟩, ⟨⟨true,2126⟩,⟨true,1826⟩⟩,
        ⟨⟨false,101⟩,⟨false,390⟩⟩, ⟨⟨true,176⟩,⟨false,114⟩⟩], [
        ⟨⟨false,3161504524963⟩,⟨false,3162159041436⟩⟩,
        ⟨⟨true,198416697768⟩,⟨true,198170066362⟩⟩,
        ⟨⟨false,18278926314⟩,⟨false,18311665083⟩⟩, ⟨⟨true,1673770498⟩,⟨true,1669596105⟩⟩,
        ⟨⟨false,164886012⟩,⟨false,165409379⟩⟩, ⟨⟨true,16551858⟩,⟨true,16486748⟩⟩,
        ⟨⟨false,1695077⟩,⟨false,1703313⟩⟩, ⟨⟨true,177488⟩,⟨true,176248⟩⟩,
        ⟨⟨false,18499⟩,⟨false,18886⟩⟩, ⟨⟨true,2137⟩,⟨true,1836⟩⟩,
        ⟨⟨false,102⟩,⟨false,393⟩⟩, ⟨⟨true,176⟩,⟨false,114⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩,
        ⟨⟨true,160⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,3242163022166⟩,⟨false,3242838559712⟩⟩, [
        ⟨⟨false,3232820129250⟩,⟨false,3233503133216⟩⟩,
        ⟨⟨true,191788065665⟩,⟨true,191535694461⟩⟩,
        ⟨⟨false,18619878220⟩,⟨false,18653295498⟩⟩, ⟨⟨true,1634180658⟩,⟨true,1629943400⟩⟩,
        ⟨⟨false,166391675⟩,⟨false,166920709⟩⟩, ⟨⟨true,16284864⟩,⟨true,16219245⟩⟩,
        ⟨⟨false,1699508⟩,⟨false,1707815⟩⟩, ⟨⟨true,175446⟩,⟨true,174165⟩⟩,
        ⟨⟨false,18449⟩,⟨false,18890⟩⟩, ⟨⟨true,2141⟩,⟨true,1793⟩⟩, ⟨⟨false,85⟩,⟨false,422⟩⟩,
        ⟨⟨true,192⟩,⟨false,146⟩⟩], [
        ⟨⟨false,3242163022166⟩,⟨false,3242838559712⟩⟩,
        ⟨⟨true,192606162788⟩,⟨true,192353728883⟩⟩,
        ⟨⟨false,18703382706⟩,⟨false,18736873767⟩⟩, ⟨⟨true,1642335653⟩,⟨true,1638084237⟩⟩,
        ⟨⟨false,167244744⟩,⟨false,167775950⟩⟩, ⟨⟨true,16372662⟩,⟨true,16306746⟩⟩,
        ⟨⟨false,1708838⟩,⟨false,1717181⟩⟩, ⟨⟨true,176441⟩,⟨true,175146⟩⟩,
        ⟨⟨false,18559⟩,⟨false,18994⟩⟩, ⟨⟨true,2152⟩,⟨true,1803⟩⟩, ⟨⟨false,86⟩,⟨false,425⟩⟩,
        ⟨⟨true,192⟩,⟨false,146⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩, ⟨⟨true,176⟩,⟨false,160⟩⟩,
        ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,3288915082868⟩,⟨false,3289606732340⟩⟩, [
        ⟨⟨false,3279328043459⟩,⟨false,3280027372736⟩⟩,
        ⟨⟨true,187048344762⟩,⟨true,186792130505⟩⟩,
        ⟨⟨false,19106306463⟩,⟨false,19140402378⟩⟩, ⟨⟨true,1583905869⟩,⟨true,1579571939⟩⟩,
        ⟨⟨false,171624091⟩,⟨false,172165785⟩⟩, ⟨⟨true,15736629⟩,⟨true,15669313⟩⟩,
        ⟨⟨false,1757316⟩,⟨false,1765867⟩⟩, ⟨⟨true,169330⟩,⟨true,167979⟩⟩,
        ⟨⟨false,19081⟩,⟨false,19573⟩⟩, ⟨⟨true,2094⟩,⟨true,1698⟩⟩, ⟨⟨false,70⟩,⟨false,455⟩⟩,
        ⟨⟨true,208⟩,⟨false,178⟩⟩], [
        ⟨⟨false,3288915082868⟩,⟨false,3289606732340⟩⟩,
        ⟨⟨true,187841208576⟩,⟨true,187584937605⟩⟩,
        ⟨⟨false,19192437253⟩,⟨false,19226607598⟩⟩, ⟨⟨true,1591785643⟩,⟨true,1587437374⟩⟩,
        ⟨⟨false,172506187⟩,⟨false,173050095⟩⟩, ⟨⟨true,15821345⟩,⟨true,15753727⟩⟩,
        ⟨⟨false,1766977⟩,⟨false,1775564⟩⟩, ⟨⟨true,170289⟩,⟨true,168924⟩⟩,
        ⟨⟨false,19196⟩,⟨false,19683⟩⟩, ⟨⟨true,2105⟩,⟨true,1708⟩⟩, ⟨⟨false,71⟩,⟨false,458⟩⟩,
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
    ⟨true, ⟨⟨false,3047626900839⟩,⟨false,3048914282099⟩⟩, [
        ⟨⟨false,3030486036846⟩,⟨false,3031781268050⟩⟩,
        ⟨⟨true,321051458824⟩,⟨true,320692882148⟩⟩,
        ⟨⟨false,34143439422⟩,⟨false,34206697912⟩⟩, ⟨⟨true,3666186379⟩,⟨true,3656564542⟩⟩,
        ⟨⟨false,393805225⟩,⟨false,395165609⟩⟩, ⟨⟨true,42824238⟩,⟨true,42639908⟩⟩,
        ⟨⟨false,4640383⟩,⟨false,4664716⟩⟩, ⟨⟨true,510587⟩,⟨true,507409⟩⟩,
        ⟨⟨false,55721⟩,⟨false,56155⟩⟩, ⟨⟨true,6217⟩,⟨true,6129⟩⟩,
        ⟨⟨false,657⟩,⟨false,710⟩⟩, ⟨⟨true,102⟩,⟨true,52⟩⟩], [
        ⟨⟨false,3047626900839⟩,⟨false,3048914282099⟩⟩,
        ⟨⟨true,322887793028⟩,⟨true,322528625812⟩⟩,
        ⟨⟨false,34341151691⟩,⟨false,34404636208⟩⟩, ⟨⟨true,3687637633⟩,⟨true,3677972823⟩⟩,
        ⟨⟨false,396135109⟩,⟨false,397502282⟩⟩, ⟨⟨true,43080001⟩,⟨true,42894689⟩⟩,
        ⟨⟨false,4668373⟩,⟨false,4692835⟩⟩, ⟨⟨true,513694⟩,⟨true,510497⟩⟩,
        ⟨⟨false,56060⟩,⟨false,56500⟩⟩, ⟨⟨true,6257⟩,⟨true,6166⟩⟩,
        ⟨⟨false,661⟩,⟨false,716⟩⟩, ⟨⟨true,102⟩,⟨true,53⟩⟩, ⟨⟨true,13⟩,⟨false,37⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,4654701671247⟩,⟨false,4656553658916⟩⟩, [
        ⟨⟨false,4632773240884⟩,⟨false,4634636942302⟩⟩,
        ⟨⟨true,444159070827⟩,⟨true,443638919550⟩⟩,
        ⟨⟨false,43688578538⟩,⟨false,43774286988⟩⟩, ⟨⟨true,4418060708⟩,⟨true,4405840658⟩⟩,
        ⟨⟨false,453228526⟩,⟨false,454865935⟩⟩, ⟨⟨true,47609919⟩,⟨true,47397321⟩⟩,
        ⟨⟨false,5024541⟩,⟨false,5051707⟩⟩, ⟨⟨true,542145⟩,⟨true,538658⟩⟩,
        ⟨⟨false,58265⟩,⟨false,58763⟩⟩, ⟨⟨true,6456⟩,⟨true,6318⟩⟩,
        ⟨⟨false,653⟩,⟨false,755⟩⟩, ⟨⟨true,134⟩,⟨true,36⟩⟩], [
        ⟨⟨false,4654701671247⟩,⟨false,4656553658916⟩⟩,
        ⟨⟨true,446371349158⟩,⟨true,445850487915⟩⟩,
        ⟨⟨false,43916097367⟩,⟨false,44002076958⟩⟩, ⟨⟨true,4441904975⟩,⟨true,4429635318⟩⟩,
        ⟨⟨false,455751126⟩,⟨false,457396116⟩⟩, ⟨⟨true,47881451⟩,⟨true,47667787⟩⟩,
        ⟨⟨false,5053818⟩,⟨false,5081122⟩⟩, ⟨⟨true,545357⟩,⟨true,541853⟩⟩,
        ⟨⟨false,58611⟩,⟨false,59119⟩⟩, ⟨⟨true,6496⟩,⟨true,6355⟩⟩,
        ⟨⟨false,657⟩,⟨false,761⟩⟩, ⟨⟨true,134⟩,⟨true,37⟩⟩, ⟨⟨true,29⟩,⟨false,69⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,5474562694214⟩,⟨false,5476645032768⟩⟩, [
        ⟨⟨false,5451683704025⟩,⟨false,5453779119439⟩⟩,
        ⟨⟨true,483019972425⟩,⟨true,482428059341⟩⟩,
        ⟨⟨false,45583710681⟩,⟨false,45676215455⟩⟩, ⟨⟨true,4513706367⟩,⟨true,4500964597⟩⟩,
        ⟨⟨false,458114002⟩,⟨false,459788322⟩⟩, ⟨⟨true,47868223⟩,⟨true,47653085⟩⟩,
        ⟨⟨false,5038131⟩,⟨false,5065496⟩⟩, ⟨⟨true,542911⟩,⟨true,539368⟩⟩,
        ⟨⟨false,58284⟩,⟨false,58831⟩⟩, ⟨⟨true,6488⟩,⟨true,6302⟩⟩,
        ⟨⟨false,637⟩,⟨false,787⟩⟩, ⟨⟨true,166⟩,⟨true,20⟩⟩], [
        ⟨⟨false,5474562694214⟩,⟨false,5476645032768⟩⟩,
        ⟨⟨true,485279987745⟩,⟨true,484687339648⟩⟩,
        ⟨⟨false,45813679981⟩,⟨false,45906462298⟩⟩, ⟨⟨true,4537679554⟩,⟨true,4524887557⟩⟩,
        ⟨⟨false,460643431⟩,⟨false,462325375⟩⟩, ⟨⟨true,48140127⟩,⟨true,47923920⟩⟩,
        ⟨⟨false,5067428⟩,⟨false,5094931⟩⟩, ⟨⟨true,546124⟩,⟨true,542565⟩⟩,
        ⟨⟨false,58630⟩,⟨false,59187⟩⟩, ⟨⟨true,6528⟩,⟨true,6339⟩⟩,
        ⟨⟨false,641⟩,⟨false,793⟩⟩, ⟨⟨true,166⟩,⟨true,21⟩⟩, ⟨⟨true,45⟩,⟨false,101⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,5879207698938⟩,⟨false,5881375552792⟩⟩, [
        ⟨⟨false,5856250147951⟩,⟨false,5858431289055⟩⟩,
        ⟨⟨true,490225128596⟩,⟨true,489601421080⟩⟩,
        ⟨⟨false,45739918451⟩,⟨false,45833782702⟩⟩, ⟨⟨true,4517491830⟩,⟨true,4504699985⟩⟩,
        ⟨⟨false,458208111⟩,⟨false,459884242⟩⟩, ⟨⟨true,47870758⟩,⟨true,47655520⟩⟩,
        ⟨⟨false,5038177⟩,⟨false,5065591⟩⟩, ⟨⟨true,542943⟩,⟨true,539352⟩⟩,
        ⟨⟨false,58268⟩,⟨false,58863⟩⟩, ⟨⟨true,6520⟩,⟨true,6286⟩⟩,
        ⟨⟨false,621⟩,⟨false,819⟩⟩, ⟨⟨true,198⟩,⟨true,4⟩⟩], [
        ⟨⟨false,5879207698938⟩,⟨false,5881375552792⟩⟩,
        ⟨⟨true,492487026820⟩,⟨true,491862579506⟩⟩,
        ⟨⟨false,45969935075⟩,⟨false,46064077250⟩⟩, ⟨⟨true,4541466269⟩,⟨true,4528624181⟩⟩,
        ⟨⟨false,460737573⟩,⟨false,462421331⟩⟩, ⟨⟨true,48142664⟩,⟨true,47926355⟩⟩,
        ⟨⟨false,5067474⟩,⟨false,5095026⟩⟩, ⟨⟨true,546156⟩,⟨true,542549⟩⟩,
        ⟨⟨false,58614⟩,⟨false,59219⟩⟩, ⟨⟨true,6560⟩,⟨true,6323⟩⟩,
        ⟨⟨false,625⟩,⟨false,825⟩⟩, ⟨⟨true,198⟩,⟨true,5⟩⟩, ⟨⟨true,61⟩,⟨false,133⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,6072414108295⟩,⟨false,6074623981032⟩⟩, [
        ⟨⟨false,6049435205707⟩,⟨false,6051658485362⟩⟩,
        ⟨⟨true,487887879763⟩,⟨true,487249872174⟩⟩,
        ⟨⟨false,45782320906⟩,⟨false,45876537283⟩⟩, ⟨⟨true,4516605522⟩,⟨true,4503802754⟩⟩,
        ⟨⟨false,458228107⟩,⟨false,459904620⟩⟩, ⟨⟨true,47870305⟩,⟨true,47655013⟩⟩,
        ⟨⟨false,5038169⟩,⟨false,5065631⟩⟩, ⟨⟨true,542960⟩,⟨true,539321⟩⟩,
        ⟨⟨false,58252⟩,⟨false,58895⟩⟩, ⟨⟨true,6537⟩,⟨true,6255⟩⟩,
        ⟨⟨false,605⟩,⟨false,851⟩⟩, ⟨⟨true,215⟩,⟨false,27⟩⟩], [
        ⟨⟨false,6072414108295⟩,⟨false,6074623981032⟩⟩,
        ⟨⟨true,490149330708⟩,⟨true,489510585999⟩⟩,
        ⟨⟨false,46012347620⟩,⟨false,46106841928⟩⟩, ⟨⟨true,4540579724⟩,⟨true,4527726708⟩⟩,
        ⟨⟨false,460757576⟩,⟨false,462441715⟩⟩, ⟨⟨true,48142211⟩,⟨true,47925848⟩⟩,
        ⟨⟨false,5067466⟩,⟨false,5095066⟩⟩, ⟨⟨true,546173⟩,⟨true,542518⟩⟩,
        ⟨⟨false,58598⟩,⟨false,59251⟩⟩, ⟨⟨true,6577⟩,⟨true,6292⟩⟩,
        ⟨⟨false,609⟩,⟨false,857⟩⟩, ⟨⟨true,215⟩,⟨false,26⟩⟩, ⟨⟨true,77⟩,⟨false,165⟩⟩,
        ⟨⟨true,145⟩,⟨false,95⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,6161657791951⟩,⟨false,6163896315335⟩⟩, [
        ⟨⟨false,6138595639644⟩,⟨false,6140847806451⟩⟩,
        ⟨⟨true,484119149508⟩,⟨true,483474532035⟩⟩,
        ⟨⟨false,45948234026⟩,⟨false,46042969947⟩⟩, ⟨⟨true,4509017353⟩,⟨true,4496181412⟩⟩,
        ⟨⟨false,458587148⟩,⟨false,460265869⟩⟩, ⟨⟨true,47852819⟩,⟨true,47637356⟩⟩,
        ⟨⟨false,5039022⟩,⟨false,5066535⟩⟩, ⟨⟨true,542938⟩,⟨true,539250⟩⟩,
        ⟨⟨false,58236⟩,⟨false,58927⟩⟩, ⟨⟨true,6553⟩,⟨true,6223⟩⟩,
        ⟨⟨false,589⟩,⟨false,883⟩⟩, ⟨⟨true,231⟩,⟨false,59⟩⟩], [
        ⟨⟨false,6161657791951⟩,⟨false,6163896315335⟩⟩,
        ⟨⟨true,486376793364⟩,⟨true,485731443817⟩⟩,
        ⟨⟨false,46178440972⟩,⟨false,46273454725⟩⟩, ⟨⟨true,4532982770⟩,⟨true,4520096570⟩⟩,
        ⟨⟨false,461117057⟩,⟨false,462803406⟩⟩, ⟨⟨true,48124704⟩,⟨true,47908169⟩⟩,
        ⟨⟨false,5068320⟩,⟨false,5095973⟩⟩, ⟨⟨true,546151⟩,⟨true,542447⟩⟩,
        ⟨⟨false,58582⟩,⟨false,59283⟩⟩, ⟨⟨true,6593⟩,⟨true,6260⟩⟩,
        ⟨⟨false,593⟩,⟨false,889⟩⟩, ⟨⟨true,231⟩,⟨false,58⟩⟩, ⟨⟨true,93⟩,⟨false,197⟩⟩,
        ⟨⟨true,161⟩,⟨false,127⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,6201538485137⟩,⟨false,6203794017712⟩⟩, [
        ⟨⟨false,6178369407403⟩,⟨false,6180638750398⟩⟩,
        ⟨⟨true,481227690144⟩,⟨true,480579910633⟩⟩,
        ⟨⟨false,46161399968⟩,⟨false,46256566075⟩⟩, ⟨⟨true,4493079521⟩,⟨true,4480198354⟩⟩,
        ⟨⟨false,459795209⟩,⟨false,461478298⟩⟩, ⟨⟨true,47760066⟩,⟨true,47544142⟩⟩,
        ⟨⟨false,5046213⟩,⟨false,5073808⟩⟩, ⟨⟨true,542395⟩,⟨true,538654⟩⟩,
        ⟨⟨false,58256⟩,⟨false,58995⟩⟩, ⟨⟨true,6569⟩,⟨true,6191⟩⟩,
        ⟨⟨false,573⟩,⟨false,915⟩⟩, ⟨⟨true,247⟩,⟨false,91⟩⟩], [
        ⟨⟨false,6201538485137⟩,⟨false,6203794017712⟩⟩,
        ⟨⟨true,483477339679⟩,⟨true,482828833034⟩⟩,
        ⟨⟨false,46392212883⟩,⟨false,46487656935⟩⟩, ⟨⟨true,4516998392⟩,⟨true,4504066931⟩⟩,
        ⟨⟨false,462328737⟩,⟨false,464019461⟩⟩, ⟨⟨true,48031665⟩,⟨true,47814669⟩⟩,
        ⟨⟨false,5075534⟩,⟨false,5103271⟩⟩, ⟨⟨true,545605⟩,⟨true,541851⟩⟩,
        ⟨⟨false,58602⟩,⟨false,59351⟩⟩, ⟨⟨true,6609⟩,⟨true,6228⟩⟩,
        ⟨⟨false,577⟩,⟨false,921⟩⟩, ⟨⟨true,247⟩,⟨false,90⟩⟩, ⟨⟨true,109⟩,⟨false,229⟩⟩,
        ⟨⟨true,177⟩,⟨false,159⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,6218780065027⟩,⟨false,6221044802454⟩⟩, [
        ⟨⟨false,6195518343287⟩,⟨false,6197796975953⟩⟩,
        ⟨⟨true,479454951168⟩,⟨true,478805445823⟩⟩,
        ⟨⟨false,46345947881⟩,⟨false,46441399661⟩⟩, ⟨⟨true,4473730528⟩,⟨true,4460806963⟩⟩,
        ⟨⟨false,461838366⟩,⟨false,463527162⟩⟩, ⟨⟨true,47542807⟩,⟨true,47326134⟩⟩,
        ⟨⟨false,5069454⟩,⟨false,5097184⟩⟩, ⟨⟨true,539910⟩,⟨true,536111⟩⟩,
        ⟨⟨false,58504⟩,⟨false,59292⟩⟩, ⟨⟨true,6565⟩,⟨true,6137⟩⟩,
        ⟨⟨false,557⟩,⟨false,947⟩⟩, ⟨⟨true,263⟩,⟨false,123⟩⟩], [
        ⟨⟨false,6218780065027⟩,⟨false,6221044802454⟩⟩,
        ⟨⟨true,481694886529⟩,⟨true,481044657708⟩⟩,
        ⟨⟨false,46577786523⟩,⟨false,46673516640⟩⟩, ⟨⟨true,4497540317⟩,⟨true,4484566360⟩⟩,
        ⟨⟨false,464383578⟩,⟨false,466080023⟩⟩, ⟨⟨true,47813148⟩,⟨true,47595398⟩⟩,
        ⟨⟨false,5098913⟩,⟨false,5126785⟩⟩, ⟨⟨true,543104⟩,⟨true,539293⟩⟩,
        ⟨⟨false,58851⟩,⟨false,59651⟩⟩, ⟨⟨true,6604⟩,⟨true,6173⟩⟩,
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
        (hz : (⟨⟨true,919783765544⟩,⟨true,909211538353⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 2 bands d0 d1 θ :=
    enclose (p := 2) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,919783765544⟩,⟨true,909211538353⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA112) (ab := accB112)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z8B1
