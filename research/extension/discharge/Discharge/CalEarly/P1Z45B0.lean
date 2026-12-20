import Discharge.CalEarly.P1Z45D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z45B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P1Z45D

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

private def midA : Iv := ⟨⟨false,7334438762404⟩,⟨false,7337699524127⟩⟩
private def halfA : Iv := ⟨⟨false,3666861840060⟩,⟨false,3666901127300⟩⟩
private def midB : Iv := ⟨⟨false,14800488350928⟩,⟨false,14803866093653⟩⟩
private def halfB : Iv := ⟨⟨false,3799187748458⟩,⟨false,3799265442232⟩⟩
private def midDiff : Iv := ⟨⟨true,7466166569529⟩,⟨true,7466049588521⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3708623764622⟩,⟨true,3708559468883⟩⟩,
    ⟨⟨false,128644893071⟩,⟨false,128644981260⟩⟩, ⟨⟨false,440437469⟩,⟨false,440621243⟩⟩,
    ⟨⟨true,20195850⟩,⟨true,20193822⟩⟩, ⟨⟨true,488643⟩,⟨true,488466⟩⟩,
    ⟨⟨false,23713⟩,⟨false,23721⟩⟩, ⟨⟨false,534⟩,⟨false,537⟩⟩, ⟨⟨true,15⟩,⟨true,13⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3708560082512⟩,⟨false,3708623206305⟩⟩,
    ⟨⟨false,129426922249⟩,⟨false,129427615947⟩⟩, ⟨⟨false,823832825⟩,⟨false,823992067⟩⟩,
    ⟨⟨true,15663431⟩,⟨true,15661773⟩⟩, ⟨⟨true,776960⟩,⟨true,776852⟩⟩,
    ⟨⟨false,14898⟩,⟨false,14905⟩⟩, ⟨⟨false,818⟩,⟨false,822⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,944188581490⟩,⟨false,944491213141⟩⟩, [
        ⟨⟨false,940325124040⟩,⟨false,940633249222⟩⟩,
        ⟨⟨true,83717995512⟩,⟨true,83627084531⟩⟩, ⟨⟨false,7695543403⟩,⟨false,7711631228⟩⟩,
        ⟨⟨true,732310948⟩,⟨true,729910975⟩⟩, ⟨⟨false,71056700⟩,⟨false,71388523⟩⟩,
        ⟨⟨true,7114886⟩,⟨true,7070767⟩⟩, ⟨⟨false,716550⟩,⟨false,722312⟩⟩,
        ⟨⟨true,74477⟩,⟨true,73705⟩⟩, ⟨⟨false,7663⟩,⟨false,7790⟩⟩, ⟨⟨true,838⟩,⟨true,787⟩⟩,
        ⟨⟨false,64⟩,⟨false,113⟩⟩, ⟨⟨true,38⟩,⟨false,11⟩⟩], [
        ⟨⟨false,944188581490⟩,⟨false,944491213141⟩⟩,
        ⟨⟨true,84084570884⟩,⟨true,83993395973⟩⟩, ⟨⟨false,7731207512⟩,⟨false,7747369843⟩⟩,
        ⟨⟨true,735873057⟩,⟨true,733460238⟩⟩, ⟨⟨false,71416432⟩,⟨false,71750161⟩⟩,
        ⟨⟨true,7152170⟩,⟨true,7107775⟩⟩, ⟨⟨false,720408⟩,⟨false,726205⟩⟩,
        ⟨⟨true,74887⟩,⟨true,74111⟩⟩, ⟨⟨false,7707⟩,⟨false,7831⟩⟩, ⟨⟨true,844⟩,⟨true,790⟩⟩,
        ⟨⟨false,64⟩,⟨false,114⟩⟩, ⟨⟨true,38⟩,⟨false,11⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1622550998757⟩,⟨false,1622936042252⟩⟩, [
        ⟨⟨false,1618257642591⟩,⟨false,1618648449988⟩⟩,
        ⟨⟨true,105054879854⟩,⟨true,104910999660⟩⟩, ⟨⟨false,8552213884⟩,⟨false,8573102217⟩⟩,
        ⟨⟨true,770951301⟩,⟨true,768202891⟩⟩, ⟨⟨false,72869818⟩,⟨false,73226018⟩⟩,
        ⟨⟨true,7205619⟩,⟨true,7159799⟩⟩, ⟨⟨false,721015⟩,⟨false,726931⟩⟩,
        ⟨⟨true,74738⟩,⟨true,73918⟩⟩, ⟨⟨false,7656⟩,⟨false,7831⟩⟩, ⟨⟨true,870⟩,⟨true,771⟩⟩,
        ⟨⟨false,48⟩,⟨false,145⟩⟩, ⟨⟨true,70⟩,⟨false,27⟩⟩], [
        ⟨⟨false,1622550998757⟩,⟨false,1622936042252⟩⟩,
        ⟨⟨true,105440730936⟩,⟨true,105296523925⟩⟩, ⟨⟨false,8588787812⟩,⟨false,8609757452⟩⟩,
        ⟨⟨true,774558657⟩,⟨true,771796847⟩⟩, ⟨⟨false,73231801⟩,⟨false,73589950⟩⟩,
        ⟨⟨true,7243020⟩,⟨true,7196922⟩⟩, ⟨⟨false,724881⟩,⟨false,730829⟩⟩,
        ⟨⟨true,75149⟩,⟨true,74324⟩⟩, ⟨⟨false,7700⟩,⟨false,7872⟩⟩, ⟨⟨true,876⟩,⟨true,774⟩⟩,
        ⟨⟨false,48⟩,⟨false,146⟩⟩, ⟨⟨true,70⟩,⟨false,27⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2059021786643⟩,⟨false,2059467673719⟩⟩, [
        ⟨⟨false,2054513199718⟩,⟨false,2054965254168⟩⟩,
        ⟨⟨true,93498851323⟩,⟨true,93319941018⟩⟩, ⟨⟨false,8981048636⟩,⟨false,9003965245⟩⟩,
        ⟨⟨true,752739513⟩,⟨true,749849223⟩⟩, ⟨⟨false,73701667⟩,⟨false,74067636⟩⟩,
        ⟨⟨true,7165881⟩,⟨true,7119363⟩⟩, ⟨⟨false,722956⟩,⟨false,728954⟩⟩,
        ⟨⟨true,74659⟩,⟨true,73790⟩⟩, ⟨⟨false,7643⟩,⟨false,7866⟩⟩, ⟨⟨true,886⟩,⟨true,739⟩⟩,
        ⟨⟨false,32⟩,⟨false,177⟩⟩, ⟨⟨true,86⟩,⟨false,59⟩⟩], [
        ⟨⟨false,2059021786643⟩,⟨false,2059467673719⟩⟩,
        ⟨⟨true,93875535709⟩,⟨true,93696339268⟩⟩, ⟨⟨false,9018040188⟩,⟨false,9041040080⟩⟩,
        ⟨⟨true,756326901⟩,⟨true,753423036⟩⟩, ⟨⟨false,74064632⟩,⟨false,74432567⟩⟩,
        ⟨⟨true,7203232⟩,⟨true,7156436⟩⟩, ⟨⟨false,726824⟩,⟨false,732856⟩⟩,
        ⟨⟨true,75070⟩,⟨true,74196⟩⟩, ⟨⟨false,7687⟩,⟨false,7907⟩⟩, ⟨⟨true,892⟩,⟨true,742⟩⟩,
        ⟨⟨false,32⟩,⟨false,178⟩⟩, ⟨⟨true,86⟩,⟨false,59⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2310519973510⟩,⟨false,2311062232919⟩⟩, [
        ⟨⟨false,2305071022506⟩,⟨false,2305620559466⟩⟩,
        ⟨⟨true,72245426381⟩,⟨true,72040907072⟩⟩, ⟨⟨false,10854892795⟩,⟨false,10881252480⟩⟩,
        ⟨⟨true,581501602⟩,⟨true,578178004⟩⟩, ⟨⟨false,89856501⟩,⟨false,90282055⟩⟩,
        ⟨⟨true,5598979⟩,⟨true,5544494⟩⟩, ⟨⟨false,878535⟩,⟨false,885600⟩⟩,
        ⟨⟨true,58918⟩,⟨true,57884⟩⟩, ⟨⟨false,9247⟩,⟨false,9524⟩⟩, ⟨⟨true,740⟩,⟨true,545⟩⟩,
        ⟨⟨false,28⟩,⟨false,222⟩⟩, ⟨⟨true,102⟩,⟨false,91⟩⟩], [
        ⟨⟨false,2310519973510⟩,⟨false,2311062232919⟩⟩,
        ⟨⟨true,72536164278⟩,⟨true,72331403973⟩⟩, ⟨⟨false,10899997899⟩,⟨false,10926437468⟩⟩,
        ⟨⟨true,584302161⟩,⟨true,580963797⟩⟩, ⟨⟨false,90297585⟩,⟨false,90725384⟩⟩,
        ⟨⟨true,5628415⟩,⟨true,5573617⟩⟩, ⟨⟨false,883220⟩,⟨false,890320⟩⟩,
        ⟨⟨true,59244⟩,⟨true,58207⟩⟩, ⟨⟨false,9297⟩,⟨false,9576⟩⟩, ⟨⟨true,746⟩,⟨true,547⟩⟩,
        ⟨⟨false,29⟩,⟨false,223⟩⟩, ⟨⟨true,102⟩,⟨false,91⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
    ⟨true, ⟨⟨false,1975779500326⟩,⟨false,1976785470732⟩⟩, [
        ⟨⟨false,1967218891969⟩,⟨false,1968224158266⟩⟩,
        ⟨⟨true,180613298693⟩,⟨true,180348859129⟩⟩,
        ⟨⟨false,17058117534⟩,⟨false,17102946866⟩⟩, ⟨⟨true,1664285720⟩,⟨true,1657687442⟩⟩,
        ⟨⟨false,164827178⟩,⟨false,165736942⟩⟩, ⟨⟨true,16826618⟩,⟨true,16705471⟩⟩,
        ⟨⟨false,1720118⟩,⟨false,1735944⟩⟩, ⟨⟨true,181500⟩,⟨true,179433⟩⟩,
        ⟨⟨false,18908⟩,⟨false,19203⟩⟩, ⟨⟨true,2068⟩,⟨true,1993⟩⟩,
        ⟨⟨false,194⟩,⟨false,244⟩⟩, ⟨⟨true,52⟩,⟨true,2⟩⟩], [
        ⟨⟨false,1975779500326⟩,⟨false,1976785470732⟩⟩,
        ⟨⟨true,181446485044⟩,⟨true,181180857403⟩⟩,
        ⟨⟨false,17140853460⟩,⟨false,17185925650⟩⟩, ⟨⟨true,1672710669⟩,⟨true,1666073716⟩⟩,
        ⟨⟨false,165690789⟩,⟨false,166606135⟩⟩, ⟨⟨true,16917486⟩,⟨true,16795575⟩⟩,
        ⟨⟨false,1729620⟩,⟨false,1745553⟩⟩, ⟨⟨true,182524⟩,⟨true,180444⟩⟩,
        ⟨⟨false,19017⟩,⟨false,19312⟩⟩, ⟨⟨true,2081⟩,⟨true,2005⟩⟩,
        ⟨⟨false,194⟩,⟨false,246⟩⟩, ⟨⟨true,52⟩,⟨true,2⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,2860928696154⟩,⟨false,2862239074682⟩⟩, [
        ⟨⟨false,2851728819357⟩,⟨false,2853038181048⟩⟩,
        ⟨⟨true,210950716441⟩,⟨true,210594036307⟩⟩,
        ⟨⟨false,18332180438⟩,⟨false,18385147682⟩⟩, ⟨⟨true,1723638159⟩,⟨true,1716438801⟩⟩,
        ⟨⟨false,167676958⟩,⟨false,168629321⟩⟩, ⟨⟨true,16972380⟩,⟨true,16848251⟩⟩,
        ⟨⟨false,1727422⟩,⟨false,1743485⟩⟩, ⟨⟨true,181918⟩,⟨true,179796⟩⟩,
        ⟨⟨false,18909⟩,⟨false,19252⟩⟩, ⟨⟨true,2100⟩,⟨true,1977⟩⟩,
        ⟨⟨false,178⟩,⟨false,276⟩⟩, ⟨⟨true,84⟩,⟨false,14⟩⟩], [
        ⟨⟨false,2860928696154⟩,⟨false,2862239074682⟩⟩,
        ⟨⟨true,211813510658⟩,⟨true,211455514581⟩⟩,
        ⟨⟨false,18416346553⟩,⟨false,18469569201⟩⟩, ⟨⟨true,1732135795⟩,⟨true,1724896758⟩⟩,
        ⟨⟨false,168544244⟩,⟨false,169502264⟩⟩, ⟨⟨true,17063446⟩,⟨true,16938547⟩⟩,
        ⟨⟨false,1736933⟩,⟨false,1753104⟩⟩, ⟨⟨true,182943⟩,⟨true,180808⟩⟩,
        ⟨⟨false,19018⟩,⟨false,19361⟩⟩, ⟨⟨true,2113⟩,⟨true,1989⟩⟩,
        ⟨⟨false,178⟩,⟨false,278⟩⟩, ⟨⟨true,84⟩,⟨false,14⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,3213210336723⟩,⟨false,3214655720800⟩⟩, [
        ⟨⟨false,3203860067041⟩,⟨false,3205304830838⟩⟩,
        ⟨⟨true,202513004162⟩,⟨true,202123238895⟩⟩,
        ⟨⟨false,18631673210⟩,⟨false,18686153477⟩⟩, ⟨⟨true,1711244964⟩,⟨true,1703952608⟩⟩,
        ⟨⟨false,168233692⟩,⟨false,169192380⟩⟩, ⟨⟨true,16946083⟩,⟨true,16821494⟩⟩,
        ⟨⟨false,1728691⟩,⟨false,1744822⟩⟩, ⟨⟨true,181872⟩,⟨true,179702⟩⟩,
        ⟨⟨false,18894⟩,⟨false,19285⟩⟩, ⟨⟨true,2116⟩,⟨true,1945⟩⟩,
        ⟨⟨false,162⟩,⟨false,308⟩⟩, ⟨⟨true,100⟩,⟨false,46⟩⟩], [
        ⟨⟨false,3213210336723⟩,⟨false,3214655720800⟩⟩,
        ⟨⟨true,203369562934⟩,⟨true,202978506316⟩⟩,
        ⟨⟨false,18716119766⟩,⟨false,18770854774⟩⟩, ⟨⟨true,1719729377⟩,⟨true,1712397249⟩⟩,
        ⟨⟨false,169101625⟩,⟨false,170065979⟩⟩, ⟨⟨true,17037119⟩,⟨true,16911758⟩⟩,
        ⟨⟨false,1738203⟩,⟨false,1754442⟩⟩, ⟨⟨true,182897⟩,⟨true,180714⟩⟩,
        ⟨⟨false,19003⟩,⟨false,19394⟩⟩, ⟨⟨true,2129⟩,⟨true,1957⟩⟩,
        ⟨⟨false,162⟩,⟨false,310⟩⟩, ⟨⟨true,100⟩,⟨false,46⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,3337758603800⟩,⟨false,3339291326826⟩⟩, [
        ⟨⟨false,3327962412341⟩,⟨false,3329495121759⟩⟩,
        ⟨⟨true,192218577859⟩,⟨true,191815970086⟩⟩,
        ⟨⟨false,19520113307⟩,⟨false,19576476176⟩⟩, ⟨⟨true,1631577750⟩,⟨true,1624067888⟩⟩,
        ⟨⟨false,175631782⟩,⟨false,176616490⟩⟩, ⟨⟨true,16237577⟩,⟨true,16109585⟩⟩,
        ⟨⟨false,1798361⟩,⟨false,1814960⟩⟩, ⟨⟨true,174880⟩,⟨true,172619⟩⟩,
        ⟨⟨false,19590⟩,⟨false,20033⟩⟩, ⟨⟨true,2064⟩,⟨true,1845⟩⟩,
        ⟨⟨false,149⟩,⟨false,344⟩⟩, ⟨⟨true,116⟩,⟨false,78⟩⟩], [
        ⟨⟨false,3337758603800⟩,⟨false,3339291326826⟩⟩,
        ⟨⟨true,193035154653⟩,⟨true,192631265729⟩⟩,
        ⟨⟨false,19608274069⟩,⟨false,19664891867⟩⟩, ⟨⟨true,1639706252⟩,⟨true,1632156474⟩⟩,
        ⟨⟨false,176534721⟩,⟨false,177525166⟩⟩, ⟨⟨true,16325091⟩,⟨true,16196313⟩⟩,
        ⟨⟨false,1808233⟩,⟨false,1824944⟩⟩, ⟨⟨true,175867⟩,⟨true,173592⟩⟩,
        ⟨⟨false,19704⟩,⟨false,20145⟩⟩, ⟨⟨true,2077⟩,⟨true,1857⟩⟩,
        ⟨⟨false,150⟩,⟨false,346⟩⟩, ⟨⟨true,116⟩,⟨false,78⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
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
        (hz : (⟨⟨false,240518168576⟩,⟨false,257698037760⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 1 bands d0 d1 θ :=
    enclose (p := 1) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,240518168576⟩,⟨false,257698037760⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z45B0
