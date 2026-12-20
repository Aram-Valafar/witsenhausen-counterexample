import Discharge.CalEarly.P1Z57D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z57B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P1Z57D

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

private def midA : Iv := ⟨⟨false,7386615104077⟩,⟨false,7388245757631⟩⟩
private def halfA : Iv := ⟨⟨false,3667492529244⟩,⟨false,3667512310319⟩⟩
private def midB : Iv := ⟨⟨false,14854540421847⟩,⟨false,14856229831198⟩⟩
private def halfB : Iv := ⟨⟨false,3800432788521⟩,⟨false,3800471763252⟩⟩
private def midDiff : Iv := ⟨⟨true,7467984073568⟩,⟨true,7467925317767⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3709604775104⟩,⟨true,3709571895353⟩⟩,
    ⟨⟨false,128646319657⟩,⟨false,128646364887⟩⟩, ⟨⟨false,443370540⟩,⟨false,443462527⟩⟩,
    ⟨⟨true,20163444⟩,⟨true,20162422⟩⟩, ⟨⟨true,491274⟩,⟨true,491182⟩⟩,
    ⟨⟨false,23641⟩,⟨false,23649⟩⟩, ⟨⟨false,536⟩,⟨false,540⟩⟩, ⟨⟨true,15⟩,⟨true,13⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3709572491432⟩,⟨false,3709604192855⟩⟩,
    ⟨⟨false,129438065149⟩,⟨false,129438414937⟩⟩, ⟨⟨false,826376581⟩,⟨false,826456259⟩⟩,
    ⟨⟨true,15637340⟩,⟨true,15636501⟩⟩, ⟨⟨true,778555⟩,⟨true,778498⟩⟩,
    ⟨⟨false,14855⟩,⟨false,14861⟩⟩, ⟨⟨false,821⟩,⟨false,824⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,948820112482⟩,⟨false,948977419571⟩⟩, [
        ⟨⟨false,944936412472⟩,⟨false,945097482162⟩⟩,
        ⟨⟨true,84129709332⟩,⟨true,84078898794⟩⟩, ⟨⟨false,7740654603⟩,⟨false,7750735992⟩⟩,
        ⟨⟨true,736121221⟩,⟨true,734497162⟩⟩, ⟨⟨false,71530711⟩,⟨false,71767909⟩⟩,
        ⟨⟨true,7153353⟩,⟨true,7120476⟩⟩, ⟨⟨false,721832⟩,⟨false,726272⟩⟩,
        ⟨⟨true,74886⟩,⟨true,74272⟩⟩, ⟨⟨false,7723⟩,⟨false,7832⟩⟩, ⟨⟨true,847⟩,⟨true,793⟩⟩,
        ⟨⟨false,64⟩,⟨false,114⟩⟩, ⟨⟨true,38⟩,⟨false,11⟩⟩], [
        ⟨⟨false,948820112482⟩,⟨false,948977419571⟩⟩,
        ⟨⟨true,84498415243⟩,⟨true,84447289302⟩⟩, ⟨⟨false,7776535485⟩,⟨false,7786685742⟩⟩,
        ⟨⟨true,739704656⟩,⟨true,738069321⟩⟩, ⟨⟨false,71892885⟩,⟨false,72131735⟩⟩,
        ⟨⟨true,7190860⟩,⟨true,7157755⟩⟩, ⟨⟨false,725714⟩,⟨false,730190⟩⟩,
        ⟨⟨true,75302⟩,⟨true,74681⟩⟩, ⟨⟨false,7769⟩,⟨false,7879⟩⟩, ⟨⟨true,853⟩,⟨true,796⟩⟩,
        ⟨⟨false,64⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,11⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1628349239144⟩,⟨false,1628553047889⟩⟩, [
        ⟨⟨false,1624034568689⟩,⟨false,1624241762140⟩⟩,
        ⟨⟨true,105513972376⟩,⟨true,105430964644⟩⟩, ⟨⟨false,8600752020⟩,⟨false,8614359463⟩⟩,
        ⟨⟨true,774865089⟩,⟨true,772968545⟩⟩, ⟨⟨false,73353482⟩,⟨false,73610571⟩⟩,
        ⟨⟨true,7244353⟩,⟨true,7210036⟩⟩, ⟨⟨false,726328⟩,⟨false,730904⟩⟩,
        ⟨⟨true,75148⟩,⟨true,74485⟩⟩, ⟨⟨false,7716⟩,⟨false,7873⟩⟩, ⟨⟨true,879⟩,⟨true,777⟩⟩,
        ⟨⟨false,48⟩,⟨false,146⟩⟩, ⟨⟨true,70⟩,⟨false,27⟩⟩], [
        ⟨⟨false,1628349239144⟩,⟨false,1628553047889⟩⟩,
        ⟨⟨true,105902030386⟩,⟨true,105818633241⟩⟩, ⟨⟨false,8637546452⟩,⟨false,8651229521⟩⟩,
        ⟨⟨true,778493959⟩,⟨true,776585605⟩⟩, ⟨⟨false,73717918⟩,⟨false,73976699⟩⟩,
        ⟨⟨true,7281976⟩,⟨true,7247429⟩⟩, ⟨⟨false,730218⟩,⟨false,734828⟩⟩,
        ⟨⟨true,75565⟩,⟨true,74894⟩⟩, ⟨⟨false,7762⟩,⟨false,7920⟩⟩, ⟨⟨true,885⟩,⟨true,780⟩⟩,
        ⟨⟨false,48⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,27⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2064189131546⟩,⟨false,2064433815684⟩⟩, [
        ⟨⟨false,2059660075548⟩,⟨false,2059908232714⟩⟩,
        ⟨⟨true,93982092322⟩,⟨true,93877310696⟩⟩, ⟨⟨false,9028562350⟩,⟨false,9043497877⟩⟩,
        ⟨⟨true,756700154⟩,⟨true,754700599⟩⟩, ⟨⟨false,74183087⟩,⟨false,74447742⟩⟩,
        ⟨⟨true,7204723⟩,⟨true,7169838⟩⟩, ⟨⟨false,728263⟩,⟨false,732914⟩⟩,
        ⟨⟨true,75070⟩,⟨true,74358⟩⟩, ⟨⟨false,7703⟩,⟨false,7908⟩⟩, ⟨⟨true,895⟩,⟨true,745⟩⟩,
        ⟨⟨false,32⟩,⟨false,178⟩⟩, ⟨⟨true,86⟩,⟨false,59⟩⟩], [
        ⟨⟨false,2064189131546⟩,⟨false,2064433815684⟩⟩,
        ⟨⟨true,94361019580⟩,⟨true,94255883634⟩⟩, ⟨⟨false,9065772757⟩,⟨false,9080785838⟩⟩,
        ⟨⟨true,760309132⟩,⟨true,758297614⟩⟩, ⟨⟨false,74548505⟩,⟨false,74814861⟩⟩,
        ⟨⟨true,7242296⟩,⟨true,7207181⟩⟩, ⟨⟨false,732155⟩,⟨false,736840⟩⟩,
        ⟨⟨true,75487⟩,⟨true,74767⟩⟩, ⟨⟨false,7749⟩,⟨false,7955⟩⟩, ⟨⟨true,901⟩,⟨true,748⟩⟩,
        ⟨⟨false,32⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,59⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2314534526190⟩,⟨false,2314838382355⟩⟩, [
        ⟨⟨false,2309070322559⟩,⟨false,2309378300996⟩⟩,
        ⟨⟨true,72829528322⟩,⟨true,72709704241⟩⟩, ⟨⟨false,10893222370⟩,⟨false,10910072141⟩⟩,
        ⟨⟨true,586324886⟩,⟨true,584083398⟩⟩, ⟨⟨false,90254657⟩,⟨false,90556206⟩⟩,
        ⟨⟨true,5646043⟩,⟨true,5605830⟩⟩, ⟨⟨false,883013⟩,⟨false,888431⟩⟩,
        ⟨⟨true,59415⟩,⟨true,58574⟩⟩, ⟨⟨false,9297⟩,⟨false,9555⟩⟩, ⟨⟨true,750⟩,⟨true,552⟩⟩,
        ⟨⟨false,28⟩,⟨false,223⟩⟩, ⟨⟨true,102⟩,⟨false,91⟩⟩], [
        ⟨⟨false,2314534526190⟩,⟨false,2314838382355⟩⟩,
        ⟨⟨true,73122995929⟩,⟨true,73002849633⟩⟩, ⟨⟨false,10938499571⟩,⟨false,10955422169⟩⟩,
        ⟨⟨true,589151629⟩,⟨true,586897368⟩⟩, ⟨⟨false,90697737⟩,⟨false,91001200⟩⟩,
        ⟨⟨true,5675751⟩,⟨true,5635276⟩⟩, ⟨⟨false,887712⟩,⟨false,893168⟩⟩,
        ⟨⟨true,59745⟩,⟨true,58896⟩⟩, ⟨⟨false,9353⟩,⟨false,9609⟩⟩, ⟨⟨true,755⟩,⟨true,554⟩⟩,
        ⟨⟨false,28⟩,⟨false,224⟩⟩, ⟨⟨true,102⟩,⟨false,91⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
    ⟨true, ⟨⟨false,1987044592024⟩,⟨false,1987701127755⟩⟩, [
        ⟨⟨false,1978436131553⟩,⟨false,1979088330138⟩⟩,
        ⟨⟨true,181599640738⟩,⟨true,181424519886⟩⟩,
        ⟨⟨false,17163947110⟩,⟨false,17195295165⟩⟩, ⟨⟨true,1673155732⟩,⟨true,1668330125⟩⟩,
        ⟨⟨false,165917340⟩,⟨false,166606779⟩⟩, ⟨⟨true,16913351⟩,⟨true,16818868⟩⟩,
        ⟨⟨false,1732066⟩,⟨false,1744710⟩⟩, ⟨⟨true,182395⟩,⟨true,180705⟩⟩,
        ⟨⟨false,19043⟩,⟨false,19295⟩⟩, ⟨⟨true,2078⟩,⟨true,2007⟩⟩,
        ⟨⟨false,194⟩,⟨false,245⟩⟩, ⟨⟨true,52⟩,⟨true,2⟩⟩], [
        ⟨⟨false,1987044592024⟩,⟨false,1987701127755⟩⟩,
        ⟨⟨true,182437765653⟩,⟨true,182261361740⟩⟩,
        ⟨⟨false,17247181779⟩,⟨false,17278757916⟩⟩, ⟨⟨true,1681628934⟩,⟨true,1676768500⟩⟩,
        ⟨⟨false,166786458⟩,⟨false,167480854⟩⟩, ⟨⟨true,17004722⟩,⟨true,16909560⟩⟩,
        ⟨⟨false,1741631⟩,⟨false,1754371⟩⟩, ⟨⟨true,183427⟩,⟨true,181722⟩⟩,
        ⟨⟨false,19154⟩,⟨false,19404⟩⟩, ⟨⟨true,2089⟩,⟨true,2020⟩⟩,
        ⟨⟨false,196⟩,⟨false,246⟩⟩, ⟨⟨true,52⟩,⟨true,2⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,2874053472749⟩,⟨false,2874958348353⟩⟩, [
        ⟨⟨false,2864804636841⟩,⟨false,2865704041338⟩⟩,
        ⟨⟨true,211992258902⟩,⟨true,211752498941⟩⟩,
        ⟨⟨false,18441959543⟩,⟨false,18479613055⟩⟩, ⟨⟨true,1732591453⟩,⟨true,1727278962⟩⟩,
        ⟨⟨false,168777303⟩,⟨false,169502377⟩⟩, ⟨⟨true,17059232⟩,⟨true,16962186⟩⟩,
        ⟨⟨false,1739398⟩,⟨false,1752254⟩⟩, ⟨⟨true,182813⟩,⟨true,181070⟩⟩,
        ⟨⟨false,19044⟩,⟨false,19344⟩⟩, ⟨⟨true,2110⟩,⟨true,1991⟩⟩,
        ⟨⟨false,178⟩,⟨false,277⟩⟩, ⟨⟨true,84⟩,⟨false,14⟩⟩], [
        ⟨⟨false,2874053472749⟩,⟨false,2874958348353⟩⟩,
        ⟨⟨true,212860070086⟩,⟨true,212618882945⟩⟩,
        ⟨⟨false,18526627805⟩,⟨false,18564521851⟩⟩, ⟨⟨true,1741137481⟩,⟨true,1735789208⟩⟩,
        ⟨⟨false,169650106⟩,⟨false,170380207⟩⟩, ⟨⟨true,17150799⟩,⟨true,17053068⟩⟩,
        ⟨⟨false,1748973⟩,⟨false,1761925⟩⟩, ⟨⟨true,183846⟩,⟨true,182087⟩⟩,
        ⟨⟨false,19155⟩,⟨false,19453⟩⟩, ⟨⟨true,2121⟩,⟨true,2004⟩⟩,
        ⟨⟨false,180⟩,⟨false,278⟩⟩, ⟨⟨true,84⟩,⟨false,14⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,3225801762815⟩,⟨false,3226825103035⟩⟩, [
        ⟨⟨false,3216402911178⟩,⟨false,3217420946881⟩⟩,
        ⟨⟨true,203563163634⟩,⟨true,203301043185⟩⟩,
        ⟨⟨false,18741184405⟩,⟨false,18779838395⟩⟩, ⟨⟨true,1720205449⟩,⟨true,1714827222⟩⟩,
        ⟨⟨false,169333935⟩,⟨false,170063835⟩⟩, ⟨⟨true,17032929⟩,⟨true,16935505⟩⟩,
        ⟨⟨false,1740667⟩,⟨false,1753587⟩⟩, ⟨⟨true,182767⟩,⟨true,180976⟩⟩,
        ⟨⟨false,19029⟩,⟨false,19377⟩⟩, ⟨⟨true,2126⟩,⟨true,1959⟩⟩,
        ⟨⟨false,162⟩,⟨false,309⟩⟩, ⟨⟨true,100⟩,⟨false,46⟩⟩], [
        ⟨⟨false,3225801762815⟩,⟨false,3226825103035⟩⟩,
        ⟨⟨true,204424751692⟩,⟨true,204161224826⟩⟩,
        ⟨⟨false,18826132696⟩,⟨false,18865026530⟩⟩, ⟨⟨true,1728738267⟩,⟨true,1723324174⟩⟩,
        ⟨⟨false,170207386⟩,⟨false,170942316⟩⟩, ⟨⟨true,17124464⟩,⟨true,17026354⟩⟩,
        ⟨⟨false,1750243⟩,⟨false,1763261⟩⟩, ⟨⟨true,183800⟩,⟨true,181993⟩⟩,
        ⟨⟨false,19140⟩,⟨false,19486⟩⟩, ⟨⟨true,2137⟩,⟨true,1972⟩⟩,
        ⟨⟨false,164⟩,⟨false,310⟩⟩, ⟨⟨true,100⟩,⟨false,46⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,3349711724510⟩,⟨false,3350801778048⟩⟩, [
        ⟨⟨false,3339869343204⟩,⟨false,3340954479842⟩⟩,
        ⟨⟨true,193319179696⟩,⟨true,193049638096⟩⟩,
        ⟨⟨false,19625448759⟩,⟨false,19665224905⟩⟩, ⟨⟨true,1640897524⟩,⟨true,1635394299⟩⟩,
        ⟨⟨false,176700086⟩,⟨false,177445268⟩⟩, ⟨⟨true,16327335⟩,⟨true,16227738⟩⟩,
        ⟨⟨false,1810068⟩,⟨false,1823316⟩⟩, ⟨⟨true,175801⟩,⟨true,173937⟩⟩,
        ⟨⟨false,19722⟩,⟨false,20119⟩⟩, ⟨⟨true,2074⟩,⟨true,1859⟩⟩,
        ⟨⟨false,149⟩,⟨false,344⟩⟩, ⟨⟨true,116⟩,⟨false,78⟩⟩], [
        ⟨⟨false,3349711724510⟩,⟨false,3350801778048⟩⟩,
        ⟨⟨true,194140991519⟩,⟨true,193870048601⟩⟩,
        ⟨⟨false,19714092914⟩,⟨false,19754108391⟩⟩, ⟨⟨true,1649076110⟩,⟨true,1643537051⟩⟩,
        ⟨⟨false,177608391⟩,⟨false,178358641⟩⟩, ⟨⟨true,16415368⟩,⟨true,16315072⟩⟩,
        ⟨⟨false,1820002⟩,⟨false,1833350⟩⟩, ⟨⟨true,176797⟩,⟨true,174912⟩⟩,
        ⟨⟨false,19838⟩,⟨false,20234⟩⟩, ⟨⟨true,2085⟩,⟨true,1872⟩⟩,
        ⟨⟨false,152⟩,⟨false,346⟩⟩, ⟨⟨true,116⟩,⟨false,78⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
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
        (hz : (⟨⟨false,515396075520⟩,⟨false,523986010112⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 1 bands d0 d1 θ :=
    enclose (p := 1) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,515396075520⟩,⟨false,523986010112⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z57B0
