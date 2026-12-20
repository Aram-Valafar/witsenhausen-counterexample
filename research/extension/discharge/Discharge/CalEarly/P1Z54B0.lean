import Discharge.CalEarly.P1Z54D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z54B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P1Z54D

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

private def midA : Iv := ⟨⟨false,7376831364901⟩,⟨false,7378461966514⟩⟩
private def halfA : Iv := ⟨⟨false,3667373934785⟩,⟨false,3667393689678⟩⟩
private def midB : Iv := ⟨⟨false,14844404327564⟩,⟨false,14846093634437⟩⟩
private def halfB : Iv := ⟨⟨false,3800199027873⟩,⟨false,3800237978248⟩⟩
private def midDiff : Iv := ⟨⟨true,7467631667923⟩,⟨true,7467572962660⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3709414534693⟩,⟨true,3709381795656⟩⟩,
    ⟨⟨false,128646049336⟩,⟨false,128646094351⟩⟩, ⟨⟨false,442820846⟩,⟨false,442912816⟩⟩,
    ⟨⟨true,20169527⟩,⟨true,20168507⟩⟩, ⟨⟨true,490766⟩,⟨true,490675⟩⟩,
    ⟨⟨false,23656⟩,⟨false,23663⟩⟩, ⟨⟨false,536⟩,⟨false,539⟩⟩, ⟨⟨true,15⟩,⟨true,13⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3709382334014⟩,⟨false,3709414010163⟩⟩,
    ⟨⟨false,129435968571⟩,⟨false,129436317800⟩⟩, ⟨⟨false,825899765⟩,⟨false,825979433⟩⟩,
    ⟨⟨true,15642221⟩,⟨true,15641383⟩⟩, ⟨⟨true,778247⟩,⟨true,778190⟩⟩,
    ⟨⟨false,14863⟩,⟨false,14869⟩⟩, ⟨⟨false,820⟩,⟨false,824⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,947949825327⟩,⟨false,948107064327⟩⟩, [
        ⟨⟨false,944069934318⟩,⟨false,944230919413⟩⟩,
        ⟨⟨true,84049733391⟩,⟨true,83999123533⟩⟩, ⟨⟨false,7733089486⟩,⟨false,7743134914⟩⟩,
        ⟨⟨true,735380149⟩,⟨true,733761277⟩⟩, ⟨⟨false,71457573⟩,⟨false,71694080⟩⟩,
        ⟨⟨true,7145863⟩,⟨true,7113073⟩⟩, ⟨⟨false,721071⟩,⟨false,725499⟩⟩,
        ⟨⟨true,74806⟩,⟨true,74193⟩⟩, ⟨⟨false,7716⟩,⟨false,7825⟩⟩, ⟨⟨true,843⟩,⟨true,792⟩⟩,
        ⟨⟨false,64⟩,⟨false,114⟩⟩, ⟨⟨true,38⟩,⟨false,11⟩⟩], [
        ⟨⟨false,947949825327⟩,⟨false,948107064327⟩⟩,
        ⟨⟨true,84418069078⟩,⟨true,84367143920⟩⟩, ⟨⟨false,7768933584⟩,⟨false,7779047771⟩⟩,
        ⟨⟨true,738959840⟩,⟨true,737329712⟩⟩, ⟨⟨false,71819363⟩,⟨false,72057521⟩⟩,
        ⟨⟨true,7183332⟩,⟨true,7150313⟩⟩, ⟨⟨false,724951⟩,⟨false,729413⟩⟩,
        ⟨⟨true,75222⟩,⟨true,74602⟩⟩, ⟨⟨false,7758⟩,⟨false,7868⟩⟩, ⟨⟨true,853⟩,⟨true,795⟩⟩,
        ⟨⟨false,64⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,11⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1627259955645⟩,⟨false,1627463569325⟩⟩, [
        ⟨⟨false,1622949296636⟩,⟨false,1623156289355⟩⟩,
        ⟨⟨true,105424776517⟩,⟨true,105342086335⟩⟩, ⟨⟨false,8592775451⟩,⟨false,8606338887⟩⟩,
        ⟨⟨true,774103814⟩,⟨true,772212984⟩⟩, ⟨⟨false,73279368⟩,⟨false,73535733⟩⟩,
        ⟨⟨true,7236809⟩,⟨true,7202585⟩⟩, ⟨⟨false,725566⟩,⟨false,730128⟩⟩,
        ⟨⟨true,75068⟩,⟨true,74406⟩⟩, ⟨⟨false,7709⟩,⟨false,7866⟩⟩, ⟨⟨true,875⟩,⟨true,776⟩⟩,
        ⟨⟨false,48⟩,⟨false,146⟩⟩, ⟨⟨true,70⟩,⟨false,27⟩⟩], [
        ⟨⟨false,1627259955645⟩,⟨false,1627463569325⟩⟩,
        ⟨⟨true,105812454324⟩,⟨true,105729374839⟩⟩, ⟨⟨false,8629532600⟩,⟨false,8643171552⟩⟩,
        ⟨⟨true,777728913⟩,⟨true,775826301⟩⟩, ⟨⟨false,73643422⟩,⟨false,73901472⟩⟩,
        ⟨⟨true,7274398⟩,⟨true,7239939⟩⟩, ⟨⟨false,729453⟩,⟨false,734047⟩⟩,
        ⟨⟨true,75484⟩,⟨true,74815⟩⟩, ⟨⟨false,7751⟩,⟨false,7909⟩⟩, ⟨⟨true,885⟩,⟨true,779⟩⟩,
        ⟨⟨false,48⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,27⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2063221891240⟩,⟨false,2063466304161⟩⟩, [
        ⟨⟨false,2058696748313⟩,⟨false,2058944626945⟩⟩,
        ⟨⟨true,93888201685⟩,⟨true,93783795664⟩⟩, ⟨⟨false,9020785180⟩,⟨false,9035674496⟩⟩,
        ⟨⟨true,755929737⟩,⟨true,753936003⟩⟩, ⟨⟨false,74109412⟩,⟨false,74373339⟩⟩,
        ⟨⟨true,7197156⟩,⟨true,7162366⟩⟩, ⟨⟨false,727502⟩,⟨false,732139⟩⟩,
        ⟨⟨true,74990⟩,⟨true,74279⟩⟩, ⟨⟨false,7696⟩,⟨false,7901⟩⟩, ⟨⟨true,891⟩,⟨true,744⟩⟩,
        ⟨⟨false,32⟩,⟨false,178⟩⟩, ⟨⟨true,86⟩,⟨false,59⟩⟩], [
        ⟨⟨false,2063221891240⟩,⟨false,2063466304161⟩⟩,
        ⟨⟨true,94266744198⟩,⟨true,94161983959⟩⟩, ⟨⟨false,9057958520⟩,⟨false,9072925287⟩⟩,
        ⟨⟨true,759534938⟩,⟨true,757529265⟩⟩, ⟨⟨false,74474447⟩,⟨false,74740069⟩⟩,
        ⟨⟨true,7234698⟩,⟨true,7199668⟩⟩, ⟨⟨false,731391⟩,⟨false,736062⟩⟩,
        ⟨⟨true,75405⟩,⟨true,74688⟩⟩, ⟨⟨false,7738⟩,⟨false,7944⟩⟩, ⟨⟨true,901⟩,⟨true,747⟩⟩,
        ⟨⟨false,32⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,59⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2313790041351⟩,⟨false,2314093612858⟩⟩, [
        ⟨⟨false,2308328862125⟩,⟨false,2308636546176⟩⟩,
        ⟨⟨true,72716124817⟩,⟨true,72596696718⟩⟩, ⟨⟨false,10887223080⟩,⟨false,10904022304⟩⟩,
        ⟨⟨true,585387378⟩,⟨true,583152179⟩⟩, ⟨⟨false,90197119⟩,⟨false,90497896⟩⟩,
        ⟨⟨true,5636881⟩,⟨true,5596767⟩⟩, ⟨⟨false,882413⟩,⟨false,887815⟩⟩,
        ⟨⟨true,59317⟩,⟨true,58476⟩⟩, ⟨⟨false,9291⟩,⟨false,9550⟩⟩, ⟨⟨true,746⟩,⟨true,551⟩⟩,
        ⟨⟨false,28⟩,⟨false,223⟩⟩, ⟨⟨true,102⟩,⟨false,91⟩⟩], [
        ⟨⟨false,2313790041351⟩,⟨false,2314093612858⟩⟩,
        ⟨⟨true,73009124076⟩,⟨true,72889373811⟩⟩, ⟨⟨false,10932471294⟩,⟨false,10949343239⟩⟩,
        ⟨⟨true,588209549⟩,⟨true,585961594⟩⟩, ⟨⟨false,90639895⟩,⟨false,90942581⟩⟩,
        ⟨⟨true,5666550⟩,⟨true,5626164⟩⟩, ⟨⟨false,887112⟩,⟨false,892551⟩⟩,
        ⟨⟨true,59646⟩,⟨true,58801⟩⟩, ⟨⟨false,9343⟩,⟨false,9601⟩⟩, ⟨⟨true,755⟩,⟨true,553⟩⟩,
        ⟨⟨false,28⟩,⟨false,224⟩⟩, ⟨⟨true,102⟩,⟨false,91⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
    ⟨true, ⟨⟨false,1984926967553⟩,⟨false,1985582049790⟩⟩, [
        ⟨⟨false,1976328487417⟩,⟨false,1976979240466⟩⟩,
        ⟨⟨true,181397156862⟩,⟨true,181222393692⟩⟩,
        ⟨⟨false,17144059896⟩,⟨false,17175347928⟩⟩, ⟨⟨true,1671146924⟩,⟨true,1666330188⟩⟩,
        ⟨⟨false,165712494⟩,⟨false,166400701⟩⟩, ⟨⟨true,16891879⟩,⟨true,16797562⟩⟩,
        ⟨⟨false,1729822⟩,⟨false,1742448⟩⟩, ⟨⟨true,182157⟩,⟨true,180464⟩⟩,
        ⟨⟨false,19016⟩,⟨false,19270⟩⟩, ⟨⟨true,2074⟩,⟨true,2005⟩⟩,
        ⟨⟨false,194⟩,⟨false,245⟩⟩, ⟨⟨true,52⟩,⟨true,2⟩⟩], [
        ⟨⟨false,1984926967553⟩,⟨false,1985582049790⟩⟩,
        ⟨⟨true,182234275821⟩,⟨true,182058231778⟩⟩,
        ⟨⟨false,17227191742⟩,⟨false,17258707471⟩⟩, ⟨⟨true,1679609373⟩,⟨true,1674757868⟩⟩,
        ⟨⟨false,166580489⟩,⟨false,167273634⟩⟩, ⟨⟨true,16983130⟩,⟨true,16888132⟩⟩,
        ⟨⟨false,1739374⟩,⟨false,1752091⟩⟩, ⟨⟨true,183183⟩,⟨true,181484⟩⟩,
        ⟨⟨false,19128⟩,⟨false,19379⟩⟩, ⟨⟨true,2087⟩,⟨true,2017⟩⟩,
        ⟨⟨false,196⟩,⟨false,246⟩⟩, ⟨⟨true,52⟩,⟨true,2⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,2871586672524⟩,⟨false,2872489626981⟩⟩, [
        ⟨⟨false,2862348189182⟩,⟨false,2863245681220⟩⟩,
        ⟨⟨true,211774148276⟩,⟨true,211534830625⟩⟩,
        ⟨⟨false,18421331064⟩,⟨false,18458917708⟩⟩, ⟨⟨true,1730545097⟩,⟨true,1725241986⟩⟩,
        ⟨⟨false,168570551⟩,⟨false,169294352⟩⟩, ⟨⟨true,17037654⟩,⟨true,16940780⟩⟩,
        ⟨⟨false,1737148⟩,⟨false,1749988⟩⟩, ⟨⟨true,182575⟩,⟨true,180829⟩⟩,
        ⟨⟨false,19017⟩,⟨false,19319⟩⟩, ⟨⟨true,2106⟩,⟨true,1989⟩⟩,
        ⟨⟨false,178⟩,⟨false,277⟩⟩, ⟨⟨true,84⟩,⟨false,14⟩⟩], [
        ⟨⟨false,2871586672524⟩,⟨false,2872489626981⟩⟩,
        ⟨⟨true,212640934782⟩,⟨true,212400192262⟩⟩,
        ⟨⟨false,18505895542⟩,⟨false,18543722332⟩⟩, ⟨⟨true,1739080320⟩,⟨true,1733741485⟩⟩,
        ⟨⟨false,169442227⟩,⟨false,170171040⟩⟩, ⟨⟨true,17129106⟩,⟨true,17031541⟩⟩,
        ⟨⟨false,1746710⟩,⟨false,1759639⟩⟩, ⟨⟨true,183602⟩,⟨true,181849⟩⟩,
        ⟨⟨false,19129⟩,⟨false,19428⟩⟩, ⟨⟨true,2119⟩,⟨true,2001⟩⟩,
        ⟨⟨false,180⟩,⟨false,278⟩⟩, ⟨⟨true,84⟩,⟨false,14⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,3223438148776⟩,⟨false,3224459438439⟩⟩, [
        ⟨⟨false,3214049576867⟩,⟨false,3215065570431⟩⟩,
        ⟨⟨true,203341426683⟩,⟨true,203079757319⟩⟩,
        ⟨⟨false,18720701888⟩,⟨false,18759288817⟩⟩, ⟨⟨true,1718152686⟩,⟨true,1712783821⟩⟩,
        ⟨⟨false,169127480⟩,⟨false,169856111⟩⟩, ⟨⟨true,17011338⟩,⟨true,16914087⟩⟩,
        ⟨⟨false,1738418⟩,⟨false,1751323⟩⟩, ⟨⟨true,182529⟩,⟨true,180735⟩⟩,
        ⟨⟨false,19002⟩,⟨false,19352⟩⟩, ⟨⟨true,2122⟩,⟨true,1957⟩⟩,
        ⟨⟨false,162⟩,⟨false,309⟩⟩, ⟨⟨true,100⟩,⟨false,46⟩⟩], [
        ⟨⟨false,3223438148776⟩,⟨false,3224459438439⟩⟩,
        ⟨⟨true,204201986849⟩,⟨true,203938913386⟩⟩,
        ⟨⟨false,18805546546⟩,⟨false,18844372927⟩⟩, ⟨⟨true,1726674687⟩,⟨true,1721270018⟩⟩,
        ⟨⟨false,169999805⟩,⟨false,170733451⟩⟩, ⟨⟨true,17102757⟩,⟨true,17004812⟩⟩,
        ⟨⟨false,1747981⟩,⟨false,1760976⟩⟩, ⟨⟨true,183556⟩,⟨true,181755⟩⟩,
        ⟨⟨false,19114⟩,⟨false,19461⟩⟩, ⟨⟨true,2135⟩,⟨true,1969⟩⟩,
        ⟨⟨false,164⟩,⟨false,310⟩⟩, ⟨⟨true,100⟩,⟨false,46⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,3347471446432⟩,⟨false,3348559445961⟩⟩, [
        ⟨⟨false,3337638882764⟩,⟨false,3338721973879⟩⟩,
        ⟨⟨true,193087002782⟩,⟨true,192817907724⟩⟩,
        ⟨⟨false,19605888151⟩,⟨false,19645597647⟩⟩, ⟨⟨true,1638760434⟩,⟨true,1633266533⟩⟩,
        ⟨⟨false,176501588⟩,⟨false,177245506⟩⟩, ⟨⟨true,16304978⟩,⟨true,16205546⟩⟩,
        ⟨⟨false,1807893⟩,⟨false,1821128⟩⟩, ⟨⟨true,175554⟩,⟨true,173685⟩⟩,
        ⟨⟨false,19695⟩,⟨false,20096⟩⟩, ⟨⟨true,2070⟩,⟨true,1857⟩⟩,
        ⟨⟨false,149⟩,⟨false,344⟩⟩, ⟨⟨true,116⟩,⟨false,78⟩⟩], [
        ⟨⟨false,3347471446432⟩,⟨false,3348559445961⟩⟩,
        ⟨⟨true,193907744593⟩,⟨true,193637250237⟩⟩,
        ⟨⟨false,19694432664⟩,⟨false,19734381090⟩⟩, ⟨⟨true,1646927811⟩,⟨true,1641398150⟩⟩,
        ⟨⟨false,177408801⟩,⟨false,178157776⟩⟩, ⟨⟨true,16392883⟩,⟨true,16292753⟩⟩,
        ⟨⟨false,1817818⟩,⟨false,1831139⟩⟩, ⟨⟨true,176543⟩,⟨true,174669⟩⟩,
        ⟨⟨false,19814⟩,⟨false,20210⟩⟩, ⟨⟨true,2083⟩,⟨true,1869⟩⟩,
        ⟨⟨false,152⟩,⟨false,346⟩⟩, ⟨⟨true,116⟩,⟨false,78⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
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
        (hz : (⟨⟨false,463856467968⟩,⟨false,472446402560⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 1 bands d0 d1 θ :=
    enclose (p := 1) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,463856467968⟩,⟨false,472446402560⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z54B0
