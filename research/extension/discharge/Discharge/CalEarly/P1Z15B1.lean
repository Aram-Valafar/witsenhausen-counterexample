import Discharge.CalEarly.P1Z15D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z15B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P1Z15D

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

private def midA : Iv := ⟨⟨false,7142113571489⟩,⟨false,7145375372050⟩⟩
private def halfA : Iv := ⟨⟨false,3664574011392⟩,⟨false,3664613822276⟩⟩
private def midB : Iv := ⟨⟨false,14601319416641⟩,⟨false,14604699208969⟩⟩
private def halfB : Iv := ⟨⟨false,3794631833753⟩,⟨false,3794710014648⟩⟩
private def midDiff : Iv := ⟨⟨true,7459323836922⟩,⟨true,7459205845148⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3704926026181⟩,⟨true,3704863894429⟩⟩,
    ⟨⟨false,128639942393⟩,⟨false,128640034903⟩⟩, ⟨⟨false,429594713⟩,⟨false,429778857⟩⟩,
    ⟨⟨true,20314524⟩,⟨true,20312484⟩⟩, ⟨⟨true,478523⟩,⟨true,478346⟩⟩,
    ⟨⟨false,23980⟩,⟨false,23989⟩⟩, ⟨⟨false,524⟩,⟨false,528⟩⟩, ⟨⟨true,16⟩,⟨true,14⟩⟩,
    ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3704860684156⟩,⟨false,3704929291782⟩⟩,
    ⟨⟨false,129386639670⟩,⟨false,129387344553⟩⟩, ⟨⟨false,814437885⟩,⟨false,814597331⟩⟩,
    ⟨⟨true,15760915⟩,⟨true,15759238⟩⟩, ⟨⟨true,770878⟩,⟨true,770770⟩⟩,
    ⟨⟨false,15062⟩,⟨false,15068⟩⟩, ⟨⟨false,809⟩,⟨false,813⟩⟩, ⟨⟨true,10⟩,⟨true,8⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,927336892417⟩,⟨false,927635614227⟩⟩, [
        ⟨⟨false,923542421899⟩,⟨false,923846335147⟩⟩,
        ⟨⟨true,82222312549⟩,⟨true,82135449374⟩⟩, ⟨⟨false,7558537369⟩,⟨false,7573923044⟩⟩,
        ⟨⟨true,719272545⟩,⟨true,716972026⟩⟩, ⟨⟨false,69806276⟩,⟨false,70125054⟩⟩,
        ⟨⟨true,6990110⟩,⟨true,6947631⟩⟩, ⟨⟨false,704243⟩,⟨false,709800⟩⟩,
        ⟨⟨true,73200⟩,⟨true,72464⟩⟩, ⟨⟨false,7537⟩,⟨false,7662⟩⟩, ⟨⟨true,826⟩,⟨true,775⟩⟩,
        ⟨⟨false,63⟩,⟨false,111⟩⟩, ⟨⟨true,38⟩,⟨false,11⟩⟩], [
        ⟨⟨false,927336892417⟩,⟨false,927635614227⟩⟩,
        ⟨⟨true,82582376792⟩,⟨true,82495252263⟩⟩, ⟨⟨false,7593572439⟩,⟨false,7609030650⟩⟩,
        ⟨⟨true,722772331⟩,⟨true,720459343⟩⟩, ⟨⟨false,70159807⟩,⟨false,70480442⟩⟩,
        ⟨⟨true,7026753⟩,⟨true,6984022⟩⟩, ⟨⟨false,708037⟩,⟨false,713622⟩⟩,
        ⟨⟨true,73604⟩,⟨true,72861⟩⟩, ⟨⟨false,7577⟩,⟨false,7703⟩⟩, ⟨⟨true,830⟩,⟨true,778⟩⟩,
        ⟨⟨false,63⟩,⟨false,111⟩⟩, ⟨⟨true,39⟩,⟨false,11⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1601425818036⟩,⟨false,1601804461629⟩⟩, [
        ⟨⟨false,1597204168360⟩,⟨false,1597588527389⟩⟩,
        ⟨⟨true,103417817600⟩,⟨true,103280020079⟩⟩, ⟨⟨false,8409586699⟩,⟨false,8429634961⟩⟩,
        ⟨⟨true,757665685⟩,⟨true,755025492⟩⟩, ⟨⟨false,71609036⟩,⟨false,71951647⟩⟩,
        ⟨⟨true,7080359⟩,⟨true,7036208⟩⟩, ⟨⟨false,708690⟩,⟨false,714396⟩⟩,
        ⟨⟨true,73461⟩,⟨true,72676⟩⟩, ⟨⟨false,7530⟩,⟨false,7703⟩⟩, ⟨⟨true,858⟩,⟨true,759⟩⟩,
        ⟨⟨false,47⟩,⟨false,143⟩⟩, ⟨⟨true,70⟩,⟨false,27⟩⟩], [
        ⟨⟨false,1601425818036⟩,⟨false,1601804461629⟩⟩,
        ⟨⟨true,103797035768⟩,⟨true,103658914639⟩⟩, ⟨⟨false,8445526337⟩,⟨false,8465653801⟩⟩,
        ⟨⟨true,761210474⟩,⟨true,758557273⟩⟩, ⟨⟨false,71964806⟩,⟨false,72309319⟩⟩,
        ⟨⟨true,7117119⟩,⟨true,7072718⟩⟩, ⟨⟨false,712491⟩,⟨false,718226⟩⟩,
        ⟨⟨true,73865⟩,⟨true,73073⟩⟩, ⟨⟨false,7570⟩,⟨false,7744⟩⟩, ⟨⟨true,862⟩,⟨true,762⟩⟩,
        ⟨⟨false,47⟩,⟨false,143⟩⟩, ⟨⟨true,71⟩,⟨false,27⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2040305779247⟩,⟨false,2040743975252⟩⟩, [
        ⟨⟨false,2035867608915⟩,⟨false,2036311898256⟩⟩,
        ⟨⟨true,91793979357⟩,⟨true,91621984181⟩⟩, ⟨⟨false,8841039376⟩,⟨false,8863088567⟩⟩,
        ⟨⟨true,739346848⟩,⟨true,736566122⟩⟩, ⟨⟨false,72445389⟩,⟨false,72797700⟩⟩,
        ⟨⟨true,7040427⟩,⟨true,6995583⟩⟩, ⟨⟨false,710638⟩,⟨false,716427⟩⟩,
        ⟨⟨true,73382⟩,⟨true,72548⟩⟩, ⟨⟨false,7517⟩,⟨false,7738⟩⟩, ⟨⟨true,874⟩,⟨true,727⟩⟩,
        ⟨⟨false,31⟩,⟨false,175⟩⟩, ⟨⟨true,86⟩,⟨false,59⟩⟩], [
        ⟨⟨false,2040305779247⟩,⟨false,2040743975252⟩⟩,
        ⟨⟨true,92163977614⟩,⟨true,91991699510⟩⟩, ⟨⟨false,8877398865⟩,⟨false,8899529257⟩⟩,
        ⟨⟨true,742871575⟩,⟨true,740077665⟩⟩, ⟨⟨false,72802148⟩,⟨false,73156373⟩⟩,
        ⟨⟨true,7077138⟩,⟨true,7032045⟩⟩, ⟨⟨false,714442⟩,⟨false,720260⟩⟩,
        ⟨⟨true,73785⟩,⟨true,72945⟩⟩, ⟨⟨false,7557⟩,⟨false,7779⟩⟩, ⟨⟨true,878⟩,⟨true,730⟩⟩,
        ⟨⟨false,31⟩,⟨false,175⟩⟩, ⟨⟨true,87⟩,⟨false,59⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2296235106395⟩,⟨false,2296770156565⟩⟩, [
        ⟨⟨false,2290840086805⟩,⟨false,2291382311271⟩⟩,
        ⟨⟨true,70166604540⟩,⟨true,69969079239⟩⟩, ⟨⟨false,10747831366⟩,⟨false,10773285957⟩⟩,
        ⟨⟨true,565105465⟩,⟨true,561894479⟩⟩, ⟨⟨false,88882154⟩,⟨false,89293902⟩⟩,
        ⟨⟨true,5446400⟩,⟨true,5393600⟩⟩, ⟨⟨false,868877⟩,⟨false,875736⟩⟩,
        ⟨⟨true,57377⟩,⟨true,56377⟩⟩, ⟨⟨false,9147⟩,⟨false,9423⟩⟩, ⟨⟨true,727⟩,⟨true,531⟩⟩,
        ⟨⟨false,28⟩,⟨false,220⟩⟩, ⟨⟨true,102⟩,⟨false,91⟩⟩], [
        ⟨⟨false,2296235106395⟩,⟨false,2296770156565⟩⟩,
        ⟨⟨true,70449152093⟩,⟨true,70251388691⟩⟩, ⟨⟨false,10792445751⟩,⟨false,10817977984⟩⟩,
        ⟨⟨true,567829800⟩,⟨true,564604382⟩⟩, ⟨⟨false,89318369⟩,⟨false,89732307⟩⟩,
        ⟨⟨true,5475068⟩,⟨true,5421973⟩⟩, ⟨⟨false,873512⟩,⟨false,880402⟩⟩,
        ⟨⟨true,57692⟩,⟨true,56685⟩⟩, ⟨⟨false,9195⟩,⟨false,9474⟩⟩, ⟨⟨true,729⟩,⟨true,533⟩⟩,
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
    ⟨true, ⟨⟨false,1934922935806⟩,⟨false,1935894338354⟩⟩, [
        ⟨⟨false,1926564189841⟩,⟨false,1927535924614⟩⟩,
        ⟨⟨true,176605332387⟩,⟨true,176339049040⟩⟩,
        ⟨⟨false,16654208043⟩,⟨false,16699498983⟩⟩, ⟨⟨true,1622889699⟩,⟨true,1616235109⟩⟩,
        ⟨⟨false,160503830⟩,⟨false,161418755⟩⟩, ⟨⟨true,16369789⟩,⟨true,16248333⟩⟩,
        ⟨⟨false,1671221⟩,⟨false,1687042⟩⟩, ⟨⟨true,176212⟩,⟨true,174153⟩⟩,
        ⟨⟨false,18332⟩,⟨false,18624⟩⟩, ⟨⟨true,2002⟩,⟨true,1927⟩⟩,
        ⟨⟨false,185⟩,⟨false,239⟩⟩, ⟨⟨true,51⟩,⟨true,2⟩⟩], [
        ⟨⟨false,1934922935806⟩,⟨false,1935894338354⟩⟩,
        ⟨⟨true,177417706026⟩,⟨true,177150321266⟩⟩,
        ⟨⟨false,16734781488⟩,⟨false,16780307211⟩⟩, ⟨⟨true,1631085067⟩,⟨true,1624392653⟩⟩,
        ⟨⟨false,161342968⟩,⟨false,162263372⟩⟩, ⟨⟨true,16458007⟩,⟨true,16335792⟩⟩,
        ⟨⟨false,1680435⟩,⟨false,1696360⟩⟩, ⟨⟨true,177203⟩,⟨true,175135⟩⟩,
        ⟨⟨false,18436⟩,⟨false,18731⟩⟩, ⟨⟨true,2016⟩,⟨true,1939⟩⟩,
        ⟨⟨false,188⟩,⟨false,240⟩⟩, ⟨⟨true,51⟩,⟨true,2⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,2813275284394⟩,⟨false,2814541663451⟩⟩, [
        ⟨⟨false,2804286124629⟩,⟨false,2805552691372⟩⟩,
        ⟨⟨true,206591425300⟩,⟨true,206229988032⟩⟩,
        ⟨⟨false,17910323483⟩,⟨false,17963917671⟩⟩, ⟨⟨true,1681307488⟩,⟨true,1674043686⟩⟩,
        ⟨⟨false,163302851⟩,⟨false,164260721⟩⟩, ⟨⟨true,16512780⟩,⟨true,16388336⟩⟩,
        ⟨⟨false,1678367⟩,⟨false,1694428⟩⟩, ⟨⟨true,176622⟩,⟨true,174507⟩⟩,
        ⟨⟨false,18333⟩,⟨false,18673⟩⟩, ⟨⟨true,2034⟩,⟨true,1911⟩⟩,
        ⟨⟨false,169⟩,⟨false,271⟩⟩, ⟨⟨true,83⟩,⟨false,14⟩⟩], [
        ⟨⟨false,2813275284394⟩,⟨false,2814541663451⟩⟩,
        ⟨⟨true,207432934159⟩,⟨true,207070273484⟩⟩,
        ⟨⟨false,17992301929⟩,⟨false,18046143194⟩⟩, ⟨⟨true,1689574147⟩,⟨true,1682271535⟩⟩,
        ⟨⟨false,164145586⟩,⟨false,165109014⟩⟩, ⟨⟨true,16601192⟩,⟨true,16475980⟩⟩,
        ⟨⟨false,1687592⟩,⟨false,1703757⟩⟩, ⟨⟨true,177613⟩,⟨true,175490⟩⟩,
        ⟨⟨false,18437⟩,⟨false,18780⟩⟩, ⟨⟨true,2048⟩,⟨true,1923⟩⟩,
        ⟨⟨false,172⟩,⟨false,272⟩⟩, ⟨⟨true,83⟩,⟨false,14⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,3167592146563⟩,⟨false,3168991186942⟩⟩, [
        ⟨⟨false,3158450644429⟩,⟨false,3159850313830⟩⟩,
        ⟨⟨true,198062988585⟩,⟨true,197666647369⟩⟩,
        ⟨⟨false,18213620272⟩,⟨false,18268823440⟩⟩, ⟨⟨true,1668738578⟩,⟨true,1661375968⟩⟩,
        ⟨⟨false,163868163⟩,⟨false,164832701⟩⟩, ⟨⟨true,16486048⟩,⟨true,16361127⟩⟩,
        ⟨⟨false,1679658⟩,⟨false,1695790⟩⟩, ⟨⟨true,176576⟩,⟨true,174412⟩⟩,
        ⟨⟨false,18318⟩,⟨false,18706⟩⟩, ⟨⟨true,2050⟩,⟨true,1879⟩⟩,
        ⟨⟨false,153⟩,⟨false,303⟩⟩, ⟨⟨true,99⟩,⟨false,46⟩⟩], [
        ⟨⟨false,3167592146563⟩,⟨false,3168991186942⟩⟩,
        ⟨⟨true,198898172063⟩,⟨true,198500633176⟩⟩,
        ⟨⟨false,18295883447⟩,⟨false,18351333210⟩⟩, ⟨⟨true,1676991789⟩,⟨true,1669590277⟩⟩,
        ⟨⟨false,164711558⟩,⟨false,165681660⟩⟩, ⟨⟨true,16574428⟩,⟨true,16448739⟩⟩,
        ⟨⟨false,1688885⟩,⟨false,1705120⟩⟩, ⟨⟨true,177567⟩,⟨true,175395⟩⟩,
        ⟨⟨false,18422⟩,⟨false,18813⟩⟩, ⟨⟨true,2064⟩,⟨true,1891⟩⟩,
        ⟨⟨false,156⟩,⟨false,304⟩⟩, ⟨⟨true,99⟩,⟨false,46⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,3294594507901⟩,⟨false,3296081285028⟩⟩, [
        ⟨⟨false,3284997252420⟩,⟨false,3286485328475⟩⟩,
        ⟨⟨true,187553983079⟩,⟨true,187143895907⟩⟩,
        ⟨⟨false,19121545730⟩,⟨false,19178771928⟩⟩, ⟨⟨true,1587245337⟩,⟨true,1579647410⟩⟩,
        ⟨⟨false,171442264⟩,⟨false,172435045⟩⟩, ⟨⟨true,15760148⟩,⟨true,15631557⟩⟩,
        ⟨⟨false,1751085⟩,⟨false,1767717⟩⟩, ⟨⟨true,169401⟩,⟨true,167146⟩⟩,
        ⟨⟨false,19034⟩,⟨false,19473⟩⟩, ⟨⟨true,1996⟩,⟨true,1777⟩⟩,
        ⟨⟨false,141⟩,⟨false,339⟩⟩, ⟨⟨true,115⟩,⟨false,78⟩⟩], [
        ⟨⟨false,3294594507901⟩,⟨false,3296081285028⟩⟩,
        ⟨⟨true,188348263569⟩,⟨true,187936991630⟩⟩,
        ⟨⟨false,19207611910⟩,⟨false,19265084853⟩⟩, ⟨⟨true,1595133855⟩,⟨true,1587496867⟩⟩,
        ⟨⟨false,172321553⟩,⟨false,173319970⟩⟩, ⟨⟨true,15844916⟩,⟨true,15715538⟩⟩,
        ⟨⟨false,1760681⟩,⟨false,1777419⟩⟩, ⟨⟨true,170355⟩,⟨true,168091⟩⟩,
        ⟨⟨false,19142⟩,⟨false,19583⟩⟩, ⟨⟨true,2010⟩,⟨true,1789⟩⟩,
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
        (hz : (⟨⟨true,773094113280⟩,⟨true,755914244096⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 1 bands d0 d1 θ :=
    enclose (p := 1) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,773094113280⟩,⟨true,755914244096⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z15B1
