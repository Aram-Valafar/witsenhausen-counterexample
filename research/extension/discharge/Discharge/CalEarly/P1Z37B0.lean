import Discharge.CalEarly.P1Z37D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z37B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P1Z37D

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

private def midA : Iv := ⟨⟨false,7282271232342⟩,⟨false,7285531543920⟩⟩
private def halfA : Iv := ⟨⟨false,3666235591930⟩,⟨false,3666274652275⟩⟩
private def midB : Iv := ⟨⟨false,14746453656008⟩,⟨false,14749830510746⟩⟩
private def halfB : Iv := ⟨⟨false,3797946831731⟩,⟨false,3798024314557⟩⟩
private def midDiff : Iv := ⟨⟨true,7464298966829⟩,⟨true,7464182423664⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3707614803065⟩,⟨true,3707551892967⟩⟩,
    ⟨⟨false,128643503297⟩,⟨false,128643589624⟩⟩, ⟨⟨false,437501413⟩,⟨false,437685025⟩⟩,
    ⟨⟨true,20228161⟩,⟨true,20226139⟩⟩, ⟨⟨true,485915⟩,⟨true,485739⟩⟩,
    ⟨⟨false,23786⟩,⟨false,23795⟩⟩, ⟨⟨false,531⟩,⟨false,534⟩⟩, ⟨⟨true,16⟩,⟨true,14⟩⟩,
    ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3707551840108⟩,⟨false,3707614911242⟩⟩,
    ⟨⟨false,129415874309⟩,⟨false,129416563167⟩⟩, ⟨⟨false,821287454⟩,⟨false,821446607⟩⟩,
    ⟨⟨true,15689664⟩,⟨true,15688014⟩⟩, ⟨⟨true,775312⟩,⟨true,775204⟩⟩,
    ⟨⟨false,14942⟩,⟨false,14949⟩⟩, ⟨⟨false,816⟩,⟨false,819⟩⟩, ⟨⟨true,10⟩,⟨true,8⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,939583900371⟩,⟨false,939885347427⟩⟩, [
        ⟨⟨false,935740603899⟩,⟨false,936047400909⟩⟩,
        ⟨⟨true,83294674998⟩,⟨true,83205578050⟩⟩, ⟨⟨false,7655621312⟩,⟨false,7671390828⟩⟩,
        ⟨⟨true,728387037⟩,⟨true,726031989⟩⟩, ⟨⟨false,70671573⟩,⟨false,70997539⟩⟩,
        ⟨⟨true,7075216⟩,⟨true,7031834⟩⟩, ⟨⟨false,712558⟩,⟨false,718224⟩⟩,
        ⟨⟨true,74049⟩,⟨true,73289⟩⟩, ⟨⟨false,7622⟩,⟨false,7747⟩⟩, ⟨⟨true,836⟩,⟨true,783⟩⟩,
        ⟨⟨false,63⟩,⟨false,113⟩⟩, ⟨⟨true,38⟩,⟨false,11⟩⟩], [
        ⟨⟨false,939583900371⟩,⟨false,939885347427⟩⟩,
        ⟨⟨true,83659295712⟩,⟨true,83569932878⟩⟩, ⟨⟨false,7691091175⟩,⟨false,7706934623⟩⟩,
        ⟨⟨true,731929378⟩,⟨true,729561616⟩⟩, ⟨⟨false,71029288⟩,⟨false,71357137⟩⟩,
        ⟨⟨true,7112285⟩,⟨true,7068635⟩⟩, ⟨⟨false,716388⟩,⟨false,722094⟩⟩,
        ⟨⟨true,74459⟩,⟨true,73694⟩⟩, ⟨⟨false,7662⟩,⟨false,7787⟩⟩, ⟨⟨true,838⟩,⟨true,787⟩⟩,
        ⟨⟨false,64⟩,⟨false,113⟩⟩, ⟨⟨true,38⟩,⟨false,11⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1616783012624⟩,⟨false,1617166103837⟩⟩, [
        ⟨⟨false,1612510892156⟩,⟨false,1612899656790⟩⟩,
        ⟨⟨true,104582447459⟩,⟨true,104441431473⟩⟩, ⟨⟨false,8510125676⟩,⟨false,8530625467⟩⟩,
        ⟨⟨true,766919612⟩,⟨true,764220604⟩⟩, ⟨⟨false,72479586⟩,⟨false,72829645⟩⟩,
        ⟨⟨true,7165673⟩,⟨true,7120607⟩⟩, ⟨⟨false,717010⟩,⟨false,722827⟩⟩,
        ⟨⟨true,74310⟩,⟨true,73501⟩⟩, ⟨⟨false,7615⟩,⟨false,7788⟩⟩, ⟨⟨true,868⟩,⟨true,767⟩⟩,
        ⟨⟨false,47⟩,⟨false,145⟩⟩, ⟨⟨true,70⟩,⟨false,27⟩⟩], [
        ⟨⟨false,1616783012624⟩,⟨false,1617166103837⟩⟩,
        ⟨⟨true,104966291139⟩,⟨true,104824946269⟩⟩, ⟨⟨false,8546502755⟩,⟨false,8567083234⟩⟩,
        ⟨⟨true,770507061⟩,⟨true,767794795⟩⟩, ⟨⟨false,72839547⟩,⟨false,73191528⟩⟩,
        ⟨⟨true,7202860⟩,⟨true,7157521⟩⟩, ⟨⟨false,720844⟩,⟨false,726704⟩⟩,
        ⟨⟨true,74720⟩,⟨true,73906⟩⟩, ⟨⟨false,7655⟩,⟨false,7828⟩⟩, ⟨⟨true,870⟩,⟨true,771⟩⟩,
        ⟨⟨false,48⟩,⟨false,145⟩⟩, ⟨⟨true,70⟩,⟨false,27⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2053905931602⟩,⟨false,2054349494045⟩⟩, [
        ⟨⟨false,2049418057444⟩,⟨false,2049867681945⟩⟩,
        ⟨⟨true,93001215374⟩,⟨true,92825712468⟩⟩, ⟨⟨false,8940032401⟩,⟨false,8962536756⟩⟩,
        ⟨⟨true,748658625⟩,⟨true,745818947⟩⟩, ⟨⟨false,73313800⟩,⟨false,73673564⟩⟩,
        ⟨⟨true,7125818⟩,⟨true,7080057⟩⟩, ⟨⟨false,718956⟩,⟨false,724858⟩⟩,
        ⟨⟨true,74231⟩,⟨true,73373⟩⟩, ⟨⟨false,7602⟩,⟨false,7823⟩⟩, ⟨⟨true,884⟩,⟨true,735⟩⟩,
        ⟨⟨false,31⟩,⟨false,177⟩⟩, ⟨⟨true,86⟩,⟨false,59⟩⟩], [
        ⟨⟨false,2053905931602⟩,⟨false,2054349494045⟩⟩,
        ⟨⟨true,93375868120⟩,⟨true,93200076866⟩⟩, ⟨⟨false,8976828267⟩,⟨false,8999415295⟩⟩,
        ⟨⟨true,752226044⟩,⟨true,749372940⟩⟩, ⟨⟨false,73674747⟩,⟨false,74036444⟩⟩,
        ⟨⟨true,7162953⟩,⟨true,7116920⟩⟩, ⟨⟨false,722794⟩,⟨false,728736⟩⟩,
        ⟨⟨true,74641⟩,⟨true,73778⟩⟩, ⟨⟨false,7642⟩,⟨false,7863⟩⟩, ⟨⟨true,886⟩,⟨true,739⟩⟩,
        ⟨⟨false,32⟩,⟨false,177⟩⟩, ⟨⟨true,86⟩,⟨false,59⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2306599027275⟩,⟨false,2307139052755⟩⟩, [
        ⟨⟨false,2301166023849⟩,⟨false,2301713198541⟩⟩,
        ⟨⟨true,71643030242⟩,⟨true,71442125858⟩⟩, ⟨⟨false,10823428666⟩,⟨false,10849335317⟩⟩,
        ⟨⟨true,576522406⟩,⟨true,573254244⟩⟩, ⟨⟨false,89555436⟩,⟨false,89974269⟩⟩,
        ⟨⟨true,5550330⟩,⟨true,5496660⟩⟩, ⟨⟨false,875401⟩,⟨false,882360⟩⟩,
        ⟨⟨true,58400⟩,⟨true,57379⟩⟩, ⟨⟨false,9212⟩,⟨false,9492⟩⟩, ⟨⟨true,738⟩,⟨true,540⟩⟩,
        ⟨⟨false,28⟩,⟨false,222⟩⟩, ⟨⟨true,102⟩,⟨false,91⟩⟩], [
        ⟨⟨false,2306599027275⟩,⟨false,2307139052755⟩⟩,
        ⟨⟨true,71931287855⟩,⟨true,71730139511⟩⟩, ⟨⟨false,10868381485⟩,⟨false,10894367370⟩⟩,
        ⟨⟨true,579298703⟩,⟨true,576015933⟩⟩, ⟨⟨false,89994936⟩,⟨false,90415982⟩⟩,
        ⟨⟨true,5579504⟩,⟨true,5525529⟩⟩, ⟨⟨false,880059⟩,⟨false,887070⟩⟩,
        ⟨⟨true,58726⟩,⟨true,57698⟩⟩, ⟨⟨false,9263⟩,⟨false,9540⟩⟩, ⟨⟨true,739⟩,⟨true,544⟩⟩,
        ⟨⟨false,29⟩,⟨false,222⟩⟩, ⟨⟨true,102⟩,⟨false,91⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
    ⟨true, ⟨⟨false,1964595963897⟩,⟨false,1965591886079⟩⟩, [
        ⟨⟨false,1956088050533⟩,⟨false,1957083304171⟩⟩,
        ⟨⟨true,179543858384⟩,⟨true,179281716724⟩⟩,
        ⟨⟨false,16953151167⟩,⟨false,16997605196⟩⟩, ⟨⟨true,1653678140⟩,⟨true,1647134396⟩⟩,
        ⟨⟨false,163746528⟩,⟨false,164648791⟩⟩, ⟨⟨true,16713247⟩,⟨true,16593106⟩⟩,
        ⟨⟨false,1708284⟩,⟨false,1723984⟩⟩, ⟨⟨true,180224⟩,⟨true,178176⟩⟩,
        ⟨⟨false,18770⟩,⟨false,19066⟩⟩, ⟨⟨true,2052⟩,⟨true,1979⟩⟩,
        ⟨⟨false,192⟩,⟨false,243⟩⟩, ⟨⟨true,52⟩,⟨true,2⟩⟩], [
        ⟨⟨false,1964595963897⟩,⟨false,1965591886079⟩⟩,
        ⟨⟨true,180371734515⟩,⟨true,180108416644⟩⟩,
        ⟨⟨false,17035344479⟩,⟨false,17080039215⟩⟩, ⟨⟨true,1662046329⟩,⟨true,1655464248⟩⟩,
        ⟨⟨false,164604192⟩,⟨false,165511996⟩⟩, ⟨⟨true,16803478⟩,⟨true,16682578⟩⟩,
        ⟨⟨false,1717721⟩,⟨false,1733519⟩⟩, ⟨⟨true,181243⟩,⟨true,179177⟩⟩,
        ⟨⟨false,18879⟩,⟨false,19176⟩⟩, ⟨⟨true,2064⟩,⟨true,1989⟩⟩,
        ⟨⟨false,194⟩,⟨false,243⟩⟩, ⟨⟨true,52⟩,⟨true,2⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,2847892696918⟩,⟨false,2849190353640⟩⟩, [
        ⟨⟨false,2838747490305⟩,⟨false,2840044169665⟩⟩,
        ⟨⟨true,209798349884⟩,⟨true,209444413336⟩⟩,
        ⟨⟨false,18223280808⟩,⟨false,18275835762⟩⟩, ⟨⟨true,1712831278⟩,⟨true,1705689232⟩⟩,
        ⟨⟨false,166586184⟩,⟨false,167530845⟩⟩, ⟨⟨true,16858464⟩,⟨true,16735352⟩⟩,
        ⟨⟨false,1715557⟩,⟨false,1731497⟩⟩, ⟨⟨true,180641⟩,⟨true,178538⟩⟩,
        ⟨⟨false,18771⟩,⟨false,19115⟩⟩, ⟨⟨true,2084⟩,⟨true,1963⟩⟩,
        ⟨⟨false,176⟩,⟨false,275⟩⟩, ⟨⟨true,84⟩,⟨false,14⟩⟩], [
        ⟨⟨false,2847892696918⟩,⟨false,2849190353640⟩⟩,
        ⟨⟨true,210655734538⟩,⟨true,210300494551⟩⟩,
        ⟨⟨false,18306899223⟩,⟨false,18359707372⟩⟩, ⟨⟨true,1721271880⟩,⟨true,1714090499⟩⟩,
        ⟨⟨false,167447506⟩,⟨false,168397787⟩⟩, ⟨⟨true,16948892⟩,⟨true,16825014⟩⟩,
        ⟨⟨false,1725004⟩,⟨false,1741040⟩⟩, ⟨⟨true,181660⟩,⟨true,179540⟩⟩,
        ⟨⟨false,18880⟩,⟨false,19225⟩⟩, ⟨⟨true,2096⟩,⟨true,1973⟩⟩,
        ⟨⟨false,178⟩,⟨false,275⟩⟩, ⟨⟨true,84⟩,⟨false,14⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,3200725477554⟩,⟨false,3202157474615⟩⟩, [
        ⟨⟨false,3191429487616⟩,⟨false,3192860903572⟩⟩,
        ⟨⟨true,201341257742⟩,⟨true,200954239965⟩⟩,
        ⟨⟨false,18523553672⟩,⟨false,18577623021⟩⟩, ⟨⟨true,1700403828⟩,⟨true,1693168557⟩⟩,
        ⟨⟨false,167144505⟩,⟨false,168095508⟩⟩, ⟨⟨true,16832092⟩,⟨true,16708518⟩⟩,
        ⟨⟨false,1716829⟩,⟨false,1732838⟩⟩, ⟨⟨true,180595⟩,⟨true,178444⟩⟩,
        ⟨⟨false,18756⟩,⟨false,19148⟩⟩, ⟨⟨true,2100⟩,⟨true,1931⟩⟩,
        ⟨⟨false,160⟩,⟨false,307⟩⟩, ⟨⟨true,100⟩,⟨false,46⟩⟩], [
        ⟨⟨false,3200725477554⟩,⟨false,3202157474615⟩⟩,
        ⟨⟨true,202192389716⟩,⟨true,201804093177⟩⟩,
        ⟨⟨false,18607453326⟩,⟨false,18661775204⟩⟩, ⟨⟨true,1708831167⟩,⟨true,1701556470⟩⟩,
        ⟨⟨false,168006478⟩,⟨false,168963107⟩⟩, ⟨⟨true,16922487⟩,⟨true,16798146⟩⟩,
        ⟨⟨false,1726276⟩,⟨false,1742382⟩⟩, ⟨⟨true,181614⟩,⟨true,179446⟩⟩,
        ⟨⟨false,18865⟩,⟨false,19258⟩⟩, ⟨⟨true,2112⟩,⟨true,1941⟩⟩,
        ⟨⟨false,162⟩,⟨false,307⟩⟩, ⟨⟨true,100⟩,⟨false,46⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,3325935439863⟩,⟨false,3327454850236⟩⟩, [
        ⟨⟨false,3316191046453⟩,⟨false,3317710484786⟩⟩,
        ⟨⟨true,190990819520⟩,⟨true,190590896691⟩⟩,
        ⟨⟨false,19416940214⟩,⟨false,19472899870⟩⟩, ⟨⟨true,1620284137⟩,⟨true,1612830486⟩⟩,
        ⟨⟨false,174585279⟩,⟨false,175562429⟩⟩, ⟨⟨true,16119451⟩,⟨true,15992455⟩⟩,
        ⟨⟨false,1786910⟩,⟨false,1803389⟩⟩, ⟨⟨true,173560⟩,⟨true,171320⟩⟩,
        ⟨⟨false,19457⟩,⟨false,19899⟩⟩, ⟨⟨true,2048⟩,⟨true,1830⟩⟩,
        ⟨⟨false,148⟩,⟨false,343⟩⟩, ⟨⟨true,116⟩,⟨false,78⟩⟩], [
        ⟨⟨false,3325935439863⟩,⟨false,3327454850236⟩⟩,
        ⟨⟨true,191801742485⟩,⟨true,191400551201⟩⟩,
        ⟨⟨false,19504575507⟩,⟨false,19560787865⟩⟩, ⟨⟨true,1628353486⟩,⟨true,1620860266⟩⟩,
        ⟨⟨false,175482469⟩,⟨false,176465309⟩⟩, ⟨⟨true,16206304⟩,⟨true,16078530⟩⟩,
        ⟨⟨false,1796718⟩,⟨false,1813298⟩⟩, ⟨⟨true,174544⟩,⟨true,172285⟩⟩,
        ⟨⟨false,19569⟩,⟨false,20014⟩⟩, ⟨⟨true,2059⟩,⟨true,1840⟩⟩,
        ⟨⟨false,150⟩,⟨false,343⟩⟩, ⟨⟨true,116⟩,⟨false,78⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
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
        (hz : (⟨⟨true,34359738368⟩,⟨true,17179869184⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 1 bands d0 d1 θ :=
    enclose (p := 1) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,34359738368⟩,⟨true,17179869184⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z37B0
