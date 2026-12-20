import Discharge.CalEarly.P2Z93D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z93B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P2Z93D

set_option maxHeartbeats 4000000
set_option maxRecDepth 12000
set_option Elab.async false

private def grid : List SN := [
    ⟨true,1099511627776⟩, ⟨true,1082331758592⟩, ⟨true,1065151889408⟩, ⟨true,1047972020224⟩,
    ⟨true,1030792151040⟩, ⟨true,1013612281856⟩, ⟨true,996432412672⟩, ⟨true,979252543488⟩,
    ⟨true,962072674304⟩, ⟨true,944892805120⟩, ⟨true,927712935936⟩, ⟨true,910533066752⟩,
    ⟨true,893353197568⟩, ⟨true,876173328384⟩, ⟨true,858993459200⟩, ⟨true,841813590016⟩,
    ⟨true,824633720832⟩, ⟨true,807453851648⟩, ⟨true,790273982464⟩, ⟨true,773094113280⟩,
    ⟨true,755914244096⟩, ⟨true,738734374912⟩, ⟨true,721554505728⟩, ⟨true,704374636544⟩,
    ⟨true,687194767360⟩, ⟨true,670014898176⟩, ⟨true,652835028992⟩, ⟨true,635655159808⟩,
    ⟨true,618475290624⟩, ⟨true,601295421440⟩, ⟨true,584115552256⟩, ⟨true,566935683072⟩,
    ⟨true,549755813888⟩, ⟨true,532575944704⟩, ⟨true,515396075520⟩, ⟨true,498216206336⟩,
    ⟨true,481036337152⟩, ⟨true,463856467968⟩, ⟨true,446676598784⟩, ⟨true,429496729600⟩,
    ⟨true,412316860416⟩, ⟨true,395136991232⟩, ⟨true,377957122048⟩, ⟨true,360777252864⟩,
    ⟨true,343597383680⟩, ⟨true,326417514496⟩, ⟨true,309237645312⟩, ⟨true,292057776128⟩,
    ⟨true,274877906944⟩, ⟨true,257698037760⟩, ⟨true,240518168576⟩, ⟨true,223338299392⟩,
    ⟨true,206158430208⟩, ⟨true,188978561024⟩, ⟨true,171798691840⟩, ⟨true,154618822656⟩,
    ⟨true,137438953472⟩, ⟨true,120259084288⟩, ⟨true,103079215104⟩, ⟨true,85899345920⟩,
    ⟨true,68719476736⟩, ⟨true,51539607552⟩, ⟨true,34359738368⟩, ⟨true,17179869184⟩,
    ⟨false,0⟩, ⟨false,17179869184⟩, ⟨false,34359738368⟩, ⟨false,51539607552⟩,
    ⟨false,68719476736⟩, ⟨false,85899345920⟩, ⟨false,103079215104⟩, ⟨false,120259084288⟩,
    ⟨false,137438953472⟩, ⟨false,154618822656⟩, ⟨false,171798691840⟩, ⟨false,188978561024⟩,
    ⟨false,206158430208⟩, ⟨false,223338299392⟩, ⟨false,240518168576⟩, ⟨false,257698037760⟩,
    ⟨false,274877906944⟩, ⟨false,292057776128⟩, ⟨false,309237645312⟩, ⟨false,326417514496⟩,
    ⟨false,343597383680⟩, ⟨false,360777252864⟩, ⟨false,377957122048⟩, ⟨false,395136991232⟩,
    ⟨false,412316860416⟩, ⟨false,429496729600⟩, ⟨false,446676598784⟩, ⟨false,463856467968⟩,
    ⟨false,481036337152⟩, ⟨false,498216206336⟩, ⟨false,515396075520⟩, ⟨false,532575944704⟩,
    ⟨false,549755813888⟩, ⟨false,566935683072⟩, ⟨false,584115552256⟩, ⟨false,601295421440⟩,
    ⟨false,618475290624⟩, ⟨false,635655159808⟩, ⟨false,652835028992⟩, ⟨false,670014898176⟩,
    ⟨false,687194767360⟩, ⟨false,704374636544⟩, ⟨false,721554505728⟩, ⟨false,738734374912⟩,
    ⟨false,755914244096⟩, ⟨false,773094113280⟩, ⟨false,790273982464⟩, ⟨false,807453851648⟩,
    ⟨false,824633720832⟩, ⟨false,841813590016⟩, ⟨false,858993459200⟩, ⟨false,876173328384⟩,
    ⟨false,893353197568⟩, ⟨false,910533066752⟩, ⟨false,927712935936⟩, ⟨false,944892805120⟩,
    ⟨false,962072674304⟩, ⟨false,979252543488⟩, ⟨false,996432412672⟩,
    ⟨false,1013612281856⟩, ⟨false,1030792151040⟩, ⟨false,1047972020224⟩,
    ⟨false,1065151889408⟩, ⟨false,1082331758592⟩, ⟨false,1099511627776⟩]

