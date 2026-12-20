import Discharge.CalEarly.P2Z29D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z29B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P2Z29D

set_option maxHeartbeats 4000000
set_option maxRecDepth 12000
set_option Elab.async false

private def grid : List SN := [
    ⟨true,1099511627776⟩, ⟨true,1082331758592⟩, ⟨true,1065151889408⟩, ⟨true,1047972020224⟩,
    ⟨true,1030792151040⟩, ⟨true,1013612281856⟩, ⟨true,996432412672⟩, ⟨true,979252543488⟩,
    ⟨true,962072674304⟩, ⟨true,944892805120⟩, ⟨true,927712935936⟩, ⟨true,910533066752⟩,
    ⟨true,893353197568⟩, ⟨true,876173328384⟩, ⟨true,858993459200⟩, ⟨true,841813590016⟩,
    ⟨true,824633720832⟩, ⟨true,807453851648⟩, ⟨true,790273982464⟩, ⟨true,773094113280⟩,
    ⟨true,755914244096⟩, ⟨true,738734374912⟩, ⟨true,721554505728⟩, ⟨true,704374636544⟩,
    ⟨true,687194767360⟩, ⟨true,670014898176⟩, ⟨true,652835028992⟩, ⟨true,635655159808⟩,
    ⟨true,618475290624⟩, ⟨true,601295421440⟩, ⟨true,584115552256⟩, ⟨true,566935683072⟩,
    ⟨true,549755813888⟩, ⟨true,532575944704⟩, ⟨true,515396075520⟩, ⟨true,498216206336⟩,
    ⟨true,481036337152⟩, ⟨true,463856467968⟩, ⟨true,446676598784⟩, ⟨true,429496729600⟩,
    ⟨true,412316860416⟩, ⟨true,395136991232⟩, ⟨true,377957122048⟩, ⟨true,360777252864⟩,
    ⟨true,343597383680⟩, ⟨true,326417514496⟩, ⟨true,309237645312⟩, ⟨true,292057776128⟩,
    ⟨true,274877906944⟩, ⟨true,257698037760⟩, ⟨true,240518168576⟩, ⟨true,223338299392⟩,
    ⟨true,206158430208⟩, ⟨true,188978561024⟩, ⟨true,171798691840⟩, ⟨true,154618822656⟩,
    ⟨true,137438953472⟩, ⟨true,120259084288⟩, ⟨true,103079215104⟩, ⟨true,85899345920⟩,
    ⟨true,68719476736⟩, ⟨true,51539607552⟩, ⟨true,34359738368⟩, ⟨true,17179869184⟩,
    ⟨false,0⟩, ⟨false,17179869184⟩, ⟨false,34359738368⟩, ⟨false,51539607552⟩,
    ⟨false,68719476736⟩, ⟨false,85899345920⟩, ⟨false,103079215104⟩, ⟨false,120259084288⟩,
    ⟨false,137438953472⟩, ⟨false,154618822656⟩, ⟨false,171798691840⟩, ⟨false,188978561024⟩,
    ⟨false,206158430208⟩, ⟨false,223338299392⟩, ⟨false,240518168576⟩, ⟨false,257698037760⟩,
    ⟨false,274877906944⟩, ⟨false,292057776128⟩, ⟨false,309237645312⟩, ⟨false,326417514496⟩,
    ⟨false,343597383680⟩, ⟨false,360777252864⟩, ⟨false,377957122048⟩, ⟨false,395136991232⟩,
    ⟨false,412316860416⟩, ⟨false,429496729600⟩, ⟨false,446676598784⟩, ⟨false,463856467968⟩,
    ⟨false,481036337152⟩, ⟨false,498216206336⟩, ⟨false,515396075520⟩, ⟨false,532575944704⟩,
    ⟨false,549755813888⟩, ⟨false,566935683072⟩, ⟨false,584115552256⟩, ⟨false,601295421440⟩,
    ⟨false,618475290624⟩, ⟨false,635655159808⟩, ⟨false,652835028992⟩, ⟨false,670014898176⟩,
    ⟨false,687194767360⟩, ⟨false,704374636544⟩, ⟨false,721554505728⟩, ⟨false,738734374912⟩,
    ⟨false,755914244096⟩, ⟨false,773094113280⟩, ⟨false,790273982464⟩, ⟨false,807453851648⟩,
    ⟨false,824633720832⟩, ⟨false,841813590016⟩, ⟨false,858993459200⟩, ⟨false,876173328384⟩,
    ⟨false,893353197568⟩, ⟨false,910533066752⟩, ⟨false,927712935936⟩, ⟨false,944892805120⟩,
    ⟨false,962072674304⟩, ⟨false,979252543488⟩, ⟨false,996432412672⟩,
    ⟨false,1013612281856⟩, ⟨false,1030792151040⟩, ⟨false,1047972020224⟩,
    ⟨false,1065151889408⟩, ⟨false,1082331758592⟩, ⟨false,1099511627776⟩]

