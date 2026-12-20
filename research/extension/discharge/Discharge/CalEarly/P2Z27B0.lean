import Discharge.CalEarly.P2Z27D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z27B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P2Z27D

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

private def midA : Iv := ⟨⟨false,14649338116710⟩,⟨false,14651417398649⟩⟩
private def halfA : Iv := ⟨⟨false,3795725784748⟩,⟨false,3795773755760⟩⟩
private def midB : Iv := ⟨⟨false,22452977226612⟩,⟨false,22455172622853⟩⟩
private def halfB : Iv := ⟨⟨false,4007913325149⟩,⟨false,4007981468448⟩⟩
private def midDiff : Iv := ⟨⟨true,7803755224206⟩,⟨true,7803639109900⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3886574938444⟩,⟨true,3886515329227⟩⟩,
    ⟨⟨false,129396243272⟩,⟨false,129396673826⟩⟩, ⟨⟨false,816706142⟩,⟨false,816804207⟩⟩,
    ⟨⟨true,15737218⟩,⟨true,15736189⟩⟩, ⟨⟨true,772308⟩,⟨true,772239⟩⟩,
    ⟨⟨false,15022⟩,⟨false,15029⟩⟩, ⟨⟨false,812⟩,⟨false,815⟩⟩, ⟨⟨true,10⟩,⟨true,8⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3886513498278⟩,⟨false,3886576801880⟩⟩,
    ⟨⟨false,131943353995⟩,⟨false,131944350727⟩⟩, ⟨⟨false,1169414645⟩,⟨false,1169512503⟩⟩,
    ⟨⟨true,13626182⟩,⟨true,13626043⟩⟩, ⟨⟨true,1037988⟩,⟨true,1037888⟩⟩,
    ⟨⟨false,10977⟩,⟨false,10981⟩⟩, ⟨⟨false,1339⟩,⟨false,1343⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1150162079928⟩,⟨false,1150487543395⟩⟩, [
        ⟨⟨false,1143989944007⟩,⟨false,1144319053756⟩⟩,
        ⟨⟨true,118338008083⟩,⟨true,118233691983⟩⟩,
        ⟨⟨false,12297289558⟩,⟨false,12316000177⟩⟩, ⟨⟨true,1289746165⟩,⟨true,1286908083⟩⟩,
        ⟨⟨false,135475399⟩,⟨false,135872884⟩⟩, ⟨⟨true,14396191⟩,⟨true,14342986⟩⟩,
        ⟨⟨false,1526735⟩,⟨false,1533676⟩⟩, ⟨⟨true,164249⟩,⟨true,163334⟩⟩,
        ⟨⟨false,17546⟩,⟨false,17688⟩⟩, ⟨⟨true,1932⟩,⟨true,1874⟩⟩,
        ⟨⟨false,180⟩,⟨false,231⟩⟩, ⟨⟨true,48⟩,⟨false,2⟩⟩], [
        ⟨⟨false,1150162079928⟩,⟨false,1150487543395⟩⟩,
        ⟨⟨true,118984002460⟩,⟨true,118879623430⟩⟩,
        ⟨⟨false,12365290077⟩,⟨false,12384056992⟩⟩, ⟨⟨true,1296957230⟩,⟨true,1294107619⟩⟩,
        ⟨⟨false,136241777⟩,⟨false,136641120⟩⟩, ⟨⟨true,14478461⟩,⟨true,14424983⟩⟩,
        ⟨⟨false,1535547⟩,⟨false,1542532⟩⟩, ⟨⟨true,165203⟩,⟨true,164287⟩⟩,
        ⟨⟨false,17648⟩,⟨false,17794⟩⟩, ⟨⟨true,1944⟩,⟨true,1885⟩⟩,
        ⟨⟨false,182⟩,⟨false,233⟩⟩, ⟨⟨true,49⟩,⟨false,2⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1944889090016⟩,⟨false,1945388843359⟩⟩, [
        ⟨⟨false,1936479215145⟩,⟨false,1936984717815⟩⟩,
        ⟨⟨true,177503999625⟩,⟨true,177337427411⟩⟩,
        ⟨⟨false,16759680455⟩,⟨false,16787158823⟩⟩, ⟨⟨true,1631616545⟩,⟨true,1627770977⟩⟩,
        ⟨⟨false,161798176⟩,⟨false,162301656⟩⟩, ⟨⟨true,16460238⟩,⟨true,16396379⟩⟩,
        ⟨⟨false,1688398⟩,⟨false,1696403⟩⟩, ⟨⟨true,177201⟩,⟨true,176156⟩⟩,
        ⟨⟨false,18550⟩,⟨false,18748⟩⟩, ⟨⟨true,2041⟩,⟨true,1932⟩⟩,
        ⟨⟨false,166⟩,⟨false,265⟩⟩, ⟨⟨true,80⟩,⟨false,18⟩⟩], [
        ⟨⟨false,1944889090016⟩,⟨false,1945388843359⟩⟩,
        ⟨⟨true,178320940503⟩,⟨true,178154293988⟩⟩,
        ⟨⟨false,16840881584⟩,⟨false,16868431364⟩⟩, ⟨⟨true,1639859759⟩,⟨true,1636000303⟩⟩,
        ⟨⟨false,162645642⟩,⟨false,163151259⟩⟩, ⟨⟨true,16548979⟩,⟨true,16484814⟩⟩,
        ⟨⟨false,1697725⟩,⟨false,1705778⟩⟩, ⟨⟨true,178198⟩,⟨true,177149⟩⟩,
        ⟨⟨false,18657⟩,⟨false,18857⟩⟩, ⟨⟨true,2053⟩,⟨true,1944⟩⟩,
        ⟨⟨false,168⟩,⟨false,267⟩⟩, ⟨⟨true,81⟩,⟨false,18⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2477940307862⟩,⟨false,2478523340212⟩⟩, [
        ⟨⟨false,2468956379139⟩,⟨false,2469546065923⟩⟩,
        ⟨⟨true,201827614774⟩,⟨true,201623899623⟩⟩,
        ⟨⟨false,17904426682⟩,⟨false,17935431441⟩⟩, ⟨⟨true,1687427549⟩,⟨true,1683315422⟩⟩,
        ⟨⟨false,164561061⟩,⟨false,165083036⟩⟩, ⟨⟨true,16601816⟩,⟨true,16536699⟩⟩,
        ⟨⟨false,1695632⟩,⟨false,1703753⟩⟩, ⟨⟨true,177608⟩,⟨true,176514⟩⟩,
        ⟨⟨false,18550⟩,⟨false,18796⟩⟩, ⟨⟨true,2073⟩,⟨true,1916⟩⟩,
        ⟨⟨false,150⟩,⟨false,297⟩⟩, ⟨⟨true,112⟩,⟨false,34⟩⟩], [
        ⟨⟨false,2477940307862⟩,⟨false,2478523340212⟩⟩,
        ⟨⟨true,202672415149⟩,⟨true,202468619604⟩⟩,
        ⟨⟨false,17987013299⟩,⟨false,18018092444⟩⟩, ⟨⟨true,1695741431⟩,⟨true,1691615121⟩⟩,
        ⟨⟨false,165412163⟩,⟨false,165936301⟩⟩, ⟨⟨true,16690749⟩,⟨true,16625326⟩⟩,
        ⟨⟨false,1704971⟩,⟨false,1713141⟩⟩, ⟨⟨true,178606⟩,⟨true,177507⟩⟩,
        ⟨⟨false,18657⟩,⟨false,18905⟩⟩, ⟨⟨true,2085⟩,⟨true,1928⟩⟩,
        ⟨⟨false,152⟩,⟨false,299⟩⟩, ⟨⟨true,113⟩,⟨false,34⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2825006176916⟩,⟨false,2825621743371⟩⟩, [
        ⟨⟨false,2815962776320⟩,⟨false,2816585162596⟩⟩,
        ⟨⟨true,207557548715⟩,⟨true,207331393592⟩⟩,
        ⟨⟨false,18022720918⟩,⟨false,18054660695⟩⟩, ⟨⟨true,1690177180⟩,⟨true,1686031745⟩⟩,
        ⟨⟨false,164627050⟩,⟨false,165150207⟩⟩, ⟨⟨true,16603539⟩,⟨true,16538345⟩⟩,
        ⟨⟨false,1695655⟩,⟨false,1703824⟩⟩, ⟨⟨true,177640⟩,⟨true,176498⟩⟩,
        ⟨⟨false,18534⟩,⟨false,18828⟩⟩, ⟨⟨true,2105⟩,⟨true,1900⟩⟩,
        ⟨⟨false,134⟩,⟨false,329⟩⟩, ⟨⟨true,144⟩,⟨false,50⟩⟩], [
        ⟨⟨false,2825006176916⟩,⟨false,2825621743371⟩⟩,
        ⟨⟨true,208403717259⟩,⟨true,208177478782⟩⟩,
        ⟨⟨false,18105340707⟩,⟨false,18137355115⟩⟩, ⟨⟨true,1698491904⟩,⟨true,1694332283⟩⟩,
        ⟨⟨false,165478173⟩,⟨false,166003495⟩⟩, ⟨⟨true,16692472⟩,⟨true,16626972⟩⟩,
        ⟨⟨false,1704994⟩,⟨false,1713212⟩⟩, ⟨⟨true,178638⟩,⟨true,177491⟩⟩,
        ⟨⟨false,18641⟩,⟨false,18937⟩⟩, ⟨⟨true,2117⟩,⟨true,1912⟩⟩,
        ⟨⟨false,136⟩,⟨false,331⟩⟩, ⟨⟨true,145⟩,⟨false,50⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,3044353619470⟩,⟨false,3044990572221⟩⟩, [
        ⟨⟨false,3035284152042⟩,⟨false,3035928042382⟩⟩,
        ⟨⟨true,204741440983⟩,⟨true,204501379510⟩⟩,
        ⟨⟨false,18074534238⟩,⟨false,18106866833⟩⟩, ⟨⟨true,1689088422⟩,⟨true,1684930345⟩⟩,
        ⟨⟨false,164651619⟩,⟨false,165175221⟩⟩, ⟨⟨true,16602978⟩,⟨true,16537728⟩⟩,
        ⟨⟨false,1695650⟩,⟨false,1703867⟩⟩, ⟨⟨true,177656⟩,⟨true,176466⟩⟩,
        ⟨⟨false,18518⟩,⟨false,18860⟩⟩, ⟨⟨true,2121⟩,⟨true,1868⟩⟩,
        ⟨⟨false,118⟩,⟨false,361⟩⟩, ⟨⟨true,160⟩,⟨false,82⟩⟩], [
        ⟨⟨false,3044353619470⟩,⟨false,3044990572221⟩⟩,
        ⟨⟨true,205587060274⟩,⟨true,205346918732⟩⟩,
        ⟨⟨false,18157166393⟩,⟨false,18189573683⟩⟩, ⟨⟨true,1697402854⟩,⟨true,1693230590⟩⟩,
        ⟨⟨false,165502748⟩,⟨false,166028517⟩⟩, ⟨⟨true,16691910⟩,⟨true,16626355⟩⟩,
        ⟨⟨false,1704989⟩,⟨false,1713255⟩⟩, ⟨⟨true,178654⟩,⟨true,177459⟩⟩,
        ⟨⟨false,18625⟩,⟨false,18969⟩⟩, ⟨⟨true,2133⟩,⟨true,1880⟩⟩,
        ⟨⟨false,120⟩,⟨false,363⟩⟩, ⟨⟨true,161⟩,⟨false,82⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩,
        ⟨⟨true,144⟩,⟨false,96⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,3178917481049⟩,⟨false,3179578499484⟩⟩, [
        ⟨⟨false,3169722055553⟩,⟨false,3170390318523⟩⟩,
        ⟨⟨true,199044569769⟩,⟨true,198795631379⟩⟩,
        ⟨⟨false,18325670352⟩,⟨false,18358677416⟩⟩, ⟨⟨true,1677609829⟩,⟨true,1673405070⟩⟩,
        ⟨⟨false,165193322⟩,⟨false,165720076⟩⟩, ⟨⟨true,16576714⟩,⟨true,16511231⟩⟩,
        ⟨⟨false,1696933⟩,⟨false,1705206⟩⟩, ⟨⟨true,177614⟩,⟨true,176376⟩⟩,
        ⟨⟨false,18502⟩,⟨false,18892⟩⟩, ⟨⟨true,2137⟩,⟨true,1836⟩⟩,
        ⟨⟨false,102⟩,⟨false,393⟩⟩, ⟨⟨true,176⟩,⟨false,114⟩⟩], [
        ⟨⟨false,3178917481049⟩,⟨false,3179578499484⟩⟩,
        ⟨⟨true,199884430732⟩,⟨true,199635420418⟩⟩,
        ⟨⟨false,18408574391⟩,⟨false,18441655988⟩⟩, ⟨⟨true,1685911078⟩,⟨true,1681692100⟩⟩,
        ⟨⟨false,166045104⟩,⟨false,166574029⟩⟩, ⟨⟨true,16665611⟩,⟨true,16599823⟩⟩,
        ⟨⟨false,1706277⟩,⟨false,1714595⟩⟩, ⟨⟨true,178612⟩,⟨true,177369⟩⟩,
        ⟨⟨false,18609⟩,⟨false,19001⟩⟩, ⟨⟨true,2149⟩,⟨true,1848⟩⟩,
        ⟨⟨false,104⟩,⟨false,395⟩⟩, ⟨⟨true,177⟩,⟨false,114⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩,
        ⟨⟨true,160⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,3259051331496⟩,⟨false,3259733308523⟩⟩, [
        ⟨⟨false,3249644696711⟩,⟨false,3250334215320⟩⟩,
        ⟨⟨true,193283055591⟩,⟨true,193028327933⟩⟩,
        ⟨⟨false,18746829201⟩,⟨false,18780586901⟩⟩, ⟨⟨true,1646398617⟩,⟨true,1642117014⟩⟩,
        ⟨⟨false,167536800⟩,⟨false,168071366⟩⟩, ⟨⟨true,16398562⟩,⟨true,16332275⟩⟩,
        ⟨⟨false,1710622⟩,⟨false,1719003⟩⟩, ⟨⟨true,176572⟩,⟨true,175279⟩⟩,
        ⟨⟨false,18562⟩,⟨false,19000⟩⟩, ⟨⟨true,2152⟩,⟨true,1803⟩⟩, ⟨⟨false,86⟩,⟨false,425⟩⟩,
        ⟨⟨true,192⟩,⟨false,146⟩⟩], [
        ⟨⟨false,3259051331496⟩,⟨false,3259733308523⟩⟩,
        ⟨⟨true,194107265067⟩,⟨true,193852474163⟩⟩,
        ⟨⟨false,18830908650⟩,⟨false,18864740882⟩⟩, ⟨⟨true,1654610487⟩,⟨true,1650314598⟩⟩,
        ⟨⟨false,168395455⟩,⟨false,168932210⟩⟩, ⟨⟨true,16486923⟩,⟨true,16420331⟩⟩,
        ⟨⟨false,1720010⟩,⟨false,1728434⟩⟩, ⟨⟨true,177566⟩,⟨true,176269⟩⟩,
        ⟨⟨false,18669⟩,⟨false,19109⟩⟩, ⟨⟨true,2164⟩,⟨true,1815⟩⟩, ⟨⟨false,88⟩,⟨false,427⟩⟩,
        ⟨⟨true,193⟩,⟨false,146⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩, ⟨⟨true,176⟩,⟨false,160⟩⟩,
        ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,3305374177615⟩,⟨false,3306072164272⟩⟩, [
        ⟨⟨false,3295725349379⟩,⟨false,3296431090104⟩⟩,
        ⟨⟨true,188584062606⟩,⟨true,188325518729⟩⟩,
        ⟨⟨false,19229363144⟩,⟨false,19263795673⟩⟩, ⟨⟨true,1596497093⟩,⟨true,1592119257⟩⟩,
        ⟨⟨false,172733387⟩,⟨false,173280564⟩⟩, ⟨⟨true,15853768⟩,⟨true,15785792⟩⟩,
        ⟨⟨false,1768103⟩,⟨false,1776725⟩⟩, ⟨⟨true,170488⟩,⟨true,169122⟩⟩,
        ⟨⟨false,19190⟩,⟨false,19681⟩⟩, ⟨⟨true,2105⟩,⟨true,1708⟩⟩, ⟨⟨false,71⟩,⟨false,458⟩⟩,
        ⟨⟨true,208⟩,⟨false,178⟩⟩], [
        ⟨⟨false,3305374177615⟩,⟨false,3306072164272⟩⟩,
        ⟨⟨true,189383225953⟩,⟨true,189124624801⟩⟩,
        ⟨⟨false,19316050928⟩,⟨false,19350558635⟩⟩, ⟨⟨true,1604435468⟩,⟨true,1600043162⟩⟩,
        ⟨⟨false,173620907⟩,⟨false,174170309⟩⟩, ⟨⟨true,15939065⟩,⟨true,15870774⟩⟩,
        ⟨⟨false,1777818⟩,⟨false,1786484⟩⟩, ⟨⟨true,171447⟩,⟨true,170078⟩⟩,
        ⟨⟨false,19302⟩,⟨false,19794⟩⟩, ⟨⟨true,2117⟩,⟨true,1720⟩⟩, ⟨⟨false,73⟩,⟨false,460⟩⟩,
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
    ⟨true, ⟨⟨false,3081106017732⟩,⟨false,3082411592455⟩⟩, [
        ⟨⟨false,3063748507751⟩,⟨false,3065061200720⟩⟩,
        ⟨⟨true,324843363866⟩,⟨true,324487549215⟩⟩,
        ⟨⟨false,34576409074⟩,⟨false,34638947144⟩⟩, ⟨⟨true,3715509598⟩,⟨true,3706003381⟩⟩,
        ⟨⟨false,399457080⟩,⟨false,400801671⟩⟩, ⟨⟨true,43469326⟩,⟨true,43286978⟩⟩,
        ⟨⟨false,4714587⟩,⟨false,4738686⟩⟩, ⟨⟨true,519086⟩,⟨true,515936⟩⟩,
        ⟨⟨false,56700⟩,⟨false,57132⟩⟩, ⟨⟨true,6331⟩,⟨true,6242⟩⟩,
        ⟨⟨false,670⟩,⟨false,723⟩⟩, ⟨⟨true,102⟩,⟨true,54⟩⟩], [
        ⟨⟨false,3081106017732⟩,⟨false,3082411592455⟩⟩,
        ⟨⟨true,326704496948⟩,⟨true,326348036999⟩⟩,
        ⟨⟨false,34776950730⟩,⟨false,34839718594⟩⟩, ⟨⟨true,3737285064⟩,⟨true,3727735656⟩⟩,
        ⟨⟨false,401824123⟩,⟨false,403175517⟩⟩, ⟨⟨true,43729362⟩,⟨true,43546025⟩⟩,
        ⟨⟨false,4743065⟩,⟨false,4767298⟩⟩, ⟨⟨true,522248⟩,⟨true,519077⟩⟩,
        ⟨⟨false,57050⟩,⟨false,57483⟩⟩, ⟨⟨true,6368⟩,⟨true,6281⟩⟩,
        ⟨⟨false,674⟩,⟨false,726⟩⟩, ⟨⟨true,102⟩,⟨true,54⟩⟩, ⟨⟨true,13⟩,⟨false,37⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,4700942530034⟩,⟨false,4702819442778⟩⟩, [
        ⟨⟨false,4678749282411⟩,⟨false,4680636899549⟩⟩,
        ⟨⟨true,449060060475⟩,⟨true,448544959866⟩⟩,
        ⟨⟨false,44218167822⟩,⟨false,44302794151⟩⟩, ⟨⟨true,4475723803⟩,⟨true,4463659611⟩⟩,
        ⟨⟨false,459606934⟩,⟨false,461224631⟩⟩, ⟨⟨true,48317691⟩,⟨true,48107435⟩⟩,
        ⟨⟨false,5104225⟩,⟨false,5131126⟩⟩, ⟨⟨true,551115⟩,⟨true,547663⟩⟩,
        ⟨⟨false,59285⟩,⟨false,59781⟩⟩, ⟨⟨true,6571⟩,⟨true,6432⟩⟩,
        ⟨⟨false,666⟩,⟨false,768⟩⟩, ⟨⟨true,134⟩,⟨true,38⟩⟩], [
        ⟨⟨false,4700942530034⟩,⟨false,4702819442778⟩⟩,
        ⟨⟨true,451301332671⟩,⟨true,450785453135⟩⟩,
        ⟨⟨false,44448878706⟩,⟨false,44533780576⟩⟩, ⟨⟨true,4499923792⟩,⟨true,4487809747⟩⟩,
        ⟨⟨false,462169423⟩,⟨false,463794724⟩⟩, ⟨⟨true,48593742⟩,⟨true,48382403⟩⟩,
        ⟨⟨false,5134011⟩,⟨false,5161052⟩⟩, ⟨⟨true,554388⟩,⟨true,550915⟩⟩,
        ⟨⟨false,59643⟩,⟨false,60141⟩⟩, ⟨⟨true,6610⟩,⟨true,6472⟩⟩,
        ⟨⟨false,670⟩,⟨false,771⟩⟩, ⟨⟨true,134⟩,⟨true,38⟩⟩, ⟨⟨true,29⟩,⟨false,69⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,5524791669879⟩,⟨false,5526901259143⟩⟩, [
        ⟨⟨false,5501640287958⟩,⟨false,5503761856208⟩⟩,
        ⟨⟨true,488171978462⟩,⟨true,487586613580⟩⟩,
        ⟨⟨false,46128591586⟩,⟨false,46219879212⟩⟩, ⟨⟨true,4572269114⟩,⟨true,4559692286⟩⟩,
        ⟨⟨false,464546048⟩,⟨false,466200107⟩⟩, ⟨⟨true,48579125⟩,⟨true,48366360⟩⟩,
        ⟨⟨false,5118001⟩,⟨false,5145102⟩⟩, ⟨⟨true,551891⟩,⟨true,548386⟩⟩,
        ⟨⟨false,59305⟩,⟨false,59849⟩⟩, ⟨⟨true,6603⟩,⟨true,6416⟩⟩,
        ⟨⟨false,650⟩,⟨false,800⟩⟩, ⟨⟨true,166⟩,⟨true,22⟩⟩], [
        ⟨⟨false,5524791669879⟩,⟨false,5526901259143⟩⟩,
        ⟨⟨true,490461441507⟩,⟨true,489875269926⟩⟩,
        ⟨⟨false,46361779609⟩,⟨false,46453349254⟩⟩, ⟨⟨true,4596599599⟩,⟨true,4583972295⟩⟩,
        ⟨⟨false,467115455⟩,⟨false,468777172⟩⟩, ⟨⟨true,48855553⟩,⟨true,48641702⟩⟩,
        ⟨⟨false,5147807⟩,⟨false,5175046⟩⟩, ⟨⟨true,555167⟩,⟨true,551639⟩⟩,
        ⟨⟨false,59663⟩,⟨false,60209⟩⟩, ⟨⟨true,6642⟩,⟨true,6456⟩⟩,
        ⟨⟨false,654⟩,⟨false,803⟩⟩, ⟨⟨true,166⟩,⟨true,22⟩⟩, ⟨⟨true,45⟩,⟨false,101⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,5930147180491⟩,⟨false,5932343059275⟩⟩, [
        ⟨⟨false,5906916603115⟩,⟨false,5909124654959⟩⟩,
        ⟨⟨true,495417442079⟩,⟨true,494801152886⟩⟩,
        ⟨⟨false,46286097884⟩,⟨false,46378718576⟩⟩, ⟨⟨true,4576093798⟩,⟨true,4563467615⟩⟩,
        ⟨⟨false,464641383⟩,⟨false,466297232⟩⟩, ⟨⟨true,48581697⟩,⟨true,48368833⟩⟩,
        ⟨⟨false,5118048⟩,⟨false,5145197⟩⟩, ⟨⟨true,551923⟩,⟨true,548370⟩⟩,
        ⟨⟨false,59289⟩,⟨false,59881⟩⟩, ⟨⟨true,6635⟩,⟨true,6400⟩⟩,
        ⟨⟨false,634⟩,⟨false,832⟩⟩, ⟨⟨true,198⟩,⟨true,6⟩⟩], [
        ⟨⟨false,5930147180491⟩,⟨false,5932343059275⟩⟩,
        ⟨⟨true,497708807946⟩,⟨true,497091707022⟩⟩,
        ⟨⟨false,46519333832⟩,⟨false,46612236935⟩⟩, ⟨⟨true,4600425551⟩,⟨true,4587748878⟩⟩,
        ⟨⟨false,467210824⟩,⟨false,468874332⟩⟩, ⟨⟨true,48858126⟩,⟨true,48644175⟩⟩,
        ⟨⟨false,5147854⟩,⟨false,5175141⟩⟩, ⟨⟨true,555199⟩,⟨true,551623⟩⟩,
        ⟨⟨false,59647⟩,⟨false,60241⟩⟩, ⟨⟨true,6674⟩,⟨true,6440⟩⟩,
        ⟨⟨false,638⟩,⟨false,835⟩⟩, ⟨⟨true,198⟩,⟨true,6⟩⟩, ⟨⟨true,61⟩,⟨false,133⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,6123086158136⟩,⟨false,6125324303675⟩⟩, [
        ⟨⟨false,6099834402802⟩,⟨false,6102084834697⟩⟩,
        ⟨⟨true,493095041688⟩,⟨true,492464922544⟩⟩,
        ⟨⟨false,46328165806⟩,⟨false,46421125965⟩⟩, ⟨⟨true,4575216017⟩,⟨true,4562579291⟩⟩,
        ⟨⟨false,464661152⟩,⟨false,466317374⟩⟩, ⟨⟨true,48581249⟩,⟨true,48368333⟩⟩,
        ⟨⟨false,5118040⟩,⟨false,5145237⟩⟩, ⟨⟨true,551940⟩,⟨true,548339⟩⟩,
        ⟨⟨false,59273⟩,⟨false,59913⟩⟩, ⟨⟨true,6652⟩,⟨true,6369⟩⟩,
        ⟨⟨false,618⟩,⟨false,864⟩⟩, ⟨⟨true,215⟩,⟨false,25⟩⟩], [
        ⟨⟨false,6123086158136⟩,⟨false,6125324303675⟩⟩,
        ⟨⟨true,495385964670⟩,⟨true,494755036401⟩⟩,
        ⟨⟨false,46561411733⟩,⟨false,46654654304⟩⟩, ⟨⟨true,4599547534⟩,⟨true,4586860316⟩⟩,
        ⟨⟨false,467230597⟩,⟨false,468894480⟩⟩, ⟨⟨true,48857678⟩,⟨true,48643675⟩⟩,
        ⟨⟨false,5147846⟩,⟨false,5175181⟩⟩, ⟨⟨true,555216⟩,⟨true,551592⟩⟩,
        ⟨⟨false,59631⟩,⟨false,60273⟩⟩, ⟨⟨true,6691⟩,⟨true,6409⟩⟩,
        ⟨⟨false,622⟩,⟨false,867⟩⟩, ⟨⟨true,215⟩,⟨false,25⟩⟩, ⟨⟨true,77⟩,⟨false,165⟩⟩,
        ⟨⟨true,145⟩,⟨false,95⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,6211923295797⟩,⟨false,6214190111766⟩⟩, [
        ⟨⟨false,6188588870492⟩,⟨false,6190868199082⟩⟩,
        ⟨⟨true,489348026951⟩,⟨true,488711540226⟩⟩,
        ⟨⟨false,46492940850⟩,⟨false,46586399780⟩⟩, ⟨⟨true,4567687430⟩,⟨true,4555018947⟩⟩,
        ⟨⟨false,465017048⟩,⟨false,466675391⟩⟩, ⟨⟨true,48563931⟩,⟨true,48350848⟩⟩,
        ⟨⟨false,5118883⟩,⟨false,5146135⟩⟩, ⟨⟨true,551920⟩,⟨true,548269⟩⟩,
        ⟨⟨false,59257⟩,⟨false,59945⟩⟩, ⟨⟨true,6668⟩,⟨true,6337⟩⟩,
        ⟨⟨false,602⟩,⟨false,896⟩⟩, ⟨⟨true,231⟩,⟨false,57⟩⟩], [
        ⟨⟨false,6211923295797⟩,⟨false,6214190111766⟩⟩,
        ⟨⟨true,491635173116⟩,⟨true,490997882093⟩⟩,
        ⟨⟨false,46726365415⟩,⟨false,46820106655⟩⟩, ⟨⟨true,4592010254⟩,⟨true,4579291254⟩⟩,
        ⟨⟨false,467586928⟩,⟨false,469252932⟩⟩, ⟨⟨true,48840341⟩,⟨true,48626171⟩⟩,
        ⟨⟨false,5148690⟩,⟨false,5176079⟩⟩, ⟨⟨true,555196⟩,⟨true,551522⟩⟩,
        ⟨⟨false,59615⟩,⟨false,60305⟩⟩, ⟨⟨true,6707⟩,⟨true,6377⟩⟩,
        ⟨⟨false,606⟩,⟨false,899⟩⟩, ⟨⟨true,231⟩,⟨false,57⟩⟩, ⟨⟨true,93⟩,⟨false,197⟩⟩,
        ⟨⟨true,161⟩,⟨false,127⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,6251494611026⟩,⟨false,6253778375356⟩⟩, [
        ⟨⟨false,6228054215676⟩,⟨false,6230350651394⟩⟩,
        ⟨⟨true,486480632791⟩,⟨true,485841103683⟩⟩,
        ⟨⟨false,46704215934⟩,⟨false,46798087728⟩⟩, ⟨⟨true,4551899334⟩,⟨true,4539187535⟩⟩,
        ⟨⟨false,466213157⟩,⟨false,467875672⟩⟩, ⟨⟨true,48472138⟩,⟨true,48258618⟩⟩,
        ⟨⟨false,5125998⟩,⟨false,5153331⟩⟩, ⟨⟨true,551381⟩,⟨true,547682⟩⟩,
        ⟨⟨false,59277⟩,⟨false,60013⟩⟩, ⟨⟨true,6684⟩,⟨true,6305⟩⟩,
        ⟨⟨false,586⟩,⟨false,928⟩⟩, ⟨⟨true,247⟩,⟨false,89⟩⟩], [
        ⟨⟨false,6251494611026⟩,⟨false,6253778375356⟩⟩,
        ⟨⟨true,488759860248⟩,⟨true,488119531489⟩⟩,
        ⟨⟨false,46938240432⟩,⟨false,47032394652⟩⟩, ⟨⟨true,4576176101⟩,⟨true,4563413747⟩⟩,
        ⟨⟨false,468786615⟩,⟨false,470456801⟩⟩, ⟨⟨true,48748268⟩,⟨true,48533656⟩⟩,
        ⟨⟨false,5155825⟩,⟨false,5183298⟩⟩, ⟨⟨true,554657⟩,⟨true,550933⟩⟩,
        ⟨⟨false,59635⟩,⟨false,60373⟩⟩, ⟨⟨true,6723⟩,⟨true,6345⟩⟩,
        ⟨⟨false,590⟩,⟨false,931⟩⟩, ⟨⟨true,247⟩,⟨false,89⟩⟩, ⟨⟨true,109⟩,⟨false,229⟩⟩,
        ⟨⟨true,177⟩,⟨false,159⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,6268546702532⟩,⟨false,6270839603000⟩⟩, [
        ⟨⟨false,6245014740003⟩,⟨false,6247320391486⟩⟩,
        ⟨⟨true,484727899740⟩,⟨true,484086702945⟩⟩,
        ⟨⟨false,46886627501⟩,⟨false,46980773222⟩⟩, ⟨⟨true,4532779821⟩,⟨true,4520027427⟩⟩,
        ⟨⟨false,468231521⟩,⟨false,469899492⟩⟩, ⟨⟨true,48257574⟩,⟨true,48043336⟩⟩,
        ⟨⟨false,5148944⟩,⟨false,5176408⟩⟩, ⟨⟨true,548930⟩,⟨true,545171⟩⟩,
        ⟨⟨false,59524⟩,⟨false,60308⟩⟩, ⟨⟨true,6680⟩,⟨true,6253⟩⟩,
        ⟨⟨false,570⟩,⟨false,960⟩⟩, ⟨⟨true,263⟩,⟨false,121⟩⟩], [
        ⟨⟨false,6268546702532⟩,⟨false,6270839603000⟩⟩,
        ⟨⟨true,486997528675⟩,⟨true,486355535637⟩⟩,
        ⟨⟨false,47121665233⟩,⟨false,47216093768⟩⟩, ⟨⟨true,4556948861⟩,⟨true,4544145817⟩⟩,
        ⟨⟨false,470816512⟩,⟨false,472492170⟩⟩, ⟨⟨true,48532461⟩,⟨true,48317126⟩⟩,
        ⟨⟨false,5178907⟩,⟨false,5206509⟩⟩, ⟨⟨true,552188⟩,⟨true,548410⟩⟩,
        ⟨⟨false,59882⟩,⟨false,60668⟩⟩, ⟨⟨true,6719⟩,⟨true,6293⟩⟩,
        ⟨⟨false,574⟩,⟨false,963⟩⟩, ⟨⟨true,263⟩,⟨false,121⟩⟩, ⟨⟨true,125⟩,⟨false,261⟩⟩,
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
        (hz : (⟨⟨true,528611359508⟩,⟨true,518039132318⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 2 bands d0 d1 θ :=
    enclose (p := 2) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,528611359508⟩,⟨true,518039132318⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA112) (ab := accB112)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z27B0
