import Discharge.CalEarly.P1Z83D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z83B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P1Z83D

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

private def midA : Iv := ⟨⟨false,7472236112030⟩,⟨false,7473051664998⟩⟩
private def halfA : Iv := ⟨⟨false,3668536928088⟩,⟨false,3668546932654⟩⟩
private def midB : Iv := ⟨⟨false,14943257440768⟩,⟨false,14944102591897⟩⟩
private def halfB : Iv := ⟨⟨false,3802484400646⟩,⟨false,3802503994248⟩⟩
private def midDiff : Iv := ⟨⟨true,7471050926901⟩,⟨true,7471021328736⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3711259294101⟩,⟨true,3711242246689⟩⟩,
    ⟨⟨false,128648741503⟩,⟨false,128648765077⟩⟩, ⟨⟨false,448175773⟩,⟨false,448221851⟩⟩,
    ⟨⟨true,20110075⟩,⟨true,20109560⟩⟩, ⟨⟨true,495663⟩,⟨true,495615⟩⟩,
    ⟨⟨false,23524⟩,⟨false,23530⟩⟩, ⟨⟨false,539⟩,⟨false,543⟩⟩, ⟨⟨true,15⟩,⟨true,13⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3711242788949⟩,⟨false,3711258755298⟩⟩,
    ⟨⟨false,129456553980⟩,⟨false,129456731320⟩⟩, ⟨⟨false,830546292⟩,⟨false,830586179⟩⟩,
    ⟨⟨true,15594853⟩,⟨true,15594427⟩⟩, ⟨⟨true,781231⟩,⟨true,781200⟩⟩,
    ⟨⟨false,14785⟩,⟨false,14791⟩⟩, ⟨⟨false,825⟩,⟨false,829⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,956475073063⟩,⟨false,956559136484⟩⟩, [
        ⟨⟨false,952556727265⟩,⟨false,952643586437⟩⟩,
        ⟨⟨true,84839633153⟩,⟨true,84808776126⟩⟩, ⟨⟨false,7812223635⟩,⟨false,7819328508⟩⟩,
        ⟨⟨true,742906497⟩,⟨true,741664963⟩⟩, ⟨⟨false,72262042⟩,⟨false,72452863⟩⟩,
        ⟨⟨true,7223697⟩,⟨true,7196295⟩⟩, ⟨⟨false,729798⟩,⟨false,733603⟩⟩,
        ⟨⟨true,75659⟩,⟨true,75118⟩⟩, ⟨⟨false,7817⟩,⟨false,7918⟩⟩, ⟨⟨true,857⟩,⟨true,806⟩⟩,
        ⟨⟨false,65⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,10⟩⟩], [
        ⟨⟨false,956475073063⟩,⟨false,956559136484⟩⟩,
        ⟨⟨true,85211851676⟩,⟨true,85180648947⟩⟩, ⟨⟨false,7848460650⟩,⟨false,7855632198⟩⟩,
        ⟨⟨true,746526228⟩,⟨true,745274110⟩⟩, ⟨⟨false,72628107⟩,⟨false,72820471⟩⟩,
        ⟨⟨true,7261603⟩,⟨true,7233985⟩⟩, ⟨⟨false,733727⟩,⟨false,737559⟩⟩,
        ⟨⟨true,76075⟩,⟨true,75535⟩⟩, ⟨⟨false,7861⟩,⟨false,7962⟩⟩, ⟨⟨true,860⟩,⟨true,809⟩⟩,
        ⟨⟨false,65⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,10⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1637925477864⟩,⟨false,1638038733972⟩⟩, [
        ⟨⟨false,1633574042449⟩,⟨false,1633689388544⟩⟩,
        ⟨⟨true,106313558838⟩,⟨true,106260835115⟩⟩, ⟨⟨false,8677199359⟩,⟨false,8687200107⟩⟩,
        ⟨⟨true,781862476⟩,⟨true,780385708⟩⟩, ⟨⟨false,74097951⟩,⟨false,74306486⟩⟩,
        ⟨⟨true,7315275⟩,⟨true,7286561⟩⟩, ⟨⟨false,734334⟩,⟨false,738266⟩⟩,
        ⟨⟨true,75923⟩,⟨true,75333⟩⟩, ⟨⟨false,7810⟩,⟨false,7959⟩⟩, ⟨⟨true,889⟩,⟨true,790⟩⟩,
        ⟨⟨false,49⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,26⟩⟩], [
        ⟨⟨false,1637925477864⟩,⟨false,1638038733972⟩⟩,
        ⟨⟨true,106705247943⟩,⟨true,106652098451⟩⟩, ⟨⟨false,8714355945⟩,⟨false,8724430141⟩⟩,
        ⟨⟨true,785527958⟩,⟨true,784040084⟩⟩, ⟨⟨false,74466293⟩,⟨false,74676414⟩⟩,
        ⟨⟨true,7353302⟩,⟨true,7324368⟩⟩, ⟨⟨false,738269⟩,⟨false,742228⟩⟩,
        ⟨⟨true,76340⟩,⟨true,75750⟩⟩, ⟨⟨false,7854⟩,⟨false,8003⟩⟩, ⟨⟨true,892⟩,⟨true,793⟩⟩,
        ⟨⟨false,49⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,26⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2072708980758⟩,⟨false,2072853631637⟩⟩, [
        ⟨⟨false,2068144350950⟩,⟨false,2068291023054⟩⟩,
        ⟨⟨true,94828377330⟩,⟨true,94760517377⟩⟩, ⟨⟨false,9102963336⟩,⟨false,9113937111⟩⟩,
        ⟨⟨true,763794427⟩,⟨true,762234497⟩⟩, ⟨⟨false,74922758⟩,⟨false,75137721⟩⟩,
        ⟨⟨true,7275891⟩,⟨true,7246674⟩⟩, ⟨⟨false,736257⟩,⟨false,740258⟩⟩,
        ⟨⟨true,75845⟩,⟨true,75207⟩⟩, ⟨⟨false,7797⟩,⟨false,7994⟩⟩, ⟨⟨true,905⟩,⟨true,758⟩⟩,
        ⟨⟨false,33⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,58⟩⟩], [
        ⟨⟨false,2072708980758⟩,⟨false,2072853631637⟩⟩,
        ⟨⟨true,95210990594⟩,⟨true,95142737016⟩⟩, ⟨⟨false,9140533230⟩,⟨false,9151582348⟩⟩,
        ⟨⟨true,767440156⟩,⟨true,765868969⟩⟩, ⟨⟨false,75292073⟩,⟨false,75508635⟩⟩,
        ⟨⟨true,7313869⟩,⟨true,7284430⟩⟩, ⟨⟨false,740194⟩,⟨false,744225⟩⟩,
        ⟨⟨true,76262⟩,⟨true,75624⟩⟩, ⟨⟨false,7841⟩,⟨false,8038⟩⟩, ⟨⟨true,908⟩,⟨true,761⟩⟩,
        ⟨⟨false,33⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,58⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2321131159617⟩,⟨false,2321316667880⟩⟩, [
        ⟨⟨false,2315639672115⟩,⟨false,2315827619047⟩⟩,
        ⟨⟨true,73847659535⟩,⟨true,73770076875⟩⟩, ⟨⟨false,10951697112⟩,⟨false,10963818660⟩⟩,
        ⟨⟨true,594938137⟩,⟨true,593232884⟩⟩, ⟨⟨false,90845701⟩,⟨false,91086015⟩⟩,
        ⟨⟨true,5732082⟩,⟨true,5698883⟩⟩, ⟨⟨false,889492⟩,⟨false,894100⟩⟩,
        ⟨⟨true,60347⟩,⟨true,59597⟩⟩, ⟨⟨false,9373⟩,⟨false,9623⟩⟩, ⟨⟨true,763⟩,⟨true,567⟩⟩,
        ⟨⟨false,29⟩,⟨false,223⟩⟩, ⟨⟨true,102⟩,⟨false,90⟩⟩], [
        ⟨⟨false,2321131159617⟩,⟨false,2321316667880⟩⟩,
        ⟨⟨true,74145602190⟩,⟨true,74067651078⟩⟩, ⟨⟨false,10997256698⟩,⟨false,11009448270⟩⟩,
        ⟨⟨true,597809329⟩,⟨true,596092195⟩⟩, ⟨⟨false,91291894⟩,⟨false,91533989⟩⟩,
        ⟨⟨true,5762274⟩,⟨true,5728827⟩⟩, ⟨⟨false,894229⟩,⟨false,898870⟩⟩,
        ⟨⟨true,60681⟩,⟨true,59931⟩⟩, ⟨⟨false,9428⟩,⟨false,9674⟩⟩, ⟨⟨true,765⟩,⟨true,570⟩⟩,
        ⟨⟨false,29⟩,⟨false,223⟩⟩, ⟨⟨true,102⟩,⟨false,90⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
    ⟨true, ⟨⟨false,2005694499898⟩,⟨false,2006181994574⟩⟩, [
        ⟨⟨false,1997003433390⟩,⟨false,1997484671877⟩⟩,
        ⟨⟨true,183308325417⟩,⟨true,183176744363⟩⟩,
        ⟨⟨false,17333936376⟩,⟨false,17358736904⟩⟩, ⟨⟨true,1689179278⟩,⟨true,1685209996⟩⟩,
        ⟨⟨false,167626273⟩,⟨false,168209923⟩⟩, ⟨⟨true,17076431⟩,⟨true,16994668⟩⟩,
        ⟨⟨false,1750387⟩,⟨false,1761528⟩⟩, ⟨⟨true,184149⟩,⟨true,182636⟩⟩,
        ⟨⟨false,19251⟩,⟨false,19479⟩⟩, ⟨⟨true,2095⟩,⟨true,2030⟩⟩,
        ⟨⟨false,198⟩,⟨false,247⟩⟩, ⟨⟨true,52⟩,⟨true,2⟩⟩], [
        ⟨⟨false,2005694499898⟩,⟨false,2006181994574⟩⟩,
        ⟨⟨true,184154728738⟩,⟨true,184021802155⟩⟩,
        ⟨⟨false,17418003916⟩,⟨false,17443027254⟩⟩, ⟨⟨true,1697736617⟩,⟨true,1693734142⟩⟩,
        ⟨⟨false,168504337⟩,⟨false,169092668⟩⟩, ⟨⟨true,17168706⟩,⟨true,17086304⟩⟩,
        ⟨⟨false,1760056⟩,⟨false,1771282⟩⟩, ⟨⟨true,185187⟩,⟨true,183669⟩⟩,
        ⟨⟨false,19360⟩,⟨false,19589⟩⟩, ⟨⟨true,2109⟩,⟨true,2042⟩⟩,
        ⟨⟨false,199⟩,⟨false,248⟩⟩, ⟨⟨true,52⟩,⟨true,3⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,2895769332631⟩,⟨false,2896479721450⟩⟩, [
        ⟨⟨false,2886435507169⟩,⟨false,2887138083539⟩⟩,
        ⟨⟨true,213811090988⟩,⟨true,213628384095⟩⟩,
        ⟨⟨false,18617581231⟩,⟨false,18647795129⟩⟩, ⟨⟨true,1748829623⟩,⟨true,1744428734⟩⟩,
        ⟨⟨false,170499593⟩,⟨false,171115530⟩⟩, ⟨⟨true,17222782⟩,⟨true,17138662⟩⟩,
        ⟨⟨false,1757754⟩,⟨false,1769095⟩⟩, ⟨⟨true,184569⟩,⟨true,183003⟩⟩,
        ⟨⟨false,19252⟩,⟨false,19528⟩⟩, ⟨⟨true,2127⟩,⟨true,2014⟩⟩,
        ⟨⟨false,182⟩,⟨false,279⟩⟩, ⟨⟨true,84⟩,⟨false,14⟩⟩], [
        ⟨⟨false,2895769332631⟩,⟨false,2896479721450⟩⟩,
        ⟨⟨true,214687306263⟩,⟨true,214503100775⟩⟩,
        ⟨⟨false,18703088202⟩,⟨false,18733537377⟩⟩, ⟨⟨true,1757460070⟩,⟨true,1753025043⟩⟩,
        ⟨⟨false,171381360⟩,⟨false,172002043⟩⟩, ⟨⟨true,17315256⟩,⟨true,17230490⟩⟩,
        ⟨⟨false,1767432⟩,⟨false,1778859⟩⟩, ⟨⟨true,185607⟩,⟨true,184036⟩⟩,
        ⟨⟨false,19361⟩,⟨false,19638⟩⟩, ⟨⟨true,2141⟩,⟨true,2026⟩⟩,
        ⟨⟨false,183⟩,⟨false,280⟩⟩, ⟨⟨true,84⟩,⟨false,13⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,3246624216529⟩,⟨false,3247445614206⟩⟩, [
        ⟨⟨false,3237140883306⟩,⟨false,3237954521248⟩⟩,
        ⟨⟨true,205403182161⟩,⟨true,205203460629⟩⟩,
        ⟨⟨false,18916032655⟩,⟨false,18946990493⟩⟩, ⟨⟨true,1736473004⟩,⟨true,1732020154⟩⟩,
        ⟨⟨false,171055099⟩,⟨false,171675099⟩⟩, ⟨⟨true,17196518⟩,⟨true,17112067⟩⟩,
        ⟨⟨false,1759021⟩,⟨false,1770423⟩⟩, ⟨⟨true,184523⟩,⟨true,182909⟩⟩,
        ⟨⟨false,19237⟩,⟨false,19561⟩⟩, ⟨⟨true,2143⟩,⟨true,1982⟩⟩,
        ⟨⟨false,166⟩,⟨false,311⟩⟩, ⟨⟨true,100⟩,⟨false,46⟩⟩], [
        ⟨⟨false,3246624216529⟩,⟨false,3247445614206⟩⟩,
        ⟨⟨true,206273193446⟩,⟨true,206071992090⟩⟩,
        ⟨⟨false,19001818906⟩,⟨false,19033011321⟩⟩, ⟨⟨true,1745090270⟩,⟨true,1740603201⟩⟩,
        ⟨⟨false,171937509⟩,⟨false,172562262⟩⟩, ⟨⟨true,17288963⟩,⟨true,17203861⟩⟩,
        ⟨⟨false,1768701⟩,⟨false,1780190⟩⟩, ⟨⟨true,185561⟩,⟨true,183942⟩⟩,
        ⟨⟨false,19346⟩,⟨false,19671⟩⟩, ⟨⟨true,2157⟩,⟨true,1994⟩⟩,
        ⟨⟨false,167⟩,⟨false,312⟩⟩, ⟨⟨true,100⟩,⟨false,45⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,3369469433956⟩,⟨false,3370347367718⟩⟩, [
        ⟨⟨false,3359546411178⟩,⟨false,3360416862771⟩⟩,
        ⟨⟨true,195245748662⟩,⟨true,195041329372⟩⟩,
        ⟨⟨false,19792932791⟩,⟨false,19824631891⟩⟩, ⟨⟨true,1657816047⟩,⟨true,1653284442⟩⟩,
        ⟨⟨false,178361787⟩,⟨false,178991683⟩⟩, ⟨⟨true,16496507⟩,⟨true,16410504⟩⟩,
        ⟨⟨false,1827884⟩,⟨false,1839543⟩⟩, ⟨⟨true,177609⟩,⟨true,175928⟩⟩,
        ⟨⟨false,19927⟩,⟨false,20299⟩⟩, ⟨⟨true,2093⟩,⟨true,1883⟩⟩,
        ⟨⟨false,153⟩,⟨false,346⟩⟩, ⟨⟨true,116⟩,⟨false,78⟩⟩], [
        ⟨⟨false,3369469433956⟩,⟨false,3370347367718⟩⟩,
        ⟨⟨true,196076322279⟩,⟨true,195870426685⟩⟩,
        ⟨⟨false,19882383921⟩,⟨false,19914316753⟩⟩, ⟨⟨true,1666081989⟩,⟨true,1661516281⟩⟩,
        ⟨⟨false,179278770⟩,⟨false,179913442⟩⟩, ⟨⟨true,16585477⟩,⟨true,16498810⟩⟩,
        ⟨⟨false,1837923⟩,⟨false,1849668⟩⟩, ⟨⟨true,178609⟩,⟨true,176924⟩⟩,
        ⟨⟨false,20038⟩,⟨false,20412⟩⟩, ⟨⟨true,2105⟩,⟨true,1894⟩⟩,
        ⟨⟨false,154⟩,⟨false,347⟩⟩, ⟨⟨true,116⟩,⟨false,77⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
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
        (hz : (⟨⟨false,966367641600⟩,⟨false,970662608896⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 1 bands d0 d1 θ :=
    enclose (p := 1) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,966367641600⟩,⟨false,970662608896⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z83B1
