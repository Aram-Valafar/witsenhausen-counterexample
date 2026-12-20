import Discharge.CalEarly.P0Z14D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P0Z14B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P0Z14D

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

private def midA : Iv := ⟨⟨false,38654705664⟩,⟨false,51539607552⟩⟩
private def halfA : Iv := ⟨⟨false,3622479319233⟩,⟨false,3622480280931⟩⟩
private def midB : Iv := ⟨⟨false,7327917342864⟩,⟨false,7340960320484⟩⟩
private def halfB : Iv := ⟨⟨false,3666783317965⟩,⟨false,3666940432002⟩⟩
private def midDiff : Iv := ⟨⟨true,7289420712932⟩,⟨true,7289262637200⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3611260581628⟩,⟨true,3611171479260⟩⟩,
    ⟨⟨false,128620104095⟩,⟨false,128620105374⟩⟩, ⟨⟨false,2402964⟩,⟨false,3203958⟩⟩,
    ⟨⟨true,22857134⟩,⟨true,22857063⟩⟩, ⟨⟨true,3873⟩,⟨true,2903⟩⟩,
    ⟨⟨false,30109⟩,⟨false,30112⟩⟩, ⟨⟨false,3⟩,⟨false,5⟩⟩, ⟨⟨true,22⟩,⟨true,21⟩⟩,
    ⟨⟨true,1⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3611171478291⟩,⟨false,3611260890804⟩⟩,
    ⟨⟨false,128644717190⟩,⟨false,128645069637⟩⟩, ⟨⟨false,440070102⟩,⟨false,440805152⟩⟩,
    ⟨⟨true,20199894⟩,⟨true,20191798⟩⟩, ⟨⟨true,488815⟩,⟨true,488124⟩⟩,
    ⟨⟨false,23708⟩,⟨false,23730⟩⟩, ⟨⟨false,533⟩,⟨false,537⟩⟩, ⟨⟨true,15⟩,⟨true,13⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,486574275735⟩,⟨false,487146562201⟩⟩, [
        ⟨⟨false,484666308890⟩,⟨false,485239916821⟩⟩,
        ⟨⟨true,42230312897⟩,⟨true,42136041391⟩⟩, ⟨⟨false,3800057028⟩,⟨false,3812103330⟩⟩,
        ⟨⟨true,355795865⟩,⟨true,354204940⟩⟩, ⟨⟨false,33986583⟩,⟨false,34190194⟩⟩,
        ⟨⟨true,3368383⟩,⟨true,3342734⟩⟩, ⟨⟨false,335649⟩,⟨false,338879⟩⟩,
        ⟨⟨true,34705⟩,⟨true,34273⟩⟩, ⟨⟨false,3535⟩,⟨false,3621⟩⟩, ⟨⟨true,401⟩,⟨true,349⟩⟩,
        ⟨⟨false,19⟩,⟨false,68⟩⟩, ⟨⟨true,33⟩,⟨false,15⟩⟩], [
        ⟨⟨false,486574275735⟩,⟨false,487146562201⟩⟩,
        ⟨⟨true,42408216720⟩,⟨true,42313977637⟩⟩, ⟨⟨false,3817122760⟩,⟨false,3829210361⟩⟩,
        ⟨⟨true,357481340⟩,⟨true,355883652⟩⟩, ⟨⟨false,34155175⟩,⟨false,34359759⟩⟩,
        ⟨⟨true,3385741⟩,⟨true,3359963⟩⟩, ⟨⟨false,337434⟩,⟨false,340681⟩⟩,
        ⟨⟨true,34896⟩,⟨true,34462⟩⟩, ⟨⟨false,3555⟩,⟨false,3640⟩⟩, ⟨⟨true,404⟩,⟨true,351⟩⟩,
        ⟨⟨false,19⟩,⟨false,68⟩⟩, ⟨⟨true,33⟩,⟨false,15⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1027164566794⟩,⟨false,1027962408556⟩⟩, [
        ⟨⟨false,1024951216012⟩,⟨false,1025752040851⟩⟩,
        ⟨⟨true,57951906788⟩,⟨true,57803679887⟩⟩, ⟨⟨false,4406840930⟩,⟨false,4422912079⟩⟩,
        ⟨⟨true,382545879⟩,⟨true,380683259⟩⟩, ⟨⟨false,35219396⟩,⟨false,35441163⟩⟩,
        ⟨⟨true,3429387⟩,⟨true,3402497⟩⟩, ⟨⟨false,338613⟩,⟨false,341962⟩⟩,
        ⟨⟨true,34888⟩,⟨true,34405⟩⟩, ⟨⟨false,3525⟩,⟨false,3659⟩⟩, ⟨⟨true,433⟩,⟨true,333⟩⟩,
        ⟨⟨false,3⟩,⟨false,100⟩⟩, ⟨⟨true,65⟩,⟨false,31⟩⟩], [
        ⟨⟨false,1027164566794⟩,⟨false,1027962408556⟩⟩,
        ⟨⟨true,58143090406⟩,⟨true,57994965477⟩⟩, ⟨⟨false,4424526033⟩,⟨false,4440642374⟩⟩,
        ⟨⟨true,384261728⟩,⟨true,382392019⟩⟩, ⟨⟨false,35389486⟩,⟨false,35612250⟩⟩,
        ⟨⟨true,3446824⟩,⟨true,3419804⟩⟩, ⟨⟨false,340401⟩,⟨false,343766⟩⟩,
        ⟨⟨true,35079⟩,⟨true,34594⟩⟩, ⟨⟨false,3545⟩,⟨false,3678⟩⟩, ⟨⟨true,436⟩,⟨true,335⟩⟩,
        ⟨⟨false,3⟩,⟨false,100⟩⟩, ⟨⟨true,65⟩,⟨false,31⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,1566309038397⟩,⟨false,1567331554868⟩⟩, [
        ⟨⟨false,1563792860682⟩,⟨false,1564820010905⟩⟩,
        ⟨⟨true,42386219311⟩,⟨true,42184106300⟩⟩, ⟨⟨false,5008539204⟩,⟨false,5028607617⟩⟩,
        ⟨⟨true,356334226⟩,⟨true,354202272⟩⟩, ⟨⟨false,36437819⟩,⟨false,36677558⟩⟩,
        ⟨⟨true,3370412⟩,⟨true,3342297⟩⟩, ⟨⟨false,341533⟩,⟨false,344998⟩⟩,
        ⟨⟨true,34757⟩,⟨true,34225⟩⟩, ⟨⟨false,3514⟩,⟨false,3697⟩⟩, ⟨⟨true,449⟩,⟨true,301⟩⟩,
        ⟨⟨true,13⟩,⟨false,132⟩⟩, ⟨⟨true,81⟩,⟨false,63⟩⟩], [
        ⟨⟨false,1566309038397⟩,⟨false,1567331554868⟩⟩,
        ⟨⟨true,42564187916⟩,⟨true,42362245810⟩⟩, ⟨⟨false,5026836457⟩,⟨false,5046953901⟩⟩,
        ⟨⟨true,358020423⟩,⟨true,355881062⟩⟩, ⟨⟨false,36609384⟩,⟨false,36850147⟩⟩,
        ⟨⟨true,3387773⟩,⟨true,3359527⟩⟩, ⟨⟨false,343326⟩,⟨false,346805⟩⟩,
        ⟨⟨true,34948⟩,⟨true,34414⟩⟩, ⟨⟨false,3534⟩,⟨false,3716⟩⟩, ⟨⟨true,452⟩,⟨true,303⟩⟩,
        ⟨⟨true,13⟩,⟨false,132⟩⟩, ⟨⟨true,81⟩,⟨false,63⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2048989517659⟩,⟨false,2050579310398⟩⟩, [
        ⟨⟨false,2044585082329⟩,⟨false,2046180814967⟩⟩, ⟨⟨true,638171861⟩,⟨true,342542458⟩⟩,
        ⟨⟨false,8769362500⟩,⟨false,8801348483⟩⟩, ⟨⟨true,6150801⟩,⟨true,2446378⟩⟩,
        ⟨⟨false,70006195⟩,⟨false,70447024⟩⟩, ⟨⟨true,71776⟩,⟨true,18343⟩⟩,
        ⟨⟨false,672475⟩,⟨false,679125⟩⟩, ⟨⟨true,989⟩,⟨true,35⟩⟩,
        ⟨⟨false,6994⟩,⟨false,7263⟩⟩, ⟨⟨true,104⟩,⟨false,94⟩⟩, ⟨⟨false,5⟩,⟨false,200⟩⟩,
        ⟨⟨true,96⟩,⟨false,96⟩⟩], [
        ⟨⟨false,2048989517659⟩,⟨false,2050579310398⟩⟩, ⟨⟨true,640225566⟩,⟨true,344798622⟩⟩,
        ⟨⟨false,8804515746⟩,⟨false,8836590887⟩⟩, ⟨⟨true,6180435⟩,⟨true,2461937⟩⟩,
        ⟨⟨false,70343990⟩,⟨false,70786800⟩⟩, ⟨⟨true,72165⟩,⟨true,18476⟩⟩,
        ⟨⟨false,676029⟩,⟨false,682703⟩⟩, ⟨⟨true,996⟩,⟨true,37⟩⟩,
        ⟨⟨false,7030⟩,⟨false,7301⟩⟩, ⟨⟨true,106⟩,⟨false,94⟩⟩, ⟨⟨false,5⟩,⟨false,200⟩⟩,
        ⟨⟨true,96⟩,⟨false,96⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,96⟩⟩,
        ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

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
    ⟨true, ⟨⟨false,943607511352⟩,⟨false,944784053374⟩⟩, [
        ⟨⟨false,939746615544⟩,⟨false,940926784411⟩⟩,
        ⟨⟨true,83744739117⟩,⟨true,83551684692⟩⟩, ⟨⟨false,7686550075⟩,⟨false,7714149280⟩⟩,
        ⟨⟨true,732554796⟩,⟨true,728874689⟩⟩, ⟨⟨false,70938847⟩,⟨false,71412698⟩⟩,
        ⟨⟨true,7117330⟩,⟨true,7057411⟩⟩, ⟨⟨false,715037⟩,⟨false,722565⟩⟩,
        ⟨⟨true,74500⟩,⟨true,73535⟩⟩, ⟨⟨false,7643⟩,⟨false,7793⟩⟩, ⟨⟨true,839⟩,⟨true,784⟩⟩,
        ⟨⟨false,63⟩,⟨false,113⟩⟩, ⟨⟨true,38⟩,⟨false,11⟩⟩], [
        ⟨⟨false,943607511352⟩,⟨false,944784053374⟩⟩,
        ⟨⟨true,84111256053⟩,⟨true,83917656030⟩⟩, ⟨⟨false,7722172138⟩,⟨false,7749882830⟩⟩,
        ⟨⟨true,736116455⟩,⟨true,732418919⟩⟩, ⟨⟨false,71297981⟩,⟨false,71774294⟩⟩,
        ⟨⟨true,7154608⟩,⟨true,7094354⟩⟩, ⟨⟨false,718887⟩,⟨false,726453⟩⟩,
        ⟨⟨true,74912⟩,⟨true,73936⟩⟩, ⟨⟨false,7687⟩,⟨false,7837⟩⟩, ⟨⟨true,846⟩,⟨true,789⟩⟩,
        ⟨⟨false,64⟩,⟨false,114⟩⟩, ⟨⟨true,38⟩,⟨false,11⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,1621823837623⟩,⟨false,1623302191459⟩⟩, [
        ⟨⟨false,1617533181697⟩,⟨false,1619015732711⟩⟩,
        ⟨⟨true,105084376396⟩,⟨true,104813659560⟩⟩, ⟨⟨false,8541949682⟩,⟨false,8575739419⟩⟩,
        ⟨⟨true,771200613⟩,⟨true,767093260⟩⟩, ⟨⟨false,72747721⟩,⟨false,73250453⟩⟩,
        ⟨⟨true,7208074⟩,⟨true,7146196⟩⟩, ⟨⟨false,719489⟩,⟨false,727184⟩⟩,
        ⟨⟨true,74761⟩,⟨true,73747⟩⟩, ⟨⟨false,7636⟩,⟨false,7834⟩⟩, ⟨⟨true,871⟩,⟨true,768⟩⟩,
        ⟨⟨false,47⟩,⟨false,145⟩⟩, ⟨⟨true,70⟩,⟨false,27⟩⟩], [
        ⟨⟨false,1621823837623⟩,⟨false,1623302191459⟩⟩,
        ⟨⟨true,105470151694⟩,⟨true,105198826996⟩⟩, ⟨⟨false,8578480330⟩,⟨false,8612388822⟩⟩,
        ⟨⟨true,774807485⟩,⟨true,770682102⟩⟩, ⟨⟨false,73109100⟩,⟨false,73614340⟩⟩,
        ⟨⟨true,7245469⟩,⟨true,7183256⟩⟩, ⟨⟨false,723344⟩,⟨false,731078⟩⟩,
        ⟨⟨true,75174⟩,⟨true,74148⟩⟩, ⟨⟨false,7680⟩,⟨false,7878⟩⟩, ⟨⟨true,878⟩,⟨true,773⟩⟩,
        ⟨⟨false,48⟩,⟨false,146⟩⟩, ⟨⟨true,70⟩,⟨false,27⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,2058253893572⟩,⟨false,2059915287341⟩⟩, [
        ⟨⟨false,2053747764814⟩,⟨false,2055413933824⟩⟩,
        ⟨⟨true,93529723337⟩,⟨true,93209260569⟩⟩, ⟨⟨false,8970727340⟩,⟨false,9007278997⟩⟩,
        ⟨⟨true,752991401⟩,⟨true,748703134⟩⟩, ⟨⟨false,73579448⟩,⟨false,74094089⟩⟩,
        ⟨⟨true,7168341⟩,⟨true,7105646⟩⟩, ⟨⟨false,721430⟩,⟨false,729215⟩⟩,
        ⟨⟨true,74682⟩,⟨true,73619⟩⟩, ⟨⟨false,7623⟩,⟨false,7869⟩⟩, ⟨⟨true,887⟩,⟨true,736⟩⟩,
        ⟨⟨false,31⟩,⟨false,177⟩⟩, ⟨⟨true,86⟩,⟨false,59⟩⟩], [
        ⟨⟨false,2058253893572⟩,⟨false,2059915287341⟩⟩,
        ⟨⟨true,93906323166⟩,⟨true,93585293865⟩⟩, ⟨⟨false,9007675983⟩,⟨false,9044348575⟩⟩,
        ⟨⟨true,756578291⟩,⟨true,752271793⟩⟩, ⟨⟨false,73941812⟩,⟨false,74458975⟩⟩,
        ⟨⟨true,7205687⟩,⟨true,7142656⟩⟩, ⟨⟨false,725287⟩,⟨false,733111⟩⟩,
        ⟨⟨true,75095⟩,⟨true,74020⟩⟩, ⟨⟨false,7667⟩,⟨false,7913⟩⟩, ⟨⟨true,894⟩,⟨true,741⟩⟩,
        ⟨⟨false,32⟩,⟨false,178⟩⟩, ⟨⟨true,86⟩,⟨false,59⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,2309677554897⟩,⟨false,2311658978228⟩⟩, [
        ⟨⟨false,2304230862127⟩,⟨false,2306217765603⟩⟩,
        ⟨⟨true,72282816681⟩,⟨true,71911227741⟩⟩, ⟨⟨false,10843980313⟩,⟨false,10886765800⟩⟩,
        ⟨⟨true,581809009⟩,⟨true,576786186⟩⟩, ⟨⟨false,89728906⟩,⟨false,90335669⟩⟩,
        ⟨⟨true,5601970⟩,⟨true,5527777⟩⟩, ⟨⟨false,876954⟩,⟨false,886192⟩⟩,
        ⟨⟨true,58946⟩,⟨true,57678⟩⟩, ⟨⟨false,9227⟩,⟨false,9532⟩⟩, ⟨⟨true,742⟩,⟨true,542⟩⟩,
        ⟨⟨false,27⟩,⟨false,222⟩⟩, ⟨⟨true,102⟩,⟨false,91⟩⟩], [
        ⟨⟨false,2309677554897⟩,⟨false,2311658978228⟩⟩,
        ⟨⟨true,72573454009⟩,⟨true,72201280520⟩⟩, ⟨⟨false,10889043824⟩,⟨false,10931955116⟩⟩,
        ⟨⟨true,584608957⟩,⟨true,579565706⟩⟩, ⟨⟨false,90169395⟩,⟨false,90779089⟩⟩,
        ⟨⟨true,5631403⟩,⟨true,5556816⟩⟩, ⟨⟨false,881628⟩,⟨false,890912⟩⟩,
        ⟨⟨true,59274⟩,⟨true,57992⟩⟩, ⟨⟨false,9276⟩,⟨false,9584⟩⟩, ⟨⟨true,748⟩,⟨true,546⟩⟩,
        ⟨⟨false,29⟩,⟨false,223⟩⟩, ⟨⟨true,102⟩,⟨false,91⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
        (hz : (⟨⟨false,206158430208⟩,⟨false,274877906944⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 0 bands d0 d1 θ :=
    enclose (p := 0) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,206158430208⟩,⟨false,274877906944⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P0Z14B1
