import Discharge.CalEarly.P2Z9D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z9B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P2Z9D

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

private def midA : Iv := ⟨⟨false,14574592489980⟩,⟨false,14576672703720⟩⟩
private def halfA : Iv := ⟨⟨false,3794024628114⟩,⟨false,3794072820795⟩⟩
private def midB : Iv := ⟨⟨false,22374097542791⟩,⟨false,22376294266785⟩⟩
private def halfB : Iv := ⟨⟨false,4005480424691⟩,⟨false,4005548742275⟩⟩
private def midDiff : Iv := ⟨⟨true,7799621563067⟩,⟨true,7799505052808⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3884432899728⟩,⟨true,3884373477900⟩⟩,
    ⟨⟨false,129381335068⟩,⟨false,129381770720⟩⟩, ⟨⟨false,813174410⟩,⟨false,813272568⟩⟩,
    ⟨⟨true,15774156⟩,⟨true,15773120⟩⟩, ⟨⟨true,770020⟩,⟨true,769952⟩⟩,
    ⟨⟨false,15085⟩,⟨false,15091⟩⟩, ⟨⟨false,809⟩,⟨false,813⟩⟩, ⟨⟨true,10⟩,⟨true,8⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3884370289150⟩,⟨false,3884436121039⟩⟩,
    ⟨⟨false,131908119433⟩,⟨false,131909121731⟩⟩, ⟨⟨false,1165902046⟩,⟨false,1165999990⟩⟩,
    ⟨⟨true,13631056⟩,⟨true,13630911⟩⟩, ⟨⟨true,1034674⟩,⟨true,1034575⟩⟩,
    ⟨⟨false,11004⟩,⟨false,11008⟩⟩, ⟨⟨false,1332⟩,⟨false,1337⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1140040722795⟩,⟨false,1140362646066⟩⟩, [
        ⟨⟨false,1133924768969⟩,⟨false,1134250295285⟩⟩,
        ⟨⟨true,117278627537⟩,⟨true,117175547972⟩⟩,
        ⟨⟨false,12185400594⟩,⟨false,12203885622⟩⟩, ⟨⟨true,1277813933⟩,⟨true,1275010349⟩⟩,
        ⟨⟨false,134203425⟩,⟨false,134596051⟩⟩, ⟨⟨true,14258855⟩,⟨true,14206298⟩⟩,
        ⟨⟨false,1511974⟩,⟨false,1518832⟩⟩, ⟨⟨true,162637⟩,⟨true,161731⟩⟩,
        ⟨⟨false,17373⟩,⟨false,17512⟩⟩, ⟨⟨true,1915⟩,⟨true,1856⟩⟩,
        ⟨⟨false,179⟩,⟨false,228⟩⟩, ⟨⟨true,47⟩,⟨false,2⟩⟩], [
        ⟨⟨false,1140040722795⟩,⟨false,1140362646066⟩⟩,
        ⟨⟨true,117918646883⟩,⟨true,117815505153⟩⟩,
        ⟨⟨false,12252762398⟩,⟨false,12271303045⟩⟩, ⟨⟨true,1284956218⟩,⟨true,1282141250⟩⟩,
        ⟨⟨false,134962392⟩,⟨false,135356854⟩⟩, ⟨⟨true,14340312⟩,⟨true,14287496⟩⟩,
        ⟨⟨false,1520702⟩,⟨false,1527598⟩⟩, ⟨⟨true,163583⟩,⟨true,162674⟩⟩,
        ⟨⟨false,17472⟩,⟨false,17616⟩⟩, ⟨⟨true,1923⟩,⟨true,1866⟩⟩,
        ⟨⟨false,179⟩,⟨false,229⟩⟩, ⟨⟨true,47⟩,⟨false,2⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1929718316695⟩,⟨false,1930212912529⟩⟩, [
        ⟨⟨false,1921379726328⟩,⟨false,1921880008699⟩⟩,
        ⟨⟨true,176056834201⟩,⟨true,175892105314⟩⟩,
        ⟨⟨false,16617696201⟩,⟨false,16644862992⟩⟩, ⟨⟨true,1617311532⟩,⟨true,1613510386⟩⟩,
        ⟨⟨false,160338951⟩,⟨false,160836523⟩⟩, ⟨⟨true,16307834⟩,⟨true,16244720⟩⟩,
        ⟨⟨false,1672427⟩,⟨false,1680345⟩⟩, ⟨⟨true,175491⟩,⟨true,174454⟩⟩,
        ⟨⟨false,18370⟩,⟨false,18563⟩⟩, ⟨⟨true,2022⟩,⟨true,1913⟩⟩,
        ⟨⟨false,165⟩,⟨false,262⟩⟩, ⟨⟨true,79⟩,⟨false,18⟩⟩], [
        ⟨⟨false,1929718316695⟩,⟨false,1930212912529⟩⟩,
        ⟨⟨true,176866614203⟩,⟨true,176701811897⟩⟩,
        ⟨⟨false,16698164650⟩,⟨false,16725402028⟩⟩, ⟨⟨true,1625478435⟩,⟨true,1621663565⟩⟩,
        ⟨⟨false,161178397⟩,⟨false,161678086⟩⟩, ⟨⟨true,16395709⟩,⟨true,16332306⟩⟩,
        ⟨⟨false,1681667⟩,⟨false,1689625⟩⟩, ⟨⟨true,176478⟩,⟨true,175437⟩⟩,
        ⟨⟨false,18473⟩,⟨false,18672⟩⟩, ⟨⟨true,2031⟩,⟨true,1924⟩⟩,
        ⟨⟨false,165⟩,⟨false,263⟩⟩, ⟨⟨true,79⟩,⟨false,18⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2460704042004⟩,⟨false,2461281222738⟩⟩, [
        ⟨⟨false,2451793947403⟩,⟨false,2452377713408⟩⟩,
        ⟨⟨true,200279064484⟩,⟨true,200077470589⟩⟩,
        ⟨⟨false,17757366016⟩,⟨false,17788033067⟩⟩, ⟨⟨true,1672860199⟩,⟨true,1668794472⟩⟩,
        ⟨⟨false,163088236⟩,⟨false,163604164⟩⟩, ⟨⟨true,16448682⟩,⟨true,16384318⟩⟩,
        ⟨⟨false,1679623⟩,⟨false,1687654⟩⟩, ⟨⟨true,175898⟩,⟨true,174809⟩⟩,
        ⟨⟨false,18368⟩,⟨false,18611⟩⟩, ⟨⟨true,2054⟩,⟨true,1897⟩⟩,
        ⟨⟨false,149⟩,⟨false,294⟩⟩, ⟨⟨true,111⟩,⟨false,34⟩⟩], [
        ⟨⟨false,2460704042004⟩,⟨false,2461281222738⟩⟩,
        ⟨⟨true,201116573208⟩,⟨true,200914899822⟩⟩,
        ⟨⟨false,17839213124⟩,⟨false,17869953713⟩⟩, ⟨⟨true,1681097409⟩,⟨true,1677017661⟩⟩,
        ⟨⟨false,163931298⟩,⟨false,164449371⟩⟩, ⟨⟨true,16536747⟩,⟨true,16472094⟩⟩,
        ⟨⟨false,1688875⟩,⟨false,1696946⟩⟩, ⟨⟨true,176885⟩,⟨true,175794⟩⟩,
        ⟨⟨false,18473⟩,⟨false,18720⟩⟩, ⟨⟨true,2063⟩,⟨true,1908⟩⟩,
        ⟨⟨false,149⟩,⟨false,295⟩⟩, ⟨⟨true,111⟩,⟨false,34⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2807296747591⟩,⟨false,2807906156689⟩⟩, [
        ⟨⟨false,2798327325934⟩,⟨false,2798943484633⟩⟩,
        ⟨⟨true,205997367816⟩,⟨true,205773445695⟩⟩,
        ⟨⟨false,17875373957⟩,⟨false,17906971575⟩⟩, ⟨⟨true,1675602229⟩,⟨true,1671503355⟩⟩,
        ⟨⟨false,163154028⟩,⟨false,163671128⟩⟩, ⟨⟨true,16450397⟩,⟨true,16385957⟩⟩,
        ⟨⟨false,1679646⟩,⟨false,1687725⟩⟩, ⟨⟨true,175930⟩,⟨true,174793⟩⟩,
        ⟨⟨false,18352⟩,⟨false,18643⟩⟩, ⟨⟨true,2086⟩,⟨true,1881⟩⟩,
        ⟨⟨false,133⟩,⟨false,326⟩⟩, ⟨⟨true,143⟩,⟨false,50⟩⟩], [
        ⟨⟨false,2807296747591⟩,⟨false,2807906156689⟩⟩,
        ⟨⟨true,206836240947⟩,⟨true,206612236379⟩⟩,
        ⟨⟨false,17957254137⟩,⟨false,17988925538⟩⟩, ⟨⟨true,1683840282⟩,⟨true,1679727378⟩⟩,
        ⟨⟨false,163997112⟩,⟨false,164516356⟩⟩, ⟨⟨true,16538463⟩,⟨true,16473734⟩⟩,
        ⟨⟨false,1688898⟩,⟨false,1697017⟩⟩, ⟨⟨true,176917⟩,⟨true,175778⟩⟩,
        ⟨⟨false,18457⟩,⟨false,18752⟩⟩, ⟨⟨true,2095⟩,⟨true,1892⟩⟩,
        ⟨⟨false,133⟩,⟨false,327⟩⟩, ⟨⟨true,143⟩,⟨false,50⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,3026903266933⟩,⟨false,3027533915711⟩⟩, [
        ⟨⟨false,3017907727263⟩,⟨false,3018545243054⟩⟩,
        ⟨⟨true,203176228040⟩,⟨true,202938429756⟩⟩,
        ⟨⟨false,17927290063⟩,⟨false,17959280330⟩⟩, ⟨⟨true,1674511181⟩,⟨true,1670399672⟩⟩,
        ⟨⟨false,163178649⟩,⟨false,163696195⟩⟩, ⟨⟨true,16449834⟩,⟨true,16385338⟩⟩,
        ⟨⟨false,1679641⟩,⟨false,1687768⟩⟩, ⟨⟨true,175946⟩,⟨true,174761⟩⟩,
        ⟨⟨false,18336⟩,⟨false,18675⟩⟩, ⟨⟨true,2102⟩,⟨true,1849⟩⟩,
        ⟨⟨false,117⟩,⟨false,358⟩⟩, ⟨⟨true,159⟩,⟨false,82⟩⟩], [
        ⟨⟨false,3026903266933⟩,⟨false,3027533915711⟩⟩,
        ⟨⟨true,204014550775⟩,⟨true,203776673332⟩⟩,
        ⟨⟨false,18009182636⟩,⟨false,18041246748⟩⟩, ⟨⟨true,1682748941⟩,⟨true,1678623396⟩⟩,
        ⟨⟨false,164021741⟩,⟨false,164541430⟩⟩, ⟨⟨true,16537899⟩,⟨true,16473115⟩⟩,
        ⟨⟨false,1688893⟩,⟨false,1697060⟩⟩, ⟨⟨true,176933⟩,⟨true,175746⟩⟩,
        ⟨⟨false,18441⟩,⟨false,18784⟩⟩, ⟨⟨true,2111⟩,⟨true,1860⟩⟩,
        ⟨⟨false,117⟩,⟨false,359⟩⟩, ⟨⟨true,159⟩,⟨false,82⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩,
        ⟨⟨true,144⟩,⟨false,96⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,3161972920503⟩,⟨false,3162627611536⟩⟩, [
        ⟨⟨false,3152850930025⟩,⟨false,3153512795041⟩⟩,
        ⟨⟨true,197457444439⟩,⟨true,197210761128⟩⟩,
        ⟨⟨false,18179410894⟩,⟨false,18212076030⟩⟩, ⟨⟨true,1662986946⟩,⟨true,1658828684⟩⟩,
        ⟨⟨false,163722523⟩,⟨false,164243230⟩⟩, ⟨⟨true,16423463⟩,⟨true,16358733⟩⟩,
        ⟨⟨false,1680929⟩,⟨false,1689112⟩⟩, ⟨⟨true,175904⟩,⟨true,174671⟩⟩,
        ⟨⟨false,18320⟩,⟨false,18707⟩⟩, ⟨⟨true,2118⟩,⟨true,1817⟩⟩,
        ⟨⟨false,101⟩,⟨false,390⟩⟩, ⟨⟨true,175⟩,⟨false,114⟩⟩], [
        ⟨⟨false,3161972920503⟩,⟨false,3162627611536⟩⟩,
        ⟨⟨true,198289985986⟩,⟨true,198043231674⟩⟩,
        ⟨⟨false,18261576436⟩,⟨false,18294315261⟩⟩, ⟨⟨true,1671211474⟩,⟨true,1667039135⟩⟩,
        ⟨⟨false,164566275⟩,⟨false,165089123⟩⟩, ⟨⟨true,16511495⟩,⟨true,16446479⟩⟩,
        ⟨⟨false,1690182⟩,⟨false,1698405⟩⟩, ⟨⟨true,176891⟩,⟨true,175656⟩⟩,
        ⟨⟨false,18425⟩,⟨false,18816⟩⟩, ⟨⟨true,2127⟩,⟨true,1828⟩⟩,
        ⟨⟨false,101⟩,⟨false,391⟩⟩, ⟨⟨true,175⟩,⟨false,114⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩,
        ⟨⟨true,160⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,3242617204188⟩,⟨false,3243292914600⟩⟩, [
        ⟨⟨false,3233282667485⟩,⟨false,3233965849722⟩⟩,
        ⟨⟨true,191659325182⟩,⟨true,191406828519⟩⟩,
        ⟨⟨false,18603237853⟩,⟨false,18636656185⟩⟩, ⟨⟨true,1631578711⟩,⟨true,1627343347⟩⟩,
        ⟨⟨false,166080728⟩,⟨false,166609281⟩⟩, ⟨⟨true,16244200⟩,⟨true,16178661⟩⟩,
        ⟨⟨false,1694702⟩,⟨false,1702993⟩⟩, ⟨⟨true,174856⟩,⟨true,173568⟩⟩,
        ⟨⟨false,18380⟩,⟨false,18815⟩⟩, ⟨⟨true,2133⟩,⟨true,1784⟩⟩, ⟨⟨false,85⟩,⟨false,422⟩⟩,
        ⟨⟨true,191⟩,⟨false,146⟩⟩], [
        ⟨⟨false,3242617204188⟩,⟨false,3243292914600⟩⟩,
        ⟨⟨true,192476116512⟩,⟨true,192223557560⟩⟩,
        ⟨⟨false,18686586186⟩,⟨false,18720078211⟩⟩, ⟨⟨true,1639713303⟩,⟨true,1635463797⟩⟩,
        ⟨⟨false,166931395⟩,⟨false,167462105⟩⟩, ⟨⟨true,16331690⟩,⟨true,16265869⟩⟩,
        ⟨⟨false,1703997⟩,⟨false,1712330⟩⟩, ⟨⟨true,175837⟩,⟨true,174550⟩⟩,
        ⟨⟨false,18485⟩,⟨false,18925⟩⟩, ⟨⟨true,2142⟩,⟨true,1795⟩⟩, ⟨⟨false,85⟩,⟨false,423⟩⟩,
        ⟨⟨true,191⟩,⟨false,146⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩, ⟨⟨true,176⟩,⟨false,160⟩⟩,
        ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,3289357621773⟩,⟨false,3290049441346⟩⟩, [
        ⟨⟨false,3279778742177⟩,⟨false,3280478247143⟩⟩,
        ⟨⟨true,186918290817⟩,⟨true,186661950034⟩⟩,
        ⟨⟨false,19090056025⟩,⟨false,19124153560⟩⟩, ⟨⟨true,1581237606⟩,⟨true,1576905434⟩⟩,
        ⟨⟨false,171322716⟩,⟨false,171863957⟩⟩, ⟨⟨true,15694687⟩,⟨true,15627445⟩⟩,
        ⟨⟨false,1752675⟩,⟨false,1761209⟩⟩, ⟨⟨true,168719⟩,⟨true,167362⟩⟩,
        ⟨⟨false,19015⟩,⟨false,19502⟩⟩, ⟨⟨true,2086⟩,⟨true,1689⟩⟩, ⟨⟨false,70⟩,⟨false,455⟩⟩,
        ⟨⟨true,207⟩,⟨false,178⟩⟩], [
        ⟨⟨false,3289357621773⟩,⟨false,3290049441346⟩⟩,
        ⟨⟨true,187709815479⟩,⟨true,187453418406⟩⟩,
        ⟨⟨false,19176035473⟩,⟨false,19210207354⟩⟩, ⟨⟨true,1589096335⟩,⟨true,1584749840⟩⟩,
        ⟨⟨false,172202496⟩,⟨false,172745929⟩⟩, ⟨⟨true,15779085⟩,⟨true,15711557⟩⟩,
        ⟨⟨false,1762301⟩,⟨false,1770877⟩⟩, ⟨⟨true,169666⟩,⟨true,168307⟩⟩,
        ⟨⟨false,19125⟩,⟨false,19614⟩⟩, ⟨⟨true,2095⟩,⟨true,1699⟩⟩, ⟨⟨false,70⟩,⟨false,456⟩⟩,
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
    ⟨true, ⟨⟨false,3048526055092⟩,⟨false,3049813924130⟩⟩, [
        ⟨⟨false,3031362505552⟩,⟨false,3032658196373⟩⟩,
        ⟨⟨true,321310826058⟩,⟨true,320952344571⟩⟩,
        ⟨⟨false,34188608269⟩,⟨false,34251866344⟩⟩, ⟨⟨true,3672885865⟩,⟨true,3663260142⟩⟩,
        ⟨⟨false,394724407⟩,⟨false,396085963⟩⟩, ⟨⟨true,42945257⟩,⟨true,42760678⟩⟩,
        ⟨⟨false,4655822⟩,⟨false,4680192⟩⟩, ⟨⟨true,512527⟩,⟨true,509349⟩⟩,
        ⟨⟨false,55958⟩,⟨false,56398⟩⟩, ⟨⟨true,6248⟩,⟨true,6158⟩⟩,
        ⟨⟨false,661⟩,⟨false,715⟩⟩, ⟨⟨true,102⟩,⟨true,53⟩⟩], [
        ⟨⟨false,3048526055092⟩,⟨false,3049813924130⟩⟩,
        ⟨⟨true,323150525588⟩,⟨true,322791450763⟩⟩,
        ⟨⟨false,34386782134⟩,⟨false,34450266680⟩⟩, ⟨⟨true,3694397846⟩,⟨true,3684729072⟩⟩,
        ⟨⟨false,397062041⟩,⟨false,398430402⟩⟩, ⟨⟨true,43201995⟩,⟨true,43016430⟩⟩,
        ⟨⟨false,4683926⟩,⟨false,4708438⟩⟩, ⟨⟨true,515653⟩,⟨true,512446⟩⟩,
        ⟨⟨false,56301⟩,⟨false,56744⟩⟩, ⟨⟨true,6286⟩,⟨true,6197⟩⟩,
        ⟨⟨false,663⟩,⟨false,721⟩⟩, ⟨⟨true,102⟩,⟨true,54⟩⟩, ⟨⟨true,13⟩,⟨false,37⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,4655944067608⟩,⟨false,4657796723819⟩⟩, [
        ⟨⟨false,4633985187630⟩,⟨false,4635849520173⟩⟩,
        ⟨⟨true,444531998792⟩,⟨true,444012021087⟩⟩,
        ⟨⟨false,43749240387⟩,⟨false,43834948512⟩⟩, ⟨⟨true,4426490795⟩,⟨true,4414265236⟩⟩,
        ⟨⟨false,454324748⟩,⟨false,455963690⟩⟩, ⟨⟨true,47748306⟩,⟨true,47535412⟩⟩,
        ⟨⟨false,5041630⟩,⟨false,5068844⟩⟩, ⟨⟨true,544239⟩,⟨true,540750⟩⟩,
        ⟨⟨false,58517⟩,⟨false,59021⟩⟩, ⟨⟨true,6487⟩,⟨true,6347⟩⟩,
        ⟨⟨false,657⟩,⟨false,760⟩⟩, ⟨⟨true,134⟩,⟨true,37⟩⟩], [
        ⟨⟨false,4655944067608⟩,⟨false,4657796723819⟩⟩,
        ⟨⟨true,446748509870⟩,⟨true,446227818701⟩⟩,
        ⟨⟨false,43977309575⟩,⟨false,44063289393⟩⟩, ⟨⟨true,4450404495⟩,⟨true,4438129230⟩⟩,
        ⟨⟨false,456855922⟩,⟨false,458502465⟩⟩, ⟨⟨true,48020897⟩,⟨true,47806922⟩⟩,
        ⟨⟨false,5071029⟩,⟨false,5098387⟩⟩, ⟨⟨true,547471⟩,⟨true,543956⟩⟩,
        ⟨⟨false,58866⟩,⟨false,59376⟩⟩, ⟨⟨true,6526⟩,⟨true,6387⟩⟩,
        ⟨⟨false,659⟩,⟨false,766⟩⟩, ⟨⟨true,134⟩,⟨true,38⟩⟩, ⟨⟨true,29⟩,⟨false,69⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,5475912511730⟩,⟨false,5477995581334⟩⟩, [
        ⟨⟨false,5453000825706⟩,⟨false,5455096932684⟩⟩,
        ⟨⟨true,483442609268⟩,⟨true,482850921677⟩⟩,
        ⟨⟨false,45648860857⟩,⟨false,45741366952⟩⟩, ⟨⟨true,4522460611⟩,⟨true,4509712667⟩⟩,
        ⟨⟨false,459231695⟩,⟨false,460907630⟩⟩, ⟨⟨true,48007991⟩,⟨true,47792549⟩⟩,
        ⟨⟨false,5055306⟩,⟨false,5082720⟩⟩, ⟨⟨true,545012⟩,⟨true,541465⟩⟩,
        ⟨⟨false,58537⟩,⟨false,59089⟩⟩, ⟨⟨true,6519⟩,⟨true,6331⟩⟩,
        ⟨⟨false,641⟩,⟨false,792⟩⟩, ⟨⟨true,166⟩,⟨true,21⟩⟩], [
        ⟨⟨false,5475912511730⟩,⟨false,5477995581334⟩⟩,
        ⟨⟨true,485707019485⟩,⟨true,485114593247⟩⟩,
        ⟨⟨false,45879391267⟩,⟨false,45972175482⟩⟩, ⟨⟨true,4546503918⟩,⟨true,4533705646⟩⟩,
        ⟨⟨false,461769739⟩,⟨false,463453322⟩⟩, ⟨⟨true,48280955⟩,⟨true,48064429⟩⟩,
        ⟨⟨false,5084726⟩,⟨false,5112284⟩⟩, ⟨⟨true,548244⟩,⟨true,544673⟩⟩,
        ⟨⟨false,58886⟩,⟨false,59444⟩⟩, ⟨⟨true,6558⟩,⟨true,6371⟩⟩,
        ⟨⟨false,643⟩,⟨false,798⟩⟩, ⟨⟨true,166⟩,⟨true,22⟩⟩, ⟨⟨true,45⟩,⟨false,101⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,5880576680267⟩,⟨false,5882745285991⟩⟩, [
        ⟨⟨false,5857586037490⟩,⟨false,5859767891235⟩⟩,
        ⟨⟨true,490670109489⟩,⟨true,490046658160⟩⟩,
        ⟨⟨false,45805858958⟩,⟨false,45899726744⟩⟩, ⟨⟨true,4526272028⟩,⟨true,4513473832⟩⟩,
        ⟨⟨false,459326625⟩,⟨false,461004381⟩⟩, ⟨⟨true,48010553⟩,⟨true,47795010⟩⟩,
        ⟨⟨false,5055353⟩,⟨false,5082815⟩⟩, ⟨⟨true,545044⟩,⟨true,541449⟩⟩,
        ⟨⟨false,58521⟩,⟨false,59121⟩⟩, ⟨⟨true,6551⟩,⟨true,6315⟩⟩,
        ⟨⟨false,625⟩,⟨false,824⟩⟩, ⟨⟨true,198⟩,⟨true,5⟩⟩], [
        ⟨⟨false,5880576680267⟩,⟨false,5882745285991⟩⟩,
        ⟨⟨true,492936415554⟩,⟨true,492312220773⟩⟩,
        ⟨⟨false,46036437107⟩,⟨false,46130583394⟩⟩, ⟨⟨true,4550316601⟩,⟨true,4537468058⟩⟩,
        ⟨⟨false,461864704⟩,⟨false,463550107⟩⟩, ⟨⟨true,48283518⟩,⟨true,48066891⟩⟩,
        ⟨⟨false,5084773⟩,⟨false,5112379⟩⟩, ⟨⟨true,548276⟩,⟨true,544657⟩⟩,
        ⟨⟨false,58870⟩,⟨false,59476⟩⟩, ⟨⟨true,6590⟩,⟨true,6355⟩⟩,
        ⟨⟨false,627⟩,⟨false,830⟩⟩, ⟨⟨true,198⟩,⟨true,6⟩⟩, ⟨⟨true,61⟩,⟨false,133⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,6073775861829⟩,⟨false,6075986493128⟩⟩, [
        ⟨⟨false,6050763995444⟩,⟨false,6052987993577⟩⟩,
        ⟨⟨true,488343413291⟩,⟨true,487705678846⟩⟩,
        ⟨⟨false,45848006988⟩,⟨false,45942225591⟩⟩, ⟨⟨true,4525392618⟩,⟨true,4512583561⟩⟩,
        ⟨⟨false,459346427⟩,⟨false,461024568⟩⟩, ⟨⟨true,48010105⟩,⟨true,47794509⟩⟩,
        ⟨⟨false,5055345⟩,⟨false,5082855⟩⟩, ⟨⟨true,545061⟩,⟨true,541418⟩⟩,
        ⟨⟨false,58505⟩,⟨false,59153⟩⟩, ⟨⟨true,6568⟩,⟨true,6284⟩⟩,
        ⟨⟨false,609⟩,⟨false,856⟩⟩, ⟨⟨true,215⟩,⟨false,26⟩⟩], [
        ⟨⟨false,6073775861829⟩,⟨false,6075986493128⟩⟩,
        ⟨⟨true,490609275548⟩,⟨true,489970800317⟩⟩,
        ⟨⟨false,46078595132⟩,⟨false,46173092241⟩⟩, ⟨⟨true,4549436953⟩,⟨true,4536577550⟩⟩,
        ⟨⟨false,461884512⟩,⟨false,463570299⟩⟩, ⟨⟨true,48283070⟩,⟨true,48066390⟩⟩,
        ⟨⟨false,5084765⟩,⟨false,5112419⟩⟩, ⟨⟨true,548293⟩,⟨true,544626⟩⟩,
        ⟨⟨false,58854⟩,⟨false,59508⟩⟩, ⟨⟨true,6607⟩,⟨true,6324⟩⟩,
        ⟨⟨false,611⟩,⟨false,862⟩⟩, ⟨⟨true,215⟩,⟨false,25⟩⟩, ⟨⟨true,77⟩,⟨false,165⟩⟩,
        ⟨⟨true,145⟩,⟨false,95⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,6163008543072⟩,⟨false,6165247825560⟩⟩, [
        ⟨⟨false,6139913641004⟩,⟨false,6142166526145⟩⟩,
        ⟨⟨true,484579948087⟩,⟨true,483935612623⟩⟩,
        ⟨⟨false,46013493885⟩,⟨false,46108230553⟩⟩, ⟨⟨true,4517832170⟩,⟨true,4504990066⟩⟩,
        ⟨⟨false,459703790⟩,⟨false,461384133⟩⟩, ⟨⟨true,47992719⟩,⟨true,47776953⟩⟩,
        ⟨⟨false,5056191⟩,⟨false,5083757⟩⟩, ⟨⟨true,545039⟩,⟨true,541348⟩⟩,
        ⟨⟨false,58489⟩,⟨false,59185⟩⟩, ⟨⟨true,6584⟩,⟨true,6252⟩⟩,
        ⟨⟨false,593⟩,⟨false,888⟩⟩, ⟨⟨true,231⟩,⟨false,58⟩⟩], [
        ⟨⟨false,6163008543072⟩,⟨false,6165247825560⟩⟩,
        ⟨⟨true,486842017165⟩,⟨true,486196945949⟩⟩,
        ⟨⟨false,46244261415⟩,⟨false,46339276498⟩⟩, ⟨⟨true,4541867770⟩,⟨true,4528975312⟩⟩,
        ⟨⟨false,462242312⟩,⟨false,463930301⟩⟩, ⟨⟨true,48265661⟩,⟨true,48048814⟩⟩,
        ⟨⟨false,5085612⟩,⟨false,5113321⟩⟩, ⟨⟨true,548271⟩,⟨true,544556⟩⟩,
        ⟨⟨false,58838⟩,⟨false,59540⟩⟩, ⟨⟨true,6623⟩,⟨true,6292⟩⟩,
        ⟨⟨false,595⟩,⟨false,894⟩⟩, ⟨⟨true,231⟩,⟨false,57⟩⟩, ⟨⟨true,93⟩,⟨false,197⟩⟩,
        ⟨⟨true,161⟩,⟨false,127⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,6202880850732⟩,⟨false,6205137140761⟩⟩, [
        ⟨⟨false,6179679201219⟩,⟨false,6181949260503⟩⟩,
        ⟨⟨true,481691219982⟩,⟨true,481043727221⟩⟩,
        ⟨⟨false,46226305663⟩,⟨false,46321471548⟩⟩, ⟨⟨true,4501931910⟩,⟨true,4489044718⟩⟩,
        ⟨⟨false,460908188⟩,⟨false,462592881⟩⟩, ⟨⟨true,47900308⟩,⟨true,47684082⟩⟩,
        ⟨⟨false,5063351⟩,⟨false,5091002⟩⟩, ⟨⟨true,544500⟩,⟨true,540757⟩⟩,
        ⟨⟨false,58509⟩,⟨false,59253⟩⟩, ⟨⟨true,6600⟩,⟨true,6220⟩⟩,
        ⟨⟨false,577⟩,⟨false,920⟩⟩, ⟨⟨true,247⟩,⟨false,90⟩⟩], [
        ⟨⟨false,6202880850732⟩,⟨false,6205137140761⟩⟩,
        ⟨⟨true,483945313613⟩,⟨true,483297090021⟩⟩,
        ⟨⟨false,46457677322⟩,⟨false,46553121738⟩⟩, ⟨⟨true,4525921135⟩,⟨true,4512983557⟩⟩,
        ⟨⟨false,463450314⟩,⟨false,465142657⟩⟩, ⟨⟨true,48172966⟩,⟨true,47955661⟩⟩,
        ⟨⟨false,5092794⟩,⟨false,5120588⟩⟩, ⟨⟨true,547729⟩,⟨true,543962⟩⟩,
        ⟨⟨false,58858⟩,⟨false,59608⟩⟩, ⟨⟨true,6639⟩,⟨true,6260⟩⟩,
        ⟨⟨false,579⟩,⟨false,926⟩⟩, ⟨⟨true,247⟩,⟨false,89⟩⟩, ⟨⟨true,109⟩,⟨false,229⟩⟩,
        ⟨⟨true,177⟩,⟨false,159⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,6220117286585⟩,⟨false,6222382779609⟩⟩, [
        ⟨⟨false,6196823115526⟩,⟨false,6199102462405⟩⟩,
        ⟨⟨true,479919915426⟩,⟨true,479270699401⟩⟩,
        ⟨⟨false,46410610351⟩,⟨false,46506061326⟩⟩, ⟨⟨true,4482618112⟩,⟨true,4469688636⟩⟩,
        ⟨⟨false,462946623⟩,⟨false,464637002⟩⟩, ⟨⟨true,47683659⟩,⟨true,47466682⟩⟩,
        ⟨⟨false,5086515⟩,⟨false,5114302⟩⟩, ⟨⟨true,542027⟩,⟨true,538223⟩⟩,
        ⟨⟨false,58756⟩,⟨false,59549⟩⟩, ⟨⟨true,6596⟩,⟨true,6168⟩⟩,
        ⟨⟨false,561⟩,⟨false,952⟩⟩, ⟨⟨true,263⟩,⟨false,122⟩⟩], [
        ⟨⟨false,6220117286585⟩,⟨false,6222382779609⟩⟩,
        ⟨⟨true,482164312589⟩,⟨true,481514369378⟩⟩,
        ⟨⟨false,46643005363⟩,⟨false,46738735260⟩⟩, ⟨⟨true,4506498561⟩,⟨true,4493518598⟩⟩,
        ⟨⟨false,465500389⟩,⟨false,467198436⟩⟩, ⟨⟨true,47955062⟩,⟨true,47737005⟩⟩,
        ⟨⟨false,5116095⟩,⟨false,5144024⟩⟩, ⟨⟨true,545241⟩,⟨true,541413⟩⟩,
        ⟨⟨false,59106⟩,⟨false,59905⟩⟩, ⟨⟨true,6635⟩,⟨true,6206⟩⟩,
        ⟨⟨false,563⟩,⟨false,958⟩⟩, ⟨⟨true,263⟩,⟨false,121⟩⟩, ⟨⟨true,125⟩,⟨false,261⟩⟩,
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
        (hz : (⟨⟨true,909211538353⟩,⟨true,898639311163⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 2 bands d0 d1 θ :=
    enclose (p := 2) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,909211538353⟩,⟨true,898639311163⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA112) (ab := accB112)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z9B0
