import Discharge.CalEarly.P2Z96D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z96B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P2Z96D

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

private def midA : Iv := ⟨⟨false,14936171350529⟩,⟨false,14938251641982⟩⟩
private def halfA : Iv := ⟨⟨false,3802320162772⟩,⟨false,3802368373974⟩⟩
private def midB : Iv := ⟨⟨false,22755788458575⟩,⟨false,22757985293418⟩⟩
private def halfB : Iv := ⟨⟨false,4017296945268⟩,⟨false,4017365277467⟩⟩
private def midDiff : Iv := ⟨⟨true,7819733651438⟩,⟨true,7819617108044⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3894850545003⟩,⟨true,3894785391513⟩⟩,
    ⟨⟨false,129455068084⟩,⟨false,129455504161⟩⟩, ⟨⟨false,830213360⟩,⟨false,830311526⟩⟩,
    ⟨⟨true,15598241⟩,⟨true,15597204⟩⟩, ⟨⟨true,781052⟩,⟨true,780983⟩⟩,
    ⟨⟨false,14790⟩,⟨false,14796⟩⟩, ⟨⟨false,825⟩,⟨false,829⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3894787836650⟩,⟨false,3894848132242⟩⟩,
    ⟨⟨false,132080258352⟩,⟨false,132081261115⟩⟩, ⟨⟨false,1182907914⟩,⟨false,1183005866⟩⟩,
    ⟨⟨true,13610126⟩,⟨true,13609980⟩⟩, ⟨⟨true,1050873⟩,⟨true,1050774⟩⟩,
    ⟨⟨false,10867⟩,⟨false,10872⟩⟩, ⟨⟨false,1370⟩,⟨false,1374⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1189956648860⟩,⟨false,1190297298407⟩⟩, [
        ⟨⟨false,1183563038445⟩,⟨false,1183908038280⟩⟩,
        ⟨⟨true,122508934265⟩,⟨true,122394330206⟩⟩,
        ⟨⟨false,12737280687⟩,⟨false,12757982370⟩⟩, ⟨⟨true,1336844774⟩,⟨true,1333699520⟩⟩,
        ⟨⟨false,140478381⟩,⟨false,140918879⟩⟩, ⟨⟨true,14939584⟩,⟨true,14880665⟩⟩,
        ⟨⟨false,1584802⟩,⟨false,1592482⟩⟩, ⟨⟨true,170642⟩,⟨true,169636⟩⟩,
        ⟨⟨false,18233⟩,⟨false,18386⟩⟩, ⟨⟨true,2007⟩,⟨true,1949⟩⟩,
        ⟨⟨false,189⟩,⟨false,239⟩⟩, ⟨⟨true,49⟩,⟨false,1⟩⟩], [
        ⟨⟨false,1189956648860⟩,⟨false,1190297298407⟩⟩,
        ⟨⟨true,123178456663⟩,⟨true,123063813942⟩⟩,
        ⟨⟨false,12807799372⟩,⟨false,12828560127⟩⟩, ⟨⟨true,1344327335⟩,⟨true,1341169683⟩⟩,
        ⟨⟨false,141273990⟩,⟨false,141716497⟩⟩, ⟨⟨true,15025045⟩,⟨true,14965839⟩⟩,
        ⟨⟨false,1593963⟩,⟨false,1601683⟩⟩, ⟨⟨true,171635⟩,⟨true,170625⟩⟩,
        ⟨⟨false,18340⟩,⟨false,18496⟩⟩, ⟨⟨true,2023⟩,⟨true,1958⟩⟩,
        ⟨⟨false,190⟩,⟨false,239⟩⟩, ⟨⟨true,49⟩,⟨false,1⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,2004419995580⟩,⟨false,2004941890349⟩⟩, [
        ⟨⟨false,1995729376698⟩,⟨false,1996258066805⟩⟩,
        ⟨⟨true,183193867598⟩,⟨true,183010981815⟩⟩,
        ⟨⟨false,17317245754⟩,⟨false,17347592344⟩⟩, ⟨⟨true,1688044691⟩,⟨true,1683791965⟩⟩,
        ⟨⟨false,167532496⟩,⟨false,168089323⟩⟩, ⟨⟨true,17063102⟩,⟨true,16992507⟩⟩,
        ⟨⟨false,1751170⟩,⟨false,1760016⟩⟩, ⟨⟨true,183986⟩,⟨true,182838⟩⟩,
        ⟨⟨false,19270⟩,⟨false,19479⟩⟩, ⟨⟨true,2116⟩,⟨true,2009⟩⟩,
        ⟨⟨false,175⟩,⟨false,273⟩⟩, ⟨⟨true,81⟩,⟨false,17⟩⟩], [
        ⟨⟨false,2004419995580⟩,⟨false,2004941890349⟩⟩,
        ⟨⟨true,184038978885⟩,⟨true,183856052551⟩⟩,
        ⟨⟨false,17401333602⟩,⟨false,17431754962⟩⟩, ⟨⟨true,1696589009⟩,⟨true,1692321369⟩⟩,
        ⟨⟨false,168411566⟩,⟨false,168970698⟩⟩, ⟨⟨true,17155225⟩,⟨true,17084316⟩⟩,
        ⟨⟨false,1760862⟩,⟨false,1769749⟩⟩, ⟨⟨true,185024⟩,⟨true,183870⟩⟩,
        ⟨⟨false,19380⟩,⟨false,19591⟩⟩, ⟨⟨true,2132⟩,⟨true,2018⟩⟩,
        ⟨⟨false,176⟩,⟨false,274⟩⟩, ⟨⟨true,81⟩,⟨false,17⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2545497147727⟩,⟨false,2546105283244⟩⟩, [
        ⟨⟨false,2536222489123⟩,⟨false,2536838458287⟩⟩,
        ⟨⟨true,207913144180⟩,⟨true,207689637382⟩⟩,
        ⟨⟨false,18481657097⟩,⟨false,18515850215⟩⟩, ⟨⟨true,1744886420⟩,⟨true,1740343976⟩⟩,
        ⟨⟨false,170347967⟩,⟨false,170924828⟩⟩, ⟨⟨true,17207568⟩,⟨true,17135613⟩⟩,
        ⟨⟨false,1758556⟩,⟨false,1767521⟩⟩, ⟨⟨true,184403⟩,⟨true,183204⟩⟩,
        ⟨⟨false,19270⟩,⟨false,19527⟩⟩, ⟨⟨true,2148⟩,⟨true,1993⟩⟩,
        ⟨⟨false,159⟩,⟨false,305⟩⟩, ⟨⟨true,113⟩,⟨false,33⟩⟩], [
        ⟨⟨false,2545497147727⟩,⟨false,2546105283244⟩⟩,
        ⟨⟨true,208786623660⟩,⟨true,208563072660⟩⟩,
        ⟨⟨false,18567157092⟩,⟨false,18601428030⟩⟩, ⟨⟨true,1753502835⟩,⟨true,1748945167⟩⟩,
        ⟨⟨false,171230752⟩,⟨false,171809942⟩⟩, ⟨⟨true,17299889⟩,⟨true,17227619⟩⟩,
        ⟨⟨false,1768259⟩,⟨false,1777266⟩⟩, ⟨⟨true,185442⟩,⟨true,184237⟩⟩,
        ⟨⟨false,19380⟩,⟨false,19639⟩⟩, ⟨⟨true,2164⟩,⟨true,2002⟩⟩,
        ⟨⟨false,160⟩,⟨false,306⟩⟩, ⟨⟨true,113⟩,⟨false,33⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2894391591985⟩,⟨false,2895033511642⟩⟩, [
        ⟨⟨false,2885056887320⟩,⟨false,2885706835420⟩⟩,
        ⟨⟨true,213688868571⟩,⟨true,213440955643⟩⟩,
        ⟨⟨false,18601036115⟩,⟨false,18636232228⟩⟩, ⟨⟨true,1747666356⟩,⟨true,1743088396⟩⟩,
        ⟨⟨false,170414707⟩,⟨false,170992822⟩⟩, ⟨⟨true,17209314⟩,⟨true,17137278⟩⟩,
        ⟨⟨false,1758579⟩,⟨false,1767593⟩⟩, ⟨⟨true,184435⟩,⟨true,183188⟩⟩,
        ⟨⟨false,19254⟩,⟨false,19559⟩⟩, ⟨⟨true,2180⟩,⟨true,1977⟩⟩,
        ⟨⟨false,143⟩,⟨false,337⟩⟩, ⟨⟨true,145⟩,⟨false,49⟩⟩], [
        ⟨⟨false,2894391591985⟩,⟨false,2895033511642⟩⟩,
        ⟨⟨true,214563730706⟩,⟨true,214315770851⟩⟩,
        ⟨⟨false,18686569673⟩,⟨false,18721843855⟩⟩, ⟨⟨true,1756283626⟩,⟨true,1751690436⟩⟩,
        ⟨⟨false,171297514⟩,⟨false,171877956⟩⟩, ⟨⟨true,17301635⟩,⟨true,17229285⟩⟩,
        ⟨⟨false,1768282⟩,⟨false,1777338⟩⟩, ⟨⟨true,185474⟩,⟨true,184221⟩⟩,
        ⟨⟨false,19364⟩,⟨false,19671⟩⟩, ⟨⟨true,2196⟩,⟨true,1986⟩⟩,
        ⟨⟨false,144⟩,⟨false,338⟩⟩, ⟨⟨true,145⟩,⟨false,49⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,3112745911005⟩,⟨false,3113409815277⟩⟩, [
        ⟨⟨false,3103385328529⟩,⟨false,3104057392704⟩⟩,
        ⟨⟨true,210892470829⟩,⟨true,210629576957⟩⟩,
        ⟨⟨false,18652445104⟩,⟨false,18688059341⟩⟩, ⟨⟨true,1746586642⟩,⟨true,1741995369⟩⟩,
        ⟨⟨false,170439065⟩,⟨false,171017640⟩⟩, ⟨⟨true,17208757⟩,⟨true,17136664⟩⟩,
        ⟨⟨false,1758574⟩,⟨false,1767636⟩⟩, ⟨⟨true,184451⟩,⟨true,183156⟩⟩,
        ⟨⟨false,19238⟩,⟨false,19591⟩⟩, ⟨⟨true,2196⟩,⟨true,1945⟩⟩,
        ⟨⟨false,127⟩,⟨false,369⟩⟩, ⟨⟨true,161⟩,⟨false,81⟩⟩], [
        ⟨⟨false,3112745911005⟩,⟨false,3113409815277⟩⟩,
        ⟨⟨true,211766788021⟩,⟨true,211503850603⟩⟩,
        ⟨⟨false,18737990926⟩,⟨false,18773683294⟩⟩, ⟨⟨true,1755203625⟩,⟨true,1750597115⟩⟩,
        ⟨⟨false,171321876⟩,⟨false,171902782⟩⟩, ⟨⟨true,17301078⟩,⟨true,17228671⟩⟩,
        ⟨⟨false,1768277⟩,⟨false,1777381⟩⟩, ⟨⟨true,185490⟩,⟨true,184189⟩⟩,
        ⟨⟨false,19348⟩,⟨false,19703⟩⟩, ⟨⟨true,2212⟩,⟨true,1954⟩⟩,
        ⟨⟨false,128⟩,⟨false,370⟩⟩, ⟨⟨true,161⟩,⟨false,81⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩,
        ⟨⟨true,144⟩,⟨false,96⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,3245381426036⟩,⟨false,3246069543278⟩⟩, [
        ⟨⟨false,3235896748034⟩,⟨false,3236593356660⟩⟩,
        ⟨⟨true,205279346508⟩,⟨true,205007021606⟩⟩,
        ⟨⟨false,18899809699⟩,⟨false,18936146354⟩⟩, ⟨⟨true,1735283189⟩,⟨true,1730642253⟩⟩,
        ⟨⟨false,170972411⟩,⟨false,171554315⟩⟩, ⟨⟨true,17182903⟩,⟨true,17110565⟩⟩,
        ⟨⟨false,1759838⟩,⟨false,1768956⟩⟩, ⟨⟨true,184410⟩,⟨true,183066⟩⟩,
        ⟨⟨false,19222⟩,⟨false,19623⟩⟩, ⟨⟨true,2212⟩,⟨true,1913⟩⟩,
        ⟨⟨false,111⟩,⟨false,401⟩⟩, ⟨⟨true,177⟩,⟨false,113⟩⟩], [
        ⟨⟨false,3245381426036⟩,⟨false,3246069543278⟩⟩,
        ⟨⟨true,206147992026⟩,⟨true,205875632169⟩⟩,
        ⟨⟨false,18985623259⟩,⟨false,19022037901⟩⟩, ⟨⟨true,1743887195⟩,⟨true,1739230984⟩⟩,
        ⟨⟨false,171855867⟩,⟨false,172440104⟩⟩, ⟨⟨true,17275188⟩,⟨true,17202536⟩⟩,
        ⟨⟨false,1769543⟩,⟨false,1778703⟩⟩, ⟨⟨true,185448⟩,⟨true,184099⟩⟩,
        ⟨⟨false,19332⟩,⟨false,19735⟩⟩, ⟨⟨true,2228⟩,⟨true,1922⟩⟩,
        ⟨⟨false,112⟩,⟨false,402⟩⟩, ⟨⟨true,177⟩,⟨false,113⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩,
        ⟨⟨true,160⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,3323581069789⟩,⟨false,3324289971891⟩⟩, [
        ⟨⟨false,3313890232074⟩,⟨false,3314607944156⟩⟩,
        ⟨⟨true,199656655990⟩,⟨true,199378284708⟩⟩,
        ⟨⟨false,19310841748⟩,⟨false,19347969166⟩⟩, ⟨⟨true,1704820368⟩,⟨true,1700098098⟩⟩,
        ⟨⟨false,173259907⟩,⟨false,173850045⟩⟩, ⟨⟨true,17008988⟩,⟨true,16935810⟩⟩,
        ⟨⟨false,1773201⟩,⟨false,1782433⟩⟩, ⟨⟨true,183393⟩,⟨true,181997⟩⟩,
        ⟨⟨false,19281⟩,⟨false,19730⟩⟩, ⟨⟨true,2227⟩,⟨true,1880⟩⟩, ⟨⟨false,95⟩,⟨false,433⟩⟩,
        ⟨⟨true,193⟩,⟨false,145⟩⟩], [
        ⟨⟨false,3323581069789⟩,⟨false,3324289971891⟩⟩,
        ⟨⟨true,200510023244⟩,⟨true,200231626441⟩⟩,
        ⟨⟨false,19397802792⟩,⟨false,19435008199⟩⟩, ⟨⟨true,1713337110⟩,⟨true,1708599496⟩⟩,
        ⟨⟨false,174150077⟩,⟨false,174742563⟩⟩, ⟨⟨true,17100753⟩,⟨true,17027254⟩⟩,
        ⟨⟨false,1782947⟩,⟨false,1792221⟩⟩, ⟨⟨true,184428⟩,⟨true,183025⟩⟩,
        ⟨⟨false,19391⟩,⟨false,19842⟩⟩, ⟨⟨true,2243⟩,⟨true,1889⟩⟩, ⟨⟨false,96⟩,⟨false,434⟩⟩,
        ⟨⟨true,193⟩,⟨false,145⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩, ⟨⟨true,176⟩,⟨false,160⟩⟩,
        ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,3368331434139⟩,⟨false,3369056016959⟩⟩, [
        ⟨⟨false,3358406485067⟩,⟨false,3359140105949⟩⟩,
        ⟨⟨true,195116058936⟩,⟨true,194833773162⟩⟩,
        ⟨⟨false,19777226683⟩,⟨false,19815053051⟩⟩, ⟨⟨true,1656576591⟩,⟨true,1651754031⟩⟩,
        ⟨⟨false,178285192⟩,⟨false,178888515⟩⟩, ⟨⟨true,16482006⟩,⟨true,16407067⟩⟩,
        ⟨⟨false,1828818⟩,⟨false,1838299⟩⟩, ⟨⟨true,177506⟩,⟨true,176038⟩⟩,
        ⟨⟨false,19890⟩,⟨false,20390⟩⟩, ⟨⟨true,2182⟩,⟨true,1787⟩⟩, ⟨⟨false,80⟩,⟨false,466⟩⟩,
        ⟨⟨true,209⟩,⟨false,177⟩⟩], [
        ⟨⟨false,3368331434139⟩,⟨false,3369056016959⟩⟩,
        ⟨⟨true,195945209584⟩,⟨true,195662905388⟩⟩,
        ⟨⟨false,19866710327⟩,⟨false,19904615315⟩⟩, ⟨⟨true,1664828752⟩,⟨true,1659990662⟩⟩,
        ⟨⟨false,179203291⟩,⟨false,179809000⟩⟩, ⟨⟨true,16570805⟩,⟨true,16495537⟩⟩,
        ⟨⟨false,1838880⟩,⟨false,1848407⟩⟩, ⟨⟨true,178508⟩,⟨true,177029⟩⟩,
        ⟨⟨false,20003⟩,⟨false,20504⟩⟩, ⟨⟨true,2197⟩,⟨true,1794⟩⟩, ⟨⟨false,81⟩,⟨false,467⟩⟩,
        ⟨⟨true,209⟩,⟨false,177⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩, ⟨⟨true,192⟩,⟨false,192⟩⟩,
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
    ⟨true, ⟨⟨false,3209875594462⟩,⟨false,3211256022117⟩⟩, [
        ⟨⟨false,3191748988424⟩,⟨false,3193135723602⟩⟩,
        ⟨⟨true,338829009320⟩,⟨true,338464083130⟩⟩,
        ⟨⟨false,36110095956⟩,⟨false,36173874656⟩⟩, ⟨⟨true,3884788487⟩,⟨true,3875105456⟩⟩,
        ⟨⟨false,418187624⟩,⟨false,419557665⟩⟩, ⟨⟨true,45556722⟩,⟨true,45370732⟩⟩,
        ⟨⟨false,4947365⟩,⟨false,4971972⟩⟩, ⟨⟨true,545260⟩,⟨true,542039⟩⟩,
        ⟨⟨false,59638⟩,⟨false,60082⟩⟩, ⟨⟨true,6663⟩,⟨true,6574⟩⟩,
        ⟨⟨false,707⟩,⟨false,763⟩⟩, ⟨⟨true,107⟩,⟨true,56⟩⟩], [
        ⟨⟨false,3209875594462⟩,⟨false,3211256022117⟩⟩,
        ⟨⟨true,340775050235⟩,⟨true,340409376115⟩⟩,
        ⟨⟨false,36320031652⟩,⟨false,36384053729⟩⟩, ⟨⟨true,3907610939⟩,⟨true,3897882876⟩⟩,
        ⟨⟨false,420671433⟩,⟨false,422048517⟩⟩, ⟨⟨true,45829882⟩,⟨true,45642877⟩⟩,
        ⟨⟨false,4977318⟩,⟨false,5002066⟩⟩, ⟨⟨true,548591⟩,⟨true,545350⟩⟩,
        ⟨⟨false,60005⟩,⟨false,60453⟩⟩, ⟨⟨true,6705⟩,⟨true,6615⟩⟩,
        ⟨⟨false,712⟩,⟨false,767⟩⟩, ⟨⟨true,108⟩,⟨true,57⟩⟩, ⟨⟨true,13⟩,⟨false,37⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,4878449801197⟩,⟨false,4880429136304⟩⟩, [
        ⟨⟨false,4855328135282⟩,⟨false,4857317067198⟩⟩,
        ⟨⟨true,466962350993⟩,⟨true,466436658432⟩⟩,
        ⟨⟨false,46070193512⟩,⟨false,46156185320⟩⟩, ⟨⟨true,4671118410⟩,⟨true,4658862169⟩⟩,
        ⟨⟨false,480494137⟩,⟨false,482139308⟩⟩, ⟨⟨true,50584832⟩,⟨true,50370672⟩⟩,
        ⟨⟨false,5352037⟩,⟨false,5379482⟩⟩, ⟨⟨true,578561⟩,⟨true,575034⟩⟩,
        ⟨⟨false,62331⟩,⟨false,62839⟩⟩, ⟨⟨true,6916⟩,⟨true,6775⟩⟩,
        ⟨⟨false,704⟩,⟨false,808⟩⟩, ⟨⟨true,139⟩,⟨true,40⟩⟩], [
        ⟨⟨false,4878449801197⟩,⟨false,4880429136304⟩⟩,
        ⟨⟨true,469301619515⟩,⟨true,468775021494⟩⟩,
        ⟨⟨false,46311378085⟩,⟨false,46397661154⟩⟩, ⟨⟨true,4696455452⟩,⟨true,4684147312⟩⟩,
        ⟨⟨false,483180923⟩,⟨false,484833954⟩⟩, ⟨⟨true,50874642⟩,⟨true,50659374⟩⟩,
        ⟨⟨false,5383351⟩,⟨false,5410944⟩⟩, ⟨⟨true,582003⟩,⟨true,578457⟩⟩,
        ⟨⟨false,62707⟩,⟨false,63218⟩⟩, ⟨⟨true,6958⟩,⟨true,6818⟩⟩,
        ⟨⟨false,709⟩,⟨false,812⟩⟩, ⟨⟨true,140⟩,⟨true,41⟩⟩, ⟨⟨true,29⟩,⟨false,69⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,5717421901309⟩,⟨false,5719643324396⟩⟩, [
        ⟨⟨false,5693321158812⟩,⟨false,5695553355178⟩⟩,
        ⟨⟨true,506862458279⟩,⟨true,506267034728⟩⟩,
        ⟨⟨false,48022594024⟩,⟨false,48115196631⟩⟩, ⟨⟨true,4769933339⟩,⟨true,4757167088⟩⟩,
        ⟨⟨false,485558076⟩,⟨false,487239530⟩⟩, ⟨⟨true,50853210⟩,⟨true,50636543⟩⟩,
        ⟨⟨false,5366206⟩,⟨false,5393844⟩⟩, ⟨⟨true,579360⟩,⟨true,575779⟩⟩,
        ⟨⟨false,62351⟩,⟨false,62907⟩⟩, ⟨⟨true,6948⟩,⟨true,6759⟩⟩,
        ⟨⟨false,688⟩,⟨false,840⟩⟩, ⟨⟨true,171⟩,⟨true,24⟩⟩], [
        ⟨⟨false,5717421901309⟩,⟨false,5719643324396⟩⟩,
        ⟨⟨true,509251056112⟩,⟨true,508654695079⟩⟩,
        ⟨⟨false,48266318067⟩,⟨false,48359218630⟩⟩, ⟨⟨true,4795404360⟩,⟨true,4782585571⟩⟩,
        ⟨⟨false,488251977⟩,⟨false,489941340⟩⟩, ⟨⟨true,51143407⟩,⟨true,50925632⟩⟩,
        ⟨⟨false,5397539⟩,⟨false,5425330⟩⟩, ⟨⟨true,582804⟩,⟨true,579204⟩⟩,
        ⟨⟨false,62727⟩,⟨false,63286⟩⟩, ⟨⟨true,6990⟩,⟨true,6802⟩⟩,
        ⟨⟨false,693⟩,⟨false,844⟩⟩, ⟨⟨true,172⟩,⟨true,25⟩⟩, ⟨⟨true,45⟩,⟨false,101⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,6125453775511⟩,⟨false,6127764522608⟩⟩, [
        ⟨⟨false,6101272887933⟩,⟨false,6103594582430⟩⟩,
        ⟨⟨true,514178840639⟩,⟨true,513553250655⟩⟩,
        ⟨⟨false,48182030184⟩,⟨false,48275943794⟩⟩, ⟨⟨true,4773811113⟩,⟨true,4760996065⟩⟩,
        ⟨⟨false,485654934⟩,⟨false,487338171⟩⟩, ⟨⟨true,50855824⟩,⟨true,50639059⟩⟩,
        ⟨⟨false,5366253⟩,⟨false,5393941⟩⟩, ⟨⟨true,579392⟩,⟨true,575763⟩⟩,
        ⟨⟨false,62335⟩,⟨false,62939⟩⟩, ⟨⟨true,6980⟩,⟨true,6743⟩⟩,
        ⟨⟨false,672⟩,⟨false,872⟩⟩, ⟨⟨true,203⟩,⟨true,8⟩⟩], [
        ⟨⟨false,6125453775511⟩,⟨false,6127764522608⟩⟩,
        ⟨⟨true,516569368148⟩,⟨true,515942835320⟩⟩,
        ⟨⟨false,48425802913⟩,⟨false,48520014871⟩⟩, ⟨⟨true,4799283428⟩,⟨true,4786415819⟩⟩,
        ⟨⟨false,488348870⟩,⟨false,490040017⟩⟩, ⟨⟨true,51146023⟩,⟨true,50928149⟩⟩,
        ⟨⟨false,5397586⟩,⟨false,5425427⟩⟩, ⟨⟨true,582836⟩,⟨true,579188⟩⟩,
        ⟨⟨false,62711⟩,⟨false,63318⟩⟩, ⟨⟨true,7022⟩,⟨true,6786⟩⟩,
        ⟨⟨false,677⟩,⟨false,876⟩⟩, ⟨⟨true,204⟩,⟨true,9⟩⟩, ⟨⟨true,61⟩,⟨false,133⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,6317395244521⟩,⟨false,6319749224594⟩⟩, [
        ⟨⟨false,6293193346262⟩,⟨false,6295558380193⟩⟩,
        ⟨⟨true,511873462283⟩,⟨true,511234600115⟩⟩,
        ⟨⟨false,48223777885⟩,⟨false,48318016061⟩⟩, ⟨⟨true,4772939940⟩,⟨true,4760114779⟩⟩,
        ⟨⟨false,485674561⟩,⟨false,487358155⟩⟩, ⟨⟨true,50855378⟩,⟨true,50638561⟩⟩,
        ⟨⟨false,5366244⟩,⟨false,5393981⟩⟩, ⟨⟨true,579409⟩,⟨true,575732⟩⟩,
        ⟨⟨false,62319⟩,⟨false,62971⟩⟩, ⟨⟨true,6997⟩,⟨true,6712⟩⟩,
        ⟨⟨false,656⟩,⟨false,904⟩⟩, ⟨⟨true,220⟩,⟨false,23⟩⟩], [
        ⟨⟨false,6317395244521⟩,⟨false,6319749224594⟩⟩,
        ⟨⟨true,514263550360⟩,⟨true,513623747872⟩⟩,
        ⟨⟨false,48467560516⟩,⟨false,48562097046⟩⟩, ⟨⟨true,4798412019⟩,⟨true,4785534299⟩⟩,
        ⟨⟨false,488368501⟩,⟨false,490060006⟩⟩, ⟨⟨true,51145577⟩,⟨true,50927651⟩⟩,
        ⟨⟨false,5397577⟩,⟨false,5425467⟩⟩, ⟨⟨true,582853⟩,⟨true,579157⟩⟩,
        ⟨⟨false,62695⟩,⟨false,63350⟩⟩, ⟨⟨true,7039⟩,⟨true,6755⟩⟩,
        ⟨⟨false,661⟩,⟨false,908⟩⟩, ⟨⟨true,221⟩,⟨false,22⟩⟩, ⟨⟨true,77⟩,⟨false,165⟩⟩,
        ⟨⟨true,145⟩,⟨false,95⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,6404725912809⟩,⟨false,6407108684892⟩⟩, [
        ⟨⟨false,6380442724706⟩,⟨false,6382836763444⟩⟩,
        ⟨⟨true,508189343011⟩,⟨true,507544456386⟩⟩,
        ⟨⟨false,48385821308⟩,⟨false,48480530779⟩⟩, ⟨⟨true,4765534063⟩,⟨true,4752678990⟩⟩,
        ⟨⟨false,486024784⟩,⟨false,487710380⟩⟩, ⟨⟨true,50838328⟩,⟨true,50621354⟩⟩,
        ⟨⟨false,5367071⟩,⟨false,5394866⟩⟩, ⟨⟨true,579390⟩,⟨true,575664⟩⟩,
        ⟨⟨false,62303⟩,⟨false,63003⟩⟩, ⟨⟨true,7013⟩,⟨true,6680⟩⟩,
        ⟨⟨false,640⟩,⟨false,936⟩⟩, ⟨⟨true,236⟩,⟨false,55⟩⟩], [
        ⟨⟨false,6404725912809⟩,⟨false,6407108684892⟩⟩,
        ⟨⟨true,510575716290⟩,⟨true,509929893837⟩⟩,
        ⟨⟨false,48629779702⟩,⟨false,48724787442⟩⟩, ⟨⟨true,4790997578⟩,⟨true,4778089934⟩⟩,
        ⟨⟨false,488719152⟩,⟨false,490412659⟩⟩, ⟨⟨true,51128506⟩,⟨true,50910422⟩⟩,
        ⟨⟨false,5398405⟩,⟨false,5426352⟩⟩, ⟨⟨true,582834⟩,⟨true,579089⟩⟩,
        ⟨⟨false,62679⟩,⟨false,63382⟩⟩, ⟨⟨true,7055⟩,⟨true,6723⟩⟩,
        ⟨⟨false,645⟩,⟨false,940⟩⟩, ⟨⟨true,237⟩,⟨false,54⟩⟩, ⟨⟨true,93⟩,⟨false,197⟩⟩,
        ⟨⟨true,161⟩,⟨false,127⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,6443159310992⟩,⟨false,6445558842323⟩⟩, [
        ⟨⟨false,6418773083346⟩,⟨false,6421184027959⟩⟩,
        ⟨⟨true,505402728502⟩,⟨true,504754988491⟩⟩,
        ⟨⟨false,48591268677⟩,⟨false,48686364566⟩⟩, ⟨⟨true,4750172018⟩,⟨true,4737276422⟩⟩,
        ⟨⟨false,487189353⟩,⟨false,488878851⟩⟩, ⟨⟨true,50748897⟩,⟨true,50531513⟩⟩,
        ⟨⟨false,5374005⟩,⟨false,5401879⟩⟩, ⟨⟨true,578867⟩,⟨true,575089⟩⟩,
        ⟨⟨false,62322⟩,⟨false,63070⟩⟩, ⟨⟨true,7029⟩,⟨true,6648⟩⟩,
        ⟨⟨false,624⟩,⟨false,968⟩⟩, ⟨⟨true,252⟩,⟨false,87⟩⟩], [
        ⟨⟨false,6443159310992⟩,⟨false,6445558842323⟩⟩,
        ⟨⟨true,507781397312⟩,⟨true,507132725686⟩⟩,
        ⟨⟨false,48835811143⟩,⟨false,48931205422⟩⟩, ⟨⟨true,4775590662⟩,⟨true,4762642463⟩⟩,
        ⟨⟨false,489887210⟩,⟨false,491584622⟩⟩, ⟨⟨true,51038800⟩,⟨true,50820303⟩⟩,
        ⟨⟨false,5405363⟩,⟨false,5433389⟩⟩, ⟨⟨true,582309⟩,⟨true,578510⟩⟩,
        ⟨⟨false,62698⟩,⟨false,63449⟩⟩, ⟨⟨true,7071⟩,⟨true,6691⟩⟩,
        ⟨⟨false,629⟩,⟨false,972⟩⟩, ⟨⟨true,253⟩,⟨false,86⟩⟩, ⟨⟨true,109⟩,⟨false,229⟩⟩,
        ⟨⟨true,177⟩,⟨false,159⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,6459519741007⟩,⟨false,6461928178206⟩⟩, [
        ⟨⟨false,6435045523645⟩,⟨false,6437465445672⟩⟩,
        ⟨⟨true,503719748211⟩,⟨true,503070441903⟩⟩,
        ⟨⟨false,48766562413⟩,⟨false,48861912166⟩⟩, ⟨⟨true,4731783744⟩,⟨true,4718850525⟩⟩,
        ⟨⟨false,489132096⟩,⟨false,490826655⟩⟩, ⟨⟨true,50542202⟩,⟨true,50324151⟩⟩,
        ⟨⟨false,5396129⟩,⟨false,5424126⟩⟩, ⟨⟨true,576502⟩,⟨true,572667⟩⟩,
        ⟨⟨false,62558⟩,⟨false,63354⟩⟩, ⟨⟨true,7025⟩,⟨true,6596⟩⟩,
        ⟨⟨false,608⟩,⟨false,1000⟩⟩, ⟨⟨true,268⟩,⟨false,119⟩⟩], [
        ⟨⟨false,6459519741007⟩,⟨false,6461928178206⟩⟩,
        ⟨⟨true,506089186039⟩,⟨true,505438951143⟩⟩,
        ⟨⟨false,49012080114⟩,⟨false,49107728621⟩⟩, ⟨⟨true,4757098621⟩,⟨true,4744112708⟩⟩,
        ⟨⟨false,491841073⟩,⟨false,493543558⟩⟩, ⟨⟨true,50830905⟩,⟨true,50611740⟩⟩,
        ⟨⟨false,5427617⟩,⟨false,5455767⟩⟩, ⟨⟨true,579930⟩,⟨true,576075⟩⟩,
        ⟨⟨false,62934⟩,⟨false,63734⟩⟩, ⟨⟨true,7067⟩,⟨true,6639⟩⟩,
        ⟨⟨false,613⟩,⟨false,1004⟩⟩, ⟨⟨true,269⟩,⟨false,118⟩⟩, ⟨⟨true,125⟩,⟨false,261⟩⟩,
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
        (hz : (⟨⟨false,930355992734⟩,⟨false,940928219924⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 2 bands d0 d1 θ :=
    enclose (p := 2) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,930355992734⟩,⟨false,940928219924⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA112) (ab := accB112)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z96B0
