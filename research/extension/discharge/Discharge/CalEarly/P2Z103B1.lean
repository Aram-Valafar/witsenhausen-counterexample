import Discharge.CalEarly.P2Z103D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z103B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P2Z103D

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

private def midA : Iv := ⟨⟨false,14967378393094⟩,⟨false,14969459073176⟩⟩
private def halfA : Iv := ⟨⟨false,3803043940376⟩,⟨false,3803092244234⟩⟩
private def midB : Iv := ⟨⟨false,22788744700936⟩,⟨false,22790942090233⟩⟩
private def halfB : Iv := ⟨⟨false,4018322367460⟩,⟨false,4018390772828⟩⟩
private def midDiff : Iv := ⟨⟨true,7821483017059⟩,⟨true,7821366307838⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3895756095618⟩,⟨true,3895690078425⟩⟩,
    ⟨⟨false,129461623829⟩,⟨false,129462062043⟩⟩, ⟨⟨false,831678653⟩,⟨false,831776859⟩⟩,
    ⟨⟨true,15583389⟩,⟨true,15582346⟩⟩, ⟨⟨true,782003⟩,⟨true,781933⟩⟩,
    ⟨⟨false,14765⟩,⟨false,14771⟩⟩, ⟨⟨false,826⟩,⟨false,830⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3895692898694⟩,⟨false,3895753307708⟩⟩,
    ⟨⟨false,132095314530⟩,⟨false,132096319625⟩⟩, ⟨⟨false,1184377351⟩,⟨false,1184475343⟩⟩,
    ⟨⟨true,13608629⟩,⟨true,13608477⟩⟩, ⟨⟨true,1052294⟩,⟨true,1052193⟩⟩,
    ⟨⟨false,10856⟩,⟨false,10860⟩⟩, ⟨⟨false,1373⟩,⟨false,1377⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1194379405256⟩,⟨false,1194721827156⟩⟩, [
        ⟨⟨false,1187954382310⟩,⟨false,1188301264213⟩⟩,
        ⟨⟨true,123037486018⟩,⟨true,122921413736⟩⟩,
        ⟨⟨false,12799634062⟩,⟨false,12820631943⟩⟩, ⟨⟨true,1344196974⟩,⟨true,1341004459⟩⟩,
        ⟨⟨false,141328601⟩,⟨false,141775926⟩⟩, ⟨⟨true,15039046⟩,⟨true,14979191⟩⟩,
        ⟨⟨false,1596186⟩,⟨false,1603991⟩⟩, ⟨⟨true,171968⟩,⟨true,170951⟩⟩,
        ⟨⟨false,18383⟩,⟨false,18540⟩⟩, ⟨⟨true,2027⟩,⟨true,1967⟩⟩,
        ⟨⟨false,191⟩,⟨false,241⟩⟩, ⟨⟨true,49⟩,⟨true,0⟩⟩], [
        ⟨⟨false,1194379405256⟩,⟨false,1194721827156⟩⟩,
        ⟨⟨true,123710683029⟩,⟨true,123594576220⟩⟩,
        ⟨⟨false,12870580793⟩,⟨false,12891638155⟩⟩, ⟨⟨true,1351729268⟩,⟨true,1348524216⟩⟩,
        ⟨⟨false,142129940⟩,⟨false,142579300⟩⟩, ⟨⟨true,15125174⟩,⟨true,15065021⟩⟩,
        ⟨⟨false,1605426⟩,⟨false,1613267⟩⟩, ⟨⟨true,172974⟩,⟨true,171945⟩⟩,
        ⟨⟨false,18491⟩,⟨false,18648⟩⟩, ⟨⟨true,2040⟩,⟨true,1980⟩⟩,
        ⟨⟨false,192⟩,⟨false,243⟩⟩, ⟨⟨true,49⟩,⟨true,0⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,2011024982183⟩,⟨false,2011549460624⟩⟩, [
        ⟨⟨false,2002293037833⟩,⟨false,2002824475428⟩⟩,
        ⟨⟨true,183935081607⟩,⟨true,183749848158⟩⟩,
        ⟨⟨false,17399263826⟩,⟨false,17430041277⟩⟩, ⟨⟨true,1697189873⟩,⟨true,1692873813⟩⟩,
        ⟨⟨false,168540749⟩,⟨false,169106134⟩⟩, ⟨⟨true,17176666⟩,⟨true,17104958⟩⟩,
        ⟨⟨false,1763775⟩,⟨false,1772762⟩⟩, ⟨⟨true,185422⟩,⟨true,184259⟩⟩,
        ⟨⟨false,19429⟩,⟨false,19642⟩⟩, ⟨⟨true,2138⟩,⟨true,2027⟩⟩,
        ⟨⟨false,177⟩,⟨false,276⟩⟩, ⟨⟨true,81⟩,⟨false,16⟩⟩], [
        ⟨⟨false,2011024982183⟩,⟨false,2011549460624⟩⟩,
        ⟨⟨true,184784760932⟩,⟨true,184599492660⟩⟩,
        ⟨⟨false,17483859277⟩,⟨false,17514712004⟩⟩, ⟨⟨true,1705790956⟩,⟨true,1701459818⟩⟩,
        ⟨⟨false,169426158⟩,⟨false,169993888⟩⟩, ⟨⟨true,17269513⟩,⟨true,17197472⟩⟩,
        ⟨⟨false,1773551⟩,⟨false,1782577⟩⟩, ⟨⟨true,186469⟩,⟨true,185297⟩⟩,
        ⟨⟨false,19539⟩,⟨false,19754⟩⟩, ⟨⟨true,2151⟩,⟨true,2040⟩⟩,
        ⟨⟨false,178⟩,⟨false,278⟩⟩, ⟨⟨true,81⟩,⟨false,16⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2552984998861⟩,⟨false,2553596061623⟩⟩, [
        ⟨⟨false,2543666550796⟩,⟨false,2544285632954⟩⟩,
        ⟨⟨true,208727666379⟩,⟨true,208501293083⟩⟩,
        ⟨⟨false,18568550774⟩,⟨false,18603226496⟩⟩, ⟨⟨true,1754338656⟩,⟨true,1749728832⟩⟩,
        ⟨⟨false,171374461⟩,⟨false,171960167⟩⟩, ⟨⟨true,17322235⟩,⟨true,17249147⟩⟩,
        ⟨⟨false,1771225⟩,⟨false,1780331⟩⟩, ⟨⟨true,185843⟩,⟨true,184629⟩⟩,
        ⟨⟨false,19429⟩,⟨false,19690⟩⟩, ⟨⟨true,2170⟩,⟨true,2011⟩⟩,
        ⟨⟨false,161⟩,⟨false,308⟩⟩, ⟨⟨true,113⟩,⟨false,32⟩⟩], [
        ⟨⟨false,2552984998861⟩,⟨false,2553596061623⟩⟩,
        ⟨⟨true,209605866340⟩,⟨true,209379454989⟩⟩,
        ⟨⟨false,18654567565⟩,⟨false,18689321627⟩⟩, ⟨⟨true,1763012383⟩,⟨true,1758387175⟩⟩,
        ⟨⟨false,172263616⟩,⟨false,172851694⟩⟩, ⟨⟨true,17415278⟩,⟨true,17341858⟩⟩,
        ⟨⟨false,1781010⟩,⟨false,1790158⟩⟩, ⟨⟨true,186891⟩,⟨true,185667⟩⟩,
        ⟨⟨false,19539⟩,⟨false,19802⟩⟩, ⟨⟨true,2183⟩,⟨true,2024⟩⟩,
        ⟨⟨false,162⟩,⟨false,310⟩⟩, ⟨⟨true,113⟩,⟨false,32⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2902079627689⟩,⟨false,2902724616263⟩⟩, [
        ⟨⟨false,2892700752068⟩,⟨false,2893353960371⟩⟩,
        ⟨⟨true,214527614931⟩,⟨true,214276535544⟩⟩,
        ⟨⟨false,18688680622⟩,⟨false,18724372254⟩⟩, ⟨⟨true,1757141867⟩,⟨true,1752496035⟩⟩,
        ⟨⟨false,171441887⟩,⟨false,172028865⟩⟩, ⟨⟨true,17324004⟩,⟨true,17250833⟩⟩,
        ⟨⟨false,1771248⟩,⟨false,1780404⟩⟩, ⟨⟨true,185875⟩,⟨true,184613⟩⟩,
        ⟨⟨false,19413⟩,⟨false,19722⟩⟩, ⟨⟨true,2202⟩,⟨true,1995⟩⟩,
        ⟨⟨false,145⟩,⟨false,340⟩⟩, ⟨⟨true,145⟩,⟨false,48⟩⟩], [
        ⟨⟨false,2902079627689⟩,⟨false,2902724616263⟩⟩,
        ⟨⟨true,215407209044⟩,⟨true,215156088917⟩⟩,
        ⟨⟨false,18774731327⟩,⟨false,18810501544⟩⟩, ⟨⟨true,1765816466⟩,⟨true,1761155232⟩⟩,
        ⟨⟨false,172331064⟩,⟨false,172920414⟩⟩, ⟨⟨true,17417047⟩,⟨true,17343544⟩⟩,
        ⟨⟨false,1781033⟩,⟨false,1790231⟩⟩, ⟨⟨true,186923⟩,⟨true,185651⟩⟩,
        ⟨⟨false,19523⟩,⟨false,19834⟩⟩, ⟨⟨true,2215⟩,⟨true,2008⟩⟩,
        ⟨⟨false,146⟩,⟨false,342⟩⟩, ⟨⟨true,145⟩,⟨false,48⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,3120325999272⟩,⟨false,3120993039977⟩⟩, [
        ⟨⟨false,3110921419898⟩,⟨false,3111596813125⟩⟩,
        ⟨⟨true,211745361166⟩,⟨true,211479132361⟩⟩,
        ⟨⟨false,18739738821⟩,⟨false,18775851377⟩⟩, ⟨⟨true,1756071587⟩,⟨true,1751412397⟩⟩,
        ⟨⟨false,171465983⟩,⟨false,172053425⟩⟩, ⟨⟨true,17323454⟩,⟨true,17250228⟩⟩,
        ⟨⟨false,1771242⟩,⟨false,1780447⟩⟩, ⟨⟨true,185891⟩,⟨true,184581⟩⟩,
        ⟨⟨false,19397⟩,⟨false,19754⟩⟩, ⟨⟨true,2218⟩,⟨true,1963⟩⟩,
        ⟨⟨false,129⟩,⟨false,372⟩⟩, ⟨⟨true,161⟩,⟨false,80⟩⟩], [
        ⟨⟨false,3120325999272⟩,⟨false,3120993039977⟩⟩,
        ⟨⟨true,212624415040⟩,⟨true,212358148881⟩⟩,
        ⟨⟨false,18825801661⟩,⟨false,18861992864⟩⟩, ⟨⟨true,1764745902⟩,⟨true,1760071305⟩⟩,
        ⟨⟨false,172355167⟩,⟨false,172944982⟩⟩, ⟨⟨true,17416497⟩,⟨true,17342938⟩⟩,
        ⟨⟨false,1781027⟩,⟨false,1790274⟩⟩, ⟨⟨true,186939⟩,⟨true,185619⟩⟩,
        ⟨⟨false,19507⟩,⟨false,19866⟩⟩, ⟨⟨true,2231⟩,⟨true,1976⟩⟩,
        ⟨⟨false,130⟩,⟨false,374⟩⟩, ⟨⟨true,161⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩,
        ⟨⟨true,144⟩,⟨false,96⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,3252752916809⟩,⟨false,3253444189990⟩⟩, [
        ⟨⟨false,3243224750413⟩,⟨false,3243924711103⟩⟩,
        ⟨⟨true,206148555722⟩,⟨true,205872805318⟩⟩,
        ⟨⟨false,18986080335⟩,⟨false,19022922111⟩⟩, ⟨⟨true,1744827731⟩,⟨true,1740118492⟩⟩,
        ⟨⟨false,171995948⟩,⟨false,172586740⟩⟩, ⟨⟨true,17297788⟩,⟨true,17224316⟩⟩,
        ⟨⟨false,1772492⟩,⟨false,1781757⟩⟩, ⟨⟨true,185851⟩,⟨true,184492⟩⟩,
        ⟨⟨false,19381⟩,⟨false,19786⟩⟩, ⟨⟨true,2234⟩,⟨true,1931⟩⟩,
        ⟨⟨false,113⟩,⟨false,404⟩⟩, ⟨⟨true,177⟩,⟨false,112⟩⟩], [
        ⟨⟨false,3252752916809⟩,⟨false,3253444189990⟩⟩,
        ⟨⟨true,207021967615⟩,⟨true,206746188512⟩⟩,
        ⟨⟨false,19072409229⟩,⟨false,19109329502⟩⟩, ⟨⟨true,1753489158⟩,⟨true,1748764480⟩⟩,
        ⟨⟨false,172885773⟩,⟨false,173478940⟩⟩, ⟨⟨true,17390797⟩,⟨true,17316996⟩⟩,
        ⟨⟨false,1782281⟩,⟨false,1791586⟩⟩, ⟨⟨true,186899⟩,⟨true,185529⟩⟩,
        ⟨⟨false,19491⟩,⟨false,19898⟩⟩, ⟨⟨true,2247⟩,⟨true,1944⟩⟩,
        ⟨⟨false,114⟩,⟨false,406⟩⟩, ⟨⟨true,177⟩,⟨false,112⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩,
        ⟨⟨true,160⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,3330744455975⟩,⟨false,3331456498682⟩⟩, [
        ⟨⟨false,3321010980233⟩,⟨false,3321732032422⟩⟩,
        ⟨⟨true,200545054491⟩,⟨true,200263212297⟩⟩,
        ⟨⟨false,19395408323⟩,⟨false,19433047108⟩⟩, ⟨⟨true,1714512849⟩,⟨true,1709721635⟩⟩,
        ⟨⟨false,174270758⟩,⟨false,174869839⟩⟩, ⟨⟨true,17124953⟩,⟨true,17050636⟩⟩,
        ⟨⟨false,1785765⟩,⟨false,1795142⟩⟩, ⟨⟨true,184840⟩,⟨true,183427⟩⟩,
        ⟨⟨false,19440⟩,⟨false,19893⟩⟩, ⟨⟨true,2249⟩,⟨true,1898⟩⟩, ⟨⟨false,97⟩,⟨false,436⟩⟩,
        ⟨⟨true,193⟩,⟨false,144⟩⟩], [
        ⟨⟨false,3330744455975⟩,⟨false,3331456498682⟩⟩,
        ⟨⟨true,201403262001⟩,⟨true,201121400672⟩⟩,
        ⟨⟨false,19482878359⟩,⟨false,19520595645⟩⟩, ⟨⟨true,1723087550⟩,⟨true,1718280829⟩⟩,
        ⟨⟨false,175167249⟩,⟨false,175768723⟩⟩, ⟨⟨true,17217444⟩,⟨true,17142797⟩⟩,
        ⟨⟨false,1795593⟩,⟨false,1805010⟩⟩, ⟨⟨true,185883⟩,⟨true,184463⟩⟩,
        ⟨⟨false,19550⟩,⟨false,20005⟩⟩, ⟨⟨true,2262⟩,⟨true,1911⟩⟩, ⟨⟨false,98⟩,⟨false,438⟩⟩,
        ⟨⟨true,193⟩,⟨false,144⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩, ⟨⟨true,176⟩,⟨false,160⟩⟩,
        ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,3375326568587⟩,⟨false,3376054259484⟩⟩, [
        ⟨⟨false,3365360094034⟩,⟨false,3366097025084⟩⟩,
        ⟨⟨true,196023818604⟩,⟨true,195738041416⟩⟩,
        ⟨⟨false,19859570676⟩,⟨false,19897912648⟩⟩, ⟨⟨true,1666522776⟩,⟨true,1661630636⟩⟩,
        ⟨⟨false,179267178⟩,⟨false,179879527⟩⟩, ⟨⟨true,16601248⟩,⟨true,16525165⟩⟩,
        ⟨⟨false,1841008⟩,⟨false,1850639⟩⟩, ⟨⟨true,178995⟩,⟨true,177508⟩⟩,
        ⟨⟨false,20041⟩,⟨false,20547⟩⟩, ⟨⟨true,2205⟩,⟨true,1806⟩⟩, ⟨⟨false,82⟩,⟨false,469⟩⟩,
        ⟨⟨true,209⟩,⟨false,176⟩⟩], [
        ⟨⟨false,3375326568587⟩,⟨false,3376054259484⟩⟩,
        ⟨⟨true,196857936544⟩,⟨true,196572147458⟩⟩,
        ⟨⟨false,19949548853⟩,⟨false,19987969964⟩⟩, ⟨⟨true,1674834539⟩,⟨true,1669926703⟩⟩,
        ⟨⟨false,180191413⟩,⟨false,180806195⟩⟩, ⟨⟨true,16690795⟩,⟨true,16614371⟩⟩,
        ⟨⟨false,1851151⟩,⟨false,1860823⟩⟩, ⟨⟨true,180003⟩,⟨true,178511⟩⟩,
        ⟨⟨false,20158⟩,⟨false,20665⟩⟩, ⟨⟨true,2217⟩,⟨true,1818⟩⟩, ⟨⟨false,83⟩,⟨false,471⟩⟩,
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
    ⟨true, ⟨⟨false,3224252511164⟩,⟨false,3225641628550⟩⟩, [
        ⟨⟨false,3206058502750⟩,⟨false,3207453970174⟩⟩,
        ⟨⟨true,340218333048⟩,⟨true,339851140999⟩⟩,
        ⟨⟨false,36244359233⟩,⟨false,36308512080⟩⟩, ⟨⟨true,3897795921⟩,⟨true,3888059810⟩⟩,
        ⟨⟨false,419430466⟩,⟨false,420807471⟩⟩, ⟨⟨true,45675764⟩,⟨true,45488903⟩⟩,
        ⟨⟨false,4958448⟩,⟨false,4983164⟩⟩, ⟨⟨true,546293⟩,⟨true,543058⟩⟩,
        ⟨⟨false,59728⟩,⟨false,60175⟩⟩, ⟨⟨true,6669⟩,⟨true,6582⟩⟩,
        ⟨⟨false,708⟩,⟨false,764⟩⟩, ⟨⟨true,106⟩,⟨true,57⟩⟩], [
        ⟨⟨false,3224252511164⟩,⟨false,3225641628550⟩⟩,
        ⟨⟨true,342170880982⟩,⟨true,341802937531⟩⟩,
        ⟨⟨false,36454918902⟩,⟨false,36519316286⟩⟩, ⟨⟨true,3920677901⟩,⟨true,3910896567⟩⟩,
        ⟨⟨false,421919837⟩,⟨false,423303920⟩⟩, ⟨⟨true,45949442⟩,⟨true,45761561⟩⟩,
        ⟨⟨false,4988447⟩,⟨false,5013300⟩⟩, ⟨⟨true,549625⟩,⟨true,546369⟩⟩,
        ⟨⟨false,60094⟩,⟨false,60545⟩⟩, ⟨⟨true,6712⟩,⟨true,6622⟩⟩,
        ⟨⟨false,714⟩,⟨false,767⟩⟩, ⟨⟨true,108⟩,⟨true,57⟩⟩, ⟨⟨true,13⟩,⟨false,37⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,4898234797661⟩,⟨false,4900226008430⟩⟩, [
        ⟨⟨false,4875035044363⟩,⟨false,4877035910717⟩⟩,
        ⟨⟨true,468695917731⟩,⟨true,468167148737⟩⟩,
        ⟨⟨false,46225743806⟩,⟨false,46312209421⟩⟩, ⟨⟨true,4685392409⟩,⟨true,4673073012⟩⟩,
        ⟨⟨false,481804233⟩,⟨false,483457288⟩⟩, ⟨⟨true,50706776⟩,⟨true,50491662⟩⟩,
        ⟨⟨false,5363144⟩,⟨false,5390699⟩⟩, ⟨⟨true,579580⟩,⟨true,576037⟩⟩,
        ⟨⟨false,62418⟩,⟨false,62928⟩⟩, ⟨⟨true,6921⟩,⟨true,6783⟩⟩,
        ⟨⟨false,705⟩,⟨false,809⟩⟩, ⟨⟨true,138⟩,⟨true,41⟩⟩], [
        ⟨⟨false,4898234797661⟩,⟨false,4900226008430⟩⟩,
        ⟨⟨true,471042324622⟩,⟨true,470512646235⟩⟩,
        ⟨⟨false,46467586143⟩,⟨false,46554344323⟩⟩, ⟨⟨true,4710790413⟩,⟨true,4698418915⟩⟩,
        ⟨⟨false,484496590⟩,⟨false,486157544⟩⟩, ⟨⟨true,50997092⟩,⟨true,50780872⟩⟩,
        ⟨⟨false,5394501⟩,⟨false,5422202⟩⟩, ⟨⟨true,583024⟩,⟨true,579460⟩⟩,
        ⟨⟨false,62793⟩,⟨false,63310⟩⟩, ⟨⟨true,6964⟩,⟨true,6825⟩⟩,
        ⟨⟨false,711⟩,⟨false,812⟩⟩, ⟨⟨true,140⟩,⟨true,41⟩⟩, ⟨⟨true,29⟩,⟨false,69⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,5738874646953⟩,⟨false,5741109024111⟩⟩, [
        ⟨⟨false,5714695687317⟩,⟨false,5716940900277⟩⟩,
        ⟨⟨true,508637209857⟩,⟨true,508038443408⟩⟩,
        ⟨⟨false,48178392590⟩,⟨false,48271487836⟩⟩, ⟨⟨true,4784136837⟩,⟨true,4771306455⟩⟩,
        ⟨⟨false,486860327⟩,⟨false,488549699⟩⟩, ⟨⟨true,50974528⟩,⟨true,50756910⟩⟩,
        ⟨⟨false,5377267⟩,⟨false,5405019⟩⟩, ⟨⟨true,580376⟩,⟨true,576780⟩⟩,
        ⟨⟨false,62438⟩,⟨false,62996⟩⟩, ⟨⟨true,6953⟩,⟨true,6767⟩⟩,
        ⟨⟨false,689⟩,⟨false,841⟩⟩, ⟨⟨true,170⟩,⟨true,25⟩⟩], [
        ⟨⟨false,5738874646953⟩,⟨false,5741109024111⟩⟩,
        ⟨⟨true,511032910499⟩,⟨true,510433202612⟩⟩,
        ⟨⟨false,48422770475⟩,⟨false,48516164989⟩⟩, ⟨⟨true,4809668503⟩,⟨true,4796785387⟩⟩,
        ⟨⟨false,489559771⟩,⟨false,491257096⟩⟩, ⟨⟨true,51265233⟩,⟨true,51046503⟩⟩,
        ⟨⟨false,5408647⟩,⟨false,5436542⟩⟩, ⟨⟨true,583820⟩,⟨true,580204⟩⟩,
        ⟨⟨false,62813⟩,⟨false,63378⟩⟩, ⟨⟨true,6996⟩,⟨true,6809⟩⟩,
        ⟨⟨false,695⟩,⟨false,844⟩⟩, ⟨⟨true,172⟩,⟨true,25⟩⟩, ⟨⟨true,45⟩,⟨false,101⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,6147199959113⟩,⟨false,6149524001412⟩⟩, [
        ⟨⟨false,6122941149672⟩,⟨false,6125276201786⟩⟩,
        ⟨⟨true,515939047540⟩,⟨true,515310038549⟩⟩,
        ⟨⟨false,48337238407⟩,⟨false,48431644781⟩⟩, ⟨⟨true,4787994109⟩,⟨true,4775115013⟩⟩,
        ⟨⟨false,486956512⟩,⟨false,488647660⟩⟩, ⟨⟨true,50977123⟩,⟨true,50759406⟩⟩,
        ⟨⟨false,5377314⟩,⟨false,5405114⟩⟩, ⟨⟨true,580408⟩,⟨true,576764⟩⟩,
        ⟨⟨false,62422⟩,⟨false,63028⟩⟩, ⟨⟨true,6985⟩,⟨true,6751⟩⟩,
        ⟨⟨false,673⟩,⟨false,873⟩⟩, ⟨⟨true,202⟩,⟨true,9⟩⟩], [
        ⟨⟨false,6147199959113⟩,⟨false,6149524001412⟩⟩,
        ⟨⟨true,518336667625⟩,⟨true,517706711836⟩⟩,
        ⟨⟨false,48581664642⟩,⟨false,48676370672⟩⟩, ⟨⟨true,4813527056⟩,⟨true,4800595206⟩⟩,
        ⟨⟨false,489655990⟩,⟨false,491355091⟩⟩, ⟨⟨true,51267829⟩,⟨true,51049000⟩⟩,
        ⟨⟨false,5408694⟩,⟨false,5436637⟩⟩, ⟨⟨true,583852⟩,⟨true,580188⟩⟩,
        ⟨⟨false,62797⟩,⟨false,63410⟩⟩, ⟨⟨true,7028⟩,⟨true,6793⟩⟩,
        ⟨⟨false,679⟩,⟨false,876⟩⟩, ⟨⟨true,204⟩,⟨true,9⟩⟩, ⟨⟨true,61⟩,⟨false,133⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,6339032999921⟩,⟨false,6341400383094⟩⟩, [
        ⟨⟨false,6314753070001⟩,⟨false,6317131570249⟩⟩,
        ⟨⟨true,513625021740⟩,⟨true,512982725429⟩⟩,
        ⟨⟨false,48379204337⟩,⟨false,48473936312⟩⟩, ⟨⟨true,4787116781⟩,⟨true,4774227521⟩⟩,
        ⟨⟨false,486976316⟩,⟨false,488667822⟩⟩, ⟨⟨true,50976675⟩,⟨true,50758904⟩⟩,
        ⟨⟨false,5377306⟩,⟨false,5405154⟩⟩, ⟨⟨true,580425⟩,⟨true,576733⟩⟩,
        ⟨⟨false,62406⟩,⟨false,63060⟩⟩, ⟨⟨true,7002⟩,⟨true,6720⟩⟩,
        ⟨⟨false,657⟩,⟨false,905⟩⟩, ⟨⟨true,219⟩,⟨false,22⟩⟩], [
        ⟨⟨false,6339032999921⟩,⟨false,6341400383094⟩⟩,
        ⟨⟨true,516022199297⟩,⟨true,515378958721⟩⟩,
        ⟨⟨false,48623640565⟩,⟨false,48718672193⟩⟩, ⟨⟨true,4812649490⟩,⟨true,4799707476⟩⟩,
        ⟨⟨false,489675799⟩,⟨false,491375260⟩⟩, ⟨⟨true,51267381⟩,⟨true,51048497⟩⟩,
        ⟨⟨false,5408686⟩,⟨false,5436677⟩⟩, ⟨⟨true,583869⟩,⟨true,580157⟩⟩,
        ⟨⟨false,62781⟩,⟨false,63442⟩⟩, ⟨⟨true,7045⟩,⟨true,6762⟩⟩,
        ⟨⟨false,663⟩,⟨false,908⟩⟩, ⟨⟨true,221⟩,⟨false,22⟩⟩, ⟨⟨true,77⟩,⟨false,165⟩⟩,
        ⟨⟨true,145⟩,⟨false,95⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,6426200858765⟩,⟨false,6428597049984⟩⟩, [
        ⟨⟨false,6401839584925⟩,⟨false,6404247106323⟩⟩,
        ⟨⟨true,509942940305⟩,⟨true,509294621483⟩⟩,
        ⟨⟨false,48541355014⟩,⟨false,48636558969⟩⟩, ⟨⟨true,4779697587⟩,⟨true,4766778342⟩⟩,
        ⟨⟨false,487327546⟩,⟨false,489021063⟩⟩, ⟨⟨true,50959558⟩,⟨true,50741632⟩⟩,
        ⟨⟨false,5378139⟩,⟨false,5406042⟩⟩, ⟨⟨true,580405⟩,⟨true,576665⟩⟩,
        ⟨⟨false,62390⟩,⟨false,63092⟩⟩, ⟨⟨true,7018⟩,⟨true,6688⟩⟩,
        ⟨⟨false,641⟩,⟨false,937⟩⟩, ⟨⟨true,235⟩,⟨false,54⟩⟩], [
        ⟨⟨false,6426200858765⟩,⟨false,6428597049984⟩⟩,
        ⟨⟨true,512336396375⟩,⟨true,511687137788⟩⟩,
        ⟨⟨false,48785967514⟩,⟨false,48881471025⟩⟩, ⟨⟨true,4805221697⟩,⟨true,4792249690⟩⟩,
        ⟨⟨false,490027461⟩,⟨false,491728932⟩⟩, ⟨⟨true,51250245⟩,⟨true,51031199⟩⟩,
        ⟨⟨false,5409520⟩,⟨false,5437566⟩⟩, ⟨⟨true,583849⟩,⟨true,580088⟩⟩,
        ⟨⟨false,62765⟩,⟨false,63474⟩⟩, ⟨⟨true,7061⟩,⟨true,6730⟩⟩,
        ⟨⟨false,647⟩,⟨false,940⟩⟩, ⟨⟨true,237⟩,⟨false,54⟩⟩, ⟨⟨true,93⟩,⟨false,197⟩⟩,
        ⟨⟨true,161⟩,⟨false,127⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,6464512081463⟩,⟨false,6466925013604⟩⟩, [
        ⟨⟨false,6440047929459⟩,⟨false,6442472338309⟩⟩,
        ⟨⟨true,507162919980⟩,⟨true,506511751922⟩⟩,
        ⟨⟨false,48746479850⟩,⟨false,48842069971⟩⟩, ⟨⟨true,4764347713⟩,⟨true,4751387933⟩⟩,
        ⟨⟨false,488492077⟩,⟨false,490189498⟩⟩, ⟨⟨true,50870063⟩,⟨true,50651724⟩⟩,
        ⟨⟨false,5385083⟩,⟨false,5413066⟩⟩, ⟨⟨true,579880⟩,⟨true,576088⟩⟩,
        ⟨⟨false,62409⟩,⟨false,63159⟩⟩, ⟨⟨true,7034⟩,⟨true,6656⟩⟩,
        ⟨⟨false,625⟩,⟨false,969⟩⟩, ⟨⟨true,251⟩,⟨false,86⟩⟩], [
        ⟨⟨false,6464512081463⟩,⟨false,6466925013604⟩⟩,
        ⟨⟨true,509548677653⟩,⟨true,508896574045⟩⟩,
        ⟨⟨false,48991676406⟩,⟨false,49087566200⟩⟩, ⟨⟨true,4789826920⟩,⟨true,4776814342⟩⟩,
        ⟨⟨false,491195488⟩,⟨false,492900869⟩⟩, ⟨⟨true,51160475⟩,⟨true,50941017⟩⟩,
        ⟨⟨false,5416486⟩,⟨false,5444613⟩⟩, ⟨⟨true,583321⟩,⟨true,579509⟩⟩,
        ⟨⟨false,62784⟩,⟨false,63541⟩⟩, ⟨⟨true,7077⟩,⟨true,6698⟩⟩,
        ⟨⟨false,631⟩,⟨false,972⟩⟩, ⟨⟨true,253⟩,⟨false,86⟩⟩, ⟨⟨true,109⟩,⟨false,229⟩⟩,
        ⟨⟨true,177⟩,⟨false,159⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,6480798748151⟩,⟨false,6483220562729⟩⟩, [
        ⟨⟨false,6456246895721⟩,⟨false,6458680258392⟩⟩,
        ⟨⟨true,505486503905⟩,⟨true,504833773032⟩⟩,
        ⟨⟨false,48921196496⟩,⟨false,49017039867⟩⟩, ⟨⟨true,4746008932⟩,⟨true,4733011585⟩⟩,
        ⟨⟨false,490430749⟩,⟨false,492133225⟩⟩, ⟨⟨true,50663680⟩,⟨true,50444673⟩⟩,
        ⟨⟨false,5407185⟩,⟨false,5435291⟩⟩, ⟨⟨true,577514⟩,⟨true,573666⟩⟩,
        ⟨⟨false,62645⟩,⟨false,63443⟩⟩, ⟨⟨true,7030⟩,⟨true,6604⟩⟩,
        ⟨⟨false,609⟩,⟨false,1001⟩⟩, ⟨⟨true,267⟩,⟨false,118⟩⟩], [
        ⟨⟨false,6480798748151⟩,⟨false,6483220562729⟩⟩,
        ⟨⟨true,507863055403⟩,⟨true,507209391995⟩⟩,
        ⟨⟨false,49167366237⟩,⟨false,49263509661⟩⟩, ⟨⟨true,4771384524⟩,⟨true,4758334291⟩⟩,
        ⟨⟨false,493145267⟩,⟨false,494855719⟩⟩, ⟨⟨true,50952892⟩,⟨true,50732767⟩⟩,
        ⟨⟨false,5438719⟩,⟨false,5466971⟩⟩, ⟨⟨true,580944⟩,⟨true,577074⟩⟩,
        ⟨⟨false,63020⟩,⟨false,63826⟩⟩, ⟨⟨true,7073⟩,⟨true,6646⟩⟩,
        ⟨⟨false,615⟩,⟨false,1004⟩⟩, ⟨⟨true,269⟩,⟨false,118⟩⟩, ⟨⟨true,125⟩,⟨false,261⟩⟩,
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
        (hz : (⟨⟨false,1088939400586⟩,⟨false,1099511627776⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 2 bands d0 d1 θ :=
    enclose (p := 2) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,1088939400586⟩,⟨false,1099511627776⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA112) (ab := accB112)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z103B1
