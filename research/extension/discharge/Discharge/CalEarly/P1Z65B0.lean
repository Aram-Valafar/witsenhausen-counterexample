import Discharge.CalEarly.P1Z65D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z65B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P1Z65D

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

private def midA : Iv := ⟨⟨false,7412706598470⟩,⟨false,7414337390538⟩⟩
private def halfA : Iv := ⟨⟨false,3667809548777⟩,⟨false,3667829399673⟩⟩
private def midB : Iv := ⟨⟨false,14881573009198⟩,⟨false,14883262691842⟩⟩
private def halfB : Iv := ⟨⟨false,3801056861946⟩,⟨false,3801095901636⟩⟩
private def midDiff : Iv := ⟨⟨true,7468925301307⟩,⟨true,7468866410726⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3710112819868⟩,⟨true,3710079564888⟩⟩,
    ⟨⟨false,128647046960⟩,⟨false,128647092769⟩⟩, ⟨⟨false,444835842⟩,⟨false,444927880⟩⟩,
    ⟨⟨true,20147205⟩,⟨true,20146183⟩⟩, ⟨⟨true,492628⟩,⟨true,492537⟩⟩,
    ⟨⟨false,23606⟩,⟨false,23613⟩⟩, ⟨⟨false,537⟩,⟨false,541⟩⟩, ⟨⟨true,15⟩,⟨true,13⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3710080314861⟩,⟨false,3710112083725⟩⟩,
    ⟨⟨false,129443672484⟩,⟨false,129444023764⟩⟩, ⟨⟨false,827647799⟩,⟨false,827727503⟩⟩,
    ⟨⟨true,15624351⟩,⟨true,15623512⟩⟩, ⟨⟨true,779379⟩,⟨true,779323⟩⟩,
    ⟨⟨false,14834⟩,⟨false,14839⟩⟩, ⟨⟨false,822⟩,⟨false,826⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,951145394198⟩,⟨false,951302916320⟩⟩, [
        ⟨⟨false,947251532865⟩,⟨false,947412827165⟩⟩,
        ⟨⟨true,84343410850⟩,⟨true,84292063448⟩⟩, ⟨⟨false,7760870382⟩,⟨false,7771047972⟩⟩,
        ⟨⟨true,738101667⟩,⟨true,736463738⟩⟩, ⟨⟨false,71726177⟩,⟨false,71965224⟩⟩,
        ⟨⟨true,7173370⟩,⟨true,7140257⟩⟩, ⟨⟨false,723860⟩,⟨false,728336⟩⟩,
        ⟨⟨true,75106⟩,⟨true,74484⟩⟩, ⟨⟨false,7746⟩,⟨false,7856⟩⟩, ⟨⟨true,849⟩,⟨true,795⟩⟩,
        ⟨⟨false,64⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,11⟩⟩], [
        ⟨⟨false,951145394198⟩,⟨false,951302916320⟩⟩,
        ⟨⟨true,84713106154⟩,⟨true,84661443052⟩⟩, ⟨⟨false,7796849580⟩,⟨false,7807096310⟩⟩,
        ⟨⟨true,741695107⟩,⟨true,740045838⟩⟩, ⟨⟨false,72089370⟩,⟨false,72330083⟩⟩,
        ⟨⟨true,7210984⟩,⟨true,7177641⟩⟩, ⟨⟨false,727758⟩,⟨false,732260⟩⟩,
        ⟨⟨true,75519⟩,⟨true,74895⟩⟩, ⟨⟨false,7791⟩,⟨false,7900⟩⟩, ⟨⟨true,855⟩,⟨true,801⟩⟩,
        ⟨⟨false,65⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,11⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1631259085125⟩,⟨false,1631463448829⟩⟩, [
        ⟨⟨false,1626933710380⟩,⟨false,1627141444401⟩⟩,
        ⟨⟨true,105752287434⟩,⟨true,105668430780⟩⟩, ⟨⟨false,8622066331⟩,⟨false,8635791445⟩⟩,
        ⟨⟨true,776899472⟩,⟨true,774987651⟩⟩, ⟨⟨false,73551549⟩,⟨false,73810581⟩⟩,
        ⟨⟨true,7264508⟩,⟨true,7229949⟩⟩, ⟨⟨false,728365⟩,⟨false,732974⟩⟩,
        ⟨⟨true,75369⟩,⟨true,74697⟩⟩, ⟨⟨false,7739⟩,⟨false,7897⟩⟩, ⟨⟨true,881⟩,⟨true,779⟩⟩,
        ⟨⟨false,48⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,27⟩⟩], [
        ⟨⟨false,1631259085125⟩,⟨false,1631463448829⟩⟩,
        ⟨⟨true,106141361475⟩,⟨true,106057115102⟩⟩, ⟨⟨false,8658960398⟩,⟨false,8672761418⟩⟩,
        ⟨⟨true,780538415⟩,⟨true,778614722⟩⟩, ⟨⟨false,73917010⟩,⟨false,74177745⟩⟩,
        ⟨⟨true,7302237⟩,⟨true,7267450⟩⟩, ⟨⟨false,732268⟩,⟨false,736906⟩⟩,
        ⟨⟨true,75782⟩,⟨true,75109⟩⟩, ⟨⟨false,7784⟩,⟨false,7941⟩⟩, ⟨⟨true,887⟩,⟨true,785⟩⟩,
        ⟨⟨false,49⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,27⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2066773682975⟩,⟨false,2067019125517⟩⟩, [
        ⟨⟨false,2062234184838⟩,⟨false,2062483090407⟩⟩,
        ⟨⟨true,94232918647⟩,⟨true,94127133463⟩⟩, ⟨⟨false,9049345344⟩,⟨false,9064404401⟩⟩,
        ⟨⟨true,758758885⟩,⟨true,756743777⟩⟩, ⟨⟨false,74379986⟩,⟨false,74646598⟩⟩,
        ⟨⟨true,7224936⟩,⟨true,7189809⟩⟩, ⟨⟨false,730298⟩,⟨false,734982⟩⟩,
        ⟨⟨true,75291⟩,⟨true,74570⟩⟩, ⟨⟨false,7726⟩,⟨false,7932⟩⟩, ⟨⟨true,897⟩,⟨true,747⟩⟩,
        ⟨⟨false,32⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,59⟩⟩], [
        ⟨⟨false,2066773682975⟩,⟨false,2067019125517⟩⟩,
        ⟨⟨true,94612874040⟩,⟨true,94506734249⟩⟩, ⟨⟨false,9086654805⟩,⟨false,9101791696⟩⟩,
        ⟨⟨true,762377967⟩,⟨true,760350830⟩⟩, ⟨⟨false,74746424⟩,⟨false,75014752⟩⟩,
        ⟨⟨true,7262616⟩,⟨true,7227259⟩⟩, ⟨⟨false,734203⟩,⟨false,738916⟩⟩,
        ⟨⟨true,75704⟩,⟨true,74982⟩⟩, ⟨⟨false,7771⟩,⟨false,7976⟩⟩, ⟨⟨true,903⟩,⟨true,753⟩⟩,
        ⟨⟨false,33⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,59⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2316525919996⟩,⟨false,2316830570425⟩⟩, [
        ⟨⟨false,2311053640279⟩,⟨false,2311362409366⟩⟩,
        ⟨⟨true,73132309997⟩,⟨true,73011428265⟩⟩, ⟨⟨false,10909271871⟩,⟨false,10926256674⟩⟩,
        ⟨⟨true,588828455⟩,⟨true,586570183⟩⟩, ⟨⟨false,90408599⟩,⟨false,90712219⟩⟩,
        ⟨⟨true,5670501⟩,⟨true,5630037⟩⟩, ⟨⟨false,884621⟩,⟨false,890068⟩⟩,
        ⟨⟨true,59679⟩,⟨true,58826⟩⟩, ⟨⟨false,9315⟩,⟨false,9574⟩⟩, ⟨⟨true,754⟩,⟨true,554⟩⟩,
        ⟨⟨false,28⟩,⟨false,223⟩⟩, ⟨⟨true,102⟩,⟨false,91⟩⟩], [
        ⟨⟨false,2316525919996⟩,⟨false,2316830570425⟩⟩,
        ⟨⟨true,73427028312⟩,⟨true,73305824212⟩⟩, ⟨⟨false,10954626605⟩,⟨false,10971684549⟩⟩,
        ⟨⟨true,591667429⟩,⟨true,589396317⟩⟩, ⟨⟨false,90852482⟩,⟨false,91158036⟩⟩,
        ⟨⟨true,5700337⟩,⟨true,5659612⟩⟩, ⟨⟨false,889332⟩,⟨false,894816⟩⟩,
        ⟨⟨true,60007⟩,⟨true,59153⟩⟩, ⟨⟨false,9368⟩,⟨false,9628⟩⟩, ⟨⟨true,758⟩,⟨true,559⟩⟩,
        ⟨⟨false,29⟩,⟨false,224⟩⟩, ⟨⟨true,102⟩,⟨false,91⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
    ⟨true, ⟨⟨false,1992705196967⟩,⟨false,1993365624827⟩⟩, [
        ⟨⟨false,1984070051828⟩,⟨false,1984726121480⟩⟩,
        ⟨⟨true,182140963213⟩,⟨true,181964885005⟩⟩,
        ⟨⟨false,17217119422⟩,⟨false,17248628117⟩⟩, ⟨⟨true,1678527214⟩,⟨true,1673677873⟩⟩,
        ⟨⟨false,166465143⟩,⟨false,167157886⟩⟩, ⟨⟨true,16970775⟩,⟨true,16875850⟩⟩,
        ⟨⟨false,1738067⟩,⟨false,1750776⟩⟩, ⟨⟨true,183042⟩,⟨true,181344⟩⟩,
        ⟨⟨false,19114⟩,⟨false,19362⟩⟩, ⟨⟨true,2085⟩,⟨true,2014⟩⟩,
        ⟨⟨false,196⟩,⟨false,247⟩⟩, ⟨⟨true,52⟩,⟨true,2⟩⟩], [
        ⟨⟨false,1992705196967⟩,⟨false,1993365624827⟩⟩,
        ⟨⟨true,182981778041⟩,⟨true,182804410899⟩⟩,
        ⟨⟨false,17300629059⟩,⟨false,17332366865⟩⟩, ⟨⟨true,1687029175⟩,⟨true,1682144852⟩⟩,
        ⟨⟨false,167337274⟩,⟨false,168034996⟩⟩, ⟨⟨true,17062466⟩,⟨true,16966861⟩⟩,
        ⟨⟨false,1747668⟩,⟨false,1760465⟩⟩, ⟨⟨true,184076⟩,⟨true,182366⟩⟩,
        ⟨⟨false,19222⟩,⟨false,19476⟩⟩, ⟨⟨true,2096⟩,⟨true,2028⟩⟩,
        ⟨⟨false,197⟩,⟨false,247⟩⟩, ⟨⟨true,52⟩,⟨true,2⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,2880646418032⟩,⟨false,2881556436438⟩⟩, [
        ⟨⟨false,2871369903255⟩,⟨false,2872274427553⟩⟩,
        ⟨⟨true,212575314331⟩,⟨true,212334370853⟩⟩,
        ⟨⟨false,18497111778⟩,⟨false,18534944208⟩⟩, ⟨⟨true,1738063243⟩,⟨true,1732725663⟩⟩,
        ⟨⟨false,169330206⟩,⟨false,170058681⟩⟩, ⟨⟨true,17116930⟩,⟨true,17019436⟩⟩,
        ⟨⟨false,1745414⟩,⟨false,1758335⟩⟩, ⟨⟨true,183461⟩,⟨true,181709⟩⟩,
        ⟨⟨false,19115⟩,⟨false,19411⟩⟩, ⟨⟨true,2117⟩,⟨true,1998⟩⟩,
        ⟨⟨false,180⟩,⟨false,279⟩⟩, ⟨⟨true,84⟩,⟨false,14⟩⟩], [
        ⟨⟨false,2880646418032⟩,⟨false,2881556436438⟩⟩,
        ⟨⟨true,213445865440⟩,⟨true,213203488582⟩⟩,
        ⟨⟨false,18582057569⟩,⟨false,18620131595⟩⟩, ⟨⟨true,1746638166⟩,⟨true,1741264645⟩⟩,
        ⟨⟨false,170206029⟩,⟨false,170939554⟩⟩, ⟨⟨true,17208817⟩,⟨true,17110639⟩⟩,
        ⟨⟨false,1755023⟩,⟨false,1768035⟩⟩, ⟨⟨true,184496⟩,⟨true,182731⟩⟩,
        ⟨⟨false,19223⟩,⟨false,19525⟩⟩, ⟨⟨true,2128⟩,⟨true,2012⟩⟩,
        ⟨⟨false,181⟩,⟨false,279⟩⟩, ⟨⟨true,84⟩,⟨false,14⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,3232119646802⟩,⟨false,3233148475272⟩⟩, [
        ⟨⟨false,3222693310370⟩,⟨false,3223716812056⟩⟩,
        ⟨⟨true,204155883417⟩,⟨true,203892556081⟩⟩,
        ⟨⟨false,18795947696⟩,⟨false,18834781120⟩⟩, ⟨⟨true,1725694317⟩,⟨true,1720291048⟩⟩,
        ⟨⟨false,169886048⟩,⟨false,170619343⟩⟩, ⟨⟨true,17090666⟩,⟨true,16992792⟩⟩,
        ⟨⟨false,1746682⟩,⟨false,1759665⟩⟩, ⟨⟨true,183415⟩,⟨true,181615⟩⟩,
        ⟨⟨false,19100⟩,⟨false,19444⟩⟩, ⟨⟨true,2133⟩,⟨true,1966⟩⟩,
        ⟨⟨false,164⟩,⟨false,311⟩⟩, ⟨⟨true,100⟩,⟨false,46⟩⟩], [
        ⟨⟨false,3232119646802⟩,⟨false,3233148475272⟩⟩,
        ⟨⟨true,205020219971⟩,⟨true,204755479986⟩⟩,
        ⟨⟨false,18881173118⟩,⟨false,18920247449⟩⟩, ⟨⟨true,1734256049⟩,⟨true,1728816754⟩⟩,
        ⟨⟨false,170762515⟩,⟨false,171500871⟩⟩, ⟨⟨true,17182520⟩,⟨true,17083964⟩⟩,
        ⟨⟨false,1756292⟩,⟨false,1769368⟩⟩, ⟨⟨true,184450⟩,⟨true,182637⟩⟩,
        ⟨⟨false,19208⟩,⟨false,19558⟩⟩, ⟨⟨true,2144⟩,⟨true,1980⟩⟩,
        ⟨⟨false,165⟩,⟨false,311⟩⟩, ⟨⟨true,100⟩,⟨false,46⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,3355701199362⟩,⟨false,3356796750255⟩⟩, [
        ⟨⟨false,3345832563489⟩,⟨false,3346923174998⟩⟩,
        ⟨⟨true,193939695889⟩,⟨true,193668959513⟩⟩,
        ⟨⟨false,19677757653⟩,⟨false,19717712141⟩⟩, ⟨⟨true,1646610894⟩,⟨true,1641082711⟩⟩,
        ⟨⟨false,177231021⟩,⟨false,177979579⟩⟩, ⟨⟨true,16387126⟩,⟨true,16287082⟩⟩,
        ⟨⟨false,1815877⟩,⟨false,1829189⟩⟩, ⟨⟨true,176468⟩,⟨true,174596⟩⟩,
        ⟨⟨false,19792⟩,⟨false,20185⟩⟩, ⟨⟨true,2081⟩,⟨true,1866⟩⟩,
        ⟨⟨false,151⟩,⟨false,346⟩⟩, ⟨⟨true,116⟩,⟨false,78⟩⟩], [
        ⟨⟨false,3355701199362⟩,⟨false,3356796750255⟩⟩,
        ⟨⟨true,194764368341⟩,⟨true,194492225206⟩⟩,
        ⟨⟨false,19766668313⟩,⟨false,19806863202⟩⟩, ⟨⟨true,1654819419⟩,⟨true,1649255247⟩⟩,
        ⟨⟨false,178142240⟩,⟨false,178895894⟩⟩, ⟨⟨true,16475483⟩,⟨true,16374747⟩⟩,
        ⟨⟨false,1825845⟩,⟨false,1839248⟩⟩, ⟨⟨true,177467⟩,⟨true,175577⟩⟩,
        ⟨⟨false,19902⟩,⟨false,20304⟩⟩, ⟨⟨true,2092⟩,⟨true,1880⟩⟩,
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
        (hz : (⟨⟨false,652835028992⟩,⟨false,661424963584⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 1 bands d0 d1 θ :=
    enclose (p := 1) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,652835028992⟩,⟨false,661424963584⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z65B0
