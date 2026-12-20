import Discharge.CalEarly.P1Z1D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z1B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P1Z1D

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

private def midA : Iv := ⟨⟨false,7085092065683⟩,⟨false,7086723273366⟩⟩
private def halfA : Iv := ⟨⟨false,3663907568240⟩,⟨false,3663927628672⟩⟩
private def midB : Iv := ⟨⟨false,14542291457956⟩,⟨false,14543981961180⟩⟩
private def halfB : Iv := ⟨⟨false,3793291824030⟩,⟨false,3793331059147⟩⟩
private def midDiff : Iv := ⟨⟨true,7457258687816⟩,⟨true,7457199392270⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3703809779536⟩,⟨true,3703778855847⟩⟩,
    ⟨⟨false,128638570994⟩,⟨false,128638618577⟩⟩, ⟨⟨false,426370410⟩,⟨false,426462597⟩⟩,
    ⟨⟨true,20349445⟩,⟨true,20348419⟩⟩, ⟨⟨true,475402⟩,⟨true,475310⟩⟩,
    ⟨⟨false,24059⟩,⟨false,24067⟩⟩, ⟨⟨false,520⟩,⟨false,524⟩⟩, ⟨⟨true,16⟩,⟨true,14⟩⟩,
    ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3703776609923⟩,⟨false,3703812039297⟩⟩,
    ⟨⟨false,129374949101⟩,⟨false,129375304881⟩⟩, ⟨⟨false,811646611⟩,⟨false,811726401⟩⟩,
    ⟨⟨true,15790210⟩,⟨true,15789363⟩⟩, ⟨⟨true,769019⟩,⟨true,768961⟩⟩,
    ⟨⟨false,15112⟩,⟨false,15118⟩⟩, ⟨⟨false,808⟩,⟨false,812⟩⟩, ⟨⟨true,10⟩,⟨true,8⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,922406422872⟩,⟨false,922561906704⟩⟩, [
        ⟨⟨false,918635810741⟩,⟨false,918794738595⟩⟩,
        ⟨⟨true,81730505624⟩,⟨true,81683671002⟩⟩, ⟨⟨false,7515693613⟩,⟨false,7525057291⟩⟩,
        ⟨⟨true,714322871⟩,⟨true,712804401⟩⟩, ⟨⟨false,69392056⟩,⟨false,69614912⟩⟩,
        ⟨⟨true,6936721⟩,⟨true,6905718⟩⟩, ⟨⟨false,699934⟩,⟨false,704138⟩⟩,
        ⟨⟨true,72594⟩,⟨true,72016⟩⟩, ⟨⟨false,7489⟩,⟨false,7595⟩⟩, ⟨⟨true,819⟩,⟨true,770⟩⟩,
        ⟨⟨false,62⟩,⟨false,111⟩⟩, ⟨⟨true,37⟩,⟨false,11⟩⟩], [
        ⟨⟨false,922406422872⟩,⟨false,922561906704⟩⟩,
        ⟨⟨true,82088306424⟩,⟨true,82041167056⟩⟩, ⟨⟨false,7550500336⟩,⟨false,7559929857⟩⟩,
        ⟨⟨true,717797918⟩,⟨true,716268682⟩⟩, ⟨⟨false,69743229⟩,⟨false,69967662⟩⟩,
        ⟨⟨true,6973082⟩,⟨true,6941861⟩⟩, ⟨⟨false,703701⟩,⟨false,707936⟩⟩,
        ⟨⟨true,72994⟩,⟨true,72414⟩⟩, ⟨⟨false,7532⟩,⟨false,7638⟩⟩, ⟨⟨true,824⟩,⟨true,774⟩⟩,
        ⟨⟨false,63⟩,⟨false,111⟩⟩, ⟨⟨true,37⟩,⟨false,11⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1595236436129⟩,⟨false,1595435049936⟩⟩, [
        ⟨⟨false,1591040405105⟩,⟨false,1591242489828⟩⟩,
        ⟨⟨true,102852633805⟩,⟨true,102775700559⟩⟩, ⟨⟨false,8364365198⟩,⟨false,8377103848⟩⟩,
        ⟨⟨true,752524835⟩,⟨true,750744089⟩⟩, ⟨⟨false,71189175⟩,⟨false,71431248⟩⟩,
        ⟨⟨true,7026405⟩,⟨true,6994010⟩⟩, ⟨⟨false,704365⟩,⟨false,708705⟩⟩,
        ⟨⟨true,72854⟩,⟨true,72227⟩⟩, ⟨⟨false,7482⟩,⟨false,7636⟩⟩, ⟨⟨true,851⟩,⟨true,754⟩⟩,
        ⟨⟨false,46⟩,⟨false,143⟩⟩, ⟨⟨true,69⟩,⟨false,27⟩⟩], [
        ⟨⟨false,1595236436129⟩,⟨false,1595435049936⟩⟩,
        ⟨⟨true,103229517291⟩,⟨true,103152206994⟩⟩, ⟨⟨false,8400072574⟩,⟨false,8412883605⟩⟩,
        ⟨⟨true,756044659⟩,⟨true,754252637⟩⟩, ⟨⟨false,71542578⟩,⟨false,71786267⟩⟩,
        ⟨⟨true,7062886⟩,⟨true,7030265⟩⟩, ⟨⟨false,708138⟩,⟨false,712510⟩⟩,
        ⟨⟨true,73254⟩,⟨true,72625⟩⟩, ⟨⟨false,7525⟩,⟨false,7679⟩⟩, ⟨⟨true,856⟩,⟨true,758⟩⟩,
        ⟨⟨false,47⟩,⟨false,143⟩⟩, ⟨⟨true,69⟩,⟨false,27⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2034853878906⟩,⟨false,2035091111141⟩⟩, [
        ⟨⟨false,2030440726544⟩,⟨false,2030681491408⟩⟩,
        ⟨⟨true,91188056152⟩,⟨true,91090198552⟩⟩, ⟨⟨false,8797679952⟩,⟨false,8811728521⟩⟩,
        ⟨⟨true,734114151⟩,⟨true,732230940⟩⟩, ⟨⟨false,72030256⟩,⟨false,72279889⟩⟩,
        ⟨⟨true,6986224⟩,⟨true,6953261⟩⟩, ⟨⟨false,706328⟩,⟨false,710743⟩⟩,
        ⟨⟨true,72774⟩,⟨true,72099⟩⟩, ⟨⟨false,7469⟩,⟨false,7671⟩⟩, ⟨⟨true,867⟩,⟨true,722⟩⟩,
        ⟨⟨false,30⟩,⟨false,175⟩⟩, ⟨⟨true,85⟩,⟨false,59⟩⟩], [
        ⟨⟨false,2034853878906⟩,⟨false,2035091111141⟩⟩,
        ⟨⟨true,91555685920⟩,⟨true,91457486673⟩⟩, ⟨⟨false,8833809017⟩,⟨false,8847931947⟩⟩,
        ⟨⟨true,737613806⟩,⟨true,735719163⟩⟩, ⟨⟨false,72384651⟩,⟨false,72635914⟩⟩,
        ⟨⟨true,7022654⟩,⟨true,6989464⟩⟩, ⟨⟨false,710103⟩,⟨false,714551⟩⟩,
        ⟨⟨true,73174⟩,⟨true,72497⟩⟩, ⟨⟨false,7512⟩,⟨false,7714⟩⟩, ⟨⟨true,872⟩,⟨true,726⟩⟩,
        ⟨⟨false,31⟩,⟨false,175⟩⟩, ⟨⟨true,85⟩,⟨false,59⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2292148855447⟩,⟨false,2292444961055⟩⟩, [
        ⟨⟨false,2286773388323⟩,⟨false,2287073645911⟩⟩,
        ⟨⟨true,69433790814⟩,⟨true,69320972859⟩⟩, ⟨⟨false,10716604475⟩,⟨false,10732524157⟩⟩,
        ⟨⟨true,558685280⟩,⟨true,556562441⟩⟩, ⟨⟨false,88585832⟩,⟨false,88872459⟩⟩,
        ⟨⟨true,5380074⟩,⟨true,5341742⟩⟩, ⟨⟨false,865828⟩,⟨false,871009⟩⟩,
        ⟨⟨true,56634⟩,⟨true,55828⟩⟩, ⟨⟨false,9114⟩,⟨false,9367⟩⟩, ⟨⟨true,718⟩,⟨true,524⟩⟩,
        ⟨⟨false,27⟩,⟨false,221⟩⟩, ⟨⟨true,101⟩,⟨false,91⟩⟩], [
        ⟨⟨false,2292148855447⟩,⟨false,2292444961055⟩⟩,
        ⟨⟨true,69713428553⟩,⟨true,69600301464⟩⟩, ⟨⟨false,10761043107⟩,⟨false,10777032128⟩⟩,
        ⟨⟨true,561378963⟩,⟨true,559243743⟩⟩, ⟨⟨false,89020271⟩,⟨false,89308747⟩⟩,
        ⟨⟨true,5408395⟩,⟨true,5369806⟩⟩, ⟨⟨false,870440⟩,⟨false,875661⟩⟩,
        ⟨⟨true,56947⟩,⟨true,56139⟩⟩, ⟨⟨false,9166⟩,⟨false,9418⟩⟩, ⟨⟨true,722⟩,⟨true,526⟩⟩,
        ⟨⟨false,29⟩,⟨false,221⟩⟩, ⟨⟨true,101⟩,⟨false,91⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
    ⟨true, ⟨⟨false,1923008478816⟩,⟨false,1923623225735⟩⟩, [
        ⟨⟨false,1914705844702⟩,⟨false,1915317206211⟩⟩,
        ⟨⟨true,175433175326⟩,⟨true,175260685883⟩⟩,
        ⟨⟨false,16553110558⟩,⟨false,16584115055⟩⟩, ⟨⟨true,1611278349⟩,⟨true,1606514313⟩⟩,
        ⟨⟨false,159549725⟩,⟨false,160228367⟩⟩, ⟨⟨true,16245846⟩,⟨true,16153125⟩⟩,
        ⟨⟨false,1661596⟩,⟨false,1673966⟩⟩, ⟨⟨true,174818⟩,⟨true,173172⟩⟩,
        ⟨⟨false,18230⟩,⟨false,18477⟩⟩, ⟨⟨true,1986⟩,⟨true,1918⟩⟩,
        ⟨⟨false,185⟩,⟨false,235⟩⟩, ⟨⟨true,51⟩,⟨true,2⟩⟩], [
        ⟨⟨false,1923008478816⟩,⟨false,1923623225735⟩⟩,
        ⟨⟨true,176240243596⟩,⟨true,176066570792⟩⟩,
        ⟨⟨false,16633155670⟩,⟨false,16664376658⟩⟩, ⟨⟨true,1619416570⟩,⟨true,1614619153⟩⟩,
        ⟨⟨false,160383528⟩,⟨false,161066940⟩⟩, ⟨⟨true,16333414⟩,⟨true,16240039⟩⟩,
        ⟨⟨false,1670754⟩,⟨false,1683214⟩⟩, ⟨⟨true,175804⟩,⟨true,174143⟩⟩,
        ⟨⟨false,18335⟩,⟨false,18581⟩⟩, ⟨⟨true,1997⟩,⟨true,1928⟩⟩,
        ⟨⟨false,186⟩,⟨false,237⟩⟩, ⟨⟨true,51⟩,⟨true,2⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,2799363137924⟩,⟨false,2800212393028⟩⟩, [
        ⟨⟨false,2790432234413⟩,⟨false,2791277114762⟩⟩,
        ⟨⟨true,205326895152⟩,⟨true,205088729969⟩⟩,
        ⟨⟨false,17806764988⟩,⟨false,17844110171⟩⟩, ⟨⟨true,1669474038⟩,⟨true,1664223492⟩⟩,
        ⟨⟨false,162344749⟩,⟨false,163058826⟩⟩, ⟨⟨true,16388230⟩,⟨true,16292974⟩⟩,
        ⟨⟨false,1668737⟩,⟨false,1681319⟩⟩, ⟨⟨true,175227⟩,⟨true,173526⟩⟩,
        ⟨⟨false,18231⟩,⟨false,18526⟩⟩, ⟨⟨true,2018⟩,⟨true,1902⟩⟩,
        ⟨⟨false,169⟩,⟨false,267⟩⟩, ⟨⟨true,83⟩,⟨false,14⟩⟩], [
        ⟨⟨false,2799363137924⟩,⟨false,2800212393028⟩⟩,
        ⟨⟨true,206163026125⟩,⟨true,205923539871⟩⟩,
        ⟨⟨false,17888211322⟩,⟨false,17925785101⟩⟩, ⟨⟨true,1677683332⟩,⟨true,1672398473⟩⟩,
        ⟨⟨false,163182143⟩,⟨false,163901060⟩⟩, ⟨⟨true,16475990⟩,⟨true,16380074⟩⟩,
        ⟨⟨false,1677906⟩,⟨false,1690578⟩⟩, ⟨⟨true,176213⟩,⟨true,174497⟩⟩,
        ⟨⟨false,18336⟩,⟨false,18630⟩⟩, ⟨⟨true,2029⟩,⟨true,1912⟩⟩,
        ⟨⟨false,170⟩,⟨false,269⟩⟩, ⟨⟨true,83⟩,⟨false,14⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,3154302560495⟩,⟨false,3155266400370⟩⟩, [
        ⟨⟨false,3145219123335⟩,⟨false,3146178782211⟩⟩,
        ⟨⟨true,196776192380⟩,⟨true,196514481500⟩⟩,
        ⟨⟨false,18110963188⟩,⟨false,18149374163⟩⟩, ⟨⟨true,1656865270⟩,⟨true,1651544632⟩⟩,
        ⟨⟨false,162911920⟩,⟨false,163631088⟩⟩, ⟨⟨true,16361409⟩,⟨true,16265764⟩⟩,
        ⟨⟨false,1670034⟩,⟨false,1682679⟩⟩, ⟨⟨true,175181⟩,⟨true,173431⟩⟩,
        ⟨⟨false,18216⟩,⟨false,18559⟩⟩, ⟨⟨true,2034⟩,⟨true,1870⟩⟩,
        ⟨⟨false,153⟩,⟨false,299⟩⟩, ⟨⟨true,99⟩,⟨false,46⟩⟩], [
        ⟨⟨false,3154302560495⟩,⟨false,3155266400370⟩⟩,
        ⟨⟨true,197605987201⟩,⟨true,197342976996⟩⟩,
        ⟨⟨false,18192694802⟩,⟨false,18231333861⟩⟩, ⟨⟨true,1665061092⟩,⟨true,1659706055⟩⟩,
        ⟨⟨false,163749973⟩,⟨false,164473989⟩⟩, ⟨⟨true,16449138⟩,⟨true,16352830⟩⟩,
        ⟨⟨false,1679204⟩,⟨false,1691940⟩⟩, ⟨⟨true,176166⟩,⟨true,174402⟩⟩,
        ⟨⟨false,18321⟩,⟨false,18663⟩⟩, ⟨⟨true,2045⟩,⟨true,1880⟩⟩,
        ⟨⟨false,154⟩,⟨false,301⟩⟩, ⟨⟨true,99⟩,⟨false,46⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,3282061441533⟩,⟨false,3283091977889⟩⟩, [
        ⟨⟨false,3272519716395⟩,⟨false,3273546504847⟩⟩,
        ⟨⟨true,186202902163⟩,⟨true,185933085801⟩⟩,
        ⟨⟨false,19024583568⟩,⟨false,19064217640⟩⟩, ⟨⟨true,1574849578⟩,⟨true,1569391494⟩⟩,
        ⟨⟨false,170535438⟩,⟨false,171271512⟩⟩, ⟨⟨true,15630711⟩,⟨true,15532679⟩⟩,
        ⟨⟨false,1741936⟩,⟨false,1754940⟩⟩, ⟨⟨true,167961⟩,⟨true,166132⟩⟩,
        ⟨⟨false,18937⟩,⟨false,19328⟩⟩, ⟨⟨true,1980⟩,⟨true,1768⟩⟩,
        ⟨⟨false,141⟩,⟨false,335⟩⟩, ⟨⟨true,115⟩,⟨false,78⟩⟩], [
        ⟨⟨false,3282061441533⟩,⟨false,3283091977889⟩⟩,
        ⟨⟨true,186991559771⟩,⟨true,186720450842⟩⟩,
        ⟨⟨false,19110140493⟩,⟨false,19150002049⟩⟩, ⟨⟨true,1582678528⟩,⟨true,1577186074⟩⟩,
        ⟨⟨false,171409604⟩,⟨false,172150572⟩⟩, ⟨⟨true,15714806⟩,⟨true,15616098⟩⟩,
        ⟨⟨false,1751480⟩,⟨false,1764575⟩⟩, ⟨⟨true,168906⟩,⟨true,167065⟩⟩,
        ⟨⟨false,19044⟩,⟨false,19437⟩⟩, ⟨⟨true,1991⟩,⟨true,1778⟩⟩,
        ⟨⟨false,142⟩,⟨false,337⟩⟩, ⟨⟨true,115⟩,⟨false,78⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
        (hz : (⟨⟨true,1073741824000⟩,⟨true,1065151889408⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 1 bands d0 d1 θ :=
    enclose (p := 1) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,1073741824000⟩,⟨true,1065151889408⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z1B1
