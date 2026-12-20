import Discharge.CalEarly.P2Z14D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z14B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P2Z14D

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

private def midA : Iv := ⟨⟨false,14595351797746⟩,⟨false,14597431752474⟩⟩
private def halfA : Iv := ⟨⟨false,3794496369919⟩,⟨false,3794544500884⟩⟩
private def midB : Iv := ⟨⟨false,22396003766347⟩,⟨false,22398200120939⟩⟩
private def halfB : Iv := ⟨⟨false,4006155598677⟩,⟨false,4006223867584⟩⟩
private def midDiff : Iv := ⟨⟨true,7800768368467⟩,⟨true,7800651968598⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3885027235428⟩,⟨true,3884967761651⟩⟩,
    ⟨⟨false,129385458055⟩,⟨false,129385892284⟩⟩, ⟨⟨false,814155788⟩,⟨false,814253919⟩⟩,
    ⟨⟨true,15763870⟩,⟨true,15762834⟩⟩, ⟨⟨true,770655⟩,⟨true,770587⟩⟩,
    ⟨⟨false,15068⟩,⟨false,15074⟩⟩, ⟨⟨false,810⟩,⟨false,814⟩⟩, ⟨⟨true,10⟩,⟨true,8⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3884964950383⟩,⟨false,3885030079243⟩⟩,
    ⟨⟨false,131917886672⟩,⟨false,131918887418⟩⟩, ⟨⟨false,1166877466⟩,⟨false,1166975387⟩⟩,
    ⟨⟨true,13629675⟩,⟨true,13629530⟩⟩, ⟨⟨true,1035592⟩,⟨true,1035493⟩⟩,
    ⟨⟨false,10996⟩,⟨false,11000⟩⟩, ⟨⟨false,1335⟩,⟨false,1339⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1142841617292⟩,⟨false,1143164519140⟩⟩, [
        ⟨⟨false,1136710119370⟩,⟨false,1137036636191⟩⟩,
        ⟨⟨true,117571760294⟩,⟨true,117468338973⟩⟩,
        ⟨⟨false,12216357367⟩,⟨false,12234904742⟩⟩, ⟨⟨true,1281114930⟩,⟨true,1278301815⟩⟩,
        ⟨⟨false,134555276⟩,⟨false,134949251⟩⟩, ⟨⟨true,14296841⟩,⟨true,14244106⟩⟩,
        ⟨⟨false,1516055⟩,⟨false,1522938⟩⟩, ⟨⟨true,163081⟩,⟨true,162174⟩⟩,
        ⟨⟨false,17417⟩,⟨false,17561⟩⟩, ⟨⟨true,1920⟩,⟨true,1860⟩⟩,
        ⟨⟨false,179⟩,⟨false,228⟩⟩, ⟨⟨true,47⟩,⟨false,2⟩⟩], [
        ⟨⟨false,1142841617292⟩,⟨false,1143164519140⟩⟩,
        ⟨⟨true,118213432612⟩,⟨true,118109948905⟩⟩,
        ⟨⟨false,12283895852⟩,⟨false,12302499035⟩⟩, ⟨⟨true,1288276242⟩,⟨true,1285451697⟩⟩,
        ⟨⟨false,135316297⟩,⟨false,135712106⟩⟩, ⟨⟨true,14378523⟩,⟨true,14325523⟩⟩,
        ⟨⟨false,1524811⟩,⟨false,1531724⟩⟩, ⟨⟨true,164031⟩,⟨true,163120⟩⟩,
        ⟨⟨false,17523⟩,⟨false,17667⟩⟩, ⟨⟨true,1929⟩,⟨true,1874⟩⟩,
        ⟨⟨false,180⟩,⟨false,230⟩⟩, ⟨⟨true,47⟩,⟨false,2⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1933917767155⟩,⟨false,1934413788830⟩⟩, [
        ⟨⟨false,1925559450810⟩,⟨false,1926061176386⟩⟩,
        ⟨⟨true,176457358588⟩,⟨true,176292120098⟩⟩,
        ⟨⟨false,16656986381⟩,⟨false,16684239303⟩⟩, ⟨⟨true,1621269467⟩,⟨true,1617456050⟩⟩,
        ⟨⟨false,160742637⟩,⟨false,161241849⟩⟩, ⟨⟨true,16349992⟩,⟨true,16286670⟩⟩,
        ⟨⟨false,1676840⟩,⟨false,1684785⟩⟩, ⟨⟨true,175963⟩,⟨true,174925⟩⟩,
        ⟨⟨false,18415⟩,⟨false,18615⟩⟩, ⟨⟨true,2028⟩,⟨true,1918⟩⟩,
        ⟨⟨false,165⟩,⟨false,262⟩⟩, ⟨⟨true,79⟩,⟨false,18⟩⟩], [
        ⟨⟨false,1933917767155⟩,⟨false,1934413788830⟩⟩,
        ⟨⟨true,177269119882⟩,⟨true,177103807718⟩⟩,
        ⟨⟨false,16737657520⟩,⟨false,16764981261⟩⟩, ⟨⟨true,1629457482⟩,⟨true,1625630288⟩⟩,
        ⟨⟨false,161584306⟩,⟨false,162085632⟩⟩, ⟨⟨true,16438106⟩,⟨true,16374492⟩⟩,
        ⟨⟨false,1686112⟩,⟨false,1694088⟩⟩, ⟨⟨true,176954⟩,⟨true,175911⟩⟩,
        ⟨⟨false,18525⟩,⟨false,18725⟩⟩, ⟨⟨true,2037⟩,⟨true,1932⟩⟩,
        ⟨⟨false,166⟩,⟨false,264⟩⟩, ⟨⟨true,79⟩,⟨false,18⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2465476080471⟩,⟨false,2466054879126⟩⟩, [
        ⟨⟨false,2456545553363⟩,⟨false,2457130956418⟩⟩,
        ⟨⟨true,200707689025⟩,⟨true,200505508581⟩⟩,
        ⟨⟨false,17798062954⟩,⟨false,17828823365⟩⟩, ⟨⟨true,1676890822⟩,⟨true,1672812272⟩⟩,
        ⟨⟨false,163495688⟩,⟨false,164013295⟩⟩, ⟨⟨true,16491042⟩,⟨true,16426468⟩⟩,
        ⟨⟨false,1684048⟩,⟨false,1692107⟩⟩, ⟨⟨true,176370⟩,⟨true,175281⟩⟩,
        ⟨⟨false,18414⟩,⟨false,18663⟩⟩, ⟨⟨true,2060⟩,⟨true,1902⟩⟩,
        ⟨⟨false,149⟩,⟨false,294⟩⟩, ⟨⟨true,111⟩,⟨false,34⟩⟩], [
        ⟨⟨false,2465476080471⟩,⟨false,2466054879126⟩⟩,
        ⟨⟨true,201547215275⟩,⟨true,201344955077⟩⟩,
        ⟨⟨false,17880114640⟩,⟨false,17910948836⟩⟩, ⟨⟨true,1685149245⟩,⟨true,1681056620⟩⟩,
        ⟨⟨false,164340980⟩,⟨false,164860726⟩⟩, ⟨⟨true,16579348⟩,⟨true,16514480⟩⟩,
        ⟨⟨false,1693328⟩,⟨false,1701422⟩⟩, ⟨⟨true,177361⟩,⟨true,176269⟩⟩,
        ⟨⟨false,18525⟩,⟨false,18773⟩⟩, ⟨⟨true,2069⟩,⟨true,1916⟩⟩,
        ⟨⟨false,150⟩,⟨false,296⟩⟩, ⟨⟨true,111⟩,⟨false,34⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2812200061257⟩,⟨false,2812811172922⟩⟩, [
        ⟨⟨false,2803210166933⟩,⟨false,2803828047623⟩⟩,
        ⟨⟨true,206429218349⟩,⟨true,206204678719⟩⟩,
        ⟨⟨false,17916150290⟩,⟨false,17947842495⟩⟩, ⟨⟨true,1679634955⟩,⟨true,1675523220⟩⟩,
        ⟨⟨false,163561535⟩,⟨false,164080317⟩⟩, ⟨⟨true,16492761⟩,⟨true,16428111⟩⟩,
        ⟨⟨false,1684071⟩,⟨false,1692178⟩⟩, ⟨⟨true,176402⟩,⟨true,175265⟩⟩,
        ⟨⟨false,18398⟩,⟨false,18695⟩⟩, ⟨⟨true,2092⟩,⟨true,1886⟩⟩,
        ⟨⟨false,133⟩,⟨false,326⟩⟩, ⟨⟨true,143⟩,⟨false,50⟩⟩], [
        ⟨⟨false,2812200061257⟩,⟨false,2812811172922⟩⟩,
        ⟨⟨true,207270110054⟩,⟨true,207045487701⟩⟩,
        ⟨⟨false,17998235073⟩,⟨false,18030001314⟩⟩, ⟨⟨true,1687894225⟩,⟨true,1683768401⟩⟩,
        ⟨⟨false,164406847⟩,⟨false,164927768⟩⟩, ⟨⟨true,16581068⟩,⟨true,16516123⟩⟩,
        ⟨⟨false,1693351⟩,⟨false,1701493⟩⟩, ⟨⟨true,177393⟩,⟨true,176253⟩⟩,
        ⟨⟨false,18509⟩,⟨false,18805⟩⟩, ⟨⟨true,2101⟩,⟨true,1900⟩⟩,
        ⟨⟨false,134⟩,⟨false,328⟩⟩, ⟨⟨true,143⟩,⟨false,50⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,3031734614614⟩,⟨false,3032367006604⟩⟩, [
        ⟨⟨false,3022718616506⟩,⟨false,3023357895033⟩⟩,
        ⟨⟨true,203609476997⟩,⟨true,203371052832⟩⟩,
        ⟨⟨false,17968037825⟩,⟨false,18000122723⟩⟩, ⟨⟨true,1678544544⟩,⟨true,1674420170⟩⟩,
        ⟨⟨false,163586143⟩,⟨false,164105371⟩⟩, ⟨⟨true,16492198⟩,⟨true,16427493⟩⟩,
        ⟨⟨false,1684066⟩,⟨false,1692221⟩⟩, ⟨⟨true,176418⟩,⟨true,175233⟩⟩,
        ⟨⟨false,18382⟩,⟨false,18727⟩⟩, ⟨⟨true,2108⟩,⟨true,1854⟩⟩,
        ⟨⟨false,117⟩,⟨false,358⟩⟩, ⟨⟨true,159⟩,⟨false,82⟩⟩], [
        ⟨⟨false,3031734614614⟩,⟨false,3032367006604⟩⟩,
        ⟨⟨true,204449818625⟩,⟨true,204211315023⟩⟩,
        ⟨⟨false,18050134992⟩,⟨false,18082293988⟩⟩, ⟨⟨true,1686803522⟩,⟨true,1682665054⟩⟩,
        ⟨⟨false,164431460⟩,⟨false,164952828⟩⟩, ⟨⟨true,16580505⟩,⟨true,16515504⟩⟩,
        ⟨⟨false,1693346⟩,⟨false,1701536⟩⟩, ⟨⟨true,177409⟩,⟨true,176221⟩⟩,
        ⟨⟨false,18493⟩,⟨false,18837⟩⟩, ⟨⟨true,2117⟩,⟨true,1868⟩⟩,
        ⟨⟨false,118⟩,⟨false,360⟩⟩, ⟨⟨true,159⟩,⟨false,82⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩,
        ⟨⟨true,144⟩,⟨false,96⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,3166663656028⟩,⟨false,3167320096770⟩⟩, [
        ⟨⟨false,3157521344137⟩,⟨false,3158184978376⟩⟩,
        ⟨⟨true,197896786067⟩,⟨true,197649479132⟩⟩,
        ⟨⟨false,18219884819⟩,⟨false,18252644479⟩⟩, ⟨⟨true,1667033006⟩,⟨true,1662861893⟩⟩,
        ⟨⟨false,164129412⟩,⟨false,164651802⟩⟩, ⟨⟨true,16465857⟩,⟨true,16400920⟩⟩,
        ⟨⟨false,1685354⟩,⟨false,1693564⟩⟩, ⟨⟨true,176376⟩,⟨true,175143⟩⟩,
        ⟨⟨false,18366⟩,⟨false,18759⟩⟩, ⟨⟨true,2124⟩,⟨true,1822⟩⟩,
        ⟨⟨false,101⟩,⟨false,390⟩⟩, ⟨⟨true,175⟩,⟨false,114⟩⟩], [
        ⟨⟨false,3166663656028⟩,⟨false,3167320096770⟩⟩,
        ⟨⟨true,198731352867⟩,⟨true,198483974644⟩⟩,
        ⟨⟨false,18302254654⟩,⟨false,18335088252⟩⟩, ⟨⟨true,1675278763⟩,⟨true,1671093523⟩⟩,
        ⟨⟨false,164975387⟩,⟨false,165499916⟩⟩, ⟨⟨true,16554131⟩,⟨true,16488896⟩⟩,
        ⟨⟨false,1694635⟩,⟨false,1702880⟩⟩, ⟨⟨true,177367⟩,⟨true,176131⟩⟩,
        ⟨⟨false,18477⟩,⟨false,18869⟩⟩, ⟨⟨true,2133⟩,⟨true,1836⟩⟩,
        ⟨⟨false,102⟩,⟨false,392⟩⟩, ⟨⟨true,175⟩,⟨false,114⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩,
        ⟨⟨true,160⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,3247165908088⟩,⟨false,3247843351299⟩⟩, [
        ⟨⟨false,3237811422033⟩,⟨false,3238496356359⟩⟩,
        ⟨⟨true,192108853070⟩,⟨true,191855739485⟩⟩,
        ⟨⟨false,18642969265⟩,⟨false,18676481409⟩⟩, ⟨⟨true,1635679607⟩,⟨true,1631431460⟩⟩,
        ⟨⟨false,166483518⟩,⟨false,167013742⟩⟩, ⟨⟨true,16286901⟩,⟨true,16221156⟩⟩,
        ⟨⟨false,1699102⟩,⟨false,1707423⟩⟩, ⟨⟨true,175329⟩,⟨true,174042⟩⟩,
        ⟨⟨false,18426⟩,⟨false,18867⟩⟩, ⟨⟨true,2139⟩,⟨true,1789⟩⟩, ⟨⟨false,85⟩,⟨false,422⟩⟩,
        ⟨⟨true,191⟩,⟨false,146⟩⟩], [
        ⟨⟨false,3247165908088⟩,⟨false,3247843351299⟩⟩,
        ⟨⟨true,192927697131⟩,⟨true,192674520955⟩⟩,
        ⟨⟨false,18726519837⟩,⟨false,18760105922⟩⟩, ⟨⟨true,1643835584⟩,⟨true,1639573242⟩⟩,
        ⟨⟨false,167336398⟩,⟨false,167868777⟩⟩, ⟨⟨true,16374635⟩,⟨true,16308599⟩⟩,
        ⟨⟨false,1708426⟩,⟨false,1716782⟩⟩, ⟨⟨true,176317⟩,⟨true,175026⟩⟩,
        ⟨⟨false,18537⟩,⟨false,18978⟩⟩, ⟨⟨true,2148⟩,⟨true,1803⟩⟩, ⟨⟨false,86⟩,⟨false,424⟩⟩,
        ⟨⟨true,191⟩,⟨false,146⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩, ⟨⟨true,176⟩,⟨false,160⟩⟩,
        ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,3293790025242⟩,⟨false,3294483549912⟩⟩, [
        ⟨⟨false,3284191794977⟩,⟨false,3284893024026⟩⟩,
        ⟨⟨true,187379528166⟩,⟨true,187122578220⟩⟩,
        ⟨⟨false,19128594157⟩,⟨false,19162784288⟩⟩, ⟨⟨true,1585460939⟩,⟨true,1581116144⟩⟩,
        ⟨⟨false,171712860⟩,⟨false,172255751⟩⟩, ⟨⟨true,15738701⟩,⟨true,15671259⟩⟩,
        ⟨⟨false,1756938⟩,⟨false,1765503⟩⟩, ⟨⟨true,169209⟩,⟨true,167850⟩⟩,
        ⟨⟨false,19059⟩,⟨false,19552⟩⟩, ⟨⟨true,2092⟩,⟨true,1694⟩⟩, ⟨⟨false,70⟩,⟨false,455⟩⟩,
        ⟨⟨true,207⟩,⟨false,178⟩⟩], [
        ⟨⟨false,3293790025242⟩,⟨false,3294483549912⟩⟩,
        ⟨⟨true,188173166984⟩,⟨true,187916160446⟩⟩,
        ⟨⟨false,19214769498⟩,⟨false,19249034225⟩⟩, ⟨⟨true,1593341713⟩,⟨true,1588982540⟩⟩,
        ⟨⟨false,172594783⟩,⟨false,173139868⟩⟩, ⟨⟨true,15823351⟩,⟨true,15755612⟩⟩,
        ⟨⟨false,1766591⟩,⟨false,1775191⟩⟩, ⟨⟨true,170161⟩,⟨true,168797⟩⟩,
        ⟨⟨false,19175⟩,⟨false,19667⟩⟩, ⟨⟨true,2101⟩,⟨true,1708⟩⟩, ⟨⟨false,71⟩,⟨false,457⟩⟩,
        ⟨⟨true,207⟩,⟨false,178⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩, ⟨⟨true,192⟩,⟨false,192⟩⟩,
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
    ⟨true, ⟨⟨false,3057534914132⟩,⟨false,3058827672635⟩⟩, [
        ⟨⟨false,3040317746751⟩,⟨false,3041618132917⟩⟩,
        ⟨⟨true,322287487926⟩,⟨true,321929740719⟩⟩,
        ⟨⟨false,34295810068⟩,⟨false,34358869850⟩⟩, ⟨⟨true,3684667021⟩,⟨true,3675074204⟩⟩,
        ⟨⟨false,396032316⟩,⟨false,397389202⟩⟩, ⟨⟨true,43090068⟩,⟨true,42906102⟩⟩,
        ⟨⟨false,4672057⟩,⟨false,4696355⟩⟩, ⟨⟨true,514342⟩,⟨true,511165⟩⟩,
        ⟨⟨false,56163⟩,⟨false,56600⟩⟩, ⟨⟨true,6270⟩,⟨true,6181⟩⟩,
        ⟨⟨false,661⟩,⟨false,717⟩⟩, ⟨⟨true,102⟩,⟨true,53⟩⟩], [
        ⟨⟨false,3057534914132⟩,⟨false,3058827672635⟩⟩,
        ⟨⟨true,324133111621⟩,⟨true,323774756737⟩⟩,
        ⟨⟨false,34494638292⟩,⟨false,34557925469⟩⟩, ⟨⟨true,3706251814⟩,⟨true,3696615900⟩⟩,
        ⟨⟨false,398378078⟩,⟨false,399741765⟩⟩, ⟨⟨true,43347720⟩,⟨true,43162766⟩⟩,
        ⟨⟨false,4700266⟩,⟨false,4724700⟩⟩, ⟨⟨true,517474⟩,⟨true,514279⟩⟩,
        ⟨⟨false,56508⟩,⟨false,56949⟩⟩, ⟨⟨true,6309⟩,⟨true,6220⟩⟩,
        ⟨⟨false,667⟩,⟨false,722⟩⟩, ⟨⟨true,102⟩,⟨true,54⟩⟩, ⟨⟨true,13⟩,⟨false,37⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,4668390436560⟩,⟨false,4670249792713⟩⟩, [
        ⟨⟨false,4646366757501⟩,⟨false,4648237521680⟩⟩,
        ⟨⟨true,445784180705⟩,⟨true,445265548368⟩⟩,
        ⟨⟨false,43878890905⟩,⟨false,43964300749⟩⟩, ⟨⟨true,4440100539⟩,⟨true,4427919452⟩⟩,
        ⟨⟨false,455784668⟩,⟨false,457417755⟩⟩, ⟨⟨true,47905653⟩,⟨true,47693482⟩⟩,
        ⟨⟨false,5058926⟩,⟨false,5086049⟩⟩, ⟨⟨true,546141⟩,⟨true,542659⟩⟩,
        ⟨⟨false,58727⟩,⟨false,59232⟩⟩, ⟨⟨true,6510⟩,⟨true,6371⟩⟩,
        ⟨⟨false,657⟩,⟨false,762⟩⟩, ⟨⟨true,134⟩,⟨true,37⟩⟩], [
        ⟨⟨false,4668390436560⟩,⟨false,4670249792713⟩⟩,
        ⟨⟨true,448007536577⟩,⟨true,447488172705⟩⟩,
        ⟨⟨false,44107690218⟩,⟨false,44193372830⟩⟩, ⟨⟨true,4464093358⟩,⟨true,4451862516⟩⟩,
        ⟨⟨false,458324495⟩,⟨false,459965183⟩⟩, ⟨⟨true,48179202⟩,⟨true,47965949⟩⟩,
        ⟨⟨false,5088430⟩,⟨false,5115701⟩⟩, ⟨⟨true,549381⟩,⟨true,545878⟩⟩,
        ⟨⟨false,59084⟩,⟨false,59587⟩⟩, ⟨⟨true,6549⟩,⟨true,6410⟩⟩,
        ⟨⟨false,663⟩,⟨false,767⟩⟩, ⟨⟨true,134⟩,⟨true,38⟩⟩, ⟨⟨true,29⟩,⟨false,69⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,5489434207842⟩,⟨false,5491524603398⟩⟩, [
        ⟨⟨false,5466456246915⟩,⟨false,5468559387604⟩⟩,
        ⟨⟨true,484750560666⟩,⟨true,484160619150⟩⟩,
        ⟨⟨false,45781503687⟩,⟨false,45873673640⟩⟩, ⟨⟨true,4536229722⟩,⟨true,4523528955⟩⟩,
        ⟨⟨false,460700520⟩,⟨false,462370427⟩⟩, ⟨⟨true,48165823⟩,⟨true,47951113⟩⟩,
        ⟨⟨false,5072628⟩,⟨false,5099952⟩⟩, ⟨⟨true,546914⟩,⟨true,543377⟩⟩,
        ⟨⟨false,58747⟩,⟨false,59300⟩⟩, ⟨⟨true,6542⟩,⟨true,6355⟩⟩,
        ⟨⟨false,641⟩,⟨false,794⟩⟩, ⟨⟨true,166⟩,⟨true,21⟩⟩], [
        ⟨⟨false,5489434207842⟩,⟨false,5491524603398⟩⟩,
        ⟨⟨true,487021896459⟩,⟨true,486431197508⟩⟩,
        ⟨⟨false,46012768635⟩,⟨false,46105217786⟩⟩, ⟨⟨true,4560352399⟩,⟨true,4547601249⟩⟩,
        ⟨⟨false,463247232⟩,⟨false,464924787⟩⟩, ⟨⟨true,48439743⟩,⟨true,48223951⟩⟩,
        ⟨⟨false,5102153⟩,⟨false,5129625⟩⟩, ⟨⟨true,550155⟩,⟨true,546598⟩⟩,
        ⟨⟨false,59104⟩,⟨false,59655⟩⟩, ⟨⟨true,6581⟩,⟨true,6394⟩⟩,
        ⟨⟨false,647⟩,⟨false,799⟩⟩, ⟨⟨true,166⟩,⟨true,22⟩⟩, ⟨⟨true,45⟩,⟨false,101⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,5894290133590⟩,⟨false,5896466273889⟩⟩, [
        ⟨⟨false,5871233149737⟩,⟨false,5873422241222⟩⟩,
        ⟨⟨true,491983041813⟩,⟨true,491361569729⟩⟩,
        ⟨⟨false,45938642681⟩,⟨false,46032166372⟩⟩, ⟨⟨true,4540044819⟩,⟨true,4527294044⟩⟩,
        ⟨⟨false,460795563⟩,⟨false,462467282⟩⟩, ⟨⟨true,48168387⟩,⟨true,47953576⟩⟩,
        ⟨⟨false,5072675⟩,⟨false,5100047⟩⟩, ⟨⟨true,546946⟩,⟨true,543361⟩⟩,
        ⟨⟨false,58731⟩,⟨false,59332⟩⟩, ⟨⟨true,6574⟩,⟨true,6339⟩⟩,
        ⟨⟨false,625⟩,⟨false,826⟩⟩, ⟨⟨true,198⟩,⟨true,5⟩⟩], [
        ⟨⟨false,5894290133590⟩,⟨false,5896466273889⟩⟩,
        ⟨⟨true,494256275391⟩,⟨true,493634041002⟩⟩,
        ⟨⟨false,46169955417⟩,⟨false,46263758695⟩⟩, ⟨⟨true,4564168759⟩,⟨true,4551367590⟩⟩,
        ⟨⟨false,463342308⟩,⟨false,465021678⟩⟩, ⟨⟨true,48442308⟩,⟨true,48226415⟩⟩,
        ⟨⟨false,5102200⟩,⟨false,5129720⟩⟩, ⟨⟨true,550187⟩,⟨true,546582⟩⟩,
        ⟨⟨false,59088⟩,⟨false,59687⟩⟩, ⟨⟨true,6613⟩,⟨true,6378⟩⟩,
        ⟨⟨false,631⟩,⟨false,831⟩⟩, ⟨⟨true,198⟩,⟨true,6⟩⟩, ⟨⟨true,61⟩,⟨false,133⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,6087417036953⟩,⟨false,6089635269704⟩⟩, [
        ⟨⟨false,6064338842182⟩,⟨false,6066570143392⟩⟩,
        ⟨⟨true,489657539152⟩,⟨true,489021910075⟩⟩,
        ⟨⟨false,45980768452⟩,⟨false,46074639797⟩⟩, ⟨⟨true,4539165858⟩,⟨true,4526404316⟩⟩,
        ⟨⟨false,460815357⟩,⟨false,462487454⟩⟩, ⟨⟨true,48167939⟩,⟨true,47953075⟩⟩,
        ⟨⟨false,5072667⟩,⟨false,5100087⟩⟩, ⟨⟨true,546963⟩,⟨true,543330⟩⟩,
        ⟨⟨false,58715⟩,⟨false,59364⟩⟩, ⟨⟨true,6591⟩,⟨true,6308⟩⟩,
        ⟨⟨false,609⟩,⟨false,858⟩⟩, ⟨⟨true,215⟩,⟨false,26⟩⟩], [
        ⟨⟨false,6087417036953⟩,⟨false,6089635269704⟩⟩,
        ⟨⟨true,491930329178⟩,⟨true,491293940446⟩⟩,
        ⟨⟨false,46212091178⟩,⟨false,46306242116⟩⟩, ⟨⟨true,4563289564⟩,⟨true,4550477623⟩⟩,
        ⟨⟨false,463362107⟩,⟨false,465041857⟩⟩, ⟨⟨true,48441860⟩,⟨true,48225914⟩⟩,
        ⟨⟨false,5102192⟩,⟨false,5129760⟩⟩, ⟨⟨true,550204⟩,⟨true,546551⟩⟩,
        ⟨⟨false,59072⟩,⟨false,59719⟩⟩, ⟨⟨true,6630⟩,⟨true,6347⟩⟩,
        ⟨⟨false,615⟩,⟨false,863⟩⟩, ⟨⟨true,215⟩,⟨false,25⟩⟩, ⟨⟨true,77⟩,⟨false,165⟩⟩,
        ⟨⟨true,145⟩,⟨false,95⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,6176539738963⟩,⟨false,6178786628248⟩⟩, [
        ⟨⟨false,6153378610207⟩,⟨false,6155638801111⟩⟩,
        ⟨⟨true,485898648171⟩,⟨true,485256483171⟩⟩,
        ⟨⟨false,46146057401⟩,⟨false,46240441434⟩⟩, ⟨⟨true,4531614270⟩,⟨true,4518820041⟩⟩,
        ⟨⟨false,461172311⟩,⟨false,462846586⟩⟩, ⟨⟨true,48150572⟩,⟨true,47935539⟩⟩,
        ⟨⟨false,5073511⟩,⟨false,5100988⟩⟩, ⟨⟨true,546941⟩,⟨true,543260⟩⟩,
        ⟨⟨false,58699⟩,⟨false,59396⟩⟩, ⟨⟨true,6607⟩,⟨true,6276⟩⟩,
        ⟨⟨false,593⟩,⟨false,890⟩⟩, ⟨⟨true,231⟩,⟨false,58⟩⟩], [
        ⟨⟨false,6176539738963⟩,⟨false,6178786628248⟩⟩,
        ⟨⟨true,488167649568⟩,⟨true,487524729888⟩⟩,
        ⟨⟨false,46377559301⟩,⟨false,46472222835⟩⟩, ⟨⟨true,4555729252⟩,⟨true,4542884612⟩⟩,
        ⟨⟨false,463719498⟩,⟨false,465401428⟩⟩, ⟨⟨true,48424470⟩,⟨true,48208357⟩⟩,
        ⟨⟨false,5103038⟩,⟨false,5130662⟩⟩, ⟨⟨true,550182⟩,⟨true,546481⟩⟩,
        ⟨⟨false,59056⟩,⟨false,59751⟩⟩, ⟨⟨true,6646⟩,⟨true,6315⟩⟩,
        ⟨⟨false,599⟩,⟨false,895⟩⟩, ⟨⟨true,231⟩,⟨false,57⟩⟩, ⟨⟨true,93⟩,⟨false,197⟩⟩,
        ⟨⟨true,161⟩,⟨false,127⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,6216328264605⟩,⟨false,6218592144981⟩⟩, [
        ⟨⟨false,6193060604797⟩,⟨false,6195337951202⟩⟩,
        ⟨⟨true,483015858329⟩,⟨true,482370568133⟩⟩,
        ⟨⟨false,46358441447⟩,⟨false,46453250134⟩⟩, ⟨⟨true,4515745229⟩,⟨true,4502906409⟩⟩,
        ⟨⟨false,462374402⟩,⟨false,464052978⟩⟩, ⟨⟨true,48058333⟩,⟨true,47842846⟩⟩,
        ⟨⟨false,5080659⟩,⟨false,5108217⟩⟩, ⟨⟨true,546402⟩,⟨true,542669⟩⟩,
        ⟨⟨false,58719⟩,⟨false,59464⟩⟩, ⟨⟨true,6623⟩,⟨true,6244⟩⟩,
        ⟨⟨false,577⟩,⟨false,922⟩⟩, ⟨⟨true,247⟩,⟨false,90⟩⟩], [
        ⟨⟨false,6216328264605⟩,⟨false,6218592144981⟩⟩,
        ⟨⟨true,485276900073⟩,⟨true,484630860039⟩⟩,
        ⟨⟨false,46590546314⟩,⟨false,46685634609⟩⟩, ⟨⟨true,4539813928⟩,⟨true,4526924660⟩⟩,
        ⟨⟨false,464925185⟩,⟨false,466611423⟩⟩, ⟨⟨true,48331949⟩,⟨true,48115382⟩⟩,
        ⟨⟨false,5110207⟩,⟨false,5137914⟩⟩, ⟨⟨true,549641⟩,⟨true,545890⟩⟩,
        ⟨⟨false,59076⟩,⟨false,59819⟩⟩, ⟨⟨true,6662⟩,⟨true,6283⟩⟩,
        ⟨⟨false,583⟩,⟨false,927⟩⟩, ⟨⟨true,247⟩,⟨false,89⟩⟩, ⟨⟨true,109⟩,⟨false,229⟩⟩,
        ⟨⟨true,177⟩,⟨false,159⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,6233513329656⟩,⟨false,6235786394416⟩⟩, [
        ⟨⟨false,6210153414241⟩,⟨false,6212440028231⟩⟩,
        ⟨⟨true,481249728803⟩,⟨true,480602730894⟩⟩,
        ⟨⟨false,46542218635⟩,⟨false,46637309289⟩⟩, ⟨⟨true,4496485565⟩,⟨true,4483604933⟩⟩,
        ⟨⟨false,464407243⟩,⟨false,466091443⟩⟩, ⟨⟨true,47842264⟩,⟨true,47626035⟩⟩,
        ⟨⟨false,5103763⟩,⟨false,5131458⟩⟩, ⟨⟨true,543932⟩,⟨true,540142⟩⟩,
        ⟨⟨false,58966⟩,⟨false,59759⟩⟩, ⟨⟨true,6619⟩,⟨true,6192⟩⟩,
        ⟨⟨false,561⟩,⟨false,954⟩⟩, ⟨⟨true,263⟩,⟨false,122⟩⟩], [
        ⟨⟨false,6233513329656⟩,⟨false,6235786394416⟩⟩,
        ⟨⟨true,483501101370⟩,⟨true,482853357202⟩⟩,
        ⟨⟨false,46775344035⟩,⟨false,46870714686⟩⟩, ⟨⟨true,4520445783⟩,⟨true,4507514600⟩⟩,
        ⟨⟨false,466969640⟩,⟨false,468661515⟩⟩, ⟨⟨true,48114629⟩,⟨true,47897320⟩⟩,
        ⟨⟨false,5133448⟩,⟨false,5161289⟩⟩, ⟨⟨true,547157⟩,⟨true,543349⟩⟩,
        ⟨⟨false,59324⟩,⟨false,60116⟩⟩, ⟨⟨true,6658⟩,⟨true,6231⟩⟩,
        ⟨⟨false,567⟩,⟨false,959⟩⟩, ⟨⟨true,263⟩,⟨false,121⟩⟩, ⟨⟨true,125⟩,⟨false,261⟩⟩,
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
        (hz : (⟨⟨true,803489266452⟩,⟨true,792917039262⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 2 bands d0 d1 θ :=
    enclose (p := 2) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,803489266452⟩,⟨true,792917039262⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA112) (ab := accB112)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z14B0
