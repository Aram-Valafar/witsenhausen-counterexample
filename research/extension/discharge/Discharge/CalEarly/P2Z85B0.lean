import Discharge.CalEarly.P2Z85D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z85B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P2Z85D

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

private def midA : Iv := ⟨⟨false,14890411532885⟩,⟨false,14892491254686⟩⟩
private def halfA : Iv := ⟨⟨false,3801261110295⟩,⟨false,3801309185860⟩⟩
private def midB : Iv := ⟨⟨false,22707467572483⟩,⟨false,22709663595208⟩⟩
private def halfB : Iv := ⟨⟨false,4015794929299⟩,⟨false,4015863154667⟩⟩
private def midDiff : Iv := ⟨⟨true,7817172340525⟩,⟨true,7817056039595⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3893524465075⟩,⟨true,3893460625800⟩⟩,
    ⟨⟨false,129445510847⟩,⟨false,129445943802⟩⟩, ⟨⟨false,828063266⟩,⟨false,828161374⟩⟩,
    ⟨⟨true,15620116⟩,⟨true,15619083⟩⟩, ⟨⟨true,779659⟩,⟨true,779591⟩⟩,
    ⟨⟨false,14826⟩,⟨false,14832⟩⟩, ⟨⟨false,822⟩,⟨false,826⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3893462472543⟩,⟨false,3893522650787⟩⟩,
    ⟨⟨false,132058238205⟩,⟨false,132059237559⟩⟩, ⟨⟨false,1180753740⟩,⟨false,1180851639⟩⟩,
    ⟨⟨true,13612408⟩,⟨true,13612266⟩⟩, ⟨⟨true,1048798⟩,⟨true,1048700⟩⟩,
    ⟨⟨false,10886⟩,⟨false,10890⟩⟩, ⟨⟨false,1364⟩,⟨false,1368⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1183504899346⟩,⟨false,1183842969012⟩⟩, [
        ⟨⟨false,1177147253710⟩,⟨false,1177489511107⟩⟩,
        ⟨⟨true,121832149336⟩,⟨true,121719705179⟩⟩,
        ⟨⟨false,12665929516⟩,⟨false,12686208237⟩⟩, ⟨⟨true,1329190486⟩,⟨true,1326110607⟩⟩,
        ⟨⟨false,139666863⟩,⟨false,140098213⟩⟩, ⟨⟨true,14851147⟩,⟨true,14793439⟩⟩,
        ⟨⟨false,1575382⟩,⟨false,1582906⟩⟩, ⟨⟨true,169594⟩,⟨true,168614⟩⟩,
        ⟨⟨false,18122⟩,⟨false,18274⟩⟩, ⟨⟨true,1995⟩,⟨true,1936⟩⟩,
        ⟨⟨false,187⟩,⟨false,238⟩⟩, ⟨⟨true,49⟩,⟨false,1⟩⟩], [
        ⟨⟨false,1183504899346⟩,⟨false,1183842969012⟩⟩,
        ⟨⟨true,122497853151⟩,⟨true,122385363928⟩⟩,
        ⟨⟨false,12736039198⟩,⟨false,12756376532⟩⟩, ⟨⟨true,1336628915⟩,⟨true,1333536806⟩⟩,
        ⟨⟨false,140457725⟩,⟨false,140891049⟩⟩, ⟨⟨true,14936089⟩,⟨true,14878093⟩⟩,
        ⟨⟨false,1584489⟩,⟨false,1592048⟩⟩, ⟨⟨true,170588⟩,⟨true,169597⟩⟩,
        ⟨⟨false,18226⟩,⟨false,18380⟩⟩, ⟨⟨true,2007⟩,⟨true,1949⟩⟩,
        ⟨⟨false,189⟩,⟨false,239⟩⟩, ⟨⟨true,49⟩,⟨false,1⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1994780900257⟩,⟨false,1995299033036⟩⟩, [
        ⟨⟨false,1986135841389⟩,⟨false,1986660527772⟩⟩,
        ⟨⟨true,182271464208⟩,⟨true,182092040722⟩⟩,
        ⟨⟨false,17226908344⟩,⟨false,17256641505⟩⟩, ⟨⟨true,1678878314⟩,⟨true,1674712639⟩⟩,
        ⟨⟨false,166602883⟩,⟨false,167148319⟩⟩, ⟨⟨true,16965007⟩,⟨true,16895841⟩⟩,
        ⟨⟨false,1740989⟩,⟨false,1749658⟩⟩, ⟨⟨true,182875⟩,⟨true,181757⟩⟩,
        ⟨⟨false,19153⟩,⟨false,19362⟩⟩, ⟨⟨true,2104⟩,⟨true,1996⟩⟩,
        ⟨⟨false,173⟩,⟨false,272⟩⟩, ⟨⟨true,81⟩,⟨false,17⟩⟩], [
        ⟨⟨false,1994780900257⟩,⟨false,1995299033036⟩⟩,
        ⟨⟨true,183112006310⟩,⟨true,182932533443⟩⟩,
        ⟨⟨false,17310527532⟩,⟨false,17340334912⟩⟩, ⟨⟨true,1687373702⟩,⟨true,1683193313⟩⟩,
        ⟨⟨false,167476817⟩,⟨false,168024533⟩⟩, ⟨⟨true,17056583⟩,⟨true,16987094⟩⟩,
        ⟨⟨false,1750626⟩,⟨false,1759332⟩⟩, ⟨⟨true,183911⟩,⟨true,182780⟩⟩,
        ⟨⟨false,19262⟩,⟨false,19470⟩⟩, ⟨⟨true,2116⟩,⟨true,2009⟩⟩,
        ⟨⟨false,175⟩,⟨false,273⟩⟩, ⟨⟨true,81⟩,⟨false,17⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2534566933479⟩,⟨false,2535170805946⟩⟩, [
        ⟨⟨false,2525339448783⟩,⟨false,2525950882009⟩⟩,
        ⟨⟨true,206926929618⟩,⟨true,206707659408⟩⟩,
        ⟨⟨false,18388160765⟩,⟨false,18421669348⟩⟩, ⟨⟨true,1735553151⟩,⟨true,1731102871⟩⟩,
        ⟨⟨false,169409913⟩,⟨false,169975049⟩⟩, ⟨⟨true,17109005⟩,⟨true,17038498⟩⟩,
        ⟨⟨false,1748351⟩,⟨false,1757139⟩⟩, ⟨⟨true,183290⟩,⟨true,182122⟩⟩,
        ⟨⟨false,19153⟩,⟨false,19410⟩⟩, ⟨⟨true,2136⟩,⟨true,1980⟩⟩,
        ⟨⟨false,157⟩,⟨false,304⟩⟩, ⟨⟨true,113⟩,⟨false,33⟩⟩], [
        ⟨⟨false,2534566933479⟩,⟨false,2535170805946⟩⟩,
        ⟨⟨true,207795758002⟩,⟨true,207576434137⟩⟩,
        ⟨⟨false,18473187797⟩,⟨false,18506773639⟩⟩, ⟨⟨true,1744120406⟩,⟨true,1739655102⟩⟩,
        ⟨⟨false,170287547⟩,⟨false,170854987⟩⟩, ⟨⟨true,17200778⟩,⟨true,17129946⟩⟩,
        ⟨⟨false,1757996⟩,⟨false,1766823⟩⟩, ⟨⟨true,184326⟩,⟨true,183145⟩⟩,
        ⟨⟨false,19262⟩,⟨false,19518⟩⟩, ⟨⟨true,2148⟩,⟨true,1993⟩⟩,
        ⟨⟨false,159⟩,⟨false,305⟩⟩, ⟨⟨true,113⟩,⟨false,33⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2883168282952⟩,⟨false,2883805732752⟩⟩, [
        ⟨⟨false,2873880845564⟩,⟨false,2874526043934⟩⟩,
        ⟨⟨true,212695238080⟩,⟨true,212452013359⟩⟩,
        ⟨⟨false,18507367772⟩,⟨false,18541863923⟩⟩, ⟨⟨true,1738328145⟩,⟨true,1733842842⟩⟩,
        ⟨⟨false,169476534⟩,⟨false,170042907⟩⟩, ⟨⟨true,17110746⟩,⟨true,17040160⟩⟩,
        ⟨⟨false,1748374⟩,⟨false,1757210⟩⟩, ⟨⟨true,183322⟩,⟨true,182106⟩⟩,
        ⟨⟨false,19137⟩,⟨false,19442⟩⟩, ⟨⟨true,2168⟩,⟨true,1964⟩⟩,
        ⟨⟨false,141⟩,⟨false,336⟩⟩, ⟨⟨true,145⟩,⟨false,49⟩⟩], [
        ⟨⟨false,2883168282952⟩,⟨false,2883805732752⟩⟩,
        ⟨⟨true,213565446799⟩,⟨true,213322165641⟩⟩,
        ⟨⟨false,18592428305⟩,⟨false,18627001958⟩⟩, ⟨⟨true,1746896256⟩,⟨true,1742395920⟩⟩,
        ⟨⟨false,170354190⟩,⟨false,170922867⟩⟩, ⟨⟨true,17202520⟩,⟨true,17131608⟩⟩,
        ⟨⟨false,1758019⟩,⟨false,1766894⟩⟩, ⟨⟨true,184358⟩,⟨true,183129⟩⟩,
        ⟨⟨false,19246⟩,⟨false,19550⟩⟩, ⟨⟨true,2180⟩,⟨true,1977⟩⟩,
        ⟨⟨false,143⟩,⟨false,337⟩⟩, ⟨⟨true,145⟩,⟨false,49⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,3101680925458⟩,⟨false,3102340261096⟩⟩, [
        ⟨⟨false,3092367580770⟩,⟨false,3093034793173⟩⟩,
        ⟨⟨true,209895661922⟩,⟨true,209637712538⟩⟩,
        ⟨⟨false,18558842091⟩,⟨false,18593750159⟩⟩, ⟨⟨true,1737246965⟩,⟨true,1732748520⟩⟩,
        ⟨⟨false,169500925⟩,⟨false,170067756⟩⟩, ⟨⟨true,17110188⟩,⟨true,17039545⟩⟩,
        ⟨⟨false,1748369⟩,⟨false,1757253⟩⟩, ⟨⟨true,183338⟩,⟨true,182074⟩⟩,
        ⟨⟨false,19121⟩,⟨false,19474⟩⟩, ⟨⟨true,2184⟩,⟨true,1932⟩⟩,
        ⟨⟨false,125⟩,⟨false,368⟩⟩, ⟨⟨true,161⟩,⟨false,81⟩⟩], [
        ⟨⟨false,3101680925458⟩,⟨false,3102340261096⟩⟩,
        ⟨⟨true,210765325019⟩,⟨true,210507322556⟩⟩,
        ⟨⟨false,18643914910⟩,⟨false,18678900535⟩⟩, ⟨⟨true,1745814789⟩,⟨true,1741301301⟩⟩,
        ⟨⟨false,170378587⟩,⟨false,170947724⟩⟩, ⟨⟨true,17201961⟩,⟨true,17130993⟩⟩,
        ⟨⟨false,1758014⟩,⟨false,1766937⟩⟩, ⟨⟨true,184374⟩,⟨true,183097⟩⟩,
        ⟨⟨false,19230⟩,⟨false,19582⟩⟩, ⟨⟨true,2196⟩,⟨true,1945⟩⟩,
        ⟨⟨false,127⟩,⟨false,369⟩⟩, ⟨⟨true,161⟩,⟨false,81⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩,
        ⟨⟨true,144⟩,⟨false,96⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,3234622740404⟩,⟨false,3235306260412⟩⟩, [
        ⟨⟨false,3225185005822⟩,⟨false,3225876728015⟩⟩,
        ⟨⟨true,204269218653⟩,⟨true,204001977729⟩⟩,
        ⟨⟨false,18806807142⟩,⟨false,18842425662⟩⟩, ⟨⟨true,1725915604⟩,⟨true,1721368253⟩⟩,
        ⟨⟨false,170035606⟩,⟨false,170605718⟩⟩, ⟨⟨true,17084267⟩,⟨true,17013382⟩⟩,
        ⟨⟨false,1749635⟩,⟨false,1758576⟩⟩, ⟨⟨true,183296⟩,⟨true,181984⟩⟩,
        ⟨⟨false,19105⟩,⟨false,19506⟩⟩, ⟨⟨true,2200⟩,⟨true,1900⟩⟩,
        ⟨⟨false,109⟩,⟨false,400⟩⟩, ⟨⟨true,177⟩,⟨false,113⟩⟩], [
        ⟨⟨false,3234622740404⟩,⟨false,3235306260412⟩⟩,
        ⟨⟨true,205133196361⟩,⟨true,204865910833⟩⟩,
        ⟨⟨false,18892148356⟩,⟨false,18927844284⟩⟩, ⟨⟨true,1734470417⟩,⟨true,1729907988⟩⟩,
        ⟨⟨false,170913914⟩,⟨false,171486334⟩⟩, ⟨⟨true,17176006⟩,⟨true,17104799⟩⟩,
        ⟨⟨false,1759282⟩,⟨false,1768262⟩⟩, ⟨⟨true,184332⟩,⟨true,183007⟩⟩,
        ⟨⟨false,19214⟩,⟨false,19614⟩⟩, ⟨⟨true,2212⟩,⟨true,1913⟩⟩,
        ⟨⟨false,111⟩,⟨false,401⟩⟩, ⟨⟨true,177⟩,⟨false,113⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩,
        ⟨⟨true,160⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,3313128359624⟩,⟨false,3313832686975⟩⟩, [
        ⟨⟨false,3303483668044⟩,⟨false,3304196510630⟩⟩,
        ⟨⟨true,198624558397⟩,⟨true,198351342215⟩⟩,
        ⟨⟨false,19219442457⟩,⟨false,19255841031⟩⟩, ⟨⟨true,1695334253⟩,⟨true,1690706752⟩⟩,
        ⟨⟨false,172331972⟩,⟨false,172910206⟩⟩, ⟨⟨true,16909679⟩,⟨true,16837963⟩⟩,
        ⟨⟨false,1763050⟩,⟨false,1772104⟩⟩, ⟨⟨true,182275⟩,⟨true,180909⟩⟩,
        ⟨⟨false,19164⟩,⟨false,19613⟩⟩, ⟨⟨true,2215⟩,⟨true,1867⟩⟩, ⟨⟨false,93⟩,⟨false,432⟩⟩,
        ⟨⟨true,193⟩,⟨false,145⟩⟩], [
        ⟨⟨false,3313128359624⟩,⟨false,3313832686975⟩⟩,
        ⟨⟨true,199473198887⟩,⟨true,199199947344⟩⟩,
        ⟨⟨false,19305935564⟩,⟨false,19342411557⟩⟩, ⟨⟨true,1703801469⟩,⟨true,1699158822⟩⟩,
        ⟨⟨false,173217021⟩,⟨false,173797573⟩⟩, ⟨⟨true,17000894⟩,⟨true,16928854⟩⟩,
        ⟨⟨false,1772737⟩,⟨false,1781829⟩⟩, ⟨⟨true,183309⟩,⟨true,181929⟩⟩,
        ⟨⟨false,19273⟩,⟨false,19721⟩⟩, ⟨⟨true,2227⟩,⟨true,1880⟩⟩, ⟨⟨false,95⟩,⟨false,433⟩⟩,
        ⟨⟨true,193⟩,⟨false,145⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩, ⟨⟨true,176⟩,⟨false,160⟩⟩,
        ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,3358126434975⟩,⟨false,3358846490852⟩⟩, [
        ⟨⟨false,3348246359975⟩,⟨false,3348975155000⟩⟩,
        ⟨⟨true,194059003093⟩,⟨true,193781905517⟩⟩,
        ⟨⟨false,19688372604⟩,⟨false,19725462797⟩⟩, ⟨⟨true,1646829135⟩,⟨true,1642102529⟩⟩,
        ⟨⟨false,177384264⟩,⟨false,177975526⟩⟩, ⟨⟨true,16379886⟩,⟨true,16306432⟩⟩,
        ⟨⟨false,1818959⟩,⟨false,1828263⟩⟩, ⟨⟨true,176358⟩,⟨true,174916⟩⟩,
        ⟨⟨false,19776⟩,⟨false,20275⟩⟩, ⟨⟨true,2170⟩,⟨true,1772⟩⟩, ⟨⟨false,78⟩,⟨false,465⟩⟩,
        ⟨⟨true,209⟩,⟨false,177⟩⟩], [
        ⟨⟨false,3358126434975⟩,⟨false,3358846490852⟩⟩,
        ⟨⟨true,194883296364⟩,⟨true,194606170301⟩⟩,
        ⟨⟨false,19777401809⟩,⟨false,19814570064⟩⟩, ⟨⟨true,1655030367⟩,⟨true,1650288429⟩⟩,
        ⟨⟨false,178297394⟩,⟨false,178891003⟩⟩, ⟨⟨true,16468121⟩,⟨true,16394334⟩⟩,
        ⟨⟨false,1828965⟩,⟨false,1838308⟩⟩, ⟨⟨true,177355⟩,⟨true,175903⟩⟩,
        ⟨⟨false,19888⟩,⟨false,20386⟩⟩, ⟨⟨true,2180⟩,⟨true,1785⟩⟩, ⟨⟨false,80⟩,⟨false,466⟩⟩,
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
    ⟨true, ⟨⟨false,3188926421077⟩,⟨false,3190294214888⟩⟩, [
        ⟨⟨false,3170925186685⟩,⟨false,3172299241688⟩⟩,
        ⟨⟨true,336551362813⟩,⟨true,336189698633⟩⟩,
        ⟨⟨false,35860450877⟩,⟨false,35923657367⟩⟩, ⟨⟨true,3857167281⟩,⟨true,3847571915⟩⟩,
        ⟨⟨false,415136966⟩,⟨false,416494455⟩⟩, ⟨⟨true,45215509⟩,⟨true,45031242⟩⟩,
        ⟨⟨false,4909432⟩,⟨false,4933804⟩⟩, ⟨⟨true,540976⟩,⟨true,537782⟩⟩,
        ⟨⟨false,59161⟩,⟨false,59600⟩⟩, ⟨⟨true,6609⟩,⟨true,6520⟩⟩,
        ⟨⟨false,701⟩,⟨false,757⟩⟩, ⟨⟨true,106⟩,⟨true,56⟩⟩], [
        ⟨⟨false,3188926421077⟩,⟨false,3190294214888⟩⟩,
        ⟨⟨true,338483568711⟩,⟨true,338121164013⟩⟩,
        ⟨⟨false,36068854470⟩,⟨false,36132302072⟩⟩, ⟨⟨true,3879818811⟩,⟨true,3870178837⟩⟩,
        ⟨⟨false,417601714⟩,⟨false,418966192⟩⟩, ⟨⟨true,45486526⟩,⟨true,45301251⟩⟩,
        ⟨⟨false,4939143⟩,⟨false,4963654⟩⟩, ⟨⟨true,544275⟩,⟨true,541065⟩⟩,
        ⟨⟨false,59522⟩,⟨false,59967⟩⟩, ⟨⟨true,6651⟩,⟨true,6559⟩⟩,
        ⟨⟨false,707⟩,⟨false,761⟩⟩, ⟨⟨true,106⟩,⟨true,56⟩⟩, ⟨⟨true,13⟩,⟨false,37⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,4849608461782⟩,⟨false,4851570524995⟩⟩, [
        ⟨⟨false,4826638039584⟩,⟨false,4828609633094⟩⟩,
        ⟨⟨true,464049535878⟩,⟨true,463528259829⟩⟩,
        ⟨⟨false,45768991981⟩,⟨false,45854252029⟩⟩, ⟨⟨true,4639250821⟩,⟨true,4627100924⟩⟩,
        ⟨⟨false,477094085⟩,⟨false,478724680⟩⟩, ⟨⟨true,50214325⟩,⟨true,50002097⟩⟩,
        ⟨⟨false,5311666⟩,⟨false,5338855⟩⟩, ⟨⟨true,574069⟩,⟨true,570573⟩⟩,
        ⟨⟨false,61838⟩,⟨false,62339⟩⟩, ⟨⟨true,6862⟩,⟨true,6717⟩⟩,
        ⟨⟨false,698⟩,⟨false,802⟩⟩, ⟨⟨true,138⟩,⟨true,40⟩⟩], [
        ⟨⟨false,4849608461782⟩,⟨false,4851570524995⟩⟩,
        ⟨⟨true,466372846581⟩,⟨true,465850673741⟩⟩,
        ⟨⟨false,46008469120⟩,⟨false,46094017813⟩⟩, ⟨⟨true,4664402293⟩,⟨true,4652200973⟩⟩,
        ⟨⟨false,479760588⟩,⟨false,481398982⟩⟩, ⟨⟨true,50501885⟩,⟨true,50288565⟩⟩,
        ⟨⟨false,5342730⟩,⟨false,5370066⟩⟩, ⟨⟨true,577479⟩,⟨true,573964⟩⟩,
        ⟨⟨false,62206⟩,⟨false,62716⟩⟩, ⟨⟨true,6904⟩,⟨true,6758⟩⟩,
        ⟨⟨false,704⟩,⟨false,806⟩⟩, ⟨⟨true,138⟩,⟨true,40⟩⟩, ⟨⟨true,29⟩,⟨false,69⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,5686143103471⟩,⟨false,5688345682440⟩⟩, [
        ⟨⟨false,5662196997072⟩,⟨false,5664410277207⟩⟩,
        ⟨⟨true,503822255097⟩,⟨true,503231619112⟩⟩,
        ⟨⟨false,47714635942⟩,⟨false,47806471656⟩⟩, ⟨⟨true,4737697366⟩,⟨true,4725040215⟩⟩,
        ⟨⟨false,482137944⟩,⟨false,483804621⟩⟩, ⟨⟨true,50481572⟩,⟨true,50266852⟩⟩,
        ⟨⟨false,5325772⟩,⟨false,5353156⟩⟩, ⟨⟨true,574864⟩,⟨true,571316⟩⟩,
        ⟨⟨false,61858⟩,⟨false,62407⟩⟩, ⟨⟨true,6894⟩,⟨true,6701⟩⟩,
        ⟨⟨false,682⟩,⟨false,834⟩⟩, ⟨⟨true,170⟩,⟨true,24⟩⟩], [
        ⟨⟨false,5686143103471⟩,⟨false,5688345682440⟩⟩,
        ⟨⟨true,506194711381⟩,⟨true,505603146752⟩⟩,
        ⟨⟨false,47956642472⟩,⟨false,48048773488⟩⟩, ⟨⟨true,4762982251⟩,⟨true,4750273044⟩⟩,
        ⟨⟨false,484811527⟩,⟨false,486486052⟩⟩, ⟨⟨true,50769518⟩,⟨true,50553703⟩⟩,
        ⟨⟨false,5356855⟩,⟨false,5384390⟩⟩, ⟨⟨true,578276⟩,⟨true,574707⟩⟩,
        ⟨⟨false,62226⟩,⟨false,62784⟩⟩, ⟨⟨true,6936⟩,⟨true,6742⟩⟩,
        ⟨⟨false,688⟩,⟨false,838⟩⟩, ⟨⟨true,170⟩,⟨true,24⟩⟩, ⟨⟨true,45⟩,⟨false,101⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,6093745504544⟩,⟨false,6096036909455⟩⟩, [
        ⟨⟨false,6069719407781⟩,⟨false,6072021687251⟩⟩,
        ⟨⟨true,511127132186⟩,⟨true,510506430152⟩⟩,
        ⟨⟨false,47873765651⟩,⟨false,47966907982⟩⟩, ⟨⟨true,4741566461⟩,⟨true,4728860685⟩⟩,
        ⟨⟨false,482234564⟩,⟨false,483903013⟩⟩, ⟨⟨true,50484180⟩,⟨true,50269363⟩⟩,
        ⟨⟨false,5325819⟩,⟨false,5353253⟩⟩, ⟨⟨true,574896⟩,⟨true,571300⟩⟩,
        ⟨⟨false,61842⟩,⟨false,62439⟩⟩, ⟨⟨true,6926⟩,⟨true,6685⟩⟩,
        ⟨⟨false,666⟩,⟨false,866⟩⟩, ⟨⟨true,202⟩,⟨true,8⟩⟩], [
        ⟨⟨false,6093745504544⟩,⟨false,6096036909455⟩⟩,
        ⟨⟨true,513501513844⟩,⟨true,512879877819⟩⟩,
        ⟨⟨false,48115820744⟩,⟨false,48209258772⟩⟩, ⟨⟨true,4766852634⟩,⟨true,4754094785⟩⟩,
        ⟨⟨false,484908180⟩,⟨false,486584480⟩⟩, ⟨⟨true,50772126⟩,⟨true,50556214⟩⟩,
        ⟨⟨false,5356902⟩,⟨false,5384487⟩⟩, ⟨⟨true,578308⟩,⟨true,574691⟩⟩,
        ⟨⟨false,62210⟩,⟨false,62816⟩⟩, ⟨⟨true,6968⟩,⟨true,6726⟩⟩,
        ⟨⟨false,672⟩,⟨false,870⟩⟩, ⟨⟨true,202⟩,⟨true,8⟩⟩, ⟨⟨true,61⟩,⟨false,133⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,6285846001149⟩,⟨false,6288180481122⟩⟩, [
        ⟨⟨false,6261798867737⟩,⟨false,6264144328534⟩⟩,
        ⟨⟨true,508818991467⟩,⟨true,508185033110⟩⟩,
        ⟨⟨false,47915565549⟩,⟨false,48009032285⟩⟩, ⟨⟨true,4740694204⟩,⟨true,4727978315⟩⟩,
        ⟨⟨false,482254217⟩,⟨false,483923021⟩⟩, ⟨⟨true,50483734⟩,⟨true,50268865⟩⟩,
        ⟨⟨false,5325810⟩,⟨false,5353293⟩⟩, ⟨⟨true,574913⟩,⟨true,571269⟩⟩,
        ⟨⟨false,61826⟩,⟨false,62471⟩⟩, ⟨⟨true,6943⟩,⟨true,6654⟩⟩,
        ⟨⟨false,650⟩,⟨false,898⟩⟩, ⟨⟨true,219⟩,⟨false,23⟩⟩], [
        ⟨⟨false,6285846001149⟩,⟨false,6288180481122⟩⟩,
        ⟨⟨true,511192933147⟩,⟨true,510558043329⟩⟩,
        ⟨⟨false,48157630558⟩,⟨false,48251392995⟩⟩, ⟨⟨true,4765980140⟩,⟨true,4753212180⟩⟩,
        ⟨⟨false,484927838⟩,⟨false,486604493⟩⟩, ⟨⟨true,50771680⟩,⟨true,50555716⟩⟩,
        ⟨⟨false,5356893⟩,⟨false,5384527⟩⟩, ⟨⟨true,578325⟩,⟨true,574660⟩⟩,
        ⟨⟨false,62194⟩,⟨false,62848⟩⟩, ⟨⟨true,6985⟩,⟨true,6695⟩⟩,
        ⟨⟨false,656⟩,⟨false,902⟩⟩, ⟨⟨true,219⟩,⟨false,23⟩⟩, ⟨⟨true,77⟩,⟨false,165⟩⟩,
        ⟨⟨true,145⟩,⟨false,95⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,6373415789899⟩,⟨false,6375779038299⟩⟩, [
        ⟨⟨false,6349287148714⟩,⟨false,6351661590861⟩⟩,
        ⟨⟨true,505124867923⟩,⟨true,504484878866⟩⟩,
        ⟨⟨false,48078044331⟩,⟨false,48171982656⟩⟩, ⟨⟨true,4733268735⟩,⟨true,4720522905⟩⟩,
        ⟨⟨false,482605350⟩,⟨false,484276158⟩⟩, ⟨⟨true,50466643⟩,⟨true,50251614⟩⟩,
        ⟨⟨false,5326640⟩,⟨false,5354180⟩⟩, ⟨⟨true,574894⟩,⟨true,571201⟩⟩,
        ⟨⟨false,61810⟩,⟨false,62503⟩⟩, ⟨⟨true,6959⟩,⟨true,6622⟩⟩,
        ⟨⟨false,634⟩,⟨false,930⟩⟩, ⟨⟨true,235⟩,⟨false,55⟩⟩], [
        ⟨⟨false,6373415789899⟩,⟨false,6375779038299⟩⟩,
        ⟨⟨true,507495084992⟩,⟨true,506854168975⟩⟩,
        ⟨⟨false,48320285556⟩,⟨false,48414519496⟩⟩, ⟨⟨true,4758546086⟩,⟨true,4745748171⟩⟩,
        ⟨⟨false,485279397⟩,⟨false,486958060⟩⟩, ⟨⟨true,50754567⟩,⟨true,50538444⟩⟩,
        ⟨⟨false,5357724⟩,⟨false,5385415⟩⟩, ⟨⟨true,578306⟩,⟨true,574592⟩⟩,
        ⟨⟨false,62178⟩,⟨false,62880⟩⟩, ⟨⟨true,7001⟩,⟨true,6663⟩⟩,
        ⟨⟨false,640⟩,⟨false,934⟩⟩, ⟨⟨true,235⟩,⟨false,55⟩⟩, ⟨⟨true,93⟩,⟨false,197⟩⟩,
        ⟨⟨true,161⟩,⟨false,127⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,6412028913439⟩,⟨false,6414408947947⟩⟩, [
        ⟨⟨false,6387796770592⟩,⟨false,6390188145860⟩⟩,
        ⟨⟨true,502325483697⟩,⟨true,501682632970⟩⟩,
        ⟨⟨false,48284413763⟩,⟨false,48378739573⟩⟩, ⟨⟨true,4717839219⟩,⟨true,4705052768⟩⟩,
        ⟨⟨false,483774917⟩,⟨false,485449638⟩⟩, ⟨⟨true,50376837⟩,⟨true,50161396⟩⟩,
        ⟨⟨false,5333600⟩,⟨false,5361221⟩⟩, ⟨⟨true,574368⟩,⟨true,570622⟩⟩,
        ⟨⟨false,61829⟩,⟨false,62570⟩⟩, ⟨⟨true,6975⟩,⟨true,6590⟩⟩,
        ⟨⟨false,618⟩,⟨false,962⟩⟩, ⟨⟨true,251⟩,⟨false,87⟩⟩], [
        ⟨⟨false,6412028913439⟩,⟨false,6414408947947⟩⟩,
        ⟨⟨true,504687962479⟩,⟨true,504044189020⟩⟩,
        ⟨⟨false,48527241568⟩,⟨false,48621863104⟩⟩, ⟨⟨true,4743071513⟩,⟨true,4730232943⟩⟩,
        ⟨⟨false,486452469⟩,⟨false,488135046⟩⟩, ⟨⟨true,50664486⟩,⟨true,50447949⟩⟩,
        ⟨⟨false,5364709⟩,⟨false,5392482⟩⟩, ⟨⟨true,577778⟩,⟨true,574013⟩⟩,
        ⟨⟨false,62197⟩,⟨false,62947⟩⟩, ⟨⟨true,7017⟩,⟨true,6631⟩⟩,
        ⟨⟨false,624⟩,⟨false,966⟩⟩, ⟨⟨true,251⟩,⟨false,87⟩⟩, ⟨⟨true,109⟩,⟨false,229⟩⟩,
        ⟨⟨true,177⟩,⟨false,159⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,6428498029122⟩,⟨false,6430887003920⟩⟩, [
        ⟨⟨false,6404177334656⟩,⟨false,6406577722101⟩⟩,
        ⟨⟨true,500631535915⟩,⟨true,499987112328⟩⟩,
        ⟨⟨false,48460827360⟩,⟨false,48555408273⟩⟩, ⟨⟨true,4699335829⟩,⟨true,4686511581⟩⟩,
        ⟨⟨false,485729575⟩,⟨false,487409373⟩⟩, ⟨⟨true,50168902⟩,⟨true,49952791⟩⟩,
        ⟨⟨false,5355853⟩,⟨false,5383599⟩⟩, ⟨⟨true,571990⟩,⟨true,568187⟩⟩,
        ⟨⟨false,62065⟩,⟨false,62855⟩⟩, ⟨⟨true,6971⟩,⟨true,6538⟩⟩,
        ⟨⟨false,602⟩,⟨false,994⟩⟩, ⟨⟨true,267⟩,⟨false,119⟩⟩], [
        ⟨⟨false,6428498029122⟩,⟨false,6430887003920⟩⟩,
        ⟨⟨true,502984725956⟩,⟨true,502339382668⟩⟩,
        ⟨⟨false,48704636370⟩,⟨false,48799513382⟩⟩, ⟨⟨true,4724463732⟩,⟨true,4711587270⟩⟩,
        ⟨⟨false,488418307⟩,⟨false,490105980⟩⟩, ⟨⟨true,50455346⟩,⟨true,50238136⟩⟩,
        ⟨⟨false,5387093⟩,⟨false,5414993⟩⟩, ⟨⟨true,575385⟩,⟨true,571563⟩⟩,
        ⟨⟨false,62434⟩,⟨false,63234⟩⟩, ⟨⟨true,7013⟩,⟨true,6579⟩⟩,
        ⟨⟨false,608⟩,⟨false,998⟩⟩, ⟨⟨true,267⟩,⟨false,119⟩⟩, ⟨⟨true,125⟩,⟨false,261⟩⟩,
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
        (hz : (⟨⟨false,697766994550⟩,⟨false,708339221740⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 2 bands d0 d1 θ :=
    enclose (p := 2) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,697766994550⟩,⟨false,708339221740⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA112) (ab := accB112)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z85B0
