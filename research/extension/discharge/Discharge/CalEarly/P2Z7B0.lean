import Discharge.CalEarly.P2Z7D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z7B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P2Z7D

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

private def midA : Iv := ⟨⟨false,14566289492094⟩,⟨false,14568369809452⟩⟩
private def halfA : Iv := ⟨⟨false,3793836104204⟩,⟨false,3793884321580⟩⟩
private def midB : Iv := ⟨⟨false,22365336087716⟩,⟨false,22367532959511⟩⟩
private def halfB : Iv := ⟨⟨false,4005210491412⟩,⟨false,4005278828484⟩⟩
private def midDiff : Iv := ⟨⟨true,7799163150062⟩,⟨true,7799046595619⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3884195310995⟩,⟨true,3884135909956⟩⟩,
    ⟨⟨false,129379689783⟩,⟨false,129380126004⟩⟩, ⟨⟨false,812781784⟩,⟨false,812879952⟩⟩,
    ⟨⟨true,15778279⟩,⟨true,15777241⟩⟩, ⟨⟨true,769767⟩,⟨true,769696⟩⟩,
    ⟨⟨false,15092⟩,⟨false,15098⟩⟩, ⟨⟨false,809⟩,⟨false,813⟩⟩, ⟨⟨true,10⟩,⟨true,8⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3884132570172⟩,⟨false,3884198683341⟩⟩,
    ⟨⟨false,131904216882⟩,⟨false,131905219800⟩⟩, ⟨⟨false,1165511941⟩,⟨false,1165609897⟩⟩,
    ⟨⟨true,13631616⟩,⟨true,13631468⟩⟩, ⟨⟨true,1034308⟩,⟨true,1034207⟩⟩,
    ⟨⟨false,11007⟩,⟨false,11011⟩⟩, ⟨⟨false,1332⟩,⟨false,1336⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1138922636508⟩,⟨false,1139244169334⟩⟩, [
        ⟨⟨false,1132812886993⟩,⟨false,1133138018133⟩⟩,
        ⟨⟨true,117161618735⟩,⟨true,117058675543⟩⟩,
        ⟨⟨false,12173044360⟩,⟨false,12191504512⟩⟩, ⟨⟨true,1276496428⟩,⟨true,1273696650⟩⟩,
        ⟨⟨false,134063001⟩,⟨false,134455091⟩⟩, ⟨⟨true,14243693⟩,⟨true,14191213⟩⟩,
        ⟨⟨false,1510345⟩,⟨false,1517192⟩⟩, ⟨⟨true,162457⟩,⟨true,161554⟩⟩,
        ⟨⟨false,17351⟩,⟨false,17493⟩⟩, ⟨⟨true,1912⟩,⟨true,1855⟩⟩,
        ⟨⟨false,179⟩,⟨false,228⟩⟩, ⟨⟨true,47⟩,⟨false,2⟩⟩], [
        ⟨⟨false,1138922636508⟩,⟨false,1139244169334⟩⟩,
        ⟨⟨true,117800978344⟩,⟨true,117697973074⟩⟩,
        ⟨⟨false,12240335650⟩,⟨false,12258851349⟩⟩, ⟨⟨true,1283631125⟩,⟨true,1280819971⟩⟩,
        ⟨⟨false,134821152⟩,⟨false,135215072⟩⟩, ⟨⟨true,14325063⟩,⟨true,14272319⟩⟩,
        ⟨⟨false,1519061⟩,⟨false,1525952⟩⟩, ⟨⟨true,163405⟩,⟨true,162497⟩⟩,
        ⟨⟨false,17453⟩,⟨false,17598⟩⟩, ⟨⟨true,1922⟩,⟨true,1864⟩⟩,
        ⟨⟨false,179⟩,⟨false,228⟩⟩, ⟨⟨true,47⟩,⟨false,2⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1928041679293⟩,⟨false,1928535706186⟩⟩, [
        ⟨⟨false,1919710963114⟩,⟨false,1920210669688⟩⟩,
        ⟨⟨true,175896938775⟩,⟨true,175732413264⟩⟩,
        ⟨⟨false,16602012268⟩,⟨false,16629144689⟩⟩, ⟨⟨true,1615731715⟩,⟨true,1611935472⟩⟩,
        ⟨⟨false,160177833⟩,⟨false,160674747⟩⟩, ⟨⟨true,16291003⟩,⟨true,16227980⟩⟩,
        ⟨⟨false,1670666⟩,⟨false,1678568⟩⟩, ⟨⟨true,175299⟩,⟨true,174269⟩⟩,
        ⟨⟨false,18346⟩,⟨false,18544⟩⟩, ⟨⟨true,2019⟩,⟨true,1912⟩⟩,
        ⟨⟨false,165⟩,⟨false,262⟩⟩, ⟨⟨true,79⟩,⟨false,18⟩⟩], [
        ⟨⟨false,1928041679293⟩,⟨false,1928535706186⟩⟩,
        ⟨⟨true,176705927944⟩,⟨true,176541329116⟩⟩,
        ⟨⟨false,16682399816⟩,⟨false,16709602740⟩⟩, ⟨⟨true,1623890203⟩,⟨true,1620080239⟩⟩,
        ⟨⟨false,161016392⟩,⟨false,161515422⟩⟩, ⟨⟨true,16378791⟩,⟨true,16315473⟩⟩,
        ⟨⟨false,1679891⟩,⟨false,1687841⟩⟩, ⟨⟨true,176291⟩,⟨true,175251⟩⟩,
        ⟨⟨false,18451⟩,⟨false,18652⟩⟩, ⟨⟨true,2030⟩,⟨true,1922⟩⟩,
        ⟨⟨false,165⟩,⟨false,262⟩⟩, ⟨⟨true,79⟩,⟨false,18⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2458798618542⟩,⟨false,2459375153699⟩⟩, [
        ⟨⟨false,2449896680384⟩,⟨false,2450479793266⟩⟩,
        ⟨⟨true,200107942368⟩,⟨true,199906582591⟩⟩,
        ⟨⟨false,17741120104⟩,⟨false,17771749892⟩⟩, ⟨⟨true,1671251349⟩,⟨true,1667190740⟩⟩,
        ⟨⟨false,162925613⟩,⟨false,163440866⟩⟩, ⟨⟨true,16431769⟩,⟨true,16367501⟩⟩,
        ⟨⟨false,1677858⟩,⟨false,1685874⟩⟩, ⟨⟨true,175706⟩,⟨true,174624⟩⟩,
        ⟨⟨false,18344⟩,⟨false,18592⟩⟩, ⟨⟨true,2051⟩,⟨true,1896⟩⟩,
        ⟨⟨false,149⟩,⟨false,294⟩⟩, ⟨⟨true,111⟩,⟨false,34⟩⟩], [
        ⟨⟨false,2458798618542⟩,⟨false,2459375153699⟩⟩,
        ⟨⟨true,200944645787⟩,⟨true,200743206618⟩⟩,
        ⟨⟨false,17822885553⟩,⟨false,17853588796⟩⟩, ⟨⟨true,1679480103⟩,⟨true,1675405481⟩⟩,
        ⟨⟨false,163767788⟩,⟨false,164285181⟩⟩, ⟨⟨true,16519751⟩,⟨true,16455182⟩⟩,
        ⟨⟨false,1687093⟩,⟨false,1695157⟩⟩, ⟨⟨true,176698⟩,⟨true,175607⟩⟩,
        ⟨⟨false,18450⟩,⟨false,18700⟩⟩, ⟨⟨true,2062⟩,⟨true,1906⟩⟩,
        ⟨⟨false,149⟩,⟨false,294⟩⟩, ⟨⟨true,111⟩,⟨false,34⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2805338848236⟩,⟨false,2805947577964⟩⟩, [
        ⟨⟨false,2796377599071⟩,⟨false,2796993070726⟩⟩,
        ⟨⟨true,205824956311⟩,⟨true,205601280694⟩⟩,
        ⟨⟨false,17859096322⟩,⟨false,17890656178⟩⟩, ⟨⟨true,1673992537⟩,⟨true,1669898797⟩⟩,
        ⟨⟨false,162991383⟩,⟨false,163507808⟩⟩, ⟨⟨true,16433484⟩,⟨true,16369139⟩⟩,
        ⟨⟨false,1677881⟩,⟨false,1685945⟩⟩, ⟨⟨true,175738⟩,⟨true,174608⟩⟩,
        ⟨⟨false,18328⟩,⟨false,18624⟩⟩, ⟨⟨true,2083⟩,⟨true,1880⟩⟩,
        ⟨⟨false,133⟩,⟨false,326⟩⟩, ⟨⟨true,143⟩,⟨false,50⟩⟩], [
        ⟨⟨false,2805338848236⟩,⟨false,2805947577964⟩⟩,
        ⟨⟨true,206663023720⟩,⟨true,206439265754⟩⟩,
        ⟨⟨false,17940894831⟩,⟨false,17972528385⟩⟩, ⟨⟨true,1682222134⟩,⟨true,1678114371⟩⟩,
        ⟨⟨false,163833581⟩,⟨false,164352144⟩⟩, ⟨⟨true,16521466⟩,⟨true,16456821⟩⟩,
        ⟨⟨false,1687116⟩,⟨false,1695228⟩⟩, ⟨⟨true,176730⟩,⟨true,175591⟩⟩,
        ⟨⟨false,18434⟩,⟨false,18732⟩⟩, ⟨⟨true,2094⟩,⟨true,1890⟩⟩,
        ⟨⟨false,133⟩,⟨false,326⟩⟩, ⟨⟨true,143⟩,⟨false,50⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,3024974154023⟩,⟨false,3025604107186⟩⟩, [
        ⟨⟨false,3015986781162⟩,⟨false,3016623593608⟩⟩,
        ⟨⟨true,203003257025⟩,⟨true,202765708603⟩⟩,
        ⟨⟨false,17911023861⟩,⟨false,17942976350⟩⟩, ⟨⟨true,1672901234⟩,⟨true,1668794857⟩⟩,
        ⟨⟨false,163016009⟩,⟨false,163532881⟩⟩, ⟨⟨true,16432920⟩,⟨true,16368520⟩⟩,
        ⟨⟨false,1677876⟩,⟨false,1685988⟩⟩, ⟨⟨true,175754⟩,⟨true,174576⟩⟩,
        ⟨⟨false,18312⟩,⟨false,18656⟩⟩, ⟨⟨true,2099⟩,⟨true,1848⟩⟩,
        ⟨⟨false,117⟩,⟨false,358⟩⟩, ⟨⟨true,159⟩,⟨false,82⟩⟩], [
        ⟨⟨false,3024974154023⟩,⟨false,3025604107186⟩⟩,
        ⟨⟨true,203840773908⟩,⟨true,203603146423⟩⟩,
        ⟨⟨false,17992834769⟩,⟨false,18024861012⟩⟩, ⟨⟨true,1681130539⟩,⟨true,1677010134⟩⟩,
        ⟨⟨false,163858216⟩,⟨false,164377225⟩⟩, ⟨⟨true,16520902⟩,⟨true,16456202⟩⟩,
        ⟨⟨false,1687111⟩,⟨false,1695271⟩⟩, ⟨⟨true,176746⟩,⟨true,175559⟩⟩,
        ⟨⟨false,18418⟩,⟨false,18764⟩⟩, ⟨⟨true,2110⟩,⟨true,1858⟩⟩,
        ⟨⟨false,117⟩,⟨false,358⟩⟩, ⟨⟨true,159⟩,⟨false,82⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩,
        ⟨⟨true,144⟩,⟨false,96⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,3160100077093⟩,⟨false,3160754069929⟩⟩, [
        ⟨⟨false,3150986198582⟩,⟨false,3151647357669⟩⟩,
        ⟨⟨true,197282035084⟩,⟨true,197035600739⟩⟩,
        ⟨⟨false,18163254290⟩,⟨false,18195881698⟩⟩, ⟨⟨true,1661371919⟩,⟨true,1657218779⟩⟩,
        ⟨⟨false,163560126⟩,⟨false,164080158⟩⟩, ⟨⟨true,16406540⟩,⟨true,16341905⟩⟩,
        ⟨⟨false,1679165⟩,⟨false,1687332⟩⟩, ⟨⟨true,175712⟩,⟨true,174486⟩⟩,
        ⟨⟨false,18296⟩,⟨false,18688⟩⟩, ⟨⟨true,2115⟩,⟨true,1816⟩⟩,
        ⟨⟨false,101⟩,⟨false,390⟩⟩, ⟨⟨true,175⟩,⟨false,114⟩⟩], [
        ⟨⟨false,3160100077093⟩,⟨false,3160754069929⟩⟩,
        ⟨⟨true,198113768233⟩,⟨true,197867262986⟩⟩,
        ⟨⟨false,18245338290⟩,⟨false,18278039292⟩⟩, ⟨⟨true,1669587984⟩,⟨true,1665420781⟩⟩,
        ⟨⟨false,164402992⟩,⟨false,164925162⟩⟩, ⟨⟨true,16494486⟩,⟨true,16429554⟩⟩,
        ⟨⟨false,1688402⟩,⟨false,1696617⟩⟩, ⟨⟨true,176704⟩,⟨true,175469⟩⟩,
        ⟨⟨false,18402⟩,⟨false,18796⟩⟩, ⟨⟨true,2126⟩,⟨true,1826⟩⟩,
        ⟨⟨false,101⟩,⟨false,390⟩⟩, ⟨⟨true,175⟩,⟨false,114⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩,
        ⟨⟨true,160⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,3240801226176⟩,⟨false,3241476245158⟩⟩, [
        ⟨⟨false,3231474652467⟩,⟨false,3232157135633⟩⟩,
        ⟨⟨true,191479837400⟩,⟨true,191227587024⟩⟩,
        ⟨⟨false,18587378551⟩,⟨false,18620759438⟩⟩, ⟨⟨true,1629941731⟩,⟨true,1625711455⟩⟩,
        ⟨⟨false,165919974⟩,⟨false,166447851⟩⟩, ⟨⟨true,16227149⟩,⟨true,16161709⟩⟩,
        ⟨⟨false,1692947⟩,⟨false,1701224⟩⟩, ⟨⟨true,174663⟩,⟨true,173383⟩⟩,
        ⟨⟨false,18356⟩,⟨false,18796⟩⟩, ⟨⟨true,2130⟩,⟨true,1783⟩⟩, ⟨⟨false,85⟩,⟨false,422⟩⟩,
        ⟨⟨true,191⟩,⟨false,146⟩⟩], [
        ⟨⟨false,3240801226176⟩,⟨false,3241476245158⟩⟩,
        ⟨⟨true,192295809328⟩,⟨true,192043496766⟩⟩,
        ⟨⟨false,18670646163⟩,⟨false,18704100650⟩⟩, ⟨⟨true,1638067795⟩,⟨true,1633823394⟩⟩,
        ⟨⟨false,166769759⟩,⟨false,167299792⟩⟩, ⟨⟨true,16314557⟩,⟨true,16248817⟩⟩,
        ⟨⟨false,1702226⟩,⟨false,1710551⟩⟩, ⟨⟨true,175650⟩,⟨true,174362⟩⟩,
        ⟨⟨false,18462⟩,⟨false,18905⟩⟩, ⟨⟨true,2141⟩,⟨true,1793⟩⟩, ⟨⟨false,85⟩,⟨false,422⟩⟩,
        ⟨⟨true,191⟩,⟨false,146⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩, ⟨⟨true,176⟩,⟨false,160⟩⟩,
        ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,3287588230489⟩,⟨false,3288279369720⟩⟩, [
        ⟨⟨false,3278017074068⟩,⟨false,3278715891174⟩⟩,
        ⟨⟨true,186734112495⟩,⟨true,186478014891⟩⟩,
        ⟨⟨false,19074674726⟩,⟨false,19108735309⟩⟩, ⟨⟨true,1579551582⟩,⟨true,1575224432⟩⟩,
        ⟨⟨false,171167030⟩,⟨false,171707601⟩⟩, ⟨⟨true,15677109⟩,⟨true,15609967⟩⟩,
        ⟨⟨false,1750976⟩,⟨false,1759496⟩⟩, ⟨⟨true,168521⟩,⟨true,167168⟩⟩,
        ⟨⟨false,18992⟩,⟨false,19483⟩⟩, ⟨⟨true,2083⟩,⟨true,1688⟩⟩, ⟨⟨false,70⟩,⟨false,455⟩⟩,
        ⟨⟨true,207⟩,⟨false,178⟩⟩], [
        ⟨⟨false,3287588230489⟩,⟨false,3288279369720⟩⟩,
        ⟨⟨true,187524793153⟩,⟨true,187268639355⟩⟩,
        ⟨⟨false,19160575996⟩,⟨false,19194710830⟩⟩, ⟨⟨true,1587401518⟩,⟨true,1583060062⟩⟩,
        ⟨⟨false,172045953⟩,⟨false,172588719⟩⟩, ⟨⟨true,15761420⟩,⟨true,15693973⟩⟩,
        ⟨⟨false,1760585⟩,⟨false,1769154⟩⟩, ⟨⟨true,169474⟩,⟨true,168112⟩⟩,
        ⟨⟨false,19103⟩,⟨false,19594⟩⟩, ⟨⟨true,2094⟩,⟨true,1697⟩⟩, ⟨⟨false,70⟩,⟨false,455⟩⟩,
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
    ⟨true, ⟨⟨false,3044931323896⟩,⟨false,3046217243284⟩⟩, [
        ⟨⟨false,3027789165791⟩,⟨false,3029082984368⟩⟩,
        ⟨⟨true,320921146338⟩,⟨true,320562372767⟩⟩,
        ⟨⟨false,34145839096⟩,⟨false,34209176069⟩⟩, ⟨⟨true,3668185982⟩,⟨true,3658547171⟩⟩,
        ⟨⟨false,394202680⟩,⟨false,395566098⟩⟩, ⟨⟨true,42887493⟩,⟨true,42702670⟩⟩,
        ⟨⟨false,4649343⟩,⟨false,4673750⟩⟩, ⟨⟨true,511808⟩,⟨true,508620⟩⟩,
        ⟨⟨false,55876⟩,⟨false,56317⟩⟩, ⟨⟨true,6240⟩,⟨true,6149⟩⟩,
        ⟨⟨false,660⟩,⟨false,712⟩⟩, ⟨⟨true,102⟩,⟨true,53⟩⟩], [
        ⟨⟨false,3044931323896⟩,⟨false,3046217243284⟩⟩,
        ⟨⟨true,322758482534⟩,⟨true,322399121349⟩⟩,
        ⟨⟨false,34343751933⟩,⟨false,34407315018⟩⟩, ⟨⟨true,3689668919⟩,⟨true,3679987075⟩⟩,
        ⟨⟨false,396537076⟩,⟨false,397907294⟩⟩, ⟨⟨true,43143870⟩,⟨true,42958057⟩⟩,
        ⟨⟨false,4677406⟩,⟨false,4701955⟩⟩, ⟨⟨true,514926⟩,⟨true,511717⟩⟩,
        ⟨⟨false,56219⟩,⟨false,56661⟩⟩, ⟨⟨true,6276⟩,⟨true,6187⟩⟩,
        ⟨⟨false,662⟩,⟨false,719⟩⟩, ⟨⟨true,102⟩,⟨true,54⟩⟩, ⟨⟨true,13⟩,⟨false,37⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,4650976922173⟩,⟨false,4652826906415⟩⟩, [
        ⟨⟨false,4629043896887⟩,⟨false,4630905664447⟩⟩,
        ⟨⟨true,444032328531⟩,⟨true,443511815058⟩⟩,
        ⟨⟨false,43697510277⟩,⟨false,43783337163⟩⟩, ⟨⟨true,4421061044⟩,⟨true,4408817792⟩⟩,
        ⟨⟨false,453742356⟩,⟨false,455383628⟩⟩, ⟨⟨true,47685544⟩,⟨true,47472355⟩⟩,
        ⟨⟨false,5034729⟩,⟨false,5061981⟩⟩, ⟨⟨true,543485⟩,⟨true,539988⟩⟩,
        ⟨⟨false,58431⟩,⟨false,58937⟩⟩, ⟨⟨true,6479⟩,⟨true,6338⟩⟩,
        ⟨⟨false,656⟩,⟨false,757⟩⟩, ⟨⟨true,134⟩,⟨true,37⟩⟩], [
        ⟨⟨false,4650976922173⟩,⟨false,4652826906415⟩⟩,
        ⟨⟨true,446246108819⟩,⟨true,445724889087⟩⟩,
        ⟨⟨false,43925288197⟩,⟨false,44011386358⟩⟩, ⟨⟨true,4444943184⟩,⟨true,4432650240⟩⟩,
        ⟨⟨false,456270083⟩,⟨false,457918946⟩⟩, ⟨⟨true,47957754⟩,⟨true,47743486⟩⟩,
        ⟨⟨false,5064083⟩,⟨false,5091486⟩⟩, ⟨⟨true,546711⟩,⟨true,543192⟩⟩,
        ⟨⟨false,58783⟩,⟨false,59290⟩⟩, ⟨⟨true,6515⟩,⟨true,6377⟩⟩,
        ⟨⟨false,658⟩,⟨false,764⟩⟩, ⟨⟨true,134⟩,⟨true,38⟩⟩, ⟨⟨true,29⟩,⟨false,69⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,5470515803134⟩,⟨false,5472595950943⟩⟩, [
        ⟨⟨false,5447630561213⟩,⟨false,5449723862943⟩⟩,
        ⟨⟨true,482920663224⟩,⟨true,482328279836⟩⟩,
        ⟨⟨false,45595935670⟩,⟨false,45688575647⟩⟩, ⟨⟨true,4516967212⟩,⟨true,4504200499⟩⟩,
        ⟨⟨false,458645748⟩,⟨false,460324081⟩⟩, ⟨⟨true,47945034⟩,⟨true,47729292⟩⟩,
        ⟨⟨false,5048395⟩,⟨false,5075845⟩⟩, ⟨⟨true,544258⟩,⟨true,540703⟩⟩,
        ⟨⟨false,58451⟩,⟨false,59005⟩⟩, ⟨⟨true,6511⟩,⟨true,6322⟩⟩,
        ⟨⟨false,640⟩,⟨false,789⟩⟩, ⟨⟨true,166⟩,⟨true,21⟩⟩], [
        ⟨⟨false,5470515803134⟩,⟨false,5472595950943⟩⟩,
        ⟨⟨true,485182310396⟩,⟨true,484589195845⟩⟩,
        ⟨⟨false,45826173054⟩,⟨false,45919090727⟩⟩, ⟨⟨true,4540978862⟩,⟨true,4528161838⟩⟩,
        ⟨⟨false,461180338⟩,⟨false,462866309⟩⟩, ⟨⟨true,48217618⟩,⟨true,48000798⟩⟩,
        ⟨⟨false,5077767⟩,⟨false,5105372⟩⟩, ⟨⟨true,547484⟩,⟨true,543909⟩⟩,
        ⟨⟨false,58803⟩,⟨false,59358⟩⟩, ⟨⟨true,6547⟩,⟨true,6361⟩⟩,
        ⟨⟨false,642⟩,⟨false,796⟩⟩, ⟨⟨true,166⟩,⟨true,22⟩⟩, ⟨⟨true,45⟩,⟨false,101⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,5875103329452⟩,⟨false,5877268930083⟩⟩, [
        ⟨⟨false,5852139157226⟩,⟨false,5854318124249⟩⟩,
        ⟨⟨true,490146172972⟩,⟨true,489521932609⟩⟩,
        ⟨⟨false,45752877477⟩,⟨false,45846882319⟩⟩, ⟨⟨true,4520777160⟩,⟨true,4507960093⟩⟩,
        ⟨⟨false,458740633⟩,⟨false,460420790⟩⟩, ⟨⟨true,47947595⟩,⟨true,47731752⟩⟩,
        ⟨⟨false,5048442⟩,⟨false,5075940⟩⟩, ⟨⟨true,544290⟩,⟨true,540687⟩⟩,
        ⟨⟨false,58435⟩,⟨false,59037⟩⟩, ⟨⟨true,6543⟩,⟨true,6306⟩⟩,
        ⟨⟨false,624⟩,⟨false,821⟩⟩, ⟨⟨true,198⟩,⟨true,5⟩⟩], [
        ⟨⟨false,5875103329452⟩,⟨false,5877268930083⟩⟩,
        ⟨⟨true,492409715224⟩,⟨true,491784738913⟩⟩,
        ⟨⟨false,45983162576⟩,⟨false,46077445499⟩⟩, ⟨⟨true,4544790075⟩,⟨true,4531922679⟩⟩,
        ⟨⟨false,461275256⟩,⟨false,462963050⟩⟩, ⟨⟨true,48220180⟩,⟨true,48003258⟩⟩,
        ⟨⟨false,5077814⟩,⟨false,5105467⟩⟩, ⟨⟨true,547516⟩,⟨true,543893⟩⟩,
        ⟨⟨false,58787⟩,⟨false,59390⟩⟩, ⟨⟨true,6579⟩,⟨true,6345⟩⟩,
        ⟨⟨false,626⟩,⟨false,828⟩⟩, ⟨⟨true,198⟩,⟨true,6⟩⟩, ⟨⟨true,61⟩,⟨false,133⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,6068331422152⟩,⟨false,6070539021623⟩⟩, [
        ⟨⟨false,6045346021245⟩,⟨false,6047567106525⟩⟩,
        ⟨⟨true,487818999296⟩,⟨true,487180425329⟩⟩,
        ⟨⟨false,45795034413⟩,⟨false,45889391336⟩⟩, ⟨⟨true,4519897566⟩,⟨true,4507069605⟩⟩,
        ⟨⟨false,458760440⟩,⟨false,460440982⟩⟩, ⟨⟨true,47947147⟩,⟨true,47731251⟩⟩,
        ⟨⟨false,5048434⟩,⟨false,5075980⟩⟩, ⟨⟨true,544307⟩,⟨true,540656⟩⟩,
        ⟨⟨false,58419⟩,⟨false,59069⟩⟩, ⟨⟨true,6560⟩,⟨true,6275⟩⟩,
        ⟨⟨false,608⟩,⟨false,853⟩⟩, ⟨⟨true,215⟩,⟨false,26⟩⟩], [
        ⟨⟨false,6068331422152⟩,⟨false,6070539021623⟩⟩,
        ⟨⟨true,490082097639⟩,⟨true,489442790392⟩⟩,
        ⟨⟨false,46025329509⟩,⟨false,46119964520⟩⟩, ⟨⟨true,4543910245⟩,⟨true,4531031954⟩⟩,
        ⟨⟨false,461295069⟩,⟨false,462983248⟩⟩, ⟨⟨true,48219732⟩,⟨true,48002757⟩⟩,
        ⟨⟨false,5077806⟩,⟨false,5105507⟩⟩, ⟨⟨true,547533⟩,⟨true,543862⟩⟩,
        ⟨⟨false,58771⟩,⟨false,59422⟩⟩, ⟨⟨true,6596⟩,⟨true,6314⟩⟩,
        ⟨⟨false,610⟩,⟨false,860⟩⟩, ⟨⟨true,215⟩,⟨false,25⟩⟩, ⟨⟨true,77⟩,⟨false,165⟩⟩,
        ⟨⟨true,145⟩,⟨false,95⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,6157608117920⟩,⟨false,6159844366436⟩⟩, [
        ⟨⟨false,6134539640621⟩,⟨false,6136789611834⟩⟩,
        ⟨⟨true,484053703397⟩,⟨true,483408502328⟩⟩,
        ⟨⟨false,45960600536⟩,⟨false,46055477677⟩⟩, ⟨⟨true,4512333572⟩,⟨true,4499472420⟩⟩,
        ⟨⟨false,459117967⟩,⟨false,460800717⟩⟩, ⟨⟨true,47929756⟩,⟨true,47713688⟩⟩,
        ⟨⟨false,5049280⟩,⟨false,5076882⟩⟩, ⟨⟨true,544285⟩,⟨true,540586⟩⟩,
        ⟨⟨false,58403⟩,⟨false,59101⟩⟩, ⟨⟨true,6576⟩,⟨true,6243⟩⟩,
        ⟨⟨false,592⟩,⟨false,885⟩⟩, ⟨⟨true,231⟩,⟨false,58⟩⟩], [
        ⟨⟨false,6157608117920⟩,⟨false,6159844366436⟩⟩,
        ⟨⟨true,486313006737⟩,⟨true,485667077446⟩⟩,
        ⟨⟨false,46191075100⟩,⟨false,46286230242⟩⟩, ⟨⟨true,4536337512⟩,⟨true,4523426019⟩⟩,
        ⟨⟨false,461653035⟩,⟨false,463343419⟩⟩, ⟨⟨true,48202315⟩,⟨true,47985169⟩⟩,
        ⟨⟨false,5078653⟩,⟨false,5106409⟩⟩, ⟨⟨true,547511⟩,⟨true,543792⟩⟩,
        ⟨⟨false,58755⟩,⟨false,59454⟩⟩, ⟨⟨true,6612⟩,⟨true,6282⟩⟩,
        ⟨⟨false,594⟩,⟨false,892⟩⟩, ⟨⟨true,231⟩,⟨false,57⟩⟩, ⟨⟨true,93⟩,⟨false,197⟩⟩,
        ⟨⟨true,161⟩,⟨false,127⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,6197513975692⟩,⟨false,6199767238334⟩⟩, [
        ⟨⟨false,6174338664294⟩,⟨false,6176605817105⟩⟩,
        ⟨⟨true,481162597359⟩,⟨true,480514226120⟩⟩,
        ⟨⟨false,46173583595⟩,⟨false,46268891783⟩⟩, ⟨⟨true,4496420810⟩,⟨true,4483514373⟩⟩,
        ⟨⟨false,460323289⟩,⟨false,462010408⟩⟩, ⟨⟨true,47837277⟩,⟨true,47620748⟩⟩,
        ⟨⟨false,5056445⟩,⟨false,5084130⟩⟩, ⟨⟨true,543744⟩,⟨true,539995⟩⟩,
        ⟨⟨false,58423⟩,⟨false,59169⟩⟩, ⟨⟨true,6592⟩,⟨true,6211⟩⟩,
        ⟨⟨false,576⟩,⟨false,917⟩⟩, ⟨⟨true,247⟩,⟨false,90⟩⟩], [
        ⟨⟨false,6197513975692⟩,⟨false,6199767238334⟩⟩,
        ⟨⟨true,483413918928⟩,⟨true,482764824420⟩⟩,
        ⟨⟨false,46404662753⟩,⟨false,46500249063⟩⟩, ⟨⟨true,4520378339⟩,⟨true,4507421527⟩⟩,
        ⟨⟨false,462861963⟩,⟨false,464556723⟩⟩, ⟨⟨true,48109552⟩,⟨true,47891945⟩⟩,
        ⟨⟨false,5085841⟩,⟨false,5113682⟩⟩, ⟨⟨true,546968⟩,⟨true,543198⟩⟩,
        ⟨⟨false,58775⟩,⟨false,59522⟩⟩, ⟨⟨true,6628⟩,⟨true,6250⟩⟩,
        ⟨⟨false,578⟩,⟨false,924⟩⟩, ⟨⟨true,247⟩,⟨false,89⟩⟩, ⟨⟨true,109⟩,⟨false,229⟩⟩,
        ⟨⟨true,177⟩,⟨false,159⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,6214770995275⟩,⟨false,6217033468370⟩⟩, [
        ⟨⟨false,6191503055781⟩,⟨false,6193779504200⟩⟩,
        ⟨⟨true,479389219272⟩,⟨true,478739118531⟩⟩,
        ⟨⟨false,46358099638⟩,⟨false,46453694169⟩⟩, ⟨⟨true,4477085324⟩,⟨true,4464136413⟩⟩,
        ⟨⟨false,462363963⟩,⟨false,464056796⟩⟩, ⟨⟨true,47620394⟩,⟨true,47403111⟩⟩,
        ⟨⟨false,5079635⟩,⟨false,5107455⟩⟩, ⟨⟨true,541267⟩,⟨true,537459⟩⟩,
        ⟨⟨false,58670⟩,⟨false,59465⟩⟩, ⟨⟨true,6588⟩,⟨true,6159⟩⟩,
        ⟨⟨false,560⟩,⟨false,949⟩⟩, ⟨⟨true,263⟩,⟨false,122⟩⟩], [
        ⟨⟨false,6214770995275⟩,⟨false,6217033468370⟩⟩,
        ⟨⟨true,481630833438⟩,⟨true,480980013102⟩⟩,
        ⟨⟨false,46590203277⟩,⟨false,46686076323⟩⟩, ⟨⟨true,4500933960⟩,⟨true,4487934572⟩⟩,
        ⟨⟨false,464914291⟩,⟨false,466614780⟩⟩, ⟨⟨true,47891413⟩,⟨true,47673052⟩⟩,
        ⟨⟨false,5109166⟩,⟨false,5137144⟩⟩, ⟨⟨true,544476⟩,⟨true,540648⟩⟩,
        ⟨⟨false,59024⟩,⟨false,59819⟩⟩, ⟨⟨true,6624⟩,⟨true,6196⟩⟩,
        ⟨⟨false,562⟩,⟨false,956⟩⟩, ⟨⟨true,263⟩,⟨false,121⟩⟩, ⟨⟨true,125⟩,⟨false,261⟩⟩,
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
        (hz : (⟨⟨true,951500447114⟩,⟨true,940928219924⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 2 bands d0 d1 θ :=
    enclose (p := 2) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,951500447114⟩,⟨true,940928219924⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA112) (ab := accB112)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z7B0
