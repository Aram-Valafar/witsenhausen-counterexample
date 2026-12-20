import Discharge.CalEarly.P2Z28D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z28B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P2Z28D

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

private def midA : Iv := ⟨⟨false,14655568433574⟩,⟨false,14657647637897⟩⟩
private def halfA : Iv := ⟨⟨false,3795867908397⟩,⟨false,3795915860962⟩⟩
private def midB : Iv := ⟨⟨false,22459552692771⟩,⟨false,22461747978469⟩⟩
private def halfB : Iv := ⟨⟨false,4008116350795⟩,⟨false,4008184479616⟩⟩
private def midDiff : Iv := ⟨⟨true,7804100340576⟩,⟨true,7803984259195⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3886753728900⟩,⟨true,3886694136602⟩⟩,
    ⟨⟨false,129397493813⟩,⟨false,129397923944⟩⟩, ⟨⟨false,817000301⟩,⟨false,817098358⟩⟩,
    ⟨⟨true,15734153⟩,⟨true,15733124⟩⟩, ⟨⟨true,772499⟩,⟨true,772429⟩⟩,
    ⟨⟨false,15017⟩,⟨false,15023⟩⟩, ⟨⟨false,812⟩,⟨false,816⟩⟩, ⟨⟨true,10⟩,⟨true,8⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3886692386197⟩,⟨false,3886755511792⟩⟩,
    ⟨⟨false,131946299266⟩,⟨false,131947295535⟩⟩, ⟨⟨false,1169707498⟩,⟨false,1169805349⟩⟩,
    ⟨⟨true,13625788⟩,⟨true,13625650⟩⟩, ⟨⟨true,1038265⟩,⟨true,1038164⟩⟩,
    ⟨⟨false,10974⟩,⟨false,10979⟩⟩, ⟨⟨false,1340⟩,⟨false,1344⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1151010308993⟩,⟨false,1151336069652⟩⟩, [
        ⟨⟨false,1144827045323⟩,⟨false,1145156453517⟩⟩,
        ⟨⟨true,118488201119⟩,⟨true,118383797941⟩⟩,
        ⟨⟨false,12319435484⟩,⟨false,12338169223⟩⟩, ⟨⟨true,1292744311⟩,⟨true,1289901393⟩⟩,
        ⟨⟨false,135860859⟩,⟨false,136259213⟩⟩, ⟨⟨true,14444512⟩,⟨true,14391164⟩⟩,
        ⟨⟨false,1532641⟩,⟨false,1539603⟩⟩, ⟨⟨true,164965⟩,⟨true,164047⟩⟩,
        ⟨⟨false,17631⟩,⟨false,17776⟩⟩, ⟨⟨true,1944⟩,⟨true,1883⟩⟩,
        ⟨⟨false,182⟩,⟨false,232⟩⟩, ⟨⟨true,48⟩,⟨false,2⟩⟩], [
        ⟨⟨false,1151010308993⟩,⟨false,1151336069652⟩⟩,
        ⟨⟨true,119135699589⟩,⟨true,119031233120⟩⟩,
        ⟨⟨false,12387629617⟩,⟨false,12406419804⟩⟩, ⟨⟨true,1299979605⟩,⟨true,1297125132⟩⟩,
        ⟨⟨false,136630203⟩,⟨false,137030421⟩⟩, ⟨⟨true,14527140⟩,⟨true,14473522⟩⟩,
        ⟨⟨false,1541499⟩,⟨false,1548501⟩⟩, ⟨⟨true,165925⟩,⟨true,165006⟩⟩,
        ⟨⟨false,17733⟩,⟨false,17881⟩⟩, ⟨⟨true,1956⟩,⟨true,1896⟩⟩,
        ⟨⟨false,184⟩,⟨false,233⟩⟩, ⟨⟨true,49⟩,⟨false,2⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1946159935440⟩,⟨false,1946660121574⟩⟩, [
        ⟨⟨false,1937734459719⟩,⟨false,1938240397665⟩⟩,
        ⟨⟨true,177729396252⟩,⟨true,177562700262⟩⟩,
        ⟨⟨false,16790743633⟩,⟨false,16818255552⟩⟩, ⟨⟨true,1635539874⟩,⟨true,1631687619⟩⟩,
        ⟨⟨false,162273270⟩,⟨false,162777882⟩⟩, ⟨⟨true,16516993⟩,⟨true,16452952⟩⟩,
        ⟨⟨false,1695073⟩,⟨false,1703103⟩⟩, ⟨⟨true,177989⟩,⟨true,176938⟩⟩,
        ⟨⟨false,18643⟩,⟨false,18841⟩⟩, ⟨⟨true,2053⟩,⟨true,1942⟩⟩,
        ⟨⟨false,168⟩,⟨false,266⟩⟩, ⟨⟨true,80⟩,⟨false,18⟩⟩], [
        ⟨⟨false,1946159935440⟩,⟨false,1946660121574⟩⟩,
        ⟨⟨true,178548304445⟩,⟨true,178381533712⟩⟩,
        ⟨⟨false,16872183337⟩,⟨false,16899766857⟩⟩, ⟨⟨true,1643811543⟩,⟨true,1639945356⟩⟩,
        ⟨⟨false,163124084⟩,⟨false,163630844⟩⟩, ⟨⟨true,16606124⟩,⟨true,16541784⟩⟩,
        ⟨⟨false,1704450⟩,⟨false,1712523⟩⟩, ⟨⟨true,178990⟩,⟨true,177940⟩⟩,
        ⟨⟨false,18748⟩,⟨false,18951⟩⟩, ⟨⟨true,2065⟩,⟨true,1956⟩⟩,
        ⟨⟨false,170⟩,⟨false,267⟩⟩, ⟨⟨true,81⟩,⟨false,18⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2479383800659⟩,⟨false,2479967323964⟩⟩, [
        ⟨⟨false,2470382738764⟩,⟨false,2470972919925⟩⟩,
        ⟨⟨true,202090298918⟩,⟨true,201886448018⟩⟩,
        ⟨⟨false,17938547851⟩,⟨false,17969590934⟩⟩, ⟨⟨true,1691559657⟩,⟨true,1687440206⟩⟩,
        ⟨⟨false,165049356⟩,⟨false,165572528⟩⟩, ⟨⟨true,16659388⟩,⟨true,16594085⟩⟩,
        ⟨⟨false,1702358⟩,⟨false,1710504⟩⟩, ⟨⟨true,178401⟩,⟨true,177297⟩⟩,
        ⟨⟨false,18643⟩,⟨false,18889⟩⟩, ⟨⟨true,2085⟩,⟨true,1926⟩⟩,
        ⟨⟨false,152⟩,⟨false,298⟩⟩, ⟨⟨true,112⟩,⟨false,34⟩⟩], [
        ⟨⟨false,2479383800659⟩,⟨false,2479967323964⟩⟩,
        ⟨⟨true,202937170956⟩,⟨true,202733239192⟩⟩,
        ⟨⟨false,18021379667⟩,⟨false,18052497328⟩⟩, ⟨⟨true,1699902403⟩,⟨true,1695768727⟩⟩,
        ⟨⟨false,165903833⟩,⟨false,166429174⟩⟩, ⟨⟨true,16748712⟩,⟨true,16683110⟩⟩,
        ⟨⟨false,1711745⟩,⟨false,1719932⟩⟩, ⟨⟨true,179402⟩,⟨true,178300⟩⟩,
        ⟨⟨false,18748⟩,⟨false,18999⟩⟩, ⟨⟨true,2097⟩,⟨true,1940⟩⟩,
        ⟨⟨false,154⟩,⟨false,299⟩⟩, ⟨⟨true,113⟩,⟨false,34⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2826489171694⟩,⟨false,2827105254695⟩⟩, [
        ⟨⟨false,2817428314903⟩,⟨false,2818051221906⟩⟩,
        ⟨⟨true,207840008629⟩,⟨true,207613716949⟩⟩,
        ⟨⟨false,18057485985⟩,⟨false,18089466553⟩⟩, ⟨⟨true,1694329358⟩,⟨true,1690176446⟩⟩,
        ⟨⟨false,165115955⟩,⟨false,165640314⟩⟩, ⟨⟨true,16661129⟩,⟨true,16595749⟩⟩,
        ⟨⟨false,1702381⟩,⟨false,1710575⟩⟩, ⟨⟨true,178433⟩,⟨true,177281⟩⟩,
        ⟨⟨false,18627⟩,⟨false,18921⟩⟩, ⟨⟨true,2117⟩,⟨true,1910⟩⟩,
        ⟨⟨false,136⟩,⟨false,330⟩⟩, ⟨⟨true,144⟩,⟨false,50⟩⟩], [
        ⟨⟨false,2826489171694⟩,⟨false,2827105254695⟩⟩,
        ⟨⟨true,208688258845⟩,⟨true,208461883324⟩⟩,
        ⟨⟨false,18140351283⟩,⟨false,18172406672⟩⟩, ⟨⟨true,1702672961⟩,⟨true,1698505810⟩⟩,
        ⟨⟨false,165970451⟩,⟨false,166496985⟩⟩, ⟨⟨true,16750453⟩,⟨true,16684774⟩⟩,
        ⟨⟨false,1711768⟩,⟨false,1720003⟩⟩, ⟨⟨true,179434⟩,⟨true,178284⟩⟩,
        ⟨⟨false,18732⟩,⟨false,19031⟩⟩, ⟨⟨true,2129⟩,⟨true,1924⟩⟩,
        ⟨⟨false,138⟩,⟨false,331⟩⟩, ⟨⟨true,145⟩,⟨false,50⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,3045815024611⟩,⟨false,3046452506167⟩⟩, [
        ⟨⟨false,3036728258362⟩,⟨false,3037372680884⟩⟩,
        ⟨⟨true,205036203459⟩,⟨true,204796009074⟩⟩,
        ⟨⟨false,18108986048⟩,⟨false,18141358168⟩⟩, ⟨⟨true,1693249187⟩,⟨true,1689083700⟩⟩,
        ⟨⟨false,165140283⟩,⟨false,165665087⟩⟩, ⟨⟨true,16660574⟩,⟨true,16595140⟩⟩,
        ⟨⟨false,1702375⟩,⟨false,1710618⟩⟩, ⟨⟨true,178449⟩,⟨true,177249⟩⟩,
        ⟨⟨false,18611⟩,⟨false,18953⟩⟩, ⟨⟨true,2133⟩,⟨true,1878⟩⟩,
        ⟨⟨false,120⟩,⟨false,362⟩⟩, ⟨⟨true,160⟩,⟨false,82⟩⟩], [
        ⟨⟨false,3045815024611⟩,⟨false,3046452506167⟩⟩,
        ⟨⟨true,205883908745⟩,⟨true,205643633786⟩⟩,
        ⟨⟨false,18191863590⟩,⟨false,18224310593⟩⟩, ⟨⟨true,1701592503⟩,⟨true,1697412773⟩⟩,
        ⟨⟨false,165994784⟩,⟨false,166521765⟩⟩, ⟨⟨true,16749898⟩,⟨true,16684164⟩⟩,
        ⟨⟨false,1711763⟩,⟨false,1720046⟩⟩, ⟨⟨true,179450⟩,⟨true,178252⟩⟩,
        ⟨⟨false,18716⟩,⟨false,19063⟩⟩, ⟨⟨true,2145⟩,⟨true,1892⟩⟩,
        ⟨⟨false,122⟩,⟨false,363⟩⟩, ⟨⟨true,161⟩,⟨false,82⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩,
        ⟨⟨true,144⟩,⟨false,96⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,3180336788318⟩,⟨false,3180998337512⟩⟩, [
        ⟨⟨false,3171124414064⟩,⟨false,3171793210598⟩⟩,
        ⟨⟨true,199348426509⟩,⟨true,199099360135⟩⟩,
        ⟨⟨false,18359423914⟩,⟨false,18392469216⟩⟩, ⟨⟨true,1681815133⟩,⟨true,1677603098⟩⟩,
        ⟨⟨false,165679323⟩,⟨false,166207267⟩⟩, ⟨⟨true,16634464⟩,⟨true,16568799⟩⟩,
        ⟨⟨false,1703650⟩,⟨false,1711949⟩⟩, ⟨⟨true,178407⟩,⟨true,177159⟩⟩,
        ⟨⟨false,18595⟩,⟨false,18985⟩⟩, ⟨⟨true,2149⟩,⟨true,1846⟩⟩,
        ⟨⟨false,104⟩,⟨false,394⟩⟩, ⟨⟨true,176⟩,⟨false,114⟩⟩], [
        ⟨⟨false,3180336788318⟩,⟨false,3180998337512⟩⟩,
        ⟨⟨true,200190395801⟩,⟨true,199941256973⟩⟩,
        ⟨⟨false,18442571998⟩,⟨false,18475692032⟩⟩, ⟨⟨true,1690145347⟩,⟨true,1685919032⟩⟩,
        ⟨⟨false,166534473⟩,⟨false,167064597⟩⟩, ⟨⟨true,16723753⟩,⟨true,16657789⟩⟩,
        ⟨⟨false,1713039⟩,⟨false,1721382⟩⟩, ⟨⟨true,179408⟩,⟨true,178162⟩⟩,
        ⟨⟨false,18700⟩,⟨false,19095⟩⟩, ⟨⟨true,2161⟩,⟨true,1860⟩⟩,
        ⟨⟨false,106⟩,⟨false,395⟩⟩, ⟨⟨true,177⟩,⟨false,114⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩,
        ⟨⟨true,160⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,3260428212648⟩,⟨false,3261110715369⟩⟩, [
        ⟨⟨false,3251005052608⟩,⟨false,3251695099292⟩⟩,
        ⟨⟨true,193594261462⟩,⟨true,193339410625⟩⟩,
        ⟨⟨false,18779738770⟩,⟨false,18813533523⟩⟩, ⟨⟨true,1650688557⟩,⟨true,1646399855⟩⟩,
        ⟨⟨false,168014835⟩,⟨false,168550565⟩⟩, ⟨⟨true,16457037⟩,⟨true,16390569⟩⟩,
        ⟨⟨false,1717274⟩,⟨false,1725680⟩⟩, ⟨⟨true,177371⟩,⟨true,176070⟩⟩,
        ⟨⟨false,18655⟩,⟨false,19093⟩⟩, ⟨⟨true,2164⟩,⟨true,1813⟩⟩, ⟨⟨false,88⟩,⟨false,426⟩⟩,
        ⟨⟨true,192⟩,⟨false,146⟩⟩], [
        ⟨⟨false,3260428212648⟩,⟨false,3261110715369⟩⟩,
        ⟨⟨true,194420621727⟩,⟨true,194165707100⟩⟩,
        ⟨⟨false,18864058266⟩,⟨false,18897927750⟩⟩, ⟨⟨true,1658929760⟩,⟨true,1654626707⟩⟩,
        ⟨⟨false,168876823⟩,⟨false,169414752⟩⟩, ⟨⟨true,16545797⟩,⟨true,16479029⟩⟩,
        ⟨⟨false,1726703⟩,⟨false,1735155⟩⟩, ⟨⟨true,178369⟩,⟨true,177068⟩⟩,
        ⟨⟨false,18760⟩,⟨false,19203⟩⟩, ⟨⟨true,2176⟩,⟨true,1827⟩⟩, ⟨⟨false,90⟩,⟨false,427⟩⟩,
        ⟨⟨true,193⟩,⟨false,146⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩, ⟨⟨true,176⟩,⟨false,160⟩⟩,
        ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,3306716399687⟩,⟨false,3307414903779⟩⟩, [
        ⟨⟨false,3297051479296⟩,⟨false,3297757739523⟩⟩,
        ⟨⟨true,188901227540⟩,⟨true,188642564620⟩⟩,
        ⟨⟨false,19261411003⟩,⟨false,19295879532⟩⟩, ⟨⟨true,1600901588⟩,⟨true,1596516856⟩⟩,
        ⟨⟨false,173196882⟩,⟨false,173745191⟩⟩, ⟨⟨true,15914037⟩,⟨true,15845883⟩⟩,
        ⟨⟨false,1774538⟩,⟨false,1783185⟩⟩, ⟨⟨true,171314⟩,⟨true,169940⟩⟩,
        ⟨⟨false,19279⟩,⟨false,19769⟩⟩, ⟨⟨true,2117⟩,⟨true,1718⟩⟩, ⟨⟨false,73⟩,⟨false,459⟩⟩,
        ⟨⟨true,208⟩,⟨false,178⟩⟩], [
        ⟨⟨false,3306716399687⟩,⟨false,3307414903779⟩⟩,
        ⟨⟨true,189702599231⟩,⟨true,189443878492⟩⟩,
        ⟨⟨false,19348331532⟩,⟨false,19382875432⟩⟩, ⟨⟨true,1608870200⟩,⟨true,1604470933⟩⟩,
        ⟨⟨false,174087624⟩,⟨false,174638171⟩⟩, ⟨⟨true,15999745⟩,⟨true,15931285⟩⟩,
        ⟨⟨false,1784292⟩,⟨false,1792986⟩⟩, ⟨⟨true,172277⟩,⟨true,170904⟩⟩,
        ⟨⟨false,19389⟩,⟨false,19884⟩⟩, ⟨⟨true,2129⟩,⟨true,1732⟩⟩, ⟨⟨false,75⟩,⟨false,460⟩⟩,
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
    ⟨true, ⟨⟨false,3083839594180⟩,⟨false,3085146657162⟩⟩, [
        ⟨⟨false,3066483411226⟩,⟨false,3067797542556⟩⟩,
        ⟨⟨true,324975429915⟩,⟨true,324619819108⟩⟩,
        ⟨⟨false,34573946597⟩,⟨false,34636404862⟩⟩, ⟨⟨true,3713475345⟩,⟨true,3703986250⟩⟩,
        ⟨⟨false,399052816⟩,⟨false,400394362⟩⟩, ⟨⟨true,43404989⟩,⟨true,43223131⟩⟩,
        ⟨⟨false,4705475⟩,⟨false,4729494⟩⟩, ⟨⟨true,517841⟩,⟨true,514701⟩⟩,
        ⟨⟨false,56538⟩,⟨false,56970⟩⟩, ⟨⟨true,6310⟩,⟨true,6222⟩⟩,
        ⟨⟨false,666⟩,⟨false,721⟩⟩, ⟨⟨true,102⟩,⟨true,54⟩⟩], [
        ⟨⟨false,3083839594180⟩,⟨false,3085146657162⟩⟩,
        ⟨⟨true,326835543583⟩,⟨true,326479284552⟩⟩,
        ⟨⟨false,34774284259⟩,⟨false,34836972227⟩⟩, ⟨⟨true,3735218574⟩,⟨true,3725686368⟩⟩,
        ⟨⟨false,401415273⟩,⟨false,402763601⟩⟩, ⟨⟨true,43664399⟩,⟨true,43481561⟩⟩,
        ⟨⟨false,4733872⟩,⟨false,4758025⟩⟩, ⟨⟨true,520993⟩,⟨true,517834⟩⟩,
        ⟨⟨false,56888⟩,⟨false,57319⟩⟩, ⟨⟨true,6349⟩,⟨true,6261⟩⟩,
        ⟨⟨false,672⟩,⟨false,726⟩⟩, ⟨⟨true,102⟩,⟨true,54⟩⟩, ⟨⟨true,13⟩,⟨false,37⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,4704716430831⟩,⟨false,4706595381883⟩⟩, [
        ⟨⟨false,4682527854516⟩,⟨false,4684417439540⟩⟩,
        ⟨⟨true,449188451148⟩,⟨true,448673722805⟩⟩,
        ⟨⟨false,44209087057⟩,⟨false,44293593363⟩⟩, ⟨⟨true,4472675612⟩,⟨true,4460634781⟩⟩,
        ⟨⟨false,459084716⟩,⟨false,460698546⟩⟩, ⟨⟨true,48240817⟩,⟨true,48031143⟩⟩,
        ⟨⟨false,5093868⟩,⟨false,5120679⟩⟩, ⟨⟨true,549751⟩,⟨true,546305⟩⟩,
        ⟨⟨false,59113⟩,⟨false,59606⟩⟩, ⟨⟨true,6550⟩,⟨true,6412⟩⟩,
        ⟨⟨false,662⟩,⟨false,766⟩⟩, ⟨⟨true,134⟩,⟨true,38⟩⟩], [
        ⟨⟨false,4704716430831⟩,⟨false,4706595381883⟩⟩,
        ⟨⟨true,451428197343⟩,⟨true,450912686378⟩⟩,
        ⟨⟨false,44439534633⟩,⟨false,44524316342⟩⟩, ⟨⟨true,4496837092⟩,⟨true,4484746508⟩⟩,
        ⟨⟨false,461641997⟩,⟨false,463263400⟩⟩, ⟨⟨true,48516171⟩,⟨true,48305437⟩⟩,
        ⟨⟨false,5123566⟩,⟨false,5150518⟩⟩, ⟨⟨true,553010⟩,⟨true,549547⟩⟩,
        ⟨⟨false,59471⟩,⟨false,59965⟩⟩, ⟨⟨true,6590⟩,⟨true,6451⟩⟩,
        ⟨⟨false,668⟩,⟨false,771⟩⟩, ⟨⟨true,134⟩,⟨true,38⟩⟩, ⟨⟨true,29⟩,⟨false,69⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,5528890154300⟩,⟨false,5531001971661⟩⟩, [
        ⟨⟨false,5505745116059⟩,⟨false,5507868834481⟩⟩,
        ⟨⟨true,488272686567⟩,⟨true,487687803092⟩⟩,
        ⟨⟨false,46116186505⟩,⟨false,46207337388⟩⟩, ⟨⟨true,4568957864⟩,⟨true,4556406122⟩⟩,
        ⟨⟨false,464005731⟩,⟨false,465655770⟩⟩, ⟨⟨true,48501052⟩,⟨true,48288883⟩⟩,
        ⟨⟨false,5107570⟩,⟨false,5134578⟩⟩, ⟨⟨true,550524⟩,⟨true,547021⟩⟩,
        ⟨⟨false,59133⟩,⟨false,59674⟩⟩, ⟨⟨true,6582⟩,⟨true,6396⟩⟩,
        ⟨⟨false,646⟩,⟨false,798⟩⟩, ⟨⟨true,166⟩,⟨true,22⟩⟩], [
        ⟨⟨false,5528890154300⟩,⟨false,5531001971661⟩⟩,
        ⟨⟨true,490560492432⟩,⟨true,489974798419⟩⟩,
        ⟨⟨false,46349102126⟩,⟨false,46440534879⟩⟩, ⟨⟨true,4593249239⟩,⟨true,4580647127⟩⟩,
        ⟨⟨false,466569891⟩,⟨false,468227558⟩⟩, ⟨⟨true,48776780⟩,⟨true,48563550⟩⟩,
        ⟨⟨false,5137286⟩,⟨false,5164437⟩⟩, ⟨⟨true,553784⟩,⟨true,550266⟩⟩,
        ⟨⟨false,59491⟩,⟨false,60033⟩⟩, ⟨⟨true,6622⟩,⟨true,6435⟩⟩,
        ⟨⟨false,652⟩,⟨false,803⟩⟩, ⟨⟨true,166⟩,⟨true,22⟩⟩, ⟨⟨true,45⟩,⟨false,101⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,5934303403926⟩,⟨false,5936501573889⟩⟩, [
        ⟨⟨false,5911079542062⟩,⟨false,5913289805102⟩⟩,
        ⟨⟨true,495497686762⟩,⟨true,494881941653⟩⟩,
        ⟨⟨false,46272954048⟩,⟨false,46365432697⟩⟩, ⟨⟨true,4572757897⟩,⟨true,4560157073⟩⟩,
        ⟨⟨false,464100283⟩,⟨false,465752101⟩⟩, ⟨⟨true,48503600⟩,⟨true,48291332⟩⟩,
        ⟨⟨false,5107617⟩,⟨false,5134673⟩⟩, ⟨⟨true,550556⟩,⟨true,547005⟩⟩,
        ⟨⟨false,59117⟩,⟨false,59706⟩⟩, ⟨⟨true,6614⟩,⟨true,6380⟩⟩,
        ⟨⟨false,630⟩,⟨false,830⟩⟩, ⟨⟨true,198⟩,⟨true,6⟩⟩], [
        ⟨⟨false,5934303403926⟩,⟨false,5936501573889⟩⟩,
        ⟨⟨true,497787383184⟩,⟨true,497170822515⟩⟩,
        ⟨⟨false,46505917207⟩,⟨false,46598678109⟩⟩, ⟨⟨true,4597050527⟩,⟨true,4584399318⟩⟩,
        ⟨⟨false,466664476⟩,⟨false,468323925⟩⟩, ⟨⟨true,48779328⟩,⟨true,48566000⟩⟩,
        ⟨⟨false,5137333⟩,⟨false,5164532⟩⟩, ⟨⟨true,553816⟩,⟨true,550250⟩⟩,
        ⟨⟨false,59475⟩,⟨false,60065⟩⟩, ⟨⟨true,6654⟩,⟨true,6419⟩⟩,
        ⟨⟨false,636⟩,⟨false,835⟩⟩, ⟨⟨true,198⟩,⟨true,6⟩⟩, ⟨⟨true,61⟩,⟨false,133⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,6127220697625⟩,⟨false,6129461154493⟩⟩, [
        ⟨⟨false,6103975534720⟩,⟨false,6106228198199⟩⟩,
        ⟨⟨true,493165190124⟩,⟨true,492535648442⟩⟩,
        ⟨⟨false,46315267856⟩,⟨false,46408085983⟩⟩, ⟨⟨true,4571873392⟩,⟨true,4559261994⟩⟩,
        ⟨⟨false,464120241⟩,⟨false,465772433⟩⟩, ⟨⟨true,48503148⟩,⟨true,48290825⟩⟩,
        ⟨⟨false,5107609⟩,⟨false,5134713⟩⟩, ⟨⟨true,550573⟩,⟨true,546974⟩⟩,
        ⟨⟨false,59101⟩,⟨false,59738⟩⟩, ⟨⟨true,6631⟩,⟨true,6349⟩⟩,
        ⟨⟨false,614⟩,⟨false,862⟩⟩, ⟨⟨true,215⟩,⟨false,25⟩⟩], [
        ⟨⟨false,6127220697625⟩,⟨false,6129461154493⟩⟩,
        ⟨⟨true,495454440284⟩,⟨true,494824085659⟩⟩,
        ⟨⟨false,46548241088⟩,⟨false,46641341469⟩⟩, ⟨⟨true,4596165785⟩,⟨true,4583503998⟩⟩,
        ⟨⟨false,466684439⟩,⟨false,468344262⟩⟩, ⟨⟨true,48778876⟩,⟨true,48565493⟩⟩,
        ⟨⟨false,5137325⟩,⟨false,5164572⟩⟩, ⟨⟨true,553833⟩,⟨true,550219⟩⟩,
        ⟨⟨false,59459⟩,⟨false,60097⟩⟩, ⟨⟨true,6671⟩,⟨true,6388⟩⟩,
        ⟨⟨false,620⟩,⟨false,867⟩⟩, ⟨⟨true,215⟩,⟨false,25⟩⟩, ⟨⟨true,77⟩,⟨false,165⟩⟩,
        ⟨⟨true,145⟩,⟨false,95⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,6216024921044⟩,⟨false,6218294049939⟩⟩, [
        ⟨⟨false,6192696915025⟩,⟨false,6194978476414⟩⟩,
        ⟨⟨true,489414743666⟩,⟨true,488778851436⟩⟩,
        ⟨⟨false,46480389538⟩,⟨false,46573705745⟩⟩, ⟨⟨true,4564320658⟩,⟨true,4551677518⟩⟩,
        ⟨⟨false,464477647⟩,⟨false,466131961⟩⟩, ⟨⟨true,48485742⟩,⟨true,48273251⟩⟩,
        ⟨⟨false,5108458⟩,⟨false,5135615⟩⟩, ⟨⟨true,550551⟩,⟨true,546904⟩⟩,
        ⟨⟨false,59085⟩,⟨false,59770⟩⟩, ⟨⟨true,6647⟩,⟨true,6317⟩⟩,
        ⟨⟨false,598⟩,⟨false,894⟩⟩, ⟨⟨true,231⟩,⟨false,57⟩⟩], [
        ⟨⟨false,6216024921044⟩,⟨false,6218294049939⟩⟩,
        ⟨⟨true,491700204937⟩,⟨true,491063504578⟩⟩,
        ⟨⟨false,46713542162⟩,⟨false,46807140526⟩⟩, ⟨⟨true,4588604307⟩,⟨true,4575910765⟩⟩,
        ⟨⟨false,467042284⟩,⟨false,468704228⟩⟩, ⟨⟨true,48761447⟩,⟨true,48547898⟩⟩,
        ⟨⟨false,5138175⟩,⟨false,5165475⟩⟩, ⟨⟨true,553811⟩,⟨true,550149⟩⟩,
        ⟨⟨false,59443⟩,⟨false,60129⟩⟩, ⟨⟨true,6687⟩,⟨true,6356⟩⟩,
        ⟨⟨false,604⟩,⟨false,899⟩⟩, ⟨⟨true,231⟩,⟨false,57⟩⟩, ⟨⟨true,93⟩,⟨false,197⟩⟩,
        ⟨⟨true,161⟩,⟨false,127⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,6255571231361⟩,⟨false,6257857303695⟩⟩, [
        ⟨⟨false,6232137164294⟩,⟨false,6234435827418⟩⟩,
        ⟨⟨true,486546995454⟩,⟨true,485908068836⟩⟩,
        ⟨⟨false,46691846835⟩,⟨false,46785575050⟩⟩, ⟨⟨true,4548507593⟩,⟨true,4535821197⟩⟩,
        ⟨⟨false,465676485⟩,⟨false,467334969⟩⟩, ⟨⟨true,48393677⟩,⟨true,48180747⟩⟩,
        ⟨⟨false,5115597⟩,⟨false,5142837⟩⟩, ⟨⟨true,550012⟩,⟨true,546314⟩⟩,
        ⟨⟨false,59105⟩,⟨false,59838⟩⟩, ⟨⟨true,6663⟩,⟨true,6285⟩⟩,
        ⟨⟨false,582⟩,⟨false,926⟩⟩, ⟨⟨true,247⟩,⟨false,89⟩⟩], [
        ⟨⟨false,6255571231361⟩,⟨false,6257857303695⟩⟩,
        ⟨⟨true,488824525522⟩,⟨true,488184795402⟩⟩,
        ⟨⟨false,46925600762⟩,⟨false,47019611249⟩⟩, ⟨⟨true,4572745045⟩,⟨true,4560008210⟩⟩,
        ⟨⟨false,468244713⟩,⟨false,469910837⟩⟩, ⟨⟨true,48669100⟩,⟨true,48455110⟩⟩,
        ⟨⟨false,5145336⟩,⟨false,5172718⟩⟩, ⟨⟨true,553271⟩,⟨true,549558⟩⟩,
        ⟨⟨false,59463⟩,⟨false,60197⟩⟩, ⟨⟨true,6703⟩,⟨true,6324⟩⟩,
        ⟨⟨false,588⟩,⟨false,931⟩⟩, ⟨⟨true,247⟩,⟨false,89⟩⟩, ⟨⟨true,109⟩,⟨false,229⟩⟩,
        ⟨⟨true,177⟩,⟨false,159⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,6272608034524⟩,⟨false,6274903237449⟩⟩, [
        ⟨⟨false,6249082384396⟩,⟨false,6251390257390⟩⟩,
        ⟨⟨true,484794894214⟩,⟨true,484154303487⟩⟩,
        ⟨⟨false,46874290220⟩,⟨false,46968291707⟩⟩, ⟨⟨true,4529374656⟩,⟨true,4516647745⟩⟩,
        ⟨⟨false,467697315⟩,⟨false,469361249⟩⟩, ⟨⟨true,48178741⟩,⟨true,47965091⟩⟩,
        ⟨⟨false,5138598⟩,⟨false,5165967⟩⟩, ⟨⟨true,547554⟩,⟨true,543798⟩⟩,
        ⟨⟨false,59352⟩,⟨false,60133⟩⟩, ⟨⟨true,6659⟩,⟨true,6233⟩⟩,
        ⟨⟨false,566⟩,⟨false,958⟩⟩, ⟨⟨true,263⟩,⟨false,121⟩⟩], [
        ⟨⟨false,6272608034524⟩,⟨false,6274903237449⟩⟩,
        ⟨⟨true,487062819031⟩,⟨true,486421428191⟩⟩,
        ⟨⟨false,47109058622⟩,⟨false,47203342760⟩⟩, ⟨⟨true,4553504195⟩,⟨true,4540726750⟩⟩,
        ⟨⟨false,470277104⟩,⟨false,471948691⟩⟩, ⟨⟨true,48452917⟩,⟨true,48238205⟩⟩,
        ⟨⟨false,5168471⟩,⟨false,5195983⟩⟩, ⟨⟨true,550799⟩,⟨true,547025⟩⟩,
        ⟨⟨false,59710⟩,⟨false,60493⟩⟩, ⟨⟨true,6699⟩,⟨true,6272⟩⟩,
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
        (hz : (⟨⟨true,496894677937⟩,⟨true,486322450747⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 2 bands d0 d1 θ :=
    enclose (p := 2) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,496894677937⟩,⟨true,486322450747⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA112) (ab := accB112)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z28B1
