import Discharge.CalEarly.P1Z46D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z46B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P1Z46D

set_option maxHeartbeats 4000000
set_option maxRecDepth 12000
set_option Elab.async false

private def grid : List SN := [
    ⟨true,1099511627776⟩, ⟨true,1065151889408⟩, ⟨true,1030792151040⟩, ⟨true,996432412672⟩,
    ⟨true,962072674304⟩, ⟨true,927712935936⟩, ⟨true,893353197568⟩, ⟨true,858993459200⟩,
    ⟨true,824633720832⟩, ⟨true,790273982464⟩, ⟨true,755914244096⟩, ⟨true,721554505728⟩,
    ⟨true,687194767360⟩, ⟨true,652835028992⟩, ⟨true,618475290624⟩, ⟨true,584115552256⟩,
    ⟨true,549755813888⟩, ⟨true,515396075520⟩, ⟨true,481036337152⟩, ⟨true,446676598784⟩,
    ⟨true,412316860416⟩, ⟨true,377957122048⟩, ⟨true,343597383680⟩, ⟨true,309237645312⟩,
    ⟨true,274877906944⟩, ⟨true,240518168576⟩, ⟨true,206158430208⟩, ⟨true,171798691840⟩,
    ⟨true,137438953472⟩, ⟨true,103079215104⟩, ⟨true,68719476736⟩, ⟨true,34359738368⟩,
    ⟨false,0⟩, ⟨false,34359738368⟩, ⟨false,68719476736⟩, ⟨false,103079215104⟩,
    ⟨false,137438953472⟩, ⟨false,171798691840⟩, ⟨false,206158430208⟩, ⟨false,240518168576⟩,
    ⟨false,274877906944⟩, ⟨false,309237645312⟩, ⟨false,343597383680⟩, ⟨false,377957122048⟩,
    ⟨false,412316860416⟩, ⟨false,446676598784⟩, ⟨false,481036337152⟩, ⟨false,515396075520⟩,
    ⟨false,549755813888⟩, ⟨false,584115552256⟩, ⟨false,618475290624⟩, ⟨false,652835028992⟩,
    ⟨false,687194767360⟩, ⟨false,721554505728⟩, ⟨false,755914244096⟩, ⟨false,790273982464⟩,
    ⟨false,824633720832⟩, ⟨false,858993459200⟩, ⟨false,893353197568⟩, ⟨false,927712935936⟩,
    ⟨false,962072674304⟩, ⟨false,996432412672⟩, ⟨false,1030792151040⟩,
    ⟨false,1065151889408⟩, ⟨false,1099511627776⟩]

