import Discharge.CalEarly.P2Z50D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z50B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P2Z50D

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

private def midA : Iv := ⟨⟨false,14744895237202⟩,⟨false,14746973329141⟩⟩
private def halfA : Iv := ⟨⟨false,3797911101196⟩,⟨false,3797958789465⟩⟩
private def midB : Iv := ⟨⟨false,22553837506723⟩,⟨false,22556031208457⟩⟩
private def halfB : Iv := ⟨⟨false,4011031168321⟩,⟨false,4011099089855⟩⟩
private def midDiff : Iv := ⟨⟨true,7809057879318⟩,⟨true,7808942269519⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3889321759869⟩,⟨true,3889261912270⟩⟩,
    ⟨⟨false,129415557126⟩,⟨false,129415981192⟩⟩, ⟨⟨false,821214003⟩,⟨false,821311948⟩⟩,
    ⟨⟨true,15690423⟩,⟨true,15689404⟩⟩, ⟨⟨true,775225⟩,⟨true,775157⟩⟩,
    ⟨⟨false,14945⟩,⟨false,14950⟩⟩, ⟨⟨false,816⟩,⟨false,819⟩⟩, ⟨⟨true,10⟩,⟨true,8⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3889261813793⟩,⟨false,3889321890817⟩⟩,
    ⟨⟨false,131988667610⟩,⟨false,131989657248⟩⟩, ⟨⟨false,1173907390⟩,⟨false,1174005138⟩⟩,
    ⟨⟨true,13620362⟩,⟨true,13620234⟩⟩, ⟨⟨true,1042249⟩,⟨true,1042151⟩⟩,
    ⟨⟨false,10941⟩,⟨false,10945⟩⟩, ⟨⟨false,1350⟩,⟨false,1353⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1163249862341⟩,⟨false,1163579918628⟩⟩, [
        ⟨⟨false,1157005030461⟩,⟨false,1157338788877⟩⟩,
        ⟨⟨true,119708331218⟩,⟨true,119602412797⟩⟩,
        ⟨⟨false,12442066151⟩,⟨false,12461069100⟩⟩, ⟨⟨true,1305190605⟩,⟨true,1302307806⟩⟩,
        ⟨⟨false,137122274⟩,⟨false,137526064⟩⟩, ⟨⟨true,14574065⟩,⟨true,14520010⟩⟩,
        ⟨⟨false,1545854⟩,⟨false,1552909⟩⟩, ⟨⟨true,166335⟩,⟨true,165409⟩⟩,
        ⟨⟨false,17772⟩,⟨false,17917⟩⟩, ⟨⟨true,1958⟩,⟨true,1899⟩⟩,
        ⟨⟨false,184⟩,⟨false,234⟩⟩, ⟨⟨true,49⟩,⟨false,2⟩⟩], [
        ⟨⟨false,1163249862341⟩,⟨false,1163579918628⟩⟩,
        ⟨⟨true,120362059364⟩,⟨true,120256077004⟩⟩,
        ⟨⟨false,12510893645⟩,⟨false,12529953776⟩⟩, ⟨⟨true,1312490745⟩,⟨true,1309596238⟩⟩,
        ⟨⟨false,137898260⟩,⟨false,138303930⟩⟩, ⟨⟨true,14657376⟩,⟨true,14603054⟩⟩,
        ⟨⟨false,1554786⟩,⟨false,1561875⟩⟩, ⟨⟨true,167306⟩,⟨true,166374⟩⟩,
        ⟨⟨false,17876⟩,⟨false,18022⟩⟩, ⟨⟨true,1970⟩,⟨true,1913⟩⟩,
        ⟨⟨false,185⟩,⟨false,235⟩⟩, ⟨⟨true,49⟩,⟨false,2⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1964488184580⟩,⟨false,1964994625471⟩⟩, [
        ⟨⟨false,1955986122569⟩,⟨false,1956498393802⟩⟩,
        ⟨⟨true,179374592272⟩,⟨true,179205633973⟩⟩,
        ⟨⟨false,16943297967⟩,⟨false,16971179742⟩⟩, ⟨⟨true,1650124505⟩,⟨true,1646221406⟩⟩,
        ⟨⟨false,163686915⟩,⟨false,164198046⟩⟩, ⟨⟨true,16657592⟩,⟨true,16592741⟩⟩,
        ⟨⟨false,1709071⟩,⟨false,1717211⟩⟩, ⟨⟨true,179415⟩,⟨true,178359⟩⟩,
        ⟨⟨false,18787⟩,⟨false,18988⟩⟩, ⟨⟨true,2067⟩,⟨true,1959⟩⟩,
        ⟨⟨false,170⟩,⟨false,268⟩⟩, ⟨⟨true,81⟩,⟨false,18⟩⟩], [
        ⟨⟨false,1964488184580⟩,⟨false,1964994625471⟩⟩,
        ⟨⟨true,180200797982⟩,⟨true,180031764219⟩⟩,
        ⟨⟨false,17025447443⟩,⟨false,17053401697⟩⟩, ⟨⟨true,1658466534⟩,⟨true,1654549334⟩⟩,
        ⟨⟨false,164544765⟩,⟨false,165058065⟩⟩, ⟨⟨true,16747433⟩,⟨true,16682286⟩⟩,
        ⟨⟨false,1718528⟩,⟨false,1726698⟩⟩, ⟨⟨true,180428⟩,⟨true,179363⟩⟩,
        ⟨⟨false,18895⟩,⟨false,19096⟩⟩, ⟨⟨true,2079⟩,⟨true,1973⟩⟩,
        ⟨⟨false,171⟩,⟨false,269⟩⟩, ⟨⟨true,81⟩,⟨false,18⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2500195553371⟩,⟨false,2500786171019⟩⟩, [
        ⟨⟨false,2491116155008⟩,⟨false,2491713516280⟩⟩,
        ⟨⟨true,203828662917⟩,⟨true,203622204085⟩⟩,
        ⟨⟨false,18094579788⟩,⟨false,18126021592⟩⟩, ⟨⟨true,1706273423⟩,⟨true,1702101220⟩⟩,
        ⟨⟨false,166467327⟩,⟨false,166997129⟩⟩, ⟨⟨true,16800110⟩,⟨true,16733991⟩⟩,
        ⟨⟨false,1716356⟩,⟨false,1724613⟩⟩, ⟨⟨true,179826⟩,⟨true,178717⟩⟩,
        ⟨⟨false,18787⟩,⟨false,19036⟩⟩, ⟨⟨true,2099⟩,⟨true,1943⟩⟩,
        ⟨⟨false,154⟩,⟨false,300⟩⟩, ⟨⟨true,113⟩,⟨false,34⟩⟩], [
        ⟨⟨false,2500195553371⟩,⟨false,2500786171019⟩⟩,
        ⟨⟨true,204682896579⟩,⟨true,204476356150⟩⟩,
        ⟨⟨false,18178123548⟩,⟨false,18209640835⟩⟩, ⟨⟨true,1714686593⟩,⟨true,1710499986⟩⟩,
        ⟨⟨false,167328838⟩,⟨false,167860835⟩⟩, ⟨⟨true,16890146⟩,⟨true,16823732⟩⟩,
        ⟨⟨false,1725823⟩,⟨false,1734110⟩⟩, ⟨⟨true,180839⟩,⟨true,179723⟩⟩,
        ⟨⟨false,18895⟩,⟨false,19144⟩⟩, ⟨⟨true,2111⟩,⟨true,1957⟩⟩,
        ⟨⟨false,155⟩,⟨false,301⟩⟩, ⟨⟨true,113⟩,⟨false,34⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2847868336188⟩,⟨false,2848491882636⟩⟩, [
        ⟨⟨false,2838729279915⟩,⟨false,2839359736725⟩⟩,
        ⟨⟨true,209573526678⟩,⟨true,209344484842⟩⟩,
        ⟨⟨false,18213241818⟩,⟨false,18245624355⟩⟩, ⟨⟨true,1709032823⟩,⟨true,1704827106⟩⟩,
        ⟨⟨false,166533573⟩,⟨false,167064565⟩⟩, ⟨⟨true,16801839⟩,⟨true,16735643⟩⟩,
        ⟨⟨false,1716379⟩,⟨false,1724684⟩⟩, ⟨⟨true,179858⟩,⟨true,178701⟩⟩,
        ⟨⟨false,18771⟩,⟨false,19068⟩⟩, ⟨⟨true,2131⟩,⟨true,1927⟩⟩,
        ⟨⟨false,138⟩,⟨false,332⟩⟩, ⟨⟨true,145⟩,⟨false,50⟩⟩], [
        ⟨⟨false,2847868336188⟩,⟨false,2848491882636⟩⟩,
        ⟨⟨true,210429133348⟩,⟨true,210200006944⟩⟩,
        ⟨⟨false,18296818881⟩,⟨false,18329277147⟩⟩, ⟨⟨true,1717446842⟩,⟨true,1713226714⟩⟩,
        ⟨⟨false,167395105⟩,⟨false,167928295⟩⟩, ⟨⟨true,16891876⟩,⟨true,16825385⟩⟩,
        ⟨⟨false,1725846⟩,⟨false,1734181⟩⟩, ⟨⟨true,180871⟩,⟨true,179707⟩⟩,
        ⟨⟨false,18879⟩,⟨false,19176⟩⟩, ⟨⟨true,2143⟩,⟨true,1941⟩⟩,
        ⟨⟨false,139⟩,⟨false,333⟩⟩, ⟨⟨true,145⟩,⟨false,50⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,3066884739187⟩,⟨false,3067529860490⟩⟩, [
        ⟨⟨false,3057719681316⟩,⟨false,3058371831216⟩⟩,
        ⟨⟨true,206763839322⟩,⟨true,206520852917⟩⟩,
        ⟨⟨false,18264924115⟩,⟨false,18297699681⟩⟩, ⟨⟨true,1707946978⟩,⟨true,1703728620⟩⟩,
        ⟨⟨false,166558075⟩,⟨false,167089511⟩⟩, ⟨⟨true,16801278⟩,⟨true,16735026⟩⟩,
        ⟨⟨false,1716374⟩,⟨false,1724727⟩⟩, ⟨⟨true,179874⟩,⟨true,178669⟩⟩,
        ⟨⟨false,18755⟩,⟨false,19100⟩⟩, ⟨⟨true,2147⟩,⟨true,1895⟩⟩,
        ⟨⟨false,122⟩,⟨false,364⟩⟩, ⟨⟨true,161⟩,⟨false,82⟩⟩], [
        ⟨⟨false,3066884739187⟩,⟨false,3067529860490⟩⟩,
        ⟨⟨true,207618898204⟩,⟨true,207375830508⟩⟩,
        ⟨⟨false,18348513508⟩,⟨false,18381364870⟩⟩, ⟨⟨true,1716360705⟩,⟨true,1712127935⟩⟩,
        ⟨⟨false,167419612⟩,⟨false,167953247⟩⟩, ⟨⟨true,16891315⟩,⟨true,16824768⟩⟩,
        ⟨⟨false,1725841⟩,⟨false,1734224⟩⟩, ⟨⟨true,180887⟩,⟨true,179675⟩⟩,
        ⟨⟨false,18863⟩,⟨false,19208⟩⟩, ⟨⟨true,2159⟩,⟨true,1909⟩⟩,
        ⟨⟨false,123⟩,⟨false,365⟩⟩, ⟨⟨true,161⟩,⟨false,82⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩,
        ⟨⟨true,144⟩,⟨false,96⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,3200803969511⟩,⟨false,3201473186619⟩⟩, [
        ⟨⟨false,3191513580985⟩,⟨false,3192190133605⟩⟩,
        ⟨⟨true,201094881646⟩,⟨true,200843029015⟩⟩,
        ⟨⟨false,18514806394⟩,⟨false,18548255891⟩⟩, ⟨⟨true,1696526474⟩,⟨true,1692261535⟩⟩,
        ⟨⟨false,167097010⟩,⟨false,167631592⟩⟩, ⟨⟨true,16775149⟩,⟨true,16708665⟩⟩,
        ⟨⟨false,1717651⟩,⟨false,1726061⟩⟩, ⟨⟨true,179832⟩,⟨true,178579⟩⟩,
        ⟨⟨false,18739⟩,⟨false,19132⟩⟩, ⟨⟨true,2163⟩,⟨true,1863⟩⟩,
        ⟨⟨false,106⟩,⟨false,396⟩⟩, ⟨⟨true,177⟩,⟨false,114⟩⟩], [
        ⟨⟨false,3200803969511⟩,⟨false,3201473186619⟩⟩,
        ⟨⟨true,201944211302⟩,⟨true,201692285493⟩⟩,
        ⟨⟨false,18598666281⟩,⟨false,18632191419⟩⟩, ⟨⟨true,1704927088⟩,⟨true,1700647700⟩⟩,
        ⟨⟨false,167959197⟩,⟨false,168495982⟩⟩, ⟨⟨true,16865152⟩,⟨true,16798374⟩⟩,
        ⟨⟨false,1727118⟩,⟨false,1735560⟩⟩, ⟨⟨true,180845⟩,⟨true,179585⟩⟩,
        ⟨⟨false,18847⟩,⟨false,19240⟩⟩, ⟨⟨true,2175⟩,⟨true,1877⟩⟩,
        ⟨⟨false,107⟩,⟨false,397⟩⟩, ⟨⟨true,177⟩,⟨false,114⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩,
        ⟨⟨true,160⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,3280289141033⟩,⟨false,3280979239338⟩⟩, [
        ⟨⟨false,3270789241588⟩,⟨false,3271486971436⟩⟩,
        ⟨⟨true,195379877352⟩,⟨true,195122266313⟩⟩,
        ⟨⟨false,18932575847⟩,⟨false,18966772688⟩⟩, ⟨⟨true,1665565499⟩,⟨true,1661224041⟩⟩,
        ⟨⟨false,169421789⟩,⟨false,169964142⟩⟩, ⟨⟨true,16598412⟩,⟨true,16531126⟩⟩,
        ⟨⟨false,1731232⟩,⟨false,1739749⟩⟩, ⟨⟨true,178800⟩,⟨true,177493⟩⟩,
        ⟨⟨false,18798⟩,⟨false,19240⟩⟩, ⟨⟨true,2178⟩,⟨true,1830⟩⟩, ⟨⟨false,90⟩,⟨false,428⟩⟩,
        ⟨⟨true,193⟩,⟨false,146⟩⟩], [
        ⟨⟨false,3280289141033⟩,⟨false,3280979239338⟩⟩,
        ⟨⟨true,196213680923⟩,⟨true,195956005336⟩⟩,
        ⟨⟨false,19017601772⟩,⟨false,19051874254⟩⟩, ⟨⟨true,1673877444⟩,⟨true,1669521478⟩⟩,
        ⟨⟨false,170290796⟩,⟨false,170835368⟩⟩, ⟨⟨true,16687885⟩,⟨true,16620304⟩⟩,
        ⟨⟨false,1740739⟩,⟨false,1749291⟩⟩, ⟨⟨true,179808⟩,⟨true,178494⟩⟩,
        ⟨⟨false,18907⟩,⟨false,19348⟩⟩, ⟨⟨true,2190⟩,⟨true,1844⟩⟩, ⟨⟨false,91⟩,⟨false,429⟩⟩,
        ⟨⟨true,193⟩,⟨false,146⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩, ⟨⟨true,176⟩,⟨false,160⟩⟩,
        ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,3326082880167⟩,⟨false,3326788861729⟩⟩, [
        ⟨⟨false,3316343510489⟩,⟨false,3317057334673⟩⟩,
        ⟨⟨true,190734151680⟩,⟨true,190472759778⟩⟩,
        ⟨⟨false,19409681967⟩,⟨false,19444548054⟩⟩, ⟨⟨true,1616220853⟩,⟨true,1611783895⟩⟩,
        ⟨⟨false,174560862⟩,⟨false,175115733⟩⟩, ⟨⟨true,16059594⟩,⟨true,15990633⟩⟩,
        ⟨⟨false,1788087⟩,⟨false,1796844⟩⟩, ⟨⟨true,172781⟩,⟨true,171405⟩⟩,
        ⟨⟨false,19419⟩,⟨false,19912⟩⟩, ⟨⟨true,2131⟩,⟨true,1735⟩⟩, ⟨⟨false,75⟩,⟨false,461⟩⟩,
        ⟨⟨true,209⟩,⟨false,178⟩⟩], [
        ⟨⟨false,3326082880167⟩,⟨false,3326788861729⟩⟩,
        ⟨⟨true,191543188428⟩,⟨true,191281738080⟩⟩,
        ⟨⟨false,19497287374⟩,⟨false,19532229740⟩⟩, ⟨⟨true,1624262299⟩,⟨true,1619810657⟩⟩,
        ⟨⟨false,175458424⟩,⟨false,176015543⟩⟩, ⟨⟨true,16146037⟩,⟨true,16076771⟩⟩,
        ⟨⟨false,1797920⟩,⟨false,1806712⟩⟩, ⟨⟨true,173755⟩,⟨true,172367⟩⟩,
        ⟨⟨false,19530⟩,⟨false,20024⟩⟩, ⟨⟨true,2143⟩,⟨true,1749⟩⟩, ⟨⟨false,76⟩,⟨false,462⟩⟩,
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
    ⟨true, ⟨⟨false,3123338370165⟩,⟨false,3124666984131⟩⟩, [
        ⟨⟨false,3105729212464⟩,⟨false,3107064022878⟩⟩,
        ⟨⟨true,329424521243⟩,⟨true,329072229421⟩⟩,
        ⟨⟨false,35079563771⟩,⟨false,35141152658⟩⟩, ⟨⟨true,3770834308⟩,⟨true,3761485739⟩⟩,
        ⟨⟨false,405602978⟩,⟨false,406925160⟩⟩, ⟨⟨true,44150133⟩,⟨true,43970733⟩⟩,
        ⟨⟨false,4790971⟩,⟨false,4814698⟩⟩, ⟨⟨true,527606⟩,⟨true,524501⟩⟩,
        ⟨⟨false,57665⟩,⟨false,58091⟩⟩, ⟨⟨true,6440⟩,⟨true,6351⟩⟩,
        ⟨⟨false,681⟩,⟨false,735⟩⟩, ⟨⟨true,104⟩,⟨true,54⟩⟩], [
        ⟨⟨false,3123338370165⟩,⟨false,3124666984131⟩⟩,
        ⟨⟨true,331313475608⟩,⟨true,330960470507⟩⟩,
        ⟨⟨false,35283180174⟩,⟨false,35345003165⟩⟩, ⟨⟨true,3792952075⟩,⟨true,3783560140⟩⟩,
        ⟨⟨false,408008247⟩,⟨false,409337220⟩⟩, ⟨⟨true,44414451⟩,⟨true,44234064⟩⟩,
        ⟨⟨false,4819932⟩,⟨false,4843797⟩⟩, ⟨⟨true,530821⟩,⟨true,527699⟩⟩,
        ⟨⟨false,58019⟩,⟨false,58450⟩⟩, ⟨⟨true,6478⟩,⟨true,6391⟩⟩,
        ⟨⟨false,685⟩,⟨false,742⟩⟩, ⟨⟨true,105⟩,⟨true,54⟩⟩, ⟨⟨true,13⟩,⟨false,37⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,4759219438629⟩,⟨false,4761127893208⟩⟩, [
        ⟨⟨false,4736722283596⟩,⟨false,4738640171376⟩⟩,
        ⟨⟨true,454928101931⟩,⟨true,454419400400⟩⟩,
        ⟨⟨false,44826249515⟩,⟨false,44909455359⟩⟩, ⟨⟨true,4539600730⟩,⟨true,4527748777⟩⟩,
        ⟨⟨false,466464267⟩,⟨false,468053979⟩⟩, ⟨⟨true,49057193⟩,⟨true,48850415⟩⟩,
        ⟨⟨false,5185569⟩,⟨false,5212053⟩⟩, ⟨⟨true,560051⟩,⟨true,556645⟩⟩,
        ⟨⟨false,60286⟩,⟨false,60775⟩⟩, ⟨⟨true,6685⟩,⟨true,6543⟩⟩,
        ⟨⟨false,677⟩,⟨false,780⟩⟩, ⟨⟨true,136⟩,⟨true,38⟩⟩], [
        ⟨⟨false,4759219438629⟩,⟨false,4761127893208⟩⟩,
        ⟨⟨true,457201501336⟩,⟨true,456691935355⟩⟩,
        ⟨⟨false,45060389749⟩,⟨false,45143876127⟩⟩, ⟨⟨true,4564172548⟩,⟨true,4552270572⟩⟩,
        ⟨⟨false,469067459⟩,⟨false,470664760⟩⟩, ⟨⟨true,49337730⟩,⟨true,49129878⟩⟩,
        ⟨⟨false,5215855⟩,⟨false,5242484⟩⟩, ⟨⟨true,563376⟩,⟨true,559956⟩⟩,
        ⟨⟨false,60647⟩,⟨false,61144⟩⟩, ⟨⟨true,6724⟩,⟨true,6585⟩⟩,
        ⟨⟨false,681⟩,⟨false,787⟩⟩, ⟨⟨true,137⟩,⟨true,38⟩⟩, ⟨⟨true,29⟩,⟨false,69⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,5588065809877⟩,⟨false,5590209870633⟩⟩, [
        ⟨⟨false,5564603650422⟩,⟨false,5566758307226⟩⟩,
        ⟨⟨true,494299421587⟩,⟨true,493722320371⟩⟩,
        ⟨⟨false,46750603241⟩,⟨false,46840293852⟩⟩, ⟨⟨true,4636888517⟩,⟨true,4624536529⟩⟩,
        ⟨⟨false,471444909⟩,⟨false,473070165⟩⟩, ⟨⟨true,49320891⟩,⟨true,49111654⟩⟩,
        ⟨⟨false,5199476⟩,⟨false,5226154⟩⟩, ⟨⟨true,560835⟩,⟨true,557374⟩⟩,
        ⟨⟨false,60306⟩,⟨false,60843⟩⟩, ⟨⟨true,6717⟩,⟨true,6527⟩⟩,
        ⟨⟨false,661⟩,⟨false,812⟩⟩, ⟨⟨true,168⟩,⟨true,22⟩⟩], [
        ⟨⟨false,5588065809877⟩,⟨false,5590209870633⟩⟩,
        ⟨⟨true,496621388188⟩,⟨true,496043391416⟩⟩,
        ⟨⟨false,46987241154⟩,⟨false,47077218843⟩⟩, ⟨⟨true,4661591973⟩,⟨true,4649189343⟩⟩,
        ⟨⟨false,474055085⟩,⟨false,475687979⟩⟩, ⟨⟨true,49601806⟩,⟨true,49391495⟩⟩,
        ⟨⟨false,5229783⟩,⟨false,5256607⟩⟩, ⟨⟨true,564162⟩,⟨true,560687⟩⟩,
        ⟨⟨false,60667⟩,⟨false,61212⟩⟩, ⟨⟨true,6756⟩,⟨true,6569⟩⟩,
        ⟨⟨false,665⟩,⟨false,819⟩⟩, ⟨⟨true,169⟩,⟨true,22⟩⟩, ⟨⟨true,45⟩,⟨false,101⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,5994308810302⟩,⟨false,5996540132638⟩⟩, [
        ⟨⟨false,5970767148438⟩,⟨false,5973009239613⟩⟩,
        ⟨⟨true,501567966877⟩,⟨true,500961016354⟩⟩,
        ⟨⟨false,46908762963⟩,⟨false,46999749926⟩⟩, ⟨⟨true,4640730274⟩,⟨true,4628330085⟩⟩,
        ⟨⟨false,471540761⟩,⟨false,473167777⟩⟩, ⟨⟨true,49323477⟩,⟨true,49114141⟩⟩,
        ⟨⟨false,5199523⟩,⟨false,5226249⟩⟩, ⟨⟨true,560867⟩,⟨true,557358⟩⟩,
        ⟨⟨false,60290⟩,⟨false,60875⟩⟩, ⟨⟨true,6749⟩,⟨true,6511⟩⟩,
        ⟨⟨false,645⟩,⟨false,844⟩⟩, ⟨⟨true,200⟩,⟨true,6⟩⟩], [
        ⟨⟨false,5994308810302⟩,⟨false,5996540132638⟩⟩,
        ⟨⟨true,503891845260⟩,⟨true,503283993883⟩⟩,
        ⟨⟨false,47145449056⟩,⟨false,47236723486⟩⟩, ⟨⟨true,4665435008⟩,⟨true,4652984156⟩⟩,
        ⟨⟨false,474150972⟩,⟨false,475785626⟩⟩, ⟨⟨true,49604394⟩,⟨true,49393984⟩⟩,
        ⟨⟨false,5229830⟩,⟨false,5256702⟩⟩, ⟨⟨true,564194⟩,⟨true,560671⟩⟩,
        ⟨⟨false,60651⟩,⟨false,61244⟩⟩, ⟨⟨true,6788⟩,⟨true,6553⟩⟩,
        ⟨⟨false,649⟩,⟨false,851⟩⟩, ⟨⟨true,201⟩,⟨true,6⟩⟩, ⟨⟨true,61⟩,⟨false,133⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,6186915296728⟩,⟨false,6189189195531⟩⟩, [
        ⟨⟨false,6163352515132⟩,⟨false,6165637289067⟩⟩,
        ⟨⟨true,499251051296⟩,⟨true,498630847419⟩⟩,
        ⟨⟨false,46950728671⟩,⟨false,47042040669⟩⟩, ⟨⟨true,4639854571⟩,⟨true,4627444241⟩⟩,
        ⟨⟨false,471560485⟩,⟨false,473187863⟩⟩, ⟨⟨true,49323030⟩,⟨true,49113641⟩⟩,
        ⟨⟨false,5199515⟩,⟨false,5226289⟩⟩, ⟨⟨true,560884⟩,⟨true,557327⟩⟩,
        ⟨⟨false,60274⟩,⟨false,60907⟩⟩, ⟨⟨true,6766⟩,⟨true,6480⟩⟩,
        ⟨⟨false,629⟩,⟨false,876⟩⟩, ⟨⟨true,217⟩,⟨false,25⟩⟩], [
        ⟨⟨false,6186915296728⟩,⟨false,6189189195531⟩⟩,
        ⟨⟨true,501574487968⟩,⟨true,500953385777⟩⟩,
        ⟨⟨false,47187424713⟩,⟨false,47279024184⟩⟩, ⟨⟨true,4664559069⟩,⟨true,4652098077⟩⟩,
        ⟨⟨false,474170700⟩,⟨false,475805719⟩⟩, ⟨⟨true,49603946⟩,⟨true,49393484⟩⟩,
        ⟨⟨false,5229822⟩,⟨false,5256742⟩⟩, ⟨⟨true,564211⟩,⟨true,560640⟩⟩,
        ⟨⟨false,60635⟩,⟨false,61276⟩⟩, ⟨⟨true,6805⟩,⟨true,6522⟩⟩,
        ⟨⟨false,633⟩,⟨false,883⟩⟩, ⟨⟨true,218⟩,⟨false,25⟩⟩, ⟨⟨true,77⟩,⟨false,165⟩⟩,
        ⟨⟨true,145⟩,⟨false,95⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,6275248556680⟩,⟨false,6277551150383⟩⟩, [
        ⟨⟨false,6251603570738⟩,⟨false,6253917253773⟩⟩,
        ⟨⟨true,495524988877⟩,⟨true,494898712669⟩⟩,
        ⟨⟨false,47114597208⟩,⟨false,47206383573⟩⟩, ⟨⟨true,4632366557⟩,⟨true,4619926084⟩⟩,
        ⟨⟨false,471914512⟩,⟨false,473543911⟩⟩, ⟨⟨true,49305801⟩,⟨true,49096251⟩⟩,
        ⟨⟨false,5200353⟩,⟨false,5227181⟩⟩, ⟨⟨true,560864⟩,⟨true,557257⟩⟩,
        ⟨⟨false,60258⟩,⟨false,60939⟩⟩, ⟨⟨true,6782⟩,⟨true,6448⟩⟩,
        ⟨⟨false,613⟩,⟨false,908⟩⟩, ⟨⟨true,233⟩,⟨false,57⟩⟩], [
        ⟨⟨false,6275248556680⟩,⟨false,6277551150383⟩⟩,
        ⟨⟨true,497844669578⟩,⟨true,497217499595⟩⟩,
        ⟨⟨false,47351470920⟩,⟨false,47443544668⟩⟩, ⟨⟨true,4657062399⟩,⟨true,4644571257⟩⟩,
        ⟨⟨false,474525160⟩,⟨false,476162202⟩⟩, ⟨⟨true,49586694⟩,⟨true,49376074⟩⟩,
        ⟨⟨false,5230662⟩,⟨false,5257634⟩⟩, ⟨⟨true,564191⟩,⟨true,560570⟩⟩,
        ⟨⟨false,60619⟩,⟨false,61308⟩⟩, ⟨⟨true,6821⟩,⟨true,6490⟩⟩,
        ⟨⟨false,617⟩,⟨false,915⟩⟩, ⟨⟨true,234⟩,⟨false,57⟩⟩, ⟨⟨true,93⟩,⟨false,197⟩⟩,
        ⟨⟨true,161⟩,⟨false,127⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,6314437775463⟩,⟨false,6316757242048⟩⟩, [
        ⟨⟨false,6290687806334⟩,⟨false,6293018511184⟩⟩,
        ⟨⟨true,492684678499⟩,⟨true,492055504402⟩⟩,
        ⟨⟨false,47323921350⟩,⟨false,47416100012⟩⟩, ⟨⟨true,4616720870⟩,⟨true,4604239310⟩⟩,
        ⟨⟨false,473100094⟩,⟨false,474733448⟩⟩, ⟨⟨true,49214796⟩,⟨true,49004826⟩⟩,
        ⟨⟨false,5207408⟩,⟨false,5234314⟩⟩, ⟨⟨true,560329⟩,⟨true,556672⟩⟩,
        ⟨⟨false,60277⟩,⟨false,61007⟩⟩, ⟨⟨true,6798⟩,⟨true,6416⟩⟩,
        ⟨⟨false,597⟩,⟨false,940⟩⟩, ⟨⟨true,249⟩,⟨false,89⟩⟩], [
        ⟨⟨false,6314437775463⟩,⟨false,6316757242048⟩⟩,
        ⟨⟨true,494996512534⟩,⟨true,494366448944⟩⟩,
        ⟨⟨false,47561389669⟩,⟨false,47653855827⟩⟩, ⟨⟨true,4641371053⟩,⟨true,4628838788⟩⟩,
        ⟨⟨false,475714294⟩,⟨false,477355292⟩⟩, ⟨⟨true,49495411⟩,⟨true,49284370⟩⟩,
        ⟨⟨false,5237740⟩,⟨false,5264791⟩⟩, ⟨⟨true,563654⟩,⟨true,559983⟩⟩,
        ⟨⟨false,60639⟩,⟨false,61376⟩⟩, ⟨⟨true,6837⟩,⟨true,6458⟩⟩,
        ⟨⟨false,601⟩,⟨false,947⟩⟩, ⟨⟨true,250⟩,⟨false,89⟩⟩, ⟨⟨true,109⟩,⟨false,229⟩⟩,
        ⟨⟨true,177⟩,⟨false,159⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,6331256685537⟩,⟨false,6333585203388⟩⟩, [
        ⟨⟨false,6307416356708⟩,⟨false,6309756186231⟩⟩,
        ⟨⟨true,490955440482⟩,⟨true,490324668233⟩⟩,
        ⟨⟨false,47503937552⟩,⟨false,47596376179⟩⟩, ⟨⟨true,4597847216⟩,⟨true,4585327178⟩⟩,
        ⟨⟨false,475093059⟩,⟨false,476731577⟩⟩, ⟨⟨true,49002874⟩,⟨true,48792223⟩⟩,
        ⟨⟨false,5230078⟩,⟨false,5257108⟩⟩, ⟨⟨true,557907⟩,⟨true,554192⟩⟩,
        ⟨⟨false,60520⟩,⟨false,61300⟩⟩, ⟨⟨true,6794⟩,⟨true,6364⟩⟩,
        ⟨⟨false,581⟩,⟨false,972⟩⟩, ⟨⟨true,265⟩,⟨false,121⟩⟩], [
        ⟨⟨false,6331256685537⟩,⟨false,6333585203388⟩⟩,
        ⟨⟨true,493257799944⟩,⟨true,492626141295⟩⟩,
        ⟨⟨false,47742406298⟩,⟨false,47835132806⟩⟩, ⟨⟨true,4622391008⟩,⟨true,4609820172⟩⟩,
        ⟨⟨false,477718651⟩,⟨false,479364831⟩⟩, ⟨⟨true,49282259⟩,⟨true,49070534⟩⟩,
        ⟨⟨false,5260546⟩,⟨false,5287721⟩⟩, ⟨⟨true,561214⟩,⟨true,557489⟩⟩,
        ⟨⟨false,60886⟩,⟨false,61671⟩⟩, ⟨⟨true,6833⟩,⟨true,6406⟩⟩,
        ⟨⟨false,585⟩,⟨false,979⟩⟩, ⟨⟨true,266⟩,⟨false,121⟩⟩, ⟨⟨true,125⟩,⟨false,261⟩⟩,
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
        (hz : (⟨⟨true,42288908761⟩,⟨true,31716681570⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 2 bands d0 d1 θ :=
    enclose (p := 2) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,42288908761⟩,⟨true,31716681570⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA112) (ab := accB112)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z50B0
