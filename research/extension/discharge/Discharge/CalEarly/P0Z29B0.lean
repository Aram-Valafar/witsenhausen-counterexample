import Discharge.CalEarly.P0Z29D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P0Z29B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P0Z29D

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

private def midA : Iv := ⟨⟨false,186831077376⟩,⟨false,188441690112⟩⟩
private def halfA : Iv := ⟨⟨false,3622506967910⟩,⟨false,3622507468080⟩⟩
private def midB : Iv := ⟨⟨false,7477945027243⟩,⟨false,7479576165649⟩⟩
private def halfB : Iv := ⟨⟨false,3668606981957⟩,⟨false,3668627007458⟩⟩
private def midDiff : Iv := ⟨⟨true,7291134475537⟩,⟨true,7291113949867⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3612228077099⟩,⟨true,3612216489021⟩⟩,
    ⟨⟨false,128620068106⟩,⟨false,128620068772⟩⟩, ⟨⟨false,11614064⟩,⟨false,11714196⟩⟩,
    ⟨⟨true,22855210⟩,⟨true,22855172⟩⟩, ⟨⟨true,14157⟩,⟨true,14033⟩⟩,
    ⟨⟨false,30104⟩,⟨false,30107⟩⟩, ⟨⟨false,16⟩,⟨false,18⟩⟩, ⟨⟨true,22⟩,⟨true,21⟩⟩,
    ⟨⟨true,1⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3612216495472⟩,⟨false,3612228075489⟩⟩,
    ⟨⟨false,128648906592⟩,⟨false,128648953872⟩⟩, ⟨⟨false,448495631⟩,⟨false,448587790⟩⟩,
    ⟨⟨true,20106510⟩,⟨true,20105483⟩⟩, ⟨⟨true,496001⟩,⟨true,495909⟩⟩,
    ⟨⟨false,23515⟩,⟨false,23523⟩⟩, ⟨⟨false,540⟩,⟨false,544⟩⟩, ⟨⟨true,15⟩,⟨true,13⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,493041292178⟩,⟨false,493125975422⟩⟩, [
        ⟨⟨false,491109668210⟩,⟨false,491194757632⟩⟩,
        ⟨⟨true,42727471715⟩,⟨true,42711648188⟩⟩, ⟨⟨false,3853200996⟩,⟨false,3855198373⟩⟩,
        ⟨⟨true,359651240⟩,⟨true,359257170⟩⟩, ⟨⟨false,34478961⟩,⟨false,34544105⟩⟩,
        ⟨⟨true,3401532⟩,⟨true,3391727⟩⟩, ⟨⟨false,340609⟩,⟨false,342029⟩⟩,
        ⟨⟨true,35009⟩,⟨true,34784⟩⟩, ⟨⟨false,3587⟩,⟨false,3650⟩⟩, ⟨⟨true,405⟩,⟨true,357⟩⟩,
        ⟨⟨false,20⟩,⟨false,68⟩⟩, ⟨⟨true,33⟩,⟨false,15⟩⟩], [
        ⟨⟨false,493041292178⟩,⟨false,493125975422⟩⟩,
        ⟨⟨true,42907575157⟩,⟨true,42891849553⟩⟩, ⟨⟨false,3870488336⟩,⟨false,3872508044⟩⟩,
        ⟨⟨true,361355758⟩,⟨true,360958019⟩⟩, ⟨⟨false,34649802⟩,⟨false,34715488⟩⟩,
        ⟨⟨true,3419070⟩,⟨true,3409184⟩⟩, ⟨⟨false,342420⟩,⟨false,343850⟩⟩,
        ⟨⟨true,35199⟩,⟨true,34975⟩⟩, ⟨⟨false,3608⟩,⟨false,3671⟩⟩, ⟨⟨true,406⟩,⟨true,358⟩⟩,
        ⟨⟨false,20⟩,⟨false,68⟩⟩, ⟨⟨true,33⟩,⟨false,15⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1036018022564⟩,⟨false,1036147498076⟩⟩, [
        ⟨⟨false,1033780169968⟩,⟨false,1033910759974⟩⟩,
        ⟨⟨true,58494156407⟩,⟨true,58469952659⟩⟩, ⟨⟨false,4463886986⟩,⟨false,4467386874⟩⟩,
        ⟨⟨true,386437690⟩,⟨true,385915079⟩⟩, ⟨⟨false,35720385⟩,⟨false,35795479⟩⟩,
        ⟨⟨true,3462488⟩,⟨true,3451914⟩⟩, ⟨⟨false,343594⟩,⟨false,345104⟩⟩,
        ⟨⟨true,35192⟩,⟨true,34917⟩⟩, ⟨⟨false,3577⟩,⟨false,3688⟩⟩, ⟨⟨true,437⟩,⟨true,341⟩⟩,
        ⟨⟨false,4⟩,⟨false,100⟩⟩, ⟨⟨true,65⟩,⟨false,31⟩⟩], [
        ⟨⟨false,1036018022564⟩,⟨false,1036147498076⟩⟩,
        ⟨⟨true,58687600951⟩,⟨true,58663550251⟩⟩, ⟨⟨false,4481796116⟩,⟨false,4485321910⟩⟩,
        ⟨⟨true,388172647⟩,⟨true,387646097⟩⟩, ⟨⟨false,35892732⟩,⟨false,35968385⟩⟩,
        ⟨⟨true,3480106⟩,⟨true,3469448⟩⟩, ⟨⟨false,345409⟩,⟨false,346928⟩⟩,
        ⟨⟨true,35382⟩,⟨true,35108⟩⟩, ⟨⟨false,3598⟩,⟨false,3709⟩⟩, ⟨⟨true,438⟩,⟨true,342⟩⟩,
        ⟨⟨false,4⟩,⟨false,100⟩⟩, ⟨⟨true,65⟩,⟨false,31⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,1572977665221⟩,⟨false,1573150957357⟩⟩, [
        ⟨⟨false,1570438770613⟩,⟨false,1570613865980⟩⟩,
        ⟨⟨true,42972910541⟩,⟨true,42940005218⟩⟩, ⟨⟨false,5064245508⟩,⟨false,5069207273⟩⟩,
        ⟨⟨true,360260686⟩,⟨true,359612692⟩⟩, ⟨⟨false,36938482⟩,⟨false,37023293⟩⟩,
        ⟨⟨true,3403460⟩,⟨true,3392139⟩⟩, ⟨⟨false,346521⟩,⟨false,348118⟩⟩,
        ⟨⟨true,35061⟩,⟨true,34738⟩⟩, ⟨⟨false,3567⟩,⟨false,3726⟩⟩, ⟨⟨true,453⟩,⟨true,309⟩⟩,
        ⟨⟨true,12⟩,⟨false,132⟩⟩, ⟨⟨true,81⟩,⟨false,63⟩⟩], [
        ⟨⟨false,1572977665221⟩,⟨false,1573150957357⟩⟩,
        ⟨⟨true,43153200779⟩,⟨true,43120502573⟩⟩, ⟨⟨false,5082764747⟩,⟨false,5087755897⟩⟩,
        ⟨⟨true,361966051⟩,⟨true,361313865⟩⟩, ⟨⟨false,37112304⟩,⟨false,37197695⟩⟩,
        ⟨⟨true,3421003⟩,⟨true,3409598⟩⟩, ⟨⟨false,348339⟩,⟨false,349945⟩⟩,
        ⟨⟨true,35251⟩,⟨true,34929⟩⟩, ⟨⟨false,3588⟩,⟨false,3747⟩⟩, ⟨⟨true,454⟩,⟨true,310⟩⟩,
        ⟨⟨true,12⟩,⟨false,132⟩⟩, ⟨⟨true,81⟩,⟨false,63⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2049808659916⟩,⟨false,2050062678123⟩⟩, [
        ⟨⟨false,2045405538468⟩,⟨false,2045661725083⟩⟩,
        ⟨⟨true,1710498470⟩,⟨true,1662002220⟩⟩, ⟨⟨false,8783067770⟩,⟨false,8789906767⟩⟩,
        ⟨⟨true,13826557⟩,⟨true,12805584⟩⟩, ⟨⟨false,70163473⟩,⟨false,70310233⟩⟩,
        ⟨⟨true,136904⟩,⟨true,116235⟩⟩, ⟨⟨false,674420⟩,⟨false,677377⟩⟩,
        ⟨⟨true,1585⟩,⟨true,1048⟩⟩, ⟨⟨false,7018⟩,⟨false,7236⟩⟩, ⟨⟨true,113⟩,⟨false,81⟩⟩,
        ⟨⟨false,5⟩,⟨false,198⟩⟩, ⟨⟨true,96⟩,⟨false,96⟩⟩], [
        ⟨⟨false,2049808659916⟩,⟨false,2050062678123⟩⟩,
        ⟨⟨true,1717023425⟩,⟨true,1668825045⟩⟩, ⟨⟨false,8818247255⟩,⟨false,8825133397⟩⟩,
        ⟨⟨true,13893836⟩,⟨true,12865200⟩⟩, ⟨⟨false,70501762⟩,⟨false,70649618⟩⟩,
        ⟨⟨true,137647⟩,⟨true,116818⟩⟩, ⟨⟨false,677979⟩,⟨false,680953⟩⟩,
        ⟨⟨true,1593⟩,⟨true,1054⟩⟩, ⟨⟨false,7058⟩,⟨false,7276⟩⟩, ⟨⟨true,111⟩,⟨false,82⟩⟩,
        ⟨⟨false,6⟩,⟨false,199⟩⟩, ⟨⟨true,96⟩,⟨false,96⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
    ⟨true, ⟨⟨false,956987572504⟩,⟨false,957145630534⟩⟩, [
        ⟨⟨false,953067366559⟩,⟨false,953227472675⟩⟩,
        ⟨⟨true,84889259911⟩,⟨true,84856320213⟩⟩, ⟨⟨false,7816776131⟩,⟨false,7823691699⟩⟩,
        ⟨⟨true,743301044⟩,⟨true,742111620⟩⟩, ⟨⟨false,72306788⟩,⟨false,72489339⟩⟩,
        ⟨⟨true,7227125⟩,⟨true,7200856⟩⟩, ⟨⟨false,730271⟩,⟨false,733930⟩⟩,
        ⟨⟨true,75691⟩,⟨true,75169⟩⟩, ⟨⟨false,7824⟩,⟨false,7920⟩⟩, ⟨⟨true,857⟩,⟨true,806⟩⟩,
        ⟨⟨false,65⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,10⟩⟩], [
        ⟨⟨false,956987572504⟩,⟨false,957145630534⟩⟩,
        ⟨⟨true,85261714829⟩,⟨true,85228378247⟩⟩, ⟨⟨false,7853031906⟩,⟨false,7860017335⟩⟩,
        ⟨⟨true,746922853⟩,⟨true,745722696⟩⟩, ⟨⟨false,72673051⟩,⟨false,72857145⟩⟩,
        ⟨⟨true,7265053⟩,⟨true,7238567⟩⟩, ⟨⟨false,734201⟩,⟨false,737887⟩⟩,
        ⟨⟨true,76110⟩,⟨true,75584⟩⟩, ⟨⟨false,7868⟩,⟨false,7966⟩⟩, ⟨⟨true,860⟩,⟨true,809⟩⟩,
        ⟨⟨false,65⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,10⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,1638566338362⟩,⟨false,1638772095939⟩⟩, [
        ⟨⟨false,1634213016118⟩,⟨false,1634419992923⟩⟩,
        ⟨⟨true,106366296282⟩,⟨true,106314090846⟩⟩, ⟨⟨false,8682016800⟩,⟨false,8691651068⟩⟩,
        ⟨⟨true,782258843⟩,⟨true,780845347⟩⟩, ⟨⟨false,74143355⟩,⟨false,74342935⟩⟩,
        ⟨⟨true,7318695⟩,⟨true,7291157⟩⟩, ⟨⟨false,734808⟩,⟨false,738591⟩⟩,
        ⟨⟨true,75955⟩,⟨true,75384⟩⟩, ⟨⟨false,7817⟩,⟨false,7961⟩⟩, ⟨⟨true,889⟩,⟨true,790⟩⟩,
        ⟨⟨false,49⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,26⟩⟩], [
        ⟨⟨false,1638566338362⟩,⟨false,1638772095939⟩⟩,
        ⟨⟨true,106758226969⟩,⟨true,106705541617⟩⟩, ⟨⟨false,8719192290⟩,⟨false,8728903222⟩⟩,
        ⟨⟨true,785926406⟩,⟨true,784501660⟩⟩, ⟨⟨false,74511900⟩,⟨false,74713062⟩⟩,
        ⟨⟨true,7356743⟩,⟨true,7328984⟩⟩, ⟨⟨false,738744⟩,⟨false,742553⟩⟩,
        ⟨⟨true,76375⟩,⟨true,75799⟩⟩, ⟨⟨false,7861⟩,⟨false,8007⟩⟩, ⟨⟨true,892⟩,⟨true,793⟩⟩,
        ⟨⟨false,49⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,26⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,2073268677877⟩,⟨false,2073516025254⟩⟩, [
        ⟨⟨false,2068702232354⟩,⟨false,2068950665744⟩⟩,
        ⟨⟨true,94882273830⟩,⟨true,94816699708⟩⟩, ⟨⟨false,9107752015⟩,⟨false,9118261342⟩⟩,
        ⟨⟨true,764191095⟩,⟨true,762700057⟩⟩, ⟨⟨false,74968195⟩,⟨false,75173880⟩⟩,
        ⟨⟨true,7279306⟩,⟨true,7251283⟩⟩, ⟨⟨false,736731⟩,⟨false,740582⟩⟩,
        ⟨⟨true,75877⟩,⟨true,75258⟩⟩, ⟨⟨false,7804⟩,⟨false,7996⟩⟩, ⟨⟨true,905⟩,⟨true,758⟩⟩,
        ⟨⟨false,33⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,58⟩⟩], [
        ⟨⟨false,2073268677877⟩,⟨false,2073516025254⟩⟩,
        ⟨⟨true,95265130953⟩,⟨true,95199107614⟩⟩, ⟨⟨false,9145340741⟩,⟨false,9155928642⟩⟩,
        ⟨⟨true,767838906⟩,⟨true,766336471⟩⟩, ⟨⟨false,75337714⟩,⟨false,75544992⟩⟩,
        ⟨⟨true,7317304⟩,⟨true,7289062⟩⟩, ⟨⟨false,740669⟩,⟨false,744549⟩⟩,
        ⟨⟨true,76297⟩,⟨true,75673⟩⟩, ⟨⟨false,7848⟩,⟨false,8042⟩⟩, ⟨⟨true,908⟩,⟨true,761⟩⟩,
        ⟨⟨false,33⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,58⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,2321543459084⟩,⟨false,2321850104029⟩⟩, [
        ⟨⟨false,2316050754405⟩,⟨false,2316358725161⟩⟩,
        ⟨⟨true,73913349619⟩,⟨true,73837671617⟩⟩, ⟨⟨false,10955498790⟩,⟨false,10967095369⟩⟩,
        ⟨⟨true,595420345⟩,⟨true,593797608⟩⟩, ⟨⟨false,90883505⟩,⟨false,91112534⟩⟩,
        ⟨⟨true,5736190⟩,⟨true,5704453⟩⟩, ⟨⟨false,889902⟩,⟨false,894328⟩⟩,
        ⟨⟨true,60383⟩,⟨true,59657⟩⟩, ⟨⟨false,9380⟩,⟨false,9624⟩⟩, ⟨⟨true,763⟩,⟨true,567⟩⟩,
        ⟨⟨false,29⟩,⟨false,223⟩⟩, ⟨⟨true,102⟩,⟨false,90⟩⟩], [
        ⟨⟨false,2321543459084⟩,⟨false,2321850104029⟩⟩,
        ⟨⟨true,74211588205⟩,⟨true,74135474574⟩⟩, ⟨⟨false,11001072543⟩,⟨false,11012743056⟩⟩,
        ⟨⟨true,598294050⟩,⟨true,596659264⟩⟩, ⟨⟨false,91329859⟩,⟨false,91560667⟩⟩,
        ⟨⟨true,5766409⟩,⟨true,5734421⟩⟩, ⟨⟨false,894640⟩,⟨false,899099⟩⟩,
        ⟨⟨true,60721⟩,⟨true,59989⟩⟩, ⟨⟨false,9435⟩,⟨false,9677⟩⟩, ⟨⟨true,766⟩,⟨true,570⟩⟩,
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
        (hz : (⟨⟨false,996432412672⟩,⟨false,1005022347264⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 0 bands d0 d1 θ :=
    enclose (p := 0) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,996432412672⟩,⟨false,1005022347264⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P0Z29B0
