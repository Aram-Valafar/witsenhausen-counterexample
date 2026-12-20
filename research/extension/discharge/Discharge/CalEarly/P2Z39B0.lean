import Discharge.CalEarly.P2Z39D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z39B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P2Z39D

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

private def midA : Iv := ⟨⟨false,14699187174150⟩,⟨false,14701265835181⟩⟩
private def halfA : Iv := ⟨⟨false,3796864325597⟩,⟨false,3796912149060⟩⟩
private def midB : Iv := ⟨⟨false,22505590250043⟩,⟨false,22507784762068⟩⟩
private def halfB : Iv := ⟨⟨false,4009538750292⟩,⟨false,4009606777831⟩⟩
private def midDiff : Iv := ⟨⟨true,7806518926888⟩,⟨true,7806403075891⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3888006697194⟩,⟨true,3887946963388⟩⟩,
    ⟨⟨false,129406282963⟩,⟨false,129406710130⟩⟩, ⟨⟨false,819058752⟩,⟨false,819156754⟩⟩,
    ⟨⟨true,15712746⟩,⟨true,15711723⟩⟩, ⟨⟨true,773830⟩,⟨true,773762⟩⟩,
    ⟨⟨false,14982⟩,⟨false,14988⟩⟩, ⟨⟨false,814⟩,⟨false,817⟩⟩, ⟨⟨true,10⟩,⟨true,8⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3887946036642⟩,⟨false,3888007656416⟩⟩,
    ⟨⟨false,131966955116⟩,⟨false,131967948145⟩⟩, ⟨⟨false,1171758061⟩,⟨false,1171855862⟩⟩,
    ⟨⟨true,13623088⟩,⟨true,13622954⟩⟩, ⟨⟨true,1040207⟩,⟨true,1040107⟩⟩,
    ⟨⟨false,10958⟩,⟨false,10962⟩⟩, ⟨⟨false,1345⟩,⟨false,1348⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1156968653891⟩,⟨false,1157296503879⟩⟩, [
        ⟨⟨false,1150758717624⟩,⟨false,1151090242938⟩⟩,
        ⟨⟨true,119050609604⟩,⟨true,118945460583⟩⟩,
        ⟨⟨false,12372570361⟩,⟨false,12391432938⟩⟩, ⟨⟨true,1297776256⟩,⟨true,1294914930⟩⟩,
        ⟨⟨false,136331596⟩,⟨false,136732357⟩⟩, ⟨⟨true,14488657⟩,⟨true,14435011⟩⟩,
        ⟨⟨false,1536673⟩,⟨false,1543675⟩⟩, ⟨⟨true,165333⟩,⟨true,164413⟩⟩,
        ⟨⟨false,17664⟩,⟨false,17809⟩⟩, ⟨⟨true,1946⟩,⟨true,1888⟩⟩,
        ⟨⟨false,182⟩,⟨false,233⟩⟩, ⟨⟨true,49⟩,⟨false,2⟩⟩], [
        ⟨⟨false,1156968653891⟩,⟨false,1157296503879⟩⟩,
        ⟨⟨true,119700625036⟩,⟨true,119595412549⟩⟩,
        ⟨⟨false,12441000817⟩,⟨false,12459920148⟩⟩, ⟨⟨true,1305033629⟩,⟨true,1302160682⟩⟩,
        ⟨⟨false,137102966⟩,⟨false,137505598⟩⟩, ⟨⟨true,14571468⟩,⟨true,14517555⟩⟩,
        ⟨⟨false,1545549⟩,⟨false,1552586⟩⟩, ⟨⟨true,166296⟩,⟨true,165373⟩⟩,
        ⟨⟨false,17766⟩,⟨false,17913⟩⟩, ⟨⟨true,1957⟩,⟨true,1899⟩⟩,
        ⟨⟨false,184⟩,⟨false,234⟩⟩, ⟨⟨true,49⟩,⟨false,2⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1955084527426⟩,⟨false,1955587756217⟩⟩, [
        ⟨⟨false,1946626710171⟩,⟨false,1947135730435⟩⟩,
        ⟨⟨true,178476940337⟩,⟨true,178309127418⟩⟩,
        ⟨⟨false,16855171754⟩,⟨false,16882859870⟩⟩, ⟨⟨true,1641240541⟩,⟨true,1637365056⟩⟩,
        ⟨⟨false,162780196⟩,⟨false,163287655⟩⟩, ⟨⟨true,16562838⟩,⟨true,16498462⟩⟩,
        ⟨⟨false,1699144⟩,⟨false,1707218⟩⟩, ⟨⟨true,178353⟩,⟨true,177301⟩⟩,
        ⟨⟨false,18674⟩,⟨false,18873⟩⟩, ⟨⟨true,2055⟩,⟨true,1947⟩⟩,
        ⟨⟨false,168⟩,⟨false,267⟩⟩, ⟨⟨true,81⟩,⟨false,18⟩⟩], [
        ⟨⟨false,1955084527426⟩,⟨false,1955587756217⟩⟩,
        ⟨⟨true,179298698860⟩,⟨true,179130811019⟩⟩,
        ⟨⟨false,16936865961⟩,⟨false,16964626043⟩⟩, ⟨⟨true,1649535131⟩,⟨true,1645645650⟩⟩,
        ⟨⟨false,163633057⟩,⟨false,164142672⟩⟩, ⟨⟨true,16652149⟩,⟨true,16587478⟩⟩,
        ⟨⟨false,1708538⟩,⟨false,1716653⟩⟩, ⟨⟨true,179358⟩,⟨true,178302⟩⟩,
        ⟨⟨false,18779⟩,⟨false,18982⟩⟩, ⟨⟨true,2066⟩,⟨true,1959⟩⟩,
        ⟨⟨false,170⟩,⟨false,268⟩⟩, ⟨⟨true,81⟩,⟨false,18⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2489519186386⟩,⟨false,2490106161040⟩⟩, [
        ⟨⟨false,2480485606128⟩,⟨false,2481079281636⟩⟩,
        ⟨⟨true,202868491552⟩,⟨true,202663349438⟩⟩,
        ⟨⟨false,18003320953⟩,⟨false,18034552981⟩⟩, ⟨⟨true,1697227467⟩,⟨true,1693084096⟩⟩,
        ⟨⟨false,165552205⟩,⟨false,166078252⟩⟩, ⟨⟨true,16704905⟩,⟨true,16639268⟩⟩,
        ⟨⟨false,1706404⟩,⟨false,1714593⟩⟩, ⟨⟨true,178763⟩,⟨true,177659⟩⟩,
        ⟨⟨false,18674⟩,⟨false,18921⟩⟩, ⟨⟨true,2087⟩,⟨true,1931⟩⟩,
        ⟨⟨false,152⟩,⟨false,299⟩⟩, ⟨⟨true,113⟩,⟨false,34⟩⟩], [
        ⟨⟨false,2489519186386⟩,⟨false,2490106161040⟩⟩,
        ⟨⟨true,203718197271⟩,⟨true,203512974121⟩⟩,
        ⟨⟨false,18086405228⟩,⟨false,18117712207⟩⟩, ⟨⟨true,1705592973⟩,⟨true,1701435310⟩⟩,
        ⟨⟨false,166408713⟩,⟨false,166936943⟩⟩, ⟨⟨true,16794408⟩,⟨true,16728474⟩⟩,
        ⟨⟨false,1715808⟩,⟨false,1724038⟩⟩, ⟨⟨true,179769⟩,⟨true,178660⟩⟩,
        ⟨⟨false,18779⟩,⟨false,19030⟩⟩, ⟨⟨true,2098⟩,⟨true,1943⟩⟩,
        ⟨⟨false,154⟩,⟨false,300⟩⟩, ⟨⟨true,113⟩,⟨false,34⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2836901380985⟩,⟨false,2837521095100⟩⟩, [
        ⟨⟨false,2827808231923⟩,⟨false,2828434812998⟩⟩,
        ⟨⟨true,208606205352⟩,⟨true,208378548657⟩⟩,
        ⟨⟨false,18121806803⟩,⟨false,18153976830⟩⟩, ⟨⟨true,1699982183⟩,⟨true,1695805402⟩⟩,
        ⟨⟨false,165618326⟩,⟨false,166145563⟩⟩, ⟨⟨true,16706632⟩,⟨true,16640917⟩⟩,
        ⟨⟨false,1706427⟩,⟨false,1714664⟩⟩, ⟨⟨true,178795⟩,⟨true,177643⟩⟩,
        ⟨⟨false,18658⟩,⟨false,18953⟩⟩, ⟨⟨true,2119⟩,⟨true,1915⟩⟩,
        ⟨⟨false,136⟩,⟨false,331⟩⟩, ⟨⟨true,145⟩,⟨false,50⟩⟩], [
        ⟨⟨false,2836901380985⟩,⟨false,2837521095100⟩⟩,
        ⟨⟨true,209457281762⟩,⟨true,209229541063⟩⟩,
        ⟨⟨false,18204924316⟩,⟨false,18237169540⟩⟩, ⟨⟨true,1708348538⟩,⟨true,1704157454⟩⟩,
        ⟨⟨false,166474857⟩,⟨false,167004274⟩⟩, ⟨⟨true,16796135⟩,⟨true,16730123⟩⟩,
        ⟨⟨false,1715831⟩,⟨false,1724109⟩⟩, ⟨⟨true,179801⟩,⟨true,178644⟩⟩,
        ⟨⟨false,18763⟩,⟨false,19062⟩⟩, ⟨⟨true,2130⟩,⟨true,1927⟩⟩,
        ⟨⟨false,138⟩,⟨false,332⟩⟩, ⟨⟨true,145⟩,⟨false,50⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,3056076106844⟩,⟨false,3056717305458⟩⟩, [
        ⟨⟨false,3046956925006⟩,⟨false,3047605108595⟩⟩,
        ⟨⟨true,205793448706⟩,⟨true,205551865663⟩⟩,
        ⟨⟨false,18173551715⟩,⟨false,18206114679⟩⟩, ⟨⟨true,1698894945⟩,⟨true,1694705529⟩⟩,
        ⟨⟨false,165642857⟩,⟨false,166170543⟩⟩, ⟨⟨true,16706071⟩,⟨true,16640300⟩⟩,
        ⟨⟨false,1706422⟩,⟨false,1714707⟩⟩, ⟨⟨true,178811⟩,⟨true,177611⟩⟩,
        ⟨⟨false,18642⟩,⟨false,18985⟩⟩, ⟨⟨true,2135⟩,⟨true,1883⟩⟩,
        ⟨⟨false,120⟩,⟨false,363⟩⟩, ⟨⟨true,161⟩,⟨false,82⟩⟩], [
        ⟨⟨false,3056076106844⟩,⟨false,3056717305458⟩⟩,
        ⟨⟨true,206643976631⟩,⟨true,206402312861⟩⟩,
        ⟨⟨false,18256681579⟩,⟨false,18289319799⟩⟩, ⟨⟨true,1707261007⟩,⟨true,1703057283⟩⟩,
        ⟨⟨false,166499396⟩,⟨false,167029260⟩⟩, ⟨⟨true,16795574⟩,⟨true,16729506⟩⟩,
        ⟨⟨false,1715826⟩,⟨false,1724152⟩⟩, ⟨⟨true,179817⟩,⟨true,178612⟩⟩,
        ⟨⟨false,18747⟩,⟨false,19094⟩⟩, ⟨⟨true,2146⟩,⟨true,1895⟩⟩,
        ⟨⟨false,122⟩,⟨false,364⟩⟩, ⟨⟨true,161⟩,⟨false,82⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩,
        ⟨⟨true,144⟩,⟨false,96⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,3190303407020⟩,⟨false,3190968687001⟩⟩, [
        ⟨⟨false,3181058594764⟩,⟨false,3181731166661⟩⟩,
        ⟨⟨true,200111153052⟩,⟨true,199860698622⟩⟩,
        ⟨⟨false,18424033040⟩,⟨false,18457270193⟩⟩, ⟨⟨true,1687446695⟩,⟨true,1683210644⟩⟩,
        ⟨⟨false,166183113⟩,⟨false,166713951⟩⟩, ⟨⟨true,16679879⟩,⟨true,16613873⟩⟩,
        ⟨⟨false,1707702⟩,⟨false,1716043⟩⟩, ⟨⟨true,178769⟩,⟨true,177521⟩⟩,
        ⟨⟨false,18626⟩,⟨false,19017⟩⟩, ⟨⟨true,2151⟩,⟨true,1851⟩⟩,
        ⟨⟨false,104⟩,⟨false,395⟩⟩, ⟨⟨true,177⟩,⟨false,114⟩⟩], [
        ⟨⟨false,3190303407020⟩,⟨false,3190968687001⟩⟩,
        ⟨⟨true,200955937850⟩,⟨true,200705410817⟩⟩,
        ⟨⟨false,18507434055⟩,⟨false,18540746315⟩⟩, ⟨⟨true,1695799607⟩,⟨true,1691549221⟩⟩,
        ⟨⟨false,167040304⟩,⟨false,167573325⟩⟩, ⟨⟨true,16769346⟩,⟨true,16703045⟩⟩,
        ⟨⟨false,1717107⟩,⟨false,1725488⟩⟩, ⟨⟨true,179775⟩,⟨true,178522⟩⟩,
        ⟨⟨false,18731⟩,⟨false,19126⟩⟩, ⟨⟨true,2162⟩,⟨true,1863⟩⟩,
        ⟨⟨false,106⟩,⟨false,396⟩⟩, ⟨⟨true,177⟩,⟨false,114⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩,
        ⟨⟨true,160⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,3270098321451⟩,⟨false,3270784519609⟩⟩, [
        ⟨⟨false,3260643187400⟩,⟨false,3261336973991⟩⟩,
        ⟨⟨true,194373941682⟩,⟨true,194117714065⟩⟩,
        ⟨⟨false,18843420739⟩,⟨false,18877406804⟩⟩, ⟨⟨true,1656366254⟩,⟨true,1652053527⟩⟩,
        ⟨⟨false,168516820⟩,⟨false,169055447⟩⟩, ⟨⟨true,16502466⟩,⟨true,16435659⟩⟩,
        ⟨⟨false,1721330⟩,⟨false,1729783⟩⟩, ⟨⟨true,177731⟩,⟨true,176429⟩⟩,
        ⟨⟨false,18686⟩,⟨false,19125⟩⟩, ⟨⟨true,2166⟩,⟨true,1818⟩⟩, ⟨⟨false,88⟩,⟨false,427⟩⟩,
        ⟨⟨true,193⟩,⟨false,146⟩⟩], [
        ⟨⟨false,3270098321451⟩,⟨false,3270784519609⟩⟩,
        ⟨⟨true,195203140523⟩,⟨true,194946848962⟩⟩,
        ⟨⟨false,18927992264⟩,⟨false,18962053443⟩⟩, ⟨⟨true,1664630161⟩,⟨true,1660303031⟩⟩,
        ⟨⟨false,169380856⟩,⟨false,169921682⟩⟩, ⟨⟨true,16591401⟩,⟨true,16524298⟩⟩,
        ⟨⟨false,1730781⟩,⟨false,1739271⟩⟩, ⟨⟨true,178734⟩,⟨true,177427⟩⟩,
        ⟨⟨false,18791⟩,⟨false,19234⟩⟩, ⟨⟨true,2177⟩,⟨true,1830⟩⟩, ⟨⟨false,90⟩,⟨false,428⟩⟩,
        ⟨⟨true,193⟩,⟨false,146⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩, ⟨⟨true,176⟩,⟨false,160⟩⟩,
        ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,3316144489903⟩,⟨false,3316846631647⟩⟩, [
        ⟨⟨false,3306448586457⟩,⟨false,3307158528393⟩⟩,
        ⟨⟨true,189702803405⟩,⟨true,189442778111⟩⟩,
        ⟨⟨false,19323116291⟩,⟨false,19357774272⟩⟩, ⟨⟨true,1606755944⟩,⟨true,1602347365⟩⟩,
        ⟨⟨false,173683329⟩,⟨false,174234522⟩⟩, ⟨⟨true,15960797⟩,⟨true,15892308⟩⟩,
        ⟨⟨false,1778482⟩,⟨false,1787176⟩⟩, ⟨⟨true,171683⟩,⟨true,170308⟩⟩,
        ⟨⟨false,19309⟩,⟨false,19801⟩⟩, ⟨⟨true,2119⟩,⟨true,1723⟩⟩, ⟨⟨false,73⟩,⟨false,460⟩⟩,
        ⟨⟨true,209⟩,⟨false,178⟩⟩], [
        ⟨⟨false,3316144489903⟩,⟨false,3316846631647⟩⟩,
        ⟨⟨true,190507102219⟩,⟨true,190247018942⟩⟩,
        ⟨⟨false,19410281062⟩,⟨false,19445014799⟩⟩, ⟨⟨true,1614747921⟩,⟨true,1610324765⟩⟩,
        ⟨⟨false,174576066⟩,⟨false,175129492⟩⟩, ⟨⟨true,16046684⟩,⟨true,15977894⟩⟩,
        ⟨⟨false,1788261⟩,⟨false,1796992⟩⟩, ⟨⟨true,172649⟩,⟨true,171270⟩⟩,
        ⟨⟨false,19419⟩,⟨false,19915⟩⟩, ⟨⟨true,2130⟩,⟨true,1735⟩⟩, ⟨⟨false,75⟩,⟨false,461⟩⟩,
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
    ⟨true, ⟨⟨false,3103055298294⟩,⟨false,3104372835090⟩⟩, [
        ⟨⟨false,3085567031473⟩,⟨false,3086891208881⟩⟩,
        ⟨⟨true,327224027714⟩,⟨true,326870034246⟩⟩,
        ⟨⟨false,34837847348⟩,⟨false,34899894429⟩⟩, ⟨⟨true,3744253109⟩,⟨true,3734828425⟩⟩,
        ⟨⟨false,402649712⟩,⟨false,403982719⟩⟩, ⟨⟨true,43822957⟩,⟨true,43642124⟩⟩,
        ⟨⟨false,4754259⟩,⟨false,4778166⟩⟩, ⟨⟨true,523509⟩,⟨true,520382⟩⟩,
        ⟨⟨false,57200⟩,⟨false,57629⟩⟩, ⟨⟨true,6388⟩,⟨true,6298⟩⟩,
        ⟨⟨false,676⟩,⟨false,729⟩⟩, ⟨⟨true,102⟩,⟨true,54⟩⟩], [
        ⟨⟨false,3103055298294⟩,⟨false,3104372835090⟩⟩,
        ⟨⟨true,329099614975⟩,⟨true,328744940983⟩⟩,
        ⟨⟨false,35039986267⟩,⟨false,35102265379⟩⟩, ⟨⟨true,3766206373⟩,⟨true,3756738413⟩⟩,
        ⟨⟨false,405036606⟩,⟨false,406376411⟩⟩, ⟨⟨true,44085211⟩,⟨true,43903403⟩⟩,
        ⟨⟨false,4782987⟩,⟨false,4807028⟩⟩, ⟨⟨true,526701⟩,⟨true,523557⟩⟩,
        ⟨⟨false,57554⟩,⟨false,57985⟩⟩, ⟨⟨true,6426⟩,⟨true,6336⟩⟩,
        ⟨⟨false,679⟩,⟨false,735⟩⟩, ⟨⟨true,103⟩,⟨true,54⟩⟩, ⟨⟨true,13⟩,⟨false,37⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,4731238026808⟩,⟨false,4733131319224⟩⟩, [
        ⟨⟨false,4708886844915⟩,⟨false,4710790182724⟩⟩,
        ⟨⟨true,452110053493⟩,⟨true,451598267118⟩⟩,
        ⟨⟨false,44534172305⟩,⟨false,44618063060⟩⟩, ⟨⟨true,4508914256⟩,⟨true,4496959919⟩⟩,
        ⟨⟨false,463169437⟩,⟨false,464772664⟩⟩, ⟨⟨true,48701837⟩,⟨true,48493366⟩⟩,
        ⟨⟨false,5146479⟩,⟨false,5173158⟩⟩, ⟨⟨true,555755⟩,⟨true,552324⟩⟩,
        ⟨⟨false,59803⟩,⟨false,60297⟩⟩, ⟨⟨true,6631⟩,⟨true,6489⟩⟩,
        ⟨⟨false,672⟩,⟨false,774⟩⟩, ⟨⟨true,134⟩,⟨true,38⟩⟩], [
        ⟨⟨false,4731238026808⟩,⟨false,4733131319224⟩⟩,
        ⟨⟨true,454368018817⟩,⟨true,453855409191⟩⟩,
        ⟨⟨false,44766664808⟩,⟨false,44850833701⟩⟩, ⟨⟨true,4533307390⟩,⟨true,4521303122⟩⟩,
        ⟨⟨false,465753065⟩,⟨false,467363884⟩⟩, ⟨⟨true,48980207⟩,⟨true,48770679⟩⟩,
        ⟨⟨false,5176519⟩,⟨false,5203347⟩⟩, ⟨⟨true,559056⟩,⟨true,555610⟩⟩,
        ⟨⟨false,60165⟩,⟨false,60663⟩⟩, ⟨⟨true,6669⟩,⟨true,6528⟩⟩,
        ⟨⟨false,675⟩,⟨false,780⟩⟩, ⟨⟨true,135⟩,⟨true,38⟩⟩, ⟨⟨true,29⟩,⟨false,69⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,5557688995238⟩,⟨false,5559816487379⟩⟩, [
        ⟨⟨false,5534376103338⟩,⟨false,5536514857328⟩⟩,
        ⟨⟨true,491357005582⟩,⟨true,490775925180⟩⟩,
        ⟨⟨false,46451846177⟩,⟨false,46542306405⟩⟩, ⟨⟨true,4605845945⟩,⟨true,4593385527⟩⟩,
        ⟨⟨false,468130154⟩,⟨false,469769325⟩⟩, ⟨⟨true,48964446⟩,⟨true,48753496⟩⟩,
        ⟨⟨false,5160323⟩,⟨false,5187197⟩⟩, ⟨⟨true,556537⟩,⟨true,553052⟩⟩,
        ⟨⟨false,59823⟩,⟨false,60365⟩⟩, ⟨⟨true,6663⟩,⟨true,6473⟩⟩,
        ⟨⟨false,656⟩,⟨false,806⟩⟩, ⟨⟨true,166⟩,⟨true,22⟩⟩], [
        ⟨⟨false,5557688995238⟩,⟨false,5559816487379⟩⟩,
        ⟨⟨true,493663357599⟩,⟨true,493081424442⟩⟩,
        ⟨⟨false,46686826506⟩,⟨false,46777571387⟩⟩, ⟨⟨true,4630370169⟩,⟨true,4617859194⟩⟩,
        ⟨⟨false,470720737⟩,⟨false,472367546⟩⟩, ⟨⟨true,49243195⟩,⟨true,49031187⟩⟩,
        ⟨⟨false,5190385⟩,⟨false,5217405⟩⟩, ⟨⟨true,559840⟩,⟨true,556338⟩⟩,
        ⟨⟨false,60185⟩,⟨false,60731⟩⟩, ⟨⟨true,6701⟩,⟨true,6512⟩⟩,
        ⟨⟨false,659⟩,⟨false,812⟩⟩, ⟨⟨true,167⟩,⟨true,22⟩⟩, ⟨⟨true,45⟩,⟨false,101⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,5963506967382⟩,⟨false,5965721254882⟩⟩, [
        ⟨⟨false,5940114720156⟩,⟨false,5942340452475⟩⟩,
        ⟨⟨true,498614493810⟩,⟨true,498003049563⟩⟩,
        ⟨⟨false,46609692819⟩,⟨false,46701466982⟩⟩, ⟨⟨true,4609679520⟩,⟨true,4597170347⟩⟩,
        ⟨⟨false,468225760⟩,⟨false,469866704⟩⟩, ⟨⟨true,48967026⟩,⟨true,48755976⟩⟩,
        ⟨⟨false,5160370⟩,⟨false,5187292⟩⟩, ⟨⟨true,556569⟩,⟨true,553036⟩⟩,
        ⟨⟨false,59807⟩,⟨false,60397⟩⟩, ⟨⟨true,6695⟩,⟨true,6457⟩⟩,
        ⟨⟨false,640⟩,⟨false,838⟩⟩, ⟨⟨true,198⟩,⟨true,6⟩⟩], [
        ⟨⟨false,5963506967382⟩,⟨false,5965721254882⟩⟩,
        ⟨⟨true,500922753314⟩,⟨true,500310451146⟩⟩,
        ⟨⟨false,46844721207⟩,⟨false,46936780414⟩⟩, ⟨⟨true,4634205019⟩,⟨true,4621645268⟩⟩,
        ⟨⟨false,470816374⟩,⟨false,472464961⟩⟩, ⟨⟨true,49245776⟩,⟨true,49033668⟩⟩,
        ⟨⟨false,5190432⟩,⟨false,5217500⟩⟩, ⟨⟨true,559872⟩,⟨true,556322⟩⟩,
        ⟨⟨false,60169⟩,⟨false,60763⟩⟩, ⟨⟨true,6733⟩,⟨true,6496⟩⟩,
        ⟨⟨false,643⟩,⟨false,844⟩⟩, ⟨⟨true,199⟩,⟨true,6⟩⟩, ⟨⟨true,61⟩,⟨false,133⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,6156272472388⟩,⟨false,6158529188024⟩⟩, [
        ⟨⟨false,6132859077600⟩,⟨false,6135127347681⟩⟩,
        ⟨⟨true,496294955670⟩,⟨true,495669982619⟩⟩,
        ⟨⟨false,46651707388⟩,⟨false,46743813483⟩⟩, ⟨⟨true,4608802826⟩,⟨true,4596283318⟩⟩,
        ⟨⟨false,468245506⟩,⟨false,469886816⟩⟩, ⟨⟨true,48966578⟩,⟨true,48755476⟩⟩,
        ⟨⟨false,5160362⟩,⟨false,5187332⟩⟩, ⟨⟨true,556586⟩,⟨true,553005⟩⟩,
        ⟨⟨false,59791⟩,⟨false,60429⟩⟩, ⟨⟨true,6712⟩,⟨true,6426⟩⟩,
        ⟨⟨false,624⟩,⟨false,870⟩⟩, ⟨⟨true,215⟩,⟨false,25⟩⟩], [
        ⟨⟨false,6156272472388⟩,⟨false,6158529188024⟩⟩,
        ⟨⟨true,498602772900⟩,⟨true,497976944499⟩⟩,
        ⟨⟨false,46886745739⟩,⟨false,46979136884⟩⟩, ⟨⟨true,4633328089⟩,⟨true,4620758001⟩⟩,
        ⟨⟨false,470836127⟩,⟨false,472485080⟩⟩, ⟨⟨true,49245328⟩,⟨true,49033168⟩⟩,
        ⟨⟨false,5190424⟩,⟨false,5217540⟩⟩, ⟨⟨true,559889⟩,⟨true,556291⟩⟩,
        ⟨⟨false,60153⟩,⟨false,60795⟩⟩, ⟨⟨true,6750⟩,⟨true,6465⟩⟩,
        ⟨⟨false,627⟩,⟨false,876⟩⟩, ⟨⟨true,216⟩,⟨false,25⟩⟩, ⟨⟨true,77⟩,⟨false,165⟩⟩,
        ⟨⟨true,145⟩,⟨false,95⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,6244846501782⟩,⟨false,6247131900631⟩⟩, [
        ⟨⟨false,6221350680190⟩,⟨false,6223647853441⟩⟩,
        ⟨⟨true,492558882057⟩,⟨true,491927695882⟩⟩,
        ⟨⟨false,46816009039⟩,⟨false,46908601140⟩⟩, ⟨⟨true,4601295429⟩,⟨true,4588745005⟩⟩,
        ⟨⟨false,468600427⟩,⟨false,470243802⟩⟩, ⟨⟨true,48949308⟩,⟨true,48738042⟩⟩,
        ⟨⟨false,5161202⟩,⟨false,5188224⟩⟩, ⟨⟨true,556566⟩,⟨true,552935⟩⟩,
        ⟨⟨false,59775⟩,⟨false,60461⟩⟩, ⟨⟨true,6728⟩,⟨true,6394⟩⟩,
        ⟨⟨false,608⟩,⟨false,902⟩⟩, ⟨⟨true,231⟩,⟨false,57⟩⟩], [
        ⟨⟨false,6244846501782⟩,⟨false,6247131900631⟩⟩,
        ⟨⟨true,494862933359⟩,⟨true,494230896512⟩⟩,
        ⟨⟨false,47051225523⟩,⟨false,47144102579⟩⟩, ⟨⟨true,4625812016⟩,⟨true,4613211003⟩⟩,
        ⟨⟨false,471191481⟩,⟨false,472842503⟩⟩, ⟨⟨true,49228036⟩,⟨true,49015711⟩⟩,
        ⟨⟨false,5191267⟩,⟨false,5218436⟩⟩, ⟨⟨true,559869⟩,⟨true,556221⟩⟩,
        ⟨⟨false,60137⟩,⟨false,60827⟩⟩, ⟨⟨true,6766⟩,⟨true,6433⟩⟩,
        ⟨⟨false,611⟩,⟨false,908⟩⟩, ⟨⟨true,232⟩,⟨false,57⟩⟩, ⟨⟨true,93⟩,⟨false,197⟩⟩,
        ⟨⟨true,161⟩,⟨false,127⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,6284218112283⟩,⟨false,6286520420091⟩⟩, [
        ⟨⟨false,6260616836428⟩,⟨false,6262931072260⟩⟩,
        ⟨⟨true,489705643192⟩,⟨true,489071490346⟩⟩,
        ⟨⟨false,47026264476⟩,⟨false,47119258667⟩⟩, ⟨⟨true,4585581758⟩,⟨true,4572989192⟩⟩,
        ⟨⟨false,469791034⟩,⟨false,471438468⟩⟩, ⟨⟨true,48857927⟩,⟨true,48646232⟩⟩,
        ⟨⟨false,5168283⟩,⟨false,5195387⟩⟩, ⟨⟨true,556029⟩,⟨true,552348⟩⟩,
        ⟨⟨false,59795⟩,⟨false,60529⟩⟩, ⟨⟨true,6744⟩,⟨true,6362⟩⟩,
        ⟨⟨false,592⟩,⟨false,934⟩⟩, ⟨⟨true,247⟩,⟨false,89⟩⟩], [
        ⟨⟨false,6284218112283⟩,⟨false,6286520420091⟩⟩,
        ⟨⟨true,492001813440⟩,⟨true,491366814376⟩⟩,
        ⟨⟨false,47262078110⟩,⟨false,47355357373⟩⟩, ⟨⟨true,4610052499⟩,⟨true,4597409299⟩⟩,
        ⟨⟨false,472385651⟩,⟨false,474040738⟩⟩, ⟨⟨true,49136375⟩,⟨true,48923620⟩⟩,
        ⟨⟨false,5198371⟩,⟨false,5225621⟩⟩, ⟨⟨true,559330⟩,⟨true,555634⟩⟩,
        ⟨⟨false,60157⟩,⟨false,60895⟩⟩, ⟨⟨true,6782⟩,⟨true,6401⟩⟩,
        ⟨⟨false,595⟩,⟨false,940⟩⟩, ⟨⟨true,248⟩,⟨false,89⟩⟩, ⟨⟨true,109⟩,⟨false,229⟩⟩,
        ⟨⟨true,177⟩,⟨false,159⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,6301148213383⟩,⟨false,6303459612975⟩⟩, [
        ⟨⟨false,6277456002012⟩,⟨false,6279779405986⟩⟩,
        ⟨⟨true,487965201228⟩,⟨true,487329417178⟩⟩,
        ⟨⟨false,47207422994⟩,⟨false,47300683782⟩⟩, ⟨⟨true,4566590850⟩,⟨true,4553958801⟩⟩,
        ⟨⟨false,471796111⟩,⟨false,473448850⟩⟩, ⟨⟨true,48644745⟩,⟨true,48432352⟩⟩,
        ⟨⟨false,5191086⟩,⟨false,5218319⟩⟩, ⟨⟨true,553592⟩,⟨true,549854⟩⟩,
        ⟨⟨false,60042⟩,⟨false,60824⟩⟩, ⟨⟨true,6740⟩,⟨true,6310⟩⟩,
        ⟨⟨false,576⟩,⟨false,966⟩⟩, ⟨⟨true,263⟩,⟨false,121⟩⟩], [
        ⟨⟨false,6301148213383⟩,⟨false,6303459612975⟩⟩,
        ⟨⟨true,490251837792⟩,⟨true,489615210767⟩⟩,
        ⟨⟨false,47444243160⟩,⟨false,47537789415⟩⟩, ⟨⟨true,4590954564⟩,⟨true,4578271789⟩⟩,
        ⟨⟨false,474402189⟩,⟨false,476062592⟩⟩, ⟨⟨true,48921959⟩,⟨true,48708503⟩⟩,
        ⟨⟨false,5221310⟩,⟨false,5248686⟩⟩, ⟨⟨true,556879⟩,⟨true,553125⟩⟩,
        ⟨⟨false,60404⟩,⟨false,61190⟩⟩, ⟨⟨true,6778⟩,⟨true,6349⟩⟩,
        ⟨⟨false,579⟩,⟨false,972⟩⟩, ⟨⟨true,264⟩,⟨false,121⟩⟩, ⟨⟨true,125⟩,⟨false,261⟩⟩,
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
        (hz : (⟨⟨true,274877906944⟩,⟨true,264305679754⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 2 bands d0 d1 θ :=
    enclose (p := 2) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,274877906944⟩,⟨true,264305679754⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA112) (ab := accB112)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z39B0