private def midA : Iv := ⟨⟨false,7340960320403⟩,⟨false,7344221151379⟩⟩
private def halfA : Iv := ⟨⟨false,3666940431922⟩,⟨false,3666979754069⟩⟩
private def midB : Iv := ⟨⟨false,14807243904078⟩,⟨false,14810621783428⟩⟩
private def halfB : Iv := ⟨⟨false,3799343151750⟩,⟨false,3799420877985⟩⟩
private def midDiff : Iv := ⟨⟨true,7466400632051⟩,⟨true,7466283583673⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3708750194181⟩,⟨true,3708685710802⟩⟩,
    ⟨⟨false,128645069357⟩,⟨false,128645157833⟩⟩, ⟨⟨false,440804253⟩,⟨false,440988051⟩⟩,
    ⟨⟨true,20191804⟩,⟨true,20189774⟩⟩, ⟨⟨true,488983⟩,⟨true,488807⟩⟩,
    ⟨⟨false,23703⟩,⟨false,23712⟩⟩, ⟨⟨false,534⟩,⟨false,537⟩⟩, ⟨⟨true,15⟩,⟨true,13⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3708686401421⟩,⟨false,3708749558870⟩⟩,
    ⟨⟨false,129428309881⟩,⟨false,129429004326⟩⟩, ⟨⟨false,824150875⟩,⟨false,824310130⟩⟩,
    ⟨⟨true,15660162⟩,⟨true,15658502⟩⟩, ⟨⟨true,777166⟩,⟨true,777058⟩⟩,
    ⟨⟨false,14892⟩,⟨false,14899⟩⟩, ⟨⟨false,819⟩,⟨false,822⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,944766002090⟩,⟨false,945068784107⟩⟩, [
        ⟨⟨false,940900015350⟩,⟨false,941208310059⟩⟩,
        ⟨⟨true,83771092215⟩,⟨true,83679940592⟩⟩, ⟨⟨false,7700549551⟩,⟨false,7716679610⟩⟩,
        ⟨⟨true,732803312⟩,⟨true,730397393⟩⟩, ⟨⟨false,71104995⟩,⟨false,71437592⟩⟩,
        ⟨⟨true,7119864⟩,⟨true,7075647⟩⟩, ⟨⟨false,717052⟩,⟨false,722826⟩⟩,
        ⟨⟨true,74528⟩,⟨true,73759⟩⟩, ⟨⟨false,7669⟩,⟨false,7797⟩⟩, ⟨⟨true,839⟩,⟨true,788⟩⟩,
        ⟨⟨false,64⟩,⟨false,113⟩⟩, ⟨⟨true,38⟩,⟨false,11⟩⟩], [
        ⟨⟨false,944766002090⟩,⟨false,945068784107⟩⟩,
        ⟨⟨true,84137912762⟩,⟨true,84046497488⟩⟩, ⟨⟨false,7736238027⟩,⟨false,7752442665⟩⟩,
        ⟨⟨true,736367908⟩,⟨true,733949117⟩⟩, ⟨⟨false,71464975⟩,⟨false,71799485⟩⟩,
        ⟨⟨true,7157173⟩,⟨true,7112685⟩⟩, ⟨⟨false,720910⟩,⟨false,726721⟩⟩,
        ⟨⟨true,74943⟩,⟨true,74162⟩⟩, ⟨⟨false,7713⟩,⟨false,7839⟩⟩, ⟨⟨true,846⟩,⟨true,792⟩⟩,
        ⟨⟨false,64⟩,⟨false,114⟩⟩, ⟨⟨true,38⟩,⟨false,11⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1623274065508⟩,⟨false,1623659356490⟩⟩, [
        ⟨⟨false,1618978044683⟩,⟨false,1619369113603⟩⟩,
        ⟨⟨true,105114131060⟩,⟨true,104969869736⟩⟩, ⟨⟨false,8557491042⟩,⟨false,8578430976⟩⟩,
        ⟨⟨true,771457181⟩,⟨true,768702235⟩⟩, ⟨⟨false,72918754⟩,⟨false,73275762⟩⟩,
        ⟨⟨true,7210631⟩,⟨true,7164709⟩⟩, ⟨⟨false,721520⟩,⟨false,727446⟩⟩,
        ⟨⟨true,74789⟩,⟨true,73972⟩⟩, ⟨⟨false,7662⟩,⟨false,7838⟩⟩, ⟨⟨true,871⟩,⟨true,772⟩⟩,
        ⟨⟨false,48⟩,⟨false,145⟩⟩, ⟨⟨true,70⟩,⟨false,27⟩⟩], [
        ⟨⟨false,1623274065508⟩,⟨false,1623659356490⟩⟩,
        ⟨⟨true,105500233923⟩,⟨true,105355646080⟩⟩, ⟨⟨false,8594089663⟩,⟨false,8615110981⟩⟩,
        ⟨⟨true,775067043⟩,⟨true,772298666⟩⟩, ⟨⟨false,73280983⟩,⟨false,73639951⟩⟩,
        ⟨⟨true,7248057⟩,⟨true,7201866⟩⟩, ⟨⟨false,725385⟩,⟨false,731346⟩⟩,
        ⟨⟨true,75205⟩,⟨true,74375⟩⟩, ⟨⟨false,7706⟩,⟨false,7880⟩⟩, ⟨⟨true,878⟩,⟨true,776⟩⟩,
        ⟨⟨false,48⟩,⟨false,146⟩⟩, ⟨⟨true,70⟩,⟨false,27⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2059663400094⟩,⟨false,2060109581697⟩⟩, [
        ⟨⟨false,2055152213723⟩,⟨false,2055604578742⟩⟩,
        ⟨⟨true,93561252494⟩,⟨true,93381887528⟩⟩, ⟨⟨false,8986191811⟩,⟨false,9009163284⟩⟩,
        ⟨⟨true,753251543⟩,⟨true,750354550⟩⟩, ⟨⟨false,73750305⟩,⟨false,74117096⟩⟩,
        ⟨⟨true,7170906⟩,⟨true,7124287⟩⟩, ⟨⟨false,723461⟩,⟨false,729468⟩⟩,
        ⟨⟨true,74710⟩,⟨true,73844⟩⟩, ⟨⟨false,7649⟩,⟨false,7873⟩⟩, ⟨⟨true,887⟩,⟨true,740⟩⟩,
        ⟨⟨false,32⟩,⟨false,177⟩⟩, ⟨⟨true,86⟩,⟨false,59⟩⟩], [
        ⟨⟨false,2059663400094⟩,⟨false,2060109581697⟩⟩,
        ⟨⟨true,93938191688⟩,⟨true,93758540899⟩⟩, ⟨⟨false,9023207914⟩,⟨false,9046262742⟩⟩,
        ⟨⟨true,756841444⟩,⟨true,753930846⟩⟩, ⟨⟨false,74113521⟩,⟨false,74482279⟩⟩,
        ⟨⟨true,7208283⟩,⟨true,7161393⟩⟩, ⟨⟨false,727327⟩,⟨false,733371⟩⟩,
        ⟨⟨true,75126⟩,⟨true,74247⟩⟩, ⟨⟨false,7693⟩,⟨false,7915⟩⟩, ⟨⟨true,894⟩,⟨true,744⟩⟩,
        ⟨⟨false,32⟩,⟨false,178⟩⟩, ⟨⟨true,86⟩,⟨false,59⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2311012575638⟩,⟨false,2311555118971⟩⟩, [
        ⟨⟨false,2305561619158⟩,⟨false,2306111459230⟩⟩,
        ⟨⟨true,72320891731⟩,⟨true,72115888630⟩⟩, ⟨⟨false,10858844777⟩,⟨false,10885264950⟩⟩,
        ⟨⟨true,582125652⟩,⟨true,578794681⟩⟩, ⟨⟨false,89894314⟩,⟨false,90320765⟩⟩,
        ⟨⟨true,5605070⟩,⟨true,5550483⟩⟩, ⟨⟨false,878931⟩,⟨false,886007⟩⟩,
        ⟨⟨true,58978⟩,⟨true,57950⟩⟩, ⟨⟨false,9252⟩,⟨false,9530⟩⟩, ⟨⟨true,742⟩,⟨true,546⟩⟩,
        ⟨⟨false,28⟩,⟨false,222⟩⟩, ⟨⟨true,102⟩,⟨false,91⟩⟩], [
        ⟨⟨false,2311012575638⟩,⟨false,2311555118971⟩⟩,
        ⟨⟨true,72611940364⟩,⟨true,72406696677⟩⟩, ⟨⟨false,10903969017⟩,⟨false,10930469157⟩⟩,
        ⟨⟨true,584929262⟩,⟨true,581583490⟩⟩, ⟨⟨false,90335594⟩,⟨false,90764293⟩⟩,
        ⟨⟨true,5634540⟩,⟨true,5579640⟩⟩, ⟨⟨false,883613⟩,⟨false,890727⟩⟩,
        ⟨⟨true,59311⟩,⟨true,58268⟩⟩, ⟨⟨false,9302⟩,⟨false,9583⟩⟩, ⟨⟨true,748⟩,⟨true,549⟩⟩,
        ⟨⟨false,29⟩,⟨false,223⟩⟩, ⟨⟨true,102⟩,⟨false,91⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,96⟩,⟨false,96⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 (grid.drop 48) = accA48 := by
    decide +kernel

private theorem integralA :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R BandAcc.zero (grid.drop 0) = accA48 :=
    joinBand grid 0 stepA0 <|
    joinBand grid 16 stepA16 <|
    joinBand grid 32 stepA32 <|
    stepA48

private def accB0 : BandAcc :=
    ⟨true, ⟨⟨false,1977182939697⟩,⟨false,1978190183589⟩⟩, [
        ⟨⟨false,1968615713855⟩,⟨false,1969622253656⟩⟩,
        ⟨⟨true,180747555932⟩,⟨true,180482777527⟩⟩,
        ⟨⟨false,17071290278⟩,⟨false,17116175839⟩⟩, ⟨⟨true,1665618239⟩,⟨true,1659011820⟩⟩,
        ⟨⟨false,164962804⟩,⟨false,165873669⟩⟩, ⟨⟨true,16840863⟩,⟨true,16719575⟩⟩,
        ⟨⟨false,1721604⟩,⟨false,1737448⟩⟩, ⟨⟨true,181660⟩,⟨true,179590⟩⟩,
        ⟨⟨false,18924⟩,⟨false,19219⟩⟩, ⟨⟨true,2069⟩,⟨true,1994⟩⟩,
        ⟨⟨false,194⟩,⟨false,244⟩⟩, ⟨⟨true,52⟩,⟨true,2⟩⟩], [
        ⟨⟨false,1977182939697⟩,⟨false,1978190183589⟩⟩,
        ⟨⟨true,181581408920⟩,⟨true,181315441165⟩⟩,
        ⟨⟨false,17154094344⟩,⟨false,17199223032⟩⟩, ⟨⟨true,1674050310⟩,⟨true,1667405190⟩⟩,
        ⟨⟨false,165827156⟩,⟨false,166743618⟩⟩, ⟨⟨true,16931813⟩,⟨true,16809761⟩⟩,
        ⟨⟨false,1731117⟩,⟨false,1747066⟩⟩, ⟨⟨true,182687⟩,⟨true,180603⟩⟩,
        ⟨⟨false,19034⟩,⟨false,19329⟩⟩, ⟨⟨true,2083⟩,⟨true,2006⟩⟩,
        ⟨⟨false,194⟩,⟨false,246⟩⟩, ⟨⟨true,52⟩,⟨true,2⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,2862564182012⟩,⟨false,2863876171333⟩⟩, [
        ⟨⟨false,2853357439797⟩,⟨false,2854668412528⟩⟩,
        ⟨⟨true,211095375433⟩,⟨true,210738278659⟩⟩,
        ⟨⟨false,18345845393⟩,⟨false,18398875008⟩⟩, ⟨⟨true,1724995711⟩,⟨true,1717787771⟩⟩,
        ⟨⟨false,167813847⟩,⟨false,168767345⟩⟩, ⟨⟨true,16986699⟩,⟨true,16862421⟩⟩,
        ⟨⟨false,1728911⟩,⟨false,1744992⟩⟩, ⟨⟨true,182078⟩,⟨true,179953⟩⟩,
        ⟨⟨false,18925⟩,⟨false,19268⟩⟩, ⟨⟨true,2101⟩,⟨true,1978⟩⟩,
        ⟨⟨false,178⟩,⟨false,276⟩⟩, ⟨⟨true,84⟩,⟨false,14⟩⟩], [
        ⟨⟨false,2862564182012⟩,⟨false,2863876171333⟩⟩,
        ⟨⟨true,211958848739⟩,⟨true,211600434674⟩⟩,
        ⟨⟨false,18430080287⟩,⟨false,18483365584⟩⟩, ⟨⟨true,1733500503⟩,⟨true,1726252856⟩⟩,
        ⟨⟨false,168681878⟩,⟨false,169641045⟩⟩, ⟨⟨true,17077843⟩,⟨true,16952800⟩⟩,
        ⟨⟨false,1738433⟩,⟨false,1754621⟩⟩, ⟨⟨true,183106⟩,⟨true,180967⟩⟩,
        ⟨⟨false,19035⟩,⟨false,19378⟩⟩, ⟨⟨true,2115⟩,⟨true,1990⟩⟩,
        ⟨⟨false,178⟩,⟨false,278⟩⟩, ⟨⟨true,84⟩,⟨false,14⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,3214776971562⟩,⟨false,3216224050206⟩⟩, [
        ⟨⟨false,3205419885096⟩,⟨false,3206866343964⟩⟩,
        ⟨⟨true,202660087591⟩,⟨true,202269896496⟩⟩,
        ⟨⟨false,18645240561⟩,⟨false,18699783448⟩⟩, ⟨⟨true,1712606803⟩,⟨true,1705305874⟩⟩,
        ⟨⟨false,168370382⟩,⟨false,169330204⟩⟩, ⟨⟨true,16960412⟩,⟨true,16835673⟩⟩,
        ⟨⟨false,1730179⟩,⟨false,1746329⟩⟩, ⟨⟨true,182032⟩,⟨true,179859⟩⟩,
        ⟨⟨false,18910⟩,⟨false,19301⟩⟩, ⟨⟨true,2117⟩,⟨true,1946⟩⟩,
        ⟨⟨false,162⟩,⟨false,308⟩⟩, ⟨⟨true,100⟩,⟨false,46⟩⟩], [
        ⟨⟨false,3214776971562⟩,⟨false,3216224050206⟩⟩,
        ⟨⟨true,203517327598⟩,⟨true,203125843803⟩⟩,
        ⟨⟨false,18729755797⟩,⟨false,18784553701⟩⟩, ⟨⟨true,1721098376⟩,⟨true,1713757644⟩⟩,
        ⟨⟨false,169239062⟩,⟨false,170204558⟩⟩, ⟨⟨true,17051524⟩,⟨true,16926021⟩⟩,
        ⟨⟨false,1739703⟩,⟨false,1755959⟩⟩, ⟨⟨true,183060⟩,⟨true,180873⟩⟩,
        ⟨⟨false,19020⟩,⟨false,19411⟩⟩, ⟨⟨true,2131⟩,⟨true,1958⟩⟩,
        ⟨⟨false,162⟩,⟨false,310⟩⟩, ⟨⟨true,100⟩,⟨false,46⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,3339242726463⟩,⟨false,3340777135341⟩⟩, [
        ⟨⟨false,3329440027479⟩,⟨false,3330974423197⟩⟩,
        ⟨⟨true,192372646466⟩,⟨true,191969617530⟩⟩,
        ⟨⟨false,19533063751⟩,⟨false,19589488793⟩⟩, ⟨⟨true,1632996026⟩,⟨true,1625477631⟩⟩,
        ⟨⟨false,175763150⟩,⟨false,176748981⟩⟩, ⟨⟨true,16252419⟩,⟨true,16124283⟩⟩,
        ⟨⟨false,1799797⟩,⟨false,1816417⟩⟩, ⟨⟨true,175046⟩,⟨true,172781⟩⟩,
        ⟨⟨false,19604⟩,⟨false,20049⟩⟩, ⟨⟨true,2065⟩,⟨true,1846⟩⟩,
        ⟨⟨false,149⟩,⟨false,344⟩⟩, ⟨⟨true,116⟩,⟨false,78⟩⟩], [
        ⟨⟨false,3339242726463⟩,⟨false,3340777135341⟩⟩,
        ⟨⟨true,193189932794⟩,⟨true,192785621349⟩⟩,
        ⟨⟨false,19621290525⟩,⟨false,19677970768⟩⟩, ⟨⟨true,1641131946⟩,⟨true,1633573603⟩⟩,
        ⟨⟨false,176666810⟩,⟨false,177658388⟩⟩, ⟨⟨true,16340014⟩,⟨true,16211095⟩⟩,
        ⟨⟨false,1809684⟩,⟨false,1826408⟩⟩, ⟨⟨true,176037⟩,⟨true,173756⟩⟩,
        ⟨⟨false,19721⟩,⟨false,20161⟩⟩, ⟨⟨true,2079⟩,⟨true,1858⟩⟩,
        ⟨⟨false,150⟩,⟨false,346⟩⟩, ⟨⟨true,116⟩,⟨false,78⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,96⟩,⟨false,96⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 (grid.drop 48) = accB48 := by
    decide +kernel

private theorem integralB :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R BandAcc.zero (grid.drop 0) = accB48 :=
    joinBand grid 0 stepB0 <|
    joinBand grid 16 stepB16 <|
    joinBand grid 32 stepB32 <|
    stepB48

theorem enclosed {θ : ℝ}
        (hz : (⟨⟨false,274877906944⟩,⟨false,292057776128⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 1 bands d0 d1 θ :=
    enclose (p := 1) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,274877906944⟩,⟨false,292057776128⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z46B0
