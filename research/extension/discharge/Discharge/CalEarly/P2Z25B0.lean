import Discharge.CalEarly.P2Z25D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z25B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P2Z25D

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

private def midA : Iv := ⟨⟨false,14641031389975⟩,⟨false,14643110775408⟩⟩
private def halfA : Iv := ⟨⟨false,3795536372799⟩,⟨false,3795584368408⟩⟩
private def midB : Iv := ⟨⟨false,22444210454927⟩,⟨false,22446405998564⟩⟩
private def halfB : Iv := ⟨⟨false,4007642692149⟩,⟨false,4007710854752⟩⟩
private def midDiff : Iv := ⟨⟨true,7803295223158⟩,⟨true,7803179064950⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3886336602049⟩,⟨true,3886277013643⟩⟩,
    ⟨⟨false,129394577846⟩,⟨false,129395008965⟩⟩, ⟨⟨false,816313896⟩,⟨false,816411970⟩⟩,
    ⟨⟨true,15741310⟩,⟨true,15740278⟩⟩, ⟨⟨true,772054⟩,⟨true,771984⟩⟩,
    ⟨⟨false,15030⟩,⟨false,15035⟩⟩, ⟨⟨false,811⟩,⟨false,815⟩⟩, ⟨⟨true,10⟩,⟨true,8⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3886275031929⟩,⟨false,3886338616253⟩⟩,
    ⟨⟨false,131939429135⟩,⟨false,131940426482⟩⟩, ⟨⟨false,1169024207⟩,⟨false,1169122075⟩⟩,
    ⟨⟨true,13626709⟩,⟨true,13626569⟩⟩, ⟨⟨true,1037618⟩,⟨true,1037519⟩⟩,
    ⟨⟨false,10980⟩,⟨false,10984⟩⟩, ⟨⟨false,1339⟩,⟨false,1342⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1149032256492⟩,⟨false,1149357324298⟩⟩, [
        ⟨⟨false,1142866393653⟩,⟨false,1143195102916⟩⟩,
        ⟨⟨true,118219736706⟩,⟨true,118115558772⟩⟩,
        ⟨⟨false,12284796487⟩,⟨false,12303481899⟩⟩, ⟨⟨true,1288413694⟩,⟨true,1285579465⟩⟩,
        ⟨⟨false,135333338⟩,⟨false,135730287⟩⟩, ⟨⟨true,14380849⟩,⟨true,14327717⟩⟩,
        ⟨⟨false,1525084⟩,⟨false,1532018⟩⟩, ⟨⟨true,164070⟩,⟨true,163154⟩⟩,
        ⟨⟨false,17525⟩,⟨false,17669⟩⟩, ⟨⟨true,1931⟩,⟨true,1874⟩⟩,
        ⟨⟨false,180⟩,⟨false,231⟩⟩, ⟨⟨true,48⟩,⟨false,2⟩⟩], [
        ⟨⟨false,1149032256492⟩,⟨false,1149357324298⟩⟩,
        ⟨⟨true,118865063854⟩,⟨true,118760823070⟩⟩,
        ⟨⟨false,12352725672⟩,⟨false,12371467305⟩⟩, ⟨⟨true,1295617078⟩,⟨true,1292771334⟩⟩,
        ⟨⟨false,136098891⟩,⟨false,136497689⟩⟩, ⟨⟨true,14463027⟩,⟨true,14409630⟩⟩,
        ⟨⟨false,1533889⟩,⟨false,1540863⟩⟩, ⟨⟨true,165022⟩,⟨true,164107⟩⟩,
        ⟨⟨false,17628⟩,⟨false,17773⟩⟩, ⟨⟨true,1943⟩,⟨true,1883⟩⟩,
        ⟨⟨false,182⟩,⟨false,232⟩⟩, ⟨⟨true,49⟩,⟨false,2⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1943196217789⟩,⟨false,1943695394796⟩⟩, [
        ⟨⟨false,1934794300578⟩,⟨false,1935299219900⟩⟩,
        ⟨⟨true,177342480043⟩,⟨true,177176113722⟩⟩,
        ⟨⟨false,16743830434⟩,⟨false,16771274004⟩⟩, ⟨⟨true,1630019364⟩,⟨true,1626178754⟩⟩,
        ⟨⟨false,161635230⟩,⟨false,162138045⟩⟩, ⟨⟨true,16443214⟩,⟨true,16379437⟩⟩,
        ⟨⟨false,1686610⟩,⟨false,1694608⟩⟩, ⟨⟨true,177012⟩,⟨true,175965⟩⟩,
        ⟨⟨false,18528⟩,⟨false,18728⟩⟩, ⟨⟨true,2039⟩,⟨true,1932⟩⟩,
        ⟨⟨false,166⟩,⟨false,265⟩⟩, ⟨⟨true,80⟩,⟨false,18⟩⟩], [
        ⟨⟨false,1943196217789⟩,⟨false,1943695394796⟩⟩,
        ⟨⟨true,178158621401⟩,⟨true,177992180867⟩⟩,
        ⟨⟨false,16824949743⟩,⟨false,16852464633⟩⟩, ⟨⟨true,1638254057⟩,⟨true,1634399578⟩⟩,
        ⟨⟨false,162481793⟩,⟨false,162986753⟩⟩, ⟨⟨true,16531856⟩,⟨true,16467786⟩⟩,
        ⟨⟨false,1695931⟩,⟨false,1703971⟩⟩, ⟨⟨true,178005⟩,⟨true,176960⟩⟩,
        ⟨⟨false,18637⟩,⟨false,18835⟩⟩, ⟨⟨true,2052⟩,⟨true,1942⟩⟩,
        ⟨⟨false,168⟩,⟨false,266⟩⟩, ⟨⟨true,81⟩,⟨false,18⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2476017364585⟩,⟨false,2476599743084⟩⟩, [
        ⟨⟨false,2467041677642⟩,⟨false,2467630702863⟩⟩,
        ⟨⟨true,201654799498⟩,⟨true,201451321219⟩⟩,
        ⟨⟨false,17888010955⟩,⟨false,17918978006⟩⟩, ⟨⟨true,1685801126⟩,⟨true,1681694179⟩⟩,
        ⟨⟨false,164396593⟩,⟨false,164917895⟩⟩, ⟨⟨true,16584710⟩,⟨true,16519677⟩⟩,
        ⟨⟨false,1693840⟩,⟨false,1701956⟩⟩, ⟨⟨true,177419⟩,⟨true,176323⟩⟩,
        ⟨⟨false,18528⟩,⟨false,18776⟩⟩, ⟨⟨true,2071⟩,⟨true,1916⟩⟩,
        ⟨⟨false,150⟩,⟨false,297⟩⟩, ⟨⟨true,112⟩,⟨false,34⟩⟩], [
        ⟨⟨false,2476017364585⟩,⟨false,2476599743084⟩⟩,
        ⟨⟨true,202498785776⟩,⟨true,202295227190⟩⟩,
        ⟨⟨false,17970514992⟩,⟨false,18001556331⟩⟩, ⟨⟨true,1694106450⟩,⟨true,1689985338⟩⟩,
        ⟨⟨false,165246797⟩,⟨false,165770259⟩⟩, ⟨⟨true,16673545⟩,⟨true,16608217⟩⟩,
        ⟨⟨false,1703173⟩,⟨false,1711328⟩⟩, ⟨⟨true,178412⟩,⟨true,177318⟩⟩,
        ⟨⟨false,18637⟩,⟨false,18883⟩⟩, ⟨⟨true,2084⟩,⟨true,1926⟩⟩,
        ⟨⟨false,152⟩,⟨false,298⟩⟩, ⟨⟨true,113⟩,⟨false,34⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2823030581505⟩,⟨false,2823645460002⟩⟩, [
        ⟨⟨false,2813995438812⟩,⟨false,2814617129302⟩⟩,
        ⟨⟨true,207383438826⟩,⟨true,207157533011⟩⟩,
        ⟨⟨false,18006273308⟩,⟨false,18038174890⟩⟩, ⟨⟨true,1688549911⟩,⟨true,1684409673⟩⟩,
        ⟨⟨false,164462559⟩,⟨false,164985043⟩⟩, ⟨⟨true,16586432⟩,⟨true,16521322⟩⟩,
        ⟨⟨false,1693863⟩,⟨false,1702027⟩⟩, ⟨⟨true,177451⟩,⟨true,176307⟩⟩,
        ⟨⟨false,18512⟩,⟨false,18808⟩⟩, ⟨⟨true,2103⟩,⟨true,1900⟩⟩,
        ⟨⟨false,134⟩,⟨false,329⟩⟩, ⟨⟨true,144⟩,⟨false,50⟩⟩], [
        ⟨⟨false,2823030581505⟩,⟨false,2823645460002⟩⟩,
        ⟨⟨true,208228792858⟩,⟨true,208002803768⟩⟩,
        ⟨⟨false,18088810511⟩,⟨false,18120786622⟩⟩, ⟨⟨true,1696856079⟩,⟨true,1692701667⟩⟩,
        ⟨⟨false,165312784⟩,⟨false,165837428⟩⟩, ⟨⟨true,16675268⟩,⟨true,16609863⟩⟩,
        ⟨⟨false,1703196⟩,⟨false,1711399⟩⟩, ⟨⟨true,178444⟩,⟨true,177302⟩⟩,
        ⟨⟨false,18621⟩,⟨false,18915⟩⟩, ⟨⟨true,2116⟩,⟨true,1910⟩⟩,
        ⟨⟨false,136⟩,⟨false,330⟩⟩, ⟨⟨true,145⟩,⟨false,50⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,3042406810269⟩,⟨false,3043043058732⟩⟩, [
        ⟨⟨false,3033345595061⟩,⟨false,3033988773244⟩⟩,
        ⟨⟨true,204566772295⟩,⟨true,204326963481⟩⟩,
        ⟨⟨false,18058098037⟩,⟨false,18090392421⟩⟩, ⟨⟨true,1687460899⟩,⟨true,1683308019⟩⟩,
        ⟨⟨false,164487135⟩,⟨false,165010064⟩⟩, ⟨⟨true,16585870⟩,⟨true,16520705⟩⟩,
        ⟨⟨false,1693858⟩,⟨false,1702070⟩⟩, ⟨⟨true,177467⟩,⟨true,176275⟩⟩,
        ⟨⟨false,18496⟩,⟨false,18840⟩⟩, ⟨⟨true,2119⟩,⟨true,1868⟩⟩,
        ⟨⟨false,118⟩,⟨false,361⟩⟩, ⟨⟨true,160⟩,⟨false,82⟩⟩], [
        ⟨⟨false,3042406810269⟩,⟨false,3043043058732⟩⟩,
        ⟨⟨true,205411576953⟩,⟨true,205171688143⟩⟩,
        ⟨⟨false,18140647610⟩,⟨false,18173016584⟩⟩, ⟨⟨true,1695766773⟩,⟨true,1691599718⟩⟩,
        ⟨⟨false,165337366⟩,⟨false,165862457⟩⟩, ⟨⟨true,16674706⟩,⟨true,16609246⟩⟩,
        ⟨⟨false,1703191⟩,⟨false,1711442⟩⟩, ⟨⟨true,178460⟩,⟨true,177270⟩⟩,
        ⟨⟨false,18605⟩,⟨false,18947⟩⟩, ⟨⟨true,2132⟩,⟨true,1878⟩⟩,
        ⟨⟨false,120⟩,⟨false,362⟩⟩, ⟨⟨true,161⟩,⟨false,82⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩,
        ⟨⟨true,144⟩,⟨false,96⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,3177026814658⟩,⟨false,3177687126187⟩⟩, [
        ⟨⟨false,3167839586702⟩,⟨false,3168507134907⟩⟩,
        ⟨⟨true,198867469274⟩,⟨true,198618782642⟩⟩,
        ⟨⟨false,18309343418⟩,⟨false,18342312310⟩⟩, ⟨⟨true,1675977242⟩,⟨true,1671777673⟩⟩,
        ⟨⟨false,165029079⟩,⟨false,165555159⟩⟩, ⟨⟨true,16559596⟩,⟨true,16494197⟩⟩,
        ⟨⟨false,1695143⟩,⟨false,1703410⟩⟩, ⟨⟨true,177425⟩,⟨true,176185⟩⟩,
        ⟨⟨false,18480⟩,⟨false,18872⟩⟩, ⟨⟨true,2135⟩,⟨true,1836⟩⟩,
        ⟨⟨false,102⟩,⟨false,393⟩⟩, ⟨⟨true,176⟩,⟨false,114⟩⟩], [
        ⟨⟨false,3177026814658⟩,⟨false,3177687126187⟩⟩,
        ⟨⟨true,199706513071⟩,⟨true,199457754582⟩⟩,
        ⟨⟨false,18392164991⟩,⟨false,18425208320⟩⟩, ⟨⟨true,1684269929⟩,⟨true,1680056148⟩⟩,
        ⟨⟨false,165879961⟩,⟨false,166408212⟩⟩, ⟨⟨true,16648396⟩,⟨true,16582703⟩⟩,
        ⟨⟨false,1704479⟩,⟨false,1712782⟩⟩, ⟨⟨true,178418⟩,⟨true,177180⟩⟩,
        ⟨⟨false,18589⟩,⟨false,18979⟩⟩, ⟨⟨true,2148⟩,⟨true,1846⟩⟩,
        ⟨⟨false,104⟩,⟨false,394⟩⟩, ⟨⟨true,177⟩,⟨false,114⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩,
        ⟨⟨true,160⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,3257217259559⟩,⟨false,3257898536427⟩⟩, [
        ⟨⟨false,3247818674103⟩,⟨false,3248507484784⟩⟩,
        ⟨⟨true,193101896813⟩,⟨true,192847418237⟩⟩,
        ⟨⟨false,18730798049⟩,⟨false,18764517861⟩⟩, ⟨⟨true,1644744189⟩,⟨true,1640467745⟩⟩,
        ⟨⟨false,167374192⟩,⟨false,167908084⟩⟩, ⟨⟨true,16381322⟩,⟨true,16315117⟩⟩,
        ⟨⟨false,1708840⟩,⟨false,1717216⟩⟩, ⟨⟨true,176381⟩,⟨true,175088⟩⟩,
        ⟨⟨false,18540⟩,⟨false,18980⟩⟩, ⟨⟨true,2150⟩,⟨true,1803⟩⟩, ⟨⟨false,86⟩,⟨false,425⟩⟩,
        ⟨⟨true,192⟩,⟨false,146⟩⟩], [
        ⟨⟨false,3257217259559⟩,⟨false,3257898536427⟩⟩,
        ⟨⟨true,193925278178⟩,⟨true,193670736425⟩⟩,
        ⟨⟨false,18814795850⟩,⟨false,18848590100⟩⟩, ⟨⟨true,1652947439⟩,⟨true,1648656716⟩⟩,
        ⟨⟨false,168231950⟩,⟨false,168768033⟩⟩, ⟨⟨true,16469585⟩,⟨true,16403086⟩⟩,
        ⟨⟨false,1718219⟩,⟨false,1726629⟩⟩, ⟨⟨true,177371⟩,⟨true,176080⟩⟩,
        ⟨⟨false,18649⟩,⟨false,19087⟩⟩, ⟨⟨true,2163⟩,⟨true,1813⟩⟩, ⟨⟨false,88⟩,⟨false,426⟩⟩,
        ⟨⟨true,193⟩,⟨false,146⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩, ⟨⟨true,176⟩,⟨false,160⟩⟩,
        ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,3303586350879⟩,⟨false,3304283648407⟩⟩, [
        ⟨⟨false,3293945333938⟩,⟨false,3294650377886⟩⟩,
        ⟨⟨true,188398247957⟩,⟨true,188139950061⟩⟩,
        ⟨⟨false,19213806434⟩,⟨false,19248201565⟩⟩, ⟨⟨true,1594793984⟩,⟨true,1590421245⟩⟩,
        ⟨⟨false,172575806⟩,⟨false,173122320⟩⟩, ⟨⟨true,15836004⟩,⟨true,15768108⟩⟩,
        ⟨⟨false,1766375⟩,⟨false,1774993⟩⟩, ⟨⟨true,170292⟩,⟨true,168925⟩⟩,
        ⟨⟨false,19168⟩,⟨false,19661⟩⟩, ⟨⟨true,2103⟩,⟨true,1708⟩⟩, ⟨⟨false,71⟩,⟨false,458⟩⟩,
        ⟨⟨true,208⟩,⟨false,178⟩⟩], [
        ⟨⟨false,3303586350879⟩,⟨false,3304283648407⟩⟩,
        ⟨⟨true,189196558769⟩,⟨true,188938203677⟩⟩,
        ⟨⟨false,19300415095⟩,⟨false,19334885304⟩⟩, ⟨⟨true,1602723478⟩,⟨true,1598336274⟩⟩,
        ⟨⟨false,173462458⟩,⟨false,174011195⟩⟩, ⟨⟨true,15921199⟩,⟨true,15853004⟩⟩,
        ⟨⟨false,1776081⟩,⟨false,1784737⟩⟩, ⟨⟨true,171247⟩,⟨true,169885⟩⟩,
        ⟨⟨false,19283⟩,⟨false,19772⟩⟩, ⟨⟨true,2116⟩,⟨true,1718⟩⟩, ⟨⟨false,73⟩,⟨false,459⟩⟩,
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
    ⟨true, ⟨⟨false,3077465714134⟩,⟨false,3078769307534⟩⟩, [
        ⟨⟨false,3060129883630⟩,⟨false,3061440674247⟩⟩,
        ⟨⟨true,324448589214⟩,⟨true,324092474561⟩⟩,
        ⟨⟨false,34533062944⟩,⟨false,34595681956⟩⟩, ⟨⟨true,3710744613⟩,⟨true,3701224955⟩⟩,
        ⟨⟨false,398927905⟩,⟨false,400274407⟩⟩, ⟨⟨true,43410723⟩,⟨true,43228117⟩⟩,
        ⟨⟨false,4708014⟩,⟨false,4732142⟩⟩, ⟨⟨true,518352⟩,⟨true,515197⟩⟩,
        ⟨⟨false,56616⟩,⟨false,57052⟩⟩, ⟨⟨true,6323⟩,⟨true,6232⟩⟩,
        ⟨⟨false,668⟩,⟨false,723⟩⟩, ⟨⟨true,102⟩,⟨true,54⟩⟩], [
        ⟨⟨false,3077465714134⟩,⟨false,3078769307534⟩⟩,
        ⟨⟨true,326307326167⟩,⟨true,325950572053⟩⟩,
        ⟨⟨false,34733339853⟩,⟨false,34796188290⟩⟩, ⟨⟨true,3732490617⟩,⟨true,3722927782⟩⟩,
        ⟨⟨false,401291664⟩,⟨false,402644960⟩⟩, ⟨⟨true,43670385⟩,⟨true,43486800⟩⟩,
        ⟨⟨false,4736453⟩,⟨false,4760714⟩⟩, ⟨⟨true,521510⟩,⟨true,518334⟩⟩,
        ⟨⟨false,56966⟩,⟨false,57401⟩⟩, ⟨⟨true,6362⟩,⟨true,6270⟩⟩,
        ⟨⟨false,674⟩,⟨false,726⟩⟩, ⟨⟨true,102⟩,⟨true,54⟩⟩, ⟨⟨true,13⟩,⟨false,37⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,4695916435634⟩,⟨false,4697790634830⟩⟩, [
        ⟨⟨false,4673749378371⟩,⟨false,4675634390957⟩⟩,
        ⟨⟨true,448554171623⟩,⟨true,448038523758⟩⟩,
        ⟨⟨false,44165764938⟩,⟨false,44250512697⟩⟩, ⟨⟨true,4470220843⟩,⟨true,4458138524⟩⟩,
        ⟨⟨false,459016389⟩,⟨false,460636476⟩⟩, ⟨⟨true,48254029⟩,⟨true,48043467⟩⟩,
        ⟨⟨false,5097224⟩,⟨false,5124159⟩⟩, ⟨⟨true,550349⟩,⟨true,546887⟩⟩,
        ⟨⟨false,59200⟩,⟨false,59697⟩⟩, ⟨⟨true,6563⟩,⟨true,6422⟩⟩,
        ⟨⟨false,664⟩,⟨false,768⟩⟩, ⟨⟨true,134⟩,⟨true,38⟩⟩], [
        ⟨⟨false,4695916435634⟩,⟨false,4697790634830⟩⟩,
        ⟨⟨true,450792676136⟩,⟨true,450276256697⟩⟩,
        ⟨⟨false,44396180482⟩,⟨false,44481203356⟩⟩, ⟨⟨true,4494388819⟩,⟨true,4482256668⟩⟩,
        ⟨⟨false,461575379⟩,⟨false,463203064⟩⟩, ⟨⟨true,48529679⟩,⟨true,48318055⟩⟩,
        ⟨⟨false,5126969⟩,⟨false,5154042⟩⟩, ⟨⟨true,553615⟩,⟨true,550131⟩⟩,
        ⟨⟨false,59556⟩,⟨false,60054⟩⟩, ⟨⟨true,6603⟩,⟨true,6461⟩⟩,
        ⟨⟨false,670⟩,⟨false,771⟩⟩, ⟨⟨true,134⟩,⟨true,38⟩⟩, ⟨⟨true,29⟩,⟨false,69⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,5519333083306⟩,⟨false,5521439706277⟩⟩, [
        ⟨⟨false,5496208485879⟩,⟨false,5498327206460⟩⟩,
        ⟨⟨true,487643648558⟩,⟨true,487057575256⟩⟩,
        ⟨⟨false,46074984091⟩,⟨false,46166408390⟩⟩, ⟨⟨true,4566701967⟩,⟨true,4554105928⟩⟩,
        ⟨⟨false,463951917⟩,⟨false,465608434⟩⟩, ⟨⟨true,48515269⟩,⟨true,48302193⟩⟩,
        ⟨⟨false,5110988⟩,⟨false,5138123⟩⟩, ⟨⟨true,551125⟩,⟨true,547610⟩⟩,
        ⟨⟨false,59220⟩,⟨false,59765⟩⟩, ⟨⟨true,6595⟩,⟨true,6406⟩⟩,
        ⟨⟨false,648⟩,⟨false,800⟩⟩, ⟨⟨true,166⟩,⟨true,22⟩⟩], [
        ⟨⟨false,5519333083306⟩,⟨false,5521439706277⟩⟩,
        ⟨⟨true,489930311382⟩,⟨true,489343439025⟩⟩,
        ⟨⟨false,46307874992⟩,⟨false,46399580888⟩⟩, ⟨⟨true,4591000343⟩,⟨true,4578353846⟩⟩,
        ⟨⟨false,466517819⟩,⟨false,468181986⟩⟩, ⟨⟨true,48791295⟩,⟨true,48577153⟩⟩,
        ⟨⟨false,5140756⟩,⟨false,5168027⟩⟩, ⟨⟨true,554392⟩,⟨true,550855⟩⟩,
        ⟨⟨false,59576⟩,⟨false,60122⟩⟩, ⟨⟨true,6635⟩,⟨true,6445⟩⟩,
        ⟨⟨false,654⟩,⟨false,803⟩⟩, ⟨⟨true,166⟩,⟨true,22⟩⟩, ⟨⟨true,45⟩,⟨false,101⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,5924611639038⟩,⟨false,5926804467490⟩⟩, [
        ⟨⟨false,5901407872748⟩,⟨false,5903612994727⟩⟩,
        ⟨⟨true,494887111888⟩,⟨true,494270020939⟩⟩,
        ⟨⟨false,46232433785⟩,⟨false,46325194337⟩⟩, ⟨⟨true,4570525175⟩,⟨true,4557879680⟩⟩,
        ⟨⟨false,464047208⟩,⟨false,465705516⟩⟩, ⟨⟨true,48517841⟩,⟨true,48304664⟩⟩,
        ⟨⟨false,5111035⟩,⟨false,5138218⟩⟩, ⟨⟨true,551157⟩,⟨true,547594⟩⟩,
        ⟨⟨false,59204⟩,⟨false,59797⟩⟩, ⟨⟨true,6627⟩,⟨true,6390⟩⟩,
        ⟨⟨false,632⟩,⟨false,832⟩⟩, ⟨⟨true,198⟩,⟨true,6⟩⟩], [
        ⟨⟨false,5924611639038⟩,⟨false,5926804467490⟩⟩,
        ⟨⟨true,497175676751⟩,⟨true,496557781753⟩⟩,
        ⟨⟨false,46465372592⟩,⟨false,46558415131⟩⟩, ⟨⟨true,4594824819⟩,⟨true,4582128850⟩⟩,
        ⟨⟨false,466613143⟩,⟨false,468279105⟩⟩, ⟨⟨true,48793867⟩,⟨true,48579625⟩⟩,
        ⟨⟨false,5140803⟩,⟨false,5168122⟩⟩, ⟨⟨true,554424⟩,⟨true,550839⟩⟩,
        ⟨⟨false,59560⟩,⟨false,60154⟩⟩, ⟨⟨true,6667⟩,⟨true,6429⟩⟩,
        ⟨⟨false,638⟩,⟨false,835⟩⟩, ⟨⟨true,198⟩,⟨true,6⟩⟩, ⟨⟨true,61⟩,⟨false,133⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,6117579528538⟩,⟨false,6119814596900⟩⟩, [
        ⟨⟨false,6094354579224⟩,⟨false,6096602055016⟩⟩,
        ⟨⟨true,492564234329⟩,⟨true,491933263166⟩⟩,
        ⟨⟨false,46274510604⟩,⟨false,46367611879⟩⟩, ⟨⟨true,4569647213⟩,⟨true,4556991139⟩⟩,
        ⟨⟨false,464066979⟩,⟨false,465725662⟩⟩, ⟨⟨true,48517393⟩,⟨true,48304164⟩⟩,
        ⟨⟨false,5111027⟩,⟨false,5138258⟩⟩, ⟨⟨true,551174⟩,⟨true,547563⟩⟩,
        ⟨⟨false,59188⟩,⟨false,59829⟩⟩, ⟨⟨true,6644⟩,⟨true,6359⟩⟩,
        ⟨⟨false,616⟩,⟨false,864⟩⟩, ⟨⟨true,215⟩,⟨false,25⟩⟩], [
        ⟨⟨false,6117579528538⟩,⟨false,6119814596900⟩⟩,
        ⟨⟨true,494852356203⟩,⟨true,494220583607⟩⟩,
        ⟨⟨false,46507459390⟩,⟨false,46600842656⟩⟩, ⟨⟨true,4593946621⟩,⟨true,4581240071⟩⟩,
        ⟨⟨false,466632921⟩,⟨false,468299259⟩⟩, ⟨⟨true,48793419⟩,⟨true,48579125⟩⟩,
        ⟨⟨false,5140795⟩,⟨false,5168162⟩⟩, ⟨⟨true,554441⟩,⟨true,550808⟩⟩,
        ⟨⟨false,59544⟩,⟨false,60186⟩⟩, ⟨⟨true,6684⟩,⟨true,6398⟩⟩,
        ⟨⟨false,622⟩,⟨false,867⟩⟩, ⟨⟨true,215⟩,⟨false,25⟩⟩, ⟨⟨true,77⟩,⟨false,165⟩⟩,
        ⟨⟨true,145⟩,⟨false,95⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,6206460563283⟩,⟨false,6208724299936⟩⟩, [
        ⟨⟨false,6183152903418⟩,⟨false,6185429274830⟩⟩,
        ⟨⟨true,488815394055⟩,⟨true,488178029488⟩⟩,
        ⟨⟨false,46439364638⟩,⟨false,46532966819⟩⟩, ⟨⟨true,4562115090⟩,⟨true,4549427115⟩⟩,
        ⟨⟨false,464423038⟩,⟨false,466083850⟩⟩, ⟨⟨true,48500067⟩,⟨true,48286673⟩⟩,
        ⟨⟨false,5111871⟩,⟨false,5139156⟩⟩, ⟨⟨true,551154⟩,⟨true,547493⟩⟩,
        ⟨⟨false,59172⟩,⟨false,59861⟩⟩, ⟨⟨true,6660⟩,⟨true,6327⟩⟩,
        ⟨⟨false,600⟩,⟨false,896⟩⟩, ⟨⟨true,231⟩,⟨false,57⟩⟩], [
        ⟨⟨false,6206460563283⟩,⟨false,6208724299936⟩⟩,
        ⟨⟨true,491099737301⟩,⟨true,490461576146⟩⟩,
        ⟨⟨false,46672492139⟩,⟨false,46766376220⟩⟩, ⟨⟨true,4586405798⟩,⟨true,4573667329⟩⟩,
        ⟨⟨false,466989416⟩,⟨false,468657883⟩⟩, ⟨⟨true,48776073⟩,⟨true,48561611⟩⟩,
        ⟨⟨false,5141639⟩,⟨false,5169061⟩⟩, ⟨⟨true,554421⟩,⟨true,550738⟩⟩,
        ⟨⟨false,59528⟩,⟨false,60218⟩⟩, ⟨⟨true,6700⟩,⟨true,6366⟩⟩,
        ⟨⟨false,606⟩,⟨false,899⟩⟩, ⟨⟨true,231⟩,⟨false,57⟩⟩, ⟨⟨true,93⟩,⟨false,197⟩⟩,
        ⟨⟨true,161⟩,⟨false,127⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,6246065236992⟩,⟨false,6248345928580⟩⟩, [
        ⟨⟨false,6222651520927⟩,⟨false,6224945006896⟩⟩,
        ⟨⟨true,485945635446⟩,⟨true,485305215809⟩⟩,
        ⟨⟨false,46650810036⟩,⟨false,46744826888⟩⟩, ⟨⟨true,4546314562⟩,⟨true,4533583077⟩⟩,
        ⟨⟨false,465620065⟩,⟨false,467285068⟩⟩, ⟨⟨true,48408206⟩,⟨true,48194373⟩⟩,
        ⟨⟨false,5118991⟩,⟨false,5146357⟩⟩, ⟨⟨true,550615⟩,⟨true,546906⟩⟩,
        ⟨⟨false,59192⟩,⟨false,59929⟩⟩, ⟨⟨true,6676⟩,⟨true,6295⟩⟩,
        ⟨⟨false,584⟩,⟨false,928⟩⟩, ⟨⟨true,247⟩,⟨false,89⟩⟩], [
        ⟨⟨false,6246065236992⟩,⟨false,6248345928580⟩⟩,
        ⟨⟨true,488222053701⟩,⟨true,487580842147⟩⟩,
        ⟨⟨false,46884537936⟩,⟨false,46978836802⟩⟩, ⟨⟨true,4570559180⟩,⟨true,4557777158⟩⟩,
        ⟨⟨false,468190025⟩,⟨false,469862692⟩⟩, ⟨⟨true,48683931⟩,⟨true,48469026⟩⟩,
        ⟨⟨false,5148780⟩,⟨false,5176285⟩⟩, ⟨⟨true,553882⟩,⟨true,550149⟩⟩,
        ⟨⟨false,59548⟩,⟨false,60286⟩⟩, ⟨⟨true,6716⟩,⟨true,6334⟩⟩,
        ⟨⟨false,590⟩,⟨false,931⟩⟩, ⟨⟨true,247⟩,⟨false,89⟩⟩, ⟨⟨true,109⟩,⟨false,229⟩⟩,
        ⟨⟨true,177⟩,⟨false,159⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,6263137730549⟩,⟨false,6265427565692⟩⟩, [
        ⟨⟨false,6239632341675⟩,⟨false,6241935051363⟩⟩,
        ⟨⟨true,484190846897⟩,⟨true,483548753451⟩⟩,
        ⟨⟨false,46833431146⟩,⟨false,46927723157⟩⟩, ⟨⟨true,4527173542⟩,⟨true,4514401276⟩⟩,
        ⟨⟨false,467640651⟩,⟨false,469311135⟩⟩, ⟨⟨true,48193413⟩,⟨true,47978859⟩⟩,
        ⟨⟨false,5141961⟩,⟨false,5169461⟩⟩, ⟨⟨true,548164⟩,⟨true,544393⟩⟩,
        ⟨⟨false,59439⟩,⟨false,60224⟩⟩, ⟨⟨true,6672⟩,⟨true,6243⟩⟩,
        ⟨⟨false,568⟩,⟨false,960⟩⟩, ⟨⟨true,263⟩,⟨false,121⟩⟩], [
        ⟨⟨false,6263137730549⟩,⟨false,6265427565692⟩⟩,
        ⟨⟨true,486457655792⟩,⟨true,485814773862⟩⟩,
        ⟨⟨false,47068173399⟩,⟨false,47162747811⟩⟩, ⟨⟨true,4551310321⟩,⟨true,4538487419⟩⟩,
        ⟨⟨false,470222156⟩,⟨false,471900319⟩⟩, ⟨⟨true,48467892⟩,⟨true,48252264⟩⟩,
        ⟨⟨false,5171886⟩,⟨false,5199523⟩⟩, ⟨⟨true,551412⟩,⟨true,547622⟩⟩,
        ⟨⟨false,59795⟩,⟨false,60581⟩⟩, ⟨⟨true,6712⟩,⟨true,6282⟩⟩,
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
        (hz : (⟨⟨true,570900268268⟩,⟨true,560328041078⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 2 bands d0 d1 θ :=
    enclose (p := 2) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,570900268268⟩,⟨true,560328041078⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA112) (ab := accB112)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z25B0
