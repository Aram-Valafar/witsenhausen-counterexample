import Discharge.CalEarly.P2Z61D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z61B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P2Z61D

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

private def midA : Iv := ⟨⟨false,14792693821294⟩,⟨false,14794772327112⟩⟩
private def halfA : Iv := ⟨⟨false,3799008517522⟩,⟨false,3799056304108⟩⟩
private def midB : Iv := ⟨⟨false,22604296161321⟩,⟨false,22606490452335⟩⟩
private def halfB : Iv := ⟨⟨false,4012593822501⟩,⟨false,4012661821119⟩⟩
private def midDiff : Iv := ⟨⟨true,7811718125224⟩,⟨true,7811602340025⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3890699785746⟩,⟨true,3890638786953⟩⟩,
    ⟨⟨false,129425323001⟩,⟨false,129425749323⟩⟩, ⟨⟨false,823465846⟩,⟨false,823563833⟩⟩,
    ⟨⟨true,15667202⟩,⟨true,15666181⟩⟩, ⟨⟨true,776683⟩,⟨true,776614⟩⟩,
    ⟨⟨false,14905⟩,⟨false,14911⟩⟩, ⟨⟨false,818⟩,⟨false,821⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3890639320064⟩,⟨false,3890699285103⟩⟩,
    ⟨⟨false,132011443788⟩,⟨false,132012435891⟩⟩, ⟨⟨false,1176155605⟩,⟨false,1176253391⟩⟩,
    ⟨⟨true,13617632⟩,⟨true,13617500⟩⟩, ⟨⟨true,1044392⟩,⟨true,1044293⟩⟩,
    ⟨⟨false,10923⟩,⟨false,10927⟩⟩, ⟨⟨false,1355⟩,⟨false,1358⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1169859587248⟩,⟨false,1170192221434⟩⟩, [
        ⟨⟨false,1163571400605⟩,⟨false,1163907878511⟩⟩,
        ⟨⟨true,120463936536⟩,⟨true,120356053548⟩⟩,
        ⟨⟨false,12528158297⟩,⟨false,12547551903⟩⟩, ⟨⟨true,1315058795⟩,⟨true,1312114340⟩⟩,
        ⟨⟨false,138237559⟩,⟨false,138650170⟩⟩, ⟨⟨true,14702020⟩,⟨true,14646767⟩⟩,
        ⟨⟨false,1560263⟩,⟨false,1567473⟩⟩, ⟨⟨true,167995⟩,⟨true,167048⟩⟩,
        ⟨⟨false,17959⟩,⟨false,18106⟩⟩, ⟨⟨true,1977⟩,⟨true,1921⟩⟩,
        ⟨⟨false,186⟩,⟨false,237⟩⟩, ⟨⟨true,49⟩,⟨false,1⟩⟩], [
        ⟨⟨false,1169859587248⟩,⟨false,1170192221434⟩⟩,
        ⟨⟨true,121122596741⟩,⟨true,121014654935⟩⟩,
        ⟨⟨false,12597547176⟩,⟨false,12616998508⟩⟩, ⟨⟨true,1322422913⟩,⟨true,1319466562⟩⟩,
        ⟨⟨false,139020792⟩,⟨false,139435322⟩⟩, ⟨⟨true,14786162⟩,⟨true,14730634⟩⟩,
        ⟨⟨false,1569286⟩,⟨false,1576534⟩⟩, ⟨⟨true,168975⟩,⟨true,168024⟩⟩,
        ⟨⟨false,18064⟩,⟨false,18212⟩⟩, ⟨⟨true,1991⟩,⟨true,1931⟩⟩,
        ⟨⟨false,187⟩,⟨false,238⟩⟩, ⟨⟨true,49⟩,⟨false,1⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1974378681528⟩,⟨false,1974888884003⟩⟩, [
        ⟨⟨false,1965820141754⟩,⟨false,1966336386300⟩⟩,
        ⟨⟨true,180426246411⟩,⟨true,180254148798⟩⟩,
        ⟨⟨false,17055428052⟩,⟨false,17083877407⟩⟩, ⟨⟨true,1662284361⟩,⟨true,1658298782⟩⟩,
        ⟨⟨false,164998875⟩,⟨false,165521052⟩⟩, ⟨⟨true,16802746⟩,⟨true,16736468⟩⟩,
        ⟨⟨false,1724943⟩,⟨false,1733258⟩⟩, ⟨⟨true,181204⟩,⟨true,180124⟩⟩,
        ⟨⟨false,18986⟩,⟨false,19188⟩⟩, ⟨⟨true,2086⟩,⟨true,1981⟩⟩,
        ⟨⟨false,172⟩,⟨false,271⟩⟩, ⟨⟨true,81⟩,⟨false,17⟩⟩], [
        ⟨⟨false,1974378681528⟩,⟨false,1974888884003⟩⟩,
        ⟨⟨true,181258525930⟩,⟨true,181086359992⟩⟩,
        ⟨⟨false,17138237926⟩,⟨false,17166760435⟩⟩, ⟨⟨true,1670698943⟩,⟨true,1666699042⟩⟩,
        ⟨⟨false,165864710⟩,⟨false,166389104⟩⟩, ⟨⟨true,16893483⟩,⟨true,16826905⟩⟩,
        ⟨⟨false,1734494⟩,⟨false,1742847⟩⟩, ⟨⟨true,182226⟩,⟨true,181140⟩⟩,
        ⟨⟨false,19093⟩,⟨false,19296⟩⟩, ⟨⟨true,2100⟩,⟨true,1991⟩⟩,
        ⟨⟨false,173⟩,⟨false,272⟩⟩, ⟨⟨true,81⟩,⟨false,17⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2511421266445⟩,⟨false,2512016149479⟩⟩, [
        ⟨⟨false,2502282389861⟩,⟨false,2502884256572⟩⟩,
        ⟨⟨true,204975375036⟩,⟨true,204765084091⟩⟩,
        ⟨⟨false,18212643507⟩,⟨false,18244720265⟩⟩, ⟨⟨true,1718794533⟩,⟨true,1714534697⟩⟩,
        ⟨⟨false,167800246⟩,⟨false,168341452⟩⟩, ⟨⟨true,16946516⟩,⟨true,16878943⟩⟩,
        ⟨⟨false,1732301⟩,⟨false,1740732⟩⟩, ⟨⟨true,181619⟩,⟨true,180488⟩⟩,
        ⟨⟨false,18986⟩,⟨false,19236⟩⟩, ⟨⟨true,2118⟩,⟨true,1965⟩⟩,
        ⟨⟨false,156⟩,⟨false,303⟩⟩, ⟨⟨true,113⟩,⟨false,33⟩⟩], [
        ⟨⟨false,2511421266445⟩,⟨false,2512016149479⟩⟩,
        ⟨⟨true,205835861735⟩,⟨true,205625496859⟩⟩,
        ⟨⟨false,18296858240⟩,⟨false,18329011166⟩⟩, ⟨⟨true,1727280871⟩,⟨true,1723006416⟩⟩,
        ⟨⟨false,168669773⟩,⟨false,169213230⟩⟩, ⟨⟨true,17037448⟩,⟨true,16969573⟩⟩,
        ⟨⟨false,1741860⟩,⟨false,1750332⟩⟩, ⟨⟨true,182641⟩,⟨true,181506⟩⟩,
        ⟨⟨false,19093⟩,⟨false,19344⟩⟩, ⟨⟨true,2132⟩,⟨true,1975⟩⟩,
        ⟨⟨false,157⟩,⟨false,304⟩⟩, ⟨⟨true,113⟩,⟨false,33⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2859398479725⟩,⟨false,2860026502033⟩⟩, [
        ⟨⟨false,2850199535124⟩,⟨false,2850834714779⟩⟩,
        ⟨⟨true,210746861077⟩,⟨true,210513586363⟩⟩,
        ⟨⟨false,18332110548⟩,⟨false,18365144209⟩⟩, ⟨⟨true,1721578656⟩,⟨true,1717284708⟩⟩,
        ⟨⟨false,167867214⟩,⟨false,168409630⟩⟩, ⟨⟨true,16948269⟩,⟨true,16880615⟩⟩,
        ⟨⟨false,1732324⟩,⟨false,1740804⟩⟩, ⟨⟨true,181651⟩,⟨true,180472⟩⟩,
        ⟨⟨false,18970⟩,⟨false,19268⟩⟩, ⟨⟨true,2150⟩,⟨true,1949⟩⟩,
        ⟨⟨false,140⟩,⟨false,335⟩⟩, ⟨⟨true,145⟩,⟨false,49⟩⟩], [
        ⟨⟨false,2859398479725⟩,⟨false,2860026502033⟩⟩,
        ⟨⟨true,211608732980⟩,⟨true,211375381403⟩⟩,
        ⟨⟨false,18416358943⟩,⟨false,18449469028⟩⟩, ⟨⟨true,1730065854⟩,⟨true,1725757280⟩⟩,
        ⟨⟨false,168736762⟩,⟨false,169281429⟩⟩, ⟨⟨true,17039201⟩,⟨true,16971246⟩⟩,
        ⟨⟨false,1741883⟩,⟨false,1750404⟩⟩, ⟨⟨true,182673⟩,⟨true,181490⟩⟩,
        ⟨⟨false,19077⟩,⟨false,19376⟩⟩, ⟨⟨true,2164⟩,⟨true,1959⟩⟩,
        ⟨⟨false,141⟩,⟨false,336⟩⟩, ⟨⟨true,145⟩,⟨false,49⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,3078249361015⟩,⟨false,3078899059249⟩⟩, [
        ⟨⟨false,3069024599497⟩,⟨false,3069681575426⟩⟩,
        ⟨⟨true,207952411747⟩,⟨true,207704967340⟩⟩,
        ⟨⟨false,18383419310⟩,⟨false,18416850252⟩⟩, ⟨⟨true,1720502749⟩,⟨true,1716196086⟩⟩,
        ⟨⟨false,167891443⟩,⟨false,168434305⟩⟩, ⟨⟨true,16947716⟩,⟨true,16880006⟩⟩,
        ⟨⟨false,1732318⟩,⟨false,1740847⟩⟩, ⟨⟨true,181667⟩,⟨true,180440⟩⟩,
        ⟨⟨false,18954⟩,⟨false,19300⟩⟩, ⟨⟨true,2166⟩,⟨true,1917⟩⟩,
        ⟨⟨false,124⟩,⟨false,367⟩⟩, ⟨⟨true,161⟩,⟨false,81⟩⟩], [
        ⟨⟨false,3078249361015⟩,⟨false,3078899059249⟩⟩,
        ⟨⟨true,208813740807⟩,⟨true,208566222824⟩⟩,
        ⟨⟨false,18467679902⟩,⟨false,18501187329⟩⟩, ⟨⟨true,1728989660⟩,⟨true,1724668368⟩⟩,
        ⟨⟨false,168760999⟩,⟨false,169306111⟩⟩, ⟨⟨true,17038647⟩,⟨true,16970637⟩⟩,
        ⟨⟨false,1741877⟩,⟨false,1750447⟩⟩, ⟨⟨true,182689⟩,⟨true,181458⟩⟩,
        ⟨⟨false,19061⟩,⟨false,19408⟩⟩, ⟨⟨true,2180⟩,⟨true,1927⟩⟩,
        ⟨⟨false,125⟩,⟨false,368⟩⟩, ⟨⟨true,161⟩,⟨false,81⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩,
        ⟨⟨true,144⟩,⟨false,96⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,3211846966756⟩,⟨false,3212520788368⟩⟩, [
        ⟨⟨false,3202497493295⟩,⟨false,3203178904382⟩⟩,
        ⟨⟨true,202304702330⟩,⟨true,202048271031⟩⟩,
        ⟨⟨false,18632055526⟩,⟨false,18666169878⟩⟩, ⟨⟨true,1709152241⟩,⟨true,1704798443⟩⟩,
        ⟨⟨false,168426504⟩,⟨false,168972534⟩⟩, ⟨⟨true,16921801⟩,⟨true,16853858⟩⟩,
        ⟨⟨false,1733583⟩,⟨false,1742170⟩⟩, ⟨⟨true,181625⟩,⟨true,180350⟩⟩,
        ⟨⟨false,18938⟩,⟨false,19332⟩⟩, ⟨⟨true,2182⟩,⟨true,1885⟩⟩,
        ⟨⟨false,108⟩,⟨false,399⟩⟩, ⟨⟨true,177⟩,⟨false,113⟩⟩], [
        ⟨⟨false,3211846966756⟩,⟨false,3212520788368⟩⟩,
        ⟨⟨true,203160337009⟩,⟨true,202903840331⟩⟩,
        ⟨⟨false,18716584681⟩,⟨false,18750775358⟩⟩, ⟨⟨true,1717626145⟩,⟨true,1713257683⟩⟩,
        ⟨⟨false,169296706⟩,⟨false,169844988⟩⟩, ⟨⟨true,17012700⟩,⟨true,16944456⟩⟩,
        ⟨⟨false,1743143⟩,⟨false,1751771⟩⟩, ⟨⟨true,182647⟩,⟨true,181368⟩⟩,
        ⟨⟨false,19045⟩,⟨false,19440⟩⟩, ⟨⟨true,2196⟩,⟨true,1895⟩⟩,
        ⟨⟨false,109⟩,⟨false,400⟩⟩, ⟨⟨true,177⟩,⟨false,113⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩,
        ⟨⟨true,160⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,3291009277779⟩,⟨false,3291703954786⟩⟩, [
        ⟨⟨false,3281451446236⟩,⟨false,3282154013356⟩⟩,
        ⟨⟨true,196617162919⟩,⟨true,196354913371⟩⟩,
        ⟨⟨false,19047514443⟩,⟨false,19082384678⟩⟩, ⟨⟨true,1678384225⟩,⟨true,1673953008⟩⟩,
        ⟨⟨false,170735215⟩,⟨false,171289096⟩⟩, ⟨⟨true,16746401⟩,⟨true,16677653⟩⟩,
        ⟨⟨false,1747049⟩,⟨false,1755749⟩⟩, ⟨⟨true,180602⟩,⟨true,179273⟩⟩,
        ⟨⟨false,18997⟩,⟨false,19439⟩⟩, ⟨⟨true,2197⟩,⟨true,1852⟩⟩, ⟨⟨false,92⟩,⟨false,431⟩⟩,
        ⟨⟨true,193⟩,⟨false,145⟩⟩], [
        ⟨⟨false,3291009277779⟩,⟨false,3291703954786⟩⟩,
        ⟨⟨true,197457367854⟩,⟨true,197195061719⟩⟩,
        ⟨⟨false,19133201607⟩,⟨false,19168148168⟩⟩, ⟨⟨true,1686770128⟩,⟨true,1682324185⟩⟩,
        ⟨⟨false,171612179⟩,⟨false,172168329⟩⟩, ⟨⟨true,16836773⟩,⟨true,16767721⟩⟩,
        ⟨⟨false,1756652⟩,⟨false,1765390⟩⟩, ⟨⟨true,181618⟩,⟨true,180288⟩⟩,
        ⟨⟨false,19104⟩,⟨false,19547⟩⟩, ⟨⟨true,2211⟩,⟨true,1862⟩⟩, ⟨⟨false,93⟩,⟨false,432⟩⟩,
        ⟨⟨true,193⟩,⟨false,145⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩, ⟨⟨true,176⟩,⟨false,160⟩⟩,
        ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,3336540322762⟩,⟨false,3337250830778⟩⟩, [
        ⟨⟨false,3326744622621⟩,⟨false,3327463235368⟩⟩,
        ⟨⟨true,192000347714⟩,⟨true,191734291023⟩⟩,
        ⟨⟨false,19521420746⟩,⟨false,19556965907⟩⟩, ⟨⟨true,1629393963⟩,⟨true,1624866368⟩⟩,
        ⟨⟨false,175834983⟩,⟨false,176401501⟩⟩, ⟨⟨true,16211949⟩,⟨true,16141510⟩⟩,
        ⟨⟨false,1803418⟩,⟨false,1812360⟩⟩, ⟨⟨true,174640⟩,⟨true,173238⟩⟩,
        ⟨⟨false,19613⟩,⟨false,20104⟩⟩, ⟨⟨true,2150⟩,⟨true,1757⟩⟩, ⟨⟨false,77⟩,⟨false,464⟩⟩,
        ⟨⟨true,209⟩,⟨false,177⟩⟩], [
        ⟨⟨false,3336540322762⟩,⟨false,3337250830778⟩⟩,
        ⟨⟨true,192815963218⟩,⟨true,192549856301⟩⟩,
        ⟨⟨false,19609667710⟩,⟨false,19645289832⟩⟩, ⟨⟨true,1637511562⟩,⟨true,1632969055⟩⟩,
        ⟨⟨false,176740254⟩,⟨false,177309075⟩⟩, ⟨⟨true,16299321⟩,⟨true,16228570⟩⟩,
        ⟨⟨false,1813341⟩,⟨false,1822323⟩⟩, ⟨⟨true,175621⟩,⟨true,174219⟩⟩,
        ⟨⟨false,19721⟩,⟨false,20217⟩⟩, ⟨⟨true,2164⟩,⟨true,1767⟩⟩, ⟨⟨false,78⟩,⟨false,465⟩⟩,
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
    ⟨true, ⟨⟨false,3144711058026⟩,⟨false,3146052293591⟩⟩, [
        ⟨⟨false,3126992299206⟩,⟨false,3128339709459⟩⟩,
        ⟨⟨true,331577421960⟩,⟨true,331222585233⟩⟩,
        ⟨⟨false,35298016542⟩,⟨false,35360003455⟩⟩, ⟨⟨true,3793173519⟩,⟨true,3783769036⟩⟩,
        ⟨⟨false,407884158⟩,⟨false,409213744⟩⟩, ⟨⟨true,44385318⟩,⟨true,44204962⟩⟩,
        ⟨⟨false,4815084⟩,⟨false,4838924⟩⟩, ⟨⟨true,530108⟩,⟨true,526986⟩⟩,
        ⟨⟨false,57923⟩,⟨false,58350⟩⟩, ⟨⟨true,6465⟩,⟨true,6378⟩⟩,
        ⟨⟨false,684⟩,⟨false,741⟩⟩, ⟨⟨true,105⟩,⟨true,54⟩⟩], [
        ⟨⟨false,3144711058026⟩,⟨false,3146052293591⟩⟩,
        ⟨⟨true,333477566382⟩,⟨true,333122006287⟩⟩,
        ⟨⟨false,35502777460⟩,⟨false,35565000380⟩⟩, ⟨⟨true,3815409094⟩,⟨true,3805960959⟩⟩,
        ⟨⟨false,410301524⟩,⟨false,411637935⟩⟩, ⟨⟨true,44650884⟩,⟨true,44469548⟩⟩,
        ⟨⟨false,4844169⟩,⟨false,4868149⟩⟩, ⟨⟨true,533336⟩,⟨true,530197⟩⟩,
        ⟨⟨false,58275⟩,⟨false,58711⟩⟩, ⟨⟨true,6507⟩,⟨true,6417⟩⟩,
        ⟨⟨false,688⟩,⟨false,744⟩⟩, ⟨⟨true,105⟩,⟨true,54⟩⟩, ⟨⟨true,13⟩,⟨false,37⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,4788689292149⟩,⟨false,4790615023569⟩⟩, [
        ⟨⟨false,4766062925213⟩,⟨false,4767998060741⟩⟩,
        ⟨⟨true,457643030776⟩,⟨true,457130994077⟩⟩,
        ⟨⟨false,45083837853⟩,⟨false,45167533194⟩⟩, ⟨⟨true,4564679923⟩,⟨true,4552762856⟩⟩,
        ⟨⟨false,468935387⟩,⟨false,470533363⟩⟩, ⟨⟨true,49305554⟩,⟨true,49097743⟩⟩,
        ⟨⟨false,5210574⟩,⟨false,5237175⟩⟩, ⟨⟨true,562611⟩,⟨true,559190⟩⟩,
        ⟨⟨false,60546⟩,⟨false,61042⟩⟩, ⟨⟨true,6710⟩,⟨true,6571⟩⟩,
        ⟨⟨false,680⟩,⟨false,786⟩⟩, ⟨⟨true,137⟩,⟨true,38⟩⟩], [
        ⟨⟨false,4788689292149⟩,⟨false,4790615023569⟩⟩,
        ⟨⟨true,459928990598⟩,⟨true,459416077304⟩⟩,
        ⟨⟨false,45319217765⟩,⟨false,45403195809⟩⟩, ⟨⟨true,4589376141⟩,⟨true,4577408735⟩⟩,
        ⟨⟨false,471551121⟩,⟨false,473156715⟩⟩, ⟨⟨true,49587368⟩,⟨true,49378492⟩⟩,
        ⟨⟨false,5240985⟩,⟨false,5267735⟩⟩, ⟨⟨true,565950⟩,⟨true,562512⟩⟩,
        ⟨⟨false,60906⟩,⟨false,61409⟩⟩, ⟨⟨true,6754⟩,⟨true,6610⟩⟩,
        ⟨⟨false,684⟩,⟨false,789⟩⟩, ⟨⟨true,137⟩,⟨true,38⟩⟩, ⟨⟨true,29⟩,⟨false,69⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,5620050579370⟩,⟨false,5622213505065⟩⟩, [
        ⟨⟨false,5596457871115⟩,⟨false,5598631359882⟩⟩,
        ⟨⟨true,497100362537⟩,⟨true,496519736205⟩⟩,
        ⟨⟨false,47010863504⟩,⟨false,47101055341⟩⟩, ⟨⟨true,4662029609⟩,⟨true,4649611985⟩⟩,
        ⟨⟨false,473915562⟩,⟨false,475549100⟩⟩, ⟨⟨true,49569038⟩,⟨true,49358770⟩⟩,
        ⟨⟨false,5224461⟩,⟨false,5251255⟩⟩, ⟨⟨true,563395⟩,⟨true,559919⟩⟩,
        ⟨⟨false,60566⟩,⟨false,61110⟩⟩, ⟨⟨true,6742⟩,⟨true,6555⟩⟩,
        ⟨⟨false,664⟩,⟨false,818⟩⟩, ⟨⟨true,169⟩,⟨true,22⟩⟩], [
        ⟨⟨false,5620050579370⟩,⟨false,5622213505065⟩⟩,
        ⟨⟨true,499434920506⟩,⟨true,498853386153⟩⟩,
        ⟨⟨false,47248740854⟩,⟨false,47339221958⟩⟩, ⟨⟨true,4686857362⟩,⟨true,4674388771⟩⟩,
        ⟨⟨false,476538268⟩,⟨false,478179472⟩⟩, ⟨⟨true,49851230⟩,⟨true,49639899⟩⟩,
        ⟨⟨false,5254891⟩,⟨false,5281835⟩⟩, ⟨⟨true,566734⟩,⟨true,563241⟩⟩,
        ⟨⟨false,60926⟩,⟨false,61477⟩⟩, ⟨⟨true,6786⟩,⟨true,6594⟩⟩,
        ⟨⟨false,668⟩,⟨false,821⟩⟩, ⟨⟨true,169⟩,⟨true,22⟩⟩, ⟨⟨true,45⟩,⟨false,101⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,6026739052002⟩,⟨false,6028989748155⟩⟩, [
        ⟨⟨false,6003067078014⟩,⟨false,6005328508431⟩⟩,
        ⟨⟨true,504358615235⟩,⟨true,503748127232⟩⟩,
        ⟨⟨false,47168552522⟩,⟨false,47260038887⟩⟩, ⟨⟨true,4665854218⟩,⟨true,4653388527⟩⟩,
        ⟨⟨false,474010837⟩,⟨false,475646130⟩⟩, ⟨⟨true,49571605⟩,⟨true,49361239⟩⟩,
        ⟨⟨false,5224508⟩,⟨false,5251350⟩⟩, ⟨⟨true,563427⟩,⟨true,559903⟩⟩,
        ⟨⟨false,60550⟩,⟨false,61142⟩⟩, ⟨⟨true,6774⟩,⟨true,6539⟩⟩,
        ⟨⟨false,648⟩,⟨false,850⟩⟩, ⟨⟨true,201⟩,⟨true,6⟩⟩], [
        ⟨⟨false,6026739052002⟩,⟨false,6028989748155⟩⟩,
        ⟨⟨true,506695076448⟩,⟨true,506083675117⟩⟩,
        ⟨⟨false,47406477762⟩,⟨false,47498253786⟩⟩, ⟨⟨true,4690683237⟩,⟨true,4678166563⟩⟩,
        ⟨⟨false,476633578⟩,⟨false,478276536⟩⟩, ⟨⟨true,49853799⟩,⟨true,49642368⟩⟩,
        ⟨⟨false,5254938⟩,⟨false,5281930⟩⟩, ⟨⟨true,566766⟩,⟨true,563225⟩⟩,
        ⟨⟨false,60910⟩,⟨false,61509⟩⟩, ⟨⟨true,6818⟩,⟨true,6578⟩⟩,
        ⟨⟨false,652⟩,⟨false,853⟩⟩, ⟨⟨true,201⟩,⟨true,6⟩⟩, ⟨⟨true,61⟩,⟨false,133⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,6219179286456⟩,⟨false,6221472721613⟩⟩, [
        ⟨⟨false,6195486093098⟩,⟨false,6197790369107⟩⟩,
        ⟨⟨true,502034080851⟩,⟨true,501410365411⟩⟩,
        ⟨⟨false,47210717200⟩,⟨false,47302528549⟩⟩, ⟨⟨true,4664972762⟩,⟨true,4652496911⟩⟩,
        ⟨⟨false,474030729⟩,⟨false,475666386⟩⟩, ⟨⟨true,49571154⟩,⟨true,49360734⟩⟩,
        ⟨⟨false,5224500⟩,⟨false,5251390⟩⟩, ⟨⟨true,563444⟩,⟨true,559872⟩⟩,
        ⟨⟨false,60534⟩,⟨false,61174⟩⟩, ⟨⟨true,6791⟩,⟨true,6508⟩⟩,
        ⟨⟨false,632⟩,⟨false,882⟩⟩, ⟨⟨true,218⟩,⟨false,25⟩⟩], [
        ⟨⟨false,6219179286456⟩,⟨false,6221472721613⟩⟩,
        ⟨⟨true,504370097468⟩,⟨true,503745471241⟩⟩,
        ⟨⟨false,47448652479⟩,⟨false,47540753486⟩⟩, ⟨⟨true,4689801543⟩,⟨true,4677274706⟩⟩,
        ⟨⟨false,476653476⟩,⟨false,478296798⟩⟩, ⟨⟨true,49853348⟩,⟨true,49641863⟩⟩,
        ⟨⟨false,5254930⟩,⟨false,5281970⟩⟩, ⟨⟨true,566783⟩,⟨true,563194⟩⟩,
        ⟨⟨false,60894⟩,⟨false,61541⟩⟩, ⟨⟨true,6835⟩,⟨true,6547⟩⟩,
        ⟨⟨false,636⟩,⟨false,885⟩⟩, ⟨⟨true,218⟩,⟨false,25⟩⟩, ⟨⟨true,77⟩,⟨false,165⟩⟩,
        ⟨⟨true,145⟩,⟨false,95⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,6307261250292⟩,⟨false,6309583403298⟩⟩, [
        ⟨⟨false,6283485879153⟩,⟨false,6285819086572⟩⟩,
        ⟨⟨true,498313736575⟩,⟨true,497683974529⟩⟩,
        ⟨⟨false,47374533699⟩,⟨false,47466818173⟩⟩, ⟨⟨true,4657478563⟩,⟨true,4644972633⟩⟩,
        ⟨⟨false,474385437⟩,⟨false,476023109⟩⟩, ⟨⟨true,49553874⟩,⟨true,49343294⟩⟩,
        ⟨⟨false,5225341⟩,⟨false,5252286⟩⟩, ⟨⟨true,563424⟩,⟨true,559802⟩⟩,
        ⟨⟨false,60518⟩,⟨false,61206⟩⟩, ⟨⟨true,6807⟩,⟨true,6476⟩⟩,
        ⟨⟨false,616⟩,⟨false,914⟩⟩, ⟨⟨true,234⟩,⟨false,57⟩⟩], [
        ⟨⟨false,6307261250292⟩,⟨false,6309583403298⟩⟩,
        ⟨⟨true,500645994143⟩,⟨true,500015325835⟩⟩,
        ⟨⟨false,47612646991⟩,⟨false,47705221028⟩⟩, ⟨⟨true,4682298665⟩,⟨true,4669741736⟩⟩,
        ⟨⟨false,477008616⟩,⟨false,478653957⟩⟩, ⟨⟨true,49836046⟩,⟨true,49624401⟩⟩,
        ⟨⟨false,5255773⟩,⟨false,5282868⟩⟩, ⟨⟨true,566763⟩,⟨true,563124⟩⟩,
        ⟨⟨false,60878⟩,⟨false,61573⟩⟩, ⟨⟨true,6851⟩,⟨true,6515⟩⟩,
        ⟨⟨false,620⟩,⟨false,917⟩⟩, ⟨⟨true,234⟩,⟨false,57⟩⟩, ⟨⟨true,93⟩,⟨false,197⟩⟩,
        ⟨⟨true,161⟩,⟨false,127⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,6346260467604⟩,⟨false,6348599464027⟩⟩, [
        ⟨⟨false,6322380447767⟩,⟨false,6324730646614⟩⟩,
        ⟨⟨true,495484811647⟩,⟨true,494852168572⟩⟩,
        ⟨⟨false,47583191269⟩,⟨false,47675866010⟩⟩, ⟨⟨true,4641870088⟩,⟨true,4629323240⟩⟩,
        ⟨⟨false,475569135⟩,⟨false,477210750⟩⟩, ⟨⟨true,49462943⟩,⟨true,49251946⟩⟩,
        ⟨⟨false,5232396⟩,⟨false,5259419⟩⟩, ⟨⟨true,562889⟩,⟨true,559217⟩⟩,
        ⟨⟨false,60538⟩,⟨false,61274⟩⟩, ⟨⟨true,6823⟩,⟨true,6444⟩⟩,
        ⟨⟨false,600⟩,⟨false,946⟩⟩, ⟨⟨true,250⟩,⟨false,89⟩⟩], [
        ⟨⟨false,6346260467604⟩,⟨false,6348599464027⟩⟩,
        ⟨⟨true,497809241220⟩,⟨true,497175696142⟩⟩,
        ⟨⟨false,47821898227⟩,⟨false,47914862647⟩⟩, ⟨⟨true,4666644563⟩,⟨true,4654046691⟩⟩,
        ⟨⟨false,478195867⟩,⟨false,479845152⟩⟩, ⟨⟨true,49744836⟩,⟨true,49532773⟩⟩,
        ⟨⟨false,5262850⟩,⟨false,5290024⟩⟩, ⟨⟨true,566227⟩,⟨true,562537⟩⟩,
        ⟨⟨false,60898⟩,⟨false,61641⟩⟩, ⟨⟨true,6867⟩,⟨true,6483⟩⟩,
        ⟨⟨false,604⟩,⟨false,949⟩⟩, ⟨⟨true,250⟩,⟨false,89⟩⟩, ⟨⟨true,109⟩,⟨false,229⟩⟩,
        ⟨⟨true,177⟩,⟨false,159⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,6362963775248⟩,⟨false,6365311785778⟩⟩, [
        ⟨⟨false,6338993899560⟩,⟨false,6341353185205⟩⟩,
        ⟨⟨true,493766338505⟩,⟨true,493132107420⟩⟩,
        ⟨⟨false,47762203602⟩,⟨false,47855136388⟩⟩, ⟨⟨true,4623089580⟩,⟨true,4610504510⟩⟩,
        ⟨⟨false,477553529⟩,⟨false,479200280⟩⟩, ⟨⟨true,49251797⟩,⟨true,49040123⟩⟩,
        ⟨⟨false,5254997⟩,⟨false,5282145⟩⟩, ⟨⟨true,560473⟩,⟨true,556741⟩⟩,
        ⟨⟨false,60781⟩,⟨false,61567⟩⟩, ⟨⟨true,6819⟩,⟨true,6392⟩⟩,
        ⟨⟨false,584⟩,⟨false,978⟩⟩, ⟨⟨true,266⟩,⟨false,121⟩⟩], [
        ⟨⟨false,6362963775248⟩,⟨false,6365311785778⟩⟩,
        ⟨⟨true,496081340257⟩,⟨true,495446210230⟩⟩,
        ⟨⟨false,48001906690⟩,⟨false,48095129534⟩⟩, ⟨⟨true,4647758054⟩,⟨true,4635121864⟩⟩,
        ⟨⟨false,480191619⟩,⟨false,481846054⟩⟩, ⟨⟨true,49532467⟩,⟨true,49319722⟩⟩,
        ⟨⟨false,5285584⟩,⟨false,5312884⟩⟩, ⟨⟨true,563795⟩,⟨true,560047⟩⟩,
        ⟨⟨false,61143⟩,⟨false,61936⟩⟩, ⟨⟨true,6863⟩,⟨true,6431⟩⟩,
        ⟨⟨false,588⟩,⟨false,981⟩⟩, ⟨⟨true,266⟩,⟨false,121⟩⟩, ⟨⟨true,125⟩,⟨false,261⟩⟩,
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
        (hz : (⟨⟨false,200872316613⟩,⟨false,211444543803⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 2 bands d0 d1 θ :=
    enclose (p := 2) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,200872316613⟩,⟨false,211444543803⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA112) (ab := accB112)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z61B1
