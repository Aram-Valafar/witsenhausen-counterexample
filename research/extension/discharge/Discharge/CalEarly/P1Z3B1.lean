import Discharge.CalEarly.P1Z3D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z3B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P1Z3D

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

private def midA : Iv := ⟨⟨false,7091608359914⟩,⟨false,7093239532959⟩⟩
private def halfA : Iv := ⟨⟨false,3663983506639⟩,⟨false,3664003549606⟩⟩
private def midB : Iv := ⟨⟨false,14549036622924⟩,⟨false,14550727057729⟩⟩
private def halfB : Iv := ⟨⟨false,3793444756366⟩,⟨false,3793483975169⟩⟩
private def midDiff : Iv := ⟨⟨true,7457487524772⟩,⟨true,7457428263007⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3703933538964⟩,⟨true,3703902598476⟩⟩,
    ⟨⟨false,128638725974⟩,⟨false,128638773406⟩⟩, ⟨⟨false,426739091⟩,⟨false,426831265⟩⟩,
    ⟨⟨true,20345460⟩,⟨true,20344434⟩⟩, ⟨⟨true,475750⟩,⟨true,475657⟩⟩,
    ⟨⟨false,24050⟩,⟨false,24058⟩⟩, ⟨⟨false,520⟩,⟨false,524⟩⟩, ⟨⟨true,16⟩,⟨true,14⟩⟩,
    ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3703900424768⟩,⟨false,3703935726509⟩⟩,
    ⟨⟨false,129376280396⟩,⟨false,129376635798⟩⟩, ⟨⟨false,811965723⟩,⟨false,812045505⟩⟩,
    ⟨⟨true,15786854⟩,⟨true,15786007⟩⟩, ⟨⟨true,769225⟩,⟨true,769168⟩⟩,
    ⟨⟨false,15107⟩,⟨false,15113⟩⟩, ⟨⟨false,808⟩,⟨false,812⟩⟩, ⟨⟨true,10⟩,⟨true,8⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,922968456181⟩,⟨false,923123977865⟩⟩, [
        ⟨⟨false,919195389862⟩,⟨false,919354360423⟩⟩,
        ⟨⟨true,81782089368⟩,⟨true,81735192840⟩⟩, ⟨⟨false,7520579599⟩,⟨false,7529954613⟩⟩,
        ⟨⟨true,714799893⟩,⟨true,713279709⟩⟩, ⟨⟨false,69439301⟩,⟨false,69662395⟩⟩,
        ⟨⟨true,6941536⟩,⟨true,6910502⟩⟩, ⟨⟨false,700428⟩,⟨false,704635⟩⟩,
        ⟨⟨true,72645⟩,⟨true,72064⟩⟩, ⟨⟨false,7495⟩,⟨false,7600⟩⟩, ⟨⟨true,819⟩,⟨true,770⟩⟩,
        ⟨⟨false,62⟩,⟨false,111⟩⟩, ⟨⟨true,37⟩,⟨false,11⟩⟩], [
        ⟨⟨false,922968456181⟩,⟨false,923123977865⟩⟩,
        ⟨⟨true,82140129010⟩,⟨true,82092927425⟩⟩, ⟨⟨false,7555410033⟩,⟨false,7564850955⟩⟩,
        ⟨⟨true,718277347⟩,⟨true,716746392⟩⟩, ⟨⟨false,69790718⟩,⟨false,70015400⟩⟩,
        ⟨⟨true,6977923⟩,⟨true,6946670⟩⟩, ⟨⟨false,704197⟩,⟨false,708432⟩⟩,
        ⟨⟨true,73045⟩,⟨true,72463⟩⟩, ⟨⟨false,7538⟩,⟨false,7640⟩⟩, ⟨⟨true,825⟩,⟨true,775⟩⟩,
        ⟨⟨false,63⟩,⟨false,111⟩⟩, ⟨⟨true,37⟩,⟨false,11⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1595942160698⟩,⟨false,1596140872615⟩⟩, [
        ⟨⟨false,1591743543045⟩,⟨false,1591945722819⟩⟩,
        ⟨⟨true,102910245877⟩,⟨true,102833221546⟩⟩, ⟨⟨false,8369522684⟩,⟨false,8382274943⟩⟩,
        ⟨⟨true,753015022⟩,⟨true,751232395⟩⟩, ⟨⟨false,71237066⟩,⟨false,71479386⟩⟩,
        ⟨⟨true,7031255⟩,⟨true,6998825⟩⟩, ⟨⟨false,704861⟩,⟨false,709204⟩⟩,
        ⟨⟨true,72905⟩,⟨true,72275⟩⟩, ⟨⟨false,7488⟩,⟨false,7641⟩⟩, ⟨⟨true,851⟩,⟨true,754⟩⟩,
        ⟨⟨false,46⟩,⟨false,143⟩⟩, ⟨⟨true,69⟩,⟨false,27⟩⟩], [
        ⟨⟨false,1595942160698⟩,⟨false,1596140872615⟩⟩,
        ⟨⟨true,103287374772⟩,⟨true,103209973032⟩⟩, ⟨⟨false,8405254093⟩,⟨false,8418078814⟩⟩,
        ⟨⟨true,756537271⟩,⟨true,754743360⟩⟩, ⟨⟨false,71590715⟩,⟨false,71834659⟩⟩,
        ⟨⟨true,7067760⟩,⟨true,7035107⟩⟩, ⟨⟨false,708636⟩,⟨false,713006⟩⟩,
        ⟨⟨true,73305⟩,⟨true,72674⟩⟩, ⟨⟨false,7531⟩,⟨false,7681⟩⟩, ⟨⟨true,857⟩,⟨true,759⟩⟩,
        ⟨⟨false,47⟩,⟨false,143⟩⟩, ⟨⟨true,69⟩,⟨false,27⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2035477606460⟩,⟨false,2035714984258⟩⟩, [
        ⟨⟨false,2031061934367⟩,⟨false,2031302842041⟩⟩,
        ⟨⟨true,91248820472⟩,⟨true,91150863478⟩⟩, ⟨⟨false,8802703487⟩,⟨false,8816765508⟩⟩,
        ⟨⟨true,734610474⟩,⟨true,732725406⟩⟩, ⟨⟨false,72077853⟩,⟨false,72327727⟩⟩,
        ⟨⟨true,6991087⟩,⟨true,6958090⟩⟩, ⟨⟨false,706823⟩,⟨false,711242⟩⟩,
        ⟨⟨true,72825⟩,⟨true,72147⟩⟩, ⟨⟨false,7475⟩,⟨false,7676⟩⟩, ⟨⟨true,867⟩,⟨true,722⟩⟩,
        ⟨⟨false,30⟩,⟨false,175⟩⟩, ⟨⟨true,85⟩,⟨false,59⟩⟩], [
        ⟨⟨false,2035477606460⟩,⟨false,2035714984258⟩⟩,
        ⟨⟨true,91616698730⟩,⟨true,91518399720⟩⟩, ⟨⟨false,8838856436⟩,⟨false,8852992903⟩⟩,
        ⟨⟨true,738112566⟩,⟨true,736216053⟩⟩, ⟨⟨false,72432492⟩,⟨false,72684012⟩⟩,
        ⟨⟨true,7027543⟩,⟨true,6994321⟩⟩, ⟨⟨false,710601⟩,⟨false,715047⟩⟩,
        ⟨⟨true,73225⟩,⟨true,72546⟩⟩, ⟨⟨false,7518⟩,⟨false,7716⟩⟩, ⟨⟨true,873⟩,⟨true,727⟩⟩,
        ⟨⟨false,31⟩,⟨false,175⟩⟩, ⟨⟨true,85⟩,⟨false,59⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2292620529921⟩,⟨false,2292916786300⟩⟩, [
        ⟨⟨false,2287243151760⟩,⟨false,2287543557532⟩⟩,
        ⟨⟨true,69507881335⟩,⟨true,69394968113⟩⟩, ⟨⟨false,10720413257⟩,⟨false,10736346318⟩⟩,
        ⟨⟨true,559295808⟩,⟨true,557171199⟩⟩, ⟨⟨false,88622398⟩,⟨false,88909245⟩⟩,
        ⟨⟨true,5386028⟩,⟨true,5347667⟩⟩, ⟨⟨false,866213⟩,⟨false,871400⟩⟩,
        ⟨⟨true,56698⟩,⟨true,55889⟩⟩, ⟨⟨false,9117⟩,⟨false,9371⟩⟩, ⟨⟨true,718⟩,⟨true,525⟩⟩,
        ⟨⟨false,27⟩,⟨false,221⟩⟩, ⟨⟨true,101⟩,⟨false,91⟩⟩], [
        ⟨⟨false,2292620529921⟩,⟨false,2292916786300⟩⟩,
        ⟨⟨true,69787824844⟩,⟨true,69674602081⟩⟩, ⟨⟨false,10764870235⟩,⟨false,10780872733⟩⟩,
        ⟨⟨true,561992476⟩,⟨true,559855473⟩⟩, ⟨⟨false,89057021⟩,⟨false,89345742⟩⟩,
        ⟨⟨true,5414384⟩,⟨true,5375760⟩⟩, ⟨⟨false,870825⟩,⟨false,876046⟩⟩,
        ⟨⟨true,57009⟩,⟨true,56200⟩⟩, ⟨⟨false,9169⟩,⟨false,9419⟩⟩, ⟨⟨true,723⟩,⟨true,528⟩⟩,
        ⟨⟨false,29⟩,⟨false,221⟩⟩, ⟨⟨true,101⟩,⟨false,91⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
    ⟨true, ⟨⟨false,1924365957119⟩,⟨false,1924981560890⟩⟩, [
        ⟨⟨false,1916056966346⟩,⟨false,1916669157319⟩⟩,
        ⟨⟨true,175562528294⟩,⟨true,175390068094⟩⟩,
        ⟨⟨false,16565822623⟩,⟨false,16596818992⟩⟩, ⟨⟨true,1612554154⟩,⟨true,1607791013⟩⟩,
        ⟨⟨false,159680332⟩,⟨false,160358918⟩⟩, ⟨⟨true,16259417⟩,⟨true,16166693⟩⟩,
        ⟨⟨false,1663022⟩,⟨false,1675397⟩⟩, ⟨⟨true,174969⟩,⟨true,173322⟩⟩,
        ⟨⟨false,18244⟩,⟨false,18490⟩⟩, ⟨⟨true,1988⟩,⟨true,1920⟩⟩,
        ⟨⟨false,185⟩,⟨false,235⟩⟩, ⟨⟨true,51⟩,⟨true,2⟩⟩], [
        ⟨⟨false,1924365957119⟩,⟨false,1924981560890⟩⟩,
        ⟨⟨true,176370237604⟩,⟨true,176196591615⟩⟩,
        ⟨⟨false,16645933083⟩,⟨false,16677146183⟩⟩, ⟨⟨true,1620699195⟩,⟨true,1615902640⟩⟩,
        ⟨⟨false,160514852⟩,⟨false,161198208⟩⟩, ⟨⟨true,16347061⟩,⟨true,16253684⟩⟩,
        ⟨⟨false,1672189⟩,⟨false,1684653⟩⟩, ⟨⟨true,175956⟩,⟨true,174297⟩⟩,
        ⟨⟨false,18350⟩,⟨false,18598⟩⟩, ⟨⟨true,1999⟩,⟨true,1930⟩⟩,
        ⟨⟨false,186⟩,⟨false,237⟩⟩, ⟨⟨true,51⟩,⟨true,2⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,2800948549661⟩,⟨false,2801798950997⟩⟩, [
        ⟨⟨false,2792011050502⟩,⟨false,2792857045352⟩⟩,
        ⟨⟨true,205466340973⟩,⟨true,205228265253⟩⟩,
        ⟨⟨false,17819960757⟩,⟨false,17857294417⟩⟩, ⟨⟨true,1670773825⟩,⟨true,1665524346⟩⟩,
        ⟨⟨false,162476601⟩,⟨false,163190612⟩⟩, ⟨⟨true,16401865⟩,⟨true,16306607⟩⟩,
        ⟨⟨false,1670168⟩,⟨false,1682755⟩⟩, ⟨⟨true,175378⟩,⟨true,173676⟩⟩,
        ⟨⟨false,18245⟩,⟨false,18539⟩⟩, ⟨⟨true,2020⟩,⟨true,1904⟩⟩,
        ⟨⟨false,169⟩,⟨false,267⟩⟩, ⟨⟨true,83⟩,⟨false,14⟩⟩], [
        ⟨⟨false,2800948549661⟩,⟨false,2801798950997⟩⟩,
        ⟨⟨true,206303125107⟩,⟨true,206063725728⟩⟩,
        ⟨⟨false,17901473062⟩,⟨false,17939035555⟩⟩, ⟨⟨true,1678989975⟩,⟨true,1673706140⟩⟩,
        ⟨⟨false,163314712⟩,⟨false,164033566⟩⟩, ⟨⟨true,16489701⟩,⟨true,16393786⟩⟩,
        ⟨⟨false,1679345⟩,⟨false,1692019⟩⟩, ⟨⟨true,176365⟩,⟨true,174651⟩⟩,
        ⟨⟨false,18351⟩,⟨false,18647⟩⟩, ⟨⟨true,2031⟩,⟨true,1914⟩⟩,
        ⟨⟨false,170⟩,⟨false,269⟩⟩, ⟨⟨true,83⟩,⟨false,14⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,3155818765118⟩,⟨false,3156783833588⟩⟩, [
        ⟨⟨false,3146728781960⟩,⟨false,3147689636753⟩⟩,
        ⟨⟨true,196918052723⟩,⟨true,196656472433⟩⟩,
        ⟨⟨false,18124061737⟩,⟨false,18162459009⟩⟩, ⟨⟨true,1658169320⟩,⟨true,1652849887⟩⟩,
        ⟨⟨false,163043578⟩,⟨false,163762665⟩⟩, ⟨⟨true,16375055⟩,⟨true,16279406⟩⟩,
        ⟨⟨false,1671465⟩,⟨false,1684114⟩⟩, ⟨⟨true,175332⟩,⟨true,173581⟩⟩,
        ⟨⟨false,18230⟩,⟨false,18572⟩⟩, ⟨⟨true,2036⟩,⟨true,1872⟩⟩,
        ⟨⟨false,153⟩,⟨false,299⟩⟩, ⟨⟨true,99⟩,⟨false,46⟩⟩], [
        ⟨⟨false,3155818765118⟩,⟨false,3156783833588⟩⟩,
        ⟨⟨true,197748502886⟩,⟨true,197485620652⟩⟩,
        ⟨⟨false,18205859216⟩,⟨false,18244484819⟩⟩, ⟨⟨true,1666372006⟩,⟨true,1661018128⟩⟩,
        ⟨⟨false,163882344⟩,⟨false,164606289⟩⟩, ⟨⟨true,16462857⟩,⟨true,16366551⟩⟩,
        ⟨⟨false,1680643⟩,⟨false,1693380⟩⟩, ⟨⟨true,176318⟩,⟨true,174556⟩⟩,
        ⟨⟨false,18336⟩,⟨false,18680⟩⟩, ⟨⟨true,2047⟩,⟨true,1882⟩⟩,
        ⟨⟨false,154⟩,⟨false,301⟩⟩, ⟨⟨true,99⟩,⟨false,46⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,3283493412598⟩,⟨false,3284525177045⟩⟩, [
        ⟨⟨false,3273945458619⟩,⟨false,3274973441024⟩⟩,
        ⟨⟨true,186351893935⟩,⟨true,186082228908⟩⟩,
        ⟨⟨false,19037052198⟩,⟨false,19076669423⟩⟩, ⟨⟨true,1576211262⟩,⟨true,1570754774⟩⟩,
        ⟨⟨false,170661658⟩,⟨false,171397602⟩⟩, ⟨⟨true,15644883⟩,⟨true,15546856⟩⟩,
        ⟨⟨false,1743318⟩,⟨false,1756319⟩⟩, ⟨⟨true,168116⟩,⟨true,166288⟩⟩,
        ⟨⟨false,18950⟩,⟨false,19341⟩⟩, ⟨⟨true,1982⟩,⟨true,1770⟩⟩,
        ⟨⟨false,141⟩,⟨false,335⟩⟩, ⟨⟨true,115⟩,⟨false,78⟩⟩], [
        ⟨⟨false,3283493412598⟩,⟨false,3284525177045⟩⟩,
        ⟨⟨true,187141235898⟩,⟨true,186870275614⟩⟩,
        ⟨⟨false,19122672248⟩,⟨false,19162517208⟩⟩, ⟨⟨true,1584047340⟩,⟨true,1578556445⟩⟩,
        ⟨⟨false,171536507⟩,⟨false,172277356⟩⟩, ⟨⟨true,15729054⟩,⟨true,15630357⟩⟩,
        ⟨⟨false,1752865⟩,⟨false,1765962⟩⟩, ⟨⟨true,169064⟩,⟨true,167223⟩⟩,
        ⟨⟨false,19059⟩,⟨false,19453⟩⟩, ⟨⟨true,1993⟩,⟨true,1780⟩⟩,
        ⟨⟨false,142⟩,⟨false,337⟩⟩, ⟨⟨true,115⟩,⟨false,78⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
        (hz : (⟨⟨true,1039382085632⟩,⟨true,1030792151040⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 1 bands d0 d1 θ :=
    enclose (p := 1) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,1039382085632⟩,⟨true,1030792151040⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z3B1
