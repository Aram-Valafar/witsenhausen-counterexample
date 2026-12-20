import Discharge.CalEarly.P1Z78D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z78B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P1Z78D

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

private def midA : Iv := ⟨⟨false,7456741019139⟩,⟨false,7458372044973⟩⟩
private def halfA : Iv := ⟨⟨false,3668347050884⟩,⟨false,3668367019628⟩⟩
private def midB : Iv := ⟨⟨false,14927200401395⟩,⟨false,14928890545464⟩⟩
private def halfB : Iv := ⟨⟨false,3802112331367⟩,⟨false,3802151480867⟩⟩
private def midDiff : Iv := ⟨⟨true,7470518500493⟩,⟨true,7470459382254⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3710972567437⟩,⟨true,3710938693041⟩⟩,
    ⟨⟨false,128648295694⟩,⟨false,128648342490⟩⟩, ⟨⟨false,447306744⟩,⟨false,447398865⟩⟩,
    ⟨⟨true,20119750⟩,⟨true,20118726⟩⟩, ⟨⟨true,494905⟩,⟨true,494814⟩⟩,
    ⟨⟨false,23544⟩,⟨false,23551⟩⟩, ⟨⟨false,539⟩,⟨false,542⟩⟩, ⟨⟨true,15⟩,⟨true,13⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3710939688716⟩,⟨false,3710971585587⟩⟩,
    ⟨⟨false,129453189232⟩,⟨false,129453543036⟩⟩, ⟨⟨false,829792028⟩,⟨false,829871779⟩⟩,
    ⟨⟨true,15602517⟩,⟨true,15601674⟩⟩, ⟨⟨true,780767⟩,⟨true,780711⟩⟩,
    ⟨⟨false,14798⟩,⟨false,14803⟩⟩, ⟨⟨false,825⟩,⟨false,829⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,955084310056⟩,⟨false,955242194664⟩⟩, [
        ⟨⟨false,951170776291⟩,⟨false,951332446845⟩⟩,
        ⟨⟨true,84732820880⟩,⟨true,84680569828⟩⟩, ⟨⟨false,7800014543⟩,⟨false,7810356363⟩⟩,
        ⟨⟨true,742134846⟩,⟨true,740472742⟩⟩, ⟨⟨false,72143113⟩,⟨false,72385454⟩⟩,
        ⟨⟨true,7217765⟩,⟨true,7184215⟩⟩, ⟨⟨false,728555⟩,⟨false,733080⟩⟩,
        ⟨⟨true,75615⟩,⟨true,74989⟩⟩, ⟨⟨false,7802⟩,⟨false,7913⟩⟩, ⟨⟨true,857⟩,⟨true,804⟩⟩,
        ⟨⟨false,65⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,10⟩⟩], [
        ⟨⟨false,955084310056⟩,⟨false,955242194664⟩⟩,
        ⟨⟨true,85104532620⟩,⟨true,85051965149⟩⟩, ⟨⟨false,7836203352⟩,⟨false,7846614852⟩⟩,
        ⟨⟨true,745750493⟩,⟨true,744076943⟩⟩, ⟨⟨false,72508662⟩,⟨false,72752688⟩⟩,
        ⟨⟨true,7255634⟩,⟨true,7221859⟩⟩, ⟨⟨false,732475⟩,⟨false,737037⟩⟩,
        ⟨⟨true,76032⟩,⟨true,75405⟩⟩, ⟨⟨false,7847⟩,⟨false,7960⟩⟩, ⟨⟨true,859⟩,⟨true,809⟩⟩,
        ⟨⟨false,65⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,10⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1636186351185⟩,⟨false,1636391655240⟩⟩, [
        ⟨⟨false,1631839738559⟩,⟨false,1632048436415⟩⟩,
        ⟨⟨true,106203034807⟩,⟨true,106117753794⟩⟩, ⟨⟨false,8664310587⟩,⟨false,8678237646⟩⟩,
        ⟨⟨true,781099290⟩,⟨true,779160625⟩⟩, ⟨⟨false,73977374⟩,⟨false,74239882⟩⟩,
        ⟨⟨true,7309403⟩,⟨true,7274396⟩⟩, ⟨⟨false,733086⟩,⟨false,737746⟩⟩,
        ⟨⟨true,75879⟩,⟨true,75204⟩⟩, ⟨⟨false,7795⟩,⟨false,7954⟩⟩, ⟨⟨true,889⟩,⟨true,788⟩⟩,
        ⟨⟨false,49⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,26⟩⟩], [
        ⟨⟨false,1636186351185⟩,⟨false,1636391655240⟩⟩,
        ⟨⟨true,106594208053⟩,⟨true,106508536489⟩⟩, ⟨⟨false,8701418741⟩,⟨false,8715422282⟩⟩,
        ⟨⟨true,784760688⟩,⟨true,782810044⟩⟩, ⟨⟨false,74345204⟩,⟨false,74609437⟩⟩,
        ⟨⟨true,7347393⟩,⟨true,7312158⟩⟩, ⟨⟨false,737012⟩,⟨false,741710⟩⟩,
        ⟨⟨true,76297⟩,⟨true,75620⟩⟩, ⟨⟨false,7840⟩,⟨false,8001⟩⟩, ⟨⟨true,891⟩,⟨true,793⟩⟩,
        ⟨⟨false,49⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,26⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2071152521621⟩,⟨false,2071399249042⟩⟩, [
        ⟨⟨false,2066592561316⟩,⟨false,2066842781866⟩⟩,
        ⟨⟨true,94717345906⟩,⟨true,94609881502⟩⟩, ⟨⟨false,9090027983⟩,⟨false,9105298174⟩⟩,
        ⟨⟨true,763036761⟩,⟨true,760994477⟩⟩, ⟨⟨false,74801747⟩,⟨false,75071840⟩⟩,
        ⟨⟨true,7270050⟩,⟨true,7234473⟩⟩, ⟨⟨false,735008⟩,⟨false,739742⟩⟩,
        ⟨⟨true,75801⟩,⟨true,75078⟩⟩, ⟨⟨false,7782⟩,⟨false,7989⟩⟩, ⟨⟨true,905⟩,⟨true,756⟩⟩,
        ⟨⟨false,33⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,58⟩⟩], [
        ⟨⟨false,2071152521621⟩,⟨false,2071399249042⟩⟩,
        ⟨⟨true,95099439491⟩,⟨true,94991619617⟩⟩, ⟨⟨false,9127549512⟩,⟨false,9142898092⟩⟩,
        ⟨⟨true,766678410⟩,⟨true,764623988⟩⟩, ⟨⟨false,75170550⟩,⟨false,75442381⟩⟩,
        ⟨⟨true,7307989⟩,⟨true,7272183⟩⟩, ⟨⟨false,738937⟩,⟨false,743707⟩⟩,
        ⟨⟨true,76219⟩,⟨true,75494⟩⟩, ⟨⟨false,7827⟩,⟨false,8036⟩⟩, ⟨⟨true,907⟩,⟨true,761⟩⟩,
        ⟨⟨false,33⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,58⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2319906625454⟩,⟨false,2320212621280⟩⟩, [
        ⟨⟨false,2314418473752⟩,⟨false,2314728628521⟩⟩,
        ⟨⟨true,73711284676⟩,⟨true,73588636899⟩⟩, ⟨⟨false,10940778015⟩,⟨false,10957991809⟩⟩,
        ⟨⟨true,594015185⟩,⟨true,591727877⟩⟩, ⟨⟨false,90738540⟩,⟨false,91045796⟩⟩,
        ⟨⟨true,5725069⟩,⟨true,5684138⟩⟩, ⟨⟨false,888345⟩,⟨false,893840⟩⟩,
        ⟨⟨true,60293⟩,⟨true,59441⟩⟩, ⟨⟨false,9360⟩,⟨false,9621⟩⟩, ⟨⟨true,763⟩,⟨true,565⟩⟩,
        ⟨⟨false,29⟩,⟨false,223⟩⟩, ⟨⟨true,102⟩,⟨false,90⟩⟩], [
        ⟨⟨false,2319906625454⟩,⟨false,2320212621280⟩⟩,
        ⟨⟨true,74008596220⟩,⟨true,73885625432⟩⟩, ⟨⟨false,10986298806⟩,⟨false,11003586331⟩⟩,
        ⟨⟨true,596881458⟩,⟨true,594581202⟩⟩, ⟨⟨false,91184293⟩,⟨false,91493503⟩⟩,
        ⟨⟨true,5755214⟩,⟨true,5714026⟩⟩, ⟨⟨false,893071⟩,⟨false,898611⟩⟩,
        ⟨⟨true,60629⟩,⟨true,59772⟩⟩, ⟨⟨false,9414⟩,⟨false,9675⟩⟩, ⟨⟨true,764⟩,⟨true,569⟩⟩,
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
    ⟨true, ⟨⟨false,2002302535402⟩,⟨false,2002969585425⟩⟩, [
        ⟨⟨false,1993627431187⟩,⟨false,1994290091078⟩⟩,
        ⟨⟨true,183001646768⟩,⟨true,182823934157⟩⟩,
        ⟨⟨false,17296751165⟩,⟨false,17328527371⟩⟩, ⟨⟨true,1686137277⟩,⟨true,1681249676⟩⟩,
        ⟨⟨false,167200002⟩,⟨false,167897880⟩⟩, ⟨⟨true,17043928⟩,⟨true,16948334⟩⟩,
        ⟨⟨false,1745308⟩,⟨false,1758100⟩⟩, ⟨⟨true,183786⟩,⟨true,182071⟩⟩,
        ⟨⟨false,19186⟩,⟨false,19439⟩⟩, ⟨⟨true,2091⟩,⟨true,2023⟩⟩,
        ⟨⟨false,197⟩,⟨false,247⟩⟩, ⟨⟨true,52⟩,⟨true,2⟩⟩], [
        ⟨⟨false,2002302535402⟩,⟨false,2002969585425⟩⟩,
        ⟨⟨true,183846270754⟩,⟨true,183667260054⟩⟩,
        ⟨⟨false,17380629654⟩,⟨false,17412636518⟩⟩, ⟨⟨true,1694675853⟩,⟨true,1689753042⟩⟩,
        ⟨⟨false,168075766⟩,⟨false,168778656⟩⟩, ⟨⟨true,17135993⟩,⟨true,17039712⟩⟩,
        ⟨⟨false,1754948⟩,⟨false,1767828⟩⟩, ⟨⟨true,184820⟩,⟨true,183103⟩⟩,
        ⟨⟨false,19295⟩,⟨false,19550⟩⟩, ⟨⟨true,2104⟩,⟨true,2035⟩⟩,
        ⟨⟨false,197⟩,⟨false,248⟩⟩, ⟨⟨true,52⟩,⟨true,3⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,2891821065603⟩,⟨false,2892739828569⟩⟩, [
        ⟨⟨false,2882503791718⟩,⟨false,2883417026083⟩⟩,
        ⟨⟨true,213480883081⟩,⟨true,213237917754⟩⟩,
        ⟨⟨false,18578331735⟩,⟨false,18616459659⟩⟩, ⟨⟨true,1745731131⟩,⟨true,1740353494⟩⟩,
        ⟨⟨false,170066841⟩,⟨false,170800558⟩⟩, ⟨⟨true,17190127⟩,⟨true,17091959⟩⟩,
        ⟨⟨false,1752653⟩,⟨false,1765657⟩⟩, ⟨⟨true,184205⟩,⟨true,182436⟩⟩,
        ⟨⟨false,19187⟩,⟨false,19488⟩⟩, ⟨⟨true,2123⟩,⟨true,2007⟩⟩,
        ⟨⟨false,181⟩,⟨false,279⟩⟩, ⟨⟨true,84⟩,⟨false,14⟩⟩], [
        ⟨⟨false,2891821065603⟩,⟨false,2892739828569⟩⟩,
        ⟨⟨true,214355272010⟩,⟨true,214110863758⟩⟩,
        ⟨⟨false,18663647277⟩,⟨false,18702018372⟩⟩, ⟨⟨true,1754342695⟩,⟨true,1748928881⟩⟩,
        ⟨⟨false,170946295⟩,⟨false,171685099⟩⟩, ⟨⟨true,17282389⟩,⟨true,17183529⟩⟩,
        ⟨⟨false,1762304⟩,⟨false,1775397⟩⟩, ⟨⟨true,185240⟩,⟨true,183468⟩⟩,
        ⟨⟨false,19296⟩,⟨false,19599⟩⟩, ⟨⟨true,2136⟩,⟨true,2019⟩⟩,
        ⟨⟨false,181⟩,⟨false,280⟩⟩, ⟨⟨true,84⟩,⟨false,13⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,3242830464424⟩,⟨false,3243868621492⟩⟩, [
        ⟨⟨false,3233363451378⟩,⟨false,3234396249101⟩⟩,
        ⟨⟨true,205067574111⟩,⟨true,204802183293⟩⟩,
        ⟨⟨false,18876999959⟩,⟨false,18916130347⟩⟩, ⟨⟨true,1733365028⟩,⟨true,1727921686⟩⟩,
        ⟨⟨false,170622783⟩,⟨false,171361318⟩⟩, ⟨⟨true,17163845⟩,⟨true,17065299⟩⟩,
        ⟨⟨false,1753922⟩,⟨false,1766990⟩⟩, ⟨⟨true,184159⟩,⟨true,182342⟩⟩,
        ⟨⟨false,19172⟩,⟨false,19521⟩⟩, ⟨⟨true,2139⟩,⟨true,1975⟩⟩,
        ⟨⟨false,165⟩,⟨false,311⟩⟩, ⟨⟨true,100⟩,⟨false,46⟩⟩], [
        ⟨⟨false,3242830464424⟩,⟨false,3243868621492⟩⟩,
        ⟨⟨true,205935749904⟩,⟨true,205668936863⟩⟩,
        ⟨⟨false,18962595182⟩,⟨false,19001968055⟩⟩, ⟨⟨true,1741963392⟩,⟨true,1736483786⟩⟩,
        ⟨⟨false,171502882⟩,⟨false,172246515⟩⟩, ⟨⟨true,17256074⟩,⟨true,17156835⟩⟩,
        ⟨⟨false,1763574⟩,⟨false,1776732⟩⟩, ⟨⟨true,185194⟩,⟨true,183374⟩⟩,
        ⟨⟨false,19281⟩,⟨false,19632⟩⟩, ⟨⟨true,2152⟩,⟨true,1987⟩⟩,
        ⟨⟨false,165⟩,⟨false,312⟩⟩, ⟨⟨true,100⟩,⟨false,45⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,3365859429310⟩,⟨false,3366964323794⟩⟩, [
        ⟨⟨false,3355951890994⟩,⟨false,3357051813407⟩⟩,
        ⟨⟨true,194894619656⟩,⟨true,194621839111⟩⟩,
        ⟨⟨false,19755268919⟩,⟨false,19795519209⟩⟩, ⟨⟨true,1654583021⟩,⟨true,1649014790⟩⟩,
        ⟨⟨false,177941252⟩,⟨false,178695036⟩⟩, ⟨⟨true,16462697⟩,⟨true,16361985⟩⟩,
        ⟨⟨false,1822897⟩,⟨false,1836293⟩⟩, ⟨⟨true,177234⟩,⟨true,175342⟩⟩,
        ⟨⟨false,19862⟩,⟨false,20260⟩⟩, ⟨⟨true,2088⟩,⟨true,1875⟩⟩,
        ⟨⟨false,152⟩,⟨false,346⟩⟩, ⟨⟨true,116⟩,⟨false,78⟩⟩], [
        ⟨⟨false,3365859429310⟩,⟨false,3366964323794⟩⟩,
        ⟨⟨true,195723282158⟩,⟨true,195449085687⟩⟩,
        ⟨⟨false,19844536092⟩,⟨false,19885028373⟩⟩, ⟨⟨true,1662829379⟩,⟨true,1657224921⟩⟩,
        ⟨⟨false,178855996⟩,⟨false,179614908⟩⟩, ⟨⟨true,16551439⟩,⟨true,16450025⟩⟩,
        ⟨⟨false,1832908⟩,⟨false,1846394⟩⟩, ⟨⟨true,178230⟩,⟨true,176338⟩⟩,
        ⟨⟨false,19974⟩,⟨false,20374⟩⟩, ⟨⟨true,2100⟩,⟨true,1887⟩⟩,
        ⟨⟨false,152⟩,⟨false,347⟩⟩, ⟨⟨true,116⟩,⟨false,77⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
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
        (hz : (⟨⟨false,884763262976⟩,⟨false,893353197568⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 1 bands d0 d1 θ :=
    enclose (p := 1) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,884763262976⟩,⟨false,893353197568⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z78B1
