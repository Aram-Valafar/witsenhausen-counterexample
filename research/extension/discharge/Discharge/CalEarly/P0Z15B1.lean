import Discharge.CalEarly.P0Z15D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P0Z15B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P0Z15D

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

private def midA : Iv := ⟨⟨false,57982058496⟩,⟨false,64424509440⟩⟩
private def halfA : Iv := ⟨⟨false,3622480864814⟩,⟨false,3622481517396⟩⟩
private def midB : Iv := ⟨⟨false,7347482016870⟩,⟨false,7354003851953⟩⟩
private def halfB : Iv := ⟨⟨false,3667019093558⟩,⟨false,3667097825118⟩⟩
private def midDiff : Iv := ⟨⟨true,7289579342513⟩,⟨true,7289499958374⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3611350260331⟩,⟨true,3611305477631⟩⟩,
    ⟨⟨false,128620102457⟩,⟨false,128620103326⟩⟩, ⟨⟨false,3604443⟩,⟨false,4004942⟩⟩,
    ⟨⟨true,22857026⟩,⟨true,22856977⟩⟩, ⟨⟨true,4841⟩,⟨true,4355⟩⟩,
    ⟨⟨false,30109⟩,⟨false,30112⟩⟩, ⟨⟨false,5⟩,⟨false,6⟩⟩, ⟨⟨true,22⟩,⟨true,21⟩⟩,
    ⟨⟨true,1⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3611305477482⟩,⟨false,3611350337544⟩⟩,
    ⟨⟨false,128645246169⟩,⟨false,128645423833⟩⟩, ⟨⟨false,441170747⟩,⟨false,441538398⟩⟩,
    ⟨⟨true,20187758⟩,⟨true,20183703⟩⟩, ⟨⟨true,489494⟩,⟨true,489145⟩⟩,
    ⟨⟨false,23690⟩,⟨false,23703⟩⟩, ⟨⟨false,534⟩,⟨false,538⟩⟩, ⟨⟨true,15⟩,⟨true,13⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,487412865025⟩,⟨false,487706141566⟩⟩, [
        ⟨⟨false,485503086738⟩,⟨false,485797153975⟩⟩,
        ⟨⟨true,42260928429⟩,⟨true,42211489259⟩⟩, ⟨⟨false,3807081508⟩,⟨false,3813366838⟩⟩,
        ⟨⟨true,355781517⟩,⟨true,354877953⟩⟩, ⟨⟨false,34052667⟩,⟨false,34176613⟩⟩,
        ⟨⟨true,3365876⟩,⟨true,3349359⟩⟩, ⟨⟨false,336326⟩,⟨false,338510⟩⟩,
        ⟨⟨true,34657⟩,⟨true,34344⟩⟩, ⟨⟨false,3542⟩,⟨false,3615⟩⟩, ⟨⟨true,401⟩,⟨true,350⟩⟩,
        ⟨⟨false,19⟩,⟨false,68⟩⟩, ⟨⟨true,33⟩,⟨false,15⟩⟩], [
        ⟨⟨false,487412865025⟩,⟨false,487706141566⟩⟩,
        ⟨⟨true,42438979374⟩,⟨true,42389608724⟩⟩, ⟨⟨false,3824165946⟩,⟨false,3830481520⟩⟩,
        ⟨⟨true,357467128⟩,⟨true,356558598⟩⟩, ⟨⟨false,34221461⟩,⟨false,34346134⟩⟩,
        ⟨⟨true,3383222⟩,⟨true,3366606⟩⟩, ⟨⟨false,338113⟩,⟨false,340310⟩⟩,
        ⟨⟨true,34845⟩,⟨true,34532⟩⟩, ⟨⟨false,3564⟩,⟨false,3634⟩⟩, ⟨⟨true,403⟩,⟨true,352⟩⟩,
        ⟨⟨false,19⟩,⟨false,68⟩⟩, ⟨⟨true,33⟩,⟨false,15⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1028313647796⟩,⟨false,1028729074452⟩⟩, [
        ⟨⟨false,1026098846254⟩,⟨false,1026516176641⟩⟩,
        ⟨⟨true,57969082004⟩,⟨true,57891683798⟩⟩, ⟨⟨false,4414417071⟩,⟨false,4423277956⟩⟩,
        ⟨⟨true,382475104⟩,⟨true,381382247⟩⟩, ⟨⟨false,35286755⟩,⟨false,35424125⟩⟩,
        ⟨⟨true,3426674⟩,⟨true,3409187⟩⟩, ⟨⟨false,339292⟩,⟨false,341578⟩⟩,
        ⟨⟨true,34838⟩,⟨true,34476⟩⟩, ⟨⟨false,3532⟩,⟨false,3653⟩⟩, ⟨⟨true,433⟩,⟨true,334⟩⟩,
        ⟨⟨false,3⟩,⟨false,100⟩⟩, ⟨⟨true,65⟩,⟨false,31⟩⟩], [
        ⟨⟨false,1028313647796⟩,⟨false,1028729074452⟩⟩,
        ⟨⟨true,58160409298⟩,⟨true,58083140902⟩⟩, ⟨⟨false,4432120439⟩,⟨false,4441015258⟩⟩,
        ⟨⟨true,384191033⟩,⟨true,383092926⟩⟩, ⟨⟨false,35457049⟩,⟨false,35595166⟩⟩,
        ⟨⟨true,3444096⟩,⟨true,3426511⟩⟩, ⟨⟨false,341084⟩,⟨false,343381⟩⟩,
        ⟨⟨true,35027⟩,⟨true,34664⟩⟩, ⟨⟨false,3554⟩,⟨false,3672⟩⟩, ⟨⟨true,435⟩,⟨true,336⟩⟩,
        ⟨⟨false,3⟩,⟨false,100⟩⟩, ⟨⟨true,65⟩,⟨false,31⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,1567251994712⟩,⟨false,1567788877717⟩⟩, [
        ⟨⟨false,1564734553900⟩,⟨false,1565274444612⟩⟩,
        ⟨⟨true,42389979889⟩,⟨true,42284594543⟩⟩, ⟨⟨false,5017007240⟩,⟨false,5028422813⟩⟩,
        ⟨⟨true,356207593⟩,⟨true,354927167⟩⟩, ⟨⟨false,36508587⟩,⟨false,36659249⟩⟩,
        ⟨⟨true,3367492⟩,⟨true,3349053⟩⟩, ⟨⟨false,342226⟩,⟨false,344612⟩⟩,
        ⟨⟨true,34707⟩,⟨true,34296⟩⟩, ⟨⟨false,3522⟩,⟨false,3691⟩⟩, ⟨⟨true,449⟩,⟨true,302⟩⟩,
        ⟨⟨true,13⟩,⟨false,132⟩⟩, ⟨⟨true,81⟩,⟨false,63⟩⟩], [
        ⟨⟨false,1567251994712⟩,⟨false,1567788877717⟩⟩,
        ⟨⟨true,42568088754⟩,⟨true,42462893894⟩⟩, ⟨⟨false,5035323390⟩,⟨false,5046776554⟩⟩,
        ⟨⟨true,357893820⟩,⟨true,356607853⟩⟩, ⟨⟨false,36680363⟩,⟨false,36831793⟩⟩,
        ⟨⟨true,3384840⟩,⟨true,3366298⟩⟩, ⟨⟨false,344021⟩,⟨false,346419⟩⟩,
        ⟨⟨true,34896⟩,⟨true,34484⟩⟩, ⟨⟨false,3544⟩,⟨false,3710⟩⟩, ⟨⟨true,451⟩,⟨true,304⟩⟩,
        ⟨⟨true,13⟩,⟨false,132⟩⟩, ⟨⟨true,81⟩,⟨false,63⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2049378833699⟩,⟨false,2050205341472⟩⟩, [
        ⟨⟨false,2044975453193⟩,⟨false,2045805742526⟩⟩, ⟨⟨true,672147000⟩,⟨true,517790201⟩⟩,
        ⟨⟨false,8776592855⟩,⟨false,8794201136⟩⟩, ⟨⟨true,6008784⟩,⟨true,3838539⟩⟩,
        ⟨⟨false,70090480⟩,⟨false,70363180⟩⟩, ⟨⟨true,66379⟩,⟨true,31669⟩⟩,
        ⟨⟨false,673530⟩,⟨false,678067⟩⟩, ⟨⟨true,890⟩,⟨true,176⟩⟩,
        ⟨⟨false,7007⟩,⟨false,7250⟩⟩, ⟨⟨true,104⟩,⟨false,93⟩⟩, ⟨⟨false,5⟩,⟨false,200⟩⟩,
        ⟨⟨true,96⟩,⟨false,96⟩⟩], [
        ⟨⟨false,2049378833699⟩,⟨false,2050205341472⟩⟩, ⟨⟨true,674486435⟩,⟨true,520386698⟩⟩,
        ⟨⟨false,8811757714⟩,⟨false,8829432300⟩⟩, ⟨⟨true,6038570⟩,⟨true,3857911⟩⟩,
        ⟨⟨false,70428532⟩,⟨false,70702705⟩⟩, ⟨⟨true,66738⟩,⟨true,31838⟩⟩,
        ⟨⟨false,677085⟩,⟨false,681646⟩⟩, ⟨⟨true,895⟩,⟨true,177⟩⟩,
        ⟨⟨false,7050⟩,⟨false,7287⟩⟩, ⟨⟨true,104⟩,⟨false,93⟩⟩, ⟨⟨false,5⟩,⟨false,200⟩⟩,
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
    ⟨true, ⟨⟨false,945342473502⟩,⟨false,945937281720⟩⟩, [
        ⟨⟨false,941474009030⟩,⟨false,942071579084⟩⟩,
        ⟨⟨true,83850210231⟩,⟨true,83749011300⟩⟩, ⟨⟨false,7708445369⟩,⟨false,7724154851⟩⟩,
        ⟨⟨true,733528394⟩,⟨true,731282869⟩⟩, ⟨⟨false,71203769⟩,⟨false,71509497⟩⟩,
        ⟨⟨true,7127130⟩,⟨true,7086673⟩⟩, ⟨⟨false,718283⟩,⟨false,723569⟩⟩,
        ⟨⟨true,74608⟩,⟨true,73897⟩⟩, ⟨⟨false,7685⟩,⟨false,7803⟩⟩, ⟨⟨true,841⟩,⟨true,789⟩⟩,
        ⟨⟨false,64⟩,⟨false,114⟩⟩, ⟨⟨true,38⟩,⟨false,11⟩⟩], [
        ⟨⟨false,945342473502⟩,⟨false,945937281720⟩⟩,
        ⟨⟨true,84217530991⟩,⟨true,84115875639⟩⟩, ⟨⟨false,7744170426⟩,⟨false,7759966933⟩⟩,
        ⟨⟨true,737097890⟩,⟨true,734838866⟩⟩, ⟨⟨false,71564242⟩,⟨false,71871892⟩⟩,
        ⟨⟨true,7164488⟩,⟨true,7123771⟩⟩, ⟨⟨false,722151⟩,⟨false,727474⟩⟩,
        ⟨⟨true,75018⟩,⟨true,74303⟩⟩, ⟨⟨false,7729⟩,⟨false,7848⟩⟩, ⟨⟨true,847⟩,⟨true,793⟩⟩,
        ⟨⟨false,64⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,11⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,1623996068919⟩,⟨false,1624746715050⟩⟩, [
        ⟨⟨false,1619697446895⟩,⟨false,1620450665563⟩⟩,
        ⟨⟨true,105202015269⟩,⟨true,105056727096⟩⟩, ⟨⟨false,8566397520⟩,⟨false,8586297588⟩⟩,
        ⟨⟨true,772200779⟩,⟨true,769645336⟩⟩, ⟨⟨false,73020830⟩,⟨false,73348580⟩⟩,
        ⟨⟨true,7217941⟩,⟨true,7175926⟩⟩, ⟨⟨false,722763⟩,⟨false,728191⟩⟩,
        ⟨⟨true,74869⟩,⟨true,74110⟩⟩, ⟨⟨false,7678⟩,⟨false,7844⟩⟩, ⟨⟨true,873⟩,⟨true,773⟩⟩,
        ⟨⟨false,48⟩,⟨false,146⟩⟩, ⟨⟨true,70⟩,⟨false,27⟩⟩], [
        ⟨⟨false,1623996068919⟩,⟨false,1624746715050⟩⟩,
        ⟨⟨true,105588642827⟩,⟨true,105442824538⟩⟩, ⟨⟨false,8603033695⟩,⟨false,8623027763⟩⟩,
        ⟨⟨true,775815595⟩,⟨true,773246105⟩⟩, ⟨⟨false,73383562⟩,⟨false,73713271⟩⟩,
        ⟨⟨true,7255419⟩,⟨true,7213138⟩⟩, ⟨⟨false,726637⟩,⟨false,732101⟩⟩,
        ⟨⟨true,75280⟩,⟨true,74516⟩⟩, ⟨⟨false,7722⟩,⟨false,7889⟩⟩, ⟨⟨true,879⟩,⟨true,777⟩⟩,
        ⟨⟨false,48⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,27⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,2060263248698⟩,⟨false,2061115562794⟩⟩, [
        ⟨⟨false,2055749759094⟩,⟨false,2056604814451⟩⟩,
        ⟨⟨true,93653564109⟩,⟨true,93479386950⟩⟩, ⟨⟨false,8994912760⟩,⟨false,9016497636⟩⟩,
        ⟨⟨true,754003492⟩,⟨true,751326028⟩⟩, ⟨⟨false,73851992⟩,⟨false,74188348⟩⟩,
        ⟨⟨true,7178237⟩,⟨true,7135592⟩⟩, ⟨⟨false,724701⟩,⟨false,730209⟩⟩,
        ⟨⟨true,74790⟩,⟨true,73983⟩⟩, ⟨⟨false,7665⟩,⟨false,7879⟩⟩, ⟨⟨true,889⟩,⟨true,741⟩⟩,
        ⟨⟨false,32⟩,⟨false,178⟩⟩, ⟨⟨true,86⟩,⟨false,59⟩⟩], [
        ⟨⟨false,2060263248698⟩,⟨false,2061115562794⟩⟩,
        ⟨⟨true,94031039830⟩,⟨true,93856367948⟩⟩, ⟨⟨false,9031965895⟩,⟨false,9053646811⟩⟩,
        ⟨⟨true,757598372⟩,⟨true,754906692⟩⟩, ⟨⟨false,74215706⟩,⟨false,74554039⟩⟩,
        ⟨⟨true,7215664⟩,⟨true,7172754⟩⟩, ⟨⟨false,728579⟩,⟨false,734122⟩⟩,
        ⟨⟨true,75201⟩,⟨true,74388⟩⟩, ⟨⟨false,7709⟩,⟨false,7924⟩⟩, ⟨⟨true,895⟩,⟨true,745⟩⟩,
        ⟨⟨false,32⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,59⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,2311389050524⟩,⟨false,2312412166875⟩⟩, [
        ⟨⟨false,2305937050675⟩,⟨false,2306963345194⟩⟩,
        ⟨⟨true,72432608549⟩,⟨true,72230740340⟩⟩, ⟨⟨false,10865807462⟩,⟨false,10890680870⟩⟩,
        ⟨⟨true,583042094⟩,⟨true,579974447⟩⟩, ⟨⟨false,89980176⟩,⟨false,90369449⟩⟩,
        ⟨⟨true,5613959⟩,⟨true,5564246⟩⟩, ⟨⟨false,880016⟩,⟨false,886479⟩⟩,
        ⟨⟨true,59075⟩,⟨true,58119⟩⟩, ⟨⟨false,9266⟩,⟨false,9533⟩⟩, ⟨⟨true,744⟩,⟨true,547⟩⟩,
        ⟨⟨false,28⟩,⟨false,223⟩⟩, ⟨⟨true,102⟩,⟨false,91⟩⟩], [
        ⟨⟨false,2311389050524⟩,⟨false,2312412166875⟩⟩,
        ⟨⟨true,72724309583⟩,⟨true,72521947008⟩⟩, ⟨⟨false,10910957743⟩,⟨false,10935926543⟩⟩,
        ⟨⟨true,585851745⟩,⟨true,582768573⟩⟩, ⟨⟨false,90421855⟩,⟨false,90813377⟩⟩,
        ⟨⟨true,5643490⟩,⟨true,5593471⟩⟩, ⟨⟨false,884708⟩,⟨false,891206⟩⟩,
        ⟨⟨true,59401⟩,⟨true,58436⟩⟩, ⟨⟨false,9318⟩,⟨false,9586⟩⟩, ⟨⟨true,749⟩,⟨true,551⟩⟩,
        ⟨⟨false,28⟩,⟨false,224⟩⟩, ⟨⟨true,102⟩,⟨false,91⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
        (hz : (⟨⟨false,309237645312⟩,⟨false,343597383680⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 0 bands d0 d1 θ :=
    enclose (p := 0) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,309237645312⟩,⟨false,343597383680⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P0Z15B1
