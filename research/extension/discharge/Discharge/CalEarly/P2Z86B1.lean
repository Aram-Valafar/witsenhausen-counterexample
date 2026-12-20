import Discharge.CalEarly.P2Z86D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z86B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P2Z86D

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

private def midA : Iv := ⟨⟨false,14896650771825⟩,⟨false,14898730571253⟩⟩
private def halfA : Iv := ⟨⟨false,3801405352218⟩,⟨false,3801453446238⟩⟩
private def midB : Iv := ⟨⟨false,22714055737908⟩,⟨false,22716251871205⟩⟩
private def halfB : Iv := ⟨⟨false,4015999613861⟩,⟨false,4016067853719⟩⟩
private def midDiff : Iv := ⟨⟨true,7817521299954⟩,⟨true,7817404966081⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3893705131810⟩,⟨true,3893641145763⟩⟩,
    ⟨⟨false,129446810060⟩,⟨false,129447243441⟩⟩, ⟨⟨false,828356530⟩,⟨false,828454647⟩⟩,
    ⟨⟨true,15617127⟩,⟨true,15616093⟩⟩, ⟨⟨true,779849⟩,⟨true,779781⟩⟩,
    ⟨⟨false,14821⟩,⟨false,14827⟩⟩, ⟨⟨false,822⟩,⟨false,826⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3893643041793⟩,⟨false,3893703268230⟩⟩,
    ⟨⟨false,132061236589⟩,⟨false,132062236407⟩⟩, ⟨⟨false,1181047421⟩,⟨false,1181145328⟩⟩,
    ⟨⟨true,13612091⟩,⟨true,13611948⟩⟩, ⟨⟨true,1049082⟩,⟨true,1048982⟩⟩,
    ⟨⟨false,10883⟩,⟨false,10888⟩⟩, ⟨⟨false,1365⟩,⟨false,1369⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1184382244679⟩,⟨false,1184720664780⟩⟩, [
        ⟨⟨false,1178013035382⟩,⟨false,1178355663117⟩⟩,
        ⟨⟨true,121987985170⟩,⟨true,121875264421⟩⟩,
        ⟨⟨false,12688905087⟩,⟨false,12709246260⟩⟩, ⟨⟨true,1332309520⟩,⟨true,1329218565⟩⟩,
        ⟨⟨false,140067356⟩,⟨false,140500468⟩⟩, ⟨⟨true,14901498⟩,⟨true,14843527⟩⟩,
        ⟨⟨false,1581524⟩,⟨false,1589084⟩⟩, ⟨⟨true,170347⟩,⟨true,169357⟩⟩,
        ⟨⟨false,18207⟩,⟨false,18362⟩⟩, ⟨⟨true,2007⟩,⟨true,1947⟩⟩,
        ⟨⟨false,189⟩,⟨false,239⟩⟩, ⟨⟨true,49⟩,⟨true,0⟩⟩], [
        ⟨⟨false,1184382244679⟩,⟨false,1184720664780⟩⟩,
        ⟨⟨true,122655251729⟩,⟨true,122542486505⟩⟩,
        ⟨⟨false,12759216148⟩,⟨false,12779616094⟩⟩, ⟨⟨true,1339773179⟩,⟨true,1336669951⟩⟩,
        ⟨⟨false,140861307⟩,⟨false,141296402⟩⟩, ⟨⟨true,14986813⟩,⟨true,14928557⟩⟩,
        ⟨⟨false,1590675⟩,⟨false,1598274⟩⟩, ⟨⟨true,171338⟩,⟨true,170344⟩⟩,
        ⟨⟨false,18316⟩,⟨false,18470⟩⟩, ⟨⟨true,2021⟩,⟨true,1958⟩⟩,
        ⟨⟨false,190⟩,⟨false,239⟩⟩, ⟨⟨true,49⟩,⟨true,0⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1996091958100⟩,⟨false,1996610601903⟩⟩, [
        ⟨⟨false,1987430719666⟩,⟨false,1987955947466⟩⟩,
        ⟨⟨true,182504787317⟩,⟨true,182324924369⟩⟩,
        ⟨⟨false,17259067206⟩,⟨false,17288892458⟩⟩, ⟨⟨true,1682953111⟩,⟨true,1678772266⟩⟩,
        ⟨⟨false,167095824⟩,⟨false,167643527⟩⟩, ⟨⟨true,17024075⟩,⟨true,16954601⟩⟩,
        ⟨⟨false,1747928⟩,⟨false,1756639⟩⟩, ⟨⟨true,183700⟩,⟨true,182571⟩⟩,
        ⟨⟨false,19246⟩,⟨false,19455⟩⟩, ⟨⟨true,2116⟩,⟨true,2007⟩⟩,
        ⟨⟨false,175⟩,⟨false,273⟩⟩, ⟨⟨true,81⟩,⟨false,16⟩⟩], [
        ⟨⟨false,1996091958100⟩,⟨false,1996610601903⟩⟩,
        ⟨⟨true,183347369980⟩,⟨true,183167458493⟩⟩,
        ⟨⟨false,17342934205⟩,⟨false,17372833873⟩⟩, ⟨⟨true,1691478088⟩,⟨true,1687282479⟩⟩,
        ⟨⟨false,167973246⟩,⟨false,168523234⟩⟩, ⟨⟨true,17116064⟩,⟨true,17046262⟩⟩,
        ⟨⟨false,1757613⟩,⟨false,1766363⟩⟩, ⟨⟨true,184735⟩,⟨true,183599⟩⟩,
        ⟨⟨false,19357⟩,⟨false,19565⟩⟩, ⟨⟨true,2131⟩,⟨true,2018⟩⟩,
        ⟨⟨false,176⟩,⟨false,273⟩⟩, ⟨⟨true,81⟩,⟨false,16⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2536053791067⟩,⟨false,2536658242681⟩⟩, [
        ⟨⟨false,2526808556608⟩,⟨false,2527420604166⟩⟩,
        ⟨⟨true,207198407544⟩,⟨true,206978603745⟩⟩,
        ⟨⟨false,18423445551⟩,⟨false,18457058813⟩⟩, ⟨⟨true,1739842127⟩,⟨true,1735375467⟩⟩,
        ⟨⟨false,169916377⟩,⟨false,170483876⟩⟩, ⟨⟨true,17168915⟩,⟨true,17098092⟩⟩,
        ⟨⟨false,1755340⟩,⟨false,1764171⟩⟩, ⟨⟨true,184120⟩,⟨true,182938⟩⟩,
        ⟨⟨false,19246⟩,⟨false,19503⟩⟩, ⟨⟨true,2148⟩,⟨true,1991⟩⟩,
        ⟨⟨false,159⟩,⟨false,305⟩⟩, ⟨⟨true,113⟩,⟨false,32⟩⟩], [
        ⟨⟨false,2536053791067⟩,⟨false,2536658242681⟩⟩,
        ⟨⟨true,208069383346⟩,⟨true,207849526805⟩⟩,
        ⟨⟨false,18508727182⟩,⟨false,18542417907⟩⟩, ⟨⟨true,1748439393⟩,⟨true,1743957654⟩⟩,
        ⟨⟨false,170797522⟩,⟨false,171367335⟩⟩, ⟨⟨true,17261096⟩,⟨true,17189947⟩⟩,
        ⟨⟨false,1765036⟩,⟨false,1773905⟩⟩, ⟨⟨true,185155⟩,⟨true,183966⟩⟩,
        ⟨⟨false,19357⟩,⟨false,19613⟩⟩, ⟨⟨true,2163⟩,⟨true,2002⟩⟩,
        ⟨⟨false,160⟩,⟨false,305⟩⟩, ⟨⟨true,113⟩,⟨false,32⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2884695072421⟩,⟨false,2885333129485⟩⟩, [
        ⟨⟨false,2875389556404⟩,⟨false,2876035398926⟩⟩,
        ⟨⟨true,212986803419⟩,⟨true,212742992027⟩⟩,
        ⟨⟨false,18543306232⟩,⟨false,18577911452⟩⟩, ⟨⟨true,1742637583⟩,⟨true,1738135686⟩⟩,
        ⟨⟨false,169983615⟩,⟨false,170552363⟩⟩, ⟨⟨true,17170677⟩,⟨true,17099773⟩⟩,
        ⟨⟨false,1755363⟩,⟨false,1764244⟩⟩, ⟨⟨true,184152⟩,⟨true,182922⟩⟩,
        ⟨⟨false,19230⟩,⟨false,19535⟩⟩, ⟨⟨true,2180⟩,⟨true,1975⟩⟩,
        ⟨⟨false,143⟩,⟨false,337⟩⟩, ⟨⟨true,145⟩,⟨false,48⟩⟩], [
        ⟨⟨false,2884695072421⟩,⟨false,2885333129485⟩⟩,
        ⟨⟨true,213859169741⟩,⟨true,213615302819⟩⟩,
        ⟨⟨false,18628621677⟩,⟨false,18663304607⟩⟩, ⟨⟨true,1751235716⟩,⟨true,1746718726⟩⟩,
        ⟨⟨false,170864782⟩,⟨false,171435844⟩⟩, ⟨⟨true,17262858⟩,⟨true,17191628⟩⟩,
        ⟨⟨false,1765059⟩,⟨false,1773978⟩⟩, ⟨⟨true,185187⟩,⟨true,183950⟩⟩,
        ⟨⟨false,19341⟩,⟨false,19645⟩⟩, ⟨⟨true,2195⟩,⟨true,1986⟩⟩,
        ⟨⟨false,144⟩,⟨false,337⟩⟩, ⟨⟨true,145⟩,⟨false,48⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,3103186125324⟩,⟨false,3103846081674⟩⟩, [
        ⟨⟨false,3093854859819⟩,⟨false,3094522729380⟩⟩,
        ⟨⟨true,210199617979⟩,⟨true,209941053034⟩⟩,
        ⟨⟨false,18594465694⟩,⟨false,18629482293⟩⟩, ⟨⟨true,1741565034⟩,⟨true,1737050036⟩⟩,
        ⟨⟨false,170007769⟩,⟨false,170576970⟩⟩, ⟨⟨true,17170126⟩,⟨true,17099165⟩⟩,
        ⟨⟨false,1755357⟩,⟨false,1764287⟩⟩, ⟨⟨true,184168⟩,⟨true,182890⟩⟩,
        ⟨⟨false,19214⟩,⟨false,19567⟩⟩, ⟨⟨true,2196⟩,⟨true,1943⟩⟩,
        ⟨⟨false,127⟩,⟨false,369⟩⟩, ⟨⟨true,161⟩,⟨false,80⟩⟩], [
        ⟨⟨false,3103186125324⟩,⟨false,3103846081674⟩⟩,
        ⟨⟨true,211071443014⟩,⟨true,210812825881⟩⟩,
        ⟨⟨false,18679793299⟩,⟨false,18714887669⟩⟩, ⟨⟨true,1750162879⟩,⟨true,1745632784⟩⟩,
        ⟨⟨false,170888941⟩,⟨false,171460458⟩⟩, ⟨⟨true,17262306⟩,⟨true,17191020⟩⟩,
        ⟨⟨false,1765053⟩,⟨false,1774021⟩⟩, ⟨⟨true,185203⟩,⟨true,183918⟩⟩,
        ⟨⟨false,19325⟩,⟨false,19677⟩⟩, ⟨⟨true,2211⟩,⟨true,1954⟩⟩,
        ⟨⟨false,128⟩,⟨false,369⟩⟩, ⟨⟨true,161⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩,
        ⟨⟨true,144⟩,⟨false,96⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,3236086147101⟩,⟨false,3236770291718⟩⟩, [
        ⟨⟨false,3226630840210⟩,⟨false,3227323223689⟩⟩,
        ⟨⟨true,204582247596⟩,⟨true,204314376212⟩⟩,
        ⟨⟨false,18841733987⟩,⟨false,18877461368⟩⟩, ⟨⟨true,1730278117⟩,⟨true,1725714242⟩⟩,
        ⟨⟨false,170539789⟩,⟨false,171112269⟩⟩, ⟨⟨true,17144359⟩,⟨true,17073158⟩⟩,
        ⟨⟨false,1756613⟩,⟨false,1765602⟩⟩, ⟨⟨true,184128⟩,⟨true,182800⟩⟩,
        ⟨⟨false,19198⟩,⟨false,19599⟩⟩, ⟨⟨true,2212⟩,⟨true,1911⟩⟩,
        ⟨⟨false,111⟩,⟨false,401⟩⟩, ⟨⟨true,177⟩,⟨false,112⟩⟩], [
        ⟨⟨false,3236086147101⟩,⟨false,3236770291718⟩⟩,
        ⟨⟨true,205448409490⟩,⟨true,205180494389⟩⟩,
        ⟨⟨false,18927328659⟩,⟨false,18963133660⟩⟩, ⟨⟨true,1738863028⟩,⟨true,1734284017⟩⟩,
        ⟨⟨false,171421605⟩,⟨false,171996401⟩⟩, ⟨⟨true,17236507⟩,⟨true,17164980⟩⟩,
        ⟨⟨false,1766310⟩,⟨false,1775339⟩⟩, ⟨⟨true,185162⟩,⟨true,183828⟩⟩,
        ⟨⟨false,19309⟩,⟨false,19709⟩⟩, ⟨⟨true,2227⟩,⟨true,1922⟩⟩,
        ⟨⟨false,112⟩,⟨false,401⟩⟩, ⟨⟨true,177⟩,⟨false,112⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩,
        ⟨⟨true,160⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,3314549989445⟩,⟨false,3315254938333⟩⟩, [
        ⟨⟨false,3304888143578⟩,⟨false,3305601644759⟩⟩,
        ⟨⟨true,198944848881⟩,⟨true,198670995233⟩⟩,
        ⟨⟨false,19253534612⟩,⟨false,19290042526⟩⟩, ⟨⟨true,1699780508⟩,⟨true,1695136482⟩⟩,
        ⟨⟨false,172828269⟩,⟨false,173408864⟩⟩, ⟨⟨true,16970490⟩,⟨true,16898460⟩⟩,
        ⟨⟨false,1769962⟩,⟨false,1779065⟩⟩, ⟨⟨true,183111⟩,⟨true,181731⟩⟩,
        ⟨⟨false,19257⟩,⟨false,19706⟩⟩, ⟨⟨true,2227⟩,⟨true,1878⟩⟩, ⟨⟨false,95⟩,⟨false,433⟩⟩,
        ⟨⟨true,193⟩,⟨false,144⟩⟩], [
        ⟨⟨false,3314549989445⟩,⟨false,3315254938333⟩⟩,
        ⟨⟨true,199795715509⟩,⟨true,199521827397⟩⟩,
        ⟨⟨false,19340277228⟩,⟨false,19376862764⟩⟩, ⟨⟨true,1708278180⟩,⟨true,1703618952⟩⟩,
        ⟨⟨false,173716791⟩,⟨false,174299714⟩⟩, ⟨⟨true,17062118⟩,⟨true,16989758⟩⟩,
        ⟨⟨false,1779700⟩,⟨false,1788843⟩⟩, ⟨⟨true,184143⟩,⟨true,182755⟩⟩,
        ⟨⟨false,19368⟩,⟨false,19816⟩⟩, ⟨⟨true,2242⟩,⟨true,1889⟩⟩, ⟨⟨false,96⟩,⟨false,433⟩⟩,
        ⟨⟨true,193⟩,⟨false,144⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩, ⟨⟨true,176⟩,⟨false,160⟩⟩,
        ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,3359514219957⟩,⟨false,3360234890845⟩⟩, [
        ⟨⟨false,3349617414429⟩,⟨false,3350346861885⟩⟩,
        ⟨⟨true,194385126780⟩,⟨true,194107388992⟩⟩,
        ⟨⟨false,19721620298⟩,⟨false,19758820145⟩⟩, ⟨⟨true,1651387735⟩,⟨true,1646644596⟩⟩,
        ⟨⟨false,177866295⟩,⟨false,178459911⟩⟩, ⟨⟨true,16442462⟩,⟨true,16368693⟩⟩,
        ⟨⟨false,1825656⟩,⟨false,1835010⟩⟩, ⟨⟨true,177219⟩,⟨true,175767⟩⟩,
        ⟨⟨false,19866⟩,⟨false,20366⟩⟩, ⟨⟨true,2182⟩,⟨true,1785⟩⟩, ⟨⟨false,80⟩,⟨false,466⟩⟩,
        ⟨⟨true,209⟩,⟨false,176⟩⟩], [
        ⟨⟨false,3359514219957⟩,⟨false,3360234890845⟩⟩,
        ⟨⟨true,195211702573⟩,⟨true,194933937209⟩⟩,
        ⟨⟨false,19810891853⟩,⟨false,19848169960⟩⟩, ⟨⟨true,1659620310⟩,⟨true,1654861779⟩⟩,
        ⟨⟨false,178782791⟩,⟨false,179378770⟩⟩, ⟨⟨true,16531118⟩,⟨true,16457014⟩⟩,
        ⟨⟨false,1835712⟩,⟨false,1845106⟩⟩, ⟨⟨true,178215⟩,⟨true,176756⟩⟩,
        ⟨⟨false,19980⟩,⟨false,20479⟩⟩, ⟨⟨true,2196⟩,⟨true,1794⟩⟩, ⟨⟨false,81⟩,⟨false,466⟩⟩,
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
    ⟨true, ⟨⟨false,3191773578176⟩,⟨false,3193143086942⟩⟩, [
        ⟨⟨false,3173773734023⟩,⟨false,3175149520447⟩⟩,
        ⟨⟨true,336689034056⟩,⟨true,336326906893⟩⟩,
        ⟨⟨false,35857731795⟩,⟨false,35920996456⟩⟩, ⟨⟨true,3855040674⟩,⟨true,3845440587⟩⟩,
        ⟨⟨false,414710747⟩,⟨false,416068301⟩⟩, ⟨⟨true,45148131⟩,⟨true,44963943⟩⟩,
        ⟨⟨false,4899816⟩,⟨false,4924174⟩⟩, ⟨⟨true,539671⟩,⟨true,536481⟩⟩,
        ⟨⟨false,58988⟩,⟨false,59428⟩⟩, ⟨⟨true,6587⟩,⟨true,6497⟩⟩,
        ⟨⟨false,697⟩,⟨false,753⟩⟩, ⟨⟨true,105⟩,⟨true,56⟩⟩], [
        ⟨⟨false,3191773578176⟩,⟨false,3193143086942⟩⟩,
        ⟨⟨true,338620166747⟩,⟨true,338257299623⟩⟩,
        ⟨⟨false,36065921126⟩,⟨false,36129426828⟩⟩, ⟨⟨true,3877658360⟩,⟨true,3868013686⟩⟩,
        ⟨⟨false,417170667⟩,⟨false,418535197⟩⟩, ⟨⟨true,45418492⟩,⟨true,45233292⟩⟩,
        ⟨⟨false,4929443⟩,⟨false,4953936⟩⟩, ⟨⟨true,542962⟩,⟨true,539756⟩⟩,
        ⟨⟨false,59350⟩,⟨false,59794⟩⟩, ⟨⟨true,6627⟩,⟨true,6538⟩⟩,
        ⟨⟨false,703⟩,⟨false,759⟩⟩, ⟨⟨true,105⟩,⟨true,56⟩⟩, ⟨⟨true,13⟩,⟨false,37⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,4853529054295⟩,⟨false,4855493462461⟩⟩, [
        ⟨⟨false,4830563482316⟩,⟨false,4832537442333⟩⟩,
        ⟨⟨true,464183402465⟩,⟨true,463661490050⟩⟩,
        ⟨⟨false,45759372730⟩,⟨false,45844702708⟩⟩, ⟨⟨true,4636074097⟩,⟨true,4623919682⟩⟩,
        ⟨⟨false,476544909⟩,⟨false,478175373⟩⟩, ⟨⟨true,50133929⟩,⟨true,49921818⟩⟩,
        ⟨⟨false,5300752⟩,⟨false,5327920⟩⟩, ⟨⟨true,572637⟩,⟨true,569147⟩⟩,
        ⟨⟨false,61650⟩,⟨false,62156⟩⟩, ⟨⟨true,6836⟩,⟨true,6694⟩⟩,
        ⟨⟨false,694⟩,⟨false,798⟩⟩, ⟨⟨true,137⟩,⟨true,40⟩⟩], [
        ⟨⟨false,4853529054295⟩,⟨false,4855493462461⟩⟩,
        ⟨⟨true,466505113220⟩,⟨true,465982304788⟩⟩,
        ⟨⟨false,45998573940⟩,⟨false,46084192441⟩⟩, ⟨⟨true,4661185210⟩,⟨true,4648979403⟩⟩,
        ⟨⟨false,479205930⟩,⟨false,480844178⟩⟩, ⟨⟨true,50420769⟩,⟨true,50207559⟩⟩,
        ⟨⟨false,5331725⟩,⟨false,5359037⟩⟩, ⟨⟨true,576040⟩,⟨true,572529⟩⟩,
        ⟨⟨false,62023⟩,⟨false,62530⟩⟩, ⟨⟨true,6879⟩,⟨true,6736⟩⟩,
        ⟨⟨false,700⟩,⟨false,804⟩⟩, ⟨⟨true,137⟩,⟨true,40⟩⟩, ⟨⟨true,29⟩,⟨false,69⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,5690395477843⟩,⟨false,5692600615524⟩⟩, [
        ⟨⟨false,5666455935725⟩,⟨false,5668671796732⟩⟩,
        ⟨⟨true,503927793940⟩,⟨true,503336459711⟩⟩,
        ⟨⟨false,47701592866⟩,⟨false,47793498036⟩⟩, ⟨⟨true,4734250643⟩,⟨true,4721589505⟩⟩,
        ⟨⟨false,481570078⟩,⟨false,483236552⟩⟩, ⟨⟨true,50399944⟩,⟨true,50185347⟩⟩,
        ⟨⟨false,5314778⟩,⟨false,5342141⟩⟩, ⟨⟨true,573428⟩,⟨true,569885⟩⟩,
        ⟨⟨false,61670⟩,⟨false,62224⟩⟩, ⟨⟨true,6868⟩,⟨true,6678⟩⟩,
        ⟨⟨false,678⟩,⟨false,830⟩⟩, ⟨⟨true,169⟩,⟨true,24⟩⟩], [
        ⟨⟨false,5690395477843⟩,⟨false,5692600615524⟩⟩,
        ⟨⟨true,506298515232⟩,⟨true,505706253185⟩⟩,
        ⟨⟨false,47943314107⟩,⟨false,48035514434⟩⟩, ⟨⟨true,4759494550⟩,⟨true,4746781393⟩⟩,
        ⟨⟨false,484238143⟩,⟨false,485912452⟩⟩, ⟨⟨true,50687168⟩,⟨true,50471468⟩⟩,
        ⟨⟨false,5345776⟩,⟨false,5373279⟩⟩, ⟨⟨true,576832⟩,⟨true,573267⟩⟩,
        ⟨⟨false,62043⟩,⟨false,62598⟩⟩, ⟨⟨true,6911⟩,⟨true,6720⟩⟩,
        ⟨⟨false,684⟩,⟨false,836⟩⟩, ⟨⟨true,169⟩,⟨true,24⟩⟩, ⟨⟨true,45⟩,⟨false,101⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,6098056380336⟩,⟨false,6100350411711⟩⟩, [
        ⟨⟨false,6074037225747⟩,⟨false,6076342153305⟩⟩,
        ⟨⟨true,511211930021⟩,⟨true,510590508986⟩⟩,
        ⟨⟨false,47859968668⟩,⟨false,47953178180⟩⟩, ⟨⟨true,4738094638⟩,⟨true,4725385046⟩⟩,
        ⟨⟨false,481665893⟩,⟨false,483334135⟩⟩, ⟨⟨true,50402528⟩,⟨true,50187831⟩⟩,
        ⟨⟨false,5314825⟩,⟨false,5342236⟩⟩, ⟨⟨true,573460⟩,⟨true,569869⟩⟩,
        ⟨⟨false,61654⟩,⟨false,62256⟩⟩, ⟨⟨true,6900⟩,⟨true,6662⟩⟩,
        ⟨⟨false,662⟩,⟨false,862⟩⟩, ⟨⟨true,201⟩,⟨true,8⟩⟩], [
        ⟨⟨false,6098056380336⟩,⟨false,6100350411711⟩⟩,
        ⟨⟨true,513584564171⟩,⟨true,512962209980⟩⟩,
        ⟨⟨false,48101738071⟩,⟨false,48195243130⟩⟩, ⟨⟨true,4763339817⟩,⟨true,4750578196⟩⟩,
        ⟨⟨false,484333991⟩,⟨false,486010068⟩⟩, ⟨⟨true,50689753⟩,⟨true,50473953⟩⟩,
        ⟨⟨false,5345823⟩,⟨false,5373374⟩⟩, ⟨⟨true,576864⟩,⟨true,573251⟩⟩,
        ⟨⟨false,62027⟩,⟨false,62630⟩⟩, ⟨⟨true,6943⟩,⟨true,6704⟩⟩,
        ⟨⟨false,668⟩,⟨false,868⟩⟩, ⟨⟨true,201⟩,⟨true,8⟩⟩, ⟨⟨true,61⟩,⟨false,133⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,6290135191400⟩,⟨false,6292472319352⟩⟩, [
        ⟨⟨false,6266094876348⟩,⟨false,6268443007458⟩⟩,
        ⟨⟨true,508893652850⟩,⟨true,508258969173⟩⟩,
        ⟨⟨false,47902014979⟩,⟨false,47995549823⟩⟩, ⟨⟨true,4737215644⟩,⟨true,4724495885⟩⟩,
        ⟨⟨false,481685732⟩,⟨false,483354333⟩⟩, ⟨⟨true,50402078⟩,⟨true,50187328⟩⟩,
        ⟨⟨false,5314817⟩,⟨false,5342276⟩⟩, ⟨⟨true,573477⟩,⟨true,569838⟩⟩,
        ⟨⟨false,61638⟩,⟨false,62288⟩⟩, ⟨⟨true,6917⟩,⟨true,6631⟩⟩,
        ⟨⟨false,646⟩,⟨false,894⟩⟩, ⟨⟨true,218⟩,⟨false,23⟩⟩], [
        ⟨⟨false,6290135191400⟩,⟨false,6292472319352⟩⟩,
        ⟨⟨true,511265843634⟩,⟨true,510630229342⟩⟩,
        ⟨⟨false,48143794391⟩,⟨false,48237624787⟩⟩, ⟨⟨true,4762460585⟩,⟨true,4749688798⟩⟩,
        ⟨⟨false,484353836⟩,⟨false,486030272⟩⟩, ⟨⟨true,50689303⟩,⟨true,50473450⟩⟩,
        ⟨⟨false,5345815⟩,⟨false,5373414⟩⟩, ⟨⟨true,576881⟩,⟨true,573220⟩⟩,
        ⟨⟨false,62011⟩,⟨false,62662⟩⟩, ⟨⟨true,6960⟩,⟨true,6673⟩⟩,
        ⟨⟨false,652⟩,⟨false,900⟩⟩, ⟨⟨true,218⟩,⟨false,23⟩⟩, ⟨⟨true,77⟩,⟨false,165⟩⟩,
        ⟨⟨true,145⟩,⟨false,95⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,6377672349484⟩,⟨false,6380038249079⟩⟩, [
        ⟨⟨false,6353550353716⟩,⟨false,6355927469749⟩⟩,
        ⟨⟨true,505196115047⟩,⟨true,504555399280⟩⟩,
        ⟨⟨false,48064838496⟩,⟨false,48158845768⟩⟩, ⟨⟨true,4729766159⟩,⟨true,4717016376⟩⟩,
        ⟨⟨false,482038366⟩,⟨false,483708979⟩⟩, ⟨⟨true,50384895⟩,⟨true,50169985⟩⟩,
        ⟨⟨false,5315655⟩,⟨false,5343167⟩⟩, ⟨⟨true,573457⟩,⟨true,569769⟩⟩,
        ⟨⟨false,61622⟩,⟨false,62320⟩⟩, ⟨⟨true,6933⟩,⟨true,6599⟩⟩,
        ⟨⟨false,630⟩,⟨false,926⟩⟩, ⟨⟨true,234⟩,⟨false,55⟩⟩], [
        ⟨⟨false,6377672349484⟩,⟨false,6380038249079⟩⟩,
        ⟨⟨true,507564569176⟩,⟨true,506922927299⟩⟩,
        ⟨⟨false,48306794880⟩,⟨false,48401097616⟩⟩, ⟨⟨true,4755002470⟩,⟨true,4742200647⟩⟩,
        ⟨⟨false,484706902⟩,⟨false,486385349⟩⟩, ⟨⟨true,50672101⟩,⟨true,50456086⟩⟩,
        ⟨⟨false,5346655⟩,⟨false,5374306⟩⟩, ⟨⟨true,576861⟩,⟨true,573150⟩⟩,
        ⟨⟨false,61995⟩,⟨false,62694⟩⟩, ⟨⟨true,6976⟩,⟨true,6641⟩⟩,
        ⟨⟨false,636⟩,⟨false,932⟩⟩, ⟨⟨true,234⟩,⟨false,55⟩⟩, ⟨⟨true,93⟩,⟨false,197⟩⟩,
        ⟨⟨true,161⟩,⟨false,127⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,6416260927547⟩,⟨false,6418643609589⟩⟩, [
        ⟨⟨false,6392035339820⟩,⟨false,6394429385427⟩⟩,
        ⟨⟨true,502396379065⟩,⟨true,501752801297⟩⟩,
        ⟨⟨false,48271387566⟩,⟨false,48365782651⟩⟩, ⟨⟨true,4714312023⟩,⟨true,4701521556⟩⟩,
        ⟨⟨false,483210624⟩,⟨false,484885158⟩⟩, ⟨⟨true,50294820⟩,⟨true,50079496⟩⟩,
        ⟨⟨false,5322643⟩,⟨false,5350233⟩⟩, ⟨⟨true,572927⟩,⟨true,569189⟩⟩,
        ⟨⟨false,61641⟩,⟨false,62387⟩⟩, ⟨⟨true,6949⟩,⟨true,6567⟩⟩,
        ⟨⟨false,614⟩,⟨false,958⟩⟩, ⟨⟨true,250⟩,⟨false,87⟩⟩], [
        ⟨⟨false,6416260927547⟩,⟨false,6418643609589⟩⟩,
        ⟨⟨true,504757082546⟩,⟨true,504112582904⟩⟩,
        ⟨⟨false,48513931880⟩,⟨false,48608622548⟩⟩, ⟨⟨true,4739503146⟩,⟨true,4726660598⟩⟩,
        ⟨⟨false,485882679⟩,⟨false,487565051⟩⟩, ⟨⟨true,50581752⟩,⟨true,50365319⟩⟩,
        ⟨⟨false,5353664⟩,⟨false,5381397⟩⟩, ⟨⟨true,576330⟩,⟨true,572567⟩⟩,
        ⟨⟨false,62014⟩,⟨false,62762⟩⟩, ⟨⟨true,6992⟩,⟨true,6609⟩⟩,
        ⟨⟨false,620⟩,⟨false,964⟩⟩, ⟨⟨true,250⟩,⟨false,87⟩⟩, ⟨⟨true,109⟩,⟨false,229⟩⟩,
        ⟨⟨true,177⟩,⟨false,159⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,6432715187412⟩,⟨false,6435106805045⟩⟩, [
        ⟨⟨false,6408401032093⟩,⟨false,6410804085196⟩⟩,
        ⟨⟨true,500703044114⟩,⟨true,500057893398⟩⟩,
        ⟨⟨false,48447832445⟩,⟨false,48542482711⟩⟩, ⟨⟨true,4695795512⟩,⟨true,4682967212⟩⟩,
        ⟨⟨false,485167693⟩,⟨false,486847314⟩⟩, ⟨⟨true,50086520⟩,⟨true,49870527⟩⟩,
        ⟨⟨false,5344946⟩,⟨false,5372662⟩⟩, ⟨⟨true,570541⟩,⟨true,566745⟩⟩,
        ⟨⟨false,61877⟩,⟨false,62674⟩⟩, ⟨⟨true,6945⟩,⟨true,6515⟩⟩,
        ⟨⟨false,598⟩,⟨false,990⟩⟩, ⟨⟨true,266⟩,⟨false,119⟩⟩], [
        ⟨⟨false,6432715187412⟩,⟨false,6435106805045⟩⟩,
        ⟨⟨true,503054452236⟩,⟨true,502408382687⟩⟩,
        ⟨⟨false,48691359177⟩,⟨false,48786305401⟩⟩, ⟨⟨true,4720882059⟩,⟨true,4708001589⟩⟩,
        ⟨⟨false,487850958⟩,⟨false,489538433⟩⟩, ⟨⟨true,50372244⟩,⟨true,50155136⟩⟩,
        ⟨⟨false,5376100⟩,⟨false,5403956⟩⟩, ⟨⟨true,573930⟩,⟨true,570110⟩⟩,
        ⟨⟨false,62253⟩,⟨false,63050⟩⟩, ⟨⟨true,6988⟩,⟨true,6557⟩⟩,
        ⟨⟨false,604⟩,⟨false,996⟩⟩, ⟨⟨true,266⟩,⟨false,119⟩⟩, ⟨⟨true,125⟩,⟨false,261⟩⟩,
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
        (hz : (⟨⟨false,729483676120⟩,⟨false,740055903311⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 2 bands d0 d1 θ :=
    enclose (p := 2) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,729483676120⟩,⟨false,740055903311⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA112) (ab := accB112)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z86B1
