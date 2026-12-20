import Discharge.CalEarly.P2Z70D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z70B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P2Z70D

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

private def midA : Iv := ⟨⟨false,14830110879541⟩,⟨false,14832189851017⟩⟩
private def halfA : Iv := ⟨⟨false,3799869612917⟩,⟨false,3799917510146⟩⟩
private def midB : Iv := ⟨⟨false,22643799021018⟩,⟨false,22645993975117⟩⟩
private def halfB : Iv := ⟨⟨false,4013818528556⟩,⟨false,4013886613959⟩⟩
private def midDiff : Iv := ⟨⟨true,7813804124102⟩,⟨true,7813688141474⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3891780229566⟩,⟨true,3891718155119⟩⟩,
    ⟨⟨false,129433017574⟩,⟨false,129433446436⟩⟩, ⟨⟨false,825227215⟩,⟨false,825325248⟩⟩,
    ⟨⟨true,15649112⟩,⟨true,15648086⟩⟩, ⟨⟨true,777823⟩,⟨true,777754⟩⟩,
    ⟨⟨false,14875⟩,⟨false,14881⟩⟩, ⟨⟨false,820⟩,⟨false,823⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3891719179217⟩,⟨false,3891779237923⟩⟩,
    ⟨⟨false,132029324974⟩,⟨false,132030319854⟩⟩, ⟨⟨false,1177915958⟩,⟨false,1178013788⟩⟩,
    ⟨⟨true,13615574⟩,⟨true,13615438⟩⟩, ⟨⟨true,1046076⟩,⟨true,1045976⟩⟩,
    ⟨⟨false,10909⟩,⟨false,10913⟩⟩, ⟨⟨false,1358⟩,⟨false,1362⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1175063370651⟩,⟨false,1175398074407⟩⟩, [
        ⟨⟨false,1168746159565⟩,⟨false,1169084837093⟩⟩,
        ⟨⟨true,121009962805⟩,⟨true,120900350348⟩⟩,
        ⟨⟨false,12585742754⟩,⟨false,12605475063⟩⟩, ⟨⟨true,1321237662⟩,⟨true,1318240846⟩⟩,
        ⟨⟨false,138892891⟩,⟨false,139312825⟩⟩, ⟨⟨true,14773452⟩,⟨true,14717227⟩⟩,
        ⟨⟨false,1567878⟩,⟨false,1575210⟩⟩, ⟨⟨true,168837⟩,⟨true,167875⟩⟩,
        ⟨⟨false,18047⟩,⟨false,18199⟩⟩, ⟨⟨true,1990⟩,⟨true,1929⟩⟩,
        ⟨⟨false,186⟩,⟨false,238⟩⟩, ⟨⟨true,49⟩,⟨false,1⟩⟩], [
        ⟨⟨false,1175063370651⟩,⟨false,1175398074407⟩⟩,
        ⟨⟨true,121671705666⟩,⟨true,121562039516⟩⟩,
        ⟨⟨false,12655461902⟩,⟨false,12675252310⟩⟩, ⟨⟨true,1328637422⟩,⟨true,1325628579⟩⟩,
        ⟨⟨false,139679957⟩,⟨false,140101840⟩⟩, ⟨⟨true,14858017⟩,⟨true,14801510⟩⟩,
        ⟨⟨false,1576943⟩,⟨false,1584319⟩⟩, ⟨⟨true,169820⟩,⟨true,168854⟩⟩,
        ⟨⟨false,18154⟩,⟨false,18305⟩⟩, ⟨⟨true,2001⟩,⟨true,1943⟩⟩,
        ⟨⟨false,188⟩,⟨false,239⟩⟩, ⟨⟨true,49⟩,⟨true,0⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1982161817074⟩,⟨false,1982675039686⟩⟩, [
        ⟨⟨false,1973566480060⟩,⟨false,1974085938540⟩⟩,
        ⟨⟨true,181171140664⟩,⟨true,180996265145⟩⟩,
        ⟨⟨false,17128393469⟩,⟨false,17157334905⟩⟩, ⟨⟨true,1669688699⟩,⟨true,1665633303⟩⟩,
        ⟨⟨false,165749977⟩,⟨false,166281277⟩⟩, ⟨⟨true,16882011⟩,⟨true,16814594⟩⟩,
        ⟨⟨false,1733177⟩,⟨false,1741628⟩⟩, ⟨⟨true,182097⟩,⟨true,180998⟩⟩,
        ⟨⟨false,19076⟩,⟨false,19286⟩⟩, ⟨⟨true,2099⟩,⟨true,1989⟩⟩,
        ⟨⟨false,172⟩,⟨false,272⟩⟩, ⟨⟨true,81⟩,⟨false,17⟩⟩], [
        ⟨⟨false,1982161817074⟩,⟨false,1982675039686⟩⟩,
        ⟨⟨true,182007111205⟩,⟨true,181832174428⟩⟩,
        ⟨⟨false,17211581991⟩,⟨false,17240597024⟩⟩, ⟨⟨true,1678142816⟩,⟨true,1674072939⟩⟩,
        ⟨⟨false,166619956⟩,⟨false,167153502⟩⟩, ⟨⟨true,16973201⟩,⟨true,16905462⟩⟩,
        ⟨⟨false,1742768⟩,⟨false,1751271⟩⟩, ⟨⟨true,183124⟩,⟨true,182020⟩⟩,
        ⟨⟨false,19187⟩,⟨false,19393⟩⟩, ⟨⟨true,2110⟩,⟨true,2003⟩⟩,
        ⟨⟨false,174⟩,⟨false,273⟩⟩, ⟨⟨true,81⟩,⟨false,16⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2520252702131⟩,⟨false,2520851009135⟩⟩, [
        ⟨⟨false,2511075714871⟩,⟨false,2511681224592⟩⟩,
        ⟨⟨true,205772143777⟩,⟨true,205558447856⟩⟩,
        ⟨⟨false,18288179968⟩,⟨false,18320806427⟩⟩, ⟨⟨true,1726334823⟩,⟨true,1722001025⟩⟩,
        ⟨⟨false,168558232⟩,⟨false,169108835⟩⟩, ⟨⟨true,17026164⟩,⟨true,16957431⟩⟩,
        ⟨⟨false,1740555⟩,⟨false,1749123⟩⟩, ⟨⟨true,182513⟩,⟨true,181364⟩⟩,
        ⟨⟨false,19076⟩,⟨false,19334⟩⟩, ⟨⟨true,2131⟩,⟨true,1973⟩⟩,
        ⟨⟨false,156⟩,⟨false,304⟩⟩, ⟨⟨true,113⟩,⟨false,33⟩⟩], [
        ⟨⟨false,2520252702131⟩,⟨false,2520851009135⟩⟩,
        ⟨⟨true,206636388229⟩,⟨true,206422625953⟩⟩,
        ⟨⟨false,18372776854⟩,⟨false,18405479936⟩⟩, ⟨⟨true,1734860887⟩,⟨true,1730512304⟩⟩,
        ⟨⟨false,169431914⟩,⟨false,169984795⟩⟩, ⟨⟨true,17117552⟩,⟨true,17048492⟩⟩,
        ⟨⟨false,1750155⟩,⟨false,1758775⟩⟩, ⟨⟨true,183541⟩,⟨true,182386⟩⟩,
        ⟨⟨false,19187⟩,⟨false,19441⟩⟩, ⟨⟨true,2142⟩,⟨true,1987⟩⟩,
        ⟨⟨false,158⟩,⟨false,305⟩⟩, ⟨⟨true,113⟩,⟨false,32⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2868468621803⟩,⟨false,2869100235220⟩⟩, [
        ⟨⟨false,2859231489808⟩,⟨false,2859870485318⟩⟩,
        ⟨⟨true,211549706547⟩,⟨true,211312658672⟩⟩,
        ⟨⟨false,18407788417⟩,⟨false,18441384381⟩⟩, ⟨⟨true,1729123016⟩,⟨true,1724754701⟩⟩,
        ⟨⟨false,168625296⟩,⟨false,169177122⟩⟩, ⟨⟨true,17027920⟩,⟨true,16959105⟩⟩,
        ⟨⟨false,1740578⟩,⟨false,1749195⟩⟩, ⟨⟨true,182545⟩,⟨true,181348⟩⟩,
        ⟨⟨false,19060⟩,⟨false,19366⟩⟩, ⟨⟨true,2163⟩,⟨true,1957⟩⟩,
        ⟨⟨false,140⟩,⟨false,336⟩⟩, ⟨⟨true,145⟩,⟨false,49⟩⟩], [
        ⟨⟨false,2868468621803⟩,⟨false,2869100235220⟩⟩,
        ⟨⟨true,212415338109⟩,⟨true,212178221005⟩⟩,
        ⟨⟨false,18492419024⟩,⟨false,18526091858⟩⟩, ⟨⟨true,1737649944⟩,⟨true,1733266828⟩⟩,
        ⟨⟨false,169499001⟩,⟨false,170053104⟩⟩, ⟨⟨true,17119308⟩,⟨true,17050168⟩⟩,
        ⟨⟨false,1750178⟩,⟨false,1758847⟩⟩, ⟨⟨true,183573⟩,⟨true,182370⟩⟩,
        ⟨⟨false,19171⟩,⟨false,19473⟩⟩, ⟨⟨true,2174⟩,⟨true,1971⟩⟩,
        ⟨⟨false,142⟩,⟨false,337⟩⟩, ⟨⟨true,145⟩,⟨false,48⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,3087189964457⟩,⟨false,3087843334026⟩⟩, [
        ⟨⟨false,3077927039845⟩,⟨false,3078587914518⟩⟩,
        ⟨⟨true,208757873809⟩,⟨true,208506445776⟩⟩,
        ⟨⟨false,18459043378⟩,⟨false,18493041711⟩⟩, ⟨⟨true,1728048320⟩,⟨true,1723667150⟩⟩,
        ⟨⟨false,168649499⟩,⟨false,169201773⟩⟩, ⟨⟨true,17027367⟩,⟨true,16958497⟩⟩,
        ⟨⟨false,1740572⟩,⟨false,1749238⟩⟩, ⟨⟨true,182561⟩,⟨true,181316⟩⟩,
        ⟨⟨false,19044⟩,⟨false,19398⟩⟩, ⟨⟨true,2179⟩,⟨true,1925⟩⟩,
        ⟨⟨false,124⟩,⟨false,368⟩⟩, ⟨⟨true,161⟩,⟨false,81⟩⟩], [
        ⟨⟨false,3087189964457⟩,⟨false,3087843334026⟩⟩,
        ⟨⟨true,209622963086⟩,⟨true,209371469136⟩⟩,
        ⟨⟨false,18543686169⟩,⟨false,18577761428⟩⟩, ⟨⟨true,1736574960⟩,⟨true,1732178986⟩⟩,
        ⟨⟨false,169523209⟩,⟨false,170077764⟩⟩, ⟨⟨true,17118755⟩,⟨true,17049560⟩⟩,
        ⟨⟨false,1750172⟩,⟨false,1758890⟩⟩, ⟨⟨true,183589⟩,⟨true,182338⟩⟩,
        ⟨⟨false,19155⟩,⟨false,19505⟩⟩, ⟨⟨true,2190⟩,⟨true,1939⟩⟩,
        ⟨⟨false,126⟩,⟨false,369⟩⟩, ⟨⟨true,161⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩,
        ⟨⟨true,144⟩,⟨false,96⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,3220536187178⟩,⟨false,3221213703477⟩⟩, [
        ⟨⟨false,3211148792350⟩,⟨false,3211834130545⟩⟩,
        ⟨⟨true,203121099704⟩,⟨true,202860569286⟩⟩,
        ⟨⟨false,18707186452⟩,⟨false,18741878086⟩⟩, ⟨⟨true,1716720738⟩,⟨true,1712291807⟩⟩,
        ⟨⟨false,169183466⟩,⟨false,169738948⟩⟩, ⟨⟨true,17001508⟩,⟨true,16932397⟩⟩,
        ⟨⟨false,1741833⟩,⟨false,1750558⟩⟩, ⟨⟨true,182520⟩,⟨true,181226⟩⟩,
        ⟨⟨false,19028⟩,⟨false,19430⟩⟩, ⟨⟨true,2195⟩,⟨true,1893⟩⟩,
        ⟨⟨false,108⟩,⟨false,400⟩⟩, ⟨⟨true,177⟩,⟨false,113⟩⟩], [
        ⟨⟨false,3220536187178⟩,⟨false,3221213703477⟩⟩,
        ⟨⟨true,203980505864⟩,⟨true,203719917822⟩⟩,
        ⟨⟨false,18792097266⟩,⟨false,18826865672⟩⟩, ⟨⟨true,1725234401⟩,⟨true,1720790626⟩⟩,
        ⟨⟨false,170057821⟩,⟨false,170615585⟩⟩, ⟨⟨true,17092861⟩,⟨true,17023427⟩⟩,
        ⟨⟨false,1751436⟩,⟨false,1760211⟩⟩, ⟨⟨true,183547⟩,⟨true,182248⟩⟩,
        ⟨⟨false,19139⟩,⟨false,19537⟩⟩, ⟨⟨true,2206⟩,⟨true,1907⟩⟩,
        ⟨⟨false,110⟩,⟨false,401⟩⟩, ⟨⟨true,177⟩,⟨false,112⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩,
        ⟨⟨true,160⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,3299446512875⟩,⟨false,3300144866162⟩⟩, [
        ⟨⟨false,3289851416336⟩,⟨false,3290557896787⟩⟩,
        ⟨⟨true,197451651009⟩,⟨true,197185242880⟩⟩,
        ⟨⟨false,19121325352⟩,⟨false,19156781803⟩⟩, ⟨⟨true,1686050301⟩,⟨true,1681542961⟩⟩,
        ⟨⟨false,171484878⟩,⟨false,172048306⟩⟩, ⟨⟨true,16826662⟩,⟨true,16756734⟩⟩,
        ⟨⟨false,1755260⟩,⟨false,1764094⟩⟩, ⟨⟨true,181499⟩,⟨true,180150⟩⟩,
        ⟨⟨false,19087⟩,⟨false,19537⟩⟩, ⟨⟨true,2210⟩,⟨true,1860⟩⟩, ⟨⟨false,92⟩,⟨false,432⟩⟩,
        ⟨⟨true,193⟩,⟨false,145⟩⟩], [
        ⟨⟨false,3299446512875⟩,⟨false,3300144866162⟩⟩,
        ⟨⟨true,198295675951⟩,⟨true,198029219157⟩⟩,
        ⟨⟨false,19207390538⟩,⟨false,19242923769⟩⟩, ⟨⟨true,1694476236⟩,⟨true,1689953991⟩⟩,
        ⟨⟨false,172365974⟩,⟨false,172931699⟩⟩, ⟨⟨true,16917488⟩,⟨true,16847238⟩⟩,
        ⟨⟨false,1764903⟩,⟨false,1773787⟩⟩, ⟨⟨true,182523⟩,⟨true,181171⟩⟩,
        ⟨⟨false,19198⟩,⟨false,19644⟩⟩, ⟨⟨true,2221⟩,⟨true,1874⟩⟩, ⟨⟨false,94⟩,⟨false,433⟩⟩,
        ⟨⟨true,193⟩,⟨false,144⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩, ⟨⟨true,176⟩,⟨false,160⟩⟩,
        ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,3344772833547⟩,⟨false,3345486978544⟩⟩, [
        ⟨⟨false,3334940919117⟩,⟨false,3335663409399⟩⟩,
        ⟨⟨true,192855457558⟩,⟨true,192585214254⟩⟩,
        ⟨⟨false,19593129211⟩,⟨false,19629266775⟩⟩, ⟨⟨true,1637275861⟩,⟨true,1632671152⟩⟩,
        ⟨⟨false,176562344⟩,⟨false,177138546⟩⟩, ⟨⟨true,16294531⟩,⟨true,16222895⟩⟩,
        ⟨⟨false,1811387⟩,⟨false,1820465⟩⟩, ⟨⟨true,175563⟩,⟨true,174140⟩⟩,
        ⟨⟨false,19700⟩,⟨false,20201⟩⟩, ⟨⟨true,2164⟩,⟨true,1765⟩⟩, ⟨⟨false,77⟩,⟨false,465⟩⟩,
        ⟨⟨true,209⟩,⟨false,177⟩⟩], [
        ⟨⟨false,3344772833547⟩,⟨false,3345486978544⟩⟩,
        ⟨⟨true,193675000929⟩,⟨true,193404715506⟩⟩,
        ⟨⟨false,19681743046⟩,⟨false,19717958028⟩⟩, ⟨⟨true,1645434650⟩,⟨true,1640814846⟩⟩,
        ⟨⟨false,177471624⟩,⟨false,178050161⟩⟩, ⟨⟨true,16382364⟩,⟨true,16310402⟩⟩,
        ⟨⟨false,1821350⟩,⟨false,1830478⟩⟩, ⟨⟨true,176552⟩,⟨true,175128⟩⟩,
        ⟨⟨false,19815⟩,⟨false,20310⟩⟩, ⟨⟨true,2174⟩,⟨true,1779⟩⟩, ⟨⟨false,79⟩,⟨false,466⟩⟩,
        ⟨⟨true,209⟩,⟨false,176⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩, ⟨⟨true,192⟩,⟨false,192⟩⟩,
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
    ⟨true, ⟨⟨false,3161558314983⟩,⟨false,3162909653188⟩⟩, [
        ⟨⟨false,3143738970126⟩,⟨false,3145096519831⟩⟩,
        ⟨⟨true,333406929018⟩,⟨true,333049487493⟩⟩,
        ⟨⟨false,35498310660⟩,⟨false,35560754051⟩⟩, ⟨⟨true,3815308754⟩,⟨true,3805834401⟩⟩,
        ⟨⟨false,410326214⟩,⟨false,411665791⟩⟩, ⟨⟨true,44658148⟩,⟨true,44476426⟩⟩,
        ⟨⟨false,4845382⟩,⟨false,4869410⟩⟩, ⟨⟨true,533529⟩,⟨true,530381⟩⟩,
        ⟨⟨false,58303⟩,⟨false,58736⟩⟩, ⟨⟨true,6508⟩,⟨true,6419⟩⟩,
        ⟨⟨false,690⟩,⟨false,746⟩⟩, ⟨⟨true,105⟩,⟨true,55⟩⟩], [
        ⟨⟨false,3161558314983⟩,⟨false,3162909653188⟩⟩,
        ⟨⟨true,335318160636⟩,⟨true,334959989815⟩⟩,
        ⟨⟨false,35704298014⟩,⟨false,35766979206⟩⟩, ⟨⟨true,3837680997⟩,⟨true,3828162659⟩⟩,
        ⟨⟨false,412758800⟩,⟨false,414105259⟩⟩, ⟨⟨true,44925429⟩,⟨true,44742718⟩⟩,
        ⟨⟨false,4874664⟩,⟨false,4898828⟩⟩, ⟨⟨true,536777⟩,⟨true,533612⟩⟩,
        ⟨⟨false,58663⟩,⟨false,59099⟩⟩, ⟨⟨true,6551⟩,⟨true,6462⟩⟩,
        ⟨⟨false,694⟩,⟨false,750⟩⟩, ⟨⟨true,105⟩,⟨true,56⟩⟩, ⟨⟨true,13⟩,⟨false,37⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,4811908657510⟩,⟨false,4813848213259⟩⟩, [
        ⟨⟨false,4789160880601⟩,⟨false,4791109893307⟩⟩,
        ⟨⟨true,459984556895⟩,⟨true,459468990593⟩⟩,
        ⟨⟨false,45325629523⟩,⟨false,45409908997⟩⟩, ⟨⟨true,4590227942⟩,⟨true,4578226081⟩⟩,
        ⟨⟨false,471657857⟩,⟨false,473267435⟩⟩, ⟨⟨true,49601862⟩,⟨true,49392518⟩⟩,
        ⟨⟨false,5242821⟩,⟨false,5269628⟩⟩, ⟨⟨true,566197⟩,⟨true,562750⟩⟩,
        ⟨⟨false,60939⟩,⟨false,61439⟩⟩, ⟨⟨true,6755⟩,⟨true,6612⟩⟩,
        ⟨⟨false,686⟩,⟨false,791⟩⟩, ⟨⟨true,137⟩,⟨true,39⟩⟩], [
        ⟨⟨false,4811908657510⟩,⟨false,4813848213259⟩⟩,
        ⟨⟨true,462283310012⟩,⟨true,461766860173⟩⟩,
        ⟨⟨false,45562376584⟩,⟨false,45646940837⟩⟩, ⟨⟨true,4615072567⟩,⟨true,4603019987⟩⟩,
        ⟨⟨false,474289787⟩,⟨false,475907053⟩⟩, ⟨⟨true,49885471⟩,⟨true,49675054⟩⟩,
        ⟨⟨false,5273434⟩,⟨false,5300391⟩⟩, ⟨⟨true,569556⟩,⟨true,566092⟩⟩,
        ⟨⟨false,61309⟩,⟨false,61813⟩⟩, ⟨⟨true,6798⟩,⟨true,6657⟩⟩,
        ⟨⟨false,691⟩,⟨false,795⟩⟩, ⟨⟨true,137⟩,⟨true,40⟩⟩, ⟨⟨true,29⟩,⟨false,69⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,5645245786749⟩,⟨false,5647423802891⟩⟩, [
        ⟨⟨false,5621528931884⟩,⟨false,5623717568423⟩⟩,
        ⟨⟨true,499544889287⟩,⟨true,498960435312⟩⟩,
        ⟨⟨false,47258105835⟩,⟨false,47348909988⟩⟩, ⟨⟨true,4687874169⟩,⟨true,4675369549⟩⟩,
        ⟨⟨false,476654165⟩,⟨false,478299466⟩⟩, ⟨⟨true,49866251⟩,⟨true,49654443⟩⟩,
        ⟨⟨false,5256759⟩,⟨false,5283756⟩⟩, ⟨⟨true,566983⟩,⟨true,563481⟩⟩,
        ⟨⟨false,60959⟩,⟨false,61507⟩⟩, ⟨⟨true,6787⟩,⟨true,6596⟩⟩,
        ⟨⟨false,670⟩,⟨false,823⟩⟩, ⟨⟨true,169⟩,⟨true,23⟩⟩], [
        ⟨⟨false,5645245786749⟩,⟨false,5647423802891⟩⟩,
        ⟨⟨true,501892388454⟩,⟨true,501307019379⟩⟩,
        ⟨⟨false,47497358437⟩,⟨false,47588453958⟩⟩, ⟨⟨true,4712850783⟩,⟨true,4700294813⟩⟩,
        ⟨⟨false,479293095⟩,⟨false,480946127⟩⟩, ⟨⟨true,50150244⟩,⟨true,49937360⟩⟩,
        ⟨⟨false,5287391⟩,⟨false,5314541⟩⟩, ⟨⟨true,570342⟩,⟨true,566826⟩⟩,
        ⟨⟨false,61329⟩,⟨false,61881⟩⟩, ⟨⟨true,6830⟩,⟨true,6641⟩⟩,
        ⟨⟨false,675⟩,⟨false,827⟩⟩, ⟨⟨true,169⟩,⟨true,24⟩⟩, ⟨⟨true,45⟩,⟨false,101⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,6052283699245⟩,⟨false,6054549888684⟩⟩, [
        ⟨⟨false,6028487454129⟩,⟨false,6030764435754⟩⟩,
        ⟨⟨true,506812439821⟩,⟨true,506198043456⟩⟩,
        ⟨⟨false,47416041485⟩,⟨false,47508143689⟩⟩, ⟨⟨true,4691705741⟩,⟨true,4679152910⟩⟩,
        ⟨⟨false,476749635⟩,⟨false,478396694⟩⟩, ⟨⟨true,49868824⟩,⟨true,49656917⟩⟩,
        ⟨⟨false,5256806⟩,⟨false,5283851⟩⟩, ⟨⟨true,567015⟩,⟨true,563465⟩⟩,
        ⟨⟨false,60943⟩,⟨false,61539⟩⟩, ⟨⟨true,6819⟩,⟨true,6580⟩⟩,
        ⟨⟨false,654⟩,⟨false,855⟩⟩, ⟨⟨true,201⟩,⟨true,7⟩⟩], [
        ⟨⟨false,6052283699245⟩,⟨false,6054549888684⟩⟩,
        ⟨⟨true,509161845681⟩,⟨true,508546528901⟩⟩,
        ⟨⟨false,47655342078⟩,⟨false,47747736037⟩⟩, ⟨⟨true,4716683623⟩,⟨true,4704079425⟩⟩,
        ⟨⟨false,479388598⟩,⟨false,481043390⟩⟩, ⟨⟨true,50152817⟩,⟨true,49939834⟩⟩,
        ⟨⟨false,5287438⟩,⟨false,5314636⟩⟩, ⟨⟨true,570374⟩,⟨true,566810⟩⟩,
        ⟨⟨false,61313⟩,⟨false,61913⟩⟩, ⟨⟨true,6862⟩,⟨true,6625⟩⟩,
        ⟨⟨false,659⟩,⟨false,859⟩⟩, ⟨⟨true,201⟩,⟨true,8⟩⟩, ⟨⟨true,61⟩,⟨false,133⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,6244593821918⟩,⟨false,6246902878850⟩⟩, [
        ⟨⟨false,6220776378648⟩,⟨false,6223096334498⟩⟩,
        ⟨⟨true,504490158794⟩,⟨true,503862522375⟩⟩,
        ⟨⟨false,47458163526⟩,⟨false,47550590840⟩⟩, ⟨⟨true,4690825172⟩,⟨true,4678262175⟩⟩,
        ⟨⟨false,476769510⟩,⟨false,478416927⟩⟩, ⟨⟨true,49868373⟩,⟨true,49656413⟩⟩,
        ⟨⟨false,5256798⟩,⟨false,5283891⟩⟩, ⟨⟨true,567032⟩,⟨true,563434⟩⟩,
        ⟨⟨false,60927⟩,⟨false,61571⟩⟩, ⟨⟨true,6836⟩,⟨true,6549⟩⟩,
        ⟨⟨false,638⟩,⟨false,887⟩⟩, ⟨⟨true,218⟩,⟨false,24⟩⟩], [
        ⟨⟨false,6244593821918⟩,⟨false,6246902878850⟩⟩,
        ⟨⟨true,506839120502⟩,⟨true,506210566210⟩⟩,
        ⟨⟨false,47697474146⟩,⟨false,47790193217⟩⟩, ⟨⟨true,4715802816⟩,⟨true,4703188453⟩⟩,
        ⟨⟨false,479408477⟩,⟨false,481063632⟩⟩, ⟨⟨true,50152366⟩,⟨true,49939329⟩⟩,
        ⟨⟨false,5287430⟩,⟨false,5314676⟩⟩, ⟨⟨true,570391⟩,⟨true,566779⟩⟩,
        ⟨⟨false,61297⟩,⟨false,61945⟩⟩, ⟨⟨true,6879⟩,⟨true,6594⟩⟩,
        ⟨⟨false,643⟩,⟨false,891⟩⟩, ⟨⟨true,218⟩,⟨false,23⟩⟩, ⟨⟨true,77⟩,⟨false,165⟩⟩,
        ⟨⟨true,145⟩,⟨false,95⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,6332479420110⟩,⟨false,6334817214304⟩⟩, [
        ⟨⟨false,6308579978246⟩,⟨false,6310928884816⟩⟩,
        ⟨⟨true,500778035369⟩,⟨true,500144357584⟩⟩,
        ⟨⟨false,47621622065⟩,⟨false,47714522256⟩⟩, ⟨⟨true,4683347092⟩,⟨true,4670754037⟩⟩,
        ⟨⟨false,477123469⟩,⟨false,478772903⟩⟩, ⟨⟨true,49851129⟩,⟨true,49639008⟩⟩,
        ⟨⟨false,5257639⟩,⟨false,5284784⟩⟩, ⟨⟨true,567012⟩,⟨true,563364⟩⟩,
        ⟨⟨false,60911⟩,⟨false,61603⟩⟩, ⟨⟨true,6852⟩,⟨true,6517⟩⟩,
        ⟨⟨false,622⟩,⟨false,919⟩⟩, ⟨⟨true,234⟩,⟨false,56⟩⟩], [
        ⟨⟨false,6332479420110⟩,⟨false,6334817214304⟩⟩,
        ⟨⟨true,503123246103⟩,⟨true,502488654959⟩⟩,
        ⟨⟨false,47861110321⟩,⟨false,47954302177⟩⟩, ⟨⟨true,4708316072⟩,⟨true,4695671640⟩⟩,
        ⟨⟨false,479762868⟩,⟨false,481420042⟩⟩, ⟨⟨true,50135099⟩,⟨true,49921901⟩⟩,
        ⟨⟨false,5288271⟩,⟨false,5315571⟩⟩, ⟨⟨true,570371⟩,⟨true,566709⟩⟩,
        ⟨⟨false,61281⟩,⟨false,61977⟩⟩, ⟨⟨true,6895⟩,⟨true,6562⟩⟩,
        ⟨⟨false,627⟩,⟨false,923⟩⟩, ⟨⟨true,234⟩,⟨false,55⟩⟩, ⟨⟨true,93⟩,⟨false,197⟩⟩,
        ⟨⟨true,161⟩,⟨false,127⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,6371330427561⟩,⟨false,6373685043245⟩⟩, [
        ⟨⟨false,6347326718393⟩,⟨false,6349692594143⟩⟩,
        ⟨⟨true,497959645315⟩,⟨true,497323093371⟩⟩,
        ⟨⟨false,47829518647⟩,⟨false,47922808215⟩⟩, ⟨⟨true,4667794317⟩,⟨true,4655160431⟩⟩,
        ⟨⟨false,478303039⟩,⟨false,479956409⟩⟩, ⟨⟨true,49760506⟩,⟨true,49547971⟩⟩,
        ⟨⟨false,5264666⟩,⟨false,5291892⟩⟩, ⟨⟨true,566479⟩,⟨true,562781⟩⟩,
        ⟨⟨false,60930⟩,⟨false,61671⟩⟩, ⟨⟨true,6868⟩,⟨true,6485⟩⟩,
        ⟨⟨false,606⟩,⟨false,951⟩⟩, ⟨⟨true,250⟩,⟨false,88⟩⟩], [
        ⟨⟨false,6371330427561⟩,⟨false,6373685043245⟩⟩,
        ⟨⟨true,500297055967⟩,⟨true,499659594915⟩⟩,
        ⟨⟨false,48069598497⟩,⟨false,48163179849⟩⟩, ⟨⟨true,4692717832⟩,⟨true,4680032532⟩⟩,
        ⟨⟨false,480945980⟩,⟨false,482607087⟩⟩, ⟨⟨true,50044199⟩,⟨true,49830583⟩⟩,
        ⟨⟨false,5295323⟩,⟨false,5322704⟩⟩, ⟨⟨true,569836⟩,⟨true,566124⟩⟩,
        ⟨⟨false,61301⟩,⟨false,62045⟩⟩, ⟨⟨true,6911⟩,⟨true,6530⟩⟩,
        ⟨⟨false,611⟩,⟨false,955⟩⟩, ⟨⟨true,250⟩,⟨false,87⟩⟩, ⟨⟨true,109⟩,⟨false,229⟩⟩,
        ⟨⟨true,177⟩,⟨false,159⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,6387943721782⟩,⟨false,6390307323264⟩⟩, [
        ⟨⟨false,6363850622326⟩,⟨false,6366225556283⟩⟩,
        ⟨⟨true,496250257379⟩,⟨true,495612122864⟩⟩,
        ⟨⟨false,48007603123⟩,⟨false,48101149708⟩⟩, ⟨⟨true,4649109207⟩,⟨true,4636437242⟩⟩,
        ⟨⟨false,480277558⟩,⟨false,481936048⟩⟩, ⟨⟨true,49550390⟩,⟨true,49337180⟩⟩,
        ⟨⟨false,5287161⟩,⟨false,5314512⟩⟩, ⟨⟨true,564075⟩,⟨true,560318⟩⟩,
        ⟨⟨false,61169⟩,⟨false,61960⟩⟩, ⟨⟨true,6864⟩,⟨true,6433⟩⟩,
        ⟨⟨false,590⟩,⟨false,983⟩⟩, ⟨⟨true,266⟩,⟨false,120⟩⟩], [
        ⟨⟨false,6387943721782⟩,⟨false,6390307323264⟩⟩,
        ⟨⟨true,498578288075⟩,⟨true,497939247512⟩⟩,
        ⟨⟨false,48248674154⟩,⟨false,48342512888⟩⟩, ⟨⟨true,4673927234⟩,⟨true,4661203769⟩⟩,
        ⟨⟨false,482931803⟩,⟨false,484598043⟩⟩, ⟨⟨true,49832862⟩,⟨true,49618569⟩⟩,
        ⟨⟨false,5317951⟩,⟨false,5345457⟩⟩, ⟨⟨true,567418⟩,⟨true,563646⟩⟩,
        ⟨⟨false,61544⟩,⟨false,62338⟩⟩, ⟨⟨true,6907⟩,⟨true,6478⟩⟩,
        ⟨⟨false,595⟩,⟨false,987⟩⟩, ⟨⟨true,266⟩,⟨false,119⟩⟩, ⟨⟨true,125⟩,⟨false,261⟩⟩,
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
        (hz : (⟨⟨false,391172406036⟩,⟨false,401744633226⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 2 bands d0 d1 θ :=
    enclose (p := 2) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,391172406036⟩,⟨false,401744633226⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA112) (ab := accB112)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z70B1
