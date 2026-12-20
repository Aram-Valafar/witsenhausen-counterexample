import Discharge.CalEarly.P2Z86D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z86B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P2Z86D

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

private def midA : Iv := ⟨⟨false,14894570999677⟩,⟨false,14896650773229⟩⟩
private def halfA : Iv := ⟨⟨false,3801357265457⟩,⟨false,3801405353326⟩⟩
private def midB : Iv := ⟨⟨false,22711859646041⟩,⟨false,22714055742481⟩⟩
private def halfB : Iv := ⟨⟨false,4015931380903⟩,⟨false,4015999615931⟩⟩
private def midDiff : Iv := ⟨⟨true,7817404969254⟩,⟨true,7817288646362⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3893644915236⟩,⟨true,3893580956514⟩⟩,
    ⟨⟨false,129446376848⟩,⟨false,129446810085⟩⟩, ⟨⟨false,828258778⟩,⟨false,828356892⟩⟩,
    ⟨⟨true,15618123⟩,⟨true,15617089⟩⟩, ⟨⟨true,779786⟩,⟨true,779718⟩⟩,
    ⟨⟨false,14823⟩,⟨false,14828⟩⟩, ⟨⟨false,822⟩,⟨false,826⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3893582857713⟩,⟨false,3893643046486⟩⟩,
    ⟨⟨false,132060236975⟩,⟨false,132061236639⟩⟩, ⟨⟨false,1180949525⟩,⟨false,1181047429⟩⟩,
    ⟨⟨true,13612197⟩,⟨true,13612053⟩⟩, ⟨⟨true,1048986⟩,⟨true,1048888⟩⟩,
    ⟨⟨false,10884⟩,⟨false,10889⟩⟩, ⟨⟨false,1365⟩,⟨false,1369⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1184089710889⟩,⟨false,1184428014052⟩⟩, [
        ⟨⟨false,1177728805817⟩,⟨false,1178071311409⟩⟩,
        ⟨⟨true,121893490552⟩,⟨true,121780850954⟩⟩,
        ⟨⟨false,12672396041⟩,⟨false,12692713036⟩⟩, ⟨⟨true,1329884128⟩,⟨true,1326798332⟩⟩,
        ⟨⟨false,139740402⟩,⟨false,140172576⟩⟩, ⟨⟨true,14859158⟩,⟨true,14801342⟩⟩,
        ⟨⟨false,1576233⟩,⟨false,1583772⟩⟩, ⟨⟨true,169690⟩,⟨true,168705⟩⟩,
        ⟨⟨false,18130⟩,⟨false,18285⟩⟩, ⟨⟨true,1995⟩,⟨true,1939⟩⟩,
        ⟨⟨false,187⟩,⟨false,238⟩⟩, ⟨⟨true,49⟩,⟨false,1⟩⟩], [
        ⟨⟨false,1184089710889⟩,⟨false,1184428014052⟩⟩,
        ⟨⟨true,122559540416⟩,⟨true,122446856326⟩⟩,
        ⟨⟨false,12742542785⟩,⟨false,12762918433⟩⟩, ⟨⟨true,1337326555⟩,⟨true,1334228519⟩⟩,
        ⟨⟨false,140531688⟩,⟨false,140965849⟩⟩, ⟨⟨true,14944150⟩,⟨true,14886043⟩⟩,
        ⟨⟨false,1585344⟩,⟨false,1592922⟩⟩, ⟨⟨true,170682⟩,⟨true,169689⟩⟩,
        ⟨⟨false,18239⟩,⟨false,18391⟩⟩, ⟨⟨true,2007⟩,⟨true,1949⟩⟩,
        ⟨⟨false,189⟩,⟨false,239⟩⟩, ⟨⟨true,49⟩,⟨false,1⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1995654821061⟩,⟨false,1996173294387⟩⟩, [
        ⟨⟨false,1987005632607⟩,⟨false,1987530681415⟩⟩,
        ⟨⟨true,182355081902⟩,⟨true,182175344998⟩⟩,
        ⟨⟨false,17235096674⟩,⟨false,17264885364⟩⟩, ⟨⟨true,1679709068⟩,⟨true,1675535513⟩⟩,
        ⟨⟨false,166687131⟩,⟨false,167233596⟩⟩, ⟨⟨true,16973897⟩,⟨true,16904601⟩⟩,
        ⟨⟨false,1741909⟩,⟨false,1750596⟩⟩, ⟨⟨true,182976⟩,⟨true,181853⟩⟩,
        ⟨⟨false,19161⟩,⟨false,19373⟩⟩, ⟨⟨true,2104⟩,⟨true,1999⟩⟩,
        ⟨⟨false,173⟩,⟨false,272⟩⟩, ⟨⟨true,81⟩,⟨false,17⟩⟩], [
        ⟨⟨false,1995654821061⟩,⟨false,1996173294387⟩⟩,
        ⟨⟨true,183196038115⟩,⟨true,183016252622⟩⟩,
        ⟨⟨false,17318758338⟩,⟨false,17348621289⟩⟩, ⟨⟨true,1688208888⟩,⟨true,1684020607⟩⟩,
        ⟨⟨false,167561521⟩,⟨false,168110278⟩⟩, ⟨⟨true,17065522⟩,⟨true,16995905⟩⟩,
        ⟨⟨false,1751550⟩,⟨false,1760277⟩⟩, ⟨⟨true,184013⟩,⟨true,182878⟩⟩,
        ⟨⟨false,19275⟩,⟨false,19482⟩⟩, ⟨⟨true,2116⟩,⟨true,2009⟩⟩,
        ⟨⟨false,175⟩,⟨false,273⟩⟩, ⟨⟨true,81⟩,⟨false,17⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2535558044940⟩,⟨false,2536162303356⟩⟩, [
        ⟨⟨false,2526326284223⟩,⟨false,2526938128093⟩⟩,
        ⟨⟨true,207016338368⟩,⟨true,206796684515⟩⟩,
        ⟨⟨false,18396635740⟩,⟨false,18430206302⟩⟩, ⟨⟨true,1736399045⟩,⟨true,1731940427⟩⟩,
        ⟨⟨false,169494928⟩,⟨false,170061121⟩⟩, ⟨⟨true,17117940⟩,⟨true,17047300⟩⟩,
        ⟨⟨false,1749273⟩,⟨false,1758081⟩⟩, ⟨⟨true,183391⟩,⟨true,182218⟩⟩,
        ⟨⟨false,19161⟩,⟨false,19421⟩⟩, ⟨⟨true,2136⟩,⟨true,1983⟩⟩,
        ⟨⟨false,157⟩,⟨false,304⟩⟩, ⟨⟨true,113⟩,⟨false,33⟩⟩], [
        ⟨⟨false,2535558044940⟩,⟨false,2536162303356⟩⟩,
        ⟨⟨true,207885588297⟩,⟨true,207665881631⟩⟩,
        ⟨⟨false,18481705636⟩,⟨false,18515353502⟩⟩, ⟨⟨true,1744970751⟩,⟨true,1740497100⟩⟩,
        ⟨⟨false,170373019⟩,⟨false,170941527⟩⟩, ⟨⟨true,17209759⟩,⟨true,17138799⟩⟩,
        ⟨⟨false,1758924⟩,⟨false,1767771⟩⟩, ⟨⟨true,184428⟩,⟨true,183243⟩⟩,
        ⟨⟨false,19275⟩,⟨false,19530⟩⟩, ⟨⟨true,2148⟩,⟨true,1993⟩⟩,
        ⟨⟨false,159⟩,⟨false,305⟩⟩, ⟨⟨true,113⟩,⟨false,33⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2884186014417⟩,⟨false,2884823868908⟩⟩, [
        ⟨⟨false,2874894292532⟩,⟨false,2875539920927⟩⟩,
        ⟨⟨true,212785320249⟩,⟨true,212541670860⟩⟩,
        ⟨⟨false,18515858363⟩,⟨false,18550417890⟩⟩, ⟨⟨true,1739174486⟩,⟨true,1734680803⟩⟩,
        ⟨⟨false,169561560⟩,⟨false,170128990⟩⟩, ⟨⟨true,17119681⟩,⟨true,17048962⟩⟩,
        ⟨⟨false,1749296⟩,⟨false,1758152⟩⟩, ⟨⟨true,183423⟩,⟨true,182202⟩⟩,
        ⟨⟨false,19145⟩,⟨false,19453⟩⟩, ⟨⟨true,2168⟩,⟨true,1967⟩⟩,
        ⟨⟨false,141⟩,⟨false,336⟩⟩, ⟨⟨true,145⟩,⟨false,49⟩⟩], [
        ⟨⟨false,2884186014417⟩,⟨false,2884823868908⟩⟩,
        ⟨⟨true,213655950721⟩,⟨true,213412245748⟩⟩,
        ⟨⟨false,18600961762⟩,⟨false,18635598849⟩⟩, ⟨⟨true,1747747047⟩,⟨true,1743238320⟩⟩,
        ⟨⟨false,170439672⟩,⟨false,171009417⟩⟩, ⟨⟨true,17211501⟩,⟨true,17140461⟩⟩,
        ⟨⟨false,1758947⟩,⟨false,1767843⟩⟩, ⟨⟨true,184460⟩,⟨true,183227⟩⟩,
        ⟨⟨false,19259⟩,⟨false,19562⟩⟩, ⟨⟨true,2180⟩,⟨true,1977⟩⟩,
        ⟨⟨false,143⟩,⟨false,337⟩⟩, ⟨⟨true,145⟩,⟨false,49⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,3102684263852⟩,⟨false,3103344013152⟩⟩, [
        ⟨⟨false,3093366637347⟩,⟨false,3094034289046⟩⟩,
        ⟨⟨true,209986033144⟩,⟨true,209727635781⟩⟩,
        ⟨⟨false,18567326742⟩,⟨false,18602298748⟩⟩, ⟨⟨true,1738093440⟩,⟨true,1733586597⟩⟩,
        ⟨⟨false,169585948⟩,⟨false,170153838⟩⟩, ⟨⟨true,17119123⟩,⟨true,17048347⟩⟩,
        ⟨⟨false,1749291⟩,⟨false,1758195⟩⟩, ⟨⟨true,183439⟩,⟨true,182170⟩⟩,
        ⟨⟨false,19129⟩,⟨false,19485⟩⟩, ⟨⟨true,2184⟩,⟨true,1935⟩⟩,
        ⟨⟨false,125⟩,⟨false,368⟩⟩, ⟨⟨true,161⟩,⟨false,81⟩⟩], [
        ⟨⟨false,3102684263852⟩,⟨false,3103344013152⟩⟩,
        ⟨⟨true,210856118055⟩,⟨true,210597668467⟩⟩,
        ⟨⟨false,18652442419⟩,⟨false,18687492049⟩⟩, ⟨⟨true,1746665716⟩,⟨true,1742143818⟩⟩,
        ⟨⟨false,170464065⟩,⟨false,171034269⟩⟩, ⟨⟨true,17210943⟩,⟨true,17139846⟩⟩,
        ⟨⟨false,1758942⟩,⟨false,1767886⟩⟩, ⟨⟨true,184476⟩,⟨true,183195⟩⟩,
        ⟨⟨false,19243⟩,⟨false,19594⟩⟩, ⟨⟨true,2196⟩,⟨true,1945⟩⟩,
        ⟨⟨false,127⟩,⟨false,369⟩⟩, ⟨⟨true,161⟩,⟨false,81⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩,
        ⟨⟨true,144⟩,⟨false,96⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,3235598215803⟩,⟨false,3236282152075⟩⟩, [
        ⟨⟨false,3226156226188⟩,⟨false,3226848390830⟩⟩,
        ⟨⟨true,204360801603⟩,⟨true,204093099993⟩⟩,
        ⟨⟨false,18815237160⟩,⟨false,18850920705⟩⟩, ⟨⟨true,1726764619⟩,⟨true,1722208799⟩⟩,
        ⟨⟨false,170120503⟩,⟨false,170691684⟩⟩, ⟨⟨true,17093207⟩,⟨true,17022188⟩⟩,
        ⟨⟨false,1750557⟩,⟨false,1759518⟩⟩, ⟨⟨true,183397⟩,⟨true,182080⟩⟩,
        ⟨⟨false,19113⟩,⟨false,19517⟩⟩, ⟨⟨true,2200⟩,⟨true,1903⟩⟩,
        ⟨⟨false,109⟩,⟨false,400⟩⟩, ⟨⟨true,177⟩,⟨false,113⟩⟩], [
        ⟨⟨false,3235598215803⟩,⟨false,3236282152075⟩⟩,
        ⟨⟨true,205225202371⟩,⟨true,204957457021⟩⟩,
        ⟨⟨false,18900621173⟩,⟨false,18936382191⟩⟩, ⟨⟨true,1735323883⟩,⟨true,1730752983⟩⟩,
        ⟨⟨false,170999268⟩,⟨false,171572762⟩⟩, ⟨⟨true,17184994⟩,⟨true,17113656⟩⟩,
        ⟨⟨false,1760210⟩,⟨false,1769211⟩⟩, ⟨⟨true,184434⟩,⟨true,183105⟩⟩,
        ⟨⟨false,19227⟩,⟨false,19626⟩⟩, ⟨⟨true,2212⟩,⟨true,1913⟩⟩,
        ⟨⟨false,111⟩,⟨false,401⟩⟩, ⟨⟨true,177⟩,⟨false,113⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩,
        ⟨⟨true,160⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,3314075981911⟩,⟨false,3314780723484⟩⟩, [
        ⟨⟨false,3304427107886⟩,⟨false,3305140391371⟩⟩,
        ⟨⟨true,198718141365⟩,⟨true,198444458008⟩⟩,
        ⟨⟨false,19227726512⟩,⟨false,19264191090⟩⟩, ⟨⟨true,1696194058⟩,⟨true,1691557983⟩⟩,
        ⟨⟨false,172416061⟩,⟨false,172995373⟩⟩, ⟨⟨true,16918679⟩,⟨true,16846829⟩⟩,
        ⟨⟨false,1763967⟩,⟨false,1773039⟩⟩, ⟨⟨true,182377⟩,⟨true,181006⟩⟩,
        ⟨⟨false,19172⟩,⟨false,19624⟩⟩, ⟨⟨true,2215⟩,⟨true,1870⟩⟩, ⟨⟨false,93⟩,⟨false,432⟩⟩,
        ⟨⟨true,193⟩,⟨false,145⟩⟩], [
        ⟨⟨false,3314075981911⟩,⟨false,3314780723484⟩⟩,
        ⟨⟨true,199567210286⟩,⟨true,199293492439⟩⟩,
        ⟨⟨false,19314262023⟩,⟨false,19350804074⟩⟩, ⟨⟨true,1704665754⟩,⟨true,1700014532⟩⟩,
        ⟨⟨false,173301563⟩,⟨false,173883202⟩⟩, ⟨⟨true,17009946⟩,⟨true,16937773⟩⟩,
        ⟨⟨false,1773662⟩,⟨false,1782773⟩⟩, ⟨⟨true,183412⟩,⟨true,182027⟩⟩,
        ⟨⟨false,19286⟩,⟨false,19733⟩⟩, ⟨⟨true,2227⟩,⟨true,1880⟩⟩, ⟨⟨false,95⟩,⟨false,433⟩⟩,
        ⟨⟨true,193⟩,⟨false,145⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩, ⟨⟨true,176⟩,⟨false,160⟩⟩,
        ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,3359051491714⟩,⟨false,3359771957466⟩⟩, [
        ⟨⟨false,3349167350151⟩,⟨false,3349896582112⟩⟩,
        ⟨⟨true,194154859705⟩,⟨true,193877291926⟩⟩,
        ⟨⟨false,19696424789⟩,⟨false,19733581660⟩⟩, ⟨⟨true,1647712746⟩,⟨true,1642977459⟩⟩,
        ⟨⟨false,177465896⟩,⟨false,178058243⟩⟩, ⟨⟨true,16389143⟩,⟨true,16315552⟩⟩,
        ⟨⟨false,1819850⟩,⟨false,1829171⟩⟩, ⟨⟨true,176464⟩,⟨true,175016⟩⟩,
        ⟨⟨false,19784⟩,⟨false,20286⟩⟩, ⟨⟨true,2170⟩,⟨true,1775⟩⟩, ⟨⟨false,78⟩,⟨false,465⟩⟩,
        ⟨⟨true,209⟩,⟨false,177⟩⟩], [
        ⟨⟨false,3359051491714⟩,⟨false,3359771957466⟩⟩,
        ⟨⟨true,194979593311⟩,⟨true,194701997930⟩⟩,
        ⟨⟨false,19785495176⟩,⟨false,19822730149⟩⟩, ⟨⟨true,1655918587⟩,⟨true,1651167969⟩⟩,
        ⟨⟨false,178379462⟩,⟨false,178974173⟩⟩, ⟨⟨true,16477432⟩,⟨true,16403510⟩⟩,
        ⟨⟨false,1829861⟩,⟨false,1839225⟩⟩, ⟨⟨true,177462⟩,⟨true,176005⟩⟩,
        ⟨⟨false,19900⟩,⟨false,20398⟩⟩, ⟨⟨true,2180⟩,⟨true,1785⟩⟩, ⟨⟨false,80⟩,⟨false,466⟩⟩,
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
    ⟨true, ⟨⟨false,3190824191706⟩,⟨false,3192193128532⟩⟩, [
        ⟨⟨false,3172811602572⟩,⟨false,3174186804660⟩⟩,
        ⟨⟨true,336757669888⟩,⟨true,336395710903⟩⟩,
        ⟨⟨false,35883061102⟩,⟨false,35946319290⟩⟩, ⟨⟨true,3859668632⟩,⟨true,3850065345⟩⟩,
        ⟨⟨false,415413204⟩,⟨false,416771830⟩⟩, ⟨⟨true,45246399⟩,⟨true,45061983⟩⟩,
        ⟨⟨false,4912863⟩,⟨false,4937263⟩⟩, ⟨⟨true,541363⟩,⟨true,538168⟩⟩,
        ⟨⟨false,59201⟩,⟨false,59643⟩⟩, ⟨⟨true,6615⟩,⟨true,6523⟩⟩,
        ⟨⟨false,701⟩,⟨false,757⟩⟩, ⟨⟨true,106⟩,⟨true,56⟩⟩], [
        ⟨⟨false,3190824191706⟩,⟨false,3192193128532⟩⟩,
        ⟨⟨true,338691128680⟩,⟨true,338328428495⟩⟩,
        ⟨⟨false,36091603425⟩,⟨false,36155102935⟩⟩, ⟨⟨true,3882335636⟩,⟨true,3872687707⟩⟩,
        ⟨⟨false,417879679⟩,⟨false,419245293⟩⟩, ⟨⟨true,45517611⟩,⟨true,45332182⟩⟩,
        ⟨⟨false,4942598⟩,⟨false,4967132⟩⟩, ⟨⟨true,544665⟩,⟨true,541454⟩⟩,
        ⟨⟨false,59566⟩,⟨false,60010⟩⟩, ⟨⟨true,6656⟩,⟨true,6568⟩⟩,
        ⟨⟨false,707⟩,⟨false,762⟩⟩, ⟨⟨true,106⟩,⟨true,56⟩⟩, ⟨⟨true,13⟩,⟨false,37⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,4852221759038⟩,⟨false,4854185385212⟩⟩, [
        ⟨⟨false,4829237637091⟩,⟨false,4831210799389⟩⟩,
        ⟨⟨true,464313421488⟩,⟨true,463791746263⟩⟩,
        ⟨⟨false,45796275276⟩,⟨false,45881601445⟩⟩, ⟨⟨true,4642137012⟩,⟨true,4629977505⟩⟩,
        ⟨⟨false,477401985⟩,⟨false,479033898⟩⟩, ⟨⟨true,50247870⟩,⟨true,50035475⟩⟩,
        ⟨⟨false,5315318⟩,⟨false,5342537⟩⟩, ⟨⟨true,574476⟩,⟨true,570975⟩⟩,
        ⟨⟨false,61880⟩,⟨false,62385⟩⟩, ⟨⟨true,6868⟩,⟨true,6721⟩⟩,
        ⟨⟨false,698⟩,⟨false,802⟩⟩, ⟨⟨true,138⟩,⟨true,40⟩⟩], [
        ⟨⟨false,4852221759038⟩,⟨false,4854185385212⟩⟩,
        ⟨⟨true,466638177476⟩,⟨true,466115604657⟩⟩,
        ⟨⟨false,46035907030⟩,⟨false,46121522089⟩⟩, ⟨⟨true,4667305286⟩,⟨true,4655094320⟩⟩,
        ⟨⟨false,480070326⟩,⟨false,481710037⟩⟩, ⟨⟨true,50535632⟩,⟨true,50322138⟩⟩,
        ⟨⟨false,5346405⟩,⟨false,5373768⟩⟩, ⟨⟨true,577888⟩,⟨true,574374⟩⟩,
        ⟨⟨false,62253⟩,⟨false,62761⟩⟩, ⟨⟨true,6909⟩,⟨true,6767⟩⟩,
        ⟨⟨false,704⟩,⟨false,807⟩⟩, ⟨⟨true,138⟩,⟨true,40⟩⟩, ⟨⟨true,29⟩,⟨false,69⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,5688977567627⟩,⟨false,5691181852059⟩⟩, [
        ⟨⟨false,5665017453786⟩,⟨false,5667232445692⟩⟩,
        ⟨⟨true,504097697505⟩,⟨true,503506628802⟩⟩,
        ⟨⟨false,47742532111⟩,⟨false,47834437122⟩⟩, ⟨⟨true,4740616968⟩,⟨true,4727949958⟩⟩,
        ⟨⟨false,482447663⟩,⟨false,484115674⟩⟩, ⟨⟨true,50515221⟩,⟨true,50300331⟩⟩,
        ⟨⟨false,5329429⟩,⟨false,5356843⟩⟩, ⟨⟨true,575271⟩,⟨true,571718⟩⟩,
        ⟨⟨false,61900⟩,⟨false,62453⟩⟩, ⟨⟨true,6900⟩,⟨true,6705⟩⟩,
        ⟨⟨false,682⟩,⟨false,834⟩⟩, ⟨⟨true,170⟩,⟨true,24⟩⟩], [
        ⟨⟨false,5688977567627⟩,⟨false,5691181852059⟩⟩,
        ⟨⟨true,506471615739⟩,⟨true,505879617573⟩⟩,
        ⟨⟨false,47984694169⟩,⟨false,48076894734⟩⟩, ⟨⟨true,4765918705⟩,⟨true,4753199606⟩⟩,
        ⟨⟨false,485123090⟩,⟨false,486798950⟩⟩, ⟨⟨true,50803367⟩,⟨true,50587376⟩⟩,
        ⟨⟨false,5360538⟩,⟨false,5388096⟩⟩, ⟨⟨true,578685⟩,⟨true,575117⟩⟩,
        ⟨⟨false,62273⟩,⟨false,62829⟩⟩, ⟨⟨true,6941⟩,⟨true,6751⟩⟩,
        ⟨⟨false,688⟩,⟨false,839⟩⟩, ⟨⟨true,170⟩,⟨true,24⟩⟩, ⟨⟨true,45⟩,⟨false,101⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,6096618967440⟩,⟨false,6098912122962⟩⟩, [
        ⟨⟨false,6072578849191⟩,⟨false,6074882885634⟩⟩,
        ⟨⟨true,511403619097⟩,⟨true,510782475282⟩⟩,
        ⟨⟨false,47901689641⟩,⟨false,47994901660⟩⟩, ⟨⟨true,4744486852⟩,⟨true,4731771199⟩⟩,
        ⟨⟨false,482544304⟩,⟨false,484214088⟩⟩, ⟨⟨true,50517829⟩,⟨true,50302842⟩⟩,
        ⟨⟨false,5329476⟩,⟨false,5356940⟩⟩, ⟨⟨true,575303⟩,⟨true,571702⟩⟩,
        ⟨⟨false,61884⟩,⟨false,62485⟩⟩, ⟨⟨true,6932⟩,⟨true,6689⟩⟩,
        ⟨⟨false,666⟩,⟨false,866⟩⟩, ⟨⟨true,202⟩,⟨true,8⟩⟩], [
        ⟨⟨false,6096618967440⟩,⟨false,6098912122962⟩⟩,
        ⟨⟨true,513779463098⟩,⟨true,513157384465⟩⟩,
        ⟨⟨false,48143900275⟩,⟨false,48237408237⟩⟩, ⟨⟨true,4769789878⟩,⟨true,4757022117⟩⟩,
        ⟨⟨false,485219766⟩,⟨false,486897397⟩⟩, ⟨⟨true,50805977⟩,⟨true,50589889⟩⟩,
        ⟨⟨false,5360585⟩,⟨false,5388193⟩⟩, ⟨⟨true,578717⟩,⟨true,575101⟩⟩,
        ⟨⟨false,62257⟩,⟨false,62861⟩⟩, ⟨⟨true,6973⟩,⟨true,6735⟩⟩,
        ⟨⟨false,672⟩,⟨false,871⟩⟩, ⟨⟨true,202⟩,⟨true,8⟩⟩, ⟨⟨true,61⟩,⟨false,133⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,6288705007024⟩,⟨false,6291041251939⟩⟩, [
        ⟨⟨false,6264643854487⟩,⟨false,6266991086609⟩⟩,
        ⟨⟨true,509095729546⟩,⟨true,508461327995⟩⟩,
        ⟨⟨false,47943484796⟩,⟨false,48037021232⟩⟩, ⟨⟨true,4743614690⟩,⟨true,4730888930⟩⟩,
        ⟨⟨false,482563956⟩,⟨false,484234095⟩⟩, ⟨⟨true,50517383⟩,⟨true,50302344⟩⟩,
        ⟨⟨false,5329467⟩,⟨false,5356980⟩⟩, ⟨⟨true,575320⟩,⟨true,571671⟩⟩,
        ⟨⟨false,61868⟩,⟨false,62517⟩⟩, ⟨⟨true,6949⟩,⟨true,6658⟩⟩,
        ⟨⟨false,650⟩,⟨false,898⟩⟩, ⟨⟨true,219⟩,⟨false,23⟩⟩], [
        ⟨⟨false,6288705007024⟩,⟨false,6291041251939⟩⟩,
        ⟨⟨true,511471133621⟩,⟨true,510835799778⟩⟩,
        ⟨⟨false,48185705340⟩,⟨false,48279537726⟩⟩, ⟨⟨true,4768917484⟩,⟨true,4756139611⟩⟩,
        ⟨⟨false,485239424⟩,⟨false,486917408⟩⟩, ⟨⟨true,50805531⟩,⟨true,50589391⟩⟩,
        ⟨⟨false,5360576⟩,⟨false,5388233⟩⟩, ⟨⟨true,578734⟩,⟨true,575070⟩⟩,
        ⟨⟨false,62241⟩,⟨false,62893⟩⟩, ⟨⟨true,6990⟩,⟨true,6704⟩⟩,
        ⟨⟨false,656⟩,⟨false,903⟩⟩, ⟨⟨true,219⟩,⟨false,23⟩⟩, ⟨⟨true,77⟩,⟨false,165⟩⟩,
        ⟨⟨true,145⟩,⟨false,95⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,6376253041173⟩,⟨false,6378618056671⟩⟩, [
        ⟨⟨false,6352110400698⟩,⟨false,6354486616303⟩⟩,
        ⟨⟨true,505402516210⟩,⟨true,504762084537⟩⟩,
        ⟨⟨false,48105923968⟩,⟨false,48199931964⟩⟩, ⟨⟨true,4736191001⟩,⟨true,4723435304⟩⟩,
        ⟨⟨false,482915004⟩,⟨false,484587147⟩⟩, ⟨⟨true,50500298⟩,⟨true,50285097⟩⟩,
        ⟨⟨false,5330297⟩,⟨false,5357867⟩⟩, ⟨⟨true,575301⟩,⟨true,571603⟩⟩,
        ⟨⟨false,61852⟩,⟨false,62549⟩⟩, ⟨⟨true,6965⟩,⟨true,6626⟩⟩,
        ⟨⟨false,634⟩,⟨false,930⟩⟩, ⟨⟨true,235⟩,⟨false,55⟩⟩], [
        ⟨⟨false,6376253041173⟩,⟨false,6378618056671⟩⟩,
        ⟨⟨true,507774196570⟩,⟨true,507132837100⟩⟩,
        ⟨⟨false,48348320687⟩,⟨false,48442624543⟩⟩, ⟨⟨true,4761485213⟩,⟨true,4748677388⟩⟩,
        ⟨⟨false,485590901⟩,⟨false,487270890⟩⟩, ⟨⟨true,50788419⟩,⟨true,50572120⟩⟩,
        ⟨⟨false,5361407⟩,⟨false,5389121⟩⟩, ⟨⟨true,578715⟩,⟨true,575002⟩⟩,
        ⟨⟨false,62225⟩,⟨false,62925⟩⟩, ⟨⟨true,7006⟩,⟨true,6672⟩⟩,
        ⟨⟨false,640⟩,⟨false,935⟩⟩, ⟨⟨true,235⟩,⟨false,55⟩⟩, ⟨⟨true,93⟩,⟨false,197⟩⟩,
        ⟨⟨true,161⟩,⟨false,127⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,6414849799745⟩,⟨false,6417231598911⟩⟩, [
        ⟨⟨false,6390603699687⟩,⟨false,6392996845935⟩⟩,
        ⟨⟨true,502604294724⟩,⟨true,501961002140⟩⟩,
        ⟨⟨false,48312209441⟩,⟨false,48406604825⟩⟩, ⟨⟨true,4720767630⟩,⟨true,4707971319⟩⟩,
        ⟨⟨false,484084115⟩,⟨false,485760171⟩⟩, ⟨⟨true,50410527⟩,⟨true,50194911⟩⟩,
        ⟨⟨false,5337257⟩,⟨false,5364906⟩⟩, ⟨⟨true,574775⟩,⟨true,571024⟩⟩,
        ⟨⟨false,61871⟩,⟨false,62616⟩⟩, ⟨⟨true,6981⟩,⟨true,6594⟩⟩,
        ⟨⟨false,618⟩,⟨false,962⟩⟩, ⟨⟨true,251⟩,⟨false,87⟩⟩], [
        ⟨⟨false,6414849799745⟩,⟨false,6417231598911⟩⟩,
        ⟨⟨true,504968239878⟩,⟨true,504324023722⟩⟩,
        ⟨⟨false,48555192511⟩,⟨false,48649883870⟩⟩, ⟨⟨true,4746016797⟩,⟨true,4733168328⟩⟩,
        ⟨⟨false,486763517⟩,⟨false,488447418⟩⟩, ⟨⟨true,50698372⟩,⟨true,50481658⟩⟩,
        ⟨⟨false,5368390⟩,⟨false,5396184⟩⟩, ⟨⟨true,578187⟩,⟨true,574423⟩⟩,
        ⟨⟨false,62244⟩,⟨false,62992⟩⟩, ⟨⟨true,7022⟩,⟨true,6640⟩⟩,
        ⟨⟨false,624⟩,⟨false,967⟩⟩, ⟨⟨true,251⟩,⟨false,87⟩⟩, ⟨⟨true,109⟩,⟨false,229⟩⟩,
        ⟨⟨true,177⟩,⟨false,159⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,6431309010317⟩,⟨false,6433699746640⟩⟩, [
        ⟨⟨false,6406974409845⟩,⟨false,6409376565108⟩⟩,
        ⟨⟨true,500911346432⟩,⟨true,500266481587⟩⟩,
        ⟨⟨false,48488520989⟩,⟨false,48583171357⟩⟩, ⟨⟨true,4702274728⟩,⟨true,4689440638⟩⟩,
        ⟨⟨false,486037685⟩,⟨false,487718820⟩⟩, ⟨⟨true,50202703⟩,⟨true,49986418⟩⟩,
        ⟨⟨false,5359499⟩,⟨false,5387270⟩⟩, ⟨⟨true,572399⟩,⟨true,568589⟩⟩,
        ⟨⟨false,62107⟩,⟨false,62901⟩⟩, ⟨⟨true,6977⟩,⟨true,6542⟩⟩,
        ⟨⟨false,602⟩,⟨false,994⟩⟩, ⟨⟨true,267⟩,⟨false,119⟩⟩], [
        ⟨⟨false,6431309010317⟩,⟨false,6433699746640⟩⟩,
        ⟨⟨true,503266008110⟩,⟨true,502620222724⟩⟩,
        ⟨⟨false,48732484717⟩,⟨false,48827431441⟩⟩, ⟨⟨true,4727419563⟩,⟨true,4714533220⟩⟩,
        ⟨⟨false,488728266⟩,⟨false,490417260⟩⟩, ⟨⟨true,50489347⟩,⟨true,50271959⟩⟩,
        ⟨⟨false,5390764⟩,⟨false,5418681⟩⟩, ⟨⟨true,575797⟩,⟨true,571974⟩⟩,
        ⟨⟨false,62481⟩,⟨false,63279⟩⟩, ⟨⟨true,7018⟩,⟨true,6588⟩⟩,
        ⟨⟨false,608⟩,⟨false,999⟩⟩, ⟨⟨true,267⟩,⟨false,119⟩⟩, ⟨⟨true,125⟩,⟨false,261⟩⟩,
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
        (hz : (⟨⟨false,718911448930⟩,⟨false,729483676120⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 2 bands d0 d1 θ :=
    enclose (p := 2) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,718911448930⟩,⟨false,729483676120⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA112) (ab := accB112)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z86B0
