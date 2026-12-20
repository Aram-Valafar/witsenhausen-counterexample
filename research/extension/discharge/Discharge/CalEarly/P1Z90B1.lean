import Discharge.CalEarly.P1Z90D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z90B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P1Z90D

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

private def midA : Iv := ⟨⟨false,7483654048600⟩,⟨false,7484469631876⟩⟩
private def halfA : Iv := ⟨⟨false,3668677089375⟩,⟨false,3668687109223⟩⟩
private def midB : Iv := ⟨⟨false,14955089927657⟩,⟨false,14955935138647⟩⟩
private def halfB : Iv := ⟨⟨false,3802758789677⟩,⟨false,3802778397552⟩⟩
private def midDiff : Iv := ⟨⟨true,7471465506773⟩,⟨true,7471435879055⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3711482920397⟩,⟨true,3711465790890⟩⟩,
    ⟨⟨false,128649072149⟩,⟨false,128649095853⟩⟩, ⟨⟨false,448815811⟩,⟨false,448861901⟩⟩,
    ⟨⟨true,20102942⟩,⟨true,20102425⟩⟩, ⟨⟨true,496252⟩,⟨true,496202⟩⟩,
    ⟨⟨false,23509⟩,⟨false,23515⟩⟩, ⟨⟨false,540⟩,⟨false,544⟩⟩, ⟨⟨true,15⟩,⟨true,13⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3711466366760⟩,⟨false,3711482347984⟩⟩,
    ⟨⟨false,129459038689⟩,⟨false,129459216358⟩⟩, ⟨⟨false,831101908⟩,⟨false,831141802⟩⟩,
    ⟨⟨true,15589218⟩,⟨true,15588790⟩⟩, ⟨⟨true,781591⟩,⟨true,781560⟩⟩,
    ⟨⟨false,14776⟩,⟨false,14781⟩⟩, ⟨⟨false,826⟩,⟨false,830⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,957501091925⟩,⟨false,957585155457⟩⟩, [
        ⟨⟨false,953578260180⟩,⟨false,953665115807⟩⟩,
        ⟨⟨true,84933946578⟩,⟨true,84902947924⟩⟩, ⟨⟨false,7821164319⟩,⟨false,7828295335⟩⟩,
        ⟨⟨true,743780997⟩,⟨true,742535568⟩⟩, ⟨⟨false,72348655⟩,⟨false,72540013⟩⟩,
        ⟨⟨true,7232538⟩,⟨true,7205067⟩⟩, ⟨⟨false,730698⟩,⟨false,734512⟩⟩,
        ⟨⟨true,75755⟩,⟨true,75216⟩⟩, ⟨⟨false,7828⟩,⟨false,7926⟩⟩, ⟨⟨true,857⟩,⟨true,807⟩⟩,
        ⟨⟨false,65⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,10⟩⟩], [
        ⟨⟨false,957501091925⟩,⟨false,957585155457⟩⟩,
        ⟨⟨true,85306602711⟩,⟨true,85275257897⟩⟩, ⟨⟨false,7857444825⟩,⟨false,7864642636⟩⟩,
        ⟨⟨true,747405154⟩,⟨true,746149121⟩⟩, ⟨⟨false,72715174⟩,⟨false,72908074⟩⟩,
        ⟨⟨true,7270494⟩,⟨true,7242805⟩⟩, ⟨⟨false,734635⟩,⟨false,738474⟩⟩,
        ⟨⟨true,76174⟩,⟨true,75629⟩⟩, ⟨⟨false,7871⟩,⟨false,7971⟩⟩, ⟨⟨true,860⟩,⟨true,811⟩⟩,
        ⟨⟨false,65⟩,⟨false,115⟩⟩, ⟨⟨true,39⟩,⟨false,10⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1639208344219⟩,⟨false,1639321739912⟩⟩, [
        ⟨⟨false,1634852177752⟩,⟨false,1634967660542⟩⟩,
        ⟨⟨true,106418683803⟩,⟨true,106365736613⟩⟩, ⟨⟨false,8686626254⟩,⟨false,8696659038⟩⟩,
        ⟨⟨true,782760682⟩,⟨true,781279611⟩⟩, ⟨⟨false,74185721⟩,⟨false,74394819⟩⟩,
        ⟨⟨true,7324177⟩,⟨true,7295391⟩⟩, ⟨⟨false,735238⟩,⟨false,739179⟩⟩,
        ⟨⟨true,76019⟩,⟨true,75431⟩⟩, ⟨⟨false,7821⟩,⟨false,7967⟩⟩, ⟨⟨true,889⟩,⟨true,791⟩⟩,
        ⟨⟨false,49⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,26⟩⟩], [
        ⟨⟨false,1639208344219⟩,⟨false,1639321739912⟩⟩,
        ⟨⟨true,106810822301⟩,⟨true,106757448830⟩⟩, ⟨⟨false,8723826912⟩,⟨false,8733933270⟩⟩,
        ⟨⟨true,786430619⟩,⟨true,784938424⟩⟩, ⟨⟨false,74554522⟩,⟨false,74765201⟩⟩,
        ⟨⟨true,7362253⟩,⟨true,7333250⟩⟩, ⟨⟨false,739179⟩,⟨false,743145⟩⟩,
        ⟨⟨true,76439⟩,⟨true,75844⟩⟩, ⟨⟨false,7864⟩,⟨false,8012⟩⟩, ⟨⟨true,892⟩,⟨true,795⟩⟩,
        ⟨⟨false,49⟩,⟨false,147⟩⟩, ⟨⟨true,71⟩,⟨false,26⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2073849820904⟩,⟨false,2073994704116⟩⟩, [
        ⟨⟨false,2069280574852⟩,⟨false,2069427477537⟩⟩,
        ⟨⟨true,94938951056⟩,⟨true,94870830427⟩⟩, ⟨⟨false,9112159099⟩,⟨false,9123165908⟩⟩,
        ⟨⟨true,764703215⟩,⟨true,763138948⟩⟩, ⟨⟨false,75010018⟩,⟨false,75225547⟩⟩,
        ⟨⟨true,7284816⟩,⟨true,7255527⟩⟩, ⟨⟨false,737161⟩,⟨false,741170⟩⟩,
        ⟨⟨true,75941⟩,⟨true,75305⟩⟩, ⟨⟨false,7808⟩,⟨false,8002⟩⟩, ⟨⟨true,905⟩,⟨true,759⟩⟩,
        ⟨⟨false,33⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,58⟩⟩], [
        ⟨⟨false,2073849820904⟩,⟨false,2073994704116⟩⟩,
        ⟨⟨true,95322019006⟩,⟨true,95253504225⟩⟩, ⟨⟨false,9149772809⟩,⟨false,9160855089⟩⟩,
        ⟨⟨true,768353411⟩,⟨true,766777869⟩⟩, ⟨⟨false,75379793⟩,⟨false,75596914⟩⟩,
        ⟨⟨true,7322844⟩,⟨true,7293339⟩⟩, ⟨⟨false,741104⟩,⟨false,745141⟩⟩,
        ⟨⟨true,76361⟩,⟨true,75718⟩⟩, ⟨⟨false,7851⟩,⟨false,8047⟩⟩, ⟨⟨true,908⟩,⟨true,763⟩⟩,
        ⟨⟨false,33⟩,⟨false,179⟩⟩, ⟨⟨true,87⟩,⟨false,58⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2322014106155⟩,⟨false,2322199879367⟩⟩, [
        ⟨⟨false,2316519031045⟩,⟨false,2316707242639⟩⟩,
        ⟨⟨true,73980807148⟩,⟨true,73902953686⟩⟩, ⟨⟨false,10958837484⟩,⟨false,10970994708⟩⟩,
        ⟨⟨true,596039981⟩,⟨true,594330167⟩⟩, ⟨⟨false,90914328⟩,⟨false,91155215⟩⟩,
        ⟨⟨true,5742846⟩,⟨true,5709579⟩⟩, ⟨⟨false,890208⟩,⟨false,894826⟩⟩,
        ⟨⟨true,60459⟩,⟨true,59712⟩⟩, ⟨⟨false,9381⟩,⟨false,9629⟩⟩, ⟨⟨true,763⟩,⟨true,568⟩⟩,
        ⟨⟨false,29⟩,⟨false,223⟩⟩, ⟨⟨true,102⟩,⟨false,90⟩⟩], [
        ⟨⟨false,2322014106155⟩,⟨false,2322199879367⟩⟩,
        ⟨⟨true,74279301193⟩,⟨true,74201078748⟩⟩, ⟨⟨false,11004431542⟩,⟨false,11016658931⟩⟩,
        ⟨⟨true,598916563⟩,⟨true,597194851⟩⟩, ⟨⟨false,91360886⟩,⟨false,91603554⟩⟩,
        ⟨⟨true,5773097⟩,⟨true,5739585⟩⟩, ⟨⟨false,894954⟩,⟨false,899602⟩⟩,
        ⟨⟨true,60797⟩,⟨true,60044⟩⟩, ⟨⟨false,9435⟩,⟨false,9682⟩⟩, ⟨⟨true,766⟩,⟨true,572⟩⟩,
        ⟨⟨false,29⟩,⟨false,223⟩⟩, ⟨⟨true,103⟩,⟨false,90⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
    ⟨true, ⟨⟨false,2008197186298⟩,⟨false,2008686133860⟩⟩, [
        ⟨⟨false,1999494322146⟩,⟨false,1999976999489⟩⟩,
        ⟨⟨true,183547628137⟩,⟨true,183415713238⟩⟩,
        ⟨⟨false,17357456547⟩,⟨false,17382313619⟩⟩, ⟨⟨true,1691553793⟩,⟨true,1687576004⟩⟩,
        ⟨⟨false,167868680⟩,⟨false,168453538⟩⟩, ⟨⟨true,17101814⟩,⟨true,17019885⟩⟩,
        ⟨⟨false,1753046⟩,⟨false,1764209⟩⟩, ⟨⟨true,184436⟩,⟨true,182919⟩⟩,
        ⟨⟨false,19282⟩,⟨false,19509⟩⟩, ⟨⟨true,2099⟩,⟨true,2033⟩⟩,
        ⟨⟨false,198⟩,⟨false,247⟩⟩, ⟨⟨true,52⟩,⟨true,3⟩⟩], [
        ⟨⟨false,2008197186298⟩,⟨false,2008686133860⟩⟩,
        ⟨⟨true,184395221131⟩,⟨true,184261957953⟩⟩,
        ⟨⟨false,17441645710⟩,⟨false,17466726027⟩⟩, ⟨⟨true,1700123849⟩,⟨true,1696112802⟩⟩,
        ⟨⟨false,168748080⟩,⟨false,169337625⟩⟩, ⟨⟨true,17194235⟩,⟨true,17111665⟩⟩,
        ⟨⟨false,1762727⟩,⟨false,1773979⟩⟩, ⟨⟨true,185479⟩,⟨true,183950⟩⟩,
        ⟨⟨false,19389⟩,⟨false,19620⟩⟩, ⟨⟨true,2112⟩,⟨true,2044⟩⟩,
        ⟨⟨false,199⟩,⟨false,248⟩⟩, ⟨⟨true,52⟩,⟨true,3⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,2898682229081⟩,⟨false,2899394600236⟩⟩, [
        ⟨⟨false,2889336169243⟩,⟨false,2890040712446⟩⟩,
        ⟨⟨true,214068733249⟩,⟨true,213885611830⟩⟩,
        ⟨⟨false,18641972443⟩,⟨false,18672249535⟩⟩, ⟨⟨true,1751248175⟩,⟨true,1746838276⟩⟩,
        ⟨⟨false,170744245⟩,⟨false,171361423⟩⟩, ⟨⟨true,17248286⟩,⟨true,17163996⟩⟩,
        ⟨⟨false,1760420⟩,⟨false,1771782⟩⟩, ⟨⟨true,184856⟩,⟨true,183286⟩⟩,
        ⟨⟨false,19283⟩,⟨false,19558⟩⟩, ⟨⟨true,2131⟩,⟨true,2017⟩⟩,
        ⟨⟨false,182⟩,⟨false,279⟩⟩, ⟨⟨true,84⟩,⟨false,13⟩⟩], [
        ⟨⟨false,2898682229081⟩,⟨false,2899394600236⟩⟩,
        ⟨⟨true,214946160183⟩,⟨true,214761537266⟩⟩,
        ⟨⟨false,18727602161⟩,⟨false,18758114979⟩⟩, ⟨⟨true,1759891400⟩,⟨true,1755447297⟩⟩,
        ⟨⟨false,171627348⟩,⟨false,172249281⟩⟩, ⟨⟨true,17340909⟩,⟨true,17255969⟩⟩,
        ⟨⟨false,1770110⟩,⟨false,1781562⟩⟩, ⟨⟨true,185899⟩,⟨true,184318⟩⟩,
        ⟨⟨false,19390⟩,⟨false,19669⟩⟩, ⟨⟨true,2144⟩,⟨true,2028⟩⟩,
        ⟨⟨false,183⟩,⟨false,280⟩⟩, ⟨⟨true,84⟩,⟨false,13⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,3249416966059⟩,⟨false,3250240499855⟩⟩, [
        ⟨⟨false,3239921483040⟩,⟨false,3240737241871⟩⟩,
        ⟨⟨true,205665035679⟩,⟨true,205464892304⟩⟩,
        ⟨⟨false,18940254455⟩,⟨false,18971275613⟩⟩, ⟨⟨true,1738898991⟩,⟨true,1734437154⟩⟩,
        ⟨⟨false,171299406⟩,⟨false,171920643⟩⟩, ⟨⟨true,17222043⟩,⟨true,17137419⟩⟩,
        ⟨⟨false,1761686⟩,⟨false,1773110⟩⟩, ⟨⟨true,184810⟩,⟨true,183192⟩⟩,
        ⟨⟨false,19268⟩,⟨false,19591⟩⟩, ⟨⟨true,2147⟩,⟨true,1985⟩⟩,
        ⟨⟨false,166⟩,⟨false,311⟩⟩, ⟨⟨true,100⟩,⟨false,45⟩⟩], [
        ⟨⟨false,3249416966059⟩,⟨false,3250240499855⟩⟩,
        ⟨⟨true,206536262353⟩,⟨true,206334636240⟩⟩,
        ⟨⟨false,19026163278⟩,⟨false,19057419466⟩⟩, ⟨⟨true,1747529041⟩,⟨true,1743032924⟩⟩,
        ⟨⟨false,172183153⟩,⟨false,172809153⟩⟩, ⟨⟨true,17314631⟩,⟨true,17229358⟩⟩,
        ⟨⟨false,1771379⟩,⟨false,1782890⟩⟩, ⟨⟨true,185853⟩,⟨true,184224⟩⟩,
        ⟨⟨false,19375⟩,⟨false,19702⟩⟩, ⟨⟨true,2160⟩,⟨true,1996⟩⟩,
        ⟨⟨false,167⟩,⟨false,312⟩⟩, ⟨⟨true,100⟩,⟨false,45⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,3372119421394⟩,⟨false,3372999504653⟩⟩, [
        ⟨⟨false,3362184783290⟩,⟨false,3363057369056⟩⟩,
        ⟨⟨true,195519682064⟩,⟨true,195314844962⟩⟩,
        ⟨⟨false,19816088215⟩,⟨false,19847850305⟩⟩, ⟨⟨true,1660339556⟩,⟨true,1655798978⟩⟩,
        ⟨⟨false,178596896⟩,⟨false,179228020⟩⟩, ⟨⟨true,16522922⟩,⟨true,16436752⟩⟩,
        ⟨⟨false,1830460⟩,⟨false,1842141⟩⟩, ⟨⟨true,177906⟩,⟨true,176222⟩⟩,
        ⟨⟨false,19957⟩,⟨false,20329⟩⟩, ⟨⟨true,2097⟩,⟨true,1886⟩⟩,
        ⟨⟨false,153⟩,⟨false,346⟩⟩, ⟨⟨true,116⟩,⟨false,77⟩⟩], [
        ⟨⟨false,3372119421394⟩,⟨false,3372999504653⟩⟩,
        ⟨⟨true,196351519951⟩,⟨true,196145203616⟩⟩,
        ⟨⟨false,19905657300⟩,⟨false,19937653585⟩⟩, ⟨⟨true,1668618729⟩,⟨true,1664043989⟩⟩,
        ⟨⟨false,179515173⟩,⟨false,180151084⟩⟩, ⟨⟨true,16612038⟩,⟨true,16525208⟩⟩,
        ⟨⟨false,1840510⟩,⟨false,1852280⟩⟩, ⟨⟨true,178911⟩,⟨true,177216⟩⟩,
        ⟨⟨false,20067⟩,⟨false,20442⟩⟩, ⟨⟨true,2108⟩,⟨true,1896⟩⟩,
        ⟨⟨false,154⟩,⟨false,347⟩⟩, ⟨⟨true,116⟩,⟨false,77⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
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
        (hz : (⟨⟨false,1026497183744⟩,⟨false,1030792151040⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 1 bands d0 d1 θ :=
    enclose (p := 1) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,1026497183744⟩,⟨false,1030792151040⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z90B1
