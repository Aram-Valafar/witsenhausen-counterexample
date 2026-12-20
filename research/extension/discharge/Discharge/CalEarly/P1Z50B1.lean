import Discharge.CalEarly.P1Z50D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z50B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P1Z50D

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

private def midA : Iv := ⟨⟨false,7365417396339⟩,⟨false,7367047937353⟩⟩
private def halfA : Iv := ⟨⟨false,3667235773048⟩,⟨false,3667255497396⟩⟩
private def midB : Iv := ⟨⟨false,14832579660581⟩,⟨false,14834268847896⟩⟩
private def halfB : Iv := ⟨⟨false,3799926491189⟩,⟨false,3799965413152⟩⟩
private def midDiff : Iv := ⟨⟨true,7467220910546⟩,⟨true,7467162264239⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3709192771251⟩,⟨true,3709160210213⟩⟩,
    ⟨⟨false,128645735624⟩,⟨false,128645780388⟩⟩, ⟨⟨false,442179399⟩,⟨false,442271345⟩⟩,
    ⟨⟨true,20176620⟩,⟨true,20175601⟩⟩, ⟨⟨true,490172⟩,⟨true,490081⟩⟩,
    ⟨⟨false,23672⟩,⟨false,23678⟩⟩, ⟨⟨false,535⟩,⟨false,539⟩⟩, ⟨⟨true,15⟩,⟨true,13⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3709160667400⟩,⟨false,3709192327893⟩⟩,
    ⟨⟨false,129433526817⟩,⟨false,129433875393⟩⟩, ⟨⟨false,825343406⟩,⟨false,825423062⟩⟩,
    ⟨⟨true,15647919⟩,⟨true,15647083⟩⟩, ⟨⟨true,777887⟩,⟨true,777830⟩⟩,
    ⟨⟨false,14873⟩,⟨false,14879⟩⟩, ⟨⟨false,820⟩,⟨false,823⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,946935659734⟩,⟨false,947092819096⟩⟩, [
        ⟨⟨false,943057790595⟩,⟨false,943218676531⟩⟩,
        ⟨⟨true,83983464413⟩,⟨true,83933096381⟩⟩, ⟨⟨false,7729086140⟩,⟨false,7739090443⟩⟩,
        ⟨⟨true,735182629⟩,⟨true,733569236⟩⟩, ⟨⟨false,71456605⟩,⟨false,71692451⟩⟩,
        ⟨⟨true,7147427⟩,⟨true,7114713⟩⟩, ⟨⟨false,721413⟩,⟨false,725835⟩⟩,
        ⟨⟨true,74861⟩,⟨true,74246⟩⟩, ⟨⟨false,7722⟩,⟨false,7833⟩⟩, ⟨⟨true,844⟩,⟨true,793⟩⟩,
        ⟨⟨false,64⟩,⟨false,114⟩⟩, ⟨⟨true,38⟩,⟨false,10⟩⟩], [
        ⟨⟨false,946935659734⟩,⟨false,947092819096⟩⟩,
        ⟨⟨true,84351702936⟩,⟨true,84301019557⟩⟩, ⟨⟨false,7764929662⟩,⟨false,7775002661⟩⟩,
        ⟨⟨true,738763121⟩,⟨true,737138484⟩⟩, ⟨⟨false,71818563⟩,⟨false,72056062⟩⟩,
        ⟨⟨true,7184920⟩,⟨true,7151975⟩⟩, ⟨⟨false,725296⟩,⟨false,729749⟩⟩,
        ⟨⟨true,75274⟩,⟨true,74653⟩⟩, ⟨⟨false,7769⟩,⟨false,7877⟩⟩, ⟨⟨true,853⟩,⟨true,797⟩⟩,
        ⟨⟨false,64⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,10⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1625990442590⟩,⟨false,1626193828799⟩⟩, [
        ⟨⟨false,1621681426617⟩,⟨false,1621888184993⟩⟩,
        ⟨⟨true,105367266626⟩,⟨true,105284961811⟩⟩, ⟨⟨false,8589520374⟩,⟨false,8603034614⟩⟩,
        ⟨⟨true,773957238⟩,⟨true,772072231⟩⟩, ⟨⟨false,73281691⟩,⟨false,73537382⟩⟩,
        ⟨⟨true,7238579⟩,⟨true,7204427⟩⟩, ⟨⟨false,725920⟩,⟨false,730477⟩⟩,
        ⟨⟨true,75124⟩,⟨true,74459⟩⟩, ⟨⟨false,7715⟩,⟨false,7874⟩⟩, ⟨⟨true,876⟩,⟨true,777⟩⟩,
        ⟨⟨false,48⟩,⟨false,146⟩⟩, ⟨⟨true,70⟩,⟨false,26⟩⟩], [
        ⟨⟨false,1625990442590⟩,⟨false,1626193828799⟩⟩,
        ⟨⟨true,105754872890⟩,⟨true,105672178648⟩⟩, ⟨⟨false,8626278594⟩,⟨false,8639868287⟩⟩,
        ⟨⟨true,777583237⟩,⟨true,775686460⟩⟩, ⟨⟨false,73645914⟩,⟨false,73903303⟩⟩,
        ⟨⟨true,7276192⟩,⟨true,7241806⟩⟩, ⟨⟨false,729810⟩,⟨false,734397⟩⟩,
        ⟨⟨true,75537⟩,⟨true,74867⟩⟩, ⟨⟨false,7762⟩,⟨false,7918⟩⟩, ⟨⟨true,885⟩,⟨true,781⟩⟩,
        ⟨⟨false,48⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,26⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2062094801774⟩,⟨false,2062338898472⟩⟩, [
        ⟨⟨false,2057571519823⟩,⟨false,2057819072722⟩⟩,
        ⟨⟨true,93837746463⟩,⟨true,93733799144⟩⟩, ⟨⟨false,9017098865⟩,⟨false,9031935776⟩⟩,
        ⟨⟨true,755809417⟩,⟨true,753821761⟩⟩, ⟨⟨false,74110158⟩,⟨false,74373390⟩⟩,
        ⟨⟨true,7199021⟩,⟨true,7164303⟩⟩, ⟨⟨false,727852⟩,⟨false,732483⟩⟩,
        ⟨⟨true,75046⟩,⟨true,74332⟩⟩, ⟨⟨false,7702⟩,⟨false,7909⟩⟩, ⟨⟨true,892⟩,⟨true,745⟩⟩,
        ⟨⟨false,32⟩,⟨false,178⟩⟩, ⟨⟨true,86⟩,⟨false,58⟩⟩], [
        ⟨⟨false,2062094801774⟩,⟨false,2062338898472⟩⟩,
        ⟨⟨true,94216230656⟩,⟨true,94111928952⟩⟩, ⟨⟨false,9054272488⟩,⟨false,9069186774⟩⟩,
        ⟨⟨true,759415564⟩,⟨true,757415978⟩⟩, ⟨⟨false,74475358⟩,⟨false,74740302⟩⟩,
        ⟨⟨true,7236584⟩,⟨true,7201630⟩⟩, ⟨⟨false,731743⟩,⟨false,736406⟩⟩,
        ⟨⟨true,75459⟩,⟨true,74740⟩⟩, ⟨⟨false,7749⟩,⟨false,7953⟩⟩, ⟨⟨true,901⟩,⟨true,749⟩⟩,
        ⟨⟨false,32⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,58⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2312923055077⟩,⟨false,2313226294676⟩⟩, [
        ⟨⟨false,2307463309604⟩,⟨false,2307770648926⟩⟩,
        ⟨⟨true,72650023336⟩,⟨true,72531081428⟩⟩, ⟨⟨false,10884397963⟩,⟨false,10901138317⟩⟩,
        ⟨⟨true,585232770⟩,⟨true,583004395⟩⟩, ⟨⟨false,90197109⟩,⟨false,90497099⟩⟩,
        ⟨⟨true,5639195⟩,⟨true,5599164⟩⟩, ⟨⟨false,882679⟩,⟨false,888074⟩⟩,
        ⟨⟨true,59386⟩,⟨true,58541⟩⟩, ⟨⟨false,9296⟩,⟨false,9556⟩⟩, ⟨⟨true,747⟩,⟨true,552⟩⟩,
        ⟨⟨false,28⟩,⟨false,222⟩⟩, ⟨⟨true,102⟩,⟨false,90⟩⟩], [
        ⟨⟨false,2312923055077⟩,⟨false,2313226294676⟩⟩,
        ⟨⟨true,72942947410⟩,⟨true,72823683101⟩⟩, ⟨⟨false,10929646054⟩,⟨false,10946459045⟩⟩,
        ⟨⟨true,588056112⟩,⟨true,585814996⟩⟩, ⟨⟨false,90640010⟩,⟨false,90941928⟩⟩,
        ⟨⟨true,5668891⟩,⟨true,5628592⟩⟩, ⟨⟨false,887385⟩,⟨false,892812⟩⟩,
        ⟨⟨true,59713⟩,⟨true,58865⟩⟩, ⟨⟨false,9354⟩,⟨false,9608⟩⟩, ⟨⟨true,755⟩,⟨true,555⟩⟩,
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
    ⟨true, ⟨⟨false,1982459914254⟩,⟨false,1983113305078⟩⟩, [
        ⟨⟨false,1973878269896⟩,⟨false,1974527344603⟩⟩,
        ⟨⟨true,181104940457⟩,⟨true,180930586741⟩⟩,
        ⟨⟨false,17110520777⟩,⟨false,17141733570⟩⟩, ⟨⟨true,1667331305⟩,⟨true,1662526927⟩⟩,
        ⟨⟨false,165282810⟩,⟨false,165969117⟩⟩, ⟨⟨true,16843024⟩,⟨true,16748992⟩⟩,
        ⟨⟨false,1724318⟩,⟨false,1736900⟩⟩, ⟨⟨true,181521⟩,⟨true,179843⟩⟩,
        ⟨⟨false,18945⟩,⟨false,19198⟩⟩, ⟨⟨true,2066⟩,⟨true,1997⟩⟩,
        ⟨⟨false,194⟩,⟨false,244⟩⟩, ⟨⟨true,52⟩,⟨true,2⟩⟩], [
        ⟨⟨false,1982459914254⟩,⟨false,1983113305078⟩⟩,
        ⟨⟨true,181940146912⟩,⟨true,181764515685⟩⟩,
        ⟨⟨false,17193436930⟩,⟨false,17224876795⟩⟩, ⟨⟨true,1675769265⟩,⟨true,1670930225⟩⟩,
        ⟨⟨false,166148040⟩,⟨false,166839275⟩⟩, ⟨⟨true,16933958⟩,⟨true,16839247⟩⟩,
        ⟨⟨false,1733834⟩,⟨false,1746511⟩⟩, ⟨⟨true,182546⟩,⟨true,180855⟩⟩,
        ⟨⟨false,19055⟩,⟨false,19307⟩⟩, ⟨⟨true,2078⟩,⟨true,2008⟩⟩,
        ⟨⟨false,194⟩,⟨false,245⟩⟩, ⟨⟨true,52⟩,⟨true,2⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,2868712558584⟩,⟨false,2869613276941⟩⟩, [
        ⟨⟨false,2859492217202⟩,⟨false,2860387487739⟩⟩,
        ⟨⟨true,211438256574⟩,⟨true,211199442816⟩⟩,
        ⟨⟨false,18385185755⟩,⟨false,18422686259⟩⟩, ⟨⟨true,1726575118⟩,⟨true,1721285450⟩⟩,
        ⟨⟨false,168131871⟩,⟨false,168853681⟩⟩, ⟨⟨true,16988265⟩,⟨true,16891681⟩⟩,
        ⟨⟨false,1731612⟩,⟨false,1744404⟩⟩, ⟨⟨true,181938⟩,⟨true,180206⟩⟩,
        ⟨⟨false,18946⟩,⟨false,19247⟩⟩, ⟨⟨true,2098⟩,⟨true,1981⟩⟩,
        ⟨⟨false,178⟩,⟨false,276⟩⟩, ⟨⟨true,84⟩,⟨false,14⟩⟩], [
        ⟨⟨false,2868712558584⟩,⟨false,2869613276941⟩⟩,
        ⟨⟨true,212303053453⟩,⟨true,212062818485⟩⟩,
        ⟨⟨false,18469530036⟩,⟨false,18507270024⟩⟩, ⟨⟨true,1735085584⟩,⟨true,1729760301⟩⟩,
        ⟨⟨false,169000765⟩,⟨false,169727578⟩⟩, ⟨⟨true,17079394⟩,⟨true,16982127⟩⟩,
        ⟨⟨false,1741138⟩,⟨false,1754027⟩⟩, ⟨⟨true,182963⟩,⟨true,181218⟩⟩,
        ⟨⟨false,19056⟩,⟨false,19356⟩⟩, ⟨⟨true,2110⟩,⟨true,1992⟩⟩,
        ⟨⟨false,178⟩,⟨false,277⟩⟩, ⟨⟨true,84⟩,⟨false,14⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,3220684445066⟩,⟨false,3221703347744⟩⟩, [
        ⟨⟨false,3211313686394⟩,⟨false,3212327307967⟩⟩,
        ⟨⟨true,202991182462⟩,⟨true,202730024986⟩⟩,
        ⟨⟨false,18685213001⟩,⟨false,18723714148⟩⟩, ⟨⟨true,1714149349⟩,⟨true,1708793824⟩⟩,
        ⟨⟨false,168690578⟩,⟨false,169417219⟩⟩, ⟨⟨true,16961849⟩,⟨true,16864892⟩⟩,
        ⟨⟨false,1732888⟩,⟨false,1745743⟩⟩, ⟨⟨true,181892⟩,⟨true,180112⟩⟩,
        ⟨⟨false,18931⟩,⟨false,19280⟩⟩, ⟨⟨true,2114⟩,⟨true,1949⟩⟩,
        ⟨⟨false,162⟩,⟨false,308⟩⟩, ⟨⟨true,100⟩,⟨false,46⟩⟩], [
        ⟨⟨false,3220684445066⟩,⟨false,3221703347744⟩⟩,
        ⟨⟨true,203849736268⟩,⟨true,203587178386⟩⟩,
        ⟨⟨false,18769838351⟩,⟨false,18808578290⟩⟩, ⟨⟨true,1722646544⟩,⟨true,1717255325⟩⟩,
        ⟨⟨false,169560122⟩,⟨false,170291773⟩⟩, ⟨⟨true,17052947⟩,⟨true,16955303⟩⟩,
        ⟨⟨false,1742417⟩,⟨false,1755367⟩⟩, ⟨⟨true,182917⟩,⟨true,181124⟩⟩,
        ⟨⟨false,19041⟩,⟨false,19389⟩⟩, ⟨⟨true,2126⟩,⟨true,1960⟩⟩,
        ⟨⟨false,162⟩,⟨false,309⟩⟩, ⟨⟨true,100⟩,⟨false,46⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,3344861760638⟩,⟨false,3345947369115⟩⟩, [
        ⟨⟨false,3335046174740⟩,⟨false,3336126890118⟩⟩,
        ⟨⟨true,192721030501⟩,⟨true,192452440757⟩⟩,
        ⟨⟨false,19572064667⟩,⟨false,19611689542⟩⟩, ⟨⟨true,1634582268⟩,⟨true,1629101551⟩⟩,
        ⟨⟨false,176083109⟩,⟨false,176825071⟩⟩, ⟨⟨true,16253525⟩,⟨true,16154389⟩⟩,
        ⟨⟨false,1802576⟩,⟨false,1815758⟩⟩, ⟨⟨true,174895⟩,⟨true,173040⟩⟩,
        ⟨⟨false,19629⟩,⟨false,20028⟩⟩, ⟨⟨true,2062⟩,⟨true,1849⟩⟩,
        ⟨⟨false,149⟩,⟨false,344⟩⟩, ⟨⟨true,116⟩,⟨false,78⟩⟩], [
        ⟨⟨false,3344861760638⟩,⟨false,3345947369115⟩⟩,
        ⟨⟨true,193539678306⟩,⟨true,193269692850⟩⟩,
        ⟨⟨false,19660399117⟩,⟨false,19700262267⟩⟩, ⟨⟨true,1642723860⟩,⟨true,1637207482⟩⟩,
        ⟨⟨false,176987652⟩,⟨false,177734658⟩⟩, ⟨⟨true,16341104⟩,⟨true,16241268⟩⟩,
        ⟨⟨false,1812465⟩,⟨false,1825746⟩⟩, ⟨⟨true,175881⟩,⟨true,174014⟩⟩,
        ⟨⟨false,19742⟩,⟨false,20139⟩⟩, ⟨⟨true,2074⟩,⟨true,1860⟩⟩,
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
        (hz : (⟨⟨false,403726925824⟩,⟨false,412316860416⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 1 bands d0 d1 θ :=
    enclose (p := 1) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,403726925824⟩,⟨false,412316860416⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z50B1
