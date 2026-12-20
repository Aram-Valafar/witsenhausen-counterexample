import Discharge.CalEarly.P2Z82D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z82B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P2Z82D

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

private def midA : Iv := ⟨⟨false,14877933752590⟩,⟨false,14880013319141⟩⟩
private def halfA : Iv := ⟨⟨false,3800972791704⟩,⟨false,3801020830365⟩⟩
private def midB : Iv := ⟨⟨false,22694292233325⟩,⟨false,22696488034924⟩⟩
private def halfB : Iv := ⟨⟨false,4015385689027⟩,⟨false,4015453885422⟩⟩
private def midDiff : Iv := ⟨⟨true,7816474715785⟩,⟨true,7816358480733⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3893163237745⟩,⟨true,3893099756839⟩⟩,
    ⟨⟨false,129442916251⟩,⟨false,129443348362⟩⟩, ⟨⟨false,827476669⟩,⟨false,827574761⟩⟩,
    ⟨⟨true,15626100⟩,⟨true,15625069⟩⟩, ⟨⟨true,779280⟩,⟨true,779212⟩⟩,
    ⟨⟨false,14837⟩,⟨false,14842⟩⟩, ⟨⟨false,822⟩,⟨false,825⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3893101440170⟩,⟨false,3893161586868⟩⟩,
    ⟨⟨false,132052245573⟩,⟨false,132053244004⟩⟩, ⟨⟨false,1180166444⟩,⟨false,1180264329⟩⟩,
    ⟨⟨true,13613048⟩,⟨true,13612907⟩⟩, ⟨⟨true,1048234⟩,⟨true,1048135⟩⟩,
    ⟨⟨false,10890⟩,⟨false,10895⟩⟩, ⟨⟨false,1363⟩,⟨false,1367⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1181752511729⟩,⟨false,1182089881747⟩⟩, [
        ⟨⟨false,1175404632319⟩,⟨false,1175746146087⟩⟩,
        ⟨⟨true,121648346557⟩,⟨true,121536487730⟩⟩,
        ⟨⟨false,12646553803⟩,⟨false,12666717913⟩⟩, ⟨⟨true,1327112192⟩,⟨true,1324050021⟩⟩,
        ⟨⟨false,139446535⟩,⟨false,139875411⟩⟩, ⟨⟨true,14827136⟩,⟨true,14769761⟩⟩,
        ⟨⟨false,1572820⟩,⟨false,1580305⟩⟩, ⟨⟨true,169314⟩,⟨true,168336⟩⟩,
        ⟨⟨false,18089⟩,⟨false,18243⟩⟩, ⟨⟨true,1992⟩,⟨true,1932⟩⟩,
        ⟨⟨false,187⟩,⟨false,238⟩⟩, ⟨⟨true,49⟩,⟨false,1⟩⟩], [
        ⟨⟨false,1181752511729⟩,⟨false,1182089881747⟩⟩,
        ⟨⟨true,122313013533⟩,⟨true,122201107912⟩⟩,
        ⟨⟨false,12716552440⟩,⟨false,12736775041⟩⟩, ⟨⟨true,1334538644⟩,⟨true,1331464291⟩⟩,
        ⟨⟨false,140236110⟩,⟨false,140666951⟩⟩, ⟨⟨true,14911938⟩,⟨true,14854274⟩⟩,
        ⟨⟨false,1581912⟩,⟨false,1589435⟩⟩, ⟨⟨true,170299⟩,⟨true,169319⟩⟩,
        ⟨⟨false,18197⟩,⟨false,18348⟩⟩, ⟨⟨true,2004⟩,⟨true,1945⟩⟩,
        ⟨⟨false,189⟩,⟨false,239⟩⟩, ⟨⟨true,49⟩,⟨false,1⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1992161962294⟩,⟨false,1992679074591⟩⟩, [
        ⟨⟨false,1983529277563⟩,⟨false,1984052877989⟩⟩,
        ⟨⟨true,182020894766⟩,⟨true,181842410102⟩⟩,
        ⟨⟨false,17202372261⟩,⟨false,17231939126⟩⟩, ⟨⟨true,1676389106⟩,⟨true,1672247020⟩⟩,
        ⟨⟨false,166350467⟩,⟨false,166892820⟩⟩, ⟨⟨true,16938369⟩,⟨true,16869606⟩⟩,
        ⟨⟨false,1738223⟩,⟨false,1746845⟩⟩, ⟨⟨true,182579⟩,⟨true,181461⟩⟩,
        ⟨⟨false,19119⟩,⟨false,19328⟩⟩, ⟨⟨true,2101⟩,⟨true,1992⟩⟩,
        ⟨⟨false,173⟩,⟨false,272⟩⟩, ⟨⟨true,81⟩,⟨false,17⟩⟩], [
        ⟨⟨false,1992161962294⟩,⟨false,1992679074591⟩⟩,
        ⟨⟨true,182860196049⟩,⟨true,182681659614⟩⟩,
        ⟨⟨false,17285864196⟩,⟨false,17315505127⟩⟩, ⟨⟨true,1684871214⟩,⟨true,1680714469⟩⟩,
        ⟨⟨false,167223001⟩,⟨false,167767635⟩⟩, ⟨⟨true,17029794⟩,⟨true,16960707⟩⟩,
        ⟨⟨false,1747841⟩,⟨false,1756507⟩⟩, ⟨⟨true,183603⟩,⟨true,182487⟩⟩,
        ⟨⟨false,19230⟩,⟨false,19436⟩⟩, ⟨⟨true,2113⟩,⟨true,2005⟩⟩,
        ⟨⟨false,175⟩,⟨false,273⟩⟩, ⟨⟨true,81⟩,⟨false,17⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2531596643665⟩,⟨false,2532199359615⟩⟩, [
        ⟨⟨false,2522381972119⟩,⟨false,2522992174881⟩⟩,
        ⟨⟨true,206658998931⟩,⟨true,206440878042⟩⟩,
        ⟨⟨false,18362765378⟩,⟨false,18396088338⟩⟩, ⟨⟨true,1733018552⟩,⟨true,1728593252⟩⟩,
        ⟨⟨false,169155202⟩,⟨false,169717159⟩⟩, ⟨⟨true,17082240⟩,⟨true,17012141⟩⟩,
        ⟨⟨false,1745578⟩,⟨false,1754320⟩⟩, ⟨⟨true,182994⟩,⟨true,181824⟩⟩,
        ⟨⟨false,19119⟩,⟨false,19376⟩⟩, ⟨⟨true,2133⟩,⟨true,1976⟩⟩,
        ⟨⟨false,157⟩,⟨false,304⟩⟩, ⟨⟨true,113⟩,⟨false,33⟩⟩], [
        ⟨⟨false,2531596643665⟩,⟨false,2532199359615⟩⟩,
        ⟨⟨true,207526564214⟩,⟨true,207308387121⟩⟩,
        ⟨⟨false,18447663986⟩,⟨false,18481064050⟩⟩, ⟨⟨true,1741572463⟩,⟨true,1737132200⟩⟩,
        ⟨⟨false,170031437⟩,⟨false,170595697⟩⟩, ⟨⟨true,17173860⟩,⟨true,17103436⟩⟩,
        ⟨⟨false,1755207⟩,⟨false,1763993⟩⟩, ⟨⟨true,184018⟩,⟨true,182852⟩⟩,
        ⟨⟨false,19230⟩,⟨false,19484⟩⟩, ⟨⟨true,2145⟩,⟨true,1989⟩⟩,
        ⟨⟨false,159⟩,⟨false,305⟩⟩, ⟨⟨true,113⟩,⟨false,33⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2880118163095⟩,⟨false,2880754400152⟩⟩, [
        ⟨⟨false,2870843564276⟩,⟨false,2871487474060⟩⟩,
        ⟨⟨true,212425288055⟩,⟨true,212183335664⟩⟩,
        ⟨⟨false,18481925557⟩,⟨false,18516231885⟩⟩, ⟨⟨true,1735792200⟩,⟨true,1731332013⟩⟩,
        ⟨⟨false,169221792⟩,⟨false,169784980⟩⟩, ⟨⟨true,17083981⟩,⟨true,17013802⟩⟩,
        ⟨⟨false,1745601⟩,⟨false,1754391⟩⟩, ⟨⟨true,183026⟩,⟨true,181808⟩⟩,
        ⟨⟨false,19103⟩,⟨false,19408⟩⟩, ⟨⟨true,2165⟩,⟨true,1960⟩⟩,
        ⟨⟨false,141⟩,⟨false,336⟩⟩, ⟨⟨true,145⟩,⟨false,49⟩⟩], [
        ⟨⟨false,2880118163095⟩,⟨false,2880754400152⟩⟩,
        ⟨⟨true,213294233041⟩,⟨true,213052221649⟩⟩,
        ⟨⟨false,18566857648⟩,⟨false,18601241332⟩⟩, ⟨⟨true,1744346966⟩,⟨true,1739871808⟩⟩,
        ⟨⟨false,170098047⟩,⟨false,170663540⟩⟩, ⟨⟨true,17175601⟩,⟨true,17105098⟩⟩,
        ⟨⟨false,1755230⟩,⟨false,1764064⟩⟩, ⟨⟨true,184050⟩,⟨true,182836⟩⟩,
        ⟨⟨false,19214⟩,⟨false,19516⟩⟩, ⟨⟨true,2177⟩,⟨true,1973⟩⟩,
        ⟨⟨false,143⟩,⟨false,337⟩⟩, ⟨⟨true,145⟩,⟨false,49⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,3098673984842⟩,⟨false,3099332080857⟩⟩, [
        ⟨⟨false,3089373470672⟩,⟨false,3090039366719⟩⟩,
        ⟨⟨true,209624844618⟩,⟨true,209368237519⟩⟩,
        ⟨⟨false,18533417716⟩,⟨false,18568134256⟩⟩, ⟨⟨true,1734710622⟩,⟨true,1730237332⟩⟩,
        ⟨⟨false,169246191⟩,⟨false,169809838⟩⟩, ⟨⟨true,17083422⟩,⟨true,17013187⟩⟩,
        ⟨⟨false,1745596⟩,⟨false,1754434⟩⟩, ⟨⟨true,183042⟩,⟨true,181776⟩⟩,
        ⟨⟨false,19087⟩,⟨false,19440⟩⟩, ⟨⟨true,2181⟩,⟨true,1928⟩⟩,
        ⟨⟨false,125⟩,⟨false,368⟩⟩, ⟨⟨true,161⟩,⟨false,81⟩⟩], [
        ⟨⟨false,3098673984842⟩,⟨false,3099332080857⟩⟩,
        ⟨⟨true,210493243798⟩,⟨true,210236581044⟩⟩,
        ⟨⟨false,18618362091⟩,⟨false,18653156049⟩⟩, ⟨⟨true,1743265098⟩,⟨true,1738776833⟩⟩,
        ⟨⟨false,170122454⟩,⟨false,170688404⟩⟩, ⟨⟨true,17175041⟩,⟨true,17104483⟩⟩,
        ⟨⟨false,1755225⟩,⟨false,1764107⟩⟩, ⟨⟨true,184066⟩,⟨true,182804⟩⟩,
        ⟨⟨false,19198⟩,⟨false,19548⟩⟩, ⟨⟨true,2193⟩,⟨true,1941⟩⟩,
        ⟨⟨false,127⟩,⟨false,369⟩⟩, ⟨⟨true,161⟩,⟨false,81⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩,
        ⟨⟨true,144⟩,⟨false,96⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,3231699409812⟩,⟨false,3232381682406⟩⟩, [
        ⟨⟨false,3222274425368⟩,⟨false,3222964821760⟩⟩,
        ⟨⟨true,203994765067⟩,⟨true,203728904586⟩⟩,
        ⟨⟨false,18781546730⟩,⟨false,18816970442⟩⟩, ⟨⟨true,1723371637⟩,⟨true,1718849653⟩⟩,
        ⟨⟨false,169781235⟩,⟨false,170348150⟩⟩, ⟨⟨true,17057484⟩,⟨true,16987009⟩⟩,
        ⟨⟨false,1746864⟩,⟨false,1755759⟩⟩, ⟨⟨true,183000⟩,⟨true,181686⟩⟩,
        ⟨⟨false,19071⟩,⟨false,19472⟩⟩, ⟨⟨true,2197⟩,⟨true,1896⟩⟩,
        ⟨⟨false,109⟩,⟨false,400⟩⟩, ⟨⟨true,177⟩,⟨false,113⟩⟩], [
        ⟨⟨false,3231699409812⟩,⟨false,3232381682406⟩⟩,
        ⟨⟨true,204857475109⟩,⟨true,204591567420⟩⟩,
        ⟨⟨false,18866759677⟩,⟨false,18902260663⟩⟩, ⟨⟨true,1731913096⟩,⟨true,1727376096⟩⟩,
        ⟨⟨false,170658143⟩,⟨false,171227367⟩⟩, ⟨⟨true,17149069⟩,⟨true,17078270⟩⟩,
        ⟨⟨false,1756494⟩,⟨false,1765433⟩⟩, ⟨⟨true,184024⟩,⟨true,182714⟩⟩,
        ⟨⟨false,19182⟩,⟨false,19580⟩⟩, ⟨⟨true,2209⟩,⟨true,1909⟩⟩,
        ⟨⟨false,111⟩,⟨false,401⟩⟩, ⟨⟨true,177⟩,⟨false,113⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩,
        ⟨⟨true,160⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,3310288632985⟩,⟨false,3310991719056⟩⟩, [
        ⟨⟨false,3300656473675⟩,⟨false,3301367995063⟩⟩,
        ⟨⟨true,198344101420⟩,⟨true,198072285197⟩⟩,
        ⟨⟨false,19194620178⟩,⟨false,19230821011⟩⟩, ⟨⟨true,1692757892⟩,⟨true,1688156086⟩⟩,
        ⟨⟨false,172080027⟩,⟨false,172655027⟩⟩, ⟨⟨true,16882715⟩,⟨true,16811411⟩⟩,
        ⟨⟨false,1760293⟩,⟨false,1769300⟩⟩, ⟨⟨true,181979⟩,⟨true,180610⟩⟩,
        ⟨⟨false,19130⟩,⟨false,19579⟩⟩, ⟨⟨true,2212⟩,⟨true,1863⟩⟩, ⟨⟨false,93⟩,⟨false,432⟩⟩,
        ⟨⟨true,193⟩,⟨false,145⟩⟩], [
        ⟨⟨false,3310288632985⟩,⟨false,3310991719056⟩⟩,
        ⟨⟨true,199191458135⟩,⟨true,198919603884⟩⟩,
        ⟨⟨false,19280986228⟩,⟨false,19317264337⟩⟩, ⟨⟨true,1701211661⟩,⟨true,1696594772⟩⟩,
        ⟨⟨false,172963679⟩,⟨false,173541005⟩⟩, ⟨⟨true,16973772⟩,⟨true,16902147⟩⟩,
        ⟨⟨false,1769965⟩,⟨false,1779015⟩⟩, ⟨⟨true,182999⟩,⟨true,181636⟩⟩,
        ⟨⟨false,19241⟩,⟨false,19687⟩⟩, ⟨⟨true,2224⟩,⟨true,1876⟩⟩, ⟨⟨false,95⟩,⟨false,433⟩⟩,
        ⟨⟨true,193⟩,⟨false,145⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩, ⟨⟨true,176⟩,⟨false,160⟩⟩,
        ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,3355354460699⟩,⟨false,3356073288358⟩⟩, [
        ⟨⟨false,3345486570031⟩,⟨false,3346214055769⟩⟩,
        ⟨⟨true,193771719516⟩,⟨true,193496031011⟩⟩,
        ⟨⟨false,19664246510⟩,⟨false,19701136949⟩⟩, ⟨⟨true,1644181288⟩,⟨true,1639480702⟩⟩,
        ⟨⟨false,177139711⟩,⟨false,177727688⟩⟩, ⟨⟨true,16352155⟩,⟨true,16279117⟩⟩,
        ⟨⟨false,1816284⟩,⟨false,1825538⟩⟩, ⟨⟨true,176050⟩,⟨true,174613⟩⟩,
        ⟨⟨false,19742⟩,⟨false,20241⟩⟩, ⟨⟨true,2166⟩,⟨true,1768⟩⟩, ⟨⟨false,78⟩,⟨false,465⟩⟩,
        ⟨⟨true,209⟩,⟨false,177⟩⟩], [
        ⟨⟨false,3355354460699⟩,⟨false,3356073288358⟩⟩,
        ⟨⟨true,194594693289⟩,⟨true,194318973561⟩⟩,
        ⟨⟨false,19753152354⟩,⟨false,19790120703⟩⟩, ⟨⟨true,1652368692⟩,⟨true,1647652834⟩⟩,
        ⟨⟨false,178051481⟩,⟨false,178641823⟩⟩, ⟨⟨true,16440225⟩,⟨true,16366858⟩⟩,
        ⟨⟨false,1826276⟩,⟨false,1835572⟩⟩, ⟨⟨true,177039⟩,⟨true,175602⟩⟩,
        ⟨⟨false,19857⟩,⟨false,20352⟩⟩, ⟨⟨true,2177⟩,⟨true,1781⟩⟩, ⟨⟨false,80⟩,⟨false,466⟩⟩,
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
    ⟨true, ⟨⟨false,3183241119360⟩,⟨false,3184605490413⟩⟩, [
        ⟨⟨false,3165273898309⟩,⟨false,3166644518247⟩⟩,
        ⟨⟨true,335933340021⟩,⟨true,335572558575⟩⟩,
        ⟨⟨false,35792721591⟩,⟨false,35855773281⟩⟩, ⟨⟨true,3849674774⟩,⟨true,3840103124⟩⟩,
        ⟨⟨false,414309556⟩,⟨false,415663660⟩⟩, ⟨⟨true,45122978⟩,⟨true,44939180⟩⟩,
        ⟨⟨false,4899139⟩,⟨false,4923460⟩⟩, ⟨⟨true,539815⟩,⟨true,536627⟩⟩,
        ⟨⟨false,59027⟩,⟨false,59468⟩⟩, ⟨⟨true,6595⟩,⟨true,6504⟩⟩,
        ⟨⟨false,699⟩,⟨false,754⟩⟩, ⟨⟨true,106⟩,⟨true,56⟩⟩], [
        ⟨⟨false,3183241119360⟩,⟨false,3184605490413⟩⟩,
        ⟨⟨true,337861793022⟩,⟨true,337500273086⟩⟩,
        ⟨⟨false,36000709647⟩,⟨false,36064001837⟩⟩, ⟨⟨true,3872279955⟩,⟨true,3862663807⟩⟩,
        ⟨⟨false,416769142⟩,⟨false,418130212⟩⟩, ⟨⟨true,45393410⟩,⟨true,45208608⟩⟩,
        ⟨⟨false,4928789⟩,⟨false,4953242⟩⟩, ⟨⟨true,543108⟩,⟨true,539904⟩⟩,
        ⟨⟨false,59391⟩,⟨false,59834⟩⟩, ⟨⟨true,6634⟩,⟨true,6545⟩⟩,
        ⟨⟨false,704⟩,⟨false,759⟩⟩, ⟨⟨true,106⟩,⟨true,56⟩⟩, ⟨⟨true,13⟩,⟨false,37⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,4841778904981⟩,⟨false,4843736287664⟩⟩, [
        ⟨⟨false,4818849522805⟩,⟨false,4820816418092⟩⟩,
        ⟨⟨true,463258973667⟩,⟨true,462738892939⟩⟩,
        ⟨⟨false,45687260102⟩,⟨false,45772322164⟩⟩, ⟨⟨true,4630605224⟩,⟨true,4618484094⟩⟩,
        ⟨⟨false,476171816⟩,⟨false,477798470⟩⟩, ⟨⟨true,50113845⟩,⟨true,49902143⟩⟩,
        ⟨⟨false,5300714⟩,⟨false,5327842⟩⟩, ⟨⟨true,572852⟩,⟨true,569361⟩⟩,
        ⟨⟨false,61700⟩,⟨false,62204⟩⟩, ⟨⟨true,6847⟩,⟨true,6701⟩⟩,
        ⟨⟨false,696⟩,⟨false,799⟩⟩, ⟨⟨true,138⟩,⟨true,40⟩⟩], [
        ⟨⟨false,4841778904981⟩,⟨false,4843736287664⟩⟩,
        ⟨⟨true,465577955027⟩,⟨true,465056979883⟩⟩,
        ⟨⟨false,45926274099⟩,⟨false,46011624099⟩⟩, ⟨⟨true,4655706371⟩,⟨true,4643533944⟩⟩,
        ⟨⟨false,478832819⟩,⟨false,480467258⟩⟩, ⟨⟨true,50400790⟩,⟨true,50187994⟩⟩,
        ⟨⟨false,5331713⟩,⟨false,5358984⟩⟩, ⟨⟨true,576257⟩,⟨true,572749⟩⟩,
        ⟨⟨false,62071⟩,⟨false,62576⟩⟩, ⟨⟨true,6887⟩,⟨true,6743⟩⟩,
        ⟨⟨false,701⟩,⟨false,804⟩⟩, ⟨⟨true,138⟩,⟨true,40⟩⟩, ⟨⟨true,29⟩,⟨false,69⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,5677650549071⟩,⟨false,5679848020692⟩⟩, [
        ⟨⟨false,5653746405026⟩,⟨false,5655954558582⟩⟩,
        ⟨⟨true,502997051095⟩,⟨true,502407710916⟩⟩,
        ⟨⟨false,47631067060⟩,⟨false,47722695272⟩⟩, ⟨⟨true,4728951633⟩,⟨true,4716323996⟩⟩,
        ⟨⟨false,481210215⟩,⟨false,482872899⟩⟩, ⟨⟨true,50380785⟩,⟨true,50166595⟩⟩,
        ⟨⟨false,5314802⟩,⟨false,5342127⟩⟩, ⟨⟨true,573647⟩,⟨true,570101⟩⟩,
        ⟨⟨false,61720⟩,⟨false,62272⟩⟩, ⟨⟨true,6879⟩,⟨true,6685⟩⟩,
        ⟨⟨false,680⟩,⟨false,831⟩⟩, ⟨⟨true,170⟩,⟨true,24⟩⟩], [
        ⟨⟨false,5677650549071⟩,⟨false,5679848020692⟩⟩,
        ⟨⟨true,505365128097⟩,⟨true,504774861692⟩⟩,
        ⟨⟨false,47872607706⟩,⟨false,47964530505⟩⟩, ⟨⟨true,4754186040⟩,⟨true,4741506474⟩⟩,
        ⟨⟨false,483878293⟩,⟨false,485548809⟩⟩, ⟨⟨true,50668117⟩,⟨true,50452828⟩⟩,
        ⟨⟨false,5345823⟩,⟨false,5373287⟩⟩, ⟨⟨true,577052⟩,⟨true,573492⟩⟩,
        ⟨⟨false,62091⟩,⟨false,62644⟩⟩, ⟨⟨true,6919⟩,⟨true,6727⟩⟩,
        ⟨⟨false,685⟩,⟨false,836⟩⟩, ⟨⟨true,170⟩,⟨true,24⟩⟩, ⟨⟨true,45⟩,⟨false,101⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,6085136007042⟩,⟨false,6087422169208⟩⟩, [
        ⟨⟨false,6061151914748⟩,⟨false,6063448932019⟩⟩,
        ⟨⟨true,510298796368⟩,⟨true,509679417303⟩⟩,
        ⟨⟨false,47790113372⟩,⟨false,47883047009⟩⟩, ⟨⟨true,4732818366⟩,⟨true,4720142151⟩⟩,
        ⟨⟨false,481306768⟩,⟨false,482971222⟩⟩, ⟨⟨true,50383392⟩,⟨true,50169103⟩⟩,
        ⟨⟨false,5314849⟩,⟨false,5342224⟩⟩, ⟨⟨true,573679⟩,⟨true,570085⟩⟩,
        ⟨⟨false,61704⟩,⟨false,62304⟩⟩, ⟨⟨true,6911⟩,⟨true,6669⟩⟩,
        ⟨⟨false,664⟩,⟨false,863⟩⟩, ⟨⟨true,202⟩,⟨true,8⟩⟩], [
        ⟨⟨false,6085136007042⟩,⟨false,6087422169208⟩⟩,
        ⟨⟨true,512668797581⟩,⟨true,512048486931⟩⟩,
        ⟨⟨false,48031702551⟩,⟨false,48124931162⟩⟩, ⟨⟨true,4758054061⟩,⟨true,4745325896⟩⟩,
        ⟨⟨false,483974880⟩,⟨false,485647168⟩⟩, ⟨⟨true,50670725⟩,⟨true,50455337⟩⟩,
        ⟨⟨false,5345870⟩,⟨false,5373384⟩⟩, ⟨⟨true,577084⟩,⟨true,573476⟩⟩,
        ⟨⟨false,62075⟩,⟨false,62676⟩⟩, ⟨⟨true,6951⟩,⟨true,6711⟩⟩,
        ⟨⟨false,669⟩,⟨false,868⟩⟩, ⟨⟨true,202⟩,⟨true,8⟩⟩, ⟨⟨true,61⟩,⟨false,133⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,6277279874689⟩,⟨false,6279609068912⟩⟩, [
        ⟨⟨false,6253274738652⟩,⟨false,6255614894211⟩⟩,
        ⟨⟨true,507989902072⟩,⟨true,507357270942⟩⟩,
        ⟨⟨false,47831927513⟩,⟨false,47925185514⟩⟩, ⟨⟨true,4731945811⟩,⟨true,4719259488⟩⟩,
        ⟨⟨false,481326426⟩,⟨false,482991236⟩⟩, ⟨⟨true,50382946⟩,⟨true,50168605⟩⟩,
        ⟨⟨false,5314841⟩,⟨false,5342264⟩⟩, ⟨⟨true,573696⟩,⟨true,570054⟩⟩,
        ⟨⟨false,61688⟩,⟨false,62336⟩⟩, ⟨⟨true,6928⟩,⟨true,6638⟩⟩,
        ⟨⟨false,648⟩,⟨false,895⟩⟩, ⟨⟨true,219⟩,⟨false,23⟩⟩], [
        ⟨⟨false,6277279874689⟩,⟨false,6279609068912⟩⟩,
        ⟨⟨true,510359463162⟩,⟨true,509725902976⟩⟩,
        ⟨⟨false,48073526611⟩,⟨false,48167079590⟩⟩, ⟨⟨true,4757181274⟩,⟨true,4744442992⟩⟩,
        ⟨⟨false,483994546⟩,⟨false,485667188⟩⟩, ⟨⟨true,50670279⟩,⟨true,50454839⟩⟩,
        ⟨⟨false,5345862⟩,⟨false,5373424⟩⟩, ⟨⟨true,577101⟩,⟨true,573445⟩⟩,
        ⟨⟨false,62059⟩,⟨false,62708⟩⟩, ⟨⟨true,6968⟩,⟨true,6680⟩⟩,
        ⟨⟨false,653⟩,⟨false,900⟩⟩, ⟨⟨true,219⟩,⟨false,23⟩⟩, ⟨⟨true,77⟩,⟨false,165⟩⟩,
        ⟨⟨true,145⟩,⟨false,95⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,6364914946864⟩,⟨false,6367272903080⟩⟩, [
        ⟨⟨false,6340828243552⟩,⟨false,6343197374052⟩⟩,
        ⟨⟨true,504293047029⟩,⟨true,503654383470⟩⟩,
        ⟨⟨false,47994525166⟩,⟨false,48088254846⟩⟩, ⟨⟨true,4724514992⟩,⟨true,4711798718⟩⟩,
        ⟨⟨false,481677804⟩,⟨false,483344619⟩⟩, ⟨⟨true,50365843⟩,⟨true,50151343⟩⟩,
        ⟨⟨false,5315671⟩,⟨false,5343151⟩⟩, ⟨⟨true,573677⟩,⟨true,569986⟩⟩,
        ⟨⟨false,61672⟩,⟨false,62368⟩⟩, ⟨⟨true,6944⟩,⟨true,6606⟩⟩,
        ⟨⟨false,632⟩,⟨false,927⟩⟩, ⟨⟨true,235⟩,⟨false,55⟩⟩], [
        ⟨⟨false,6364914946864⟩,⟨false,6367272903080⟩⟩,
        ⟨⟨true,506658880832⟩,⟨true,506019292714⟩⟩,
        ⟨⟨false,48236300608⟩,⟨false,48330325172⟩⟩, ⟨⟨true,4749741862⟩,⟨true,4736973623⟩⟩,
        ⟨⟨false,484346354⟩,⟨false,486021003⟩⟩, ⟨⟨true,50653155⟩,⟨true,50437554⟩⟩,
        ⟨⟨false,5346694⟩,⟨false,5374312⟩⟩, ⟨⟨true,577082⟩,⟨true,573377⟩⟩,
        ⟨⟨false,62043⟩,⟨false,62740⟩⟩, ⟨⟨true,6984⟩,⟨true,6648⟩⟩,
        ⟨⟨false,637⟩,⟨false,932⟩⟩, ⟨⟨true,235⟩,⟨false,55⟩⟩, ⟨⟨true,93⟩,⟨false,197⟩⟩,
        ⟨⟨true,161⟩,⟨false,127⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,6403577196883⟩,⟨false,6405951946532⟩⟩, [
        ⟨⟨false,6379386865597⟩,⟨false,6381772936647⟩⟩,
        ⟨⟨true,501490172345⟩,⟨true,500848644841⟩⟩,
        ⟨⟨false,48201146631⟩,⟨false,48295264084⟩⟩, ⟨⟨true,4709067035⟩,⟨true,4696310111⟩⟩,
        ⟨⟨false,482848735⟩,⟨false,484519468⟩⟩, ⟨⟨true,50275935⟩,⟨true,50061022⟩⟩,
        ⟨⟨false,5322641⟩,⟨false,5350202⟩⟩, ⟨⟨true,573150⟩,⟨true,569407⟩⟩,
        ⟨⟨false,61691⟩,⟨false,62435⟩⟩, ⟨⟨true,6960⟩,⟨true,6574⟩⟩,
        ⟨⟨false,616⟩,⟨false,959⟩⟩, ⟨⟨true,251⟩,⟨false,87⟩⟩], [
        ⟨⟨false,6403577196883⟩,⟨false,6405951946532⟩⟩,
        ⟨⟨true,503848258622⟩,⟨true,503205810790⟩⟩,
        ⟨⟨false,48443509333⟩,⟨false,48537921792⟩⟩, ⟨⟨true,4734248795⟩,⟨true,4721439874⟩⟩,
        ⟨⟨false,485520798⟩,⟨false,487199361⟩⟩, ⟨⟨true,50562972⟩,⟨true,50346956⟩⟩,
        ⟨⟨false,5353685⟩,⟨false,5381386⟩⟩, ⟨⟨true,576551⟩,⟨true,572797⟩⟩,
        ⟨⟨false,62062⟩,⟨false,62807⟩⟩, ⟨⟨true,7000⟩,⟨true,6616⟩⟩,
        ⟨⟨false,621⟩,⟨false,964⟩⟩, ⟨⟨true,251⟩,⟨false,87⟩⟩, ⟨⟨true,109⟩,⟨false,229⟩⟩,
        ⟨⟨true,177⟩,⟨false,159⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,6420076057454⟩,⟨false,6422459756803⟩⟩, [
        ⟨⟨false,6395797020787⟩,⟨false,6398192113513⟩⟩,
        ⟨⟨true,499793223148⟩,⟨true,499150120980⟩⟩,
        ⟨⟨false,48377866676⟩,⟨false,48472239576⟩⟩, ⟨⟨true,4690532144⟩,⟨true,4677737372⟩⟩,
        ⟨⟨false,484806651⟩,⟨false,486482471⟩⟩, ⟨⟨true,50067660⟩,⟨true,49852078⟩⟩,
        ⟨⟨false,5344930⟩,⟨false,5372614⟩⟩, ⟨⟨true,570768⟩,⟨true,566968⟩⟩,
        ⟨⟨false,61927⟩,⟨false,62720⟩⟩, ⟨⟨true,6956⟩,⟨true,6522⟩⟩,
        ⟨⟨false,600⟩,⟨false,991⟩⟩, ⟨⟨true,267⟩,⟨false,119⟩⟩], [
        ⟨⟨false,6420076057454⟩,⟨false,6422459756803⟩⟩,
        ⟨⟨true,502142004875⟩,⟨true,501497985419⟩⟩,
        ⟨⟨false,48621212221⟩,⟨false,48715880499⟩⟩, ⟨⟨true,4715609341⟩,⟨true,4702762484⟩⟩,
        ⟨⟨false,487489915⟩,⟨false,489173579⟩⟩, ⟨⟨true,50353492⟩,⟨true,50136800⟩⟩,
        ⟨⟨false,5376106⟩,⟨false,5403930⟩⟩, ⟨⟨true,574155⟩,⟨true,570345⟩⟩,
        ⟨⟨false,62300⟩,⟨false,63094⟩⟩, ⟨⟨true,6996⟩,⟨true,6564⟩⟩,
        ⟨⟨false,605⟩,⟨false,996⟩⟩, ⟨⟨true,267⟩,⟨false,119⟩⟩, ⟨⟨true,125⟩,⟨false,261⟩⟩,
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
        (hz : (⟨⟨false,634333631409⟩,⟨false,644905858600⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 2 bands d0 d1 θ :=
    enclose (p := 2) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,634333631409⟩,⟨false,644905858600⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA112) (ab := accB112)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z82B0
