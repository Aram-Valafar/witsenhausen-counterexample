import Discharge.CalEarly.P0Z11D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P0Z11B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P0Z11D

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

private def midA : Iv := ⟨⟨true,51539607552⟩,⟨true,38654705664⟩⟩
private def halfA : Iv := ⟨⟨false,3622479319233⟩,⟨false,3622480280931⟩⟩
private def midB : Iv := ⟨⟨false,7236630073317⟩,⟨false,7249673050936⟩⟩
private def halfB : Iv := ⟨⟨false,3665690361634⟩,⟨false,3665847475670⟩⟩
private def midDiff : Iv := ⟨⟨true,7288327756600⟩,⟨true,7288169680869⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3610642417347⟩,⟨true,3610555163608⟩⟩,
    ⟨⟨false,128620104095⟩,⟨false,128620105374⟩⟩, ⟨⟨true,3203958⟩,⟨true,2402964⟩⟩,
    ⟨⟨true,22857134⟩,⟨true,22857063⟩⟩, ⟨⟨false,2903⟩,⟨false,3873⟩⟩,
    ⟨⟨false,30109⟩,⟨false,30112⟩⟩, ⟨⟨true,5⟩,⟨true,3⟩⟩, ⟨⟨true,22⟩,⟨true,21⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3610553313909⟩,⟨false,3610644575050⟩⟩,
    ⟨⟨false,128642309464⟩,⟨false,128642661911⟩⟩, ⟨⟨false,434929624⟩,⟨false,435664674⟩⟩,
    ⟨⟨true,20256376⟩,⟨true,20248280⟩⟩, ⟨⟨true,484033⟩,⟨true,483342⟩⟩,
    ⟨⟨false,23836⟩,⟨false,23858⟩⟩, ⟨⟨false,529⟩,⟨false,533⟩⟩, ⟨⟨true,16⟩,⟨true,14⟩⟩,
    ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,482680479262⟩,⟨false,483247755530⟩⟩, [
        ⟨⟨false,480792221651⟩,⟨false,481360733772⟩⟩,
        ⟨⟨true,41841557505⟩,⟨true,41748855825⟩⟩, ⟨⟨false,3760963691⟩,⟨false,3772740270⟩⟩,
        ⟨⟨true,351755838⟩,⟨true,350202397⟩⟩, ⟨⟨false,33570735⟩,⟨false,33769459⟩⟩,
        ⟨⟨true,3323952⟩,⟨true,3298920⟩⟩, ⟨⟨false,330974⟩,⟨false,334127⟩⟩,
        ⟨⟨true,34190⟩,⟨true,33773⟩⟩, ⟨⟨false,3480⟩,⟨false,3566⟩⟩, ⟨⟨true,395⟩,⟨true,345⟩⟩,
        ⟨⟨false,18⟩,⟨false,68⟩⟩, ⟨⟨true,33⟩,⟨false,15⟩⟩], [
        ⟨⟨false,482680479262⟩,⟨false,483247755530⟩⟩,
        ⟨⟨true,42017447187⟩,⟨true,41924773899⟩⟩, ⟨⟨false,3777820277⟩,⟨false,3789636982⟩⟩,
        ⟨⟨true,353419124⟩,⟨true,351859045⟩⟩, ⟨⟨false,33736974⟩,⟨false,33936653⟩⟩,
        ⟨⟨true,3341051⟩,⟨true,3315892⟩⟩, ⟨⟨false,332734⟩,⟨false,335898⟩⟩,
        ⟨⟨true,34377⟩,⟨true,33955⟩⟩, ⟨⟨false,3496⟩,⟨false,3585⟩⟩, ⟨⟨true,397⟩,⟨true,346⟩⟩,
        ⟨⟨false,18⟩,⟨false,68⟩⟩, ⟨⟨true,33⟩,⟨false,15⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1021824950865⟩,⟨false,1022616901842⟩⟩, [
        ⟨⟨false,1019633866322⟩,⟨false,1020428677638⟩⟩,
        ⟨⟨true,57461130075⟩,⟨true,57315449282⟩⟩, ⟨⟨false,4362714315⟩,⟨false,4378435757⟩⟩,
        ⟨⟨true,378236822⟩,⟨true,376417089⟩⟩, ⟨⟨false,34789336⟩,⟨false,35005854⟩⟩,
        ⟨⟨true,3384152⟩,⟨true,3357906⟩⟩, ⟨⟨false,333894⟩,⟨false,337163⟩⟩,
        ⟨⟨true,34370⟩,⟨true,33904⟩⟩, ⟨⟨false,3469⟩,⟨false,3604⟩⟩, ⟨⟨true,427⟩,⟨true,329⟩⟩,
        ⟨⟨false,2⟩,⟨false,100⟩⟩, ⟨⟨true,65⟩,⟨false,31⟩⟩], [
        ⟨⟨false,1021824950865⟩,⟨false,1022616901842⟩⟩,
        ⟨⟨true,57650166854⟩,⟨true,57504582874⟩⟩, ⟨⟨false,4380183096⟩,⟨false,4395948505⟩⟩,
        ⟨⟨true,379930081⟩,⟨true,378103391⟩⟩, ⟨⟨false,34957051⟩,⟨false,35174550⟩⟩,
        ⟨⟨true,3401328⟩,⟨true,3374953⟩⟩, ⟨⟨false,335659⟩,⟨false,338937⟩⟩,
        ⟨⟨true,34557⟩,⟨true,34086⟩⟩, ⟨⟨false,3485⟩,⟨false,3623⟩⟩, ⟨⟨true,429⟩,⟨true,330⟩⟩,
        ⟨⟨false,2⟩,⟨false,100⟩⟩, ⟨⟨true,65⟩,⟨false,31⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,1562415241924⟩,⟨false,1563432748197⟩⟩, [
        ⟨⟨false,1559918799866⟩,⟨false,1560940801668⟩⟩,
        ⟨⟨true,41793490539⟩,⟨true,41594764163⟩⟩, ⟨⟨false,4969498259⟩,⟨false,4989191642⟩⟩,
        ⟨⟨true,351758496⟩,⟨true,349670160⟩⟩, ⟨⟨false,36022150⟩,⟨false,36256642⟩⟩,
        ⟨⟨true,3324389⟩,⟨true,3296912⟩⟩, ⟨⟨false,336858⟩,⟨false,340245⟩⟩,
        ⟨⟨true,34238⟩,⟨true,33721⟩⟩, ⟨⟨false,3459⟩,⟨false,3642⟩⟩, ⟨⟨true,443⟩,⟨true,297⟩⟩,
        ⟨⟨true,14⟩,⟨false,132⟩⟩, ⟨⟨true,81⟩,⟨false,63⟩⟩], [
        ⟨⟨false,1562415241924⟩,⟨false,1563432748197⟩⟩,
        ⟨⟨true,41969178997⟩,⟨true,41770618475⟩⟩, ⟨⟨false,4987586369⟩,⟨false,5007327610⟩⟩,
        ⟨⟨true,353421709⟩,⟨true,351326086⟩⟩, ⟨⟨false,36191363⟩,⟨false,36426861⟩⟩,
        ⟨⟨true,3341487⟩,⟨true,3313880⟩⟩, ⟨⟨false,338626⟩,⟨false,342022⟩⟩,
        ⟨⟨true,34425⟩,⟨true,33903⟩⟩, ⟨⟨false,3475⟩,⟨false,3661⟩⟩, ⟨⟨true,445⟩,⟨true,298⟩⟩,
        ⟨⟨true,14⟩,⟨false,132⟩⟩, ⟨⟨true,81⟩,⟨false,63⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2048989517659⟩,⟨false,2050579310398⟩⟩, [
        ⟨⟨false,2044585179676⟩,⟨false,2046180718489⟩⟩,
        ⟨⟨false,342557263⟩,⟨false,634732887⟩⟩, ⟨⟨false,8769555883⟩,⟨false,8801152975⟩⟩,
        ⟨⟨false,2446506⟩,⟨false,6106476⟩⟩, ⟨⟨false,70008741⟩,⟨false,70444443⟩⟩,
        ⟨⟨false,18346⟩,⟨false,71186⟩⟩, ⟨⟨false,672507⟩,⟨false,679092⟩⟩,
        ⟨⟨false,35⟩,⟨false,980⟩⟩, ⟨⟨false,6994⟩,⟨false,7263⟩⟩, ⟨⟨true,94⟩,⟨false,104⟩⟩,
        ⟨⟨false,5⟩,⟨false,200⟩⟩, ⟨⟨true,96⟩,⟨false,96⟩⟩], [
        ⟨⟨false,2048989517659⟩,⟨false,2050579310398⟩⟩,
        ⟨⟨false,344798652⟩,⟨false,636779195⟩⟩, ⟨⟨false,8804709129⟩,⟨false,8836395375⟩⟩,
        ⟨⟨false,2461947⟩,⟨false,6135937⟩⟩, ⟨⟨false,70346539⟩,⟨false,70784216⟩⟩,
        ⟨⟨false,18476⟩,⟨false,71571⟩⟩, ⟨⟨false,676060⟩,⟨false,682669⟩⟩,
        ⟨⟨false,37⟩,⟨false,987⟩⟩, ⟨⟨false,7030⟩,⟨false,7301⟩⟩, ⟨⟨true,94⟩,⟨false,106⟩⟩,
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
    ⟨true, ⟨⟨false,935571845016⟩,⟨false,936738239989⟩⟩, [
        ⟨⟨false,931739330547⟩,⟨false,932909442875⟩⟩,
        ⟨⟨true,83081144648⟩,⟨true,82888457130⟩⟩, ⟨⟨false,7629801166⟩,⟨false,7657415198⟩⟩,
        ⟨⟨true,727576524⟩,⟨true,723891076⟩⟩, ⟨⟨false,70492726⟩,⟨false,70967450⟩⟩,
        ⟨⟨true,7077021⟩,⟨true,7016977⟩⟩, ⟨⟨false,711349⟩,⟨false,718895⟩⟩,
        ⟨⟨true,74169⟩,⟨true,73199⟩⟩, ⟨⟨false,7614⟩,⟨false,7762⟩⟩, ⟨⟨true,836⟩,⟨true,782⟩⟩,
        ⟨⟨false,63⟩,⟨false,112⟩⟩, ⟨⟨true,39⟩,⟨false,11⟩⟩], [
        ⟨⟨false,935571845016⟩,⟨false,936738239989⟩⟩,
        ⟨⟨true,83445159432⟩,⟨true,83251939540⟩⟩, ⟨⟨false,7665200477⟩,⟨false,7692924888⟩⟩,
        ⟨⟨true,731117904⟩,⟨true,727415125⟩⟩, ⟨⟨false,70850019⟩,⟨false,71327206⟩⟩,
        ⟨⟨true,7114129⟩,⟨true,7053753⟩⟩, ⟨⟨false,715182⟩,⟨false,722769⟩⟩,
        ⟨⟨true,74577⟩,⟨true,73601⟩⟩, ⟨⟨false,7657⟩,⟨false,7805⟩⟩, ⟨⟨true,842⟩,⟨true,787⟩⟩,
        ⟨⟨false,64⟩,⟨false,113⟩⟩, ⟨⟨true,39⟩,⟨false,11⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,1611755191298⟩,⟨false,1613221157209⟩⟩, [
        ⟨⟨false,1607493049700⟩,⟨false,1608963486112⟩⟩,
        ⟨⟨true,104390246260⟩,⟨true,104119166782⟩⟩, ⟨⟨false,8484726703⟩,⟨false,8518580282⟩⟩,
        ⟨⟨true,766245043⟩,⟨true,762129068⟩⟩, ⟨⟨false,72304590⟩,⟨false,72808420⟩⟩,
        ⟨⟨true,7168033⟩,⟨true,7106016⟩⟩, ⟨⟨false,715821⟩,⟨false,723533⟩⟩,
        ⟨⟨true,74432⟩,⟨true,73412⟩⟩, ⟨⟨false,7607⟩,⟨false,7803⟩⟩, ⟨⟨true,868⟩,⟨true,766⟩⟩,
        ⟨⟨false,47⟩,⟨false,144⟩⟩, ⟨⟨true,71⟩,⟨false,27⟩⟩], [
        ⟨⟨false,1611755191298⟩,⟨false,1613221157209⟩⟩,
        ⟨⟨true,104773529313⟩,⟨true,104501856501⟩⟩, ⟨⟨false,8521036178⟩,⟨false,8555007348⟩⟩,
        ⟨⟨true,769831764⟩,⟨true,765697857⟩⟩, ⟨⟨false,72664140⟩,⟨false,73170476⟩⟩,
        ⟨⟨true,7205262⟩,⟨true,7142909⟩⟩, ⟨⟨false,719659⟩,⟨false,727414⟩⟩,
        ⟨⟨true,74840⟩,⟨true,73814⟩⟩, ⟨⟨false,7650⟩,⟨false,7846⟩⟩, ⟨⟨true,874⟩,⟨true,771⟩⟩,
        ⟨⟨false,48⟩,⟨false,145⟩⟩, ⟨⟨true,71⟩,⟨false,27⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,2049326921111⟩,⟨false,2050975669745⟩⟩, [
        ⟨⟨false,2044849297080⟩,⟨false,2046503110998⟩⟩,
        ⟨⟨true,92827260315⟩,⟨true,92505652135⟩⟩, ⟨⟨false,8913484239⟩,⟨false,8950145836⟩⟩,
        ⟨⟨true,748055214⟩,⟨true,743755909⟩⟩, ⟨⟨false,73134483⟩,⟨false,73650350⟩⟩,
        ⟨⟨true,7128435⟩,⟨true,7065596⟩⟩, ⟨⟨false,717753⟩,⟨false,725555⟩⟩,
        ⟨⟨true,74354⟩,⟨true,73284⟩⟩, ⟨⟨false,7594⟩,⟨false,7838⟩⟩, ⟨⟨true,884⟩,⟨true,734⟩⟩,
        ⟨⟨false,31⟩,⟨false,176⟩⟩, ⟨⟨true,87⟩,⟨false,59⟩⟩], [
        ⟨⟨false,2049326921111⟩,⟨false,2050975669745⟩⟩,
        ⟨⟨true,93201376758⟩,⟨true,92879217070⟩⟩, ⟨⟨false,8950210821⟩,⟨false,8986992192⟩⟩,
        ⟨⟨true,751622016⟩,⟨true,747304584⟩⟩, ⟨⟨false,73495013⟩,⟨false,74013401⟩⟩,
        ⟨⟨true,7165617⟩,⟨true,7102439⟩⟩, ⟨⟨false,721594⟩,⟨false,729438⟩⟩,
        ⟨⟨true,74762⟩,⟨true,73686⟩⟩, ⟨⟨false,7637⟩,⟨false,7881⟩⟩, ⟨⟨true,890⟩,⟨true,739⟩⟩,
        ⟨⟨false,32⟩,⟨false,177⟩⟩, ⟨⟨true,87⟩,⟨false,59⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,2302844325212⟩,⟨false,2304815108391⟩⟩, [
        ⟨⟨false,2297419455665⟩,⟨false,2299396048486⟩⟩,
        ⟨⟨true,71417323660⟩,⟨true,71043769703⟩⟩, ⟨⟨false,10799980632⟩,⟨false,10842988049⟩⟩,
        ⟨⟨true,575761348⟩,⟨true,570712544⟩⟩, ⟨⟨false,89379663⟩,⟨false,89989503⟩⟩,
        ⟨⟨true,5553671⟩,⟨true,5479116⟩⟩, ⟨⟨false,874021⟩,⟨false,883301⟩⟩,
        ⟨⟨true,58553⟩,⟨true,57274⟩⟩, ⟨⟨false,9203⟩,⟨false,9508⟩⟩, ⟨⟨true,738⟩,⟨true,539⟩⟩,
        ⟨⟨false,28⟩,⟨false,221⟩⟩, ⟨⟨true,103⟩,⟨false,91⟩⟩], [
        ⟨⟨false,2302844325212⟩,⟨false,2304815108391⟩⟩,
        ⟨⟨true,71704916089⟩,⟨true,71330794571⟩⟩, ⟨⟨false,10844870526⟩,⟨false,10888002534⟩⟩,
        ⟨⟨true,578536962⟩,⟨true,573467808⟩⟩, ⟨⟨false,89818700⟩,⟨false,90431464⟩⟩,
        ⟨⟨true,5582905⟩,⟨true,5507957⟩⟩, ⟨⟨false,878678⟩,⟨false,888009⟩⟩,
        ⟨⟨true,58875⟩,⟨true,57587⟩⟩, ⟨⟨false,9254⟩,⟨false,9559⟩⟩, ⟨⟨true,744⟩,⟨true,544⟩⟩,
        ⟨⟨false,29⟩,⟨false,222⟩⟩, ⟨⟨true,103⟩,⟨false,91⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
        (hz : (⟨⟨true,274877906944⟩,⟨true,206158430208⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 0 bands d0 d1 θ :=
    enclose (p := 0) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,274877906944⟩,⟨true,206158430208⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P0Z11B0
