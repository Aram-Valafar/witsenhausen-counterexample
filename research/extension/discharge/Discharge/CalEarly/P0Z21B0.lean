import Discharge.CalEarly.P0Z21D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P0Z21B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P0Z21D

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

private def midA : Iv := ⟨⟨false,128849018880⟩,⟨false,135291469824⟩⟩
private def halfA : Iv := ⟨⟨false,3622491821257⟩,⟨false,3622493229456⟩⟩
private def midB : Iv := ⟨⟨false,7419229818089⟩,⟨false,7425753176803⟩⟩
private def halfB : Iv := ⟨⟨false,3667888977952⟩,⟨false,3667968477525⟩⟩
private def midDiff : Iv := ⟨⟨true,7290461706979⟩,⟨true,7290380799209⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3611848399426⟩,⟨true,3611802688962⟩⟩,
    ⟨⟨false,128620086945⟩,⟨false,128620088815⟩⟩, ⟨⟨false,8009796⟩,⟨false,8410299⟩⟩,
    ⟨⟨true,22856263⟩,⟨true,22856161⟩⟩, ⟨⟨true,10165⟩,⟨true,9678⟩⟩,
    ⟨⟨false,30107⟩,⟨false,30109⟩⟩, ⟨⟨false,11⟩,⟨false,13⟩⟩, ⟨⟨true,22⟩,⟨true,21⟩⟩,
    ⟨⟨true,1⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3611802768594⟩,⟨false,3611848396914⟩⟩,
    ⟨⟨false,128647230215⟩,⟨false,128647414216⟩⟩, ⟨⟨false,445201281⟩,⟨false,445569476⟩⟩,
    ⟨⟨true,20143142⟩,⟨true,20139071⟩⟩, ⟨⟨true,493222⟩,⟨true,492872⟩⟩,
    ⟨⟨false,23590⟩,⟨false,23604⟩⟩, ⟨⟨false,538⟩,⟨false,542⟩⟩, ⟨⟨true,15⟩,⟨true,13⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,490500268533⟩,⟨false,490795697690⟩⟩, [
        ⟨⟨false,488579284469⟩,⟨false,488875550647⟩⟩,
        ⟨⟨true,42518512176⟩,⟨true,42468401485⟩⟩, ⟨⟨false,3829339866⟩,⟨false,3835747028⟩⟩,
        ⟨⟨true,357788694⟩,⟨true,356868536⟩⟩, ⟨⟨false,34235321⟩,⟨false,34361365⟩⟩,
        ⟨⟨true,3383231⟩,⟨true,3366456⟩⟩, ⟨⟨false,337950⟩,⟨false,340167⟩⟩,
        ⟨⟨true,34817⟩,⟨true,34499⟩⟩, ⟨⟨false,3558⟩,⟨false,3630⟩⟩, ⟨⟨true,401⟩,⟨true,351⟩⟩,
        ⟨⟨false,19⟩,⟨false,68⟩⟩, ⟨⟨true,33⟩,⟨false,15⟩⟩], [
        ⟨⟨false,490500268533⟩,⟨false,490795697690⟩⟩,
        ⟨⟨true,42697563308⟩,⟨true,42647523945⟩⟩, ⟨⟨false,3846516221⟩,⟨false,3852953905⟩⟩,
        ⟨⟨true,359482963⟩,⟨true,358557788⟩⟩, ⟨⟨false,34404930⟩,⟨false,34531711⟩⟩,
        ⟨⟨true,3400662⟩,⟨true,3383783⟩⟩, ⟨⟨false,339748⟩,⟨false,341974⟩⟩,
        ⟨⟨true,35007⟩,⟨true,34689⟩⟩, ⟨⟨false,3578⟩,⟨false,3649⟩⟩, ⟨⟨true,405⟩,⟨true,354⟩⟩,
        ⟨⟨false,20⟩,⟨false,68⟩⟩, ⟨⟨true,33⟩,⟨false,15⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1032541513227⟩,⟨false,1032959492466⟩⟩, [
        ⟨⟨false,1030315130080⟩,⟨false,1030735076887⟩⟩,
        ⟨⟨true,58250643389⟩,⟨true,58172133591⟩⟩, ⟨⟨false,4437391726⟩,⟨false,4446410031⟩⟩,
        ⟨⟨true,384503365⟩,⟨true,383391869⟩⟩, ⟨⟨false,35469634⟩,⟨false,35609218⟩⟩,
        ⟨⟨true,3444010⟩,⟨true,3426261⟩⟩, ⟨⟨false,340915⟩,⟨false,343233⟩⟩,
        ⟨⟨true,34997⟩,⟨true,34631⟩⟩, ⟨⟨false,3548⟩,⟨false,3668⟩⟩, ⟨⟨true,433⟩,⟨true,335⟩⟩,
        ⟨⟨false,3⟩,⟨false,100⟩⟩, ⟨⟨true,65⟩,⟨false,31⟩⟩], [
        ⟨⟨false,1032541513227⟩,⟨false,1032959492466⟩⟩,
        ⟨⟨true,58442980869⟩,⟨true,58364603747⟩⟩, ⟨⟨false,4455187140⟩,⟨false,4464239680⟩⟩,
        ⟨⟨true,386227943⟩,⟨true,385111140⟩⟩, ⟨⟨false,35640740⟩,⟨false,35781083⟩⟩,
        ⟨⟨true,3461516⟩,⟨true,3443663⟩⟩, ⟨⟨false,342715⟩,⟨false,345045⟩⟩,
        ⟨⟨true,35188⟩,⟨true,34821⟩⟩, ⟨⟨false,3568⟩,⟨false,3687⟩⟩, ⟨⟨true,437⟩,⟨true,338⟩⟩,
        ⟨⟨false,4⟩,⟨false,100⟩⟩, ⟨⟨true,65⟩,⟨false,31⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,1570347998131⟩,⟨false,1570887030515⟩⟩, [
        ⟨⟨false,1567819334144⟩,⟨false,1568361447059⟩⟩,
        ⟨⟨true,42695275927⟩,⟨true,42588300689⟩⟩, ⟨⟨false,5039247336⟩,⟨false,5050837846⟩⟩,
        ⟨⟨true,358256198⟩,⟨true,356956086⟩⟩, ⟨⟨false,36691155⟩,⟨false,36844094⟩⟩,
        ⟨⟨true,3384812⟩,⟨true,3366105⟩⟩, ⟨⟨false,343849⟩,⟨false,346268⟩⟩,
        ⟨⟨true,34866⟩,⟨true,34451⟩⟩, ⟨⟨false,3538⟩,⟨false,3706⟩⟩, ⟨⟨true,449⟩,⟨true,303⟩⟩,
        ⟨⟨true,13⟩,⟨false,132⟩⟩, ⟨⟨true,81⟩,⟨false,63⟩⟩], [
        ⟨⟨false,1570347998131⟩,⟨false,1570887030515⟩⟩,
        ⟨⟨true,42874404861⟩,⟨true,42767623023⟩⟩, ⟨⟨false,5057655402⟩,⟨false,5069283789⟩⟩,
        ⟨⟨true,359951062⟩,⟨true,358645358⟩⟩, ⟨⟨false,36863743⟩,⟨false,37017464⟩⟩,
        ⟨⟨true,3402241⟩,⟨true,3383430⟩⟩, ⟨⟨false,345654⟩,⟨false,348084⟩⟩,
        ⟨⟨true,35057⟩,⟨true,34641⟩⟩, ⟨⟨false,3558⟩,⟨false,3725⟩⟩, ⟨⟨true,453⟩,⟨true,306⟩⟩,
        ⟨⟨true,12⟩,⟨false,132⟩⟩, ⟨⟨true,81⟩,⟨false,63⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2049441321870⟩,⟨false,2050267904961⟩⟩, [
        ⟨⟨false,2045037681337⟩,⟨false,2045868143536⟩⟩,
        ⟨⟨true,1230130384⟩,⟨true,1074025666⟩⟩, ⟨⟨false,8776915138⟩,⟨false,8794722216⟩⟩,
        ⟨⟨true,10019909⟩,⟨true,7827114⟩⟩, ⟨⟨false,70092714⟩,⟨false,70368005⟩⟩,
        ⟨⟨true,100605⟩,⟨true,65600⟩⟩, ⟨⟨false,673544⟩,⟨false,678117⟩⟩,
        ⟨⟨true,1205⟩,⟨true,485⟩⟩, ⟨⟨false,7006⟩,⟨false,7248⟩⟩, ⟨⟨true,105⟩,⟨false,90⟩⟩,
        ⟨⟨false,5⟩,⟨false,199⟩⟩, ⟨⟨true,96⟩,⟨false,96⟩⟩], [
        ⟨⟨false,2049441321870⟩,⟨false,2050267904961⟩⟩,
        ⟨⟨true,1234472347⟩,⟨true,1078628009⟩⟩, ⟨⟨false,8812082549⟩,⟨false,8829954367⟩⟩,
        ⟨⟨true,10066788⟩,⟨true,7863549⟩⟩, ⟨⟨false,70430771⟩,⟨false,70707556⟩⟩,
        ⟨⟨true,101130⟩,⟨true,65923⟩⟩, ⟨⟨false,677101⟩,⟨false,681699⟩⟩,
        ⟨⟨true,1211⟩,⟨true,489⟩⟩, ⟨⟨false,7046⟩,⟨false,7288⟩⟩, ⟨⟨true,108⟩,⟨false,89⟩⟩,
        ⟨⟨false,6⟩,⟨false,200⟩⟩, ⟨⟨true,96⟩,⟨false,96⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
    ⟨true, ⟨⟨false,951725672247⟩,⟨false,952324493374⟩⟩, [
        ⟨⟨false,947825823225⟩,⟨false,948427450955⟩⟩,
        ⟨⟨true,84475806631⟩,⟨true,84372936328⟩⟩, ⟨⟨false,7770865476⟩,⟨false,7786852623⟩⟩,
        ⟨⟨true,739924204⟩,⟨true,737639063⟩⟩, ⟨⟨false,71861605⟩,⟨false,72172658⟩⟩,
        ⟨⟨true,7196892⟩,⟨true,7155741⟩⟩, ⟨⟨false,725632⟩,⟨false,731002⟩⟩,
        ⟨⟨true,75409⟩,⟨true,74686⟩⟩, ⟨⟨false,7768⟩,⟨false,7892⟩⟩, ⟨⟨true,854⟩,⟨true,798⟩⟩,
        ⟨⟨false,64⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,10⟩⟩], [
        ⟨⟨false,951725672247⟩,⟨false,952324493374⟩⟩,
        ⟨⟨true,84846325769⟩,⟨true,84742995669⟩⟩, ⟨⟨false,7806921188⟩,⟨false,7822996399⟩⟩,
        ⟨⟨true,743528598⟩,⟨true,741229775⟩⟩, ⟨⟨false,72225771⟩,⟨false,72538767⟩⟩,
        ⟨⟨true,7234655⟩,⟨true,7193237⟩⟩, ⟨⟨false,729539⟩,⟨false,734945⟩⟩,
        ⟨⟨true,75823⟩,⟨true,75097⟩⟩, ⟨⟨false,7817⟩,⟨false,7935⟩⟩, ⟨⟨true,858⟩,⟨true,806⟩⟩,
        ⟨⟨false,65⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,10⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,1631985382278⟩,⟨false,1632741410578⟩⟩, [
        ⟨⟨false,1627653001874⟩,⟨false,1628411580835⟩⟩,
        ⟨⟨true,105923171324⟩,⟨true,105775472151⟩⟩, ⟨⟨false,8633601058⟩,⟨false,8653833734⟩⟩,
        ⟨⟨true,778851546⟩,⟨true,776252558⟩⟩, ⟨⟨false,73692186⟩,⟨false,74025536⟩⟩,
        ⟨⟨true,7288466⟩,⟨true,7245737⟩⟩, ⟨⟨false,730153⟩,⟨false,735666⟩⟩,
        ⟨⟨true,75673⟩,⟨true,74901⟩⟩, ⟨⟨false,7761⟩,⟨false,7933⟩⟩, ⟨⟨true,886⟩,⟨true,782⟩⟩,
        ⟨⟨false,48⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,26⟩⟩], [
        ⟨⟨false,1631985382278⟩,⟨false,1632741410578⟩⟩,
        ⟨⟨true,106313123978⟩,⟨true,106164891053⟩⟩, ⟨⟨false,8670574694⟩,⟨false,8690902463⟩⟩,
        ⟨⟨true,782501640⟩,⟨true,779888411⟩⟩, ⟨⟨false,74058632⟩,⟨false,74393956⟩⟩,
        ⟨⟨true,7326348⟩,⟨true,7283348⟩⟩, ⟨⟨false,734067⟩,⟨false,739617⟩⟩,
        ⟨⟨true,76088⟩,⟨true,75312⟩⟩, ⟨⟨false,7810⟩,⟨false,7976⟩⟩, ⟨⟨true,890⟩,⟨true,790⟩⟩,
        ⟨⟨false,49⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,26⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,2067357732303⟩,⟨false,2068215871795⟩⟩, [
        ⟨⟨false,2062811682822⟩,⟨false,2063672549777⟩⟩,
        ⟨⟨true,94427014704⟩,⟨true,94250123172⟩⟩, ⟨⟨false,9059708519⟩,⟨false,9081634466⟩⟩,
        ⟨⟨true,760773840⟩,⟨true,758052648⟩⟩, ⟨⟨false,74517153⟩,⟨false,74859114⟩⟩,
        ⟨⟨true,7249091⟩,⟨true,7205732⟩⟩, ⟨⟨false,732075⟩,⟨false,737667⟩⟩,
        ⟨⟨true,75595⟩,⟨true,74775⟩⟩, ⟨⟨false,7748⟩,⟨false,7968⟩⟩, ⟨⟨true,902⟩,⟨true,750⟩⟩,
        ⟨⟨false,32⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,58⟩⟩], [
        ⟨⟨false,2067357732303⟩,⟨false,2068215871795⟩⟩,
        ⟨⟨true,94807875346⟩,⟨true,94630485378⟩⟩, ⟨⟨false,9097096024⟩,⟨false,9119119084⟩⟩,
        ⟨⟨true,764404162⟩,⟨true,761668554⟩⟩, ⟨⟨false,74884576⟩,⟨false,75228519⟩⟩,
        ⟨⟨true,7286922⟩,⟨true,7243295⟩⟩, ⟨⟨false,735991⟩,⟨false,741620⟩⟩,
        ⟨⟨true,76010⟩,⟨true,75186⟩⟩, ⟨⟨false,7797⟩,⟨false,8011⟩⟩, ⟨⟨true,906⟩,⟨true,758⟩⟩,
        ⟨⟨false,33⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,58⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,2316850849174⟩,⟨false,2317879246593⟩⟩, [
        ⟨⟨false,2311373676321⟩,⟨false,2312405251799⟩⟩,
        ⟨⟨true,73359218648⟩,⟨true,73154628797⟩⟩, ⟨⟨false,10915847078⟩,⟨false,10941072153⟩⟩,
        ⟨⟨true,591265454⟩,⟨true,588153350⟩⟩, ⟨⟨false,90499239⟩,⟨false,90894106⟩⟩,
        ⟨⟨true,5699784⟩,⟨true,5649371⟩⟩, ⟨⟨false,885829⟩,⟨false,892372⟩⟩,
        ⟨⟨true,60044⟩,⟨true,59075⟩⟩, ⟨⟨false,9331⟩,⟨false,9604⟩⟩, ⟨⟨true,760⟩,⟨true,559⟩⟩,
        ⟨⟨false,28⟩,⟨false,223⟩⟩, ⟨⟨true,102⟩,⟨false,90⟩⟩], [
        ⟨⟨false,2316850849174⟩,⟨false,2317879246593⟩⟩,
        ⟨⟨true,73655032607⟩,⟨true,73449945070⟩⟩, ⟨⟨false,10961258462⟩,⟨false,10986580046⟩⟩,
        ⟨⟨true,594118058⟩,⟨true,590990225⟩⟩, ⟨⟨false,90943841⟩,⟨false,91340965⟩⟩,
        ⟨⟨true,5729806⟩,⟨true,5679080⟩⟩, ⟨⟨false,890547⟩,⟨false,897136⟩⟩,
        ⟨⟨true,60378⟩,⟨true,59402⟩⟩, ⟨⟨false,9390⟩,⟨false,9656⟩⟩, ⟨⟨true,762⟩,⟨true,565⟩⟩,
        ⟨⟨false,29⟩,⟨false,223⟩⟩, ⟨⟨true,102⟩,⟨false,90⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
        (hz : (⟨⟨false,687194767360⟩,⟨false,721554505728⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 0 bands d0 d1 θ :=
    enclose (p := 0) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,687194767360⟩,⟨false,721554505728⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P0Z21B0
