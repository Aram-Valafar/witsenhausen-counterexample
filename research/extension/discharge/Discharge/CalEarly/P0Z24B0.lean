import Discharge.CalEarly.P0Z24D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P0Z24B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P0Z24D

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

private def midA : Iv := ⟨⟨false,154618822656⟩,⟨false,157840048128⟩⟩
private def halfA : Iv := ⟨⟨false,3622497866183⟩,⟨false,3622498699083⟩⟩
private def midB : Iv := ⟨⟨false,7445324081986⟩,⟨false,7448586021083⟩⟩
private def halfB : Iv := ⟨⟨false,3668207393146⟩,⟨false,3668247273874⟩⟩
private def midDiff : Iv := ⟨⟨true,7290745972955⟩,⟨true,7290705259330⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3612008835701⟩,⟨true,3611985844619⟩⟩,
    ⟨⟨false,128620079706⟩,⟨false,128620080814⟩⟩, ⟨⟨false,9611711⟩,⟨false,9811966⟩⟩,
    ⟨⟨true,22855843⟩,⟨true,22855781⟩⟩, ⟨⟨true,11859⟩,⟨true,11614⟩⟩,
    ⟨⟨false,30106⟩,⟨false,30108⟩⟩, ⟨⟨false,13⟩,⟨false,15⟩⟩, ⟨⟨true,22⟩,⟨true,21⟩⟩,
    ⟨⟨true,1⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3611985865895⟩,⟨false,3612008833764⟩⟩,
    ⟨⟨false,128647969345⟩,⟨false,128648062448⟩⟩, ⟨⟨false,446666056⟩,⟨false,446850250⟩⟩,
    ⟨⟨true,20126875⟩,⟨true,20124833⟩⟩, ⟨⟨true,494401⟩,⟨true,494223⟩⟩,
    ⟨⟨false,23557⟩,⟨false,23567⟩⟩, ⟨⟨false,538⟩,⟨false,542⟩⟩, ⟨⟨true,15⟩,⟨true,13⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,491627957996⟩,⟨false,491782912149⟩⟩, [
        ⟨⟨false,489702252726⟩,⟨false,489857756603⟩⟩,
        ⟨⟨true,42606995449⟩,⟨true,42579711238⟩⟩, ⟨⟨false,3840513505⟩,⟨false,3843982293⟩⟩,
        ⟨⟨true,358577104⟩,⟨true,358007660⟩⟩, ⟨⟨false,34353277⟩,⟨false,34438704⟩⟩,
        ⟨⟨true,3390977⟩,⟨true,3378851⟩⟩, ⟨⟨false,339270⟩,⟨false,340957⟩⟩,
        ⟨⟨true,34896⟩,⟨true,34644⟩⟩, ⟨⟨false,3575⟩,⟨false,3638⟩⟩, ⟨⟨true,403⟩,⟨true,353⟩⟩,
        ⟨⟨false,20⟩,⟨false,68⟩⟩, ⟨⟨true,33⟩,⟨false,15⟩⟩], [
        ⟨⟨false,491627957996⟩,⟨false,491782912149⟩⟩,
        ⟨⟨true,42786521047⟩,⟨true,42759325657⟩⟩, ⟨⟨false,3857741574⟩,⟨false,3861235385⟩⟩,
        ⟨⟨true,360275975⟩,⟨true,359702413⟩⟩, ⟨⟨false,34523483⟩,⟨false,34609514⟩⟩,
        ⟨⟨true,3408449⟩,⟨true,3396241⟩⟩, ⟨⟨false,341075⟩,⟨false,342767⟩⟩,
        ⟨⟨true,35088⟩,⟨true,34834⟩⟩, ⟨⟨false,3592⟩,⟨false,3662⟩⟩, ⟨⟨true,405⟩,⟨true,357⟩⟩,
        ⟨⟨false,20⟩,⟨false,68⟩⟩, ⟨⟨true,33⟩,⟨false,15⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1034084711761⟩,⟨false,1034310371388⟩⟩, [
        ⟨⟨false,1031853239758⟩,⟨false,1032080298063⟩⟩,
        ⟨⟨true,58353770305⟩,⟨true,58311403449⟩⟩, ⟨⟨false,4449951027⟩,⟨false,4455291770⟩⟩,
        ⟨⟨true,385322189⟩,⟨true,384603303⟩⟩, ⟨⟨false,35591477⟩,⟨false,35688048⟩⟩,
        ⟨⟨true,3451833⟩,⟨true,3438869⟩⟩, ⟨⟨false,342245⟩,⟨false,344027⟩⟩,
        ⟨⟨true,35077⟩,⟨true,34776⟩⟩, ⟨⟨false,3565⟩,⟨false,3676⟩⟩, ⟨⟨true,435⟩,⟨true,337⟩⟩,
        ⟨⟨false,4⟩,⟨false,100⟩⟩, ⟨⟨true,65⟩,⟨false,31⟩⟩], [
        ⟨⟨false,1034084711761⟩,⟨false,1034310371388⟩⟩,
        ⟨⟨true,58546610062⟩,⟨true,58504389177⟩⟩, ⟨⟨false,4467799548⟩,⟨false,4473168939⟩⟩,
        ⟨⟨true,387051432⟩,⟨true,386328158⟩⟩, ⟨⟨false,35763185⟩,⟨false,35860380⟩⟩,
        ⟨⟨true,3469382⟩,⟨true,3456334⟩⟩, ⟨⟨false,344054⟩,⟨false,345840⟩⟩,
        ⟨⟨true,35271⟩,⟨true,34966⟩⟩, ⟨⟨false,3582⟩,⟨false,3700⟩⟩, ⟨⟨true,437⟩,⟨true,341⟩⟩,
        ⟨⟨false,4⟩,⟨false,100⟩⟩, ⟨⟨true,65⟩,⟨false,31⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,1571531717193⟩,⟨false,1571826950625⟩⟩, [
        ⟨⟨false,1568998607900⟩,⟨false,1569296071026⟩⟩,
        ⟨⟨true,42812883543⟩,⟨true,42755229735⟩⟩, ⟨⟨false,5051171313⟩,⟨false,5058345719⟩⟩,
        ⟨⟨true,359104780⟩,⟨true,358239319⟩⟩, ⟨⟨false,36811547⟩,⟨false,36919054⟩⟩,
        ⟨⟨true,3392707⟩,⟨true,3378922⟩⟩, ⟨⟨false,345175⟩,⟨false,347051⟩⟩,
        ⟨⟨true,34946⟩,⟨true,34597⟩⟩, ⟨⟨false,3555⟩,⟨false,3714⟩⟩, ⟨⟨true,451⟩,⟨true,305⟩⟩,
        ⟨⟨true,12⟩,⟨false,132⟩⟩, ⟨⟨true,81⟩,⟨false,63⟩⟩], [
        ⟨⟨false,1571531717193⟩,⟨false,1571826950625⟩⟩,
        ⟨⟨true,42992542341⟩,⟨true,42935090846⟩⟩, ⟨⟨false,5069631209⟩,⟨false,5076837796⟩⟩,
        ⟨⟨true,360804373⟩,⟨true,359934255⟩⟩, ⟨⟨false,36984733⟩,⟨false,37092887⟩⟩,
        ⟨⟨true,3410179⟩,⟨true,3396313⟩⟩, ⟨⟨false,346988⟩,⟨false,348868⟩⟩,
        ⟨⟨true,35140⟩,⟨true,34787⟩⟩, ⟨⟨false,3572⟩,⟨false,3738⟩⟩, ⟨⟨true,453⟩,⟨true,309⟩⟩,
        ⟨⟨true,12⟩,⟨false,132⟩⟩, ⟨⟨true,81⟩,⟨false,63⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2049663932255⟩,⟨false,2050108816772⟩⟩, [
        ⟨⟨false,2045260725034⟩,⟨false,2045708351049⟩⟩,
        ⟨⟨true,1433832430⟩,⟨true,1349412846⟩⟩, ⟨⟨false,8780836841⟩,⟨false,8791337464⟩⟩,
        ⟨⟨true,11633614⟩,⟨true,10221383⟩⟩, ⟨⟨false,70138159⟩,⟨false,70327835⟩⟩,
        ⟨⟨true,115990⟩,⟨true,90526⟩⟩, ⟨⟨false,674107⟩,⟨false,677610⟩⟩,
        ⟨⟨true,1362⟩,⟨true,770⟩⟩, ⟨⟨false,7017⟩,⟨false,7238⟩⟩, ⟨⟨true,108⟩,⟨false,87⟩⟩,
        ⟨⟨false,5⟩,⟨false,198⟩⟩, ⟨⟨true,96⟩,⟨false,96⟩⟩], [
        ⟨⟨false,2049663932255⟩,⟨false,2050108816772⟩⟩,
        ⟨⟨true,1439166382⟩,⟨true,1355032251⟩⟩, ⟨⟨false,8816011471⟩,⟨false,8826565081⟩⟩,
        ⟨⟨true,11689678⟩,⟨true,10268852⟩⟩, ⟨⟨false,70476361⟩,⟨false,70667273⟩⟩,
        ⟨⟨true,116605⟩,⟨true,90979⟩⟩, ⟨⟨false,677669⟩,⟨false,681183⟩⟩,
        ⟨⟨true,1376⟩,⟨true,774⟩⟩, ⟨⟨false,7053⟩,⟨false,7283⟩⟩, ⟨⟨true,108⟩,⟨false,84⟩⟩,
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
    ⟨true, ⟨⟨false,954060600067⟩,⟨false,954365869269⟩⟩, [
        ⟨⟨false,950152298688⟩,⟨false,950459884385⟩⟩,
        ⟨⟨true,84643751423⟩,⟨true,84587493096⟩⟩, ⟨⟨false,7791244653⟩,⟨false,7801182190⟩⟩,
        ⟨⟨true,741178525⟩,⟨true,739624558⟩⟩, ⟨⟨false,72059259⟩,⟨false,72284506⟩⟩,
        ⟨⟨true,7206982⟩,⟨true,7175775⟩⟩, ⟨⟨false,727689⟩,⟨false,731916⟩⟩,
        ⟨⟨true,75490⟩,⟨true,74900⟩⟩, ⟨⟨false,7795⟩,⟨false,7902⟩⟩, ⟨⟨true,855⟩,⟨true,804⟩⟩,
        ⟨⟨false,65⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,10⟩⟩], [
        ⟨⟨false,954060600067⟩,⟨false,954365869269⟩⟩,
        ⟨⟨true,85015061062⟩,⟨true,84958385890⟩⟩, ⟨⟨false,7827384083⟩,⟨false,7837397409⟩⟩,
        ⟨⟨true,744789476⟩,⟨true,743223817⟩⟩, ⟨⟨false,72424308⟩,⟨false,72651226⟩⟩,
        ⟨⟨true,7244797⟩,⟨true,7213361⟩⟩, ⟨⟨false,731608⟩,⟨false,735865⟩⟩,
        ⟨⟨true,75904⟩,⟨true,75314⟩⟩, ⟨⟨false,7838⟩,⟨false,7944⟩⟩, ⟨⟨true,858⟩,⟨true,809⟩⟩,
        ⟨⟨false,65⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,10⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,1634906088383⟩,⟨false,1635295436735⟩⟩, [
        ⟨⟨false,1630565143802⟩,⟨false,1630956172674⟩⟩,
        ⟨⟨true,106098605136⟩,⟨true,106014563044⟩⟩, ⟨⟨false,8655092983⟩,⟨false,8668257102⟩⟩,
        ⟨⟨true,780099324⟩,⟨true,778291478⟩⟩, ⟨⟨false,73892504⟩,⟨false,74136522⟩⟩,
        ⟨⟨true,7298485⟩,⟨true,7265906⟩⟩, ⟨⟨false,732218⟩,⟨false,736575⟩⟩,
        ⟨⟨true,75754⟩,⟨true,75115⟩⟩, ⟨⟨false,7788⟩,⟨false,7943⟩⟩, ⟨⟨true,887⟩,⟨true,788⟩⟩,
        ⟨⟨false,49⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,26⟩⟩], [
        ⟨⟨false,1634906088383⟩,⟨false,1635295436735⟩⟩,
        ⟨⟨true,106489363007⟩,⟨true,106404824167⟩⟩, ⟨⟨false,8692150865⟩,⟨false,8705397646⟩⟩,
        ⟨⟨true,783755977⟩,⟨true,781935910⟩⟩, ⟨⟨false,74259831⟩,⟨false,74505560⟩⟩,
        ⟨⟨true,7336418⟩,⟨true,7303611⟩⟩, ⟨⟨false,736144⟩,⟨false,740531⟩⟩,
        ⟨⟨true,76168⟩,⟨true,75529⟩⟩, ⟨⟨false,7831⟩,⟨false,7985⟩⟩, ⟨⟨true,890⟩,⟨true,793⟩⟩,
        ⟨⟨false,49⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,26⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,2069994075984⟩,⟨false,2070445072315⟩⟩, [
        ⟨⟨false,2065439694584⟩,⟨false,2065892341555⟩⟩,
        ⟨⟨true,94604344481⟩,⟨true,94501653502⟩⟩, ⟨⟨false,9081214645⟩,⟨false,9095527970⟩⟩,
        ⟨⟨true,762016261⟩,⟨true,760115884⟩⟩, ⟨⟨false,74717961⟩,⟨false,74968926⟩⟩,
        ⟨⟨true,7259072⟩,⟨true,7225962⟩⟩, ⟨⟨false,734143⟩,⟨false,738572⟩⟩,
        ⟨⟨true,75676⟩,⟨true,74989⟩⟩, ⟨⟨false,7775⟩,⟨false,7978⟩⟩, ⟨⟨true,903⟩,⟨true,756⟩⟩,
        ⟨⟨false,33⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,58⟩⟩], [
        ⟨⟨false,2069994075984⟩,⟨false,2070445072315⟩⟩,
        ⟨⟨true,94986016587⟩,⟨true,94882861146⟩⟩, ⟨⟨false,9118686258⟩,⟨false,9133084201⟩⟩,
        ⟨⟨true,765653143⟩,⟨true,763740388⟩⟩, ⟨⟨false,75086262⟩,⟨false,75338948⟩⟩,
        ⟨⟨true,7296955⟩,⟨true,7263617⟩⟩, ⟨⟨false,738070⟩,⟨false,742531⟩⟩,
        ⟨⟨true,76090⟩,⟨true,75403⟩⟩, ⟨⟨false,7818⟩,⟨false,8020⟩⟩, ⟨⟨true,906⟩,⟨true,761⟩⟩,
        ⟨⟨false,33⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,58⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,2318969679884⟩,⟨false,2319516869860⟩⟩, [
        ⟨⟨false,2313486241715⟩,⟨false,2314035392868⟩⟩,
        ⟨⟨true,73576681115⟩,⟨true,73458014687⟩⟩, ⟨⟨false,10934105004⟩,⟨false,10950243324⟩⟩,
        ⟨⟨true,592779349⟩,⟨true,590660646⟩⟩, ⟨⟨false,90676785⟩,⟨false,90960989⟩⟩,
        ⟨⟨true,5711798⟩,⟨true,5673846⟩⟩, ⟨⟨false,887718⟩,⟨false,892848⟩⟩,
        ⟨⟨true,60144⟩,⟨true,59335⟩⟩, ⟨⟨false,9357⟩,⟨false,9610⟩⟩, ⟨⟨true,761⟩,⟨true,565⟩⟩,
        ⟨⟨false,29⟩,⟨false,223⟩⟩, ⟨⟨true,102⟩,⟨false,90⟩⟩], [
        ⟨⟨false,2318969679884⟩,⟨false,2319516869860⟩⟩,
        ⟨⟨true,73873481445⟩,⟨true,73754359979⟩⟩, ⟨⟨false,10979585269⟩,⟨false,10995804896⟩⟩,
        ⟨⟨true,595639863⟩,⟨true,593507916⟩⟩, ⟨⟨false,91122142⟩,⟨false,91408283⟩⟩,
        ⟨⟨true,5741878⟩,⟨true,5703666⟩⟩, ⟨⟨false,892450⟩,⟨false,897617⟩⟩,
        ⟨⟨true,60476⟩,⟨true,59663⟩⟩, ⟨⟨false,9407⟩,⟨false,9662⟩⟩, ⟨⟨true,763⟩,⟨true,568⟩⟩,
        ⟨⟨false,29⟩,⟨false,223⟩⟩, ⟨⟨true,102⟩,⟨false,90⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
        (hz : (⟨⟨false,824633720832⟩,⟨false,841813590016⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 0 bands d0 d1 θ :=
    enclose (p := 0) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,824633720832⟩,⟨false,841813590016⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P0Z24B0
