import Discharge.CalEarly.P0Z28D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P0Z28B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P0Z28D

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

private def midA : Iv := ⟨⟨false,183609851904⟩,⟨false,186831077376⟩⟩
private def halfA : Iv := ⟨⟨false,3622505980458⟩,⟨false,3622506967917⟩⟩
private def midB : Iv := ⟨⟨false,7474682776827⟩,⟨false,7477945027654⟩⟩
private def halfB : Iv := ⟨⟨false,3668566944464⟩,⟨false,3668606982363⟩⟩
private def midDiff : Iv := ⟨⟨true,7291113950278⟩,⟨true,7291072924923⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3612216486754⟩,⟨true,3612193339738⟩⟩,
    ⟨⟨false,128620068766⟩,⟨false,128620070079⟩⟩, ⟨⟨false,11413825⟩,⟨false,11614084⟩⟩,
    ⟨⟨true,22855279⟩,⟨true,22855207⟩⟩, ⟨⟨true,14036⟩,⟨true,13791⟩⟩,
    ⟨⟨false,30104⟩,⟨false,30107⟩⟩, ⟨⟨false,16⟩,⟨false,18⟩⟩, ⟨⟨true,22⟩,⟨true,21⟩⟩,
    ⟨⟨true,1⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3612193342857⟩,⟨false,3612216502986⟩⟩,
    ⟨⟨false,128648812186⟩,⟨false,128648906629⟩⟩, ⟨⟨false,448312402⟩,⟨false,448496707⟩⟩,
    ⟨⟨true,20108548⟩,⟨true,20106502⟩⟩, ⟨⟨true,495917⟩,⟨true,495739⟩⟩,
    ⟨⟨false,23518⟩,⟨false,23527⟩⟩, ⟨⟨false,539⟩,⟨false,543⟩⟩, ⟨⟨true,15⟩,⟨true,13⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,492899754110⟩,⟨false,493055209053⟩⟩, [
        ⟨⟨false,490967823575⟩,⟨false,491123837737⟩⟩,
        ⟨⟨true,42731430073⟩,⟨true,42704023472⟩⟩, ⟨⟨false,3852908542⟩,⟨false,3856404267⟩⟩,
        ⟨⟨true,359838103⟩,⟨true,359264609⟩⟩, ⟨⟨false,34482861⟩,⟨false,34568857⟩⟩,
        ⟨⟨true,3404617⟩,⟨true,3392418⟩⟩, ⟨⟨false,340713⟩,⟨false,342404⟩⟩,
        ⟨⟨true,35054⟩,⟨true,34796⟩⟩, ⟨⟨false,3588⟩,⟨false,3656⟩⟩, ⟨⟨true,405⟩,⟨true,357⟩⟩,
        ⟨⟨false,20⟩,⟨false,68⟩⟩, ⟨⟨true,33⟩,⟨false,15⟩⟩], [
        ⟨⟨false,492899754110⟩,⟨false,493055209053⟩⟩,
        ⟨⟨true,42911586453⟩,⟨true,42884269487⟩⟩, ⟨⟨false,3870201665⟩,⟨false,3873722536⟩⟩,
        ⟨⟨true,361543799⟩,⟨true,360966172⟩⟩, ⟨⟨false,34653790⟩,⟨false,34740392⟩⟩,
        ⟨⟨true,3422172⟩,⟨true,3409883⟩⟩, ⟨⟨false,342521⟩,⟨false,344227⟩⟩,
        ⟨⟨true,35240⟩,⟨true,34989⟩⟩, ⟨⟨false,3610⟩,⟨false,3675⟩⟩, ⟨⟨true,406⟩,⟨true,358⟩⟩,
        ⟨⟨false,20⟩,⟨false,68⟩⟩, ⟨⟨true,33⟩,⟨false,15⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1035824454051⟩,⟨false,1036050715655⟩⟩, [
        ⟨⟨false,1033586008219⟩,⟨false,1033813682136⟩⟩,
        ⟨⟨true,58508482820⟩,⟨true,58465930661⟩⟩, ⟨⟨false,4463833677⟩,⟨false,4469210038⟩⟩,
        ⟨⟨true,386661034⟩,⟨true,385937438⟩⟩, ⟨⟨false,35725193⟩,⟨false,35822379⟩⟩,
        ⟨⟨true,3465699⟩,⟨true,3452662⟩⟩, ⟨⟨false,343700⟩,⟨false,345486⟩⟩,
        ⟨⟨true,35237⟩,⟨true,34929⟩⟩, ⟨⟨false,3578⟩,⟨false,3694⟩⟩, ⟨⟨true,437⟩,⟨true,341⟩⟩,
        ⟨⟨false,4⟩,⟨false,100⟩⟩, ⟨⟨true,65⟩,⟨false,31⟩⟩], [
        ⟨⟨false,1035824454051⟩,⟨false,1036050715655⟩⟩,
        ⟨⟨true,58701992040⟩,⟨true,58659586878⟩⟩, ⟨⟨false,4481749327⟩,⟨false,4487154467⟩⟩,
        ⟨⟨true,388397219⟩,⟨true,387669212⟩⟩, ⟨⟨false,35897629⟩,⟨false,35995440⟩⟩,
        ⟨⟨true,3483333⟩,⟨true,3470203⟩⟩, ⟨⟨false,345513⟩,⟨false,347313⟩⟩,
        ⟨⟨true,35423⟩,⟨true,35123⟩⟩, ⟨⟨false,3600⟩,⟨false,3713⟩⟩, ⟨⟨true,438⟩,⟨true,342⟩⟩,
        ⟨⟨false,4⟩,⟨false,100⟩⟩, ⟨⟨true,65⟩,⟨false,31⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,1572809731548⟩,⟨false,1573105458041⟩⟩, [
        ⟨⟨false,1570270383374⟩,⟨false,1570568353616⟩⟩,
        ⟨⟨true,42997493333⟩,⟨true,42939560037⟩⟩, ⟨⟨false,5063584479⟩,⟨false,5070794901⟩⟩,
        ⟨⟨true,360519804⟩,⟨true,359649761⟩⟩, ⟨⟨false,36941189⟩,⟨false,37049297⟩⟩,
        ⟨⟨true,3406794⟩,⟨true,3392943⟩⟩, ⟨⟨false,346620⟩,⟨false,348498⟩⟩,
        ⟨⟨true,35106⟩,⟨true,34750⟩⟩, ⟨⟨false,3568⟩,⟨false,3732⟩⟩, ⟨⟨true,453⟩,⟨true,309⟩⟩,
        ⟨⟨true,12⟩,⟨false,132⟩⟩, ⟨⟨true,81⟩,⟨false,63⟩⟩], [
        ⟨⟨false,1572809731548⟩,⟨false,1573105458041⟩⟩,
        ⟨⟨true,43177859801⟩,⟨true,43120129727⟩⟩, ⟨⟨false,5082109468⟩,⟨false,5089352189⟩⟩,
        ⟨⟨true,362226452⟩,⟨true,361351724⟩⟩, ⟨⟨false,37115103⟩,⟨false,37223848⟩⟩,
        ⟨⟨true,3424354⟩,⟨true,3410408⟩⟩, ⟨⟨false,348436⟩,⟨false,350327⟩⟩,
        ⟨⟨true,35292⟩,⟨true,34944⟩⟩, ⟨⟨false,3590⟩,⟨false,3751⟩⟩, ⟨⟨true,454⟩,⟨true,310⟩⟩,
        ⟨⟨true,12⟩,⟨false,132⟩⟩, ⟨⟨true,81⟩,⟨false,63⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2049709118131⟩,⟨false,2050154012956⟩⟩, [
        ⟨⟨false,2045305691443⟩,⟨false,2045753344394⟩⟩,
        ⟨⟨true,1738919102⟩,⟨true,1654203042⟩⟩, ⟨⟨false,8781240859⟩,⟨false,8791775889⟩⟩,
        ⟨⟨true,14266017⟩,⟨true,12849889⟩⟩, ⟨⟨false,70142330⟩,⟨false,70332467⟩⟩,
        ⟨⟨true,143204⟩,⟨true,117704⟩⟩, ⟨⟨false,674160⟩,⟨false,677659⟩⟩,
        ⟨⟨true,1673⟩,⟨true,1073⟩⟩, ⟨⟨false,7014⟩,⟨false,7242⟩⟩, ⟨⟨true,114⟩,⟨false,80⟩⟩,
        ⟨⟨false,5⟩,⟨false,198⟩⟩, ⟨⟨true,96⟩,⟨false,96⟩⟩], [
        ⟨⟨false,2049709118131⟩,⟨false,2050154012956⟩⟩,
        ⟨⟨true,1745571354⟩,⟨true,1661141410⟩⟩, ⟨⟨false,8816417805⟩,⟨false,8827005603⟩⟩,
        ⟨⟨true,14335716⟩,⟨true,12910982⟩⟩, ⟨⟨false,70480568⟩,⟨false,70671920⟩⟩,
        ⟨⟨true,143986⟩,⟨true,118304⟩⟩, ⟨⟨false,677715⟩,⟨false,681238⟩⟩,
        ⟨⟨true,1674⟩,⟨true,1084⟩⟩, ⟨⟨false,7058⟩,⟨false,7278⟩⟩, ⟨⟨true,111⟩,⟨false,82⟩⟩,
        ⟨⟨false,6⟩,⟨false,199⟩⟩, ⟨⟨true,96⟩,⟨false,96⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
    ⟨true, ⟨⟨false,956693776211⟩,⟨false,956999763448⟩⟩, [
        ⟨⟨false,952775744117⟩,⟨false,953084035298⟩⟩,
        ⟨⟨true,84866011453⟩,⟨true,84809329230⟩⟩, ⟨⟨false,7810642776⟩,⟨false,7820651525⟩⟩,
        ⟨⟨true,742932150⟩,⟨true,741368154⟩⟩, ⟨⟨false,72219393⟩,⟨false,72445946⟩⟩,
        ⟨⟨true,7222090⟩,⟨true,7190715⟩⟩, ⟨⟨false,729099⟩,⟨false,733345⟩⟩,
        ⟨⟨true,75625⟩,⟨true,75035⟩⟩, ⟨⟨false,7806⟩,⟨false,7913⟩⟩, ⟨⟨true,855⟩,⟨true,802⟩⟩,
        ⟨⟨false,65⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,11⟩⟩], [
        ⟨⟨false,956693776211⟩,⟨false,956999763448⟩⟩,
        ⟨⟨true,85238197953⟩,⟨true,85181097532⟩⟩, ⟨⟨false,7846862618⟩,⟨false,7856947473⟩⟩,
        ⟨⟨true,746550656⟩,⟨true,744974915⟩⟩, ⟨⟨false,72585144⟩,⟨false,72813382⟩⟩,
        ⟨⟨true,7259972⟩,⟨true,7228370⟩⟩, ⟨⟨false,733024⟩,⟨false,737301⟩⟩,
        ⟨⟨true,76041⟩,⟨true,75449⟩⟩, ⟨⟨false,7850⟩,⟨false,7959⟩⟩, ⟨⟨true,859⟩,⟨true,809⟩⟩,
        ⟨⟨false,65⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,10⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,1638199078612⟩,⟨false,1638589592356⟩⟩, [
        ⟨⟨false,1633848224357⟩,⟨false,1634240407709⟩⟩,
        ⟨⟨true,106334356379⟩,⟨true,106249685633⟩⟩, ⟨⟨false,8674840553⟩,⟨false,8688089634⟩⟩,
        ⟨⟨true,781859217⟩,⟨true,780040522⟩⟩, ⟨⟨false,74052364⟩,⟨false,74297738⟩⟩,
        ⟨⟨true,7313553⟩,⟨true,7280805⟩⟩, ⟨⟨false,733623⟩,⟨false,738000⟩⟩,
        ⟨⟨true,75888⟩,⟨true,75250⟩⟩, ⟨⟨false,7799⟩,⟨false,7954⟩⟩, ⟨⟨true,887⟩,⟨true,786⟩⟩,
        ⟨⟨false,49⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,27⟩⟩], [
        ⟨⟨false,1638199078612⟩,⟨false,1638589592356⟩⟩,
        ⟨⟨true,106725994067⟩,⟨true,106640825156⟩⟩, ⟨⟨false,8711978715⟩,⟨false,8725310789⟩⟩,
        ⟨⟨true,785523406⟩,⟨true,783692437⟩⟩, ⟨⟨false,74420392⟩,⟨false,74667488⟩⟩,
        ⟨⟨true,7351555⟩,⟨true,7318577⟩⟩, ⟨⟨false,737554⟩,⟨false,741962⟩⟩,
        ⟨⟨true,76304⟩,⟨true,75664⟩⟩, ⟨⟨false,7843⟩,⟨false,8000⟩⟩, ⟨⟨true,891⟩,⟨true,793⟩⟩,
        ⟨⟨false,49⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,26⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,2072921706970⟩,⟨false,2073374083314⟩⟩, [
        ⟨⟨false,2068357469951⟩,⟨false,2068811489014⟩⟩,
        ⟨⟨true,94844995615⟩,⟨true,94741590236⟩⟩, ⟨⟨false,9100849995⟩,⟨false,9115250395⟩⟩,
        ⟨⟨true,763776568⟩,⟨true,761865212⟩⟩, ⟨⟨false,74878032⟩,⟨false,75130364⟩⟩,
        ⟨⟨true,7274117⟩,⟨true,7240836⟩⟩, ⟨⟨false,735548⟩,⟨false,739998⟩⟩,
        ⟨⟨true,75810⟩,⟨true,75124⟩⟩, ⟨⟨false,7786⟩,⟨false,7989⟩⟩, ⟨⟨true,903⟩,⟨true,754⟩⟩,
        ⟨⟨false,33⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,59⟩⟩], [
        ⟨⟨false,2072921706970⟩,⟨false,2073374083314⟩⟩,
        ⟨⟨true,95227547715⟩,⟨true,95123676443⟩⟩, ⟨⟨false,9138402000⟩,⟨false,9152887344⟩⟩,
        ⟨⟨true,767420970⟩,⟨true,765497186⟩⟩, ⟨⟨false,75247035⟩,⟨false,75501100⟩⟩,
        ⟨⟨true,7312071⟩,⟨true,7278560⟩⟩, ⟨⟨false,739483⟩,⟨false,743964⟩⟩,
        ⟨⟨true,76226⟩,⟨true,75538⟩⟩, ⟨⟨false,7830⟩,⟨false,8035⟩⟩, ⟨⟨true,907⟩,⟨true,761⟩⟩,
        ⟨⟨false,33⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,58⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,2321233328381⟩,⟨false,2321781851598⟩⟩, [
        ⟨⟨false,2315742242969⟩,⟨false,2316292723147⟩⟩,
        ⟨⟨true,73870294530⟩,⟨true,73750906202⟩⟩, ⟨⟨false,10949325857⟩,⟨false,10965556272⟩⟩,
        ⟨⟨true,594920583⟩,⟨true,592790527⟩⟩, ⟨⟨false,90803028⟩,⟨false,91088617⟩⟩,
        ⟨⟨true,5729912⟩,⟨true,5691793⟩⟩, ⟨⟨false,888842⟩,⟨false,893992⟩⟩,
        ⟨⟨true,60303⟩,⟨true,59496⟩⟩, ⟨⟨false,9365⟩,⟨false,9621⟩⟩, ⟨⟨true,761⟩,⟨true,563⟩⟩,
        ⟨⟨false,29⟩,⟨false,223⟩⟩, ⟨⟨true,102⟩,⟨false,91⟩⟩], [
        ⟨⟨false,2321233328381⟩,⟨false,2321781851598⟩⟩,
        ⟨⟨true,74168165605⟩,⟨true,74048320811⟩⟩, ⟨⟨false,10994869552⟩,⟨false,11011181628⟩⟩,
        ⟨⟨true,597790155⟩,⟨true,595646803⟩⟩, ⟨⟨false,91248945⟩,⟨false,91536483⟩⟩,
        ⟨⟨true,5760077⟩,⟨true,5721697⟩⟩, ⟨⟨false,893577⟩,⟨false,898765⟩⟩,
        ⟨⟨true,60636⟩,⟨true,59822⟩⟩, ⟨⟨false,9417⟩,⟨false,9674⟩⟩, ⟨⟨true,765⟩,⟨true,569⟩⟩,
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
        (hz : (⟨⟨false,979252543488⟩,⟨false,996432412672⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 0 bands d0 d1 θ :=
    enclose (p := 0) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,979252543488⟩,⟨false,996432412672⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P0Z28B1
