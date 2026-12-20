import Discharge.CalEarly.P2Z38D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z38B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P2Z38D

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

private def midA : Iv := ⟨⟨false,14697109832467⟩,⟨false,14699188519369⟩⟩
private def halfA : Iv := ⟨⟨false,3796816815611⟩,⟨false,3796864645221⟩⟩
private def midB : Iv := ⟨⟨false,22503397616703⟩,⟨false,22505592165565⟩⟩
private def halfB : Iv := ⟨⟨false,4009470968620⟩,⟨false,4009539000980⟩⟩
private def midDiff : Iv := ⟨⟨true,7806403646198⟩,⟨true,7806287784233⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3887946964810⟩,⟨true,3887887268685⟩⟩,
    ⟨⟨false,129405863026⟩,⟨false,129406290337⟩⟩, ⟨⟨false,818960757⟩,⟨false,819058762⟩⟩,
    ⟨⟨true,15713764⟩,⟨true,15712739⟩⟩, ⟨⟨true,773767⟩,⟨true,773698⟩⟩,
    ⟨⟨false,14984⟩,⟨false,14989⟩⟩, ⟨⟨false,814⟩,⟨false,817⟩⟩, ⟨⟨true,10⟩,⟨true,8⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3887886271778⟩,⟨false,3887947994193⟩⟩,
    ⟨⟨false,131965969960⟩,⟨false,131966963143⟩⟩, ⟨⟨false,1171660392⟩,⟨false,1171758195⟩⟩,
    ⟨⟨true,13623214⟩,⟨true,13623081⟩⟩, ⟨⟨true,1040113⟩,⟨true,1040015⟩⟩,
    ⟨⟨false,10959⟩,⟨false,10963⟩⟩, ⟨⟨false,1345⟩,⟨false,1348⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1156684097987⟩,⟨false,1157011848129⟩⟩, [
        ⟨⟨false,1150469280994⟩,⟨false,1150800702913⟩⟩,
        ⟨⟨true,119082622325⟩,⟨true,118977524825⟩⟩,
        ⟨⟨false,12382274951⟩,⟨false,12401135433⟩⟩, ⟨⟨true,1299451833⟩,⟨true,1296589517⟩⟩,
        ⟨⟨false,136576515⟩,⟨false,136977608⟩⟩, ⟨⟨true,14521850⟩,⟨true,14468140⟩⟩,
        ⟨⟨false,1540958⟩,⟨false,1547972⟩⟩, ⟨⟨true,165874⟩,⟨true,164951⟩⟩,
        ⟨⟨false,17729⟩,⟨false,17873⟩⟩, ⟨⟨true,1955⟩,⟨true,1895⟩⟩,
        ⟨⟨false,184⟩,⟨false,233⟩⟩, ⟨⟨true,49⟩,⟨false,2⟩⟩], [
        ⟨⟨false,1156684097987⟩,⟨false,1157011848129⟩⟩,
        ⟨⟨true,119733479587⟩,⟨true,119628318357⟩⟩,
        ⟨⟨false,12450828450⟩,⟨false,12469745760⟩⟩, ⟨⟨true,1306725859⟩,⟨true,1303851906⟩⟩,
        ⟨⟨false,137350043⟩,⟨false,137753004⟩⟩, ⟨⟨true,14604938⟩,⟨true,14550946⟩⟩,
        ⟨⟨false,1549866⟩,⟨false,1556920⟩⟩, ⟨⟨true,166839⟩,⟨true,165917⟩⟩,
        ⟨⟨false,17833⟩,⟨false,17981⟩⟩, ⟨⟨true,1965⟩,⟨true,1908⟩⟩,
        ⟨⟨false,185⟩,⟨false,235⟩⟩, ⟨⟨true,49⟩,⟨false,2⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1954658406197⟩,⟨false,1955161489608⟩⟩, [
        ⟨⟨false,1946192906075⟩,⟨false,1946701776428⟩⟩,
        ⟨⟨true,178541043663⟩,⟨true,178373313444⟩⟩,
        ⟨⟨false,16870463867⟩,⟨false,16898150728⟩⟩, ⟨⟨true,1643580000⟩,⟨true,1639702773⟩⟩,
        ⟨⟨false,163094221⟩,⟨false,163602159⟩⟩, ⟨⟨true,16602813⟩,⟨true,16538352⟩⟩,
        ⟨⟨false,1704068⟩,⟨false,1712159⟩⟩, ⟨⟨true,178951⟩,⟨true,177898⟩⟩,
        ⟨⟨false,18744⟩,⟨false,18944⟩⟩, ⟨⟨true,2064⟩,⟨true,1955⟩⟩,
        ⟨⟨false,170⟩,⟨false,267⟩⟩, ⟨⟨true,81⟩,⟨false,18⟩⟩], [
        ⟨⟨false,1954658406197⟩,⟨false,1955161489608⟩⟩,
        ⟨⟨true,179363976649⟩,⟨true,179196171177⟩⟩,
        ⟨⟨false,16952315774⟩,⟨false,16980074701⟩⟩, ⟨⟨true,1651894638⟩,⟨true,1648003391⟩⟩,
        ⟨⟨false,163949559⟩,⟨false,164459655⟩⟩, ⟨⟨true,16692435⟩,⟨true,16627660⟩⟩,
        ⟨⟨false,1713498⟩,⟨false,1721633⟩⟩, ⟨⟨true,179960⟩,⟨true,178906⟩⟩,
        ⟨⟨false,18852⟩,⟨false,19055⟩⟩, ⟨⟨true,2074⟩,⟨true,1968⟩⟩,
        ⟨⟨false,171⟩,⟨false,269⟩⟩, ⟨⟨true,81⟩,⟨false,18⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2489035318404⟩,⟨false,2489622128148⟩⟩, [
        ⟨⟨false,2479992802175⟩,⟨false,2480586308498⟩⟩,
        ⟨⟨true,202958681810⟩,⟨true,202753641432⟩⟩,
        ⟨⟨false,18021115123⟩,⟨false,18052347773⟩⟩, ⟨⟨true,1699747207⟩,⟨true,1695601669⟩⟩,
        ⟨⟨false,165877965⟩,⟨false,166404540⟩⟩, ⟨⟨true,16745619⟩,⟨true,16679891⟩⟩,
        ⟨⟨false,1711373⟩,⟨false,1719583⟩⟩, ⟨⟨true,179364⟩,⟨true,178260⟩⟩,
        ⟨⟨false,18744⟩,⟨false,18992⟩⟩, ⟨⟨true,2096⟩,⟨true,1939⟩⟩,
        ⟨⟨false,154⟩,⟨false,299⟩⟩, ⟨⟨true,113⟩,⟨false,34⟩⟩], [
        ⟨⟨false,2489035318404⟩,⟨false,2489622128148⟩⟩,
        ⟨⟨true,203809652124⟩,⟨true,203604530367⟩⟩,
        ⟨⟨false,18104362984⟩,⟨false,18135670688⟩⟩, ⟨⟨true,1708133126⟩,⟨true,1703973274⟩⟩,
        ⟨⟨false,166736978⟩,⟨false,167265729⟩⟩, ⟨⟨true,16835436⟩,⟨true,16769390⟩⟩,
        ⟨⟨false,1720813⟩,⟨false,1729067⟩⟩, ⟨⟨true,180374⟩,⟨true,179268⟩⟩,
        ⟨⟨false,18852⟩,⟨false,19103⟩⟩, ⟨⟨true,2106⟩,⟨true,1952⟩⟩,
        ⟨⟨false,155⟩,⟨false,301⟩⟩, ⟨⟨true,113⟩,⟨false,34⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2836404318617⟩,⟨false,2837023859252⟩⟩, [
        ⟨⟨false,2827301925826⟩,⟨false,2827928329761⟩⟩,
        ⟨⟨true,208714922457⟩,⟨true,208487379104⟩⟩,
        ⟨⟨false,18140214738⟩,⟨false,18172387362⟩⟩, ⟨⟨true,1702521212⟩,⟨true,1698342119⟩⟩,
        ⟨⟨false,165944675⟩,⟨false,166472444⟩⟩, ⟨⟨true,16747364⟩,⟨true,16681557⟩⟩,
        ⟨⟨false,1711396⟩,⟨false,1719655⟩⟩, ⟨⟨true,179396⟩,⟨true,178244⟩⟩,
        ⟨⟨false,18728⟩,⟨false,19024⟩⟩, ⟨⟨true,2128⟩,⟨true,1923⟩⟩,
        ⟨⟨false,138⟩,⟨false,331⟩⟩, ⟨⟨true,145⟩,⟨false,50⟩⟩], [
        ⟨⟨false,2836404318617⟩,⟨false,2837023859252⟩⟩,
        ⟨⟨true,209567273077⟩,⟨true,209339645366⟩⟩,
        ⟨⟨false,18223496131⟩,⟨false,18255744061⟩⟩, ⟨⟨true,1710907989⟩,⟨true,1706714572⟩⟩,
        ⟨⟨false,166803709⟩,⟨false,167333655⟩⟩, ⟨⟨true,16837182⟩,⟨true,16771057⟩⟩,
        ⟨⟨false,1720836⟩,⟨false,1729139⟩⟩, ⟨⟨true,180406⟩,⟨true,179252⟩⟩,
        ⟨⟨false,18836⟩,⟨false,19135⟩⟩, ⟨⟨true,2138⟩,⟨true,1936⟩⟩,
        ⟨⟨false,139⟩,⟨false,333⟩⟩, ⟨⟨true,145⟩,⟨false,50⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,3055586240981⟩,⟨false,3056227262025⟩⟩, [
        ⟨⟨false,3046457967228⟩,⟨false,3047105968744⟩⟩,
        ⟨⟨true,205913922609⟩,⟨true,205672459870⟩⟩,
        ⟨⟨false,18191657570⟩,⟨false,18224221842⟩⟩, ⟨⟨true,1701442318⟩,⟨true,1697250648⟩⟩,
        ⟨⟨false,165968974⟩,⟨false,166497184⟩⟩, ⟨⟨true,16746810⟩,⟨true,16680948⟩⟩,
        ⟨⟨false,1711390⟩,⟨false,1719698⟩⟩, ⟨⟨true,179412⟩,⟨true,178212⟩⟩,
        ⟨⟨false,18712⟩,⟨false,19056⟩⟩, ⟨⟨true,2144⟩,⟨true,1891⟩⟩,
        ⟨⟨false,122⟩,⟨false,363⟩⟩, ⟨⟨true,161⟩,⟨false,82⟩⟩], [
        ⟨⟨false,3055586240981⟩,⟨false,3056227262025⟩⟩,
        ⟨⟨true,206765728938⟩,⟨true,206524185105⟩⟩,
        ⟨⟨false,18274951197⟩,⟨false,18307590830⟩⟩, ⟨⟨true,1709828806⟩,⟨true,1705622809⟩⟩,
        ⟨⟨false,166828017⟩,⟨false,167358403⟩⟩, ⟨⟨true,16836628⟩,⟨true,16770448⟩⟩,
        ⟨⟨false,1720830⟩,⟨false,1729182⟩⟩, ⟨⟨true,180422⟩,⟨true,179220⟩⟩,
        ⟨⟨false,18820⟩,⟨false,19167⟩⟩, ⟨⟨true,2154⟩,⟨true,1904⟩⟩,
        ⟨⟨false,123⟩,⟨false,365⟩⟩, ⟨⟨true,161⟩,⟨false,82⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩,
        ⟨⟨true,144⟩,⟨false,96⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,3189827554434⟩,⟨false,3190492656196⟩⟩, [
        ⟨⟨false,3180573945580⟩,⟨false,3181246334166⟩⟩,
        ⟨⟨true,200238288509⟩,⟨true,199987958369⟩⟩,
        ⟨⟨false,18441550067⟩,⟨false,18474787293⟩⟩, ⟨⟨true,1690033530⟩,⟨true,1685795350⟩⟩,
        ⟨⟨false,166506808⟩,⟨false,167038160⟩⟩, ⟨⟨true,16720761⟩,⟨true,16654667⟩⟩,
        ⟨⟨false,1712662⟩,⟨false,1721027⟩⟩, ⟨⟨true,179370⟩,⟨true,178122⟩⟩,
        ⟨⟨false,18696⟩,⟨false,19088⟩⟩, ⟨⟨true,2160⟩,⟨true,1859⟩⟩,
        ⟨⟨false,106⟩,⟨false,395⟩⟩, ⟨⟨true,177⟩,⟨false,114⟩⟩], [
        ⟨⟨false,3189827554434⟩,⟨false,3190492656196⟩⟩,
        ⟨⟨true,201084371499⟩,⟨true,200833968373⟩⟩,
        ⟨⟨false,18525113635⟩,⟨false,18558426070⟩⟩, ⟨⟨true,1698406939⟩,⟨true,1694154404⟩⟩,
        ⟨⟨false,167366502⟩,⟨false,167900030⟩⟩, ⟨⟨true,16810546⟩,⟨true,16744133⟩⟩,
        ⟨⟨false,1722105⟩,⟨false,1730511⟩⟩, ⟨⟨true,180380⟩,⟨true,179130⟩⟩,
        ⟨⟨false,18804⟩,⟨false,19199⟩⟩, ⟨⟨true,2170⟩,⟨true,1872⟩⟩,
        ⟨⟨false,107⟩,⟨false,397⟩⟩, ⟨⟨true,177⟩,⟨false,114⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩,
        ⟨⟨true,160⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,3269636569629⟩,⟨false,3270322591249⟩⟩, [
        ⟨⟨false,3260172913912⟩,⟨false,3260866518523⟩⟩,
        ⟨⟨true,194504365281⟩,⟨true,194248264075⟩⟩,
        ⟨⟨false,18860390287⟩,⟨false,18894375531⟩⟩, ⟨⟨true,1659015794⟩,⟨true,1654701086⟩⟩,
        ⟨⟨false,168834187⟩,⟨false,169373309⟩⟩, ⟨⟨true,16543949⟩,⟨true,16477054⟩⟩,
        ⟨⟨false,1726237⟩,⟨false,1734712⟩⟩, ⟨⟨true,178338⟩,⟨true,177036⟩⟩,
        ⟨⟨false,18755⟩,⟨false,19196⟩⟩, ⟨⟨true,2175⟩,⟨true,1826⟩⟩, ⟨⟨false,90⟩,⟨false,427⟩⟩,
        ⟨⟨true,193⟩,⟨false,146⟩⟩], [
        ⟨⟨false,3269636569629⟩,⟨false,3270322591249⟩⟩,
        ⟨⟨true,195334893787⟩,⟨true,195078728231⟩⟩,
        ⟨⟨false,18945121188⟩,⟨false,18979181648⟩⟩, ⟨⟨true,1667300494⟩,⟨true,1662971373⟩⟩,
        ⟨⟨false,169700700⟩,⟨false,170242013⟩⟩, ⟨⟨true,16633203⟩,⟨true,16565992⟩⟩,
        ⟨⟨false,1735721⟩,⟨false,1744238⟩⟩, ⟨⟨true,179345⟩,⟨true,178041⟩⟩,
        ⟨⟨false,18864⟩,⟨false,19307⟩⟩, ⟨⟨true,2185⟩,⟨true,1839⟩⟩, ⟨⟨false,91⟩,⟨false,429⟩⟩,
        ⟨⟨true,193⟩,⟨false,146⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩, ⟨⟨true,176⟩,⟨false,160⟩⟩,
        ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,3315694239195⟩,⟨false,3316396207149⟩⟩, [
        ⟨⟨false,3305990008769⟩,⟨false,3306699771292⟩⟩,
        ⟨⟨true,189834530789⟩,⟨true,189574632945⟩⟩,
        ⟨⟨false,19339699315⟩,⟨false,19374355908⟩⟩, ⟨⟨true,1609471207⟩,⟨true,1605060785⟩⟩,
        ⟨⟨false,173991208⟩,⟨false,174542870⟩⟩, ⟨⟨true,16003549⟩,⟨true,15934977⟩⟩,
        ⟨⟨false,1783228⟩,⟨false,1791942⟩⟩, ⟨⟨true,172307⟩,⟨true,170936⟩⟩,
        ⟨⟨false,19377⟩,⟨false,19867⟩⟩, ⟨⟨true,2128⟩,⟨true,1731⟩⟩, ⟨⟨false,75⟩,⟨false,460⟩⟩,
        ⟨⟨true,209⟩,⟨false,178⟩⟩], [
        ⟨⟨false,3315694239195⟩,⟨false,3316396207149⟩⟩,
        ⟨⟨true,190640192324⟩,⟨true,190380236085⟩⟩,
        ⟨⟨false,19427018690⟩,⟨false,19461751144⟩⟩, ⟨⟨true,1617484618⟩,⟨true,1613059604⟩⟩,
        ⟨⟨false,174886341⟩,⟨false,175440230⟩⟩, ⟨⟨true,16089764⟩,⟨true,16020868⟩⟩,
        ⟨⟨false,1793035⟩,⟨false,1801794⟩⟩, ⟨⟨true,173281⟩,⟨true,171906⟩⟩,
        ⟨⟨false,19490⟩,⟨false,19983⟩⟩, ⟨⟨true,2138⟩,⟨true,1744⟩⟩, ⟨⟨false,76⟩,⟨false,462⟩⟩,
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
    ⟨true, ⟨⟨false,3102137053885⟩,⟨false,3103454089590⟩⟩, [
        ⟨⟨false,3084672004795⟩,⟨false,3085995710791⟩⟩,
        ⟨⟨true,326958769386⟩,⟨true,326604677659⟩⟩,
        ⟨⟨false,34791617610⟩,⟨false,34853666599⟩⟩, ⟨⟨true,3737392388⟩,⟨true,3727971236⟩⟩,
        ⟨⟨false,401707797⟩,⟨false,403039691⟩⟩, ⟨⟨true,43698893⟩,⟨true,43518300⟩⟩,
        ⟨⟨false,4738428⟩,⟨false,4762286⟩⟩, ⟨⟨true,521515⟩,⟨true,518395⟩⟩,
        ⟨⟨false,56955⟩,⟨false,57384⟩⟩, ⟨⟨true,6358⟩,⟨true,6268⟩⟩,
        ⟨⟨false,672⟩,⟨false,726⟩⟩, ⟨⟨true,102⟩,⟨true,54⟩⟩], [
        ⟨⟨false,3102137053885⟩,⟨false,3103454089590⟩⟩,
        ⟨⟨true,328830910152⟩,⟨true,328476140849⟩⟩,
        ⟨⟨false,34993283534⟩,⟨false,35055564097⟩⟩, ⟨⟨true,3759283390⟩,⟨true,3749819039⟩⟩,
        ⟨⟨false,404086743⟩,⟨false,405425417⟩⟩, ⟨⟨true,43960151⟩,⟨true,43778579⟩⟩,
        ⟨⟨false,4767027⟩,⟨false,4791027⟩⟩, ⟨⟨true,524691⟩,⟨true,521552⟩⟩,
        ⟨⟨false,57306⟩,⟨false,57736⟩⟩, ⟨⟨true,6395⟩,⟨true,6306⟩⟩,
        ⟨⟨false,677⟩,⟨false,732⟩⟩, ⟨⟨true,103⟩,⟨true,54⟩⟩, ⟨⟨true,13⟩,⟨false,37⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,4729970943172⟩,⟨false,4731863549686⟩⟩, [
        ⟨⟨false,4707650888131⟩,⟨false,4709553579497⟩⟩,
        ⟨⟨true,451729196665⟩,⟨true,451217232255⟩⟩,
        ⟨⟨false,44472159521⟩,⟨false,44556052757⟩⟩, ⟨⟨true,4500289500⟩,⟨true,4488340193⟩⟩,
        ⟨⟨false,462046925⟩,⟨false,463648708⟩⟩, ⟨⟨true,48560044⟩,⟨true,48351865⟩⟩,
        ⟨⟨false,5128962⟩,⟨false,5155588⟩⟩, ⟨⟨true,553603⟩,⟨true,550182⟩⟩,
        ⟨⟨false,59543⟩,⟨false,60037⟩⟩, ⟨⟨true,6600⟩,⟨true,6459⟩⟩,
        ⟨⟨false,668⟩,⟨false,771⟩⟩, ⟨⟨true,134⟩,⟨true,38⟩⟩], [
        ⟨⟨false,4729970943172⟩,⟨false,4731863549686⟩⟩,
        ⟨⟨true,453982831265⟩,⟨true,453470047295⟩⟩,
        ⟨⟨false,44704088489⟩,⟨false,44788259300⟩⟩, ⟨⟨true,4524611496⟩,⟨true,4512612344⟩⟩,
        ⟨⟨false,464621765⟩,⟨false,466231113⟩⟩, ⟨⟨true,48837339⟩,⟨true,48628097⟩⟩,
        ⟨⟨false,5158869⟩,⟨false,5185647⟩⟩, ⟨⟨true,556888⟩,⟨true,553447⟩⟩,
        ⟨⟨false,59904⟩,⟨false,60396⟩⟩, ⟨⟨true,6637⟩,⟨true,6497⟩⟩,
        ⟨⟨false,673⟩,⟨false,777⟩⟩, ⟨⟨true,135⟩,⟨true,38⟩⟩, ⟨⟨true,29⟩,⟨false,69⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,5556313266267⟩,⟨false,5558440008801⟩⟩, [
        ⟨⟨false,5533033778650⟩,⟨false,5535171824722⟩⟩,
        ⟨⟨true,490925788877⟩,⟨true,490344478120⟩⟩,
        ⟨⟨false,46385282430⟩,⟨false,46475743784⟩⟩, ⟨⟨true,4596892297⟩,⟨true,4584437534⟩⟩,
        ⟨⟨false,466985842⟩,⟨false,468623485⟩⟩, ⟨⟨true,48821252⟩,⟨true,48610600⟩⟩,
        ⟨⟨false,5142716⟩,⟨false,5169541⟩⟩, ⟨⟨true,554379⟩,⟨true,550903⟩⟩,
        ⟨⟨false,59563⟩,⟨false,60105⟩⟩, ⟨⟨true,6632⟩,⟨true,6443⟩⟩,
        ⟨⟨false,652⟩,⟨false,803⟩⟩, ⟨⟨true,166⟩,⟨true,22⟩⟩], [
        ⟨⟨false,5556313266267⟩,⟨false,5558440008801⟩⟩,
        ⟨⟨true,493227645635⟩,⟨true,492645485957⟩⟩,
        ⟨⟨false,46619688304⟩,⟨false,46710433718⟩⟩, ⟨⟨true,4621344683⟩,⟨true,4608839456⟩⟩,
        ⟨⟨false,469567591⟩,⟨false,471212845⟩⟩, ⟨⟨true,49098925⟩,⟨true,48887206⟩⟩,
        ⟨⟨false,5172646⟩,⟨false,5199619⟩⟩, ⟨⟨true,557664⟩,⟨true,554168⟩⟩,
        ⟨⟨false,59924⟩,⟨false,60464⟩⟩, ⟨⟨true,6669⟩,⟨true,6481⟩⟩,
        ⟨⟨false,657⟩,⟨false,809⟩⟩, ⟨⟨true,167⟩,⟨true,22⟩⟩, ⟨⟨true,45⟩,⟨false,101⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,5962111944105⟩,⟨false,5964325460854⟩⟩, [
        ⟨⟨false,5938753500832⟩,⟨false,5940978503920⟩⟩,
        ⟨⟨true,498160751838⟩,⟨true,497549046576⟩⟩,
        ⟨⟨false,46542331145⟩,⟨false,46634104368⟩⟩, ⟨⟨true,4600699651⟩,⟨true,4588196307⟩⟩,
        ⟨⟨false,467080616⟩,⟨false,468720026⟩⟩, ⟨⟨true,48823805⟩,⟨true,48613055⟩⟩,
        ⟨⟨false,5142763⟩,⟨false,5169636⟩⟩, ⟨⟨true,554411⟩,⟨true,550887⟩⟩,
        ⟨⟨false,59547⟩,⟨false,60137⟩⟩, ⟨⟨true,6664⟩,⟨true,6427⟩⟩,
        ⟨⟨false,636⟩,⟨false,835⟩⟩, ⟨⟨true,198⟩,⟨true,6⟩⟩], [
        ⟨⟨false,5962111944105⟩,⟨false,5964325460854⟩⟩,
        ⟨⟨true,500464503006⟩,⟨true,499851943670⟩⟩,
        ⟨⟨false,46776784663⟩,⟨false,46868842327⟩⟩, ⟨⟨true,4625153295⟩,⟨true,4612599470⟩⟩,
        ⟨⟨false,469662397⟩,⟨false,471309420⟩⟩, ⟨⟨true,49101480⟩,⟨true,48889662⟩⟩,
        ⟨⟨false,5172693⟩,⟨false,5199714⟩⟩, ⟨⟨true,557696⟩,⟨true,554152⟩⟩,
        ⟨⟨false,59908⟩,⟨false,60496⟩⟩, ⟨⟨true,6701⟩,⟨true,6465⟩⟩,
        ⟨⟨false,641⟩,⟨false,841⟩⟩, ⟨⟨true,199⟩,⟨true,6⟩⟩, ⟨⟨true,61⟩,⟨false,133⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,6154884677187⟩,⟨false,6157140615338⟩⟩, [
        ⟨⟨false,6131504958126⟩,⟨false,6133772493083⟩⟩,
        ⟨⟨true,495830630029⟩,⟨true,495205379146⟩⟩,
        ⟨⟨false,46584600677⟩,⟨false,46676707070⟩⟩, ⟨⟨true,4599816046⟩,⟨true,4587302305⟩⟩,
        ⟨⟨false,467100555⟩,⟨false,468740332⟩⟩, ⟨⟨true,48823353⟩,⟨true,48612549⟩⟩,
        ⟨⟨false,5142755⟩,⟨false,5169676⟩⟩, ⟨⟨true,554428⟩,⟨true,550856⟩⟩,
        ⟨⟨false,59531⟩,⟨false,60169⟩⟩, ⟨⟨true,6681⟩,⟨true,6396⟩⟩,
        ⟨⟨false,620⟩,⟨false,867⟩⟩, ⟨⟨true,215⟩,⟨false,25⟩⟩], [
        ⟨⟨false,6154884677187⟩,⟨false,6157140615338⟩⟩,
        ⟨⟨true,498133935444⟩,⟨true,497507833076⟩⟩,
        ⟨⟨false,46819064249⟩,⟨false,46911455098⟩⟩, ⟨⟨true,4624269450⟩,⟨true,4611705226⟩⟩,
        ⟨⟨false,469682340⟩,⟨false,471329733⟩⟩, ⟨⟨true,49101028⟩,⟨true,48889156⟩⟩,
        ⟨⟨false,5172685⟩,⟨false,5199754⟩⟩, ⟨⟨true,557713⟩,⟨true,554121⟩⟩,
        ⟨⟨false,59892⟩,⟨false,60528⟩⟩, ⟨⟨true,6718⟩,⟨true,6434⟩⟩,
        ⟨⟨false,625⟩,⟨false,873⟩⟩, ⟨⟨true,216⟩,⟨false,25⟩⟩, ⟨⟨true,77⟩,⟨false,165⟩⟩,
        ⟨⟨true,145⟩,⟨false,95⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,6243469660037⟩,⟨false,6245754280870⟩⟩, [
        ⟨⟨false,6220007300636⟩,⟨false,6222303738884⟩⟩,
        ⟨⟨true,492089303984⟩,⟨true,491457831248⟩⟩,
        ⟨⟨false,46749327613⟩,⟨false,46841921439⟩⟩, ⟨⟨true,4592280986⟩,⟨true,4579736208⟩⟩,
        ⟨⟨false,467457148⟩,⟨false,469099002⟩⟩, ⟨⟨true,48805984⟩,⟨true,48595017⟩⟩,
        ⟨⟨false,5143599⟩,⟨false,5170577⟩⟩, ⟨⟨true,554406⟩,⟨true,550786⟩⟩,
        ⟨⟨false,59515⟩,⟨false,60201⟩⟩, ⟨⟨true,6697⟩,⟨true,6364⟩⟩,
        ⟨⟨false,604⟩,⟨false,899⟩⟩, ⟨⟨true,231⟩,⟨false,57⟩⟩], [
        ⟨⟨false,6243469660037⟩,⟨false,6245754280870⟩⟩,
        ⟨⟨true,494388829590⟩,⟨true,493756510056⟩⟩,
        ⟨⟨false,46983970157⟩,⟨false,47076848344⟩⟩, ⟨⟨true,4616725661⟩,⟨true,4604130393⟩⟩,
        ⟨⟨false,470039368⟩,⟨false,471688840⟩⟩, ⟨⟨true,49083637⟩,⟨true,48871602⟩⟩,
        ⟨⟨false,5173532⟩,⟨false,5200655⟩⟩, ⟨⟨true,557691⟩,⟨true,554051⟩⟩,
        ⟨⟨false,59876⟩,⟨false,60560⟩⟩, ⟨⟨true,6734⟩,⟨true,6402⟩⟩,
        ⟨⟨false,609⟩,⟨false,905⟩⟩, ⟨⟨true,232⟩,⟨false,57⟩⟩, ⟨⟨true,93⟩,⟨false,197⟩⟩,
        ⟨⟨true,161⟩,⟨false,127⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,6282849576310⟩,⟨false,6285151107743⟩⟩, [
        ⟨⟨false,6259281585989⟩,⟨false,6261595088843⟩⟩,
        ⟨⟨true,489233355252⟩,⟨true,488598911202⟩⟩,
        ⟨⟨false,46959934602⟩,⟨false,47052931452⟩⟩, ⟨⟨true,4576530010⟩,⟨true,4563942948⟩⟩,
        ⟨⟨false,468651395⟩,⟨false,470297326⟩⟩, ⟨⟨true,48714263⟩,⟨true,48502866⟩⟩,
        ⟨⟨false,5150713⟩,⟨false,5177771⟩⟩, ⟨⟨true,553867⟩,⟨true,550199⟩⟩,
        ⟨⟨false,59535⟩,⟨false,60269⟩⟩, ⟨⟨true,6713⟩,⟨true,6332⟩⟩,
        ⟨⟨false,588⟩,⟨false,931⟩⟩, ⟨⟨true,247⟩,⟨false,89⟩⟩], [
        ⟨⟨false,6282849576310⟩,⟨false,6285151107743⟩⟩,
        ⟨⟨true,491524981067⟩,⟨true,490889694689⟩⟩,
        ⟨⟨false,47195176126⟩,⟨false,47288457448⟩⟩, ⟨⟨true,4600928665⟩,⟨true,4588291079⟩⟩,
        ⟨⟨false,471237196⟩,⟨false,472890748⟩⟩, ⟨⟨true,48991634⟩,⟨true,48779167⟩⟩,
        ⟨⟨false,5180667⟩,⟨false,5207873⟩⟩, ⟨⟨true,557152⟩,⟨true,553462⟩⟩,
        ⟨⟨false,59896⟩,⟨false,60628⟩⟩, ⟨⟨true,6750⟩,⟨true,6370⟩⟩,
        ⟨⟨false,593⟩,⟨false,937⟩⟩, ⟨⟨true,248⟩,⟨false,89⟩⟩, ⟨⟨true,109⟩,⟨false,229⟩⟩,
        ⟨⟨true,177⟩,⟨false,159⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,6299784745926⟩,⟨false,6302095370987⟩⟩, [
        ⟨⟨false,6276125699195⟩,⟨false,6278448372240⟩⟩,
        ⟨⟨true,487491497942⟩,⟨true,486855420179⟩⟩,
        ⟨⟨false,47141333251⟩,⟨false,47234597262⟩⟩, ⟨⟨true,4557504339⟩,⟨true,4544877690⟩⟩,
        ⟨⟨false,470661141⟩,⟨false,472312394⟩⟩, ⟨⟨true,48500479⟩,⟨true,48288379⟩⟩,
        ⟨⟨false,5173593⟩,⟨false,5200780⟩⟩, ⟨⟨true,551421⟩,⟨true,547696⟩⟩,
        ⟨⟨false,59782⟩,⟨false,60564⟩⟩, ⟨⟨true,6709⟩,⟨true,6280⟩⟩,
        ⟨⟨false,572⟩,⟨false,963⟩⟩, ⟨⟨true,263⟩,⟨false,121⟩⟩], [
        ⟨⟨false,6299784745926⟩,⟨false,6302095370987⟩⟩,
        ⟨⟨true,489773572580⟩,⟨true,489136655748⟩⟩,
        ⟨⟨false,47377583658⟩,⟨false,47471132530⟩⟩, ⟨⟨true,4581795663⟩,⟨true,4569118396⟩⟩,
        ⟨⟨false,473258439⟩,⟨false,474917329⟩⟩, ⟨⟨true,48776609⟩,⟨true,48563439⟩⟩,
        ⟨⟨false,5203680⟩,⟨false,5231016⟩⟩, ⟨⟨true,554691⟩,⟨true,550944⟩⟩,
        ⟨⟨false,60143⟩,⟨false,60923⟩⟩, ⟨⟨true,6746⟩,⟨true,6318⟩⟩,
        ⟨⟨false,577⟩,⟨false,969⟩⟩, ⟨⟨true,264⟩,⟨false,121⟩⟩, ⟨⟨true,125⟩,⟨false,261⟩⟩,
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
        (hz : (⟨⟨true,285450134134⟩,⟨true,274877906944⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 2 bands d0 d1 θ :=
    enclose (p := 2) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,285450134134⟩,⟨true,274877906944⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA112) (ab := accB112)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z38B1
