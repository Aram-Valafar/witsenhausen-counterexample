import Discharge.CalEarly.P2Z50D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z50B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P2Z50D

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

private def midA : Iv := ⟨⟨false,14746973173940⟩,⟨false,14749051240012⟩⟩
private def halfA : Iv := ⟨⟨false,3797958752597⟩,⟨false,3798006434721⟩⟩
private def midB : Iv := ⟨⟨false,22556030987496⟩,⟨false,22558224652403⟩⟩
private def halfB : Iv := ⟨⟨false,4011099060955⟩,⟨false,4011166977674⟩⟩
private def midDiff : Iv := ⟨⟨true,7809173412393⟩,⟨true,7809057813554⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3889381578607⟩,⟨true,3889321758321⟩⟩,
    ⟨⟨false,129415980297⟩,⟨false,129416404223⟩⟩, ⟨⟨false,821311939⟩,⟨false,821409882⟩⟩,
    ⟨⟨true,15689411⟩,⟨true,15688393⟩⟩, ⟨⟨true,775289⟩,⟨true,775220⟩⟩,
    ⟨⟨false,14943⟩,⟨false,14949⟩⟩, ⟨⟨false,816⟩,⟨false,819⟩⟩, ⟨⟨true,10⟩,⟨true,8⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3889321665004⟩,⟨false,3889381704394⟩⟩,
    ⟨⟨false,131989656315⟩,⟨false,131990645798⟩⟩, ⟨⟨false,1174005114⟩,⟨false,1174102859⟩⟩,
    ⟨⟨true,13620240⟩,⟨true,13620114⟩⟩, ⟨⟨true,1042342⟩,⟨true,1042244⟩⟩,
    ⟨⟨false,10940⟩,⟨false,10944⟩⟩, ⟨⟨false,1350⟩,⟨false,1353⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1163536327913⟩,⟨false,1163866484930⟩⟩, [
        ⟨⟨false,1157283390564⟩,⟨false,1157617248494⟩⟩,
        ⟨⟨true,119800632224⟩,⟨true,119694695409⟩⟩,
        ⟨⟨false,12458192868⟩,⟨false,12477206558⟩⟩, ⟨⟨true,1307556755⟩,⟨true,1304670991⟩⟩,
        ⟨⟨false,137441413⟩,⟨false,137845811⟩⟩, ⟨⟨true,14615336⟩,⟨true,14561175⟩⟩,
        ⟨⟨false,1551016⟩,⟨false,1558088⟩⟩, ⟨⟨true,166972⟩,⟨true,166044⟩⟩,
        ⟨⟨false,17846⟩,⟨false,17994⟩⟩, ⟨⟨true,1968⟩,⟨true,1910⟩⟩,
        ⟨⟨false,185⟩,⟨false,235⟩⟩, ⟨⟨true,49⟩,⟨false,2⟩⟩], [
        ⟨⟨false,1163536327913⟩,⟨false,1163866484930⟩⟩,
        ⟨⟨true,120455548034⟩,⟨true,120349546944⟩⟩,
        ⟨⟨false,12527180676⟩,⟨false,12546251653⟩⟩, ⟨⟨true,1314877593⟩,⟨true,1311980100⟩⟩,
        ⟨⟨false,138219988⟩,⟨false,138626271⟩⟩, ⟨⟨true,14698966⟩,⟨true,14644536⟩⟩,
        ⟨⟨false,1559985⟩,⟨false,1567092⟩⟩, ⟨⟨true,167947⟩,⟨true,167015⟩⟩,
        ⟨⟨false,17952⟩,⟨false,18099⟩⟩, ⟨⟨true,1977⟩,⟨true,1921⟩⟩,
        ⟨⟨false,186⟩,⟨false,237⟩⟩, ⟨⟨true,49⟩,⟨false,2⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1964916944590⟩,⟨false,1965423532124⟩⟩, [
        ⟨⟨false,1956403104124⟩,⟨false,1956915520894⟩⟩,
        ⟨⟨true,179521068787⟩,⟨true,179352089101⟩⟩,
        ⟨⟨false,16966747621⟩,⟨false,16994645866⟩⟩, ⟨⟨true,1653292984⟩,⟨true,1649385591⟩⟩,
        ⟨⟨false,164086205⟩,⟨false,164598156⟩⟩, ⟨⟨true,16706544⟩,⟨true,16641560⟩⟩,
        ⟨⟨false,1714947⟩,⟨false,1723103⟩⟩, ⟨⟨true,180115⟩,⟨true,179055⟩⟩,
        ⟨⟨false,18868⟩,⟨false,19071⟩⟩, ⟨⟨true,2077⟩,⟨true,1970⟩⟩,
        ⟨⟨false,171⟩,⟨false,269⟩⟩, ⟨⟨true,81⟩,⟨false,18⟩⟩], [
        ⟨⟨false,1964916944590⟩,⟨false,1965423532124⟩⟩,
        ⟨⟨true,180348863990⟩,⟨true,180179808422⟩⟩,
        ⟨⟨false,17049097612⟩,⟨false,17077068477⟩⟩, ⟨⟨true,1661659553⟩,⟨true,1657738035⟩⟩,
        ⟨⟨false,164947002⟩,⟨false,165461131⟩⟩, ⟨⟨true,16796742⟩,⟨true,16731456⟩⟩,
        ⟨⟨false,1724439⟩,⟨false,1732633⟩⟩, ⟨⟨true,181134⟩,⟨true,180070⟩⟩,
        ⟨⟨false,18976⟩,⟨false,19177⟩⟩, ⟨⟨true,2086⟩,⟨true,1981⟩⟩,
        ⟨⟨false,172⟩,⟨false,271⟩⟩, ⟨⟨true,81⟩,⟨false,18⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2500682267717⟩,⟨false,2501273051639⟩⟩, [
        ⟨⟨false,2491589688291⟩,⟨false,2492187215371⟩⟩,
        ⟨⟨true,204007045335⟩,⟨true,203800568571⟩⟩,
        ⟨⟨false,18120829175⟩,⟨false,18152290817⟩⟩, ⟨⟨true,1709637856⟩,⟨true,1705460824⟩⟩,
        ⟨⟨false,166879179⟩,⟨false,167409858⟩⟩, ⟨⟨true,16849847⟩,⟨true,16783590⟩⟩,
        ⟨⟨false,1722281⟩,⟨false,1730552⟩⟩, ⟨⟨true,180529⟩,⟨true,179418⟩⟩,
        ⟨⟨false,18868⟩,⟨false,19119⟩⟩, ⟨⟨true,2109⟩,⟨true,1954⟩⟩,
        ⟨⟨false,155⟩,⟨false,301⟩⟩, ⟨⟨true,113⟩,⟨false,34⟩⟩], [
        ⟨⟨false,2500682267717⟩,⟨false,2501273051639⟩⟩,
        ⟨⟨true,204862966443⟩,⟨true,204656407643⟩⟩,
        ⟨⟨false,18204579756⟩,⟨false,18236117021⟩⟩, ⟨⟨true,1718075958⟩,⟨true,1713884502⟩⟩,
        ⟨⟨false,167743661⟩,⟨false,168276548⟩⟩, ⟨⟨true,16940239⟩,⟨true,16873680⟩⟩,
        ⟨⟨false,1731783⟩,⟨false,1740092⟩⟩, ⟨⟨true,181548⟩,⟨true,180433⟩⟩,
        ⟨⟨false,18976⟩,⟨false,19225⟩⟩, ⟨⟨true,2118⟩,⟨true,1965⟩⟩,
        ⟨⟨false,156⟩,⟨false,303⟩⟩, ⟨⟨true,113⟩,⟨false,34⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2848368273293⟩,⟨false,2848991994633⟩⟩, [
        ⟨⟨false,2839215719010⟩,⟨false,2839846350954⟩⟩,
        ⟨⟨true,209771142346⟩,⟨true,209542087954⟩⟩,
        ⟨⟨false,18240123116⟩,⟨false,18272527739⟩⟩, ⟨⟨true,1712417038⟩,⟨true,1708206349⟩⟩,
        ⟨⟨false,166946027⟩,⟨false,167477901⟩⟩, ⟨⟨true,16851597⟩,⟨true,16785259⟩⟩,
        ⟨⟨false,1722304⟩,⟨false,1730624⟩⟩, ⟨⟨true,180561⟩,⟨true,179402⟩⟩,
        ⟨⟨false,18852⟩,⟨false,19151⟩⟩, ⟨⟨true,2141⟩,⟨true,1938⟩⟩,
        ⟨⟨false,139⟩,⟨false,333⟩⟩, ⟨⟨true,145⟩,⟨false,50⟩⟩], [
        ⟨⟨false,2848368273293⟩,⟨false,2848991994633⟩⟩,
        ⟨⟨true,210628446327⟩,⟨true,210399306916⟩⟩,
        ⟨⟨false,18323907303⟩,⟨false,18356387792⟩⟩, ⟨⟨true,1720856000⟩,⟨true,1716630873⟩⟩,
        ⟨⟨false,167810529⟩,⟨false,168344613⟩⟩, ⟨⟨true,16941989⟩,⟨true,16875349⟩⟩,
        ⟨⟨false,1731806⟩,⟨false,1740164⟩⟩, ⟨⟨true,181580⟩,⟨true,180417⟩⟩,
        ⟨⟨false,18960⟩,⟨false,19257⟩⟩, ⟨⟨true,2150⟩,⟨true,1949⟩⟩,
        ⟨⟨false,140⟩,⟨false,335⟩⟩, ⟨⟨true,145⟩,⟨false,50⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,3067377479819⟩,⟨false,3068022780129⟩⟩, [
        ⟨⟨false,3058199078724⟩,⟨false,3058851407043⟩⟩,
        ⟨⟨true,206973506142⟩,⟨true,206730512476⟩⟩,
        ⟨⟨false,18291497371⟩,⟨false,18324293743⟩⟩, ⟨⟨true,1711339663⟩,⟨true,1707116406⟩⟩,
        ⟨⟨false,166970292⟩,⟨false,167502608⟩⟩, ⟨⟨true,16851043⟩,⟨true,16784650⟩⟩,
        ⟨⟨false,1722298⟩,⟨false,1730667⟩⟩, ⟨⟨true,180577⟩,⟨true,179370⟩⟩,
        ⟨⟨false,18836⟩,⟨false,19183⟩⟩, ⟨⟨true,2157⟩,⟨true,1906⟩⟩,
        ⟨⟨false,123⟩,⟨false,365⟩⟩, ⟨⟨true,161⟩,⟨false,82⟩⟩], [
        ⟨⟨false,3067377479819⟩,⟨false,3068022780129⟩⟩,
        ⟨⟨true,207830266595⟩,⟨true,207587191174⟩⟩,
        ⟨⟨false,18375293769⟩,⟨false,18408166070⟩⟩, ⟨⟨true,1719778339⟩,⟨true,1715540638⟩⟩,
        ⟨⟨false,167834801⟩,⟨false,168369325⟩⟩, ⟨⟨true,16941435⟩,⟨true,16874740⟩⟩,
        ⟨⟨false,1731800⟩,⟨false,1740207⟩⟩, ⟨⟨true,181596⟩,⟨true,180385⟩⟩,
        ⟨⟨false,18944⟩,⟨false,19289⟩⟩, ⟨⟨true,2166⟩,⟨true,1917⟩⟩,
        ⟨⟨false,124⟩,⟨false,367⟩⟩, ⟨⟨true,161⟩,⟨false,82⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩,
        ⟨⟨true,144⟩,⟨false,96⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,3201282717078⟩,⟨false,3201952113841⟩⟩, [
        ⟨⟨false,3191979307742⟩,⟨false,3192656038851⟩⟩,
        ⟨⟨true,201312419437⟩,⟨true,201060563989⟩⟩,
        ⟨⟨false,18540736674⟩,⟨false,18574205705⟩⟩, ⟨⟨true,1699961121⟩,⟨true,1695691412⟩⟩,
        ⟨⟨false,167506691⟩,⟨false,168042137⟩⟩, ⟨⟨true,16825062⟩,⟨true,16758438⟩⟩,
        ⟨⟨false,1723565⟩,⟨false,1731992⟩⟩, ⟨⟨true,180535⟩,⟨true,179280⟩⟩,
        ⟨⟨false,18820⟩,⟨false,19215⟩⟩, ⟨⟨true,2173⟩,⟨true,1874⟩⟩,
        ⟨⟨false,107⟩,⟨false,397⟩⟩, ⟨⟨true,177⟩,⟨false,114⟩⟩], [
        ⟨⟨false,3201282717078⟩,⟨false,3201952113841⟩⟩,
        ⟨⟨true,202163471708⟩,⟨true,201911542588⟩⟩,
        ⟨⟨false,18624802287⟩,⟨false,18658347103⟩⟩, ⟨⟨true,1708386758⟩,⟨true,1704102569⟩⟩,
        ⟨⟨false,168371845⟩,⟨false,168909506⟩⟩, ⟨⟨true,16915420⟩,⟨true,16848495⟩⟩,
        ⟨⟨false,1733070⟩,⟨false,1741532⟩⟩, ⟨⟨true,181554⟩,⟨true,180295⟩⟩,
        ⟨⟨false,18928⟩,⟨false,19321⟩⟩, ⟨⟨true,2182⟩,⟨true,1885⟩⟩,
        ⟨⟨false,108⟩,⟨false,399⟩⟩, ⟨⟨true,177⟩,⟨false,114⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩,
        ⟨⟨true,160⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,3280753830902⟩,⟨false,3281444107179⟩⟩, [
        ⟨⟨false,3271241258626⟩,⟨false,3271939164889⟩⟩,
        ⟨⟨true,195602712806⟩,⟨true,195345102393⟩⟩,
        ⟨⟨false,18957812874⟩,⟨false,18992028212⟩⟩, ⟨⟨true,1669073565⟩,⟨true,1664727505⟩⟩,
        ⟨⟨false,169824345⟩,⟨false,170367540⟩⟩, ⟨⟨true,16648985⟩,⟨true,16581565⟩⟩,
        ⟨⟨false,1737086⟩,⟨false,1745621⟩⟩, ⟨⟨true,179506⟩,⟨true,178200⟩⟩,
        ⟨⟨false,18879⟩,⟨false,19322⟩⟩, ⟨⟨true,2188⟩,⟨true,1841⟩⟩, ⟨⟨false,91⟩,⟨false,429⟩⟩,
        ⟨⟨true,193⟩,⟨false,146⟩⟩], [
        ⟨⟨false,3280753830902⟩,⟨false,3281444107179⟩⟩,
        ⟨⟨true,196438275832⟩,⟨true,196180600366⟩⟩,
        ⟨⟨false,19043040949⟩,⟨false,19077332072⟩⟩, ⟨⟨true,1677410867⟩,⟨true,1673050258⟩⟩,
        ⟨⟨false,170696288⟩,⟨false,171241717⟩⟩, ⟨⟨true,16738815⟩,⟨true,16671091⟩⟩,
        ⟨⟨false,1746631⟩,⟨false,1755204⟩⟩, ⟨⟨true,180523⟩,⟨true,179210⟩⟩,
        ⟨⟨false,18987⟩,⟨false,19429⟩⟩, ⟨⟨true,2197⟩,⟨true,1852⟩⟩, ⟨⟨false,92⟩,⟨false,431⟩⟩,
        ⟨⟨true,193⟩,⟨false,146⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩, ⟨⟨true,176⟩,⟨false,160⟩⟩,
        ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,3326536123000⟩,⟨false,3327242279794⟩⟩, [
        ⟨⟨false,3316784392299⟩,⟨false,3317498389917⟩⟩,
        ⟨⟨true,190960591506⟩,⟨true,190699202819⟩⟩,
        ⟨⟨false,19434299017⟩,⟨false,19469182796⟩⟩, ⟨⟨true,1619818493⟩,⟨true,1615377104⟩⟩,
        ⟨⟨false,174951477⟩,⟨false,175507160⟩⟩, ⟨⟨true,16111690⟩,⟨true,16042598⟩⟩,
        ⟨⟨false,1793754⟩,⟨false,1802525⟩⟩, ⟨⟨true,173512⟩,⟨true,172133⟩⟩,
        ⟨⟨false,19496⟩,⟨false,19991⟩⟩, ⟨⟨true,2141⟩,⟨true,1746⟩⟩, ⟨⟨false,76⟩,⟨false,462⟩⟩,
        ⟨⟨true,209⟩,⟨false,178⟩⟩], [
        ⟨⟨false,3326536123000⟩,⟨false,3327242279794⟩⟩,
        ⟨⟨true,191771432742⟩,⟨true,191509985081⟩⟩,
        ⟨⟨false,19522100574⟩,⟨false,19557060771⟩⟩, ⟨⟨true,1627886070⟩,⟨true,1623429946⟩⟩,
        ⟨⟨false,175851876⟩,⟨false,176409827⟩⟩, ⟨⟨true,16198498⟩,⟨true,16129096⟩⟩,
        ⟨⟨false,1803619⟩,⟨false,1812433⟩⟩, ⟨⟨true,174490⟩,⟨true,173109⟩⟩,
        ⟨⟨false,19609⟩,⟨false,20100⟩⟩, ⟨⟨true,2150⟩,⟨true,1757⟩⟩, ⟨⟨false,77⟩,⟨false,464⟩⟩,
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
    ⟨true, ⟨⟨false,3124264053162⟩,⟨false,3125593173063⟩⟩, [
        ⟨⟨false,3106667290333⟩,⟨false,3108002596404⟩⟩,
        ⟨⟨true,329357782011⟩,⟨true,329005546807⟩⟩,
        ⟨⟨false,35054975256⟩,⟨false,35116524651⟩⟩, ⟨⟨true,3766335563⟩,⟨true,3756997365⟩⟩,
        ⟨⟨false,404921560⟩,⟨false,406241663⟩⟩, ⟨⟨true,44054718⟩,⟨true,43875678⟩⟩,
        ⟨⟨false,4778332⟩,⟨false,4801994⟩⟩, ⟨⟨true,525965⟩,⟨true,522867⟩⟩,
        ⟨⟨false,57458⟩,⟨false,57884⟩⟩, ⟨⟨true,6413⟩,⟨true,6326⟩⟩,
        ⟨⟨false,678⟩,⟨false,734⟩⟩, ⟨⟨true,103⟩,⟨true,54⟩⟩], [
        ⟨⟨false,3124264053162⟩,⟨false,3125593173063⟩⟩,
        ⟨⟨true,331244477645⟩,⟨true,330891529183⟩⟩,
        ⟨⟨false,35258248981⟩,⟨false,35320032202⟩⟩, ⟨⟨true,3788405470⟩,⟨true,3779023982⟩⟩,
        ⟨⟨false,407320474⟩,⟨false,408647355⟩⟩, ⟨⟨true,44318215⟩,⟨true,44138193⟩⟩,
        ⟨⟨false,4807185⟩,⟨false,4830987⟩⟩, ⟨⟨true,529170⟩,⟨true,526051⟩⟩,
        ⟨⟨false,57811⟩,⟨false,58242⟩⟩, ⟨⟨true,6452⟩,⟨true,6365⟩⟩,
        ⟨⟨false,682⟩,⟨false,738⟩⟩, ⟨⟨true,105⟩,⟨true,54⟩⟩, ⟨⟨true,13⟩,⟨false,37⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,4760496134258⟩,⟨false,4762405281251⟩⟩, [
        ⟨⟨false,4738017053645⟩,⟨false,4739935618200⟩⟩,
        ⟨⟨true,454801271071⟩,⟨true,454292672222⟩⟩,
        ⟨⟨false,44790354971⟩,⟨false,44873501443⟩⟩, ⟨⟨true,4533698979⟩,⟨true,4521861248⟩⟩,
        ⟨⟨false,465631982⟩,⟨false,467219047⟩⟩, ⟨⟨true,48946474⟩,⟨true,48740134⟩⟩,
        ⟨⟨false,5171451⟩,⟨false,5197860⟩⟩, ⟨⟨true,558267⟩,⟨true,554871⟩⟩,
        ⟨⟨false,60064⟩,⟨false,60553⟩⟩, ⟨⟨true,6656⟩,⟨true,6517⟩⟩,
        ⟨⟨false,674⟩,⟨false,779⟩⟩, ⟨⟨true,135⟩,⟨true,38⟩⟩], [
        ⟨⟨false,4760496134258⟩,⟨false,4762405281251⟩⟩,
        ⟨⟨true,457071709303⟩,⟨true,456562246012⟩⟩,
        ⟨⟨false,45024076797⟩,⟨false,45107503460⟩⟩, ⟨⟨true,4558215280⟩,⟨true,4546327619⟩⟩,
        ⟨⟨false,468228080⟩,⟨false,469822704⟩⟩, ⟨⟨true,49226118⟩,⟨true,49018711⟩⟩,
        ⟨⟨false,5201621⟩,⟨false,5228179⟩⟩, ⟨⟨true,561580⟩,⟨true,558166⟩⟩,
        ⟨⟨false,60427⟩,⟨false,60923⟩⟩, ⟨⟨true,6696⟩,⟨true,6557⟩⟩,
        ⟨⟨false,678⟩,⟨false,783⟩⟩, ⟨⟨true,137⟩,⟨true,38⟩⟩, ⟨⟨true,29⟩,⟨false,69⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,5589451624550⟩,⟨false,5591596441851⟩⟩, [
        ⟨⟨false,5566009529256⟩,⟨false,5568164924376⟩⟩,
        ⟨⟨true,494133302442⟩,⟨true,493556332943⟩⟩,
        ⟨⟨false,46710741330⟩,⟨false,46800363610⟩⟩, ⟨⟨true,4630688426⟩,⟨true,4618351826⟩⟩,
        ⟨⟨false,470592499⟩,⟨false,472215001⟩⟩, ⟨⟨true,49208858⟩,⟨true,49000070⟩⟩,
        ⟨⟨false,5185277⟩,⟨false,5211879⟩⟩, ⟨⟨true,559046⟩,⟨true,555596⟩⟩,
        ⟨⟨false,60084⟩,⟨false,60621⟩⟩, ⟨⟨true,6688⟩,⟨true,6501⟩⟩,
        ⟨⟨false,658⟩,⟨false,811⟩⟩, ⟨⟨true,167⟩,⟨true,22⟩⟩], [
        ⟨⟨false,5589451624550⟩,⟨false,5591596441851⟩⟩,
        ⟨⟨true,496452158829⟩,⟨true,495874293778⟩⟩,
        ⟨⟨false,46946950743⟩,⟨false,47036859744⟩⟩, ⟨⟨true,4655335713⟩,⟨true,4642948559⟩⟩,
        ⟨⟨false,473195540⟩,⟨false,474825646⟩⟩, ⟨⟨true,49488880⟩,⟨true,49279023⟩⟩,
        ⟨⟨false,5215465⟩,⟨false,5242217⟩⟩, ⟨⟨true,562360⟩,⟨true,558894⟩⟩,
        ⟨⟨false,60447⟩,⟨false,60991⟩⟩, ⟨⟨true,6728⟩,⟨true,6541⟩⟩,
        ⟨⟨false,662⟩,⟨false,815⟩⟩, ⟨⟨true,169⟩,⟨true,22⟩⟩, ⟨⟨true,45⟩,⟨false,101⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,5995713969613⟩,⟨false,5997946069760⟩⟩, [
        ⟨⟨false,5972192759684⟩,⟨false,5974435609356⟩⟩,
        ⟨⟨true,501380256672⟩,⟨true,500773454003⟩⟩,
        ⟨⟨false,46868128594⟩,⟨false,46959043606⟩⟩, ⟨⟨true,4634504603⟩,⟨true,4622120014⟩⟩,
        ⟨⟨false,470687540⟩,⟨false,472311789⟩⟩, ⟨⟨true,49211419⟩,⟨true,49002531⟩⟩,
        ⟨⟨false,5185324⟩,⟨false,5211974⟩⟩, ⟨⟨true,559078⟩,⟨true,555580⟩⟩,
        ⟨⟨false,60068⟩,⟨false,60653⟩⟩, ⟨⟨true,6720⟩,⟨true,6485⟩⟩,
        ⟨⟨false,642⟩,⟨false,843⟩⟩, ⟨⟨true,199⟩,⟨true,6⟩⟩], [
        ⟨⟨false,5995713969613⟩,⟨false,5997946069760⟩⟩,
        ⟨⟨true,503701012092⟩,⟨true,503093308588⟩⟩,
        ⟨⟨false,47104385779⟩,⟨false,47195587898⟩⟩, ⟨⟨true,4659153151⟩,⟨true,4646717992⟩⟩,
        ⟨⟨false,473290614⟩,⟨false,474922470⟩⟩, ⟨⟨true,49491442⟩,⟨true,49281486⟩⟩,
        ⟨⟨false,5215512⟩,⟨false,5242312⟩⟩, ⟨⟨true,562392⟩,⟨true,558878⟩⟩,
        ⟨⟨false,60431⟩,⟨false,61023⟩⟩, ⟨⟨true,6760⟩,⟨true,6525⟩⟩,
        ⟨⟨false,646⟩,⟨false,847⟩⟩, ⟨⟨true,201⟩,⟨true,6⟩⟩, ⟨⟨true,61⟩,⟨false,133⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,6188313227886⟩,⟨false,6190587911240⟩⟩, [
        ⟨⟨false,6164770772428⟩,⟨false,6167056312124⟩⟩,
        ⟨⟨true,499052983516⟩,⟨true,498432935744⟩⟩,
        ⟨⟨false,46910345030⟩,⟨false,47001585669⟩⟩, ⟨⟨true,4633622074⟩,⟨true,4621227303⟩⟩,
        ⟨⟨false,470707453⟩,⟨false,472332068⟩⟩, ⟨⟨true,49210967⟩,⟨true,49002026⟩⟩,
        ⟨⟨false,5185316⟩,⟨false,5212014⟩⟩, ⟨⟨true,559095⟩,⟨true,555549⟩⟩,
        ⟨⟨false,60052⟩,⟨false,60685⟩⟩, ⟨⟨true,6737⟩,⟨true,6454⟩⟩,
        ⟨⟨false,626⟩,⟨false,875⟩⟩, ⟨⟨true,216⟩,⟨false,25⟩⟩], [
        ⟨⟨false,6188313227886⟩,⟨false,6190587911240⟩⟩,
        ⟨⟨true,501373293788⟩,⟨true,500752347741⟩⟩,
        ⟨⟨false,47146612263⟩,⟨false,47238140014⟩⟩, ⟨⟨true,4658270384⟩,⟨true,4645825043⟩⟩,
        ⟨⟨false,473310534⟩,⟨false,474942754⟩⟩, ⟨⟨true,49490990⟩,⟨true,49280981⟩⟩,
        ⟨⟨false,5215504⟩,⟨false,5242352⟩⟩, ⟨⟨true,562409⟩,⟨true,558847⟩⟩,
        ⟨⟨false,60415⟩,⟨false,61055⟩⟩, ⟨⟨true,6777⟩,⟨true,6494⟩⟩,
        ⟨⟨false,630⟩,⟨false,879⟩⟩, ⟨⟨true,218⟩,⟨false,25⟩⟩, ⟨⟨true,77⟩,⟨false,165⟩⟩,
        ⟨⟨true,145⟩,⟨false,95⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,6276635553162⟩,⟨false,6278938931948⟩⟩, [
        ⟨⟨false,6253010700228⟩,⟨false,6255325149682⟩⟩,
        ⟨⟨true,495322583051⟩,⟨true,494696467038⟩⟩,
        ⟨⟨false,47074599132⟩,⟨false,47166314490⟩⟩, ⟨⟨true,4626108181⟩,⟨true,4613683218⟩⟩,
        ⟨⟨false,471063070⟩,⟨false,472689711⟩⟩, ⟨⟨true,49193645⟩,⟨true,48984541⟩⟩,
        ⟨⟨false,5186159⟩,⟨false,5212912⟩⟩, ⟨⟨true,559074⟩,⟨true,555479⟩⟩,
        ⟨⟨false,60036⟩,⟨false,60717⟩⟩, ⟨⟨true,6753⟩,⟨true,6422⟩⟩,
        ⟨⟨false,610⟩,⟨false,907⟩⟩, ⟨⟨true,232⟩,⟨false,57⟩⟩], [
        ⟨⟨false,6276635553162⟩,⟨false,6278938931948⟩⟩,
        ⟨⟨true,497639124389⟩,⟨true,497012114638⟩⟩,
        ⟨⟨false,47311044835⟩,⟨false,47403047213⟩⟩, ⟨⟨true,4650747788⟩,⟨true,4638272242⟩⟩,
        ⟨⟨false,473666585⟩,⟨false,475300832⟩⟩, ⟨⟨true,49473644⟩,⟨true,49263474⟩⟩,
        ⟨⟨false,5216348⟩,⟨false,5243251⟩⟩, ⟨⟨true,562387⟩,⟨true,558777⟩⟩,
        ⟨⟨false,60399⟩,⟨false,61087⟩⟩, ⟨⟨true,6793⟩,⟨true,6462⟩⟩,
        ⟨⟨false,614⟩,⟨false,911⟩⟩, ⟨⟨true,234⟩,⟨false,57⟩⟩, ⟨⟨true,93⟩,⟨false,197⟩⟩,
        ⟨⟨true,161⟩,⟨false,127⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,6315816496642⟩,⟨false,6318136746671⟩⟩, [
        ⟨⟨false,6292086527139⟩,⟨false,6294417996722⟩⟩,
        ⟨⟨true,492480744452⟩,⟨true,491851732177⟩⟩,
        ⟨⟨false,47284189265⟩,⟨false,47376296964⟩⟩, ⟨⟨true,4610431461⟩,⟨true,4597965373⟩⟩,
        ⟨⟨false,472251830⟩,⟨false,473882429⟩⟩, ⟨⟨true,49102334⟩,⟨true,48892810⟩⟩,
        ⟨⟨false,5193239⟩,⟨false,5220074⟩⟩, ⟨⟨true,558537⟩,⟨true,554892⟩⟩,
        ⟨⟨false,60056⟩,⟨false,60785⟩⟩, ⟨⟨true,6769⟩,⟨true,6390⟩⟩,
        ⟨⟨false,594⟩,⟨false,939⟩⟩, ⟨⟨true,248⟩,⟨false,89⟩⟩], [
        ⟨⟨false,6315816496642⟩,⟨false,6318136746671⟩⟩,
        ⟨⟨true,494789423563⟩,⟨true,494159521833⟩⟩,
        ⟨⟨false,47521231175⟩,⟨false,47613626002⟩⟩, ⟨⟨true,4635025253⟩,⟨true,4622508550⟩⟩,
        ⟨⟨false,474858907⟩,⟨false,476497120⟩⟩, ⟨⟨true,49382053⟩,⟨true,49171463⟩⟩,
        ⟨⟨false,5223451⟩,⟨false,5250436⟩⟩, ⟨⟨true,561848⟩,⟨true,558190⟩⟩,
        ⟨⟨false,60419⟩,⟨false,61155⟩⟩, ⟨⟨true,6809⟩,⟨true,6430⟩⟩,
        ⟨⟨false,598⟩,⟨false,943⟩⟩, ⟨⟨true,250⟩,⟨false,89⟩⟩, ⟨⟨true,109⟩,⟨false,229⟩⟩,
        ⟨⟨true,177⟩,⟨false,159⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,6332630366936⟩,⟨false,6334959666395⟩⟩, [
        ⟨⟨false,6308809969659⟩,⟨false,6311150562006⟩⟩,
        ⟨⟨true,490751114248⟩,⟨true,490120504324⟩⟩,
        ⟨⟨false,47464340820⟩,⟨false,47556708438⟩⟩, ⟨⟨true,4591533844⟩,⟨true,4579029262⟩⟩,
        ⟨⟨false,474248340⟩,⟨false,475884111⟩⟩, ⟨⟨true,48889926⟩,⟨true,48679722⟩⟩,
        ⟨⟨false,5215973⟩,⟨false,5242933⟩⟩, ⟨⟨true,556106⟩,⟨true,552404⟩⟩,
        ⟨⟨false,60301⟩,⟨false,61080⟩⟩, ⟨⟨true,6765⟩,⟨true,6338⟩⟩,
        ⟨⟨false,578⟩,⟨false,971⟩⟩, ⟨⟨true,264⟩,⟨false,121⟩⟩], [
        ⟨⟨false,6332630366936⟩,⟨false,6334959666395⟩⟩,
        ⟨⟨true,493050306741⟩,⟨true,492418810456⟩⟩,
        ⟨⟨false,47702384942⟩,⟨false,47795040072⟩⟩, ⟨⟨true,4616020998⟩,⟨true,4603465712⟩⟩,
        ⟨⟨false,476866844⟩,⟨false,478510242⟩⟩, ⟨⟨true,49168415⟩,⟨true,48957140⟩⟩,
        ⟨⟨false,5246320⟩,⟨false,5273433⟩⟩, ⟨⟨true,559403⟩,⟨true,555688⟩⟩,
        ⟨⟨false,60666⟩,⟨false,61450⟩⟩, ⟨⟨true,6805⟩,⟨true,6378⟩⟩,
        ⟨⟨false,582⟩,⟨false,975⟩⟩, ⟨⟨true,266⟩,⟨false,121⟩⟩, ⟨⟨true,125⟩,⟨false,261⟩⟩,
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
        (hz : (⟨⟨true,31716681570⟩,⟨true,21144454380⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 2 bands d0 d1 θ :=
    enclose (p := 2) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,31716681570⟩,⟨true,21144454380⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA112) (ab := accB112)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z50B1
