import Discharge.CalEarly.P1Z0D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z0B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P1Z0D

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

private def midA : Iv := ⟨⟨false,7080204935929⟩,⟨false,7081836169592⟩⟩
private def halfA : Iv := ⟨⟨false,3663850660281⟩,⟨false,3663870733814⟩⟩
private def midB : Iv := ⟨⟨false,14537232763814⟩,⟨false,14538923318355⟩⟩
private def halfB : Iv := ⟨⟨false,3793177167598⟩,⟨false,3793216414955⟩⟩
private def midDiff : Iv := ⟨⟨true,7457087148765⟩,⟨true,7457027827882⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3703717011251⟩,⟨true,3703686086319⟩⟩,
    ⟨⟨false,128638455116⟩,⟨false,128638502812⟩⟩, ⟨⟨false,426093869⟩,⟨false,426186065⟩⟩,
    ⟨⟨true,20352434⟩,⟨true,20351406⟩⟩, ⟨⟨true,475142⟩,⟨true,475049⟩⟩,
    ⟨⟨false,24065⟩,⟨false,24073⟩⟩, ⟨⟨false,520⟩,⟨false,524⟩⟩, ⟨⟨true,16⟩,⟨true,14⟩⟩,
    ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3703683800075⟩,⟨false,3703719311336⟩⟩,
    ⟨⟨false,129373951597⟩,⟨false,129374307658⟩⟩, ⟨⟨false,811407260⟩,⟨false,811487054⟩⟩,
    ⟨⟨true,15792729⟩,⟨true,15791880⟩⟩, ⟨⟨true,768864⟩,⟨true,768806⟩⟩,
    ⟨⟨false,15116⟩,⟨false,15122⟩⟩, ⟨⟨false,808⟩,⟨false,812⟩⟩, ⟨⟨true,10⟩,⟨true,8⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,921985157571⟩,⟨false,922140612991⟩⟩, [
        ⟨⟨false,918218680681⟩,⟨false,918377576944⟩⟩,
        ⟨⟨true,81666236744⟩,⟨true,81619440370⟩⟩, ⟨⟨false,7507459780⟩,⟨false,7516814427⟩⟩,
        ⟨⟨true,713333168⟩,⟨true,711816482⟩⟩, ⟨⟨false,69276725⟩,⟨false,69499270⟩⟩,
        ⟨⟨true,6923361⟩,⟨true,6892408⟩⟩, ⟨⟨false,698407⟩,⟨false,702600⟩⟩,
        ⟨⟨true,72416⟩,⟨true,71839⟩⟩, ⟨⟨false,7469⟩,⟨false,7574⟩⟩, ⟨⟨true,818⟩,⟨true,768⟩⟩,
        ⟨⟨false,62⟩,⟨false,110⟩⟩, ⟨⟨true,37⟩,⟨false,11⟩⟩], [
        ⟨⟨false,921985157571⟩,⟨false,922140612991⟩⟩,
        ⟨⟨true,82023541261⟩,⟨true,81976440555⟩⟩, ⟨⟨false,7542208616⟩,⟨false,7551629011⟩⟩,
        ⟨⟨true,716801514⟩,⟨true,715274083⟩⟩, ⟨⟨false,69627133⟩,⟨false,69851249⟩⟩,
        ⟨⟨true,6959633⟩,⟨true,6928460⟩⟩, ⟨⟨false,702160⟩,⟨false,706388⟩⟩,
        ⟨⟨true,72817⟩,⟨true,72237⟩⟩, ⟨⟨false,7511⟩,⟨false,7618⟩⟩, ⟨⟨true,823⟩,⟨true,771⟩⟩,
        ⟨⟨false,62⟩,⟨false,111⟩⟩, ⟨⟨true,37⟩,⟨false,11⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1594707435741⟩,⟨false,1594905976006⟩⟩, [
        ⟨⟨false,1590516232380⟩,⟨false,1590718246263⟩⟩,
        ⟨⟨true,102764968204⟩,⟨true,102688087728⟩⟩, ⟨⟨false,8354743249⟩,⟨false,8367470005⟩⟩,
        ⟨⟨true,751453520⟩,⟨true,749674934⟩⟩, ⟨⟨false,71069097⟩,⟨false,71310824⟩⟩,
        ⟨⟨true,7012768⟩,⟨true,6980421⟩⟩, ⟨⟨false,702821⟩,⟨false,707148⟩⟩,
        ⟨⟨true,72675⟩,⟨true,72048⟩⟩, ⟨⟨false,7462⟩,⟨false,7615⟩⟩, ⟨⟨true,850⟩,⟨true,752⟩⟩,
        ⟨⟨false,46⟩,⟨false,142⟩⟩, ⟨⟨true,69⟩,⟨false,27⟩⟩], [
        ⟨⟨false,1594707435741⟩,⟨false,1594905976006⟩⟩,
        ⟨⟨true,103141314600⟩,⟨true,103064057606⟩⟩, ⟨⟨false,8390390357⟩,⟨false,8403189397⟩⟩,
        ⟨⟨true,754966509⟩,⟨true,753176661⟩⟩, ⟨⟨false,71421731⟩,⟨false,71665062⟩⟩,
        ⟨⟨true,7049153⟩,⟨true,7016587⟩⟩, ⟨⟨false,706581⟩,⟨false,710943⟩⟩,
        ⟨⟨true,73076⟩,⟨true,72447⟩⟩, ⟨⟨false,7504⟩,⟨false,7659⟩⟩, ⟨⟨true,855⟩,⟨true,755⟩⟩,
        ⟨⟨false,46⟩,⟨false,143⟩⟩, ⟨⟨true,69⟩,⟨false,27⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2034386385639⟩,⟨false,2034623508764⟩⟩, [
        ⟨⟨false,2029977681871⟩,⟨false,2030218340809⟩⟩,
        ⟨⟨true,91085683380⟩,⟨true,90987879101⟩⟩, ⟨⟨false,8788814710⟩,⟨false,8802852121⟩⟩,
        ⟨⟨true,733001670⟩,⟨true,731120478⟩⟩, ⟨⟨false,71912468⟩,⟨false,72161773⟩⟩,
        ⟨⟨true,6972457⟩,⟨true,6939540⟩⟩, ⟨⟨false,704791⟩,⟨false,709192⟩⟩,
        ⟨⟨true,72595⟩,⟨true,71920⟩⟩, ⟨⟨false,7449⟩,⟨false,7650⟩⟩, ⟨⟨true,866⟩,⟨true,720⟩⟩,
        ⟨⟨false,30⟩,⟨false,174⟩⟩, ⟨⟨true,85⟩,⟨false,59⟩⟩], [
        ⟨⟨false,2034386385639⟩,⟨false,2034623508764⟩⟩,
        ⟨⟨true,91452755403⟩,⟨true,91354610059⟩⟩, ⟨⟨false,8824884656⟩,⟨false,8838996333⟩⟩,
        ⟨⟨true,736494431⟩,⟨true,734601815⟩⟩, ⟨⟨false,72266102⟩,⟨false,72517019⟩⟩,
        ⟨⟨true,7008790⟩,⟨true,6975657⟩⟩, ⟨⟨false,708554⟩,⟨false,712990⟩⟩,
        ⟨⟨true,72996⟩,⟨true,72319⟩⟩, ⟨⟨false,7491⟩,⟨false,7694⟩⟩, ⟨⟨true,871⟩,⟨true,723⟩⟩,
        ⟨⟨false,30⟩,⟨false,175⟩⟩, ⟨⟨true,85⟩,⟨false,59⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2291795454416⟩,⟨false,2292091447009⟩⟩, [
        ⟨⟨false,2286423366601⟩,⟨false,2286723514726⟩⟩,
        ⟨⟨true,69314262762⟩,⟨true,69201491254⟩⟩, ⟨⟨false,10709869700⟩,⟨false,10725779668⟩⟩,
        ⟨⟨true,557325586⟩,⟨true,555204501⟩⟩, ⟨⟨false,88496023⟩,⟨false,88782371⟩⟩,
        ⟨⟨true,5363164⟩,⟨true,5324867⟩⟩, ⟨⟨false,864644⟩,⟨false,869816⟩⟩,
        ⟨⟨true,56417⟩,⟨true,55609⟩⟩, ⟨⟨false,9097⟩,⟨false,9350⟩⟩, ⟨⟨true,717⟩,⟨true,521⟩⟩,
        ⟨⟨false,27⟩,⟨false,220⟩⟩, ⟨⟨true,101⟩,⟨false,91⟩⟩], [
        ⟨⟨false,2291795454416⟩,⟨false,2292091447009⟩⟩,
        ⟨⟨true,69593218674⟩,⟨true,69480138642⟩⟩, ⟨⟨false,10754263261⟩,⟨false,10770242468⟩⟩,
        ⟨⟨true,560010801⟩,⟨true,557877333⟩⟩, ⟨⟨false,88929876⟩,⟨false,89218059⟩⟩,
        ⟨⟨true,5391367⟩,⟨true,5352825⟩⟩, ⟨⟨false,869244⟩,⟨false,874456⟩⟩,
        ⟨⟨true,56730⟩,⟨true,55922⟩⟩, ⟨⟨false,9147⟩,⟨false,9404⟩⟩, ⟨⟨true,720⟩,⟨true,523⟩⟩,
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
    ⟨true, ⟨⟨false,1921991143377⟩,⟨false,1922605248389⟩⟩, [
        ⟨⟨false,1913688346014⟩,⟨false,1914299082706⟩⟩,
        ⟨⟨true,175389586985⟩,⟨true,175217083323⟩⟩,
        ⟨⟨false,16553393654⟩,⟨false,16584409397⟩⟩, ⟨⟨true,1611716075⟩,⟨true,1606949397⟩⟩,
        ⟨⟨false,159632101⟩,⟨false,160311245⟩⟩, ⟨⟨true,16258154⟩,⟨true,16165345⟩⟩,
        ⟨⟨false,1663245⟩,⟨false,1675635⟩⟩, ⟨⟨true,175031⟩,⟨true,173385⟩⟩,
        ⟨⟨false,18257⟩,⟨false,18502⟩⟩, ⟨⟨true,1990⟩,⟨true,1921⟩⟩,
        ⟨⟨false,185⟩,⟨false,236⟩⟩, ⟨⟨true,51⟩,⟨true,2⟩⟩], [
        ⟨⟨false,1921991143377⟩,⟨false,1922605248389⟩⟩,
        ⟨⟨true,176196874446⟩,⟨true,176023188516⟩⟩,
        ⟨⟨false,16633480287⟩,⟨false,16664712515⟩⟩, ⟨⟨true,1619860462⟩,⟨true,1615060387⟩⟩,
        ⟨⟨false,160466737⟩,⟨false,161150653⟩⟩, ⟨⟨true,16345829⟩,⟨true,16252365⟩⟩,
        ⟨⟨false,1672417⟩,⟨false,1684893⟩⟩, ⟨⟨true,176020⟩,⟨true,174357⟩⟩,
        ⟨⟨false,18363⟩,⟨false,18608⟩⟩, ⟨⟨true,2001⟩,⟨true,1932⟩⟩,
        ⟨⟨false,187⟩,⟨false,238⟩⟩, ⟨⟨true,51⟩,⟨true,2⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,2798174922178⟩,⟨false,2799023318609⟩⟩, [
        ⟨⟨false,2789243195063⟩,⟨false,2790087236549⟩⟩,
        ⟨⟨true,205300325637⟩,⟨true,205062105684⟩⟩,
        ⟨⟨false,17808361944⟩,⟨false,17845723858⟩⟩, ⟨⟨true,1670000012⟩,⟨true,1664746211⟩⟩,
        ⟨⟨false,162432685⟩,⟨false,163147319⟩⟩, ⟨⟨true,16400890⟩,⟨true,16305534⟩⟩,
        ⟨⟨false,1670407⟩,⟨false,1683011⟩⟩, ⟨⟨true,175440⟩,⟨true,173740⟩⟩,
        ⟨⟨false,18258⟩,⟨false,18551⟩⟩, ⟨⟨true,2022⟩,⟨true,1905⟩⟩,
        ⟨⟨false,169⟩,⟨false,268⟩⟩, ⟨⟨true,83⟩,⟨false,14⟩⟩], [
        ⟨⟨false,2798174922178⟩,⟨false,2799023318609⟩⟩,
        ⟨⟨true,206136719834⟩,⟨true,205897179866⟩⟩,
        ⟨⟨false,17889852593⟩,⟨false,17927443107⟩⟩, ⟨⟨true,1678215645⟩,⟨true,1672927513⟩⟩,
        ⟨⟨false,163270926⟩,⟨false,163990398⟩⟩, ⟨⟨true,16488756⟩,⟨true,16392744⟩⟩,
        ⟨⟨false,1679589⟩,⟨false,1692278⟩⟩, ⟨⟨true,176430⟩,⟨true,174713⟩⟩,
        ⟨⟨false,18364⟩,⟨false,18657⟩⟩, ⟨⟨true,2033⟩,⟨true,1916⟩⟩,
        ⟨⟨false,171⟩,⟨false,270⟩⟩, ⟨⟨true,83⟩,⟨false,14⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,3153166256189⟩,⟨false,3154129175638⟩⟩, [
        ⟨⟨false,3144082199217⟩,⟨false,3145040957465⟩⟩,
        ⟨⟨true,196757781001⟩,⟨true,196495986933⟩⟩,
        ⟨⟨false,18112152384⟩,⟨false,18150581121⟩⟩, ⟨⟨true,1657413672⟩,⟨true,1652089775⟩⟩,
        ⟨⟨false,162998591⟩,⟨false,163718306⟩⟩, ⟨⟨true,16374139⟩,⟨true,16278396⟩⟩,
        ⟨⟨false,1671700⟩,⟨false,1684367⟩⟩, ⟨⟨true,175394⟩,⟨true,173645⟩⟩,
        ⟨⟨false,18243⟩,⟨false,18584⟩⟩, ⟨⟨true,2038⟩,⟨true,1873⟩⟩,
        ⟨⟨false,153⟩,⟨false,300⟩⟩, ⟨⟨true,99⟩,⟨false,46⟩⟩], [
        ⟨⟨false,3153166256189⟩,⟨false,3154129175638⟩⟩,
        ⟨⟨true,197587850268⟩,⟨true,197324757931⟩⟩,
        ⟨⟨false,18193927671⟩,⟨false,18232584508⟩⟩, ⟨⟨true,1665615870⟩,⟨true,1660257555⟩⟩,
        ⟨⟨false,163837487⟩,⟨false,164562053⟩⟩, ⟨⟨true,16461975⟩,⟨true,16365571⟩⟩,
        ⟨⟨false,1680882⟩,⟨false,1693635⟩⟩, ⟨⟨true,176384⟩,⟨true,174618⟩⟩,
        ⟨⟨false,18349⟩,⟨false,18690⟩⟩, ⟨⟨true,2049⟩,⟨true,1884⟩⟩,
        ⟨⟨false,155⟩,⟨false,302⟩⟩, ⟨⟨true,99⟩,⟨false,46⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,3280988341997⟩,⟨false,3282017958310⟩⟩, [
        ⟨⟨false,3271446056705⟩,⟨false,3272471945741⟩⟩,
        ⟨⟨true,186182695516⟩,⟨true,185912781529⟩⟩,
        ⟨⟨false,19025653077⟩,⟨false,19065306546⟩⟩, ⟨⟨true,1575431587⟩,⟨true,1569970079⟩⟩,
        ⟨⟨false,170616986⟩,⟨false,171353628⟩⟩, ⟨⟨true,15644115⟩,⟨true,15545987⟩⟩,
        ⟨⟨false,1743520⟩,⟨false,1756542⟩⟩, ⟨⟨true,168182⟩,⟨true,166356⟩⟩,
        ⟨⟨false,18963⟩,⟨false,19353⟩⟩, ⟨⟨true,1984⟩,⟨true,1771⟩⟩,
        ⟨⟨false,141⟩,⟨false,336⟩⟩, ⟨⟨true,115⟩,⟨false,78⟩⟩], [
        ⟨⟨false,3280988341997⟩,⟨false,3282017958310⟩⟩,
        ⟨⟨true,186971644394⟩,⟨true,186700438934⟩⟩,
        ⟨⟨false,19111251107⟩,⟨false,19151132078⟩⟩, ⟨⟨true,1583267253⟩,⟨true,1577771359⟩⟩,
        ⟨⟨false,171491953⟩,⟨false,172233489⟩⟩, ⟨⟨true,15728325⟩,⟨true,15629521⟩⟩,
        ⟨⟨false,1753073⟩,⟨false,1766181⟩⟩, ⟨⟨true,169134⟩,⟨true,167290⟩⟩,
        ⟨⟨false,19071⟩,⟨false,19461⟩⟩, ⟨⟨true,1995⟩,⟨true,1782⟩⟩,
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
        (hz : (⟨⟨true,1099511627776⟩,⟨true,1090921693184⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 1 bands d0 d1 θ :=
    enclose (p := 1) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,1099511627776⟩,⟨true,1090921693184⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z0B0
