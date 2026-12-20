import Discharge.CalEarly.P2Z4D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z4B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P2Z4D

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

private def midA : Iv := ⟨⟨false,14555911327564⟩,⟨false,14557991774454⟩⟩
private def halfA : Iv := ⟨⟨false,3793600588229⟩,⟨false,3793648836483⟩⟩
private def midB : Iv := ⟨⟨false,22354385100239⟩,⟨false,22356582156823⟩⟩
private def halfB : Iv := ⟨⟨false,4004873184442⟩,⟨false,4004941545890⟩⟩
private def midDiff : Iv := ⟨⟨true,7798590382371⟩,⟨true,7798473772674⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3883898425816⟩,⟨true,3883839083338⟩⟩,
    ⟨⟨false,129377636321⟩,⟨false,129378073251⟩⟩, ⟨⟨false,812290942⟩,⟨false,812389124⟩⟩,
    ⟨⟨true,15783434⟩,⟨true,15782396⟩⟩, ⟨⟨true,769448⟩,⟨true,769378⟩⟩,
    ⟨⟨false,15101⟩,⟨false,15107⟩⟩, ⟨⟨false,808⟩,⟨false,812⟩⟩, ⟨⟨true,10⟩,⟨true,8⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3883835522162⟩,⟨false,3883902019556⟩⟩,
    ⟨⟨false,131899342185⟩,⟨false,131900345878⟩⟩, ⟨⟨false,1165024364⟩,⟨false,1165122331⟩⟩,
    ⟨⟨true,13632320⟩,⟨true,13632172⟩⟩, ⟨⟨true,1033848⟩,⟨true,1033748⟩⟩,
    ⟨⟨false,11011⟩,⟨false,11015⟩⟩, ⟨⟨false,1330⟩,⟨false,1335⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1137526850060⟩,⟨false,1137847895595⟩⟩, [
        ⟨⟨false,1131418530443⟩,⟨false,1131743165966⟩⟩,
        ⟨⟨true,117075977734⟩,⟨true,116973221408⟩⟩,
        ⟨⟨false,12170181574⟩,⟨false,12188614725⟩⟩, ⟨⟨true,1276817097⟩,⟨true,1274020181⟩⟩,
        ⟨⟨false,134161933⟩,⟨false,134553810⟩⟩, ⟨⟨true,14260958⟩,⟨true,14208487⟩⟩,
        ⟨⟨false,1512901⟩,⟨false,1519753⟩⟩, ⟨⟨true,162811⟩,⟨true,161905⟩⟩,
        ⟨⟨false,17397⟩,⟨false,17540⟩⟩, ⟨⟨true,1917⟩,⟨true,1857⟩⟩,
        ⟨⟨false,179⟩,⟨false,228⟩⟩, ⟨⟨true,48⟩,⟨false,2⟩⟩], [
        ⟨⟨false,1137526850060⟩,⟨false,1137847895595⟩⟩,
        ⟨⟨true,117715500654⟩,⟨true,117612682062⟩⟩,
        ⟨⟨false,12237522603⟩,⟨false,12256011288⟩⟩, ⟨⟨true,1283960474⟩,⟨true,1281152182⟩⟩,
        ⟨⟨false,134921369⟩,⟨false,135315075⟩⟩, ⟨⟨true,14342512⟩,⟨true,14289765⟩⟩,
        ⟨⟨false,1521642⟩,⟨false,1528533⟩⟩, ⟨⟨true,163758⟩,⟨true,162848⟩⟩,
        ⟨⟨false,17499⟩,⟨false,17643⟩⟩, ⟨⟨true,1928⟩,⟨true,1872⟩⟩,
        ⟨⟨false,180⟩,⟨false,231⟩⟩, ⟨⟨true,48⟩,⟨false,2⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1925948402835⟩,⟨false,1926441719669⟩⟩, [
        ⟨⟨false,1917618034410⟩,⟨false,1918117019448⟩⟩,
        ⟨⟨true,175799947820⟩,⟨true,175635706970⟩⟩,
        ⟨⟨false,16601309489⟩,⟨false,16628406186⟩⟩, ⟨⟨true,1616441802⟩,⟨true,1612648782⟩⟩,
        ⟨⟨false,160323877⟩,⟨false,160820614⟩⟩, ⟨⟨true,16313260⟩,⟨true,16250236⟩⟩,
        ⟨⟨false,1673714⟩,⟨false,1681626⟩⟩, ⟨⟨true,175702⟩,⟨true,174664⟩⟩,
        ⟨⟨false,18396⟩,⟨false,18596⟩⟩, ⟨⟨true,2024⟩,⟨true,1915⟩⟩,
        ⟨⟨false,165⟩,⟨false,262⟩⟩, ⟨⟨true,80⟩,⟨false,18⟩⟩], [
        ⟨⟨false,1925948402835⟩,⟨false,1926441719669⟩⟩,
        ⟨⟨true,176609295756⟩,⟨true,176444981334⟩⟩,
        ⟨⟨false,16681770403⟩,⟨false,16708937586⟩⟩, ⟨⟨true,1624611465⟩,⟨true,1620804728⟩⟩,
        ⟨⟨false,161163974⟩,⟨false,161662819⟩⟩, ⟨⟨true,16401251⟩,⟨true,16337922⟩⟩,
        ⟨⟨false,1682970⟩,⟨false,1690919⟩⟩, ⟨⟨true,176688⟩,⟨true,175650⟩⟩,
        ⟨⟨false,18503⟩,⟨false,18702⟩⟩, ⟨⟨true,2036⟩,⟨true,1930⟩⟩,
        ⟨⟨false,166⟩,⟨false,265⟩⟩, ⟨⟨true,80⟩,⟨false,18⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2456419559448⟩,⟨false,2456995288877⟩⟩, [
        ⟨⟨false,2447517015310⟩,⟨false,2448099310482⟩⟩,
        ⟨⟨true,200025470909⟩,⟨true,199824445455⟩⟩,
        ⟨⟨false,17742323320⟩,⟨false,17772916302⟩⟩, ⟨⟨true,1672110127⟩,⟨true,1668052550⟩⟩,
        ⟨⟨false,163081716⟩,⟨false,163596829⟩⟩, ⟨⟨true,16454675⟩,⟨true,16390398⟩⟩,
        ⟨⟨false,1680946⟩,⟨false,1688973⟩⟩, ⟨⟨true,176109⟩,⟨true,175022⟩⟩,
        ⟨⟨false,18395⟩,⟨false,18644⟩⟩, ⟨⟨true,2056⟩,⟨true,1899⟩⟩,
        ⟨⟨false,149⟩,⟨false,294⟩⟩, ⟨⟨true,112⟩,⟨false,34⟩⟩], [
        ⟨⟨false,2456419559448⟩,⟨false,2456995288877⟩⟩,
        ⟨⟨true,200862607474⟩,⟨true,200661502370⟩⟩,
        ⟨⟨false,17824167176⟩,⟨false,17854833603⟩⟩, ⟨⟨true,1680350376⟩,⟨true,1676278792⟩⟩,
        ⟨⟨false,163925449⟩,⟨false,164442692⟩⟩, ⟨⟨true,16542857⟩,⟨true,16478275⟩⟩,
        ⟨⟨false,1690210⟩,⟨false,1698277⟩⟩, ⟨⟨true,177095⟩,⟨true,176008⟩⟩,
        ⟨⟨false,18502⟩,⟨false,18750⟩⟩, ⟨⟨true,2068⟩,⟨true,1914⟩⟩,
        ⟨⟨false,150⟩,⟨false,297⟩⟩, ⟨⟨true,112⟩,⟨false,34⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2802894221766⟩,⟨false,2803502103547⟩⟩, [
        ⟨⟨false,2793932077877⟩,⟨false,2794546690136⟩⟩,
        ⟨⟨true,205759565681⟩,⟨true,205536248390⟩⟩,
        ⟨⟨false,17860875629⟩,⟨false,17892400131⟩⟩, ⟨⟨true,1674869552⟩,⟨true,1670778734⟩⟩,
        ⟨⟨false,163148045⟩,⟨false,163664337⟩⟩, ⟨⟨true,16456407⟩,⟨true,16392053⟩⟩,
        ⟨⟨false,1680969⟩,⟨false,1689044⟩⟩, ⟨⟨true,176141⟩,⟨true,175006⟩⟩,
        ⟨⟨false,18379⟩,⟨false,18676⟩⟩, ⟨⟨true,2088⟩,⟨true,1883⟩⟩,
        ⟨⟨false,133⟩,⟨false,326⟩⟩, ⟨⟨true,144⟩,⟨false,50⟩⟩], [
        ⟨⟨false,2802894221766⟩,⟨false,2803502103547⟩⟩,
        ⟨⟨true,206598075333⟩,⟨true,206374675426⟩⟩,
        ⟨⟨false,17942752826⟩,⟨false,17974351017⟩⟩, ⟨⟨true,1683110654⟩,⟨true,1679005816⟩⟩,
        ⟨⟨false,163991800⟩,⟨false,164510222⟩⟩, ⟨⟨true,16544591⟩,⟨true,16479929⟩⟩,
        ⟨⟨false,1690233⟩,⟨false,1698348⟩⟩, ⟨⟨true,177127⟩,⟨true,175992⟩⟩,
        ⟨⟨false,18486⟩,⟨false,18782⟩⟩, ⟨⟨true,2100⟩,⟨true,1898⟩⟩,
        ⟨⟨false,134⟩,⟨false,329⟩⟩, ⟨⟨true,144⟩,⟨false,50⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,3022565510639⟩,⟨false,3023194595575⟩⟩, [
        ⟨⟨false,3013577388773⟩,⟨false,3014213320669⟩⟩,
        ⟨⟨true,202949019324⟩,⟨true,202711839609⟩⟩,
        ⟨⟨false,17912513315⟩,⟨false,17944429146⟩⟩, ⟨⟨true,1673786317⟩,⟨true,1669682923⟩⟩,
        ⟨⟨false,163172446⟩,⟨false,163689179⟩⟩, ⟨⟨true,16455851⟩,⟨true,16391440⟩⟩,
        ⟨⟨false,1680964⟩,⟨false,1689087⟩⟩, ⟨⟨true,176157⟩,⟨true,174974⟩⟩,
        ⟨⟨false,18363⟩,⟨false,18708⟩⟩, ⟨⟨true,2104⟩,⟨true,1851⟩⟩,
        ⟨⟨false,117⟩,⟨false,358⟩⟩, ⟨⟨true,160⟩,⟨false,82⟩⟩], [
        ⟨⟨false,3022565510639⟩,⟨false,3023194595575⟩⟩,
        ⟨⟨true,203786982514⟩,⟨true,203549723451⟩⟩,
        ⟨⟨false,17994402793⟩,⟨false,18026392376⟩⟩, ⟨⟨true,1682027130⟩,⟨true,1677909714⟩⟩,
        ⟨⟨false,164016209⟩,⟨false,164535073⟩⟩, ⟨⟨true,16544033⟩,⟨true,16479316⟩⟩,
        ⟨⟨false,1690228⟩,⟨false,1698391⟩⟩, ⟨⟨true,177143⟩,⟨true,175960⟩⟩,
        ⟨⟨false,18470⟩,⟨false,18814⟩⟩, ⟨⟨true,2116⟩,⟨true,1866⟩⟩,
        ⟨⟨false,118⟩,⟨false,361⟩⟩, ⟨⟨true,160⟩,⟨false,82⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩,
        ⟨⟨true,144⟩,⟨false,96⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,3157761790398⟩,⟨false,3158414911761⟩⟩, [
        ⟨⟨false,3148647403662⟩,⟨false,3149307678383⟩⟩,
        ⟨⟨true,197232025203⟩,⟨true,196985962715⟩⟩,
        ⟨⟨false,18164263902⟩,⟨false,18196853447⟩⟩, ⟨⟨true,1662291435⟩,⟨true,1658141389⟩⟩,
        ⟨⟨false,163714380⟩,⟨false,164234264⟩⟩, ⟨⟨true,16429602⟩,⟨true,16364958⟩⟩,
        ⟨⟨false,1682242⟩,⟨false,1690424⟩⟩, ⟨⟨true,176115⟩,⟨true,174884⟩⟩,
        ⟨⟨false,18347⟩,⟨false,18740⟩⟩, ⟨⟨true,2120⟩,⟨true,1819⟩⟩,
        ⟨⟨false,101⟩,⟨false,390⟩⟩, ⟨⟨true,176⟩,⟨false,114⟩⟩], [
        ⟨⟨false,3157761790398⟩,⟨false,3158414911761⟩⟩,
        ⟨⟨true,198064221929⟩,⟨true,197818088240⟩⟩,
        ⟨⟨false,18246425373⟩,⟨false,18279088520⟩⟩, ⟨⟨true,1670519073⟩,⟨true,1666354973⟩⟩,
        ⟨⟨false,164558797⟩,⟨false,165080813⟩⟩, ⟨⟨true,16517754⟩,⟨true,16452798⟩⟩,
        ⟨⟨false,1691513⟩,⟨false,1699731⟩⟩, ⟨⟨true,177101⟩,⟨true,175870⟩⟩,
        ⟨⟨false,18454⟩,⟨false,18846⟩⟩, ⟨⟨true,2132⟩,⟨true,1834⟩⟩,
        ⟨⟨false,102⟩,⟨false,393⟩⟩, ⟨⟨true,176⟩,⟨false,114⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩,
        ⟨⟨true,160⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,3238534063640⟩,⟨false,3239208219618⟩⟩, [
        ⟨⟨false,3229207109116⟩,⟨false,3229888716119⟩⟩,
        ⟨⟨true,191429051656⟩,⟨true,191177172620⟩⟩,
        ⟨⟨false,18588135104⟩,⟨false,18621477516⟩⟩, ⟨⟨true,1630902339⟩,⟨true,1626675278⟩⟩,
        ⟨⟨false,166069505⟩,⟨false,166597223⟩⟩, ⟨⟨true,16250692⟩,⟨true,16185245⟩⟩,
        ⟨⟨false,1695977⟩,⟨false,1704270⟩⟩, ⟨⟨true,175069⟩,⟨true,173785⟩⟩,
        ⟨⟨false,18407⟩,⟨false,18848⟩⟩, ⟨⟨true,2135⟩,⟨true,1786⟩⟩, ⟨⟨false,85⟩,⟨false,422⟩⟩,
        ⟨⟨true,192⟩,⟨false,146⟩⟩], [
        ⟨⟨false,3238534063640⟩,⟨false,3239208219618⟩⟩,
        ⟨⟨true,192245507799⟩,⟨true,191993566270⟩⟩,
        ⟨⟨false,18671477822⟩,⟨false,18704893831⟩⟩, ⟨⟨true,1639040223⟩,⟨true,1634799037⟩⟩,
        ⟨⟨false,166920821⟩,⟨false,167450683⟩⟩, ⟨⟨true,16338307⟩,⟨true,16272546⟩⟩,
        ⟨⟨false,1705290⟩,⟨false,1713621⟩⟩, ⟨⟨true,176053⟩,⟨true,174768⟩⟩,
        ⟨⟨false,18514⟩,⟨false,18954⟩⟩, ⟨⟨true,2147⟩,⟨true,1801⟩⟩, ⟨⟨false,86⟩,⟨false,425⟩⟩,
        ⟨⟨true,192⟩,⟨false,146⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩, ⟨⟨true,176⟩,⟨false,160⟩⟩,
        ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,3285379354895⟩,⟨false,3286069645004⟩⟩, [
        ⟨⟨false,3275807774272⟩,⟨false,3276505729027⟩⟩,
        ⟨⟨true,186679947094⟩,⟨true,186424218781⟩⟩,
        ⟨⟨false,19075519304⟩,⟨false,19109541326⟩⟩, ⟨⟨true,1580529493⟩,⟨true,1576205630⟩⟩,
        ⟨⟨false,171312045⟩,⟨false,171852441⟩⟩, ⟨⟨true,15701404⟩,⟨true,15634258⟩⟩,
        ⟨⟨false,1753899⟩,⟨false,1762434⟩⟩, ⟨⟨true,168944⟩,⟨true,167586⟩⟩,
        ⟨⟨false,19040⟩,⟨false,19533⟩⟩, ⟨⟨true,2088⟩,⟨true,1691⟩⟩, ⟨⟨false,70⟩,⟨false,455⟩⟩,
        ⟨⟨true,208⟩,⟨false,178⟩⟩], [
        ⟨⟨false,3285379354895⟩,⟨false,3286069645004⟩⟩,
        ⟨⟨true,187471120726⟩,⟨true,187215335924⟩⟩,
        ⟨⟨false,19161493404⟩,⟨false,19195589674⟩⟩, ⟨⟨true,1588391629⟩,⟨true,1584053459⟩⟩,
        ⟨⟨false,172192445⟩,⟨false,172735023⟩⟩, ⟨⟨true,15785934⟩,⟨true,15718467⟩⟩,
        ⟨⟨false,1763542⟩,⟨false,1772115⟩⟩, ⟨⟨true,169891⟩,⟨true,168534⟩⟩,
        ⟨⟨false,19153⟩,⟨false,19643⟩⟩, ⟨⟨true,2100⟩,⟨true,1706⟩⟩, ⟨⟨false,71⟩,⟨false,458⟩⟩,
        ⟨⟨true,208⟩,⟨false,178⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩, ⟨⟨true,192⟩,⟨false,192⟩⟩,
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
    ⟨true, ⟨⟨false,3040444973755⟩,⟨false,3041728460822⟩⟩, [
        ⟨⟨false,3023346790942⟩,⟨false,3024638282137⟩⟩,
        ⟨⟨true,320273435900⟩,⟨true,319914276452⟩⟩,
        ⟨⟨false,34058104190⟩,⟨false,34121520042⟩⟩, ⟨⟨true,3656814992⟩,⟨true,3647167050⟩⟩,
        ⟨⟨false,392765587⟩,⟨false,394129669⟩⟩, ⟨⟨true,42709209⟩,⟨true,42524389⟩⟩,
        ⟨⟨false,4627497⟩,⟨false,4651886⟩⟩, ⟨⟨true,509152⟩,⟨true,505967⟩⟩,
        ⟨⟨false,55557⟩,⟨false,55993⟩⟩, ⟨⟨true,6203⟩,⟨true,6108⟩⟩,
        ⟨⟨false,653⟩,⟨false,709⟩⟩, ⟨⟨true,102⟩,⟨true,52⟩⟩], [
        ⟨⟨false,3040444973755⟩,⟨false,3041728460822⟩⟩,
        ⟨⟨true,322105057745⟩,⟨true,321745319143⟩⟩,
        ⟨⟨false,34255296315⟩,⟨false,34318937463⟩⟩, ⟨⟨true,3678208408⟩,⟨true,3668517532⟩⟩,
        ⟨⟨false,395089019⟩,⟨false,396459892⟩⟩, ⟨⟨true,42964249⟩,⟨true,42778447⟩⟩,
        ⟨⟨false,4655400⟩,⟨false,4679930⟩⟩, ⟨⟨true,512247⟩,⟨true,509045⟩⟩,
        ⟨⟨false,55896⟩,⟨false,56339⟩⟩, ⟨⟨true,6239⟩,⟨true,6145⟩⟩,
        ⟨⟨false,660⟩,⟨false,713⟩⟩, ⟨⟨true,102⟩,⟨true,52⟩⟩, ⟨⟨true,13⟩,⟨false,37⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,4644777131035⟩,⟨false,4646623781670⟩⟩, [
        ⟨⟨false,4622900283988⟩,⟨false,4624758861652⟩⟩,
        ⟨⟨true,443161459813⟩,⟨true,442640239003⟩⟩,
        ⟨⟨false,43585370277⟩,⟨false,43671315655⟩⟩, ⟨⟨true,4407234891⟩,⟨true,4394979543⟩⟩,
        ⟨⟨false,452068100⟩,⟨false,453710146⟩⟩, ⟨⟨true,47484939⟩,⟨true,47271763⟩⟩,
        ⟨⟨false,5010814⟩,⟨false,5038050⟩⟩, ⟨⟨true,540637⟩,⟨true,537146⟩⟩,
        ⟨⟨false,58095⟩,⟨false,58596⟩⟩, ⟨⟨true,6442⟩,⟨true,6296⟩⟩,
        ⟨⟨false,648⟩,⟨false,754⟩⟩, ⟨⟨true,134⟩,⟨true,36⟩⟩], [
        ⟨⟨false,4644777131035⟩,⟨false,4646623781670⟩⟩,
        ⟨⟨true,445368293538⟩,⟨true,444846377108⟩⟩,
        ⟨⟨false,43812308755⟩,⟨false,43898524426⟩⟩, ⟨⟨true,4431016317⟩,⟨true,4418711399⟩⟩,
        ⟨⟨false,454583826⟩,⟨false,456233457⟩⟩, ⟨⟨true,47755714⟩,⟨true,47541470⟩⟩,
        ⟨⟨false,5040001⟩,⟨false,5067383⟩⟩, ⟨⟨true,543841⟩,⟨true,540329⟩⟩,
        ⟨⟨false,58441⟩,⟨false,58950⟩⟩, ⟨⟨true,6478⟩,⟨true,6334⟩⟩,
        ⟨⟨false,656⟩,⟨false,758⟩⟩, ⟨⟨true,134⟩,⟨true,36⟩⟩, ⟨⟨true,29⟩,⟨false,69⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,5463779513643⟩,⟨false,5465856015987⟩⟩, [
        ⟨⟨false,5440953280963⟩,⟨false,5443043092529⟩⟩,
        ⟨⟨true,481977914360⟩,⟨true,481384611878⟩⟩,
        ⟨⟨false,45478121615⟩,⟨false,45570893502⟩⟩, ⟨⟨true,4502753953⟩,⟨true,4489974730⟩⟩,
        ⟨⟨false,456946512⟩,⟨false,458625606⟩⟩, ⟨⟨true,47742858⟩,⟨true,47527136⟩⟩,
        ⟨⟨false,5024383⟩,⟨false,5051819⟩⟩, ⟨⟨true,541402⟩,⟨true,537856⟩⟩,
        ⟨⟨false,58114⟩,⟨false,58664⟩⟩, ⟨⟨true,6474⟩,⟨true,6280⟩⟩,
        ⟨⟨false,632⟩,⟨false,786⟩⟩, ⟨⟨true,166⟩,⟨true,20⟩⟩], [
        ⟨⟨false,5463779513643⟩,⟨false,5465856015987⟩⟩,
        ⟨⟨true,484232420903⟩,⟨true,483638398320⟩⟩,
        ⟨⟨false,45707507067⟩,⟨false,45800555636⟩⟩, ⟨⟨true,4526664098⟩,⟨true,4513834694⟩⟩,
        ⟨⟨false,459469052⟩,⟨false,461155781⟩⟩, ⟨⟨true,48014006⟩,⟨true,47797211⟩⟩,
        ⟨⟨false,5053588⟩,⟨false,5081172⟩⟩, ⟨⟨true,544607⟩,⟨true,541039⟩⟩,
        ⟨⟨false,58460⟩,⟨false,59018⟩⟩, ⟨⟨true,6510⟩,⟨true,6318⟩⟩,
        ⟨⟨false,640⟩,⟨false,790⟩⟩, ⟨⟨true,166⟩,⟨true,20⟩⟩, ⟨⟨true,45⟩,⟨false,101⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,5868271285923⟩,⟨false,5870433137070⟩⟩, [
        ⟨⟨false,5845366544814⟩,⟨false,5847541919236⟩⟩,
        ⟨⟨true,489179114792⟩,⟨true,488553831420⟩⟩,
        ⟨⟨false,45634217840⟩,⟨false,45728355532⟩⟩, ⟨⟨true,4506536516⟩,⟨true,4493707018⟩⟩,
        ⟨⟨false,457040534⟩,⟨false,458721445⟩⟩, ⟨⟨true,47745393⟩,⟨true,47529568⟩⟩,
        ⟨⟨false,5024429⟩,⟨false,5051914⟩⟩, ⟨⟨true,541434⟩,⟨true,537840⟩⟩,
        ⟨⟨false,58098⟩,⟨false,58696⟩⟩, ⟨⟨true,6506⟩,⟨true,6264⟩⟩,
        ⟨⟨false,616⟩,⟨false,818⟩⟩, ⟨⟨true,198⟩,⟨true,4⟩⟩], [
        ⟨⟨false,5868271285923⟩,⟨false,5870433137070⟩⟩,
        ⟨⟨true,491435502718⟩,⟨true,490809494505⟩⟩,
        ⟨⟨false,45863650572⟩,⟨false,45958065327⟩⟩, ⟨⟨true,4530447907⟩,⟨true,4517568217⟩⟩,
        ⟨⟨false,459563107⟩,⟨false,461251654⟩⟩, ⟨⟨true,48016541⟩,⟨true,47799644⟩⟩,
        ⟨⟨false,5053634⟩,⟨false,5081267⟩⟩, ⟨⟨true,544639⟩,⟨true,541023⟩⟩,
        ⟨⟨false,58444⟩,⟨false,59050⟩⟩, ⟨⟨true,6542⟩,⟨true,6302⟩⟩,
        ⟨⟨false,624⟩,⟨false,822⟩⟩, ⟨⟨true,198⟩,⟨true,4⟩⟩, ⟨⟨true,61⟩,⟨false,133⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,6061535517419⟩,⟨false,6063739333993⟩⟩, [
        ⟨⟨false,6038609414581⟩,⟨false,6040826875340⟩⟩,
        ⟨⟨true,486840915145⟩,⟨true,486201230686⟩⟩,
        ⟨⟨false,45676638034⟩,⟨false,45771130396⟩⟩, ⟨⟨true,4505649849⟩,⟨true,4492809353⟩⟩,
        ⟨⟨false,457060537⟩,⟨false,458741833⟩⟩, ⟨⟨true,47744940⟩,⟨true,47529061⟩⟩,
        ⟨⟨false,5024421⟩,⟨false,5051954⟩⟩, ⟨⟨true,541451⟩,⟨true,537809⟩⟩,
        ⟨⟨false,58082⟩,⟨false,58728⟩⟩, ⟨⟨true,6523⟩,⟨true,6233⟩⟩,
        ⟨⟨false,600⟩,⟨false,850⟩⟩, ⟨⟨true,215⟩,⟨false,27⟩⟩], [
        ⟨⟨false,6061535517419⟩,⟨false,6063739333993⟩⟩,
        ⟨⟨true,489096855584⟩,⟨true,488456448980⟩⟩,
        ⟨⟨false,45906080863⟩,⟨false,46000850293⟩⟩, ⟨⟨true,4529561000⟩,⟨true,4516670312⟩⟩,
        ⟨⟨false,459583115⟩,⟨false,461272048⟩⟩, ⟨⟨true,48016088⟩,⟨true,47799137⟩⟩,
        ⟨⟨false,5053626⟩,⟨false,5081307⟩⟩, ⟨⟨true,544656⟩,⟨true,540992⟩⟩,
        ⟨⟨false,58428⟩,⟨false,59082⟩⟩, ⟨⟨true,6559⟩,⟨true,6271⟩⟩,
        ⟨⟨false,608⟩,⟨false,854⟩⟩, ⟨⟨true,215⟩,⟨false,27⟩⟩, ⟨⟨true,77⟩,⟨false,165⟩⟩,
        ⟨⟨true,145⟩,⟨false,95⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,6150867249677⟩,⟨false,6153099712625⟩⟩, [
        ⟨⟨false,6127857815632⟩,⟨false,6130104161400⟩⟩,
        ⟨⟨true,483068521273⟩,⟨true,482422174711⟩⟩,
        ⟨⟨false,45842709754⟩,⟨false,45937725980⟩⟩, ⟨⟨true,4498054579⟩,⟨true,4485180622⟩⟩,
        ⟨⟨false,457419904⟩,⟨false,459103427⟩⟩, ⟨⟨true,47727440⟩,⟨true,47511389⟩⟩,
        ⟨⟨false,5025275⟩,⟨false,5052861⟩⟩, ⟨⟨true,541429⟩,⟨true,537738⟩⟩,
        ⟨⟨false,58066⟩,⟨false,58760⟩⟩, ⟨⟨true,6539⟩,⟨true,6201⟩⟩,
        ⟨⟨false,584⟩,⟨false,882⟩⟩, ⟨⟨true,231⟩,⟨false,59⟩⟩], [
        ⟨⟨false,6150867249677⟩,⟨false,6153099712625⟩⟩,
        ⟨⟨true,485320650970⟩,⟨true,484673587367⟩⟩,
        ⟨⟨false,46072332982⟩,⟨false,46167626175⟩⟩, ⟨⟨true,4521956940⟩,⟨true,4509032777⟩⟩,
        ⟨⟨false,459942922⟩,⟨false,461634084⟩⟩, ⟨⟨true,47998568⟩,⟨true,47781441⟩⟩,
        ⟨⟨false,5054480⟩,⟨false,5082216⟩⟩, ⟨⟨true,544634⟩,⟨true,540921⟩⟩,
        ⟨⟨false,58412⟩,⟨false,59114⟩⟩, ⟨⟨true,6575⟩,⟨true,6239⟩⟩,
        ⟨⟨false,592⟩,⟨false,886⟩⟩, ⟨⟨true,231⟩,⟨false,59⟩⟩, ⟨⟨true,93⟩,⟨false,197⟩⟩,
        ⟨⟨true,161⟩,⟨false,127⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,6190815075077⟩,⟨false,6193064560389⟩⟩, [
        ⟨⟨false,6167698542071⟩,⟨false,6169962078949⟩⟩,
        ⟨⟨true,480172301699⟩,⟨true,479522767312⟩⟩,
        ⟨⟨false,46056218713⟩,⟨false,46151668794⟩⟩, ⟨⟨true,4482091700⟩,⟨true,4469172121⟩⟩,
        ⟨⟨false,458629818⟩,⟨false,460317748⟩⟩, ⟨⟨true,47634547⟩,⟨true,47418033⟩⟩,
        ⟨⟨false,5032477⟩,⟨false,5060148⟩⟩, ⟨⟨true,540886⟩,⟨true,537142⟩⟩,
        ⟨⟨false,58086⟩,⟨false,58828⟩⟩, ⟨⟨true,6555⟩,⟨true,6169⟩⟩,
        ⟨⟨false,568⟩,⟨false,914⟩⟩, ⟨⟨true,247⟩,⟨false,91⟩⟩], [
        ⟨⟨false,6190815075077⟩,⟨false,6193064560389⟩⟩,
        ⟨⟨true,482416424400⟩,⟨true,481766177983⟩⟩,
        ⟨⟨false,46286448846⟩,⟨false,46382176010⟩⟩, ⟨⟨true,4505947445⟩,⟨true,4492977623⟩⟩,
        ⟨⟨false,461156463⟩,⟨false,462852035⟩⟩, ⟨⟨true,47905393⟩,⟨true,47687797⟩⟩,
        ⟨⟨false,5061707⟩,⟨false,5089524⟩⟩, ⟨⟨true,544088⟩,⟨true,540323⟩⟩,
        ⟨⟨false,58432⟩,⟨false,59182⟩⟩, ⟨⟨true,6591⟩,⟨true,6207⟩⟩,
        ⟨⟨false,576⟩,⟨false,918⟩⟩, ⟨⟨true,247⟩,⟨false,91⟩⟩, ⟨⟨true,109⟩,⟨false,229⟩⟩,
        ⟨⟨true,177⟩,⟨false,159⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,6208097852817⟩,⟨false,6210356557904⟩⟩, [
        ⟨⟨false,6184888462394⟩,⟨false,6187161304978⟩⟩,
        ⟨⟨true,478395411108⟩,⟨true,477744138378⟩⟩,
        ⟨⟨false,46241189950⟩,⟨false,46336928213⟩⟩, ⟨⟨true,4462699253⟩,⟨true,4449736891⟩⟩,
        ⟨⟨false,460677467⟩,⟨false,462371155⟩⟩, ⟨⟨true,47416823⟩,⟨true,47199548⟩⟩,
        ⟨⟨false,5055768⟩,⟨false,5083574⟩⟩, ⟨⟨true,538397⟩,⟨true,534593⟩⟩,
        ⟨⟨false,58334⟩,⟨false,59125⟩⟩, ⟨⟨true,6551⟩,⟨true,6114⟩⟩,
        ⟨⟨false,552⟩,⟨false,946⟩⟩, ⟨⟨true,263⟩,⟨false,123⟩⟩], [
        ⟨⟨false,6208097852817⟩,⟨false,6210356557904⟩⟩,
        ⟨⟨true,480629797718⟩,⟨true,479977816678⟩⟩,
        ⟨⟨false,46472448079⟩,⟨false,46568463813⟩⟩, ⟨⟨true,4486445682⟩,⟨true,4473432980⟩⟩,
        ⟨⟨false,463215817⟩,⟨false,464917163⟩⟩, ⟨⟨true,47686406⟩,⟨true,47468048⟩⟩,
        ⟨⟨false,5085134⟩,⟨false,5113087⟩⟩, ⟨⟨true,541585⟩,⟨true,537761⟩⟩,
        ⟨⟨false,58681⟩,⟨false,59482⟩⟩, ⟨⟨true,6585⟩,⟨true,6152⟩⟩,
        ⟨⟨false,560⟩,⟨false,950⟩⟩, ⟨⟨true,263⟩,⟨false,123⟩⟩, ⟨⟨true,125⟩,⟨false,261⟩⟩,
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
        (hz : (⟨⟨true,1004361583064⟩,⟨true,993789355874⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 2 bands d0 d1 θ :=
    enclose (p := 2) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,1004361583064⟩,⟨true,993789355874⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA112) (ab := accB112)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z4B1
