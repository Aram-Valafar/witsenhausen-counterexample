import Discharge.CalEarly.P2Z79D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z79B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P2Z79D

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

private def midA : Iv := ⟨⟨false,14865456902490⟩,⟨false,14867536313797⟩⟩
private def halfA : Iv := ⟨⟨false,3800684693520⟩,⟨false,3800732695279⟩⟩
private def midB : Iv := ⟨⟨false,22681118216692⟩,⟨false,22683313797178⟩⟩
private def halfB : Iv := ⟨⟨false,4014976620677⟩,⟨false,4015044788107⟩⟩
private def midDiff : Iv := ⟨⟨true,7815777483383⟩,⟨true,7815661314198⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3892802195213⟩,⟨true,3892739072707⟩⟩,
    ⟨⟨false,129440326763⟩,⟨false,129440758025⟩⟩, ⟨⟨false,826889982⟩,⟨false,826988059⟩⟩,
    ⟨⟨true,15632092⟩,⟨true,15631061⟩⟩, ⟨⟨true,778900⟩,⟨true,778830⟩⟩,
    ⟨⟨false,14847⟩,⟨false,14852⟩⟩, ⟨⟨false,821⟩,⟨false,825⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3892740592585⟩,⟨false,3892800707790⟩⟩,
    ⟨⟨false,132046258462⟩,⟨false,132047255965⟩⟩, ⟨⟨false,1179579237⟩,⟨false,1179677108⟩⟩,
    ⟨⟨true,13613697⟩,⟨true,13613557⟩⟩, ⟨⟨true,1047670⟩,⟨true,1047571⟩⟩,
    ⟨⟨false,10895⟩,⟨false,10899⟩⟩, ⟨⟨false,1362⟩,⟨false,1366⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1180003189618⟩,⟨false,1180339861789⟩⟩, [
        ⟨⟨false,1173665058429⟩,⟨false,1174005830450⟩⟩,
        ⟨⟨true,121464874547⟩,⟨true,121353599528⟩⟩,
        ⟨⟨false,12627213820⟩,⟨false,12647263626⟩⟩, ⟨⟨true,1325037837⟩,⟨true,1321993339⟩⟩,
        ⟨⟨false,139226639⟩,⟨false,139653040⟩⟩, ⟨⟨true,14803175⟩,⟨true,14746130⟩⟩,
        ⟨⟨false,1570271⟩,⟨false,1577706⟩⟩, ⟨⟨true,169032⟩,⟨true,168057⟩⟩,
        ⟨⟨false,18062⟩,⟨false,18210⟩⟩, ⟨⟨true,1990⟩,⟨true,1929⟩⟩,
        ⟨⟨false,187⟩,⟨false,238⟩⟩, ⟨⟨true,49⟩,⟨false,1⟩⟩], [
        ⟨⟨false,1180003189618⟩,⟨false,1180339861789⟩⟩,
        ⟨⟨true,122128506655⟩,⟨true,122017183103⟩⟩,
        ⟨⟨false,12697101628⟩,⟨false,12717209805⟩⟩, ⟨⟨true,1332452338⟩,⟨true,1329395693⟩⟩,
        ⟨⟨false,140014924⟩,⟨false,140443286⟩⟩, ⟨⟨true,14887839⟩,⟨true,14830500⟩⟩,
        ⟨⟨false,1579343⟩,⟨false,1586825⟩⟩, ⟨⟨true,170017⟩,⟨true,169039⟩⟩,
        ⟨⟨false,18165⟩,⟨false,18319⟩⟩, ⟨⟨true,2001⟩,⟨true,1944⟩⟩,
        ⟨⟨false,189⟩,⟨false,238⟩⟩, ⟨⟨true,49⟩,⟨false,1⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1989547254406⟩,⟨false,1990063348778⟩⟩, [
        ⟨⟨false,1980926921963⟩,⟨false,1981449439139⟩⟩,
        ⟨⟨true,181770750146⟩,⟨true,181593202080⟩⟩,
        ⟨⟨false,17177879469⟩,⟨false,17207280449⟩⟩, ⟨⟨true,1673904465⟩,⟨true,1669785919⟩⟩,
        ⟨⟨false,166098524⟩,⟨false,166637811⟩⟩, ⟨⟨true,16911793⟩,⟨true,16843407⟩⟩,
        ⟨⟨false,1735468⟩,⟨false,1744035⟩⟩, ⟨⟨true,182277⟩,⟨true,181166⟩⟩,
        ⟨⟨false,19090⟩,⟨false,19294⟩⟩, ⟨⟨true,2099⟩,⟨true,1989⟩⟩,
        ⟨⟨false,173⟩,⟨false,272⟩⟩, ⟨⟨true,81⟩,⟨false,17⟩⟩], [
        ⟨⟨false,1989547254406⟩,⟨false,1990063348778⟩⟩,
        ⟨⟨true,182608812891⟩,⟨true,182431210655⟩⟩,
        ⟨⟨false,17261244391⟩,⟨false,17290719290⟩⟩, ⟨⟨true,1682373318⟩,⟨true,1678240163⟩⟩,
        ⟨⟨false,166969675⟩,⟨false,167511217⟩⟩, ⟨⟨true,17003069⟩,⟨true,16934364⟩⟩,
        ⟨⟨false,1745065⟩,⟨false,1753685⟩⟩, ⟨⟨true,183307⟩,⟨true,182191⟩⟩,
        ⟨⟨false,19196⟩,⟨false,19407⟩⟩, ⟨⟨true,2110⟩,⟨true,2004⟩⟩,
        ⟨⟨false,175⟩,⟨false,272⟩⟩, ⟨⟨true,81⟩,⟨false,17⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2528630913804⟩,⟨false,2529232476012⟩⟩, [
        ⟨⟨false,2519429033079⟩,⟨false,2520038008326⟩⟩,
        ⟨⟨true,206391510917⟩,⟨true,206174536882⟩⟩,
        ⟨⟨false,18337414233⟩,⟨false,18370552006⟩⟩, ⟨⟨true,1730488574⟩,⟨true,1726088203⟩⟩,
        ⟨⟨false,168900969⟩,⟨false,169459765⟩⟩, ⟨⟨true,17055535⟩,⟨true,16985825⟩⟩,
        ⟨⟨false,1742816⟩,⟨false,1751503⟩⟩, ⟨⟨true,182692⟩,⟨true,181529⟩⟩,
        ⟨⟨false,19090⟩,⟨false,19342⟩⟩, ⟨⟨true,2131⟩,⟨true,1973⟩⟩,
        ⟨⟨false,157⟩,⟨false,304⟩⟩, ⟨⟨true,113⟩,⟨false,33⟩⟩], [
        ⟨⟨false,2528630913804⟩,⟨false,2529232476012⟩⟩,
        ⟨⟨true,207257815412⟩,⟨true,207040782599⟩⟩,
        ⟨⟨false,18422184660⟩,⟨false,18455399384⟩⟩, ⟨⟨true,1739029167⟩,⟨true,1734613883⟩⟩,
        ⟨⟨false,169775811⟩,⟨false,170336893⟩⟩, ⟨⟨true,17147011⟩,⟨true,17076971⟩⟩,
        ⟨⟨false,1752424⟩,⟨false,1761163⟩⟩, ⟨⟨true,183722⟩,⟨true,182555⟩⟩,
        ⟨⟨false,19196⟩,⟨false,19455⟩⟩, ⟨⟨true,2142⟩,⟨true,1988⟩⟩,
        ⟨⟨false,159⟩,⟨false,304⟩⟩, ⟨⟨true,113⟩,⟨false,33⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2877072648060⟩,⟨false,2877707675249⟩⟩, [
        ⟨⟨false,2867810865457⟩,⟨false,2868453489706⟩⟩,
        ⟨⟨true,212155782055⟩,⟨true,211915099480⟩⟩,
        ⟨⟨false,18456527624⟩,⟨false,18490644569⟩⟩, ⟨⟨true,1733260880⟩,⟨true,1728825752⟩⟩,
        ⟨⟨false,168967526⟩,⟨false,169527549⟩⟩, ⟨⟨true,17057276⟩,⟨true,16987485⟩⟩,
        ⟨⟨false,1742839⟩,⟨false,1751574⟩⟩, ⟨⟨true,182724⟩,⟨true,181513⟩⟩,
        ⟨⟨false,19074⟩,⟨false,19374⟩⟩, ⟨⟨true,2163⟩,⟨true,1957⟩⟩,
        ⟨⟨false,141⟩,⟨false,336⟩⟩, ⟨⟨true,145⟩,⟨false,49⟩⟩], [
        ⟨⟨false,2877072648060⟩,⟨false,2877707675249⟩⟩,
        ⟨⟨true,213023465627⟩,⟨true,212782721454⟩⟩,
        ⟨⟨false,18541331517⟩,⟨false,18575525662⟩⟩, ⟨⟨true,1741802328⟩,⟨true,1737352277⟩⟩,
        ⟨⟨false,169842391⟩,⟨false,170404698⟩⟩, ⟨⟨true,17148752⟩,⟨true,17078632⟩⟩,
        ⟨⟨false,1752447⟩,⟨false,1761234⟩⟩, ⟨⟨true,183754⟩,⟨true,182539⟩⟩,
        ⟨⟨false,19180⟩,⟨false,19487⟩⟩, ⟨⟨true,2174⟩,⟨true,1972⟩⟩,
        ⟨⟨false,143⟩,⟨false,336⟩⟩, ⟨⟨true,145⟩,⟨false,49⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,3095671649104⟩,⟨false,3096328508406⟩⟩, [
        ⟨⟨false,3086383943107⟩,⟨false,3087048525871⟩⟩,
        ⟨⟨true,209354471148⟩,⟨true,209099203846⟩⟩,
        ⟨⟨false,18508037620⟩,⟨false,18542563086⟩⟩, ⟨⟨true,1732178904⟩,⟨true,1727730716⟩⟩,
        ⟨⟨false,168991936⟩,⟨false,169552414⟩⟩, ⟨⟨true,17056716⟩,⟨true,16986870⟩⟩,
        ⟨⟨false,1742834⟩,⟨false,1751617⟩⟩, ⟨⟨true,182740⟩,⟨true,181481⟩⟩,
        ⟨⟨false,19058⟩,⟨false,19406⟩⟩, ⟨⟨true,2179⟩,⟨true,1925⟩⟩,
        ⟨⟨false,125⟩,⟨false,368⟩⟩, ⟨⟨true,161⟩,⟨false,81⟩⟩], [
        ⟨⟨false,3095671649104⟩,⟨false,3096328508406⟩⟩,
        ⟨⟨true,210221608729⟩,⟨true,209966283171⟩⟩,
        ⟨⟨false,18592853800⟩,⟨false,18627456530⟩⟩, ⟨⟨true,1740720060⟩,⟨true,1736256951⟩⟩,
        ⟨⟨false,169866809⟩,⟨false,170429570⟩⟩, ⟨⟨true,17148192⟩,⟨true,17078017⟩⟩,
        ⟨⟨false,1752442⟩,⟨false,1761277⟩⟩, ⟨⟨true,183770⟩,⟨true,182507⟩⟩,
        ⟨⟨false,19164⟩,⟨false,19519⟩⟩, ⟨⟨true,2190⟩,⟨true,1940⟩⟩,
        ⟨⟨false,127⟩,⟨false,368⟩⟩, ⟨⟨true,161⟩,⟨false,81⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩,
        ⟨⟨true,144⟩,⟨false,96⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,3228780715688⟩,⟨false,3229461743780⟩⟩, [
        ⟨⟨false,3219368459003⟩,⟨false,3220057532655⟩⟩,
        ⟨⟨true,203720753656⟩,⟨true,203456271201⟩⟩,
        ⟨⟨false,18756330681⟩,⟨false,18791560039⟩⟩, ⟨⟨true,1720832293⟩,⟨true,1716335617⟩⟩,
        ⟨⟨false,169527344⟩,⟨false,170091077⟩⟩, ⟨⟨true,17030760⟩,⟨true,16960674⟩⟩,
        ⟨⟨false,1744102⟩,⟨false,1752942⟩⟩, ⟨⟨true,182698⟩,⟨true,181391⟩⟩,
        ⟨⟨false,19042⟩,⟨false,19438⟩⟩, ⟨⟨true,2195⟩,⟨true,1893⟩⟩,
        ⟨⟨false,109⟩,⟨false,400⟩⟩, ⟨⟨true,177⟩,⟨false,113⟩⟩], [
        ⟨⟨false,3228780715688⟩,⟨false,3229461743780⟩⟩,
        ⟨⟨true,204582198361⟩,⟨true,204317666048⟩⟩,
        ⟨⟨false,18841415614⟩,⟨false,18876722090⟩⟩, ⟨⟨true,1729360421⟩,⟨true,1724848789⟩⟩,
        ⟨⟨false,170402863⟩,⟨false,170968883⟩⟩, ⟨⟨true,17122203⟩,⟨true,17051788⟩⟩,
        ⟨⟨false,1753713⟩,⟨false,1762604⟩⟩, ⟨⟨true,183728⟩,⟨true,182417⟩⟩,
        ⟨⟨false,19148⟩,⟨false,19551⟩⟩, ⟨⟨true,2206⟩,⟨true,1908⟩⟩,
        ⟨⟨false,111⟩,⟨false,400⟩⟩, ⟨⟨true,177⟩,⟨false,113⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩,
        ⟨⟨true,160⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,3307453609788⟩,⟨false,3308155457488⟩⟩, [
        ⟨⟨false,3297833960176⟩,⟨false,3298544163427⟩⟩,
        ⟨⟨true,198064081625⟩,⟨true,197793662989⟩⟩,
        ⟨⟨false,19169842642⟩,⟨false,19205846178⟩⟩, ⟨⟨true,1690186124⟩,⟨true,1685609953⟩⟩,
        ⟨⟨false,171828562⟩,⟨false,172400352⟩⟩, ⟨⟨true,16855804⟩,⟨true,16784894⟩⟩,
        ⟨⟨false,1757547⟩,⟨false,1766496⟩⟩, ⟨⟨true,181676⟩,⟨true,180314⟩⟩,
        ⟨⟨false,19101⟩,⟨false,19545⟩⟩, ⟨⟨true,2210⟩,⟨true,1860⟩⟩, ⟨⟨false,93⟩,⟨false,432⟩⟩,
        ⟨⟨true,193⟩,⟨false,145⟩⟩], [
        ⟨⟨false,3307453609788⟩,⟨false,3308155457488⟩⟩,
        ⟨⟨true,198910156873⟩,⟨true,198639697515⟩⟩,
        ⟨⟨false,19256081883⟩,⟨false,19292162540⟩⟩, ⟨⟨true,1698626470⟩,⟨true,1694035277⟩⟩,
        ⟨⟨false,172710832⟩,⟨false,173284925⟩⟩, ⟨⟨true,16946723⟩,⟨true,16875483⟩⟩,
        ⟨⟨false,1767196⟩,⟨false,1776201⟩⟩, ⟨⟨true,182700⟩,⟨true,181338⟩⟩,
        ⟨⟨false,19207⟩,⟨false,19658⟩⟩, ⟨⟨true,2221⟩,⟨true,1875⟩⟩, ⟨⟨false,95⟩,⟨false,432⟩⟩,
        ⟨⟨true,193⟩,⟨false,145⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩, ⟨⟨true,176⟩,⟨false,160⟩⟩,
        ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,3352587273512⟩,⟨false,3353304875861⟩⟩, [
        ⟨⟨false,3342731544166⟩,⟨false,3343457723684⟩⟩,
        ⟨⟨true,193484864623⟩,⟨true,193210582852⟩⟩,
        ⟨⟨false,19640166035⟩,⟨false,19676857151⟩⟩, ⟨⟨true,1641537943⟩,⟨true,1636863319⟩⟩,
        ⟨⟨false,176895644⟩,⟨false,177480367⟩⟩, ⟨⟨true,16324473⟩,⟨true,16251836⟩⟩,
        ⟨⟨false,1813617⟩,⟨false,1822814⟩⟩, ⟨⟨true,175740⟩,⟨true,174305⟩⟩,
        ⟨⟨false,19713⟩,⟨false,20209⟩⟩, ⟨⟨true,2164⟩,⟨true,1765⟩⟩, ⟨⟨false,78⟩,⟨false,465⟩⟩,
        ⟨⟨true,209⟩,⟨false,177⟩⟩], [
        ⟨⟨false,3352587273512⟩,⟨false,3353304875861⟩⟩,
        ⟨⟨true,194306521154⟩,⟨true,194032205412⟩⟩,
        ⟨⟨false,19728948767⟩,⟨false,19765717641⟩⟩, ⟨⟨true,1649711541⟩,⟨true,1645021706⟩⟩,
        ⟨⟨false,177806073⟩,⟨false,178393134⟩⟩, ⟨⟨true,16412403⟩,⟨true,16339428⟩⟩,
        ⟨⟨false,1823586⟩,⟨false,1832839⟩⟩, ⟨⟨true,176730⟩,⟨true,175296⟩⟩,
        ⟨⟨false,19824⟩,⟨false,20324⟩⟩, ⟨⟨true,2174⟩,⟨true,1780⟩⟩, ⟨⟨false,80⟩,⟨false,465⟩⟩,
        ⟨⟨true,209⟩,⟨false,177⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩, ⟨⟨true,192⟩,⟨false,192⟩⟩,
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
    ⟨true, ⟨⟨false,3177567810563⟩,⟨false,3178928768212⟩⟩, [
        ⟨⟨false,3159634526781⟩,⟨false,3161001720807⟩⟩,
        ⟨⟨true,335316662235⟩,⟨true,334956761100⟩⟩,
        ⟨⟨false,35725144089⟩,⟨false,35788041409⟩⟩, ⟨⟨true,3842199554⟩,⟨true,3832651550⟩⟩,
        ⟨⟨false,413484112⟩,⟨false,414834830⟩⟩, ⟨⟨true,45030676⟩,⟨true,44847339⟩⟩,
        ⟨⟨false,4888884⟩,⟨false,4913133⟩⟩, ⟨⟨true,538658⟩,⟨true,535477⟩⟩,
        ⟨⟨false,58901⟩,⟨false,59339⟩⟩, ⟨⟨true,6580⟩,⟨true,6490⟩⟩,
        ⟨⟨false,698⟩,⟨false,753⟩⟩, ⟨⟨true,105⟩,⟨true,56⟩⟩], [
        ⟨⟨false,3177567810563⟩,⟨false,3178928768212⟩⟩,
        ⟨⟨true,337241371005⟩,⟨true,336880733371⟩⟩,
        ⟨⟨false,35932717590⟩,⟨false,35995854803⟩⟩, ⟨⟨true,3864758499⟩,⟨true,3855166109⟩⟩,
        ⟨⟨false,415938543⟩,⟨false,417296209⟩⟩, ⟨⟨true,45300531⟩,⟨true,45116189⟩⟩,
        ⟨⟨false,4918461⟩,⟨false,4942855⟩⟩, ⟨⟨true,541942⟩,⟨true,538748⟩⟩,
        ⟨⟨false,59261⟩,⟨false,59704⟩⟩, ⟨⟨true,6620⟩,⟨true,6529⟩⟩,
        ⟨⟨false,701⟩,⟨false,758⟩⟩, ⟨⟨true,106⟩,⟨true,56⟩⟩, ⟨⟨true,13⟩,⟨false,37⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,4833964823203⟩,⟨false,4835917537658⟩⟩, [
        ⟨⟨false,4811076392472⟩,⟨false,4813038601675⟩⟩,
        ⟨⟨true,462470050263⟩,⟨true,461951161712⟩⟩,
        ⟨⟨false,45605704894⟩,⟨false,45690569501⟩⟩, ⟨⟨true,4621979044⟩,⟨true,4609886607⟩⟩,
        ⟨⟨false,475251689⟩,⟨false,476874415⟩⟩, ⟨⟨true,50013607⟩,⟨true,49802421⟩⟩,
        ⟨⟨false,5289797⟩,⟨false,5316850⟩⟩, ⟨⟨true,571639⟩,⟨true,568155⟩⟩,
        ⟨⟨false,61567⟩,⟨false,62068⟩⟩, ⟨⟨true,6831⟩,⟨true,6686⟩⟩,
        ⟨⟨false,695⟩,⟨false,798⟩⟩, ⟨⟨true,137⟩,⟨true,40⟩⟩], [
        ⟨⟨false,4833964823203⟩,⟨false,4835917537658⟩⟩,
        ⟨⟨true,464784712017⟩,⟨true,464264931380⟩⟩,
        ⟨⟨false,45844256822⟩,⟨false,45929408669⟩⟩, ⟨⟨true,4647029990⟩,⟨true,4634886380⟩⟩,
        ⟨⟨false,477907216⟩,⟨false,479537693⟩⟩, ⟨⟨true,50299949⟩,⟨true,50087667⟩⟩,
        ⟨⟨false,5320721⟩,⟨false,5347928⟩⟩, ⟨⟨true,575032⟩,⟨true,571538⟩⟩,
        ⟨⟨false,61938⟩,⟨false,62443⟩⟩, ⟨⟨true,6873⟩,⟨true,6726⟩⟩,
        ⟨⟨false,698⟩,⟨false,803⟩⟩, ⟨⟨true,138⟩,⟨true,40⟩⟩, ⟨⟨true,29⟩,⟨false,69⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,5669174223657⟩,⟨false,5671366601059⟩⟩, [
        ⟨⟨false,5645311952121⟩,⟨false,5647514992144⟩⟩,
        ⟨⟨true,502173528757⟩,⟨true,501585481052⟩⟩,
        ⟨⟨false,47547677285⟩,⟨false,47639098546⟩⟩, ⟨⟨true,4720225463⟩,⟨true,4707627264⟩⟩,
        ⟨⟨false,480284639⟩,⟨false,481943340⟩⟩, ⟨⟨true,50280239⟩,⟨true,50066569⟩⟩,
        ⟨⟨false,5303868⟩,⟨false,5331116⟩⟩, ⟨⟨true,572432⟩,⟨true,568894⟩⟩,
        ⟨⟨false,61587⟩,⟨false,62136⟩⟩, ⟨⟨true,6863⟩,⟨true,6670⟩⟩,
        ⟨⟨false,679⟩,⟨false,830⟩⟩, ⟨⟨true,169⟩,⟨true,24⟩⟩], [
        ⟨⟨false,5669174223657⟩,⟨false,5671366601059⟩⟩,
        ⟨⟨true,504537236282⟩,⟨true,503948264729⟩⟩,
        ⟨⟨false,47788753128⟩,⟨false,47880468266⟩⟩, ⟨⟨true,4745409514⟩,⟨true,4732759509⟩⟩,
        ⟨⟨false,482947231⟩,⟨false,484613730⟩⟩, ⟨⟨true,50566968⟩,⟨true,50352197⟩⟩,
        ⟨⟨false,5334813⟩,⟨false,5362215⟩⟩, ⟨⟨true,575827⟩,⟨true,572279⟩⟩,
        ⟨⟨false,61958⟩,⟨false,62511⟩⟩, ⟨⟨true,6905⟩,⟨true,6710⟩⟩,
        ⟨⟨false,682⟩,⟨false,835⟩⟩, ⟨⟨true,170⟩,⟨true,24⟩⟩, ⟨⟨true,45⟩,⟨false,101⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,6076542818073⟩,⟨false,6078823750806⟩⟩, [
        ⟨⟨false,6052600640353⟩,⟨false,6054892408686⟩⟩,
        ⟨⟨true,509472144756⟩,⟨true,508854085274⟩⟩,
        ⟨⟨false,47706640277⟩,⟨false,47799365774⟩⟩, ⟨⟨true,4724089840⟩,⟨true,4711443107⟩⟩,
        ⟨⟨false,480381126⟩,⟨false,482041596⟩⟩, ⟨⟨true,50282843⟩,⟨true,50069075⟩⟩,
        ⟨⟨false,5303915⟩,⟨false,5331213⟩⟩, ⟨⟨true,572464⟩,⟨true,568878⟩⟩,
        ⟨⟨false,61571⟩,⟨false,62168⟩⟩, ⟨⟨true,6895⟩,⟨true,6654⟩⟩,
        ⟨⟨false,663⟩,⟨false,862⟩⟩, ⟨⟨true,201⟩,⟨true,8⟩⟩], [
        ⟨⟨false,6076542818073⟩,⟨false,6078823750806⟩⟩,
        ⟨⟨true,511837775315⟩,⟨true,511218786636⟩⟩,
        ⟨⟨false,47947764614⟩,⟨false,48040784384⟩⟩, ⟨⟨true,4749275178⟩,⟨true,4736576620⟩⟩,
        ⟨⟨false,483043752⟩,⟨false,484712021⟩⟩, ⟨⟨true,50569572⟩,⟨true,50354704⟩⟩,
        ⟨⟨false,5334860⟩,⟨false,5362312⟩⟩, ⟨⟨true,575859⟩,⟨true,572263⟩⟩,
        ⟨⟨false,61942⟩,⟨false,62543⟩⟩, ⟨⟨true,6937⟩,⟨true,6694⟩⟩,
        ⟨⟨false,666⟩,⟨false,867⟩⟩, ⟨⟨true,202⟩,⟨true,8⟩⟩, ⟨⟨true,61⟩,⟨false,133⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,6268730056697⟩,⟨false,6271053978522⟩⟩, [
        ⟨⟨false,6244766828148⟩,⟨false,6247101691751⟩⟩,
        ⟨⟨true,507162496786⟩,⟨true,506531189483⟩⟩,
        ⟨⟨false,47748468663⟩,⟨false,47841518483⟩⟩, ⟨⟨true,4723216987⟩,⟨true,4710560145⟩⟩,
        ⟨⟨false,480400792⟩,⟨false,482061616⟩⟩, ⟨⟨true,50282397⟩,⟨true,50068577⟩⟩,
        ⟨⟨false,5303907⟩,⟨false,5331253⟩⟩, ⟨⟨true,572481⟩,⟨true,568847⟩⟩,
        ⟨⟨false,61555⟩,⟨false,62200⟩⟩, ⟨⟨true,6912⟩,⟨true,6623⟩⟩,
        ⟨⟨false,647⟩,⟨false,894⟩⟩, ⟨⟨true,218⟩,⟨false,23⟩⟩], [
        ⟨⟨false,6268730056697⟩,⟨false,6271053978522⟩⟩,
        ⟨⟨true,509527687072⟩,⟨true,508895453099⟩⟩,
        ⟨⟨false,47989602924⟩,⟨false,48082947015⟩⟩, ⟨⟨true,4748402093⟩,⟨true,4735693420⟩⟩,
        ⟨⟨false,483063422⟩,⟨false,484732049⟩⟩, ⟨⟨true,50569126⟩,⟨true,50354205⟩⟩,
        ⟨⟨false,5334852⟩,⟨false,5362352⟩⟩, ⟨⟨true,575876⟩,⟨true,572232⟩⟩,
        ⟨⟨false,61926⟩,⟨false,62575⟩⟩, ⟨⟨true,6954⟩,⟨true,6663⟩⟩,
        ⟨⟨false,650⟩,⟨false,899⟩⟩, ⟨⟨true,219⟩,⟨false,23⟩⟩, ⟨⟨true,77⟩,⟨false,165⟩⟩,
        ⟨⟨true,145⟩,⟨false,95⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,6356430441760⟩,⟨false,6358783119137⟩⟩, [
        ⟨⟨false,6332385586404⟩,⟨false,6334749418537⟩⟩,
        ⟨⟨true,503462908925⟩,⟨true,502825567458⟩⟩,
        ⟨⟨false,47911185253⟩,⟨false,48004706832⟩⟩, ⟨⟨true,4715780815⟩,⟨true,4703094016⟩⟩,
        ⟨⟨false,480752417⟩,⟨false,482415249⟩⟩, ⟨⟨true,50265283⟩,⟨true,50051305⟩⟩,
        ⟨⟨false,5304738⟩,⟨false,5332141⟩⟩, ⟨⟨true,572462⟩,⟨true,568779⟩⟩,
        ⟨⟨false,61539⟩,⟨false,62232⟩⟩, ⟨⟨true,6928⟩,⟨true,6591⟩⟩,
        ⟨⟨false,631⟩,⟨false,926⟩⟩, ⟨⟨true,234⟩,⟨false,55⟩⟩], [
        ⟨⟨false,6356430441760⟩,⟨false,6358783119137⟩⟩,
        ⟨⟨true,505824369241⟩,⟨true,505186105605⟩⟩,
        ⟨⟨false,48152495981⟩,⟨false,48246311740⟩⟩, ⟨⟨true,4740957321⟩,⟨true,4728218687⟩⟩,
        ⟨⟨false,483415481⟩,⟨false,485086111⟩⟩, ⟨⟨true,50551989⟩,⟨true,50336910⟩⟩,
        ⟨⟨false,5335684⟩,⟨false,5363241⟩⟩, ⟨⟨true,575857⟩,⟨true,572164⟩⟩,
        ⟨⟨false,61910⟩,⟨false,62607⟩⟩, ⟨⟨true,6970⟩,⟨true,6631⟩⟩,
        ⟨⟨false,634⟩,⟨false,931⟩⟩, ⟨⟨true,235⟩,⟨false,55⟩⟩, ⟨⟨true,93⟩,⟨false,197⟩⟩,
        ⟨⟨true,161⟩,⟨false,127⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,6395141865653⟩,⟨false,6397511343787⟩⟩, [
        ⟨⟨false,6370993255887⟩,⟨false,6373374036003⟩⟩,
        ⟨⟨true,500656540433⟩,⟨true,500016332744⟩⟩,
        ⟨⟨false,48118058990⟩,⟨false,48211968636⟩⟩, ⟨⟨true,4700314397⟩,⟨true,4687586926⟩⟩,
        ⟨⟨false,481924717⟩,⟨false,483591467⟩⟩, ⟨⟨true,50175271⟩,⟨true,49960881⟩⟩,
        ⟨⟨false,5311716⟩,⟨false,5339199⟩⟩, ⟨⟨true,571934⟩,⟨true,568200⟩⟩,
        ⟨⟨false,61558⟩,⟨false,62299⟩⟩, ⟨⟨true,6944⟩,⟨true,6559⟩⟩,
        ⟨⟨false,615⟩,⟨false,958⟩⟩, ⟨⟨true,250⟩,⟨false,87⟩⟩], [
        ⟨⟨false,6395141865653⟩,⟨false,6397511343787⟩⟩,
        ⟨⟨true,503010243973⟩,⟨true,502369118348⟩⟩,
        ⟨⟨false,48359957667⟩,⟨false,48454161612⟩⟩, ⟨⟨true,4725445745⟩,⟨true,4712666400⟩⟩,
        ⟨⟨false,484591295⟩,⟨false,486265845⟩⟩, ⟨⟨true,50461701⟩,⟨true,50246212⟩⟩,
        ⟨⟨false,5342685⟩,⟨false,5370318⟩⟩, ⟨⟨true,575326⟩,⟨true,571583⟩⟩,
        ⟨⟨false,61929⟩,⟨false,62674⟩⟩, ⟨⟨true,6986⟩,⟨true,6599⟩⟩,
        ⟨⟨false,618⟩,⟨false,963⟩⟩, ⟨⟨true,251⟩,⟨false,87⟩⟩, ⟨⟨true,109⟩,⟨false,229⟩⟩,
        ⟨⟨true,177⟩,⟨false,159⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,6411670515501⟩,⟨false,6414048952736⟩⟩, [
        ⟨⟨false,6387433046359⟩,⟨false,6389822857654⟩⟩,
        ⟨⟨true,498956585405⟩,⟨true,498314801246⟩⟩,
        ⟨⟨false,48295085931⟩,⟨false,48389251365⟩⟩, ⟨⟨true,4681747957⟩,⟨true,4668982596⟩⟩,
        ⟨⟨false,483885897⟩,⟨false,485557739⟩⟩, ⟨⟨true,49966657⟩,⟨true,49751596⟩⟩,
        ⟨⟨false,5334041⟩,⟨false,5361648⟩⟩, ⟨⟨true,569547⟩,⟨true,565755⟩⟩,
        ⟨⟨false,61794⟩,⟨false,62586⟩⟩, ⟨⟨true,6940⟩,⟨true,6507⟩⟩,
        ⟨⟨false,599⟩,⟨false,990⟩⟩, ⟨⟨true,266⟩,⟨false,119⟩⟩], [
        ⟨⟨false,6411670515501⟩,⟨false,6414048952736⟩⟩,
        ⟨⟨true,501300968566⟩,⟨true,500658269518⟩⟩,
        ⟨⟨false,48537969089⟩,⟨false,48632429196⟩⟩, ⟨⟨true,4706774574⟩,⟨true,4693957249⟩⟩,
        ⟨⟨false,486563695⟩,⟨false,488243352⟩⟩, ⟨⟨true,50251875⟩,⟨true,50035716⟩⟩,
        ⟨⟨false,5365141⟩,⟨false,5392898⟩⟩, ⟨⟨true,572925⟩,⟨true,569125⟩⟩,
        ⟨⟨false,62168⟩,⟨false,62961⟩⟩, ⟨⟨true,6982⟩,⟨true,6547⟩⟩,
        ⟨⟨false,602⟩,⟨false,995⟩⟩, ⟨⟨true,267⟩,⟨false,119⟩⟩, ⟨⟨true,125⟩,⟨false,261⟩⟩,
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
        (hz : (⟨⟨false,570900268268⟩,⟨false,581472495458⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 2 bands d0 d1 θ :=
    enclose (p := 2) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,570900268268⟩,⟨false,581472495458⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA112) (ab := accB112)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z79B0
