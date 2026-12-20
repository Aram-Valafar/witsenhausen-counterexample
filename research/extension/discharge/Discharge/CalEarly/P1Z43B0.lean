import Discharge.CalEarly.P1Z43D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z43B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P1Z43D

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

private def midA : Iv := ⟨⟨false,7321396061887⟩,⟨false,7324656685101⟩⟩
private def halfA : Iv := ⟨⟨false,3666704865741⟩,⟨false,3666744083165⟩⟩
private def midB : Iv := ⟨⟨false,14786978063930⟩,⟨false,14790355533418⟩⟩
private def halfB : Iv := ⟨⟨false,3798877136298⟩,⟨false,3798954765156⟩⟩
private def midDiff : Iv := ⟨⟨true,7465698848319⟩,⟨true,7465582002041⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3708371106860⟩,⟨true,3708307186400⟩⟩,
    ⟨⟨false,128644542229⟩,⟨false,128644629845⟩⟩, ⟨⟨false,439703756⟩,⟨false,439887480⟩⟩,
    ⟨⟨true,20203937⟩,⟨true,20201910⟩⟩, ⟨⟨true,487962⟩,⟨true,487786⟩⟩,
    ⟨⟨false,23731⟩,⟨false,23739⟩⟩, ⟨⟨false,533⟩,⟨false,536⟩⟩, ⟨⟨true,15⟩,⟨true,13⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3708307646034⟩,⟨false,3708370702536⟩⟩,
    ⟨⟨false,129424151459⟩,⟨false,129424843669⟩⟩, ⟨⟨false,823196647⟩,⟨false,823355861⟩⟩,
    ⟨⟨true,15669975⟩,⟨true,15668319⟩⟩, ⟨⟨true,776548⟩,⟨true,776440⟩⟩,
    ⟨⟨false,14909⟩,⟨false,14916⟩⟩, ⟨⟨false,818⟩,⟨false,821⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,943034966777⟩,⟨false,943337297691⟩⟩, [
        ⟨⟨false,939176562142⟩,⟨false,939484348415⟩⟩,
        ⟨⟨true,83611919201⟩,⟨true,83521488646⟩⟩, ⟨⟨false,7685542458⟩,⟨false,7701545966⟩⟩,
        ⟨⟨true,731327363⟩,⟨true,728939274⟩⟩, ⟨⟨false,70960230⟩,⟨false,71290502⟩⟩,
        ⟨⟨true,7104938⟩,⟨true,7061013⟩⟩, ⟨⟨false,715550⟩,⟨false,721287⟩⟩,
        ⟨⟨true,74368⟩,⟨true,73601⟩⟩, ⟨⟨false,7652⟩,⟨false,7777⟩⟩, ⟨⟨true,837⟩,⟨true,787⟩⟩,
        ⟨⟨false,64⟩,⟨false,113⟩⟩, ⟨⟨true,38⟩,⟨false,11⟩⟩], [
        ⟨⟨false,943034966777⟩,⟨false,943337297691⟩⟩,
        ⟨⟨true,83978004804⟩,⟨true,83887309752⟩⟩, ⟨⟨false,7721157891⟩,⟨false,7737235757⟩⟩,
        ⟨⟨true,734884517⟩,⟨true,732483618⟩⟩, ⟨⟨false,71319450⟩,⟨false,71651629⟩⟩,
        ⟨⟨true,7142169⟩,⟨true,7097971⟩⟩, ⟨⟨false,719401⟩,⟨false,725175⟩⟩,
        ⟨⟨true,74779⟩,⟨true,74008⟩⟩, ⟨⟨false,7697⟩,⟨false,7820⟩⟩, ⟨⟨true,841⟩,⟨true,790⟩⟩,
        ⟨⟨false,64⟩,⟨false,114⟩⟩, ⟨⟨true,38⟩,⟨false,11⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1621106247409⟩,⟨false,1621490796407⟩⟩, [
        ⟨⟨false,1616818214524⟩,⟨false,1617208499660⟩⟩,
        ⟨⟨true,104936501910⟩,⟨true,104793382931⟩⟩, ⟨⟨false,8541671273⟩,⟨false,8562456576⟩⟩,
        ⟨⟨true,769940698⟩,⟨true,767205365⟩⟩, ⟨⟨false,72772073⟩,⟨false,73126646⟩⟩,
        ⟨⟨true,7195601⟩,⟨true,7149979⟩⟩, ⟨⟨false,720013⟩,⟨false,725902⟩⟩,
        ⟨⟨true,74629⟩,⟨true,73813⟩⟩, ⟨⟨false,7645⟩,⟨false,7818⟩⟩, ⟨⟨true,869⟩,⟨true,771⟩⟩,
        ⟨⟨false,48⟩,⟨false,145⟩⟩, ⟨⟨true,70⟩,⟨false,27⟩⟩], [
        ⟨⟨false,1621106247409⟩,⟨false,1621490796407⟩⟩,
        ⟨⟨true,105321850026⟩,⟨true,105178403619⟩⟩, ⟨⟨false,8578195868⟩,⟨false,8599062327⟩⟩,
        ⟨⟨true,773543065⟩,⟨true,770794371⟩⟩, ⟨⟨false,73133543⟩,⟨false,73490064⟩⟩,
        ⟨⟨true,7232949⟩,⟨true,7187053⟩⟩, ⟨⟨false,723869⟩,⟨false,729796⟩⟩,
        ⟨⟨true,75040⟩,⟨true,74221⟩⟩, ⟨⟨false,7690⟩,⟨false,7861⟩⟩, ⟨⟨true,873⟩,⟨true,774⟩⟩,
        ⟨⟨false,48⟩,⟨false,146⟩⟩, ⟨⟨true,70⟩,⟨false,27⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2057739984031⟩,⟨false,2058185282638⟩⟩, [
        ⟨⟨false,2053236589905⟩,⟨false,2053688024133⟩⟩,
        ⟨⟨true,93374171210⟩,⟨true,93196169273⟩⟩, ⟨⟨false,8970774098⟩,⟨false,8993581153⟩⟩,
        ⟨⟨true,751716605⟩,⟨true,748839729⟩⟩, ⟨⟨false,73604513⟩,⟨false,73968838⟩⟩,
        ⟨⟨true,7155834⟩,⟨true,7109513⟩⟩, ⟨⟨false,721956⟩,⟨false,727927⟩⟩,
        ⟨⟨true,74550⟩,⟨true,73685⟩⟩, ⟨⟨false,7632⟩,⟨false,7853⟩⟩, ⟨⟨true,885⟩,⟨true,739⟩⟩,
        ⟨⟨false,32⟩,⟨false,177⟩⟩, ⟨⟨true,86⟩,⟨false,59⟩⟩], [
        ⟨⟨false,2057739984031⟩,⟨false,2058185282638⟩⟩,
        ⟨⟨true,93750346581⟩,⟨true,93572057853⟩⟩, ⟨⟨false,9007716609⟩,⟨false,9030606793⟩⟩,
        ⟨⟨true,755298989⟩,⟨true,752408578⟩⟩, ⟨⟨false,73966968⟩,⟨false,74333253⟩⟩,
        ⟨⟨true,7193130⟩,⟨true,7146538⟩⟩, ⟨⟨false,725814⟩,⟨false,731824⟩⟩,
        ⟨⟨true,74961⟩,⟨true,74093⟩⟩, ⟨⟨false,7677⟩,⟨false,7896⟩⟩, ⟨⟨true,889⟩,⟨true,742⟩⟩,
        ⟨⟨false,32⟩,⟨false,178⟩⟩, ⟨⟨true,86⟩,⟨false,59⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2309536428378⟩,⟨false,2310078120544⟩⟩, [
        ⟨⟨false,2304091481197⟩,⟨false,2304640412885⟩⟩,
        ⟨⟨true,72094596236⟩,⟨true,71891043703⟩⟩, ⟨⟨false,10847002717⟩,⟨false,10873241561⟩⟩,
        ⟨⟨true,580254443⟩,⟨true,576945613⟩⟩, ⟨⟨false,89781015⟩,⟨false,90204781⟩⟩,
        ⟨⟨true,5586786⟩,⟨true,5532518⟩⟩, ⟨⟨false,877752⟩,⟨false,884784⟩⟩,
        ⟨⟨true,58785⟩,⟨true,57758⟩⟩, ⟨⟨false,9237⟩,⟨false,9513⟩⟩, ⟨⟨true,739⟩,⟨true,545⟩⟩,
        ⟨⟨false,28⟩,⟨false,222⟩⟩, ⟨⟨true,102⟩,⟨false,91⟩⟩], [
        ⟨⟨false,2309536428378⟩,⟨false,2310078120544⟩⟩,
        ⟨⟨true,72384713172⟩,⟨true,72180918771⟩⟩, ⟨⟨false,10892069610⟩,⟨false,10918388175⟩⟩,
        ⟨⟨true,583048925⟩,⟨true,579725374⟩⟩, ⟨⟨false,90221700⟩,⟨false,90647701⟩⟩,
        ⟨⟨true,5616158⟩,⟨true,5561580⟩⟩, ⟨⟨false,882425⟩,⟨false,889504⟩⟩,
        ⟨⟨true,59113⟩,⟨true,58080⟩⟩, ⟨⟨false,9291⟩,⟨false,9566⟩⟩, ⟨⟨true,743⟩,⟨true,547⟩⟩,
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
    ⟨true, ⟨⟨false,1972976297233⟩,⟨false,1973979725871⟩⟩, [
        ⟨⟨false,1964428904834⟩,⟨false,1965431629454⟩⟩,
        ⟨⟨true,180345153269⟩,⟨true,180081390069⟩⟩,
        ⟨⟨false,17031809756⟩,⟨false,17076526850⟩⟩, ⟨⟨true,1661624652⟩,⟨true,1655042612⟩⟩,
        ⟨⟨false,164556352⟩,⟨false,165463901⟩⟩, ⟨⟨true,16798163⟩,⟨true,16677316⟩⟩,
        ⟨⟨false,1717155⟩,⟨false,1732944⟩⟩, ⟨⟨true,181182⟩,⟨true,179116⟩⟩,
        ⟨⟨false,18873⟩,⟨false,19169⟩⟩, ⟨⟨true,2065⟩,⟨true,1988⟩⟩,
        ⟨⟨false,194⟩,⟨false,244⟩⟩, ⟨⟨true,52⟩,⟨true,2⟩⟩], [
        ⟨⟨false,1972976297233⟩,⟨false,1973979725871⟩⟩,
        ⟨⟨true,181177008320⟩,⟨true,180912059605⟩⟩,
        ⟨⟨false,17114409614⟩,⟨false,17159369022⟩⟩, ⟨⟨true,1670035362⟩,⟨true,1663414740⟩⟩,
        ⟨⟨false,165418474⟩,⟨false,166331592⟩⟩, ⟨⟨true,16888872⟩,⟨true,16767261⟩⟩,
        ⟨⟨false,1726639⟩,⟨false,1742531⟩⟩, ⟨⟨true,182205⟩,⟨true,180123⟩⟩,
        ⟨⟨false,18981⟩,⟨false,19279⟩⟩, ⟨⟨true,2077⟩,⟨true,2000⟩⟩,
        ⟨⟨false,194⟩,⟨false,245⟩⟩, ⟨⟨true,52⟩,⟨true,2⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,2857661726722⟩,⟨false,2858968889960⟩⟩, [
        ⟨⟨false,2848475561295⟩,⟨false,2849781707271⟩⟩,
        ⟨⟨true,210661784228⟩,⟨true,210305935906⟩⟩,
        ⟨⟨false,18304889104⟩,⟨false,18357731846⟩⟩, ⟨⟨true,1720927077⟩,⟨true,1713744842⟩⟩,
        ⟨⟨false,167403601⟩,⟨false,168353687⟩⟩, ⟨⟨true,16943788⟩,⟨true,16819966⟩⟩,
        ⟨⟨false,1724450⟩,⟨false,1740478⟩⟩, ⟨⟨true,181599⟩,⟨true,179479⟩⟩,
        ⟨⟨false,18874⟩,⟨false,19218⟩⟩, ⟨⟨true,2097⟩,⟨true,1972⟩⟩,
        ⟨⟨false,178⟩,⟨false,276⟩⟩, ⟨⟨true,84⟩,⟨false,14⟩⟩], [
        ⟨⟨false,2857661726722⟩,⟨false,2858968889960⟩⟩,
        ⟨⟨true,211523222281⟩,⟨true,211166060700⟩⟩,
        ⟨⟨false,18388917873⟩,⟨false,18442015468⟩⟩, ⟨⟨true,1729410403⟩,⟨true,1722188586⟩⟩,
        ⟨⟨false,168269396⟩,⟨false,169225126⟩⟩, ⟨⟨true,17034695⟩,⟨true,16910099⟩⟩,
        ⟨⟨false,1733945⟩,⟨false,1750074⟩⟩, ⟨⟨true,182623⟩,⟨true,180486⟩⟩,
        ⟨⟨false,18982⟩,⟨false,19328⟩⟩, ⟨⟨true,2109⟩,⟨true,1984⟩⟩,
        ⟨⟨false,178⟩,⟨false,277⟩⟩, ⟨⟨true,84⟩,⟨false,14⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,3210081097157⟩,⟨false,3211523098504⟩⟩, [
        ⟨⟨false,3200744441515⟩,⟨false,3202185821674⟩⟩,
        ⟨⟨true,202219221480⟩,⟨true,201830306409⟩⟩,
        ⟨⟨false,18604577152⟩,⟨false,18658932433⟩⟩, ⟨⟨true,1708525304⟩,⟨true,1701250061⟩⟩,
        ⟨⟨false,167960733⟩,⟨false,168917146⟩⟩, ⟨⟨true,16917473⟩,⟨true,16793190⟩⟩,
        ⟨⟨false,1725720⟩,⟨false,1741815⟩⟩, ⟨⟨true,181553⟩,⟨true,179385⟩⟩,
        ⟨⟨false,18859⟩,⟨false,19251⟩⟩, ⟨⟨true,2113⟩,⟨true,1940⟩⟩,
        ⟨⟨false,162⟩,⟨false,308⟩⟩, ⟨⟨true,100⟩,⟨false,46⟩⟩], [
        ⟨⟨false,3210081097157⟩,⟨false,3211523098504⟩⟩,
        ⟨⟨true,203074419781⟩,⟨true,202684216065⟩⟩,
        ⟨⟨false,18688886565⟩,⟨false,18743496028⟩⟩, ⟨⟨true,1716995398⟩,⟨true,1709680475⟩⟩,
        ⟨⟨false,168827175⟩,⟨false,169789242⟩⟩, ⟨⟨true,17008347⟩,⟨true,16883288⟩⟩,
        ⟨⟨false,1735216⟩,⟨false,1751414⟩⟩, ⟨⟨true,182577⟩,⟨true,180392⟩⟩,
        ⟨⟨false,18967⟩,⟨false,19361⟩⟩, ⟨⟨true,2125⟩,⟨true,1952⟩⟩,
        ⟨⟨false,162⟩,⟨false,309⟩⟩, ⟨⟨true,100⟩,⟨false,46⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,3334794521829⟩,⟨false,3336323879555⟩⟩, [
        ⟨⟨false,3325011325349⟩,⟨false,3326540668649⟩⟩,
        ⟨⟨true,191910812902⟩,⟨true,191509045999⟩⟩,
        ⟨⟨false,19494252169⟩,⟨false,19550490941⟩⟩, ⟨⟨true,1628745118⟩,⟨true,1621252282⟩⟩,
        ⟨⟨false,175369483⟩,⟨false,176351930⟩⟩, ⟨⟨true,16207933⟩,⟨true,16080248⟩⟩,
        ⟨⟨false,1795495⟩,⟨false,1812055⟩⟩, ⟨⟨true,174551⟩,⟨true,172293⟩⟩,
        ⟨⟨false,19556⟩,⟨false,20000⟩⟩, ⟨⟨true,2061⟩,⟨true,1840⟩⟩,
        ⟨⟨false,149⟩,⟨false,344⟩⟩, ⟨⟨true,116⟩,⟨false,78⟩⟩], [
        ⟨⟨false,3334794521829⟩,⟨false,3336323879555⟩⟩,
        ⟨⟨true,192725972588⟩,⟨true,192322927236⟩⟩,
        ⟨⟨false,19582281135⟩,⟨false,19638774274⟩⟩, ⟨⟨true,1636858781⟩,⟨true,1629326120⟩⟩,
        ⟨⟨false,176270983⟩,⟨false,177259156⟩⟩, ⟨⟨true,16295280⟩,⟨true,16166805⟩⟩,
        ⟨⟨false,1805353⟩,⟨false,1822019⟩⟩, ⟨⟨true,175536⟩,⟨true,173261⟩⟩,
        ⟨⟨false,19668⟩,⟨false,20113⟩⟩, ⟨⟨true,2073⟩,⟨true,1851⟩⟩,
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
        (hz : (⟨⟨false,171798691840⟩,⟨false,188978561024⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 1 bands d0 d1 θ :=
    enclose (p := 1) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,171798691840⟩,⟨false,188978561024⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z43B0
