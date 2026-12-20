import Discharge.CalEarly.P2Z78D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z78B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P2Z78D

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

private def midA : Iv := ⟨⟨false,14863377517916⟩,⟨false,14865456903349⟩⟩
private def halfA : Iv := ⟨⟨false,3800636698589⟩,⟨false,3800684694198⟩⟩
private def midB : Iv := ⟨⟨false,22678922675853⟩,⟨false,22681118219489⟩⟩
private def halfB : Iv := ⟨⟨false,4014908459344⟩,⟨false,4014976621947⟩⟩
private def midDiff : Iv := ⟨⟨true,7815661316142⟩,⟨true,7815545157934⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3892742023224⟩,⟨true,3892678992869⟩⟩,
    ⟨⟨false,129439895678⟩,⟨false,129440326797⟩⟩, ⟨⟨false,826792192⟩,⟨false,826890266⟩⟩,
    ⟨⟨true,15633092⟩,⟨true,15632060⟩⟩, ⟨⟨true,778837⟩,⟨true,778767⟩⟩,
    ⟨⟨false,14849⟩,⟨false,14854⟩⟩, ⟨⟨false,821⟩,⟨false,825⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3892680453085⟩,⟨false,3892740595461⟩⟩,
    ⟨⟨false,132045261147⟩,⟨false,132046258494⟩⟩, ⟨⟨false,1179481377⟩,⟨false,1179579245⟩⟩,
    ⟨⟨true,13613806⟩,⟨true,13613666⟩⟩, ⟨⟨true,1047576⟩,⟨true,1047477⟩⟩,
    ⟨⟨false,10896⟩,⟨false,10900⟩⟩, ⟨⟨false,1362⟩,⟨false,1365⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1179711933569⟩,⟨false,1180048489521⟩⟩, [
        ⟨⟨false,1173368787493⟩,⟨false,1173709433736⟩⟩,
        ⟨⟨true,121497799916⟩,⟨true,121386638732⟩⟩,
        ⟨⟨false,12637197010⟩,⟨false,12657232670⟩⟩, ⟨⟨true,1326759580⟩,⟨true,1323715861⟩⟩,
        ⟨⟨false,139478606⟩,⟨false,139905108⟩⟩, ⟨⟨true,14837304⟩,⟨true,14780213⟩⟩,
        ⟨⟨false,1574678⟩,⟨false,1582130⟩⟩, ⟨⟨true,169588⟩,⟨true,168612⟩⟩,
        ⟨⟨false,18126⟩,⟨false,18280⟩⟩, ⟨⟨true,1995⟩,⟨true,1940⟩⟩,
        ⟨⟨false,187⟩,⟨false,238⟩⟩, ⟨⟨true,49⟩,⟨true,0⟩⟩], [
        ⟨⟨false,1179711933569⟩,⟨false,1180048489521⟩⟩,
        ⟨⟨true,122162297654⟩,⟨true,122051087364⟩⟩,
        ⟨⟨false,12707211353⟩,⟨false,12727305443⟩⟩, ⟨⟨true,1334191204⟩,⟨true,1331135338⟩⟩,
        ⟨⟨false,140269107⟩,⟨false,140697572⟩⟩, ⟨⟨true,14922242⟩,⟨true,14864866⟩⟩,
        ⟨⟨false,1583789⟩,⟨false,1591279⟩⟩, ⟨⟨true,170578⟩,⟨true,169599⟩⟩,
        ⟨⟨false,18237⟩,⟨false,18388⟩⟩, ⟨⟨true,2010⟩,⟨true,1949⟩⟩,
        ⟨⟨false,189⟩,⟨false,239⟩⟩, ⟨⟨true,49⟩,⟨true,0⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1989111880493⟩,⟨false,1989627805369⟩⟩, [
        ⟨⟨false,1980483670521⟩,⟨false,1981006004768⟩⟩,
        ⟨⟨true,181836455857⟩,⟨true,181659094481⟩⟩,
        ⟨⟨false,17193576543⟩,⟨false,17222958436⟩⟩, ⟨⟨true,1676304656⟩,⟨true,1672186742⟩⟩,
        ⟨⟨false,166421205⟩,⟨false,166960676⟩⟩, ⟨⟨true,16952859⟩,⟨true,16884417⟩⟩,
        ⟨⟨false,1740528⟩,⟨false,1749114⟩⟩, ⟨⟨true,182895⟩,⟨true,181779⟩⟩,
        ⟨⟨false,19160⟩,⟨false,19368⟩⟩, ⟨⟨true,2104⟩,⟨true,2000⟩⟩,
        ⟨⟨false,173⟩,⟨false,272⟩⟩, ⟨⟨true,81⟩,⟨false,16⟩⟩], [
        ⟨⟨false,1989111880493⟩,⟨false,1989627805369⟩⟩,
        ⟨⟨true,182675724378⟩,⟨true,182498308084⟩⟩,
        ⟨⟨false,17277103448⟩,⟨false,17306559343⟩⟩, ⟨⟨true,1684794110⟩,⟨true,1680661578⟩⟩,
        ⟨⟨false,167294895⟩,⟨false,167836633⟩⟩, ⟨⟨true,17044441⟩,⟨true,16975684⟩⟩,
        ⟨⟨false,1750169⟩,⟨false,1758795⟩⟩, ⟨⟨true,183927⟩,⟨true,182811⟩⟩,
        ⟨⟨false,19276⟩,⟨false,19481⟩⟩, ⟨⟨true,2119⟩,⟨true,2009⟩⟩,
        ⟨⟨false,175⟩,⟨false,273⟩⟩, ⟨⟨true,81⟩,⟨false,16⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2528137068278⟩,⟨false,2528738438376⟩⟩, [
        ⟨⟨false,2518926036912⟩,⟨false,2519534805737⟩⟩,
        ⟨⟨true,206483704037⟩,⟨true,206266962945⟩⟩,
        ⟨⟨false,18355655578⟩,⟨false,18388773902⟩⟩, ⟨⟨true,1733072033⟩,⟨true,1728672019⟩⟩,
        ⟨⟨false,169235595⟩,⟨false,169794623⟩⟩, ⟨⟨true,17097354⟩,⟨true,17027579⟩⟩,
        ⟨⟨false,1747923⟩,⟨false,1756627⟩⟩, ⟨⟨true,183313⟩,⟨true,182145⟩⟩,
        ⟨⟨false,19160⟩,⟨false,19416⟩⟩, ⟨⟨true,2136⟩,⟨true,1984⟩⟩,
        ⟨⟨false,157⟩,⟨false,304⟩⟩, ⟨⟨true,113⟩,⟨false,32⟩⟩], [
        ⟨⟨false,2528137068278⟩,⟨false,2528738438376⟩⟩,
        ⟨⟨true,207351305988⟩,⟨true,207134505326⟩⟩,
        ⟨⟨false,18440593980⟩,⟨false,18473789336⟩⟩, ⟨⟨true,1741633602⟩,⟨true,1737218665⟩⟩,
        ⟨⟨false,170113004⟩,⟨false,170674319⟩⟩, ⟨⟨true,17189133⟩,⟨true,17119042⟩⟩,
        ⟨⟨false,1757575⟩,⟨false,1766318⟩⟩, ⟨⟨true,184345⟩,⟨true,183178⟩⟩,
        ⟨⟨false,19276⟩,⟨false,19529⟩⟩, ⟨⟨true,2151⟩,⟨true,1993⟩⟩,
        ⟨⟨false,159⟩,⟨false,305⟩⟩, ⟨⟨true,113⟩,⟨false,32⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2876565509366⟩,⟨false,2877200335105⟩⟩, [
        ⟨⟨false,2867294264925⟩,⟨false,2867936673833⟩⟩,
        ⟨⟨true,212266678544⟩,⟨true,212026257856⟩⟩,
        ⟨⟨false,18475390008⟩,⟨false,18509489058⟩⟩, ⟨⟨true,1735863857⟩,⟨true,1731428960⟩⟩,
        ⟨⟨false,169302747⟩,⟨false,169863010⟩⟩, ⟨⟨true,17099114⟩,⟨true,17029258⟩⟩,
        ⟨⟨false,1747946⟩,⟨false,1756700⟩⟩, ⟨⟨true,183345⟩,⟨true,182129⟩⟩,
        ⟨⟨false,19144⟩,⟨false,19448⟩⟩, ⟨⟨true,2168⟩,⟨true,1968⟩⟩,
        ⟨⟨false,141⟩,⟨false,336⟩⟩, ⟨⟨true,145⟩,⟨false,48⟩⟩], [
        ⟨⟨false,2876565509366⟩,⟨false,2877200335105⟩⟩,
        ⟨⟨true,213135669309⟩,⟨true,212895186218⟩⟩,
        ⟨⟨false,18560362177⟩,⟨false,18594538507⟩⟩, ⟨⟨true,1744426292⟩,⟨true,1739976458⟩⟩,
        ⟨⟨false,170180177⟩,⟨false,170742730⟩⟩, ⟨⟨true,17190893⟩,⟨true,17120721⟩⟩,
        ⟨⟨false,1757598⟩,⟨false,1766391⟩⟩, ⟨⟨true,184377⟩,⟨true,183162⟩⟩,
        ⟨⟨false,19260⟩,⟨false,19561⟩⟩, ⟨⟨true,2183⟩,⟨true,1977⟩⟩,
        ⟨⟨false,143⟩,⟨false,337⟩⟩, ⟨⟨true,145⟩,⟨false,48⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,3095171706967⟩,⟨false,3095828360333⟩⟩, [
        ⟨⟨false,3085874691477⟩,⟨false,3086539053407⟩⟩,
        ⟨⟨true,209477170162⟩,⟨true,209222182495⟩⟩,
        ⟨⟨false,18526597194⟩,⟨false,18561103125⟩⟩, ⟨⟨true,1734790234⟩,⟨true,1730342358⟩⟩,
        ⟨⟨false,169326925⟩,⟨false,169887640⟩⟩, ⟨⟨true,17098562⟩,⟨true,17028650⟩⟩,
        ⟨⟨false,1747940⟩,⟨false,1756743⟩⟩, ⟨⟨true,183361⟩,⟨true,182097⟩⟩,
        ⟨⟨false,19128⟩,⟨false,19480⟩⟩, ⟨⟨true,2184⟩,⟨true,1936⟩⟩,
        ⟨⟨false,125⟩,⟨false,368⟩⟩, ⟨⟨true,161⟩,⟨false,80⟩⟩], [
        ⟨⟨false,3095171706967⟩,⟨false,3095828360333⟩⟩,
        ⟨⟨true,210345619140⟩,⟨true,210090572398⟩⟩,
        ⟨⟨false,18611581540⟩,⟨false,18646164802⟩⟩, ⟨⟨true,1743352385⟩,⟨true,1738889568⟩⟩,
        ⟨⟨false,170204362⟩,⟨false,170767366⟩⟩, ⟨⟨true,17190341⟩,⟨true,17120113⟩⟩,
        ⟨⟨false,1757592⟩,⟨false,1766434⟩⟩, ⟨⟨true,184393⟩,⟨true,183130⟩⟩,
        ⟨⟨false,19244⟩,⟨false,19593⟩⟩, ⟨⟨true,2199⟩,⟨true,1945⟩⟩,
        ⟨⟨false,127⟩,⟨false,369⟩⟩, ⟨⟨true,161⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩,
        ⟨⟨true,144⟩,⟨false,96⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,3228294716895⟩,⟨false,3228975537747⟩⟩, [
        ⟨⟨false,3218873445749⟩,⟨false,3219562296396⟩⟩,
        ⟨⟨true,203850103808⟩,⟨true,203585911522⟩⟩,
        ⟨⟨false,18774302572⟩,⟨false,18809510559⟩⟩, ⟨⟨true,1723482999⟩,⟨true,1718986805⟩⟩,
        ⟨⟨false,169859918⟩,⟨false,170423876⟩⟩, ⟨⟨true,17072748⟩,⟨true,17002600⟩⟩,
        ⟨⟨false,1749198⟩,⟨false,1758061⟩⟩, ⟨⟨true,183320⟩,⟨true,182007⟩⟩,
        ⟨⟨false,19112⟩,⟨false,19512⟩⟩, ⟨⟨true,2200⟩,⟨true,1904⟩⟩,
        ⟨⟨false,109⟩,⟨false,400⟩⟩, ⟨⟨true,177⟩,⟨false,112⟩⟩], [
        ⟨⟨false,3228294716895⟩,⟨false,3228975537747⟩⟩,
        ⟨⟨true,204712879662⟩,⟨true,204448636690⟩⟩,
        ⟨⟨false,18859554459⟩,⟨false,18894839632⟩⟩, ⟨⟨true,1732032192⟩,⟨true,1727521019⟩⟩,
        ⟨⟨false,170737997⟩,⟨false,171304247⟩⟩, ⟨⟨true,17164494⟩,⟨true,17094028⟩⟩,
        ⟨⟨false,1758852⟩,⟨false,1767754⟩⟩, ⟨⟨true,184352⟩,⟨true,183040⟩⟩,
        ⟨⟨false,19228⟩,⟨false,19625⟩⟩, ⟨⟨true,2215⟩,⟨true,1913⟩⟩,
        ⟨⟨false,111⟩,⟨false,401⟩⟩, ⟨⟨true,177⟩,⟨false,112⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩,
        ⟨⟨true,160⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,3306981562662⟩,⟨false,3307683204145⟩⟩, [
        ⟨⟨false,3297353171830⟩,⟨false,3298063152470⟩⟩,
        ⟨⟨true,198196697890⟩,⟨true,197926575430⟩⟩,
        ⟨⟨false,19187270987⟩,⟨false,19223251677⟩⟩, ⟨⟨true,1692899080⟩,⟨true,1688323601⟩⟩,
        ⟨⟨false,172154856⟩,⟨false,172726843⟩⟩, ⟨⟨true,16898390⟩,⟨true,16827421⟩⟩,
        ⟨⟨false,1762585⟩,⟨false,1771561⟩⟩, ⟨⟨true,182302⟩,⟨true,180937⟩⟩,
        ⟨⟨false,19171⟩,⟨false,19619⟩⟩, ⟨⟨true,2215⟩,⟨true,1871⟩⟩, ⟨⟨false,93⟩,⟨false,432⟩⟩,
        ⟨⟨true,193⟩,⟨false,144⟩⟩], [
        ⟨⟨false,3306981562662⟩,⟨false,3307683204145⟩⟩,
        ⟨⟨true,199044135555⟩,⟨true,198773971512⟩⟩,
        ⟨⟨false,19273674031⟩,⟨false,19309731910⟩⟩, ⟨⟨true,1701360786⟩,⟨true,1696770272⟩⟩,
        ⟨⟨false,173039657⟩,⟨false,173613955⟩⟩, ⟨⟨true,16989613⟩,⟨true,16918324⟩⟩,
        ⟨⟨false,1772281⟩,⟨false,1781293⟩⟩, ⟨⟨true,183331⟩,⟨true,181963⟩⟩,
        ⟨⟨false,19287⟩,⟨false,19732⟩⟩, ⟨⟨true,2230⟩,⟨true,1880⟩⟩, ⟨⟨false,95⟩,⟨false,433⟩⟩,
        ⟨⟨true,193⟩,⟨false,144⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩, ⟨⟨true,176⟩,⟨false,160⟩⟩,
        ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,3352126540520⟩,⟨false,3352843938838⟩⟩, [
        ⟨⟨false,3342262262461⟩,⟨false,3342988221148⟩⟩,
        ⟨⟨true,193618770389⟩,⟨true,193344788127⟩⟩,
        ⟨⟨false,19657212643⟩,⟨false,19693879889⟩⟩, ⟨⟨true,1644315796⟩,⟨true,1639642071⟩⟩,
        ⟨⟨false,177212569⟩,⟨false,177797454⟩⟩, ⟨⟨true,16368313⟩,⟨true,16295620⟩⟩,
        ⟨⟨false,1818496⟩,⟨false,1827720⟩⟩, ⟨⟨true,176387⟩,⟨true,174952⟩⟩,
        ⟨⟨false,19783⟩,⟨false,20281⟩⟩, ⟨⟨true,2170⟩,⟨true,1777⟩⟩, ⟨⟨false,78⟩,⟨false,465⟩⟩,
        ⟨⟨true,209⟩,⟨false,176⟩⟩], [
        ⟨⟨false,3352126540520⟩,⟨false,3352843938838⟩⟩,
        ⟨⟨true,194441822007⟩,⟨true,194167804886⟩⟩,
        ⟨⟨false,19746154469⟩,⟨false,19782899533⟩⟩, ⟨⟨true,1652511381⟩,⟨true,1647822434⟩⟩,
        ⟨⟨false,178125449⟩,⟨false,178712680⟩⟩, ⟨⟨true,16456555⟩,⟨true,16383536⟩⟩,
        ⟨⟨false,1828510⟩,⟨false,1837770⟩⟩, ⟨⟨true,177381⟩,⟨true,175942⟩⟩,
        ⟨⟨false,19901⟩,⟨false,20397⟩⟩, ⟨⟨true,2184⟩,⟨true,1785⟩⟩, ⟨⟨false,80⟩,⟨false,466⟩⟩,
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
    ⟨true, ⟨⟨false,3176623423190⟩,⟨false,3177983812792⟩⟩, [
        ⟨⟨false,3158714098729⟩,⟨false,3160080732762⟩⟩,
        ⟨⟨true,335043215957⟩,⟨true,334683440470⟩⟩,
        ⟨⟨false,35677483864⟩,⟨false,35740336317⟩⟩, ⟨⟨true,3835113556⟩,⟨true,3825576582⟩⟩,
        ⟨⟨false,412511553⟩,⟨false,413860081⟩⟩, ⟨⟨true,44902344⟩,⟨true,44719394⟩⟩,
        ⟨⟨false,4872509⟩,⟨false,4896700⟩⟩, ⟨⟨true,536592⟩,⟨true,533419⟩⟩,
        ⟨⟨false,58643⟩,⟨false,59081⟩⟩, ⟨⟨true,6549⟩,⟨true,6460⟩⟩,
        ⟨⟨false,692⟩,⟨false,749⟩⟩, ⟨⟨true,105⟩,⟨true,56⟩⟩], [
        ⟨⟨false,3176623423190⟩,⟨false,3177983812792⟩⟩,
        ⟨⟨true,336964367483⟩,⟨true,336603857386⟩⟩,
        ⟨⟨false,35884568724⟩,⟨false,35947660592⟩⟩, ⟨⟨true,3857608125⟩,⟨true,3848026859⟩⟩,
        ⟨⟨false,414957761⟩,⟨false,416313218⟩⟩, ⟨⟨true,45171159⟩,⟨true,44987211⟩⟩,
        ⟨⟨false,4901961⟩,⟨false,4926291⟩⟩, ⟨⟨true,539860⟩,⟨true,536673⟩⟩,
        ⟨⟨false,59001⟩,⟨false,59445⟩⟩, ⟨⟨true,6589⟩,⟨true,6499⟩⟩,
        ⟨⟨false,698⟩,⟨false,754⟩⟩, ⟨⟨true,105⟩,⟨true,56⟩⟩, ⟨⟨true,13⟩,⟨false,37⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,4832663978472⟩,⟨false,4834615916000⟩⟩, [
        ⟨⟨false,4809807618355⟩,⟨false,4811769060068⟩⟩,
        ⟨⟨true,462078172784⟩,⟨true,461559444923⟩⟩,
        ⟨⟨false,45541875645⟩,⟨false,45626678427⟩⟩, ⟨⟨true,4613082304⟩,⟨true,4601004455⟩⟩,
        ⟨⟨false,474093809⟩,⟨false,475713790⟩⟩, ⟨⟨true,49867046⟩,⟨true,49656321⟩⟩,
        ⟨⟨false,5271692⟩,⟨false,5298677⟩⟩, ⟨⟨true,569410⟩,⟨true,565933⟩⟩,
        ⟨⟨false,61291⟩,⟨false,61798⟩⟩, ⟨⟨true,6796⟩,⟨true,6656⟩⟩,
        ⟨⟨false,689⟩,⟨false,794⟩⟩, ⟨⟨true,137⟩,⟨true,40⟩⟩], [
        ⟨⟨false,4832663978472⟩,⟨false,4834615916000⟩⟩,
        ⟨⟨true,464388370315⟩,⟨true,463868752694⟩⟩,
        ⟨⟨false,45779845974⟩,⟨false,45864935402⟩⟩, ⟨⟨true,4638059747⟩,⟨true,4625930837⟩⟩,
        ⟨⟨false,476740240⟩,⟨false,478367959⟩⟩, ⟨⟨true,50152263⟩,⟨true,49940456⟩⟩,
        ⟨⟨false,5302482⟩,⟨false,5329617⟩⟩, ⟨⟨true,572789⟩,⟨true,569299⟩⟩,
        ⟨⟨false,61660⟩,⟨false,62171⟩⟩, ⟨⟨true,6836⟩,⟨true,6695⟩⟩,
        ⟨⟨false,695⟩,⟨false,799⟩⟩, ⟨⟨true,137⟩,⟨true,40⟩⟩, ⟨⟨true,29⟩,⟨false,69⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,5667763078234⟩,⟨false,5669954607820⟩⟩, [
        ⟨⟨false,5643935198423⟩,⟨false,5646137399617⟩⟩,
        ⟨⟨true,501730382815⟩,⟨true,501142500898⟩⟩,
        ⟨⟨false,47479215243⟩,⟨false,47570567893⟩⟩, ⟨⟨true,4710993189⟩,⟨true,4698410606⟩⟩,
        ⟨⟨false,479104524⟩,⟨false,480760367⟩⟩, ⟨⟨true,50132246⟩,⟨true,49919048⟩⟩,
        ⟨⟨false,5285675⟩,⟨false,5312852⟩⟩, ⟨⟨true,570197⟩,⟨true,566668⟩⟩,
        ⟨⟨false,61311⟩,⟨false,61866⟩⟩, ⟨⟨true,6828⟩,⟨true,6640⟩⟩,
        ⟨⟨false,673⟩,⟨false,826⟩⟩, ⟨⟨true,169⟩,⟨true,24⟩⟩], [
        ⟨⟨false,5667763078234⟩,⟨false,5669954607820⟩⟩,
        ⟨⟨true,504089458385⟩,⟨true,503500655030⟩⟩,
        ⟨⟨false,47719698343⟩,⟨false,47811344250⟩⟩, ⟨⟨true,4736103024⟩,⟨true,4723468747⟩⟩,
        ⟨⟨false,481757972⟩,⟨false,483421605⟩⟩, ⟨⟨true,50417848⟩,⟨true,50203560⟩⟩,
        ⟨⟨false,5316488⟩,⟨false,5343813⟩⟩, ⟨⟨true,573579⟩,⟨true,570034⟩⟩,
        ⟨⟨false,61680⟩,⟨false,62239⟩⟩, ⟨⟨true,6868⟩,⟨true,6679⟩⟩,
        ⟨⟨false,679⟩,⟨false,831⟩⟩, ⟨⟨true,169⟩,⟨true,24⟩⟩, ⟨⟨true,45⟩,⟨false,101⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,6075112203130⟩,⟨false,6077392265535⟩⟩, [
        ⟨⟨false,6051204822098⟩,⟨false,6053495728428⟩⟩,
        ⟨⟨true,509006217137⟩,⟨true,508388320766⟩⟩,
        ⟨⟨false,47637370698⟩,⟨false,47730024537⟩⟩, ⟨⟨true,4714830961⟩,⟨true,4702200052⟩⟩,
        ⟨⟨false,479200165⟩,⟨false,480857773⟩⟩, ⟨⟨true,50134824⟩,⟨true,49921527⟩⟩,
        ⟨⟨false,5285722⟩,⟨false,5312947⟩⟩, ⟨⟨true,570229⟩,⟨true,566652⟩⟩,
        ⟨⟨false,61295⟩,⟨false,61898⟩⟩, ⟨⟨true,6860⟩,⟨true,6624⟩⟩,
        ⟨⟨false,657⟩,⟨false,858⟩⟩, ⟨⟨true,201⟩,⟨true,8⟩⟩], [
        ⟨⟨false,6075112203130⟩,⟨false,6077392265535⟩⟩,
        ⟨⟨true,511367202478⟩,⟨true,510748379350⟩⟩,
        ⟨⟨false,47877901876⟩,⟨false,47970849360⟩⟩, ⟨⟨true,4739942069⟩,⟨true,4727259448⟩⟩,
        ⟨⟨false,481853647⟩,⟨false,483519045⟩⟩, ⟨⟨true,50420427⟩,⟨true,50206040⟩⟩,
        ⟨⟨false,5316535⟩,⟨false,5343908⟩⟩, ⟨⟨true,573611⟩,⟨true,570018⟩⟩,
        ⟨⟨false,61664⟩,⟨false,62271⟩⟩, ⟨⟨true,6900⟩,⟨true,6663⟩⟩,
        ⟨⟨false,663⟩,⟨false,863⟩⟩, ⟨⟨true,201⟩,⟨true,8⟩⟩, ⟨⟨true,61⟩,⟨false,133⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,6267306670253⟩,⟨false,6269629714582⟩⟩, [
        ⟨⟨false,6243378109918⟩,⟨false,6245712105024⟩⟩,
        ⟨⟨true,506685938378⟩,⟨true,506054790681⟩⟩,
        ⟨⟨false,47679454863⟩,⟨false,47772433922⟩⟩, ⟨⟨true,4713951179⟩,⟨true,4701310106⟩⟩,
        ⟨⟨false,479220020⟩,⟨false,480877990⟩⟩, ⟨⟨true,50134374⟩,⟨true,49921023⟩⟩,
        ⟨⟨false,5285714⟩,⟨false,5312987⟩⟩, ⟨⟨true,570246⟩,⟨true,566621⟩⟩,
        ⟨⟨false,61279⟩,⟨false,61930⟩⟩, ⟨⟨true,6877⟩,⟨true,6593⟩⟩,
        ⟨⟨false,641⟩,⟨false,890⟩⟩, ⟨⟨true,218⟩,⟨false,23⟩⟩], [
        ⟨⟨false,6267306670253⟩,⟨false,6269629714582⟩⟩,
        ⟨⟨true,509046479958⟩,⟨true,508414408051⟩⟩,
        ⟨⟨false,47919996059⟩,⟨false,48013268766⟩⟩, ⟨⟨true,4739062053⟩,⟨true,4726369262⟩⟩,
        ⟨⟨false,481873509⟩,⟨false,483539268⟩⟩, ⟨⟨true,50419976⟩,⟨true,50205536⟩⟩,
        ⟨⟨false,5316527⟩,⟨false,5343948⟩⟩, ⟨⟨true,573628⟩,⟨true,569987⟩⟩,
        ⟨⟨false,61648⟩,⟨false,62303⟩⟩, ⟨⟨true,6917⟩,⟨true,6632⟩⟩,
        ⟨⟨false,647⟩,⟨false,895⟩⟩, ⟨⟨true,218⟩,⟨false,23⟩⟩, ⟨⟨true,77⟩,⟨false,165⟩⟩,
        ⟨⟨true,145⟩,⟨false,95⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,6355017943663⟩,⟨false,6357369742465⟩⟩, [
        ⟨⟨false,6331007543780⟩,⟨false,6333370506730⟩⟩,
        ⟨⟨true,502981112439⟩,⟨true,502343928022⟩⟩,
        ⟨⟨false,47842595677⟩,⟨false,47936047385⟩⟩, ⟨⟨true,4706487406⟩,⟨true,4693816290⟩⟩,
        ⟨⟨false,479573316⟩,⟨false,481233300⟩⟩, ⟨⟨true,50117163⟩,⟨true,49903646⟩⟩,
        ⟨⟨false,5286554⟩,⟨false,5313879⟩⟩, ⟨⟨true,570226⟩,⟨true,566551⟩⟩,
        ⟨⟨false,61263⟩,⟨false,61962⟩⟩, ⟨⟨true,6893⟩,⟨true,6561⟩⟩,
        ⟨⟨false,625⟩,⟨false,922⟩⟩, ⟨⟨true,234⟩,⟨false,55⟩⟩], [
        ⟨⟨false,6355017943663⟩,⟨false,6357369742465⟩⟩,
        ⟨⟨true,505337910209⟩,⟨true,504699806093⟩⟩,
        ⟨⟨false,48083314179⟩,⟨false,48177059442⟩⟩, ⟨⟨true,4731589632⟩,⟨true,4718866791⟩⟩,
        ⟨⟨false,482227238⟩,⟨false,483895013⟩⟩, ⟨⟨true,50402741⟩,⟨true,50188141⟩⟩,
        ⟨⟨false,5317368⟩,⟨false,5344841⟩⟩, ⟨⟨true,573608⟩,⟨true,569917⟩⟩,
        ⟨⟨false,61632⟩,⟨false,62335⟩⟩, ⟨⟨true,6933⟩,⟨true,6600⟩⟩,
        ⟨⟨false,631⟩,⟨false,927⟩⟩, ⟨⟨true,234⟩,⟨false,55⟩⟩, ⟨⟨true,93⟩,⟨false,197⟩⟩,
        ⟨⟨true,161⟩,⟨false,127⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,6393737567809⟩,⟨false,6396106168590⟩⟩, [
        ⟨⟨false,6369623238727⟩,⟨false,6372003151062⟩⟩,
        ⟨⟨true,500172061344⟩,⟨true,499532008852⟩⟩,
        ⟨⟨false,48049817646⟩,⟨false,48143657950⟩⟩, ⟨⟨true,4690984014⟩,⟨true,4678272140⟩⟩,
        ⟨⟨false,480749225⟩,⟨false,482413139⟩⟩, ⟨⟨true,50026816⟩,⟨true,49812883⟩⟩,
        ⟨⟨false,5293564⟩,⟨false,5320970⟩⟩, ⟨⟨true,569695⟩,⟨true,565968⟩⟩,
        ⟨⟨false,61282⟩,⟨false,62029⟩⟩, ⟨⟨true,6909⟩,⟨true,6529⟩⟩,
        ⟨⟨false,609⟩,⟨false,954⟩⟩, ⟨⟨true,250⟩,⟨false,87⟩⟩], [
        ⟨⟨false,6393737567809⟩,⟨false,6396106168590⟩⟩,
        ⟨⟨true,502521083781⟩,⟨true,501880115833⟩⟩,
        ⟨⟨false,48291125905⟩,⟨false,48385259884⟩⟩, ⟨⟨true,4716040910⟩,⟨true,4703277277⟩⟩,
        ⟨⟨false,483406678⟩,⟨false,485078384⟩⟩, ⟨⟨true,50312114⟩,⟨true,50097100⟩⟩,
        ⟨⟨false,5324397⟩,⟨false,5351952⟩⟩, ⟨⟨true,573075⟩,⟨true,569333⟩⟩,
        ⟨⟨false,61651⟩,⟨false,62403⟩⟩, ⟨⟨true,6949⟩,⟨true,6568⟩⟩,
        ⟨⟨false,615⟩,⟨false,959⟩⟩, ⟨⟨true,250⟩,⟨false,87⟩⟩, ⟨⟨true,109⟩,⟨false,229⟩⟩,
        ⟨⟨true,177⟩,⟨false,159⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,6410271186853⟩,⟨false,6412648748306⟩⟩, [
        ⟨⟨false,6386067879626⟩,⟨false,6388456824788⟩⟩,
        ⟨⟨true,498470715625⟩,⟨true,497829085384⟩⟩,
        ⟨⟨false,48227080743⟩,⟨false,48321177139⟩⟩, ⟨⟨true,4672383363⟩,⟨true,4659633535⟩⟩,
        ⟨⟨false,482715003⟩,⟨false,484384021⟩⟩, ⟨⟨true,49817611⟩,⟨true,49603003⟩⟩,
        ⟨⟨false,5315961⟩,⟨false,5343494⟩⟩, ⟨⟨true,567298⟩,⟨true,563515⟩⟩,
        ⟨⟨false,61521⟩,⟨false,62316⟩⟩, ⟨⟨true,6905⟩,⟨true,6477⟩⟩,
        ⟨⟨false,593⟩,⟨false,986⟩⟩, ⟨⟨true,266⟩,⟨false,119⟩⟩], [
        ⟨⟨false,6410271186853⟩,⟨false,6412648748306⟩⟩,
        ⟨⟨true,500810400485⟩,⟨true,500167857835⟩⟩,
        ⟨⟨false,48469375791⟩,⟨false,48563766234⟩⟩, ⟨⟨true,4697335230⟩,⟨true,4684533552⟩⟩,
        ⟨⟨false,485383712⟩,⟨false,487060538⟩⟩, ⟨⟨true,50101692⟩,⟨true,49886004⟩⟩,
        ⟨⟨false,5346928⟩,⟨false,5374608⟩⟩, ⟨⟨true,570665⟩,⟨true,566867⟩⟩,
        ⟨⟨false,61890⟩,⟨false,62694⟩⟩, ⟨⟨true,6945⟩,⟨true,6516⟩⟩,
        ⟨⟨false,599⟩,⟨false,991⟩⟩, ⟨⟨true,266⟩,⟨false,119⟩⟩, ⟨⟨true,125⟩,⟨false,261⟩⟩,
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
        (hz : (⟨⟨false,560328041078⟩,⟨false,570900268268⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 2 bands d0 d1 θ :=
    enclose (p := 2) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,560328041078⟩,⟨false,570900268268⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA112) (ab := accB112)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z78B1
