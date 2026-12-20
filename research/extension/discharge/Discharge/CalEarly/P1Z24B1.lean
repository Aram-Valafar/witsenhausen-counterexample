import Discharge.CalEarly.P1Z24D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z24B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P1Z24D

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

private def midA : Iv := ⟨⟨false,7200776428378⟩,⟨false,7204037605628⟩⟩
private def halfA : Iv := ⟨⟨false,3665265628838⟩,⟨false,3665305125528⟩⟩
private def midB : Iv := ⟨⟨false,14662057906470⟩,⟨false,14665436468969⟩⟩
private def halfB : Iv := ⟨⟨false,3796015849250⟩,⟨false,3796093737818⟩⟩
private def midDiff : Iv := ⟨⟨true,7461398863344⟩,⟨true,7461281478090⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3706047760024⟩,⟨true,3705985325489⟩⟩,
    ⟨⟨false,128641401490⟩,⟨false,128641491403⟩⟩, ⟨⟨false,432907248⟩,⟨false,433091168⟩⟩,
    ⟨⟨true,20278461⟩,⟨true,20276428⟩⟩, ⟨⟨true,481628⟩,⟨true,481451⟩⟩,
    ⟨⟨false,23899⟩,⟨false,23908⟩⟩, ⟨⟨false,527⟩,⟨false,530⟩⟩, ⟨⟨true,16⟩,⟨true,14⟩⟩,
    ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3705983414007⟩,⟨false,3706049726829⟩⟩,
    ⟨⟨false,129398794043⟩,⟨false,129399492213⟩⟩, ⟨⟨false,817306690⟩,⟨false,817466013⟩⟩,
    ⟨⟨true,15730961⟩,⟨true,15729295⟩⟩, ⟨⟨true,772736⟩,⟨true,772627⟩⟩,
    ⟨⟨false,15011⟩,⟨false,15018⟩⟩, ⟨⟨false,812⟩,⟨false,816⟩⟩, ⟨⟨true,10⟩,⟨true,8⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,932440922128⟩,⟨false,932740787246⟩⟩, [
        ⟨⟨false,928624125598⟩,⟨false,928929247177⟩⟩,
        ⟨⟨true,82691267668⟩,⟨true,82603488603⟩⟩, ⟨⟨false,7602936240⟩,⟨false,7618482283⟩⟩,
        ⟨⟨true,723616088⟩,⟨true,721292252⟩⟩, ⟨⟨false,70235804⟩,⟨false,70557736⟩⟩,
        ⟨⟨true,7033998⟩,⟨true,6991116⟩⟩, ⟨⟨false,708711⟩,⟨false,714316⟩⟩,
        ⟨⟨true,73674⟩,⟨true,72927⟩⟩, ⟨⟨false,7585⟩,⟨false,7710⟩⟩, ⟨⟨true,832⟩,⟨true,779⟩⟩,
        ⟨⟨false,63⟩,⟨false,111⟩⟩, ⟨⟨true,39⟩,⟨false,11⟩⟩], [
        ⟨⟨false,932440922128⟩,⟨false,932740787246⟩⟩,
        ⟨⟨true,83053504354⟩,⟨true,82965461872⟩⟩, ⟨⟨false,7638187107⟩,⟨false,7653806314⟩⟩,
        ⟨⟨true,727137835⟩,⟨true,724801416⟩⟩, ⟨⟨false,70591580⟩,⟨false,70915382⟩⟩,
        ⟨⟨true,7070879⟩,⟨true,7027733⟩⟩, ⟨⟨false,712527⟩,⟨false,718168⟩⟩,
        ⟨⟨true,74082⟩,⟨true,73328⟩⟩, ⟨⟨false,7627⟩,⟨false,7754⟩⟩, ⟨⟨true,836⟩,⟨true,783⟩⟩,
        ⟨⟨false,63⟩,⟨false,112⟩⟩, ⟨⟨true,39⟩,⟨false,11⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1607828905900⟩,⟨false,1608209391863⟩⟩, [
        ⟨⟨false,1603583737579⟩,⟨false,1603969915988⟩⟩,
        ⟨⟨true,103941436816⟩,⟨true,103802324832⟩⟩, ⟨⟨false,8456442493⟩,⟨false,8476680929⟩⟩,
        ⟨⟨true,762128976⟩,⟨true,759463399⟩⟩, ⟨⟨false,72044409⟩,⟨false,72390310⟩⟩,
        ⟨⟨true,7124552⟩,⟨true,7079991⟩⟩, ⟨⟨false,713175⟩,⟨false,718929⟩⟩,
        ⟨⟨true,73935⟩,⟨true,73139⟩⟩, ⟨⟨false,7578⟩,⟨false,7751⟩⟩, ⟨⟨true,864⟩,⟨true,763⟩⟩,
        ⟨⟨false,47⟩,⟨false,143⟩⟩, ⟨⟨true,71⟩,⟨false,27⟩⟩], [
        ⟨⟨false,1607828905900⟩,⟨false,1608209391863⟩⟩,
        ⟨⟨true,104322886996⟩,⟨true,104183448985⟩⟩, ⟨⟨false,8492600862⟩,⟨false,8512919174⟩⟩,
        ⟨⟨true,765695881⟩,⟨true,763017177⟩⟩, ⟨⟨false,72402433⟩,⟨false,72750247⟩⟩,
        ⟨⟨true,7161552⟩,⟨true,7116725⟩⟩, ⟨⟨false,716997⟩,⟨false,722787⟩⟩,
        ⟨⟨true,74343⟩,⟨true,73541⟩⟩, ⟨⟨false,7620⟩,⟨false,7795⟩⟩, ⟨⟨true,868⟩,⟨true,767⟩⟩,
        ⟨⟨false,47⟩,⟨false,144⟩⟩, ⟨⟨true,71⟩,⟨false,27⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2045972565139⟩,⟨false,2046412986224⟩⟩, [
        ⟨⟨false,2041511476120⟩,⟨false,2041957971070⟩⟩,
        ⟨⟨true,92345920988⟩,⟨true,92172499661⟩⟩, ⟨⟨false,8886692334⟩,⟨false,8908931824⟩⟩,
        ⟨⟨true,743865255⟩,⟨true,741059263⟩⟩, ⟨⟨false,72878119⟩,⟨false,73233706⟩⟩,
        ⟨⟨true,7084755⟩,⟨true,7039499⟩⟩, ⟨⟨false,715119⟩,⟨false,720953⟩⟩,
        ⟨⟨true,73856⟩,⟨true,73011⟩⟩, ⟨⟨false,7565⟩,⟨false,7786⟩⟩, ⟨⟨true,880⟩,⟨true,731⟩⟩,
        ⟨⟨false,31⟩,⟨false,175⟩⟩, ⟨⟨true,87⟩,⟨false,59⟩⟩], [
        ⟨⟨false,2045972565139⟩,⟨false,2046412986224⟩⟩,
        ⟨⟨true,92718178908⟩,⟨true,92544472144⟩⟩, ⟨⟨false,8923269224⟩,⟨false,8945590586⟩⟩,
        ⟨⟨true,747412166⟩,⟨true,744592866⟩⟩, ⟨⟨false,73237128⟩,⟨false,73594639⟩⟩,
        ⟨⟨true,7121704⟩,⟨true,7076183⟩⟩, ⟨⟨false,718942⟩,⟨false,724815⟩⟩,
        ⟨⟨true,74264⟩,⟨true,73413⟩⟩, ⟨⟨false,7607⟩,⟨false,7830⟩⟩, ⟨⟨true,884⟩,⟨true,735⟩⟩,
        ⟨⟨false,31⟩,⟨false,176⟩⟩, ⟨⟨true,87⟩,⟨false,59⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2300542742699⟩,⟨false,2301079853365⟩⟩, [
        ⟨⟨false,2295130241789⟩,⟨false,2295674509198⟩⟩,
        ⟨⟨true,70837619702⟩,⟨true,70638728516⟩⟩, ⟨⟨false,10782634043⟩,⟨false,10808275581⟩⟩,
        ⟨⟨true,570643646⟩,⟨true,567408471⟩⟩, ⟨⟨false,89216399⟩,⟨false,89631215⟩⟩,
        ⟨⟨true,5500462⟩,⟨true,5447280⟩⟩, ⟨⟨false,872377⟩,⟨false,879276⟩⟩,
        ⟨⟨true,57948⟩,⟨true,56943⟩⟩, ⟨⟨false,9183⟩,⟨false,9462⟩⟩, ⟨⟨true,733⟩,⟨true,536⟩⟩,
        ⟨⟨false,28⟩,⟨false,220⟩⟩, ⟨⟨true,103⟩,⟨false,91⟩⟩], [
        ⟨⟨false,2300542742699⟩,⟨false,2301079853365⟩⟩,
        ⟨⟨true,71122938400⟩,⟨true,70923806400⟩⟩, ⟨⟨false,10827416386⟩,⟨false,10853136287⟩⟩,
        ⟨⟨true,573395023⟩,⟨true,570145352⟩⟩, ⟨⟨false,89654374⟩,⟨false,90071388⟩⟩,
        ⟨⟨true,5529420⟩,⟨true,5475927⟩⟩, ⟨⟨false,877024⟩,⟨false,883966⟩⟩,
        ⟨⟨true,58272⟩,⟨true,57258⟩⟩, ⟨⟨false,9235⟩,⟨false,9513⟩⟩, ⟨⟨true,737⟩,⟨true,539⟩⟩,
        ⟨⟨false,28⟩,⟨false,221⟩⟩, ⟨⟨true,103⟩,⟨false,91⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
    ⟨true, ⟨⟨false,1947276621325⟩,⟨false,1948258200733⟩⟩, [
        ⟨⟨false,1938860070185⟩,⟨false,1939841571225⟩⟩,
        ⟨⟨true,177782236716⟩,⟨true,177517650763⟩⟩,
        ⟨⟨false,16770106554⟩,⟨false,16815046279⟩⟩, ⟨⟨true,1634490407⟩,⟨true,1627883726⟩⟩,
        ⟨⟨false,161696300⟩,⟨false,162605516⟩⟩, ⟨⟨true,16493116⟩,⟨true,16372287⟩⟩,
        ⟨⟨false,1684269⟩,⟨false,1700026⟩⟩, ⟨⟨true,177592⟩,⟨true,175541⟩⟩,
        ⟨⟨false,18480⟩,⟨false,18775⟩⟩, ⟨⟨true,2020⟩,⟨true,1944⟩⟩,
        ⟨⟨false,188⟩,⟨false,240⟩⟩, ⟨⟨true,51⟩,⟨true,2⟩⟩], [
        ⟨⟨false,1947276621325⟩,⟨false,1948258200733⟩⟩,
        ⟨⟨true,178600453355⟩,⟨true,178334735678⟩⟩,
        ⟨⟨false,16851275286⟩,⟨false,16896452105⟩⟩, ⟨⟨true,1642747863⟩,⟨true,1636103177⟩⟩,
        ⟨⟨false,162541956⟩,⟨false,163456675⟩⟩, ⟨⟨true,16582027⟩,⟨true,16460442⟩⟩,
        ⟨⟨false,1693560⟩,⟨false,1709417⟩⟩, ⟨⟨true,178594⟩,⟨true,176528⟩⟩,
        ⟨⟨false,18586⟩,⟨false,18881⟩⟩, ⟨⟨true,2032⟩,⟨true,1958⟩⟩,
        ⟨⟨false,189⟩,⟨false,241⟩⟩, ⟨⟨true,51⟩,⟨true,2⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,2827692659667⟩,⟨false,2828972026666⟩⟩, [
        ⟨⟨false,2818643545319⟩,⟨false,2819922621249⟩⟩,
        ⟨⟨true,207859278656⟩,⟨true,207500929621⟩⟩,
        ⟨⟨false,18030629891⟩,⟨false,18083785401⟩⟩, ⟨⟨true,1693123595⟩,⟨true,1685912741⟩⟩,
        ⟨⟨false,164506689⟩,⟨false,165458566⟩⟩, ⟨⟨true,16636694⟩,⟨true,16512888⟩⟩,
        ⟨⟨false,1691448⟩,⟨false,1707444⟩⟩, ⟨⟨true,178004⟩,⟨true,175897⟩⟩,
        ⟨⟨false,18481⟩,⟨false,18824⟩⟩, ⟨⟨true,2052⟩,⟨true,1928⟩⟩,
        ⟨⟨false,172⟩,⟨false,272⟩⟩, ⟨⟨true,83⟩,⟨false,14⟩⟩], [
        ⟨⟨false,2827692659667⟩,⟨false,2828972026666⟩⟩,
        ⟨⟨true,208706740579⟩,⟨true,208347135767⟩⟩,
        ⟨⟨false,18113209211⟩,⟨false,18166614174⟩⟩, ⟨⟨true,1701452638⟩,⟨true,1694202788⟩⟩,
        ⟨⟨false,165355957⟩,⟨false,166313416⟩⟩, ⟨⟨true,16725800⟩,⟨true,16601229⟩⟩,
        ⟨⟨false,1700750⟩,⟨false,1716844⟩⟩, ⟨⟨true,179008⟩,⟨true,176884⟩⟩,
        ⟨⟨false,18587⟩,⟨false,18930⟩⟩, ⟨⟨true,2064⟩,⟨true,1942⟩⟩,
        ⟨⟨false,173⟩,⟨false,273⟩⟩, ⟨⟨true,83⟩,⟨false,14⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,3181387756271⟩,⟨false,3182800485685⟩⟩, [
        ⟨⟨false,3172186749396⟩,⟨false,3173599611043⟩⟩,
        ⟨⟨true,199352301145⟩,⟨true,198959807004⟩⟩,
        ⟨⟨false,18333064826⟩,⟨false,18387790635⟩⟩, ⟨⟨true,1680592385⟩,⟨true,1673284956⟩⟩,
        ⟨⟨false,165070261⟩,⟨false,166028682⟩⟩, ⟨⟨true,16610045⟩,⟨true,16485769⟩⟩,
        ⟨⟨false,1692736⟩,⟨false,1708799⟩⟩, ⟨⟨true,177958⟩,⟨true,175802⟩⟩,
        ⟨⟨false,18466⟩,⟨false,18857⟩⟩, ⟨⟨true,2068⟩,⟨true,1896⟩⟩,
        ⟨⟨false,156⟩,⟨false,304⟩⟩, ⟨⟨true,99⟩,⟨false,46⟩⟩], [
        ⟨⟨false,3181387756271⟩,⟨false,3182800485685⟩⟩,
        ⟨⟨true,200193457319⟩,⟨true,199799732712⟩⟩,
        ⟨⟨false,18415928004⟩,⟨false,18470902725⟩⟩, ⟨⟨true,1688908027⟩,⟨true,1681561507⟩⟩,
        ⟨⟨false,165920189⟩,⟨false,166884195⟩⟩, ⟨⟨true,16699119⟩,⟨true,16574077⟩⟩,
        ⟨⟨false,1702040⟩,⟨false,1718201⟩⟩, ⟨⟨true,178962⟩,⟨true,176789⟩⟩,
        ⟨⟨false,18572⟩,⟨false,18963⟩⟩, ⟨⟨true,2080⟩,⟨true,1910⟩⟩,
        ⟨⟨false,157⟩,⟨false,305⟩⟩, ⟨⟨true,99⟩,⟨false,46⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,3307637293236⟩,⟨false,3309137623969⟩⟩, [
        ⟨⟨false,3297983372043⟩,⟨false,3299484479608⟩⟩,
        ⟨⟨true,188906931430⟩,⟨true,188501043108⟩⟩,
        ⟨⟨false,19235377191⟩,⟨false,19292071120⟩⟩, ⟨⟨true,1599612073⟩,⟨true,1592076289⟩⟩,
        ⟨⟨false,172596020⟩,⟨false,173581824⟩⟩, ⟨⟨true,15888823⟩,⟨true,15760978⟩⟩,
        ⟨⟨false,1763699⟩,⟨false,1780253⟩⟩, ⟨⟨true,170833⟩,⟨true,168584⟩⟩,
        ⟨⟨false,19177⟩,⟨false,19618⟩⟩, ⟨⟨true,2014⟩,⟨true,1794⟩⟩,
        ⟨⟨false,144⟩,⟨false,340⟩⟩, ⟨⟨true,115⟩,⟨false,78⟩⟩], [
        ⟨⟨false,3307637293236⟩,⟨false,3309137623969⟩⟩,
        ⟨⟨true,189707443960⟩,⟨true,189300336981⟩⟩,
        ⟨⟨false,19322018926⟩,⟨false,19378961927⟩⟩, ⟨⟨true,1607565393⟩,⟨true,1599990361⟩⟩,
        ⟨⟨false,173481608⟩,⟨false,174473072⟩⟩, ⟨⟨true,15974310⟩,⟨true,15845683⟩⟩,
        ⟨⟨false,1773370⟩,⟨false,1790024⟩⟩, ⟨⟨true,171795⟩,⟨true,169530⟩⟩,
        ⟨⟨false,19288⟩,⟨false,19728⟩⟩, ⟨⟨true,2026⟩,⟨true,1808⟩⟩,
        ⟨⟨false,145⟩,⟨false,341⟩⟩, ⟨⟨true,115⟩,⟨false,78⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
        (hz : (⟨⟨true,463856467968⟩,⟨true,446676598784⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 1 bands d0 d1 θ :=
    enclose (p := 1) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,463856467968⟩,⟨true,446676598784⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z24B1