private def midA : Iv := ⟨⟨false,14657645257634⟩,⟨false,14659724436083⟩⟩
private def halfA : Iv := ⟨⟨false,3795915295265⟩,⟨false,3795963241682⟩⟩
private def midB : Iv := ⟨⟨false,22461744588605⟩,⟨false,22463939837457⟩⟩
private def halfB : Iv := ⟨⟨false,4008184035701⟩,⟨false,4008252159697⟩⟩
private def midDiff : Iv := ⟨⟨true,7804215401376⟩,⟨true,7804099330969⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3886813357761⟩,⟨true,3886753727748⟩⟩,
    ⟨⟨false,129397910939⟩,⟨false,129398340930⟩⟩, ⟨⟨false,817098348⟩,⟨false,817196403⟩⟩,
    ⟨⟨true,15733131⟩,⟨true,15732102⟩⟩, ⟨⟨true,772561⟩,⟨true,772492⟩⟩,
    ⟨⟨false,15016⟩,⟨false,15022⟩⟩, ⟨⟨false,812⟩,⟨false,816⟩⟩, ⟨⟨true,10⟩,⟨true,8⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3886752047544⟩,⟨false,3886815070449⟩⟩,
    ⟨⟨false,131947281333⟩,⟨false,131948277446⟩⟩, ⟨⟨false,1169805121⟩,⟨false,1169902969⟩⟩,
    ⟨⟨true,13625657⟩,⟨true,13625520⟩⟩, ⟨⟨true,1038356⟩,⟨true,1038258⟩⟩,
    ⟨⟨false,10974⟩,⟨false,10978⟩⟩, ⟨⟨false,1340⟩,⟨false,1344⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1151293216308⟩,⟨false,1151619076080⟩⟩, [
        ⟨⟨false,1145114799611⟩,⟨false,1145444310486⟩⟩,
        ⟨⟨true,118456420724⟩,⟨true,118351966260⟩⟩,
        ⟨⟨false,12309797944⟩,⟨false,12328533807⟩⟩, ⟨⟨true,1291080312⟩,⟨true,1288238365⟩⟩,
        ⟨⟨false,135617636⟩,⟨false,136015673⟩⟩, ⟨⟨true,14411551⟩,⟨true,14358272⟩⟩,
        ⟨⟨false,1528388⟩,⟨false,1535340⟩⟩, ⟨⟨true,164430⟩,⟨true,163512⟩⟩,
        ⟨⟨false,17565⟩,⟨false,17706⟩⟩, ⟨⟨true,1935⟩,⟨true,1875⟩⟩,
        ⟨⟨false,180⟩,⟨false,232⟩⟩, ⟨⟨true,48⟩,⟨false,2⟩⟩], [
        ⟨⟨false,1151293216308⟩,⟨false,1151619076080⟩⟩,
        ⟨⟨true,119103083175⟩,⟨true,118998565693⟩⟩,
        ⟨⟨false,12377869886⟩,⟨false,12396662123⟩⟩, ⟨⟨true,1298299067⟩,⟨true,1295445583⟩⟩,
        ⟨⟨false,136384851⟩,⟨false,136784735⟩⟩, ⟨⟨true,14493909⟩,⟨true,14440363⟩⟩,
        ⟨⟨false,1537208⟩,⟨false,1544201⟩⟩, ⟨⟨true,165385⟩,⟨true,164468⟩⟩,
        ⟨⟨false,17669⟩,⟨false,17810⟩⟩, ⟨⟨true,1945⟩,⟨true,1887⟩⟩,
        ⟨⟨false,182⟩,⟨false,233⟩⟩, ⟨⟨true,49⟩,⟨false,2⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1946583777695⟩,⟨false,1947084108189⟩⟩, [
        ⟨⟨false,1938165935825⟩,⟨false,1938672022646⟩⟩,
        ⟨⟨true,177665700870⟩,⟨true,177498922499⟩⟩,
        ⟨⟨false,16775549057⟩,⟨false,16803062279⟩⟩, ⟨⟨true,1633215668⟩,⟨true,1629365129⟩⟩,
        ⟨⟨false,161961333⟩,⟨false,162465474⟩⟩, ⟨⟨true,16477282⟩,⟨true,16413336⟩⟩,
        ⟨⟨false,1690183⟩,⟨false,1698202⟩⟩, ⟨⟨true,177395⟩,⟨true,176343⟩⟩,
        ⟨⟨false,18572⟩,⟨false,18766⟩⟩, ⟨⟨true,2044⟩,⟨true,1933⟩⟩,
        ⟨⟨false,166⟩,⟨false,266⟩⟩, ⟨⟨true,80⟩,⟨false,18⟩⟩], [
        ⟨⟨false,1946583777695⟩,⟨false,1947084108189⟩⟩,
        ⟨⟨true,178483442248⟩,⟨true,178316589478⟩⟩,
        ⟨⟨false,16856832108⟩,⟨false,16884416831⟩⟩, ⟨⟨true,1641467417⟩,⟨true,1637602978⟩⟩,
        ⟨⟨false,162809698⟩,⟨false,163315976⟩⟩, ⟨⟨true,16566117⟩,⟨true,16501870⟩⟩,
        ⟨⟨false,1699521⟩,⟨false,1707582⟩⟩, ⟨⟨true,178389⟩,⟨true,177342⟩⟩,
        ⟨⟨false,18678⟩,⟨false,18873⟩⟩, ⟨⟨true,2054⟩,⟨true,1946⟩⟩,
        ⟨⟨false,168⟩,⟨false,267⟩⟩, ⟨⟨true,81⟩,⟨false,18⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2479865209970⟩,⟨false,2480448897049⟩⟩, [
        ⟨⟨false,2470873029906⟩,⟨false,2471463379133⟩⟩,
        ⟨⟨true,202000619412⟩,⟨true,201796667112⟩⟩,
        ⟨⟨false,17920861403⟩,⟨false,17951903935⟩⟩, ⟨⟨true,1689055935⟩,⟨true,1684938616⟩⟩,
        ⟨⟨false,164725735⟩,⟨false,165248385⟩⟩, ⟨⟨true,16618941⟩,⟨true,16553736⟩⟩,
        ⟨⟨false,1697423⟩,⟨false,1705557⟩⟩, ⟨⟨true,177802⟩,⟨true,176701⟩⟩,
        ⟨⟨false,18572⟩,⟨false,18814⟩⟩, ⟨⟨true,2076⟩,⟨true,1917⟩⟩,
        ⟨⟨false,150⟩,⟨false,298⟩⟩, ⟨⟨true,112⟩,⟨false,34⟩⟩], [
        ⟨⟨false,2479865209970⟩,⟨false,2480448897049⟩⟩,
        ⟨⟨true,202846234877⟩,⟨true,202642202075⟩⟩,
        ⟨⟨false,18003530703⟩,⟨false,18034647712⟩⟩, ⟨⟨true,1697378396⟩,⟨true,1693246882⟩⟩,
        ⟨⟨false,165577740⟩,⟨false,166102551⟩⟩, ⟨⟨true,16707970⟩,⟨true,16642462⟩⟩,
        ⟨⟨false,1706771⟩,⟨false,1714947⟩⟩, ⟨⟨true,178798⟩,⟨true,177700⟩⟩,
        ⟨⟨false,18678⟩,⟨false,18921⟩⟩, ⟨⟨true,2086⟩,⟨true,1930⟩⟩,
        ⟨⟨false,152⟩,⟨false,299⟩⟩, ⟨⟨true,113⟩,⟨false,34⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2826983750779⟩,⟨false,2827600006103⟩⟩, [
        ⟨⟨false,2817932082712⟩,⟨false,2818555165686⟩⟩,
        ⟨⟨true,207731848542⟩,⟨true,207505443840⟩⟩,
        ⟨⟨false,18039187533⟩,⟨false,18071165578⟩⟩, ⟨⟨true,1691806410⟩,⟨true,1687655767⟩⟩,
        ⟨⟨false,164791746⟩,⟨false,165315579⟩⟩, ⟨⟨true,16620664⟩,⟨true,16555382⟩⟩,
        ⟨⟨false,1697446⟩,⟨false,1705628⟩⟩, ⟨⟨true,177834⟩,⟨true,176685⟩⟩,
        ⟨⟨false,18556⟩,⟨false,18846⟩⟩, ⟨⟨true,2108⟩,⟨true,1901⟩⟩,
        ⟨⟨false,134⟩,⟨false,330⟩⟩, ⟨⟨true,144⟩,⟨false,50⟩⟩], [
        ⟨⟨false,2826983750779⟩,⟨false,2827600006103⟩⟩,
        ⟨⟨true,208578832599⟩,⟨true,208352344427⟩⟩,
        ⟨⟨false,18121890015⟩,⟨false,18153942787⟩⟩, ⟨⟨true,1700129720⟩,⟨true,1695964871⟩⟩,
        ⟨⟨false,165643770⟩,⟨false,166169768⟩⟩, ⟨⟨true,16709694⟩,⟨true,16644108⟩⟩,
        ⟨⟨false,1706794⟩,⟨false,1715018⟩⟩, ⟨⟨true,178830⟩,⟨true,177684⟩⟩,
        ⟨⟨false,18662⟩,⟨false,18953⟩⟩, ⟨⟨true,2118⟩,⟨true,1914⟩⟩,
        ⟨⟨false,136⟩,⟨false,331⟩⟩, ⟨⟨true,145⟩,⟨false,50⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,3046302407151⟩,⟨false,3046940065125⟩⟩, [
        ⟨⟨false,3037224677933⟩,⟨false,3037869281365⟩⟩,
        ⟨⟨true,204916299524⟩,⟨true,204675985131⟩⟩,
        ⟨⟨false,18090989443⟩,⟨false,18123360329⟩⟩, ⟨⟨true,1690717906⟩,⟨true,1686554620⟩⟩,
        ⟨⟨false,164816308⟩,⟨false,165340589⟩⟩, ⟨⟨true,16620103⟩,⟨true,16554765⟩⟩,
        ⟨⟨false,1697441⟩,⟨false,1705671⟩⟩, ⟨⟨true,177850⟩,⟨true,176653⟩⟩,
        ⟨⟨false,18540⟩,⟨false,18878⟩⟩, ⟨⟨true,2124⟩,⟨true,1869⟩⟩,
        ⟨⟨false,118⟩,⟨false,362⟩⟩, ⟨⟨true,160⟩,⟨false,82⟩⟩], [
        ⟨⟨false,3046302407151⟩,⟨false,3046940065125⟩⟩,
        ⟨⟨true,205762734461⟩,⟨true,205522339875⟩⟩,
        ⟨⟨false,18173704289⟩,⟨false,18206149962⟩⟩, ⟨⟨true,1699040922⟩,⟨true,1694863431⟩⟩,
        ⟨⟨false,165668340⟩,⟨false,166194784⟩⟩, ⟨⟨true,16709133⟩,⟨true,16643491⟩⟩,
        ⟨⟨false,1706789⟩,⟨false,1715061⟩⟩, ⟨⟨true,178846⟩,⟨true,177652⟩⟩,
        ⟨⟨false,18646⟩,⟨false,18985⟩⟩, ⟨⟨true,2134⟩,⟨true,1882⟩⟩,
        ⟨⟨false,120⟩,⟨false,363⟩⟩, ⟨⟨true,161⟩,⟨false,82⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩,
        ⟨⟨true,144⟩,⟨false,96⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,3180810139987⟩,⟨false,3181471866254⟩⟩, [
        ⟨⟨false,3171606507357⟩,⟨false,3172275486028⟩⟩,
        ⟨⟨true,199221859385⟩,⟨true,198972668995⟩⟩,
        ⟨⟨false,18342016335⟩,⟨false,18375061641⟩⟩, ⟨⟨true,1679244374⟩,⟨true,1675034416⟩⟩,
        ⟨⟨false,165357770⟩,⟨false,165885203⟩⟩, ⟨⟨true,16593851⟩,⟨true,16528280⟩⟩,
        ⟨⟨false,1698724⟩,⟨false,1707008⟩⟩, ⟨⟨true,177808⟩,⟨true,176563⟩⟩,
        ⟨⟨false,18524⟩,⟨false,18910⟩⟩, ⟨⟨true,2140⟩,⟨true,1837⟩⟩,
        ⟨⟨false,102⟩,⟨false,394⟩⟩, ⟨⟨true,176⟩,⟨false,114⟩⟩], [
        ⟨⟨false,3180810139987⟩,⟨false,3181471866254⟩⟩,
        ⟨⟨true,200062538532⟩,⟨true,199813276080⟩⟩,
        ⟨⟨false,18425002937⟩,⟨false,18458122878⟩⟩, ⟨⟨true,1687554216⟩,⟨true,1683330019⟩⟩,
        ⟨⟨false,166210452⟩,⟨false,166740055⟩⟩, ⟨⟨true,16682847⟩,⟨true,16616972⟩⟩,
        ⟨⟨false,1708075⟩,⟨false,1716401⟩⟩, ⟨⟨true,178804⟩,⟨true,177562⟩⟩,
        ⟨⟨false,18630⟩,⟨false,19017⟩⟩, ⟨⟨true,2150⟩,⟨true,1850⟩⟩,
        ⟨⟨false,104⟩,⟨false,395⟩⟩, ⟨⟨true,177⟩,⟨false,114⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩,
        ⟨⟨true,160⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,3260887426034⟩,⟨false,3261570104146⟩⟩, [
        ⟨⟨false,3251472732240⟩,⟨false,3252162959718⟩⟩,
        ⟨⟨true,193464401258⟩,⟨true,193209424271⟩⟩,
        ⟨⟨false,18762879572⟩,⟨false,18796675228⟩⟩, ⟨⟨true,1648054990⟩,⟨true,1643768213⟩⟩,
        ⟨⟨false,167699618⟩,⟨false,168234859⟩⟩, ⟨⟨true,16415822⟩,⟨true,16349449⟩⟩,
        ⟨⟨false,1712403⟩,⟨false,1720795⟩⟩, ⟨⟨true,176767⟩,⟨true,175466⟩⟩,
        ⟨⟨false,18584⟩,⟨false,19018⟩⟩, ⟨⟨true,2155⟩,⟨true,1804⟩⟩, ⟨⟨false,86⟩,⟨false,426⟩⟩,
        ⟨⟨true,192⟩,⟨false,146⟩⟩], [
        ⟨⟨false,3260887426034⟩,⟨false,3261570104146⟩⟩,
        ⟨⟨true,194289439853⟩,⟨true,194034399484⟩⟩,
        ⟨⟨false,18847040765⟩,⟨false,18880911057⟩⟩, ⟨⟨true,1656275516⟩,⟨true,1651974433⟩⟩,
        ⟨⟨false,168559168⟩,⟨false,169096596⟩⟩, ⟨⟨true,16504284⟩,⟨true,16437603⟩⟩,
        ⟨⟨false,1721794⟩,⟨false,1730230⟩⟩, ⟨⟨true,177758⟩,⟨true,176464⟩⟩,
        ⟨⟨false,18690⟩,⟨false,19125⟩⟩, ⟨⟨true,2165⟩,⟨true,1817⟩⟩, ⟨⟨false,88⟩,⟨false,427⟩⟩,
        ⟨⟨true,193⟩,⟨false,146⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩, ⟨⟨true,176⟩,⟨false,160⟩⟩,
        ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,3307164064778⟩,⟨false,3307862741501⟩⟩, [
        ⟨⟨false,3297507415372⟩,⟨false,3298213853818⟩⟩,
        ⟨⟨true,188770060309⟩,⟨true,188511270194⟩⟩,
        ⟨⟨false,19244939465⟩,⟨false,19279409466⟩⟩, ⟨⟨true,1598202103⟩,⟨true,1593819156⟩⟩,
        ⟨⟨false,172891182⟩,⟨false,173439025⟩⟩, ⟨⟨true,15871551⟩,⟨true,15803486⟩⟩,
        ⟨⟨false,1769829⟩,⟨false,1778461⟩⟩, ⟨⟨true,170688⟩,⟨true,169316⟩⟩,
        ⟨⟨false,19212⟩,⟨false,19699⟩⟩, ⟨⟨true,2108⟩,⟨true,1709⟩⟩, ⟨⟨false,71⟩,⟨false,459⟩⟩,
        ⟨⟨true,208⟩,⟨false,178⟩⟩], [
        ⟨⟨false,3307164064778⟩,⟨false,3307862741501⟩⟩,
        ⟨⟨true,189570077178⟩,⟨true,189311229648⟩⟩,
        ⟨⟨false,19331706477⟩,⟨false,19366251752⟩⟩, ⟨⟨true,1606149396⟩,⟨true,1601751961⟩⟩,
        ⟨⟨false,173779569⟩,⟨false,174329637⟩⟩, ⟨⟨true,15956949⟩,⟨true,15888572⟩⟩,
        ⟨⟨false,1779545⟩,⟨false,1788228⟩⟩, ⟨⟨true,171644⟩,⟨true,170279⟩⟩,
        ⟨⟨false,19323⟩,⟨false,19809⟩⟩, ⟨⟨true,2118⟩,⟨true,1722⟩⟩, ⟨⟨false,73⟩,⟨false,460⟩⟩,
        ⟨⟨true,209⟩,⟨false,178⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩, ⟨⟨true,192⟩,⟨false,192⟩⟩,
        ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 (grid.drop 112) = accA112 := by
    decide +kernel

private theorem integralA :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R BandAcc.zero (grid.drop 0) = accA112 :=
    joinBand grid 0 stepA0 <|
    joinBand grid 16 stepA16 <|
    joinBand grid 32 stepA32 <|
    joinBand grid 48 stepA48 <|
    joinBand grid 64 stepA64 <|
    joinBand grid 80 stepA80 <|
    joinBand grid 96 stepA96 <|
    stepA112

private def accB0 : BandAcc :=
    ⟨true, ⟨⟨false,3084751424847⟩,⟨false,3086058984361⟩⟩, [
        ⟨⟨false,3067372203002⟩,⟨false,3068686801820⟩⟩,
        ⟨⟨true,325238709149⟩,⟨true,324883195499⟩⟩,
        ⟨⟨false,34619819855⟩,⟨false,34682276733⟩⟩, ⟨⟨true,3720281877⟩,⟨true,3710789136⟩⟩,
        ⟨⟨false,399987088⟩,⟨false,401329768⟩⟩, ⟨⟨true,43528029⟩,⟨true,43345928⟩⟩,
        ⟨⟨false,4721175⟩,⟨false,4745237⟩⟩, ⟨⟨true,519819⟩,⟨true,516672⟩⟩,
        ⟨⟨false,56784⟩,⟨false,57215⟩⟩, ⟨⟨true,6341⟩,⟨true,6253⟩⟩,
        ⟨⟨false,672⟩,⟨false,725⟩⟩, ⟨⟨true,102⟩,⟨true,54⟩⟩], [
        ⟨⟨false,3084751424847⟩,⟨false,3086058984361⟩⟩,
        ⟨⟨true,327102242020⟩,⟨true,326746077254⟩⟩,
        ⟨⟨false,34820626679⟩,⟨false,34883313708⟩⟩, ⟨⟨true,3742086858⟩,⟨true,3732550915⟩⟩,
        ⟨⟨false,402357431⟩,⟨false,403706902⟩⟩, ⟨⟨true,43788431⟩,⟨true,43605347⟩⟩,
        ⟨⟨false,4749692⟩,⟨false,4773895⟩⟩, ⟨⟨true,522987⟩,⟨true,519818⟩⟩,
        ⟨⟨false,57130⟩,⟨false,57569⟩⟩, ⟨⟨true,6379⟩,⟨true,6290⟩⟩,
        ⟨⟨false,676⟩,⟨false,728⟩⟩, ⟨⟨true,102⟩,⟨true,54⟩⟩, ⟨⟨true,13⟩,⟨false,37⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,4705975223382⟩,⟨false,4707854854470⟩⟩, [
        ⟨⟨false,4683755747669⟩,⟨false,4685645974114⟩⟩,
        ⟨⟨true,449566645596⟩,⟨true,449052093681⟩⟩,
        ⟨⟨false,44270646082⟩,⟨false,44355150655⟩⟩, ⟨⟨true,4481234967⟩,⟨true,4469188942⟩⟩,
        ⟨⟨false,460198389⟩,⟨false,461813699⟩⟩, ⟨⟨true,48381465⟩,⟨true,48171500⟩⟩,
        ⟨⟨false,5111242⟩,⟨false,5138101⟩⟩, ⟨⟨true,551885⟩,⟨true,548432⟩⟩,
        ⟨⟨false,59371⟩,⟨false,59868⟩⟩, ⟨⟨true,6581⟩,⟨true,6443⟩⟩,
        ⟨⟨false,668⟩,⟨false,770⟩⟩, ⟨⟨true,134⟩,⟨true,38⟩⟩], [
        ⟨⟨false,4705975223382⟩,⟨false,4707854854470⟩⟩,
        ⟨⟨true,451810689590⟩,⟨true,451295351422⟩⟩,
        ⟨⟨false,44501652759⟩,⟨false,44586433292⟩⟩, ⟨⟨true,4505467019⟩,⟨true,4493371133⟩⟩,
        ⟨⟨false,462764396⟩,⟨false,464387289⟩⟩, ⟨⟨true,48657897⟩,⟨true,48446858⟩⟩,
        ⟨⟨false,5141069⟩,⟨false,5168077⟩⟩, ⟨⟨true,555163⟩,⟨true,551690⟩⟩,
        ⟨⟨false,59728⟩,⟨false,60229⟩⟩, ⟨⟨true,6621⟩,⟨true,6481⟩⟩,
        ⟨⟨false,672⟩,⟨false,773⟩⟩, ⟨⟨true,134⟩,⟨true,38⟩⟩, ⟨⟨true,29⟩,⟨false,69⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,5530257182313⟩,⟨false,5532369743000⟩⟩, [
        ⟨⟨false,5507078977667⟩,⟨false,5509203398637⟩⟩,
        ⟨⟨true,488701023076⟩,⟨true,488116368205⟩⟩,
        ⟨⟨false,46182275527⟩,⟨false,46273426136⟩⟩, ⟨⟨true,4577844523⟩,⟨true,4565286950⟩⟩,
        ⟨⟨false,465141097⟩,⟨false,466792698⟩⟩, ⟨⟨true,48643095⟩,⟨true,48430627⟩⟩,
        ⟨⟨false,5125031⟩,⟨false,5152086⟩⟩, ⟨⟨true,552662⟩,⟨true,549156⟩⟩,
        ⟨⟨false,59391⟩,⟨false,59936⟩⟩, ⟨⟨true,6613⟩,⟨true,6427⟩⟩,
        ⟨⟨false,652⟩,⟨false,802⟩⟩, ⟨⟨true,166⟩,⟨true,22⟩⟩], [
        ⟨⟨false,5530257182313⟩,⟨false,5532369743000⟩⟩,
        ⟨⟨true,490993290479⟩,⟨true,490407821300⟩⟩,
        ⟨⟨false,46415761116⟩,⟨false,46507194171⟩⟩, ⟨⟨true,4602207167⟩,⟨true,4589599116⟩⟩,
        ⟨⟨false,467714028⟩,⟨false,469373261⟩⟩, ⟨⟨true,48919906⟩,⟨true,48706357⟩⟩,
        ⟨⟨false,5154878⟩,⟨false,5182084⟩⟩, ⟨⟨true,555942⟩,⟨true,552415⟩⟩,
        ⟨⟨false,59748⟩,⟨false,60297⟩⟩, ⟨⟨true,6653⟩,⟨true,6465⟩⟩,
        ⟨⟨false,656⟩,⟨false,805⟩⟩, ⟨⟨true,166⟩,⟨true,22⟩⟩, ⟨⟨true,45⟩,⟨false,101⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,5935689682653⟩,⟨false,5937888616957⟩⟩, [
        ⟨⟨false,5912432255947⟩,⟨false,5914643242762⟩⟩,
        ⟨⟨true,495948488078⟩,⟨true,495333002240⟩⟩,
        ⟨⟨false,46339838462⟩,⟨false,46432318954⟩⟩, ⟨⟨true,4581670686⟩,⟨true,4569063858⟩⟩,
        ⟨⟨false,465236476⟩,⟨false,466889867⟩⟩, ⟨⟨true,48645668⟩,⟨true,48433101⟩⟩,
        ⟨⟨false,5125078⟩,⟨false,5152181⟩⟩, ⟨⟨true,552694⟩,⟨true,549140⟩⟩,
        ⟨⟨false,59375⟩,⟨false,59968⟩⟩, ⟨⟨true,6645⟩,⟨true,6411⟩⟩,
        ⟨⟨false,636⟩,⟨false,834⟩⟩, ⟨⟨true,198⟩,⟨true,6⟩⟩], [
        ⟨⟨false,5935689682653⟩,⟨false,5937888616957⟩⟩,
        ⟨⟨true,498242659076⟩,⟨true,497626353880⟩⟩,
        ⟨⟨false,46573372002⟩,⟨false,46666135328⟩⟩, ⟨⟨true,4606034604⟩,⟨true,4593377278⟩⟩,
        ⟨⟨false,467809441⟩,⟨false,469470464⟩⟩, ⟨⟨true,48922481⟩,⟨true,48708832⟩⟩,
        ⟨⟨false,5154925⟩,⟨false,5182179⟩⟩, ⟨⟨true,555974⟩,⟨true,552399⟩⟩,
        ⟨⟨false,59732⟩,⟨false,60329⟩⟩, ⟨⟨true,6685⟩,⟨true,6449⟩⟩,
        ⟨⟨false,640⟩,⟨false,837⟩⟩, ⟨⟨true,198⟩,⟨true,6⟩⟩, ⟨⟨true,61⟩,⟨false,133⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,6128599748363⟩,⟨false,6130840976284⟩⟩, [
        ⟨⟨false,6105321148771⟩,⟨false,6107574541885⟩⟩,
        ⟨⟨true,493626564824⟩,⟨true,492997299272⟩⟩,
        ⟨⟨false,46381897493⟩,⟨false,46474716188⟩⟩, ⟨⟨true,4580793087⟩,⟨true,4568175750⟩⟩,
        ⟨⟨false,465256241⟩,⟨false,466910004⟩⟩, ⟨⟨true,48645220⟩,⟨true,48432601⟩⟩,
        ⟨⟨false,5125070⟩,⟨false,5152221⟩⟩, ⟨⟨true,552711⟩,⟨true,549109⟩⟩,
        ⟨⟨false,59359⟩,⟨false,60000⟩⟩, ⟨⟨true,6662⟩,⟨true,6380⟩⟩,
        ⟨⟨false,620⟩,⟨false,866⟩⟩, ⟨⟨true,215⟩,⟨false,25⟩⟩], [
        ⟨⟨false,6128599748363⟩,⟨false,6130840976284⟩⟩,
        ⟨⟨true,495920293037⟩,⟨true,495290210731⟩⟩,
        ⟨⟨false,46615441004⟩,⟨false,46708542542⟩⟩, ⟨⟨true,4605156771⟩,⟨true,4592488932⟩⟩,
        ⟨⟨false,467829211⟩,⟨false,469490607⟩⟩, ⟨⟨true,48922033⟩,⟨true,48708332⟩⟩,
        ⟨⟨false,5154917⟩,⟨false,5182219⟩⟩, ⟨⟨true,555991⟩,⟨true,552368⟩⟩,
        ⟨⟨false,59716⟩,⟨false,60361⟩⟩, ⟨⟨true,6702⟩,⟨true,6418⟩⟩,
        ⟨⟨false,624⟩,⟨false,869⟩⟩, ⟨⟨true,215⟩,⟨false,25⟩⟩, ⟨⟨true,77⟩,⟨false,165⟩⟩,
        ⟨⟨true,145⟩,⟨false,95⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,6217393002000⟩,⟨false,6219662902479⟩⟩, [
        ⟨⟨false,6194031772998⟩,⟨false,6196314063886⟩⟩,
        ⟨⟨true,489881375040⟩,⟨true,489245767721⟩⟩,
        ⟨⟨false,46546593574⟩,⟨false,46639908905⟩⟩, ⟨⟨true,4573268035⟩,⟨true,4560619079⟩⟩,
        ⟨⟨false,465611974⟩,⟨false,467267849⟩⟩, ⟨⟨true,48627911⟩,⟨true,48415126⟩⟩,
        ⟨⟨false,5125913⟩,⟨false,5153119⟩⟩, ⟨⟨true,552691⟩,⟨true,549039⟩⟩,
        ⟨⟨false,59343⟩,⟨false,60032⟩⟩, ⟨⟨true,6678⟩,⟨true,6348⟩⟩,
        ⟨⟨false,604⟩,⟨false,898⟩⟩, ⟨⟨true,231⟩,⟨false,57⟩⟩], [
        ⟨⟨false,6217393002000⟩,⟨false,6219662902479⟩⟩,
        ⟨⟨true,492171328256⟩,⟨true,491534908979⟩⟩,
        ⟨⟨false,46780315632⟩,⟨false,46873913716⟩⟩, ⟨⟨true,4597623028⟩,⟨true,4584923551⟩⟩,
        ⟨⟨false,468185380⟩,⟨false,469848887⟩⟩, ⟨⟨true,48904699⟩,⟨true,48690833⟩⟩,
        ⟨⟨false,5155761⟩,⟨false,5183117⟩⟩, ⟨⟨true,555971⟩,⟨true,552298⟩⟩,
        ⟨⟨false,59700⟩,⟨false,60393⟩⟩, ⟨⟨true,6718⟩,⟨true,6386⟩⟩,
        ⟨⟨false,608⟩,⟨false,901⟩⟩, ⟨⟨true,231⟩,⟨false,57⟩⟩, ⟨⟨true,93⟩,⟨false,197⟩⟩,
        ⟨⟨true,161⟩,⟨false,127⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,6256930980007⟩,⟨false,6259217822276⟩⟩, [
        ⟨⟨false,6233463867060⟩,⟨false,6235763257645⟩⟩,
        ⟨⟨true,487016343831⟩,⟨true,486377706799⟩⟩,
        ⟨⟨false,46757698449⟩,⟨false,46851424843⟩⟩, ⟨⟨true,4557492364⟩,⟨true,4544800289⟩⟩,
        ⟨⟨false,466807164⟩,⟨false,468467193⟩⟩, ⟨⟨true,48536187⟩,⟨true,48322964⟩⟩,
        ⟨⟨false,5133019⟩,⟨false,5160309⟩⟩, ⟨⟨true,552152⟩,⟨true,548452⟩⟩,
        ⟨⟨false,59363⟩,⟨false,60100⟩⟩, ⟨⟨true,6694⟩,⟨true,6316⟩⟩,
        ⟨⟨false,588⟩,⟨false,930⟩⟩, ⟨⟨true,247⟩,⟨false,89⟩⟩], [
        ⟨⟨false,6256930980007⟩,⟨false,6259217822276⟩⟩,
        ⟨⟨true,489298384628⟩,⟨true,488658940246⟩⟩,
        ⟨⟨false,46992019976⟩,⟨false,47086029237⟩⟩, ⟨⟨true,4581801336⟩,⟨true,4569058697⟩⟩,
        ⟨⟨false,469384148⟩,⟨false,471051814⟩⟩, ⟨⟨true,48812694⟩,⟨true,48598389⟩⟩,
        ⟨⟨false,5162892⟩,⟨false,5190327⟩⟩, ⟨⟨true,555432⟩,⟨true,551710⟩⟩,
        ⟨⟨false,59720⟩,⟨false,60461⟩⟩, ⟨⟨true,6734⟩,⟨true,6354⟩⟩,
        ⟨⟨false,592⟩,⟨false,933⟩⟩, ⟨⟨true,247⟩,⟨false,89⟩⟩, ⟨⟨true,109⟩,⟨false,229⟩⟩,
        ⟨⟨true,177⟩,⟨false,159⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,6273962689574⟩,⟨false,6276258660578⟩⟩, [
        ⟨⟨false,6250404114983⟩,⟨false,6252712713375⟩⟩,
        ⟨⟨true,485265664276⟩,⟨true,484625365671⟩⟩,
        ⟨⟨false,46939900669⟩,⟨false,47033899769⟩⟩, ⟨⟨true,4538394335⟩,⟨true,4525661848⟩⟩,
        ⟨⟨false,468823309⟩,⟨false,470488768⟩⟩, ⟨⟨true,48321854⟩,⟨true,48107916⟩⟩,
        ⟨⟨false,5155943⟩,⟨false,5183359⟩⟩, ⟨⟨true,549703⟩,⟨true,545944⟩⟩,
        ⟨⟨false,59610⟩,⟨false,60395⟩⟩, ⟨⟨true,6690⟩,⟨true,6264⟩⟩,
        ⟨⟨false,572⟩,⟨false,962⟩⟩, ⟨⟨true,263⟩,⟨false,121⟩⟩], [
        ⟨⟨false,6273962689574⟩,⟨false,6276258660578⟩⟩,
        ⟨⟨true,487538117385⟩,⟨true,486897014807⟩⟩,
        ⟨⟨false,47175234311⟩,⟨false,47269516667⟩⟩, ⟨⟨true,4562595698⟩,⟨true,4549812555⟩⟩,
        ⟨⟨false,471411815⟩,⟨false,473084926⟩⟩, ⟨⟨true,48597120⟩,⟨true,48382097⟩⟩,
        ⟨⟨false,5185952⟩,⟨false,5213514⟩⟩, ⟨⟨true,552969⟩,⟨true,549190⟩⟩,
        ⟨⟨false,59967⟩,⟨false,60756⟩⟩, ⟨⟨true,6730⟩,⟨true,6302⟩⟩,
        ⟨⟨false,576⟩,⟨false,965⟩⟩, ⟨⟨true,263⟩,⟨false,121⟩⟩, ⟨⟨true,125⟩,⟨false,261⟩⟩,
        ⟨⟨true,193⟩,⟨false,191⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 (grid.drop 112) = accB112 := by
    decide +kernel

private theorem integralB :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R BandAcc.zero (grid.drop 0) = accB112 :=
    joinBand grid 0 stepB0 <|
    joinBand grid 16 stepB16 <|
    joinBand grid 32 stepB32 <|
    joinBand grid 48 stepB48 <|
    joinBand grid 64 stepB64 <|
    joinBand grid 80 stepB80 <|
    joinBand grid 96 stepB96 <|
    stepB112

theorem enclosed {θ : ℝ}
        (hz : (⟨⟨true,486322450747⟩,⟨true,475750223557⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 2 bands d0 d1 θ :=
    enclose (p := 2) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,486322450747⟩,⟨true,475750223557⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA112) (ab := accB112)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z29B0
