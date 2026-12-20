import Discharge.CalEarly.P2Z99D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z99B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P2Z99D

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

private def midA : Iv := ⟨⟨false,14950733914034⟩,⟨false,14952814386833⟩⟩
private def halfA : Iv := ⟨⟨false,3802657754582⟩,⟨false,3802706009012⟩⟩
private def midB : Iv := ⟨⟨false,22771167011188⟩,⟨false,22773364104734⟩⟩
private def halfB : Iv := ⟨⟨false,4017775342568⟩,⟨false,4017843708894⟩⟩
private def midDiff : Iv := ⟨⟨true,7820549717902⟩,⟨true,7820433097152⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3895272983364⟩,⟨true,3895207444070⟩⟩,
    ⟨⟨false,129458123449⟩,⟨false,129458560521⟩⟩, ⟨⟨false,830897232⟩,⟨false,830995417⟩⟩,
    ⟨⟨true,15591304⟩,⟨true,15590264⟩⟩, ⟨⟨true,781496⟩,⟨true,781427⟩⟩,
    ⟨⟨false,14778⟩,⟨false,14785⟩⟩, ⟨⟨false,826⟩,⟨false,830⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3895210047042⟩,⟨false,3895270412759⟩⟩,
    ⟨⟨false,132087280291⟩,⟨false,132088284139⟩⟩, ⟨⟨false,1183593582⟩,⟨false,1183691553⟩⟩,
    ⟨⟨true,13609422⟩,⟨true,13609272⟩⟩, ⟨⟨true,1051537⟩,⟨true,1051437⟩⟩,
    ⟨⟨false,10862⟩,⟨false,10867⟩⟩, ⟨⟨false,1372⟩,⟨false,1376⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1192018188832⟩,⟨false,1192359664127⟩⟩, [
        ⟨⟨false,1185606351288⟩,⟨false,1185952226895⟩⟩,
        ⟨⟨true,122789578619⟩,⟨true,122674299483⟩⟩,
        ⟨⟨false,12773475741⟩,⟨false,12794318195⟩⟩, ⟨⟨true,1341388387⟩,⟨true,1338219912⟩⟩,
        ⟨⟨false,141030590⟩,⟨false,141474551⟩⟩, ⟨⟨true,15006543⟩,⟨true,14947133⟩⟩,
        ⟨⟨false,1592723⟩,⟨false,1600467⟩⟩, ⟨⟨true,171585⟩,⟨true,170570⟩⟩,
        ⟨⟨false,18343⟩,⟨false,18498⟩⟩, ⟨⟨true,2023⟩,⟨true,1960⟩⟩,
        ⟨⟨false,191⟩,⟨false,240⟩⟩, ⟨⟨true,49⟩,⟨true,0⟩⟩], [
        ⟨⟨false,1192018188832⟩,⟨false,1192359664127⟩⟩,
        ⟨⟨true,123461374482⟩,⟨true,123346058469⟩⟩,
        ⟨⟨false,12844272271⟩,⟨false,12865174037⟩⟩, ⟨⟨true,1348904462⟩,⟨true,1345723509⟩⟩,
        ⟨⟨false,141830180⟩,⟨false,142276164⟩⟩, ⟨⟨true,15092479⟩,⟨true,15032772⟩⟩,
        ⟨⟨false,1601939⟩,⟨false,1609724⟩⟩, ⟨⟨true,172587⟩,⟨true,171570⟩⟩,
        ⟨⟨false,18449⟩,⟨false,18607⟩⟩, ⟨⟨true,2035⟩,⟨true,1977⟩⟩,
        ⟨⟨false,191⟩,⟨false,241⟩⟩, ⟨⟨true,49⟩,⟨true,0⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,2007498995126⟩,⟨false,2008022093717⟩⟩, [
        ⟨⟨false,1998783751421⟩,⟨false,1999313720460⟩⟩,
        ⟨⟨true,183597301498⟩,⟨true,183413338318⟩⟩,
        ⟨⟨false,17366149866⟩,⟨false,17396702058⟩⟩, ⟨⟨true,1693826667⟩,⟨true,1689542604⟩⟩,
        ⟨⟨false,168199374⟩,⟨false,168760572⟩⟩, ⟨⟨true,17140611⟩,⟨true,17069432⟩⟩,
        ⟨⟨false,1760030⟩,⟨false,1768952⟩⟩, ⟨⟨true,185015⟩,⟨true,183857⟩⟩,
        ⟨⟨false,19388⟩,⟨false,19595⟩⟩, ⟨⟨true,2134⟩,⟨true,2020⟩⟩,
        ⟨⟨false,177⟩,⟨false,274⟩⟩, ⟨⟨true,81⟩,⟨false,16⟩⟩], [
        ⟨⟨false,2007498995126⟩,⟨false,2008022093717⟩⟩,
        ⟨⟨true,184445304364⟩,⟨true,184261303121⟩⟩,
        ⟨⟨false,17450573213⟩,⟨false,17481200466⟩⟩, ⟨⟨true,1702409768⟩,⟨true,1698110696⟩⟩,
        ⟨⟨false,169082890⟩,⟨false,169646422⟩⟩, ⟨⟨true,17233254⟩,⟨true,17161742⟩⟩,
        ⟨⟨false,1769784⟩,⟨false,1778746⟩⟩, ⟨⟨true,186062⟩,⟨true,184899⟩⟩,
        ⟨⟨false,19496⟩,⟨false,19708⟩⟩, ⟨⟨true,2146⟩,⟨true,2037⟩⟩,
        ⟨⟨false,177⟩,⟨false,276⟩⟩, ⟨⟨true,81⟩,⟨false,16⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2548987892268⟩,⟨false,2549597391762⟩⟩, [
        ⟨⟨false,2539686736307⟩,⟨false,2540304155105⟩⟩,
        ⟨⟨true,208366548477⟩,⟨true,208141728347⟩⟩,
        ⟨⟨false,18534279076⟩,⟨false,18568703516⟩⟩, ⟨⟨true,1750914167⟩,⟨true,1746338223⟩⟩,
        ⟨⟨false,171029980⟩,⟨false,171611380⟩⟩, ⟨⟨true,17286006⟩,⟨true,17213458⟩⟩,
        ⟨⟨false,1767470⟩,⟨false,1776513⟩⟩, ⟨⟨true,185436⟩,⟨true,184225⟩⟩,
        ⟨⟨false,19388⟩,⟨false,19643⟩⟩, ⟨⟨true,2166⟩,⟨true,2004⟩⟩,
        ⟨⟨false,161⟩,⟨false,306⟩⟩, ⟨⟨true,113⟩,⟨false,32⟩⟩], [
        ⟨⟨false,2548987892268⟩,⟨false,2549597391762⟩⟩,
        ⟨⟨true,209243041903⟩,⟨true,209018180250⟩⟩,
        ⟨⟨false,18620122180⟩,⟨false,18654624745⟩⟩, ⟨⟨true,1759569832⟩,⟨true,1754978565⟩⟩,
        ⟨⟨false,171917240⟩,⟨false,172500994⟩⟩, ⟨⟨true,17378846⟩,⟨true,17305962⟩⟩,
        ⟨⟨false,1777236⟩,⟨false,1786316⟩⟩, ⟨⟨true,186483⟩,⟨true,185268⟩⟩,
        ⟨⟨false,19496⟩,⟨false,19756⟩⟩, ⟨⟨true,2178⟩,⟨true,2021⟩⟩,
        ⟨⟨false,161⟩,⟨false,308⟩⟩, ⟨⟨true,113⟩,⟨false,32⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2897975720902⟩,⟨false,2898619070589⟩⟩, [
        ⟨⟨false,2888614171791⟩,⟨false,2889265638570⟩⟩,
        ⟨⟨true,214163774804⟩,⟨true,213914413103⟩⟩,
        ⟨⟨false,18654345481⟩,⟨false,18689780186⟩⟩, ⟨⟨true,1753715551⟩,⟨true,1749103777⟩⟩,
        ⟨⟨false,171097361⟩,⟨false,171680027⟩⟩, ⟨⟨true,17287773⟩,⟨true,17215143⟩⟩,
        ⟨⟨false,1767493⟩,⟨false,1776586⟩⟩, ⟨⟨true,185468⟩,⟨true,184209⟩⟩,
        ⟨⟨false,19372⟩,⟨false,19675⟩⟩, ⟨⟨true,2198⟩,⟨true,1988⟩⟩,
        ⟨⟨false,145⟩,⟨false,338⟩⟩, ⟨⟨true,145⟩,⟨false,48⟩⟩], [
        ⟨⟨false,2897975720902⟩,⟨false,2898619070589⟩⟩,
        ⟨⟨true,215041661525⟩,⟨true,214792255592⟩⟩,
        ⟨⟨false,18740222474⟩,⟨false,18775735551⟩⟩, ⟨⟨true,1762372082⟩,⟨true,1757744977⟩⟩,
        ⟨⟨false,171984644⟩,⟨false,172569666⟩⟩, ⟨⟨true,17380614⟩,⟨true,17307648⟩⟩,
        ⟨⟨false,1777259⟩,⟨false,1786389⟩⟩, ⟨⟨true,186515⟩,⟨true,185252⟩⟩,
        ⟨⟨false,19480⟩,⟨false,19788⟩⟩, ⟨⟨true,2210⟩,⟨true,2005⟩⟩,
        ⟨⟨false,145⟩,⟨false,340⟩⟩, ⟨⟨true,145⟩,⟨false,48⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,3116279664416⟩,⟨false,3116945030197⟩⟩, [
        ⟨⟨false,3106892400802⟩,⟨false,3107566015282⟩⟩,
        ⟨⟨true,211380361214⟩,⟨true,211115943148⟩⟩,
        ⟨⟨false,18705427487⟩,⟨false,18741280876⟩⟩, ⟨⟨true,1752644738⟩,⟨true,1748019665⟩⟩,
        ⟨⟨false,171121470⟩,⟨false,171704598⟩⟩, ⟨⟨true,17287223⟩,⟨true,17214537⟩⟩,
        ⟨⟨false,1767487⟩,⟨false,1776629⟩⟩, ⟨⟨true,185484⟩,⟨true,184177⟩⟩,
        ⟨⟨false,19356⟩,⟨false,19707⟩⟩, ⟨⟨true,2214⟩,⟨true,1956⟩⟩,
        ⟨⟨false,129⟩,⟨false,370⟩⟩, ⟨⟨true,161⟩,⟨false,80⟩⟩], [
        ⟨⟨false,3116279664416⟩,⟨false,3116945030197⟩⟩,
        ⟨⟨true,212257707447⟩,⟨true,211993248532⟩⟩,
        ⟨⟨false,18791316626⟩,⟨false,18827248439⟩⟩, ⟨⟨true,1761300983⟩,⟨true,1756660577⟩⟩,
        ⟨⟨false,172008761⟩,⟨false,172594243⟩⟩, ⟨⟨true,17380064⟩,⟨true,17307042⟩⟩,
        ⟨⟨false,1777253⟩,⟨false,1786432⟩⟩, ⟨⟨true,186531⟩,⟨true,185220⟩⟩,
        ⟨⟨false,19464⟩,⟨false,19820⟩⟩, ⟨⟨true,2226⟩,⟨true,1973⟩⟩,
        ⟨⟨false,129⟩,⟨false,372⟩⟩, ⟨⟨true,161⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩,
        ⟨⟨true,144⟩,⟨false,96⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,3248817809401⟩,⟨false,3249507397249⟩⟩, [
        ⟨⟨false,3239306851970⟩,⟨false,3240005021317⟩⟩,
        ⟨⟨true,205778721730⟩,⟨true,205504832539⟩⟩,
        ⟨⟨false,18951986818⟩,⟨false,18988565105⟩⟩, ⟨⟨true,1741390762⟩,⟨true,1736715916⟩⟩,
        ⟨⟨false,171651918⟩,⟨false,172238379⟩⟩, ⟨⟨true,17261534⟩,⟨true,17188605⟩⟩,
        ⟨⟨false,1768739⟩,⟨false,1777941⟩⟩, ⟨⟨true,185444⟩,⟨true,184087⟩⟩,
        ⟨⟨false,19340⟩,⟨false,19739⟩⟩, ⟨⟨true,2230⟩,⟨true,1924⟩⟩,
        ⟨⟨false,113⟩,⟨false,402⟩⟩, ⟨⟨true,177⟩,⟨false,112⟩⟩], [
        ⟨⟨false,3248817809401⟩,⟨false,3249507397249⟩⟩,
        ⟨⟨true,206650421008⟩,⟨true,206376499583⟩⟩,
        ⟨⟨false,19038142250⟩,⟨false,19074798808⟩⟩, ⟨⟨true,1750034112⟩,⟨true,1745343894⟩⟩,
        ⟨⟨false,172539848⟩,⟨false,173128666⟩⟩, ⟨⟨true,17354343⟩,⟨true,17281074⟩⟩,
        ⟨⟨false,1778509⟩,⟨false,1787746⟩⟩, ⟨⟨true,186491⟩,⟨true,185130⟩⟩,
        ⟨⟨false,19448⟩,⟨false,19852⟩⟩, ⟨⟨true,2242⟩,⟨true,1941⟩⟩,
        ⟨⟨false,113⟩,⟨false,404⟩⟩, ⟨⟨true,177⟩,⟨false,112⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩,
        ⟨⟨true,160⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,3326920285755⟩,⟨false,3327630651311⟩⟩, [
        ⟨⟨false,3317203730187⟩,⟨false,3317922997216⟩⟩,
        ⟨⟨true,200167259014⟩,⟨true,199887303661⟩⟩,
        ⟨⟨false,19361895518⟩,⟨false,19399266950⟩⟩, ⟨⟨true,1711032968⟩,⟨true,1706276575⟩⟩,
        ⟨⟨false,173929938⟩,⟨false,174524649⟩⟩, ⟨⟨true,17088457⟩,⟨true,17014684⟩⟩,
        ⟨⟨false,1782030⟩,⟨false,1791343⟩⟩, ⟨⟨true,184432⟩,⟨true,183022⟩⟩,
        ⟨⟨false,19399⟩,⟨false,19846⟩⟩, ⟨⟨true,2245⟩,⟨true,1891⟩⟩, ⟨⟨false,97⟩,⟨false,434⟩⟩,
        ⟨⟨true,193⟩,⟨false,144⟩⟩], [
        ⟨⟨false,3326920285755⟩,⟨false,3327630651311⟩⟩,
        ⟨⟨true,201023732570⟩,⟨true,200743754468⟩⟩,
        ⟨⟨false,19449193684⟩,⟨false,19486643401⟩⟩, ⟨⟨true,1719589473⟩,⟨true,1714817639⟩⟩,
        ⟨⟨false,174824545⟩,⟨false,175421627⟩⟩, ⟨⟨true,17180745⟩,⟨true,17106633⟩⟩,
        ⟨⟨false,1791839⟩,⟨false,1801192⟩⟩, ⟨⟨true,185475⟩,⟨true,184062⟩⟩,
        ⟨⟨false,19507⟩,⟨false,19959⟩⟩, ⟨⟨true,2257⟩,⟨true,1908⟩⟩, ⟨⟨false,97⟩,⟨false,436⟩⟩,
        ⟨⟨true,193⟩,⟨false,144⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩, ⟨⟨true,176⟩,⟨false,160⟩⟩,
        ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,3371592067934⟩,⟨false,3372318099023⟩⟩, [
        ⟨⟨false,3361642053425⟩,⟨false,3362377215171⟩⟩,
        ⟨⟨true,195636991995⟩,⟨true,195353113509⟩⟩,
        ⟨⟨false,19826978492⟩,⟨false,19865050486⟩⟩, ⟨⟨true,1662948401⟩,⟨true,1658091504⟩⟩,
        ⟨⟨false,178936120⟩,⟨false,179544043⟩⟩, ⟨⟨true,16563736⟩,⟨true,16488205⟩⟩,
        ⟨⟨false,1837380⟩,⟨false,1846945⟩⟩, ⟨⟨true,178576⟩,⟨true,177092⟩⟩,
        ⟨⟨false,20000⟩,⟨false,20502⟩⟩, ⟨⟨true,2201⟩,⟨true,1798⟩⟩, ⟨⟨false,82⟩,⟨false,467⟩⟩,
        ⟨⟨true,209⟩,⟨false,176⟩⟩], [
        ⟨⟨false,3371592067934⟩,⟨false,3372318099023⟩⟩,
        ⟨⟨true,196469328751⟩,⟨true,196185434674⟩⟩,
        ⟨⟨false,19916789682⟩,⟨false,19954940594⟩⟩, ⟨⟨true,1671241465⟩,⟨true,1666368936⟩⟩,
        ⟨⟨false,179858524⟩,⟨false,180468856⟩⟩, ⟨⟨true,16653075⟩,⟨true,16577193⟩⟩,
        ⟨⟨false,1847504⟩,⟨false,1857111⟩⟩, ⟨⟨true,179586⟩,⟨true,178101⟩⟩,
        ⟨⟨false,20116⟩,⟨false,20619⟩⟩, ⟨⟨true,2212⟩,⟨true,1815⟩⟩, ⟨⟨false,82⟩,⟨false,469⟩⟩,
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
    ⟨true, ⟨⟨false,3216575362949⟩,⟨false,3217959838267⟩⟩, [
        ⟨⟨false,3198427262943⟩,⟨false,3199818071141⟩⟩,
        ⟨⟨true,339383980285⟩,⟨true,339017987867⟩⟩,
        ⟨⟨false,36152944909⟩,⟨false,36216887352⟩⟩, ⟨⟨true,3887685390⟩,⟨true,3877981507⟩⟩,
        ⟨⟨false,418314224⟩,⟨false,419686626⟩⟩, ⟨⟨true,45550958⟩,⟨true,45364733⟩⟩,
        ⟨⟨false,4944577⟩,⟨false,4969206⟩⟩, ⟨⟨true,544725⟩,⟨true,541501⟩⟩,
        ⟨⟨false,59554⟩,⟨false,59999⟩⟩, ⟨⟨true,6652⟩,⟨true,6563⟩⟩,
        ⟨⟨false,706⟩,⟨false,762⟩⟩, ⟨⟨true,105⟩,⟨true,56⟩⟩], [
        ⟨⟨false,3216575362949⟩,⟨false,3217959838267⟩⟩,
        ⟨⟨true,341331464069⟩,⟨true,340964722957⟩⟩,
        ⟨⟨false,36362943983⟩,⟨false,36427130126⟩⟩, ⟨⟨true,3910504856⟩,⟨true,3900755895⟩⟩,
        ⟨⟨false,420796630⟩,⟨false,422176078⟩⟩, ⟨⟨true,45823852⟩,⟨true,45636603⟩⟩,
        ⟨⟨false,4974489⟩,⟨false,4999254⟩⟩, ⟨⟨true,548049⟩,⟨true,544806⟩⟩,
        ⟨⟨false,59919⟩,⟨false,60367⟩⟩, ⟨⟨true,6693⟩,⟨true,6603⟩⟩,
        ⟨⟨false,710⟩,⟨false,766⟩⟩, ⟨⟨true,107⟩,⟨true,57⟩⟩, ⟨⟨true,13⟩,⟨false,37⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,4887670601824⟩,⟨false,4889655469058⟩⟩, [
        ⟨⟨false,4864526209141⟩,⟨false,4866520707354⟩⟩,
        ⟨⟨true,467629363827⟩,⟨true,467102218496⟩⟩,
        ⟨⟨false,46115493830⟩,⟨false,46201690470⟩⟩, ⟨⟨true,4673731408⟩,⟨true,4661451092⟩⟩,
        ⟨⟨false,480560491⟩,⟨false,482208204⟩⟩, ⟨⟨true,50571287⟩,⟨true,50356885⟩⟩,
        ⟨⟨false,5348381⟩,⟨false,5375847⟩⟩, ⟨⟨true,577934⟩,⟨true,574406⟩⟩,
        ⟨⟨false,62238⟩,⟨false,62748⟩⟩, ⟨⟨true,6904⟩,⟨true,6762⟩⟩,
        ⟨⟨false,703⟩,⟨false,807⟩⟩, ⟨⟨true,137⟩,⟨true,40⟩⟩], [
        ⟨⟨false,4887670601824⟩,⟨false,4889655469058⟩⟩,
        ⟨⟨true,469969931483⟩,⟨true,469441879929⟩⟩,
        ⟨⟨false,46356711588⟩,⟨false,46443199831⟩⟩, ⟨⟨true,4699061554⟩,⟨true,4686729303⟩⟩,
        ⟨⟨false,483245441⟩,⟨false,484901016⟩⟩, ⟨⟨true,50860776⟩,⟨true,50645269⟩⟩,
        ⟨⟨false,5379652⟩,⟨false,5407260⟩⟩, ⟨⟨true,581374⟩,⟨true,577821⟩⟩,
        ⟨⟨false,62612⟩,⟨false,63125⟩⟩, ⟨⟨true,6945⟩,⟨true,6806⟩⟩,
        ⟨⟨false,707⟩,⟨false,811⟩⟩, ⟨⟨true,139⟩,⟨true,41⟩⟩, ⟨⟨true,29⟩,⟨false,69⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,5727420393748⟩,⟨false,5729647851579⟩⟩, [
        ⟨⟨false,5703298030343⟩,⟨false,5705536297292⟩⟩,
        ⟨⟨true,507524201833⟩,⟨true,506927195203⟩⟩,
        ⟨⟨false,48065681748⟩,⟨false,48158495145⟩⟩, ⟨⟨true,4772341804⟩,⟨true,4759551515⟩⟩,
        ⟨⟨false,485609285⟩,⟨false,487293242⟩⟩, ⟨⟨true,50838631⟩,⟨true,50621725⟩⟩,
        ⟨⟨false,5362481⟩,⟨false,5390140⟩⟩, ⟨⟨true,578729⟩,⟨true,575147⟩⟩,
        ⟨⟨false,62258⟩,⟨false,62816⟩⟩, ⟨⟨true,6936⟩,⟨true,6746⟩⟩,
        ⟨⟨false,687⟩,⟨false,839⟩⟩, ⟨⟨true,169⟩,⟨true,24⟩⟩], [
        ⟨⟨false,5727420393748⟩,⟨false,5729647851579⟩⟩,
        ⟨⟨true,509913996400⟩,⟨true,509316051555⟩⟩,
        ⟨⟨false,48309431392⟩,⟨false,48402543074⟩⟩, ⟨⟨true,4797805407⟩,⟨true,4784962548⟩⟩,
        ⟨⟨false,488301314⟩,⟨false,489993184⟩⟩, ⟨⟨true,51128504⟩,⟨true,50910492⟩⟩,
        ⟨⟨false,5393774⟩,⟨false,5421579⟩⟩, ⟨⟨true,582170⟩,⟨true,578563⟩⟩,
        ⟨⟨false,62632⟩,⟨false,63193⟩⟩, ⟨⟨true,6977⟩,⟨true,6790⟩⟩,
        ⟨⟨false,691⟩,⟨false,843⟩⟩, ⟨⟨true,171⟩,⟨true,25⟩⟩, ⟨⟨true,45⟩,⟨false,101⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,6135589143485⟩,⟨false,6137906084374⟩⟩, [
        ⟨⟨false,6111386986228⟩,⟨false,6113714909981⟩⟩,
        ⟨⟨true,514821867063⟩,⟨true,514194654723⟩⟩,
        ⟨⟨false,48224416753⟩,⟨false,48318539675⟩⟩, ⟨⟨true,4776195941⟩,⟨true,4763357006⟩⟩,
        ⟨⟨false,485705384⟩,⟨false,487391113⟩⟩, ⟨⟨true,50841223⟩,⟨true,50624217⟩⟩,
        ⟨⟨false,5362528⟩,⟨false,5390235⟩⟩, ⟨⟨true,578761⟩,⟨true,575131⟩⟩,
        ⟨⟨false,62242⟩,⟨false,62848⟩⟩, ⟨⟨true,6968⟩,⟨true,6730⟩⟩,
        ⟨⟨false,671⟩,⟨false,871⟩⟩, ⟨⟨true,201⟩,⟨true,8⟩⟩], [
        ⟨⟨false,6135589143485⟩,⟨false,6137906084374⟩⟩,
        ⟨⟨true,517213579520⟩,⟨true,516585423615⟩⟩,
        ⟨⟨false,48468214702⟩,⟨false,48562636296⟩⟩, ⟨⟨true,4801660826⟩,⟨true,4788769300⟩⟩,
        ⟨⟨false,488397447⟩,⟨false,490091089⟩⟩, ⟨⟨true,51131098⟩,⟨true,50912986⟩⟩,
        ⟨⟨false,5393821⟩,⟨false,5421674⟩⟩, ⟨⟨true,582202⟩,⟨true,578547⟩⟩,
        ⟨⟨false,62616⟩,⟨false,63225⟩⟩, ⟨⟨true,7009⟩,⟨true,6774⟩⟩,
        ⟨⟨false,675⟩,⟨false,875⟩⟩, ⟨⟨true,203⟩,⟨true,9⟩⟩, ⟨⟨true,61⟩,⟨false,133⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,6327480012687⟩,⟨false,6329840236882⟩⟩, [
        ⟨⟨false,6303256725543⟩,⟨false,6305628039802⟩⟩,
        ⟨⟨true,512506841200⟩,⟨true,511866347396⟩⟩,
        ⟨⟨false,48266401590⟩,⟨false,48360850044⟩⟩, ⟨⟨true,4775318220⟩,⟨true,4762469123⟩⟩,
        ⟨⟨false,485725196⟩,⟨false,487411283⟩⟩, ⟨⟨true,50840775⟩,⟨true,50623714⟩⟩,
        ⟨⟨false,5362520⟩,⟨false,5390275⟩⟩, ⟨⟨true,578778⟩,⟨true,575100⟩⟩,
        ⟨⟨false,62226⟩,⟨false,62880⟩⟩, ⟨⟨true,6985⟩,⟨true,6699⟩⟩,
        ⟨⟨false,655⟩,⟨false,903⟩⟩, ⟨⟨true,218⟩,⟨false,23⟩⟩], [
        ⟨⟨false,6327480012687⟩,⟨false,6329840236882⟩⟩,
        ⟨⟨true,514898110932⟩,⟨true,514256676100⟩⟩,
        ⟨⟨false,48510209534⟩,⟨false,48604956664⟩⟩, ⟨⟨true,4800782868⟩,⟨true,4787881179⟩⟩,
        ⟨⟨false,488417265⟩,⟨false,490111267⟩⟩, ⟨⟨true,51130650⟩,⟨true,50912483⟩⟩,
        ⟨⟨false,5393813⟩,⟨false,5421714⟩⟩, ⟨⟨true,582219⟩,⟨true,578516⟩⟩,
        ⟨⟨false,62600⟩,⟨false,63257⟩⟩, ⟨⟨true,7026⟩,⟨true,6743⟩⟩,
        ⟨⟨false,659⟩,⟨false,907⟩⟩, ⟨⟨true,220⟩,⟨false,22⟩⟩, ⟨⟨true,77⟩,⟨false,165⟩⟩,
        ⟨⟨true,145⟩,⟨false,95⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,6414734680300⟩,⟨false,6417123703995⟩⟩, [
        ⟨⟨false,6390429970076⟩,⟨false,6392830296982⟩⟩,
        ⟨⟨true,508821126761⟩,⟨true,508174608214⟩⟩,
        ⟨⟨false,48428710408⟩,⟨false,48523630947⟩⟩, ⟨⟨true,4767891905⟩,⟨true,4755012815⟩⟩,
        ⟨⟨false,486076755⟩,⟨false,487764855⟩⟩, ⟨⟨true,50823642⟩,⟨true,50606424⟩⟩,
        ⟨⟨false,5363354⟩,⟨false,5391165⟩⟩, ⟨⟨true,578758⟩,⟨true,575032⟩⟩,
        ⟨⟨false,62210⟩,⟨false,62912⟩⟩, ⟨⟨true,7001⟩,⟨true,6667⟩⟩,
        ⟨⟨false,639⟩,⟨false,935⟩⟩, ⟨⟨true,234⟩,⟨false,55⟩⟩], [
        ⟨⟨false,6414734680300⟩,⟨false,6417123703995⟩⟩,
        ⟨⟨true,511208671445⟩,⟨true,510561216364⟩⟩,
        ⟨⟨false,48672694786⟩,⟨false,48767913911⟩⟩, ⟨⟨true,4793347945⟩,⟨true,4780416256⟩⟩,
        ⟨⟨false,488769255⟩,⟨false,490465269⟩⟩, ⟨⟨true,51113497⟩,⟨true,50895170⟩⟩,
        ⟨⟨false,5394650⟩,⟨false,5422604⟩⟩, ⟨⟨true,582199⟩,⟨true,578447⟩⟩,
        ⟨⟨false,62584⟩,⟨false,63289⟩⟩, ⟨⟨true,7042⟩,⟨true,6711⟩⟩,
        ⟨⟨false,643⟩,⟨false,939⟩⟩, ⟨⟨true,236⟩,⟨false,54⟩⟩, ⟨⟨true,93⟩,⟨false,197⟩⟩,
        ⟨⟨true,161⟩,⟨false,127⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,6453111026504⟩,⟨false,6455516800898⟩⟩, [
        ⟨⟨false,6428703270514⟩,⟨false,6431120494787⟩⟩,
        ⟨⟨true,506036477107⟩,⟨true,505387106336⟩⟩,
        ⟨⟨false,48634169664⟩,⟨false,48729476753⟩⟩, ⟨⟨true,4752517550⟩,⟨true,4739597887⟩⟩,
        ⟨⟨false,487243102⟩,⟨false,488935112⟩⟩, ⟨⟨true,50734012⟩,⟨true,50516380⟩⟩,
        ⟨⟨false,5370308⟩,⟨false,5398198⟩⟩, ⟨⟨true,578233⟩,⟨true,574455⟩⟩,
        ⟨⟨false,62229⟩,⟨false,62979⟩⟩, ⟨⟨true,7017⟩,⟨true,6635⟩⟩,
        ⟨⟨false,623⟩,⟨false,967⟩⟩, ⟨⟨true,250⟩,⟨false,87⟩⟩], [
        ⟨⟨false,6453111026504⟩,⟨false,6455516800898⟩⟩,
        ⟨⟨true,508416311126⟩,⟨true,507766008039⟩⟩,
        ⟨⟨false,48878739009⟩,⟨false,48974344800⟩⟩, ⟨⟨true,4777928621⟩,⟨true,4764956321⟩⟩,
        ⟨⟨false,489939100⟩,⟨false,491639032⟩⟩, ⟨⟨true,51023590⟩,⟨true,50804850⟩⟩,
        ⟨⟨false,5401626⟩,⟨false,5429660⟩⟩, ⟨⟨true,581671⟩,⟨true,577868⟩⟩,
        ⟨⟨false,62603⟩,⟨false,63356⟩⟩, ⟨⟨true,7058⟩,⟨true,6679⟩⟩,
        ⟨⟨false,627⟩,⟨false,971⟩⟩, ⟨⟨true,252⟩,⟨false,86⟩⟩, ⟨⟨true,109⟩,⟨false,229⟩⟩,
        ⟨⟨true,177⟩,⟨false,159⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,6469436999331⟩,⟨false,6471851668655⟩⟩, [
        ⟨⟨false,6444941339519⟩,⟨false,6447367530225⟩⟩,
        ⟨⟨true,504356092813⟩,⟨true,503705156854⟩⟩,
        ⟨⟨false,48809291677⟩,⟨false,48904852463⟩⟩, ⟨⟨true,4734137077⟩,⟨true,4721179789⟩⟩,
        ⟨⟨false,489186088⟩,⟨false,490883161⟩⟩, ⟨⟨true,50527179⟩,⟨true,50308880⟩⟩,
        ⟨⟨false,5392458⟩,⟨false,5420475⟩⟩, ⟨⟨true,575865⟩,⟨true,572028⟩⟩,
        ⟨⟨false,62465⟩,⟨false,63263⟩⟩, ⟨⟨true,7013⟩,⟨true,6583⟩⟩,
        ⟨⟨false,607⟩,⟨false,999⟩⟩, ⟨⟨true,266⟩,⟨false,119⟩⟩], [
        ⟨⟨false,6469436999331⟩,⟨false,6471851668655⟩⟩,
        ⟨⟨true,506726699736⟩,⟨true,506074834482⟩⟩,
        ⟨⟨false,49054836370⟩,⟨false,49150696240⟩⟩, ⟨⟨true,4759444311⟩,⟨true,4746434293⟩⟩,
        ⟨⟨false,491893218⟩,⟨false,493598228⟩⟩, ⟨⟨true,50815556⟩,⟨true,50596147⟩⟩,
        ⟨⟨false,5423908⟩,⟨false,5452063⟩⟩, ⟨⟨true,579285⟩,⟨true,575428⟩⟩,
        ⟨⟨false,62839⟩,⟨false,63643⟩⟩, ⟨⟨true,7054⟩,⟨true,6627⟩⟩,
        ⟨⟨false,611⟩,⟨false,1003⟩⟩, ⟨⟨true,268⟩,⟨false,118⟩⟩, ⟨⟨true,125⟩,⟨false,261⟩⟩,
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
        (hz : (⟨⟨false,1004361583064⟩,⟨false,1014933810255⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 2 bands d0 d1 θ :=
    enclose (p := 2) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,1004361583064⟩,⟨false,1014933810255⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA112) (ab := accB112)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z99B1
