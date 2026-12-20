import Discharge.CalEarly.P2Z19D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z19B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P2Z19D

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

private def midA : Iv := ⟨⟨false,14616113695174⟩,⟨false,14618193391099⟩⟩
private def halfA : Iv := ⟨⟨false,3794968728569⟩,⟨false,3795016797983⟩⟩
private def midB : Iv := ⟨⟨false,22417913682611⟩,⟨false,22420109668482⟩⟩
private def halfB : Iv := ⟨⟨false,4006831258864⟩,⟨false,4006899479403⟩⟩
private def midDiff : Iv := ⟨⟨true,7801916277385⟩,⟨true,7801799987435⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3885622090690⟩,⟨true,3885562564791⟩⟩,
    ⟨⟨false,129389595017⟩,⟨false,129390027832⟩⟩, ⟨⟨false,815136905⟩,⟨false,815235010⟩⟩,
    ⟨⟨true,15753601⟩,⟨true,15752569⟩⟩, ⟨⟨true,771291⟩,⟨true,771222⟩⟩,
    ⟨⟨false,15051⟩,⟨false,15056⟩⟩, ⟨⟨false,810⟩,⟨false,814⟩⟩, ⟨⟨true,10⟩,⟨true,8⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3885560130673⟩,⟨false,3885624557305⟩⟩,
    ⟨⟨false,131927669407⟩,⟨false,131928668607⟩⟩, ⟨⟨false,1167853118⟩,⟨false,1167951014⟩⟩,
    ⟨⟨true,13628313⟩,⟨true,13628172⟩⟩, ⟨⟨true,1036511⟩,⟨true,1036413⟩⟩,
    ⟨⟨false,10989⟩,⟨false,10994⟩⟩, ⟨⟨false,1336⟩,⟨false,1340⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1145650646088⟩,⟨false,1145974530264⟩⟩, [
        ⟨⟨false,1139503556442⟩,⟨false,1139831067591⟩⟩,
        ⟨⟨true,117865768121⟩,⟨true,117762003609⟩⟩,
        ⟨⟨false,12247408946⟩,⟨false,12266018933⟩⟩, ⟨⟨true,1284426303⟩,⟨true,1281603609⟩⟩,
        ⟨⟨false,134908259⟩,⟨false,135303578⟩⟩, ⟨⟨true,14334951⟩,⟨true,14282036⟩⟩,
        ⟨⟨false,1520150⟩,⟨false,1527061⟩⟩, ⟨⟨true,163530⟩,⟨true,162619⟩⟩,
        ⟨⟨false,17467⟩,⟨false,17608⟩⟩, ⟨⟨true,1922⟩,⟨true,1866⟩⟩,
        ⟨⟨false,179⟩,⟨false,228⟩⟩, ⟨⟨true,48⟩,⟨false,2⟩⟩], [
        ⟨⟨false,1145650646088⟩,⟨false,1145974530264⟩⟩,
        ⟨⟨true,118509098593⟩,⟨true,118405271490⟩⟩,
        ⟨⟨false,12315124679⟩,⟨false,12333790662⟩⟩, ⟨⟨true,1291606701⟩,⟨true,1288772540⟩⟩,
        ⟨⟨false,135671335⟩,⟨false,136068501⟩⟩, ⟨⟨true,14416859⟩,⟨true,14363679⟩⟩,
        ⟨⟨false,1528930⟩,⟨false,1535870⟩⟩, ⟨⟨true,164481⟩,⟨true,163570⟩⟩,
        ⟨⟨false,17572⟩,⟨false,17715⟩⟩, ⟨⟨true,1936⟩,⟨true,1877⟩⟩,
        ⟨⟨false,180⟩,⟨false,232⟩⟩, ⟨⟨true,48⟩,⟨false,2⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1938128470182⟩,⟨false,1938625923035⟩⟩, [
        ⟨⟨false,1929750370087⟩,⟨false,1930253544253⟩⟩,
        ⟨⟨true,176859008774⟩,⟨true,176693258636⟩⟩,
        ⟨⟨false,16696391630⟩,⟨false,16723731041⟩⟩, ⟨⟨true,1625239445⟩,⟨true,1621413691⟩⟩,
        ⟨⟨false,161147600⟩,⟨false,161648441⟩⟩, ⟨⟨true,16392287⟩,⟨true,16328755⟩⟩,
        ⟨⟨false,1681275⟩,⟨false,1689249⟩⟩, ⟨⟨true,176437⟩,⟨true,175398⟩⟩,
        ⟨⟨false,18468⟩,⟨false,18666⟩⟩, ⟨⟨true,2030⟩,⟨true,1924⟩⟩,
        ⟨⟨false,165⟩,⟨false,262⟩⟩, ⟨⟨true,80⟩,⟨false,18⟩⟩], [
        ⟨⟨false,1938128470182⟩,⟨false,1938625923035⟩⟩,
        ⟨⟨true,177672757372⟩,⟨true,177506933320⟩⟩,
        ⟨⟨false,16777266105⟩,⟨false,16804676559⟩⟩, ⟨⟨true,1633448639⟩,⟨true,1629609063⟩⟩,
        ⟨⟨false,161991489⟩,⟨false,162494459⟩⟩, ⟨⟨true,16480638⟩,⟨true,16416817⟩⟩,
        ⟨⟨false,1690567⟩,⟨false,1698572⟩⟩, ⟨⟨true,177430⟩,⟨true,176389⟩⟩,
        ⟨⟨false,18576⟩,⟨false,18775⟩⟩, ⟨⟨true,2045⟩,⟨true,1935⟩⟩,
        ⟨⟨false,166⟩,⟨false,266⟩⟩, ⟨⟨true,80⟩,⟨false,18⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2470260262790⟩,⟨false,2470840685219⟩⟩, [
        ⟨⟨false,2461309244095⟩,⟨false,2461896290101⟩⟩,
        ⟨⟨true,201137487262⟩,⟨true,200934717985⟩⟩,
        ⟨⟨false,17838877532⟩,⟨false,17869731697⟩⟩, ⟨⟨true,1680933630⟩,⟨true,1676842193⟩⟩,
        ⟨⟨false,163904425⟩,⟨false,164423703⟩⟩, ⟨⟨true,16533539⟩,⟨true,16468753⟩⟩,
        ⟨⟨false,1688493⟩,⟨false,1696583⟩⟩, ⟨⟨true,176844⟩,⟨true,175756⟩⟩,
        ⟨⟨false,18468⟩,⟨false,18714⟩⟩, ⟨⟨true,2062⟩,⟨true,1908⟩⟩,
        ⟨⟨false,149⟩,⟨false,294⟩⟩, ⟨⟨true,112⟩,⟨false,34⟩⟩], [
        ⟨⟨false,2470260262790⟩,⟨false,2470840685219⟩⟩,
        ⟨⟨true,201979037121⟩,⟨true,201776187842⟩⟩,
        ⟨⟨false,17921134459⟩,⟨false,17952062622⟩⟩, ⟨⟨true,1689213330⟩,⟨true,1685107777⟩⟩,
        ⟨⟨false,164751943⟩,⟨false,165273372⟩⟩, ⟨⟨true,16622082⟩,⟨true,16557004⟩⟩,
        ⟨⟨false,1697795⟩,⟨false,1705917⟩⟩, ⟨⟨true,177837⟩,⟨true,176747⟩⟩,
        ⟨⟨false,18576⟩,⟨false,18823⟩⟩, ⟨⟨true,2077⟩,⟨true,1919⟩⟩,
        ⟨⟨false,150⟩,⟨false,298⟩⟩, ⟨⟨true,112⟩,⟨false,34⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2817115641060⟩,⟨false,2817728461367⟩⟩, [
        ⟨⟨false,2808105214939⟩,⟨false,2808724823730⟩⟩,
        ⟨⟨true,206862246232⟩,⟨true,206637086712⟩⟩,
        ⟨⟨false,17957044360⟩,⟨false,17988831561⟩⟩, ⟨⟨true,1683679876⟩,⟨true,1679555202⟩⟩,
        ⟨⟨false,163970326⟩,⟨false,164490783⟩⟩, ⟨⟨true,16535259⟩,⟨true,16470397⟩⟩,
        ⟨⟨false,1688516⟩,⟨false,1696654⟩⟩, ⟨⟨true,176876⟩,⟨true,175740⟩⟩,
        ⟨⟨false,18452⟩,⟨false,18746⟩⟩, ⟨⟨true,2094⟩,⟨true,1892⟩⟩,
        ⟨⟨false,133⟩,⟨false,326⟩⟩, ⟨⟨true,144⟩,⟨false,50⟩⟩], [
        ⟨⟨false,2817115641060⟩,⟨false,2817728461367⟩⟩,
        ⟨⟨true,207705162589⟩,⟨true,207479920103⟩⟩,
        ⟨⟨false,18039334414⟩,⟨false,18071195858⟩⟩, ⟨⟨true,1691960423⟩,⟨true,1687821621⟩⟩,
        ⟨⟨false,164817865⟩,⟨false,165340475⟩⟩, ⟨⟨true,16623803⟩,⟨true,16558648⟩⟩,
        ⟨⟨false,1697818⟩,⟨false,1705988⟩⟩, ⟨⟨true,177869⟩,⟨true,176731⟩⟩,
        ⟨⟨false,18560⟩,⟨false,18855⟩⟩, ⟨⟨true,2109⟩,⟨true,1903⟩⟩,
        ⟨⟨false,134⟩,⟨false,330⟩⟩, ⟨⟨true,144⟩,⟨false,50⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,3036578228596⟩,⟨false,3037212369926⟩⟩, [
        ⟨⟨false,3027541712915⟩,⟨false,3028182760331⟩⟩,
        ⟨⟨true,204043902826⟩,⟨true,203804850369⟩⟩,
        ⟨⟨false,18008903336⟩,⟨false,18041083281⟩⟩, ⟨⟨true,1682590099⟩,⟨true,1678452787⟩⟩,
        ⟨⟨false,163994919⟩,⟨false,164515823⟩⟩, ⟨⟨true,16534696⟩,⟨true,16469780⟩⟩,
        ⟨⟨false,1688511⟩,⟨false,1696697⟩⟩, ⟨⟨true,176892⟩,⟨true,175708⟩⟩,
        ⟨⟨false,18436⟩,⟨false,18778⟩⟩, ⟨⟨true,2110⟩,⟨true,1860⟩⟩,
        ⟨⟨false,117⟩,⟨false,358⟩⟩, ⟨⟨true,160⟩,⟨false,82⟩⟩], [
        ⟨⟨false,3036578228596⟩,⟨false,3037212369926⟩⟩,
        ⟨⟨true,204886269426⟩,⟨true,204647137283⟩⟩,
        ⟨⟨false,18091205767⟩,⟨false,18123460018⟩⟩, ⟨⟨true,1690870355⟩,⟨true,1686718910⟩⟩,
        ⟨⟨false,164842465⟩,⟨false,165365521⟩⟩, ⟨⟨true,16623240⟩,⟨true,16558030⟩⟩,
        ⟨⟨false,1697813⟩,⟨false,1706031⟩⟩, ⟨⟨true,177885⟩,⟨true,176699⟩⟩,
        ⟨⟨false,18544⟩,⟨false,18887⟩⟩, ⟨⟨true,2125⟩,⟨true,1871⟩⟩,
        ⟨⟨false,118⟩,⟨false,362⟩⟩, ⟨⟨true,160⟩,⟨false,82⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩,
        ⟨⟨true,144⟩,⟨false,96⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,3171366745849⟩,⟨false,3172024942429⟩⟩, [
        ⟨⟨false,3162204053287⟩,⟨false,3162869462920⟩⟩,
        ⟨⟨true,198337300036⟩,⟨true,198089367048⟩⟩,
        ⟨⟨false,18260476730⟩,⟨false,18293331317⟩⟩, ⟨⟨true,1671091240⟩,⟨true,1666907215⟩⟩,
        ⟨⟨false,164537585⟩,⟨false,165061647⟩⟩, ⟨⟨true,16508386⟩,⟨true,16443235⟩⟩,
        ⟨⟨false,1689799⟩,⟨false,1698037⟩⟩, ⟨⟨true,176850⟩,⟨true,175618⟩⟩,
        ⟨⟨false,18420⟩,⟨false,18810⟩⟩, ⟨⟨true,2126⟩,⟨true,1828⟩⟩,
        ⟨⟨false,101⟩,⟨false,390⟩⟩, ⟨⟨true,176⟩,⟨false,114⟩⟩], [
        ⟨⟨false,3171366745849⟩,⟨false,3172024942429⟩⟩,
        ⟨⟨true,199173898161⟩,⟨true,198925893637⟩⟩,
        ⟨⟨false,18343051522⟩,⟨false,18375980268⟩⟩, ⟨⟨true,1679358290⟩,⟨true,1675160097⟩⟩,
        ⟨⟨false,165385787⟩,⟨false,165912003⟩⟩, ⟨⟨true,16596897⟩,⟨true,16531452⟩⟩,
        ⟨⟨false,1699101⟩,⟨false,1707374⟩⟩, ⟨⟨true,177843⟩,⟨true,176609⟩⟩,
        ⟨⟨false,18528⟩,⟨false,18919⟩⟩, ⟨⟨true,2141⟩,⟨true,1839⟩⟩,
        ⟨⟨false,102⟩,⟨false,394⟩⟩, ⟨⟨true,176⟩,⟨false,114⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩,
        ⟨⟨true,160⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,3251727154535⟩,⟨false,3252406336697⟩⟩, [
        ⟨⟨false,3242352659336⟩,⟨false,3243039351954⟩⟩,
        ⟨⟨true,192559539311⟩,⟨true,192305806354⟩⟩,
        ⟨⟨false,18682819718⟩,⟨false,18716426081⟩⟩, ⟨⟨true,1639792589⟩,⟨true,1635531604⟩⟩,
        ⟨⟨false,166887598⟩,⟨false,167419488⟩⟩, ⟨⟨true,16329740⟩,⟨true,16263784⟩⟩,
        ⟨⟨false,1703523⟩,⟨false,1711872⟩⟩, ⟨⟨true,175804⟩,⟨true,174520⟩⟩,
        ⟨⟨false,18480⟩,⟨false,18918⟩⟩, ⟨⟨true,2141⟩,⟨true,1795⟩⟩, ⟨⟨false,85⟩,⟨false,422⟩⟩,
        ⟨⟨true,192⟩,⟨false,146⟩⟩], [
        ⟨⟨false,3251727154535⟩,⟨false,3252406336697⟩⟩,
        ⟨⟨true,193380442134⟩,⟨true,193126646333⟩⟩,
        ⟨⟨false,18766573196⟩,⟨false,18800253715⟩⟩, ⟨⟨true,1647970017⟩,⟨true,1643694795⟩⟩,
        ⟨⟨false,167742694⟩,⟨false,168276752⟩⟩, ⟨⟨true,16417715⟩,⟨true,16351465⟩⟩,
        ⟨⟨false,1712868⟩,⟨false,1721252⟩⟩, ⟨⟨true,176795⟩,⟨true,175507⟩⟩,
        ⟨⟨false,18588⟩,⟨false,19028⟩⟩, ⟨⟨true,2156⟩,⟨true,1806⟩⟩, ⟨⟨false,86⟩,⟨false,426⟩⟩,
        ⟨⟨true,192⟩,⟨false,146⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩, ⟨⟨true,176⟩,⟨false,160⟩⟩,
        ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,3298235208663⟩,⟨false,3298930444614⟩⟩, [
        ⟨⟨false,3288617566688⟩,⟨false,3289320526066⟩⟩,
        ⟨⟨true,187841899772⟩,⟨true,187584338204⟩⟩,
        ⟨⟨false,19167253809⟩,⟨false,19201536942⟩⟩, ⟨⟨true,1589696105⟩,⟨true,1585338632⟩⟩,
        ⟨⟨false,172104320⟩,⟨false,172648860⟩⟩, ⟨⟨true,15782852⟩,⟨true,15715198⟩⟩,
        ⟨⟨false,1761223⟩,⟨false,1769815⟩⟩, ⟨⟨true,169699⟩,⟨true,168341⟩⟩,
        ⟨⟨false,19113⟩,⟨false,19601⟩⟩, ⟨⟨true,2094⟩,⟨true,1700⟩⟩, ⟨⟨false,70⟩,⟨false,455⟩⟩,
        ⟨⟨true,208⟩,⟨false,178⟩⟩], [
        ⟨⟨false,3298235208663⟩,⟨false,3298930444614⟩⟩,
        ⟨⟨true,188637658651⟩,⟨true,188380040229⟩⟩,
        ⟨⟨false,19253625726⟩,⟨false,19287983663⟩⟩, ⟨⟨true,1597598988⟩,⟨true,1593227095⟩⟩,
        ⟨⟨false,172988389⟩,⟨false,173535134⟩⟩, ⟨⟨true,15867751⟩,⟨true,15799798⟩⟩,
        ⟨⟨false,1770896⟩,⟨false,1779522⟩⟩, ⟨⟨true,170652⟩,⟨true,169292⟩⟩,
        ⟨⟨false,19224⟩,⟨false,19716⟩⟩, ⟨⟨true,2109⟩,⟨true,1711⟩⟩, ⟨⟨false,71⟩,⟨false,459⟩⟩,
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
    ⟨true, ⟨⟨false,3066575345346⟩,⟨false,3067873015580⟩⟩, [
        ⟨⟨false,3049304360377⟩,⟨false,3050609463482⟩⟩,
        ⟨⟨true,323267679933⟩,⟨true,322910671281⟩⟩,
        ⟨⟨false,34403411402⟩,⟨false,34466271732⟩⟩, ⟨⟨true,3696493299⟩,⟨true,3686933579⟩⟩,
        ⟨⟨false,397345383⟩,⟨false,398697572⟩⟩, ⟨⟨true,43235470⟩,⟨true,43052120⟩⟩,
        ⟨⟨false,4688360⟩,⟨false,4712582⟩⟩, ⟨⟨true,516161⟩,⟨true,512993⟩⟩,
        ⟨⟨false,56369⟩,⟨false,56806⟩⟩, ⟨⟨true,6293⟩,⟨true,6205⟩⟩,
        ⟨⟨false,664⟩,⟨false,722⟩⟩, ⟨⟨true,102⟩,⟨true,54⟩⟩], [
        ⟨⟨false,3066575345346⟩,⟨false,3067873015580⟩⟩,
        ⟨⟨true,325119250494⟩,⟨true,324761619784⟩⟩,
        ⟨⟨false,34602896570⟩,⟨false,34665985206⟩⟩, ⟨⟨true,3718151187⟩,⟨true,3708548340⟩⟩,
        ⟨⟨false,399699302⟩,⟨false,401058293⟩⟩, ⟨⟨true,43494033⟩,⟨true,43309695⟩⟩,
        ⟨⟨false,4716674⟩,⟨false,4741030⟩⟩, ⟨⟨true,519302⟩,⟨true,516118⟩⟩,
        ⟨⟨false,56717⟩,⟨false,57153⟩⟩, ⟨⟨true,6334⟩,⟨true,6244⟩⟩,
        ⟨⟨false,671⟩,⟨false,724⟩⟩, ⟨⟨true,102⟩,⟨true,54⟩⟩, ⟨⟨true,13⟩,⟨false,37⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,4680877649421⟩,⟨false,4682743734978⟩⟩, [
        ⟨⟨false,4658788938523⟩,⟨false,4660666162873⟩⟩,
        ⟨⟨true,447040671888⟩,⟨true,446523391039⟩⟩,
        ⟨⟨false,44009007315⟩,⟨false,44094117390⟩⟩, ⟨⟨true,4453761028⟩,⟨true,4441624649⟩⟩,
        ⟨⟨false,457250228⟩,⟨false,458877432⟩⟩, ⟨⟨true,48063631⟩,⟨true,47852188⟩⟩,
        ⟨⟨false,5076291⟩,⟨false,5103332⟩⟩, ⟨⟨true,548050⟩,⟨true,544574⟩⟩,
        ⟨⟨false,58941⟩,⟨false,59441⟩⟩, ⟨⟨true,6533⟩,⟨true,6395⟩⟩,
        ⟨⟨false,660⟩,⟨false,767⟩⟩, ⟨⟨true,134⟩,⟨true,38⟩⟩], [
        ⟨⟨false,4680877649421⟩,⟨false,4682743734978⟩⟩,
        ⟨⟨true,449270898092⟩,⟨true,448752867582⟩⟩,
        ⟨⟨false,44238539590⟩,⟨false,44323923477⟩⟩, ⟨⟨true,4477833270⟩,⟨true,4465647106⟩⟩,
        ⟨⟨false,459798745⟩,⟨false,461433548⟩⟩, ⟨⟨true,48338134⟩,⟨true,48125611⟩⟩,
        ⟨⟨false,5105904⟩,⟨false,5133087⟩⟩, ⟨⟨true,551299⟩,⟨true,547808⟩⟩,
        ⟨⟨false,59301⟩,⟨false,59799⟩⟩, ⟨⟨true,6574⟩,⟨true,6434⟩⟩,
        ⟨⟨false,667⟩,⟨false,769⟩⟩, ⟨⟨true,134⟩,⟨true,38⟩⟩, ⟨⟨true,29⟩,⟨false,69⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,5502998779158⟩,⟨false,5505096532189⟩⟩, [
        ⟨⟨false,5479954307287⟩,⟨false,5482064512216⟩⟩,
        ⟨⟨true,486062936110⟩,⟨true,485474747258⟩⟩,
        ⟨⟨false,45914619013⟩,⟨false,46006451267⟩⟩, ⟨⟨true,4550049960⟩,⟨true,4537396604⟩⟩,
        ⟨⟨false,462175012⟩,⟨false,463838857⟩⟩, ⟨⟨true,48324284⟩,⟨true,48110317⟩⟩,
        ⟨⟨false,5090023⟩,⟨false,5117264⟩⟩, ⟨⟨true,548826⟩,⟨true,545294⟩⟩,
        ⟨⟨false,58961⟩,⟨false,59509⟩⟩, ⟨⟨true,6565⟩,⟨true,6379⟩⟩,
        ⟨⟨false,644⟩,⟨false,799⟩⟩, ⟨⟨true,166⟩,⟨true,22⟩⟩], [
        ⟨⟨false,5502998779158⟩,⟨false,5505096532189⟩⟩,
        ⟨⟨true,488341223208⟩,⟨true,487752258079⟩⟩,
        ⟨⟨false,46146621339⟩,⟨false,46238733857⟩⟩, ⟨⟨true,4574252305⟩,⟨true,4561548536⟩⟩,
        ⟨⟨false,464730421⟩,⟨false,466401924⟩⟩, ⟨⟨true,48599165⟩,⟨true,48384111⟩⟩,
        ⟨⟨false,5119658⟩,⟨false,5147040⟩⟩, ⟨⟨true,552075⟩,⟨true,548530⟩⟩,
        ⟨⟨false,59321⟩,⟨false,59867⟩⟩, ⟨⟨true,6606⟩,⟨true,6418⟩⟩,
        ⟨⟨false,651⟩,⟨false,801⟩⟩, ⟨⟨true,166⟩,⟨true,22⟩⟩, ⟨⟨true,45⟩,⟨false,101⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,5908046679066⟩,⟨false,5910230385977⟩⟩, [
        ⟨⟨false,5884923117998⟩,⟨false,5887119478248⟩⟩,
        ⟨⟨true,493300405078⟩,⟨true,492680918745⟩⟩,
        ⟨⟨false,46071899105⟩,⟨false,46165077153⟩⟩, ⟨⟨true,4553868741⟩,⟨true,4541165626⟩⟩,
        ⟨⟨false,462270167⟩,⟨false,463935818⟩⟩, ⟨⟨true,48326851⟩,⟨true,48112784⟩⟩,
        ⟨⟨false,5090070⟩,⟨false,5117359⟩⟩, ⟨⟨true,548858⟩,⟨true,545278⟩⟩,
        ⟨⟨false,58945⟩,⟨false,59541⟩⟩, ⟨⟨true,6597⟩,⟨true,6363⟩⟩,
        ⟨⟨false,628⟩,⟨false,831⟩⟩, ⟨⟨true,198⟩,⟨true,6⟩⟩], [
        ⟨⟨false,5908046679066⟩,⟨false,5910230385977⟩⟩,
        ⟨⟨true,495580591891⟩,⟨true,494960324355⟩⟩,
        ⟨⟨false,46303949276⟩,⟨false,46397407975⟩⟩, ⟨⟨true,4578072353⟩,⟨true,4565318806⟩⟩,
        ⟨⟨false,464825609⟩,⟨false,466498917⟩⟩, ⟨⟨true,48601733⟩,⟨true,48386578⟩⟩,
        ⟨⟨false,5119705⟩,⟨false,5147135⟩⟩, ⟨⟨true,552107⟩,⟨true,548514⟩⟩,
        ⟨⟨false,59305⟩,⟨false,59899⟩⟩, ⟨⟨true,6638⟩,⟨true,6402⟩⟩,
        ⟨⟨false,635⟩,⟨false,833⟩⟩, ⟨⟨true,198⟩,⟨true,6⟩⟩, ⟨⟨true,61⟩,⟨false,133⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,6101101303700⟩,⟨false,6103327170036⟩⟩, [
        ⟨⟨false,6077956544398⟩,⟨false,6080195179816⟩⟩,
        ⟨⟨true,490976095775⟩,⟨true,490342578347⟩⟩,
        ⟨⟨false,46114002621⟩,⟨false,46207525168⟩⟩, ⟨⟨true,4552990236⟩,⟨true,4540276435⟩⟩,
        ⟨⟨false,462289950⟩,⟨false,463955979⟩⟩, ⟨⟨true,48326403⟩,⟨true,48112283⟩⟩,
        ⟨⟨false,5090062⟩,⟨false,5117399⟩⟩, ⟨⟨true,548875⟩,⟨true,545247⟩⟩,
        ⟨⟨false,58929⟩,⟨false,59573⟩⟩, ⟨⟨true,6614⟩,⟨true,6332⟩⟩,
        ⟨⟨false,612⟩,⟨false,863⟩⟩, ⟨⟨true,215⟩,⟨false,25⟩⟩], [
        ⟨⟨false,6101101303700⟩,⟨false,6103327170036⟩⟩,
        ⟨⟨true,493255839295⟩,⟨true,492621543294⟩⟩,
        ⟨⟨false,46346062776⟩,⟨false,46439865981⟩⟩, ⟨⟨true,4577193613⟩,⟨true,4564429379⟩⟩,
        ⟨⟨false,464845398⟩,⟨false,466519084⟩⟩, ⟨⟨true,48601285⟩,⟨true,48386077⟩⟩,
        ⟨⟨false,5119697⟩,⟨false,5147175⟩⟩, ⟨⟨true,552124⟩,⟨true,548483⟩⟩,
        ⟨⟨false,59289⟩,⟨false,59931⟩⟩, ⟨⟨true,6655⟩,⟨true,6371⟩⟩,
        ⟨⟨false,619⟩,⟨false,865⟩⟩, ⟨⟨true,215⟩,⟨false,25⟩⟩, ⟨⟨true,77⟩,⟨false,165⟩⟩,
        ⟨⟨true,145⟩,⟨false,95⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,6190114108016⟩,⟨false,6192368636230⟩⟩, [
        ⟨⟨false,6166886516342⟩,⟨false,6169154044145⟩⟩,
        ⟨⟨true,487221775448⟩,⟨true,486581786985⟩⟩,
        ⟨⟨false,46279093786⟩,⟨false,46373123653⟩⟩, ⟨⟨true,4545447502⟩,⟨true,4532701369⟩⟩,
        ⟨⟨false,462646498⟩,⟨false,464314682⟩⟩, ⟨⟨true,48309055⟩,⟨true,48094767⟩⟩,
        ⟨⟨false,5090906⟩,⟨false,5118298⟩⟩, ⟨⟨true,548855⟩,⟨true,545177⟩⟩,
        ⟨⟨false,58913⟩,⟨false,59605⟩⟩, ⟨⟨true,6630⟩,⟨true,6300⟩⟩,
        ⟨⟨false,596⟩,⟨false,895⟩⟩, ⟨⟨true,231⟩,⟨false,57⟩⟩], [
        ⟨⟨false,6190114108016⟩,⟨false,6192368636230⟩⟩,
        ⟨⟨true,489497734891⟩,⟨true,488856972764⟩⟩,
        ⟨⟨false,46511332905⟩,⟨false,46605643339⟩⟩, ⟨⟨true,4569642162⟩,⟨true,4556845587⟩⟩,
        ⟨⟨false,465202380⟩,⟨false,466878224⟩⟩, ⟨⟨true,48583913⟩,⟨true,48368540⟩⟩,
        ⟨⟨false,5120541⟩,⟨false,5148076⟩⟩, ⟨⟨true,552102⟩,⟨true,548413⟩⟩,
        ⟨⟨false,59273⟩,⟨false,59963⟩⟩, ⟨⟨true,6671⟩,⟨true,6339⟩⟩,
        ⟨⟨false,603⟩,⟨false,897⟩⟩, ⟨⟨true,231⟩,⟨false,57⟩⟩, ⟨⟨true,93⟩,⟨false,197⟩⟩,
        ⟨⟨true,161⟩,⟨false,127⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,6229818984779⟩,⟨false,6232090487645⟩⟩, [
        ⟨⟨false,6206485078104⟩,⟨false,6208769742787⟩⟩,
        ⟨⟨true,484344914510⟩,⟨true,483701832804⟩⟩,
        ⟨⟨false,46491050773⟩,⟨false,46585500745⟩⟩, ⟨⟨true,4529609630⟩,⟨true,4516819402⟩⟩,
        ⟨⟨false,463846286⟩,⟨false,465518718⟩⟩, ⟨⟨true,48216988⟩,⟨true,48002252⟩⟩,
        ⟨⟨false,5098041⟩,⟨false,5125515⟩⟩, ⟨⟨true,548316⟩,⟨true,544588⟩⟩,
        ⟨⟨false,58933⟩,⟨false,59673⟩⟩, ⟨⟨true,6646⟩,⟨true,6268⟩⟩,
        ⟨⟨false,580⟩,⟨false,927⟩⟩, ⟨⟨true,247⟩,⟨false,89⟩⟩], [
        ⟨⟨false,6229818984779⟩,⟨false,6232090487645⟩⟩,
        ⟨⟨true,486612930072⟩,⟨true,485969079463⟩⟩,
        ⟨⟨false,46723891689⟩,⟨false,46818622341⟩⟩, ⟨⟨true,4553758094⟩,⟨true,4540917386⟩⟩,
        ⟨⟨false,466405757⟩,⟨false,468085859⟩⟩, ⟨⟨true,48491564⟩,⟨true,48275742⟩⟩,
        ⟨⟨false,5127697⟩,⟨false,5155316⟩⟩, ⟨⟨true,551563⟩,⟨true,547822⟩⟩,
        ⟨⟨false,59293⟩,⟨false,60031⟩⟩, ⟨⟨true,6687⟩,⟨true,6307⟩⟩,
        ⟨⟨false,587⟩,⟨false,929⟩⟩, ⟨⟨true,247⟩,⟨false,89⟩⟩, ⟨⟨true,109⟩,⟨false,229⟩⟩,
        ⟨⟨true,177⟩,⟨false,159⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,6246952805336⟩,⟨false,6249233474004⟩⟩, [
        ⟨⟨false,6223526908341⟩,⟨false,6225820820646⟩⟩,
        ⟨⟨true,482583947484⟩,⟨true,481939173522⟩⟩,
        ⟨⟨false,46674301716⟩,⟨false,46769030555⟩⟩, ⟨⟨true,4510403974⟩,⟨true,4497572400⟩⟩,
        ⟨⟨false,465873548⟩,⟨false,467551538⟩⟩, ⟨⟨true,48001499⟩,⟨true,47786028⟩⟩,
        ⟨⟨false,5121086⟩,⟨false,5148691⟩⟩, ⟨⟨true,545855⟩,⟨true,542068⟩⟩,
        ⟨⟨false,59180⟩,⟨false,59968⟩⟩, ⟨⟨true,6642⟩,⟨true,6216⟩⟩,
        ⟨⟨false,564⟩,⟨false,959⟩⟩, ⟨⟨true,263⟩,⟨false,121⟩⟩], [
        ⟨⟨false,6246952805336⟩,⟨false,6249233474004⟩⟩,
        ⟨⟨true,484842321094⟩,⟨true,484196781744⟩⟩,
        ⟨⟨false,46908160356⟩,⟨false,47003170254⟩⟩, ⟨⟨true,4534444244⟩,⟨true,4521562097⟩⟩,
        ⟨⟨false,468444600⟩,⟨false,470130279⟩⟩, ⟨⟨true,48274827⟩,⟨true,48058269⟩⟩,
        ⟨⟨false,5150876⟩,⟨false,5178629⟩⟩, ⟨⟨true,549088⟩,⟨true,545286⟩⟩,
        ⟨⟨false,59540⟩,⟨false,60327⟩⟩, ⟨⟨true,6683⟩,⟨true,6255⟩⟩,
        ⟨⟨false,571⟩,⟨false,961⟩⟩, ⟨⟨true,263⟩,⟨false,121⟩⟩, ⟨⟨true,125⟩,⟨false,261⟩⟩,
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
        (hz : (⟨⟨true,697766994550⟩,⟨true,687194767360⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 2 bands d0 d1 θ :=
    enclose (p := 2) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,697766994550⟩,⟨true,687194767360⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA112) (ab := accB112)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z19B0
