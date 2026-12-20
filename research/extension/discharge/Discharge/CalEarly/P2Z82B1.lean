import Discharge.CalEarly.P2Z82D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z82B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P2Z82D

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

private def midA : Iv := ⟨⟨false,14880013318044⟩,⟨false,14882092910471⟩⟩
private def halfA : Iv := ⟨⟨false,3801020829498⟩,⟨false,3801068874311⟩⟩
private def midB : Iv := ⟨⟨false,22696488031352⟩,⟨false,22698683869804⟩⟩
private def halfB : Iv := ⟨⟨false,4015453883804⟩,⟨false,4015522085028⟩⟩
private def midDiff : Iv := ⟨⟨true,7816590959335⟩,⟨true,7816474713305⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3893223413266⟩,⟨true,3893159905037⟩⟩,
    ⟨⟨false,129443348331⟩,⟨false,129443780581⟩⟩, ⟨⟨false,827574441⟩,⟨false,827672536⟩⟩,
    ⟨⟨true,15625102⟩,⟨true,15624071⟩⟩, ⟨⟨true,779343⟩,⟨true,779275⟩⟩,
    ⟨⟨false,14835⟩,⟨false,14840⟩⟩, ⟨⟨false,822⟩,⟨false,825⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3893161583198⟩,⟨false,3893221767557⟩⟩,
    ⟨⟨false,132053243962⟩,⟨false,132054242547⟩⟩, ⟨⟨false,1180264321⟩,⟨false,1180362209⟩⟩,
    ⟨⟨true,13612941⟩,⟨true,13612800⟩⟩, ⟨⟨true,1048328⟩,⟨true,1048229⟩⟩,
    ⟨⟨false,10890⟩,⟨false,10894⟩⟩, ⟨⟨false,1363⟩,⟨false,1367⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1182044363247⟩,⟨false,1182381849792⟩⟩, [
        ⟨⟨false,1175688201676⟩,⟨false,1176029837031⟩⟩,
        ⟨⟨true,121742598209⟩,⟨true,121630658603⟩⟩,
        ⟨⟨false,12663019228⟩,⟨false,12683207377⟩⟩, ⟨⟨true,1329531038⟩,⟨true,1326463744⟩⟩,
        ⟨⟨false,139772603⟩,⟨false,140202403⟩⟩, ⟨⟨true,14869359⟩,⟨true,14811829⟩⟩,
        ⟨⟨false,1578098⟩,⟨false,1585601⟩⟩, ⟨⟨true,169966⟩,⟨true,168986⟩⟩,
        ⟨⟨false,18169⟩,⟨false,18320⟩⟩, ⟨⟨true,2002⟩,⟨true,1944⟩⟩,
        ⟨⟨false,188⟩,⟨false,239⟩⟩, ⟨⟨true,49⟩,⟨true,0⟩⟩], [
        ⟨⟨false,1182044363247⟩,⟨false,1182381849792⟩⟩,
        ⟨⟨true,122408478610⟩,⟨true,122296492200⟩⟩,
        ⟨⟨false,12733181740⟩,⟨false,12753428483⟩⟩, ⟨⟨true,1336978656⟩,⟨true,1333899155⟩⟩,
        ⟨⟨false,140564824⟩,⟨false,140996597⟩⟩, ⟨⟨true,14954484⟩,⟨true,14896669⟩⟩,
        ⟨⟨false,1587230⟩,⟨false,1594770⟩⟩, ⟨⟨true,170958⟩,⟨true,169971⟩⟩,
        ⟨⟨false,18274⟩,⟨false,18431⟩⟩, ⟨⟨true,2017⟩,⟨true,1954⟩⟩,
        ⟨⟨false,189⟩,⟨false,239⟩⟩, ⟨⟨true,49⟩,⟨true,0⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1992598157935⟩,⟨false,1993115440193⟩⟩, [
        ⟨⟨false,1983953453264⟩,⟨false,1984477232012⟩⟩,
        ⟨⟨true,182170243544⟩,⟨true,181991633358⟩⟩,
        ⟨⟨false,17226283319⟩,⟨false,17255886528⟩⟩, ⟨⟨true,1679624811⟩,⟨true,1675475483⟩⟩,
        ⟨⟨false,166758090⟩,⟨false,167301670⟩⟩, ⟨⟨true,16988427⟩,⟨true,16919463⟩⟩,
        ⟨⟨false,1744225⟩,⟨false,1752869⟩⟩, ⟨⟨true,183295⟩,⟨true,182177⟩⟩,
        ⟨⟨false,19206⟩,⟨false,19412⟩⟩, ⟨⟨true,2111⟩,⟨true,2004⟩⟩,
        ⟨⟨false,174⟩,⟨false,273⟩⟩, ⟨⟨true,81⟩,⟨false,16⟩⟩], [
        ⟨⟨false,1992598157935⟩,⟨false,1993115440193⟩⟩,
        ⟨⟨true,183011167109⟩,⟨true,182832505187⟩⟩,
        ⟨⟨false,17309980060⟩,⟨false,17339657466⟩⟩, ⟨⟨true,1688131999⟩,⟨true,1683967986⟩⟩,
        ⟨⟨false,167633640⟩,⟨false,168179501⟩⟩, ⟨⟨true,17080207⟩,⟨true,17010926⟩⟩,
        ⟨⟨false,1753888⟩,⟨false,1762571⟩⟩, ⟨⟨true,184333⟩,⟨true,183204⟩⟩,
        ⟨⟨false,19313⟩,⟨false,19526⟩⟩, ⟨⟨true,2126⟩,⟨true,2014⟩⟩,
        ⟨⟨false,175⟩,⟨false,273⟩⟩, ⟨⟨true,81⟩,⟨false,16⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2532091375015⟩,⟨false,2532694283571⟩⟩, [
        ⟨⟨false,2522863262073⟩,⟨false,2523473667752⟩⟩,
        ⟨⟨true,206840661844⟩,⟨true,206622391605⟩⟩,
        ⟨⟨false,18389511161⟩,⟨false,18422876568⟩⟩, ⟨⟨true,1736452961⟩,⟨true,1732019673⟩⟩,
        ⟨⟨false,169575559⟩,⟨false,170138815⟩⟩, ⟨⟨true,17133093⟩,⟨true,17062789⟩⟩,
        ⟨⟨false,1751629⟩,⟨false,1760390⟩⟩, ⟨⟨true,183714⟩,⟨true,182544⟩⟩,
        ⟨⟨false,19206⟩,⟨false,19460⟩⟩, ⟨⟨true,2143⟩,⟨true,1988⟩⟩,
        ⟨⟨false,158⟩,⟨false,305⟩⟩, ⟨⟨true,113⟩,⟨false,32⟩⟩], [
        ⟨⟨false,2532091375015⟩,⟨false,2532694283571⟩⟩,
        ⟨⟨true,207709948672⟩,⟨true,207491622268⟩⟩,
        ⟨⟨false,18474620964⟩,⟨false,18508063606⟩⟩, ⟨⟨true,1745032348⟩,⟨true,1740584072⟩⟩,
        ⟨⟨false,170454833⟩,⟨false,171020389⟩⟩, ⟨⟨true,17225067⟩,⟨true,17154447⟩⟩,
        ⟨⟨false,1761302⟩,⟨false,1770105⟩⟩, ⟨⟨true,184753⟩,⟨true,183571⟩⟩,
        ⟨⟨false,19313⟩,⟨false,19574⟩⟩, ⟨⟨true,2158⟩,⟨true,1998⟩⟩,
        ⟨⟨false,159⟩,⟨false,305⟩⟩, ⟨⟨true,113⟩,⟨false,32⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2880626196334⟩,⟨false,2881262635358⟩⟩, [
        ⟨⟨false,2871337836095⟩,⟨false,2871981959218⟩⟩,
        ⟨⟨true,212626345829⟩,⟨true,212384232040⟩⟩,
        ⟨⟨false,18509308681⟩,⟨false,18543660432⟩⟩, ⟨⟨true,1739246602⟩,⟨true,1734778253⟩⟩,
        ⟨⟨false,169642755⟩,⟨false,170207251⟩⟩, ⟨⟨true,17134853⟩,⟨true,17064470⟩⟩,
        ⟨⟨false,1751652⟩,⟨false,1760463⟩⟩, ⟨⟨true,183746⟩,⟨true,182528⟩⟩,
        ⟨⟨false,19190⟩,⟨false,19492⟩⟩, ⟨⟨true,2175⟩,⟨true,1972⟩⟩,
        ⟨⟨false,142⟩,⟨false,337⟩⟩, ⟨⟨true,145⟩,⟨false,48⟩⟩], [
        ⟨⟨false,2880626196334⟩,⟨false,2881262635358⟩⟩,
        ⟨⟨true,213497022319⟩,⟨true,213254849559⟩⟩,
        ⟨⟨false,18594452276⟩,⟨false,18628881504⟩⟩, ⟨⟨true,1747826852⟩,⟨true,1743343505⟩⟩,
        ⟨⟨false,170522049⟩,⟨false,171088848⟩⟩, ⟨⟨true,17226828⟩,⟨true,17156128⟩⟩,
        ⟨⟨false,1761325⟩,⟨false,1770178⟩⟩, ⟨⟨true,184785⟩,⟨true,183555⟩⟩,
        ⟨⟨false,19297⟩,⟨false,19606⟩⟩, ⟨⟨true,2190⟩,⟨true,1982⟩⟩,
        ⟨⟨false,143⟩,⟨false,337⟩⟩, ⟨⟨true,145⟩,⟨false,48⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,3099174821532⟩,⟨false,3099833123995⟩⟩, [
        ⟨⟨false,3089860701029⟩,⟨false,3090526814172⟩⟩,
        ⟨⟨true,209837999094⟩,⟨true,209581225010⟩⟩,
        ⟨⟨false,18560492002⟩,⟨false,18595252878⟩⟩, ⟨⟨true,1738173515⟩,⟨true,1733692127⟩⟩,
        ⟨⟨false,169666920⟩,⟨false,170231869⟩⟩, ⟨⟨true,17134301⟩,⟨true,17063862⟩⟩,
        ⟨⟨false,1751646⟩,⟨false,1760506⟩⟩, ⟨⟨true,183762⟩,⟨true,182496⟩⟩,
        ⟨⟨false,19174⟩,⟨false,19524⟩⟩, ⟨⟨true,2191⟩,⟨true,1940⟩⟩,
        ⟨⟨false,126⟩,⟨false,369⟩⟩, ⟨⟨true,161⟩,⟨false,80⟩⟩], [
        ⟨⟨false,3099174821532⟩,⟨false,3099833123995⟩⟩,
        ⟨⟨true,210708134047⟩,⟨true,210451304327⟩⟩,
        ⟨⟨false,18645647760⟩,⟨false,18680486179⟩⟩, ⟨⟨true,1746753477⟩,⟨true,1742257090⟩⟩,
        ⟨⟨false,170546221⟩,⟨false,171113474⟩⟩, ⟨⟨true,17226276⟩,⟨true,17155520⟩⟩,
        ⟨⟨false,1761319⟩,⟨false,1770221⟩⟩, ⟨⟨true,184801⟩,⟨true,183523⟩⟩,
        ⟨⟨false,19281⟩,⟨false,19638⟩⟩, ⟨⟨true,2206⟩,⟨true,1950⟩⟩,
        ⟨⟨false,127⟩,⟨false,369⟩⟩, ⟨⟨true,161⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩,
        ⟨⟨true,144⟩,⟨false,96⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,3232186309305⟩,⟨false,3232868789641⟩⟩, [
        ⟨⟨false,3222748040320⟩,⟨false,3223438654774⟩⟩,
        ⟨⟨true,204215782195⟩,⟨true,203949752537⟩⟩,
        ⟨⟨false,18807978759⟩,⟨false,18843446062⟩⟩, ⟨⟨true,1726876442⟩,⟨true,1722346456⟩⟩,
        ⟨⟨false,170199427⟩,⟨false,170767639⟩⟩, ⟨⟨true,17108513⟩,⟨true,17037833⟩⟩,
        ⟨⟨false,1752903⟩,⟨false,1761823⟩⟩, ⟨⟨true,183721⟩,⟨true,182406⟩⟩,
        ⟨⟨false,19158⟩,⟨false,19556⟩⟩, ⟨⟨true,2207⟩,⟨true,1908⟩⟩,
        ⟨⟨false,110⟩,⟨false,401⟩⟩, ⟨⟨true,177⟩,⟨false,112⟩⟩], [
        ⟨⟨false,3232186309305⟩,⟨false,3232868789641⟩⟩,
        ⟨⟨true,205080249021⟩,⟨true,204814172148⟩⟩,
        ⟨⟨false,18893401820⟩,⟨false,18928946518⟩⟩, ⟨⟨true,1735443461⟩,⟨true,1730898437⟩⟩,
        ⟨⟨false,171079370⟩,⟨false,171649887⟩⟩, ⟨⟨true,17200453⟩,⟨true,17129456⟩⟩,
        ⟨⟨false,1762577⟩,⟨false,1771541⟩⟩, ⟨⟨true,184760⟩,⟨true,183433⟩⟩,
        ⟨⟨false,19265⟩,⟨false,19670⟩⟩, ⟨⟨true,2222⟩,⟨true,1918⟩⟩,
        ⟨⟨false,111⟩,⟨false,401⟩⟩, ⟨⟨true,177⟩,⟨false,112⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩,
        ⟨⟨true,160⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,3310761593839⟩,⟨false,3311464886628⟩⟩, [
        ⟨⟨false,3301116495691⟩,⟨false,3301828233993⟩⟩,
        ⟨⟨true,198570384321⟩,⟨true,198298398398⟩⟩,
        ⟨⟨false,19220362944⟩,⟨false,19256606874⟩⟩, ⟨⟨true,1696335702⟩,⟨true,1691725999⟩⟩,
        ⟨⟨false,172491131⟩,⟨false,173067415⟩⟩, ⟨⟨true,16934399⟩,⟨true,16862896⟩⟩,
        ⟨⟨false,1766273⟩,⟨false,1775301⟩⟩, ⟨⟨true,182703⟩,⟨true,181337⟩⟩,
        ⟨⟨false,19217⟩,⟨false,19663⟩⟩, ⟨⟨true,2222⟩,⟨true,1875⟩⟩, ⟨⟨false,94⟩,⟨false,433⟩⟩,
        ⟨⟨true,193⟩,⟨false,144⟩⟩], [
        ⟨⟨false,3310761593839⟩,⟨false,3311464886628⟩⟩,
        ⟨⟨true,199419534437⟩,⟨true,199147510472⟩⟩,
        ⟨⟨false,19306935550⟩,⟨false,19343256883⟩⟩, ⟨⟨true,1704815358⟩,⟨true,1700190558⟩⟩,
        ⟨⟨false,173377793⟩,⟨false,173956397⟩⟩, ⟨⟨true,17025818⟩,⟨true,16953992⟩⟩,
        ⟨⟨false,1775987⟩,⟨false,1785063⟩⟩, ⟨⟨true,183740⟩,⟨true,182357⟩⟩,
        ⟨⟨false,19324⟩,⟨false,19777⟩⟩, ⟨⟨true,2237⟩,⟨true,1885⟩⟩, ⟨⟨false,95⟩,⟨false,433⟩⟩,
        ⟨⟨true,193⟩,⟨false,144⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩, ⟨⟨true,176⟩,⟨false,160⟩⟩,
        ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,3355816123687⟩,⟨false,3356535155881⟩⟩, [
        ⟨⟨false,3345935602479⟩,⟨false,3346663302936⟩⟩,
        ⟨⟨true,194001567077⟩,⟨true,193725709147⟩⟩,
        ⟨⟨false,19689375838⟩,⟨false,19726309018⟩⟩, ⟨⟨true,1647847756⟩,⟨true,1643139367⟩⟩,
        ⟨⟨false,177538992⟩,⟨false,178128236⟩⟩, ⟨⟨true,16405345⟩,⟨true,16332115⟩⟩,
        ⟨⟨false,1822076⟩,⟨false,1831352⟩⟩, ⟨⟨true,176800⟩,⟨true,175360⟩⟩,
        ⟨⟨false,19828⟩,⟨false,20323⟩⟩, ⟨⟨true,2177⟩,⟨true,1781⟩⟩, ⟨⟨false,79⟩,⟨false,466⟩⟩,
        ⟨⟨true,209⟩,⟨false,176⟩⟩], [
        ⟨⟨false,3355816123687⟩,⟨false,3356535155881⟩⟩,
        ⟨⟨true,194826378792⟩,⟨true,194550489630⟩⟩,
        ⟨⟨false,19778482301⟩,⟨false,19815493517⟩⟩, ⟨⟨true,1656061801⟩,⟨true,1651338134⟩⟩,
        ⟨⟨false,178453682⟩,⟨false,179045279⟩⟩, ⟨⟨true,16493788⟩,⟨true,16420227⟩⟩,
        ⟨⟨false,1832110⟩,⟨false,1841432⟩⟩, ⟨⟨true,177803⟩,⟨true,176348⟩⟩,
        ⟨⟨false,19937⟩,⟨false,20441⟩⟩, ⟨⟨true,2191⟩,⟨true,1790⟩⟩, ⟨⟨false,80⟩,⟨false,466⟩⟩,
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
    ⟨true, ⟨⟨false,3184187836126⟩,⟨false,3185552776878⟩⟩, [
        ⟨⟨false,3166233319593⟩,⟨false,3167604521329⟩⟩,
        ⟨⟨true,335864929746⟩,⟨true,335503980628⟩⟩,
        ⟨⟨false,35767473038⟩,⟨false,35830531206⟩⟩, ⟨⟨true,3845061778⟩,⟨true,3835493299⟩⟩,
        ⟨⟨false,413609413⟩,⟨false,414962446⟩⟩, ⟨⟨true,45025038⟩,⟨true,44841472⟩⟩,
        ⟨⟨false,4886138⟩,⟨false,4910412⟩⟩, ⟨⟨true,538128⟩,⟨true,534946⟩⟩,
        ⟨⟨false,58814⟩,⟨false,59257⟩⟩, ⟨⟨true,6569⟩,⟨true,6480⟩⟩,
        ⟨⟨false,696⟩,⟨false,751⟩⟩, ⟨⟨true,105⟩,⟨true,56⟩⟩], [
        ⟨⟨false,3184187836126⟩,⟨false,3185552776878⟩⟩,
        ⟨⟨true,337791064168⟩,⟨true,337429377767⟩⟩,
        ⟨⟨false,35975109264⟩,⟨false,36038407651⟩⟩, ⟨⟨true,3867617799⟩,⟨true,3858004895⟩⟩,
        ⟨⟨false,416062466⟩,⟨false,417422450⟩⟩, ⟨⟨true,45294624⟩,⟨true,45110052⟩⟩,
        ⟨⟨false,4915681⟩,⟨false,4940090⟩⟩, ⟨⟨true,541407⟩,⟨true,538212⟩⟩,
        ⟨⟨false,59177⟩,⟨false,59621⟩⟩, ⟨⟨true,6608⟩,⟨true,6519⟩⟩,
        ⟨⟨false,699⟩,⟨false,758⟩⟩, ⟨⟨true,105⟩,⟨true,56⟩⟩, ⟨⟨true,13⟩,⟨false,37⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,4843082755569⟩,⟨false,4845040917392⟩⟩, [
        ⟨⟨false,4820171868377⟩,⟨false,4822139558169⟩⟩,
        ⟨⟨true,463129331364⟩,⟨true,462609014085⟩⟩,
        ⟨⟨false,45650467309⟩,⟨false,45735533204⟩⟩, ⟨⟨true,4624560970⟩,⟨true,4612444898⟩⟩,
        ⟨⟨false,475317461⟩,⟨false,476942675⟩⟩, ⟨⟨true,50000275⟩,⟨true,49788859⟩⟩,
        ⟨⟨false,5286196⟩,⟨false,5313274⟩⟩, ⟨⟨true,571020⟩,⟨true,567535⟩⟩,
        ⟨⟨false,61472⟩,⟨false,61980⟩⟩, ⟨⟨true,6816⟩,⟨true,6676⟩⟩,
        ⟨⟨false,693⟩,⟨false,796⟩⟩, ⟨⟨true,137⟩,⟨true,40⟩⟩], [
        ⟨⟨false,4843082755569⟩,⟨false,4845040917392⟩⟩,
        ⟨⟨true,465445276873⟩,⟨true,464924066713⟩⟩,
        ⟨⟨false,45889052130⟩,⟨false,45974405598⟩⟩, ⟨⟨true,4649605132⟩,⟨true,4637437851⟩⟩,
        ⟨⟨false,477971171⟩,⟨false,479604150⟩⟩, ⟨⟨true,50286302⟩,⟨true,50073793⟩⟩,
        ⟨⟨false,5317079⟩,⟨false,5344301⟩⟩, ⟨⟨true,574409⟩,⟨true,570911⟩⟩,
        ⟨⟨false,61844⟩,⟨false,62351⟩⟩, ⟨⟨true,6856⟩,⟨true,6716⟩⟩,
        ⟨⟨false,696⟩,⟨false,803⟩⟩, ⟨⟨true,137⟩,⟨true,40⟩⟩, ⟨⟨true,29⟩,⟨false,69⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,5679064846842⟩,⟨false,5681263168702⟩⟩, [
        ⟨⟨false,5655181215824⟩,⟨false,5657390235105⟩⟩,
        ⟨⟨true,502827594068⟩,⟨true,502237989024⟩⟩,
        ⟨⟨false,47590245018⟩,⟨false,47681873421⟩⟩, ⟨⟨true,4722604559⟩,⟨true,4709982762⟩⟩,
        ⟨⟨false,480335396⟩,⟨false,481996545⟩⟩, ⟨⟨true,50265880⟩,⟨true,50051985⟩⟩,
        ⟨⟨false,5300202⟩,⟨false,5327473⟩⟩, ⟨⟨true,571811⟩,⟨true,568270⟩⟩,
        ⟨⟨false,61492⟩,⟨false,62048⟩⟩, ⟨⟨true,6848⟩,⟨true,6660⟩⟩,
        ⟨⟨false,677⟩,⟨false,828⟩⟩, ⟨⟨true,169⟩,⟨true,24⟩⟩], [
        ⟨⟨false,5679064846842⟩,⟨false,5681263168702⟩⟩,
        ⟨⟨true,505192483804⟩,⟨true,504601954140⟩⟩,
        ⟨⟨false,47831346231⟩,⟨false,47923268840⟩⟩, ⟨⟨true,4747781314⟩,⟨true,4735107679⟩⟩,
        ⟨⟨false,482996137⟩,⟨false,484665105⟩⟩, ⟨⟨true,50552296⟩,⟨true,50337300⟩⟩,
        ⟨⟨false,5331105⟩,⟨false,5358519⟩⟩, ⟨⟨true,575200⟩,⟨true,571649⟩⟩,
        ⟨⟨false,61864⟩,⟨false,62419⟩⟩, ⟨⟨true,6888⟩,⟨true,6700⟩⟩,
        ⟨⟨false,680⟩,⟨false,835⟩⟩, ⟨⟨true,169⟩,⟨true,24⟩⟩, ⟨⟨true,45⟩,⟨false,101⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,6086569789807⟩,⟨false,6088856824757⟩⟩, [
        ⟨⟨false,6062606601977⟩,⟨false,6064904506937⟩⟩,
        ⟨⟨true,510107577024⟩,⟨true,509487921385⟩⟩,
        ⟨⟨false,47748510580⟩,⟨false,47841441747⟩⟩, ⟨⟨true,4726445443⟩,⟨true,4713775254⟩⟩,
        ⟨⟨false,480431125⟩,⟨false,482094039⟩⟩, ⟨⟨true,50268462⟩,⟨true,50054467⟩⟩,
        ⟨⟨false,5300249⟩,⟨false,5327568⟩⟩, ⟨⟨true,571843⟩,⟨true,568254⟩⟩,
        ⟨⟨false,61476⟩,⟨false,62080⟩⟩, ⟨⟨true,6880⟩,⟨true,6644⟩⟩,
        ⟨⟨false,661⟩,⟨false,860⟩⟩, ⟨⟨true,201⟩,⟨true,8⟩⟩], [
        ⟨⟨false,6086569789807⟩,⟨false,6088856824757⟩⟩,
        ⟨⟨true,512474378074⟩,⟨true,511853792483⟩⟩,
        ⟨⟨false,47989659909⟩,⟨false,48082885674⟩⟩, ⟨⟨true,4751623468⟩,⟨true,4738901429⟩⟩,
        ⟨⟨false,483091898⟩,⟨false,484762633⟩⟩, ⟨⟨true,50554879⟩,⟨true,50339782⟩⟩,
        ⟨⟨false,5331152⟩,⟨false,5358614⟩⟩, ⟨⟨true,575232⟩,⟨true,571633⟩⟩,
        ⟨⟨false,61848⟩,⟨false,62451⟩⟩, ⟨⟨true,6920⟩,⟨true,6684⟩⟩,
        ⟨⟨false,664⟩,⟨false,867⟩⟩, ⟨⟨true,201⟩,⟨true,8⟩⟩, ⟨⟨true,61⟩,⟨false,133⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,6278706428956⟩,⟨false,6281036503124⟩⟩, [
        ⟨⟨false,6254722071245⟩,⟨false,6257063122329⟩⟩,
        ⟨⟨true,507788299144⟩,⟨true,507155386525⟩⟩,
        ⟨⟨false,47790575815⟩,⟨false,47883832258⟩⟩, ⟨⟨true,4725566054⟩,⟨true,4712885702⟩⟩,
        ⟨⟨false,480450972⟩,⟨false,482114244⟩⟩, ⟨⟨true,50268012⟩,⟨true,50053964⟩⟩,
        ⟨⟨false,5300241⟩,⟨false,5327608⟩⟩, ⟨⟨true,571860⟩,⟨true,568223⟩⟩,
        ⟨⟨false,61460⟩,⟨false,62112⟩⟩, ⟨⟨true,6897⟩,⟨true,6613⟩⟩,
        ⟨⟨false,645⟩,⟨false,892⟩⟩, ⟨⟨true,218⟩,⟨false,23⟩⟩], [
        ⟨⟨false,6278706428956⟩,⟨false,6281036503124⟩⟩,
        ⟨⟨true,510154656632⟩,⟨true,509520816603⟩⟩,
        ⟨⟨false,48031735155⟩,⟨false,48125286204⟩⟩, ⟨⟨true,4750743843⟩,⟨true,4738011639⟩⟩,
        ⟨⟨false,483111749⟩,⟨false,484782848⟩⟩, ⟨⟨true,50554429⟩,⟨true,50339278⟩⟩,
        ⟨⟨false,5331144⟩,⟨false,5358654⟩⟩, ⟨⟨true,575249⟩,⟨true,571602⟩⟩,
        ⟨⟨false,61832⟩,⟨false,62483⟩⟩, ⟨⟨true,6937⟩,⟨true,6653⟩⟩,
        ⟨⟨false,648⟩,⟨false,899⟩⟩, ⟨⟨true,218⟩,⟨false,23⟩⟩, ⟨⟨true,77⟩,⟨false,165⟩⟩,
        ⟨⟨true,145⟩,⟨false,95⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,6366330618514⟩,⟨false,6368689455747⟩⟩, [
        ⟨⟨false,6342264500697⟩,⟨false,6344634528174⟩⟩,
        ⟨⟨true,504087118441⟩,⟨true,503448171419⟩⟩,
        ⟨⟨false,47953557926⟩,⟨false,48047286909⟩⟩, ⟨⟨true,4718109426⟩,⟨true,4705399046⟩⟩,
        ⟨⟨false,480803937⟩,⟨false,482469224⟩⟩, ⟨⟨true,50250814⟩,⟨true,50036607⟩⟩,
        ⟨⟨false,5301080⟩,⟨false,5328499⟩⟩, ⟨⟨true,571840⟩,⟨true,568153⟩⟩,
        ⟨⟨false,61444⟩,⟨false,62144⟩⟩, ⟨⟨true,6913⟩,⟨true,6581⟩⟩,
        ⟨⟨false,629⟩,⟨false,924⟩⟩, ⟨⟨true,234⟩,⟨false,55⟩⟩], [
        ⟨⟨false,6366330618514⟩,⟨false,6368689455747⟩⟩,
        ⟨⟨true,506449735699⟩,⟨true,505809865773⟩⟩,
        ⟨⟨false,48194894405⟩,⟨false,48288917905⟩⟩, ⟨⟨true,4743278578⟩,⟨true,4730516327⟩⟩,
        ⟨⟨false,483465147⟩,⟨false,485138257⟩⟩, ⟨⟨true,50537211⟩,⟨true,50321897⟩⟩,
        ⟨⟨false,5331984⟩,⟨false,5359546⟩⟩, ⟨⟨true,575229⟩,⟨true,571532⟩⟩,
        ⟨⟨false,61816⟩,⟨false,62515⟩⟩, ⟨⟨true,6953⟩,⟨true,6621⟩⟩,
        ⟨⟨false,632⟩,⟨false,931⟩⟩, ⟨⟨true,234⟩,⟨false,55⟩⟩, ⟨⟨true,93⟩,⟨false,197⟩⟩,
        ⟨⟨true,161⟩,⟨false,127⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,6404984677495⟩,⟨false,6407360306946⟩⟩, [
        ⟨⟨false,6380814799204⟩,⟨false,6383201766166⟩⟩,
        ⟨⟨true,501282727881⟩,⟨true,500640915821⟩⟩,
        ⟨⟨false,48160443235⟩,⟨false,48254560415⟩⟩, ⟨⟨true,4702630676⟩,⟨true,4689879576⟩⟩,
        ⟨⟨false,481978021⟩,⟨false,483647233⟩⟩, ⟨⟨true,50160603⟩,⟨true,49945982⟩⟩,
        ⟨⟨false,5308079⟩,⟨false,5335579⟩⟩, ⟨⟨true,571309⟩,⟨true,567571⟩⟩,
        ⟨⟨false,61463⟩,⟨false,62211⟩⟩, ⟨⟨true,6929⟩,⟨true,6549⟩⟩,
        ⟨⟨false,613⟩,⟨false,956⟩⟩, ⟨⟨true,250⟩,⟨false,87⟩⟩], [
        ⟨⟨false,6404984677495⟩,⟨false,6407360306946⟩⟩,
        ⟨⟨true,503637582155⟩,⟨true,502994851433⟩⟩,
        ⟨⟨false,48402368559⟩,⟨false,48496780374⟩⟩, ⟨⟨true,4727754571⟩,⟨true,4714951562⟩⟩,
        ⟨⟨false,484642755⟩,⟨false,486319792⟩⟩, ⟨⟨true,50446723⟩,⟨true,50230994⟩⟩,
        ⟨⟨false,5339005⟩,⟨false,5366646⟩⟩, ⟨⟨true,574698⟩,⟨true,570949⟩⟩,
        ⟨⟨false,61835⟩,⟨false,62583⟩⟩, ⟨⟨true,6969⟩,⟨true,6589⟩⟩,
        ⟨⟨false,616⟩,⟨false,963⟩⟩, ⟨⟨true,250⟩,⟨false,87⟩⟩, ⟨⟨true,109⟩,⟨false,229⟩⟩,
        ⟨⟨true,177⟩,⟨false,159⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,6421478577503⟩,⟨false,6423863155086⟩⟩, [
        ⟨⟨false,6397219926544⟩,⟨false,6399615913666⟩⟩,
        ⟨⟨true,499585391468⟩,⟨true,498942004068⟩⟩,
        ⟨⟨false,48337296830⟩,⟨false,48431669640⟩⟩, ⟨⟨true,4684072136⟩,⟨true,4671283139⟩⟩,
        ⟨⟨false,483939441⟩,⟨false,485613748⟩⟩, ⟨⟨true,49951850⟩,⟨true,49736557⟩⟩,
        ⟨⟨false,5330432⟩,⟨false,5358055⟩⟩, ⟨⟨true,568922⟩,⟨true,565123⟩⟩,
        ⟨⟨false,61700⟩,⟨false,62498⟩⟩, ⟨⟨true,6925⟩,⟨true,6497⟩⟩,
        ⟨⟨false,597⟩,⟨false,988⟩⟩, ⟨⟨true,266⟩,⟨false,119⟩⟩], [
        ⟨⟨false,6421478577503⟩,⟨false,6423863155086⟩⟩,
        ⟨⟨true,501930929298⟩,⟨true,501286626273⟩⟩,
        ⟨⟨false,48580206754⟩,⟨false,48674874580⟩⟩, ⟨⟨true,4709091230⟩,⟨true,4696250236⟩⟩,
        ⟨⟨false,486615406⟩,⟨false,488297553⟩⟩, ⟨⟨true,50236758⟩,⟨true,50020354⟩⟩,
        ⟨⟨false,5361490⟩,⟨false,5389253⟩⟩, ⟨⟨true,572294⟩,⟨true,568487⟩⟩,
        ⟨⟨false,62074⟩,⟨false,62873⟩⟩, ⟨⟨true,6965⟩,⟨true,6537⟩⟩,
        ⟨⟨false,600⟩,⟨false,995⟩⟩, ⟨⟨true,266⟩,⟨false,119⟩⟩, ⟨⟨true,125⟩,⟨false,261⟩⟩,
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
        (hz : (⟨⟨false,644905858600⟩,⟨false,655478085790⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 2 bands d0 d1 θ :=
    enclose (p := 2) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,644905858600⟩,⟨false,655478085790⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA112) (ab := accB112)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z82B1
