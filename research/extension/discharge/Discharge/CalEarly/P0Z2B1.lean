import Discharge.CalEarly.P0Z2D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P0Z2B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P0Z2D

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

private def midA : Iv := ⟨⟨true,190052302848⟩,⟨true,186831077376⟩⟩
private def halfA : Iv := ⟨⟨false,3622506967909⟩,⟨false,3622507972540⟩⟩
private def midB : Iv := ⟨⟨false,7096494662899⟩,⟨false,7099756948365⟩⟩
private def halfB : Iv := ⟨⟨false,3664039997838⟩,⟨false,3664080053202⟩⟩
private def midDiff : Iv := ⟨⟨true,7286588025741⟩,⟨true,7286546965747⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3609659402637⟩,⟨true,3609638488990⟩⟩,
    ⟨⟨false,128620067437⟩,⟨false,128620068773⟩⟩, ⟨⟨true,11814317⟩,⟨true,11614058⟩⟩,
    ⟨⟨true,22855211⟩,⟨true,22855137⟩⟩, ⟨⟨false,14033⟩,⟨false,14278⟩⟩,
    ⟨⟨false,30104⟩,⟨false,30107⟩⟩, ⟨⟨true,18⟩,⟨true,16⟩⟩, ⟨⟨true,22⟩,⟨true,21⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3609636239289⟩,⟨false,3609661671494⟩⟩,
    ⟨⟨false,128638838393⟩,⟨false,128638932985⟩⟩, ⟨⟨false,427015567⟩,⟨false,427199885⟩⟩,
    ⟨⟨true,20342481⟩,⟨true,20340435⟩⟩, ⟨⟨true,476097⟩,⟨true,475918⟩⟩,
    ⟨⟨false,24041⟩,⟨false,24051⟩⟩, ⟨⟨false,520⟩,⟨false,524⟩⟩, ⟨⟨true,16⟩,⟨true,14⟩⟩,
    ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,476762606022⟩,⟨false,476911720767⟩⟩, [
        ⟨⟨false,474898314760⟩,⟨false,475047859549⟩⟩,
        ⟨⟨true,41282043600⟩,⟨true,41256235531⟩⟩, ⟨⟨false,3718246445⟩,⟨false,3721402035⟩⟩,
        ⟨⟨true,346902171⟩,⟨true,346378860⟩⟩, ⟨⟨false,33219549⟩,⟨false,33298764⟩⟩,
        ⟨⟨true,3277323⟩,⟨true,3266008⟩⟩, ⟨⟨false,327843⟩,⟨false,329425⟩⟩,
        ⟨⟨true,33709⟩,⟨true,33471⟩⟩, ⟨⟨false,3450⟩,⟨false,3513⟩⟩, ⟨⟨true,390⟩,⟨true,340⟩⟩,
        ⟨⟨false,17⟩,⟨false,66⟩⟩, ⟨⟨true,33⟩,⟨false,15⟩⟩], [
        ⟨⟨false,476762606022⟩,⟨false,476911720767⟩⟩,
        ⟨⟨true,41455733968⟩,⟨true,41430004958⟩⟩, ⟨⟨false,3734906936⟩,⟨false,3738082996⟩⟩,
        ⟨⟨true,348544153⟩,⟨true,348016956⟩⟩, ⟨⟨false,33384017⟩,⟨false,33463802⟩⟩,
        ⟨⟨true,3294206⟩,⟨true,3282806⟩⟩, ⟨⟨false,329585⟩,⟨false,331178⟩⟩,
        ⟨⟨true,33893⟩,⟨true,33654⟩⟩, ⟨⟨false,3470⟩,⟨false,3532⟩⟩, ⟨⟨true,393⟩,⟨true,343⟩⟩,
        ⟨⟨false,18⟩,⟨false,67⟩⟩, ⟨⟨true,33⟩,⟨false,15⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1013696612574⟩,⟨false,1013915180050⟩⟩, [
        ⟨⟨false,1011531169268⟩,⟨false,1011750966647⟩⟩,
        ⟨⟨true,56816543311⟩,⟨true,56776441860⟩⟩, ⟨⟨false,4318559270⟩,⟨false,4323485853⟩⟩,
        ⟨⟨true,373219872⟩,⟨true,372553705⟩⟩, ⟨⟨false,34437540⟩,⟨false,34527470⟩⟩,
        ⟨⟨true,3337150⟩,⟨true,3325030⟩⟩, ⟨⟨false,330770⟩,⟨false,332442⟩⟩,
        ⟨⟨true,33888⟩,⟨true,33602⟩⟩, ⟨⟨false,3440⟩,⟨false,3551⟩⟩, ⟨⟨true,422⟩,⟨true,324⟩⟩,
        ⟨⟨false,1⟩,⟨false,98⟩⟩, ⟨⟨true,65⟩,⟨false,31⟩⟩], [
        ⟨⟨false,1013696612574⟩,⟨false,1013915180050⟩⟩,
        ⟨⟨true,57003336423⟩,⟨true,56963369672⟩⟩, ⟨⟨false,4335830047⟩,⟨false,4340780620⟩⟩,
        ⟨⟨true,374891717⟩,⟨true,374221397⟩⟩, ⟨⟨false,34603484⟩,⟨false,34694005⟩⟩,
        ⟨⟨true,3354111⟩,⟨true,3341903⟩⟩, ⟨⟨false,332515⟩,⟨false,334200⟩⟩,
        ⟨⟨true,34072⟩,⟨true,33785⟩⟩, ⟨⟨false,3460⟩,⟨false,3570⟩⟩, ⟨⟨true,425⟩,⟨true,327⟩⟩,
        ⟨⟨false,2⟩,⟨false,99⟩⟩, ⟨⟨true,65⟩,⟨false,31⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,1556673339549⟩,⟨false,1556962724913⟩⟩, [
        ⟨⟨false,1554201666460⟩,⟨false,1554493102833⟩⟩,
        ⟨⟨true,41062841155⟩,⟨true,41008700907⟩⟩, ⟨⟨false,4928977918⟩,⟨false,4935720977⟩⟩,
        ⟨⟨true,346577519⟩,⟨true,345765060⟩⟩, ⟨⟨false,35678056⟩,⟨false,35778950⟩⟩,
        ⟨⟨true,3277014⟩,⟨true,3264066⟩⟩, ⟨⟨false,333751⟩,⟨false,335517⟩⟩,
        ⟨⟨true,33756⟩,⟨true,33419⟩⟩, ⟨⟨false,3430⟩,⟨false,3589⟩⟩, ⟨⟨true,438⟩,⟨true,292⟩⟩,
        ⟨⟨true,15⟩,⟨false,130⟩⟩, ⟨⟨true,81⟩,⟨false,63⟩⟩], [
        ⟨⟨false,1556673339549⟩,⟨false,1556962724913⟩⟩,
        ⟨⟨true,41236240594⟩,⟨true,41182291759⟩⟩, ⟨⟨false,4946870256⟩,⟨false,4953640937⟩⟩,
        ⟨⟨true,348219209⟩,⟨true,347402320⟩⟩, ⟨⟨false,35845506⟩,⟨false,35947011⟩⟩,
        ⟨⟨true,3293898⟩,⟨true,3280862⟩⟩, ⟨⟨false,335501⟩,⟨false,337278⟩⟩,
        ⟨⟨true,33939⟩,⟨true,33602⟩⟩, ⟨⟨false,3450⟩,⟨false,3608⟩⟩, ⟨⟨true,441⟩,⟨true,295⟩⟩,
        ⟨⟨true,14⟩,⟨false,131⟩⟩, ⟨⟨true,81⟩,⟨false,63⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2049714612523⟩,⟨false,2050159508501⟩⟩, [
        ⟨⟨false,2045311315011⟩,⟨false,2045758734995⟩⟩,
        ⟨⟨false,1644628346⟩,⟨false,1725171980⟩⟩, ⟨⟨false,8781451595⟩,⟨false,8791516883⟩⟩,
        ⟨⟨false,12581164⟩,⟨false,13943588⟩⟩, ⟨⟨false,70144760⟩,⟨false,70328709⟩⟩,
        ⟨⟨false,113240⟩,⟨false,138036⟩⟩, ⟨⟨false,674189⟩,⟨false,677605⟩⟩,
        ⟨⟨false,1008⟩,⟨false,1597⟩⟩, ⟨⟨false,7016⟩,⟨false,7241⟩⟩, ⟨⟨true,81⟩,⟨false,113⟩⟩,
        ⟨⟨false,5⟩,⟨false,198⟩⟩, ⟨⟨true,96⟩,⟨false,96⟩⟩], [
        ⟨⟨false,2049714612523⟩,⟨false,2050159508501⟩⟩,
        ⟨⟨false,1651413868⟩,⟨false,1731680298⟩⟩, ⟨⟨false,8816628206⟩,⟨false,8826746265⟩⟩,
        ⟨⟨false,12639883⟩,⟨false,14010835⟩⟩, ⟨⟨false,70482993⟩,⟨false,70668154⟩⟩,
        ⟨⟨false,113807⟩,⟨false,138775⟩⟩, ⟨⟨false,677748⟩,⟨false,681188⟩⟩,
        ⟨⟨false,1017⟩,⟨false,1605⟩⟩, ⟨⟨false,7057⟩,⟨false,7280⟩⟩, ⟨⟨true,84⟩,⟨false,111⟩⟩,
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
    ⟨true, ⟨⟨false,923389431949⟩,⟨false,923687262211⟩⟩, [
        ⟨⟨false,919616659173⟩,⟨false,919916917102⟩⟩,
        ⟨⟨true,81809957333⟩,⟨true,81754563561⟩⟩, ⟨⟨false,7520804424⟩,⟨false,7530611487⟩⟩,
        ⟨⟨true,714690400⟩,⟨true,713160829⟩⟩, ⟨⟨false,69414578⟩,⟨false,69635597⟩⟩,
        ⟨⟨true,6937298⟩,⟨true,6906764⟩⟩, ⟨⟨false,699920⟩,⟨false,704048⟩⟩,
        ⟨⟨true,72569⟩,⟨true,72002⟩⟩, ⟨⟨false,7486⟩,⟨false,7590⟩⟩, ⟨⟨true,819⟩,⟨true,770⟩⟩,
        ⟨⟨false,62⟩,⟨false,111⟩⟩, ⟨⟨true,37⟩,⟨false,11⟩⟩], [
        ⟨⟨false,923389431949⟩,⟨false,923687262211⟩⟩,
        ⟨⟨true,82167978951⟩,⟨true,82112200979⟩⟩, ⟨⟨false,7555618902⟩,⟨false,7565497895⟩⟩,
        ⟨⟨true,718166069⟩,⟨true,716625292⟩⟩, ⟨⟨false,69765710⟩,⟨false,69988339⟩⟩,
        ⟨⟨true,6973651⟩,⟨true,6942894⟩⟩, ⟨⟨false,703686⟩,⟨false,707840⟩⟩,
        ⟨⟨true,72970⟩,⟨true,72398⟩⟩, ⟨⟨false,7527⟩,⟨false,7633⟩⟩, ⟨⟨true,824⟩,⟨true,774⟩⟩,
        ⟨⟨false,62⟩,⟨false,111⟩⟩, ⟨⟨true,37⟩,⟨false,11⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,1596470816992⟩,⟨false,1596848074664⟩⟩, [
        ⟨⟨false,1592272943668⟩,⟨false,1592652503735⟩⟩,
        ⟨⟨true,102926606342⟩,⟨true,102842927386⟩⟩, ⟨⟨false,8369062358⟩,⟨false,8382103848⟩⟩,
        ⟨⟨true,752852025⟩,⟨true,751069627⟩⟩, ⟨⟨false,71209630⟩,⟨false,71449258⟩⟩,
        ⟨⟨true,7026813⟩,⟨true,6994922⟩⟩, ⟨⟨false,704343⟩,⟨false,708603⟩⟩,
        ⟨⟨true,72828⟩,⟨true,72213⟩⟩, ⟨⟨false,7479⟩,⟨false,7631⟩⟩, ⟨⟨true,851⟩,⟨true,754⟩⟩,
        ⟨⟨false,46⟩,⟨false,143⟩⟩, ⟨⟨true,69⟩,⟨false,27⟩⟩], [
        ⟨⟨false,1596470816992⟩,⟨false,1596848074664⟩⟩,
        ⟨⟨true,103303694667⟩,⟨true,103219555519⟩⟩, ⟨⟨false,8404776261⟩,⟨false,8417896303⟩⟩,
        ⟨⟨true,756372398⟩,⟨true,754578282⟩⟩, ⟨⟨false,71562989⟩,⟨false,71804262⟩⟩,
        ⟨⟨true,7063283⟩,⟨true,7031166⟩⟩, ⟨⟨false,708114⟩,⟨false,712400⟩⟩,
        ⟨⟨true,73230⟩,⟨true,72609⟩⟩, ⟨⟨false,7520⟩,⟨false,7674⟩⟩, ⟨⟨true,856⟩,⟨true,758⟩⟩,
        ⟨⟨false,46⟩,⟨false,143⟩⟩, ⟨⟨true,69⟩,⟨false,27⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,2035924252771⟩,⟨false,2036360767090⟩⟩, [
        ⟨⟨false,2031509144846⟩,⟨false,2031947950390⟩⟩,
        ⟨⟨true,91256879905⟩,⟨true,91153671962⟩⟩, ⟨⟨false,8802717842⟩,⟨false,8816986021⟩⟩,
        ⟨⟨true,734419714⟩,⟨true,732539771⟩⟩, ⟨⟨false,72052041⟩,⟨false,72298942⟩⟩,
        ⟨⟨true,6986549⟩,⟨true,6954107⟩⟩, ⟨⟨false,706310⟩,⟨false,710645⟩⟩,
        ⟨⟨true,72748⟩,⟨true,72085⟩⟩, ⟨⟨false,7466⟩,⟨false,7666⟩⟩, ⟨⟨true,867⟩,⟨true,722⟩⟩,
        ⟨⟨false,30⟩,⟨false,175⟩⟩, ⟨⟨true,85⟩,⟨false,59⟩⟩], [
        ⟨⟨false,2035924252771⟩,⟨false,2036360767090⟩⟩,
        ⟨⟨true,91624705821⟩,⟨true,91521071289⟩⟩, ⟨⟨false,8838854017⟩,⟨false,8853202756⟩⟩,
        ⟨⟨true,737919883⟩,⟨true,736028067⟩⟩, ⟨⟨false,72406397⟩,⟨false,72654951⟩⟩,
        ⟨⟨true,7022970⟩,⟨true,6990300⟩⟩, ⟨⟨false,710084⟩,⟨false,714444⟩⟩,
        ⟨⟨true,73150⟩,⟨true,72481⟩⟩, ⟨⟨false,7507⟩,⟨false,7709⟩⟩, ⟨⟨true,872⟩,⟨true,726⟩⟩,
        ⟨⟨false,30⟩,⟨false,175⟩⟩, ⟨⟨true,85⟩,⟨false,59⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,2292915147213⟩,⟨false,2293448644580⟩⟩, [
        ⟨⟨false,2287538483162⟩,⟨false,2288074630417⟩⟩,
        ⟨⟨true,69522633499⟩,⟨true,69402403128⟩⟩, ⟨⟨false,10720341619⟩,⟨false,10736571443⟩⟩,
        ⟨⟨true,559069780⟩,⟨true,556949922⟩⟩, ⟨⟨false,88603777⟩,⟨false,88886987⟩⟩,
        ⟨⟨true,5380429⟩,⟨true,5342752⟩⟩, ⟨⟨false,865841⟩,⟨false,870925⟩⟩,
        ⟨⟨true,56602⟩,⟨true,55813⟩⟩, ⟨⟨false,9111⟩,⟨false,9363⟩⟩, ⟨⟨true,718⟩,⟨true,523⟩⟩,
        ⟨⟨false,27⟩,⟨false,221⟩⟩, ⟨⟨true,101⟩,⟨false,91⟩⟩], [
        ⟨⟨false,2292915147213⟩,⟨false,2293448644580⟩⟩,
        ⟨⟨true,69802516442⟩,⟨true,69681872704⟩⟩, ⟨⟨false,10764784566⟩,⟨false,10781091341⟩⟩,
        ⟨⟨true,561764069⟩,⟨true,559631302⟩⟩, ⟨⟨false,89038180⟩,⟨false,89323271⟩⟩,
        ⟨⟨true,5408740⟩,⟨true,5370801⟩⟩, ⟨⟨false,870448⟩,⟨false,875564⟩⟩,
        ⟨⟨true,56918⟩,⟨true,56119⟩⟩, ⟨⟨false,9162⟩,⟨false,9413⟩⟩, ⟨⟨true,722⟩,⟨true,526⟩⟩,
        ⟨⟨false,28⟩,⟨false,221⟩⟩, ⟨⟨true,101⟩,⟨false,91⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
        (hz : (⟨⟨true,1013612281856⟩,⟨true,996432412672⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 0 bands d0 d1 θ :=
    enclose (p := 0) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,1013612281856⟩,⟨true,996432412672⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P0Z2B1
