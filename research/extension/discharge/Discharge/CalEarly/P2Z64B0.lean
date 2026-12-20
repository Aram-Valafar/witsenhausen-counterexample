import Discharge.CalEarly.P2Z64D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z64B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P2Z64D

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

private def midA : Iv := ⟨⟨false,14803086608339⟩,⟨false,14805165243501⟩⟩
private def halfA : Iv := ⟨⟨false,3799247511330⟩,⟨false,3799295328647⟩⟩
private def midB : Iv := ⟨⟨false,22615267982384⟩,⟨false,22617462457573⟩⟩
private def halfB : Iv := ⟨⟨false,4012933862711⟩,⟨false,4013001885429⟩⟩
private def midDiff : Iv := ⟨⟨true,7812297214072⟩,⟨true,7812181374043⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3890999757932⟩,⟨true,3890938427874⟩⟩,
    ⟨⟨false,129427455790⟩,⟨false,129427882815⟩⟩, ⟨⟨false,823955196⟩,⟨false,824053197⟩⟩,
    ⟨⟨true,15662170⟩,⟨true,15661146⟩⟩, ⟨⟨true,777000⟩,⟨true,776931⟩⟩,
    ⟨⟨false,14897⟩,⟨false,14903⟩⟩, ⟨⟨false,819⟩,⟨false,822⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3890939129853⟩,⟨false,3890999088415⟩⟩,
    ⟨⟨false,132016405787⟩,⟨false,132017398662⟩⟩, ⟨⟨false,1176644513⟩,⟨false,1176742311⟩⟩,
    ⟨⟨true,13617053⟩,⟨true,13616920⟩⟩, ⟨⟨true,1044859⟩,⟨true,1044760⟩⟩,
    ⟨⟨false,10919⟩,⟨false,10923⟩⟩, ⟨⟨false,1356⟩,⟨false,1359⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1171302346077⟩,⟨false,1171635553652⟩⟩, [
        ⟨⟨false,1165012686517⟩,⟨false,1165349776110⟩⟩,
        ⟨⟨true,120552451839⟩,⟨true,120444073117⟩⟩,
        ⟨⟨false,12531047163⟩,⟨false,12550530002⟩⟩, ⟨⟨true,1314724922⟩,⟨true,1311768019⟩⟩,
        ⟨⟨false,138133502⟩,⟨false,138547660⟩⟩, ⟨⟨true,14684091⟩,⟨true,14628660⟩⟩,
        ⟨⟨false,1557587⟩,⟨false,1564818⟩⟩, ⟨⟨true,167633⟩,⟨true,166680⟩⟩,
        ⟨⟨false,17910⟩,⟨false,18058⟩⟩, ⟨⟨true,1972⟩,⟨true,1916⟩⟩,
        ⟨⟨false,185⟩,⟨false,235⟩⟩, ⟨⟨true,49⟩,⟨false,1⟩⟩], [
        ⟨⟨false,1171302346077⟩,⟨false,1171635553652⟩⟩,
        ⟨⟨true,121210938878⟩,⟨true,121102503046⟩⟩,
        ⟨⟨false,12600384060⟩,⟨false,12619924636⟩⟩, ⟨⟨true,1322079990⟩,⟨true,1319111184⟩⟩,
        ⟨⟨false,138915397⟩,⟨false,139331469⟩⟩, ⟨⟨true,14768051⟩,⟨true,14712343⟩⟩,
        ⟨⟨false,1566590⟩,⟨false,1573854⟩⟩, ⟨⟨true,168606⟩,⟨true,167655⟩⟩,
        ⟨⟨false,18017⟩,⟨false,18164⟩⟩, ⟨⟨true,1984⟩,⟨true,1926⟩⟩,
        ⟨⟨false,186⟩,⟨false,237⟩⟩, ⟨⟨true,49⟩,⟨false,1⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1976536885112⟩,⟨false,1977047924457⟩⟩, [
        ⟨⟨false,1967977987368⟩,⟨false,1968495125049⟩⟩,
        ⟨⟨true,180526369416⟩,⟨true,180353471315⟩⟩,
        ⟨⟨false,17056061717⟩,⟨false,17084639360⟩⟩, ⟨⟨true,1661549512⟩,⟨true,1657547726⟩⟩,
        ⟨⟨false,164845947⟩,⟨false,165369982⟩⟩, ⟨⟨true,16779674⟩,⟨true,16713199⟩⟩,
        ⟨⟨false,1721759⟩,⟨false,1730093⟩⟩, ⟨⟨true,180792⟩,⟨true,179706⟩⟩,
        ⟨⟨false,18933⟩,⟨false,19134⟩⟩, ⟨⟨true,2081⟩,⟨true,1976⟩⟩,
        ⟨⟨false,171⟩,⟨false,269⟩⟩, ⟨⟨true,81⟩,⟨false,17⟩⟩], [
        ⟨⟨false,1976536885112⟩,⟨false,1977047924457⟩⟩,
        ⟨⟨true,181358273394⟩,⟨true,181185309280⟩⟩,
        ⟨⟨false,17138795190⟩,⟨false,17167445989⟩⟩, ⟨⟨true,1669952460⟩,⟨true,1665936345⟩⟩,
        ⟨⟨false,165710187⟩,⟨false,166236428⟩⟩, ⟨⟨true,16870207⟩,⟨true,16803424⟩⟩,
        ⟨⟨false,1731282⟩,⟨false,1739656⟩⟩, ⟨⟨true,181809⟩,⟨true,180721⟩⟩,
        ⟨⟨false,19043⟩,⟨false,19244⟩⟩, ⟨⟨true,2093⟩,⟨true,1986⟩⟩,
        ⟨⟨false,172⟩,⟨false,271⟩⟩, ⟨⟨true,81⟩,⟨false,17⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2513870368750⟩,⟨false,2514466200581⟩⟩, [
        ⟨⟨false,2504732108043⟩,⟨false,2505334986314⟩⟩,
        ⟨⟨true,205060680203⟩,⟨true,204849403566⟩⟩,
        ⟨⟨false,18211318926⟩,⟨false,18243537225⟩⟩, ⟨⟨true,1717907744⟩,⟨true,1713631047⟩⟩,
        ⟨⟨false,167636968⟩,⟨false,168180065⟩⟩, ⟨⟨true,16922778⟩,⟨true,16855012⟩⟩,
        ⟨⟨false,1729074⟩,⟨false,1737527⟩⟩, ⟨⟨true,181206⟩,⟨true,180068⟩⟩,
        ⟨⟨false,18933⟩,⟨false,19182⟩⟩, ⟨⟨true,2113⟩,⟨true,1960⟩⟩,
        ⟨⟨false,155⟩,⟨false,301⟩⟩, ⟨⟨true,113⟩,⟨false,33⟩⟩], [
        ⟨⟨false,2513870368750⟩,⟨false,2514466200581⟩⟩,
        ⟨⟨true,205920715066⟩,⟨true,205709366967⟩⟩,
        ⟨⟨false,18295452087⟩,⟨false,18327746556⟩⟩, ⟨⟨true,1726382120⟩,⟨true,1722090792⟩⟩,
        ⟨⟨false,168504888⟩,⟨false,169050211⟩⟩, ⟨⟨true,17013509⟩,⟨true,16945431⟩⟩,
        ⟨⟨false,1738609⟩,⟨false,1747102⟩⟩, ⟨⟨true,182223⟩,⟨true,181084⟩⟩,
        ⟨⟨false,19043⟩,⟨false,19292⟩⟩, ⟨⟨true,2125⟩,⟨true,1970⟩⟩,
        ⟨⟨false,156⟩,⟨false,303⟩⟩, ⟨⟨true,113⟩,⟨false,33⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2861913849036⟩,⟨false,2862542866499⟩⟩, [
        ⟨⟨false,2852715813137⟩,⟨false,2853352051589⟩⟩,
        ⟨⟨true,210814881679⟩,⟨true,210580510571⟩⟩,
        ⟨⟨false,18330198938⟩,⟨false,18363375461⟩⟩, ⟨⟨true,1720673342⟩,⟨true,1716362569⟩⟩,
        ⟨⟨false,167703364⟩,⟨false,168247669⟩⟩, ⟨⟨true,16924511⟩,⟨true,16856667⟩⟩,
        ⟨⟨false,1729097⟩,⟨false,1737598⟩⟩, ⟨⟨true,181238⟩,⟨true,180052⟩⟩,
        ⟨⟨false,18917⟩,⟨false,19214⟩⟩, ⟨⟨true,2145⟩,⟨true,1944⟩⟩,
        ⟨⟨false,139⟩,⟨false,333⟩⟩, ⟨⟨true,145⟩,⟨false,49⟩⟩], [
        ⟨⟨false,2861913849036⟩,⟨false,2862542866499⟩⟩,
        ⟨⟨true,211676292478⟩,⟨true,211441847003⟩⟩,
        ⟨⟨false,18414365478⟩,⟨false,18447618422⟩⟩, ⟨⟨true,1729148572⟩,⟨true,1724823154⟩⟩,
        ⟨⟨false,168571305⟩,⟨false,169117837⟩⟩, ⟨⟨true,17015243⟩,⟨true,16947088⟩⟩,
        ⟨⟨false,1738632⟩,⟨false,1747173⟩⟩, ⟨⟨true,182255⟩,⟨true,181068⟩⟩,
        ⟨⟨false,19027⟩,⟨false,19324⟩⟩, ⟨⟨true,2157⟩,⟨true,1954⟩⟩,
        ⟨⟨false,140⟩,⟨false,335⟩⟩, ⟨⟨true,145⟩,⟨false,49⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,3080728747321⟩,⟨false,3081379462975⟩⟩, [
        ⟨⟨false,3071504747735⟩,⟨false,3072162806307⟩⟩,
        ⟨⟨true,208009230521⟩,⟨true,207760625129⟩⟩,
        ⟨⟨false,18381798226⟩,⟨false,18415374775⟩⟩, ⟨⟨true,1719589361⟩,⟨true,1715265759⟩⟩,
        ⟨⟨false,167727824⟩,⟨false,168272576⟩⟩, ⟨⟨true,16923951⟩,⟨true,16856052⟩⟩,
        ⟨⟨false,1729092⟩,⟨false,1737641⟩⟩, ⟨⟨true,181254⟩,⟨true,180020⟩⟩,
        ⟨⟨false,18901⟩,⟨false,19246⟩⟩, ⟨⟨true,2161⟩,⟨true,1912⟩⟩,
        ⟨⟨false,123⟩,⟨false,365⟩⟩, ⟨⟨true,161⟩,⟨false,81⟩⟩], [
        ⟨⟨false,3080728747321⟩,⟨false,3081379462975⟩⟩,
        ⟨⟨true,208870094401⟩,⟨true,208621417945⟩⟩,
        ⟨⟨false,18465977082⟩,⟨false,18499630103⟩⟩, ⟨⟨true,1728064301⟩,⟨true,1723726048⟩⟩,
        ⟨⟨false,168595769⟩,⟨false,169142751⟩⟩, ⟨⟨true,17014682⟩,⟨true,16946473⟩⟩,
        ⟨⟨false,1738627⟩,⟨false,1747216⟩⟩, ⟨⟨true,182271⟩,⟨true,181036⟩⟩,
        ⟨⟨false,19011⟩,⟨false,19356⟩⟩, ⟨⟨true,2173⟩,⟨true,1922⟩⟩,
        ⟨⟨false,124⟩,⟨false,367⟩⟩, ⟨⟨true,161⟩,⟨false,81⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩,
        ⟨⟨true,144⟩,⟨false,96⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,3214256495917⟩,⟨false,3214931341420⟩⟩, [
        ⟨⟨false,3204907542935⟩,⟨false,3205590045127⟩⟩,
        ⟨⟨true,202357298580⟩,⟨true,202099669975⟩⟩,
        ⟨⟨false,18630912803⟩,⟨false,18665176783⟩⟩, ⟨⟨true,1708204548⟩,⟨true,1703833510⟩⟩,
        ⟨⟨false,168265058⟩,⟨false,168813002⟩⟩, ⟨⟨true,16897903⟩,⟨true,16829769⟩⟩,
        ⟨⟨false,1730364⟩,⟨false,1738970⟩⟩, ⟨⟨true,181212⟩,⟨true,179930⟩⟩,
        ⟨⟨false,18885⟩,⟨false,19278⟩⟩, ⟨⟨true,2177⟩,⟨true,1880⟩⟩,
        ⟨⟨false,107⟩,⟨false,397⟩⟩, ⟨⟨true,177⟩,⟨false,113⟩⟩], [
        ⟨⟨false,3214256495917⟩,⟨false,3214931341420⟩⟩,
        ⟨⟨true,203212450809⟩,⟨true,202954759383⟩⟩,
        ⟨⟨false,18715361313⟩,⟨false,18749701610⟩⟩, ⟨⟨true,1716666418⟩,⟨true,1712280688⟩⟩,
        ⟨⟨false,169133650⟩,⟨false,169683829⟩⟩, ⟨⟨true,16988605⟩,⟨true,16920158⟩⟩,
        ⟨⟨false,1739903⟩,⟨false,1748548⟩⟩, ⟨⟨true,182229⟩,⟨true,180946⟩⟩,
        ⟨⟨false,18995⟩,⟨false,19388⟩⟩, ⟨⟨true,2189⟩,⟨true,1890⟩⟩,
        ⟨⟨false,108⟩,⟨false,399⟩⟩, ⟨⟨true,177⟩,⟨false,113⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩,
        ⟨⟨true,160⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,3293348750386⟩,⟨false,3294044446162⟩⟩, [
        ⟨⟨false,3283791311395⟩,⟨false,3284494966156⟩⟩,
        ⟨⟨true,196670509556⟩,⟨true,196407043384⟩⟩,
        ⟨⟨false,19046623008⟩,⟨false,19081646330⟩⟩, ⟨⟨true,1677395830⟩,⟨true,1672946944⟩⟩,
        ⟨⟨false,170578444⟩,⟨false,171134285⟩⟩, ⟨⟨true,16722026⟩,⟨true,16653082⟩⟩,
        ⟨⟨false,1743879⟩,⟨false,1752594⟩⟩, ⟨⟨true,180183⟩,⟨true,178848⟩⟩,
        ⟨⟨false,18944⟩,⟨false,19385⟩⟩, ⟨⟨true,2192⟩,⟨true,1847⟩⟩, ⟨⟨false,91⟩,⟨false,429⟩⟩,
        ⟨⟨true,193⟩,⟨false,145⟩⟩], [
        ⟨⟨false,3293348750386⟩,⟨false,3294044446162⟩⟩,
        ⟨⟨true,197510211489⟩,⟨true,197246691354⟩⟩,
        ⟨⟨false,19132231880⟩,⟨false,19167331523⟩⟩, ⟨⟨true,1685769464⟩,⟨true,1681305816⟩⟩,
        ⟨⟨false,171453821⟩,⟨false,172011914⟩⟩, ⟨⟨true,16812201⟩,⟨true,16742942⟩⟩,
        ⟨⟨false,1753458⟩,⟨false,1762212⟩⟩, ⟨⟨true,181197⟩,⟨true,179861⟩⟩,
        ⟨⟨false,19054⟩,⟨false,19496⟩⟩, ⟨⟨true,2204⟩,⟨true,1857⟩⟩, ⟨⟨false,92⟩,⟨false,431⟩⟩,
        ⟨⟨true,193⟩,⟨false,145⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩, ⟨⟨true,176⟩,⟨false,160⟩⟩,
        ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,3338822851593⟩,⟨false,3339534367455⟩⟩, [
        ⟨⟨false,3329027584466⟩,⟨false,3329747275126⟩⟩,
        ⟨⟨true,192056989182⟩,⟨true,191789706226⟩⟩,
        ⟨⟨false,19520444861⟩,⟨false,19556145524⟩⟩, ⟨⟨true,1628388408⟩,⟨true,1623842712⟩⟩,
        ⟨⟨false,175682663⟩,⟨false,176251202⟩⟩, ⟨⟨true,16186834⟩,⟨true,16116190⟩⟩,
        ⟨⟨false,1800354⟩,⟨false,1809314⟩⟩, ⟨⟨true,174205⟩,⟨true,172799⟩⟩,
        ⟨⟨false,19561⟩,⟨false,20052⟩⟩, ⟨⟨true,2145⟩,⟨true,1752⟩⟩, ⟨⟨false,76⟩,⟨false,462⟩⟩,
        ⟨⟨true,209⟩,⟨false,177⟩⟩], [
        ⟨⟨false,3338822851593⟩,⟨false,3339534367455⟩⟩,
        ⟨⟨true,192872092873⟩,⟨true,192604762374⟩⟩,
        ⟨⟨false,19608615783⟩,⟨false,19644393407⟩⟩, ⟨⟨true,1636493360⟩,⟨true,1631932718⟩⟩,
        ⟨⟨false,176586396⟩,⟨false,177157231⟩⟩, ⟨⟨true,16273996⟩,⟨true,16203031⟩⟩,
        ⟨⟨false,1810257⟩,⟨false,1819256⟩⟩, ⟨⟨true,175186⟩,⟨true,173775⟩⟩,
        ⟨⟨false,19674⟩,⟨false,20167⟩⟩, ⟨⟨true,2157⟩,⟨true,1762⟩⟩, ⟨⟨false,77⟩,⟨false,464⟩⟩,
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
    ⟨true, ⟨⟨false,3149380166616⟩,⟨false,3150724200102⟩⟩, [
        ⟨⟨false,3131615431250⟩,⟨false,3132965639574⟩⟩,
        ⟨⟨true,332253334653⟩,⟨true,331897797760⟩⟩,
        ⟨⟨false,35389520026⟩,⟨false,35451652134⟩⟩, ⟨⟨true,3805081209⟩,⟨true,3795650410⟩⟩,
        ⟨⟨false,409386097⟩,⟨false,410720050⟩⟩, ⟨⟨true,44572508⟩,⟨true,44391481⟩⟩,
        ⟨⟨false,4837958⟩,⟨false,4861909⟩⟩, ⟨⟨true,532901⟩,⟨true,529770⟩⟩,
        ⟨⟨false,58255⟩,⟨false,58690⟩⟩, ⟨⟨true,6505⟩,⟨true,6416⟩⟩,
        ⟨⟨false,688⟩,⟨false,745⟩⟩, ⟨⟨true,105⟩,⟨true,54⟩⟩], [
        ⟨⟨false,3149380166616⟩,⟨false,3150724200102⟩⟩,
        ⟨⟨true,334159451340⟩,⟨true,333803187900⟩⟩,
        ⟨⟨false,35595035444⟩,⟨false,35657404423⟩⟩, ⟨⟨true,3827410647⟩,⟨true,3817936027⟩⟩,
        ⟨⟨false,411814954⟩,⟨false,413155766⟩⟩, ⟨⟨true,44839484⟩,⟨true,44657457⟩⟩,
        ⟨⟨false,4867218⟩,⟨false,4891301⟩⟩, ⟨⟨true,536155⟩,⟨true,532995⟩⟩,
        ⟨⟨false,58614⟩,⟨false,59053⟩⟩, ⟨⟨true,6548⟩,⟨true,6458⟩⟩,
        ⟨⟨false,692⟩,⟨false,748⟩⟩, ⟨⟨true,105⟩,⟨true,55⟩⟩, ⟨⟨true,13⟩,⟨false,37⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,4795125319648⟩,⟨false,4797054880211⟩⟩, [
        ⟨⟨false,4772440321706⟩,⟨false,4774379288704⟩⟩,
        ⟨⟨true,458549881961⟩,⟨true,458036905884⟩⟩,
        ⟨⟨false,45200563889⟩,⟨false,45284449414⟩⟩, ⟨⟨true,4579137820⟩,⟨true,4567187628⟩⟩,
        ⟨⟨false,470682994⟩,⟨false,472286242⟩⟩, ⟨⟨true,49515996⟩,⟨true,49307398⟩⟩,
        ⟨⟨false,5235591⟩,⟨false,5262319⟩⟩, ⟨⟨true,565601⟩,⟨true,562171⟩⟩,
        ⟨⟨false,60897⟩,⟨false,61399⟩⟩, ⟨⟨true,6752⟩,⟨true,6611⟩⟩,
        ⟨⟨false,684⟩,⟨false,790⟩⟩, ⟨⟨true,137⟩,⟨true,38⟩⟩], [
        ⟨⟨false,4795125319648⟩,⟨false,4797054880211⟩⟩,
        ⟨⟨true,460843090689⟩,⟨true,460329234178⟩⟩,
        ⟨⟨false,45436821547⟩,⟨false,45520990810⟩⟩, ⟨⟨true,4603939542⟩,⟨true,4591938804⟩⟩,
        ⟨⟨false,473311298⟩,⟨false,474922201⟩⟩, ⟨⟨true,49799314⟩,⟨true,49589639⟩⟩,
        ⟨⟨false,5266187⟩,⟨false,5293056⟩⟩, ⟨⟨true,568966⟩,⟨true,565509⟩⟩,
        ⟨⟨false,61266⟩,⟨false,61769⟩⟩, ⟨⟨true,6797⟩,⟨true,6654⟩⟩,
        ⟨⟨false,688⟩,⟨false,793⟩⟩, ⟨⟨true,137⟩,⟨true,39⟩⟩, ⟨⟨true,29⟩,⟨false,69⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,5627034776289⟩,⟨false,5629201882095⟩⟩, [
        ⟨⟨false,5603380524700⟩,⟨false,5605558197316⟩⟩,
        ⟨⟨true,498081006558⟩,⟨true,497499369909⟩⟩,
        ⟨⟨false,47133399891⟩,⟨false,47223794864⟩⟩, ⟨⟨true,4676886392⟩,⟨true,4664434140⟩⟩,
        ⟨⟨false,475688814⟩,⟨false,477327771⟩⟩, ⟨⟨true,49781100⟩,⟨true,49570039⟩⟩,
        ⟨⟨false,5249578⟩,⟨false,5276500⟩⟩, ⟨⟨true,566389⟩,⟨true,562907⟩⟩,
        ⟨⟨false,60917⟩,⟨false,61467⟩⟩, ⟨⟨true,6784⟩,⟨true,6595⟩⟩,
        ⟨⟨false,668⟩,⟨false,822⟩⟩, ⟨⟨true,169⟩,⟨true,22⟩⟩], [
        ⟨⟨false,5627034776289⟩,⟨false,5629201882095⟩⟩,
        ⟨⟨true,500423012762⟩,⟨true,499840464132⟩⟩,
        ⟨⟨false,47372167843⟩,⟨false,47462853149⟩⟩, ⟨⟨true,4701820458⟩,⟨true,4689317031⟩⟩,
        ⟨⟨false,478324144⟩,⟨false,479970799⟩⟩, ⟨⟨true,50064804⟩,⟨true,49852660⟩⟩,
        ⟨⟨false,5280195⟩,⟨false,5307259⟩⟩, ⟨⟨true,569757⟩,⟨true,566246⟩⟩,
        ⟨⟨false,61286⟩,⟨false,61837⟩⟩, ⟨⟨true,6829⟩,⟨true,6638⟩⟩,
        ⟨⟨false,672⟩,⟨false,825⟩⟩, ⟨⟨true,169⟩,⟨true,23⟩⟩, ⟨⟨true,45⟩,⟨false,101⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,6033820244043⟩,⟨false,6036075232054⟩⟩, [
        ⟨⟨false,6010086296021⟩,⟨false,6012352022812⟩⟩,
        ⟨⟨true,505364014108⟩,⟨true,504752500633⟩⟩,
        ⟨⟨false,47291947410⟩,⟨false,47383640716⟩⟩, ⟨⟨true,4680739012⟩,⟨true,4668238454⟩⟩,
        ⟨⟨false,475784974⟩,⟨false,477425694⟩⟩, ⟨⟨true,49783694⟩,⟨true,49572536⟩⟩,
        ⟨⟨false,5249625⟩,⟨false,5276595⟩⟩, ⟨⟨true,566421⟩,⟨true,562891⟩⟩,
        ⟨⟨false,60901⟩,⟨false,61499⟩⟩, ⟨⟨true,6816⟩,⟨true,6579⟩⟩,
        ⟨⟨false,652⟩,⟨false,854⟩⟩, ⟨⟨true,201⟩,⟨true,6⟩⟩], [
        ⟨⟨false,6033820244043⟩,⟨false,6036075232054⟩⟩,
        ⟨⟨true,507707937515⟩,⟨true,507095506734⟩⟩,
        ⟨⟨false,47530763694⟩,⟨false,47622747724⟩⟩, ⟨⟨true,4705674360⟩,⟨true,4693122613⟩⟩,
        ⟨⟨false,478420335⟩,⟨false,480068758⟩⟩, ⟨⟨true,50067399⟩,⟨true,49855158⟩⟩,
        ⟨⟨false,5280242⟩,⟨false,5307354⟩⟩, ⟨⟨true,569789⟩,⟨true,566230⟩⟩,
        ⟨⟨false,61270⟩,⟨false,61869⟩⟩, ⟨⟨true,6861⟩,⟨true,6622⟩⟩,
        ⟨⟨false,656⟩,⟨false,857⟩⟩, ⟨⟨true,201⟩,⟨true,7⟩⟩, ⟨⟨true,61⟩,⟨false,133⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,6226224336416⟩,⟨false,6228522099101⟩⟩, [
        ⟨⟨false,6202469302095⟩,⟨false,6204777909504⟩⟩,
        ⟨⟨true,503050596253⟩,⟨true,502425856077⟩⟩,
        ⟨⟨false,47333847073⟩,⟨false,47425864492⟩⟩, ⟨⟨true,4679864680⟩,⟨true,4667354010⟩⟩,
        ⟨⟨false,475804671⟩,⟨false,477445747⟩⟩, ⟨⟨true,49783248⟩,⟨true,49572037⟩⟩,
        ⟨⟨false,5249617⟩,⟨false,5276635⟩⟩, ⟨⟨true,566438⟩,⟨true,562860⟩⟩,
        ⟨⟨false,60885⟩,⟨false,61531⟩⟩, ⟨⟨true,6833⟩,⟨true,6548⟩⟩,
        ⟨⟨false,636⟩,⟨false,886⟩⟩, ⟨⟨true,218⟩,⟨false,25⟩⟩], [
        ⟨⟨false,6226224336416⟩,⟨false,6228522099101⟩⟩,
        ⟨⟨true,505394078648⟩,⟨true,504768423696⟩⟩,
        ⟨⟨false,47572673294⟩,⟨false,47664981440⟩⟩, ⟨⟨true,4704799794⟩,⟨true,4692237934⟩⟩,
        ⟨⟨false,478440038⟩,⟨false,480088819⟩⟩, ⟨⟨true,50066953⟩,⟨true,49854659⟩⟩,
        ⟨⟨false,5280234⟩,⟨false,5307394⟩⟩, ⟨⟨true,569806⟩,⟨true,566199⟩⟩,
        ⟨⟨false,61254⟩,⟨false,61901⟩⟩, ⟨⟨true,6878⟩,⟨true,6591⟩⟩,
        ⟨⟨false,640⟩,⟨false,889⟩⟩, ⟨⟨true,218⟩,⟨false,24⟩⟩, ⟨⟨true,77⟩,⟨false,165⟩⟩,
        ⟨⟨true,145⟩,⟨false,95⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,6314251727671⟩,⟨false,6316578213599⟩⟩, [
        ⟨⟨false,6290414768397⟩,⟨false,6292752312207⟩⟩,
        ⟨⟨true,499337324532⟩,⟨true,498706541490⟩⟩,
        ⟨⟨false,47497159253⟩,⟨false,47589648846⟩⟩, ⟨⟨true,4672401694⟩,⟨true,4659861035⟩⟩,
        ⟨⟨false,476157541⟩,⟨false,477800626⟩⟩, ⟨⟨true,49766074⟩,⟨true,49554702⟩⟩,
        ⟨⟨false,5250452⟩,⟨false,5277524⟩⟩, ⟨⟨true,566418⟩,⟨true,562792⟩⟩,
        ⟨⟨false,60869⟩,⟨false,61563⟩⟩, ⟨⟨true,6849⟩,⟨true,6516⟩⟩,
        ⟨⟨false,620⟩,⟨false,918⟩⟩, ⟨⟨true,234⟩,⟨false,57⟩⟩], [
        ⟨⟨false,6314251727671⟩,⟨false,6316578213599⟩⟩,
        ⟨⟨true,501677063528⟩,⟨true,501045370227⟩⟩,
        ⟨⟨false,47736162561⟩,⟨false,47828942789⟩⟩, ⟨⟨true,4697328183⟩,⟨true,4684736322⟩⟩,
        ⟨⟨false,478793337⟩,⟨false,480444129⟩⟩, ⟨⟨true,50049758⟩,⟨true,49837304⟩⟩,
        ⟨⟨false,5281071⟩,⟨false,5308285⟩⟩, ⟨⟨true,569786⟩,⟨true,566130⟩⟩,
        ⟨⟨false,61238⟩,⟨false,61933⟩⟩, ⟨⟨true,6894⟩,⟨true,6559⟩⟩,
        ⟨⟨false,624⟩,⟨false,921⟩⟩, ⟨⟨true,234⟩,⟨false,56⟩⟩, ⟨⟨true,93⟩,⟨false,197⟩⟩,
        ⟨⟨true,161⟩,⟨false,127⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,6353209732675⟩,⟨false,6355553055927⟩⟩, [
        ⟨⟨false,6329268385006⟩,⟨false,6331622913894⟩⟩,
        ⟨⟨true,496513436655⟩,⟨true,495879775976⟩⟩,
        ⟨⟨false,47705297973⟩,⟨false,47798177107⟩⟩, ⟨⟨true,4656842719⟩,⟨true,4644261249⟩⟩,
        ⟨⟨false,477336701⟩,⟨false,478983713⟩⟩, ⟨⟨true,49675550⟩,⟨true,49463764⟩⟩,
        ⟨⟨false,5257469⟩,⟨false,5284624⟩⟩, ⟨⟨true,565887⟩,⟨true,562209⟩⟩,
        ⟨⟨false,60888⟩,⟨false,61630⟩⟩, ⟨⟨true,6865⟩,⟨true,6484⟩⟩,
        ⟨⟨false,604⟩,⟨false,950⟩⟩, ⟨⟨true,250⟩,⟨false,89⟩⟩], [
        ⟨⟨false,6353209732675⟩,⟨false,6355553055927⟩⟩,
        ⟨⟨true,498845372490⟩,⟨true,498210805801⟩⟩,
        ⟨⟨false,47944892668⟩,⟨false,48038062553⟩⟩, ⟨⟨true,4681723789⟩,⟨true,4669091085⟩⟩,
        ⟨⟨false,479976030⟩,⟨false,481630754⟩⟩, ⟨⟨true,49958959⟩,⟨true,49746084⟩⟩,
        ⟨⟨false,5288112⟩,⟨false,5315404⟩⟩, ⟨⟨true,569253⟩,⟨true,565546⟩⟩,
        ⟨⟨false,61257⟩,⟨false,62001⟩⟩, ⟨⟨true,6910⟩,⟨true,6527⟩⟩,
        ⟨⟨false,608⟩,⟨false,953⟩⟩, ⟨⟨true,250⟩,⟨false,88⟩⟩, ⟨⟨true,109⟩,⟨false,229⟩⟩,
        ⟨⟨true,177⟩,⟨false,159⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,6369887996284⟩,⟨false,6372240325775⟩⟩, [
        ⟨⟨false,6345857015938⟩,⟨false,6348220623612⟩⟩,
        ⟨⟨true,494798386039⟩,⟨true,494163139854⟩⟩,
        ⟨⟨false,47883866079⟩,⟨false,47977002719⟩⟩, ⟨⟨true,4638117869⟩,⟨true,4625498275⟩⟩,
        ⟨⟨false,479314272⟩,⟨false,480966404⟩⟩, ⟨⟨true,49465228⟩,⟨true,49252769⟩⟩,
        ⟨⟨false,5279973⟩,⟨false,5307251⟩⟩, ⟨⟨true,563483⟩,⟨true,559746⟩⟩,
        ⟨⟨false,61127⟩,⟨false,61918⟩⟩, ⟨⟨true,6861⟩,⟨true,6432⟩⟩,
        ⟨⟨false,588⟩,⟨false,982⟩⟩, ⟨⟨true,266⟩,⟨false,121⟩⟩], [
        ⟨⟨false,6369887996284⟩,⟨false,6372240325775⟩⟩,
        ⟨⟨true,497120922013⟩,⟨true,496484772874⟩⟩,
        ⟨⟨false,48124453473⟩,⟨false,48217881250⟩⟩, ⟨⟨true,4662893352⟩,⟨true,4650222437⟩⟩,
        ⟨⟨false,481964910⟩,⟨false,483624770⟩⟩, ⟨⟨true,49747417⟩,⟨true,49533867⟩⟩,
        ⟨⟨false,5310748⟩,⟨false,5338167⟩⟩, ⟨⟨true,566834⟩,⟨true,563069⟩⟩,
        ⟨⟨false,61499⟩,⟨false,62294⟩⟩, ⟨⟨true,6906⟩,⟨true,6475⟩⟩,
        ⟨⟨false,592⟩,⟨false,985⟩⟩, ⟨⟨true,266⟩,⟨false,120⟩⟩, ⟨⟨true,125⟩,⟨false,261⟩⟩,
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
        (hz : (⟨⟨false,253733452564⟩,⟨false,264305679754⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 2 bands d0 d1 θ :=
    enclose (p := 2) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,253733452564⟩,⟨false,264305679754⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA112) (ab := accB112)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z64B0
