import Discharge.CalEarly.P1Z44D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z44B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P1Z44D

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

private def midA : Iv := ⟨⟨false,7331178035340⟩,⟨false,7334438762435⟩⟩
private def halfA : Iv := ⟨⟨false,3666822570306⟩,⟨false,3666861840091⟩⟩
private def midB : Iv := ⟨⟨false,14797110676763⟩,⟨false,14800488351178⟩⟩
private def halfB : Iv := ⟨⟨false,3799110071113⟩,⟨false,3799187748657⟩⟩
private def midDiff : Iv := ⟨⟨true,7466049588745⟩,⟨true,7465932641420⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3708560547358⟩,⟨true,3708496400742⟩⟩,
    ⟨⟨false,128644805144⟩,⟨false,128644893190⟩⟩, ⟨⟨false,440254060⟩,⟨false,440437820⟩⟩,
    ⟨⟨true,20197872⟩,⟨true,20195844⟩⟩, ⟨⟨true,488472⟩,⟨true,488296⟩⟩,
    ⟨⟨false,23717⟩,⟨false,23726⟩⟩, ⟨⟨false,534⟩,⟨false,537⟩⟩, ⟨⟨true,15⟩,⟨true,13⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3708496920570⟩,⟨false,3708560082841⟩⟩,
    ⟨⟨false,129426228992⟩,⟨false,129426922319⟩⟩, ⟨⟨false,823673791⟩,⟨false,823833025⟩⟩,
    ⟨⟨true,15665066⟩,⟨true,15663409⟩⟩, ⟨⟨true,776857⟩,⟨true,776749⟩⟩,
    ⟨⟨false,14901⟩,⟨false,14908⟩⟩, ⟨⟨false,818⟩,⟨false,822⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,943900024537⟩,⟨false,944202581044⟩⟩, [
        ⟨⟨false,940033027527⟩,⟨false,940341065928⟩⟩,
        ⟨⟨true,83744989431⟩,⟨true,83654230414⟩⟩, ⟨⟨false,7702607842⟩,⟨false,7718676452⟩⟩,
        ⟨⟨true,733389024⟩,⟨true,730990440⟩⟩, ⟨⟨false,71199979⟩,⟨false,71531816⟩⟩,
        ⟨⟨true,7132862⟩,⟨true,7088712⟩⟩, ⟨⟨false,718735⟩,⟨false,724504⟩⟩,
        ⟨⟨true,74740⟩,⟨true,73969⟩⟩, ⟨⟨false,7693⟩,⟨false,7822⟩⟩, ⟨⟨true,844⟩,⟨true,789⟩⟩,
        ⟨⟨false,64⟩,⟨false,113⟩⟩, ⟨⟨true,39⟩,⟨false,10⟩⟩], [
        ⟨⟨false,943900024537⟩,⟨false,944202581044⟩⟩,
        ⟨⟨true,84112106730⟩,⟨true,84021083205⟩⟩, ⟨⟨false,7738343831⟩,⟨false,7754487022⟩⟩,
        ⟨⟨true,736960155⟩,⟨true,734548709⟩⟩, ⟨⟨false,71560805⟩,⟨false,71894550⟩⟩,
        ⟨⟨true,7170271⟩,⟨true,7125856⟩⟩, ⟨⟨false,722606⟩,⟨false,728414⟩⟩,
        ⟨⟨true,75151⟩,⟨true,74375⟩⟩, ⟨⟨false,7736⟩,⟨false,7865⟩⟩, ⟨⟨true,852⟩,⟨true,794⟩⟩,
        ⟨⟨false,64⟩,⟨false,115⟩⟩, ⟨⟨true,39⟩,⟨false,10⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1622189638162⟩,⟨false,1622574558062⟩⟩, [
        ⟨⟨false,1617891585235⟩,⟨false,1618282260525⟩⟩,
        ⟨⟨true,105117658552⟩,⟨true,104974030071⟩⟩, ⟨⟨false,8561587875⟩,⟨false,8582456229⟩⟩,
        ⟨⟨true,772171034⟩,⟨true,769423617⟩⟩, ⟨⟨false,73021585⟩,⟨false,73377857⟩⟩,
        ⟨⟨true,7224105⟩,⟨true,7178250⟩⟩, ⟨⟨false,723232⟩,⟨false,729153⟩⟩,
        ⟨⟨true,75003⟩,⟨true,74182⟩⟩, ⟨⟨false,7686⟩,⟨false,7863⟩⟩, ⟨⟨true,876⟩,⟨true,773⟩⟩,
        ⟨⟨false,48⟩,⟨false,145⟩⟩, ⟨⟨true,71⟩,⟨false,26⟩⟩], [
        ⟨⟨false,1622189638162⟩,⟨false,1622574558062⟩⟩,
        ⟨⟨true,105504122425⟩,⟨true,105360166402⟩⟩, ⟨⟨false,8598237935⟩,⟨false,8619187687⟩⟩,
        ⟨⟨true,775787667⟩,⟨true,773026833⟩⟩, ⟨⟨false,73384678⟩,⟨false,73742899⟩⟩,
        ⟨⟨true,7261636⟩,⟨true,7215509⟩⟩, ⟨⟨false,727110⟩,⟨false,733068⟩⟩,
        ⟨⟨true,75414⟩,⟨true,74588⟩⟩, ⟨⟨false,7729⟩,⟨false,7906⟩⟩, ⟨⟨true,884⟩,⟨true,778⟩⟩,
        ⟨⟨false,48⟩,⟨false,147⟩⟩, ⟨⟨true,71⟩,⟨false,26⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2058701157982⟩,⟨false,2059146897927⟩⟩, [
        ⟨⟨false,2054188506816⟩,⟨false,2054640402228⟩⟩,
        ⟨⟨true,93585072495⟩,⟨true,93406474011⟩⟩, ⟨⟨false,8989164530⟩,⟨false,9012056114⟩⟩,
        ⟨⟨true,754029857⟩,⟨true,751141060⟩⟩, ⟨⟨false,73849412⟩,⟨false,74215408⟩⟩,
        ⟨⟨true,7184597⟩,⟨true,7138048⟩⟩, ⟨⟨false,725160⟩,⟨false,731163⟩⟩,
        ⟨⟨true,74925⟩,⟨true,74055⟩⟩, ⟨⟨false,7673⟩,⟨false,7898⟩⟩, ⟨⟨true,892⟩,⟨true,741⟩⟩,
        ⟨⟨false,32⟩,⟨false,177⟩⟩, ⟨⟨true,87⟩,⟨false,58⟩⟩], [
        ⟨⟨false,2058701157982⟩,⟨false,2059146897927⟩⟩,
        ⟨⟨true,93962405187⟩,⟨true,93783519732⟩⟩, ⟨⟨false,9026230195⟩,⟨false,9049205149⟩⟩,
        ⟨⟨true,757626638⟩,⟨true,754724252⟩⟩, ⟨⟨false,74213484⟩,⟨false,74581445⟩⟩,
        ⟨⟨true,7222080⟩,⟨true,7175257⟩⟩, ⟨⟨false,729041⟩,⟨false,735081⟩⟩,
        ⟨⟨true,75336⟩,⟨true,74461⟩⟩, ⟨⟨false,7716⟩,⟨false,7941⟩⟩, ⟨⟨true,900⟩,⟨true,746⟩⟩,
        ⟨⟨false,32⟩,⟨false,179⟩⟩, ⟨⟨true,87⟩,⟨false,58⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2310273879856⟩,⟨false,2310815997437⟩⟩, [
        ⟨⟨false,2304821789459⟩,⟨false,2305371169351⟩⟩,
        ⟨⟨true,72339391394⟩,⟨true,72135214310⟩⟩, ⟨⟨false,10861174768⟩,⟨false,10887501527⟩⟩,
        ⟨⟨true,583057554⟩,⟨true,579736598⟩⟩, ⟨⟨false,89970459⟩,⟨false,90395874⟩⟩,
        ⟨⟨true,5621780⟩,⟨true,5567293⟩⟩, ⟨⟨false,880256⟩,⟨false,887320⟩⟩,
        ⟨⟨true,59240⟩,⟨true,58207⟩⟩, ⟨⟨false,9270⟩,⟨false,9550⟩⟩, ⟨⟨true,747⟩,⟨true,547⟩⟩,
        ⟨⟨false,28⟩,⟨false,222⟩⟩, ⟨⟨true,103⟩,⟨false,90⟩⟩], [
        ⟨⟨false,2310273879856⟩,⟨false,2310815997437⟩⟩,
        ⟨⟨true,72630911256⟩,⟨true,72426492234⟩⟩, ⟨⟨false,10906336991⟩,⟨false,10932743722⟩⟩,
        ⟨⟨true,585869562⟩,⟨true,582533830⟩⟩, ⟨⟨false,90412410⟩,⟨false,90840067⟩⟩,
        ⟨⟨true,5651379⟩,⟨true,5596576⟩⟩, ⟨⟨false,884948⟩,⟨false,892054⟩⟩,
        ⟨⟨true,59566⟩,⟨true,58528⟩⟩, ⟨⟨false,9322⟩,⟨false,9603⟩⟩, ⟨⟨true,754⟩,⟨true,552⟩⟩,
        ⟨⟨false,28⟩,⟨false,224⟩⟩, ⟨⟨true,103⟩,⟨false,90⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
    ⟨true, ⟨⟨false,1975078240356⟩,⟨false,1976083574573⟩⟩, [
        ⟨⟨false,1966531289061⟩,⟨false,1967535930207⟩⟩,
        ⟨⟨true,180434270354⟩,⟨true,180169956601⟩⟩,
        ⟨⟨false,17030924627⟩,⟨false,17075714008⟩⟩, ⟨⟨true,1660687492⟩,⟨true,1654098367⟩⟩,
        ⟨⟨false,164379960⟩,⟨false,165287993⟩⟩, ⟨⟨true,16772109⟩,⟨true,16651258⟩⟩,
        ⟨⟨false,1713640⟩,⟨false,1729422⟩⟩, ⟨⟨true,180725⟩,⟨true,178665⟩⟩,
        ⟨⟨false,18814⟩,⟨false,19111⟩⟩, ⟨⟨true,2058⟩,⟨true,1982⟩⟩,
        ⟨⟨false,192⟩,⟨false,243⟩⟩, ⟨⟨true,52⟩,⟨true,2⟩⟩], [
        ⟨⟨false,1975078240356⟩,⟨false,1976083574573⟩⟩,
        ⟨⟨true,181265651847⟩,⟨true,181000152457⟩⟩,
        ⟨⟨false,17113435958⟩,⟨false,17158467671⟩⟩, ⟨⟨true,1669085110⟩,⟨true,1662457420⟩⟩,
        ⟨⟨false,165240318⟩,⟨false,166153916⟩⟩, ⟨⟨true,16862591⟩,⟨true,16740973⟩⟩,
        ⟨⟨false,1723098⟩,⟨false,1738980⟩⟩, ⟨⟨true,181746⟩,⟨true,179671⟩⟩,
        ⟨⟨false,18924⟩,⟨false,19222⟩⟩, ⟨⟨true,2069⟩,⟨true,1995⟩⟩,
        ⟨⟨false,194⟩,⟨false,244⟩⟩, ⟨⟨true,52⟩,⟨true,2⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,2860111453768⟩,⟨false,2861421027618⟩⟩, [
        ⟨⟨false,2850927095128⟩,⟨false,2852235663814⟩⟩,
        ⟨⟨true,210715785300⟩,⟨true,210359242510⟩⟩,
        ⟨⟨false,18301273512⟩,⟨false,18354190220⟩⟩, ⟨⟨true,1719807150⟩,⟨true,1712618379⟩⟩,
        ⟨⟨false,167215643⟩,⟨false,168166132⟩⟩, ⟨⟨true,16917010⟩,⟨true,16793191⟩⟩,
        ⟨⟨false,1720892⟩,⟨false,1736910⟩⟩, ⟨⟨true,181140⟩,⟨true,179026⟩⟩,
        ⟨⟨false,18815⟩,⟨false,19160⟩⟩, ⟨⟨true,2090⟩,⟨true,1966⟩⟩,
        ⟨⟨false,176⟩,⟨false,275⟩⟩, ⟨⟨true,84⟩,⟨false,14⟩⟩], [
        ⟨⟨false,2860111453768⟩,⟨false,2861421027618⟩⟩,
        ⟨⟨true,211576658361⟩,⟨true,211218802388⟩⟩,
        ⟨⟨false,18385207959⟩,⟨false,18438379513⟩⟩, ⟨⟨true,1728277025⟩,⟨true,1721048688⟩⟩,
        ⟨⟨false,168079649⟩,⟨false,169035783⟩⟩, ⟨⟨true,17007688⟩,⟨true,16883095⟩⟩,
        ⟨⟨false,1730360⟩,⟨false,1746479⟩⟩, ⟨⟨true,182162⟩,⟨true,180032⟩⟩,
        ⟨⟨false,18925⟩,⟨false,19271⟩⟩, ⟨⟨true,2101⟩,⟨true,1979⟩⟩,
        ⟨⟨false,178⟩,⟨false,276⟩⟩, ⟨⟨true,84⟩,⟨false,14⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,3212427523334⟩,⟨false,3213872060857⟩⟩, [
        ⟨⟨false,3203092260294⟩,⟨false,3204536191272⟩⟩,
        ⟨⟨true,202256659731⟩,⟨true,201867022014⟩⟩,
        ⟨⟨false,18601785147⟩,⟨false,18656217600⟩⟩, ⟨⟨true,1707360170⟩,⟨true,1700078120⟩⟩,
        ⟨⟨false,167775327⟩,⟨false,168732167⟩⟩, ⟨⟨true,16890547⟩,⟨true,16766268⟩⟩,
        ⟨⟨false,1722171⟩,⟨false,1738257⟩⟩, ⟨⟨true,181094⟩,⟨true,178932⟩⟩,
        ⟨⟨false,18800⟩,⟨false,19193⟩⟩, ⟨⟨true,2106⟩,⟨true,1934⟩⟩,
        ⟨⟨false,160⟩,⟨false,307⟩⟩, ⟨⟨true,100⟩,⟨false,46⟩⟩], [
        ⟨⟨false,3212427523334⟩,⟨false,3213872060857⟩⟩,
        ⟨⟨true,203111270331⟩,⟨true,202720344090⟩⟩,
        ⟨⟨false,18686001523⟩,⟨false,18740688149⟩⟩, ⟨⟨true,1715816737⟩,⟨true,1708495027⟩⟩,
        ⟨⟨false,168639984⟩,⟨false,169602477⟩⟩, ⟨⟨true,16981193⟩,⟨true,16856138⟩⟩,
        ⟨⟨false,1731640⟩,⟨false,1747828⟩⟩, ⟨⟨true,182116⟩,⟨true,179938⟩⟩,
        ⟨⟨false,18910⟩,⟨false,19304⟩⟩, ⟨⟨true,2117⟩,⟨true,1947⟩⟩,
        ⟨⟨false,162⟩,⟨false,308⟩⟩, ⟨⟨true,100⟩,⟨false,46⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,3337017063149⟩,⟨false,3338548943982⟩⟩, [
        ⟨⟨false,3327235131346⟩,⟨false,3328767013145⟩⟩,
        ⟨⟨true,191951662814⟩,⟨true,191549173840⟩⟩,
        ⟨⟨false,19491711757⟩,⟨false,19548029547⟩⟩, ⟨⟨true,1627512014⟩,⟨true,1620011991⟩⟩,
        ⟨⟨false,175194359⟩,⟨false,176177280⟩⟩, ⟨⟨true,16179660⟩,⟨true,16051971⟩⟩,
        ⟨⟨false,1792113⟩,⟨false,1808668⟩⟩, ⟨⟨true,174070⟩,⟨true,171816⟩⟩,
        ⟨⟨false,19500⟩,⟨false,19943⟩⟩, ⟨⟨true,2054⟩,⟨true,1834⟩⟩,
        ⟨⟨false,148⟩,⟨false,343⟩⟩, ⟨⟨true,116⟩,⟨false,78⟩⟩], [
        ⟨⟨false,3337017063149⟩,⟨false,3338548943982⟩⟩,
        ⟨⟨true,192766200545⟩,⟨true,192362433250⟩⟩,
        ⟨⟨false,19579652859⟩,⟨false,19636225010⟩⟩, ⟨⟨true,1635611473⟩,⟨true,1628071646⟩⟩,
        ⟨⟨false,176094156⟩,⟨false,177082806⟩⟩, ⟨⟨true,16266768⟩,⟨true,16138288⟩⟩,
        ⟨⟨false,1801941⟩,⟨false,1818604⟩⟩, ⟨⟨true,175054⟩,⟨true,172788⟩⟩,
        ⟨⟨false,19613⟩,⟨false,20061⟩⟩, ⟨⟨true,2065⟩,⟨true,1846⟩⟩,
        ⟨⟨false,150⟩,⟨false,344⟩⟩, ⟨⟨true,116⟩,⟨false,78⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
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
        (hz : (⟨⟨false,223338299392⟩,⟨false,240518168576⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 1 bands d0 d1 θ :=
    enclose (p := 1) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,223338299392⟩,⟨false,240518168576⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z44B1
