import Discharge.CalEarly.P2Z89D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z89B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P2Z89D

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

private def midA : Iv := ⟨⟨false,14909129947203⟩,⟨false,14911209901931⟩⟩
private def halfA : Iv := ⟨⟨false,3801694001253⟩,⟨false,3801742132218⟩⟩
private def midB : Iv := ⟨⟨false,22727233060166⟩,⟨false,22729429414758⟩⟩
private def halfB : Iv := ⟨⟨false,4016409111706⟩,⟨false,4016477380614⟩⟩
private def midDiff : Iv := ⟨⟨true,7818219512829⟩,⟨true,7818103112961⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3894066636193⟩,⟨true,3894002291763⟩⟩,
    ⟨⟨false,129449412317⟩,⟨false,129449846546⟩⟩, ⟨⟨false,828942995⟩,⟨false,829041126⟩⟩,
    ⟨⟨true,15611155⟩,⟨true,15610119⟩⟩, ⟨⟨true,780229⟩,⟨true,780161⟩⟩,
    ⟨⟨false,14812⟩,⟨false,14818⟩⟩, ⟨⟨false,824⟩,⟨false,828⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3894004351073⟩,⟨false,3894064609280⟩⟩,
    ⟨⟨false,132067237492⟩,⟨false,132068238238⟩⟩, ⟨⟨false,1181634849⟩,⟨false,1181732770⟩⟩,
    ⟨⟨true,13611463⟩,⟨true,13611318⟩⟩, ⟨⟨true,1049646⟩,⟨true,1049547⟩⟩,
    ⟨⟨false,10878⟩,⟨false,10882⟩⟩, ⟨⟨false,1367⟩,⟨false,1371⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1186139242303⟩,⟨false,1186478364610⟩⟩, [
        ⟨⟨false,1179760226096⟩,⟨false,1180103600245⟩⟩,
        ⟨⟨true,122172412732⟩,⟨true,122059104281⟩⟩,
        ⟨⟨false,12708361343⟩,⟨false,12728817665⟩⟩, ⟨⟨true,1334398009⟩,⟨true,1331289250⟩⟩,
        ⟨⟨false,140288926⟩,⟨false,140724526⟩⟩, ⟨⟨true,14925654⟩,⟨true,14867361⟩⟩,
        ⟨⟨false,1584100⟩,⟨false,1591701⟩⟩, ⟨⟨true,170632⟩,⟨true,169638⟩⟩,
        ⟨⟨false,18240⟩,⟨false,18394⟩⟩, ⟨⟨true,2010⟩,⟨true,1950⟩⟩,
        ⟨⟨false,190⟩,⟨false,239⟩⟩, ⟨⟨true,49⟩,⟨true,0⟩⟩], [
        ⟨⟨false,1186139242303⟩,⟨false,1186478364610⟩⟩,
        ⟨⟨true,122840721219⟩,⟨true,122727370028⟩⟩,
        ⟨⟨false,12778784078⟩,⟨false,12799299286⟩⟩, ⟨⟨true,1341873725⟩,⟨true,1338752644⟩⟩,
        ⟨⟨false,141084169⟩,⟨false,141521765⟩⟩, ⟨⟨true,15011118⟩,⟨true,14952526⟩⟩,
        ⟨⟨false,1593261⟩,⟨false,1600909⟩⟩, ⟨⟨true,171628⟩,⟨true,170625⟩⟩,
        ⟨⟨false,18348⟩,⟨false,18504⟩⟩, ⟨⟨true,2023⟩,⟨true,1960⟩⟩,
        ⟨⟨false,191⟩,⟨false,239⟩⟩, ⟨⟨true,49⟩,⟨true,0⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1998717256525⟩,⟨false,1999236924366⟩⟩, [
        ⟨⟨false,1990043592159⟩,⟨false,1990569909774⟩⟩,
        ⟨⟨true,182756192606⟩,⟨true,182575387384⟩⟩,
        ⟨⟨false,17283705847⟩,⟨false,17313698133⟩⟩, ⟨⟨true,1685454701⟩,⟨true,1681250141⟩⟩,
        ⟨⟨false,167349691⟩,⟨false,167900487⟩⟩, ⟨⟨true,17050880⟩,⟨true,16981013⟩⟩,
        ⟨⟨false,1750713⟩,⟨false,1759469⟩⟩, ⟨⟨true,184003⟩,⟨true,182869⟩⟩,
        ⟨⟨false,19279⟩,⟨false,19487⟩⟩, ⟨⟨true,2119⟩,⟨true,2010⟩⟩,
        ⟨⟨false,176⟩,⟨false,273⟩⟩, ⟨⟨true,81⟩,⟨false,16⟩⟩], [
        ⟨⟨false,1998717256525⟩,⟨false,1999236924366⟩⟩,
        ⟨⟨true,183600022266⟩,⟨true,183419170907⟩⟩,
        ⟨⟨false,17367700831⟩,⟨false,17397767672⟩⟩, ⟨⟨true,1693993052⟩,⟨true,1689773667⟩⟩,
        ⟨⟨false,168228509⟩,⟨false,168781607⟩⟩, ⟨⟨true,17143021⟩,⟨true,17072826⟩⟩,
        ⟨⟨false,1760406⟩,⟨false,1769211⟩⟩, ⟨⟨true,185043⟩,⟨true,183897⟩⟩,
        ⟨⟨false,19392⟩,⟨false,19599⟩⟩, ⟨⟨true,2134⟩,⟨true,2020⟩⟩,
        ⟨⟨false,177⟩,⟨false,273⟩⟩, ⟨⟨true,81⟩,⟨false,16⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2539030936932⟩,⟨false,2539636549025⟩⟩, [
        ⟨⟨false,2529772835166⟩,⟨false,2530386117469⟩⟩,
        ⟨⟨true,207467235200⟩,⟨true,207246278204⟩⟩,
        ⟨⟨false,18448948183⟩,⟨false,18482747868⟩⟩, ⟨⟨true,1742389429⟩,⟨true,1737897658⟩⟩,
        ⟨⟨false,170172560⟩,⟨false,170743245⟩⟩, ⟨⟨true,17195847⟩,⟨true,17124627⟩⟩,
        ⟨⟨false,1758133⟩,⟨false,1767008⟩⟩, ⟨⟨true,184423⟩,⟨true,183236⟩⟩,
        ⟨⟨false,19279⟩,⟨false,19535⟩⟩, ⟨⟨true,2151⟩,⟨true,1994⟩⟩,
        ⟨⟨false,160⟩,⟨false,305⟩⟩, ⟨⟨true,113⟩,⟨false,32⟩⟩], [
        ⟨⟨false,2539030936932⟩,⟨false,2539636549025⟩⟩,
        ⟨⟨true,208339480437⟩,⟨true,208118473269⟩⟩,
        ⟨⟨false,18534358980⟩,⟨false,18568236271⟩⟩, ⟨⟨true,1751000131⟩,⟨true,1746493223⟩⟩,
        ⟨⟨false,171055106⟩,⟨false,171628117⟩⟩, ⟨⟨true,17288184⟩,⟨true,17216635⟩⟩,
        ⟨⟨false,1767836⟩,⟨false,1776758⟩⟩, ⟨⟨true,185463⟩,⟨true,184264⟩⟩,
        ⟨⟨false,19392⟩,⟨false,19647⟩⟩, ⟨⟨true,2166⟩,⟨true,2004⟩⟩,
        ⟨⟨false,161⟩,⟨false,305⟩⟩, ⟨⟨true,113⟩,⟨false,32⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2887752115720⟩,⟨false,2888391389592⟩⟩, [
        ⟨⟨false,2878433706677⟩,⟨false,2879080842186⟩⟩,
        ⟨⟨true,213257666589⟩,⟨true,213012578892⟩⟩,
        ⟨⟨false,18568856278⟩,⟨false,18603652138⟩⟩, ⟨⟨true,1745186253⟩,⟨true,1740659105⟩⟩,
        ⟨⟨false,170239830⟩,⟨false,170811770⟩⟩, ⟨⟨true,17197609⟩,⟨true,17126308⟩⟩,
        ⟨⟨false,1758156⟩,⟨false,1767081⟩⟩, ⟨⟨true,184455⟩,⟨true,183220⟩⟩,
        ⟨⟨false,19263⟩,⟨false,19567⟩⟩, ⟨⟨true,2183⟩,⟨true,1978⟩⟩,
        ⟨⟨false,144⟩,⟨false,337⟩⟩, ⟨⟨true,145⟩,⟨false,48⟩⟩], [
        ⟨⟨false,2887752115720⟩,⟨false,2888391389592⟩⟩,
        ⟨⟨true,214131302985⟩,⟨true,213886162344⟩⟩,
        ⟨⟨false,18654300901⟩,⟨false,18689174622⟩⟩, ⟨⟨true,1753797823⟩,⟨true,1749255523⟩⟩,
        ⟨⟨false,171122398⟩,⟨false,171696663⟩⟩, ⟨⟨true,17289947⟩,⟨true,17218317⟩⟩,
        ⟨⟨false,1767859⟩,⟨false,1776831⟩⟩, ⟨⟨true,185495⟩,⟨true,184248⟩⟩,
        ⟨⟨false,19376⟩,⟨false,19679⟩⟩, ⟨⟨true,2198⟩,⟨true,1988⟩⟩,
        ⟨⟨false,145⟩,⟨false,337⟩⟩, ⟨⟨true,145⟩,⟨false,48⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,3106199989453⟩,⟨false,3106861189523⟩⟩, [
        ⟨⟨false,3096855839001⟩,⟨false,3097525029359⟩⟩,
        ⟨⟨true,210471351898⟩,⟨true,210211440733⟩⟩,
        ⟨⟨false,18619997856⟩,⟨false,18655206780⟩⟩, ⟨⟨true,1744114107⟩,⟨true,1739573807⟩⟩,
        ⟨⟨false,170263973⟩,⟨false,170836370⟩⟩, ⟨⟨true,17197059⟩,⟨true,17125701⟩⟩,
        ⟨⟨false,1758150⟩,⟨false,1767124⟩⟩, ⟨⟨true,184471⟩,⟨true,183188⟩⟩,
        ⟨⟨false,19247⟩,⟨false,19599⟩⟩, ⟨⟨true,2199⟩,⟨true,1946⟩⟩,
        ⟨⟨false,128⟩,⟨false,369⟩⟩, ⟨⟨true,161⟩,⟨false,80⟩⟩], [
        ⟨⟨false,3106199989453⟩,⟨false,3106861189523⟩⟩,
        ⟨⟨true,211344447187⟩,⟨true,211084486432⟩⟩,
        ⟨⟨false,18705454634⟩,⟨false,18740741481⟩⟩, ⟨⟨true,1752725387⟩,⟨true,1748169939⟩⟩,
        ⟨⟨false,171146546⟩,⟨false,171721268⟩⟩, ⟨⟨true,17289396⟩,⟨true,17217709⟩⟩,
        ⟨⟨false,1767853⟩,⟨false,1776874⟩⟩, ⟨⟨true,185511⟩,⟨true,184216⟩⟩,
        ⟨⟨false,19360⟩,⟨false,19711⟩⟩, ⟨⟨true,2214⟩,⟨true,1956⟩⟩,
        ⟨⟨false,129⟩,⟨false,369⟩⟩, ⟨⟨true,161⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩,
        ⟨⟨true,144⟩,⟨false,96⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,3239016448577⟩,⟨false,3239701844710⟩⟩, [
        ⟨⟨false,3229548337017⟩,⟨false,3230242050742⟩⟩,
        ⟨⟨true,204857614473⟩,⟨true,204588358780⟩⟩,
        ⟨⟨false,18867102397⟩,⟨false,18903025372⟩⟩, ⟨⟨true,1732834797⟩,⟨true,1728245414⟩⟩,
        ⟨⟨false,170795630⟩,⟨false,171371322⟩⟩, ⟨⟨true,17171311⟩,⟨true,17099710⟩⟩,
        ⟨⟨false,1759406⟩,⟨false,1768438⟩⟩, ⟨⟨true,184431⟩,⟨true,183098⟩⟩,
        ⟨⟨false,19231⟩,⟨false,19631⟩⟩, ⟨⟨true,2215⟩,⟨true,1914⟩⟩,
        ⟨⟨false,112⟩,⟨false,401⟩⟩, ⟨⟨true,177⟩,⟨false,112⟩⟩], [
        ⟨⟨false,3239016448577⟩,⟨false,3239701844710⟩⟩,
        ⟨⟨true,205725050361⟩,⟨true,205455753583⟩⟩,
        ⟨⟨false,18952826061⟩,⟨false,18988826808⟩⟩, ⟨⟨true,1741433152⟩,⟨true,1736828586⟩⟩,
        ⟨⟨false,171678847⟩,⟨false,172256859⟩⟩, ⟨⟨true,17263616⟩,⟨true,17191686⟩⟩,
        ⟨⟨false,1769110⟩,⟨false,1778190⟩⟩, ⟨⟨true,185470⟩,⟨true,184126⟩⟩,
        ⟨⟨false,19344⟩,⟨false,19743⟩⟩, ⟨⟨true,2230⟩,⟨true,1924⟩⟩,
        ⟨⟨false,113⟩,⟨false,401⟩⟩, ⟨⟨true,177⟩,⟨false,112⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩,
        ⟨⟨true,160⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,3317396787354⟩,⟨false,3318102981626⟩⟩, [
        ⟨⟨false,3307722354249⟩,⟨false,3308437181045⟩⟩,
        ⟨⟨true,199226209300⟩,⟨true,198950951903⟩⟩,
        ⟨⟨false,19278465797⟩,⟨false,19315172226⟩⟩, ⟨⟨true,1702369502⟩,⟨true,1697699644⟩⟩,
        ⟨⟨false,173081692⟩,⟨false,173665529⟩⟩, ⟨⟨true,16997626⟩,⟨true,16925193⟩⟩,
        ⟨⟨false,1772744⟩,⟨false,1781885⟩⟩, ⟨⟨true,183414⟩,⟨true,182030⟩⟩,
        ⟨⟨false,19290⟩,⟨false,19738⟩⟩, ⟨⟨true,2230⟩,⟨true,1881⟩⟩, ⟨⟨false,96⟩,⟨false,433⟩⟩,
        ⟨⟨true,193⟩,⟨false,144⟩⟩], [
        ⟨⟨false,3317396787354⟩,⟨false,3318102981626⟩⟩,
        ⟨⟨true,200078365996⟩,⟨true,199803076820⟩⟩,
        ⟨⟨false,19365336199⟩,⟨false,19402120408⟩⟩, ⟨⟨true,1710880708⟩,⟨true,1706195599⟩⟩,
        ⟨⟨false,173971609⟩,⟨false,174557779⟩⟩, ⟨⟨true,17089413⟩,⟨true,17016645⟩⟩,
        ⟨⟨false,1782489⟩,⟨false,1791680⟩⟩, ⟨⟨true,184452⟩,⟨true,183056⟩⟩,
        ⟨⟨false,19403⟩,⟨false,19850⟩⟩, ⟨⟨true,2245⟩,⟨true,1891⟩⟩, ⟨⟨false,97⟩,⟨false,433⟩⟩,
        ⟨⟨true,193⟩,⟨false,144⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩, ⟨⟨true,176⟩,⟨false,160⟩⟩,
        ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,3362293390821⟩,⟨false,3363015294044⟩⟩, [
        ⟨⟨false,3352384345096⟩,⟨false,3353115106261⟩⟩,
        ⟨⟨true,194673298652⟩,⟨true,194394148051⟩⟩,
        ⟨⟨false,19745857095⟩,⟨false,19783257465⟩⟩, ⟨⟨true,1654048004⟩,⟨true,1649278708⟩⟩,
        ⟨⟨false,178112354⟩,⟨false,178709254⟩⟩, ⟨⟨true,16470362⟩,⟨true,16396187⟩⟩,
        ⟨⟨false,1828359⟩,⟨false,1837751⟩⟩, ⟨⟨true,177531⟩,⟨true,176073⟩⟩,
        ⟨⟨false,19898⟩,⟨false,20398⟩⟩, ⟨⟨true,2185⟩,⟨true,1788⟩⟩, ⟨⟨false,81⟩,⟨false,466⟩⟩,
        ⟨⟨true,209⟩,⟨false,176⟩⟩], [
        ⟨⟨false,3362293390821⟩,⟨false,3363015294044⟩⟩,
        ⟨⟨true,195501200134⟩,⟨true,195222024711⟩⟩,
        ⟨⟨false,19835252756⟩,⟨false,19872731541⟩⟩, ⟨⟨true,1662294493⟩,⟨true,1657509762⟩⟩,
        ⟨⟨false,179030201⟩,⟨false,179629472⟩⟩, ⟨⟨true,16559184⟩,⟨true,16484667⟩⟩,
        ⟨⟨false,1838421⟩,⟨false,1847865⟩⟩, ⟨⟨true,178535⟩,⟨true,177062⟩⟩,
        ⟨⟨false,20015⟩,⟨false,20512⟩⟩, ⟨⟨true,2200⟩,⟨true,1797⟩⟩, ⟨⟨false,82⟩,⟨false,466⟩⟩,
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
    ⟨true, ⟨⟨false,3197476922738⟩,⟨false,3198849868773⟩⟩, [
        ⟨⟨false,3179442993735⟩,⟨false,3180822230074⟩⟩,
        ⟨⟨true,337308686080⟩,⟨true,336945672012⟩⟩,
        ⟨⟨false,35925603289⟩,⟨false,35989023429⟩⟩, ⟨⟨true,3862545059⟩,⟨true,3852921167⟩⟩,
        ⟨⟨false,415539034⟩,⟨false,416899991⟩⟩, ⟨⟨true,45240712⟩,⟨true,45056058⟩⟩,
        ⟨⟨false,4910104⟩,⟨false,4934522⟩⟩, ⟨⟨true,540833⟩,⟨true,537634⟩⟩,
        ⟨⟨false,59119⟩,⟨false,59558⟩⟩, ⟨⟨true,6603⟩,⟨true,6511⟩⟩,
        ⟨⟨false,699⟩,⟨false,755⟩⟩, ⟨⟨true,105⟩,⟨true,56⟩⟩], [
        ⟨⟨false,3197476922738⟩,⟨false,3198849868773⟩⟩,
        ⟨⟨true,339243577574⟩,⟨true,338879821543⟩⟩,
        ⟨⟨false,36134208597⟩,⟨false,36197870390⟩⟩, ⟨⟨true,3885209122⟩,⟨true,3875540527⟩⟩,
        ⟨⟨false,418004124⟩,⟨false,419372073⟩⟩, ⟨⟨true,45511655⟩,⟨true,45325991⟩⟩,
        ⟨⟨false,4939795⟩,⟨false,4964351⟩⟩, ⟨⟨true,544129⟩,⟨true,540914⟩⟩,
        ⟨⟨false,59482⟩,⟨false,59925⟩⟩, ⟨⟨true,6641⟩,⟨true,6553⟩⟩,
        ⟨⟨false,705⟩,⟨false,761⟩⟩, ⟨⟨true,105⟩,⟨true,56⟩⟩, ⟨⟨true,13⟩,⟨false,37⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,4861381889411⟩,⟨false,4863350997238⟩⟩, [
        ⟨⟨false,4838375200059⟩,⟨false,4840353877906⟩⟩,
        ⟨⟨true,464975873117⟩,⟨true,464452759868⟩⟩,
        ⟨⟨false,45841258274⟩,⟨false,45926787073⟩⟩, ⟨⟨true,4644731657⟩,⟨true,4632548360⟩⟩,
        ⟨⟨false,477467991⟩,⟨false,479102412⟩⟩, ⟨⟨true,50234451⟩,⟨true,50021819⟩⟩,
        ⟨⟨false,5311701⟩,⟨false,5338933⟩⟩, ⟨⟨true,573854⟩,⟨true,570353⟩⟩,
        ⟨⟨false,61788⟩,⟨false,62290⟩⟩, ⟨⟨true,6853⟩,⟨true,6708⟩⟩,
        ⟨⟨false,696⟩,⟨false,800⟩⟩, ⟨⟨true,137⟩,⟨true,40⟩⟩], [
        ⟨⟨false,4861381889411⟩,⟨false,4863350997238⟩⟩,
        ⟨⟨true,467301919149⟩,⟨true,466777907547⟩⟩,
        ⟨⟨false,46080923029⟩,⟨false,46166741068⟩⟩, ⟨⟨true,4669893112⟩,⟨true,4657658297⟩⟩,
        ⟨⟨false,480134518⟩,⟨false,481776740⟩⟩, ⟨⟨true,50521902⟩,⟨true,50308169⟩⟩,
        ⟨⟨false,5342739⟩,⟨false,5370121⟩⟩, ⟨⟨true,577263⟩,⟨true,573744⟩⟩,
        ⟨⟨false,62161⟩,⟨false,62667⟩⟩, ⟨⟨true,6893⟩,⟨true,6751⟩⟩,
        ⟨⟨false,702⟩,⟨false,806⟩⟩, ⟨⟨true,137⟩,⟨true,40⟩⟩, ⟨⟨true,29⟩,⟨false,69⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,5698912443463⟩,⟨false,5701122708850⟩⟩, [
        ⟨⟨false,5674930862804⟩,⟨false,5677151871218⟩⟩,
        ⟨⟨true,504754911265⟩,⟨true,504162275324⟩⟩,
        ⟨⟨false,47785313072⟩,⟨false,47877426595⟩⟩, ⟨⟨true,4743008080⟩,⟨true,4730317320⟩⟩,
        ⟨⟨false,482498600⟩,⟨false,484169084⟩⟩, ⟨⟨true,50500771⟩,⟨true,50285650⟩⟩,
        ⟨⟨false,5325746⟩,⟨false,5353173⟩⟩, ⟨⟨true,574646⟩,⟨true,571091⟩⟩,
        ⟨⟨false,61808⟩,⟨false,62358⟩⟩, ⟨⟨true,6885⟩,⟨true,6692⟩⟩,
        ⟨⟨false,680⟩,⟨false,832⟩⟩, ⟨⟨true,169⟩,⟨true,24⟩⟩], [
        ⟨⟨false,5698912443463⟩,⟨false,5701122708850⟩⟩,
        ⟨⟨true,507130017645⟩,⟨true,506536451508⟩⟩,
        ⟨⟨false,48027500582⟩,⟨false,48119910004⟩⟩, ⟨⟨true,4768302487⟩,⟨true,4755559575⟩⟩,
        ⟨⟨false,485172181⟩,⟨false,486850512⟩⟩, ⟨⟨true,50788604⟩,⟨true,50572380⟩⟩,
        ⟨⟨false,5356804⟩,⟨false,5384380⟩⟩, ⟨⟨true,578056⟩,⟨true,574482⟩⟩,
        ⟨⟨false,62181⟩,⟨false,62735⟩⟩, ⟨⟨true,6925⟩,⟨true,6735⟩⟩,
        ⟨⟨false,686⟩,⟨false,838⟩⟩, ⟨⟨true,169⟩,⟨true,24⟩⟩, ⟨⟨true,45⟩,⟨false,101⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,6106690408532⟩,⟨false,6108989703279⟩⟩, [
        ⟨⟨false,6082629173601⟩,⟨false,6084939384437⟩⟩,
        ⟨⟨true,512042165181⟩,⟨true,511419415167⟩⟩,
        ⟨⟨false,47943771640⟩,⟨false,48037190696⟩⟩, ⟨⟨true,4746854412⟩,⟨true,4734115155⟩⟩,
        ⟨⟨false,482594482⟩,⟨false,484266735⟩⟩, ⟨⟨true,50503356⟩,⟨true,50288135⟩⟩,
        ⟨⟨false,5325793⟩,⟨false,5353268⟩⟩, ⟨⟨true,574678⟩,⟨true,571075⟩⟩,
        ⟨⟨false,61792⟩,⟨false,62390⟩⟩, ⟨⟨true,6917⟩,⟨true,6676⟩⟩,
        ⟨⟨false,664⟩,⟨false,864⟩⟩, ⟨⟨true,201⟩,⟨true,8⟩⟩], [
        ⟨⟨false,6106690408532⟩,⟨false,6108989703279⟩⟩,
        ⟨⟨true,514419185580⟩,⟨true,513795500025⟩⟩,
        ⟨⟨false,48186007344⟩,⟨false,48279722693⟩⟩, ⟨⟨true,4772150093⟩,⟨true,4759358670⟩⟩,
        ⟨⟨false,485268097⟩,⟨false,486948195⟩⟩, ⟨⟨true,50791190⟩,⟨true,50574866⟩⟩,
        ⟨⟨false,5356851⟩,⟨false,5384475⟩⟩, ⟨⟨true,578088⟩,⟨true,574466⟩⟩,
        ⟨⟨false,62165⟩,⟨false,62767⟩⟩, ⟨⟨true,6957⟩,⟨true,6719⟩⟩,
        ⟨⟨false,670⟩,⟨false,870⟩⟩, ⟨⟨true,201⟩,⟨true,8⟩⟩, ⟨⟨true,61⟩,⟨false,133⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,6298725848477⟩,⟨false,6301068282828⟩⟩, [
        ⟨⟨false,6274643460141⟩,⟨false,6276996917614⟩⟩,
        ⟨⟨true,509724638451⟩,⟨true,509088621506⟩⟩,
        ⟨⟨false,47985803761⟩,⟨false,48079548189⟩⟩, ⟨⟨true,4745975710⟩,⟨true,4733226289⟩⟩,
        ⟨⟨false,482614316⟩,⟨false,484286927⟩⟩, ⟨⟨true,50502906⟩,⟨true,50287632⟩⟩,
        ⟨⟨false,5325785⟩,⟨false,5353308⟩⟩, ⟨⟨true,574695⟩,⟨true,571044⟩⟩,
        ⟨⟨false,61776⟩,⟨false,62422⟩⟩, ⟨⟨true,6934⟩,⟨true,6645⟩⟩,
        ⟨⟨false,648⟩,⟨false,896⟩⟩, ⟨⟨true,218⟩,⟨false,23⟩⟩], [
        ⟨⟨false,6298725848477⟩,⟨false,6301068282828⟩⟩,
        ⟨⟨true,512101215628⟩,⟨true,511464265690⟩⟩,
        ⟨⟨false,48228049469⟩,⟨false,48322090199⟩⟩, ⟨⟨true,4771271155⟩,⟨true,4758469566⟩⟩,
        ⟨⟨false,485287936⟩,⟨false,486968392⟩⟩, ⟨⟨true,50790740⟩,⟨true,50574363⟩⟩,
        ⟨⟨false,5356843⟩,⟨false,5384515⟩⟩, ⟨⟨true,578105⟩,⟨true,574435⟩⟩,
        ⟨⟨false,62149⟩,⟨false,62799⟩⟩, ⟨⟨true,6974⟩,⟨true,6688⟩⟩,
        ⟨⟨false,654⟩,⟨false,902⟩⟩, ⟨⟨true,218⟩,⟨false,23⟩⟩, ⟨⟨true,77⟩,⟨false,165⟩⟩,
        ⟨⟨true,145⟩,⟨false,95⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,6386197767331⟩,⟨false,6388568979761⟩⟩, [
        ⟨⟨false,6362033757786⟩,⟨false,6364416206584⟩⟩,
        ⟨⟨true,506029831295⟩,⟨true,505387783982⟩⟩,
        ⟨⟨false,48148508400⟩,⟨false,48242725177⟩⟩, ⟨⟨true,4738531575⟩,⟨true,4725752138⟩⟩,
        ⟨⟨false,482966704⟩,⟨false,484641325⟩⟩, ⟨⟨true,50485737⟩,⟨true,50270303⟩⟩,
        ⟨⟨false,5326622⟩,⟨false,5354198⟩⟩, ⟨⟨true,574675⟩,⟨true,570975⟩⟩,
        ⟨⟨false,61760⟩,⟨false,62454⟩⟩, ⟨⟨true,6950⟩,⟨true,6613⟩⟩,
        ⟨⟨false,632⟩,⟨false,928⟩⟩, ⟨⟨true,234⟩,⟨false,55⟩⟩], [
        ⟨⟨false,6386197767331⟩,⟨false,6388568979761⟩⟩,
        ⟨⟨true,508402674500⟩,⟨true,507759698697⟩⟩,
        ⟨⟨false,48390930957⟩,⟨false,48485443944⟩⟩, ⟨⟨true,4763818395⟩,⟨true,4750986779⟩⟩,
        ⟨⟨false,485640755⟩,⟨false,487323224⟩⟩, ⟨⟨true,50773548⟩,⟨true,50557011⟩⟩,
        ⟨⟨false,5357682⟩,⟨false,5385406⟩⟩, ⟨⟨true,578085⟩,⟨true,574366⟩⟩,
        ⟨⟨false,62133⟩,⟨false,62831⟩⟩, ⟨⟨true,6990⟩,⟨true,6656⟩⟩,
        ⟨⟨false,638⟩,⟨false,934⟩⟩, ⟨⟨true,234⟩,⟨false,55⟩⟩, ⟨⟨true,93⟩,⟨false,197⟩⟩,
        ⟨⟨true,161⟩,⟨false,127⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,6424737289956⟩,⟨false,6427125277506⟩⟩, [
        ⟨⟨false,6400469814697⟩,⟨false,6402869185638⟩⟩,
        ⟨⟨true,503233582342⟩,⟨true,502588675301⟩⟩,
        ⟨⟨false,48354805574⟩,⟨false,48449409873⟩⟩, ⟨⟨true,4723095878⟩,⟨true,4710275785⟩⟩,
        ⟨⟨false,484137597⟩,⟨false,485816134⟩⟩, ⟨⟨true,50395767⟩,⟨true,50179917⟩⟩,
        ⟨⟨false,5333605⟩,⟨false,5361261⟩⟩, ⟨⟨true,574146⟩,⟨true,570395⟩⟩,
        ⟨⟨false,61779⟩,⟨false,62521⟩⟩, ⟨⟨true,6966⟩,⟨true,6581⟩⟩,
        ⟨⟨false,616⟩,⟨false,960⟩⟩, ⟨⟨true,250⟩,⟨false,87⟩⟩], [
        ⟨⟨false,6424737289956⟩,⟨false,6427125277506⟩⟩,
        ⟨⟨true,505598684143⟩,⟨true,504952852836⟩⟩,
        ⟨⟨false,48597815376⟩,⟨false,48692716001⟩⟩, ⟨⟨true,4748337562⟩,⟨true,4735465249⟩⟩,
        ⟨⟨false,486815161⟩,⟨false,488501550⟩⟩, ⟨⟨true,50683298⟩,⟨true,50466348⟩⟩,
        ⟨⟨false,5364684⟩,⟨false,5392487⟩⟩, ⟨⟨true,577554⟩,⟨true,573784⟩⟩,
        ⟨⟨false,62152⟩,⟨false,62898⟩⟩, ⟨⟨true,7006⟩,⟨true,6624⟩⟩,
        ⟨⟨false,622⟩,⟨false,966⟩⟩, ⟨⟨true,250⟩,⟨false,87⟩⟩, ⟨⟨true,109⟩,⟨false,229⟩⟩,
        ⟨⟨true,177⟩,⟨false,159⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,6441161871411⟩,⟨false,6443558785159⟩⟩, [
        ⟨⟨false,6416805982111⟩,⟨false,6419214351061⟩⟩,
        ⟨⟨true,501543243338⟩,⟨true,500896765149⟩⟩,
        ⟨⟨false,48530944438⟩,⟨false,48625803574⟩⟩, ⟨⟨true,4704610837⟩,⟨true,4691752957⟩⟩,
        ⟨⟨false,486091409⟩,⟨false,487775028⟩⟩, ⟨⟨true,50187807⟩,⟨true,49971287⟩⟩,
        ⟨⟨false,5355872⟩,⟨false,5383654⟩⟩, ⟨⟨true,571763⟩,⟨true,567958⟩⟩,
        ⟨⟨false,62015⟩,⟨false,62807⟩⟩, ⟨⟨true,6962⟩,⟨true,6529⟩⟩,
        ⟨⟨false,600⟩,⟨false,992⟩⟩, ⟨⟨true,266⟩,⟨false,119⟩⟩], [
        ⟨⟨false,6441161871411⟩,⟨false,6443558785159⟩⟩,
        ⟨⟨true,503899065570⟩,⟨true,503251666147⟩⟩,
        ⟨⟨false,48774935025⟩,⟨false,48870090862⟩⟩, ⟨⟨true,4729748113⟩,⟨true,4716837927⟩⟩,
        ⟨⟨false,488780163⟩,⟨false,490471649⟩⟩, ⟨⟨true,50474131⟩,⟨true,50256508⟩⟩,
        ⟨⟨false,5387083⟩,⟨false,5415011⟩⟩, ⟨⟨true,575157⟩,⟨true,571330⟩⟩,
        ⟨⟨false,62391⟩,⟨false,63185⟩⟩, ⟨⟨true,7002⟩,⟨true,6572⟩⟩,
        ⟨⟨false,606⟩,⟨false,998⟩⟩, ⟨⟨true,266⟩,⟨false,119⟩⟩, ⟨⟨true,125⟩,⟨false,261⟩⟩,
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
        (hz : (⟨⟨false,792917039262⟩,⟨false,803489266452⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 2 bands d0 d1 θ :=
    enclose (p := 2) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,792917039262⟩,⟨false,803489266452⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA112) (ab := accB112)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z89B1
