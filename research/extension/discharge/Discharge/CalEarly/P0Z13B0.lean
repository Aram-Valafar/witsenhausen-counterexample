import Discharge.CalEarly.P0Z13D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P0Z13B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P0Z13D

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

private def midA : Iv := ⟨⟨false,0⟩,⟨false,12884901888⟩⟩
private def halfA : Iv := ⟨⟨false,3622478082768⟩,⟨false,3622478220156⟩⟩
private def midB : Iv := ⟨⟨false,7288791734296⟩,⟨false,7301833049839⟩⟩
private def halfB : Iv := ⟨⟨false,3666313651526⟩,⟨false,3666469927797⟩⟩
private def midDiff : Iv := ⟨⟨true,7288948147951⟩,⟨true,7288791734296⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3610993893160⟩,⟨true,3610905407745⟩⟩,
    ⟨⟨false,128620106826⟩,⟨false,128620107012⟩⟩, ⟨⟨false,0⟩,⟨false,800991⟩⟩,
    ⟨⟨true,22857219⟩,⟨true,22857206⟩⟩, ⟨⟨true,969⟩,⟨false,0⟩⟩,
    ⟨⟨false,30109⟩,⟨false,30112⟩⟩, ⟨⟨false,0⟩,⟨false,2⟩⟩, ⟨⟨true,22⟩,⟨true,21⟩⟩,
    ⟨⟨true,1⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3610905714317⟩,⟨false,3610993894727⟩⟩,
    ⟨⟨false,128643675020⟩,⟨false,128644020592⟩⟩, ⟨⟨false,437868517⟩,⟨false,438602975⟩⟩,
    ⟨⟨true,20224126⟩,⟨true,20216050⟩⟩, ⟨⟨true,486768⟩,⟨true,486080⟩⟩,
    ⟨⟨false,23762⟩,⟨false,23784⟩⟩, ⟨⟨false,532⟩,⟨false,535⟩⟩, ⟨⟨true,15⟩,⟨true,13⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,484901599009⟩,⟨false,485471706258⟩⟩, [
        ⟨⟨false,483004048395⟩,⟨false,483575447722⟩⟩,
        ⟨⟨true,42041046074⟩,⟨true,41947401236⟩⟩, ⟨⟨false,3779370881⟩,⟨false,3791306106⟩⟩,
        ⟨⟨true,353533497⟩,⟨true,351958585⟩⟩, ⟨⟨false,33742443⟩,⟨false,33943876⟩⟩,
        ⟨⟨true,3341419⟩,⟨true,3316055⟩⟩, ⟨⟨false,332714⟩,⟨false,335905⟩⟩,
        ⟨⟨true,34375⟩,⟨true,33951⟩⟩, ⟨⟨false,3498⟩,⟨false,3585⟩⟩, ⟨⟨true,397⟩,⟨true,346⟩⟩,
        ⟨⟨false,18⟩,⟨false,68⟩⟩, ⟨⟨true,33⟩,⟨false,15⟩⟩], [
        ⟨⟨false,484901599009⟩,⟨false,485471706258⟩⟩,
        ⟨⟨true,42217820006⟩,⟨true,42124206299⟩⟩, ⟨⟨false,3796313784⟩,⟨false,3808290000⟩⟩,
        ⟨⟨true,355205489⟩,⟨true,353623880⟩⟩, ⟨⟨false,33909559⟩,⟨false,34111957⟩⟩,
        ⟨⟨true,3358611⟩,⟨true,3333120⟩⟩, ⟨⟨false,334480⟩,⟨false,337692⟩⟩,
        ⟨⟨true,34563⟩,⟨true,34134⟩⟩, ⟨⟨false,3519⟩,⟨false,3605⟩⟩, ⟨⟨true,399⟩,⟨true,348⟩⟩,
        ⟨⟨false,19⟩,⟨false,68⟩⟩, ⟨⟨true,33⟩,⟨false,15⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1024871629640⟩,⟨false,1025666910994⟩⟩, [
        ⟨⟨false,1022670518199⟩,⟨false,1023468738184⟩⟩,
        ⟨⟨true,57693886532⟩,⟨true,57546630024⟩⟩, ⟨⟨false,4382543459⟩,⟨false,4398469443⟩⟩,
        ⟨⟨true,380083524⟩,⟨true,378239507⟩⟩, ⟨⟨false,34964254⟩,⟨false,35183656⟩⟩,
        ⟨⟨true,3401787⟩,⟨true,3375203⟩⟩, ⟨⟨false,335643⟩,⟨false,338951⟩⟩,
        ⟨⟨true,34555⟩,⟨true,34082⟩⟩, ⟨⟨false,3487⟩,⟨false,3623⟩⟩, ⟨⟨true,429⟩,⟨true,330⟩⟩,
        ⟨⟨false,2⟩,⟨false,100⟩⟩, ⟨⟨true,65⟩,⟨false,31⟩⟩], [
        ⟨⟨false,1024871629640⟩,⟨false,1025666910994⟩⟩,
        ⟨⟨true,57883841104⟩,⟨true,57736684737⟩⟩, ⟨⟨false,4400100197⟩,⟨false,4416071036⟩⟩,
        ⟨⟨true,381785576⟩,⟨true,379934538⟩⟩, ⟨⟨false,35132851⟩,⟨false,35353243⟩⟩,
        ⟨⟨true,3419059⟩,⟨true,3392341⟩⟩, ⟨⟨false,337413⟩,⟨false,340742⟩⟩,
        ⟨⟨true,34743⟩,⟨true,34265⟩⟩, ⟨⟨false,3509⟩,⟨false,3643⟩⟩, ⟨⟨true,431⟩,⟨true,332⟩⟩,
        ⟨⟨false,3⟩,⟨false,100⟩⟩, ⟨⟨true,65⟩,⟨false,31⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,1564635114870⟩,⟨false,1565655444476⟩⟩, [
        ⟨⟨false,1562129366259⟩,⟨false,1563154282631⟩⟩,
        ⟨⟨true,42059609319⟩,⟨true,41858729988⟩⟩, ⟨⟨false,4987862551⟩,⟨false,5007784608⟩⟩,
        ⟨⟨true,353673941⟩,⟨true,351560054⟩⟩, ⟨⟨false,36193705⟩,⟨false,36431147⟩⟩,
        ⟨⟨true,3342192⟩,⟨true,3314377⟩⟩, ⟨⟨false,338597⟩,⟨false,342023⟩⟩,
        ⟨⟨true,34423⟩,⟨true,33900⟩⟩, ⟨⟨false,3477⟩,⟨false,3661⟩⟩, ⟨⟨true,445⟩,⟨true,298⟩⟩,
        ⟨⟨true,14⟩,⟨false,132⟩⟩, ⟨⟨true,81⟩,⟨false,63⟩⟩], [
        ⟨⟨false,1564635114870⟩,⟨false,1565655444476⟩⟩,
        ⟨⟨true,42236249601⟩,⟨true,42035539545⟩⟩, ⟨⟨false,5006036963⟩,⟨false,5026007745⟩⟩,
        ⟨⟨true,355346029⟩,⟨true,353224799⟩⟩, ⟨⟨false,36363797⟩,⟨false,36602256⟩⟩,
        ⟨⟨true,3359389⟩,⟨true,3331433⟩⟩, ⟨⟨false,340373⟩,⟨false,343820⟩⟩,
        ⟨⟨true,34611⟩,⟨true,34082⟩⟩, ⟨⟨false,3499⟩,⟨false,3681⟩⟩, ⟨⟨true,447⟩,⟨true,300⟩⟩,
        ⟨⟨true,13⟩,⟨false,132⟩⟩, ⟨⟨true,81⟩,⟨false,63⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2048980459133⟩,⟨false,2050570180110⟩⟩, [
        ⟨⟨false,2044576110983⟩,⟨false,2046171707248⟩⟩,
        ⟨⟨true,123547425⟩,⟨false,170921350⟩⟩, ⟨⟨false,8769318752⟩,⟨false,8801173232⟩⟩,
        ⟨⟨true,1248967⟩,⟨false,2440489⟩⟩, ⟨⟨false,70005777⟩,⟨false,70444877⟩⟩,
        ⟨⟨true,16920⟩,⟨false,36305⟩⟩, ⟨⟨false,672470⟩,⟨false,679092⟩⟩,
        ⟨⟨true,331⟩,⟨false,617⟩⟩, ⟨⟨false,6993⟩,⟨false,7263⟩⟩, ⟨⟨true,97⟩,⟨false,100⟩⟩,
        ⟨⟨false,5⟩,⟨false,200⟩⟩, ⟨⟨true,96⟩,⟨false,96⟩⟩], [
        ⟨⟨false,2048980459133⟩,⟨false,2050570180110⟩⟩,
        ⟨⟨true,123148321⟩,⟨false,171120437⟩⟩, ⟨⟨false,8804471071⟩,⟨false,8836415296⟩⟩,
        ⟨⟨true,1251131⟩,⟨false,2452379⟩⟩, ⟨⟨false,70343569⟩,⟨false,70784652⟩⟩,
        ⟨⟨true,16986⟩,⟨false,36517⟩⟩, ⟨⟨false,676018⟩,⟨false,682687⟩⟩,
        ⟨⟨true,335⟩,⟨false,627⟩⟩, ⟨⟨false,7035⟩,⟨false,7303⟩⟩, ⟨⟨true,98⟩,⟨false,101⟩⟩,
        ⟨⟨false,6⟩,⟨false,200⟩⟩, ⟨⟨true,96⟩,⟨false,96⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
    ⟨true, ⟨⟨false,940154047472⟩,⟨false,941325940868⟩⟩, [
        ⟨⟨false,936301555722⟩,⟨false,937476961202⟩⟩,
        ⟨⟨true,83501813360⟩,⟨true,83310633424⟩⟩, ⟨⟨false,7670014473⟩,⟨false,7697326113⟩⟩,
        ⟨⟨true,731461729⟩,⟨true,727818432⟩⟩, ⟨⟨false,70884510⟩,⟨false,71353993⟩⟩,
        ⟨⟨true,7116186⟩,⟨true,7056764⟩⟩, ⟨⟨false,715450⟩,⟨false,722924⟩⟩,
        ⟨⟨true,74588⟩,⟨true,73624⟩⟩, ⟨⟨false,7659⟩,⟨false,7807⟩⟩, ⟨⟨true,843⟩,⟨true,788⟩⟩,
        ⟨⟨false,64⟩,⟨false,113⟩⟩, ⟨⟨true,39⟩,⟨false,11⟩⟩], [
        ⟨⟨false,940154047472⟩,⟨false,941325940868⟩⟩,
        ⟨⟨true,83867793811⟩,⟨true,83676066395⟩⟩, ⟨⟨false,7705608491⟩,⟨false,7733031285⟩⟩,
        ⟨⟨true,735022910⟩,⟨true,731362263⟩⟩, ⟨⟨false,71243845⟩,⟨false,71715782⟩⟩,
        ⟨⟨true,7153503⟩,⟨true,7093753⟩⟩, ⟨⟨false,719308⟩,⟨false,726823⟩⟩,
        ⟨⟨true,74998⟩,⟨true,74033⟩⟩, ⟨⟨false,7701⟩,⟨false,7852⟩⟩, ⟨⟨true,848⟩,⟨true,790⟩⟩,
        ⟨⟨false,64⟩,⟨false,114⟩⟩, ⟨⟨true,39⟩,⟨false,10⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,1617497900606⟩,⟨false,1618970552188⟩⟩, [
        ⟨⟨false,1613214741273⟩,⟨false,1614691506789⟩⟩,
        ⟨⟨true,104859093667⟩,⟨true,104591176867⟩⟩, ⟨⟨false,8527220665⟩,⟨false,8560672236⟩⟩,
        ⟨⟨true,770234793⟩,⟨true,766166752⟩⟩, ⟨⟨false,72701906⟩,⟨false,73200160⟩⟩,
        ⟨⟨true,7207464⟩,⟨true,7146087⟩⟩, ⟨⟨false,719936⟩,⟨false,727574⟩⟩,
        ⟨⟨true,74852⟩,⟨true,73837⟩⟩, ⟨⟨false,7652⟩,⟨false,7848⟩⟩, ⟨⟨true,875⟩,⟨true,772⟩⟩,
        ⟨⟨false,48⟩,⟨false,145⟩⟩, ⟨⟨true,71⟩,⟨false,27⟩⟩], [
        ⟨⟨false,1617497900606⟩,⟨false,1618970552188⟩⟩,
        ⟨⟨true,105244396961⟩,⟨true,104975870088⟩⟩, ⟨⟨false,8563727504⟩,⟨false,8597297498⟩⟩,
        ⟨⟨true,773841449⟩,⟨true,769755460⟩⟩, ⟨⟨false,73063506⟩,⟨false,73564256⟩⟩,
        ⟨⟨true,7244901⟩,⟨true,7183192⟩⟩, ⟨⟨false,723800⟩,⟨false,731481⟩⟩,
        ⟨⟨true,75262⟩,⟨true,74246⟩⟩, ⟨⟨false,7694⟩,⟨false,7893⟩⟩, ⟨⟨true,880⟩,⟨true,774⟩⟩,
        ⟨⟨false,48⟩,⟨false,146⟩⟩, ⟨⟨true,71⟩,⟨false,26⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,2054416929333⟩,⟨false,2056072465876⟩⟩, [
        ⟨⟨false,2049918841362⟩,⟨false,2051579054024⟩⟩,
        ⟨⟨true,93320699144⟩,⟨true,93003515648⟩⟩, ⟨⟨false,8954939959⟩,⟨false,8991127219⟩⟩,
        ⟨⟨true,752092246⟩,⟨true,747845020⟩⟩, ⟨⟨false,73529544⟩,⟨false,74039594⟩⟩,
        ⟨⟨true,7167980⟩,⟨true,7105791⟩⟩, ⟨⟨false,721863⟩,⟨false,729588⟩⟩,
        ⟨⟨true,74774⟩,⟨true,73710⟩⟩, ⟨⟨false,7639⟩,⟨false,7883⟩⟩, ⟨⟨true,891⟩,⟨true,740⟩⟩,
        ⟨⟨false,32⟩,⟨false,177⟩⟩, ⟨⟨true,87⟩,⟨false,59⟩⟩], [
        ⟨⟨false,2054416929333⟩,⟨false,2056072465876⟩⟩,
        ⟨⟨true,93696860886⟩,⟨true,93379108400⟩⟩, ⟨⟨false,8991862723⟩,⟨false,9028170582⟩⟩,
        ⟨⟨true,755679041⟩,⟨true,751413674⟩⟩, ⟨⟨false,73892120⟩,⟨false,74404683⟩⟩,
        ⟨⟨true,7205366⟩,⟨true,7142846⟩⟩, ⟨⟨false,725729⟩,⟨false,733499⟩⟩,
        ⟨⟨true,75184⟩,⟨true,74119⟩⟩, ⟨⟨false,7681⟩,⟨false,7928⟩⟩, ⟨⟨true,896⟩,⟨true,742⟩⟩,
        ⟨⟨false,32⟩,⟨false,178⟩⟩, ⟨⟨true,87⟩,⟨false,58⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,2306736068529⟩,⟨false,2308712404012⟩⟩, [
        ⟨⟨false,2301295567150⟩,⟨false,2303277261551⟩⟩,
        ⟨⟨true,72015391506⟩,⟨true,71647220136⟩⟩, ⟨⟨false,10831929774⟩,⟨false,10874314144⟩⟩,
        ⟨⟨true,580689585⟩,⟨true,575712753⟩⟩, ⟨⟨false,89688856⟩,⟨false,90290407⟩⟩,
        ⟨⟨true,5601687⟩,⟨true,5528076⟩⟩, ⟨⟨false,877280⟩,⟨false,886447⟩⟩,
        ⟨⟨true,59059⟩,⟨true,57789⟩⟩, ⟨⟨false,9239⟩,⟨false,9541⟩⟩, ⟨⟨true,746⟩,⟨true,546⟩⟩,
        ⟨⟨false,28⟩,⟨false,222⟩⟩, ⟨⟨true,103⟩,⟨false,91⟩⟩], [
        ⟨⟨false,2306736068529⟩,⟨false,2308712404012⟩⟩,
        ⟨⟨true,72305482244⟩,⟨true,71936723101⟩⟩, ⟨⟨false,10876972189⟩,⟨false,10919481981⟩⟩,
        ⟨⟨true,583489494⟩,⟨true,578492333⟩⟩, ⟨⟨false,90129505⟩,⟨false,90733966⟩⟩,
        ⟨⟨true,5631165⟩,⟨true,5557178⟩⟩, ⟨⟨false,881957⟩,⟨false,891181⟩⟩,
        ⟨⟨true,59385⟩,⟨true,58115⟩⟩, ⟨⟨false,9290⟩,⟨false,9596⟩⟩, ⟨⟨true,750⟩,⟨true,547⟩⟩,
        ⟨⟨false,28⟩,⟨false,223⟩⟩, ⟨⟨true,103⟩,⟨false,90⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
        (hz : (⟨⟨false,0⟩,⟨false,68719476736⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 0 bands d0 d1 θ :=
    enclose (p := 0) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,0⟩,⟨false,68719476736⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P0Z13B0
