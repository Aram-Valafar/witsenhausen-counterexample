import Discharge.CalEarly.P2Z103D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z103B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P2Z103D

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

private def midA : Iv := ⟨⟨false,14965297742842⟩,⟨false,14967378397011⟩⟩
private def halfA : Iv := ⟨⟨false,3802995645773⟩,⟨false,3803043943452⟩⟩
private def midB : Iv := ⟨⟨false,22786547361347⟩,⟨false,22788744713671⟩⟩
private def halfB : Iv := ⟨⟨false,4018253972727⟩,⟨false,4018322373213⟩⟩
private def midDiff : Iv := ⟨⟨true,7821366316662⟩,⟨true,7821249618503⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3895695704863⟩,⟨true,3895629715042⟩⟩,
    ⟨⟨false,129461185784⟩,⟨false,129461623855⟩⟩, ⟨⟨false,831580983⟩,⟨false,831679188⟩⟩,
    ⟨⟨true,15584377⟩,⟨true,15583336⟩⟩, ⟨⟨true,781939⟩,⟨true,781870⟩⟩,
    ⟨⟨false,14766⟩,⟨false,14773⟩⟩, ⟨⟨false,826⟩,⟨false,830⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3895632540520⟩,⟨false,3895692911748⟩⟩,
    ⟨⟨false,132094309716⟩,⟨false,132095314654⟩⟩, ⟨⟨false,1184279373⟩,⟨false,1184377361⟩⟩,
    ⟨⟨true,13608728⟩,⟨true,13608577⟩⟩, ⟨⟨true,1052199⟩,⟨true,1052098⟩⟩,
    ⟨⟨false,10856⟩,⟨false,10861⟩⟩, ⟨⟨false,1373⟩,⟨false,1377⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1194083951099⟩,⟨false,1194426254498⟩⟩, [
        ⟨⟨false,1187667326450⟩,⟨false,1188014084447⟩⟩,
        ⟨⟨true,122941951639⟩,⟨true,122825962018⟩⟩,
        ⟨⟨false,12782938345⟩,⟨false,12803911392⟩⟩, ⟨⟨true,1341743542⟩,⟨true,1338556343⟩⟩,
        ⟨⟨false,140997817⟩,⟨false,141444183⟩⟩, ⟨⟨true,14996202⟩,⟨true,14936505⟩⟩,
        ⟨⟨false,1590836⟩,⟨false,1598612⟩⟩, ⟨⟨true,171307⟩,⟨true,170289⟩⟩,
        ⟨⟨false,18304⟩,⟨false,18461⟩⟩, ⟨⟨true,2020⟩,⟨true,1956⟩⟩,
        ⟨⟨false,190⟩,⟨false,239⟩⟩, ⟨⟨true,49⟩,⟨false,1⟩⟩], [
        ⟨⟨false,1194083951099⟩,⟨false,1194426254498⟩⟩,
        ⟨⟨true,123613917910⟩,⟨true,123497893743⟩⟩,
        ⟨⟨false,12853718827⟩,⟨false,12874751244⟩⟩, ⟨⟨true,1349254356⟩,⟨true,1346054646⟩⟩,
        ⟨⟨false,141796467⟩,⟨false,142244858⟩⟩, ⟨⟨true,15081996⟩,⟨true,15022006⟩⟩,
        ⟨⟨false,1600030⟩,⟨false,1607850⟩⟩, ⟨⟨true,172307⟩,⟨true,171279⟩⟩,
        ⟨⟨false,18409⟩,⟨false,18568⟩⟩, ⟨⟨true,2030⟩,⟨true,1967⟩⟩,
        ⟨⟨false,191⟩,⟨false,240⟩⟩, ⟨⟨true,49⟩,⟨false,1⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,2010583817224⟩,⟨false,2011108122958⟩⟩, [
        ⟨⟨false,2001864051010⟩,⟨false,2002395307084⟩⟩,
        ⟨⟨true,183783850784⟩,⟨true,183598745595⟩⟩,
        ⟨⟨false,17375038878⟩,⟨false,17405778797⟩⟩, ⟨⟨true,1693910134⟩,⟨true,1689601582⟩⟩,
        ⟨⟨false,168127448⟩,⟨false,168691569⟩⟩, ⟨⟨true,17125895⟩,⟨true,17054386⟩⟩,
        ⟨⟨false,1757690⟩,⟨false,1766647⟩⟩, ⟨⟨true,184693⟩,⟨true,183531⟩⟩,
        ⟨⟨false,19343⟩,⟨false,19556⟩⟩, ⟨⟨true,2129⟩,⟨true,2016⟩⟩,
        ⟨⟨false,176⟩,⟨false,274⟩⟩, ⟨⟨true,81⟩,⟨false,17⟩⟩], [
        ⟨⟨false,2010583817224⟩,⟨false,2011108122958⟩⟩,
        ⟨⟨true,184631885793⟩,⟨true,184446745727⟩⟩,
        ⟨⟨false,17459426674⟩,⟨false,17490241712⟩⟩, ⟨⟨true,1702485776⟩,⟨true,1698162175⟩⟩,
        ⟨⟨false,169009796⟩,⟨false,169576256⟩⟩, ⟨⟨true,17218377⟩,⟨true,17146535⟩⟩,
        ⟨⟨false,1767420⟩,⟨false,1776418⟩⟩, ⟨⟨true,185734⟩,⟨true,184565⟩⟩,
        ⟨⟨false,19453⟩,⟨false,19666⟩⟩, ⟨⟨true,2140⟩,⟨true,2027⟩⟩,
        ⟨⟨false,177⟩,⟨false,275⟩⟩, ⟨⟨true,81⟩,⟨false,17⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2552484911620⟩,⟨false,2553095778748⟩⟩, [
        ⟨⟨false,2543180075240⟩,⟨false,2543798950901⟩⟩,
        ⟨⟨true,208543860220⟩,⟨true,208317639363⟩⟩,
        ⟨⟨false,18541467133⟩,⟨false,18576099022⟩⟩, ⟨⟨true,1750858447⟩,⟨true,1746256908⟩⟩,
        ⟨⟨false,170948312⟩,⟨false,171532683⟩⟩, ⟨⟨true,17270661⟩,⟨true,17197778⟩⟩,
        ⟨⟨false,1765091⟩,⟨false,1774170⟩⟩, ⟨⟨true,185111⟩,⟨true,183898⟩⟩,
        ⟨⟨false,19343⟩,⟨false,19604⟩⟩, ⟨⟨true,2161⟩,⟨true,2000⟩⟩,
        ⟨⟨false,160⟩,⟨false,306⟩⟩, ⟨⟨true,113⟩,⟨false,33⟩⟩], [
        ⟨⟨false,2552484911620⟩,⟨false,2553095778748⟩⟩,
        ⟨⟨true,209420315735⟩,⟨true,209194056748⟩⟩,
        ⟨⟨false,18627269827⟩,⟨false,18661979884⟩⟩, ⟨⟨true,1759506333⟩,⟨true,1754889433⟩⟩,
        ⟨⟨false,171834381⟩,⟨false,172421116⟩⟩, ⟨⟨true,17363337⟩,⟨true,17290123⟩⟩,
        ⟨⟨false,1774831⟩,⟨false,1783951⟩⟩, ⟨⟨true,186152⟩,⟨true,184932⟩⟩,
        ⟨⟨false,19453⟩,⟨false,19714⟩⟩, ⟨⟨true,2172⟩,⟨true,2011⟩⟩,
        ⟨⟨false,161⟩,⟨false,307⟩⟩, ⟨⟨true,113⟩,⟨false,33⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2901566186031⟩,⟨false,2902210969525⟩⟩, [
        ⟨⟨false,2892201244039⟩,⟨false,2892854235299⟩⟩,
        ⟨⟨true,214324313395⟩,⟨true,214073398594⟩⟩,
        ⟨⟨false,18660955881⟩,⟨false,18696600594⟩⟩, ⟨⟨true,1753641535⟩,⟨true,1749004168⟩⟩,
        ⟨⟨false,171015128⟩,⟨false,171600760⟩⟩, ⟨⟨true,17272409⟩,⟨true,17199445⟩⟩,
        ⟨⟨false,1765114⟩,⟨false,1774242⟩⟩, ⟨⟨true,185143⟩,⟨true,183882⟩⟩,
        ⟨⟨false,19327⟩,⟨false,19636⟩⟩, ⟨⟨true,2193⟩,⟨true,1984⟩⟩,
        ⟨⟨false,144⟩,⟨false,338⟩⟩, ⟨⟨true,145⟩,⟨false,49⟩⟩], [
        ⟨⟨false,2901566186031⟩,⟨false,2902210969525⟩⟩,
        ⟨⟨true,215202153041⟩,⟨true,214951197429⟩⟩,
        ⟨⟨false,18746792173⟩,⟨false,18782515310⟩⟩, ⟨⟨true,1762290280⟩,⟨true,1757637540⟩⟩,
        ⟨⟨false,171901218⟩,⟨false,172489215⟩⟩, ⟨⟨true,17365086⟩,⟨true,17291791⟩⟩,
        ⟨⟨false,1774854⟩,⟨false,1784023⟩⟩, ⟨⟨true,186184⟩,⟨true,184916⟩⟩,
        ⟨⟨false,19437⟩,⟨false,19746⟩⟩, ⟨⟨true,2204⟩,⟨true,1995⟩⟩,
        ⟨⟨false,145⟩,⟨false,339⟩⟩, ⟨⟨true,145⟩,⟨false,49⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,3119819754097⟩,⟨false,3120486585211⟩⟩, [
        ⟨⟨false,3110428953036⟩,⟨false,3111104125461⟩⟩,
        ⟨⟨true,211529936956⟩,⟨true,211263878319⟩⟩,
        ⟨⟨false,18712323336⟩,⟨false,18748390121⟩⟩, ⟨⟨true,1752562755⟩,⟨true,1747911965⟩⟩,
        ⟨⟨false,171039464⟩,⟨false,171625560⟩⟩, ⟨⟨true,17271853⟩,⟨true,17198832⟩⟩,
        ⟨⟨false,1765109⟩,⟨false,1774285⟩⟩, ⟨⟨true,185159⟩,⟨true,183850⟩⟩,
        ⟨⟨false,19311⟩,⟨false,19668⟩⟩, ⟨⟨true,2209⟩,⟨true,1952⟩⟩,
        ⟨⟨false,128⟩,⟨false,370⟩⟩, ⟨⟨true,161⟩,⟨false,81⟩⟩], [
        ⟨⟨false,3119819754097⟩,⟨false,3120486585211⟩⟩,
        ⟨⟨true,212407232089⟩,⟨true,212141136042⟩⟩,
        ⟨⟨false,18798171881⟩,⟨false,18834317152⟩⟩, ⟨⟨true,1761211212⟩,⟨true,1756545046⟩⟩,
        ⟨⟨false,171925562⟩,⟨false,172514022⟩⟩, ⟨⟨true,17364529⟩,⟨true,17291177⟩⟩,
        ⟨⟨false,1774849⟩,⟨false,1784066⟩⟩, ⟨⟨true,186200⟩,⟨true,184884⟩⟩,
        ⟨⟨false,19421⟩,⟨false,19778⟩⟩, ⟨⟨true,2220⟩,⟨true,1963⟩⟩,
        ⟨⟨false,129⟩,⟨false,371⟩⟩, ⟨⟨true,161⟩,⟨false,81⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩,
        ⟨⟨true,144⟩,⟨false,96⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,3252260572000⟩,⟨false,3252951634282⟩⟩, [
        ⟨⟨false,3242745862453⟩,⟨false,3243445601370⟩⟩,
        ⟨⟨true,205925276803⟩,⟨true,205649698741⟩⟩,
        ⟨⟨false,18959306420⟩,⟨false,18996103207⟩⟩, ⟨⟨true,1741277037⟩,⟨true,1736576096⟩⟩,
        ⟨⟨false,171571963⟩,⟨false,172161417⟩⟩, ⟨⟨true,17246037⟩,⟨true,17172772⟩⟩,
        ⟨⟨false,1766367⟩,⟨false,1775604⟩⟩, ⟨⟨true,185118⟩,⟨true,183760⟩⟩,
        ⟨⟨false,19295⟩,⟨false,19700⟩⟩, ⟨⟨true,2225⟩,⟨true,1920⟩⟩,
        ⟨⟨false,112⟩,⟨false,402⟩⟩, ⟨⟨true,177⟩,⟨false,113⟩⟩], [
        ⟨⟨false,3252260572000⟩,⟨false,3252951634282⟩⟩,
        ⟨⟨true,206796908977⟩,⟨true,206521302167⟩⟩,
        ⟨⟨false,19045422286⟩,⟨false,19082297415⟩⟩, ⟨⟨true,1749912533⟩,⟨true,1745196185⟩⟩,
        ⟨⟨false,172458705⟩,⟨false,173050524⟩⟩, ⟨⟨true,17338682⟩,⟨true,17265084⟩⟩,
        ⟨⟨false,1776112⟩,⟨false,1785386⟩⟩, ⟨⟨true,186159⟩,⟨true,184794⟩⟩,
        ⟨⟨false,19405⟩,⟨false,19810⟩⟩, ⟨⟨true,2236⟩,⟨true,1931⟩⟩,
        ⟨⟨false,113⟩,⟨false,403⟩⟩, ⟨⟨true,177⟩,⟨false,113⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩,
        ⟨⟨true,160⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,3330265971826⟩,⟨false,3330977804663⟩⟩, [
        ⟨⟨false,3320545608635⟩,⟨false,3321266440206⟩⟩,
        ⟨⟨true,200316532149⟩,⟨true,200034862785⟩⟩,
        ⟨⟨false,19369320849⟩,⟨false,19406915158⟩⟩, ⟨⟨true,1710889444⟩,⟨true,1706106414⟩⟩,
        ⟨⟨false,173853832⟩,⟨false,174451591⟩⟩, ⟨⟨true,17072546⟩,⟨true,16998435⟩⟩,
        ⟨⟨false,1779698⟩,⟨false,1789048⟩⟩, ⟨⟨true,184101⟩,⟨true,182694⟩⟩,
        ⟨⟨false,19354⟩,⟨false,19807⟩⟩, ⟨⟨true,2240⟩,⟨true,1887⟩⟩, ⟨⟨false,96⟩,⟨false,434⟩⟩,
        ⟨⟨true,193⟩,⟨false,145⟩⟩], [
        ⟨⟨false,3330265971826⟩,⟨false,3330977804663⟩⟩,
        ⟨⟨true,201172923475⟩,⟨true,200891234929⟩⟩,
        ⟨⟨false,19456581395⟩,⟨false,19494254054⟩⟩, ⟨⟨true,1719437886⟩,⟨true,1714639388⟩⟩,
        ⟨⟨false,174747267⟩,⟨false,175347410⟩⟩, ⟨⟨true,17164668⟩,⟨true,17090226⟩⟩,
        ⟨⟨false,1789484⟩,⟨false,1798875⟩⟩, ⟨⟨true,185141⟩,⟨true,183723⟩⟩,
        ⟨⟨false,19464⟩,⟨false,19917⟩⟩, ⟨⟨true,2251⟩,⟨true,1898⟩⟩, ⟨⟨false,97⟩,⟨false,435⟩⟩,
        ⟨⟨true,193⟩,⟨false,145⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩, ⟨⟨true,176⟩,⟨false,160⟩⟩,
        ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,3374859285058⟩,⟨false,3375586768241⟩⟩, [
        ⟨⟨false,3364905616967⟩,⟨false,3365642329606⟩⟩,
        ⟨⟨true,195791758344⟩,⟨true,195506153687⟩⟩,
        ⟨⟨false,19834092206⟩,⟨false,19872390070⟩⟩, ⟨⟨true,1662811342⟩,⟨true,1657927279⟩⟩,
        ⟨⟨false,178861992⟩,⟨false,179473038⟩⟩, ⟨⟨true,16547343⟩,⟨true,16471461⟩⟩,
        ⟨⟨false,1835126⟩,⟨false,1844732⟩⟩, ⟨⟨true,178232⟩,⟨true,176754⟩⟩,
        ⟨⟨false,19960⟩,⟨false,20465⟩⟩, ⟨⟨true,2196⟩,⟨true,1794⟩⟩, ⟨⟨false,81⟩,⟨false,467⟩⟩,
        ⟨⟨true,209⟩,⟨false,177⟩⟩], [
        ⟨⟨false,3374859285058⟩,⟨false,3375586768241⟩⟩,
        ⟨⟨true,196624015863⟩,⟨true,196338399275⟩⟩,
        ⟨⟨false,19923866790⟩,⟨false,19962243639⟩⟩, ⟨⟨true,1671096097⟩,⟨true,1666196376⟩⟩,
        ⟨⟨false,179783266⟩,⟨false,180396736⟩⟩, ⟨⟨true,16636511⟩,⟨true,16560291⟩⟩,
        ⟨⟨false,1845230⟩,⟨false,1854872⟩⟩, ⟨⟨true,179239⟩,⟨true,177747⟩⟩,
        ⟨⟨false,20075⟩,⟨false,20578⟩⟩, ⟨⟨true,2206⟩,⟨true,1804⟩⟩, ⟨⟨false,82⟩,⟨false,468⟩⟩,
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
    ⟨true, ⟨⟨false,3223291682972⟩,⟨false,3224680219122⟩⟩, [
        ⟨⟨false,3205084755334⟩,⟨false,3206479628980⟩⟩,
        ⟨⟨true,340287934588⟩,⟨true,339920913020⟩⟩,
        ⟨⟨false,36270034578⟩,⟨false,36334180945⟩⟩, ⟨⟨true,3902487983⟩,⟨true,3892748605⟩⟩,
        ⟨⟨false,420142829⟩,⟨false,421520923⟩⟩, ⟨⟨true,45775447⟩,⟨true,45588352⟩⟩,
        ⟨⟨false,4971688⟩,⟨false,4996442⟩⟩, ⟨⟨true,548008⟩,⟨true,544769⟩⟩,
        ⟨⟨false,59944⟩,⟨false,60395⟩⟩, ⟨⟨true,6699⟩,⟨true,6608⟩⟩,
        ⟨⟨false,711⟩,⟨false,767⟩⟩, ⟨⟨true,108⟩,⟨true,57⟩⟩], [
        ⟨⟨false,3223291682972⟩,⟨false,3224680219122⟩⟩,
        ⟨⟨true,342242840856⟩,⟨true,341875066624⟩⟩,
        ⟨⟨false,36480952224⟩,⟨false,36545343407⟩⟩, ⟨⟨true,3925419995⟩,⟨true,3915635326⟩⟩,
        ⟨⟨false,422638849⟩,⟨false,424024033⟩⟩, ⟨⟨true,46049987⟩,⟨true,45861870⟩⟩,
        ⟨⟨false,5001792⟩,⟨false,5026693⟩⟩, ⟨⟨true,551355⟩,⟨true,548098⟩⟩,
        ⟨⟨false,60313⟩,⟨false,60764⟩⟩, ⟨⟨true,6740⟩,⟨true,6652⟩⟩,
        ⟨⟨false,717⟩,⟨false,771⟩⟩, ⟨⟨true,109⟩,⟨true,57⟩⟩, ⟨⟨true,13⟩,⟨false,37⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,4896912745771⟩,⟨false,4898903162246⟩⟩, [
        ⟨⟨false,4873694205991⟩,⟨false,4875694262181⟩⟩,
        ⟨⟨true,468827548600⟩,⟨true,468299019803⟩⟩,
        ⟨⟨false,46263116426⟩,⟨false,46349578299⟩⟩, ⟨⟨true,4691535254⟩,⟨true,4679210671⟩⟩,
        ⟨⟨false,482672971⟩,⟨false,484327493⟩⟩, ⟨⟨true,50822313⟩,⟨true,50606910⟩⟩,
        ⟨⟨false,5377920⟩,⟨false,5405523⟩⟩, ⟨⟨true,581442⟩,⟨true,577896⟩⟩,
        ⟨⟨false,62647⟩,⟨false,63162⟩⟩, ⟨⟨true,6952⟩,⟨true,6811⟩⟩,
        ⟨⟨false,708⟩,⟨false,812⟩⟩, ⟨⟨true,140⟩,⟨true,41⟩⟩], [
        ⟨⟨false,4896912745771⟩,⟨false,4898903162246⟩⟩,
        ⟨⟨true,471177040885⟩,⟨true,470647601096⟩⟩,
        ⟨⟨false,46505395171⟩,⟨false,46592149975⟩⟩, ⟨⟨true,4716991231⟩,⟨true,4704614458⟩⟩,
        ⟨⟨false,485372752⟩,⟨false,487035186⟩⟩, ⟨⟨true,51113562⟩,⟨true,50897050⟩⟩,
        ⟨⟨false,5409389⟩,⟨false,5437151⟩⟩, ⟨⟨true,584902⟩,⟨true,581337⟩⟩,
        ⟨⟨false,63026⟩,⟨false,63543⟩⟩, ⟨⟨true,6993⟩,⟨true,6855⟩⟩,
        ⟨⟨false,714⟩,⟨false,816⟩⟩, ⟨⟨true,141⟩,⟨true,41⟩⟩, ⟨⟨true,29⟩,⟨false,69⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,5737441263927⟩,⟨false,5739674774747⟩⟩, [
        ⟨⟨false,5713241480121⟩,⟨false,5715485810726⟩⟩,
        ⟨⟨true,508809023071⟩,⟨true,508210525342⟩⟩,
        ⟨⟨false,48219833709⟩,⟨false,48312928921⟩⟩, ⟨⟨true,4790585614⟩,⟨true,4777749253⟩⟩,
        ⟨⟨false,487749748⟩,⟨false,489440681⟩⟩, ⟨⟨true,51091416⟩,⟨true,50873496⟩⟩,
        ⟨⟨false,5392131⟩,⟨false,5419929⟩⟩, ⟨⟨true,582244⟩,⟨true,578643⟩⟩,
        ⟨⟨false,62667⟩,⟨false,63230⟩⟩, ⟨⟨true,6984⟩,⟨true,6795⟩⟩,
        ⟨⟨false,692⟩,⟨false,844⟩⟩, ⟨⟨true,172⟩,⟨true,25⟩⟩], [
        ⟨⟨false,5737441263927⟩,⟨false,5739674774747⟩⟩,
        ⟨⟨true,511207962082⟩,⟨true,510608521234⟩⟩,
        ⟨⟨false,48464658371⟩,⟨false,48558053229⟩⟩, ⟨⟨true,4816175926⟩,⟨true,4803286738⟩⟩,
        ⟨⟨false,490456665⟩,⟨false,492155556⟩⟩, ⟨⟨true,51383055⟩,⟨true,51164020⟩⟩,
        ⟨⟨false,5423619⟩,⟨false,5451577⟩⟩, ⟨⟨true,585705⟩,⟨true,582085⟩⟩,
        ⟨⟨false,63046⟩,⟨false,63611⟩⟩, ⟨⟨true,7025⟩,⟨true,6839⟩⟩,
        ⟨⟨false,698⟩,⟨false,848⟩⟩, ⟨⟨true,173⟩,⟨true,25⟩⟩, ⟨⟨true,45⟩,⟨false,101⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,6145746998014⟩,⟨false,6148070151194⟩⟩, [
        ⟨⟨false,6121466970379⟩,⟨false,6123801117966⟩⟩,
        ⟨⟨true,516132744874⟩,⟨true,515504016323⟩⟩,
        ⟨⟨false,48379465416⟩,⟨false,48473874442⟩⟩, ⟨⟨true,4794468925⟩,⟨true,4781583662⟩⟩,
        ⟨⟨false,487846761⟩,⟨false,489539480⟩⟩, ⟨⟨true,51094036⟩,⟨true,50876017⟩⟩,
        ⟨⟨false,5392178⟩,⟨false,5420026⟩⟩, ⟨⟨true,582276⟩,⟨true,578627⟩⟩,
        ⟨⟨false,62651⟩,⟨false,63262⟩⟩, ⟨⟨true,7016⟩,⟨true,6779⟩⟩,
        ⟨⟨false,676⟩,⟨false,876⟩⟩, ⟨⟨true,204⟩,⟨true,9⟩⟩], [
        ⟨⟨false,6145746998014⟩,⟨false,6148070151194⟩⟩,
        ⟨⟨true,518533616312⟩,⟨true,517903939267⟩⟩,
        ⟨⟨false,48624338841⟩,⟨false,48719047911⟩⟩, ⟨⟨true,4820060533⟩,⟨true,4807122420⟩⟩,
        ⟨⟨false,490553711⟩,⟨false,492254391⟩⟩, ⟨⟨true,51385677⟩,⟨true,51166542⟩⟩,
        ⟨⟨false,5423666⟩,⟨false,5451674⟩⟩, ⟨⟨true,585737⟩,⟨true,582069⟩⟩,
        ⟨⟨false,63030⟩,⟨false,63643⟩⟩, ⟨⟨true,7057⟩,⟨true,6823⟩⟩,
        ⟨⟨false,682⟩,⟨false,880⟩⟩, ⟨⟨true,205⟩,⟨true,9⟩⟩, ⟨⟨true,61⟩,⟨false,133⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,6337587267373⟩,⟨false,6339953754226⟩⟩, [
        ⟨⟨false,6313286245572⟩,⟨false,6315663833396⟩⟩,
        ⟨⟨true,513829123734⟩,⟨true,513187112753⟩⟩,
        ⟨⟨false,48421179920⟩,⟨false,48515913625⟩⟩, ⟨⟨true,4793598442⟩,⟨true,4780703066⟩⟩,
        ⟨⟨false,487866373⟩,⟨false,489559451⟩⟩, ⟨⟨true,51093590⟩,⟨true,50875521⟩⟩,
        ⟨⟨false,5392169⟩,⟨false,5420066⟩⟩, ⟨⟨true,582293⟩,⟨true,578596⟩⟩,
        ⟨⟨false,62635⟩,⟨false,63294⟩⟩, ⟨⟨true,7033⟩,⟨true,6748⟩⟩,
        ⟨⟨false,660⟩,⟨false,908⟩⟩, ⟨⟨true,221⟩,⟨false,22⟩⟩], [
        ⟨⟨false,6337587267373⟩,⟨false,6339953754226⟩⟩,
        ⟨⟨true,516229556077⟩,⟨true,515586599136⟩⟩,
        ⟨⟨false,48666063240⟩,⟨false,48761096989⟩⟩, ⟨⟨true,4819189812⟩,⟨true,4806241587⟩⟩,
        ⟨⟨false,490573329⟩,⟨false,492274366⟩⟩, ⟨⟨true,51385231⟩,⟨true,51166046⟩⟩,
        ⟨⟨false,5423657⟩,⟨false,5451714⟩⟩, ⟨⟨true,585754⟩,⟨true,582038⟩⟩,
        ⟨⟨false,63014⟩,⟨false,63675⟩⟩, ⟨⟨true,7074⟩,⟨true,6792⟩⟩,
        ⟨⟨false,666⟩,⟨false,912⟩⟩, ⟨⟨true,222⟩,⟨false,22⟩⟩, ⟨⟨true,77⟩,⟨false,165⟩⟩,
        ⟨⟨true,145⟩,⟨false,95⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,6424765974447⟩,⟨false,6427161268275⟩⟩, [
        ⟨⟨false,6400383801266⟩,⟨false,6402790408797⟩⟩,
        ⟨⟨true,510151361618⟩,⟨true,509503330087⟩⟩,
        ⟨⟨false,48582946718⟩,⟨false,48678151539⟩⟩, ⟨⟨true,4786205015⟩,⟨true,4773279741⟩⟩,
        ⟨⟨false,488216018⟩,⟨false,489911102⟩⟩, ⟨⟨true,51076570⟩,⟨true,50858343⟩⟩,
        ⟨⟨false,5392996⟩,⟨false,5420948⟩⟩, ⟨⟨true,582274⟩,⟨true,578528⟩⟩,
        ⟨⟨false,62619⟩,⟨false,63326⟩⟩, ⟨⟨true,7049⟩,⟨true,6716⟩⟩,
        ⟨⟨false,644⟩,⟨false,940⟩⟩, ⟨⟨true,237⟩,⟨false,54⟩⟩], [
        ⟨⟨false,6424765974447⟩,⟨false,6427161268275⟩⟩,
        ⟨⟨true,512548085397⟩,⟨true,511899112393⟩⟩,
        ⟨⟨false,48828005516⟩,⟨false,48923510285⟩⟩, ⟨⟨true,4811787833⟩,⟨true,4798809700⟩⟩,
        ⟨⟨false,490923401⟩,⟨false,492626445⟩⟩, ⟨⟨true,51368187⟩,⟨true,51148846⟩⟩,
        ⟨⟨false,5424484⟩,⟨false,5452599⟩⟩, ⟨⟨true,585735⟩,⟨true,581970⟩⟩,
        ⟨⟨false,62998⟩,⟨false,63707⟩⟩, ⟨⟨true,7090⟩,⟨true,6760⟩⟩,
        ⟨⟨false,650⟩,⟨false,944⟩⟩, ⟨⟨true,238⟩,⟨false,54⟩⟩, ⟨⟨true,93⟩,⟨false,197⟩⟩,
        ⟨⟨true,161⟩,⟨false,127⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,6463085332991⟩,⟨false,6465497368964⟩⟩, [
        ⟨⟨false,6438600413494⟩,⟨false,6441023909551⟩⟩,
        ⟨⟨true,507372849899⟩,⟨true,506721970218⟩⟩,
        ⟨⟨false,48787809004⟩,⟨false,48883399565⟩⟩, ⟨⟨true,4770885783⟩,⟨true,4757920047⟩⟩,
        ⟨⟨false,489377413⟩,⟨false,491076393⟩⟩, ⟨⟨true,50987378⟩,⟨true,50768739⟩⟩,
        ⟨⟨false,5399914⟩,⟨false,5427942⟩⟩, ⟨⟨true,581751⟩,⟨true,577955⟩⟩,
        ⟨⟨false,62638⟩,⟨false,63393⟩⟩, ⟨⟨true,7065⟩,⟨true,6684⟩⟩,
        ⟨⟨false,628⟩,⟨false,972⟩⟩, ⟨⟨true,253⟩,⟨false,86⟩⟩], [
        ⟨⟨false,6463085332991⟩,⟨false,6465497368964⟩⟩,
        ⟨⟨true,509761890663⟩,⟨true,509110073713⟩⟩,
        ⟨⟨false,49033450284⟩,⟨false,49129340911⟩⟩, ⟨⟨true,4796423850⟩,⟨true,4783405221⟩⟩,
        ⟨⟨false,492088279⟩,⟨false,493795223⟩⟩, ⟨⟨true,51278720⟩,⟨true,51058966⟩⟩,
        ⟨⟨false,5431421⟩,⟨false,5459616⟩⟩, ⟨⟨true,585212⟩,⟨true,581394⟩⟩,
        ⟨⟨false,63017⟩,⟨false,63774⟩⟩, ⟨⟨true,7106⟩,⟨true,6728⟩⟩,
        ⟨⟨false,634⟩,⟨false,976⟩⟩, ⟨⟨true,254⟩,⟨false,86⟩⟩, ⟨⟨true,109⟩,⟨false,229⟩⟩,
        ⟨⟨true,177⟩,⟨false,159⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,6479376908661⟩,⟨false,6481797828634⟩⟩, [
        ⟨⟨false,6454804355471⟩,⟨false,6457236806856⟩⟩,
        ⟨⟨true,505696818146⟩,⟨true,505044376324⟩⟩,
        ⟨⟨false,48962393209⟩,⟨false,49058236834⟩⟩, ⟨⟨true,4752570454⟩,⟨true,4739567201⟩⟩,
        ⟨⟨false,491312608⟩,⟨false,493016635⟩⟩, ⟨⟨true,50781471⟩,⟨true,50562166⟩⟩,
        ⟨⟨false,5421957⟩,⟨false,5450106⟩⟩, ⟨⟨true,579395⟩,⟨true,575541⟩⟩,
        ⟨⟨false,62873⟩,⟨false,63677⟩⟩, ⟨⟨true,7061⟩,⟨true,6632⟩⟩,
        ⟨⟨false,612⟩,⟨false,1004⟩⟩, ⟨⟨true,269⟩,⟨false,118⟩⟩], [
        ⟨⟨false,6479376908661⟩,⟨false,6481797828634⟩⟩,
        ⟨⟨true,508076664531⟩,⟨true,507423288457⟩⟩,
        ⟨⟨false,49209005929⟩,⟨false,49305149994⟩⟩, ⟨⟨true,4778005148⟩,⟨true,4764948911⟩⟩,
        ⟨⟨false,494034553⟩,⟨false,495746555⟩⟩, ⟨⟨true,51071615⟩,⟨true,50851194⟩⟩,
        ⟨⟨false,5453591⟩,⟨false,5481911⟩⟩, ⟨⟨true,582840⟩,⟨true,578967⟩⟩,
        ⟨⟨false,63253⟩,⟨false,64058⟩⟩, ⟨⟨true,7102⟩,⟨true,6676⟩⟩,
        ⟨⟨false,618⟩,⟨false,1008⟩⟩, ⟨⟨true,270⟩,⟨false,118⟩⟩, ⟨⟨true,125⟩,⟨false,261⟩⟩,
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
        (hz : (⟨⟨false,1078367173396⟩,⟨false,1088939400586⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 2 bands d0 d1 θ :=
    enclose (p := 2) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,1078367173396⟩,⟨false,1088939400586⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA112) (ab := accB112)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z103B0
