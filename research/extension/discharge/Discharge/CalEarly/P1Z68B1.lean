import Discharge.CalEarly.P1Z68D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z68B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P1Z68D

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

private def midA : Iv := ⟨⟨false,7424122323963⟩,⟨false,7425753176631⟩⟩
private def halfA : Iv := ⟨⟨false,3667948595912⟩,⟨false,3667968477354⟩⟩
private def midB : Iv := ⟨⟨false,14893401139323⟩,⟨false,14895090941538⟩⟩
private def halfB : Iv := ⟨⟨false,3801330219444⟩,⟨false,3801369287558⟩⟩
private def midDiff : Iv := ⟨⟨true,7469337764910⟩,⟨true,7469278815357⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3710335419476⟩,⟨true,3710302014160⟩⟩,
    ⟨⟨false,128647368119⟩,⟨false,128647414178⟩⟩, ⟨⟨false,445476664⟩,⟨false,445568722⟩⟩,
    ⟨⟨true,20140094⟩,⟨true,20139071⟩⟩, ⟨⟨true,493219⟩,⟨true,493128⟩⟩,
    ⟨⟨false,23590⟩,⟨false,23597⟩⟩, ⟨⟨false,538⟩,⟨false,542⟩⟩, ⟨⟨true,15⟩,⟨true,13⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3710302817631⟩,⟨false,3710334629836⟩⟩,
    ⟨⟨false,129446133228⟩,⟨false,129446485161⟩⟩, ⟨⟨false,828203825⟩,⟨false,828283541⟩⟩,
    ⟨⟨true,15618680⟩,⟨true,15617840⟩⟩, ⟨⟨true,779738⟩,⟨true,779682⟩⟩,
    ⟨⟨false,14824⟩,⟨false,14829⟩⟩, ⟨⟨false,822⟩,⟨false,826⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,952164782292⟩,⟨false,952322398737⟩⟩, [
        ⟨⟨false,948264024082⟩,⟨false,948425415997⟩⟩,
        ⟨⟨true,84464305720⟩,⟨true,84412730799⟩⟩, ⟨⟨false,7774596387⟩,⟨false,7784817024⟩⟩,
        ⟨⟨true,739643163⟩,⟨true,737998546⟩⟩, ⟨⟨false,71897051⟩,⟨false,72137060⟩⟩,
        ⟨⟨true,7192553⟩,⟨true,7159301⟩⟩, ⟨⟨false,725994⟩,⟨false,730482⟩⟩,
        ⟨⟨true,75345⟩,⟨true,74723⟩⟩, ⟨⟨false,7774⟩,⟨false,7885⟩⟩, ⟨⟨true,853⟩,⟨true,798⟩⟩,
        ⟨⟨false,64⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,10⟩⟩], [
        ⟨⟨false,952164782292⟩,⟨false,952322398737⟩⟩,
        ⟨⟨true,84834772655⟩,⟨true,84782881714⟩⟩, ⟨⟨false,7810661437⟩,⟨false,7820951396⟩⟩,
        ⟨⟨true,743246207⟩,⟨true,741590221⟩⟩, ⟨⟨false,72261317⟩,⟨false,72502992⟩⟩,
        ⟨⟨true,7230290⟩,⟨true,7196806⟩⟩, ⟨⟨false,729902⟩,⟨false,734422⟩⟩,
        ⟨⟨true,75761⟩,⟨true,75137⟩⟩, ⟨⟨false,7820⟩,⟨false,7930⟩⟩, ⟨⟨true,858⟩,⟨true,806⟩⟩,
        ⟨⟨false,65⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,10⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1632534483025⟩,⟨false,1632739090342⟩⟩, [
        ⟨⟨false,1628201347664⟩,⟨false,1628409331109⟩⟩,
        ⟨⟨true,105903602676⟩,⟨true,105819389066⟩⟩, ⟨⟨false,8637510520⟩,⟨false,8651289432⟩⟩,
        ⟨⟨true,778539666⟩,⟨true,776620260⟩⟩, ⟨⟨false,73728025⟩,⟨false,73988093⟩⟩,
        ⟨⟨true,7284015⟩,⟨true,7249317⟩⟩, ⟨⟨false,730517⟩,⟨false,735140⟩⟩,
        ⟨⟨true,75609⟩,⟨true,74937⟩⟩, ⟨⟨false,7767⟩,⟨false,7926⟩⟩, ⟨⟨true,885⟩,⟨true,782⟩⟩,
        ⟨⟨false,48⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,26⟩⟩], [
        ⟨⟨false,1632534483025⟩,⟨false,1632739090342⟩⟩,
        ⟨⟨true,106293497552⟩,⟨true,106208893818⟩⟩, ⟨⟨false,8674493251⟩,⟨false,8688348273⟩⟩,
        ⟨⟨true,782188373⟩,⟨true,780257069⟩⟩, ⟨⟨false,74094571⟩,⟨false,74356337⟩⟩,
        ⟨⟨true,7321873⟩,⟨true,7286935⟩⟩, ⟨⟨false,734431⟩,⟨false,739086⟩⟩,
        ⟨⟨true,76025⟩,⟨true,75352⟩⟩, ⟨⟨false,7813⟩,⟨false,7971⟩⟩, ⟨⟨true,890⟩,⟨true,790⟩⟩,
        ⟨⟨false,49⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,26⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2067906834875⟩,⟨false,2068152610217⟩⟩, [
        ⟨⟨false,2063360024281⟩,⟨false,2063609269617⟩⟩,
        ⟨⟨true,94402276452⟩,⟨true,94296072292⟩⟩, ⟨⟨false,9063891763⟩,⟨false,9079006510⟩⟩,
        ⟨⟨true,760446722⟩,⟨true,758424039⟩⟩, ⟨⟨false,74553857⟩,⟨false,74821498⟩⟩,
        ⟨⟨true,7244589⟩,⟨true,7209321⟩⟩, ⟨⟨false,732442⟩,⟨false,737140⟩⟩,
        ⟨⟨true,75531⟩,⟨true,74811⟩⟩, ⟨⟨false,7754⟩,⟨false,7961⟩⟩, ⟨⟨true,901⟩,⟨true,750⟩⟩,
        ⟨⟨false,32⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,58⟩⟩], [
        ⟨⟨false,2067906834875⟩,⟨false,2068152610217⟩⟩,
        ⟨⟨true,94783076542⟩,⟨true,94676517327⟩⟩, ⟨⟨false,9101288588⟩,⟨false,9116481367⟩⟩,
        ⟨⟨true,764075635⟩,⟨true,762040903⟩⟩, ⟨⟨false,74921377⟩,⟨false,75190731⟩⟩,
        ⟨⟨true,7282398⟩,⟨true,7246889⟩⟩, ⟨⟨false,736357⟩,⟨false,741089⟩⟩,
        ⟨⟨true,75947⟩,⟨true,75226⟩⟩, ⟨⟨false,7800⟩,⟨false,8006⟩⟩, ⟨⟨true,906⟩,⟨true,758⟩⟩,
        ⟨⟨false,33⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,58⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2317399956889⟩,⟨false,2317704955811⟩⟩, [
        ⟨⟨false,2311922008218⟩,⟨false,2312231135028⟩⟩,
        ⟨⟨true,73331497254⟩,⟨true,73210176618⟩⟩, ⟨⟨false,10920536823⟩,⟨false,10937580925⟩⟩,
        ⟨⟨true,590871260⟩,⟨true,588605079⟩⟩, ⟨⟨false,90544130⟩,⟨false,90848789⟩⟩,
        ⟨⟨true,5694319⟩,⟨true,5653715⟩⟩, ⟨⟨false,886310⟩,⟨false,891772⟩⟩,
        ⟨⟨true,59968⟩,⟨true,59120⟩⟩, ⟨⟨false,9338⟩,⟨false,9596⟩⟩, ⟨⟨true,758⟩,⟨true,559⟩⟩,
        ⟨⟨false,28⟩,⟨false,223⟩⟩, ⟨⟨true,102⟩,⟨false,90⟩⟩], [
        ⟨⟨false,2317399956889⟩,⟨false,2317704955811⟩⟩,
        ⟨⟨true,73627238161⟩,⟨true,73505594767⟩⟩, ⟨⟨false,10965959695⟩,⟨false,10983077139⟩⟩,
        ⟨⟨true,593722157⟩,⟨true,591443107⟩⟩, ⟨⟨false,90988865⟩,⟨false,91295458⟩⟩,
        ⟨⟨true,5724310⟩,⟨true,5683432⟩⟩, ⟨⟨false,891028⟩,⟨false,896529⟩⟩,
        ⟨⟨true,60302⟩,⟨true,59450⟩⟩, ⟨⟨false,9393⟩,⟨false,9651⟩⟩, ⟨⟨true,762⟩,⟨true,565⟩⟩,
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
    ⟨true, ⟨⟨false,1995187950555⟩,⟨false,1995850088623⟩⟩, [
        ⟨⟨false,1986546368813⟩,⟨false,1987204143317⟩⟩,
        ⟨⟨true,182321449200⟩,⟨true,182144943788⟩⟩,
        ⟨⟨false,17229953680⟩,⟨false,17261527420⟩⟩, ⟨⟨true,1679390782⟩,⟨true,1674533086⟩⟩,
        ⟨⟨false,166512131⟩,⟨false,167205847⟩⟩, ⟨⟨true,16971835⟩,⟨true,16876800⟩⟩,
        ⟨⟨false,1737772⟩,⟨false,1750494⟩⟩, ⟨⟨true,182974⟩,⟨true,181272⟩⟩,
        ⟨⟨false,19101⟩,⟨false,19351⟩⟩, ⟨⟨true,2084⟩,⟨true,2013⟩⟩,
        ⟨⟨false,195⟩,⟨false,246⟩⟩, ⟨⟨true,52⟩,⟨true,2⟩⟩], [
        ⟨⟨false,1995187950555⟩,⟨false,1995850088623⟩⟩,
        ⟨⟨true,183162694726⟩,⟨true,182984898617⟩⟩,
        ⟨⟨false,17313486884⟩,⟨false,17345290002⟩⟩, ⟨⟨true,1687893254⟩,⟨true,1683000541⟩⟩,
        ⟨⟨false,167384114⟩,⟨false,168082811⟩⟩, ⟨⟨true,17063494⟩,⟨true,16967777⟩⟩,
        ⟨⟨false,1747372⟩,⟨false,1760177⟩⟩, ⟨⟨true,184005⟩,⟨true,182293⟩⟩,
        ⟨⟨false,19211⟩,⟨false,19463⟩⟩, ⟨⟨true,2095⟩,⟨true,2026⟩⟩,
        ⟨⟨false,197⟩,⟨false,247⟩⟩, ⟨⟨true,52⟩,⟨true,2⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,2883537622492⟩,⟨false,2884449899930⟩⟩, [
        ⟨⟨false,2874255114622⟩,⟨false,2875161892439⟩⟩,
        ⟨⟨true,212748444924⟩,⟨true,212506970987⟩⟩,
        ⟨⟨false,18509057839⟩,⟨false,18546960345⟩⟩, ⟨⟨true,1738859260⟩,⟨true,1733513233⟩⟩,
        ⟨⟨false,169372600⟩,⟨false,170102037⟩⟩, ⟨⟨true,17117691⟩,⟨true,17020089⟩⟩,
        ⟨⟨false,1745101⟩,⟨false,1758033⟩⟩, ⟨⟨true,183392⟩,⟨true,181637⟩⟩,
        ⟨⟨false,19102⟩,⟨false,19400⟩⟩, ⟨⟨true,2116⟩,⟨true,1997⟩⟩,
        ⟨⟨false,179⟩,⟨false,278⟩⟩, ⟨⟨true,84⟩,⟨false,14⟩⟩], [
        ⟨⟨false,2883537622492⟩,⟨false,2884449899930⟩⟩,
        ⟨⟨true,213619392885⟩,⟨true,213376483824⟩⟩,
        ⟨⟨false,18594024893⟩,⟨false,18632169261⟩⟩, ⟨⟨true,1747434550⟩,⟨true,1742052542⟩⟩,
        ⟨⟨false,170248267⟩,⟨false,170982755⟩⟩, ⟨⟨true,17209547⟩,⟨true,17111260⟩⟩,
        ⟨⟨false,1754708⟩,⟨false,1767726⟩⟩, ⟨⟨true,184424⟩,⟨true,182658⟩⟩,
        ⟨⟨false,19212⟩,⟨false,19512⟩⟩, ⟨⟨true,2127⟩,⟨true,2010⟩⟩,
        ⟨⟨false,181⟩,⟨false,279⟩⟩, ⟨⟨true,84⟩,⟨false,14⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,3234890558554⟩,⟨false,3235921797332⟩⟩, [
        ⟨⟨false,3225458069631⟩,⟨false,3226483977133⟩⟩,
        ⟨⟨true,204323088826⟩,⟨true,204059218621⟩⟩,
        ⟨⟨false,18808210841⟩,⟨false,18847115155⟩⟩, ⟨⟨true,1726471877⟩,⟨true,1721060093⟩⟩,
        ⟨⟨false,169929527⟩,⟨false,170663791⟩⟩, ⟨⟨true,17091364⟩,⟨true,16993382⟩⟩,
        ⟨⟨false,1746372⟩,⟨false,1759368⟩⟩, ⟨⟨true,183346⟩,⟨true,181543⟩⟩,
        ⟨⟨false,19087⟩,⟨false,19433⟩⟩, ⟨⟨true,2132⟩,⟨true,1965⟩⟩,
        ⟨⟨false,163⟩,⟨false,310⟩⟩, ⟨⟨true,100⟩,⟨false,46⟩⟩], [
        ⟨⟨false,3234890558554⟩,⟨false,3235921797332⟩⟩,
        ⟨⟨true,205187812977⟩,⟨true,204922528382⟩⟩,
        ⟨⟨false,18893458067⟩,⟨false,18932603564⟩⟩, ⟨⟨true,1735033940⟩,⟨true,1729586094⟩⟩,
        ⟨⟨false,170805843⟩,⟨false,171545163⟩⟩, ⟨⟨true,17183184⟩,⟨true,17084521⟩⟩,
        ⟨⟨false,1755980⟩,⟨false,1769063⟩⟩, ⟨⟨true,184378⟩,⟨true,182564⟩⟩,
        ⟨⟨false,19197⟩,⟨false,19545⟩⟩, ⟨⟨true,2143⟩,⟨true,1978⟩⟩,
        ⟨⟨false,165⟩,⟨false,311⟩⟩, ⟨⟨true,100⟩,⟨false,46⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,3358328654531⟩,⟨false,3359426619658⟩⟩, [
        ⟨⟨false,3348454108040⟩,⟨false,3349547129428⟩⟩,
        ⟨⟨true,194115509730⟩,⟨true,193844234659⟩⟩,
        ⟨⟨false,19689536837⟩,⟨false,19729562422⟩⟩, ⟨⟨true,1647410266⟩,⟨true,1641873488⟩⟩,
        ⟨⟨false,177274374⟩,⟨false,178023909⟩⟩, ⟨⟨true,16387659⟩,⟨true,16287510⟩⟩,
        ⟨⟨false,1815600⟩,⟨false,1828926⟩⟩, ⟨⟨true,176393⟩,⟨true,174518⟩⟩,
        ⟨⟨false,19779⟩,⟨false,20175⟩⟩, ⟨⟨true,2080⟩,⟨true,1865⟩⟩,
        ⟨⟨false,150⟩,⟨false,345⟩⟩, ⟨⟨true,116⟩,⟨false,78⟩⟩], [
        ⟨⟨false,3358328654531⟩,⟨false,3359426619658⟩⟩,
        ⟨⟨true,194940580428⟩,⟨true,194667897294⟩⟩,
        ⟨⟨false,19778469242⟩,⟨false,19818735507⟩⟩, ⟨⟨true,1655619043⟩,⟨true,1650046239⟩⟩,
        ⟨⟨false,178185458⟩,⟨false,178940086⟩⟩, ⟨⟨true,16475984⟩,⟨true,16375141⟩⟩,
        ⟨⟨false,1825567⟩,⟨false,1838979⟩⟩, ⟨⟨true,177390⟩,⟨true,175501⟩⟩,
        ⟨⟨false,19893⟩,⟨false,20291⟩⟩, ⟨⟨true,2091⟩,⟨true,1878⟩⟩,
        ⟨⟨false,152⟩,⟨false,347⟩⟩, ⟨⟨true,116⟩,⟨false,78⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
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
        (hz : (⟨⟨false,712964571136⟩,⟨false,721554505728⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 1 bands d0 d1 θ :=
    enclose (p := 1) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,712964571136⟩,⟨false,721554505728⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z68B1
