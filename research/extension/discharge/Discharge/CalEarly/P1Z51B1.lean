import Discharge.CalEarly.P1Z51D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z51B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P1Z51D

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

private def midA : Iv := ⟨⟨false,7368678486938⟩,⟨false,7370309045265⟩⟩
private def halfA : Iv := ⟨⟨false,3667275226021⟩,⟨false,3667294959095⟩⟩
private def midB : Iv := ⟨⟨false,14835958051545⟩,⟨false,14837647273019⟩⟩
private def halfB : Iv := ⟨⟨false,3800004338582⟩,⟨false,3800043268662⟩⟩
private def midDiff : Iv := ⟨⟨true,7467338227755⟩,⟨true,7467279564604⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3709256109309⟩,⟨true,3709223501363⟩⟩,
    ⟨⟨false,128645825073⟩,⟨false,128645869910⟩⟩, ⟨⟨false,442362684⟩,⟨false,442454639⟩⟩,
    ⟨⟨true,20174594⟩,⟨true,20173574⟩⟩, ⟨⟨true,490342⟩,⟨true,490251⟩⟩,
    ⟨⟨false,23667⟩,⟨false,23674⟩⟩, ⟨⟨false,535⟩,⟨false,539⟩⟩, ⟨⟨true,15⟩,⟨true,13⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3709223977792⟩,⟨false,3709255646707⟩⟩,
    ⟨⟨false,129434223994⟩,⟨false,129434572758⟩⟩, ⟨⟨false,825502373⟩,⟨false,825582034⟩⟩,
    ⟨⟨true,15646291⟩,⟨true,15645454⟩⟩, ⟨⟨true,777990⟩,⟨true,777933⟩⟩,
    ⟨⟨false,14870⟩,⟨false,14876⟩⟩, ⟨⟨false,820⟩,⟨false,823⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,947225292893⟩,⟨false,947382475073⟩⟩, [
        ⟨⟨false,943346154859⟩,⟨false,943507069076⟩⟩,
        ⟨⟨true,84010094310⟩,⟨true,83959659560⟩⟩, ⟨⟨false,7731606342⟩,⟨false,7741622610⟩⟩,
        ⟨⟨true,735429612⟩,⟨true,733814497⟩⟩, ⟨⟨false,71480991⟩,⟨false,71717067⟩⟩,
        ⟨⟨true,7149925⟩,⟨true,7117180⟩⟩, ⟨⟨false,721664⟩,⟨false,726091⟩⟩,
        ⟨⟨true,74888⟩,⟨true,74272⟩⟩, ⟨⟨false,7724⟩,⟨false,7835⟩⟩, ⟨⟨true,845⟩,⟨true,793⟩⟩,
        ⟨⟨false,64⟩,⟨false,114⟩⟩, ⟨⟨true,38⟩,⟨false,10⟩⟩], [
        ⟨⟨false,947225292893⟩,⟨false,947382475073⟩⟩,
        ⟨⟨true,84378456227⟩,⟨true,84327706089⟩⟩, ⟨⟨false,7767462132⟩,⟨false,7777547122⟩⟩,
        ⟨⟨true,739011355⟩,⟨true,737384982⟩⟩, ⟨⟨false,71843079⟩,⟨false,72080806⟩⟩,
        ⟨⟨true,7187435⟩,⟨true,7154457⟩⟩, ⟨⟨false,725550⟩,⟨false,730007⟩⟩,
        ⟨⟨true,75303⟩,⟨true,74681⟩⟩, ⟨⟨false,7770⟩,⟨false,7879⟩⟩, ⟨⟨true,853⟩,⟨true,798⟩⟩,
        ⟨⟨false,64⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,10⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1626353015896⟩,⟨false,1626556467121⟩⟩, [
        ⟨⟨false,1622042663356⟩,⟨false,1622249488603⟩⟩,
        ⟨⟨true,105396974331⟩,⟨true,105314563875⟩⟩, ⟨⟨false,8592178097⟩,⟨false,8605706975⟩⟩,
        ⟨⟨true,774210979⟩,⟨true,772324071⟩⟩, ⟨⟨false,73306402⟩,⟨false,73562339⟩⟩,
        ⟨⟨true,7241093⟩,⟨true,7206910⟩⟩, ⟨⟨false,726171⟩,⟨false,730736⟩⟩,
        ⟨⟨true,75151⟩,⟨true,74485⟩⟩, ⟨⟨false,7717⟩,⟨false,7876⟩⟩, ⟨⟨true,877⟩,⟨true,777⟩⟩,
        ⟨⟨false,48⟩,⟨false,146⟩⟩, ⟨⟨true,70⟩,⟨false,26⟩⟩], [
        ⟨⟨false,1626353015896⟩,⟨false,1626556467121⟩⟩,
        ⟨⟨true,105784707321⟩,⟨true,105701907401⟩⟩, ⟨⟨false,8628948747⟩,⟨false,8642553113⟩⟩,
        ⟨⟨true,777838240⟩,⟨true,775939550⟩⟩, ⟨⟨false,73670760⟩,⟨false,73928386⟩⟩,
        ⟨⟨true,7278723⟩,⟨true,7244307⟩⟩, ⟨⟨false,730064⟩,⟨false,734656⟩⟩,
        ⟨⟨true,75566⟩,⟨true,74895⟩⟩, ⟨⟨false,7763⟩,⟨false,7920⟩⟩, ⟨⟨true,885⟩,⟨true,782⟩⟩,
        ⟨⟨false,48⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,26⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2062416678241⟩,⟨false,2062660865322⟩⟩, [
        ⟨⟨false,2057892092590⟩,⟨false,2058139738256⟩⟩,
        ⟨⟨true,93869022080⟩,⟨true,93764949743⟩⟩, ⟨⟨false,9019689998⟩,⟨false,9034542275⟩⟩,
        ⟨⟨true,756066212⟩,⟨true,754076617⟩⟩, ⟨⟨false,74134721⟩,⟨false,74398205⟩⟩,
        ⟨⟨true,7201541⟩,⟨true,7166793⟩⟩, ⟨⟨false,728102⟩,⟨false,732742⟩⟩,
        ⟨⟨true,75073⟩,⟨true,74358⟩⟩, ⟨⟨false,7704⟩,⟨false,7911⟩⟩, ⟨⟨true,893⟩,⟨true,745⟩⟩,
        ⟨⟨false,32⟩,⟨false,178⟩⟩, ⟨⟨true,86⟩,⟨false,58⟩⟩], [
        ⟨⟨false,2062416678241⟩,⟨false,2062660865322⟩⟩,
        ⟨⟨true,94247634515⟩,⟨true,94143207766⟩⟩, ⟨⟨false,9056875974⟩,⟨false,9071805666⟩⟩,
        ⟨⟨true,759673625⟩,⟨true,757672088⟩⟩, ⟨⟨false,74500059⟩,⟨false,74765241⟩⟩,
        ⟨⟨true,7239123⟩,⟨true,7204141⟩⟩, ⟨⟨false,731997⟩,⟨false,736665⟩⟩,
        ⟨⟨true,75488⟩,⟨true,74768⟩⟩, ⟨⟨false,7750⟩,⟨false,7955⟩⟩, ⟨⟨true,901⟩,⟨true,750⟩⟩,
        ⟨⟨false,32⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,58⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2313170591960⟩,⟨false,2313473926424⟩⟩, [
        ⟨⟨false,2307709839369⟩,⟨false,2308017276741⟩⟩,
        ⟨⟨true,72687811107⟩,⟨true,72568737360⟩⟩, ⟨⟨false,10886395750⟩,⟨false,10903152919⟩⟩,
        ⟨⟨true,585545334⟩,⟨true,583314854⟩⟩, ⟨⟨false,90216287⟩,⟨false,90516545⟩⟩,
        ⟨⟨true,5642246⟩,⟨true,5602186⟩⟩, ⟨⟨false,882878⟩,⟨false,888280⟩⟩,
        ⟨⟨true,59419⟩,⟨true,58572⟩⟩, ⟨⟨false,9298⟩,⟨false,9557⟩⟩, ⟨⟨true,749⟩,⟨true,552⟩⟩,
        ⟨⟨false,28⟩,⟨false,222⟩⟩, ⟨⟨true,102⟩,⟨false,90⟩⟩], [
        ⟨⟨false,2313170591960⟩,⟨false,2313473926424⟩⟩,
        ⟨⟨true,72980891325⟩,⟨true,72861495165⟩⟩, ⟨⟨false,10931653498⟩,⟨false,10948483343⟩⟩,
        ⟨⟨true,588370204⟩,⟨true,586126980⟩⟩, ⟨⟨false,90659299⟩,⟨false,90961473⟩⟩,
        ⟨⟨true,5671965⟩,⟨true,5631636⟩⟩, ⟨⟨false,887584⟩,⟨false,893015⟩⟩,
        ⟨⟨true,59748⟩,⟨true,58900⟩⟩, ⟨⟨false,9353⟩,⟨false,9609⟩⟩, ⟨⟨true,755⟩,⟨true,556⟩⟩,
        ⟨⟨false,28⟩,⟨false,224⟩⟩, ⟨⟨true,102⟩,⟨false,90⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
    ⟨true, ⟨⟨false,1983164401476⟩,⟨false,1983818275041⟩⟩, [
        ⟨⟨false,1974579440797⟩,⟨false,1975228995614⟩⟩,
        ⟨⟨true,181172260911⟩,⟨true,180997788345⟩⟩,
        ⟨⟨false,17117129004⟩,⟨false,17148361741⟩⟩, ⟨⟨true,1667998452⟩,⟨true,1663191125⟩⟩,
        ⟨⟨false,165350812⟩,⟨false,166037523⟩⟩, ⟨⟨true,16850148⟩,⟨true,16756061⟩⟩,
        ⟨⟨false,1725063⟩,⟨false,1737651⟩⟩, ⟨⟨true,181604⟩,⟨true,179919⟩⟩,
        ⟨⟨false,18956⟩,⟨false,19207⟩⟩, ⟨⟨true,2068⟩,⟨true,1997⟩⟩,
        ⟨⟨false,194⟩,⟨false,244⟩⟩, ⟨⟨true,52⟩,⟨true,2⟩⟩], [
        ⟨⟨false,1983164401476⟩,⟨false,1983818275041⟩⟩,
        ⟨⟨true,182007801454⟩,⟨true,181832050650⟩⟩,
        ⟨⟨false,17200079290⟩,⟨false,17231539217⟩⟩, ⟨⟨true,1676439979⟩,⟨true,1671597971⟩⟩,
        ⟨⟨false,166216414⟩,⟨false,166908057⟩⟩, ⟨⟨true,16941123⟩,⟨true,16846358⟩⟩,
        ⟨⟨false,1734586⟩,⟨false,1747264⟩⟩, ⟨⟨true,182629⟩,⟨true,180934⟩⟩,
        ⟨⟨false,19066⟩,⟨false,19317⟩⟩, ⟨⟨true,2079⟩,⟨true,2009⟩⟩,
        ⟨⟨false,194⟩,⟨false,245⟩⟩, ⟨⟨true,52⟩,⟨true,2⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,2869533314664⟩,⟨false,2870434671317⟩⟩, [
        ⟨⟨false,2860309533431⟩,⟨false,2861205439387⟩⟩,
        ⟨⟨true,211510769574⟩,⟨true,211271808807⟩⟩,
        ⟨⟨false,18392039987⟩,⟨false,18429562709⟩⟩, ⟨⟨true,1727254710⟩,⟨true,1721961930⟩⟩,
        ⟨⟨false,168200503⟩,⟨false,168922734⟩⟩, ⟨⟨true,16995424⟩,⟨true,16898784⟩⟩,
        ⟨⟨false,1732360⟩,⟨false,1745158⟩⟩, ⟨⟨true,182021⟩,⟨true,180282⟩⟩,
        ⟨⟨false,18957⟩,⟨false,19256⟩⟩, ⟨⟨true,2100⟩,⟨true,1981⟩⟩,
        ⟨⟨false,178⟩,⟨false,276⟩⟩, ⟨⟨true,84⟩,⟨false,14⟩⟩], [
        ⟨⟨false,2869533314664⟩,⟨false,2870434671317⟩⟩,
        ⟨⟨true,212375906746⟩,⟨true,212135523999⟩⟩,
        ⟨⟨false,18476418713⟩,⟨false,18514181043⟩⟩, ⟨⟨true,1735768764⟩,⟨true,1730440345⟩⟩,
        ⟨⟨false,169069773⟩,⟨false,169797005⟩⟩, ⟨⟨true,17086593⟩,⟨true,16989272⟩⟩,
        ⟨⟨false,1741894⟩,⟨false,1754782⟩⟩, ⟨⟨true,183046⟩,⟨true,181297⟩⟩,
        ⟨⟨false,19067⟩,⟨false,19366⟩⟩, ⟨⟨true,2111⟩,⟨true,1993⟩⟩,
        ⟨⟨false,178⟩,⟨false,277⟩⟩, ⟨⟨true,84⟩,⟨false,14⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,3221470795337⟩,⟨false,3222490379394⟩⟩, [
        ⟨⟨false,3212096621078⟩,⟨false,3213110921245⟩⟩,
        ⟨⟨true,203064903138⟩,⟨true,202803595736⟩⟩,
        ⟨⟨false,18692018608⟩,⟨false,18730542037⟩⟩, ⟨⟨true,1714831075⟩,⟨true,1709472443⟩⟩,
        ⟨⟨false,168759111⟩,⟨false,169486175⟩⟩, ⟨⟨true,16969015⟩,⟨true,16871997⟩⟩,
        ⟨⟨false,1733636⟩,⟨false,1746496⟩⟩, ⟨⟨true,181975⟩,⟨true,180188⟩⟩,
        ⟨⟨false,18942⟩,⟨false,19289⟩⟩, ⟨⟨true,2116⟩,⟨true,1949⟩⟩,
        ⟨⟨false,162⟩,⟨false,308⟩⟩, ⟨⟨true,100⟩,⟨false,46⟩⟩], [
        ⟨⟨false,3221470795337⟩,⟨false,3222490379394⟩⟩,
        ⟨⟨true,203923798310⟩,⟨true,203661089727⟩⟩,
        ⟨⟨false,18776678355⟩,⟨false,18815440699⟩⟩, ⟨⟨true,1723331865⟩,⟨true,1717937512⟩⟩,
        ⟨⟨false,169629031⟩,⟨false,170361099⟩⟩, ⟨⟨true,17060148⟩,⟨true,16962452⟩⟩,
        ⟨⟨false,1743172⟩,⟨false,1756122⟩⟩, ⟨⟨true,183000⟩,⟨true,181203⟩⟩,
        ⟨⟨false,19052⟩,⟨false,19399⟩⟩, ⟨⟨true,2127⟩,⟨true,1961⟩⟩,
        ⟨⟨false,162⟩,⟨false,309⟩⟩, ⟨⟨true,100⟩,⟨false,46⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,3345606949088⟩,⟨false,3346693240107⟩⟩, [
        ⟨⟨false,3335788101866⟩,⟨false,3336869496976⟩⟩,
        ⟨⟨true,192798235806⟩,⟨true,192529497748⟩⟩,
        ⟨⟨false,19578562516⟩,⟨false,19618209535⟩⟩, ⟨⟨true,1635292147⟩,⟨true,1629808338⟩⟩,
        ⟨⟨false,176148989⟩,⟨false,176891367⟩⟩, ⟨⟨true,16260949⟩,⟨true,16161750⟩⟩,
        ⟨⟨false,1803297⟩,⟨false,1816487⟩⟩, ⟨⟨true,174978⟩,⟨true,173118⟩⟩,
        ⟨⟨false,19640⟩,⟨false,20037⟩⟩, ⟨⟨true,2064⟩,⟨true,1849⟩⟩,
        ⟨⟨false,149⟩,⟨false,344⟩⟩, ⟨⟨true,116⟩,⟨false,78⟩⟩], [
        ⟨⟨false,3345606949088⟩,⟨false,3346693240107⟩⟩,
        ⟨⟨true,193617239087⟩,⟨true,193347104543⟩⟩,
        ⟨⟨false,19666930031⟩,⟨false,19706815448⟩⟩, ⟨⟨true,1643437462⟩,⟨true,1637917966⟩⟩,
        ⟨⟨false,177053894⟩,⟨false,177801313⟩⟩, ⟨⟨true,16348564⟩,⟨true,16248676⟩⟩,
        ⟨⟨false,1813197⟩,⟨false,1826475⟩⟩, ⟨⟨true,175968⟩,⟨true,174095⟩⟩,
        ⟨⟨false,19753⟩,⟨false,20149⟩⟩, ⟨⟨true,2075⟩,⟨true,1861⟩⟩,
        ⟨⟨false,150⟩,⟨false,345⟩⟩, ⟨⟨true,116⟩,⟨false,78⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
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
        (hz : (⟨⟨false,420906795008⟩,⟨false,429496729600⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 1 bands d0 d1 θ :=
    enclose (p := 1) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,420906795008⟩,⟨false,429496729600⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z51B1
