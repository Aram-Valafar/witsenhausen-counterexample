import Discharge.CalEarly.P0Z1D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P0Z1B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P0Z1D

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

private def midA : Iv := ⟨⟨true,196494753792⟩,⟨true,193273528320⟩⟩
private def halfA : Iv := ⟨⟨false,3622508994329⟩,⟨false,3622510033307⟩⟩
private def midB : Iv := ⟨⟨false,7089978230122⟩,⟨false,7093240584864⟩⟩
private def halfB : Iv := ⟨⟨false,3663963989584⟩,⟨false,3664004079879⟩⟩
private def midDiff : Iv := ⟨⟨true,7286514113184⟩,⟨true,7286472983914⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3609617589524⟩,⟨true,3609596713891⟩⟩,
    ⟨⟨false,128620064712⟩,⟨false,128620066094⟩⟩, ⟨⟨true,12214782⟩,⟨true,12014521⟩⟩,
    ⟨⟨true,22855070⟩,⟨true,22854994⟩⟩, ⟨⟨false,14517⟩,⟨false,14762⟩⟩,
    ⟨⟨false,30103⟩,⟨false,30106⟩⟩, ⟨⟨true,19⟩,⟨true,16⟩⟩, ⟨⟨true,22⟩,⟨true,21⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3609594387464⟩,⟨false,3609619935107⟩⟩,
    ⟨⟨false,128638682863⟩,⟨false,128638777756⟩⟩, ⟨⟨false,426646924⟩,⟨false,426831267⟩⟩,
    ⟨⟨true,20346469⟩,⟨true,20344421⟩⟩, ⟨⟨true,475750⟩,⟨true,475570⟩⟩,
    ⟨⟨false,24050⟩,⟨false,24060⟩⟩, ⟨⟨false,520⟩,⟨false,524⟩⟩, ⟨⟨true,16⟩,⟨true,14⟩⟩,
    ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,476489165011⟩,⟨false,476638172584⟩⟩, [
        ⟨⟨false,474626018736⟩,⟨false,474775454226⟩⟩,
        ⟨⟨true,41257496935⟩,⟨true,41231715514⟩⟩, ⟨⟨false,3715966733⟩,⟨false,3719116768⟩⟩,
        ⟨⟨true,346683278⟩,⟨true,346160798⟩⟩, ⟨⟨false,33198175⟩,⟨false,33277283⟩⟩,
        ⟨⟨true,3275174⟩,⟨true,3263866⟩⟩, ⟨⟨false,327627⟩,⟨false,329206⟩⟩,
        ⟨⟨true,33687⟩,⟨true,33450⟩⟩, ⟨⟨false,3447⟩,⟨false,3510⟩⟩, ⟨⟨true,390⟩,⟨true,339⟩⟩,
        ⟨⟨false,17⟩,⟨false,66⟩⟩, ⟨⟨true,33⟩,⟨false,15⟩⟩], [
        ⟨⟨false,476489165011⟩,⟨false,476638172584⟩⟩,
        ⟨⟨true,41431077886⟩,⟨true,41405375345⟩⟩, ⟨⟨false,3732616497⟩,⟨false,3735786978⟩⟩,
        ⟨⟨true,348324182⟩,⟨true,347797822⟩⟩, ⟨⟨false,33362535⟩,⟨false,33442212⟩⟩,
        ⟨⟨true,3292043⟩,⟨true,3280655⟩⟩, ⟨⟨false,329366⟩,⟨false,330957⟩⟩,
        ⟨⟨true,33870⟩,⟨true,33630⟩⟩, ⟨⟨false,3468⟩,⟨false,3527⟩⟩, ⟨⟨true,392⟩,⟨true,343⟩⟩,
        ⟨⟨false,18⟩,⟨false,67⟩⟩, ⟨⟨true,33⟩,⟨false,15⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1013320648913⟩,⟨false,1013539084897⟩⟩, [
        ⟨⟨false,1011156442223⟩,⟨false,1011376105083⟩⟩,
        ⟨⟨true,56787849774⟩,⟨true,56747789037⟩⟩, ⟨⟨false,4316098222⟩,⟨false,4321017408⟩⟩,
        ⟨⟨true,372992349⟩,⟨true,372327137⟩⟩, ⟨⟨false,34415750⟩,⟨false,34505567⟩⟩,
        ⟨⟨true,3334979⟩,⟨true,3322868⟩⟩, ⟨⟨false,330551⟩,⟨false,332221⟩⟩,
        ⟨⟨true,33866⟩,⟨true,33581⟩⟩, ⟨⟨false,3437⟩,⟨false,3548⟩⟩, ⟨⟨true,422⟩,⟨true,323⟩⟩,
        ⟨⟨false,1⟩,⟨false,98⟩⟩, ⟨⟨true,65⟩,⟨false,31⟩⟩], [
        ⟨⟨false,1013320648913⟩,⟨false,1013539084897⟩⟩,
        ⟨⟨true,56974529202⟩,⟨true,56934602948⟩⟩, ⟨⟨false,4333358062⟩,⟨false,4338301214⟩⟩,
        ⟨⟨true,374663108⟩,⟨true,373993745⟩⟩, ⟨⟨false,34581585⟩,⟨false,34671990⟩⟩,
        ⟨⟨true,3351923⟩,⟨true,3339731⟩⟩, ⟨⟨false,332296⟩,⟨false,333978⟩⟩,
        ⟨⟨true,34049⟩,⟨true,33761⟩⟩, ⟨⟨false,3458⟩,⟨false,3565⟩⟩, ⟨⟨true,424⟩,⟨true,327⟩⟩,
        ⟨⟨false,2⟩,⟨false,99⟩⟩, ⟨⟨true,65⟩,⟨false,31⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,1556401449881⟩,⟨false,1556690726119⟩⟩, [
        ⟨⟨false,1553930920717⟩,⟨false,1554222244761⟩⟩,
        ⟨⟨true,41029928124⟩,⟨true,40975851057⟩⟩, ⟨⟨false,4926702464⟩,⟨false,4933437843⟩⟩,
        ⟨⟨true,346341271⟩,⟨true,345529773⟩⟩, ⟨⟨false,35656695⟩,⟨false,35757476⟩⟩,
        ⟨⟨true,3274821⟩,⟨true,3261885⟩⟩, ⟨⟨false,333534⟩,⟨false,335297⟩⟩,
        ⟨⟨true,33733⟩,⟨true,33398⟩⟩, ⟨⟨false,3427⟩,⟨false,3586⟩⟩, ⟨⟨true,438⟩,⟨true,291⟩⟩,
        ⟨⟨true,15⟩,⟨false,130⟩⟩, ⟨⟨true,81⟩,⟨false,63⟩⟩], [
        ⟨⟨false,1556401449881⟩,⟨false,1556690726119⟩⟩,
        ⟨⟨true,41203209506⟩,⟨true,41149323653⟩⟩, ⟨⟨false,4944584080⟩,⟨false,4951347059⟩⟩,
        ⟨⟨true,347981865⟩,⟨true,347165937⟩⟩, ⟨⟨false,35824035⟩,⟨false,35925420⟩⟩,
        ⟨⟨true,3291688⟩,⟨true,3278668⟩⟩, ⟨⟨false,335283⟩,⟨false,337057⟩⟩,
        ⟨⟨true,33916⟩,⟨true,33578⟩⟩, ⟨⟨false,3448⟩,⟨false,3603⟩⟩, ⟨⟨true,440⟩,⟨true,295⟩⟩,
        ⟨⟨true,14⟩,⟨false,131⟩⟩, ⟨⟨true,81⟩,⟨false,63⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2049725885693⟩,⟨false,2050170783910⟩⟩, [
        ⟨⟨false,2045322546063⟩,⟨false,2045769964367⟩⟩,
        ⟨⟨false,1702971151⟩,⟨false,1783444828⟩⟩, ⟨⟨false,8781543349⟩,⟨false,8791601010⟩⟩,
        ⟨⟨false,13044091⟩,⟨false,14405627⟩⟩, ⟨⟨false,70145638⟩,⟨false,70329493⟩⟩,
        ⟨⟨false,117661⟩,⟨false,142445⟩⟩, ⟨⟨false,674198⟩,⟨false,677612⟩⟩,
        ⟨⟨false,1053⟩,⟨false,1640⟩⟩, ⟨⟨false,7014⟩,⟨false,7241⟩⟩, ⟨⟨true,81⟩,⟨false,114⟩⟩,
        ⟨⟨false,5⟩,⟨false,198⟩⟩, ⟨⟨true,96⟩,⟨false,96⟩⟩], [
        ⟨⟨false,2049725885693⟩,⟨false,2050170783910⟩⟩,
        ⟨⟨false,1709988394⟩,⟨false,1790185011⟩⟩, ⟨⟨false,8816720381⟩,⟨false,8826830806⟩⟩,
        ⟨⟨false,13105021⟩,⟨false,14475087⟩⟩, ⟨⟨false,70483876⟩,⟨false,70668932⟩⟩,
        ⟨⟨false,118255⟩,⟨false,143210⟩⟩, ⟨⟨false,677753⟩,⟨false,681195⟩⟩,
        ⟨⟨false,1063⟩,⟨false,1651⟩⟩, ⟨⟨false,7056⟩,⟨false,7276⟩⟩, ⟨⟨true,82⟩,⟨false,111⟩⟩,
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
    ⟨true, ⟨⟨false,922827096996⟩,⟨false,923124799734⟩⟩, [
        ⟨⟨false,919056771464⟩,⟨false,919356907533⟩⟩,
        ⟨⟨true,81758429670⟩,⟨true,81702991982⟩⟩, ⟨⟨false,7515912022⟩,⟨false,7525727195⟩⟩,
        ⟨⟨true,714215326⟩,⟨true,712684760⟩⟩, ⟨⟨false,69367244⟩,⟨false,69588373⟩⟩,
        ⟨⟨true,6932515⟩,⟨true,6901972⟩⟩, ⟨⟨false,699427⟩,⟨false,703554⟩⟩,
        ⟨⟨true,72517⟩,⟨true,71954⟩⟩, ⟨⟨false,7479⟩,⟨false,7585⟩⟩, ⟨⟨true,819⟩,⟨true,769⟩⟩,
        ⟨⟨false,62⟩,⟨false,111⟩⟩, ⟨⟨true,37⟩,⟨false,11⟩⟩], [
        ⟨⟨false,922827096996⟩,⟨false,923124799734⟩⟩,
        ⟨⟨true,82116212496⟩,⟨true,82060391419⟩⟩, ⟨⟨false,7550702833⟩,⟨false,7560589866⟩⟩,
        ⟨⟨true,717688594⟩,⟨true,716146822⟩⟩, ⟨⟨false,69718128⟩,⟨false,69940867⟩⟩,
        ⟨⟨true,6968842⟩,⟨true,6938079⟩⟩, ⟨⟨false,703189⟩,⟨false,707346⟩⟩,
        ⟨⟨true,72919⟩,⟨true,72345⟩⟩, ⟨⟨false,7524⟩,⟨false,7628⟩⟩, ⟨⟨true,824⟩,⟨true,772⟩⟩,
        ⟨⟨false,62⟩,⟨false,111⟩⟩, ⟨⟨true,37⟩,⟨false,11⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,1595764751315⟩,⟨false,1596141811166⟩⟩, [
        ⟨⟨false,1591569455769⟩,⟨false,1591948834178⟩⟩,
        ⟨⟨true,102869109251⟩,⟨true,102785334291⟩⟩, ⟨⟨false,8363897138⟩,⟨false,8376949587⟩⟩,
        ⟨⟨true,752364023⟩,⟨true,750580479⟩⟩, ⟨⟨false,71161645⟩,⟨false,71401392⟩⟩,
        ⟨⟨true,7021997⟩,⟨true,6990096⟩⟩, ⟨⟨false,703847⟩,⟨false,708108⟩⟩,
        ⟨⟨true,72776⟩,⟨true,72165⟩⟩, ⟨⟨false,7472⟩,⟨false,7626⟩⟩, ⟨⟨true,851⟩,⟨true,753⟩⟩,
        ⟨⟨false,46⟩,⟨false,143⟩⟩, ⟨⟨true,69⟩,⟨false,27⟩⟩], [
        ⟨⟨false,1595764751315⟩,⟨false,1596141811166⟩⟩,
        ⟨⟨true,103245952223⟩,⟨true,103161717987⟩⟩, ⟨⟨false,8399587061⟩,⟨false,8412717980⟩⟩,
        ⟨⟨true,755881978⟩,⟨true,754086718⟩⟩, ⟨⟨false,71514756⟩,⟨false,71756149⟩⟩,
        ⟨⟨true,7058440⟩,⟨true,7026319⟩⟩, ⟨⟨false,707616⟩,⟨false,711905⟩⟩,
        ⟨⟨true,73178⟩,⟨true,72556⟩⟩, ⟨⟨false,7517⟩,⟨false,7669⟩⟩, ⟨⟨true,856⟩,⟨true,756⟩⟩,
        ⟨⟨false,46⟩,⟨false,143⟩⟩, ⟨⟨true,69⟩,⟨false,27⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,2035300168978⟩,⟨false,2035736443338⟩⟩, [
        ⟨⟨false,2030887571468⟩,⟨false,2031326154321⟩⟩,
        ⟨⟨true,91196266732⟩,⟨true,91092918360⟩⟩, ⟨⟨false,8797684708⟩,⟨false,8811966788⟩⟩,
        ⟨⟨true,733925674⟩,⟨true,732044413⟩⟩, ⟨⟨false,72004344⟩,⟨false,72251373⟩⟩,
        ⟨⟨true,6981719⟩,⟨true,6949266⟩⟩, ⟨⟨false,705815⟩,⟨false,710150⟩⟩,
        ⟨⟨true,72696⟩,⟨true,72037⟩⟩, ⟨⟨false,7459⟩,⟨false,7661⟩⟩, ⟨⟨true,867⟩,⟨true,721⟩⟩,
        ⟨⟨false,30⟩,⟨false,175⟩⟩, ⟨⟨true,85⟩,⟨false,59⟩⟩], [
        ⟨⟨false,2035300168978⟩,⟨false,2035736443338⟩⟩,
        ⟨⟨true,91563844213⟩,⟨true,91460070204⟩⟩, ⟨⟨false,8833797044⟩,⟨false,8848159612⟩⟩,
        ⟨⟨true,737423421⟩,⟨true,735530282⟩⟩, ⟨⟨false,72358451⟩,⟨false,72607141⟩⟩,
        ⟨⟨true,7018111⟩,⟨true,6985438⟩⟩, ⟨⟨false,709587⟩,⟨false,713949⟩⟩,
        ⟨⟨true,73098⟩,⟨true,72428⟩⟩, ⟨⟨false,7504⟩,⟨false,7704⟩⟩, ⟨⟨true,872⟩,⟨true,724⟩⟩,
        ⟨⟨false,30⟩,⟨false,175⟩⟩, ⟨⟨true,85⟩,⟨false,59⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,2292443034785⟩,⟨false,2292976310671⟩⟩, [
        ⟨⟨false,2287068271769⟩,⟨false,2287604217099⟩⟩,
        ⟨⟨true,69448719666⟩,⟨true,69328312270⟩⟩, ⟨⟨false,10716519498⟩,⟨false,10732768618⟩⟩,
        ⟨⟨true,558462001⟩,⟨true,556340042⟩⟩, ⟨⟨false,88567058⟩,⟨false,88850497⟩⟩,
        ⟨⟨true,5374515⟩,⟨true,5336813⟩⟩, ⟨⟨false,865455⟩,⟨false,870541⟩⟩,
        ⟨⟨true,56540⟩,⟨true,55752⟩⟩, ⟨⟨false,9106⟩,⟨false,9359⟩⟩, ⟨⟨true,718⟩,⟨true,522⟩⟩,
        ⟨⟨false,27⟩,⟨false,221⟩⟩, ⟨⟨true,101⟩,⟨false,91⟩⟩], [
        ⟨⟨false,2292443034785⟩,⟨false,2292976310671⟩⟩,
        ⟨⟨true,69728296911⟩,⟨true,69607477224⟩⟩, ⟨⟨false,10760944133⟩,⟨false,10777270132⟩⟩,
        ⟨⟨true,561153323⟩,⟨true,559018448⟩⟩, ⟨⟨false,89001264⟩,⟨false,89286599⟩⟩,
        ⟨⟨true,5402790⟩,⟨true,5364839⟩⟩, ⟨⟨false,870062⟩,⟨false,875181⟩⟩,
        ⟨⟨true,56853⟩,⟨true,56056⟩⟩, ⟨⟨false,9159⟩,⟨false,9409⟩⟩, ⟨⟨true,722⟩,⟨true,524⟩⟩,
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
        (hz : (⟨⟨true,1047972020224⟩,⟨true,1030792151040⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 0 bands d0 d1 θ :=
    enclose (p := 0) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,1047972020224⟩,⟨true,1030792151040⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P0Z1B1
