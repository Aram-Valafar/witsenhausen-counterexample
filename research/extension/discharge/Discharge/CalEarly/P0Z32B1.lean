import Discharge.CalEarly.P0Z32D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P0Z32B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P0Z32D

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

private def midA : Iv := ⟨⟨false,198105366528⟩,⟨false,199715979264⟩⟩
private def halfA : Iv := ⟨⟨false,3622510559224⟩,⟨false,3622511089448⟩⟩
private def midB : Iv := ⟨⟨false,7489363175808⟩,⟨false,7490994374831⟩⟩
private def halfB : Iv := ⟨⟨false,3668747250055⟩,⟨false,3668767306120⟩⟩
private def midDiff : Iv := ⟨⟨true,7291278395567⟩,⟨true,7291257809280⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3612309285183⟩,⟨true,3612297667812⟩⟩,
    ⟨⟨false,128620063317⟩,⟨false,128620064024⟩⟩, ⟨⟨false,12314875⟩,⟨false,12415007⟩⟩,
    ⟨⟨true,22854962⟩,⟨true,22854921⟩⟩, ⟨⟨true,15004⟩,⟨true,14880⟩⟩,
    ⟨⟨false,30103⟩,⟨false,30106⟩⟩, ⟨⟨false,17⟩,⟨false,19⟩⟩, ⟨⟨true,22⟩,⟨true,21⟩⟩,
    ⟨⟨true,1⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3612297669681⟩,⟨false,3612309288153⟩⟩,
    ⟨⟨false,128649238152⟩,⟨false,128649285696⟩⟩, ⟨⟨false,449135583⟩,⟨false,449227765⟩⟩,
    ⟨⟨true,20099374⟩,⟨true,20098346⟩⟩, ⟨⟨true,496589⟩,⟨true,496496⟩⟩,
    ⟨⟨false,23500⟩,⟨false,23507⟩⟩, ⟨⟨false,540⟩,⟨false,544⟩⟩, ⟨⟨true,15⟩,⟨true,13⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,493536937511⟩,⟨false,493621740895⟩⟩, [
        ⟨⟨false,491602785817⟩,⟨false,491687997717⟩⟩,
        ⟨⟨true,42777118024⟩,⟨true,42761273501⟩⟩, ⟨⟨false,3858237425⟩,⟨false,3860241101⟩⟩,
        ⟨⟨true,360170027⟩,⟨true,359774926⟩⟩, ⟨⟨false,34532935⟩,⟨false,34598231⟩⟩,
        ⟨⟨true,3407260⟩,⟨true,3397432⟩⟩, ⟨⟨false,341221⟩,⟨false,342645⟩⟩,
        ⟨⟨true,35074⟩,⟨true,34852⟩⟩, ⟨⟨false,3597⟩,⟨false,3658⟩⟩, ⟨⟨true,405⟩,⟨true,357⟩⟩,
        ⟨⟨false,20⟩,⟨false,68⟩⟩, ⟨⟨true,33⟩,⟨false,15⟩⟩], [
        ⟨⟨false,493536937511⟩,⟨false,493621740895⟩⟩,
        ⟨⟨true,42957481183⟩,⟨true,42941734855⟩⟩, ⟨⟨false,3875551849⟩,⟨false,3877577900⟩⟩,
        ⟨⟨true,361877414⟩,⟨true,361478639⟩⟩, ⟨⟨false,34704080⟩,⟨false,34769927⟩⟩,
        ⟨⟨true,3424826⟩,⟨true,3414919⟩⟩, ⟨⟨false,343033⟩,⟨false,344469⟩⟩,
        ⟨⟨true,35265⟩,⟨true,35042⟩⟩, ⟨⟨false,3615⟩,⟨false,3679⟩⟩, ⟨⟨true,406⟩,⟨true,358⟩⟩,
        ⟨⟨false,20⟩,⟨false,68⟩⟩, ⟨⟨true,33⟩,⟨false,15⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1036695814863⟩,⟨false,1036825437841⟩⟩, [
        ⟨⟨false,1034455105684⟩,⟨false,1034585846569⟩⟩,
        ⟨⟨true,58556875504⟩,⟨true,58532644345⟩⟩, ⟨⟨false,4469578474⟩,⟨false,4473086867⟩⟩,
        ⟨⟨true,386991138⟩,⟨true,386467303⟩⟩, ⟨⟨false,35776222⟩,⟨false,35851484⟩⟩,
        ⟨⟨true,3468319⟩,⟨true,3457724⟩⟩, ⟨⟨false,344211⟩,⟨false,345724⟩⟩,
        ⟨⟨true,35257⟩,⟨true,34986⟩⟩, ⟨⟨false,3587⟩,⟨false,3696⟩⟩, ⟨⟨true,437⟩,⟨true,341⟩⟩,
        ⟨⟨false,4⟩,⟨false,100⟩⟩, ⟨⟨true,65⟩,⟨false,31⟩⟩], [
        ⟨⟨false,1036695814863⟩,⟨false,1036825437841⟩⟩,
        ⟨⟨true,58750597027⟩,⟨true,58726519253⟩⟩, ⟨⟨false,4487515616⟩,⟨false,4491049977⟩⟩,
        ⟨⟨true,388729017⟩,⟨true,388201240⟩⟩, ⟨⟨false,35948873⟩,⟨false,36024711⟩⟩,
        ⟨⟨true,3485965⟩,⟨true,3475289⟩⟩, ⟨⟨false,346027⟩,⟨false,347552⟩⟩,
        ⟨⟨true,35448⟩,⟨true,35177⟩⟩, ⟨⟨false,3605⟩,⟨false,3717⟩⟩, ⟨⟨true,438⟩,⟨true,342⟩⟩,
        ⟨⟨false,4⟩,⟨false,100⟩⟩, ⟨⟨true,65⟩,⟨false,31⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,1573476048525⟩,⟨false,1573649456728⟩⟩, [
        ⟨⟨false,1570934620157⟩,⟨false,1571109834796⟩⟩,
        ⟨⟨true,43048521869⟩,⟨true,43015565383⟩⟩, ⟨⟨false,5069292239⟩,⟨false,5074262041⟩⟩,
        ⟨⟨true,360848013⟩,⟨true,360198887⟩⟩, ⟨⟨false,36992485⟩,⟨false,37077456⟩⟩,
        ⟨⟨true,3409391⟩,⟨true,3398050⟩⟩, ⟨⟨false,347132⟩,⟨false,348732⟩⟩,
        ⟨⟨true,35126⟩,⟨true,34807⟩⟩, ⟨⟨false,3577⟩,⟨false,3734⟩⟩, ⟨⟨true,453⟩,⟨true,309⟩⟩,
        ⟨⟨true,12⟩,⟨false,132⟩⟩, ⟨⟨true,81⟩,⟨false,63⟩⟩], [
        ⟨⟨false,1573476048525⟩,⟨false,1573649456728⟩⟩,
        ⟨⟨true,43229106084⟩,⟨true,43196356999⟩⟩, ⟨⟨false,5087838580⟩,⟨false,5092837818⟩⟩,
        ⟨⟨true,362556352⟩,⟨true,361903029⟩⟩, ⟨⟨false,37166613⟩,⟨false,37252175⟩⟩,
        ⟨⟨true,3426962⟩,⟨true,3415541⟩⟩, ⟨⟨false,348951⟩,⟨false,350565⟩⟩,
        ⟨⟨true,35317⟩,⟨true,34998⟩⟩, ⟨⟨false,3595⟩,⟨false,3755⟩⟩, ⟨⟨true,454⟩,⟨true,310⟩⟩,
        ⟨⟨true,12⟩,⟨false,132⟩⟩, ⟨⟨true,81⟩,⟨false,63⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2049828556424⟩,⟨false,2050082573211⟩⟩, [
        ⟨⟨false,2045425336248⟩,⟨false,2045681524597⟩⟩,
        ⟨⟨true,1833989361⟩,⟨true,1785437168⟩⟩, ⟨⟨false,8783258169⟩,⟨false,8790103895⟩⟩,
        ⟨⟨true,14912808⟩,⟨true,13891083⟩⟩, ⟨⟨false,70165493⟩,⟨false,70312343⟩⟩,
        ⟨⟨true,148330⟩,⟨true,127648⟩⟩, ⟨⟨false,674443⟩,⟨false,677400⟩⟩,
        ⟨⟨true,1713⟩,⟨true,1180⟩⟩, ⟨⟨false,7021⟩,⟨false,7237⟩⟩, ⟨⟨true,114⟩,⟨false,79⟩⟩,
        ⟨⟨false,5⟩,⟨false,198⟩⟩, ⟨⟨true,96⟩,⟨false,96⟩⟩], [
        ⟨⟨false,2049828556424⟩,⟨false,2050082573211⟩⟩,
        ⟨⟨true,1841058614⟩,⟨true,1792804416⟩⟩, ⟨⟨false,8818438694⟩,⟨false,8825331575⟩⟩,
        ⟨⟨true,14985816⟩,⟨true,13956427⟩⟩, ⟨⟨false,70503792⟩,⟨false,70651749⟩⟩,
        ⟨⟨true,149129⟩,⟨true,128296⟩⟩, ⟨⟨false,677998⟩,⟨false,680984⟩⟩,
        ⟨⟨true,1719⟩,⟨true,1188⟩⟩, ⟨⟨false,7057⟩,⟨false,7279⟩⟩, ⟨⟨true,112⟩,⟨false,81⟩⟩,
        ⟨⟨false,5⟩,⟨false,198⟩⟩, ⟨⟨true,96⟩,⟨false,96⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
    ⟨true, ⟨⟨false,958014228902⟩,⟨false,958172380020⟩⟩, [
        ⟨⟨false,954090433003⟩,⟨false,954250624267⟩⟩,
        ⟨⟨true,84973629141⟩,⟨true,84940583490⟩⟩, ⟨⟨false,7823940722⟩,⟨false,7830874929⟩⟩,
        ⟨⟨true,743928395⟩,⟨true,742736269⟩⟩, ⟨⟨false,72362229⟩,⟨false,72545147⟩⟩,
        ⟨⟨true,7232144⟩,⟨true,7205829⟩⟩, ⟨⟨false,730717⟩,⟨false,734380⟩⟩,
        ⟨⟨true,75735⟩,⟨true,75208⟩⟩, ⟨⟨false,7827⟩,⟨false,7923⟩⟩, ⟨⟨true,857⟩,⟨true,805⟩⟩,
        ⟨⟨false,65⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,10⟩⟩], [
        ⟨⟨false,958014228902⟩,⟨false,958172380020⟩⟩,
        ⟨⟨true,85346397982⟩,⟨true,85312954853⟩⟩, ⟨⟨false,7860224314⟩,⟨false,7867228489⟩⟩,
        ⟨⟨true,747552710⟩,⟨true,746349843⟩⟩, ⟨⟨false,72728718⟩,⟨false,72913177⟩⟩,
        ⟨⟨true,7270090⟩,⟨true,7243564⟩⟩, ⟨⟨false,734652⟩,⟨false,738343⟩⟩,
        ⟨⟨true,76150⟩,⟨true,75624⟩⟩, ⟨⟨false,7869⟩,⟨false,7968⟩⟩, ⟨⟨true,860⟩,⟨true,811⟩⟩,
        ⟨⟨false,65⟩,⟨false,115⟩⟩, ⟨⟨true,39⟩,⟨false,10⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,1639849922728⟩,⟨false,1640055924741⟩⟩, [
        ⟨⟨false,1635492992472⟩,⟨false,1635700205667⟩⟩,
        ⟨⟨true,106454282537⟩,⟨true,106401917544⟩⟩, ⟨⟨false,8689215900⟩,⟨false,8698872505⟩⟩,
        ⟨⟨true,782882376⟩,⟨true,781465968⟩⟩, ⟨⟨false,74198324⟩,⟨false,74398280⟩⟩,
        ⟨⟨true,7323678⟩,⟨true,7296093⟩⟩, ⟨⟨false,735254⟩,⟨false,739039⟩⟩,
        ⟨⟨true,75998⟩,⟨true,75423⟩⟩, ⟨⟨false,7820⟩,⟨false,7964⟩⟩, ⟨⟨true,889⟩,⟨true,789⟩⟩,
        ⟨⟨false,49⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,26⟩⟩], [
        ⟨⟨false,1639849922728⟩,⟨false,1640055924741⟩⟩,
        ⟨⟨true,106846525195⟩,⟨true,106793679664⟩⟩, ⟨⟨false,8726418964⟩,⟨false,8736152354⟩⟩,
        ⟨⟨true,786552428⟩,⟨true,785124762⟩⟩, ⟨⟨false,74567092⟩,⟨false,74768628⟩⟩,
        ⟨⟨true,7361742⟩,⟨true,7333945⟩⟩, ⟨⟨false,739193⟩,⟨false,743008⟩⟩,
        ⟨⟨true,76414⟩,⟨true,75839⟩⟩, ⟨⟨false,7862⟩,⟨false,8009⟩⟩, ⟨⟨true,892⟩,⟨true,795⟩⟩,
        ⟨⟨false,49⟩,⟨false,147⟩⟩, ⟨⟨true,71⟩,⟨false,26⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,2074410260390⟩,⟨false,2074657941973⟩⟩, [
        ⟨⟨false,2069840200560⟩,⟨false,2070088960918⟩⟩,
        ⟨⟨true,94971118930⟩,⟨true,94905364713⟩⟩, ⟨⟨false,9114962807⟩,⟨false,9125494562⟩⟩,
        ⟨⟨true,764811713⟩,⟨true,763317751⟩⟩, ⟨⟨false,75023419⟩,⟨false,75229486⟩⟩,
        ⟨⟨true,7284271⟩,⟨true,7256201⟩⟩, ⟨⟨false,737179⟩,⟨false,741032⟩⟩,
        ⟨⟨true,75920⟩,⟨true,75297⟩⟩, ⟨⟨false,7807⟩,⟨false,7999⟩⟩, ⟨⟨true,905⟩,⟨true,757⟩⟩,
        ⟨⟨false,33⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,58⟩⟩], [
        ⟨⟨false,2074410260390⟩,⟨false,2074657941973⟩⟩,
        ⟨⟨true,95354286558⟩,⟨true,95288082507⟩⟩, ⟨⟨false,9152579233⟩,⟨false,9163189688⟩⟩,
        ⟨⟨true,768462004⟩,⟨true,766956636⟩⟩, ⟨⟨false,75393161⟩,⟨false,75600821⟩⟩,
        ⟨⟨true,7322286⟩,⟨true,7294004⟩⟩, ⟨⟨false,741119⟩,⟨false,745005⟩⟩,
        ⟨⟨true,76336⟩,⟨true,75713⟩⟩, ⟨⟨false,7849⟩,⟨false,8044⟩⟩, ⟨⟨true,908⟩,⟨true,763⟩⟩,
        ⟨⟨false,33⟩,⟨false,179⟩⟩, ⟨⟨true,87⟩,⟨false,58⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,2322427283327⟩,⟨false,2322734278190⟩⟩, [
        ⟨⟨false,2316931771597⟩,⟨false,2317240085883⟩⟩,
        ⟨⟨true,74022163351⟩,⟨true,73946305091⟩⟩, ⟨⟨false,10961096472⟩,⟨false,10972716741⟩⟩,
        ⟨⟨true,596175527⟩,⟨true,594549824⟩⟩, ⟨⟨false,90927218⟩,⟨false,91156623⟩⟩,
        ⟨⟨true,5742157⟩,⟨true,5710373⟩⟩, ⟨⟨false,890261⟩,⟨false,894687⟩⟩,
        ⟨⟨true,60435⟩,⟨true,59704⟩⟩, ⟨⟨false,9383⟩,⟨false,9626⟩⟩, ⟨⟨true,763⟩,⟨true,566⟩⟩,
        ⟨⟨false,29⟩,⟨false,223⟩⟩, ⟨⟨true,102⟩,⟨false,90⟩⟩], [
        ⟨⟨false,2322427283327⟩,⟨false,2322734278190⟩⟩,
        ⟨⟨true,74320779850⟩,⟨true,74244485323⟩⟩, ⟨⟨false,11006692147⟩,⟨false,11018386493⟩⟩,
        ⟨⟨true,599052213⟩,⟨true,597414455⟩⟩, ⟨⟨false,91373754⟩,⟨false,91604934⟩⟩,
        ⟨⟨true,5772397⟩,⟨true,5740370⟩⟩, ⟨⟨false,895001⟩,⟨false,899466⟩⟩,
        ⟨⟨true,60767⟩,⟨true,60037⟩⟩, ⟨⟨false,9435⟩,⟨false,9679⟩⟩, ⟨⟨true,766⟩,⟨true,572⟩⟩,
        ⟨⟨false,29⟩,⟨false,223⟩⟩, ⟨⟨true,103⟩,⟨false,90⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
        (hz : (⟨⟨false,1056561954816⟩,⟨false,1065151889408⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 0 bands d0 d1 θ :=
    enclose (p := 0) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,1056561954816⟩,⟨false,1065151889408⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P0Z32B1
