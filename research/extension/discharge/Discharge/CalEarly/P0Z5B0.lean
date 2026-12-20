import Discharge.CalEarly.P0Z5D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P0Z5B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P0Z5D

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

private def midA : Iv := ⟨⟨true,167503724544⟩,⟨true,161061273600⟩⟩
private def halfA : Iv := ⟨⟨false,3622499549143⟩,⟨false,3622501300806⟩⟩
private def midB : Iv := ⟨⟨false,7119301519856⟩,⟨false,7125825571224⟩⟩
private def halfB : Iv := ⟨⟨false,3664305695255⟩,⟨false,3664385544020⟩⟩
private def midDiff : Iv := ⟨⟨true,7286886844824⟩,⟨true,7286805244400⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3609827439377⟩,⟨true,3609785269161⟩⟩,
    ⟨⟨false,128620076262⟩,⟨false,128620078588⟩⟩, ⟨⟨true,10412684⟩,⟨true,10012175⟩⟩,
    ⟨⟨true,22855726⟩,⟨true,22855600⟩⟩, ⟨⟨false,12098⟩,⟨false,12585⟩⟩,
    ⟨⟨false,30105⟩,⟨false,30108⟩⟩, ⟨⟨true,16⟩,⟨true,14⟩⟩, ⟨⟨true,22⟩,⟨true,21⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3609781422084⟩,⟨false,3609831363146⟩⟩,
    ⟨⟨false,128639379803⟩,⟨false,128639566742⟩⟩, ⟨⟨false,428305435⟩,⟨false,428673878⟩⟩,
    ⟨⟨true,20328532⟩,⟨true,20324452⟩⟩, ⟨⟨true,477485⟩,⟨true,477134⟩⟩,
    ⟨⟨false,24006⟩,⟨false,24020⟩⟩, ⟨⟨false,522⟩,⟨false,526⟩⟩, ⟨⟨true,16⟩,⟨true,14⟩⟩,
    ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,477720904449⟩,⟨false,478007516107⟩⟩, [
        ⟨⟨false,475853390361⟩,⟨false,476140663239⟩⟩,
        ⟨⟨true,41371426435⟩,⟨true,41323971911⟩⟩, ⟨⟨false,3723067641⟩,⟨false,3728990845⟩⟩,
        ⟨⟨true,347566897⟩,⟨true,346714432⟩⟩, ⟨⟨false,33241176⟩,⟨false,33358446⟩⟩,
        ⟨⟨true,3282784⟩,⟨true,3267108⟩⟩, ⟨⟨false,327850⟩,⟨false,329929⟩⟩,
        ⟨⟨true,33755⟩,⟨true,33461⟩⟩, ⟨⟨false,3448⟩,⟨false,3518⟩⟩, ⟨⟨true,391⟩,⟨true,339⟩⟩,
        ⟨⟨false,17⟩,⟨false,66⟩⟩, ⟨⟨true,33⟩,⟨false,15⟩⟩], [
        ⟨⟨false,477720904449⟩,⟨false,478007516107⟩⟩,
        ⟨⟨true,41545376506⟩,⟨true,41497982492⟩⟩, ⟨⟨false,3739745695⟩,⟨false,3745694951⟩⟩,
        ⟨⟨true,349210961⟩,⟨true,348353728⟩⟩, ⟨⟨false,33405712⟩,⟨false,33523674⟩⟩,
        ⟨⟨true,3299678⟩,⟨true,3283911⟩⟩, ⟨⟨false,329595⟩,⟨false,331683⟩⟩,
        ⟨⟨true,33940⟩,⟨true,33644⟩⟩, ⟨⟨false,3469⟩,⟨false,3536⟩⟩, ⟨⟨true,393⟩,⟨true,343⟩⟩,
        ⟨⟨false,18⟩,⟨false,67⟩⟩, ⟨⟨true,33⟩,⟨false,15⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1015013939829⟩,⟨false,1015421419990⟩⟩, [
        ⟨⟨false,1012845247903⟩,⟨false,1013254449409⟩⟩,
        ⟨⟨true,56912263268⟩,⟨true,56838071255⟩⟩, ⟨⟨false,4322825141⟩,⟨false,4331213575⟩⟩,
        ⟨⟨true,373884565⟩,⟨true,372849979⟩⟩, ⟨⟨false,34456603⟩,⟨false,34586833⟩⟩,
        ⟨⟨true,3342579⟩,⟨true,3325969⟩⟩, ⟨⟨false,330767⟩,⟨false,332943⟩⟩,
        ⟨⟨true,33934⟩,⟨true,33592⟩⟩, ⟨⟨false,3438⟩,⟨false,3556⟩⟩, ⟨⟨true,423⟩,⟨true,323⟩⟩,
        ⟨⟨false,1⟩,⟨false,98⟩⟩, ⟨⟨true,65⟩,⟨false,31⟩⟩], [
        ⟨⟨false,1015013939829⟩,⟨false,1015421419990⟩⟩,
        ⟨⟨true,57099304281⟩,⟨true,57025232311⟩⟩, ⟨⟨false,4340112708⟩,⟨false,4348530815⟩⟩,
        ⟨⟨true,375558457⟩,⟨true,374518811⟩⟩, ⟨⟨false,34622608⟩,⟨false,34753557⟩⟩,
        ⟨⟨true,3359551⟩,⟨true,3342847⟩⟩, ⟨⟨false,332517⟩,⟨false,334701⟩⟩,
        ⟨⟨true,34119⟩,⟨true,33775⟩⟩, ⟨⟨false,3459⟩,⟨false,3574⟩⟩, ⟨⟨true,425⟩,⟨true,327⟩⟩,
        ⟨⟨false,2⟩,⟨false,99⟩⟩, ⟨⟨true,65⟩,⟨false,31⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,1557574629031⟩,⟨false,1558104839647⟩⟩, [
        ⟨⟨false,1555099471303⟩,⟨false,1555632486014⟩⟩,
        ⟨⟨true,41165065703⟩,⟨true,41064221306⟩⟩, ⟨⟨false,4933103832⟩,⟨false,4944008958⟩⟩,
        ⟨⟨true,347242122⟩,⟨true,346021426⟩⟩, ⟨⟨false,35697447⟩,⟨false,35840928⟩⟩,
        ⟨⟨true,3282410⟩,⟨true,3264841⟩⟩, ⟨⟨false,333751⟩,⟨false,336028⟩⟩,
        ⟨⟨true,33801⟩,⟨true,33409⟩⟩, ⟨⟨false,3428⟩,⟨false,3594⟩⟩, ⟨⟨true,439⟩,⟨true,291⟩⟩,
        ⟨⟨true,15⟩,⟨false,130⟩⟩, ⟨⟨true,81⟩,⟨false,63⟩⟩], [
        ⟨⟨false,1557574629031⟩,⟨false,1558104839647⟩⟩,
        ⟨⟨true,41338701112⟩,⟨true,41238037329⟩⟩, ⟨⟨false,4951013644⟩,⟨false,4961952179⟩⟩,
        ⟨⟨true,348885815⟩,⟨true,347659768⟩⟩, ⟨⟨false,35864956⟩,⟨false,36009182⟩⟩,
        ⟨⟨true,3299305⟩,⟨true,3281639⟩⟩, ⟨⟨false,335504⟩,⟨false,337791⟩⟩,
        ⟨⟨true,33986⟩,⟨true,33591⟩⟩, ⟨⟨false,3449⟩,⟨false,3612⟩⟩, ⟨⟨true,441⟩,⟨true,295⟩⟩,
        ⟨⟨true,14⟩,⟨false,131⟩⟩, ⟨⟨true,81⟩,⟨false,63⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2049484882493⟩,⟨false,2050311503846⟩⟩, [
        ⟨⟨false,2045081201807⟩,⟨false,2045911331325⟩⟩,
        ⟨⟨false,1450048158⟩,⟨false,1599547782⟩⟩, ⟨⟨false,8777736269⟩,⟨false,8794800685⟩⟩,
        ⟨⟨false,11229875⟩,⟨false,13337735⟩⟩, ⟨⟨false,70102533⟩,⟨false,70368049⟩⟩,
        ⟨⟨false,102215⟩,⟨false,136092⟩⟩, ⟨⟨false,673665⟩,⟨false,678107⟩⟩,
        ⟨⟨false,914⟩,⟨false,1615⟩⟩, ⟨⟨false,7008⟩,⟨false,7248⟩⟩, ⟨⟨true,84⟩,⟨false,114⟩⟩,
        ⟨⟨false,5⟩,⟨false,198⟩⟩, ⟨⟨true,96⟩,⟨false,96⟩⟩], [
        ⟨⟨false,2049484882493⟩,⟨false,2050311503846⟩⟩,
        ⟨⟨false,1456328103⟩,⟨false,1605581477⟩⟩, ⟨⟨false,8812906477⟩,⟨false,8830034993⟩⟩,
        ⟨⟨false,11284444⟩,⟨false,13402643⟩⟩, ⟨⟨false,70440632⟩,⟨false,70707616⟩⟩,
        ⟨⟨false,102750⟩,⟨false,136831⟩⟩, ⟨⟨false,677227⟩,⟨false,681687⟩⟩,
        ⟨⟨false,921⟩,⟨false,1623⟩⟩, ⟨⟨false,7053⟩,⟨false,7285⟩⟩, ⟨⟨true,84⟩,⟨false,111⟩⟩,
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
    ⟨true, ⟨⟨false,925359145752⟩,⟨false,925942679546⟩⟩, [
        ⟨⟨false,921574510595⟩,⟨false,922161079012⟩⟩,
        ⟨⟨true,82053473879⟩,⟨true,81950874971⟩⟩, ⟨⟨false,7540750864⟩,⟨false,7556774111⟩⟩,
        ⟨⟨true,717504502⟩,⟨true,715216965⟩⟩, ⟨⟨false,69629543⟩,⟨false,69940103⟩⟩,
        ⟨⟨true,6970503⟩,⟨true,6929528⟩⟩, ⟨⟨false,702359⟩,⟨false,707697⟩⟩,
        ⟨⟨true,72973⟩,⟨true,72266⟩⟩, ⟨⟨false,7516⟩,⟨false,7633⟩⟩, ⟨⟨true,824⟩,⟨true,771⟩⟩,
        ⟨⟨false,62⟩,⟨false,111⟩⟩, ⟨⟨true,37⟩,⟨false,11⟩⟩], [
        ⟨⟨false,925359145752⟩,⟨false,925942679546⟩⟩,
        ⟨⟨true,82412735618⟩,⟨true,82309714096⟩⟩, ⟨⟨false,7575689359⟩,⟨false,7591796958⟩⟩,
        ⟨⟨true,720995235⟩,⟨true,718694423⟩⟩, ⟨⟨false,69982053⟩,⟨false,70294516⟩⟩,
        ⟨⟨true,7007042⟩,⟨true,6965808⟩⟩, ⟨⟨false,706141⟩,⟨false,711510⟩⟩,
        ⟨⟨true,73378⟩,⟨true,72662⟩⟩, ⟨⟨false,7557⟩,⟨false,7678⟩⟩, ⟨⟨true,829⟩,⟨true,777⟩⟩,
        ⟨⟨false,63⟩,⟨false,111⟩⟩, ⟨⟨true,38⟩,⟨false,11⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,1598943757024⟩,⟨false,1599679426547⟩⟩, [
        ⟨⟨false,1594732715362⟩,⟨false,1595471672682⟩⟩,
        ⟨⟨true,103221006803⟩,⟨true,103071986991⟩⟩, ⟨⟨false,8390696108⟩,⟨false,8411043129⟩⟩,
        ⟨⟨true,755820523⟩,⟨true,753215688⟩⟩, ⟨⟨false,71429494⟩,⟨false,71762478⟩⟩,
        ⟨⟨true,7060514⟩,⟨true,7017957⟩⟩, ⟨⟨false,706798⟩,⟨false,712281⟩⟩,
        ⟨⟨true,73233⟩,⟨true,72477⟩⟩, ⟨⟨false,7509⟩,⟨false,7674⟩⟩, ⟨⟨true,856⟩,⟨true,755⟩⟩,
        ⟨⟨false,46⟩,⟨false,143⟩⟩, ⟨⟨true,69⟩,⟨false,27⟩⟩], [
        ⟨⟨false,1598943757024⟩,⟨false,1599679426547⟩⟩,
        ⟨⟨true,103599393284⟩,⟨true,103449881011⟩⟩, ⟨⟨false,8426537345⟩,⟨false,8446975524⟩⟩,
        ⟨⟨true,759356168⟩,⟨true,756737515⟩⟩, ⟨⟨false,71784239⟩,⟨false,72119165⟩⟩,
        ⟨⟨true,7097171⟩,⟨true,7054351⟩⟩, ⟨⟨false,710585⟩,⟨false,716098⟩⟩,
        ⟨⟨true,73639⟩,⟨true,72873⟩⟩, ⟨⟨false,7550⟩,⟨false,7719⟩⟩, ⟨⟨true,861⟩,⟨true,761⟩⟩,
        ⟨⟨false,47⟩,⟨false,143⟩⟩, ⟨⟨true,70⟩,⟨false,27⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,2038069359849⟩,⟨false,2038905502434⟩⟩, [
        ⟨⟨false,2033641554019⟩,⟨false,2034481202860⟩⟩,
        ⟨⟨true,91581332065⟩,⟨true,91401390739⟩⟩, ⟨⟨false,8822888808⟩,⟨false,8845048948⟩⟩,
        ⟨⟨true,737464433⟩,⟨true,734730125⟩⟩, ⟨⟨false,72267801⟩,⟨false,72609832⟩⟩,
        ⟨⟨true,7020476⟩,⟨true,6977268⟩⟩, ⟨⟨false,708754⟩,⟨false,714316⟩⟩,
        ⟨⟨true,73153⟩,⟨true,72349⟩⟩, ⟨⟨false,7496⟩,⟨false,7709⟩⟩, ⟨⟨true,872⟩,⟨true,723⟩⟩,
        ⟨⟨false,30⟩,⟨false,175⟩⟩, ⟨⟨true,85⟩,⟨false,59⟩⟩], [
        ⟨⟨false,2038069359849⟩,⟨false,2038905502434⟩⟩,
        ⟨⟨true,91950484648⟩,⟨true,91770087765⟩⟩, ⟨⟨false,8859150671⟩,⟨false,8881404042⟩⟩,
        ⟨⟨true,740979975⟩,⟨true,738231671⟩⟩, ⟨⟨false,72623535⟩,⟨false,72967523⟩⟩,
        ⟨⟨true,7057085⟩,⟨true,7013612⟩⟩, ⟨⟨false,712542⟩,⟨false,718136⟩⟩,
        ⟨⟨true,73559⟩,⟨true,72745⟩⟩, ⟨⟨false,7537⟩,⟨false,7754⟩⟩, ⟨⟨true,877⟩,⟨true,729⟩⟩,
        ⟨⟨false,31⟩,⟨false,175⟩⟩, ⟨⟨true,86⟩,⟨false,59⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,2294453068347⟩,⟨false,2295462147366⟩⟩, [
        ⟨⟨false,2289066516886⟩,⟨false,2290079641233⟩⟩,
        ⟨⟨true,69910454281⟩,⟨true,69701077080⟩⟩, ⟨⟨false,10733935259⟩,⟨false,10759640543⟩⟩,
        ⟨⟨true,562799230⟩,⟨true,559638960⟩⟩, ⟨⟨false,88747583⟩,⟨false,89147140⟩⟩,
        ⟨⟨true,5422007⟩,⟨true,5371163⟩⟩, ⟨⟨false,867459⟩,⟨false,874044⟩⟩,
        ⟨⟨true,57097⟩,⟨true,56134⟩⟩, ⟨⟨false,9130⟩,⟨false,9400⟩⟩, ⟨⟨true,725⟩,⟨true,526⟩⟩,
        ⟨⟨false,27⟩,⟨false,220⟩⟩, ⟨⟨true,101⟩,⟨false,91⟩⟩], [
        ⟨⟨false,2294453068347⟩,⟨false,2295462147366⟩⟩,
        ⟨⟨true,70191964365⟩,⟨true,69982137280⟩⟩, ⟨⟨false,10778471714⟩,⟨false,10804269452⟩⟩,
        ⟨⟨true,565512343⟩,⟨true,562336608⟩⟩, ⟨⟨false,89182992⟩,⟨false,89584790⟩⟩,
        ⟨⟨true,5450546⟩,⟨true,5399397⟩⟩, ⟨⟨false,872078⟩,⟨false,878701⟩⟩,
        ⟨⟨true,57417⟩,⟨true,56442⟩⟩, ⟨⟨false,9182⟩,⟨false,9453⟩⟩, ⟨⟨true,728⟩,⟨true,531⟩⟩,
        ⟨⟨false,28⟩,⟨false,221⟩⟩, ⟨⟨true,102⟩,⟨false,91⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
        (hz : (⟨⟨true,893353197568⟩,⟨true,858993459200⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 0 bands d0 d1 θ :=
    enclose (p := 0) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,893353197568⟩,⟨true,858993459200⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P0Z5B0