private def midA : Iv := ⟨⟨false,14923690160438⟩,⟨false,14925770296469⟩⟩
private def halfA : Iv := ⟨⟨false,3802031036741⟩,⟨false,3802079210904⟩⟩
private def midB : Iv := ⟨⟨false,22742608273132⟩,⟨false,22744804886291⟩⟩
private def halfB : Iv := ⟨⟨false,4016887075949⟩,⟨false,4016955378923⟩⟩
private def midDiff : Iv := ⟨⟨true,7819034589823⟩,⟨true,7818918112693⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3894488640815⟩,⟨true,3894423845776⟩⟩,
    ⟨⟨false,129452454746⟩,⟨false,129452889970⟩⟩, ⟨⟨false,829627090⟩,⟨false,829725239⟩⟩,
    ⟨⟨true,15604197⟩,⟨true,15603161⟩⟩, ⟨⟨true,780673⟩,⟨true,780604⟩⟩,
    ⟨⟨false,14800⟩,⟨false,14806⟩⟩, ⟨⟨false,825⟩,⟨false,828⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3894426127821⟩,⟨false,3894486391154⟩⟩,
    ⟨⟨false,132074245511⟩,⟨false,132075247343⟩⟩, ⟨⟨false,1182320294⟩,⟨false,1182418231⟩⟩,
    ⟨⟨true,13610738⟩,⟨true,13610593⟩⟩, ⟨⟨true,1050307⟩,⟨true,1050208⟩⟩,
    ⟨⟨false,10872⟩,⟨false,10877⟩⟩, ⟨⟨false,1369⟩,⟨false,1373⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1188192967521⟩,⟨false,1188532911164⟩⟩, [
        ⟨⟨false,1181809189909⟩,⟨false,1182153439332⟩⟩,
        ⟨⟨true,122323912609⟩,⟨true,122209899754⟩⟩,
        ⟨⟨false,12717773326⟩,⟨false,12738359227⟩⟩, ⟨⟨true,1334751945⟩,⟨true,1331624589⟩⟩,
        ⟨⟨false,140256487⟩,⟨false,140694477⟩⟩, ⟨⟨true,14915399⟩,⟨true,14856816⟩⟩,
        ⟨⟨false,1582224⟩,⟨false,1589863⟩⟩, ⟨⟨true,170354⟩,⟨true,169354⟩⟩,
        ⟨⟨false,18201⟩,⟨false,18355⟩⟩, ⟨⟨true,2004⟩,⟨true,1947⟩⟩,
        ⟨⟨false,189⟩,⟨false,239⟩⟩, ⟨⟨true,49⟩,⟨false,1⟩⟩], [
        ⟨⟨false,1188192967521⟩,⟨false,1188532911164⟩⟩,
        ⟨⟨true,122992390941⟩,⟨true,122878337668⟩⟩,
        ⟨⟨false,12788180174⟩,⟨false,12808825027⟩⟩, ⟨⟨true,1342222442⟩,⟨true,1339082727⟩⟩,
        ⟨⟨false,141050797⟩,⟨false,141490790⟩⟩, ⟨⟨true,15000723⟩,⟨true,14941843⟩⟩,
        ⟨⟨false,1591372⟩,⟨false,1599049⟩⟩, ⟨⟨true,171348⟩,⟨true,170343⟩⟩,
        ⟨⟨false,18307⟩,⟨false,18464⟩⟩, ⟨⟨true,2019⟩,⟨true,1957⟩⟩,
        ⟨⟨false,190⟩,⟨false,239⟩⟩, ⟨⟨true,49⟩,⟨false,1⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,2001785477439⟩,⟨false,2002306342978⟩⟩, [
        ⟨⟨false,1993107313389⟩,⟨false,1993634908094⟩⟩,
        ⟨⟨true,182941732999⟩,⟨true,182759794609⟩⟩,
        ⟨⟨false,17292550193⟩,⟨false,17322728914⟩⟩, ⟨⟨true,1685538634⟩,⟨true,1681309730⟩⟩,
        ⟨⟨false,167278331⟩,⟨false,167832034⟩⟩, ⟨⟨true,17036274⟩,⟨true,16966084⟩⟩,
        ⟨⟨false,1748383⟩,⟨false,1757183⟩⟩, ⟨⟨true,183681⟩,⟨true,182541⟩⟩,
        ⟨⟨false,19237⟩,⟨false,19445⟩⟩, ⟨⟨true,2113⟩,⟨true,2007⟩⟩,
        ⟨⟨false,175⟩,⟨false,273⟩⟩, ⟨⟨true,81⟩,⟨false,17⟩⟩], [
        ⟨⟨false,2001785477439⟩,⟨false,2002306342978⟩⟩,
        ⟨⟨true,183785595098⟩,⟨true,183603613725⟩⟩,
        ⟨⟨false,17376509901⟩,⟨false,17406763243⟩⟩, ⟨⟨true,1694069573⟩,⟨true,1689825807⟩⟩,
        ⟨⟨false,168155991⟩,⟨false,168711998⟩⟩, ⟨⟨true,17128256⟩,⟨true,17057730⟩⟩,
        ⟨⟨false,1758065⟩,⟨false,1766903⟩⟩, ⟨⟨true,184716⟩,⟨true,183572⟩⟩,
        ⟨⟨false,19345⟩,⟨false,19558⟩⟩, ⟨⟨true,2128⟩,⟨true,2017⟩⟩,
        ⟨⟨false,176⟩,⟨false,273⟩⟩, ⟨⟨true,81⟩,⟨false,17⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2542510064705⟩,⟨false,2543117033996⟩⟩, [
        ⟨⟨false,2533248301753⟩,⟨false,2533863029993⟩⟩,
        ⟨⟨true,207643582612⟩,⟨true,207421234754⟩⟩,
        ⟨⟨false,18456098739⟩,⟨false,18490104565⟩⟩, ⟨⟨true,1742334774⟩,⟨true,1737817549⟩⟩,
        ⟨⟨false,170091497⟩,⟨false,170665144⟩⟩, ⟨⟨true,17180610⟩,⟨true,17109070⟩⟩,
        ⟨⟨false,1755761⟩,⟨false,1764683⟩⟩, ⟨⟨true,184097⟩,⟨true,182906⟩⟩,
        ⟨⟨false,19237⟩,⟨false,19493⟩⟩, ⟨⟨true,2145⟩,⟨true,1991⟩⟩,
        ⟨⟨false,159⟩,⟨false,305⟩⟩, ⟨⟨true,113⟩,⟨false,33⟩⟩], [
        ⟨⟨false,2542510064705⟩,⟨false,2543117033996⟩⟩,
        ⟨⟨true,208515790530⟩,⟨true,208293395869⟩⟩,
        ⟨⟨false,18541469418⟩,⟨false,18575552910⟩⟩, ⟨⟨true,1750937745⟩,⟨true,1746405357⟩⟩,
        ⟨⟨false,170972866⟩,⟨false,171548840⟩⟩, ⟨⟨true,17272790⟩,⟨true,17200909⟩⟩,
        ⟨⟨false,1765454⟩,⟨false,1774411⟩⟩, ⟨⟨true,185134⟩,⟨true,183938⟩⟩,
        ⟨⟨false,19345⟩,⟨false,19606⟩⟩, ⟨⟨true,2160⟩,⟨true,2001⟩⟩,
        ⟨⟨false,160⟩,⟨false,305⟩⟩, ⟨⟨true,113⟩,⟨false,33⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2891324514026⟩,⟨false,2891965210927⟩⟩, [
        ⟨⟨false,2882002730510⟩,⟨false,2882651379240⟩⟩,
        ⟨⟨true,213417282656⟩,⟨true,213170651924⟩⟩,
        ⟨⟨false,18575430793⟩,⟨false,18610435406⟩⟩, ⟨⟨true,1745113361⟩,⟨true,1740560756⟩⟩,
        ⟨⟨false,170158204⟩,⟨false,170733102⟩⟩, ⟨⟨true,17182355⟩,⟨true,17110732⟩⟩,
        ⟨⟨false,1755784⟩,⟨false,1764755⟩⟩, ⟨⟨true,184129⟩,⟨true,182890⟩⟩,
        ⟨⟨false,19221⟩,⟨false,19525⟩⟩, ⟨⟨true,2177⟩,⟨true,1975⟩⟩,
        ⟨⟨false,143⟩,⟨false,337⟩⟩, ⟨⟨true,145⟩,⟨false,49⟩⟩], [
        ⟨⟨false,2891324514026⟩,⟨false,2891965210927⟩⟩,
        ⟨⟨true,214290872595⟩,⟨true,214044192321⟩⟩,
        ⟨⟨false,18660835022⟩,⟨false,18695917544⟩⟩, ⟨⟨true,1753717189⟩,⟨true,1749149406⟩⟩,
        ⟨⟨false,171039594⟩,⟨false,171616818⟩⟩, ⟨⟨true,17274535⟩,⟨true,17202573⟩⟩,
        ⟨⟨false,1765477⟩,⟨false,1774483⟩⟩, ⟨⟨true,185166⟩,⟨true,183922⟩⟩,
        ⟨⟨false,19329⟩,⟨false,19638⟩⟩, ⟨⟨true,2192⟩,⟨true,1985⟩⟩,
        ⟨⟨false,144⟩,⟨false,337⟩⟩, ⟨⟨true,145⟩,⟨false,49⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,3109722012118⟩,⟨false,3110384666650⟩⟩, [
        ⟨⟨false,3100374342748⟩,⟨false,3101045079687⟩⟩,
        ⟨⟨true,210620018327⟩,⟨true,210358476513⟩⟩,
        ⟨⟨false,18626857589⟩,⟨false,18662278635⟩⟩, ⟨⟨true,1744033248⟩,⟨true,1739467377⟩⟩,
        ⟨⟨false,170182572⟩,⟨false,170757927⟩⟩, ⟨⟨true,17181797⟩,⟨true,17110118⟩⟩,
        ⟨⟨false,1755779⟩,⟨false,1764798⟩⟩, ⟨⟨true,184145⟩,⟨true,182858⟩⟩,
        ⟨⟨false,19205⟩,⟨false,19557⟩⟩, ⟨⟨true,2193⟩,⟨true,1943⟩⟩,
        ⟨⟨false,127⟩,⟨false,369⟩⟩, ⟨⟨true,161⟩,⟨false,81⟩⟩], [
        ⟨⟨false,3109722012118⟩,⟨false,3110384666650⟩⟩,
        ⟨⟨true,211493063137⟩,⟨true,211231475156⟩⟩,
        ⟨⟨false,18712274088⟩,⟨false,18747773104⟩⟩, ⟨⟨true,1752636787⟩,⟨true,1748055733⟩⟩,
        ⟨⟨false,171063969⟩,⟨false,171641651⟩⟩, ⟨⟨true,17273977⟩,⟨true,17201959⟩⟩,
        ⟨⟨false,1765472⟩,⟨false,1774526⟩⟩, ⟨⟨true,185182⟩,⟨true,183890⟩⟩,
        ⟨⟨false,19313⟩,⟨false,19670⟩⟩, ⟨⟨true,2208⟩,⟨true,1953⟩⟩,
        ⟨⟨false,128⟩,⟨false,369⟩⟩, ⟨⟨true,161⟩,⟨false,81⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩,
        ⟨⟨true,144⟩,⟨false,96⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,3242441021395⟩,⟨false,3243127881081⟩⟩, [
        ⟨⟨false,3232969176266⟩,⟨false,3233664448198⟩⟩,
        ⟨⟨true,205003263762⟩,⟨true,204732328895⟩⟩,
        ⟨⟨false,18874385831⟩,⟨false,18910526036⟩⟩, ⟨⟨true,1732722191⟩,⟨true,1728106863⟩⟩,
        ⟨⟨false,170716279⟩,⟨false,171294952⟩⟩, ⟨⟨true,17155924⟩,⟨true,17083998⟩⟩,
        ⟨⟨false,1757043⟩,⟨false,1766119⟩⟩, ⟨⟨true,184103⟩,⟨true,182768⟩⟩,
        ⟨⟨false,19189⟩,⟨false,19589⟩⟩, ⟨⟨true,2209⟩,⟨true,1911⟩⟩,
        ⟨⟨false,111⟩,⟨false,401⟩⟩, ⟨⟨true,177⟩,⟨false,113⟩⟩], [
        ⟨⟨false,3242441021395⟩,⟨false,3243127881081⟩⟩,
        ⟨⟨true,205870633158⟩,⟨true,205599660683⟩⟩,
        ⟨⟨false,18960070248⟩,⟨false,18996288277⟩⟩, ⟨⟨true,1741312743⟩,⟨true,1736682192⟩⟩,
        ⟨⟨false,171598322⟩,⟨false,172179323⟩⟩, ⟨⟨true,17248070⟩,⟨true,17175809⟩⟩,
        ⟨⟨false,1766738⟩,⟨false,1775849⟩⟩, ⟨⟨true,185140⟩,⟨true,183800⟩⟩,
        ⟨⟨false,19297⟩,⟨false,19702⟩⟩, ⟨⟨true,2224⟩,⟨true,1921⟩⟩,
        ⟨⟨false,112⟩,⟨false,401⟩⟩, ⟨⟨true,177⟩,⟨false,113⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩,
        ⟨⟨true,160⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,3320724023862⟩,⟨false,3321431674536⟩⟩, [
        ⟨⟨false,3311045801827⟩,⟨false,3311762181831⟩⟩,
        ⟨⟨true,199374588143⟩,⟨true,199097626229⟩⟩,
        ⟨⟨false,19285854634⟩,⟨false,19322782687⟩⟩, ⟨⟨true,1702227081⟩,⟨true,1697530742⟩⟩,
        ⟨⟨false,173006190⟩,⟨false,173593069⟩⟩, ⟨⟨true,16981823⟩,⟨true,16909062⟩⟩,
        ⟨⟨false,1770421⟩,⟨false,1779609⟩⟩, ⟨⟨true,183085⟩,⟨true,181696⟩⟩,
        ⟨⟨false,19248⟩,⟨false,19696⟩⟩, ⟨⟨true,2224⟩,⟨true,1878⟩⟩, ⟨⟨false,95⟩,⟨false,433⟩⟩,
        ⟨⟨true,193⟩,⟨false,145⟩⟩], [
        ⟨⟨false,3320724023862⟩,⟨false,3321431674536⟩⟩,
        ⟨⟨true,200226663217⟩,⟨true,199949673077⟩⟩,
        ⟨⟨false,19372687733⟩,⟨false,19409693618⟩⟩, ⟨⟨true,1710730278⟩,⟨true,1706018644⟩⟩,
        ⟨⟨false,173894956⟩,⟨false,174484172⟩⟩, ⟨⟨true,17073450⟩,⟨true,17000348⟩⟩,
        ⟨⟨false,1780155⟩,⟨false,1789381⟩⟩, ⟨⟨true,184119⟩,⟨true,182724⟩⟩,
        ⟨⟨false,19356⟩,⟨false,19809⟩⟩, ⟨⟨true,2239⟩,⟨true,1888⟩⟩, ⟨⟨false,96⟩,⟨false,433⟩⟩,
        ⟨⟨true,193⟩,⟨false,145⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩, ⟨⟨true,176⟩,⟨false,160⟩⟩,
        ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,3365541834566⟩,⟨false,3366265178983⟩⟩, [
        ⟨⟨false,3355629154822⟩,⟨false,3356361455525⟩⟩,
        ⟨⟨true,194827195594⟩,⟨true,194546328170⟩⟩,
        ⟨⟨false,19752932556⟩,⟨false,19790557567⟩⟩, ⟨⟨true,1653912149⟩,⟨true,1649115843⟩⟩,
        ⟨⟨false,178038828⟩,⟨false,178638849⟩⟩, ⟨⟨true,16454075⟩,⟨true,16379560⟩⟩,
        ⟨⟨false,1826114⟩,⟨false,1835556⟩⟩, ⟨⟨true,177188⟩,⟨true,175727⟩⟩,
        ⟨⟨false,19858⟩,⟨false,20356⟩⟩, ⟨⟨true,2179⟩,⟨true,1785⟩⟩, ⟨⟨false,80⟩,⟨false,466⟩⟩,
        ⟨⟨true,209⟩,⟨false,177⟩⟩], [
        ⟨⟨false,3365541834566⟩,⟨false,3366265178983⟩⟩,
        ⟨⟨true,195655018503⟩,⟨true,195374129887⟩⟩,
        ⟨⟨false,19842291930⟩,⟨false,19879995407⟩⟩, ⟨⟨true,1662150385⟩,⟨true,1657338596⟩⟩,
        ⟨⟨false,178955564⟩,⟨false,179557958⟩⟩, ⟨⟨true,16542732⟩,⟨true,16467869⟩⟩,
        ⟨⟨false,1836169⟩,⟨false,1845647⟩⟩, ⟨⟨true,178188⟩,⟨true,176721⟩⟩,
        ⟨⟨false,19968⟩,⟨false,20472⟩⟩, ⟨⟨true,2193⟩,⟨true,1793⟩⟩, ⟨⟨false,81⟩,⟨false,466⟩⟩,
        ⟨⟨true,209⟩,⟨false,177⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩, ⟨⟨true,192⟩,⟨false,192⟩⟩,
        ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 (grid.drop 112) = accA112 := by
    decide +kernel

private theorem integralA :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R BandAcc.zero (grid.drop 0) = accA112 :=
    joinBand grid 0 stepA0 <|
    joinBand grid 16 stepA16 <|
    joinBand grid 32 stepA32 <|
    joinBand grid 48 stepA48 <|
    joinBand grid 64 stepA64 <|
    joinBand grid 80 stepA80 <|
    joinBand grid 96 stepA96 <|
    stepA112

private def accB0 : BandAcc :=
    ⟨true, ⟨⟨false,3204146074503⟩,⟨false,3205523043551⟩⟩, [
        ⟨⟨false,3186053763277⟩,⟨false,3187437027148⟩⟩,
        ⟨⟨true,338206025664⟩,⟨true,337841993032⟩⟩,
        ⟨⟨false,36041807038⟩,⟨false,36105428966⟩⟩, ⟨⟨true,3877232188⟩,⟨true,3867573175⟩⟩,
        ⟨⟨false,417352999⟩,⟨false,418719594⟩⟩, ⟨⟨true,45463359⟩,⟨true,45277842⟩⟩,
        ⟨⟨false,4936984⟩,⟨false,4961529⟩⟩, ⟨⟨true,544089⟩,⟨true,540871⟩⟩,
        ⟨⟨false,59506⟩,⟨false,59949⟩⟩, ⟨⟨true,6648⟩,⟨true,6560⟩⟩,
        ⟨⟨false,707⟩,⟨false,762⟩⟩, ⟨⟨true,106⟩,⟨true,56⟩⟩], [
        ⟨⟨false,3204146074503⟩,⟨false,3205523043551⟩⟩,
        ⟨⟨true,340148281755⟩,⟨true,339783503215⟩⟩,
        ⟨⟨false,36251323563⟩,⟨false,36315188247⟩⟩, ⟨⟨true,3900007870⟩,⟨true,3890303948⟩⟩,
        ⟨⟨false,419831588⟩,⟨false,421205218⟩⟩, ⟨⟨true,45735936⟩,⟨true,45549403⟩⟩,
        ⟨⟨false,4966871⟩,⟨false,4991553⟩⟩, ⟨⟨true,547409⟩,⟨true,544176⟩⟩,
        ⟨⟨false,59872⟩,⟨false,60317⟩⟩, ⟨⟨true,6690⟩,⟨true,6602⟩⟩,
        ⟨⟨false,711⟩,⟨false,767⟩⟩, ⟨⟨true,107⟩,⟨true,57⟩⟩, ⟨⟨true,13⟩,⟨false,37⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,4870563202249⟩,⟨false,4872537809887⟩⟩, [
        ⟨⟨false,4847482903957⟩,⟨false,4849467090155⟩⟩,
        ⟨⟨true,466165745265⟩,⟨true,465641262394⟩⟩,
        ⟨⟨false,45987810372⟩,⟨false,46073601712⟩⟩, ⟨⟨true,4662401137⟩,⟨true,4650174027⟩⟩,
        ⟨⟨false,479563982⟩,⟨false,481205147⟩⟩, ⟨⟨true,50483460⟩,⟨true,50269830⟩⟩,
        ⟨⟨false,5340990⟩,⟨false,5368365⟩⟩, ⟨⟨true,577330⟩,⟨true,573810⟩⟩,
        ⟨⟨false,62193⟩,⟨false,62702⟩⟩, ⟨⟨true,6901⟩,⟨true,6761⟩⟩,
        ⟨⟨false,704⟩,⟨false,807⟩⟩, ⟨⟨true,138⟩,⟨true,40⟩⟩], [
        ⟨⟨false,4870563202249⟩,⟨false,4872537809887⟩⟩,
        ⟨⟨true,468500648584⟩,⟨true,467975262626⟩⟩,
        ⟨⟨false,46228527834⟩,⟨false,46314609718⟩⟩, ⟨⟨true,4687687402⟩,⟨true,4675408535⟩⟩,
        ⟨⟨false,482245209⟩,⟨false,483894230⟩⟩, ⟨⟨true,50772656⟩,⟨true,50557920⟩⟩,
        ⟨⟨false,5372237⟩,⟨false,5399755⟩⟩, ⟨⟨true,580768⟩,⟨true,577224⟩⟩,
        ⟨⟨false,62570⟩,⟨false,63080⟩⟩, ⟨⟨true,6943⟩,⟨true,6804⟩⟩,
        ⟨⟨false,708⟩,⟨false,812⟩⟩, ⟨⟨true,139⟩,⟨true,41⟩⟩, ⟨⟨true,29⟩,⟨false,69⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,5708869531438⟩,⟨false,5711085797134⟩⟩, [
        ⟨⟨false,5684811083397⟩,⟨false,5687038102583⟩⟩,
        ⟨⟨true,506031052880⟩,⟨true,505436940619⟩⟩,
        ⟨⟨false,47938364929⟩,⟨false,48030757451⟩⟩, ⟨⟨true,4761115406⟩,⟨true,4748379042⟩⟩,
        ⟨⟨false,484622435⟩,⟨false,486299825⟩⟩, ⟨⟨true,50751528⟩,⟨true,50535396⟩⟩,
        ⟨⟨false,5355142⟩,⟨false,5382712⟩⟩, ⟨⟨true,578129⟩,⟨true,574555⟩⟩,
        ⟨⟨false,62213⟩,⟨false,62770⟩⟩, ⟨⟨true,6933⟩,⟨true,6745⟩⟩,
        ⟨⟨false,688⟩,⟨false,839⟩⟩, ⟨⟨true,170⟩,⟨true,24⟩⟩], [
        ⟨⟨false,5708869531438⟩,⟨false,5711085797134⟩⟩,
        ⟨⟨true,508415235307⟩,⟨true,507820187985⟩⟩,
        ⟨⟨false,48181619107⟩,⟨false,48274308855⟩⟩, ⟨⟨true,4786535493⟩,⟨true,4773746741⟩⟩,
        ⟨⟨false,487310767⟩,⟨false,488996063⟩⟩, ⟨⟨true,51041112⟩,⟨true,50823872⟩⟩,
        ⟨⟨false,5386410⟩,⟨false,5414122⟩⟩, ⟨⟨true,581568⟩,⟨true,577969⟩⟩,
        ⟨⟨false,62590⟩,⟨false,63148⟩⟩, ⟨⟨true,6975⟩,⟨true,6788⟩⟩,
        ⟨⟨false,692⟩,⟨false,844⟩⟩, ⟨⟨true,171⟩,⟨true,25⟩⟩, ⟨⟨true,45⟩,⟨false,101⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,6116784170269⟩,⟨false,6119089623876⟩⟩, [
        ⟨⟨false,6092645619392⟩,⟨false,6094962000417⟩⟩,
        ⟨⟨true,513344294018⟩,⟨true,512720042829⟩⟩,
        ⟨⟨false,48097717411⟩,⟨false,48191419733⟩⟩, ⟨⟨true,4764990810⟩,⟨true,4752205692⟩⟩,
        ⟨⟨false,484719229⟩,⟨false,486398397⟩⟩, ⟨⟨true,50754140⟩,⟨true,50537910⟩⟩,
        ⟨⟨false,5355189⟩,⟨false,5382809⟩⟩, ⟨⟨true,578161⟩,⟨true,574539⟩⟩,
        ⟨⟨false,62197⟩,⟨false,62802⟩⟩, ⟨⟨true,6965⟩,⟨true,6729⟩⟩,
        ⟨⟨false,672⟩,⟨false,871⟩⟩, ⟨⟨true,202⟩,⟨true,8⟩⟩], [
        ⟨⟨false,6116784170269⟩,⟨false,6119089623876⟩⟩,
        ⟨⟨true,515730404948⟩,⟨true,515105213334⟩⟩,
        ⟨⟨false,48341020241⟩,⟨false,48435020184⟩⟩, ⟨⟨true,4790412187⟩,⟨true,4777574666⟩⟩,
        ⟨⟨false,487407593⟩,⟨false,489094669⟩⟩, ⟨⟨true,51043725⟩,⟨true,50826388⟩⟩,
        ⟨⟨false,5386457⟩,⟨false,5414219⟩⟩, ⟨⟨true,581600⟩,⟨true,577953⟩⟩,
        ⟨⟨false,62574⟩,⟨false,63180⟩⟩, ⟨⟨true,7007⟩,⟨true,6772⟩⟩,
        ⟨⟨false,676⟩,⟨false,876⟩⟩, ⟨⟨true,203⟩,⟨true,9⟩⟩, ⟨⟨true,61⟩,⟨false,133⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,6308769010507⟩,⟨false,6311117653979⟩⟩, [
        ⟨⟨false,6284609441873⟩,⟨false,6286969119161⟩⟩,
        ⟨⟨true,511038162408⟩,⟨true,510400643406⟩⟩,
        ⟨⟨false,48139479344⟩,⟨false,48233506188⟩⟩, ⟨⟨true,4764119338⟩,⟨true,4751324112⟩⟩,
        ⟨⟨false,484738860⟩,⟨false,486418387⟩⟩, ⟨⟨true,50753694⟩,⟨true,50537412⟩⟩,
        ⟨⟨false,5355180⟩,⟨false,5382849⟩⟩, ⟨⟨true,578178⟩,⟨true,574508⟩⟩,
        ⟨⟨false,62181⟩,⟨false,62834⟩⟩, ⟨⟨true,6982⟩,⟨true,6698⟩⟩,
        ⟨⟨false,656⟩,⟨false,903⟩⟩, ⟨⟨true,219⟩,⟨false,23⟩⟩], [
        ⟨⟨false,6308769010507⟩,⟨false,6311117653979⟩⟩,
        ⟨⟨true,513423833755⟩,⟨true,512785376856⟩⟩,
        ⟨⟨false,48382792079⟩,⟨false,48477116550⟩⟩, ⟨⟨true,4789540483⟩,⟨true,4776692851⟩⟩,
        ⟨⟨false,487427231⟩,⟨false,489114666⟩⟩, ⟨⟨true,51043279⟩,⟨true,50825890⟩⟩,
        ⟨⟨false,5386448⟩,⟨false,5414259⟩⟩, ⟨⟨true,581617⟩,⟨true,577922⟩⟩,
        ⟨⟨false,62558⟩,⟨false,63212⟩⟩, ⟨⟨true,7024⟩,⟨true,6741⟩⟩,
        ⟨⟨false,660⟩,⟨false,908⟩⟩, ⟨⟨true,220⟩,⟨false,22⟩⟩, ⟨⟨true,77⟩,⟨false,165⟩⟩,
        ⟨⟨true,145⟩,⟨false,95⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,6396164854167⟩,⟨false,6398542283222⟩⟩, [
        ⟨⟨false,6371923936295⟩,⟨false,6374312612001⟩⟩,
        ⟨⟨true,507351316449⟩,⟨true,506707771302⟩⟩,
        ⟨⟨false,48301641419⟩,⟨false,48396139638⟩⟩, ⟨⟨true,4756708124⟩,⟨true,4743882973⟩⟩,
        ⟨⟨false,485089329⟩,⟨false,486770863⟩⟩, ⟨⟨true,50736633⟩,⟨true,50520195⟩⟩,
        ⟨⟨false,5356007⟩,⟨false,5383734⟩⟩, ⟨⟨true,578159⟩,⟨true,574440⟩⟩,
        ⟨⟨false,62165⟩,⟨false,62866⟩⟩, ⟨⟨true,6998⟩,⟨true,6666⟩⟩,
        ⟨⟨false,640⟩,⟨false,935⟩⟩, ⟨⟨true,235⟩,⟨false,55⟩⟩], [
        ⟨⟨false,6396164854167⟩,⟨false,6398542283222⟩⟩,
        ⟨⟨true,509733270325⟩,⟨true,509088791773⟩⟩,
        ⟨⟨false,48545130041⟩,⟨false,48639925801⟩⟩, ⟨⟨true,4782120698⟩,⟨true,4769243136⟩⟩,
        ⟨⟨false,487778131⟩,⟨false,489467568⟩⟩, ⟨⟨true,51026197⟩,⟨true,50808650⟩⟩,
        ⟨⟨false,5387278⟩,⟨false,5415146⟩⟩, ⟨⟨true,581598⟩,⟨true,577854⟩⟩,
        ⟨⟨false,62542⟩,⟨false,63244⟩⟩, ⟨⟨true,7040⟩,⟨true,6709⟩⟩,
        ⟨⟨false,644⟩,⟨false,940⟩⟩, ⟨⟨true,236⟩,⟨false,54⟩⟩, ⟨⟨true,93⟩,⟨false,197⟩⟩,
        ⟨⟨true,161⟩,⟨false,127⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,6434647205264⟩,⟨false,6437041400896⟩⟩, [
        ⟨⟨false,6410303121980⟩,⟨false,6412708710990⟩⟩,
        ⟨⟨true,504561223748⟩,⟨true,503914822964⟩⟩,
        ⟨⟨false,48507339939⟩,⟨false,48602224867⟩⟩, ⟨⟨true,4741327700⟩,⟨true,4728462001⟩⟩,
        ⟨⟨false,486255256⟩,⟨false,487940699⟩⟩, ⟨⟨true,50647101⟩,⟨true,50430252⟩⟩,
        ⟨⟨false,5362951⟩,⟨false,5390757⟩⟩, ⟨⟨true,577635⟩,⟨true,573864⟩⟩,
        ⟨⟨false,62184⟩,⟨false,62933⟩⟩, ⟨⟨true,7014⟩,⟨true,6634⟩⟩,
        ⟨⟨false,624⟩,⟨false,967⟩⟩, ⟨⟨true,251⟩,⟨false,87⟩⟩], [
        ⟨⟨false,6434647205264⟩,⟨false,6437041400896⟩⟩,
        ⟨⟨true,506935463942⟩,⟨true,506288133970⟩⟩,
        ⟨⟨false,48751413316⟩,⟨false,48846595901⟩⟩, ⟨⟨true,4766695353⟩,⟨true,4753777209⟩⟩,
        ⟨⟨false,488947555⟩,⟨false,490640902⟩⟩, ⟨⟨true,50936390⟩,⟨true,50718431⟩⟩,
        ⟨⟨false,5394242⟩,⟨false,5422191⟩⟩, ⟨⟨true,581072⟩,⟨true,577275⟩⟩,
        ⟨⟨false,62561⟩,⟨false,63311⟩⟩, ⟨⟨true,7056⟩,⟨true,6677⟩⟩,
        ⟨⟨false,628⟩,⟨false,972⟩⟩, ⟨⟨true,252⟩,⟨false,86⟩⟩, ⟨⟨true,109⟩,⟨false,229⟩⟩,
        ⟨⟨true,177⟩,⟨false,159⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,6451037217850⟩,⟨false,6453440328724⟩⟩, [
        ⟨⟨false,6426604991898⟩,⟨false,6429019567791⟩⟩,
        ⟨⟨true,502875258190⟩,⟨true,502227289323⟩⟩,
        ⟨⟨false,48682938505⟩,⟨false,48778077627⟩⟩, ⟨⟨true,4722908092⟩,⟨true,4710004721⟩⟩,
        ⟨⟨false,488201244⟩,⟨false,489891753⟩⟩, ⟨⟨true,50440069⟩,⟨true,50222551⟩⟩,
        ⟨⟨false,5385109⟩,⟨false,5413040⟩⟩, ⟨⟨true,575267⟩,⟨true,571439⟩⟩,
        ⟨⟨false,62420⟩,⟨false,63217⟩⟩, ⟨⟨true,7010⟩,⟨true,6582⟩⟩,
        ⟨⟨false,608⟩,⟨false,999⟩⟩, ⟨⟨true,267⟩,⟨false,119⟩⟩], [
        ⟨⟨false,6451037217850⟩,⟨false,6453440328724⟩⟩,
        ⟨⟨true,505240251687⟩,⟨true,504591356651⟩⟩,
        ⟨⟨false,48927988737⟩,⟨false,49023425890⟩⟩, ⟨⟨true,4748171806⟩,⟨true,4735215900⟩⟩,
        ⟨⟨false,490904677⟩,⟨false,492603104⟩⟩, ⟨⟨true,50728159⟩,⟨true,50509529⟩⟩,
        ⟨⟨false,5416531⟩,⟨false,5444606⟩⟩, ⟨⟨true,578688⟩,⟨true,574835⟩⟩,
        ⟨⟨false,62797⟩,⟨false,63596⟩⟩, ⟨⟨true,7052⟩,⟨true,6625⟩⟩,
        ⟨⟨false,612⟩,⟨false,1004⟩⟩, ⟨⟨true,268⟩,⟨false,118⟩⟩, ⟨⟨true,125⟩,⟨false,261⟩⟩,
        ⟨⟨true,193⟩,⟨false,191⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 (grid.drop 112) = accB112 := by
    decide +kernel

private theorem integralB :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R BandAcc.zero (grid.drop 0) = accB112 :=
    joinBand grid 0 stepB0 <|
    joinBand grid 16 stepB16 <|
    joinBand grid 32 stepB32 <|
    joinBand grid 48 stepB48 <|
    joinBand grid 64 stepB64 <|
    joinBand grid 80 stepB80 <|
    joinBand grid 96 stepB96 <|
    stepB112

theorem enclosed {θ : ℝ}
        (hz : (⟨⟨false,866922629593⟩,⟨false,877494856783⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 2 bands d0 d1 θ :=
    enclose (p := 2) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,866922629593⟩,⟨false,877494856783⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA112) (ab := accB112)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z93B0
