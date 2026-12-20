import Discharge.CalEarly.P0Z18D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P0Z18B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P0Z18D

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

private def midA : Iv := ⟨⟨false,96636764160⟩,⟨false,103079215104⟩⟩
private def halfA : Iv := ⟨⟨false,3622485810672⟩,⟨false,3622486875408⟩⟩
private def midB : Iv := ⟨⟨false,7386615103985⟩,⟨false,7393137770131⟩⟩
private def halfB : Iv := ⟨⟨false,3667492529152⟩,⟨false,3667571679620⟩⟩
private def midDiff : Iv := ⟨⟨true,7290058555027⟩,⟨true,7289978339825⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3611620797537⟩,⟨true,3611575551239⟩⟩,
    ⟨⟨false,128620095359⟩,⟨false,128620096774⟩⟩, ⟨⟨false,6007379⟩,⟨false,6407880⟩⟩,
    ⟨⟨true,22856681⟩,⟨true,22856604⟩⟩, ⟨⟨true,7746⟩,⟨true,7259⟩⟩,
    ⟨⟨false,30108⟩,⟨false,30111⟩⟩, ⟨⟨false,8⟩,⟨false,10⟩⟩, ⟨⟨true,22⟩,⟨true,21⟩⟩,
    ⟨⟨true,1⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3611575552216⟩,⟨false,3611620873651⟩⟩,
    ⟨⟨false,128646319594⟩,⟨false,128646500708⟩⟩, ⟨⟨false,443369963⟩,⟨false,443737909⟩⟩,
    ⟨⟨true,20163444⟩,⟨true,20159380⟩⟩, ⟨⟨true,491530⟩,⟨true,491180⟩⟩,
    ⟨⟨false,23635⟩,⟨false,23649⟩⟩, ⟨⟨false,536⟩,⟨false,540⟩⟩, ⟨⟨true,15⟩,⟨true,13⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,489094426688⟩,⟨false,489388876193⟩⟩, [
        ⟨⟨false,487177585201⟩,⟨false,487472848743⟩⟩,
        ⟨⟨true,42412177966⟩,⟨true,42362385583⟩⟩, ⟨⟨false,3821119021⟩,⟨false,3827469233⟩⟩,
        ⟨⟨true,357133997⟩,⟨true,356221421⟩⟩, ⟨⟨false,34184393⟩,⟨false,34309511⟩⟩,
        ⟨⟨true,3379207⟩,⟨true,3362539⟩⟩, ⟨⟨false,337669⟩,⟨false,339871⟩⟩,
        ⟨⟨true,34797⟩,⟨true,34482⟩⟩, ⟨⟨false,3558⟩,⟨false,3629⟩⟩, ⟨⟨true,401⟩,⟨true,352⟩⟩,
        ⟨⟨false,19⟩,⟨false,68⟩⟩, ⟨⟨true,33⟩,⟨false,15⟩⟩], [
        ⟨⟨false,489094426688⟩,⟨false,489388876193⟩⟩,
        ⟨⟨true,42590903843⟩,⟨true,42541181401⟩⟩, ⟨⟨false,3838269705⟩,⟨false,3844650324⟩⟩,
        ⟨⟨true,358826268⟩,⟨true,357908694⟩⟩, ⟨⟨false,34353862⟩,⟨false,34479712⟩⟩,
        ⟨⟨true,3396624⟩,⟨true,3379857⟩⟩, ⟨⟨false,339461⟩,⟨false,341678⟩⟩,
        ⟨⟨true,34986⟩,⟨true,34673⟩⟩, ⟨⟨false,3578⟩,⟨false,3650⟩⟩, ⟨⟨true,405⟩,⟨true,354⟩⟩,
        ⟨⟨false,19⟩,⟨false,68⟩⟩, ⟨⟨true,33⟩,⟨false,15⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1030616885496⟩,⟨false,1031033703813⟩⟩, [
        ⟨⟨false,1028394459964⟩,⟨false,1028813214665⟩⟩,
        ⟨⟨true,58145642461⟩,⟨true,58067671329⟩⟩, ⟨⟨false,4429556553⟩,⟨false,4438501626⟩⟩,
        ⟨⟨true,383880523⟩,⟨true,382777436⟩⟩, ⟨⟨false,35421011⟩,⟨false,35559630⟩⟩,
        ⟨⟨true,3440135⟩,⟨true,3422494⟩⟩, ⟨⟨false,340642⟩,⟨false,342945⟩⟩,
        ⟨⟨true,34980⟩,⟨true,34614⟩⟩, ⟨⟨false,3548⟩,⟨false,3667⟩⟩, ⟨⟨true,433⟩,⟨true,336⟩⟩,
        ⟨⟨false,3⟩,⟨false,100⟩⟩, ⟨⟨true,65⟩,⟨false,31⟩⟩], [
        ⟨⟨false,1030616885496⟩,⟨false,1031033703813⟩⟩,
        ⟨⟨true,58337670941⟩,⟨true,58259830902⟩⟩, ⟨⟨false,4447327444⟩,⟨false,4456306627⟩⟩,
        ⟨⟨true,385603180⟩,⟨true,384494802⟩⟩, ⟨⟨false,35591982⟩,⟨false,35731353⟩⟩,
        ⟨⟨true,3457631⟩,⟨true,3439891⟩⟩, ⟨⟨false,342438⟩,⟨false,344756⟩⟩,
        ⟨⟨true,35169⟩,⟨true,34805⟩⟩, ⟨⟨false,3568⟩,⟨false,3688⟩⟩, ⟨⟨true,437⟩,⟨true,338⟩⟩,
        ⟨⟨false,3⟩,⟨false,100⟩⟩, ⟨⟨true,65⟩,⟨false,31⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,1568937465046⟩,⟨false,1569475520267⟩⟩, [
        ⟨⟨false,1566412949129⟩,⟨false,1566954048649⟩⟩,
        ⟨⟨true,42591657184⟩,⟨true,42485461341⟩⟩, ⟨⟨false,5031042021⟩,⟨false,5042549024⟩⟩,
        ⟨⟨true,357664948⟩,⟨true,356373964⟩⟩, ⟨⟨false,36640298⟩,⟨false,36792225⟩⟩,
        ⟨⟨true,3381082⟩,⟨true,3362487⟩⟩, ⟨⟨false,343568⟩,⟨false,345971⟩⟩,
        ⟨⟨true,34849⟩,⟨true,34435⟩⟩, ⟨⟨false,3538⟩,⟨false,3705⟩⟩, ⟨⟨true,449⟩,⟨true,304⟩⟩,
        ⟨⟨true,13⟩,⟨false,132⟩⟩, ⟨⟨true,81⟩,⟨false,63⟩⟩], [
        ⟨⟨false,1568937465046⟩,⟨false,1569475520267⟩⟩,
        ⟨⟨true,42770493154⟩,⟨true,42664489045⟩⟩, ⟨⟨false,5049424431⟩,⟨false,5060969194⟩⟩,
        ⟨⟨true,359357967⟩,⟨true,358061403⟩⟩, ⟨⟨false,36812747⟩,⟨false,36965445⟩⟩,
        ⟨⟨true,3398502⟩,⟨true,3379808⟩⟩, ⟨⟨false,345368⟩,⟨false,347787⟩⟩,
        ⟨⟨true,35038⟩,⟨true,34625⟩⟩, ⟨⟨false,3558⟩,⟨false,3726⟩⟩, ⟨⟨true,453⟩,⟨true,306⟩⟩,
        ⟨⟨true,13⟩,⟨false,132⟩⟩, ⟨⟨true,81⟩,⟨false,63⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2049407234545⟩,⟨false,2050233781832⟩⟩, [
        ⟨⟨false,2045003709938⟩,⟨false,2045834087507⟩⟩,
        ⟨⟨true,1022595358⟩,⟨true,867366485⟩⟩, ⟨⟨false,8776782063⟩,⟨false,8794489764⟩⟩,
        ⟨⟨true,8791636⟩,⟨true,6610117⟩⟩, ⟨⟨false,70092182⟩,⟨false,70366185⟩⟩,
        ⟨⟨true,92977⟩,⟨true,58124⟩⟩, ⟨⟨false,673551⟩,⟨false,678100⟩⟩,
        ⟨⟨true,1169⟩,⟨true,452⟩⟩, ⟨⟨false,7008⟩,⟨false,7246⟩⟩, ⟨⟨true,106⟩,⟨false,89⟩⟩,
        ⟨⟨false,5⟩,⟨false,199⟩⟩, ⟨⟨true,96⟩,⟨false,96⟩⟩], [
        ⟨⟨false,2049407234545⟩,⟨false,2050233781832⟩⟩,
        ⟨⟨true,1026326014⟩,⟨true,871355622⟩⟩, ⟨⟨false,8811948525⟩,⟨false,8829721693⟩⟩,
        ⟨⟨true,8834727⟩,⟨true,6642776⟩⟩, ⟨⟨false,70430246⟩,⟨false,70705724⟩⟩,
        ⟨⟨true,93484⟩,⟨true,58432⟩⟩, ⟨⟨false,677099⟩,⟨false,681683⟩⟩,
        ⟨⟨true,1173⟩,⟨true,458⟩⟩, ⟨⟨false,7047⟩,⟨false,7290⟩⟩, ⟨⟨true,108⟩,⟨false,89⟩⟩,
        ⟨⟨false,5⟩,⟨false,200⟩⟩, ⟨⟨true,96⟩,⟨false,96⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
    ⟨true, ⟨⟨false,948818054797⟩,⟨false,949415025643⟩⟩, [
        ⟨⟨false,944934399131⟩,⟨false,945534182883⟩⟩,
        ⟨⟨true,84169564630⟩,⟨true,84067432748⟩⟩, ⟨⟨false,7738626863⟩,⟨false,7754489279⟩⟩,
        ⟨⟨true,736484336⟩,⟨true,734217439⟩⟩, ⟨⟨false,71495313⟩,⟨false,71803843⟩⟩,
        ⟨⟨true,7156978⟩,⟨true,7116161⟩⟩, ⟨⟨false,721316⟩,⟨false,726641⟩⟩,
        ⟨⟨true,74926⟩,⟨true,74211⟩⟩, ⟨⟨false,7717⟩,⟨false,7838⟩⟩, ⟨⟨true,847⟩,⟨true,792⟩⟩,
        ⟨⟨false,64⟩,⟨false,114⟩⟩, ⟨⟨true,38⟩,⟨false,11⟩⟩], [
        ⟨⟨false,948818054797⟩,⟨false,949415025643⟩⟩,
        ⟨⟨true,84538362470⟩,⟨true,84435772684⟩⟩, ⟨⟨false,7774498527⟩,⟨false,7790448469⟩⟩,
        ⟨⟨true,740068751⟩,⟨true,737788267⟩⟩, ⟨⟨false,71857307⟩,⟨false,72167776⟩⟩,
        ⟨⟨true,7194495⟩,⟨true,7153419⟩⟩, ⟨⟨false,725197⟩,⟨false,730561⟩⟩,
        ⟨⟨true,75343⟩,⟨true,74617⟩⟩, ⟨⟨false,7759⟩,⟨false,7883⟩⟩, ⟨⟨true,853⟩,⟨true,796⟩⟩,
        ⟨⟨false,64⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,11⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,1628346930407⟩,⟨false,1629100483927⟩⟩, [
        ⟨⟨false,1624032312638⟩,⟨false,1624788444797⟩⟩,
        ⟨⟨true,105558084341⟩,⟨true,105411437600⟩⟩, ⟨⟨false,8598217343⟩,⟨false,8618299903⟩⟩,
        ⟨⟨true,775236925⟩,⟨true,772658159⟩⟩, ⟨⟨false,73316251⟩,⟨false,73646927⟩⟩,
        ⟨⟨true,7247998⟩,⟨true,7205612⟩⟩, ⟨⟨false,725806⟩,⟨false,731274⟩⟩,
        ⟨⟨true,75188⟩,⟨true,74424⟩⟩, ⟨⟨false,7710⟩,⟨false,7879⟩⟩, ⟨⟨true,879⟩,⟨true,776⟩⟩,
        ⟨⟨false,48⟩,⟨false,146⟩⟩, ⟨⟨true,70⟩,⟨false,27⟩⟩], [
        ⟨⟨false,1628346930407⟩,⟨false,1629100483927⟩⟩,
        ⟨⟨true,105946228646⟩,⟨true,105799050240⟩⟩, ⟨⟨false,8635002087⟩,⟨false,8655179161⟩⟩,
        ⟨⟨true,778866759⟩,⟨true,776273856⟩⟩, ⟨⟨false,73680507⟩,⟨false,74013162⟩⟩,
        ⟨⟨true,7285631⟩,⟨true,7242985⟩⟩, ⟨⟨false,729693⟩,⟨false,735199⟩⟩,
        ⟨⟨true,75606⟩,⟨true,74830⟩⟩, ⟨⟨false,7752⟩,⟨false,7924⟩⟩, ⟨⟨true,885⟩,⟨true,780⟩⟩,
        ⟨⟨false,48⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,27⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,2064125811208⟩,⟨false,2064981273894⟩⟩, [
        ⟨⟨false,2059596718389⟩,⟨false,2060454933820⟩⟩,
        ⟨⟨true,94028327823⟩,⟨true,93852608235⟩⟩, ⟨⟨false,9025939486⟩,⟨false,9047712988⟩⟩,
        ⟨⟨true,757075943⟩,⟨true,754374889⟩⟩, ⟨⟨false,74145671⟩,⟨false,74484968⟩⟩,
        ⟨⟨true,7208378⟩,⟨true,7165365⟩⟩, ⟨⟨false,727741⟩,⟨false,733288⟩⟩,
        ⟨⟨true,75110⟩,⟨true,74297⟩⟩, ⟨⟨false,7697⟩,⟨false,7914⟩⟩, ⟨⟨true,895⟩,⟨true,744⟩⟩,
        ⟨⟨false,32⟩,⟨false,178⟩⟩, ⟨⟨true,86⟩,⟨false,59⟩⟩], [
        ⟨⟨false,2064125811208⟩,⟨false,2064981273894⟩⟩,
        ⟨⟨true,94407338394⟩,⟨true,94231122524⟩⟩, ⟨⟨false,9063140326⟩,⟨false,9085010371⟩⟩,
        ⟨⟨true,760685882⟩,⟨true,757970526⟩⟩, ⟨⟨false,74510910⟩,⟨false,74852194⟩⟩,
        ⟨⟨true,7245962⟩,⟨true,7202686⟩⟩, ⟨⟨false,731630⟩,⟨false,737215⟩⟩,
        ⟨⟨true,75528⟩,⟨true,74703⟩⟩, ⟨⟨false,7739⟩,⟨false,7959⟩⟩, ⟨⟨true,901⟩,⟨true,748⟩⟩,
        ⟨⟨false,32⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,59⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,2314359888790⟩,⟨false,2315385856341⟩⟩, [
        ⟨⟨false,2308895841898⟩,⟨false,2309925007446⟩⟩,
        ⟨⟨true,72885436753⟩,⟨true,72682009428⟩⟩, ⟨⟨false,10889725289⟩,⟨false,10914796034⟩⟩,
        ⟨⟨true,586782342⟩,⟨true,583690288⟩⟩, ⟨⟨false,90209390⟩,⟨false,90601660⟩⟩,
        ⟨⟨true,5650472⟩,⟨true,5600386⟩⟩, ⟨⟨false,882413⟩,⟨false,888915⟩⟩,
        ⟨⟨true,59462⟩,⟨true,58497⟩⟩, ⟨⟨false,9291⟩,⟨false,9563⟩⟩, ⟨⟨true,751⟩,⟨true,551⟩⟩,
        ⟨⟨false,28⟩,⟨false,223⟩⟩, ⟨⟨true,102⟩,⟨false,91⟩⟩], [
        ⟨⟨false,2314359888790⟩,⟨false,2315385856341⟩⟩,
        ⟨⟨true,73179007019⟩,⟨true,72975083989⟩⟩, ⟨⟨false,10934990965⟩,⟨false,10960157633⟩⟩,
        ⟨⟨true,589610247⟩,⟨true,586502580⟩⟩, ⟨⟨false,90652269⟩,⟨false,91046800⟩⟩,
        ⟨⟨true,5680194⟩,⟨true,5629802⟩⟩, ⟨⟨false,887112⟩,⟨false,893656⟩⟩,
        ⟨⟨true,59793⟩,⟨true,58819⟩⟩, ⟨⟨false,9343⟩,⟨false,9615⟩⟩, ⟨⟨true,755⟩,⟨true,554⟩⟩,
        ⟨⟨false,28⟩,⟨false,224⟩⟩, ⟨⟨true,102⟩,⟨false,91⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
        (hz : (⟨⟨false,515396075520⟩,⟨false,549755813888⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 0 bands d0 d1 θ :=
    enclose (p := 0) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,515396075520⟩,⟨false,549755813888⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P0Z18B1
