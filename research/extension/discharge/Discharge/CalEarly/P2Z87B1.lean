import Discharge.CalEarly.P2Z87D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z87B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P2Z87D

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

private def midA : Iv := ⟨⟨false,14900810393626⟩,⟨false,14902890244807⟩⟩
private def halfA : Iv := ⟨⟨false,3801501544097⟩,⟨false,3801549650420⟩⟩
private def midB : Iv := ⟨⟨false,22718448031812⟩,⟨false,22720644238826⟩⟩
private def halfB : Iv := ⟨⟨false,4016136094084⟩,⟨false,4016204343604⟩⟩
private def midDiff : Iv := ⟨⟨true,7817753994021⟩,⟨true,7817637638183⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3893825612746⟩,⟨true,3893761507255⟩⟩,
    ⟨⟨false,129447676911⟩,⟨false,129448110574⟩⟩, ⟨⟨false,828552029⟩,⟨false,828650150⟩⟩,
    ⟨⟨true,15615135⟩,⟨true,15614101⟩⟩, ⟨⟨true,779976⟩,⟨true,779908⟩⟩,
    ⟨⟨false,14818⟩,⟨false,14823⟩⟩, ⟨⟨false,823⟩,⟨false,826⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3893763457739⟩,⟨false,3893823694712⟩⟩,
    ⟨⟨false,132063236279⟩,⟨false,132064236405⟩⟩, ⟨⟨false,1181243220⟩,⟨false,1181341133⟩⟩,
    ⟨⟨true,13611881⟩,⟨true,13611738⟩⟩, ⟨⟨true,1049270⟩,⟨true,1049171⟩⟩,
    ⟨⟨false,10882⟩,⟨false,10886⟩⟩, ⟨⟨false,1366⟩,⟨false,1369⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1184967568586⟩,⟨false,1185306222583⟩⟩, [
        ⟨⟨false,1178595092334⟩,⟨false,1178937968709⟩⟩,
        ⟨⟨true,122049424078⟩,⟨true,121936507625⟩⟩,
        ⟨⟨false,12695386515⟩,⟨false,12715766030⟩⟩, ⟨⟨true,1333005242⟩,⟨true,1329908360⟩⟩,
        ⟨⟨false,140141166⟩,⟨false,140575105⟩⟩, ⟨⟨true,14909547⟩,⟨true,14851467⟩⟩,
        ⟨⟨false,1582383⟩,⟨false,1589956⟩⟩, ⟨⟨true,170439⟩,⟨true,169450⟩⟩,
        ⟨⟨false,18219⟩,⟨false,18374⟩⟩, ⟨⟨true,2008⟩,⟨true,1948⟩⟩,
        ⟨⟨false,190⟩,⟨false,239⟩⟩, ⟨⟨true,49⟩,⟨true,0⟩⟩], [
        ⟨⟨false,1184967568586⟩,⟨false,1185306222583⟩⟩,
        ⟨⟨true,122717037731⟩,⟨true,122604077374⟩⟩,
        ⟨⟨false,12765734779⟩,⟨false,12786173101⟩⟩, ⟨⟨true,1340472915⟩,⟨true,1337363744⟩⟩,
        ⟨⟨false,140935547⟩,⟨false,141371475⟩⟩, ⟨⟨true,14994908⟩,⟨true,14936542⟩⟩,
        ⟨⟨false,1591538⟩,⟨false,1599149⟩⟩, ⟨⟨true,171436⟩,⟨true,170437⟩⟩,
        ⟨⟨false,18328⟩,⟨false,18481⟩⟩, ⟨⟨true,2021⟩,⟨true,1958⟩⟩,
        ⟨⟨false,191⟩,⟨false,239⟩⟩, ⟨⟨true,49⟩,⟨true,0⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1996966585787⟩,⟨false,1997485570726⟩⟩, [
        ⟨⟨false,1988301207833⟩,⟨false,1988826798683⟩⟩,
        ⟨⟨true,182588541631⟩,⟨true,182408364877⟩⟩,
        ⟨⟨false,17267275251⟩,⟨false,17297156124⟩⟩, ⟨⟨true,1683786460⟩,⟨true,1679597719⟩⟩,
        ⟨⟨false,167180392⟩,⟨false,167729127⟩⟩, ⟨⟨true,17033007⟩,⟨true,16963403⟩⟩,
        ⟨⟨false,1748856⟩,⟨false,1757581⟩⟩, ⟨⟨true,183800⟩,⟨true,182668⟩⟩,
        ⟨⟨false,19258⟩,⟨false,19467⟩⟩, ⟨⟨true,2117⟩,⟨true,2008⟩⟩,
        ⟨⟨false,176⟩,⟨false,273⟩⟩, ⟨⟨true,81⟩,⟨false,16⟩⟩], [
        ⟨⟨false,1996966585787⟩,⟨false,1997485570726⟩⟩,
        ⟨⟨true,183431539708⟩,⟨true,183251315211⟩⟩,
        ⟨⟨false,17351184889⟩,⟨false,17381140219⟩⟩, ⟨⟨true,1692315895⟩,⟨true,1688112362⟩⟩,
        ⟨⟨false,168058279⟩,⟨false,168609304⟩⟩, ⟨⟨true,17125044⟩,⟨true,17055112⟩⟩,
        ⟨⟨false,1758545⟩,⟨false,1767308⟩⟩, ⟨⟨true,184839⟩,⟨true,183700⟩⟩,
        ⟨⟨false,19370⟩,⟨false,19576⟩⟩, ⟨⟨true,2132⟩,⟨true,2018⟩⟩,
        ⟨⟨false,177⟩,⟨false,273⟩⟩, ⟨⟨true,81⟩,⟨false,16⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2537045664506⟩,⟨false,2537650502703⟩⟩, [
        ⟨⟨false,2527796143448⟩,⟨false,2528408602338⟩⟩,
        ⟨⟨true,207287967317⟩,⟨true,207067779440⟩⟩,
        ⟨⟨false,18431941487⟩,⟨false,18465616831⟩⟩, ⟨⟨true,1740690707⟩,⟨true,1736215687⟩⟩,
        ⟨⟨false,170001715⟩,⟨false,170570283⟩⟩, ⟨⟨true,17177889⟩,⟨true,17106935⟩⟩,
        ⟨⟨false,1756272⟩,⟨false,1765115⟩⟩, ⟨⟨true,184220⟩,⟨true,183035⟩⟩,
        ⟨⟨false,19258⟩,⟨false,19515⟩⟩, ⟨⟨true,2149⟩,⟨true,1992⟩⟩,
        ⟨⟨false,160⟩,⟨false,305⟩⟩, ⟨⟨true,113⟩,⟨false,32⟩⟩], [
        ⟨⟨false,2537045664506⟩,⟨false,2537650502703⟩⟩,
        ⟨⟨true,208159366004⟩,⟨true,207939126246⟩⟩,
        ⟨⟨false,18517266152⟩,⟨false,18551018998⟩⟩, ⟨⟨true,1749292447⟩,⟨true,1744802329⟩⟩,
        ⟨⟨false,170883332⟩,⟨false,171454207⟩⟩, ⟨⟨true,17270122⟩,⟨true,17198838⟩⟩,
        ⟨⟨false,1765971⟩,⟨false,1774851⟩⟩, ⟨⟨true,185259⟩,⟨true,184067⟩⟩,
        ⟨⟨false,19370⟩,⟨false,19624⟩⟩, ⟨⟨true,2164⟩,⟨true,2002⟩⟩,
        ⟨⟨false,161⟩,⟨false,305⟩⟩, ⟨⟨true,113⟩,⟨false,32⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2885713573328⟩,⟨false,2886352035746⟩⟩, [
        ⟨⟨false,2876403762149⟩,⟨false,2877050035397⟩⟩,
        ⟨⟨true,213077041546⟩,⟨true,212832805047⟩⟩,
        ⟨⟨false,18551817970⟩,⟨false,18586486677⟩⟩, ⟨⟨true,1743486618⟩,⟨true,1738976314⟩⟩,
        ⟨⟨false,170068963⟩,⟨false,170638781⟩⟩, ⟨⟨true,17179651⟩,⟨true,17108616⟩⟩,
        ⟨⟨false,1756295⟩,⟨false,1765188⟩⟩, ⟨⟨true,184252⟩,⟨true,183019⟩⟩,
        ⟨⟨false,19242⟩,⟨false,19547⟩⟩, ⟨⟨true,2181⟩,⟨true,1976⟩⟩,
        ⟨⟨false,144⟩,⟨false,337⟩⟩, ⟨⟨true,145⟩,⟨false,48⟩⟩], [
        ⟨⟨false,2885713573328⟩,⟨false,2886352035746⟩⟩,
        ⟨⟨true,213949830960⟩,⟨true,213705539802⟩⟩,
        ⟨⟨false,18637176452⟩,⟨false,18671922910⟩⟩, ⟨⟨true,1752089223⟩,⟨true,1747563811⟩⟩,
        ⟨⟨false,170950602⟩,⟨false,171522729⟩⟩, ⟨⟨true,17271884⟩,⟨true,17200519⟩⟩,
        ⟨⟨false,1765994⟩,⟨false,1774924⟩⟩, ⟨⟨true,185291⟩,⟨true,184051⟩⟩,
        ⟨⟨false,19354⟩,⟨false,19656⟩⟩, ⟨⟨true,2196⟩,⟨true,1986⟩⟩,
        ⟨⟨false,145⟩,⟨false,337⟩⟩, ⟨⟨true,145⟩,⟨false,48⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,3104190233165⟩,⟨false,3104850603843⟩⟩, [
        ⟨⟨false,3094854675188⟩,⟨false,3095522984754⟩⟩,
        ⟨⟨true,210290146375⟩,⟨true,210031133018⟩⟩,
        ⟨⟨false,18602971471⟩,⟨false,18638052117⟩⟩, ⟨⟨true,1742414202⟩,⟨true,1737890780⟩⟩,
        ⟨⟨false,170093112⟩,⟨false,170663386⟩⟩, ⟨⟨true,17179100⟩,⟨true,17108008⟩⟩,
        ⟨⟨false,1756289⟩,⟨false,1765231⟩⟩, ⟨⟨true,184268⟩,⟨true,182987⟩⟩,
        ⟨⟨false,19226⟩,⟨false,19579⟩⟩, ⟨⟨true,2197⟩,⟨true,1944⟩⟩,
        ⟨⟨false,128⟩,⟨false,369⟩⟩, ⟨⟨true,161⟩,⟨false,80⟩⟩], [
        ⟨⟨false,3104190233165⟩,⟨false,3104850603843⟩⟩,
        ⟨⟨true,211162394559⟩,⟨true,210903329895⟩⟩,
        ⟨⟨false,18688342109⟩,⟨false,18723500572⟩⟩, ⟨⟨true,1751016519⟩,⟨true,1746477987⟩⟩,
        ⟨⟨false,170974757⟩,⟨false,171547341⟩⟩, ⟨⟨true,17271333⟩,⟨true,17199911⟩⟩,
        ⟨⟨false,1765988⟩,⟨false,1774967⟩⟩, ⟨⟨true,185307⟩,⟨true,184019⟩⟩,
        ⟨⟨false,19338⟩,⟨false,19688⟩⟩, ⟨⟨true,2212⟩,⟨true,1954⟩⟩,
        ⟨⟨false,129⟩,⟨false,369⟩⟩, ⟨⟨true,161⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩,
        ⟨⟨true,144⟩,⟨false,96⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,3237062397218⟩,⟨false,3237746958760⟩⟩, [
        ⟨⟨false,3227602824617⟩,⟨false,3228295651255⟩⟩,
        ⟨⟨true,204673987161⟩,⟨true,204405654664⟩⟩,
        ⟨⟨false,18850185169⟩,⟨false,18885977689⟩⟩, ⟨⟨true,1731129822⟩,⟨true,1726557450⟩⟩,
        ⟨⟨false,170625014⟩,⟨false,171198568⟩⟩, ⟨⟨true,17153340⟩,⟨true,17082006⟩⟩,
        ⟨⟨false,1757545⟩,⟨false,1766545⟩⟩, ⟨⟨true,184228⟩,⟨true,182897⟩⟩,
        ⟨⟨false,19210⟩,⟨false,19611⟩⟩, ⟨⟨true,2213⟩,⟨true,1912⟩⟩,
        ⟨⟨false,112⟩,⟨false,401⟩⟩, ⟨⟨true,177⟩,⟨false,112⟩⟩], [
        ⟨⟨false,3237062397218⟩,⟨false,3237746958760⟩⟩,
        ⟨⟨true,205540573450⟩,⟨true,205272198127⟩⟩,
        ⟨⟨false,18935822815⟩,⟨false,18971692999⟩⟩, ⟨⟨true,1739719204⟩,⟨true,1735131697⟩⟩,
        ⟨⟨false,171507298⟩,⟨false,172083167⟩⟩, ⟨⟨true,17245540⟩,⟨true,17173878⟩⟩,
        ⟨⟨false,1767245⟩,⟨false,1776284⟩⟩, ⟨⟨true,185266⟩,⟨true,183929⟩⟩,
        ⟨⟨false,19322⟩,⟨false,19720⟩⟩, ⟨⟨true,2228⟩,⟨true,1922⟩⟩,
        ⟨⟨false,113⟩,⟨false,401⟩⟩, ⟨⟨true,177⟩,⟨false,112⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩,
        ⟨⟨true,160⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,3315498397603⟩,⟨false,3316203761381⟩⟩, [
        ⟨⟨false,3305832358525⟩,⟨false,3306546301325⟩⟩,
        ⟨⟨true,199038586845⟩,⟨true,198764265601⟩⟩,
        ⟨⟨false,19261840011⟩,⟨false,19298414040⟩⟩, ⟨⟨true,1700642984⟩,⟨true,1695990358⟩⟩,
        ⟨⟨false,172912688⟩,⟨false,173494367⟩⟩, ⟨⟨true,16979531⟩,⟨true,16907368⟩⟩,
        ⟨⟨false,1770890⟩,⟨false,1780003⟩⟩, ⟨⟨true,183211⟩,⟨true,181829⟩⟩,
        ⟨⟨false,19269⟩,⟨false,19718⟩⟩, ⟨⟨true,2228⟩,⟨true,1879⟩⟩, ⟨⟨false,96⟩,⟨false,433⟩⟩,
        ⟨⟨true,193⟩,⟨false,144⟩⟩], [
        ⟨⟨false,3315498397603⟩,⟨false,3316203761381⟩⟩,
        ⟨⟨true,199889883229⟩,⟨true,199615528429⟩⟩,
        ⟨⟨false,19348625199⟩,⟨false,19385276894⟩⟩, ⟨⟨true,1709145161⟩,⟨true,1704477326⟩⟩,
        ⟨⟨false,173801676⟩,⟨false,174385682⟩⟩, ⟨⟨true,17071210⟩,⟨true,16998718⟩⟩,
        ⟨⟨false,1780633⟩,⟨false,1789783⟩⟩, ⟨⟨true,184247⟩,⟨true,182859⟩⟩,
        ⟨⟨false,19381⟩,⟨false,19827⟩⟩, ⟨⟨true,2243⟩,⟨true,1889⟩⟩, ⟨⟨false,97⟩,⟨false,433⟩⟩,
        ⟨⟨true,193⟩,⟨false,144⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩, ⟨⟨true,176⟩,⟨false,160⟩⟩,
        ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,3360440076493⟩,⟨false,3361161157915⟩⟩, [
        ⟨⟨false,3350539193482⟩,⟨false,3351269078585⟩⟩,
        ⟨⟨true,194481136169⟩,⟨true,194202927760⟩⟩,
        ⟨⟨false,19729694139⟩,⟨false,19766960768⟩⟩, ⟨⟨true,1652273980⟩,⟨true,1647522131⟩⟩,
        ⟨⟨false,177948259⟩,⟨false,178542973⟩⟩, ⟨⟨true,16451756⟩,⟨true,16377852⟩⟩,
        ⟨⟨false,1826560⟩,⟨false,1835923⟩⟩, ⟨⟨true,177323⟩,⟨true,175869⟩⟩,
        ⟨⟨false,19878⟩,⟨false,20378⟩⟩, ⟨⟨true,2183⟩,⟨true,1786⟩⟩, ⟨⟨false,81⟩,⟨false,466⟩⟩,
        ⟨⟨true,209⟩,⟨false,176⟩⟩], [
        ⟨⟨false,3360440076493⟩,⟨false,3361161157915⟩⟩,
        ⟨⟨true,195308153599⟩,⟨true,195029918545⟩⟩,
        ⟨⟨false,19819007039⟩,⟨false,19856351970⟩⟩, ⟨⟨true,1660511188⟩,⟨true,1655743940⟩⟩,
        ⟨⟨false,178865206⟩,⟨false,179462281⟩⟩, ⟨⟨true,16540466⟩,⟨true,16466228⟩⟩,
        ⟨⟨false,1836619⟩,⟨false,1846019⟩⟩, ⟨⟨true,178325⟩,⟨true,176861⟩⟩,
        ⟨⟨false,19993⟩,⟨false,20489⟩⟩, ⟨⟨true,2197⟩,⟨true,1794⟩⟩, ⟨⟨false,82⟩,⟨false,466⟩⟩,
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
    ⟨true, ⟨⟨false,3193673354511⟩,⟨false,3195044007940⟩⟩, [
        ⟨⟨false,3175662157200⟩,⟨false,3177039092623⟩⟩,
        ⟨⟨true,336895434612⟩,⟨true,336533012223⟩⟩,
        ⟨⟨false,35880338716⟩,⟨false,35943655126⟩⟩, ⟨⟨true,3857540210⟩,⟨true,3847932196⟩⟩,
        ⟨⟨false,414986627⟩,⟨false,416345309⟩⟩, ⟨⟨true,45178966⟩,⟨true,44994623⟩⟩,
        ⟨⟨false,4903242⟩,⟨false,4927616⟩⟩, ⟨⟨true,540059⟩,⟨true,536866⟩⟩,
        ⟨⟨false,59031⟩,⟨false,59473⟩⟩, ⟨⟨true,6591⟩,⟨true,6502⟩⟩,
        ⟨⟨false,698⟩,⟨false,754⟩⟩, ⟨⟨true,105⟩,⟨true,56⟩⟩], [
        ⟨⟨false,3193673354511⟩,⟨false,3195044007940⟩⟩,
        ⟨⟨true,338827819258⟩,⟨true,338464656260⟩⟩,
        ⟨⟨false,36088666598⟩,⟨false,36152224248⟩⟩, ⟨⟨true,3880173338⟩,⟨true,3870520704⟩⟩,
        ⟨⟨false,417448266⟩,⟨false,418813936⟩⟩, ⟨⟨true,45449521⟩,⟨true,45264167⟩⟩,
        ⟨⟨false,4932888⟩,⟨false,4957406⟩⟩, ⟨⟨true,543350⟩,⟨true,540143⟩⟩,
        ⟨⟨false,59394⟩,⟨false,59838⟩⟩, ⟨⟨true,6632⟩,⟨true,6543⟩⟩,
        ⟨⟨false,703⟩,⟨false,759⟩⟩, ⟨⟨true,105⟩,⟨true,56⟩⟩, ⟨⟨true,13⟩,⟨false,37⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,4856144939157⟩,⟨false,4858110912481⟩⟩, [
        ⟨⟨false,4833165671254⟩,⟨false,4835141202588⟩⟩,
        ⟨⟨true,464447376451⟩,⟨true,463925064320⟩⟩,
        ⟨⟨false,45786648235⟩,⟨false,45872044384⟩⟩, ⟨⟨true,4638957787⟩,⟨true,4626793756⟩⟩,
        ⟨⟨false,476852364⟩,⟨false,478484143⟩⟩, ⟨⟨true,50167412⟩,⟨true,49955123⟩⟩,
        ⟨⟨false,5304398⟩,⟨false,5331586⟩⟩, ⟨⟨true,573044⟩,⟨true,569547⟩⟩,
        ⟨⟨false,61695⟩,⟨false,62201⟩⟩, ⟨⟨true,6840⟩,⟨true,6699⟩⟩,
        ⟨⟨false,695⟩,⟨false,799⟩⟩, ⟨⟨true,137⟩,⟨true,40⟩⟩], [
        ⟨⟨false,4856144939157⟩,⟨false,4858110912481⟩⟩,
        ⟨⟨true,466770531198⟩,⟨true,466247322297⟩⟩,
        ⟨⟨false,46026003840⟩,⟨false,46111688749⟩⟩, ⟨⟨true,4664085661⟩,⟨true,4651870202⟩⟩,
        ⟨⟨false,479515221⟩,⟨false,481154791⟩⟩, ⟨⟨true,50454453⟩,⟨true,50241069⟩⟩,
        ⟨⟨false,5335390⟩,⟨false,5362729⟩⟩, ⟨⟨true,576447⟩,⟨true,572939⟩⟩,
        ⟨⟨false,62070⟩,⟨false,62578⟩⟩, ⟨⟨true,6884⟩,⟨true,6741⟩⟩,
        ⟨⟨false,700⟩,⟨false,804⟩⟩, ⟨⟨true,137⟩,⟨true,40⟩⟩, ⟨⟨true,29⟩,⟨false,69⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,5693232655547⟩,⟨false,5695439500918⟩⟩, [
        ⟨⟨false,5669279110588⟩,⟨false,5671496685960⟩⟩,
        ⟨⟨true,504203312024⟩,⟨true,503611544513⟩⟩,
        ⟨⟨false,47729479656⟩,⟨false,47821454167⟩⟩, ⟨⟨true,4737167608⟩,⟨true,4724496612⟩⟩,
        ⟨⟨false,481879347⟩,⟨false,483547154⟩⟩, ⟨⟨true,50433528⟩,⟨true,50218752⟩⟩,
        ⟨⟨false,5318431⟩,⟨false,5345814⟩⟩, ⟨⟨true,573835⟩,⟨true,570285⟩⟩,
        ⟨⟨false,61715⟩,⟨false,62269⟩⟩, ⟨⟨true,6872⟩,⟨true,6683⟩⟩,
        ⟨⟨false,679⟩,⟨false,831⟩⟩, ⟨⟨true,169⟩,⟨true,24⟩⟩], [
        ⟨⟨false,5693232655547⟩,⟨false,5695439500918⟩⟩,
        ⟨⟨true,506575493901⟩,⟨true,505982797809⟩⟩,
        ⟨⟨false,47971356198⟩,⟨false,48063626114⟩⟩, ⟨⟨true,4762428331⟩,⟨true,4749705272⟩⟩,
        ⟨⟨false,484549248⟩,⟨false,486224897⟩⟩, ⟨⟨true,50720951⟩,⟨true,50505079⟩⟩,
        ⟨⟨false,5349444⟩,⟨false,5376976⟩⟩, ⟨⟨true,577240⟩,⟨true,573677⟩⟩,
        ⟨⟨false,62090⟩,⟨false,62646⟩⟩, ⟨⟨true,6916⟩,⟨true,6725⟩⟩,
        ⟨⟨false,684⟩,⟨false,836⟩⟩, ⟨⟨true,169⟩,⟨true,24⟩⟩, ⟨⟨true,45⟩,⟨false,101⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,6100932570042⟩,⟨false,6103228354314⟩⟩, [
        ⟨⟨false,6076899398683⟩,⟨false,6079206085876⟩⟩,
        ⟨⟨true,511488487093⟩,⟨true,510866623704⟩⟩,
        ⟨⟨false,47887883036⟩,⟨false,47981162287⟩⟩, ⟨⟨true,4741012381⟩,⟨true,4728292921⟩⟩,
        ⟨⟨false,481975184⟩,⟨false,483644759⟩⟩, ⟨⟨true,50436113⟩,⟨true,50221237⟩⟩,
        ⟨⟨false,5318478⟩,⟨false,5345909⟩⟩, ⟨⟨true,573867⟩,⟨true,570269⟩⟩,
        ⟨⟨false,61699⟩,⟨false,62301⟩⟩, ⟨⟨true,6904⟩,⟨true,6667⟩⟩,
        ⟨⟨false,663⟩,⟨false,863⟩⟩, ⟨⟨true,201⟩,⟨true,8⟩⟩], [
        ⟨⟨false,6100932570042⟩,⟨false,6103228354314⟩⟩,
        ⟨⟨true,513862582214⟩,⟨true,513239784908⟩⟩,
        ⟨⟨false,48129807750⟩,⟨false,48223382798⟩⟩, ⟨⟨true,4766274377⟩,⟨true,4753502840⟩⟩,
        ⟨⟨false,484645117⟩,⟨false,486322534⟩⟩, ⟨⟨true,50723536⟩,⟨true,50507564⟩⟩,
        ⟨⟨false,5349491⟩,⟨false,5377071⟩⟩, ⟨⟨true,577272⟩,⟨true,573661⟩⟩,
        ⟨⟨false,62074⟩,⟨false,62678⟩⟩, ⟨⟨true,6948⟩,⟨true,6709⟩⟩,
        ⟨⟨false,668⟩,⟨false,868⟩⟩, ⟨⟨true,201⟩,⟨true,8⟩⟩, ⟨⟨true,61⟩,⟨false,133⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,6292996924072⟩,⟨false,6295335819259⟩⟩, [
        ⟨⟨false,6268942594609⟩,⟨false,6271292499702⟩⟩,
        ⟨⟨true,509170460074⟩,⟨true,508535332624⟩⟩,
        ⟨⟨false,47929924615⟩,⟨false,48023529212⟩⟩, ⟨⟨true,4740133482⟩,⟨true,4727403860⟩⟩,
        ⟨⟨false,481995022⟩,⟨false,483664955⟩⟩, ⟨⟨true,50435663⟩,⟨true,50220734⟩⟩,
        ⟨⟨false,5318470⟩,⟨false,5345949⟩⟩, ⟨⟨true,573884⟩,⟨true,570238⟩⟩,
        ⟨⟨false,61683⟩,⟨false,62333⟩⟩, ⟨⟨true,6921⟩,⟨true,6636⟩⟩,
        ⟨⟨false,647⟩,⟨false,895⟩⟩, ⟨⟨true,218⟩,⟨false,23⟩⟩], [
        ⟨⟨false,6292996924072⟩,⟨false,6295335819259⟩⟩,
        ⟨⟨true,511544111879⟩,⟨true,510908053051⟩⟩,
        ⟨⟨false,48171859336⟩,⟨false,48265759736⟩⟩, ⟨⟨true,4765395242⟩,⟨true,4752613537⟩⟩,
        ⟨⟨false,484664961⟩,⟨false,486342735⟩⟩, ⟨⟨true,50723086⟩,⟨true,50507061⟩⟩,
        ⟨⟨false,5349483⟩,⟨false,5377111⟩⟩, ⟨⟨true,577289⟩,⟨true,573630⟩⟩,
        ⟨⟨false,62058⟩,⟨false,62710⟩⟩, ⟨⟨true,6965⟩,⟨true,6678⟩⟩,
        ⟨⟨false,652⟩,⟨false,900⟩⟩, ⟨⟨true,218⟩,⟨false,23⟩⟩, ⟨⟨true,77⟩,⟨false,165⟩⟩,
        ⟨⟨true,145⟩,⟨false,95⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,6380512332468⟩,⟨false,6382880001451⟩⟩, [
        ⟨⟨false,6356376342130⟩,⟨false,6358755234285⟩⟩,
        ⟨⟨true,505473832630⟩,⟨true,504832673670⟩⟩,
        ⟨⟨false,48092708501⟩,⟨false,48186785495⟩⟩, ⟨⟨true,4732685778⟩,⟨true,4719926138⟩⟩,
        ⟨⟨false,482347574⟩,⟨false,484019517⟩⟩, ⟨⟨true,50418486⟩,⟨true,50203397⟩⟩,
        ⟨⟨false,5319308⟩,⟨false,5346840⟩⟩, ⟨⟨true,573864⟩,⟨true,570169⟩⟩,
        ⟨⟨false,61667⟩,⟨false,62365⟩⟩, ⟨⟨true,6937⟩,⟨true,6604⟩⟩,
        ⟨⟨false,631⟩,⟨false,927⟩⟩, ⟨⟨true,234⟩,⟨false,55⟩⟩], [
        ⟨⟨false,6380512332468⟩,⟨false,6382880001451⟩⟩,
        ⟨⟨true,507843748674⟩,⟨true,507201662841⟩⟩,
        ⟨⟨false,48334820151⟩,⟨false,48429192860⟩⟩, ⟨⟨true,4757938913⟩,⟨true,4745127174⟩⟩,
        ⟨⟨false,485017946⟩,⟨false,486697731⟩⟩, ⟨⟨true,50705885⟩,⟨true,50489700⟩⟩,
        ⟨⟨false,5350322⟩,⟨false,5378003⟩⟩, ⟨⟨true,577269⟩,⟨true,573560⟩⟩,
        ⟨⟨false,62042⟩,⟨false,62742⟩⟩, ⟨⟨true,6981⟩,⟨true,6646⟩⟩,
        ⟨⟨false,636⟩,⟨false,932⟩⟩, ⟨⟨true,234⟩,⟨false,55⟩⟩, ⟨⟨true,93⟩,⟨false,197⟩⟩,
        ⟨⟨true,161⟩,⟨false,127⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,6419084553460⟩,⟨false,6421469002445⟩⟩, [
        ⟨⟨false,6394845013258⟩,⟨false,6397240832506⟩⟩,
        ⟨⟨true,502675259358⟩,⟨true,502031239162⟩⟩,
        ⟨⟨false,48299173580⟩,⟨false,48393638290⟩⟩, ⟨⟨true,4717237791⟩,⟨true,4704437475⟩⟩,
        ⟨⟨false,483519378⟩,⟨false,485195241⟩⟩, ⟨⟨true,50328446⟩,⟨true,50112943⟩⟩,
        ⟨⟨false,5326294⟩,⟨false,5353906⟩⟩, ⟨⟨true,573335⟩,⟨true,569589⟩⟩,
        ⟨⟨false,61686⟩,⟨false,62432⟩⟩, ⟨⟨true,6953⟩,⟨true,6572⟩⟩,
        ⟨⟨false,615⟩,⟨false,959⟩⟩, ⟨⟨true,250⟩,⟨false,87⟩⟩], [
        ⟨⟨false,6419084553460⟩,⟨false,6421469002445⟩⟩,
        ⟨⟨true,505037427840⟩,⟨true,504392484996⟩⟩,
        ⟨⟨false,48541872931⟩,⟨false,48636633469⟩⟩, ⟨⟨true,4742445755⟩,⟨true,4729593299⟩⟩,
        ⟨⟨false,486193266⟩,⟨false,487876976⟩⟩, ⟨⟨true,50615567⟩,⟨true,50398967⟩⟩,
        ⟨⟨false,5357329⟩,⟨false,5385094⟩⟩, ⟨⟨true,576738⟩,⟨true,572977⟩⟩,
        ⟨⟨false,62061⟩,⟨false,62809⟩⟩, ⟨⟨true,6997⟩,⟨true,6614⟩⟩,
        ⟨⟨false,620⟩,⟨false,964⟩⟩, ⟨⟨true,250⟩,⟨false,87⟩⟩, ⟨⟨true,109⟩,⟨false,229⟩⟩,
        ⟨⟨true,177⟩,⟨false,159⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,6435528915599⟩,⟨false,6437922297048⟩⟩, [
        ⟨⟨false,6411200859014⟩,⟨false,6413605682599⟩⟩,
        ⟨⟨true,500982923541⟩,⟨true,500337331005⟩⟩,
        ⟨⟨false,48475516409⟩,⟨false,48570236176⟩⟩, ⟨⟨true,4698731773⟩,⟨true,4685893642⟩⟩,
        ⟨⟨false,485475361⟩,⟨false,487156310⟩⟩, ⟨⟨true,50120260⟩,⟨true,49904087⟩⟩,
        ⟨⟨false,5348588⟩,⟨false,5376322⟩⟩, ⟨⟨true,570949⟩,⟨true,567147⟩⟩,
        ⟨⟨false,61922⟩,⟨false,62719⟩⟩, ⟨⟨true,6949⟩,⟨true,6520⟩⟩,
        ⟨⟨false,599⟩,⟨false,991⟩⟩, ⟨⟨true,266⟩,⟨false,119⟩⟩], [
        ⟨⟨false,6435528915599⟩,⟨false,6437922297048⟩⟩,
        ⟨⟨true,503335801934⟩,⟨true,502689289781⟩⟩,
        ⟨⟨false,48719197632⟩,⟨false,48814213606⟩⟩, ⟨⟨true,4723835220⟩,⟨true,4710944856⟩⟩,
        ⟨⟨false,488160451⟩,⟨false,489849263⟩⟩, ⟨⟨true,50406170⟩,⟨true,50188898⟩⟩,
        ⟨⟨false,5379751⟩,⟨false,5407644⟩⟩, ⟨⟨true,574338⟩,⟨true,570522⟩⟩,
        ⟨⟨false,62300⟩,⟨false,63097⟩⟩, ⟨⟨true,6993⟩,⟨true,6562⟩⟩,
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
        (hz : (⟨⟨false,750628130501⟩,⟨false,761200357691⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 2 bands d0 d1 θ :=
    enclose (p := 2) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,750628130501⟩,⟨false,761200357691⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA112) (ab := accB112)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z87B1
