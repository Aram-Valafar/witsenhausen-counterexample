import Discharge.CalEarly.P2Z28D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z28B0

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

private def midA : Iv := ⟨⟨false,14653491635400⟩,⟨false,14655570865595⟩⟩
private def halfA : Iv := ⟨⟨false,3795820527687⟩,⟨false,3795868486401⟩⟩
private def midB : Iv := ⟨⟨false,22457360833826⟩,⟨false,22459556156372⟩⟩
private def halfB : Iv := ⟨⟨false,4008048670734⟩,⟨false,4008116804381⟩⟩
private def midDiff : Iv := ⟨⟨true,7803985290780⟩,⟨true,7803869198424⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3886694137740⟩,⟨true,3886634518122⟩⟩,
    ⟨⟨false,129397076826⟩,⟨false,129397507098⟩⟩, ⟨⟨false,816902251⟩,⟨false,817000311⟩⟩,
    ⟨⟨true,15735175⟩,⟨true,15734145⟩⟩, ⟨⟨true,772435⟩,⟨true,772366⟩⟩,
    ⟨⟨false,15019⟩,⟨false,15025⟩⟩, ⟨⟨false,812⟩,⟨false,815⟩⟩, ⟨⟨true,10⟩,⟨true,8⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3886632762547⟩,⟨false,3886695925799⟩⟩,
    ⟨⟨false,131945317355⟩,⟨false,131946313778⟩⟩, ⟨⟨false,1169609877⟩,⟨false,1169707732⟩⟩,
    ⟨⟨true,13625919⟩,⟨true,13625780⟩⟩, ⟨⟨true,1038172⟩,⟨true,1038072⟩⟩,
    ⟨⟨false,10975⟩,⟨false,10979⟩⟩, ⟨⟨false,1340⟩,⟨false,1344⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1150727483870⟩,⟨false,1151053145403⟩⟩, [
        ⟨⟨false,1144552208521⟩,⟨false,1144881518747⟩⟩,
        ⟨⟨true,118397196734⟩,⟨true,118292811473⟩⟩,
        ⟨⟨false,12303541839⟩,⟨false,12322265068⟩⟩, ⟨⟨true,1290413032⟩,⟨true,1287573014⟩⟩,
        ⟨⟨false,135546497⟩,⟨false,135944254⟩⟩, ⟨⟨true,14403870⟩,⟨true,14350626⟩⟩,
        ⟨⟨false,1527562⟩,⟨false,1534509⟩⟩, ⟨⟨true,164335⟩,⟨true,163424⟩⟩,
        ⟨⟨false,17556⟩,⟨false,17699⟩⟩, ⟨⟨true,1934⟩,⟨true,1875⟩⟩,
        ⟨⟨false,180⟩,⟨false,232⟩⟩, ⟨⟨true,48⟩,⟨false,2⟩⟩], [
        ⟨⟨false,1150727483870⟩,⟨false,1151053145403⟩⟩,
        ⟨⟨true,119043525042⟩,⟨true,118939076806⟩⟩,
        ⟨⟨false,12371578059⟩,⟨false,12390357627⟩⟩, ⟨⟨true,1297627939⟩,⟨true,1294776390⟩⟩,
        ⟨⟨false,136313293⟩,⟨false,136712903⟩⟩, ⟨⟨true,14486183⟩,⟨true,14432670⟩⟩,
        ⟨⟨false,1536378⟩,⟨false,1543367⟩⟩, ⟨⟨true,165292⟩,⟨true,164376⟩⟩,
        ⟨⟨false,17659⟩,⟨false,17801⟩⟩, ⟨⟨true,1944⟩,⟨true,1887⟩⟩,
        ⟨⟨false,182⟩,⟨false,233⟩⟩, ⟨⟨true,49⟩,⟨false,2⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1945736206745⟩,⟨false,1946236248600⟩⟩, [
        ⟨⟨false,1937322349537⟩,⟨false,1937828144215⟩⟩,
        ⟨⟨true,177584827529⟩,⟨true,177418152262⟩⟩,
        ⟨⟨false,16767612433⟩,⟨false,16795108216⟩⟩, ⟨⟨true,1632415864⟩,⟨true,1628567808⟩⟩,
        ⟨⟨false,161879732⟩,⟨false,162383536⟩⟩, ⟨⟨true,16468759⟩,⟨true,16404853⟩⟩,
        ⟨⟨false,1689289⟩,⟨false,1697305⟩⟩, ⟨⟨true,177292⟩,⟨true,176252⟩⟩,
        ⟨⟨false,18562⟩,⟨false,18759⟩⟩, ⟨⟨true,2043⟩,⟨true,1933⟩⟩,
        ⟨⟨false,166⟩,⟨false,266⟩⟩, ⟨⟨true,80⟩,⟨false,18⟩⟩], [
        ⟨⟨false,1945736206745⟩,⟨false,1946236248600⟩⟩,
        ⟨⟨true,178402168539⟩,⟨true,178235418915⟩⟩,
        ⟨⟨false,16848854514⟩,⟨false,16876421756⟩⟩, ⟨⟨true,1640663345⟩,⟨true,1636801396⟩⟩,
        ⟨⟨false,162727647⟩,⟨false,163233586⟩⟩, ⟨⟨true,16557547⟩,⟨true,16493337⟩⟩,
        ⟨⟨false,1698621⟩,⟨false,1706680⟩⟩, ⟨⟨true,178292⟩,⟨true,177244⟩⟩,
        ⟨⟨false,18668⟩,⟨false,18864⟩⟩, ⟨⟨true,2053⟩,⟨true,1946⟩⟩,
        ⟨⟨false,168⟩,⟨false,267⟩⟩, ⟨⟨true,81⟩,⟨false,18⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2478902513885⟩,⟨false,2479485873506⟩⟩, [
        ⟨⟨false,2469914460684⟩,⟨false,2470504478587⟩⟩,
        ⟨⟨true,201914093413⟩,⟨true,201710259714⟩⟩,
        ⟨⟨false,17912641668⟩,⟨false,17943665301⟩⟩, ⟨⟨true,1688241499⟩,⟨true,1684126768⟩⟩,
        ⟨⟨false,164643375⟩,⟨false,165165682⟩⟩, ⟨⟨true,16610376⟩,⟨true,16545214⟩⟩,
        ⟨⟨false,1696526⟩,⟨false,1704659⟩⟩, ⟨⟨true,177699⟩,⟨true,176610⟩⟩,
        ⟨⟨false,18562⟩,⟨false,18807⟩⟩, ⟨⟨true,2075⟩,⟨true,1917⟩⟩,
        ⟨⟨false,150⟩,⟨false,298⟩⟩, ⟨⟨true,112⟩,⟨false,34⟩⟩], [
        ⟨⟨false,2478902513885⟩,⟨false,2479485873506⟩⟩,
        ⟨⟨true,202759301209⟩,⟨true,202555387062⟩⟩,
        ⟨⟨false,17995269614⟩,⟨false,18026367685⟩⟩, ⟨⟨true,1696559671⟩,⟨true,1692430753⟩⟩,
        ⟨⟨false,165494928⟩,⟨false,166019394⟩⟩, ⟨⟨true,16699357⟩,⟨true,16633890⟩⟩,
        ⟨⟨false,1705869⟩,⟨false,1714043⟩⟩, ⟨⟨true,178700⟩,⟨true,177602⟩⟩,
        ⟨⟨false,18668⟩,⟨false,18912⟩⟩, ⟨⟨true,2085⟩,⟨true,1930⟩⟩,
        ⟨⟨false,152⟩,⟨false,299⟩⟩, ⟨⟨true,113⟩,⟨false,34⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2825994716360⟩,⟨false,2826610627145⟩⟩, [
        ⟨⟨false,2816947183216⟩,⟨false,2817569917743⟩⟩,
        ⟨⟨true,207644674876⟩,⟨true,207418394989⟩⟩,
        ⟨⟨false,18030951846⟩,⟨false,18062910749⟩⟩, ⟨⟨true,1690991553⟩,⟨true,1686843506⟩⟩,
        ⟨⟨false,164709374⟩,⟨false,165232866⟩⟩, ⟨⟨true,16612099⟩,⟨true,16546860⟩⟩,
        ⟨⟨false,1696549⟩,⟨false,1704730⟩⟩, ⟨⟨true,177731⟩,⟨true,176594⟩⟩,
        ⟨⟨false,18546⟩,⟨false,18839⟩⟩, ⟨⟨true,2107⟩,⟨true,1901⟩⟩,
        ⟨⟨false,134⟩,⟨false,330⟩⟩, ⟨⟨true,144⟩,⟨false,50⟩⟩], [
        ⟨⟨false,2825994716360⟩,⟨false,2826610627145⟩⟩,
        ⟨⟨true,208491251053⟩,⟨true,208264887752⟩⟩,
        ⟨⟨false,18113612974⟩,⟨false,18145646553⟩⟩, ⟨⟨true,1699310571⟩,⟨true,1695148327⟩⟩,
        ⟨⟨false,165560948⟩,⟨false,166086598⟩⟩, ⟨⟨true,16701080⟩,⟨true,16635536⟩⟩,
        ⟨⟨false,1705892⟩,⟨false,1714114⟩⟩, ⟨⟨true,178732⟩,⟨true,177586⟩⟩,
        ⟨⟨false,18652⟩,⟨false,18944⟩⟩, ⟨⟨true,2117⟩,⟨true,1914⟩⟩,
        ⟨⟨false,136⟩,⟨false,331⟩⟩, ⟨⟨true,145⟩,⟨false,50⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,3045327765820⟩,⟨false,3045965071079⟩⟩, [
        ⟨⟨false,3036254168686⟩,⟨false,3036898415469⟩⟩,
        ⟨⟨true,204828846511⟩,⟨true,204588658604⟩⟩,
        ⟨⟨false,18082759460⟩,⟨false,18115111194⟩⟩, ⟨⟨true,1689902923⟩,⟨true,1685742233⟩⟩,
        ⟨⟨false,164733940⟩,⟨false,165257879⟩⟩, ⟨⟨true,16611538⟩,⟨true,16546243⟩⟩,
        ⟨⟨false,1696544⟩,⟨false,1704773⟩⟩, ⟨⟨true,177747⟩,⟨true,176562⟩⟩,
        ⟨⟨false,18530⟩,⟨false,18871⟩⟩, ⟨⟨true,2123⟩,⟨true,1869⟩⟩,
        ⟨⟨false,118⟩,⟨false,362⟩⟩, ⟨⟨true,160⟩,⟨false,82⟩⟩], [
        ⟨⟨false,3045327765820⟩,⟨false,3045965071079⟩⟩,
        ⟨⟨true,205674873502⟩,⟨true,205434605462⟩⟩,
        ⟨⟨false,18165432951⟩,⟨false,18197859423⟩⟩, ⟨⟨true,1698221645⟩,⟨true,1694046758⟩⟩,
        ⟨⟨false,165585522⟩,⟨false,166111617⟩⟩, ⟨⟨true,16700518⟩,⟨true,16634919⟩⟩,
        ⟨⟨false,1705887⟩,⟨false,1714157⟩⟩, ⟨⟨true,178748⟩,⟨true,177554⟩⟩,
        ⟨⟨false,18636⟩,⟨false,18976⟩⟩, ⟨⟨true,2133⟩,⟨true,1882⟩⟩,
        ⟨⟨false,120⟩,⟨false,363⟩⟩, ⟨⟨true,161⟩,⟨false,82⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩,
        ⟨⟨true,144⟩,⟨false,96⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,3179863561268⟩,⟨false,3180524933511⟩⟩, [
        ⟨⟨false,3170664033389⟩,⟨false,3171332654112⟩⟩,
        ⟨⟨true,199133190924⟩,⟨true,198884126564⟩⟩,
        ⟨⟨false,18333840957⟩,⟨false,18366867133⟩⟩, ⟨⟨true,1678426860⟩,⟨true,1674219495⟩⟩,
        ⟨⟨false,165275521⟩,⟨false,165802612⟩⟩, ⟨⟨true,16585279⟩,⟨true,16519754⟩⟩,
        ⟨⟨false,1697827⟩,⟨false,1706111⟩⟩, ⟨⟨true,177705⟩,⟨true,176472⟩⟩,
        ⟨⟨false,18514⟩,⟨false,18903⟩⟩, ⟨⟨true,2139⟩,⟨true,1837⟩⟩,
        ⟨⟨false,102⟩,⟨false,394⟩⟩, ⟨⟨true,176⟩,⟨false,114⟩⟩], [
        ⟨⟨false,3179863561268⟩,⟨false,3180524933511⟩⟩,
        ⟨⟨true,199973460860⟩,⟨true,199724324498⟩⟩,
        ⟨⟨false,18416786266⟩,⟨false,18449887032⟩⟩, ⟨⟨true,1686732405⟩,⟨true,1682510805⟩⟩,
        ⟨⟨false,166127760⟩,⟨false,166657008⟩⟩, ⟨⟨true,16674227⟩,⟨true,16608393⟩⟩,
        ⟨⟨false,1707175⟩,⟨false,1715497⟩⟩, ⟨⟨true,178706⟩,⟨true,177464⟩⟩,
        ⟨⟨false,18620⟩,⟨false,19008⟩⟩, ⟨⟨true,2149⟩,⟨true,1850⟩⟩,
        ⟨⟨false,104⟩,⟨false,395⟩⟩, ⟨⟨true,177⟩,⟨false,114⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩,
        ⟨⟨true,160⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,3259969125759⟩,⟨false,3260651453220⟩⟩, [
        ⟨⟨false,3250558462658⟩,⟨false,3251248335615⟩⟩,
        ⟨⟨true,193373705051⟩,⟨true,193118852757⟩⟩,
        ⟨⟨false,18754851980⟩,⟨false,18788628645⟩⟩, ⟨⟨true,1647226566⟩,⟨true,1642942367⟩⟩,
        ⟨⟨false,167618186⟩,⟨false,168153086⟩⟩, ⟨⟨true,16407190⟩,⟨true,16340860⟩⟩,
        ⟨⟨false,1711509⟩,⟨false,1719904⟩⟩, ⟨⟨true,176664⟩,⟨true,175375⟩⟩,
        ⟨⟨false,18574⟩,⟨false,19011⟩⟩, ⟨⟨true,2154⟩,⟨true,1804⟩⟩, ⟨⟨false,86⟩,⟨false,426⟩⟩,
        ⟨⟨true,192⟩,⟨false,146⟩⟩], [
        ⟨⟨false,3259969125759⟩,⟨false,3260651453220⟩⟩,
        ⟨⟨true,194198328968⟩,⟨true,193943413351⟩⟩,
        ⟨⟨false,18838972290⟩,⟨false,18872823546⟩⟩, ⟨⟨true,1655442763⟩,⟨true,1651144263⟩⟩,
        ⟨⟨false,168477296⟩,⟨false,169014371⟩⟩, ⟨⟨true,16495605⟩,⟨true,16428964⟩⟩,
        ⟨⟨false,1720899⟩,⟨false,1729331⟩⟩, ⟨⟨true,177660⟩,⟨true,176366⟩⟩,
        ⟨⟨false,18680⟩,⟨false,19116⟩⟩, ⟨⟨true,2164⟩,⟨true,1817⟩⟩, ⟨⟨false,88⟩,⟨false,427⟩⟩,
        ⟨⟨true,193⟩,⟨false,146⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩, ⟨⟨true,176⟩,⟨false,160⟩⟩,
        ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,3306268863461⟩,⟨false,3306967195048⟩⟩, [
        ⟨⟨false,3296616125855⟩,⟨false,3297322215354⟩⟩,
        ⟨⟨true,188677038565⟩,⟨true,188418371593⟩⟩,
        ⟨⟨false,19237148848⟩,⟨false,19271600101⟩⟩, ⟨⟨true,1597349364⟩,⟨true,1592968963⟩⟩,
        ⟨⟨false,172812262⟩,⟨false,173359769⟩⟩, ⟨⟨true,15862657⟩,⟨true,15794636⟩⟩,
        ⟨⟨false,1768961⟩,⟨false,1777600⟩⟩, ⟨⟨true,170582⟩,⟨true,169221⟩⟩,
        ⟨⟨false,19202⟩,⟨false,19692⟩⟩, ⟨⟨true,2107⟩,⟨true,1709⟩⟩, ⟨⟨false,71⟩,⟨false,459⟩⟩,
        ⟨⟨true,208⟩,⟨false,178⟩⟩], [
        ⟨⟨false,3306268863461⟩,⟨false,3306967195048⟩⟩,
        ⟨⟨true,189476628556⟩,⟨true,189217904236⟩⟩,
        ⟨⟨false,19323876234⟩,⟨false,19358402723⟩⟩, ⟨⟨true,1605292196⟩,⟨true,1600897317⟩⟩,
        ⟨⟨false,173700222⟩,⟨false,174249941⟩⟩, ⟨⟨true,15948007⟩,⟨true,15879669⟩⟩,
        ⟨⟨false,1778679⟩,⟨false,1787353⟩⟩, ⟨⟨true,171544⟩,⟨true,170180⟩⟩,
        ⟨⟨false,19313⟩,⟨false,19800⟩⟩, ⟨⟨true,2117⟩,⟨true,1722⟩⟩, ⟨⟨false,73⟩,⟨false,460⟩⟩,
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
    ⟨true, ⟨⟨false,3082928082853⟩,⟨false,3084234649536⟩⟩, [
        ⟨⟨false,3065559720972⟩,⟨false,3066873366525⟩⟩,
        ⟨⟨true,325040965139⟩,⟨true,324685300842⟩⟩,
        ⟨⟨false,34598106375⟩,⟨false,34660603883⟩⟩, ⟨⟨true,3717894827⟩,⟨true,3708395338⟩⟩,
        ⟨⟨false,399721981⟩,⟨false,401065615⟩⟩, ⟨⟨true,43498667⟩,⟨true,43316442⟩⟩,
        ⟨⟨false,4717880⟩,⟨false,4741960⟩⟩, ⟨⟨true,519452⟩,⟨true,516302⟩⟩,
        ⟨⟨false,56741⟩,⟨false,57177⟩⟩, ⟨⟨true,6335⟩,⟨true,6246⟩⟩,
        ⟨⟨false,672⟩,⟨false,725⟩⟩, ⟨⟨true,102⟩,⟨true,54⟩⟩], [
        ⟨⟨false,3082928082853⟩,⟨false,3084234649536⟩⟩,
        ⟨⟨true,326903297648⟩,⟨true,326546985156⟩⟩,
        ⟨⟨false,34798780568⟩,⟨false,34861508043⟩⟩, ⟨⟨true,3739685043⟩,⟨true,3730142362⟩⟩,
        ⟨⟨false,402090670⟩,⟨false,403441105⟩⟩, ⟨⟨true,43758886⟩,⟨true,43575675⟩⟩,
        ⟨⟨false,4746379⟩,⟨false,4770595⟩⟩, ⟨⟨true,522618⟩,⟨true,519448⟩⟩,
        ⟨⟨false,57091⟩,⟨false,57525⟩⟩, ⟨⟨true,6374⟩,⟨true,6285⟩⟩,
        ⟨⟨false,675⟩,⟨false,726⟩⟩, ⟨⟨true,102⟩,⟨true,54⟩⟩, ⟨⟨true,13⟩,⟨false,37⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,4703458051225⟩,⟨false,4705336322480⟩⟩, [
        ⟨⟨false,4681251694257⟩,⟨false,4683140615483⟩⟩,
        ⟨⟨true,449313265953⟩,⟨true,448798439484⟩⟩,
        ⟨⟨false,44244397525⟩,⟨false,44328963012⟩⟩, ⟨⟨true,4478478361⟩,⟨true,4466423244⟩⟩,
        ⟨⟨false,459902548⟩,⟨false,461519053⟩⟩, ⟨⟨true,48349568⟩,⟨true,48139455⟩⟩,
        ⟨⟨false,5107733⟩,⟨false,5134614⟩⟩, ⟨⟨true,551501⟩,⟨true,548047⟩⟩,
        ⟨⟨false,59327⟩,⟨false,59826⟩⟩, ⟨⟨true,6575⟩,⟨true,6436⟩⟩,
        ⟨⟨false,668⟩,⟨false,770⟩⟩, ⟨⟨true,134⟩,⟨true,38⟩⟩], [
        ⟨⟨false,4703458051225⟩,⟨false,4705336322480⟩⟩,
        ⟨⟨true,451555923518⟩,⟨true,451040314481⟩⟩,
        ⟨⟨false,44475256248⟩,⟨false,44560097487⟩⟩, ⟨⟨true,4502694377⟩,⟨true,4490589401⟩⟩,
        ⟨⟨false,462466790⟩,⟨false,464090895⟩⟩, ⟨⟨true,48625808⟩,⟨true,48414618⟩⟩,
        ⟨⟨false,5137541⟩,⟨false,5164560⟩⟩, ⟨⟨true,554774⟩,⟨true,551300⟩⟩,
        ⟨⟨false,59686⟩,⟨false,60184⟩⟩, ⟨⟨true,6616⟩,⟨true,6476⟩⟩,
        ⟨⟨false,671⟩,⟨false,771⟩⟩, ⟨⟨true,134⟩,⟨true,38⟩⟩, ⟨⟨true,29⟩,⟨false,69⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,5527523559721⟩,⟨false,5529634634004⟩⟩, [
        ⟨⟨false,5504358771200⟩,⟨false,5506481765193⟩⟩,
        ⟨⟨true,488436411382⟩,⟨true,487851401272⟩⟩,
        ⟨⟨false,46155423997⟩,⟨false,46246643152⟩⟩, ⟨⟨true,4575055786⟩,⟨true,4562488578⟩⟩,
        ⟨⟨false,464843458⟩,⟨false,466496292⟩⟩, ⟨⟨true,48611101⟩,⟨true,48398480⟩⟩,
        ⟨⟨false,5121515⟩,⟨false,5148594⟩⟩, ⟨⟨true,552277⟩,⟨true,548771⟩⟩,
        ⟨⟨false,59347⟩,⟨false,59894⟩⟩, ⟨⟨true,6607⟩,⟨true,6420⟩⟩,
        ⟨⟨false,652⟩,⟨false,802⟩⟩, ⟨⟨true,166⟩,⟨true,22⟩⟩], [
        ⟨⟨false,5527523559721⟩,⟨false,5529634634004⟩⟩,
        ⟨⟨true,490727276071⟩,⟨true,490141455482⟩⟩,
        ⟨⟨false,46388760744⟩,⟨false,46480262133⟩⟩, ⟨⟨true,4599402348⟩,⟨true,4586784658⟩⟩,
        ⟨⟨false,467414620⟩,⟨false,469075105⟩⟩, ⟨⟨true,48887716⟩,⟨true,48674016⟩⟩,
        ⟨⟨false,5151346⟩,⟨false,5178560⟩⟩, ⟨⟨true,555553⟩,⟨true,552025⟩⟩,
        ⟨⟨false,59706⟩,⟨false,60252⟩⟩, ⟨⟨true,6648⟩,⟨true,6460⟩⟩,
        ⟨⟨false,655⟩,⟨false,803⟩⟩, ⟨⟨true,166⟩,⟨true,22⟩⟩, ⟨⟨true,45⟩,⟨false,101⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,5932917560839⟩,⟨false,5935114966678⟩⟩, [
        ⟨⟨false,5909673563572⟩,⟨false,5911883082256⟩⟩,
        ⟨⟨true,495682875558⟩,⟨true,495066987807⟩⟩,
        ⟨⟨false,46312958607⟩,⟨false,46405509241⟩⟩, ⟨⟨true,4578881211⟩,⟨true,4566264696⟩⟩,
        ⟨⟨false,464938814⟩,⟨false,466593437⟩⟩, ⟨⟨true,48613674⟩,⟨true,48400953⟩⟩,
        ⟨⟨false,5121562⟩,⟨false,5148689⟩⟩, ⟨⟨true,552309⟩,⟨true,548755⟩⟩,
        ⟨⟨false,59331⟩,⟨false,59926⟩⟩, ⟨⟨true,6639⟩,⟨true,6404⟩⟩,
        ⟨⟨false,636⟩,⟨false,834⟩⟩, ⟨⟨true,198⟩,⟨true,6⟩⟩], [
        ⟨⟨false,5932917560839⟩,⟨false,5935114966678⟩⟩,
        ⟨⟨true,497975643452⟩,⟨true,497358940184⟩⟩,
        ⟨⟨false,46546343294⟩,⟨false,46639176549⟩⟩, ⟨⟨true,4603229042⟩,⟨true,4590562028⟩⟩,
        ⟨⟨false,467510011⟩,⟨false,469172289⟩⟩, ⟨⟨true,48890290⟩,⟨true,48676490⟩⟩,
        ⟨⟨false,5151393⟩,⟨false,5178655⟩⟩, ⟨⟨true,555585⟩,⟨true,552009⟩⟩,
        ⟨⟨false,59690⟩,⟨false,60284⟩⟩, ⟨⟨true,6680⟩,⟨true,6444⟩⟩,
        ⟨⟨false,639⟩,⟨false,835⟩⟩, ⟨⟨true,198⟩,⟨true,6⟩⟩, ⟨⟨true,61⟩,⟨false,133⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,6125842082524⟩,⟨false,6128081768550⟩⟩, [
        ⟨⟨false,6102576909837⟩,⟨false,6104828821694⟩⟩,
        ⟨⟨true,493360713743⟩,⟨true,492731021154⟩⟩,
        ⟨⟨false,46355022082⟩,⟨false,46447911556⟩⟩, ⟨⟨true,4578003521⟩,⟨true,4565376480⟩⟩,
        ⟨⟨false,464958580⟩,⟨false,466613577⟩⟩, ⟨⟨true,48613226⟩,⟨true,48400453⟩⟩,
        ⟨⟨false,5121554⟩,⟨false,5148729⟩⟩, ⟨⟨true,552326⟩,⟨true,548724⟩⟩,
        ⟨⟨false,59315⟩,⟨false,59958⟩⟩, ⟨⟨true,6656⟩,⟨true,6373⟩⟩,
        ⟨⟨false,620⟩,⟨false,866⟩⟩, ⟨⟨true,215⟩,⟨false,25⟩⟩], [
        ⟨⟨false,6125842082524⟩,⟨false,6128081768550⟩⟩,
        ⟨⟨true,495653038798⟩,⟨true,495022533303⟩⟩,
        ⟨⟨false,46588416744⟩,⟨false,46681588842⟩⟩, ⟨⟨true,4602351116⟩,⟨true,4589673574⟩⟩,
        ⟨⟨false,467529782⟩,⟨false,469192434⟩⟩, ⟨⟨true,48889842⟩,⟨true,48675990⟩⟩,
        ⟨⟨false,5151385⟩,⟨false,5178695⟩⟩, ⟨⟨true,555602⟩,⟨true,551978⟩⟩,
        ⟨⟨false,59674⟩,⟨false,60316⟩⟩, ⟨⟨true,6697⟩,⟨true,6413⟩⟩,
        ⟨⟨false,623⟩,⟨false,867⟩⟩, ⟨⟨true,215⟩,⟨false,25⟩⟩, ⟨⟨true,77⟩,⟨false,165⟩⟩,
        ⟨⟨true,145⟩,⟨false,95⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,6214657276547⟩,⟨false,6216925634061⟩⟩, [
        ⟨⟨false,6191309454169⟩,⟨false,6193590263264⟩⟩,
        ⟨⟨true,489614611549⟩,⟨true,488978564298⟩⟩,
        ⟨⟨false,46519757640⟩,⟨false,46613144818⟩⟩, ⟨⟨true,4570476704⟩,⟨true,4557817972⟩⟩,
        ⟨⟨false,465314396⟩,⟨false,466971507⟩⟩, ⟨⟨true,48595912⟩,⟨true,48382973⟩⟩,
        ⟨⟨false,5122397⟩,⟨false,5149627⟩⟩, ⟨⟨true,552306⟩,⟨true,548654⟩⟩,
        ⟨⟨false,59299⟩,⟨false,59990⟩⟩, ⟨⟨true,6672⟩,⟨true,6341⟩⟩,
        ⟨⟨false,604⟩,⟨false,898⟩⟩, ⟨⟨true,231⟩,⟨false,57⟩⟩], [
        ⟨⟨false,6214657276547⟩,⟨false,6216925634061⟩⟩,
        ⟨⟨true,491903160705⟩,⟨true,491266305348⟩⟩,
        ⟨⟨false,46753330894⟩,⟨false,46847000603⟩⟩, ⟨⟨true,4594815602⟩,⟨true,4582106357⟩⟩,
        ⟨⟨false,467886029⟩,⟨false,469550801⟩⟩, ⟨⟨true,48872506⟩,⟨true,48658488⟩⟩,
        ⟨⟨false,5152229⟩,⟨false,5179593⟩⟩, ⟨⟨true,555582⟩,⟨true,551908⟩⟩,
        ⟨⟨false,59658⟩,⟨false,60348⟩⟩, ⟨⟨true,6713⟩,⟨true,6381⟩⟩,
        ⟨⟨false,607⟩,⟨false,899⟩⟩, ⟨⟨true,231⟩,⟨false,57⟩⟩, ⟨⟨true,93⟩,⟨false,197⟩⟩,
        ⟨⟨true,161⟩,⟨false,127⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,6254211920510⟩,⟨false,6256497223099⟩⟩, [
        ⟨⟨false,6230758171141⟩,⟨false,6233056083649⟩⟩,
        ⟨⟨true,486748399048⟩,⟨true,486109315754⟩⟩,
        ⟨⟨false,46730947607⟩,⟨false,46824746745⟩⟩, ⟨⟨true,4554694822⟩,⟨true,4541992876⟩⟩,
        ⟨⟨false,466510046⟩,⟨false,468171319⟩⟩, ⟨⟨true,48504155⟩,⟨true,48290777⟩⟩,
        ⟨⟨false,5129505⟩,⟨false,5156821⟩⟩, ⟨⟨true,551767⟩,⟨true,548067⟩⟩,
        ⟨⟨false,59319⟩,⟨false,60058⟩⟩, ⟨⟨true,6688⟩,⟨true,6309⟩⟩,
        ⟨⟨false,588⟩,⟨false,930⟩⟩, ⟨⟨true,247⟩,⟨false,89⟩⟩], [
        ⟨⟨false,6254211920510⟩,⟨false,6256497223099⟩⟩,
        ⟨⟨true,489029032649⟩,⟨true,488389145868⟩⟩,
        ⟨⟨false,46965120561⟩,⟨false,47059202348⟩⟩, ⟨⟨true,4578987680⟩,⟨true,4566235176⟩⟩,
        ⟨⟨false,469085255⟩,⟨false,470754196⟩⟩, ⟨⟨true,48780468⟩,⟨true,48566010⟩⟩,
        ⟨⟨false,5159363⟩,⟨false,5186807⟩⟩, ⟨⟨true,555043⟩,⟨true,551319⟩⟩,
        ⟨⟨false,59678⟩,⟨false,60416⟩⟩, ⟨⟨true,6729⟩,⟨true,6349⟩⟩,
        ⟨⟨false,591⟩,⟨false,931⟩⟩, ⟨⟨true,247⟩,⟨false,89⟩⟩, ⟨⟨true,109⟩,⟨false,229⟩⟩,
        ⟨⟨true,177⟩,⟨false,159⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,6271253818530⟩,⟨false,6273548253560⟩⟩, [
        ⟨⟨false,6247708554763⟩,⟨false,6250015679059⟩⟩,
        ⟨⟨true,484996692994⟩,⟨true,484355945071⟩⟩,
        ⟨⟨false,46913254478⟩,⟨false,47007326929⟩⟩, ⟨⟨true,4535586053⟩,⟨true,4522843605⟩⟩,
        ⟨⟨false,468527300⟩,⟨false,470194018⟩⟩, ⟨⟨true,48289705⟩,⟨true,48075610⟩⟩,
        ⟨⟨false,5152441⟩,⟨false,5179887⟩⟩, ⟨⟨true,549318⟩,⟨true,545556⟩⟩,
        ⟨⟨false,59566⟩,⟨false,60353⟩⟩, ⟨⟨true,6684⟩,⟨true,6257⟩⟩,
        ⟨⟨false,572⟩,⟨false,962⟩⟩, ⟨⟨true,263⟩,⟨false,121⟩⟩], [
        ⟨⟨false,6271253818530⟩,⟨false,6273548253560⟩⟩,
        ⟨⟨true,487267733494⟩,⟨true,486626185471⟩⟩,
        ⟨⟨false,47148440105⟩,⟨false,47242795596⟩⟩, ⟨⟨true,4559771245⟩,⟨true,4546978146⟩⟩,
        ⟨⟨false,471114033⟩,⟨false,472788437⟩⟩, ⟨⟨true,48564777⟩,⟨true,48349600⟩⟩,
        ⟨⟨false,5182432⟩,⟨false,5210008⟩⟩, ⟨⟨true,552576⟩,⟨true,548798⟩⟩,
        ⟨⟨false,59925⟩,⟨false,60711⟩⟩, ⟨⟨true,6725⟩,⟨true,6297⟩⟩,
        ⟨⟨false,575⟩,⟨false,963⟩⟩, ⟨⟨true,263⟩,⟨false,121⟩⟩, ⟨⟨true,125⟩,⟨false,261⟩⟩,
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
        (hz : (⟨⟨true,507466905127⟩,⟨true,496894677937⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 2 bands d0 d1 θ :=
    enclose (p := 2) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,507466905127⟩,⟨true,496894677937⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA112) (ab := accB112)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z28B0
