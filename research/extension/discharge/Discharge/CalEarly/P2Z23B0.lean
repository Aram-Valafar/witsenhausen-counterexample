import Discharge.CalEarly.P2Z23D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z23B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P2Z23D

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

private def midA : Iv := ⟨⟨false,14632725077456⟩,⟨false,14634804566384⟩⟩
private def halfA : Iv := ⟨⟨false,3795347059437⟩,⟨false,3795395079647⟩⟩
private def midB : Iv := ⟨⟨false,22435444273638⟩,⟨false,22437639964679⟩⟩
private def halfB : Iv := ⟨⟨false,4007372136741⟩,⟨false,4007440318653⟩⟩
private def midDiff : Iv := ⟨⟨true,7802835398298⟩,⟨true,7802719196181⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3886098348606⟩,⟨true,3886038781021⟩⟩,
    ⟨⟨false,129392914662⟩,⟨false,129393346347⟩⟩, ⟨⟨false,815921608⟩,⟨false,816019693⟩⟩,
    ⟨⟨true,15745403⟩,⟨true,15744371⟩⟩, ⟨⟨true,771799⟩,⟨true,771731⟩⟩,
    ⟨⟨false,15037⟩,⟨false,15042⟩⟩, ⟨⟨false,811⟩,⟨false,815⟩⟩, ⟨⟨true,10⟩,⟨true,8⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3886036648526⟩,⟨false,3886100513595⟩⟩,
    ⟨⟨false,131935506749⟩,⟨false,131936504714⟩⟩, ⟨⟨false,1168633806⟩,⟨false,1168731684⟩⟩,
    ⟨⟨true,13627241⟩,⟨true,13627100⟩⟩, ⟨⟨true,1037250⟩,⟨true,1037149⟩⟩,
    ⟨⟨false,10983⟩,⟨false,10987⟩⟩, ⟨⟨false,1338⟩,⟨false,1341⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1147903744185⟩,⟨false,1148228416880⟩⟩, [
        ⟨⟨false,1141744146735⟩,⟨false,1142072456049⟩⟩,
        ⟨⟨true,118101606378⟩,⟨true,117997566432⟩⟩,
        ⟨⟨false,12272318710⟩,⟨false,12290978945⟩⟩, ⟨⟨true,1287082897⟩,⟨true,1284252513⟩⟩,
        ⟨⟨false,135191464⟩,⟨false,135587869⟩⟩, ⟨⟨true,14365531⟩,⟨true,14312470⟩⟩,
        ⟨⟨false,1523438⟩,⟨false,1530364⟩⟩, ⟨⟨true,163888⟩,⟨true,162973⟩⟩,
        ⟨⟨false,17508⟩,⟨false,17650⟩⟩, ⟨⟨true,1928⟩,⟨true,1872⟩⟩,
        ⟨⟨false,180⟩,⟨false,231⟩⟩, ⟨⟨true,48⟩,⟨false,2⟩⟩], [
        ⟨⟨false,1147903744185⟩,⟨false,1148228416880⟩⟩,
        ⟨⟨true,118746267131⟩,⟨true,118642164425⟩⟩,
        ⟨⟨false,12340176654⟩,⟨false,12358893034⟩⟩, ⟨⟨true,1294278602⟩,⟨true,1291436731⟩⟩,
        ⟨⟨false,135956189⟩,⟨false,136354445⟩⟩, ⟨⟨true,14447619⟩,⟨true,14394288⟩⟩,
        ⟨⟨false,1532235⟩,⟨false,1539198⟩⟩, ⟨⟨true,164843⟩,⟨true,163926⟩⟩,
        ⟨⟨false,17609⟩,⟨false,17752⟩⟩, ⟨⟨true,1939⟩,⟨true,1880⟩⟩,
        ⟨⟨false,181⟩,⟨false,232⟩⟩, ⟨⟨true,49⟩,⟨false,2⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1941505158552⟩,⟨false,1942003760049⟩⟩, [
        ⟨⟨false,1933111189673⟩,⟨false,1933615526481⟩⟩,
        ⟨⟨true,177181141865⟩,⟨true,177014981182⟩⟩,
        ⟨⟨false,16727998975⟩,⟨false,16755407780⟩⟩, ⟨⟨true,1628424119⟩,⟨true,1624588469⟩⟩,
        ⟨⟨false,161472481⟩,⟨false,161974638⟩⟩, ⟨⟨true,16426218⟩,⟨true,16362522⟩⟩,
        ⟨⟨false,1684829⟩,⟨false,1692820⟩⟩, ⟨⟨true,176820⟩,⟨true,175773⟩⟩,
        ⟨⟨false,18510⟩,⟨false,18708⟩⟩, ⟨⟨true,2036⟩,⟨true,1930⟩⟩,
        ⟨⟨false,166⟩,⟨false,265⟩⟩, ⟨⟨true,80⟩,⟨false,18⟩⟩], [
        ⟨⟨false,1941505158552⟩,⟨false,1942003760049⟩⟩,
        ⟨⟨true,177996484661⟩,⟨true,177830249876⟩⟩,
        ⟨⟨false,16809036571⟩,⟨false,16836516600⟩⟩, ⟨⟨true,1636650299⟩,⟨true,1632800798⟩⟩,
        ⟨⟨false,162318156⟩,⟨false,162822450⟩⟩, ⟨⟨true,16514762⟩,⟨true,16450768⟩⟩,
        ⟨⟨false,1694141⟩,⟨false,1702169⟩⟩, ⟨⟨true,177816⟩,⟨true,176767⟩⟩,
        ⟨⟨false,18617⟩,⟨false,18814⟩⟩, ⟨⟨true,2048⟩,⟨true,1938⟩⟩,
        ⟨⟨false,167⟩,⟨false,266⟩⟩, ⟨⟨true,81⟩,⟨false,18⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2474096377518⟩,⟨false,2474678103121⟩⟩, [
        ⟨⟨false,2465128922822⟩,⟨false,2465717287438⟩⟩,
        ⟨⟨true,201482173316⟩,⟨true,201278931631⟩⟩,
        ⟨⟨false,17871614207⟩,⟨false,17902543583⟩⟩, ⟨⟨true,1684176666⟩,⟨true,1680074896⟩⟩,
        ⟨⟨false,164232334⟩,⟨false,164752956⟩⟩, ⟨⟨true,16567631⟩,⟨true,16502682⟩⟩,
        ⟨⟨false,1692055⟩,⟨false,1700163⟩⟩, ⟨⟨true,177227⟩,⟨true,176131⟩⟩,
        ⟨⟨false,18510⟩,⟨false,18756⟩⟩, ⟨⟨true,2068⟩,⟨true,1914⟩⟩,
        ⟨⟨false,150⟩,⟨false,297⟩⟩, ⟨⟨true,112⟩,⟨false,34⟩⟩], [
        ⟨⟨false,2474096377518⟩,⟨false,2474678103121⟩⟩,
        ⟨⟨true,202325346467⟩,⟨true,202122024588⟩⟩,
        ⟨⟨false,17954035770⟩,⟨false,17985039338⟩⟩, ⟨⟨true,1692473438⟩,⟨true,1688357518⟩⟩,
        ⟨⟨false,165081639⟩,⟨false,165604424⟩⟩, ⟨⟨true,16656369⟩,⟨true,16591118⟩⟩,
        ⟨⟨false,1701376⟩,⟨false,1709521⟩⟩, ⟨⟨true,178223⟩,⟨true,177125⟩⟩,
        ⟨⟨false,18617⟩,⟨false,18862⟩⟩, ⟨⟨true,2080⟩,⟨true,1922⟩⟩,
        ⟨⟨false,151⟩,⟨false,298⟩⟩, ⟨⟨true,113⟩,⟨false,34⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2821056961944⟩,⟨false,2821671153463⟩⟩, [
        ⟨⟨false,2812030067609⟩,⟨false,2812651063304⟩⟩,
        ⟨⟨true,207209518610⟩,⟨true,206983861827⟩⟩,
        ⟨⟨false,17989844704⟩,⟨false,18021708110⟩⟩, ⟨⟨true,1686924604⟩,⟨true,1682789563⟩⟩,
        ⟨⟨false,164298279⟩,⟨false,164820083⟩⟩, ⟨⟨true,16569352⟩,⟨true,16504326⟩⟩,
        ⟨⟨false,1692078⟩,⟨false,1700234⟩⟩, ⟨⟨true,177259⟩,⟨true,176115⟩⟩,
        ⟨⟨false,18494⟩,⟨false,18788⟩⟩, ⟨⟨true,2100⟩,⟨true,1898⟩⟩,
        ⟨⟨false,134⟩,⟨false,329⟩⟩, ⟨⟨true,144⟩,⟨false,50⟩⟩], [
        ⟨⟨false,2821056961944⟩,⟨false,2821671153463⟩⟩,
        ⟨⟨true,208054059095⟩,⟨true,207828319151⟩⟩,
        ⟨⟨false,18072299419⟩,⟨false,18104237256⟩⟩, ⟨⟨true,1695222220⟩,⟨true,1691073020⟩⟩,
        ⟨⟨false,165147604⟩,⟨false,165671570⟩⟩, ⟨⟨true,16658091⟩,⟨true,16592763⟩⟩,
        ⟨⟨false,1701399⟩,⟨false,1709592⟩⟩, ⟨⟨true,178255⟩,⟨true,177109⟩⟩,
        ⟨⟨false,18601⟩,⟨false,18894⟩⟩, ⟨⟨true,2112⟩,⟨true,1906⟩⟩,
        ⟨⟨false,135⟩,⟨false,330⟩⟩, ⟨⟨true,145⟩,⟨false,50⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,3040461976930⟩,⟨false,3041097522097⟩⟩, [
        ⟨⟨false,3031409004405⟩,⟨false,3032051471432⟩⟩,
        ⟨⟨true,204392293201⟩,⟨true,204152736768⟩⟩,
        ⟨⟨false,18041680845⟩,⟨false,18073937037⟩⟩, ⟨⟨true,1685835339⟩,⟨true,1681687656⟩⟩,
        ⟨⟨false,164322860⟩,⟨false,164845111⟩⟩, ⟨⟨true,16568790⟩,⟨true,16503709⟩⟩,
        ⟨⟨false,1692073⟩,⟨false,1700277⟩⟩, ⟨⟨true,177275⟩,⟨true,176083⟩⟩,
        ⟨⟨false,18478⟩,⟨false,18820⟩⟩, ⟨⟨true,2116⟩,⟨true,1866⟩⟩,
        ⟨⟨false,118⟩,⟨false,361⟩⟩, ⟨⟨true,160⟩,⟨false,82⟩⟩], [
        ⟨⟨false,3040461976930⟩,⟨false,3041097522097⟩⟩,
        ⟨⟨true,205236284180⟩,⟨true,204996647875⟩⟩,
        ⟨⟨false,18124147931⟩,⟨false,18156478615⟩⟩, ⟨⟨true,1694132659⟩,⟨true,1689970818⟩⟩,
        ⟨⟨false,165172191⟩,⟨false,165696605⟩⟩, ⟨⟨true,16657528⟩,⟨true,16592146⟩⟩,
        ⟨⟨false,1701394⟩,⟨false,1709635⟩⟩, ⟨⟨true,178271⟩,⟨true,177077⟩⟩,
        ⟨⟨false,18585⟩,⟨false,18926⟩⟩, ⟨⟨true,2128⟩,⟨true,1874⟩⟩,
        ⟨⟨false,119⟩,⟨false,362⟩⟩, ⟨⟨true,161⟩,⟨false,82⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩,
        ⟨⟨true,144⟩,⟨false,96⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,3175138138195⟩,⟨false,3175797743831⟩⟩, [
        ⟨⟨false,3165959098239⟩,⟨false,3166625932682⟩⟩,
        ⟨⟨true,198690557657⟩,⟨true,198442122490⟩⟩,
        ⟨⟨false,18293035523⟩,⟨false,18325966274⟩⟩, ⟨⟨true,1674346621⟩,⟨true,1670152234⟩⟩,
        ⟨⟨false,164865045⟩,⟨false,165390449⟩⟩, ⟨⟨true,16542500⟩,⟨true,16477189⟩⟩,
        ⟨⟨false,1693360⟩,⟨false,1701617⟩⟩, ⟨⟨true,177233⟩,⟨true,175993⟩⟩,
        ⟨⟨false,18462⟩,⟨false,18852⟩⟩, ⟨⟨true,2132⟩,⟨true,1834⟩⟩,
        ⟨⟨false,102⟩,⟨false,393⟩⟩, ⟨⟨true,176⟩,⟨false,114⟩⟩], [
        ⟨⟨false,3175138138195⟩,⟨false,3175797743831⟩⟩,
        ⟨⟨true,199528785234⟩,⟨true,199280278342⟩⟩,
        ⟨⟨false,18375774729⟩,⟨false,18408779820⟩⟩, ⟨⟨true,1682630745⟩,⟨true,1678422170⟩⟩,
        ⟨⟨false,165715029⟩,⟨false,166242603⟩⟩, ⟨⟨true,16631209⟩,⟨true,16565592⟩⟩,
        ⟨⟨false,1702682⟩,⟨false,1710975⟩⟩, ⟨⟨true,178229⟩,⟨true,176987⟩⟩,
        ⟨⟨false,18569⟩,⟨false,18958⟩⟩, ⟨⟨true,2144⟩,⟨true,1842⟩⟩,
        ⟨⟨false,103⟩,⟨false,394⟩⟩, ⟨⟨true,177⟩,⟨false,114⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩,
        ⟨⟨true,160⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,3255385207619⟩,⟨false,3256065785333⟩⟩, [
        ⟨⟨false,3245994661868⟩,⟨false,3246682765616⟩⟩,
        ⟨⟨true,192920924678⟩,⟨true,192666694889⟩⟩,
        ⟨⟨false,18714786105⟩,⟨false,18748468060⟩⟩, ⟨⟨true,1643091717⟩,⟨true,1638820426⟩⟩,
        ⟨⟨false,167211792⟩,⟨false,167745010⟩⟩, ⟨⟨true,16364101⟩,⟨true,16297987⟩⟩,
        ⟨⟨false,1707069⟩,⟨false,1715433⟩⟩, ⟨⟨true,176189⟩,⟨true,174896⟩⟩,
        ⟨⟨false,18522⟩,⟨false,18960⟩⟩, ⟨⟨true,2147⟩,⟨true,1801⟩⟩, ⟨⟨false,86⟩,⟨false,425⟩⟩,
        ⟨⟨true,192⟩,⟨false,146⟩⟩], [
        ⟨⟨false,3255385207619⟩,⟨false,3256065785333⟩⟩,
        ⟨⟨true,193743478872⟩,⟨true,193489186044⟩⟩,
        ⟨⟨false,18798702362⟩,⟨false,18832458652⟩⟩, ⟨⟨true,1651286340⟩,⟨true,1647000793⟩⟩,
        ⟨⟨false,168068657⟩,⟨false,168604065⟩⟩, ⟨⟨true,16452275⟩,⟨true,16385854⟩⟩,
        ⟨⟨false,1716430⟩,⟨false,1724833⟩⟩, ⟨⟨true,177182⟩,⟨true,175885⟩⟩,
        ⟨⟨false,18629⟩,⟨false,19066⟩⟩, ⟨⟨true,2159⟩,⟨true,1809⟩⟩, ⟨⟨false,87⟩,⟨false,426⟩⟩,
        ⟨⟨true,193⟩,⟨false,146⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩, ⟨⟨true,176⟩,⟨false,160⟩⟩,
        ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,3301800581989⟩,⟨false,3302497191405⟩⟩, [
        ⟨⟨false,3292167366523⟩,⟨false,3292871714698⟩⟩,
        ⟨⟨true,188212616104⟩,⟨true,187954563903⟩⟩,
        ⟨⟨false,19198269330⟩,⟨false,19232627087⟩⟩, ⟨⟨true,1593092794⟩,⟨true,1588725142⟩⟩,
        ⟨⟨false,172418441⟩,⟨false,172964283⟩⟩, ⟨⟨true,15818262⟩,⟨true,15750455⟩⟩,
        ⟨⟨false,1764659⟩,⟨false,1773264⟩⟩, ⟨⟨true,170096⟩,⟨true,168732⟩⟩,
        ⟨⟨false,19151⟩,⟨false,19641⟩⟩, ⟨⟨true,2100⟩,⟨true,1706⟩⟩, ⟨⟨false,71⟩,⟨false,458⟩⟩,
        ⟨⟨true,208⟩,⟨false,178⟩⟩], [
        ⟨⟨false,3301800581989⟩,⟨false,3302497191405⟩⟩,
        ⟨⟨true,189010075304⟩,⟨true,188751966043⟩⟩,
        ⟨⟨false,19284798972⟩,⟨false,19319231708⟩⟩, ⟨⟨true,1601013400⟩,⟨true,1596631307⟩⟩,
        ⟨⟨false,173304226⟩,⟨false,173852297⟩⟩, ⟨⟨true,15903365⟩,⟨true,15835243⟩⟩,
        ⟨⟨false,1774349⟩,⟨false,1782992⟩⟩, ⟨⟨true,171050⟩,⟨true,169681⟩⟩,
        ⟨⟨false,19263⟩,⟨false,19752⟩⟩, ⟨⟨true,2112⟩,⟨true,1714⟩⟩, ⟨⟨false,72⟩,⟨false,459⟩⟩,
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
    ⟨true, ⟨⟨false,3073830506294⟩,⟨false,3075132121780⟩⟩, [
        ⟨⟨false,3056516323167⟩,⟨false,3057825214516⟩⟩,
        ⟨⟨true,324054384294⟩,⟨true,323697970646⟩⟩,
        ⟨⟨false,34489781362⟩,⟨false,34552481066⟩⟩, ⟨⟨true,3705986908⟩,⟨true,3696453855⟩⟩,
        ⟨⟨false,398399568⟩,⟨false,399747969⟩⟩, ⟨⟨true,43352211⟩,⟨true,43169358⟩⟩,
        ⟨⟨false,4701456⟩,⟨false,4725610⟩⟩, ⟨⟨true,517621⟩,⟨true,514459⟩⟩,
        ⟨⟨false,56534⟩,⟨false,56970⟩⟩, ⟨⟨true,6312⟩,⟨true,6223⟩⟩,
        ⟨⟨false,667⟩,⟨false,723⟩⟩, ⟨⟨true,102⟩,⟨true,54⟩⟩], [
        ⟨⟨false,3073830506294⟩,⟨false,3075132121780⟩⟩,
        ⟨⟨true,325910728795⟩,⟨true,325553681488⟩⟩,
        ⟨⟨false,34689793941⟩,⟨false,34752722694⟩⟩, ⟨⟨true,3727703492⟩,⟨true,3718127281⟩⟩,
        ⟨⟨false,400760041⟩,⟨false,402115241⟩⟩, ⟨⟨true,43611508⟩,⟨true,43427669⟩⟩,
        ⟨⟨false,4729846⟩,⟨false,4754145⟩⟩, ⟨⟨true,520773⟩,⟨true,517597⟩⟩,
        ⟨⟨false,56882⟩,⟨false,57317⟩⟩, ⟨⟨true,6351⟩,⟨true,6262⟩⟩,
        ⟨⟨false,672⟩,⟨false,726⟩⟩, ⟨⟨true,102⟩,⟨true,54⟩⟩, ⟨⟨true,13⟩,⟨false,37⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,4690896930803⟩,⟨false,4692768420781⟩⟩, [
        ⟨⟨false,4668756026494⟩,⟨false,4670638438509⟩⟩,
        ⟨⟨true,448048977970⟩,⟨true,447532784322⟩⟩,
        ⟨⟨false,44113437305⟩,⟨false,44198306169⟩⟩, ⟨⟨true,4464726069⟩,⟨true,4452625675⟩⟩,
        ⟨⟨false,458426759⟩,⟨false,460049227⟩⟩, ⟨⟨true,48190466⟩,⟨true,47979605⟩⟩,
        ⟨⟨false,5090238⟩,⟨false,5117205⟩⟩, ⟨⟨true,549582⟩,⟨true,546115⟩⟩,
        ⟨⟨false,59113⟩,⟨false,59614⟩⟩, ⟨⟨true,6552⟩,⟨true,6413⟩⟩,
        ⟨⟨false,663⟩,⟨false,768⟩⟩, ⟨⟨true,134⟩,⟨true,38⟩⟩], [
        ⟨⟨false,4690896930803⟩,⟨false,4692768420781⟩⟩,
        ⟨⟨true,450284718934⟩,⟨true,449767761026⟩⟩,
        ⟨⟨false,44343557969⟩,⟨false,44428701515⟩⟩, ⟨⟨true,4488862084⟩,⟨true,4476711873⟩⟩,
        ⟨⟨false,460982256⟩,⟨false,462612315⟩⟩, ⟨⟨true,48465730⟩,⟨true,48253806⟩⟩,
        ⟨⟨false,5119934⟩,⟨false,5147052⟩⟩, ⟨⟨true,552841⟩,⟨true,549359⟩⟩,
        ⟨⟨false,59469⟩,⟨false,59970⟩⟩, ⟨⟨true,6592⟩,⟨true,6453⟩⟩,
        ⟨⟨false,668⟩,⟨false,771⟩⟩, ⟨⟨true,134⟩,⟨true,38⟩⟩, ⟨⟨true,29⟩,⟨false,69⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,5513881412938⟩,⟨false,5515985074258⟩⟩, [
        ⟨⟨false,5490783562043⟩,⟨false,5492899439250⟩⟩,
        ⟨⟨true,487116032272⟩,⟨true,486529252172⟩⟩,
        ⟨⟨false,46021452907⟩,⟨false,46113013545⟩⟩, ⟨⟨true,4561143073⟩,⟨true,4548527867⟩⟩,
        ⟨⟨false,463358698⟩,⟨false,465017674⟩⟩, ⟨⟨true,48451511⟩,⟨true,48238131⟩⟩,
        ⟨⟨false,5103993⟩,⟨false,5131158⟩⟩, ⟨⟨true,550358⟩,⟨true,546838⟩⟩,
        ⟨⟨false,59133⟩,⟨false,59682⟩⟩, ⟨⟨true,6584⟩,⟨true,6397⟩⟩,
        ⟨⟨false,647⟩,⟨false,800⟩⟩, ⟨⟨true,166⟩,⟨true,22⟩⟩], [
        ⟨⟨false,5513881412938⟩,⟨false,5515985074258⟩⟩,
        ⟨⟨true,489399899044⟩,⟨true,488812327497⟩⟩,
        ⟨⟨false,46254047161⟩,⟨false,46345888946⟩⟩, ⟨⟨true,4585409380⟩,⟨true,4572743741⟩⟩,
        ⟨⟨false,465921107⟩,⟨false,467587716⟩⟩, ⟨⟨true,48727153⟩,⟨true,48512704⟩⟩,
        ⟨⟨false,5133708⟩,⟨false,5161025⟩⟩, ⟨⟨true,553617⟩,⟨true,550082⟩⟩,
        ⟨⟨false,59489⟩,⟨false,60038⟩⟩, ⟨⟨true,6624⟩,⟨true,6437⟩⟩,
        ⟨⟨false,652⟩,⟨false,803⟩⟩, ⟨⟨true,166⟩,⟨true,22⟩⟩, ⟨⟨true,45⟩,⟨false,101⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,5919083048605⟩,⟨false,5921272831455⟩⟩, [
        ⟨⟨false,5895906055423⟩,⟨false,5898108251919⟩⟩,
        ⟨⟨true,494357496396⟩,⟨true,493739605347⟩⟩,
        ⟨⟨false,46178846031⟩,⟨false,46271746105⟩⟩, ⟨⟨true,4564964804⟩,⟨true,4552300040⟩⟩,
        ⟨⟨false,463453944⟩,⟨false,465114716⟩⟩, ⟨⟨true,48454082⟩,⟨true,48240601⟩⟩,
        ⟨⟨false,5104040⟩,⟨false,5131253⟩⟩, ⟨⟨true,550390⟩,⟨true,546822⟩⟩,
        ⟨⟨false,59117⟩,⟨false,59714⟩⟩, ⟨⟨true,6616⟩,⟨true,6381⟩⟩,
        ⟨⟨false,631⟩,⟨false,832⟩⟩, ⟨⟨true,198⟩,⟨true,6⟩⟩], [
        ⟨⟨false,5919083048605⟩,⟨false,5921272831455⟩⟩,
        ⟨⟨true,496643264433⟩,⟨true,496024576963⟩⟩,
        ⟨⟨false,46411488173⟩,⟨false,46504669780⟩⟩, ⟨⟨true,4589232378⟩,⟨true,4576517165⟩⟩,
        ⟨⟨false,466016387⟩,⟨false,467684793⟩⟩, ⟨⟨true,48729725⟩,⟨true,48515175⟩⟩,
        ⟨⟨false,5133755⟩,⟨false,5161120⟩⟩, ⟨⟨true,553649⟩,⟨true,550066⟩⟩,
        ⟨⟨false,59473⟩,⟨false,60070⟩⟩, ⟨⟨true,6656⟩,⟨true,6421⟩⟩,
        ⟨⟨false,636⟩,⟨false,835⟩⟩, ⟨⟨true,198⟩,⟨true,6⟩⟩, ⟨⟨true,61⟩,⟨false,133⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,6112079849893⟩,⟨false,6114311845815⟩⟩, [
        ⟨⟨false,6088881668616⟩,⟨false,6091126192709⟩⟩,
        ⟨⟨true,492034141624⟩,⟨true,491402320088⟩⟩,
        ⟨⟨false,46220931748⟩,⟨false,46314173802⟩⟩, ⟨⟨true,4564086661⟩,⟨true,4551411285⟩⟩,
        ⟨⟨false,463473720⟩,⟨false,465134867⟩⟩, ⟨⟨true,48453634⟩,⟨true,48240101⟩⟩,
        ⟨⟨false,5104032⟩,⟨false,5131293⟩⟩, ⟨⟨true,550407⟩,⟨true,546791⟩⟩,
        ⟨⟨false,59101⟩,⟨false,59746⟩⟩, ⟨⟨true,6633⟩,⟨true,6350⟩⟩,
        ⟨⟨false,615⟩,⟨false,864⟩⟩, ⟨⟨true,215⟩,⟨false,25⟩⟩], [
        ⟨⟨false,6112079849893⟩,⟨false,6114311845815⟩⟩,
        ⟨⟨true,494319466572⟩,⟨true,493686851235⟩⟩,
        ⟨⟨false,46453583870⟩,⟨false,46547107464⟩⟩, ⟨⟨true,4588353997⟩,⟨true,4575628174⟩⟩,
        ⟨⟨false,466036169⟩,⟨false,467704950⟩⟩, ⟨⟨true,48729277⟩,⟨true,48514674⟩⟩,
        ⟨⟨false,5133747⟩,⟨false,5161160⟩⟩, ⟨⟨true,553666⟩,⟨true,550035⟩⟩,
        ⟨⟨false,59457⟩,⟨false,60102⟩⟩, ⟨⟨true,6673⟩,⟨true,6390⟩⟩,
        ⟨⟨false,620⟩,⟨false,867⟩⟩, ⟨⟨true,215⟩,⟨false,25⟩⟩, ⟨⟨true,77⟩,⟨false,165⟩⟩,
        ⟨⟨true,145⟩,⟨false,95⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,6201004794776⟩,⟨false,6203265456852⟩⟩, [
        ⟨⟨false,6177723862355⟩,⟨false,6179997280988⟩⟩,
        ⟨⟨true,488283475242⟩,⟨true,487645234447⟩⟩,
        ⟨⟨false,46385864803⟩,⟨false,46479609894⟩⟩, ⟨⟨true,4556551004⟩,⟨true,4543843583⟩⟩,
        ⟨⟨false,463829943⟩,⟨false,465493227⟩⟩, ⟨⟨true,48436301⟩,⟨true,48222601⟩⟩,
        ⟨⟨false,5104876⟩,⟨false,5132191⟩⟩, ⟨⟨true,550387⟩,⟨true,546721⟩⟩,
        ⟨⟨false,59085⟩,⟨false,59778⟩⟩, ⟨⟨true,6649⟩,⟨true,6318⟩⟩,
        ⟨⟨false,599⟩,⟨false,896⟩⟩, ⟨⟨true,231⟩,⟨false,57⟩⟩], [
        ⟨⟨false,6201004794776⟩,⟨false,6203265456852⟩⟩,
        ⟨⟨true,490565019747⟩,⟨true,489925990016⟩⟩,
        ⟨⟨false,46618695720⟩,⟨false,46712722264⟩⟩, ⟨⟨true,4580809636⟩,⟨true,4568051750⟩⟩,
        ⟨⟨false,466392825⟩,⟨false,468063745⟩⟩, ⟨⟨true,48711922⟩,⟨true,48497150⟩⟩,
        ⟨⟨false,5134591⟩,⟨false,5162059⟩⟩, ⟨⟨true,553645⟩,⟨true,549965⟩⟩,
        ⟨⟨false,59441⟩,⟨false,60134⟩⟩, ⟨⟨true,6689⟩,⟨true,6358⟩⟩,
        ⟨⟨false,604⟩,⟨false,899⟩⟩, ⟨⟨true,231⟩,⟨false,57⟩⟩, ⟨⟨true,93⟩,⟨false,197⟩⟩,
        ⟨⟨true,161⟩,⟨false,127⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,6240642848234⟩,⟨false,6242920471811⟩⟩, [
        ⟨⟨false,6217255773394⟩,⟨false,6219546314028⟩⟩,
        ⟨⟨true,485411350687⟩,⟨true,484770042118⟩⟩,
        ⟨⟨false,46597480625⟩,⟨false,46691642193⟩⟩, ⟨⟨true,4540738037⟩,⟨true,4527986910⟩⟩,
        ⟨⟨false,465027891⟩,⟨false,466695386⟩⟩, ⟨⟨true,48344371⟩,⟨true,48130229⟩⟩,
        ⟨⟨false,5112001⟩,⟨false,5139397⟩⟩, ⟨⟨true,549848⟩,⟨true,546134⟩⟩,
        ⟨⟨false,59105⟩,⟨false,59846⟩⟩, ⟨⟨true,6665⟩,⟨true,6286⟩⟩,
        ⟨⟨false,583⟩,⟨false,928⟩⟩, ⟨⟨true,247⟩,⟨false,89⟩⟩], [
        ⟨⟨false,6240642848234⟩,⟨false,6242920471811⟩⟩,
        ⟨⟨true,487684963906⟩,⟨true,487042871104⟩⟩,
        ⟨⟨false,46830912407⟩,⟨false,46925355543⟩⟩, ⟨⟨true,4564950543⟩,⟨true,4552148909⟩⟩,
        ⟨⟨false,467594357⟩,⟨false,469269494⟩⟩, ⟨⟨true,48619711⟩,⟨true,48404492⟩⟩,
        ⟨⟨false,5141737⟩,⟨false,5169288⟩⟩, ⟨⟨true,553106⟩,⟨true,549374⟩⟩,
        ⟨⟨false,59461⟩,⟨false,60202⟩⟩, ⟨⟨true,6705⟩,⟨true,6326⟩⟩,
        ⟨⟨false,588⟩,⟨false,931⟩⟩, ⟨⟨true,247⟩,⟨false,89⟩⟩, ⟨⟨true,109⟩,⟨false,229⟩⟩,
        ⟨⟨true,177⟩,⟨false,159⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,6257735763976⟩,⟨false,6260022538519⟩⟩, [
        ⟨⟨false,6234256910594⟩,⟨false,6236556682908⟩⟩,
        ⟨⟨true,483654504645⟩,⟨true,483011516134⟩⟩,
        ⟨⟨false,46780311479⟩,⟨false,46874749436⟩⟩, ⟨⟨true,4521575494⟩,⟨true,4508783394⟩⟩,
        ⟨⟨false,467050700⟩,⟨false,468723705⟩⟩, ⟨⟨true,48129345⟩,⟨true,47914477⟩⟩,
        ⟨⟨false,5134996⟩,⟨false,5162525⟩⟩, ⟨⟨true,547393⟩,⟨true,543617⟩⟩,
        ⟨⟨false,59352⟩,⟨false,60141⟩⟩, ⟨⟨true,6661⟩,⟨true,6234⟩⟩,
        ⟨⟨false,567⟩,⟨false,960⟩⟩, ⟨⟨true,263⟩,⟨false,121⟩⟩], [
        ⟨⟨false,6257735763976⟩,⟨false,6260022538519⟩⟩,
        ⟨⟨true,485918497650⟩,⟨true,485274728364⟩⟩,
        ⟨⟨false,47014758733⟩,⟨false,47109478651⟩⟩, ⟨⟨true,4545680040⟩,⟨true,4532837340⟩⟩,
        ⟨⟨false,469628725⟩,⟨false,471309384⟩⟩, ⟨⟨true,48403438⟩,⟨true,48187493⟩⟩,
        ⟨⟨false,5164869⟩,⟨false,5192548⟩⟩, ⟨⟨true,550634⟩,⟨true,546844⟩⟩,
        ⟨⟨false,59708⟩,⟨false,60498⟩⟩, ⟨⟨true,6701⟩,⟨true,6274⟩⟩,
        ⟨⟨false,572⟩,⟨false,963⟩⟩, ⟨⟨true,263⟩,⟨false,121⟩⟩, ⟨⟨true,125⟩,⟨false,261⟩⟩,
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
        (hz : (⟨⟨true,613189177029⟩,⟨true,602616949839⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 2 bands d0 d1 θ :=
    enclose (p := 2) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,613189177029⟩,⟨true,602616949839⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA112) (ab := accB112)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z23B0
