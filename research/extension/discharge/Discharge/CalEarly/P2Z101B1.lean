import Discharge.CalEarly.P2Z101D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z101B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P2Z101D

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

private def midA : Iv := ⟨⟨false,14959055946999⟩,⟨false,14961136523435⟩⟩
private def halfA : Iv := ⟨⟨false,3802850798611⟩,⟨false,3802899077753⟩⟩
private def midB : Iv := ⟨⟨false,22779955562632⟩,⟨false,22782152804043⟩⟩
private def halfB : Iv := ⟨⟨false,4018048817018⟩,⟨false,4018117202859⟩⟩
private def midDiff : Iv := ⟨⟨true,7821016280609⟩,⟨true,7820899615631⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3895514498563⟩,⟨true,3895448720316⟩⟩,
    ⟨⟨false,129459872500⟩,⟨false,129460310144⟩⟩, ⟨⟨false,831287962⟩,⟨false,831386157⟩⟩,
    ⟨⟨true,15587345⟩,⟨true,15586304⟩⟩, ⟨⟨true,781749⟩,⟨true,781679⟩⟩,
    ⟨⟨false,14771⟩,⟨false,14778⟩⟩, ⟨⟨false,826⟩,⟨false,830⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3895451431948⟩,⟨false,3895511819294⟩⟩,
    ⟨⟨false,132091296189⟩,⟨false,132092300660⟩⟩, ⟨⟨false,1183985448⟩,⟨false,1184083428⟩⟩,
    ⟨⟨true,13609024⟩,⟨true,13608873⟩⟩, ⟨⟨true,1051915⟩,⟨true,1051815⟩⟩,
    ⟨⟨false,10859⟩,⟨false,10863⟩⟩, ⟨⟨false,1372⟩,⟨false,1377⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1193198106743⟩,⟨false,1193540055013⟩⟩, [
        ⟨⟨false,1186779680590⟩,⟨false,1187126058956⟩⟩,
        ⟨⟨true,122913457754⟩,⟨true,122797782390⟩⟩,
        ⟨⟨false,12786546841⟩,⟨false,12807466935⟩⟩, ⟨⟨true,1342791788⟩,⟨true,1339611305⟩⟩,
        ⟨⟨false,141179496⟩,⟨false,141625142⟩⟩, ⟨⟨true,15022784⟩,⟨true,14963148⟩⟩,
        ⟨⟨false,1594454⟩,⟨false,1602225⟩⟩, ⟨⟨true,171777⟩,⟨true,170758⟩⟩,
        ⟨⟨false,18363⟩,⟨false,18518⟩⟩, ⟨⟨true,2026⟩,⟨true,1961⟩⟩,
        ⟨⟨false,191⟩,⟨false,240⟩⟩, ⟨⟨true,49⟩,⟨true,0⟩⟩], [
        ⟨⟨false,1193198106743⟩,⟨false,1193540055013⟩⟩,
        ⟨⟨true,123585953746⟩,⟨true,123470242681⟩⟩,
        ⟨⟨false,12857418420⟩,⟨false,12878397914⟩⟩, ⟨⟨true,1350315970⟩,⟨true,1347122977⟩⟩,
        ⟨⟨false,141979964⟩,⟨false,142427633⟩⟩, ⟨⟨true,15108813⟩,⟨true,15048889⟩⟩,
        ⟨⟨false,1603681⟩,⟨false,1611493⟩⟩, ⟨⟨true,172779⟩,⟨true,171756⟩⟩,
        ⟨⟨false,18471⟩,⟨false,18629⟩⟩, ⟨⟨true,2038⟩,⟨true,1979⟩⟩,
        ⟨⟨false,191⟩,⟨false,243⟩⟩, ⟨⟨true,49⟩,⟨true,0⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,2009261036778⟩,⟨false,2009784824832⟩⟩, [
        ⟨⟨false,2000537447709⟩,⟨false,2001068150489⟩⟩,
        ⟨⟨true,183766095834⟩,⟨true,183581498018⟩⟩,
        ⟨⟨false,17382697083⟩,⟨false,17413361808⟩⟩, ⟨⟨true,1695507235⟩,⟨true,1691207190⟩⟩,
        ⟨⟨false,168369947⟩,⟨false,168933247⟩⟩, ⟨⟨true,17158626⟩,⟨true,17087176⟩⟩,
        ⟨⟨false,1761901⟩,⟨false,1770855⟩⟩, ⟨⟨true,185218⟩,⟨true,184055⟩⟩,
        ⟨⟨false,19408⟩,⟨false,19618⟩⟩, ⟨⟨true,2137⟩,⟨true,2021⟩⟩,
        ⟨⟨false,177⟩,⟨false,274⟩⟩, ⟨⟨true,81⟩,⟨false,16⟩⟩], [
        ⟨⟨false,2009261036778⟩,⟨false,2009784824832⟩⟩,
        ⟨⟨true,184614936413⟩,⟨true,184430302159⟩⟩,
        ⟨⟨false,17467206425⟩,⟨false,17497946320⟩⟩, ⟨⟨true,1704099327⟩,⟨true,1699784230⟩⟩,
        ⟨⟨false,169254415⟩,⟨false,169820045⟩⟩, ⟨⟨true,17251368⟩,⟨true,17179597⟩⟩,
        ⟨⟨false,1771666⟩,⟨false,1780657⟩⟩, ⟨⟨true,186262⟩,⟨true,185096⟩⟩,
        ⟨⟨false,19518⟩,⟨false,19732⟩⟩, ⟨⟨true,2149⟩,⟨true,2039⟩⟩,
        ⟨⟨false,177⟩,⟨false,278⟩⟩, ⟨⟨true,81⟩,⟨false,16⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2550985419789⟩,⟨false,2551595700401⟩⟩, [
        ⟨⟨false,2541675622843⟩,⟨false,2542293872724⟩⟩,
        ⟨⟨true,208547007698⟩,⟨true,208321411546⟩⟩,
        ⟨⟨false,18551404949⟩,⟨false,18585954926⟩⟩, ⟨⟨true,1752625361⟩,⟨true,1748032502⟩⟩,
        ⟨⟨false,171202105⟩,⟨false,171785666⟩⟩, ⟨⟨true,17304108⟩,⟨true,17231282⟩⟩,
        ⟨⟨false,1769344⟩,⟨false,1778420⟩⟩, ⟨⟨true,185639⟩,⟨true,184424⟩⟩,
        ⟨⟨false,19408⟩,⟨false,19666⟩⟩, ⟨⟨true,2169⟩,⟨true,2005⟩⟩,
        ⟨⟨false,161⟩,⟨false,306⟩⟩, ⟨⟨true,113⟩,⟨false,32⟩⟩], [
        ⟨⟨false,2550985419789⟩,⟨false,2551595700401⟩⟩,
        ⟨⟨true,209424353870⟩,⟨true,209198717930⟩⟩,
        ⟨⟨false,18637334835⟩,⟨false,18671963053⟩⟩, ⟨⟨true,1761290060⟩,⟨true,1756681830⟩⟩,
        ⟨⟨false,172090318⟩,⟨false,172676233⟩⟩, ⟨⟨true,17397047⟩,⟨true,17323903⟩⟩,
        ⟨⟨false,1779122⟩,⟨false,1788233⟩⟩, ⟨⟨true,186684⟩,⟨true,185466⟩⟩,
        ⟨⟨false,19518⟩,⟨false,19780⟩⟩, ⟨⟨true,2181⟩,⟨true,2023⟩⟩,
        ⟨⟨false,161⟩,⟨false,310⟩⟩, ⟨⟨true,113⟩,⟨false,32⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2900026638499⟩,⟨false,2900670807078⟩⟩, [
        ⟨⟨false,2890656431203⟩,⟨false,2891308768112⟩⟩,
        ⟨⟨true,214345594832⟩,⟨true,214095374862⟩⟩,
        ⟨⟨false,18671503067⟩,⟨false,18707066131⟩⟩, ⟨⟨true,1755427657⟩,⟨true,1750798881⟩⟩,
        ⟨⟨false,171269508⟩,⟨false,171854339⟩⟩, ⟨⟨true,17305876⟩,⟨true,17232968⟩⟩,
        ⟨⟨false,1769367⟩,⟨false,1778493⟩⟩, ⟨⟨true,185671⟩,⟨true,184408⟩⟩,
        ⟨⟨false,19392⟩,⟨false,19698⟩⟩, ⟨⟨true,2201⟩,⟨true,1989⟩⟩,
        ⟨⟨false,145⟩,⟨false,338⟩⟩, ⟨⟨true,145⟩,⟨false,48⟩⟩], [
        ⟨⟨false,2900026638499⟩,⟨false,2900670807078⟩⟩,
        ⟨⟨true,215224334726⟩,⟨true,214974072273⟩⟩,
        ⟨⟨false,18757466853⟩,⟨false,18793108406⟩⟩, ⟨⟨true,1764093226⟩,⟨true,1759449067⟩⟩,
        ⟨⟨false,172157743⟩,⟨false,172744928⟩⟩, ⟨⟨true,17398816⟩,⟨true,17325589⟩⟩,
        ⟨⟨false,1779145⟩,⟨false,1788306⟩⟩, ⟨⟨true,186716⟩,⟨true,185450⟩⟩,
        ⟨⟨false,19502⟩,⟨false,19812⟩⟩, ⟨⟨true,2213⟩,⟨true,2007⟩⟩,
        ⟨⟨false,145⟩,⟨false,342⟩⟩, ⟨⟨true,145⟩,⟨false,48⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,3118301796029⟩,⟨false,3118967998727⟩⟩, [
        ⟨⟨false,3108905879607⟩,⟨false,3109580382831⟩⟩,
        ⟨⟨true,211562761195⟩,⟨true,211297438332⟩⟩,
        ⟨⟨false,18722573169⟩,⟨false,18758556036⟩⟩, ⟨⟨true,1754357110⟩,⟨true,1749715008⟩⟩,
        ⟨⟨false,171293612⟩,⟨false,171878905⟩⟩, ⟨⟨true,17305326⟩,⟨true,17232362⟩⟩,
        ⟨⟨false,1769361⟩,⟨false,1778536⟩⟩, ⟨⟨true,185687⟩,⟨true,184376⟩⟩,
        ⟨⟨false,19376⟩,⟨false,19730⟩⟩, ⟨⟨true,2217⟩,⟨true,1957⟩⟩,
        ⟨⟨false,129⟩,⟨false,370⟩⟩, ⟨⟨true,161⟩,⟨false,80⟩⟩], [
        ⟨⟨false,3118301796029⟩,⟨false,3118967998727⟩⟩,
        ⟨⟨true,212440960731⟩,⟨true,212175598759⟩⟩,
        ⟨⟨false,18808549093⟩,⟨false,18844610511⟩⟩, ⟨⟨true,1763022394⟩,⟨true,1758364904⟩⟩,
        ⟨⟨false,172181852⟩,⟨false,172769500⟩⟩, ⟨⟨true,17398266⟩,⟨true,17324983⟩⟩,
        ⟨⟨false,1779139⟩,⟨false,1788349⟩⟩, ⟨⟨true,186732⟩,⟨true,185418⟩⟩,
        ⟨⟨false,19486⟩,⟨false,19844⟩⟩, ⟨⟨true,2229⟩,⟨true,1975⟩⟩,
        ⟨⟨false,129⟩,⟨false,374⟩⟩, ⟨⟨true,161⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩,
        ⟨⟨true,144⟩,⟨false,96⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,3250784320280⟩,⟨false,3251474750241⟩⟩, [
        ⟨⟨false,3241264763448⟩,⟨false,3241963827828⟩⟩,
        ⟨⟨true,205963539099⟩,⟨true,205688719862⟩⟩,
        ⟨⟨false,18969023572⟩,⟨false,19005733500⟩⟩, ⟨⟨true,1743108196⟩,⟨true,1738416183⟩⟩,
        ⟨⟨false,171823818⟩,⟨false,172412452⟩⟩, ⟨⟨true,17279649⟩,⟨true,17206440⟩⟩,
        ⟨⟨false,1770613⟩,⟨false,1779848⟩⟩, ⟨⟨true,185647⟩,⟨true,184287⟩⟩,
        ⟨⟨false,19360⟩,⟨false,19762⟩⟩, ⟨⟨true,2233⟩,⟨true,1925⟩⟩,
        ⟨⟨false,113⟩,⟨false,402⟩⟩, ⟨⟨true,177⟩,⟨false,112⟩⟩], [
        ⟨⟨false,3250784320280⟩,⟨false,3251474750241⟩⟩,
        ⟨⟨true,206836094164⟩,⟨true,206561244457⟩⟩,
        ⟨⟨false,19055265667⟩,⟨false,19092053996⟩⟩, ⟨⟨true,1751760588⟩,⟨true,1747053151⟩⟩,
        ⟨⟨false,172712699⟩,⟨false,173303688⟩⟩, ⟨⟨true,17372555⟩,⟨true,17299027⟩⟩,
        ⟨⟨false,1780393⟩,⟨false,1789661⟩⟩, ⟨⟨true,186692⟩,⟨true,185328⟩⟩,
        ⟨⟨false,19470⟩,⟨false,19876⟩⟩, ⟨⟨true,2245⟩,⟨true,1943⟩⟩,
        ⟨⟨false,113⟩,⟨false,406⟩⟩, ⟨⟨true,177⟩,⟨false,112⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩,
        ⟨⟨true,160⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,3328831313207⟩,⟨false,3329542516789⟩⟩, [
        ⟨⟨false,3319106302671⟩,⟨false,3319826461648⟩⟩,
        ⟨⟨true,200356058236⟩,⟨true,200075160009⟩⟩,
        ⟨⟨false,19378641833⟩,⟨false,19416146837⟩⟩, ⟨⟨true,1712771863⟩,⟨true,1707998091⟩⟩,
        ⟨⟨false,174100233⟩,⟨false,174697135⟩⟩, ⟨⟨true,17106691⟩,⟨true,17032643⟩⟩,
        ⟨⟨false,1783893⟩,⟨false,1793244⟩⟩, ⟨⟨true,184636⟩,⟨true,183222⟩⟩,
        ⟨⟨false,19419⟩,⟨false,19869⟩⟩, ⟨⟨true,2248⟩,⟨true,1892⟩⟩, ⟨⟨false,97⟩,⟨false,434⟩⟩,
        ⟨⟨true,193⟩,⟨false,144⟩⟩], [
        ⟨⟨false,3328831313207⟩,⟨false,3329542516789⟩⟩,
        ⟨⟨true,201213398249⟩,⟨true,200932479077⟩⟩,
        ⟨⟨false,19466025863⟩,⟨false,19503609281⟩⟩, ⟨⟨true,1721337473⟩,⟨true,1716548204⟩⟩,
        ⟨⟨false,174995784⟩,⟨false,175595060⟩⟩, ⟨⟨true,17199080⟩,⟨true,17124706⟩⟩,
        ⟨⟨false,1793715⟩,⟨false,1803095⟩⟩, ⟨⟨true,185676⟩,⟨true,184262⟩⟩,
        ⟨⟨false,19529⟩,⟨false,19983⟩⟩, ⟨⟨true,2260⟩,⟨true,1910⟩⟩, ⟨⟨false,97⟩,⟨false,438⟩⟩,
        ⟨⟨true,193⟩,⟨false,144⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩, ⟨⟨true,176⟩,⟨false,160⟩⟩,
        ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,3373458242132⟩,⟨false,3374185102572⟩⟩, [
        ⟨⟨false,3363500002815⟩,⟨false,3364236048580⟩⟩,
        ⟨⟨true,195830308659⟩,⟨true,195545481362⟩⟩,
        ⟨⟨false,19843264304⟩,⟨false,19881471183⟩⟩, ⟨⟨true,1664734563⟩,⟨true,1659860074⟩⟩,
        ⟨⟨false,179101534⟩,⟨false,179711676⟩⟩, ⟨⟨true,16582479⟩,⟨true,16506666⟩⟩,
        ⟨⟨false,1839190⟩,⟨false,1848794⟩⟩, ⟨⟨true,178784⟩,⟨true,177300⟩⟩,
        ⟨⟨false,20020⟩,⟨false,20523⟩⟩, ⟨⟨true,2204⟩,⟨true,1799⟩⟩, ⟨⟨false,82⟩,⟨false,467⟩⟩,
        ⟨⟨true,209⟩,⟨false,176⟩⟩], [
        ⟨⟨false,3373458242132⟩,⟨false,3374185102572⟩⟩,
        ⟨⟨true,196663535495⟩,⟨true,196378694455⟩⟩,
        ⟨⟨false,19933158914⟩,⟨false,19971444846⟩⟩, ⟨⟨true,1673036985⟩,⟨true,1668146810⟩⟩,
        ⟨⟨false,180024854⟩,⟨false,180637407⟩⟩, ⟨⟨true,16671920⟩,⟨true,16595774⟩⟩,
        ⟨⟨false,1849325⟩,⟨false,1858961⟩⟩, ⟨⟨true,179791⟩,⟨true,178302⟩⟩,
        ⟨⟨false,20137⟩,⟨false,20643⟩⟩, ⟨⟨true,2215⟩,⟨true,1817⟩⟩, ⟨⟨false,82⟩,⟨false,471⟩⟩,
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
    ⟨true, ⟨⟨false,3220411230438⟩,⟨false,3221798024796⟩⟩, [
        ⟨⟨false,3202240193411⟩,⟨false,3203633329233⟩⟩,
        ⟨⟨true,339800853192⟩,⟨true,339434261527⟩⟩,
        ⟨⟨false,36198617833⟩,⟨false,36262665381⟩⟩, ⟨⟨true,3892736756⟩,⟨true,3883016777⟩⟩,
        ⟨⟨false,418871905⟩,⟨false,420246603⟩⟩, ⟨⟨true,45613309⟩,⟨true,45426767⟩⟩,
        ⟨⟨false,4951506⟩,⟨false,4976180⟩⟩, ⟨⟨true,545508⟩,⟨true,542276⟩⟩,
        ⟨⟨false,59643⟩,⟨false,60087⟩⟩, ⟨⟨true,6660⟩,⟨true,6573⟩⟩,
        ⟨⟨false,706⟩,⟨false,763⟩⟩, ⟨⟨true,105⟩,⟨true,57⟩⟩], [
        ⟨⟨false,3220411230438⟩,⟨false,3221798024796⟩⟩,
        ⟨⟨true,341750867095⟩,⟨true,341383525391⟩⟩,
        ⟨⟨false,36408896986⟩,⟨false,36473188645⟩⟩, ⟨⟨true,3915587454⟩,⟨true,3905822324⟩⟩,
        ⟨⟨false,421357787⟩,⟨false,422739554⟩⟩, ⟨⟨true,45886595⟩,⟨true,45699035⟩⟩,
        ⟨⟨false,4981461⟩,⟨false,5006274⟩⟩, ⟨⟨true,548835⟩,⟨true,545585⟩⟩,
        ⟨⟨false,60007⟩,⟨false,60455⟩⟩, ⟨⟨true,6706⟩,⟨true,6614⟩⟩,
        ⟨⟨false,712⟩,⟨false,767⟩⟩, ⟨⟨true,107⟩,⟨true,57⟩⟩, ⟨⟨true,13⟩,⟨false,37⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,4892949209920⟩,⟨false,4894937246146⟩⟩, [
        ⟨⟨false,4869777156924⟩,⟨false,4871774836440⟩⟩,
        ⟨⟨true,468162271239⟩,⟨true,467634314833⟩⟩,
        ⟨⟨false,46170578988⟩,⟨false,46256909995⟩⟩, ⟨⟨true,4679557526⟩,⟨true,4667257694⟩⟩,
        ⟨⟨false,481181882⟩,⟨false,482832258⟩⟩, ⟨⟨true,50638975⟩,⟨true,50424219⟩⟩,
        ⟨⟨false,5355758⟩,⟨false,5383269⟩⟩, ⟨⟨true,578753⟩,⟨true,575216⟩⟩,
        ⟨⟨false,62330⟩,⟨false,62838⟩⟩, ⟨⟨true,6912⟩,⟨true,6772⟩⟩,
        ⟨⟨false,703⟩,⟨false,808⟩⟩, ⟨⟨true,137⟩,⟨true,41⟩⟩], [
        ⟨⟨false,4892949209920⟩,⟨false,4894937246146⟩⟩,
        ⟨⟨true,470505756316⟩,⟨true,469976892116⟩⟩,
        ⟨⟨false,46412108798⟩,⟨false,46498731878⟩⟩, ⟨⟨true,4704921576⟩,⟨true,4692569723⟩⟩,
        ⟨⟨false,483870533⟩,⟨false,485528789⟩⟩, ⟨⟨true,50928881⟩,⟨true,50713019⟩⟩,
        ⟨⟨false,5387071⟩,⟨false,5414729⟩⟩, ⟨⟨true,582196⟩,⟨true,578639⟩⟩,
        ⟨⟨false,62702⟩,⟨false,63216⟩⟩, ⟨⟨true,6958⟩,⟨true,6817⟩⟩,
        ⟨⟨false,709⟩,⟨false,812⟩⟩, ⟨⟨true,139⟩,⟨true,41⟩⟩, ⟨⟨true,29⟩,⟨false,69⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,5733143861516⟩,⟨false,5735374776041⟩⟩, [
        ⟨⟨false,5708993220262⟩,⟨false,5711234957243⟩⟩,
        ⟨⟨true,508080326706⟩,⟨true,507482440972⟩⟩,
        ⟨⟨false,48121996793⟩,⟨false,48214950991⟩⟩, ⟨⟨true,4778234909⟩,⟨true,4765424594⟩⟩,
        ⟨⟨false,486234323⟩,⟨false,487920982⟩⟩, ⟨⟨true,50906521⟩,⟨true,50689266⟩⟩,
        ⟨⟨false,5369870⟩,⟨false,5397577⟩⟩, ⟨⟨true,579548⟩,⟨true,575958⟩⟩,
        ⟨⟨false,62350⟩,⟨false,62906⟩⟩, ⟨⟨true,6944⟩,⟨true,6756⟩⟩,
        ⟨⟨false,687⟩,⟨false,840⟩⟩, ⟨⟨true,169⟩,⟨true,25⟩⟩], [
        ⟨⟨false,5733143861516⟩,⟨false,5735374776041⟩⟩,
        ⟨⟨true,510473072100⟩,⟨true,509874246548⟩⟩,
        ⟨⟨false,48366060321⟩,⟨false,48459313282⟩⟩, ⟨⟨true,4803732517⟩,⟨true,4790869549⟩⟩,
        ⟨⟨false,488930061⟩,⟨false,490624647⟩⟩, ⟨⟨true,51196814⟩,⟨true,50978446⟩⟩,
        ⟨⟨false,5401204⟩,⟨false,5429057⟩⟩, ⟨⟨true,582992⟩,⟨true,579381⟩⟩,
        ⟨⟨false,62722⟩,⟨false,63284⟩⟩, ⟨⟨true,6990⟩,⟨true,6801⟩⟩,
        ⟨⟨false,693⟩,⟨false,844⟩⟩, ⟨⟨true,171⟩,⟨true,25⟩⟩, ⟨⟨true,45⟩,⟨false,101⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,6141390874687⟩,⟨false,6143711363273⟩⟩, [
        ⟨⟨false,6117160411604⟩,⟨false,6119491896534⟩⟩,
        ⟨⟨true,515380077601⟩,⟨true,514751967745⟩⟩,
        ⟨⟨false,48280787186⟩,⟨false,48375051710⟩⟩, ⟨⟨true,4782090618⟩,⟨true,4769231613⟩⟩,
        ⟨⟨false,486330465⟩,⟨false,488018898⟩⟩, ⟨⟨true,50909115⟩,⟨true,50691761⟩⟩,
        ⟨⟨false,5369917⟩,⟨false,5397672⟩⟩, ⟨⟨true,579580⟩,⟨true,575942⟩⟩,
        ⟨⟨false,62334⟩,⟨false,62938⟩⟩, ⟨⟨true,6976⟩,⟨true,6740⟩⟩,
        ⟨⟨false,671⟩,⟨false,872⟩⟩, ⟨⟨true,201⟩,⟨true,9⟩⟩], [
        ⟨⟨false,6141390874687⟩,⟨false,6143711363273⟩⟩,
        ⟨⟨true,517774741656⟩,⟨true,517145686633⟩⟩,
        ⟨⟨false,48524899040⟩,⟨false,48619462721⟩⟩, ⟨⟨true,4807589502⟩,⟨true,4794677834⟩⟩,
        ⟨⟨false,489026235⟩,⟨false,490722596⟩⟩, ⟨⟨true,51199409⟩,⟨true,50980942⟩⟩,
        ⟨⟨false,5401251⟩,⟨false,5429152⟩⟩, ⟨⟨true,583024⟩,⟨true,579365⟩⟩,
        ⟨⟨false,62706⟩,⟨false,63316⟩⟩, ⟨⟨true,7022⟩,⟨true,6785⟩⟩,
        ⟨⟨false,677⟩,⟨false,876⟩⟩, ⟨⟨true,203⟩,⟨true,9⟩⟩, ⟨⟨true,61⟩,⟨false,133⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,6333252829698⟩,⟨false,6335616630373⟩⟩, [
        ⟨⟨false,6309001241433⟩,⟨false,6311376145679⟩⟩,
        ⟨⟨true,513065551792⟩,⟨true,512424157540⟩⟩,
        ⟨⟨false,48322762570⟩,⟨false,48417352659⟩⟩, ⟨⟨true,4781213095⟩,⟨true,4768343924⟩⟩,
        ⟨⟨false,486350273⟩,⟨false,488039064⟩⟩, ⟨⟨true,50908667⟩,⟨true,50691258⟩⟩,
        ⟨⟨false,5369909⟩,⟨false,5397712⟩⟩, ⟨⟨true,579597⟩,⟨true,575911⟩⟩,
        ⟨⟨false,62318⟩,⟨false,62970⟩⟩, ⟨⟨true,6993⟩,⟨true,6709⟩⟩,
        ⟨⟨false,655⟩,⟨false,904⟩⟩, ⟨⟨true,218⟩,⟨false,22⟩⟩], [
        ⟨⟨false,6333252829698⟩,⟨false,6335616630373⟩⟩,
        ⟨⟨true,515459773217⟩,⟨true,514817436342⟩⟩,
        ⟨⟨false,48566884416⟩,⟨false,48661773664⟩⟩, ⟨⟨true,4806711741⟩,⟨true,4793789908⟩⟩,
        ⟨⟨false,489046047⟩,⟨false,490742769⟩⟩, ⟨⟨true,51198961⟩,⟨true,50980439⟩⟩,
        ⟨⟨false,5401243⟩,⟨false,5429192⟩⟩, ⟨⟨true,583041⟩,⟨true,579334⟩⟩,
        ⟨⟨false,62690⟩,⟨false,63348⟩⟩, ⟨⟨true,7039⟩,⟨true,6754⟩⟩,
        ⟨⟨false,661⟩,⟨false,908⟩⟩, ⟨⟨true,220⟩,⟨false,22⟩⟩, ⟨⟨true,77⟩,⟨false,165⟩⟩,
        ⟨⟨true,145⟩,⟨false,95⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,6420464086373⟩,⟨false,6422856690822⟩⟩, [
        ⟨⟨false,6396131114616⟩,⟨false,6398535035758⟩⟩,
        ⟨⟨true,509381654147⟩,⟨true,508734236269⟩⟩,
        ⟨⟨false,48484992304⟩,⟨false,48580054425⟩⟩, ⟨⟨true,4773790343⟩,⟨true,4760891183⟩⟩,
        ⟨⟨false,486701670⟩,⟨false,488392469⟩⟩, ⟨⟨true,50891543⟩,⟨true,50673976⟩⟩,
        ⟨⟨false,5370743⟩,⟨false,5398600⟩⟩, ⟨⟨true,579577⟩,⟨true,575843⟩⟩,
        ⟨⟨false,62302⟩,⟨false,63002⟩⟩, ⟨⟨true,7009⟩,⟨true,6677⟩⟩,
        ⟨⟨false,639⟩,⟨false,936⟩⟩, ⟨⟨true,234⟩,⟨false,54⟩⟩], [
        ⟨⟨false,6420464086373⟩,⟨false,6422856690822⟩⟩,
        ⟨⟨true,511772152307⟩,⟨true,511123796298⟩⟩,
        ⟨⟨false,48729290505⟩,⟨false,48824651688⟩⟩, ⟨⟨true,4799280386⟩,⟨true,4786328554⟩⟩,
        ⟨⟨false,489397871⟩,⟨false,491096606⟩⟩, ⟨⟨true,51181815⟩,⟨true,50963133⟩⟩,
        ⟨⟨false,5402080⟩,⟨false,5430082⟩⟩, ⟨⟨true,583021⟩,⟨true,579265⟩⟩,
        ⟨⟨false,62674⟩,⟨false,63380⟩⟩, ⟨⟨true,7055⟩,⟨true,6722⟩⟩,
        ⟨⟨false,645⟩,⟨false,940⟩⟩, ⟨⟨true,236⟩,⟨false,54⟩⟩, ⟨⟨true,93⟩,⟨false,197⟩⟩,
        ⟨⟨true,161⟩,⟨false,127⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,6458807860328⟩,⟨false,6461217210587⟩⟩, [
        ⟨⟨false,6434371926634⟩,⟨false,6436792740183⟩⟩,
        ⟨⟨true,506599319898⟩,⟨true,505949051295⟩⟩,
        ⟨⟨false,48690284296⟩,⟨false,48785732777⟩⟩, ⟨⟨true,4758428231⟩,⟨true,4745488515⟩⟩,
        ⟨⟨false,487867108⟩,⟨false,489561816⟩⟩, ⟨⟨true,50801979⟩,⟨true,50584001⟩⟩,
        ⟨⟨false,5377693⟩,⟨false,5405629⟩⟩, ⟨⟨true,579052⟩,⟨true,575266⟩⟩,
        ⟨⟨false,62321⟩,⟨false,63069⟩⟩, ⟨⟨true,7025⟩,⟨true,6645⟩⟩,
        ⟨⟨false,623⟩,⟨false,968⟩⟩, ⟨⟨true,250⟩,⟨false,86⟩⟩], [
        ⟨⟨false,6458807860328⟩,⟨false,6461217210587⟩⟩,
        ⟨⟨true,508982113527⟩,⟨true,508330911011⟩⟩,
        ⟨⟨false,48935167005⟩,⟨false,49030914670⟩⟩, ⟨⟨true,4783873340⟩,⟨true,4770880917⟩⟩,
        ⟨⟨false,490566806⟩,⟨false,492269456⟩⟩, ⟨⟨true,51091978⟩,⟨true,50872882⟩⟩,
        ⟨⟨false,5409052⟩,⟨false,5437133⟩⟩, ⟨⟨true,582493⟩,⟨true,578686⟩⟩,
        ⟨⟨false,62693⟩,⟨false,63447⟩⟩, ⟨⟨true,7071⟩,⟨true,6690⟩⟩,
        ⟨⟨false,629⟩,⟨false,972⟩⟩, ⟨⟨true,252⟩,⟨false,86⟩⟩, ⟨⟨true,109⟩,⟨false,229⟩⟩,
        ⟨⟨true,177⟩,⟨false,159⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,6475114170291⟩,⟨false,6477532409234⟩⟩, [
        ⟨⟨false,6450590434525⟩,⟨false,6453020208198⟩⟩,
        ⟨⟨true,504920920689⟩,⟨true,504269088084⟩⟩,
        ⟨⟨false,48865203525⟩,⟨false,48960905483⟩⟩, ⟨⟨true,4740068615⟩,⟨true,4727091302⟩⟩,
        ⟨⟨false,489807936⟩,⟨false,491507702⟩⟩, ⟨⟨true,50595371⟩,⟨true,50376726⟩⟩,
        ⟨⟨false,5399819⟩,⟨false,5427881⟩⟩, ⟨⟨true,576686⟩,⟨true,572844⟩⟩,
        ⟨⟨false,62557⟩,⟨false,63353⟩⟩, ⟨⟨true,7021⟩,⟨true,6593⟩⟩,
        ⟨⟨false,607⟩,⟨false,1000⟩⟩, ⟨⟨true,266⟩,⟨false,118⟩⟩], [
        ⟨⟨false,6475114170291⟩,⟨false,6477532409234⟩⟩,
        ⟨⟨true,507294497685⟩,⟨true,506641734187⟩⟩,
        ⟨⟨false,49111060502⟩,⟨false,49207062022⟩⟩, ⟨⟨true,4765409995⟩,⟨true,4752379888⟩⟩,
        ⟨⟨false,492518752⟩,⟨false,494226476⟩⟩, ⟨⟨true,50884173⟩,⟨true,50664404⟩⟩,
        ⟨⟨false,5431309⟩,⟨false,5459512⟩⟩, ⟨⟨true,580112⟩,⟨true,576251⟩⟩,
        ⟨⟨false,62929⟩,⟨false,63733⟩⟩, ⟨⟨true,7067⟩,⟨true,6638⟩⟩,
        ⟨⟨false,613⟩,⟨false,1004⟩⟩, ⟨⟨true,268⟩,⟨false,118⟩⟩, ⟨⟨true,125⟩,⟨false,261⟩⟩,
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
        (hz : (⟨⟨false,1046650491825⟩,⟨false,1057222719015⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 2 bands d0 d1 θ :=
    enclose (p := 2) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,1046650491825⟩,⟨false,1057222719015⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA112) (ab := accB112)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z101B1
