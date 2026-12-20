import Discharge.CalEarly.P2Z84D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z84B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P2Z84D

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

private def midA : Iv := ⟨⟨false,14888331838243⟩,⟨false,14890411534169⟩⟩
private def halfA : Iv := ⟨⟨false,3801213041893⟩,⟨false,3801261111308⟩⟩
private def midB : Iv := ⟨⟨false,22705271590795⟩,⟨false,22707467576665⟩⟩
private def halfB : Iv := ⟨⟨false,4015726710654⟩,⟨false,4015794931193⟩⟩
private def midDiff : Iv := ⟨⟨true,7817056042499⟩,⟨true,7816939752549⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3893464231490⟩,⟨true,3893400484346⟩⟩,
    ⟨⟨false,129445078059⟩,⟨false,129445510874⟩⟩, ⟨⟨false,827965506⟩,⟨false,828063611⟩⟩,
    ⟨⟨true,15621112⟩,⟨true,15620080⟩⟩, ⟨⟨true,779597⟩,⟨true,779528⟩⟩,
    ⟨⟨false,14828⟩,⟨false,14833⟩⟩, ⟨⟨false,822⟩,⟨false,826⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3893402271450⟩,⟨false,3893462476837⟩⟩,
    ⟨⟨false,132057239051⟩,⟨false,132058238251⟩⟩, ⟨⟨false,1180655851⟩,⟨false,1180753747⟩⟩,
    ⟨⟨true,13612513⟩,⟨true,13612372⟩⟩, ⟨⟨true,1048704⟩,⟨true,1048606⟩⟩,
    ⟨⟨false,10886⟩,⟨false,10891⟩⟩, ⟨⟨false,1364⟩,⟨false,1368⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1183212621588⟩,⟨false,1183550574548⟩⟩, [
        ⟨⟨false,1176849940187⟩,⟨false,1177192071328⟩⟩,
        ⟨⟨true,121865218002⟩,⟨true,121752888166⟩⟩,
        ⟨⟨false,12675954195⟩,⟨false,12696218784⟩⟩, ⟨⟨true,1330919400⟩,⟨true,1327840286⟩⟩,
        ⟨⟨false,139919888⟩,⟨false,140351334⟩⟩, ⟨⟨true,14885417⟩,⟨true,14827667⟩⟩,
        ⟨⟨false,1579808⟩,⟨false,1587343⟩⟩, ⟨⟨true,170153⟩,⟨true,169173⟩⟩,
        ⟨⟨false,18189⟩,⟨false,18342⟩⟩, ⟨⟨true,2004⟩,⟨true,1945⟩⟩,
        ⟨⟨false,188⟩,⟨false,239⟩⟩, ⟨⟨true,49⟩,⟨true,0⟩⟩], [
        ⟨⟨false,1183212621588⟩,⟨false,1183550574548⟩⟩,
        ⟨⟨true,122531791049⟩,⟨true,122419415565⟩⟩,
        ⟨⟨false,12746190933⟩,⟨false,12766514206⟩⟩, ⟨⟨true,1338375033⟩,⟨true,1335283677⟩⟩,
        ⟨⟨false,140712969⟩,⟨false,141146403⟩⟩, ⟨⟨true,14970638⟩,⟨true,14912605⟩⟩,
        ⟨⟨false,1588948⟩,⟨false,1596520⟩⟩, ⟨⟨true,171150⟩,⟨true,170158⟩⟩,
        ⟨⟨false,18296⟩,⟨false,18452⟩⟩, ⟨⟨true,2019⟩,⟨true,1956⟩⟩,
        ⟨⟨false,189⟩,⟨false,239⟩⟩, ⟨⟨true,49⟩,⟨true,0⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1994344116475⟩,⟨false,1994862079024⟩⟩, [
        ⟨⟨false,1985691149829⟩,⟨false,1986215652559⟩⟩,
        ⟨⟨true,182337420795⟩,⟨true,182158184716⟩⟩,
        ⟨⟨false,17242665612⟩,⟨false,17272379751⟩⟩, ⟨⟨true,1681287941⟩,⟨true,1677122869⟩⟩,
        ⟨⟨false,166926856⟩,⟨false,167472486⟩⟩, ⟨⟨true,17006240⟩,⟨true,16937018⟩⟩,
        ⟨⟨false,1746071⟩,⟨false,1754754⟩⟩, ⟨⟨true,183493⟩,⟨true,182376⟩⟩,
        ⟨⟨false,19226⟩,⟨false,19434⟩⟩, ⟨⟨true,2113⟩,⟨true,2005⟩⟩,
        ⟨⟨false,174⟩,⟨false,273⟩⟩, ⟨⟨true,81⟩,⟨false,16⟩⟩], [
        ⟨⟨false,1994344116475⟩,⟨false,1994862079024⟩⟩,
        ⟨⟨true,183179173405⟩,⟨true,182999887183⟩⟩,
        ⟨⟨false,17326447426⟩,⟨false,17356235871⟩⟩, ⟨⟨true,1689804022⟩,⟨true,1685624216⟩⟩,
        ⟨⟨false,167803338⟩,⟨false,168351257⟩⟩, ⟨⟨true,17098125⟩,⟨true,17028586⟩⟩,
        ⟨⟨false,1755745⟩,⟨false,1764464⟩⟩, ⟨⟨true,184535⟩,⟨true,183403⟩⟩,
        ⟨⟨false,19337⟩,⟨false,19547⟩⟩, ⟨⟨true,2128⟩,⟨true,2016⟩⟩,
        ⟨⟨false,175⟩,⟨false,273⟩⟩, ⟨⟨true,81⟩,⟨false,16⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2534071568122⟩,⟨false,2534675247679⟩⟩, [
        ⟨⟨false,2524834899438⟩,⟨false,2525446125472⟩⟩,
        ⟨⟨true,207019436084⟩,⟨true,206800399605⟩⟩,
        ⟨⟨false,18406468493⟩,⟨false,18439957727⟩⟩, ⟨⟨true,1738146512⟩,⟨true,1733696552⟩⟩,
        ⟨⟨false,169745868⟩,⟨false,170311230⟩⟩, ⟨⟨true,17150991⟩,⟨true,17080426⟩⟩,
        ⟨⟨false,1753478⟩,⟨false,1762281⟩⟩, ⟨⟨true,183912⟩,⟨true,182743⟩⟩,
        ⟨⟨false,19226⟩,⟨false,19482⟩⟩, ⟨⟨true,2145⟩,⟨true,1989⟩⟩,
        ⟨⟨false,158⟩,⟨false,305⟩⟩, ⟨⟨true,113⟩,⟨false,32⟩⟩], [
        ⟨⟨false,2534071568122⟩,⟨false,2534675247679⟩⟩,
        ⟨⟨true,207889566886⟩,⟨true,207670475954⟩⟩,
        ⟨⟨false,18491664156⟩,⟨false,18525230738⟩⟩, ⟨⟨true,1746734836⟩,⟨true,1742269833⟩⟩,
        ⟨⟨false,170626073⟩,⟨false,171193753⟩⟩, ⟨⟨true,17243073⟩,⟨true,17172190⟩⟩,
        ⟨⟨false,1763164⟩,⟨false,1772000⟩⟩, ⟨⟨true,184955⟩,⟨true,183770⟩⟩,
        ⟨⟨false,19337⟩,⟨false,19595⟩⟩, ⟨⟨true,2160⟩,⟨true,2000⟩⟩,
        ⟨⟨false,159⟩,⟨false,305⟩⟩, ⟨⟨true,113⟩,⟨false,32⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2882659609466⟩,⟨false,2883296856966⟩⟩, [
        ⟨⟨false,2873362676364⟩,⟨false,2874007658589⟩⟩,
        ⟨⟨true,212806475718⟩,⟨true,212563513672⟩⟩,
        ⟨⟨false,18526297589⟩,⟨false,18560775970⟩⟩, ⟨⟨true,1740941058⟩,⟨true,1736455953⟩⟩,
        ⟨⟨false,169813084⟩,⟨false,170379691⟩⟩, ⟨⟨true,17152752⟩,⟨true,17082107⟩⟩,
        ⟨⟨false,1753501⟩,⟨false,1762354⟩⟩, ⟨⟨true,183944⟩,⟨true,182727⟩⟩,
        ⟨⟨false,19210⟩,⟨false,19514⟩⟩, ⟨⟨true,2177⟩,⟨true,1973⟩⟩,
        ⟨⟨false,142⟩,⟨false,337⟩⟩, ⟨⟨true,145⟩,⟨false,48⟩⟩], [
        ⟨⟨false,2882659609466⟩,⟨false,2883296856966⟩⟩,
        ⟨⟨true,213677996607⟩,⟨true,213434977314⟩⟩,
        ⟨⟨false,18611527051⟩,⟨false,18646083026⟩⟩, ⟨⟨true,1749530250⟩,⟨true,1745030085⟩⟩,
        ⟨⟨false,170693312⟩,⟨false,171262237⟩⟩, ⟨⟨true,17244834⟩,⟨true,17173871⟩⟩,
        ⟨⟨false,1763187⟩,⟨false,1772073⟩⟩, ⟨⟨true,184987⟩,⟨true,183754⟩⟩,
        ⟨⟨false,19321⟩,⟨false,19627⟩⟩, ⟨⟨true,2192⟩,⟨true,1984⟩⟩,
        ⟨⟨false,143⟩,⟨false,337⟩⟩, ⟨⟨true,145⟩,⟨false,48⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,3101179448505⟩,⟨false,3101838577364⟩⟩, [
        ⟨⟨false,3091856760527⟩,⟨false,3092523751283⟩⟩,
        ⟨⟨true,210018709677⟩,⟨true,209761040696⟩⟩,
        ⟨⟨false,18577468978⟩,⟨false,18612357613⟩⟩, ⟨⟨true,1739868241⟩,⟨true,1735370062⟩⟩,
        ⟨⟨false,169837243⟩,⟨false,170404303⟩⟩, ⟨⟨true,17152200⟩,⟨true,17081499⟩⟩,
        ⟨⟨false,1753495⟩,⟨false,1762397⟩⟩, ⟨⟨true,183960⟩,⟨true,182695⟩⟩,
        ⟨⟨false,19194⟩,⟨false,19546⟩⟩, ⟨⟨true,2193⟩,⟨true,1941⟩⟩,
        ⟨⟨false,126⟩,⟨false,369⟩⟩, ⟨⟨true,161⟩,⟨false,80⟩⟩], [
        ⟨⟨false,3101179448505⟩,⟨false,3101838577364⟩⟩,
        ⟨⟨true,210889689148⟩,⟨true,210631966268⟩⟩,
        ⟨⟨false,18662710598⟩,⟨false,18697676898⟩⟩, ⟨⟨true,1748457145⟩,⟨true,1743943906⟩⟩,
        ⟨⟨false,170717479⟩,⟨false,171286856⟩⟩, ⟨⟨true,17244282⟩,⟨true,17173263⟩⟩,
        ⟨⟨false,1763181⟩,⟨false,1772116⟩⟩, ⟨⟨true,185003⟩,⟨true,183722⟩⟩,
        ⟨⟨false,19305⟩,⟨false,19659⟩⟩, ⟨⟨true,2208⟩,⟨true,1952⟩⟩,
        ⟨⟨false,127⟩,⟨false,369⟩⟩, ⟨⟨true,161⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩,
        ⟨⟨true,144⟩,⟨false,96⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,3234135196269⟩,⟨false,3234818508195⟩⟩, [
        ⟨⟨false,3224688413363⟩,⟨false,3225379911741⟩⟩,
        ⟨⟨true,204398916407⟩,⟨true,204131966402⟩⟩,
        ⟨⟨false,18824846481⟩,⟨false,18860443726⟩⟩, ⟨⟨true,1728576245⟩,⟨true,1724029330⟩⟩,
        ⟨⟨false,170369506⟩,⟨false,170939836⟩⟩, ⟨⟨true,17126422⟩,⟨true,17055479⟩⟩,
        ⟨⟨false,1754752⟩,⟨false,1763714⟩⟩, ⟨⟨true,183919⟩,⟨true,182605⟩⟩,
        ⟨⟨false,19178⟩,⟨false,19578⟩⟩, ⟨⟨true,2209⟩,⟨true,1909⟩⟩,
        ⟨⟨false,110⟩,⟨false,401⟩⟩, ⟨⟨true,177⟩,⟨false,112⟩⟩], [
        ⟨⟨false,3234135196269⟩,⟨false,3234818508195⟩⟩,
        ⟨⟨true,205264230241⟩,⟨true,204997234788⟩⟩,
        ⟨⟨false,18910355289⟩,⟨false,18946030043⟩⟩, ⟨⟨true,1737152212⟩,⟨true,1732590198⟩⟩,
        ⟨⟨false,171250387⟩,⟨false,171823035⟩⟩, ⟨⟨true,17218471⟩,⟨true,17147213⟩⟩,
        ⟨⟨false,1764439⟩,⟨false,1773434⟩⟩, ⟨⟨true,184962⟩,⟨true,183632⟩⟩,
        ⟨⟨false,19289⟩,⟨false,19691⟩⟩, ⟨⟨true,2224⟩,⟨true,1920⟩⟩,
        ⟨⟨false,111⟩,⟨false,401⟩⟩, ⟨⟨true,177⟩,⟨false,112⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩,
        ⟨⟨true,160⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,3312654744834⟩,⟨false,3313358865129⟩⟩, [
        ⟨⟨false,3303001277901⟩,⟨false,3303713897055⟩⟩,
        ⟨⟨true,198757519224⟩,⟨true,198484599941⟩⟩,
        ⟨⟨false,19236938803⟩,⟨false,19273314629⟩⟩, ⟨⟨true,1698057079⟩,⟨true,1693430230⟩⟩,
        ⟨⟨false,172659597⟩,⟨false,173238023⟩⟩, ⟨⟨true,16952429⟩,⟨true,16880662⟩⟩,
        ⟨⟨false,1768112⟩,⟨false,1777187⟩⟩, ⟨⟨true,182902⟩,⟨true,181536⟩⟩,
        ⟨⟨false,19237⟩,⟨false,19685⟩⟩, ⟨⟨true,2224⟩,⟨true,1876⟩⟩, ⟨⟨false,94⟩,⟨false,433⟩⟩,
        ⟨⟨true,193⟩,⟨false,144⟩⟩], [
        ⟨⟨false,3312654744834⟩,⟨false,3313358865129⟩⟩,
        ⟨⟨true,199607527071⟩,⟨true,199334571558⟩⟩,
        ⟨⟨false,19323596352⟩,⟨false,19360049695⟩⟩, ⟨⟨true,1706545746⟩,⟨true,1701903729⟩⟩,
        ⟨⟨false,173547190⟩,⟨false,174127947⟩⟩, ⟨⟨true,17043958⟩,⟨true,16971872⟩⟩,
        ⟨⟨false,1777838⟩,⟨false,1786947⟩⟩, ⟨⟨true,183942⟩,⟨true,182559⟩⟩,
        ⟨⟨false,19348⟩,⟨false,19798⟩⟩, ⟨⟨true,2239⟩,⟨true,1887⟩⟩, ⟨⟨false,95⟩,⟨false,433⟩⟩,
        ⟨⟨true,193⟩,⟨false,144⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩, ⟨⟨true,176⟩,⟨false,160⟩⟩,
        ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,3357664106439⟩,⟨false,3358383957440⟩⟩, [
        ⟨⟨false,3347775448244⟩,⟨false,3348504021616⟩⟩,
        ⟨⟨true,194193251441⟩,⟨true,193916454074⟩⟩,
        ⟨⟨false,19705487902⟩,⟨false,19742554320⟩⟩, ⟨⟨true,1649616739⟩,⟨true,1644890992⟩⟩,
        ⟨⟨false,177702537⟩,⟨false,178293954⟩⟩, ⟨⟨true,16423885⟩,⟨true,16350385⟩⟩,
        ⟨⟨false,1823862⟩,⟨false,1833185⟩⟩, ⟨⟨true,177001⟩,⟨true,175564⟩⟩,
        ⟨⟨false,19847⟩,⟨false,20345⟩⟩, ⟨⟨true,2179⟩,⟨true,1782⟩⟩, ⟨⟨false,79⟩,⟨false,466⟩⟩,
        ⟨⟨true,209⟩,⟨false,176⟩⟩], [
        ⟨⟨false,3357664106439⟩,⟨false,3358383957440⟩⟩,
        ⟨⟨true,195018944681⟩,⟨true,194742117933⟩⟩,
        ⟨⟨false,19794676843⟩,⟨false,19831821418⟩⟩, ⟨⟨true,1657840053⟩,⟨true,1653098949⟩⟩,
        ⟨⟨false,178618130⟩,⟨false,179211912⟩⟩, ⟨⟨true,16512443⟩,⟨true,16438618⟩⟩,
        ⟨⟨false,1833904⟩,⟨false,1843265⟩⟩, ⟨⟨true,178010⟩,⟨true,176555⟩⟩,
        ⟨⟨false,19960⟩,⟨false,20462⟩⟩, ⟨⟨true,2193⟩,⟨true,1792⟩⟩, ⟨⟨false,80⟩,⟨false,466⟩⟩,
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
    ⟨true, ⟨⟨false,3187978036925⟩,⟨false,3189345259430⟩⟩, [
        ⟨⟨false,3170000873529⟩,⟨false,3171374365341⟩⟩,
        ⟨⟨true,336276682598⟩,⟨true,335915145027⟩⟩,
        ⟨⟨false,35812568669⟩,⟨false,35875729977⟩⟩, ⟨⟨true,3850047385⟩,⟨true,3840463116⟩⟩,
        ⟨⟨false,414159646⟩,⟨false,415514934⟩⟩, ⟨⟨true,45086534⟩,⟨true,44902655⟩⟩,
        ⟨⟨false,4892972⟩,⟨false,4917288⟩⟩, ⟨⟨true,538899⟩,⟨true,535712⟩⟩,
        ⟨⟨false,58903⟩,⟨false,59342⟩⟩, ⟨⟨true,6577⟩,⟨true,6487⟩⟩,
        ⟨⟨false,696⟩,⟨false,752⟩⟩, ⟨⟨true,105⟩,⟨true,56⟩⟩], [
        ⟨⟨false,3187978036925⟩,⟨false,3189345259430⟩⟩,
        ⟨⟨true,338205314231⟩,⟨true,337843038042⟩⟩,
        ⟨⟨false,36020481228⟩,⟨false,36083883168⟩⟩, ⟨⟨true,3872634214⟩,⟨true,3863005438⟩⟩,
        ⟨⟨false,416616131⟩,⟨false,417978382⟩⟩, ⟨⟨true,45356506⟩,⟨true,45171625⟩⟩,
        ⟨⟨false,4922554⟩,⟨false,4947006⟩⟩, ⟨⟨true,542184⟩,⟨true,538984⟩⟩,
        ⟨⟨false,59263⟩,⟨false,59707⟩⟩, ⟨⟨true,6620⟩,⟨true,6528⟩⟩,
        ⟨⟨false,701⟩,⟨false,759⟩⟩, ⟨⟨true,105⟩,⟨true,56⟩⟩, ⟨⟨true,13⟩,⟨false,37⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,4848302459713⟩,⟨false,4850263741848⟩⟩, [
        ⟨⟨false,4825364249868⟩,⟨false,4827335071917⟩⟩,
        ⟨⟨true,463656002284⟩,⟨true,463134888168⟩⟩,
        ⟨⟨false,45704880744⟩,⟨false,45790078548⟩⟩, ⟨⟨true,4630313219⟩,⟨true,4618177992⟩⟩,
        ⟨⟨false,475930710⟩,⟨false,477558543⟩⟩, ⟨⟨true,50067046⟩,⟨true,49855283⟩⟩,
        ⟨⟨false,5293470⟩,⟨false,5320591⟩⟩, ⟨⟨true,571828⟩,⟨true,568338⟩⟩,
        ⟨⟨false,61562⟩,⟨false,62068⟩⟩, ⟨⟨true,6824⟩,⟨true,6683⟩⟩,
        ⟨⟨false,693⟩,⟨false,797⟩⟩, ⟨⟨true,137⟩,⟨true,40⟩⟩], [
        ⟨⟨false,4848302459713⟩,⟨false,4850263741848⟩⟩,
        ⟨⟨true,465974828249⟩,⟨true,465452819692⟩⟩,
        ⟨⟨false,45943773516⟩,⟨false,46029259377⟩⟩, ⟨⟨true,4655390830⟩,⟨true,4643204301⟩⟩,
        ⟨⟨false,478588077⟩,⟨false,480223680⟩⟩, ⟨⟨true,50353478⟩,⟨true,50140626⟩⟩,
        ⟨⟨false,5324394⟩,⟨false,5351663⟩⟩, ⟨⟨true,575222⟩,⟨true,571722⟩⟩,
        ⟨⟨false,61934⟩,⟨false,62442⟩⟩, ⟨⟨true,6871⟩,⟨true,6726⟩⟩,
        ⟨⟨false,698⟩,⟨false,804⟩⟩, ⟨⟨true,137⟩,⟨true,40⟩⟩, ⟨⟨true,29⟩,⟨false,69⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,5684726549390⟩,⟨false,5686928276078⟩⟩, [
        ⟨⟨false,5660814982835⟩,⟨false,5663027419907⟩⟩,
        ⟨⟨true,503377319848⟩,⟨true,502786850991⟩⟩,
        ⟨⟨false,47645879125⟩,⟨false,47737645773⟩⟩, ⟨⟨true,4728423254⟩,⟨true,4715781801⟩⟩,
        ⟨⟨false,480952261⟩,⟨false,482616066⟩⟩, ⟨⟨true,50332855⟩,⟨true,50118610⟩⟩,
        ⟨⟨false,5307487⟩,⟨false,5334802⟩⟩, ⟨⟨true,572619⟩,⟨true,569075⟩⟩,
        ⟨⟨false,61582⟩,⟨false,62136⟩⟩, ⟨⟨true,6856⟩,⟨true,6667⟩⟩,
        ⟨⟨false,677⟩,⟨false,829⟩⟩, ⟨⟨true,169⟩,⟨true,24⟩⟩], [
        ⟨⟨false,5684726549390⟩,⟨false,5686928276078⟩⟩,
        ⟨⟨true,505745123181⟩,⟨true,505153728108⟩⟩,
        ⟨⟨false,47887290106⟩,⟨false,47979351451⟩⟩, ⟨⟨true,4753633556⟩,⟨true,4740940180⟩⟩,
        ⟨⟨false,483616667⟩,⟨false,485288288⟩⟩, ⟨⟨true,50619670⟩,⟨true,50404335⟩⟩,
        ⟨⟨false,5338430⟩,⟨false,5365893⟩⟩, ⟨⟨true,576014⟩,⟨true,572460⟩⟩,
        ⟨⟨false,61954⟩,⟨false,62510⟩⟩, ⟨⟨true,6903⟩,⟨true,6710⟩⟩,
        ⟨⟨false,682⟩,⟨false,836⟩⟩, ⟨⟨true,169⟩,⟨true,24⟩⟩, ⟨⟨true,45⟩,⟨false,101⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,6092309454426⟩,⟨false,6094599984464⟩⟩, [
        ⟨⟨false,6068318303232⟩,⟨false,6070619716378⟩⟩,
        ⟨⟨true,510659378802⟩,⟨true,510038841255⟩⟩,
        ⟨⟨false,47804199790⟩,⟨false,47897269990⟩⟩, ⟨⟨true,4732265692⟩,⟨true,4719575818⟩⟩,
        ⟨⟨false,481048032⟩,⟨false,482713605⟩⟩, ⟨⟨true,50335438⟩,⟨true,50121092⟩⟩,
        ⟨⟨false,5307534⟩,⟨false,5334897⟩⟩, ⟨⟨true,572651⟩,⟨true,569059⟩⟩,
        ⟨⟨false,61566⟩,⟨false,62168⟩⟩, ⟨⟨true,6888⟩,⟨true,6651⟩⟩,
        ⟨⟨false,661⟩,⟨false,861⟩⟩, ⟨⟨true,201⟩,⟨true,8⟩⟩], [
        ⟨⟨false,6092309454426⟩,⟨false,6094599984464⟩⟩,
        ⟨⟨true,513029094221⟩,⟨true,512407625125⟩⟩,
        ⟨⟨false,48045658912⟩,⟨false,48139024195⟩⟩, ⟨⟨true,4757477267⟩,⟨true,4744735455⟩⟩,
        ⟨⟨false,483712471⟩,⟨false,485385860⟩⟩, ⟨⟨true,50622253⟩,⟨true,50406819⟩⟩,
        ⟨⟨false,5338477⟩,⟨false,5365988⟩⟩, ⟨⟨true,576046⟩,⟨true,572444⟩⟩,
        ⟨⟨false,61938⟩,⟨false,62542⟩⟩, ⟨⟨true,6935⟩,⟨true,6694⟩⟩,
        ⟨⟨false,666⟩,⟨false,868⟩⟩, ⟨⟨true,201⟩,⟨true,8⟩⟩, ⟨⟨true,61⟩,⟨false,133⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,6284417179539⟩,⟨false,6286750777479⟩⟩, [
        ⟨⟨false,6260404863170⟩,⟨false,6262749451160⟩⟩,
        ⟨⟨true,508340601295⟩,⟨true,507706803942⟩⟩,
        ⟨⟨false,47846255561⟩,⟨false,47939651069⟩⟩, ⟨⟨true,4731386500⟩,⟨true,4718686463⟩⟩,
        ⟨⟨false,481067876⟩,⟨false,482733808⟩⟩, ⟨⟨true,50334988⟩,⟨true,50120589⟩⟩,
        ⟨⟨false,5307526⟩,⟨false,5334937⟩⟩, ⟨⟨true,572668⟩,⟨true,569028⟩⟩,
        ⟨⟨false,61550⟩,⟨false,62200⟩⟩, ⟨⟨true,6905⟩,⟨true,6620⟩⟩,
        ⟨⟨false,645⟩,⟨false,893⟩⟩, ⟨⟨true,218⟩,⟨false,23⟩⟩], [
        ⟨⟨false,6284417179539⟩,⟨false,6286750777479⟩⟩,
        ⟨⟨true,510709873252⟩,⟨true,510075146888⟩⟩,
        ⟨⟨false,48087724693⟩,⟨false,48181415284⟩⟩, ⟨⟨true,4756597838⟩,⟨true,4743845857⟩⟩,
        ⟨⟨false,483732318⟩,⟨false,485406069⟩⟩, ⟨⟨true,50621803⟩,⟨true,50406316⟩⟩,
        ⟨⟨false,5338469⟩,⟨false,5366028⟩⟩, ⟨⟨true,576063⟩,⟨true,572413⟩⟩,
        ⟨⟨false,61922⟩,⟨false,62574⟩⟩, ⟨⟨true,6952⟩,⟨true,6663⟩⟩,
        ⟨⟨false,650⟩,⟨false,900⟩⟩, ⟨⟨true,218⟩,⟨false,23⟩⟩, ⟨⟨true,77⟩,⟨false,165⟩⟩,
        ⟨⟨true,145⟩,⟨false,95⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,6371997846812⟩,⟨false,6374360212108⟩⟩, [
        ⟨⟨false,6347903810043⟩,⟨false,6350277378687⟩⟩,
        ⟨⟨true,504641242334⟩,⟨true,504001411738⟩⟩,
        ⟨⟨false,48009158360⟩,⟨false,48103026351⟩⟩, ⟨⟨true,4723933444⟩,⟨true,4711203380⟩⟩,
        ⟨⟨false,481420677⟩,⟨false,483088621⟩⟩, ⟨⟨true,50317798⟩,⟨true,50103240⟩⟩,
        ⟨⟨false,5308365⟩,⟨false,5335828⟩⟩, ⟨⟨true,572648⟩,⟨true,568958⟩⟩,
        ⟨⟨false,61534⟩,⟨false,62232⟩⟩, ⟨⟨true,6921⟩,⟨true,6588⟩⟩,
        ⟨⟨false,629⟩,⟨false,925⟩⟩, ⟨⟨true,234⟩,⟨false,55⟩⟩], [
        ⟨⟨false,6371997846812⟩,⟨false,6374360212108⟩⟩,
        ⟨⟨true,507006775852⟩,⟨true,506366020747⟩⟩,
        ⟨⟨false,48250804547⟩,⟨false,48344967537⟩⟩, ⟨⟨true,4749136148⟩,⟨true,4736354129⟩⟩,
        ⟨⟨false,484085549⟩,⟨false,485761314⟩⟩, ⟨⟨true,50604592⟩,⟨true,50388943⟩⟩,
        ⟨⟨false,5339309⟩,⟨false,5366920⟩⟩, ⟨⟨true,576043⟩,⟨true,572343⟩⟩,
        ⟨⟨false,61906⟩,⟨false,62606⟩⟩, ⟨⟨true,6968⟩,⟨true,6631⟩⟩,
        ⟨⟨false,634⟩,⟨false,932⟩⟩, ⟨⟨true,234⟩,⟨false,55⟩⟩, ⟨⟨true,93⟩,⟨false,197⟩⟩,
        ⟨⟨true,161⟩,⟨false,127⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,6410619154810⟩,⟨false,6412998307432⟩⟩, [
        ⟨⟨false,6386421441849⟩,⟨false,6388811945019⟩⟩,
        ⟨⟨true,501839179807⟩,⟨true,501196485694⟩⟩,
        ⟨⟨false,48215875493⟩,⟨false,48310131496⟩⟩, ⟨⟨true,4708467008⟩,⟨true,4695696240⟩⟩,
        ⟨⟨false,482593847⟩,⟨false,484265714⟩⟩, ⟨⟨true,50227655⟩,⟨true,50012681⟩⟩,
        ⟨⟨false,5315358⟩,⟨false,5342900⟩⟩, ⟨⟨true,572117⟩,⟨true,568378⟩⟩,
        ⟨⟨false,61553⟩,⟨false,62299⟩⟩, ⟨⟨true,6937⟩,⟨true,6556⟩⟩,
        ⟨⟨false,613⟩,⟨false,957⟩⟩, ⟨⟨true,250⟩,⟨false,87⟩⟩], [
        ⟨⟨false,6410619154810⟩,⟨false,6412998307432⟩⟩,
        ⟨⟨true,504196956511⟩,⟨true,503553342126⟩⟩,
        ⟨⟨false,48458110069⟩,⟨false,48552661183⟩⟩, ⟨⟨true,4733624484⟩,⟨true,4720801725⟩⟩,
        ⟨⟨false,485262239⟩,⟨false,486941930⟩⟩, ⟨⟨true,50514173⟩,⟨true,50298107⟩⟩,
        ⟨⟨false,5346328⟩,⟨false,5374017⟩⟩, ⟨⟨true,575512⟩,⟨true,571760⟩⟩,
        ⟨⟨false,61925⟩,⟨false,62674⟩⟩, ⟨⟨true,6984⟩,⟨true,6599⟩⟩,
        ⟨⟨false,618⟩,⟨false,964⟩⟩, ⟨⟨true,250⟩,⟨false,87⟩⟩, ⟨⟨true,109⟩,⟨false,229⟩⟩,
        ⟨⟨true,177⟩,⟨false,159⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,6427093224895⟩,⟨false,6429481319372⟩⟩, [
        ⟨⟨false,6402806841853⟩,⟨false,6405206358846⟩⟩,
        ⟨⟨true,500143845106⟩,⟨true,499499576851⟩⟩,
        ⟨⟨false,48392524631⟩,⟨false,48487036041⟩⟩, ⟨⟨true,4689929493⟩,⟨true,4677120859⟩⟩,
        ⟨⟨false,484553090⟩,⟨false,486230049⟩⟩, ⟨⟨true,50019128⟩,⟨true,49803484⟩⟩,
        ⟨⟨false,5337686⟩,⟨false,5365352⟩⟩, ⟨⟨true,569730⟩,⟨true,565930⟩⟩,
        ⟨⟨false,61790⟩,⟨false,62586⟩⟩, ⟨⟨true,6933⟩,⟨true,6504⟩⟩,
        ⟨⟨false,597⟩,⟨false,989⟩⟩, ⟨⟨true,266⟩,⟨false,119⟩⟩], [
        ⟨⟨false,6427093224895⟩,⟨false,6429481319372⟩⟩,
        ⟨⟨true,502492315916⟩,⟨true,501847130422⟩⟩,
        ⟨⟨false,48635742718⟩,⟨false,48730549613⟩⟩, ⟨⟨true,4714982281⟩,⟨true,4702121569⟩⟩,
        ⟨⟨false,487232701⟩,⟨false,488917501⟩⟩, ⟨⟨true,50304436⟩,⟨true,50087696⟩⟩,
        ⟨⟨false,5368787⟩,⟨false,5396601⟩⟩, ⟨⟨true,573110⟩,⟨true,569300⟩⟩,
        ⟨⟨false,62164⟩,⟨false,62963⟩⟩, ⟨⟨true,6980⟩,⟨true,6547⟩⟩,
        ⟨⟨false,602⟩,⟨false,996⟩⟩, ⟨⟨true,266⟩,⟨false,119⟩⟩, ⟨⟨true,125⟩,⟨false,261⟩⟩,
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
        (hz : (⟨⟨false,687194767360⟩,⟨false,697766994550⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 2 bands d0 d1 θ :=
    enclose (p := 2) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,687194767360⟩,⟨false,697766994550⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA112) (ab := accB112)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z84B1
