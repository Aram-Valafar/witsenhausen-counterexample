import Discharge.CalEarly.P1Z19D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z19B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P1Z19D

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

private def midA : Iv := ⟨⟨false,7168184567032⟩,⟨false,7171446090563⟩⟩
private def halfA : Iv := ⟨⟨false,3664880698549⟩,⟨false,3664920369789⟩⟩
private def midB : Iv := ⟨⟨false,14628311566332⟩,⟨false,14631690812046⟩⟩
private def halfB : Iv := ⟨⟨false,3795246300745⟩,⟨false,3795324351698⟩⟩
private def midDiff : Iv := ⟨⟨true,7460244721484⟩,⟨true,7460126999296⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3705423900192⟩,⟨true,3705361633850⟩⟩,
    ⟨⟨false,128640585332⟩,⟨false,128640676688⟩⟩, ⟨⟨false,431067439⟩,⟨false,431251484⟩⟩,
    ⟨⟨true,20298512⟩,⟨true,20296475⟩⟩, ⟨⟨true,479906⟩,⟨true,479727⟩⟩,
    ⟨⟨false,23944⟩,⟨false,23954⟩⟩, ⟨⟨false,525⟩,⟨false,529⟩⟩, ⟨⟨true,16⟩,⟨true,14⟩⟩,
    ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3705359000857⟩,⟨false,3705426588509⟩⟩,
    ⟨⟨false,129392026820⟩,⟨false,129392728719⟩⟩, ⟨⟨false,815713187⟩,⟨false,815872578⟩⟩,
    ⟨⟨true,15747580⟩,⟨true,15745907⟩⟩, ⟨⟨true,771704⟩,⟨true,771596⟩⟩,
    ⟨⟨false,15040⟩,⟨false,15046⟩⟩, ⟨⟨false,811⟩,⟨false,814⟩⟩, ⟨⟨true,10⟩,⟨true,8⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,929601348054⟩,⟨false,929900578474⟩⟩, [
        ⟨⟨false,925796973604⟩,⟨false,926101424265⟩⟩,
        ⟨⟨true,82430355717⟩,⟨true,82343086518⟩⟩, ⟨⟨false,7578232979⟩,⟨false,7593689750⟩⟩,
        ⟨⟨true,721199263⟩,⟨true,718888405⟩⟩, ⟨⟨false,69996799⟩,⟨false,70316973⟩⟩,
        ⟨⟨true,7009575⟩,⟨true,6966922⟩⟩, ⟨⟨false,706225⟩,⟨false,711798⟩⟩,
        ⟨⟨true,73413⟩,⟨true,72668⟩⟩, ⟨⟨false,7558⟩,⟨false,7682⟩⟩, ⟨⟨true,829⟩,⟨true,776⟩⟩,
        ⟨⟨false,63⟩,⟨false,111⟩⟩, ⟨⟨true,39⟩,⟨false,11⟩⟩], [
        ⟨⟨false,929601348054⟩,⟨false,929900578474⟩⟩,
        ⟨⟨true,82791383623⟩,⟨true,82703852151⟩⟩, ⟨⟨false,7613363769⟩,⟨false,7628893351⟩⟩,
        ⟨⟨true,724708787⟩,⟨true,722385415⟩⟩, ⟨⟨false,70351328⟩,⟨false,70673366⟩⟩,
        ⟨⟨true,7046324⟩,⟨true,7003411⟩⟩, ⟨⟨false,710026⟩,⟨false,715641⟩⟩,
        ⟨⟨true,73815⟩,⟨true,73069⟩⟩, ⟨⟨false,7601⟩,⟨false,7727⟩⟩, ⟨⟨true,832⟩,⟨true,780⟩⟩,
        ⟨⟨false,63⟩,⟨false,112⟩⟩, ⟨⟨true,39⟩,⟨false,11⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1604267126058⟩,⟨false,1604646577950⟩⟩, [
        ⟨⟨false,1600035046134⟩,⟨false,1600420196839⟩⟩,
        ⟨⟨true,103650131854⟩,⟨true,103511751371⟩⟩, ⟨⟨false,8430373100⟩,⟨false,8450505688⟩⟩,
        ⟨⟨true,759645566⟩,⟨true,756994113⟩⟩, ⟨⟨false,71802150⟩,⟨false,72146224⟩⟩,
        ⟨⟨true,7099959⟩,⟨true,7055632⟩⟩, ⟨⟨false,710681⟩,⟨false,716402⟩⟩,
        ⟨⟨true,73674⟩,⟨true,72880⟩⟩, ⟨⟨false,7551⟩,⟨false,7723⟩⟩, ⟨⟨true,861⟩,⟨true,760⟩⟩,
        ⟨⟨false,47⟩,⟨false,143⟩⟩, ⟨⟨true,71⟩,⟨false,27⟩⟩], [
        ⟨⟨false,1604267126058⟩,⟨false,1604646577950⟩⟩,
        ⟨⟨true,104030340131⟩,⟨true,103891634963⟩⟩, ⟨⟨false,8466409762⟩,⟨false,8486621846⟩⟩,
        ⟨⟨true,763200162⟩,⟨true,760535651⟩⟩, ⟨⟨false,72158928⟩,⟨false,72504903⟩⟩,
        ⟨⟨true,7136825⟩,⟨true,7092237⟩⟩, ⟨⟨false,714488⟩,⟨false,720250⟩⟩,
        ⟨⟨true,74076⟩,⟨true,73281⟩⟩, ⟨⟨false,7594⟩,⟨false,7768⟩⟩, ⟨⟨true,864⟩,⟨true,764⟩⟩,
        ⟨⟨false,47⟩,⟨false,144⟩⟩, ⟨⟨true,71⟩,⟨false,27⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2042819700152⟩,⟨false,2043258874204⟩⟩, [
        ⟨⟨false,2038371366397⟩,⟨false,2038816618729⟩⟩,
        ⟨⟨true,92038888815⟩,⟨true,91866260977⟩⟩, ⟨⟨false,8861290809⟩,⟨false,8883424386⟩⟩,
        ⟨⟨true,741351242⟩,⟨true,738559311⟩⟩, ⟨⟨false,72637325⟩,⟨false,72991095⟩⟩,
        ⟨⟨true,7060087⟩,⟨true,7015069⟩⟩, ⟨⟨false,712626⟩,⟨false,718431⟩⟩,
        ⟨⟨true,73595⟩,⟨true,72752⟩⟩, ⟨⟨false,7538⟩,⟨false,7758⟩⟩, ⟨⟨true,877⟩,⟨true,728⟩⟩,
        ⟨⟨false,31⟩,⟨false,175⟩⟩, ⟨⟨true,87⟩,⟨false,59⟩⟩], [
        ⟨⟨false,2042819700152⟩,⟨false,2043258874204⟩⟩,
        ⟨⟨true,92409889485⟩,⟨true,92236977596⟩⟩, ⟨⟨false,8897746730⟩,⟨false,8919961803⟩⟩,
        ⟨⟨true,744885805⟩,⟨true,742080640⟩⟩, ⟨⟨false,72995092⟩,⟨false,73350774⟩⟩,
        ⟨⟨true,7096902⟩,⟨true,7051622⟩⟩, ⟨⟨false,716436⟩,⟨false,722281⟩⟩,
        ⟨⟨true,73997⟩,⟨true,73153⟩⟩, ⟨⟨false,7581⟩,⟨false,7803⟩⟩, ⟨⟨true,880⟩,⟨true,732⟩⟩,
        ⟨⟨false,31⟩,⟨false,176⟩⟩, ⟨⟨true,87⟩,⟨false,59⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2298144167576⟩,⟨false,2298680122495⟩⟩, [
        ⟨⟨false,2292741404651⟩,⟨false,2293284519661⟩⟩,
        ⟨⟨true,70464508643⟩,⟨true,70266377422⟩⟩, ⟨⟨false,10763253498⟩,⟨false,10788791001⟩⟩,
        ⟨⟨true,567563768⟩,⟨true,564342057⟩⟩, ⟨⟨false,89030252⟩,⟨false,89443366⟩⟩,
        ⟨⟨true,5470394⟩,⟨true,5417429⟩⟩, ⟨⟨false,870430⟩,⟨false,877300⟩⟩,
        ⟨⟨true,57634⟩,⟨true,56628⟩⟩, ⟨⟨false,9162⟩,⟨false,9437⟩⟩, ⟨⟨true,730⟩,⟨true,532⟩⟩,
        ⟨⟨false,28⟩,⟨false,220⟩⟩, ⟨⟨true,103⟩,⟨false,91⟩⟩], [
        ⟨⟨false,2298144167576⟩,⟨false,2298680122495⟩⟩,
        ⟨⟨true,70748286275⟩,⟨true,70549915735⟩⟩, ⟨⟨false,10807942307⟩,⟨false,10833557764⟩⟩,
        ⟨⟨true,570300094⟩,⟨true,567063940⟩⟩, ⟨⟨false,89467258⟩,⟨false,89882557⟩⟩,
        ⟨⟨true,5499183⟩,⟨true,5445923⟩⟩, ⟨⟨false,875066⟩,⟨false,881982⟩⟩,
        ⟨⟨true,57950⟩,⟨true,56940⟩⟩, ⟨⟨false,9214⟩,⟨false,9493⟩⟩, ⟨⟨true,733⟩,⟨true,535⟩⟩,
        ⟨⟨false,28⟩,⟨false,221⟩⟩, ⟨⟨true,103⟩,⟨false,91⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
    ⟨true, ⟨⟨false,1940401520448⟩,⟨false,1941377430668⟩⟩, [
        ⟨⟨false,1932017144292⟩,⟨false,1932993204945⟩⟩,
        ⟨⟨true,177127208572⟩,⟨true,176861676435⟩⟩,
        ⟨⟨false,16705595826⟩,⟨false,16750731371⟩⟩, ⟨⟨true,1628032875⟩,⟨true,1621399475⟩⟩,
        ⟨⟨false,161032464⟩,⟨false,161944863⟩⟩, ⟨⟨true,16424458⟩,⟨true,16303280⟩⟩,
        ⟨⟨false,1677004⟩,⟨false,1692799⟩⟩, ⟨⟨true,176823⟩,⟨true,174770⟩⟩,
        ⟨⟨false,18399⟩,⟨false,18690⟩⟩, ⟨⟨true,2010⟩,⟨true,1935⟩⟩,
        ⟨⟨false,187⟩,⟨false,239⟩⟩, ⟨⟨true,51⟩,⟨true,2⟩⟩], [
        ⟨⟨false,1940401520448⟩,⟨false,1941377430668⟩⟩,
        ⟨⟨true,177942172684⟩,⟨true,177675525709⟩⟩,
        ⟨⟨false,16786433171⟩,⟨false,16831804523⟩⟩, ⟨⟨true,1636255765⟩,⟨true,1629584462⟩⟩,
        ⟨⟨false,161874492⟩,⟨false,162792379⟩⟩, ⟨⟨true,16512982⟩,⟨true,16391048⟩⟩,
        ⟨⟨false,1686253⟩,⟨false,1702147⟩⟩, ⟨⟨true,177819⟩,⟨true,175751⟩⟩,
        ⟨⟨false,18505⟩,⟨false,18798⟩⟩, ⟨⟨true,2023⟩,⟨true,1946⟩⟩,
        ⟨⟨false,188⟩,⟨false,240⟩⟩, ⟨⟨true,51⟩,⟨true,2⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,2819669992484⟩,⟨false,2820942125432⟩⟩, [
        ⟨⟨false,2810654248634⟩,⟨false,2811926357262⟩⟩,
        ⟨⟨true,207153669258⟩,⟨true,206793600683⟩⟩,
        ⟨⟨false,17963667449⟩,⟨false,18017067437⟩⟩, ⟨⟨true,1686546246⟩,⟨true,1679305869⟩⟩,
        ⟨⟨false,163836528⟩,⟨false,164791750⟩⟩, ⟨⟨true,16567711⟩,⟨true,16443549⟩⟩,
        ⟨⟨false,1684167⟩,⟨false,1700199⟩⟩, ⟨⟨true,177233⟩,⟨true,175125⟩⟩,
        ⟨⟨false,18400⟩,⟨false,18739⟩⟩, ⟨⟨true,2042⟩,⟨true,1919⟩⟩,
        ⟨⟨false,171⟩,⟨false,271⟩⟩, ⟨⟨true,83⟩,⟨false,14⟩⟩], [
        ⟨⟨false,2819669992484⟩,⟨false,2820942125432⟩⟩,
        ⟨⟨true,207997817427⟩,⟨true,207636511104⟩⟩,
        ⟨⟨false,18045912275⟩,⟨false,18099560394⟩⟩, ⟨⟨true,1694840559⟩,⟨true,1687561291⟩⟩,
        ⟨⟨false,164682162⟩,⟨false,165642942⟩⟩, ⟨⟨true,16656429⟩,⟨true,16531503⟩⟩,
        ⟨⟨false,1693426⟩,⟨false,1709557⟩⟩, ⟨⟨true,178230⟩,⟨true,176106⟩⟩,
        ⟨⟨false,18506⟩,⟨false,18847⟩⟩, ⟨⟨true,2055⟩,⟨true,1930⟩⟩,
        ⟨⟨false,172⟩,⟨false,272⟩⟩, ⟨⟨true,83⟩,⟨false,14⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,3173710421539⟩,⟨false,3175115527093⟩⟩, [
        ⟨⟨false,3164542535387⟩,⟨false,3165948049931⟩⟩,
        ⟨⟨true,198634775087⟩,⟨true,198240140169⟩⟩,
        ⟨⟨false,18266580957⟩,⟨false,18321572677⟩⟩, ⟨⟨true,1673994100⟩,⟨true,1666655917⟩⟩,
        ⟨⟨false,164401068⟩,⟨false,165362898⟩⟩, ⟨⟨true,16541017⟩,⟨true,16416380⟩⟩,
        ⟨⟨false,1685457⟩,⟨false,1701557⟩⟩, ⟨⟨true,177187⟩,⟨true,175030⟩⟩,
        ⟨⟨false,18385⟩,⟨false,18772⟩⟩, ⟨⟨true,2058⟩,⟨true,1887⟩⟩,
        ⟨⟨false,155⟩,⟨false,303⟩⟩, ⟨⟨true,99⟩,⟨false,46⟩⟩], [
        ⟨⟨false,3173710421539⟩,⟨false,3175115527093⟩⟩,
        ⟨⟨true,199472606609⟩,⟨true,199076759487⟩⟩,
        ⟨⟨false,18349110110⟩,⟨false,18404349483⟩⟩, ⟨⟨true,1682274994⟩,⟨true,1674897811⟩⟩,
        ⟨⟨false,165247360⟩,⟨false,166214757⟩⟩, ⟨⟨true,16629700⟩,⟨true,16504302⟩⟩,
        ⟨⟨false,1694717⟩,⟨false,1710918⟩⟩, ⟨⟨true,178184⟩,⟨true,176011⟩⟩,
        ⟨⟨false,18491⟩,⟨false,18880⟩⟩, ⟨⟨true,2071⟩,⟨true,1898⟩⟩,
        ⟨⟨false,156⟩,⟨false,304⟩⟩, ⟨⟨true,99⟩,⟨false,46⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,3300377745570⟩,⟨false,3301870527686⟩⟩, [
        ⟨⟨false,3290755369740⟩,⟨false,3292249219477⟩⟩,
        ⟨⟨true,188154092069⟩,⟨true,187745867981⟩⟩,
        ⟨⟨false,19172008023⟩,⟨false,19228998295⟩⟩, ⟨⟨true,1592729181⟩,⟨true,1585158775⟩⟩,
        ⟨⟨false,171953649⟩,⟨false,172943341⟩⟩, ⟨⟨true,15817199⟩,⟨true,15688939⟩⟩,
        ⟨⟨false,1756674⟩,⟨false,1773275⟩⟩, ⟨⟨true,170032⟩,⟨true,167786⟩⟩,
        ⟨⟨false,19098⟩,⟨false,19537⟩⟩, ⟨⟨true,2004⟩,⟨true,1785⟩⟩,
        ⟨⟨false,143⟩,⟨false,339⟩⟩, ⟨⟨true,115⟩,⟨false,78⟩⟩], [
        ⟨⟨false,3300377745570⟩,⟨false,3301870527686⟩⟩,
        ⟨⟨true,188951136043⟩,⟨true,188541712169⟩⟩,
        ⟨⟨false,19258329299⟩,⟨false,19315567381⟩⟩, ⟨⟨true,1600646436⟩,⟨true,1593036879⟩⟩,
        ⟨⟨false,172835730⟩,⟨false,173831063⟩⟩, ⟨⟨true,15902284⟩,⟨true,15773239⟩⟩,
        ⟨⟨false,1766307⟩,⟨false,1783006⟩⟩, ⟨⟨true,170993⟩,⟨true,168726⟩⟩,
        ⟨⟨false,19208⟩,⟨false,19649⟩⟩, ⟨⟨true,2017⟩,⟨true,1796⟩⟩,
        ⟨⟨false,144⟩,⟨false,340⟩⟩, ⟨⟨true,115⟩,⟨false,78⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
        (hz : (⟨⟨true,635655159808⟩,⟨true,618475290624⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 1 bands d0 d1 θ :=
    enclose (p := 1) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,635655159808⟩,⟨true,618475290624⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z19B1
