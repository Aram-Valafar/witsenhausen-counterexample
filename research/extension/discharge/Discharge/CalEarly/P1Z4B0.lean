import Discharge.CalEarly.P1Z4D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z4B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P1Z4D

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

private def midA : Iv := ⟨⟨false,7093237455120⟩,⟨false,7094868619504⟩⟩
private def halfA : Iv := ⟨⟨false,3664002502154⟩,⟨false,3664022540754⟩⟩
private def midB : Iv := ⟨⟨false,14550722956923⟩,⟨false,14552413374622⟩⟩
private def halfB : Iv := ⟨⟨false,3793482999645⟩,⟨false,3793522214370⟩⟩
private def midDiff : Iv := ⟨⟨true,7457544755120⟩,⟨true,7457485501800⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3703964496302⟩,⟨true,3703933537775⟩⟩,
    ⟨⟨false,128638764804⟩,⟨false,128638812197⟩⟩, ⟨⟨false,426831254⟩,⟨false,426923424⟩⟩,
    ⟨⟨true,20344463⟩,⟨true,20343437⟩⟩, ⟨⟨true,475837⟩,⟨true,475744⟩⟩,
    ⟨⟨false,24048⟩,⟨false,24055⟩⟩, ⟨⟨false,520⟩,⟨false,524⟩⟩, ⟨⟨true,16⟩,⟨true,14⟩⟩,
    ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3703931395962⟩,⟨false,3703966651954⟩⟩,
    ⟨⟨false,129376613450⟩,⟨false,129376968757⟩⟩, ⟨⟨false,812045497⟩,⟨false,812125276⟩⟩,
    ⟨⟨true,15786015⟩,⟨true,15785168⟩⟩, ⟨⟨true,769277⟩,⟨true,769220⟩⟩,
    ⟨⟨false,15105⟩,⟨false,15111⟩⟩, ⟨⟨false,808⟩,⟨false,812⟩⟩, ⟨⟨true,10⟩,⟨true,8⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,923109026377⟩,⟨false,923264557507⟩⟩, [
        ⟨⟨false,919337647463⟩,⟨false,919496629103⟩⟩,
        ⟨⟨true,81769326185⟩,⟨true,81722406040⟩⟩, ⟨⟨false,7517219144⟩,⟨false,7526596449⟩⟩,
        ⟨⟨true,714285509⟩,⟨true,712765397⟩⟩, ⟨⟨false,69371006⟩,⟨false,69594022⟩⟩,
        ⟨⟨true,6932961⟩,⟨true,6901944⟩⟩, ⟨⟨false,699386⟩,⟨false,703587⟩⟩,
        ⟨⟨true,72518⟩,⟨true,71943⟩⟩, ⟨⟨false,7479⟩,⟨false,7585⟩⟩, ⟨⟨true,819⟩,⟨true,769⟩⟩,
        ⟨⟨false,62⟩,⟨false,111⟩⟩, ⟨⟨true,37⟩,⟨false,11⟩⟩], [
        ⟨⟨false,923109026377⟩,⟨false,923264557507⟩⟩,
        ⟨⟨true,82127107528⟩,⟨true,82079882424⟩⟩, ⟨⟨false,7552015299⟩,⟨false,7561458479⟩⟩,
        ⟨⟨true,717758664⟩,⟨true,716227784⟩⟩, ⟨⟨false,69721902⟩,⟨false,69946500⟩⟩,
        ⟨⟨true,6969287⟩,⟨true,6938050⟩⟩, ⟨⟨false,703145⟩,⟨false,707380⟩⟩,
        ⟨⟨true,72922⟩,⟨true,72336⟩⟩, ⟨⟨false,7523⟩,⟨false,7628⟩⟩, ⟨⟨true,823⟩,⟨true,772⟩⟩,
        ⟨⟨false,62⟩,⟨false,111⟩⟩, ⟨⟨true,37⟩,⟨false,11⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1596118661643⟩,⟨false,1596317398055⟩⟩, [
        ⟨⟨false,1591922292386⟩,⟨false,1592124496264⟩⟩,
        ⟨⟨true,102880084389⟩,⟨true,102803021805⟩⟩, ⟨⟨false,8365043584⟩,⟨false,8377797546⟩⟩,
        ⟨⟨true,752432063⟩,⟨true,750649723⟩⟩, ⟨⟨false,71164663⟩,⟨false,71406878⟩⟩,
        ⟨⟨true,7022432⟩,⟨true,6990021⟩⟩, ⟨⟨false,703804⟩,⟨false,708140⟩⟩,
        ⟨⟨true,72777⟩,⟨true,72152⟩⟩, ⟨⟨false,7472⟩,⟨false,7626⟩⟩, ⟨⟨true,851⟩,⟨true,753⟩⟩,
        ⟨⟨false,46⟩,⟨false,143⟩⟩, ⟨⟨true,69⟩,⟨false,27⟩⟩], [
        ⟨⟨false,1596118661643⟩,⟨false,1596317398055⟩⟩,
        ⟨⟨true,103256920689⟩,⟨true,103179480856⟩⟩, ⟨⟨false,8400738661⟩,⟨false,8413565035⟩⟩,
        ⟨⟨true,755949893⟩,⟨true,754156269⟩⟩, ⟨⟨false,71517785⟩,⟨false,71761620⟩⟩,
        ⟨⟨true,7058874⟩,⟨true,7026243⟩⟩, ⟨⟨false,707569⟩,⟨false,711938⟩⟩,
        ⟨⟨true,73181⟩,⟨true,72547⟩⟩, ⟨⟨false,7516⟩,⟨false,7669⟩⟩, ⟨⟨true,855⟩,⟨true,756⟩⟩,
        ⟨⟨false,46⟩,⟨false,143⟩⟩, ⟨⟨true,69⟩,⟨false,27⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2035633610374⟩,⟨false,2035871024541⟩⟩, [
        ⟨⟨false,2031219874349⟩,⟨false,2031460818763⟩⟩,
        ⟨⟨true,91207095540⟩,⟨true,91109092534⟩⟩, ⟨⟨false,8798847489⟩,⟨false,8812911796⟩⟩,
        ⟨⟨true,733992474⟩,⟨true,732107574⟩⟩, ⟨⟨false,72007446⟩,⟨false,72257233⟩⟩,
        ⟨⟨true,6982149⟩,⟨true,6949171⟩⟩, ⟨⟨false,705773⟩,⟨false,710183⟩⟩,
        ⟨⟨true,72697⟩,⟨true,72024⟩⟩, ⟨⟨false,7459⟩,⟨false,7661⟩⟩, ⟨⟨true,867⟩,⟨true,721⟩⟩,
        ⟨⟨false,30⟩,⟨false,175⟩⟩, ⟨⟨true,85⟩,⟨false,59⟩⟩], [
        ⟨⟨false,2035633610374⟩,⟨false,2035871024541⟩⟩,
        ⟨⟨true,91574663624⟩,⟨true,91476318800⟩⟩, ⟨⟨false,8834965109⟩,⟨false,8849103809⟩⟩,
        ⟨⟨true,737490090⟩,⟨true,735593742⟩⟩, ⟨⟨false,72361564⟩,⟨false,72612985⟩⟩,
        ⟨⟨true,7018539⟩,⟨true,6985342⟩⟩, ⟨⟨false,709540⟩,⟨false,713985⟩⟩,
        ⟨⟨true,73101⟩,⟨true,72419⟩⟩, ⟨⟨false,7503⟩,⟨false,7704⟩⟩, ⟨⟨true,871⟩,⟨true,724⟩⟩,
        ⟨⟨false,30⟩,⟨false,175⟩⟩, ⟨⟨true,85⟩,⟨false,59⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2292738533056⟩,⟨false,2293034827085⟩⟩, [
        ⟨⟨false,2287362630633⟩,⟨false,2287663074944⟩⟩,
        ⟨⟨true,69462331635⟩,⟨true,69349369664⟩⟩, ⟨⟨false,10717472460⟩,⟨false,10733409188⟩⟩,
        ⟨⟨true,558544867⟩,⟨true,556420243⟩⟩, ⟨⟨false,88568930⟩,⟨false,88855721⟩⟩,
        ⟨⟨true,5375037⟩,⟨true,5336686⟩⟩, ⟨⟨false,865407⟩,⟨false,870584⟩⟩,
        ⟨⟨true,56542⟩,⟨true,55736⟩⟩, ⟨⟨false,9106⟩,⟨false,9360⟩⟩, ⟨⟨true,718⟩,⟨true,522⟩⟩,
        ⟨⟨false,27⟩,⟨false,221⟩⟩, ⟨⟨true,101⟩,⟨false,91⟩⟩], [
        ⟨⟨false,2292738533056⟩,⟨false,2293034827085⟩⟩,
        ⟨⟨true,69741898194⟩,⟨true,69628626883⟩⟩, ⟨⟨false,10761902616⟩,⟨false,10777908720⟩⟩,
        ⟨⟨true,561236020⟩,⟨true,559099012⟩⟩, ⟨⟨false,89003152⟩,⟨false,89291806⟩⟩,
        ⟨⟨true,5403311⟩,⟨true,5364707⟩⟩, ⟨⟨false,870009⟩,⟨false,875230⟩⟩,
        ⟨⟨true,56856⟩,⟨true,56042⟩⟩, ⟨⟨false,9158⟩,⟨false,9409⟩⟩, ⟨⟨true,721⟩,⟨true,524⟩⟩,
        ⟨⟨false,28⟩,⟨false,221⟩⟩, ⟨⟨true,101⟩,⟨false,91⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
    ⟨true, ⟨⟨false,1924705510945⟩,⟨false,1925321329084⟩⟩, [
        ⟨⟨false,1916389990555⟩,⟨false,1917002385766⟩⟩,
        ⟨⟨true,175648367789⟩,⟨true,175475922534⟩⟩,
        ⟨⟨false,16578836975⟩,⟨false,16609836468⟩⟩, ⟨⟨true,1614270720⟩,⟨true,1609505830⟩⟩,
        ⟨⟨false,159893741⟩,⟨false,160572758⟩⟩, ⟨⟨true,16285348⟩,⟨true,16192536⟩⟩,
        ⟨⟨false,1666107⟩,⟨false,1678499⟩⟩, ⟨⟨true,175339⟩,⟨true,173685⟩⟩,
        ⟨⟨false,18289⟩,⟨false,18535⟩⟩, ⟨⟨true,1994⟩,⟨true,1925⟩⟩,
        ⟨⟨false,185⟩,⟨false,237⟩⟩, ⟨⟨true,51⟩,⟨true,2⟩⟩], [
        ⟨⟨false,1924705510945⟩,⟨false,1925321329084⟩⟩,
        ⟨⟨true,176456938845⟩,⟨true,176283306477⟩⟩,
        ⟨⟨false,16659054519⟩,⟨false,16690270972⟩⟩, ⟨⟨true,1622428766⟩,⟨true,1617630429⟩⟩,
        ⟨⟨false,160729804⟩,⟨false,161413609⟩⟩, ⟨⟨true,16373172⟩,⟨true,16279712⟩⟩,
        ⟨⟨false,1675294⟩,⟨false,1687775⟩⟩, ⟨⟨true,176327⟩,⟨true,174664⟩⟩,
        ⟨⟨false,18394⟩,⟨false,18641⟩⟩, ⟨⟨true,2004⟩,⟨true,1936⟩⟩,
        ⟨⟨false,187⟩,⟨false,238⟩⟩, ⟨⟨true,51⟩,⟨true,2⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,2801345103486⟩,⟨false,2802195791516⟩⟩, [
        ⟨⟨false,2792400173956⟩,⟨false,2793246443732⟩⟩,
        ⟨⟨true,205579329150⟩,⟨true,205341288009⟩⟩,
        ⟨⟨false,17834775514⟩,⟨false,17872114368⟩⟩, ⟨⟨true,1672602812⟩,⟨true,1667351134⟩⟩,
        ⟨⟨false,162696824⟩,⟨false,163411319⟩⟩, ⟨⟨true,16428214⟩,⟨true,16332856⟩⟩,
        ⟨⟨false,1673275⟩,⟨false,1685881⟩⟩, ⟨⟨true,175748⟩,⟨true,174041⟩⟩,
        ⟨⟨false,18290⟩,⟨false,18584⟩⟩, ⟨⟨true,2026⟩,⟨true,1909⟩⟩,
        ⟨⟨false,169⟩,⟨false,269⟩⟩, ⟨⟨true,83⟩,⟨false,14⟩⟩], [
        ⟨⟨false,2801345103486⟩,⟨false,2802195791516⟩⟩,
        ⟨⟨true,206417031277⟩,⟨true,206177664960⟩⟩,
        ⟨⟨false,17916398313⟩,⟨false,17953966258⟩⟩, ⟨⟨true,1680832171⟩,⟨true,1675546112⟩⟩,
        ⟨⟨false,163536494⟩,⟨false,164255844⟩⟩, ⟨⟨true,16516229⟩,⟨true,16420220⟩⟩,
        ⟨⟨false,1682474⟩,⟨false,1695167⟩⟩, ⟨⟨true,176737⟩,⟨true,175020⟩⟩,
        ⟨⟨false,18395⟩,⟨false,18690⟩⟩, ⟨⟨true,2036⟩,⟨true,1920⟩⟩,
        ⟨⟨false,171⟩,⟨false,270⟩⟩, ⟨⟨true,83⟩,⟨false,14⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,3156198018618⟩,⟨false,3157163394386⟩⟩, [
        ⟨⟨false,3147100858667⟩,⟨false,3148062008025⟩⟩,
        ⟨⟨true,197041620839⟩,⟨true,196780087835⟩⟩,
        ⟨⟨false,18138371243⟩,⟨false,18176772572⟩⟩, ⟨⟨true,1660025017⟩,⟨true,1654703511⟩⟩,
        ⟨⟨false,163262332⟩,⟨false,163981898⟩⟩, ⟨⟨true,16401485⟩,⟨true,16305739⟩⟩,
        ⟨⟨false,1674566⟩,⟨false,1687236⟩⟩, ⟨⟨true,175702⟩,⟨true,173947⟩⟩,
        ⟨⟨false,18275⟩,⟨false,18617⟩⟩, ⟨⟨true,2042⟩,⟨true,1877⟩⟩,
        ⟨⟨false,153⟩,⟨false,301⟩⟩, ⟨⟨true,99⟩,⟨false,46⟩⟩], [
        ⟨⟨false,3156198018618⟩,⟨false,3157163394386⟩⟩,
        ⟨⟨true,197873002406⟩,⟨true,197610165914⟩⟩,
        ⟨⟨false,18220278482⟩,⟨false,18258908395⟩⟩, ⟨⟨true,1668240950⟩,⟨true,1662884973⟩⟩,
        ⟨⟨false,164102658⟩,⟨false,164827088⟩⟩, ⟨⟨true,16489466⟩,⟨true,16393069⟩⟩,
        ⟨⟨false,1683767⟩,⟨false,1696523⟩⟩, ⟨⟨true,176691⟩,⟨true,174925⟩⟩,
        ⟨⟨false,18380⟩,⟨false,18723⟩⟩, ⟨⟨true,2052⟩,⟨true,1888⟩⟩,
        ⟨⟨false,155⟩,⟨false,302⟩⟩, ⟨⟨true,99⟩,⟨false,46⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,3283851614758⟩,⟨false,3284883686375⟩⟩, [
        ⟨⟨false,3274296860817⟩,⟨false,3275325137039⟩⟩,
        ⟨⟨true,186480799427⟩,⟨true,186211187988⟩⟩,
        ⟨⟨false,19050612067⟩,⟨false,19090231838⟩⟩, ⟨⟨true,1578158197⟩,⟨true,1572699862⟩⟩,
        ⟨⟨false,170869853⟩,⟨false,171606245⟩⟩, ⟨⟨true,15672517⟩,⟨true,15574393⟩⟩,
        ⟨⟨false,1746280⟩,⟨false,1759306⟩⟩, ⟨⟨true,168501⟩,⟨true,166670⟩⟩,
        ⟨⟨false,18993⟩,⟨false,19385⟩⟩, ⟨⟨true,1988⟩,⟨true,1775⟩⟩,
        ⟨⟨false,141⟩,⟨false,337⟩⟩, ⟨⟨true,115⟩,⟨false,78⟩⟩], [
        ⟨⟨false,3283851614758⟩,⟨false,3284883686375⟩⟩,
        ⟨⟨true,187271118626⟩,⟨true,187000210377⟩⟩,
        ⟨⟨false,19136336571⟩,⟨false,19176184333⟩⟩, ⟨⟨true,1586008126⟩,⟨true,1580515355⟩⟩,
        ⟨⟨false,171746197⟩,⟨false,172487498⟩⟩, ⟨⟨true,15756872⟩,⟨true,15658089⟩⟩,
        ⟨⟨false,1755853⟩,⟨false,1768967⟩⟩, ⟨⟨true,169451⟩,⟨true,167606⟩⟩,
        ⟨⟨false,19102⟩,⟨false,19494⟩⟩, ⟨⟨true,1998⟩,⟨true,1786⟩⟩,
        ⟨⟨false,143⟩,⟨false,338⟩⟩, ⟨⟨true,115⟩,⟨false,78⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
        (hz : (⟨⟨true,1030792151040⟩,⟨true,1022202216448⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 1 bands d0 d1 θ :=
    enclose (p := 1) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,1030792151040⟩,⟨true,1022202216448⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z4B0
