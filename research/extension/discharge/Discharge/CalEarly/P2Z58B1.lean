import Discharge.CalEarly.P2Z58D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z58B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P2Z58D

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

private def midA : Iv := ⟨⟨false,14780223330130⟩,⟨false,14782301680739⟩⟩
private def halfA : Iv := ⟨⟨false,3798721927468⟩,⟨false,3798769677182⟩⟩
private def midB : Iv := ⟨⟨false,22591131190339⟩,⟨false,22593325260358⟩⟩
private def halfB : Iv := ⟨⟨false,4012185932736⟩,⟨false,4012253902442⟩⟩
private def midDiff : Iv := ⟨⟨true,7811023579620⟩,⟨true,7810907860206⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3890340008603⟩,⟨true,3890279368421⟩⟩,
    ⟨⟨false,129422768315⟩,⟨false,129423193790⟩⟩, ⟨⟨false,822878540⟩,⟨false,822976512⟩⟩,
    ⟨⟨true,15673249⟩,⟨true,15672228⟩⟩, ⟨⟨true,776302⟩,⟨true,776234⟩⟩,
    ⟨⟨false,14916⟩,⟨false,14921⟩⟩, ⟨⟨false,818⟩,⟨false,821⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3890279737783⟩,⟨false,3890339671710⟩⟩,
    ⟨⟨false,132005494463⟩,⟨false,132006485643⟩⟩, ⟨⟨false,1175568994⟩,⟨false,1175666765⟩⟩,
    ⟨⟨true,13618332⟩,⟨true,13618203⟩⟩, ⟨⟨true,1043832⟩,⟨true,1043734⟩⟩,
    ⟨⟨false,10927⟩,⟨false,10931⟩⟩, ⟨⟨false,1353⟩,⟨false,1357⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1168131047812⟩,⟨false,1168462995427⟩⟩, [
        ⟨⟨false,1161852500311⟩,⟨false,1162188248491⟩⟩,
        ⟨⟨true,120282581316⟩,⟨true,120175271822⟩⟩,
        ⟨⟨false,12509034100⟩,⟨false,12528315407⟩⟩, ⟨⟨true,1313006971⟩,⟨true,1310079868⟩⟩,
        ⟨⟨false,138019958⟩,⟨false,138430144⟩⟩, ⟨⟨true,14678306⟩,⟨true,14623377⟩⟩,
        ⟨⟨false,1557737⟩,⟨false,1564904⟩⟩, ⟨⟨true,167715⟩,⟨true,166771⟩⟩,
        ⟨⟨false,17927⟩,⟨false,18077⟩⟩, ⟨⟨true,1974⟩,⟨true,1917⟩⟩,
        ⟨⟨false,186⟩,⟨false,235⟩⟩, ⟨⟨true,49⟩,⟨false,2⟩⟩], [
        ⟨⟨false,1168131047812⟩,⟨false,1168462995427⟩⟩,
        ⟨⟨true,120940217853⟩,⟨true,120832847839⟩⟩,
        ⟨⟨false,12578313313⟩,⟨false,12597652230⟩⟩, ⟨⟨true,1320359247⟩,⟨true,1317420308⟩⟩,
        ⟨⟨false,138801920⟩,⟨false,139214006⟩⟩, ⟨⟨true,14762306⟩,⟨true,14707104⟩⟩,
        ⟨⟨false,1566744⟩,⟨false,1573951⟩⟩, ⟨⟨true,168692⟩,⟨true,167747⟩⟩,
        ⟨⟨false,18032⟩,⟨false,18183⟩⟩, ⟨⟨true,1988⟩,⟨true,1929⟩⟩,
        ⟨⟨false,186⟩,⟨false,238⟩⟩, ⟨⟨true,49⟩,⟨false,1⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1971792664026⟩,⟨false,1972301864408⟩⟩, [
        ⟨⟨false,1963246346727⟩,⟨false,1963761524859⟩⟩,
        ⟨⟨true,180178788179⟩,⟨true,180007612174⟩⟩,
        ⟨⟨false,17031191856⟩,⟨false,17059477993⟩⟩, ⟨⟨true,1659825295⟩,⟨true,1655862863⟩⟩,
        ⟨⟨false,164749452⟩,⟨false,165268607⟩⟩, ⟨⟨true,16776428⟩,⟨true,16710537⟩⟩,
        ⟨⟨false,1722214⟩,⟨false,1730477⟩⟩, ⟨⟨true,180906⟩,⟨true,179829⟩⟩,
        ⟨⟨false,18952⟩,⟨false,19155⟩⟩, ⟨⟨true,2083⟩,⟨true,1977⟩⟩,
        ⟨⟨false,172⟩,⟨false,269⟩⟩, ⟨⟨true,81⟩,⟨false,18⟩⟩], [
        ⟨⟨false,1971792664026⟩,⟨false,1972301864408⟩⟩,
        ⟨⟨true,181009841867⟩,⟨true,180838595179⟩⟩,
        ⟨⟨false,17113875990⟩,⟨false,17142235143⟩⟩, ⟨⟨true,1668226741⟩,⟨true,1664250055⟩⟩,
        ⟨⟨false,165613913⟩,⟨false,166135262⟩⟩, ⟨⟨true,16867017⟩,⟨true,16800822⟩⟩,
        ⟨⟨false,1731745⟩,⟨false,1740055⟩⟩, ⟨⟨true,181928⟩,⟨true,180847⟩⟩,
        ⟨⟨false,19060⟩,⟨false,19266⟩⟩, ⟨⟨true,2097⟩,⟨true,1989⟩⟩,
        ⟨⟨false,172⟩,⟨false,272⟩⟩, ⟨⟨true,81⟩,⟨false,17⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2508486470354⟩,⟨false,2509080217181⟩⟩, [
        ⟨⟨false,2499360253087⟩,⟨false,2499960910855⟩⟩,
        ⟨⟨true,204710660785⟩,⟨true,204501499957⟩⟩,
        ⟨⟨false,18187552186⟩,⟨false,18219446570⟩⟩, ⟨⟨true,1716290250⟩,⟨true,1712054952⟩⟩,
        ⟨⟨false,167548530⟩,⟨false,168086630⟩⟩, ⟨⟨true,16920068⟩,⟨true,16852891⟩⟩,
        ⟨⟨false,1729564⟩,⟨false,1737943⟩⟩, ⟨⟨true,181321⟩,⟨true,180193⟩⟩,
        ⟨⟨false,18952⟩,⟨false,19203⟩⟩, ⟨⟨true,2115⟩,⟨true,1961⟩⟩,
        ⟨⟨false,156⟩,⟨false,301⟩⟩, ⟨⟨true,113⟩,⟨false,34⟩⟩], [
        ⟨⟨false,2508486470354⟩,⟨false,2509080217181⟩⟩,
        ⟨⟨true,205569899464⟩,⟨true,205360662177⟩⟩,
        ⟨⟨false,18271640015⟩,⟨false,18303610425⟩⟩, ⟨⟨true,1724763398⟩,⟨true,1720513533⟩⟩,
        ⟨⟨false,168416689⟩,⟨false,168957000⟩⟩, ⟨⟨true,17010856⟩,⟨true,16943369⟩⟩,
        ⟨⟨false,1739105⟩,⟨false,1747533⟩⟩, ⟨⟨true,182343⟩,⟨true,181211⟩⟩,
        ⟨⟨false,19060⟩,⟨false,19314⟩⟩, ⟨⟨true,2129⟩,⟨true,1973⟩⟩,
        ⟨⟨false,156⟩,⟨false,304⟩⟩, ⟨⟨true,113⟩,⟨false,33⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2856384204135⟩,⟨false,2857011034672⟩⟩, [
        ⟨⟨false,2847197944383⟩,⟨false,2847831857643⟩⟩,
        ⟨⟨true,210480123949⟩,⟨true,210248101975⟩⟩,
        ⟨⟨false,18306972160⟩,⟨false,18339819260⟩⟩, ⟨⟨true,1719073016⟩,⟨true,1714803747⟩⟩,
        ⟨⟨false,167615464⟩,⟨false,168154772⟩⟩, ⟨⟨true,16921821⟩,⟨true,16854563⟩⟩,
        ⟨⟨false,1729587⟩,⟨false,1738015⟩⟩, ⟨⟨true,181353⟩,⟨true,180177⟩⟩,
        ⟨⟨false,18936⟩,⟨false,19235⟩⟩, ⟨⟨true,2147⟩,⟨true,1945⟩⟩,
        ⟨⟨false,140⟩,⟨false,333⟩⟩, ⟨⟨true,145⟩,⟨false,50⟩⟩], [
        ⟨⟨false,2856384204135⟩,⟨false,2857011034672⟩⟩,
        ⟨⟨true,211340747190⟩,⟨true,211108645817⟩⟩,
        ⟨⟨false,18391093641⟩,⟨false,18424017009⟩⟩, ⟨⟨true,1727547026⟩,⟨true,1723263175⟩⟩,
        ⟨⟨false,168483647⟩,⟨false,169025162⟩⟩, ⟨⟨true,17012609⟩,⟨true,16945041⟩⟩,
        ⟨⟨false,1739128⟩,⟨false,1747605⟩⟩, ⟨⟨true,182375⟩,⟨true,181195⟩⟩,
        ⟨⟨false,19044⟩,⟨false,19346⟩⟩, ⟨⟨true,2161⟩,⟨true,1957⟩⟩,
        ⟨⟨false,140⟩,⟨false,336⟩⟩, ⟨⟨true,145⟩,⟨false,49⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,3075278265075⟩,⟨false,3075926744840⟩⟩, [
        ⟨⟨false,3066066180308⟩,⟨false,3066721862243⟩⟩,
        ⟨⟨true,207684802019⟩,⟨true,207438680579⟩⟩,
        ⟨⟨false,18358298869⟩,⟨false,18391541553⟩⟩, ⟨⟨true,1717996709⟩,⟨true,1713714769⟩⟩,
        ⟨⟨false,167639703⟩,⟨false,168179457⟩⟩, ⟨⟨true,16921267⟩,⟨true,16853954⟩⟩,
        ⟨⟨false,1729581⟩,⟨false,1738058⟩⟩, ⟨⟨true,181369⟩,⟨true,180145⟩⟩,
        ⟨⟨false,18920⟩,⟨false,19267⟩⟩, ⟨⟨true,2163⟩,⟨true,1913⟩⟩,
        ⟨⟨false,124⟩,⟨false,365⟩⟩, ⟨⟨true,161⟩,⟨false,82⟩⟩], [
        ⟨⟨false,3075278265075⟩,⟨false,3075926744840⟩⟩,
        ⟨⟨true,208544882233⟩,⟨true,208298684674⟩⟩,
        ⟨⟨false,18442432553⟩,⟨false,18475751566⟩⟩, ⟨⟨true,1726470431⟩,⟨true,1722173905⟩⟩,
        ⟨⟨false,168507893⟩,⟨false,169049854⟩⟩, ⟨⟨true,17012055⟩,⟨true,16944432⟩⟩,
        ⟨⟨false,1739122⟩,⟨false,1747648⟩⟩, ⟨⟨true,182391⟩,⟨true,181163⟩⟩,
        ⟨⟨false,19028⟩,⟨false,19378⟩⟩, ⟨⟨true,2177⟩,⟨true,1925⟩⟩,
        ⟨⟨false,124⟩,⟨false,368⟩⟩, ⟨⟨true,161⟩,⟨false,81⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩,
        ⟨⟨true,144⟩,⟨false,96⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,3208959728379⟩,⟨false,3209632323742⟩⟩, [
        ⟨⟨false,3199622851011⟩,⟨false,3200302958651⟩⟩,
        ⟨⟨true,202033444179⟩,⟨true,201778374461⟩⟩,
        ⟨⟨false,18607099640⟩,⟨false,18641022425⟩⟩, ⟨⟨true,1706638549⟩,⟨true,1702309683⟩⟩,
        ⟨⟨false,168175132⟩,⟨false,168718041⟩⟩, ⟨⟨true,16895333⟩,⟨true,16827787⟩⟩,
        ⟨⟨false,1730847⟩,⟨false,1739382⟩⟩, ⟨⟨true,181327⟩,⟨true,180055⟩⟩,
        ⟨⟨false,18904⟩,⟨false,19299⟩⟩, ⟨⟨true,2179⟩,⟨true,1881⟩⟩,
        ⟨⟨false,108⟩,⟨false,397⟩⟩, ⟨⟨true,177⟩,⟨false,114⟩⟩], [
        ⟨⟨false,3208959728379⟩,⟨false,3209632323742⟩⟩,
        ⟨⟨true,202887826252⟩,⟨true,202632688580⟩⟩,
        ⟨⟨false,18691502065⟩,⟨false,18725501020⟩⟩, ⟨⟨true,1715099252⟩,⟨true,1710755774⟩⟩,
        ⟨⟨false,169043964⟩,⟨false,169589088⟩⟩, ⟨⟨true,16986087⟩,⟨true,16918234⟩⟩,
        ⟨⟨false,1740389⟩,⟨false,1748972⟩⟩, ⟨⟨true,182349⟩,⟨true,181073⟩⟩,
        ⟨⟨false,19012⟩,⟨false,19410⟩⟩, ⟨⟨true,2193⟩,⟨true,1893⟩⟩,
        ⟨⟨false,108⟩,⟨false,400⟩⟩, ⟨⟨true,177⟩,⟨false,113⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩,
        ⟨⟨true,160⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,3288206168889⟩,⟨false,3288899625769⟩⟩, [
        ⟨⟨false,3278660714276⟩,⟨false,3279361982526⟩⟩,
        ⟨⟨true,196339864492⟩,⟨true,196078996456⟩⟩,
        ⟨⟨false,19022999324⟩,⟨false,19057674995⟩⟩, ⟨⟨true,1675837948⟩,⟨true,1671431999⟩⟩,
        ⟨⟨false,170486281⟩,⟨false,171037009⟩⟩, ⟨⟨true,16719747⟩,⟨true,16651400⟩⟩,
        ⟨⟨false,1744329⟩,⟨false,1752972⟩⟩, ⟨⟨true,180300⟩,⟨true,178976⟩⟩,
        ⟨⟨false,18963⟩,⟨false,19406⟩⟩, ⟨⟨true,2194⟩,⟨true,1848⟩⟩, ⟨⟨false,92⟩,⟨false,429⟩⟩,
        ⟨⟨true,193⟩,⟨false,146⟩⟩], [
        ⟨⟨false,3288206168889⟩,⟨false,3288899625769⟩⟩,
        ⟨⟨true,197178800618⟩,⟨true,196917873361⟩⟩,
        ⟨⟨false,19108560967⟩,⟨false,19143312817⟩⟩, ⟨⟨true,1684210561⟩,⟨true,1679789933⟩⟩,
        ⟨⟨false,171361886⟩,⟨false,171914842⟩⟩, ⟨⟨true,16809979⟩,⟨true,16741317⟩⟩,
        ⟨⟨false,1753912⟩,⟨false,1762605⟩⟩, ⟨⟨true,181320⟩,⟨true,179992⟩⟩,
        ⟨⟨false,19071⟩,⟨false,19517⟩⟩, ⟨⟨true,2208⟩,⟨true,1860⟩⟩, ⟨⟨false,92⟩,⟨false,432⟩⟩,
        ⟨⟨true,193⟩,⟨false,145⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩, ⟨⟨true,176⟩,⟨false,160⟩⟩,
        ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,3333805623581⟩,⟨false,3334514924591⟩⟩, [
        ⟨⟨false,3324021949259⟩,⟨false,3324739275077⟩⟩,
        ⟨⟨true,191716158255⟩,⟨true,191451492500⟩⟩,
        ⟨⟨false,19497608204⟩,⟨false,19532956721⟩⟩, ⟨⟨true,1626775563⟩,⟨true,1622273568⟩⟩,
        ⟨⟨false,175593500⟩,⟨false,176156822⟩⟩, ⟨⟨true,16184521⟩,⟨true,16114490⟩⟩,
        ⟨⟨false,1800780⟩,⟨false,1809661⟩⟩, ⟨⟨true,174330⟩,⟨true,172934⟩⟩,
        ⟨⟨false,19580⟩,⟨false,20071⟩⟩, ⟨⟨true,2147⟩,⟨true,1753⟩⟩, ⟨⟨false,77⟩,⟨false,462⟩⟩,
        ⟨⟨true,209⟩,⟨false,178⟩⟩], [
        ⟨⟨false,3333805623581⟩,⟨false,3334514924591⟩⟩,
        ⟨⟨true,192530468909⟩,⟨true,192265750224⟩⟩,
        ⟨⟨false,19585733371⟩,⟨false,19621158702⟩⟩, ⟨⟨true,1634879482⟩,⟨true,1630362624⟩⟩,
        ⟨⟨false,176497456⟩,⟨false,177063035⟩⟩, ⟨⟨true,16271742⟩,⟨true,16201393⟩⟩,
        ⟨⟨false,1810683⟩,⟨false,1819616⟩⟩, ⟨⟨true,175314⟩,⟨true,173913⟩⟩,
        ⟨⟨false,19689⟩,⟨false,20188⟩⟩, ⟨⟨true,2161⟩,⟨true,1765⟩⟩, ⟨⟨false,77⟩,⟨false,465⟩⟩,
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
    ⟨true, ⟨⟨false,3139118942858⟩,⟨false,3140456829759⟩⟩, [
        ⟨⟨false,3121433562650⟩,⟨false,3122777612109⟩⟩,
        ⟨⟨true,330970234413⟩,⟨true,330616261028⟩⟩,
        ⟨⟨false,35231550338⟩,⟨false,35293385968⟩⟩, ⟨⟨true,3785829065⟩,⟨true,3776447738⟩⟩,
        ⟨⟨false,407073980⟩,⟨false,408400259⟩⟩, ⟨⟨true,44294811⟩,⟨true,44114916⟩⟩,
        ⟨⟨false,4805029⟩,⟨false,4828814⟩⟩, ⟨⟨true,528971⟩,⟨true,525858⟩⟩,
        ⟨⟨false,57793⟩,⟨false,58224⟩⟩, ⟨⟨true,6452⟩,⟨true,6363⟩⟩,
        ⟨⟨false,682⟩,⟨false,737⟩⟩, ⟨⟨true,105⟩,⟨true,54⟩⟩], [
        ⟨⟨false,3139118942858⟩,⟨false,3140456829759⟩⟩,
        ⟨⟨true,332866700120⟩,⟨true,332512005329⟩⟩,
        ⟨⟨false,35435904379⟩,⟨false,35497975418⟩⟩, ⟨⟨true,3808019312⟩,⟨true,3798594435⟩⟩,
        ⟨⟨false,409486297⟩,⟨false,410819389⟩⟩, ⟨⟨true,44559815⟩,⟨true,44378934⟩⟩,
        ⟨⟨false,4834058⟩,⟨false,4857973⟩⟩, ⟨⟨true,532193⟩,⟨true,529063⟩⟩,
        ⟨⟨false,58149⟩,⟨false,58580⟩⟩, ⟨⟨true,6493⟩,⟨true,6401⟩⟩,
        ⟨⟨false,686⟩,⟨false,742⟩⟩, ⟨⟨true,105⟩,⟨true,54⟩⟩, ⟨⟨true,13⟩,⟨false,37⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,4780980025186⟩,⟨false,4782901173208⟩⟩, [
        ⟨⟨false,4758393953503⟩,⟨false,4760324488209⟩⟩,
        ⟨⟨true,456865750262⟩,⟨true,456354883726⟩⟩,
        ⟨⟨false,45003588200⟩,⟨false,45087089912⟩⟩, ⟨⟨true,4556202080⟩,⟨true,4544313127⟩⟩,
        ⟨⟨false,468032097⟩,⟨false,469626226⟩⟩, ⟨⟨true,49207254⟩,⟨true,48999960⟩⟩,
        ⟨⟨false,5199867⟩,⟨false,5226411⟩⟩, ⟨⟨true,561421⟩,⟨true,558008⟩⟩,
        ⟨⟨false,60413⟩,⟨false,60907⟩⟩, ⟨⟨true,6697⟩,⟨true,6555⟩⟩,
        ⟨⟨false,678⟩,⟨false,782⟩⟩, ⟨⟨true,137⟩,⟨true,38⟩⟩], [
        ⟨⟨false,4780980025186⟩,⟨false,4782901173208⟩⟩,
        ⟨⟨true,459147464779⟩,⟨true,458635723943⟩⟩,
        ⟨⟨false,45238514511⟩,⟨false,45322298233⟩⟩, ⟨⟨true,4580849076⟩,⟨true,4568909894⟩⟩,
        ⟨⟨false,470642459⟩,⟨false,472244195⟩⟩, ⟨⟨true,49488477⟩,⟨true,49280111⟩⟩,
        ⟨⟨false,5230221⟩,⟨false,5256901⟩⟩, ⟨⟨true,564751⟩,⟨true,561322⟩⟩,
        ⟨⟨false,60777⟩,⟨false,61274⟩⟩, ⟨⟨true,6738⟩,⟨true,6594⟩⟩,
        ⟨⟨false,682⟩,⟨false,787⟩⟩, ⟨⟨true,137⟩,⟨true,38⟩⟩, ⟨⟨true,29⟩,⟨false,69⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,5611684193868⟩,⟨false,5613842115719⟩⟩, [
        ⟨⟨false,5588132690639⟩,⟨false,5590301156671⟩⟩,
        ⟨⟨true,496288833315⟩,⟨true,495709476110⟩⟩,
        ⟨⟨false,46928801781⟩,⟨false,47018790631⟩⟩, ⟨⟨true,4653453199⟩,⟨true,4641064419⟩⟩,
        ⟨⟨false,473006909⟩,⟨false,474636547⟩⟩, ⟨⟨true,49470437⟩,⟨true,49260691⟩⟩,
        ⟨⟨false,5213738⟩,⟨false,5240475⟩⟩, ⟨⟨true,562205⟩,⟨true,558736⟩⟩,
        ⟨⟨false,60433⟩,⟨false,60975⟩⟩, ⟨⟨true,6729⟩,⟨true,6539⟩⟩,
        ⟨⟨false,662⟩,⟨false,814⟩⟩, ⟨⟨true,169⟩,⟨true,22⟩⟩], [
        ⟨⟨false,5611684193868⟩,⟨false,5613842115719⟩⟩,
        ⟨⟨true,498619096817⟩,⟨true,498038833933⟩⟩,
        ⟨⟨false,47166222834⟩,⟨false,47256500250⟩⟩, ⟨⟨true,4678231575⟩,⟨true,4665791953⟩⟩,
        ⟨⟨false,475624234⟩,⟨false,477261527⟩⟩, ⟨⟨true,49752040⟩,⟨true,49541221⟩⟩,
        ⟨⟨false,5244114⟩,⟨false,5270985⟩⟩, ⟨⟨true,565535⟩,⟨true,562051⟩⟩,
        ⟨⟨false,60797⟩,⟨false,61342⟩⟩, ⟨⟨true,6770⟩,⟨true,6578⟩⟩,
        ⟨⟨false,666⟩,⟨false,819⟩⟩, ⟨⟨true,169⟩,⟨true,22⟩⟩, ⟨⟨true,45⟩,⟨false,101⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,6018256344853⟩,⟨false,6020501903282⟩⟩, [
        ⟨⟨false,5994625617315⟩,⟨false,5996881890918⟩⟩,
        ⟨⟨true,503543991769⟩,⟨true,502934799712⟩⟩,
        ⟨⟨false,47086408736⟩,⟨false,47177690954⟩⟩, ⟨⟨true,4657275491⟩,⟨true,4644838690⟩⟩,
        ⟨⟨false,473102122⟩,⟨false,474733512⟩⟩, ⟨⟨true,49473002⟩,⟨true,49263158⟩⟩,
        ⟨⟨false,5213785⟩,⟨false,5240570⟩⟩, ⟨⟨true,562237⟩,⟨true,558720⟩⟩,
        ⟨⟨false,60417⟩,⟨false,61007⟩⟩, ⟨⟨true,6761⟩,⟨true,6523⟩⟩,
        ⟨⟨false,646⟩,⟨false,846⟩⟩, ⟨⟨true,201⟩,⟨true,6⟩⟩], [
        ⟨⟨false,6018256344853⟩,⟨false,6020501903282⟩⟩,
        ⟨⟨true,505876157365⟩,⟨true,505266054328⟩⟩,
        ⟨⟨false,47323877649⟩,⟨false,47415448816⟩⟩, ⟨⟨true,4682055135⟩,⟨true,4669567471⟩⟩,
        ⟨⟨false,475719480⟩,⟨false,477358526⟩⟩, ⟨⟨true,49754606⟩,⟨true,49543690⟩⟩,
        ⟨⟨false,5244161⟩,⟨false,5271080⟩⟩, ⟨⟨true,565567⟩,⟨true,562035⟩⟩,
        ⟨⟨false,60781⟩,⟨false,61374⟩⟩, ⟨⟨true,6802⟩,⟨true,6562⟩⟩,
        ⟨⟨false,650⟩,⟨false,851⟩⟩, ⟨⟨true,201⟩,⟨true,6⟩⟩, ⟨⟨true,61⟩,⟨false,133⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,6210739949701⟩,⟨false,6213028204373⟩⟩, [
        ⟨⟨false,6187087995715⟩,⟨false,6189387072096⟩⟩,
        ⟨⟨true,501218706074⟩,⟨true,500596290769⟩⟩,
        ⟨⟨false,47128587642⟩,⟨false,47220194789⟩⟩, ⟨⟨true,4656393736⟩,⟨true,4643946779⟩⟩,
        ⟨⟨false,473122020⟩,⟨false,474753774⟩⟩, ⟨⟨true,49472551⟩,⟨true,49262653⟩⟩,
        ⟨⟨false,5213777⟩,⟨false,5240610⟩⟩, ⟨⟨true,562254⟩,⟨true,558689⟩⟩,
        ⟨⟨false,60401⟩,⟨false,61039⟩⟩, ⟨⟨true,6778⟩,⟨true,6492⟩⟩,
        ⟨⟨false,630⟩,⟨false,878⟩⟩, ⟨⟨true,218⟩,⟨false,25⟩⟩], [
        ⟨⟨false,6210739949701⟩,⟨false,6213028204373⟩⟩,
        ⟨⟨true,503550426927⟩,⟨true,502927103184⟩⟩,
        ⟨⟨false,47366066592⟩,⟨false,47457962696⟩⟩, ⟨⟨true,4681173146⟩,⟨true,4668675320⟩⟩,
        ⟨⟨false,475739384⟩,⟨false,477378793⟩⟩, ⟨⟨true,49754154⟩,⟨true,49543185⟩⟩,
        ⟨⟨false,5244153⟩,⟨false,5271120⟩⟩, ⟨⟨true,565584⟩,⟨true,562004⟩⟩,
        ⟨⟨false,60765⟩,⟨false,61406⟩⟩, ⟨⟨true,6819⟩,⟨true,6531⟩⟩,
        ⟨⟨false,634⟩,⟨false,883⟩⟩, ⟨⟨true,218⟩,⟨false,25⟩⟩, ⟨⟨true,77⟩,⟨false,165⟩⟩,
        ⟨⟨true,145⟩,⟨false,95⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,6298887427612⟩,⟨false,6301204393652⟩⟩, [
        ⟨⟨false,6275153236059⟩,⟨false,6277481237401⟩⟩,
        ⟨⟨true,497495618883⟩,⟨true,496867155217⟩⟩,
        ⟨⟨false,47292523583⟩,⟨false,47384603939⟩⟩, ⟨⟨true,4648894154⟩,⟨true,4636417117⟩⟩,
        ⟨⟨false,473476975⟩,⟨false,475110747⟩⟩, ⟨⟨true,49455260⟩,⟨true,49245201⟩⟩,
        ⟨⟨false,5214620⟩,⟨false,5241507⟩⟩, ⟨⟨true,562234⟩,⟨true,558619⟩⟩,
        ⟨⟨false,60385⟩,⟨false,61071⟩⟩, ⟨⟨true,6794⟩,⟨true,6460⟩⟩,
        ⟨⟨false,614⟩,⟨false,910⟩⟩, ⟨⟨true,234⟩,⟨false,57⟩⟩], [
        ⟨⟨false,6298887427612⟩,⟨false,6301204393652⟩⟩,
        ⟨⟨true,499823577994⟩,⟨true,499194210419⟩⟩,
        ⟨⟨false,47530180666⟩,⟨false,47622549892⟩⟩, ⟨⟨true,4673664881⟩,⟨true,4661136958⟩⟩,
        ⟨⟨false,476094772⟩,⟨false,477736204⟩⟩, ⟨⟨true,49736842⟩,⟨true,49525709⟩⟩,
        ⟨⟨false,5244996⟩,⟨false,5272018⟩⟩, ⟨⟨true,565563⟩,⟨true,561934⟩⟩,
        ⟨⟨false,60749⟩,⟨false,61438⟩⟩, ⟨⟨true,6835⟩,⟨true,6499⟩⟩,
        ⟨⟨false,618⟩,⟨false,915⟩⟩, ⟨⟨true,234⟩,⟨false,57⟩⟩, ⟨⟨true,93⟩,⟨false,197⟩⟩,
        ⟨⟨true,161⟩,⟨false,127⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,6337936143293⟩,⟨false,6340269960051⟩⟩, [
        ⟨⟨false,6314097175668⟩,⟨false,6316442175849⟩⟩,
        ⟨⟨true,494663175605⟩,⟨true,494031828621⟩⟩,
        ⟨⟨false,47501435304⟩,⟨false,47593906218⟩⟩, ⟨⟨true,4633267074⟩,⟨true,4620749095⟩⟩,
        ⟨⟨false,474662053⟩,⟨false,476299766⟩⟩, ⟨⟨true,49364226⟩,⟨true,49153750⟩⟩,
        ⟨⟨false,5221682⟩,⟨false,5248648⟩⟩, ⟨⟨true,561698⟩,⟨true,558034⟩⟩,
        ⟨⟨false,60405⟩,⟨false,61139⟩⟩, ⟨⟨true,6810⟩,⟨true,6428⟩⟩,
        ⟨⟨false,598⟩,⟨false,942⟩⟩, ⟨⟨true,250⟩,⟨false,89⟩⟩], [
        ⟨⟨false,6337936143293⟩,⟨false,6340269960051⟩⟩,
        ⟨⟨true,496983297400⟩,⟨true,496351050760⟩⟩,
        ⟨⟨false,47739686740⟩,⟨false,47832446642⟩⟩, ⟨⟨true,4657992122⟩,⟨true,4645423229⟩⟩,
        ⟨⟨false,477283407⟩,⟨false,478928784⟩⟩, ⟨⟨true,49645525⟩,⟨true,49433976⟩⟩,
        ⟨⟨false,5252078⟩,⟨false,5279182⟩⟩, ⟨⟨true,565026⟩,⟨true,561347⟩⟩,
        ⟨⟨false,60769⟩,⟨false,61506⟩⟩, ⟨⟨true,6851⟩,⟨true,6467⟩⟩,
        ⟨⟨false,602⟩,⟨false,947⟩⟩, ⟨⟨true,250⟩,⟨false,89⟩⟩, ⟨⟨true,109⟩,⟨false,229⟩⟩,
        ⟨⟨true,177⟩,⟨false,159⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,6354669544766⟩,⟨false,6357012385075⟩⟩, [
        ⟨⟨false,6330740565648⟩,⟨false,6333094662174⟩⟩,
        ⟨⟨true,492941665166⟩,⟨true,492308728358⟩⟩,
        ⟨⟨false,47680757820⟩,⟨false,47773487121⟩⟩, ⟨⟨true,4614454675⟩,⟨true,4601898425⟩⟩,
        ⟨⟨false,476649749⟩,⟨false,478292602⟩⟩, ⟨⟨true,49152736⟩,⟨true,48941583⟩⟩,
        ⟨⟨false,5244322⟩,⟨false,5271412⟩⟩, ⟨⟨true,559279⟩,⟨true,555556⟩⟩,
        ⟨⟨false,60648⟩,⟨false,61432⟩⟩, ⟨⟨true,6806⟩,⟨true,6376⟩⟩,
        ⟨⟨false,582⟩,⟨false,974⟩⟩, ⟨⟨true,266⟩,⟨false,121⟩⟩], [
        ⟨⟨false,6354669544766⟩,⟨false,6357012385075⟩⟩,
        ⟨⟨true,495252343136⟩,⟨true,494618509738⟩⟩,
        ⟨⟨false,47920007040⟩,⟨false,48013025714⟩⟩, ⟨⟨true,4639073548⟩,⟨true,4626466291⟩⟩,
        ⟨⟨false,479282478⟩,⟨false,480933011⟩⟩, ⟨⟨true,49432809⟩,⟨true,49220578⟩⟩,
        ⟨⟨false,5274848⟩,⟨false,5302080⟩⟩, ⟨⟨true,562591⟩,⟨true,558855⟩⟩,
        ⟨⟨false,61016⟩,⟨false,61801⟩⟩, ⟨⟨true,6847⟩,⟨true,6415⟩⟩,
        ⟨⟨false,586⟩,⟨false,979⟩⟩, ⟨⟨true,266⟩,⟨false,121⟩⟩, ⟨⟨true,125⟩,⟨false,261⟩⟩,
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
        (hz : (⟨⟨false,137438953472⟩,⟨false,148011180662⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 2 bands d0 d1 θ :=
    enclose (p := 2) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,137438953472⟩,⟨false,148011180662⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA112) (ab := accB112)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z58B1
