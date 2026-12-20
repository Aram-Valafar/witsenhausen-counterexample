import Discharge.CalEarly.P1Z55D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z55B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P1Z55D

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

private def midA : Iv := ⟨⟨false,7380092576673⟩,⟨false,7381723195600⟩⟩
private def halfA : Iv := ⟨⟨false,3667413448825⟩,⟨false,3667433212445⟩⟩
private def midB : Iv := ⟨⟨false,14847782957412⟩,⟨false,14849472298442⟩⟩
private def halfB : Iv := ⟨⟨false,3800276931909⟩,⟨false,3800315890402⟩⟩
private def midDiff : Iv := ⟨⟨true,7467749102844⟩,⟨true,7467690380736⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3709477931409⟩,⟨true,3709445145468⟩⟩,
    ⟨⟨false,128646139297⟩,⟨false,128646184383⟩⟩, ⟨⟨false,443004090⟩,⟨false,443096065⟩⟩,
    ⟨⟨true,20167500⟩,⟨true,20166480⟩⟩, ⟨⟨true,490936⟩,⟨true,490844⟩⟩,
    ⟨⟨false,23651⟩,⟨false,23658⟩⟩, ⟨⟨false,536⟩,⟨false,539⟩⟩, ⟨⟨true,15⟩,⟨true,13⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3709445703064⟩,⟨false,3709477387638⟩⟩,
    ⟨⟨false,129436667056⟩,⟨false,129437016471⟩⟩, ⟨⟨false,826058711⟩,⟨false,826138382⟩⟩,
    ⟨⟨true,15640593⟩,⟨true,15639756⟩⟩, ⟨⟨true,778350⟩,⟨true,778293⟩⟩,
    ⟨⟨false,14861⟩,⟨false,14866⟩⟩, ⟨⟨false,820⟩,⟨false,824⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,948239818170⟩,⟨false,948397079898⟩⟩, [
        ⟨⟨false,944358657994⟩,⟨false,944519671281⟩⟩,
        ⟨⟨true,84076382228⟩,⟨true,84025705518⟩⟩, ⟨⟨false,7735610236⟩,⟨false,7745667641⟩⟩,
        ⟨⟨true,735627073⟩,⟨true,734006480⟩⟩, ⟨⟨false,71481945⟩,⟨false,71718676⟩⟩,
        ⟨⟨true,7148358⟩,⟨true,7115539⟩⟩, ⟨⟨false,721324⟩,⟨false,725758⟩⟩,
        ⟨⟨true,74834⟩,⟨true,74220⟩⟩, ⟨⟨false,7719⟩,⟨false,7828⟩⟩, ⟨⟨true,845⟩,⟨true,793⟩⟩,
        ⟨⟨false,64⟩,⟨false,114⟩⟩, ⟨⟨true,38⟩,⟨false,11⟩⟩], [
        ⟨⟨false,948239818170⟩,⟨false,948397079898⟩⟩,
        ⟨⟨true,84444841275⟩,⟨true,84393849228⟩⟩, ⟨⟨false,7771466588⟩,⟨false,7781592795⟩⟩,
        ⟨⟨true,739208015⟩,⟨true,737576153⟩⟩, ⟨⟨false,71843862⟩,⟨false,72082250⟩⟩,
        ⟨⟨true,7185840⟩,⟨true,7152793⟩⟩, ⟨⟨false,725205⟩,⟨false,729674⟩⟩,
        ⟨⟨true,75248⟩,⟨true,74626⟩⟩, ⟨⟨false,7762⟩,⟨false,7871⟩⟩, ⟨⟨true,853⟩,⟨true,795⟩⟩,
        ⟨⟨false,64⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,11⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1627622934244⟩,⟨false,1627826612948⟩⟩, [
        ⟨⟨false,1623310938599⟩,⟨false,1623517998216⟩⟩,
        ⟨⟨true,105454498046⟩,⟨true,105371702068⟩⟩, ⟨⟨false,8595433319⟩,⟨false,8609011417⟩⟩,
        ⟨⟨true,774357474⟩,⟨true,772464742⟩⟩, ⟨⟨false,73304063⟩,⟨false,73560666⟩⟩,
        ⟨⟨true,7239322⟩,⟨true,7205066⟩⟩, ⟨⟨false,725819⟩,⟨false,730389⟩⟩,
        ⟨⟨true,75096⟩,⟨true,74433⟩⟩, ⟨⟨false,7712⟩,⟨false,7869⟩⟩, ⟨⟨true,877⟩,⟨true,777⟩⟩,
        ⟨⟨false,48⟩,⟨false,146⟩⟩, ⟨⟨true,70⟩,⟨false,27⟩⟩], [
        ⟨⟨false,1627622934244⟩,⟨false,1627826612948⟩⟩,
        ⟨⟨true,105842302538⟩,⟨true,105759117217⟩⟩, ⟨⟨false,8632202891⟩,⟨false,8645856544⟩⟩,
        ⟨⟨true,777983829⟩,⟨true,776079304⟩⟩, ⟨⟨false,73668244⟩,⟨false,73926542⟩⟩,
        ⟨⟨true,7276923⟩,⟨true,7242434⟩⟩, ⟨⟨false,729708⟩,⟨false,734309⟩⟩,
        ⟨⟨true,75510⟩,⟨true,74839⟩⟩, ⟨⟨false,7755⟩,⟨false,7912⟩⟩, ⟨⟨true,885⟩,⟨true,779⟩⟩,
        ⟨⟨false,48⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,27⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2063544185258⟩,⟨false,2063788688601⟩⟩, [
        ⟨⟨false,2059017738493⟩,⟨false,2059265709961⟩⟩,
        ⟨⟨true,93919488327⟩,⟨true,93814957150⟩⟩, ⟨⟨false,9023376568⟩,⟨false,9038281290⟩⟩,
        ⟨⟨true,756186444⟩,⟨true,754190772⟩⟩, ⟨⟨false,74133960⟩,⟨false,74398126⟩⟩,
        ⟨⟨true,7199677⟩,⟨true,7164855⟩⟩, ⟨⟨false,727755⟩,⟨false,732399⟩⟩,
        ⟨⟨true,75018⟩,⟨true,74306⟩⟩, ⟨⟨false,7699⟩,⟨false,7904⟩⟩, ⟨⟨true,893⟩,⟨true,745⟩⟩,
        ⟨⟨false,32⟩,⟨false,178⟩⟩, ⟨⟨true,86⟩,⟨false,59⟩⟩], [
        ⟨⟨false,2063544185258⟩,⟨false,2063788688601⟩⟩,
        ⟨⟨true,94298159037⟩,⟨true,94193273607⟩⟩, ⟨⟨false,9060562264⟩,⟨false,9075544464⟩⟩,
        ⟨⟨true,759792902⟩,⟨true,757785284⟩⟩, ⟨⟨false,74499125⟩,⟨false,74764993⟩⟩,
        ⟨⟨true,7237230⟩,⟨true,7202170⟩⟩, ⟨⟨false,731646⟩,⟨false,736323⟩⟩,
        ⟨⟨true,75431⟩,⟨true,74712⟩⟩, ⟨⟨false,7742⟩,⟨false,7947⟩⟩, ⟨⟨true,901⟩,⟨true,747⟩⟩,
        ⟨⟨false,32⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,59⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2314038064052⟩,⟨false,2314341730462⟩⟩, [
        ⟨⟨false,2308575877291⟩,⟨false,2308883659470⟩⟩,
        ⟨⟨true,72753917545⟩,⟨true,72634357493⟩⟩, ⟨⟨false,10889221669⟩,⟨false,10906037749⟩⟩,
        ⟨⟨true,585699798⟩,⟨true,583462505⟩⟩, ⟨⟨false,90216288⟩,⟨false,90517315⟩⟩,
        ⟨⟨true,5639931⟩,⟨true,5599786⟩⟩, ⟨⟨false,882613⟩,⟨false,888021⟩⟩,
        ⟨⟨true,59351⟩,⟨true,58508⟩⟩, ⟨⟨false,9294⟩,⟨false,9553⟩⟩, ⟨⟨true,748⟩,⟨true,552⟩⟩,
        ⟨⟨false,28⟩,⟨false,223⟩⟩, ⟨⟨true,102⟩,⟨false,91⟩⟩], [
        ⟨⟨false,2314038064052⟩,⟨false,2314341730462⟩⟩,
        ⟨⟨true,73047072878⟩,⟨true,72927190642⟩⟩, ⟨⟨false,10934479546⟩,⟨false,10951368371⟩⟩,
        ⟨⟨true,588523492⟩,⟨true,586273438⟩⟩, ⟨⟨false,90659169⟩,⟨false,90962115⟩⟩,
        ⟨⟨true,5669618⟩,⟨true,5629197⟩⟩, ⟨⟨false,887315⟩,⟨false,892757⟩⟩,
        ⟨⟨true,59679⟩,⟨true,58830⟩⟩, ⟨⟨false,9347⟩,⟨false,9603⟩⟩, ⟨⟨true,755⟩,⟨true,553⟩⟩,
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
    ⟨true, ⟨⟨false,1985632533749⟩,⟨false,1986288100118⟩⟩, [
        ⟨⟨false,1977030728420⟩,⟨false,1977681962971⟩⟩,
        ⟨⟨true,181464620517⟩,⟨true,181289738202⟩⟩,
        ⟨⟨false,17150685803⟩,⟨false,17181993821⟩⟩, ⟨⟨true,1671816195⟩,⟨true,1666996500⟩⟩,
        ⟨⟨false,165780742⟩,⟨false,166469357⟩⟩, ⟨⟨true,16899035⟩,⟨true,16804659⟩⟩,
        ⟨⟨false,1730569⟩,⟨false,1743201⟩⟩, ⟨⟨true,182236⟩,⟨true,180544⟩⟩,
        ⟨⟨false,19027⟩,⟨false,19280⟩⟩, ⟨⟨true,2075⟩,⟨true,2006⟩⟩,
        ⟨⟨false,194⟩,⟨false,245⟩⟩, ⟨⟨true,52⟩,⟨true,2⟩⟩], [
        ⟨⟨false,1985632533749⟩,⟨false,1986288100118⟩⟩,
        ⟨⟨true,182302074628⟩,⟨true,182125910709⟩⟩,
        ⟨⟨false,17233851898⟩,⟨false,17265387752⟩⟩, ⟨⟨true,1680282223⟩,⟨true,1675427746⟩⟩,
        ⟨⟨false,166649107⟩,⟨false,167342673⟩⟩, ⟨⟨true,16990322⟩,⟨true,16895271⟩⟩,
        ⟨⟨false,1740125⟩,⟨false,1752852⟩⟩, ⟨⟨true,183263⟩,⟨true,181566⟩⟩,
        ⟨⟨false,19136⟩,⟨false,19386⟩⟩, ⟨⟨true,2087⟩,⟨true,2019⟩⟩,
        ⟨⟨false,196⟩,⟨false,246⟩⟩, ⟨⟨true,52⟩,⟨true,2⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,2872408603317⟩,⟨false,2873312197691⟩⟩, [
        ⟨⟨false,2863166670734⟩,⟨false,2864064799819⟩⟩,
        ⟨⟨true,211846819451⟩,⟨true,211607354457⟩⟩,
        ⟨⟨false,18428203986⟩,⟨false,18465812896⟩⟩, ⟨⟨true,1731226882⟩,⟨true,1725920638⟩⟩,
        ⟨⟨false,168639432⟩,⟨false,169363660⟩⟩, ⟨⟨true,17044844⟩,⟨true,16947909⟩⟩,
        ⟨⟨false,1737897⟩,⟨false,1750741⟩⟩, ⟨⟨true,182654⟩,⟨true,180909⟩⟩,
        ⟨⟨false,19028⟩,⟨false,19329⟩⟩, ⟨⟨true,2107⟩,⟨true,1990⟩⟩,
        ⟨⟨false,178⟩,⟨false,277⟩⟩, ⟨⟨true,84⟩,⟨false,14⟩⟩], [
        ⟨⟨false,2872408603317⟩,⟨false,2873312197691⟩⟩,
        ⟨⟨true,212713947346⟩,⟨true,212473056710⟩⟩,
        ⟨⟨false,18512803031⟩,⟨false,18550652232⟩⟩, ⟨⟨true,1739765699⟩,⟨true,1734423723⟩⟩,
        ⟨⟨false,169511482⟩,⟨false,170240726⟩⟩, ⟨⟨true,17136330⟩,⟨true,17038712⟩⟩,
        ⟨⟨false,1747464⟩,⟨false,1760403⟩⟩, ⟨⟨true,183682⟩,⟨true,181931⟩⟩,
        ⟨⟨false,19137⟩,⟨false,19435⟩⟩, ⟨⟨true,2119⟩,⟨true,2003⟩⟩,
        ⟨⟨false,180⟩,⟨false,278⟩⟩, ⟨⟨true,84⟩,⟨false,14⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,3224225681866⟩,⟨false,3225247654578⟩⟩, [
        ⟨⟨false,3214833684997⟩,⟨false,3215850358839⟩⟩,
        ⟨⟨true,203415306765⟩,⟨true,203153487135⟩⟩,
        ⟨⟨false,18727526149⟩,⟨false,18766135409⟩⟩, ⟨⟨true,1718836604⟩,⟨true,1713464614⟩⟩,
        ⟨⟨false,169196263⟩,⟨false,169925315⟩⟩, ⟨⟨true,17018533⟩,⟨true,16921219⟩⟩,
        ⟨⟨false,1739167⟩,⟨false,1752076⟩⟩, ⟨⟨true,182608⟩,⟨true,180815⟩⟩,
        ⟨⟨false,19013⟩,⟨false,19362⟩⟩, ⟨⟨true,2123⟩,⟨true,1958⟩⟩,
        ⟨⟨false,162⟩,⟨false,309⟩⟩, ⟨⟨true,100⟩,⟨false,46⟩⟩], [
        ⟨⟨false,3224225681866⟩,⟨false,3225247654578⟩⟩,
        ⟨⟨true,204276209389⟩,⟨true,204012984886⟩⟩,
        ⟨⟨false,18812405323⟩,⟨false,18851254185⟩⟩, ⟨⟨true,1727362207⟩,⟨true,1721954398⟩⟩,
        ⟨⟨false,170068960⟩,⟨false,170803037⟩⟩, ⟨⟨true,17109986⟩,⟨true,17011988⟩⟩,
        ⟨⟨false,1748735⟩,⟨false,1761740⟩⟩, ⟨⟨true,183636⟩,⟨true,181837⟩⟩,
        ⟨⟨false,19122⟩,⟨false,19468⟩⟩, ⟨⟨true,2135⟩,⟨true,1971⟩⟩,
        ⟨⟨false,164⟩,⟨false,310⟩⟩, ⟨⟨true,100⟩,⟨false,46⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,3348217856464⟩,⟨false,3349306540195⟩⟩, [
        ⟨⟨false,3338382021910⟩,⟨false,3339465794436⟩⟩,
        ⟨⟨true,193164363843⟩,⟨true,192895120029⟩⟩,
        ⟨⟨false,19612405017⟩,⟨false,19652136708⟩⟩, ⟨⟨true,1639472467⟩,⟨true,1633975459⟩⟩,
        ⟨⟨false,176567716⟩,⟨false,177312058⟩⟩, ⟨⟨true,16312427⟩,⟨true,16212938⟩⟩,
        ⟨⟨false,1808618⟩,⟨false,1821853⟩⟩, ⟨⟨true,175635⟩,⟨true,173768⟩⟩,
        ⟨⟨false,19706⟩,⟨false,20105⟩⟩, ⟨⟨true,2071⟩,⟨true,1858⟩⟩,
        ⟨⟨false,149⟩,⟨false,344⟩⟩, ⟨⟨true,116⟩,⟨false,78⟩⟩], [
        ⟨⟨false,3348217856464⟩,⟨false,3349306540195⟩⟩,
        ⟨⟨true,193985462156⟩,⟨true,193714818370⟩⟩,
        ⟨⟨false,19700982717⟩,⟨false,19740953489⟩⟩, ⟨⟨true,1647643578⟩,⟨true,1642110788⟩⟩,
        ⟨⟨false,177475289⟩,⟨false,178224695⟩⟩, ⟨⟨true,16400373⟩,⟨true,16300188⟩⟩,
        ⟨⟨false,1818545⟩,⟨false,1831880⟩⟩, ⟨⟨true,176626⟩,⟨true,174753⟩⟩,
        ⟨⟨false,19822⟩,⟨false,20216⟩⟩, ⟨⟨true,2083⟩,⟨true,1871⟩⟩,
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
        (hz : (⟨⟨false,481036337152⟩,⟨false,489626271744⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 1 bands d0 d1 θ :=
    enclose (p := 1) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,481036337152⟩,⟨false,489626271744⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z55B0
