import Discharge.CalEarly.P1Z5D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z5B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P1Z5D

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

private def midA : Iv := ⟨⟨false,7098124792691⟩,⟨false,7099755931096⟩⟩
private def halfA : Iv := ⟨⟨false,3664059514892⟩,⟨false,3664079540394⟩⟩
private def midB : Iv := ⟨⟨false,14555782061532⟩,⟨false,14557472427920⟩⟩
private def halfB : Iv := ⟨⟨false,3793597753944⟩,⟨false,3793636956435⟩⟩
private def midDiff : Iv := ⟨⟨true,7457716496824⟩,⟨true,7457657268838⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3704057365984⟩,⟨true,3704026408698⟩⟩,
    ⟨⟨false,128638881497⟩,⟨false,128638928777⟩⟩, ⟨⟨false,427107723⟩,⟨false,427199882⟩⟩,
    ⟨⟨true,20341473⟩,⟨true,20340446⟩⟩, ⟨⟨true,476097⟩,⟨true,476005⟩⟩,
    ⟨⟨false,24041⟩,⟨false,24049⟩⟩, ⟨⟨false,520⟩,⟨false,524⟩⟩, ⟨⟨true,16⟩,⟨true,14⟩⟩,
    ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3704024307203⟩,⟨false,3704059481318⟩⟩,
    ⟨⟨false,129377613164⟩,⟨false,129377968190⟩⟩, ⟨⟨false,812284806⟩,⟨false,812364580⟩⟩,
    ⟨⟨true,15783500⟩,⟨true,15782654⟩⟩, ⟨⟨true,769432⟩,⟨true,769374⟩⟩,
    ⟨⟨false,15101⟩,⟨false,15107⟩⟩, ⟨⟨false,808⟩,⟨false,812⟩⟩, ⟨⟨true,10⟩,⟨true,8⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,923530885536⟩,⟨false,923686444962⟩⟩, [
        ⟨⟨false,919755363199⟩,⟨false,919914376321⟩⟩,
        ⟨⟨true,81833710802⟩,⟨true,81786752296⟩⟩, ⟨⟨false,7525469265⟩,⟨false,7534855627⟩⟩,
        ⟨⟨true,715277282⟩,⟨true,713755381⟩⟩, ⟨⟨false,69486582⟩,⟨false,69709917⟩⟩,
        ⟨⟨true,6946354⟩,⟨true,6915287⟩⟩, ⟨⟨false,700919⟩,⟨false,705129⟩⟩,
        ⟨⟨true,72698⟩,⟨true,72117⟩⟩, ⟨⟨false,7501⟩,⟨false,7605⟩⟩, ⟨⟨true,820⟩,⟨true,771⟩⟩,
        ⟨⟨false,62⟩,⟨false,111⟩⟩, ⟨⟨true,37⟩,⟨false,11⟩⟩], [
        ⟨⟨false,923530885536⟩,⟨false,923686444962⟩⟩,
        ⟨⟨true,82191989464⟩,⟨true,82144725589⟩⟩, ⟨⟨false,7560323434⟩,⟨false,7569775767⟩⟩,
        ⟨⟨true,718757150⟩,⟨true,717224467⟩⟩, ⟨⟨false,69838253⟩,⟨false,70063165⟩⟩,
        ⟨⟨true,6982767⟩,⟨true,6951480⟩⟩, ⟨⟨false,704692⟩,⟨false,708931⟩⟩,
        ⟨⟨true,73099⟩,⟨true,72517⟩⟩, ⟨⟨false,7543⟩,⟨false,7649⟩⟩, ⟨⟨true,826⟩,⟨true,775⟩⟩,
        ⟨⟨false,63⟩,⟨false,111⟩⟩, ⟨⟨true,37⟩,⟨false,11⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1596648332112⟩,⟨false,1596847142073⟩⟩, [
        ⟨⟨false,1592447125940⟩,⟨false,1592649400655⟩⟩,
        ⟨⟨true,102967898017⟩,⟨true,102890782514⟩⟩, ⟨⟨false,8374683964⟩,⟨false,8387449851⟩⟩,
        ⟨⟨true,753505582⟩,⟨true,751721072⟩⟩, ⟨⟨false,71284991⟩,⟨false,71527562⟩⟩,
        ⟨⟨true,7036107⟩,⟨true,7003644⟩⟩, ⟨⟨false,705355⟩,⟨false,709698⟩⟩,
        ⟨⟨true,72958⟩,⟨true,72328⟩⟩, ⟨⟨false,7494⟩,⟨false,7646⟩⟩, ⟨⟨true,852⟩,⟨true,755⟩⟩,
        ⟨⟨false,46⟩,⟨false,143⟩⟩, ⟨⟨true,69⟩,⟨false,27⟩⟩], [
        ⟨⟨false,1596648332112⟩,⟨false,1596847142073⟩⟩,
        ⟨⟨true,103345272503⟩,⟨true,103267779232⟩⟩, ⟨⟨false,8410439437⟩,⟨false,8423277844⟩⟩,
        ⟨⟨true,757030262⟩,⟨true,755234457⟩⟩, ⟨⟨false,71638895⟩,⟨false,71883085⟩⟩,
        ⟨⟨true,7072636⟩,⟨true,7039949⟩⟩, ⟨⟨false,709133⟩,⟨false,713507⟩⟩,
        ⟨⟨true,73359⟩,⟨true,72728⟩⟩, ⟨⟨false,7536⟩,⟨false,7690⟩⟩, ⟨⟨true,858⟩,⟨true,759⟩⟩,
        ⟨⟨false,47⟩,⟨false,143⟩⟩, ⟨⟨true,69⟩,⟨false,27⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2036101795090⟩,⟨false,2036339318429⟩⟩, [
        ⟨⟨false,2031683601357⟩,⟨false,2031924651773⟩⟩,
        ⟨⟨true,91309624114⟩,⟨true,91211567639⟩⟩, ⟨⟨false,8807730849⟩,⟨false,8821806348⟩⟩,
        ⟨⟨true,735107172⟩,⟨true,733220240⟩⟩, ⟨⟨false,72125483⟩,⟨false,72375608⟩⟩,
        ⟨⟨true,6995955⟩,⟨true,6962922⟩⟩, ⟨⟨false,707316⟩,⟨false,711734⟩⟩,
        ⟨⟨true,72878⟩,⟨true,72200⟩⟩, ⟨⟨false,7481⟩,⟨false,7681⟩⟩, ⟨⟨true,868⟩,⟨true,723⟩⟩,
        ⟨⟨false,30⟩,⟨false,175⟩⟩, ⟨⟨true,85⟩,⟨false,59⟩⟩], [
        ⟨⟨false,2036101795090⟩,⟨false,2036339318429⟩⟩,
        ⟨⟨true,91677751049⟩,⟨true,91579352189⟩⟩, ⟨⟨false,8843907713⟩,⟨false,8858057717⟩⟩,
        ⟨⟨true,738611704⟩,⟨true,736713315⟩⟩, ⟨⟨false,72480378⟩,⟨false,72732140⟩⟩,
        ⟨⟨true,7032433⟩,⟨true,6999178⟩⟩, ⟨⟨false,711097⟩,⟨false,715546⟩⟩,
        ⟨⟨true,73279⟩,⟨true,72600⟩⟩, ⟨⟨false,7523⟩,⟨false,7725⟩⟩, ⟨⟨true,874⟩,⟨true,727⟩⟩,
        ⟨⟨false,31⟩,⟨false,175⟩⟩, ⟨⟨true,85⟩,⟨false,59⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2293092745333⟩,⟨false,2293389152438⟩⟩, [
        ⟨⟨false,2287713453873⟩,⟨false,2288014007741⟩⟩,
        ⟨⟨true,69582003828⟩,⟨true,69468995253⟩⟩, ⟨⟨false,10724226563⟩,⟨false,10740173044⟩⟩,
        ⟨⟨true,559906648⟩,⟨true,557780254⟩⟩, ⟨⟨false,88658999⟩,⟨false,88946085⟩⟩,
        ⟨⟨true,5391985⟩,⟨true,5353590⟩⟩, ⟨⟨false,866595⟩,⟨false,871783⟩⟩,
        ⟨⟨true,56763⟩,⟨true,55954⟩⟩, ⟨⟨false,9122⟩,⟨false,9375⟩⟩, ⟨⟨true,719⟩,⟨true,526⟩⟩,
        ⟨⟨false,27⟩,⟨false,221⟩⟩, ⟨⟨true,101⟩,⟨false,91⟩⟩], [
        ⟨⟨false,2293092745333⟩,⟨false,2293389152438⟩⟩,
        ⟨⟨true,69862253254⟩,⟨true,69748934744⟩⟩, ⟨⟨false,10768701920⟩,⟨false,10784717894⟩⟩,
        ⟨⟨true,562606294⟩,⟨true,560467513⟩⟩, ⟨⟨false,89093825⟩,⟨false,89382766⟩⟩,
        ⟨⟨true,5420365⟩,⟨true,5381716⟩⟩, ⟨⟨false,871211⟩,⟨false,876433⟩⟩,
        ⟨⟨true,57077⟩,⟨true,56268⟩⟩, ⟨⟨false,9173⟩,⟨false,9428⟩⟩, ⟨⟨true,725⟩,⟨true,529⟩⟩,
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
    ⟨true, ⟨⟨false,1925724614718⟩,⟨false,1926341076781⟩⟩, [
        ⟨⟨false,1917409261238⟩,⟨false,1918022283187⟩⟩,
        ⟨⟨true,175691999117⟩,⟨true,175519568192⟩⟩,
        ⟨⟨false,16578546770⟩,⟨false,16609534991⟩⟩, ⟨⟨true,1613831216⟩,⟨true,1609068976⟩⟩,
        ⟨⟨false,159811076⟩,⟨false,160489599⟩⟩, ⟨⟨true,16273000⟩,⟨true,16180276⟩⟩,
        ⟨⟨false,1664448⟩,⟨false,1676829⟩⟩, ⟨⟨true,175124⟩,⟨true,173472⟩⟩,
        ⟨⟨false,18263⟩,⟨false,18509⟩⟩, ⟨⟨true,1988⟩,⟨true,1922⟩⟩,
        ⟨⟨false,185⟩,⟨false,236⟩⟩, ⟨⟨true,51⟩,⟨true,2⟩⟩], [
        ⟨⟨false,1925724614718⟩,⟨false,1926341076781⟩⟩,
        ⟨⟨true,176500350094⟩,⟨true,176326730954⟩⟩,
        ⟨⟨false,16658722643⟩,⟨false,16689927838⟩⟩, ⟨⟨true,1621983078⟩,⟨true,1617187400⟩⟩,
        ⟨⟨false,160646310⟩,⟨false,161329611⟩⟩, ⟨⟨true,16360722⟩,⟨true,16267344⟩⟩,
        ⟨⟨false,1673623⟩,⟨false,1686092⟩⟩, ⟨⟨true,176110⟩,⟨true,174449⟩⟩,
        ⟨⟨false,18369⟩,⟨false,18611⟩⟩, ⟨⟨true,2000⟩,⟨true,1931⟩⟩,
        ⟨⟨false,186⟩,⟨false,238⟩⟩, ⟨⟨true,51⟩,⟨true,2⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,2802535247039⟩,⟨false,2803386796309⟩⟩, [
        ⟨⟨false,2793591146031⟩,⟨false,2794438257155⟩⟩,
        ⟨⟨true,205605910037⟩,⟨true,205367923817⟩⟩,
        ⟨⟨false,17833168896⟩,⟨false,17870491004⟩⟩, ⟨⟨true,1672074887⟩,⟨true,1666826472⟩⟩,
        ⟨⟨false,162608591⟩,⟨false,163322531⟩⟩, ⟨⟨true,16415514⟩,⟨true,16320255⟩⟩,
        ⟨⟨false,1671597⟩,⟨false,1684189⟩⟩, ⟨⟨true,175533⟩,⟨true,173826⟩⟩,
        ⟨⟨false,18264⟩,⟨false,18558⟩⟩, ⟨⟨true,2020⟩,⟨true,1906⟩⟩,
        ⟨⟨false,169⟩,⟨false,268⟩⟩, ⟨⟨true,83⟩,⟨false,14⟩⟩], [
        ⟨⟨false,2802535247039⟩,⟨false,2803386796309⟩⟩,
        ⟨⟨true,206443347964⟩,⟨true,206204035505⟩⟩,
        ⟨⟨false,17914747228⟩,⟨false,17952298421⟩⟩, ⟨⟨true,1680297888⟩,⟨true,1675015097⟩⟩,
        ⟨⟨false,163447416⟩,⟨false,164166206⟩⟩, ⟨⟨true,16503430⟩,⟨true,16407508⟩⟩,
        ⟨⟨false,1680782⟩,⟨false,1693462⟩⟩, ⟨⟨true,176519⟩,⟨true,174804⟩⟩,
        ⟨⟨false,18370⟩,⟨false,18660⟩⟩, ⟨⟨true,2032⟩,⟨true,1915⟩⟩,
        ⟨⟨false,170⟩,⟨false,270⟩⟩, ⟨⟨true,83⟩,⟨false,14⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,3157336264677⟩,⟨false,3158302563479⟩⟩, [
        ⟨⟨false,3148239729314⟩,⟨false,3149201781835⟩⟩,
        ⟨⟨true,197060035785⟩,⟨true,196798586103⟩⟩,
        ⟨⟨false,18137172679⟩,⟨false,18175556226⟩⟩, ⟨⟨true,1659474649⟩,⟨true,1654156411⟩⟩,
        ⟨⟨false,163175371⟩,⟨false,163894378⟩⟩, ⟨⟨true,16388713⟩,⟨true,16293066⟩⟩,
        ⟨⟨false,1672893⟩,⟨false,1685547⟩⟩, ⟨⟨true,175487⟩,⟨true,173731⟩⟩,
        ⟨⟨false,18249⟩,⟨false,18591⟩⟩, ⟨⟨true,2036⟩,⟨true,1874⟩⟩,
        ⟨⟨false,153⟩,⟨false,300⟩⟩, ⟨⟨true,99⟩,⟨false,46⟩⟩], [
        ⟨⟨false,3157336264677⟩,⟨false,3158302563479⟩⟩,
        ⟨⟨true,197891141921⟩,⟨true,197628387689⟩⟩,
        ⟨⟨false,18219036086⟩,⟨false,18257648212⟩⟩, ⟨⟨true,1667684189⟩,⟨true,1662331486⟩⟩,
        ⟨⟨false,164014852⟩,⟨false,164738723⟩⟩, ⟨⟨true,16476595⟩,⟨true,16380284⟩⟩,
        ⟨⟨false,1682080⟩,⟨false,1694823⟩⟩, ⟨⟨true,176472⟩,⟨true,174709⟩⟩,
        ⟨⟨false,18355⟩,⟨false,18693⟩⟩, ⟨⟨true,2048⟩,⟨true,1883⟩⟩,
        ⟨⟨false,154⟩,⟨false,302⟩⟩, ⟨⟨true,99⟩,⟨false,46⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,3284926723706⟩,⟨false,3285959717966⟩⟩, [
        ⟨⟨false,3275372534494⟩,⟨false,3276401712648⟩⟩,
        ⟨⟨true,186501004399⟩,⟨true,186231490697⟩⟩,
        ⟨⟨false,19049533598⟩,⟨false,19089133953⟩⟩, ⟨⟨true,1577574190⟩,⟨true,1572119292⟩⟩,
        ⟨⟨false,170788016⟩,⟨false,171523831⟩⟩, ⟨⟨true,15659069⟩,⟨true,15561047⟩⟩,
        ⟨⟨false,1744691⟩,⟨false,1757698⟩⟩, ⟨⟨true,168275⟩,⟨true,166443⟩⟩,
        ⟨⟨false,18969⟩,⟨false,19360⟩⟩, ⟨⟨true,1982⟩,⟨true,1772⟩⟩,
        ⟨⟨false,141⟩,⟨false,336⟩⟩, ⟨⟨true,115⟩,⟨false,78⟩⟩], [
        ⟨⟨false,3284926723706⟩,⟨false,3285959717966⟩⟩,
        ⟨⟨true,187291031328⟩,⟨true,187020219706⟩⟩,
        ⟨⟨false,19135216836⟩,⟨false,19175045180⟩⟩, ⟨⟨true,1585417388⟩,⟨true,1579928057⟩⟩,
        ⟨⟨false,171663556⟩,⟨false,172404280⟩⟩, ⟨⟨true,15743323⟩,⟨true,15644624⟩⟩,
        ⟨⟨false,1754250⟩,⟨false,1767352⟩⟩, ⟨⟨true,169224⟩,⟨true,167382⟩⟩,
        ⟨⟨false,19077⟩,⟨false,19464⟩⟩, ⟨⟨true,1994⟩,⟨true,1781⟩⟩,
        ⟨⟨false,142⟩,⟨false,338⟩⟩, ⟨⟨true,115⟩,⟨false,78⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
        (hz : (⟨⟨true,1005022347264⟩,⟨true,996432412672⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 1 bands d0 d1 θ :=
    enclose (p := 1) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,1005022347264⟩,⟨true,996432412672⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z5B1
