import Discharge.CalEarly.P2Z4D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z4B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P2Z4D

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

private def midA : Iv := ⟨⟨false,14553835772371⟩,⟨false,14555916245170⟩⟩
private def halfA : Iv := ⟨⟨false,3793553503559⟩,⟨false,3793601757990⟩⟩
private def midB : Iv := ⟨⟨false,22352195013607⟩,⟨false,22354392107152⟩⟩
private def halfB : Iv := ⟨⟨false,4004805737671⟩,⟨false,4004874103997⟩⟩
private def midDiff : Iv := ⟨⟨true,7798475861984⟩,⟨true,7798359241234⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3883839083927⟩,⟨true,3883779714083⟩⟩,
    ⟨⟨false,129377226046⟩,⟨false,129377663118⟩⟩, ⟨⟨false,812192765⟩,⟨false,812290950⟩⟩,
    ⟨⟨true,15784467⟩,⟨true,15783427⟩⟩, ⟨⟨true,769384⟩,⟨true,769315⟩⟩,
    ⟨⟨false,15102⟩,⟨false,15109⟩⟩, ⟨⟨false,808⟩,⟨false,812⟩⟩, ⟨⟨true,10⟩,⟨true,8⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3883776147703⟩,⟨false,3883842682870⟩⟩,
    ⟨⟨false,131898367710⟩,⟨false,131899371558⟩⟩, ⟨⟨false,1164926854⟩,⟨false,1165024825⟩⟩,
    ⟨⟨true,13632462⟩,⟨true,13632312⟩⟩, ⟨⟨true,1033757⟩,⟨true,1033657⟩⟩,
    ⟨⟨false,11011⟩,⟨false,11016⟩⟩, ⟨⟨false,1330⟩,⟨false,1334⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1137247935316⟩,⟨false,1137568883566⟩⟩, [
        ⟨⟨false,1131147478106⟩,⟨false,1131472017520⟩⟩,
        ⟨⟨true,116986366676⟩,⟨true,116883627693⟩⟩,
        ⟨⟨false,12154538313⟩,⟨false,12172961212⟩⟩, ⟨⟨true,1274523263⟩,⟨true,1271729185⟩⟩,
        ⟨⟨false,133852698⟩,⟨false,134243988⟩⟩, ⟨⟨true,14220988⟩,⟨true,14168619⟩⟩,
        ⟨⟨false,1507907⟩,⟨false,1514743⟩⟩, ⟨⟨true,162192⟩,⟨true,161291⟩⟩,
        ⟨⟨false,17322⟩,⟨false,17464⟩⟩, ⟨⟨true,1908⟩,⟨true,1850⟩⟩,
        ⟨⟨false,179⟩,⟨false,228⟩⟩, ⟨⟨true,47⟩,⟨false,2⟩⟩], [
        ⟨⟨false,1137247935316⟩,⟨false,1137568883566⟩⟩,
        ⟨⟨true,117624738229⟩,⟨true,117521937296⟩⟩,
        ⟨⟨false,12221723998⟩,⟨false,12240202331⟩⟩, ⟨⟨true,1281646595⟩,⟨true,1278841161⟩⟩,
        ⟨⟨false,134609626⟩,⟨false,135002741⟩⟩, ⟨⟨true,14302228⟩,⟨true,14249592⟩⟩,
        ⟨⟨false,1516607⟩,⟨false,1523482⟩⟩, ⟨⟨true,163135⟩,⟨true,162233⟩⟩,
        ⟨⟨false,17424⟩,⟨false,17567⟩⟩, ⟨⟨true,1921⟩,⟨true,1861⟩⟩,
        ⟨⟨false,179⟩,⟨false,228⟩⟩, ⟨⟨true,47⟩,⟨false,2⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1925530083201⟩,⟨false,1926023258215⟩⟩, [
        ⟨⟨false,1917211161144⟩,⟨false,1917710005442⟩⟩,
        ⟨⟨true,175657431656⟩,⟨true,175493210733⟩⟩,
        ⟨⟨false,16578520732⟩,⟨false,16605601681⟩⟩, ⟨⟨true,1613365582⟩,⟨true,1609576678⟩⟩,
        ⟨⟨false,159936521⟩,⟨false,160432465⟩⟩, ⟨⟨true,16265803⟩,⟨true,16202910⟩⟩,
        ⟨⟨false,1668030⟩,⟨false,1675919⟩⟩, ⟨⟨true,175018⟩,⟨true,173988⟩⟩,
        ⟨⟨false,18314⟩,⟨false,18514⟩⟩, ⟨⟨true,2014⟩,⟨true,1907⟩⟩,
        ⟨⟨false,165⟩,⟨false,262⟩⟩, ⟨⟨true,79⟩,⟨false,18⟩⟩], [
        ⟨⟨false,1925530083201⟩,⟨false,1926023258215⟩⟩,
        ⟨⟨true,176465236373⟩,⟨true,176300942279⟩⟩,
        ⟨⟨false,16658787117⟩,⟨false,16685938422⟩⟩, ⟨⟨true,1621511452⟩,⟨true,1617708856⟩⟩,
        ⟨⟨false,160773761⟩,⟨false,161271811⟩⟩, ⟨⟨true,16353450⟩,⟨true,16290261⟩⟩,
        ⟨⟨false,1677240⟩,⟨false,1685172⟩⟩, ⟨⟨true,176003⟩,⟨true,174971⟩⟩,
        ⟨⟨false,18422⟩,⟨false,18619⟩⟩, ⟨⟨true,2029⟩,⟨true,1919⟩⟩,
        ⟨⟨false,165⟩,⟨false,262⟩⟩, ⟨⟨true,79⟩,⟨false,18⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2455944109939⟩,⟨false,2456519678416⟩⟩, [
        ⟨⟨false,2447054388897⟩,⟨false,2447636523640⟩⟩,
        ⟨⟨true,199851609531⟩,⟨true,199650600398⟩⟩,
        ⟨⟨false,17716786373⟩,⟨false,17747360355⟩⟩, ⟨⟨true,1668841709⟩,⟨true,1664788765⟩⟩,
        ⟨⟨false,162682044⟩,⟨false,163196310⟩⟩, ⟨⟨true,16406448⟩,⟨true,16342310⟩⟩,
        ⟨⟨false,1675214⟩,⟨false,1683219⟩⟩, ⟨⟨true,175424⟩,⟨true,174343⟩⟩,
        ⟨⟨false,18312⟩,⟨false,18562⟩⟩, ⟨⟨true,2046⟩,⟨true,1891⟩⟩,
        ⟨⟨false,149⟩,⟨false,294⟩⟩, ⟨⟨true,111⟩,⟨false,34⟩⟩], [
        ⟨⟨false,2455944109939⟩,⟨false,2456519678416⟩⟩,
        ⟨⟨true,200687106803⟩,⟨true,200486018438⟩⟩,
        ⟨⟨false,17798429529⟩,⟨false,17829076814⟩⟩, ⟨⟨true,1677057782⟩,⟨true,1672990855⟩⟩,
        ⟨⟨false,163522896⟩,⟨false,164039293⟩⟩, ⟨⟨true,16494287⟩,⟨true,16429852⟩⟩,
        ⟨⟨false,1684436⟩,⟨false,1692481⟩⟩, ⟨⟨true,176410⟩,⟨true,175326⟩⟩,
        ⟨⟨false,18420⟩,⟨false,18667⟩⟩, ⟨⟨true,2061⟩,⟨true,1903⟩⟩,
        ⟨⟨false,149⟩,⟨false,294⟩⟩, ⟨⟨true,111⟩,⟨false,34⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2802405662449⟩,⟨false,2803013374837⟩⟩, [
        ⟨⟨false,2793456654451⟩,⟨false,2794071097149⟩⟩,
        ⟨⟨true,205566690475⟩,⟨true,205343384068⟩⟩,
        ⟨⟨false,17834715030⟩,⟨false,17866218343⟩⟩, ⟨⟨true,1671581634⟩,⟨true,1667495589⟩⟩,
        ⟨⟨false,162747780⟩,⟨false,163263219⟩⟩, ⟨⟨true,16408162⟩,⟨true,16343948⟩⟩,
        ⟨⟨false,1675237⟩,⟨false,1683290⟩⟩, ⟨⟨true,175456⟩,⟨true,174327⟩⟩,
        ⟨⟨false,18296⟩,⟨false,18594⟩⟩, ⟨⟨true,2078⟩,⟨true,1875⟩⟩,
        ⟨⟨false,133⟩,⟨false,326⟩⟩, ⟨⟨true,143⟩,⟨false,50⟩⟩], [
        ⟨⟨false,2802405662449⟩,⟨false,2803013374837⟩⟩,
        ⟨⟨true,206403551114⟩,⟨true,206180162516⟩⟩,
        ⟨⟨false,17916391232⟩,⟨false,17947968090⟩⟩, ⟨⟨true,1679798549⟩,⟨true,1675698509⟩⟩,
        ⟨⟨false,163588655⟩,⟨false,164106224⟩⟩, ⟨⟨true,16496001⟩,⟨true,16431490⟩⟩,
        ⟨⟨false,1684459⟩,⟨false,1692552⟩⟩, ⟨⟨true,176442⟩,⟨true,175310⟩⟩,
        ⟨⟨false,18404⟩,⟨false,18699⟩⟩, ⟨⟨true,2093⟩,⟨true,1887⟩⟩,
        ⟨⟨false,133⟩,⟨false,326⟩⟩, ⟨⟨true,143⟩,⟨false,50⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,3022084147943⟩,⟨false,3022713059440⟩⟩, [
        ⟨⟨false,3013109007707⟩,⟨false,3013744766810⟩⟩,
        ⟨⟨true,202744151776⟩,⟨true,202506977592⟩⟩,
        ⟨⟨false,17886659728⟩,⟨false,17918555640⟩⟩, ⟨⟨true,1670489949⟩,⟨true,1666391268⟩⟩,
        ⟨⟨false,162772416⟩,⟨false,163288301⟩⟩, ⟨⟨true,16407598⟩,⟨true,16343329⟩⟩,
        ⟨⟨false,1675232⟩,⟨false,1683333⟩⟩, ⟨⟨true,175472⟩,⟨true,174295⟩⟩,
        ⟨⟨false,18280⟩,⟨false,18626⟩⟩, ⟨⟨true,2094⟩,⟨true,1843⟩⟩,
        ⟨⟨false,117⟩,⟨false,358⟩⟩, ⟨⟨true,159⟩,⟨false,82⟩⟩], [
        ⟨⟨false,3022084147943⟩,⟨false,3022713059440⟩⟩,
        ⟨⟨true,203580461699⟩,⟨true,203343208613⟩⟩,
        ⟨⟨false,17968348329⟩,⟨false,18000317851⟩⟩, ⟨⟨true,1678706570⟩,⟨true,1674593893⟩⟩,
        ⟨⟨false,163613299⟩,⟨false,164131313⟩⟩, ⟨⟨true,16495436⟩,⟨true,16430871⟩⟩,
        ⟨⟨false,1684454⟩,⟨false,1692595⟩⟩, ⟨⟨true,176458⟩,⟨true,175278⟩⟩,
        ⟨⟨false,18388⟩,⟨false,18731⟩⟩, ⟨⟨true,2109⟩,⟨true,1855⟩⟩,
        ⟨⟨false,117⟩,⟨false,358⟩⟩, ⟨⟨true,159⟩,⟨false,82⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩,
        ⟨⟨true,144⟩,⟨false,96⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,3157294501678⟩,⟨false,3157947448966⟩⟩, [
        ⟨⟨false,3148192773493⟩,⟨false,3148852875357⟩⟩,
        ⟨⟨true,197019270962⟩,⟨true,196773209505⟩⟩,
        ⟨⟨false,18139054629⟩,⟨false,18171625521⟩⟩, ⟨⟨true,1658953009⟩,⟨true,1654807554⟩⟩,
        ⟨⟨false,163316896⟩,⟨false,163835940⟩⟩, ⟨⟨true,16381199⟩,⟨true,16316694⟩⟩,
        ⟨⟨false,1676521⟩,⟨false,1684678⟩⟩, ⟨⟨true,175430⟩,⟨true,174205⟩⟩,
        ⟨⟨false,18264⟩,⟨false,18658⟩⟩, ⟨⟨true,2110⟩,⟨true,1811⟩⟩,
        ⟨⟨false,101⟩,⟨false,390⟩⟩, ⟨⟨true,175⟩,⟨false,114⟩⟩], [
        ⟨⟨false,3157294501678⟩,⟨false,3157947448966⟩⟩,
        ⟨⟨true,197849793327⟩,⟨true,197603661140⟩⟩,
        ⟨⟨false,18221016503⟩,⟨false,18253660849⟩⟩, ⟨⟨true,1667156382⟩,⟨true,1662996891⟩⟩,
        ⟨⟨false,164158438⟩,⟨false,164679614⟩⟩, ⟨⟨true,16469001⟩,⟨true,16404204⟩⟩,
        ⟨⟨false,1685746⟩,⟨false,1693942⟩⟩, ⟨⟨true,176416⟩,⟨true,175188⟩⟩,
        ⟨⟨false,18372⟩,⟨false,18763⟩⟩, ⟨⟨true,2125⟩,⟨true,1823⟩⟩,
        ⟨⟨false,101⟩,⟨false,390⟩⟩, ⟨⟨true,175⟩,⟨false,114⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩,
        ⟨⟨true,160⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,3238081005409⟩,⟨false,3238754989002⟩⟩, [
        ⟨⟨false,3228766358411⟩,⟨false,3229447794644⟩⟩,
        ⟨⟨true,191210951431⟩,⟨true,190959069928⟩⟩,
        ⟨⟨false,18563625156⟩,⟨false,18596949960⟩⟩, ⟨⟨true,1627489862⟩,⟨true,1623267233⟩⟩,
        ⟨⟨false,165679208⟩,⟨false,166206105⟩⟩, ⟨⟨true,16201622⟩,⟨true,16136308⟩⟩,
        ⟨⟨false,1690318⟩,⟨false,1698583⟩⟩, ⟨⟨true,174379⟩,⟨true,173100⟩⟩,
        ⟨⟨false,18324⟩,⟨false,18767⟩⟩, ⟨⟨true,2125⟩,⟨true,1778⟩⟩, ⟨⟨false,85⟩,⟨false,422⟩⟩,
        ⟨⟨true,191⟩,⟨false,146⟩⟩], [
        ⟨⟨false,3238081005409⟩,⟨false,3238754989002⟩⟩,
        ⟨⟨true,192025696057⟩,⟨true,191773752548⟩⟩,
        ⟨⟨false,18646771881⟩,⟨false,18680170134⟩⟩, ⟨⟨true,1635603145⟩,⟨true,1631366410⟩⟩,
        ⟨⟨false,166527677⟩,⟨false,167056722⟩⟩, ⟨⟨true,16288885⟩,⟨true,16223281⟩⟩,
        ⟨⟨false,1699587⟩,⟨false,1707890⟩⟩, ⟨⟨true,175362⟩,⟨true,174080⟩⟩,
        ⟨⟨false,18432⟩,⟨false,18872⟩⟩, ⟨⟨true,2140⟩,⟨true,1790⟩⟩, ⟨⟨false,85⟩,⟨false,422⟩⟩,
        ⟨⟨true,191⟩,⟨false,146⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩, ⟨⟨true,176⟩,⟨false,160⟩⟩,
        ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,3284937961196⟩,⟨false,3285628081692⟩⟩, [
        ⟨⟨false,3275378371385⟩,⟨false,3276076158389⟩⟩,
        ⟨⟨true,186458183470⟩,⟨true,186202450072⟩⟩,
        ⟨⟨false,19051639084⟩,⟨false,19085644318⟩⟩, ⟨⟨true,1577026064⟩,⟨true,1572706468⟩⟩,
        ⟨⟨false,170933870⟩,⟨false,171473473⟩⟩, ⟨⟨true,15650792⟩,⟨true,15583772⟩⟩,
        ⟨⟨false,1748429⟩,⟨false,1756937⟩⟩, ⟨⟨true,168229⟩,⟨true,166878⟩⟩,
        ⟨⟨false,18961⟩,⟨false,19455⟩⟩, ⟨⟨true,2078⟩,⟨true,1683⟩⟩, ⟨⟨false,70⟩,⟨false,455⟩⟩,
        ⟨⟨true,207⟩,⟨false,178⟩⟩], [
        ⟨⟨false,3284937961196⟩,⟨false,3285628081692⟩⟩,
        ⟨⟨true,187247599874⟩,⟨true,186991810475⟩⟩,
        ⟨⟨false,19137423284⟩,⟨false,19171502616⟩⟩, ⟨⟨true,1584862819⟩,⟨true,1580528937⟩⟩,
        ⟨⟨false,171811521⟩,⟨false,172353312⟩⟩, ⟨⟨true,15734954⟩,⟨true,15667641⟩⟩,
        ⟨⟨false,1758033⟩,⟨false,1766578⟩⟩, ⟨⟨true,169177⟩,⟨true,167821⟩⟩,
        ⟨⟨false,19073⟩,⟨false,19561⟩⟩, ⟨⟨true,2093⟩,⟨true,1694⟩⟩, ⟨⟨false,70⟩,⟨false,455⟩⟩,
        ⟨⟨true,207⟩,⟨false,178⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩, ⟨⟨true,192⟩,⟨false,192⟩⟩,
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
    ⟨true, ⟨⟨false,3039548644190⟩,⟨false,3040831645681⟩⟩, [
        ⟨⟨false,3022438513838⟩,⟨false,3023729529960⟩⟩,
        ⟨⟨true,320337679256⟩,⟨true,319978469340⟩⟩,
        ⟨⟨false,34081804516⟩,⟨false,34145259393⟩⟩, ⟨⟨true,3661149602⟩,⟨true,3651491230⟩⟩,
        ⟨⟨false,393421633⟩,⟨false,394787821⟩⟩, ⟨⟨true,42801024⟩,⟨true,42615834⟩⟩,
        ⟨⟨false,4639650⟩,⟨false,4664101⟩⟩, ⟨⟨true,510729⟩,⟨true,507533⟩⟩,
        ⟨⟨false,55754⟩,⟨false,56194⟩⟩, ⟨⟨true,6225⟩,⟨true,6136⟩⟩,
        ⟨⟨false,658⟩,⟨false,710⟩⟩, ⟨⟨true,102⟩,⟨true,53⟩⟩], [
        ⟨⟨false,3039548644190⟩,⟨false,3040831645681⟩⟩,
        ⟨⟨true,322171477244⟩,⟨true,321811688244⟩⟩,
        ⟨⟨false,34279326586⟩,⟨false,34343007022⟩⟩, ⟨⟨true,3682589069⟩,⟨true,3672887684⟩⟩,
        ⟨⟨false,395751177⟩,⟨false,397124169⟩⟩, ⟨⟨true,43056855⟩,⟨true,42870681⟩⟩,
        ⟨⟨false,4667657⟩,⟨false,4692240⟩⟩, ⟨⟨true,513836⟩,⟨true,510624⟩⟩,
        ⟨⟨false,56096⟩,⟨false,56539⟩⟩, ⟨⟨true,6263⟩,⟨true,6174⟩⟩,
        ⟨⟨false,661⟩,⟨false,716⟩⟩, ⟨⟨true,102⟩,⟨true,53⟩⟩, ⟨⟨true,13⟩,⟨false,37⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,4643538389942⟩,⟨false,4645384374902⟩⟩, [
        ⟨⟨false,4621644077468⟩,⟨false,4623502005491⟩⟩,
        ⟨⟨true,443284108144⟩,⟨true,442762793593⟩⟩,
        ⟨⟨false,43620054116⟩,⟨false,43706058570⟩⟩, ⟨⟨true,4412931543⟩,⟨true,4400661829⟩⟩,
        ⟨⟨false,452870455⟩,⟨false,454515198⟩⟩, ⟨⟨true,47591587⟩,⟨true,47377960⟩⟩,
        ⟨⟨false,5024401⟩,⟨false,5051706⟩⟩, ⟨⟨true,542353⟩,⟨true,538846⟩⟩,
        ⟨⟨false,58303⟩,⟨false,58810⟩⟩, ⟨⟨true,6464⟩,⟨true,6325⟩⟩,
        ⟨⟨false,653⟩,⟨false,755⟩⟩, ⟨⟨true,134⟩,⟨true,37⟩⟩], [
        ⟨⟨false,4643538389942⟩,⟨false,4645384374902⟩⟩,
        ⟨⟨true,445493799877⟩,⟨true,444971789825⟩⟩,
        ⟨⟨false,43847395984⟩,⟨false,43933671070⟩⟩, ⟨⟨true,4436766441⟩,⟨true,4424447064⟩⟩,
        ⟨⟨false,455393011⟩,⟨false,457045357⟩⟩, ⟨⟨true,47863221⟩,⟨true,47648526⟩⟩,
        ⟨⟨false,5053700⟩,⟨false,5081144⟩⟩, ⟨⟨true,545568⟩,⟨true,542043⟩⟩,
        ⟨⟨false,58656⟩,⟨false,59165⟩⟩, ⟨⟨true,6502⟩,⟨true,6364⟩⟩,
        ⟨⟨false,657⟩,⟨false,761⟩⟩, ⟨⟨true,134⟩,⟨true,37⟩⟩, ⟨⟨true,29⟩,⟨false,69⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,5462433533596⟩,⟨false,5464509307938⟩⟩, [
        ⟨⟨false,5439587887629⟩,⟨false,5441676989968⟩⟩,
        ⟨⟨true,482139063418⟩,⟨true,481545639167⟩⟩,
        ⟨⟨false,45516688868⟩,⟨false,45609529071⟩⟩, ⟨⟨true,4508742360⟩,⟨true,4495947569⟩⟩,
        ⟨⟨false,457768517⟩,⟨false,459450429⟩⟩, ⟨⟨true,47850786⟩,⟨true,47634601⟩⟩,
        ⟨⟨false,5038050⟩,⟨false,5065556⟩⟩, ⟨⟨true,543124⟩,⟨true,539561⟩⟩,
        ⟨⟨false,58322⟩,⟨false,58878⟩⟩, ⟨⟨true,6496⟩,⟨true,6309⟩⟩,
        ⟨⟨false,637⟩,⟨false,787⟩⟩, ⟨⟨true,166⟩,⟨true,21⟩⟩], [
        ⟨⟨false,5462433533596⟩,⟨false,5464509307938⟩⟩,
        ⟨⟨true,484396573703⟩,⟨true,483802429477⟩⟩,
        ⟨⟨false,45746487570⟩,⟨false,45839604807⟩⟩, ⟨⟨true,4532706620⟩,⟨true,4519861548⟩⟩,
        ⟨⟨false,460297927⟩,⟨false,461987491⟩⟩, ⟨⟨true,48122795⟩,⟨true,47905539⟩⟩,
        ⟨⟨false,5067369⟩,⟨false,5095014⟩⟩, ⟨⟨true,546340⟩,⟨true,542758⟩⟩,
        ⟨⟨false,58675⟩,⟨false,59233⟩⟩, ⟨⟨true,6534⟩,⟨true,6348⟩⟩,
        ⟨⟨false,641⟩,⟨false,793⟩⟩, ⟨⟨true,166⟩,⟨true,21⟩⟩, ⟨⟨true,45⟩,⟨false,101⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,5866906161578⟩,⟨false,5869067263911⟩⟩, [
        ⟨⟨false,5843981624920⟩,⟨false,5846156270499⟩⟩,
        ⟨⟨true,489361589493⟩,⟨true,488736168441⟩⟩,
        ⟨⟨false,45673546298⟩,⟨false,45767756124⟩⟩, ⟨⟨true,4512550109⟩,⟨true,4499704812⟩⟩,
        ⟨⟨false,457863335⟩,⟨false,459547075⟩⟩, ⟨⟨true,47853345⟩,⟨true,47637058⟩⟩,
        ⟨⟨false,5038097⟩,⟨false,5065651⟩⟩, ⟨⟨true,543156⟩,⟨true,539545⟩⟩,
        ⟨⟨false,58306⟩,⟨false,58910⟩⟩, ⟨⟨true,6528⟩,⟨true,6293⟩⟩,
        ⟨⟨false,621⟩,⟨false,819⟩⟩, ⟨⟨true,198⟩,⟨true,5⟩⟩], [
        ⟨⟨false,5866906161578⟩,⟨false,5869067263911⟩⟩,
        ⟨⟨true,491620993701⟩,⟨true,490994847923⟩⟩,
        ⟨⟨false,45903392684⟩,⟨false,45997879925⟩⟩, ⟨⟨true,4536515631⟩,⟨true,4523620034⟩⟩,
        ⟨⟨false,460392778⟩,⟨false,462084171⟩⟩, ⟨⟨true,48125354⟩,⟨true,47907998⟩⟩,
        ⟨⟨false,5067416⟩,⟨false,5095109⟩⟩, ⟨⟨true,546372⟩,⟨true,542742⟩⟩,
        ⟨⟨false,58659⟩,⟨false,59265⟩⟩, ⟨⟨true,6566⟩,⟨true,6332⟩⟩,
        ⟨⟨false,625⟩,⟨false,825⟩⟩, ⟨⟨true,198⟩,⟨true,5⟩⟩, ⟨⟨true,61⟩,⟨false,133⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,6060177620811⟩,⟨false,6062380681907⟩⟩, [
        ⟨⟨false,6037231847851⟩,⟨false,6039448572534⟩⟩,
        ⟨⟨true,487033699536⟩,⟨true,486393869105⟩⟩,
        ⟨⟨false,45715716594⟩,⟨false,45810280402⟩⟩, ⟨⟨true,4511670243⟩,⟨true,4498814001⟩⟩,
        ⟨⟨false,457883148⟩,⟨false,459567273⟩⟩, ⟨⟨true,47852897⟩,⟨true,47636557⟩⟩,
        ⟨⟨false,5038089⟩,⟨false,5065691⟩⟩, ⟨⟨true,543173⟩,⟨true,539514⟩⟩,
        ⟨⟨false,58290⟩,⟨false,58942⟩⟩, ⟨⟨true,6545⟩,⟨true,6262⟩⟩,
        ⟨⟨false,605⟩,⟨false,851⟩⟩, ⟨⟨true,215⟩,⟨false,26⟩⟩], [
        ⟨⟨false,6060177620811⟩,⟨false,6062380681907⟩⟩,
        ⟨⟨true,489292659677⟩,⟨true,488652107203⟩⟩,
        ⟨⟨false,45945572979⟩,⟨false,46040414212⟩⟩, ⟨⟨true,4535635532⟩,⟨true,4522728984⟩⟩,
        ⟨⟨false,460412596⟩,⟨false,462104376⟩⟩, ⟨⟨true,48124906⟩,⟨true,47907497⟩⟩,
        ⟨⟨false,5067408⟩,⟨false,5095149⟩⟩, ⟨⟨true,546389⟩,⟨true,542711⟩⟩,
        ⟨⟨false,58643⟩,⟨false,59297⟩⟩, ⟨⟨true,6583⟩,⟨true,6301⟩⟩,
        ⟨⟨false,609⟩,⟨false,857⟩⟩, ⟨⟨true,215⟩,⟨false,26⟩⟩, ⟨⟨true,77⟩,⟨false,165⟩⟩,
        ⟨⟨true,145⟩,⟨false,95⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,6149520362813⟩,⟨false,6151752069746⟩⟩, [
        ⟨⟨false,6126491452374⟩,⟨false,6128737061386⟩⟩,
        ⟨⟨true,483265656521⟩,⟨true,482619159808⟩⟩,
        ⟨⟨false,45881401600⟩,⟨false,45976488869⟩⟩, ⟨⟨true,4504100928⟩,⟨true,4491211277⟩⟩,
        ⟨⟨false,458240920⟩,⟨false,459927266⟩⟩, ⟨⟨true,47835492⟩,⟨true,47618980⟩⟩,
        ⟨⟨false,5038935⟩,⟨false,5066593⟩⟩, ⟨⟨true,543151⟩,⟨true,539444⟩⟩,
        ⟨⟨false,58274⟩,⟨false,58974⟩⟩, ⟨⟨true,6561⟩,⟨true,6230⟩⟩,
        ⟨⟨false,589⟩,⟨false,883⟩⟩, ⟨⟨true,231⟩,⟨false,58⟩⟩], [
        ⟨⟨false,6149520362813⟩,⟨false,6151752069746⟩⟩,
        ⟨⟨true,485520818921⟩,⟨true,484873605268⟩⟩,
        ⟨⟨false,46111437583⟩,⟨false,46206802184⟩⟩, ⟨⟨true,4528057468⟩,⟨true,4515117507⟩⟩,
        ⟨⟨false,460770805⟩,⟨false,462464809⟩⟩, ⟨⟨true,48107479⟩,⟨true,47889896⟩⟩,
        ⟨⟨false,5068256⟩,⟨false,5096052⟩⟩, ⟨⟨true,546367⟩,⟨true,542641⟩⟩,
        ⟨⟨false,58627⟩,⟨false,59329⟩⟩, ⟨⟨true,6599⟩,⟨true,6269⟩⟩,
        ⟨⟨false,593⟩,⟨false,889⟩⟩, ⟨⟨true,231⟩,⟨false,58⟩⟩, ⟨⟨true,93⟩,⟨false,197⟩⟩,
        ⟨⟨true,161⟩,⟨false,127⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,6189476585745⟩,⟨false,6191725316680⟩⟩, [
        ⟨⟨false,6166340711123⟩,⟨false,6168603512931⟩⟩,
        ⟨⟨true,480370980769⟩,⟨true,479721294537⟩⟩,
        ⟨⟨false,46094641777⟩,⟨false,46190162852⟩⟩, ⟨⟨true,4488169404⟩,⟨true,4475234162⟩⟩,
        ⟨⟨false,459447629⟩,⟨false,461138374⟩⟩, ⟨⟨true,47742908⟩,⟨true,47525935⟩⟩,
        ⟨⟨false,5046110⟩,⟨false,5073851⟩⟩, ⟨⟨true,542610⟩,⟨true,538852⟩⟩,
        ⟨⟨false,58294⟩,⟨false,59042⟩⟩, ⟨⟨true,6577⟩,⟨true,6198⟩⟩,
        ⟨⟨false,573⟩,⟨false,915⟩⟩, ⟨⟨true,247⟩,⟨false,90⟩⟩], [
        ⟨⟨false,6189476585745⟩,⟨false,6191725316680⟩⟩,
        ⟨⟨true,482618151906⟩,⟨true,481967753729⟩⟩,
        ⟨⟨false,46325283061⟩,⟨false,46421081581⟩⟩, ⟨⟨true,4512079479⟩,⟨true,4499093899⟩⟩,
        ⟨⟨false,461981123⟩,⟨false,463679533⟩⟩, ⟨⟨true,48014611⟩,⟨true,47796565⟩⟩,
        ⟨⟨false,5075452⟩,⟨false,5103331⟩⟩, ⟨⟨true,545824⟩,⟨true,542046⟩⟩,
        ⟨⟨false,58647⟩,⟨false,59397⟩⟩, ⟨⟨true,6615⟩,⟨true,6237⟩⟩,
        ⟨⟨false,577⟩,⟨false,921⟩⟩, ⟨⟨true,247⟩,⟨false,90⟩⟩, ⟨⟨true,109⟩,⟨false,229⟩⟩,
        ⟨⟨true,177⟩,⟨false,159⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,6206764518916⟩,⟨false,6209022471491⟩⟩, [
        ⟨⟨false,6183535856178⟩,⟨false,6185807965624⟩⟩,
        ⟨⟨true,478594488619⟩,⟨true,477943063496⟩⟩,
        ⟨⟨false,46279475228⟩,⟨false,46375284534⟩⟩, ⟨⟨true,4468801348⟩,⟨true,4455823341⟩⟩,
        ⟨⟨false,461491668⟩,⟨false,463188166⟩⟩, ⟨⟨true,47525675⟩,⟨true,47307946⟩⟩,
        ⟨⟨false,5069337⟩,⟨false,5097214⟩⟩, ⟨⟨true,540128⟩,⟨true,536314⟩⟩,
        ⟨⟨false,58541⟩,⟨false,59338⟩⟩, ⟨⟨true,6573⟩,⟨true,6146⟩⟩,
        ⟨⟨false,557⟩,⟨false,947⟩⟩, ⟨⟨true,263⟩,⟨false,122⟩⟩], [
        ⟨⟨false,6206764518916⟩,⟨false,6209022471491⟩⟩,
        ⟨⟨true,480831935930⟩,⟨true,480179802581⟩⟩,
        ⟨⟨false,46511142693⟩,⟨false,46607229833⟩⟩, ⟨⟨true,4492602356⟩,⟨true,4479573910⟩⟩,
        ⟨⟨false,464036835⟩,⟨false,465741015⟩⟩, ⟨⟨true,47796122⟩,⟨true,47577316⟩⟩,
        ⟨⟨false,5098817⟩,⟨false,5126829⟩⟩, ⟨⟨true,543327⟩,⟨true,539491⟩⟩,
        ⟨⟨false,58896⟩,⟨false,59696⟩⟩, ⟨⟨true,6611⟩,⟨true,6182⟩⟩,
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
        (hz : (⟨⟨true,1014933810255⟩,⟨true,1004361583064⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 2 bands d0 d1 θ :=
    enclose (p := 2) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,1014933810255⟩,⟨true,1004361583064⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA112) (ab := accB112)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z4B0
