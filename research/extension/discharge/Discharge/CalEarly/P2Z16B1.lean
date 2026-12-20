import Discharge.CalEarly.P2Z16D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z16B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P2Z16D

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

private def midA : Iv := ⟨⟨false,14605732422774⟩,⟨false,14607812248077⟩⟩
private def halfA : Iv := ⟨⟨false,3794732472156⟩,⟨false,3794780572327⟩⟩
private def midB : Iv := ⟨⟨false,22406958262962⟩,⟨false,22409154433116⟩⟩
private def halfB : Iv := ⟨⟨false,4006493368027⟩,⟨false,4006561612717⟩⟩
private def midDiff : Iv := ⟨⟨true,7801342185042⟩,⟨true,7801225840187⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3885324581876⟩,⟨true,3885265114599⟩⟩,
    ⟨⟨false,129387524788⟩,⟨false,129387958309⟩⟩, ⟨⟨false,814646378⟩,⟨false,814744498⟩⟩,
    ⟨⟨true,15758733⟩,⟨true,15757698⟩⟩, ⟨⟨true,770973⟩,⟨true,770905⟩⟩,
    ⟨⟨false,15059⟩,⟨false,15064⟩⟩, ⟨⟨false,810⟩,⟨false,813⟩⟩, ⟨⟨true,10⟩,⟨true,8⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3885262459387⟩,⟨false,3885327269585⟩⟩,
    ⟨⟨false,131922776102⟩,⟨false,131923776075⟩⟩, ⟨⟨false,1167365262⟩,⟨false,1167463172⟩⟩,
    ⟨⟨true,13628992⟩,⟨true,13628848⟩⟩, ⟨⟨true,1036052⟩,⟨true,1035952⟩⟩,
    ⟨⟨false,10993⟩,⟨false,10997⟩⟩, ⟨⟨false,1335⟩,⟨false,1339⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1144245113197⟩,⟨false,1144568505738⟩⟩, [
        ⟨⟨false,1138099459195⟩,⟨false,1138426470409⟩⟩,
        ⟨⟨true,117779563247⟩,⟨true,117675987167⟩⟩,
        ⟨⟨false,12244534562⟩,⟨false,12263117323⟩⟩, ⟨⟨true,1284750715⟩,⟨true,1281930902⟩⟩,
        ⟨⟨false,135008121⟩,⟨false,135403222⟩⟩, ⟨⟨true,14352376⟩,⟨true,14299466⟩⟩,
        ⟨⟨false,1522731⟩,⟨false,1529639⟩⟩, ⟨⟨true,163881⟩,⟨true,162971⟩⟩,
        ⟨⟨false,17516⟩,⟨false,17657⟩⟩, ⟨⟨true,1929⟩,⟨true,1874⟩⟩,
        ⟨⟨false,180⟩,⟨false,231⟩⟩, ⟨⟨true,48⟩,⟨false,2⟩⟩], [
        ⟨⟨false,1144245113197⟩,⟨false,1144568505738⟩⟩,
        ⟨⟨true,118423058917⟩,⟨true,118319420068⟩⟩,
        ⟨⟨false,12312300493⟩,⟨false,12330939252⟩⟩, ⟨⟨true,1291939866⟩,⟨true,1289108589⟩⟩,
        ⟨⟨false,135772493⟩,⟨false,136169439⟩⟩, ⟨⟨true,14434462⟩,⟨true,14381280⟩⟩,
        ⟨⟨false,1531534⟩,⟨false,1538476⟩⟩, ⟨⟨true,164837⟩,⟨true,163924⟩⟩,
        ⟨⟨false,17618⟩,⟨false,17760⟩⟩, ⟨⟨true,1940⟩,⟨true,1882⟩⟩,
        ⟨⟨false,182⟩,⟨false,232⟩⟩, ⟨⟨true,48⟩,⟨false,2⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1936021709854⟩,⟨false,1936518446488⟩⟩, [
        ⟨⟨false,1927643954862⟩,⟨false,1928146401345⟩⟩,
        ⟨⟨true,176761422120⟩,⟨true,176595958849⟩⟩,
        ⟨⟨false,16695693993⟩,⟨false,16722997403⟩⟩, ⟨⟨true,1625956037⟩,⟨true,1622133527⟩⟩,
        ⟨⟨false,161294903⟩,⟨false,161795562⟩⟩, ⟨⟨true,16414733⟩,⟨true,16351202⟩⟩,
        ⟨⟨false,1684352⟩,⟨false,1692324⟩⟩, ⟨⟨true,176838⟩,⟨true,175795⟩⟩,
        ⟨⟨false,18522⟩,⟨false,18717⟩⟩, ⟨⟨true,2038⟩,⟨true,1932⟩⟩,
        ⟨⟨false,166⟩,⟨false,265⟩⟩, ⟨⟨true,80⟩,⟨false,18⟩⟩], [
        ⟨⟨false,1936021709854⟩,⟨false,1936518446488⟩⟩,
        ⟨⟨true,177575532755⟩,⟨true,177409995339⟩⟩,
        ⟨⟨false,16776642457⟩,⟨false,16804016913⟩⟩, ⟨⟨true,1634176503⟩,⟨true,1630340171⟩⟩,
        ⟨⟨false,162140343⟩,⟨false,162643124⟩⟩, ⟨⟨true,16503288⟩,⟨true,16439457⟩⟩,
        ⟨⟨false,1693672⟩,⟨false,1701676⟩⟩, ⟨⟨true,177838⟩,⟨true,176793⟩⟩,
        ⟨⟨false,18627⟩,⟨false,18823⟩⟩, ⟨⟨true,2049⟩,⟨true,1941⟩⟩,
        ⟨⟨false,168⟩,⟨false,266⟩⟩, ⟨⟨true,80⟩,⟨false,18⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2467866651286⟩,⟨false,2468446261125⟩⟩, [
        ⟨⟨false,2458915019108⟩,⟨false,2459501240575⟩⟩,
        ⟨⟨true,201054496766⟩,⟨true,200852064253⟩⟩,
        ⟨⟨false,17840095550⟩,⟨false,17870912635⟩⟩, ⟨⟨true,1681799679⟩,⟨true,1677711295⟩⟩,
        ⟨⟨false,164061845⟩,⟨false,164580967⟩⟩, ⟨⟨true,16556636⟩,⟨true,16491848⟩⟩,
        ⟨⟨false,1691610⟩,⟨false,1699699⟩⟩, ⟨⟨true,177248⟩,⟨true,176154⟩⟩,
        ⟨⟨false,18522⟩,⟨false,18765⟩⟩, ⟨⟨true,2070⟩,⟨true,1916⟩⟩,
        ⟨⟨false,150⟩,⟨false,297⟩⟩, ⟨⟨true,112⟩,⟨false,34⟩⟩], [
        ⟨⟨false,2467866651286⟩,⟨false,2468446261125⟩⟩,
        ⟨⟨true,201896483431⟩,⟨true,201693970674⟩⟩,
        ⟨⟨false,17922431527⟩,⟨false,17953322632⟩⟩, ⟨⟨true,1690090979⟩,⟨true,1685988474⟩⟩,
        ⟨⟨false,164910933⟩,⟨false,165432204⟩⟩, ⟨⟨true,16645383⟩,⟨true,16580294⟩⟩,
        ⟨⟨false,1700941⟩,⟨false,1709058⟩⟩, ⟨⟨true,178249⟩,⟨true,177152⟩⟩,
        ⟨⟨false,18627⟩,⟨false,18871⟩⟩, ⟨⟨true,2081⟩,⟨true,1925⟩⟩,
        ⟨⟨false,152⟩,⟨false,298⟩⟩, ⟨⟨true,112⟩,⟨false,34⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2814656315530⟩,⟨false,2815268280773⟩⟩, [
        ⟨⟨false,2805644986183⟩,⟨false,2806263728487⟩⟩,
        ⟨⟨true,206796388533⟩,⟨true,206571589841⟩⟩,
        ⟨⟨false,17958840470⟩,⟨false,17990592052⟩⟩, ⟨⟨true,1684564235⟩,⟨true,1680442495⟩⟩,
        ⟨⟨false,164128307⟩,⟨false,164648614⟩⟩, ⟨⟨true,16558375⟩,⟨true,16493509⟩⟩,
        ⟨⟨false,1691633⟩,⟨false,1699770⟩⟩, ⟨⟨true,177280⟩,⟨true,176138⟩⟩,
        ⟨⟨false,18506⟩,⟨false,18797⟩⟩, ⟨⟨true,2102⟩,⟨true,1900⟩⟩,
        ⟨⟨false,134⟩,⟨false,329⟩⟩, ⟨⟨true,144⟩,⟨false,50⟩⟩], [
        ⟨⟨false,2814656315530⟩,⟨false,2815268280773⟩⟩,
        ⟨⟨true,207639750828⟩,⟨true,207414868917⟩⟩,
        ⟨⟨false,18041209859⟩,⟨false,18073035701⟩⟩, ⟨⟨true,1692856389⟩,⟨true,1688720517⟩⟩,
        ⟨⟨false,164977415⟩,⟨false,165499873⟩⟩, ⟨⟨true,16647122⟩,⟨true,16581955⟩⟩,
        ⟨⟨false,1700964⟩,⟨false,1709129⟩⟩, ⟨⟨true,178281⟩,⟨true,177136⟩⟩,
        ⟨⟨false,18611⟩,⟨false,18903⟩⟩, ⟨⟨true,2113⟩,⟨true,1909⟩⟩,
        ⟨⟨false,136⟩,⟨false,330⟩⟩, ⟨⟨true,144⟩,⟨false,50⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,3034154885947⟩,⟨false,3034788151862⟩⟩, [
        ⟨⟨false,3025117612905⟩,⟨false,3025757772611⟩⟩,
        ⟨⟨true,203989214234⟩,⟨true,203750532980⟩⟩,
        ⟨⟨false,18010409295⟩,⟨false,18042552319⟩⟩, ⟨⟨true,1683482534⟩,⟨true,1679348218⟩⟩,
        ⟨⟨false,164152671⟩,⟨false,164673422⟩⟩, ⟨⟨true,16557820⟩,⟨true,16492898⟩⟩,
        ⟨⟨false,1691628⟩,⟨false,1699813⟩⟩, ⟨⟨true,177296⟩,⟨true,176106⟩⟩,
        ⟨⟨false,18490⟩,⟨false,18829⟩⟩, ⟨⟨true,2118⟩,⟨true,1868⟩⟩,
        ⟨⟨false,118⟩,⟨false,361⟩⟩, ⟨⟨true,160⟩,⟨false,82⟩⟩], [
        ⟨⟨false,3034154885947⟩,⟨false,3034788151862⟩⟩,
        ⟨⟨true,204832030837⟩,⟨true,204593269625⟩⟩,
        ⟨⟨false,18092790948⟩,⟨false,18125008291⟩⟩, ⟨⟨true,1691774401⟩,⟨true,1687625949⟩⟩,
        ⟨⟨false,165001786⟩,⟨false,165524688⟩⟩, ⟨⟨true,16646567⟩,⟨true,16581344⟩⟩,
        ⟨⟨false,1700959⟩,⟨false,1709172⟩⟩, ⟨⟨true,178297⟩,⟨true,177104⟩⟩,
        ⟨⟨false,18595⟩,⟨false,18935⟩⟩, ⟨⟨true,2129⟩,⟨true,1877⟩⟩,
        ⟨⟨false,120⟩,⟨false,362⟩⟩, ⟨⟨true,160⟩,⟨false,82⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩,
        ⟨⟨true,144⟩,⟨false,96⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,3169013654287⟩,⟨false,3169670972199⟩⟩, [
        ⟨⟨false,3159850445147⟩,⟨false,3160514963234⟩⟩,
        ⟨⟨true,198286841810⟩,⟨true,198039283167⟩⟩,
        ⟨⟨false,18261502844⟩,⟨false,18294319319⟩⟩, ⟨⟨true,1672018100⟩,⟨true,1667837185⟩⟩,
        ⟨⟨false,164693156⟩,⟨false,165217054⟩⟩, ⟨⟨true,16531640⟩,⟨true,16466487⟩⟩,
        ⟨⟨false,1692906⟩,⟨false,1701149⟩⟩, ⟨⟨true,177254⟩,⟨true,176016⟩⟩,
        ⟨⟨false,18474⟩,⟨false,18861⟩⟩, ⟨⟨true,2134⟩,⟨true,1836⟩⟩,
        ⟨⟨false,102⟩,⟨false,393⟩⟩, ⟨⟨true,176⟩,⟨false,114⟩⟩], [
        ⟨⟨false,3169013654287⟩,⟨false,3169670972199⟩⟩,
        ⟨⟨true,199123907205⟩,⟨true,198876276728⟩⟩,
        ⟨⟨false,18344155766⟩,⟨false,18377046405⟩⟩, ⟨⟨true,1680296828⟩,⟨true,1676101745⟩⟩,
        ⟨⟨false,165542924⟩,⟨false,166068974⟩⟩, ⟨⟨true,16620354⟩,⟨true,16554900⟩⟩,
        ⟨⟨false,1702237⟩,⟨false,1710508⟩⟩, ⟨⟨true,178255⟩,⟨true,177014⟩⟩,
        ⟨⟨false,18579⟩,⟨false,18967⟩⟩, ⟨⟨true,2145⟩,⟨true,1845⟩⟩,
        ⟨⟨false,104⟩,⟨false,394⟩⟩, ⟨⟨true,176⟩,⟨false,114⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩,
        ⟨⟨true,160⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,3249444961138⟩,⟨false,3250123273072⟩⟩, [
        ⟨⟨false,3240070076735⟩,⟨false,3240755885987⟩⟩,
        ⟨⟨true,192508312823⟩,⟨true,192254953681⟩⟩,
        ⟨⟨false,18683592832⟩,⟨false,18717160467⟩⟩, ⟨⟨true,1640760497⟩,⟨true,1636502738⟩⟩,
        ⟨⟨false,167038458⟩,⟨false,167570164⟩⟩, ⟨⟨true,16353472⟩,⟨true,16287517⟩⟩,
        ⟨⟨false,1706585⟩,⟨false,1714938⟩⟩, ⟨⟨true,176213⟩,⟨true,174921⟩⟩,
        ⟨⟨false,18534⟩,⟨false,18969⟩⟩, ⟨⟨true,2149⟩,⟨true,1803⟩⟩, ⟨⟨false,86⟩,⟨false,425⟩⟩,
        ⟨⟨true,192⟩,⟨false,146⟩⟩], [
        ⟨⟨false,3249444961138⟩,⟨false,3250123273072⟩⟩,
        ⟨⟨true,193329703530⟩,⟨true,193076281241⟩⟩,
        ⟨⟨false,18767422072⟩,⟨false,18801063872⟩⟩, ⟨⟨true,1648949843⟩,⟨true,1644677847⟩⟩,
        ⟨⟨false,167895093⟩,⟨false,168428969⟩⟩, ⟨⟨true,16441654⟩,⟨true,16375395⟩⟩,
        ⟨⟨false,1715958⟩,⟨false,1724338⟩⟩, ⟨⟨true,177210⟩,⟨true,175917⟩⟩,
        ⟨⟨false,18639⟩,⟨false,19075⟩⟩, ⟨⟨true,2160⟩,⟨true,1812⟩⟩, ⟨⟨false,88⟩,⟨false,426⟩⟩,
        ⟨⟨true,192⟩,⟨false,146⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩, ⟨⟨true,176⟩,⟨false,160⟩⟩,
        ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,3296011017128⟩,⟨false,3296705396681⟩⟩, [
        ⟨⟨false,3286392943070⟩,⟨false,3287095032840⟩⟩,
        ⟨⟨true,187787312919⟩,⟨true,187530123132⟩⟩,
        ⟨⟨false,19168113926⟩,⟨false,19202358246⟩⟩, ⟨⟨true,1590681328⟩,⟨true,1586327148⟩⟩,
        ⟨⟨false,172250671⟩,⟨false,172795012⟩⟩, ⟨⟨true,15807337⟩,⟨true,15739690⟩⟩,
        ⟨⟨false,1764176⟩,⟨false,1772772⟩⟩, ⟨⟨true,170120⟩,⟨true,168758⟩⟩,
        ⟨⟨false,19162⟩,⟨false,19650⟩⟩, ⟨⟨true,2102⟩,⟨true,1708⟩⟩, ⟨⟨false,71⟩,⟨false,458⟩⟩,
        ⟨⟨true,208⟩,⟨false,178⟩⟩], [
        ⟨⟨false,3296011017128⟩,⟨false,3296705396681⟩⟩,
        ⟨⟨true,188583568458⟩,⟨true,188326321503⟩⟩,
        ⟨⟨false,19254559333⟩,⟨false,19288878466⟩⟩, ⟨⟨true,1598596506⟩,⟨true,1594227913⟩⟩,
        ⟨⟨false,173136229⟩,⟨false,173682771⟩⟩, ⟨⟨true,15892448⟩,⟨true,15824489⟩⟩,
        ⟨⟨false,1773878⟩,⟨false,1782499⟩⟩, ⟨⟨true,171082⟩,⟨true,169717⟩⟩,
        ⟨⟨false,19273⟩,⟨false,19760⟩⟩, ⟨⟨true,2113⟩,⟨true,1717⟩⟩, ⟨⟨false,73⟩,⟨false,459⟩⟩,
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
    ⟨true, ⟨⟨false,3062051175476⟩,⟨false,3063346386896⟩⟩, [
        ⟨⟨false,3044824567706⟩,⟨false,3046127318685⟩⟩,
        ⟨⟨true,322614253901⟩,⟨true,322256853429⟩⟩,
        ⟨⟨false,34314873576⟩,⟨false,34377814611⟩⟩, ⟨⟨true,3685015269⟩,⟨true,3675446078⟩⟩,
        ⟨⟨false,395894351⟩,⟨false,397247263⟩⟩, ⟨⟨true,43055415⟩,⟨true,42872064⟩⟩,
        ⟨⟨false,4666293⟩,⟨false,4690498⟩⟩, ⟨⟨true,513474⟩,⟨true,510310⟩⟩,
        ⟨⟨false,56046⟩,⟨false,56483⟩⟩, ⟨⟨true,6256⟩,⟨true,6166⟩⟩,
        ⟨⟨false,661⟩,⟨false,716⟩⟩, ⟨⟨true,102⟩,⟨true,53⟩⟩], [
        ⟨⟨false,3062051175476⟩,⟨false,3063346386896⟩⟩,
        ⟨⟨true,324460056212⟩,⟨true,324102042283⟩⟩,
        ⟨⟨false,34513631050⟩,⟨false,34576799572⟩⟩, ⟨⟨true,3706582745⟩,⟨true,3696970527⟩⟩,
        ⟨⟨false,398237198⟩,⟨false,399596901⟩⟩, ⟨⟨true,43312635⟩,⟨true,43128297⟩⟩,
        ⟨⟨false,4694440⟩,⟨false,4718784⟩⟩, ⟨⟨true,516598⟩,⟨true,513415⟩⟩,
        ⟨⟨false,56389⟩,⟨false,56828⟩⟩, ⟨⟨true,6294⟩,⟨true,6204⟩⟩,
        ⟨⟨false,664⟩,⟨false,721⟩⟩, ⟨⟨true,102⟩,⟨true,53⟩⟩, ⟨⟨true,13⟩,⟨false,37⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,4674628927940⟩,⟨false,4676491644968⟩⟩, [
        ⟨⟨false,4652596886427⟩,⟨false,4654470888123⟩⟩,
        ⟨⟨true,446162531937⟩,⟨true,445644535167⟩⟩,
        ⟨⟨false,43895885671⟩,⟨false,43981116685⟩⟩, ⟨⟨true,4439809179⟩,⟨true,4427660277⟩⟩,
        ⟨⟨false,455560156⟩,⟨false,457188210⟩⟩, ⟨⟨true,47861075⟩,⟨true,47649637⟩⟩,
        ⟨⟨false,5052139⟩,⟨false,5079160⟩⟩, ⟨⟨true,545172⟩,⟨true,541700⟩⟩,
        ⟨⟨false,58601⟩,⟨false,59104⟩⟩, ⟨⟨true,6495⟩,⟨true,6356⟩⟩,
        ⟨⟨false,657⟩,⟨false,761⟩⟩, ⟨⟨true,134⟩,⟨true,37⟩⟩], [
        ⟨⟨false,4674628927940⟩,⟨false,4676491644968⟩⟩,
        ⟨⟨true,448385748287⟩,⟨true,447867012683⟩⟩,
        ⟨⟨false,44124570577⟩,⟨false,44210074432⟩⟩, ⟨⟨true,4463779727⟩,⟨true,4451581150⟩⟩,
        ⟨⟨false,458096556⟩,⟨false,459732195⟩⟩, ⟨⟨true,48134136⟩,⟨true,47921625⟩⟩,
        ⟨⟨false,5081579⟩,⟨false,5108746⟩⟩, ⟨⟨true,548403⟩,⟨true,544912⟩⟩,
        ⟨⟨false,58952⟩,⟨false,59458⟩⟩, ⟨⟨true,6534⟩,⟨true,6394⟩⟩,
        ⟨⟨false,660⟩,⟨false,766⟩⟩, ⟨⟨true,134⟩,⟨true,37⟩⟩, ⟨⟨true,29⟩,⟨false,69⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,5496211124281⟩,⟨false,5498305194464⟩⟩, [
        ⟨⟨false,5473226168344⟩,⟨false,5475332848009⟩⟩,
        ⟨⟨true,485112546904⟩,⟨true,484523429602⟩⟩,
        ⟨⟨false,45795792061⟩,⟨false,45887758856⟩⟩, ⟨⟨true,4535708758⟩,⟨true,4523042448⟩⟩,
        ⟨⟨false,460459803⟩,⟨false,462124492⟩⟩, ⟨⟨true,48120150⟩,⟨true,47906190⟩⟩,
        ⟨⟨false,5065772⟩,⟨false,5092993⟩⟩, ⟨⟨true,545941⟩,⟨true,542413⟩⟩,
        ⟨⟨false,58620⟩,⟨false,59172⟩⟩, ⟨⟨true,6527⟩,⟨true,6340⟩⟩,
        ⟨⟨false,641⟩,⟨false,793⟩⟩, ⟨⟨true,166⟩,⟨true,21⟩⟩], [
        ⟨⟨false,5496211124281⟩,⟨false,5498305194464⟩⟩,
        ⟨⟨true,487383628953⟩,⟨true,486793746627⟩⟩,
        ⟨⟨false,46026934448⟩,⟨false,46119180509⟩⟩, ⟨⟨true,4559808614⟩,⟨true,4547092007⟩⟩,
        ⟨⟨false,463003052⟩,⟨false,464675372⟩⟩, ⟨⟨true,48393583⟩,⟨true,48178549⟩⟩,
        ⟨⟨false,5095234⟩,⟨false,5122600⟩⟩, ⟨⟨true,549174⟩,⟨true,545626⟩⟩,
        ⟨⟨false,58971⟩,⟨false,59526⟩⟩, ⟨⟨true,6566⟩,⟨true,6378⟩⟩,
        ⟨⟨false,644⟩,⟨false,798⟩⟩, ⟨⟨true,166⟩,⟨true,21⟩⟩, ⟨⟨true,45⟩,⟨false,101⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,5901163009971⟩,⟨false,5903342929412⟩⟩, [
        ⟨⟨false,5878099388307⟩,⟨false,5880292120257⟩⟩,
        ⟨⟨true,492325627589⟩,⟨true,491705088911⟩⟩,
        ⟨⟨false,45952223335⟩,⟨false,46045536929⟩⟩, ⟨⟨true,4539500036⟩,⟨true,4526784049⟩⟩,
        ⟨⟨false,460554089⟩,⟨false,462220577⟩⟩, ⟨⟨true,48122690⟩,⟨true,47908630⟩⟩,
        ⟨⟨false,5065819⟩,⟨false,5093088⟩⟩, ⟨⟨true,545973⟩,⟨true,542397⟩⟩,
        ⟨⟨false,58604⟩,⟨false,59204⟩⟩, ⟨⟨true,6559⟩,⟨true,6324⟩⟩,
        ⟨⟨false,625⟩,⟨false,825⟩⟩, ⟨⟨true,198⟩,⟨true,5⟩⟩], [
        ⟨⟨false,5901163009971⟩,⟨false,5903342929412⟩⟩,
        ⟨⟨true,494598595595⟩,⟨true,493977287017⟩⟩,
        ⟨⟨false,46183413130⟩,⟨false,46277006374⟩⟩, ⟨⟨true,4563601145⟩,⟨true,4550834845⟩⟩,
        ⟨⟨false,463097371⟩,⟨false,464771490⟩⟩, ⟨⟨true,48396123⟩,⟨true,48180989⟩⟩,
        ⟨⟨false,5095281⟩,⟨false,5122695⟩⟩, ⟨⟨true,549206⟩,⟨true,545610⟩⟩,
        ⟨⟨false,58955⟩,⟨false,59558⟩⟩, ⟨⟨true,6598⟩,⟨true,6362⟩⟩,
        ⟨⟨false,628⟩,⟨false,830⟩⟩, ⟨⟨true,198⟩,⟨true,5⟩⟩, ⟨⟨true,61⟩,⟨false,133⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,6094253774032⟩,⟨false,6096475819398⟩⟩, [
        ⟨⟨false,6071168820993⟩,⟨false,6073403796088⟩⟩,
        ⟨⟨true,489990280002⟩,⟨true,489355642983⟩⟩,
        ⟨⟨false,45994590322⟩,⟨false,46088250966⟩⟩, ⟨⟨true,4538614448⟩,⟨true,4525887680⟩⟩,
        ⟨⟨false,460574068⟩,⟨false,462240937⟩⟩, ⟨⟨true,48122238⟩,⟨true,47908123⟩⟩,
        ⟨⟨false,5065811⟩,⟨false,5093128⟩⟩, ⟨⟨true,545990⟩,⟨true,542366⟩⟩,
        ⟨⟨false,58588⟩,⟨false,59236⟩⟩, ⟨⟨true,6576⟩,⟨true,6293⟩⟩,
        ⟨⟨false,609⟩,⟨false,857⟩⟩, ⟨⟨true,215⟩,⟨false,26⟩⟩], [
        ⟨⟨false,6094253774032⟩,⟨false,6096475819398⟩⟩,
        ⟨⟨true,492262801132⟩,⟨true,491627396873⟩⟩,
        ⟨⟨false,46225790200⟩,⟨false,46319730500⟩⟩, ⟨⟨true,4562715317⟩,⟨true,4549938236⟩⟩,
        ⟨⟨false,463117356⟩,⟨false,464791855⟩⟩, ⟨⟨true,48395671⟩,⟨true,48180482⟩⟩,
        ⟨⟨false,5095273⟩,⟨false,5122735⟩⟩, ⟨⟨true,549223⟩,⟨true,545579⟩⟩,
        ⟨⟨false,58939⟩,⟨false,59590⟩⟩, ⟨⟨true,6615⟩,⟨true,6331⟩⟩,
        ⟨⟨false,612⟩,⟨false,862⟩⟩, ⟨⟨true,215⟩,⟨false,26⟩⟩, ⟨⟨true,77⟩,⟨false,165⟩⟩,
        ⟨⟨true,145⟩,⟨false,95⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,6183321517003⟩,⟨false,6185572221565⟩⟩, [
        ⟨⟨false,6160153477058⟩,⟨false,6162417343591⟩⟩,
        ⟨⟨true,486228870128⟩,⟨true,485587727305⟩⟩,
        ⟨⟨false,46160186558⟩,⟨false,46254358127⟩⟩, ⟨⟨true,4531040470⟩,⟨true,4518281101⟩⟩,
        ⟨⟨false,460932455⟩,⟨false,462601495⟩⟩, ⟨⟨true,48104784⟩,⟨true,47890500⟩⟩,
        ⟨⟨false,5066662⟩,⟨false,5094031⟩⟩, ⟨⟨true,545968⟩,⟨true,542295⟩⟩,
        ⟨⟨false,58572⟩,⟨false,59268⟩⟩, ⟨⟨true,6592⟩,⟨true,6261⟩⟩,
        ⟨⟨false,593⟩,⟨false,889⟩⟩, ⟨⟨true,231⟩,⟨false,58⟩⟩], [
        ⟨⟨false,6183321517003⟩,⟨false,6185572221565⟩⟩,
        ⟨⟨true,488497591451⟩,⟨true,487855686351⟩⟩,
        ⟨⟨false,46391566330⟩,⟨false,46486017460⟩⟩, ⟨⟨true,4555132569⟩,⟨true,4542322876⟩⟩,
        ⟨⟨false,463476181⟩,⟨false,465152856⟩⟩, ⟨⟨true,48378195⟩,⟨true,48162835⟩⟩,
        ⟨⟨false,5096125⟩,⟨false,5123639⟩⟩, ⟨⟨true,549201⟩,⟨true,545508⟩⟩,
        ⟨⟨false,58923⟩,⟨false,59622⟩⟩, ⟨⟨true,6631⟩,⟨true,6299⟩⟩,
        ⟨⟨false,596⟩,⟨false,894⟩⟩, ⟨⟨true,231⟩,⟨false,58⟩⟩, ⟨⟨true,93⟩,⟨false,197⟩⟩,
        ⟨⟨true,161⟩,⟨false,127⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,6223068201570⟩,⟨false,6225335889002⟩⟩, [
        ⟨⟨false,6199793582614⟩,⟨false,6202074595512⟩⟩,
        ⟨⟨true,483346913190⟩,⟨true,482702659648⟩⟩,
        ⟨⟨false,46372667758⟩,⟨false,46467262206⟩⟩, ⟨⟨true,4515152636⟩,⟨true,4502348836⟩⟩,
        ⟨⟨false,462136820⟩,⟨false,463810149⟩⟩, ⟨⟨true,48012308⟩,⟨true,47797569⟩⟩,
        ⟨⟨false,5073833⟩,⟨false,5101285⟩⟩, ⟨⟨true,545427⟩,⟨true,541703⟩⟩,
        ⟨⟨false,58592⟩,⟨false,59336⟩⟩, ⟨⟨true,6608⟩,⟨true,6229⟩⟩,
        ⟨⟨false,577⟩,⟨false,921⟩⟩, ⟨⟨true,247⟩,⟨false,90⟩⟩], [
        ⟨⟨false,6223068201570⟩,⟨false,6225335889002⟩⟩,
        ⟨⟨true,485607665488⟩,⟨true,484962654482⟩⟩,
        ⟨⟨false,46604651632⟩,⟨false,46699525752⟩⟩, ⟨⟨true,4539198330⟩,⟨true,4526344168⟩⟩,
        ⟨⟨false,464684157⟩,⟨false,466365125⟩⟩, ⟨⟨true,48285434⟩,⟨true,48069620⟩⟩,
        ⟨⟨false,5103318⟩,⟨false,5130914⟩⟩, ⟨⟨true,548658⟩,⟨true,544912⟩⟩,
        ⟨⟨false,58943⟩,⟨false,59690⟩⟩, ⟨⟨true,6647⟩,⟨true,6267⟩⟩,
        ⟨⟨false,580⟩,⟨false,926⟩⟩, ⟨⟨true,247⟩,⟨false,90⟩⟩, ⟨⟨true,109⟩,⟨false,229⟩⟩,
        ⟨⟨true,177⟩,⟨false,159⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,6240227628597⟩,⟨false,6242504491127⟩⟩, [
        ⟨⟨false,6216860791245⟩,⟨false,6219151061820⟩⟩,
        ⟨⟨true,481582453346⟩,⟨true,480936498818⟩⟩,
        ⟨⟨false,46556371448⟩,⟨false,46651246570⟩⟩, ⟨⟨true,4495890311⟩,⟨true,4483044871⟩⟩,
        ⟨⟨false,464171023⟩,⟨false,465849953⟩⟩, ⟨⟨true,47795980⟩,⟨true,47580503⟩⟩,
        ⟨⟨false,5096979⟩,⟨false,5124560⟩⟩, ⟨⟨true,542955⟩,⟨true,539170⟩⟩,
        ⟨⟨false,58839⟩,⟨false,59632⟩⟩, ⟨⟨true,6604⟩,⟨true,6177⟩⟩,
        ⟨⟨false,561⟩,⟨false,953⟩⟩, ⟨⟨true,263⟩,⟨false,122⟩⟩], [
        ⟨⟨false,6240227628597⟩,⟨false,6242504491127⟩⟩,
        ⟨⟨true,483833535159⟩,⟨true,483186826722⟩⟩,
        ⟨⟨false,46789376533⟩,⟨false,46884531723⟩⟩, ⟨⟨true,4519827393⟩,⟨true,4506931492⟩⟩,
        ⟨⟨false,466729992⟩,⟨false,468416579⟩⟩, ⟨⟨true,48067853⟩,⟨true,47851297⟩⟩,
        ⟨⟨false,5126597⟩,⟨false,5154328⟩⟩, ⟨⟨true,546169⟩,⟨true,542363⟩⟩,
        ⟨⟨false,59191⟩,⟨false,59987⟩⟩, ⟨⟨true,6643⟩,⟨true,6212⟩⟩,
        ⟨⟨false,564⟩,⟨false,958⟩⟩, ⟨⟨true,263⟩,⟨false,122⟩⟩, ⟨⟨true,125⟩,⟨false,261⟩⟩,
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
        (hz : (⟨⟨true,750628130501⟩,⟨true,740055903311⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 2 bands d0 d1 θ :=
    enclose (p := 2) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,750628130501⟩,⟨true,740055903311⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA112) (ab := accB112)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z16B1
