import Discharge.CalEarly.P2Z38D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z38B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P2Z38D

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

private def midA : Iv := ⟨⟨false,14695032516662⟩,⟨false,14697111229433⟩⟩
private def halfA : Iv := ⟨⟨false,3796769311777⟩,⟨false,3796817147534⟩⟩
private def midB : Iv := ⟨⟨false,22501205020225⟩,⟨false,22503399605924⟩⟩
private def halfB : Iv := ⟨⟨false,4009403191780⟩,⟨false,4009471228961⟩⟩
private def midDiff : Iv := ⟨⟨true,7806288376493⟩,⟨true,7806172503560⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3887887270096⟩,⟨true,3887827546654⟩⟩,
    ⟨⟨false,129405443232⟩,⟨false,129405870683⟩⟩, ⟨⟨false,818862758⟩,⟨false,818960767⟩⟩,
    ⟨⟨true,15714781⟩,⟨true,15713756⟩⟩, ⟨⟨true,773704⟩,⟨true,773635⟩⟩,
    ⟨⟨false,14985⟩,⟨false,14991⟩⟩, ⟨⟨false,814⟩,⟨false,817⟩⟩, ⟨⟨true,10⟩,⟨true,8⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3887826544584⟩,⟨false,3887888304645⟩⟩,
    ⟨⟨false,131964984957⟩,⟨false,131965978295⟩⟩, ⟨⟨false,1171562724⟩,⟨false,1171660530⟩⟩,
    ⟨⟨true,13623341⟩,⟨true,13623207⟩⟩, ⟨⟨true,1040021⟩,⟨true,1039922⟩⟩,
    ⟨⟨false,10960⟩,⟨false,10964⟩⟩, ⟨⟨false,1344⟩,⟨false,1348⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1156399624779⟩,⟨false,1156727275129⟩⟩, [
        ⟨⟨false,1150192849170⟩,⟨false,1150524172439⟩⟩,
        ⟨⟨true,118991030892⟩,⟨true,118885951523⟩⟩,
        ⟨⟨false,12366275786⟩,⟨false,12385125657⟩⟩, ⟨⟨true,1297104766⟩,⟨true,1294245382⟩⟩,
        ⟨⟨false,136259993⟩,⟨false,136660480⟩⟩, ⟨⟨true,14480923⟩,⟨true,14427314⟩⟩,
        ⟨⟨false,1535840⟩,⟨false,1542839⟩⟩, ⟨⟨true,165241⟩,⟨true,164322⟩⟩,
        ⟨⟨false,17654⟩,⟨false,17795⟩⟩, ⟨⟨true,1945⟩,⟨true,1886⟩⟩,
        ⟨⟨false,182⟩,⟨false,233⟩⟩, ⟨⟨true,49⟩,⟨false,2⟩⟩], [
        ⟨⟨false,1156399624779⟩,⟨false,1156727275129⟩⟩,
        ⟨⟨true,119640710066⟩,⟨true,119535567291⟩⟩,
        ⟨⟨false,12434670288⟩,⟨false,12453576872⟩⟩, ⟨⟨true,1304358264⟩,⟨true,1301487267⟩⟩,
        ⟨⟨false,137030948⟩,⟨false,137433305⟩⟩, ⟨⟨true,14563691⟩,⟨true,14509810⟩⟩,
        ⟨⟨false,1544715⟩,⟨false,1551745⟩⟩, ⟨⟨true,166204⟩,⟨true,165279⟩⟩,
        ⟨⟨false,17756⟩,⟨false,17903⟩⟩, ⟨⟨true,1956⟩,⟨true,1898⟩⟩,
        ⟨⟨false,184⟩,⟨false,234⟩⟩, ⟨⟨true,49⟩,⟨false,2⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1954232399294⟩,⟨false,1954735337355⟩⟩, [
        ⟨⟨false,1945778590132⟩,⟨false,1946287316153⟩⟩,
        ⟨⟨true,178395610906⟩,⟨true,178227901710⟩⟩,
        ⟨⟨false,16847188451⟩,⟨false,16874859035⟩⟩, ⟨⟨true,1640435853⟩,⟨true,1636562875⟩⟩,
        ⟨⟨false,162698078⟩,⟨false,163205202⟩⟩, ⟨⟨true,16554258⟩,⟨true,16489923⟩⟩,
        ⟨⟨false,1698242⟩,⟨false,1706313⟩⟩, ⟨⟨true,178254⟩,⟨true,177204⟩⟩,
        ⟨⟨false,18663⟩,⟨false,18859⟩⟩, ⟨⟨true,2054⟩,⟨true,1945⟩⟩,
        ⟨⟨false,168⟩,⟨false,267⟩⟩, ⟨⟨true,81⟩,⟨false,18⟩⟩], [
        ⟨⟨false,1954232399294⟩,⟨false,1954735337355⟩⟩,
        ⟨⟨true,179216966599⟩,⟨true,179049182559⟩⟩,
        ⟨⟨false,16928841428⟩,⟨false,16956583929⟩⟩, ⟨⟨true,1648726145⟩,⟨true,1644839172⟩⟩,
        ⟨⟨false,163550490⟩,⟨false,164059772⟩⟩, ⟨⟨true,16643525⟩,⟨true,16578889⟩⟩,
        ⟨⟨false,1707637⟩,⟨false,1715743⟩⟩, ⟨⟨true,179262⟩,⟨true,178203⟩⟩,
        ⟨⟨false,18769⟩,⟨false,18972⟩⟩, ⟨⟨true,2065⟩,⟨true,1958⟩⟩,
        ⟨⟨false,170⟩,⟨false,268⟩⟩, ⟨⟨true,81⟩,⟨false,18⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2488551573759⟩,⟨false,2489138218626⟩⟩, [
        ⟨⟨false,2479522144303⟩,⟨false,2480115486162⟩⟩,
        ⟨⟨true,202781490162⟩,⟨true,202576467318⟩⟩,
        ⟨⟨false,17995053493⟩,⟨false,18026266529⟩⟩, ⟨⟨true,1696408088⟩,⟨true,1692267336⟩⟩,
        ⟨⟨false,165469321⟩,⟨false,165995027⟩⟩, ⟨⟨true,16696284⟩,⟨true,16630687⟩⟩,
        ⟨⟨false,1705500⟩,⟨false,1713687⟩⟩, ⟨⟨true,178664⟩,⟨true,177562⟩⟩,
        ⟨⟨false,18663⟩,⟨false,18907⟩⟩, ⟨⟨true,2086⟩,⟨true,1929⟩⟩,
        ⟨⟨false,152⟩,⟨false,299⟩⟩, ⟨⟨true,113⟩,⟨false,34⟩⟩], [
        ⟨⟨false,2488551573759⟩,⟨false,2489138218626⟩⟩,
        ⟨⟨true,203630785728⟩,⟨true,203425681924⟩⟩,
        ⟨⟨false,18078096157⟩,⟨false,18109384095⟩⟩, ⟨⟨true,1704769274⟩,⟨true,1700614229⟩⟩,
        ⟨⟨false,166325385⟩,⟨false,166853270⟩⟩, ⟨⟨true,16785743⟩,⟨true,16719847⟩⟩,
        ⟨⟨false,1714904⟩,⟨false,1723127⟩⟩, ⟨⟨true,179673⟩,⟨true,178561⟩⟩,
        ⟨⟨false,18769⟩,⟨false,19020⟩⟩, ⟨⟨true,2097⟩,⟨true,1942⟩⟩,
        ⟨⟨false,154⟩,⟨false,300⟩⟩, ⟨⟨true,113⟩,⟨false,34⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2835907380832⟩,⟨false,2836526747997⟩⟩, [
        ⟨⟨false,2826818390669⟩,⟨false,2827444620864⟩⟩,
        ⟨⟨true,208518554840⟩,⟨true,208291023634⟩⟩,
        ⟨⟨false,18113523350⟩,⟨false,18145674139⟩⟩, ⟨⟨true,1699162381⟩,⟨true,1694988225⟩⟩,
        ⟨⟨false,165535434⟩,⟨false,166062324⟩⟩, ⟨⟨true,16698010⟩,⟨true,16632335⟩⟩,
        ⟨⟨false,1705523⟩,⟨false,1713758⟩⟩, ⟨⟨true,178696⟩,⟨true,177546⟩⟩,
        ⟨⟨false,18647⟩,⟨false,18939⟩⟩, ⟨⟨true,2118⟩,⟨true,1913⟩⟩,
        ⟨⟨false,136⟩,⟨false,331⟩⟩, ⟨⟨true,145⟩,⟨false,50⟩⟩], [
        ⟨⟨false,2835907380832⟩,⟨false,2836526747997⟩⟩,
        ⟨⟨true,209369220888⟩,⟨true,209141605755⟩⟩,
        ⟨⟨false,18196599250⟩,⟨false,18228825184⟩⟩, ⟨⟨true,1707524414⟩,⟨true,1703335957⟩⟩,
        ⟨⟨false,166391518⟩,⟨false,166920589⟩⟩, ⟨⟨true,16787470⟩,⟨true,16721496⟩⟩,
        ⟨⟨false,1714927⟩,⟨false,1723198⟩⟩, ⟨⟨true,179705⟩,⟨true,178545⟩⟩,
        ⟨⟨false,18753⟩,⟨false,19052⟩⟩, ⟨⟨true,2129⟩,⟨true,1926⟩⟩,
        ⟨⟨false,138⟩,⟨false,332⟩⟩, ⟨⟨true,145⟩,⟨false,50⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,3055096499709⟩,⟨false,3055737343187⟩⟩, [
        ⟨⟨false,3045981473938⟩,⟨false,3046629298428⟩⟩,
        ⟨⟨true,205705519050⟩,⟨true,205464063156⟩⟩,
        ⟨⟨false,18165273959⟩,⟨false,18197817675⟩⟩, ⟨⟨true,1698075016⟩,⟨true,1693888224⟩⟩,
        ⟨⟨false,165559969⟩,⟨false,166087306⟩⟩, ⟨⟨true,16697449⟩,⟨true,16631718⟩⟩,
        ⟨⟨false,1705518⟩,⟨false,1713801⟩⟩, ⟨⟨true,178712⟩,⟨true,177514⟩⟩,
        ⟨⟨false,18631⟩,⟨false,18971⟩⟩, ⟨⟨true,2134⟩,⟨true,1881⟩⟩,
        ⟨⟨false,120⟩,⟨false,363⟩⟩, ⟨⟨true,161⟩,⟨false,82⟩⟩], [
        ⟨⟨false,3055096499709⟩,⟨false,3055737343187⟩⟩,
        ⟨⟨true,206555636545⟩,⟨true,206314100005⟩⟩,
        ⟨⟨false,18248362213⟩,⟨false,18280981131⟩⟩, ⟨⟨true,1706436758⟩,⟨true,1702235660⟩⟩,
        ⟨⟨false,166416061⟩,⟨false,166945578⟩⟩, ⟨⟨true,16786909⟩,⟨true,16720879⟩⟩,
        ⟨⟨false,1714922⟩,⟨false,1723241⟩⟩, ⟨⟨true,179721⟩,⟨true,178513⟩⟩,
        ⟨⟨false,18737⟩,⟨false,19084⟩⟩, ⟨⟨true,2145⟩,⟨true,1894⟩⟩,
        ⟨⟨false,122⟩,⟨false,364⟩⟩, ⟨⟨true,161⟩,⟨false,82⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩,
        ⟨⟨true,144⟩,⟨false,96⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,3189351827321⟩,⟨false,3190016750859⟩⟩, [
        ⟨⟨false,3180111143857⟩,⟨false,3180783355345⟩⟩,
        ⟨⟨true,200022009763⟩,⟨true,199771682019⟩⟩,
        ⟨⟨false,18415809798⟩,⟨false,18449027724⟩⟩, ⟨⟨true,1686624239⟩,⟨true,1682390809⟩⟩,
        ⟨⟨false,166100343⟩,⟨false,166630835⟩⟩, ⟨⟨true,16671251⟩,⟨true,16605286⟩⟩,
        ⟨⟨false,1706798⟩,⟨false,1715137⟩⟩, ⟨⟨true,178670⟩,⟨true,177424⟩⟩,
        ⟨⟨false,18615⟩,⟨false,19003⟩⟩, ⟨⟨true,2150⟩,⟨true,1849⟩⟩,
        ⟨⟨false,104⟩,⟨false,395⟩⟩, ⟨⟨true,177⟩,⟨false,114⟩⟩], [
        ⟨⟨false,3189351827321⟩,⟨false,3190016750859⟩⟩,
        ⟨⟨true,200866382869⟩,⟨true,200615982599⟩⟩,
        ⟨⟨false,18499169267⟩,⟨false,18532462242⟩⟩, ⟨⟨true,1694972829⟩,⟨true,1690725064⟩⟩,
        ⟨⟨false,166957089⟩,⟨false,167489762⟩⟩, ⟨⟨true,16760676⟩,⟨true,16694414⟩⟩,
        ⟨⟨false,1716203⟩,⟨false,1724578⟩⟩, ⟨⟨true,179679⟩,⟨true,178423⟩⟩,
        ⟨⟨false,18721⟩,⟨false,19116⟩⟩, ⟨⟨true,2161⟩,⟨true,1862⟩⟩,
        ⟨⟨false,106⟩,⟨false,396⟩⟩, ⟨⟨true,177⟩,⟨false,114⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩,
        ⟨⟨true,160⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,3269174945160⟩,⟨false,3269860790230⟩⟩, [
        ⟨⟨false,3259723866050⟩,⟨false,3260417295642⟩⟩,
        ⟨⟨true,194282776222⟩,⟨true,194026673956⟩⟩,
        ⟨⟨false,18835344859⟩,⟨false,18869311848⟩⟩, ⟨⟨true,1655532917⟩,⟨true,1651222799⟩⟩,
        ⟨⟨false,168434865⟩,⟨false,168973146⟩⟩, ⟨⟨true,16493777⟩,⟨true,16427012⟩⟩,
        ⟨⟨false,1720435⟩,⟨false,1728882⟩⟩, ⟨⟨true,177632⟩,⟨true,176331⟩⟩,
        ⟨⟨false,18675⟩,⟨false,19111⟩⟩, ⟨⟨true,2165⟩,⟨true,1816⟩⟩, ⟨⟨false,88⟩,⟨false,427⟩⟩,
        ⟨⟨true,193⟩,⟨false,146⟩⟩], [
        ⟨⟨false,3269174945160⟩,⟨false,3269860790230⟩⟩,
        ⟨⟨true,195111557925⟩,⟨true,194855391783⟩⟩,
        ⟨⟨false,18919875246⟩,⟨false,18953917287⟩⟩, ⟨⟨true,1663792472⟩,⟨true,1659467948⟩⟩,
        ⟨⟨false,169298457⟩,⟨false,169838936⟩⟩, ⟨⟨true,16582669⟩,⟨true,16515601⟩⟩,
        ⟨⟨false,1729882⟩,⟨false,1738365⟩⟩, ⟨⟨true,178638⟩,⟨true,177326⟩⟩,
        ⟨⟨false,18781⟩,⟨false,19224⟩⟩, ⟨⟨true,2176⟩,⟨true,1829⟩⟩, ⟨⟨false,90⟩,⟨false,428⟩⟩,
        ⟨⟨true,193⟩,⟨false,146⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩, ⟨⟨true,176⟩,⟨false,160⟩⟩,
        ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,3315244118196⟩,⟨false,3315945912347⟩⟩, [
        ⟨⟨false,3305552151294⟩,⟨false,3306261741780⟩⟩,
        ⟨⟨true,189609321985⟩,⟨true,189349420499⟩⟩,
        ⟨⟨false,19315276404⟩,⟨false,19349915552⟩⟩, ⟨⟨true,1605898395⟩,⟨true,1601492393⟩⟩,
        ⟨⟨false,173603872⟩,⟨false,174154724⟩⟩, ⟨⟨true,15951846⟩,⟨true,15883400⟩⟩,
        ⟨⟨false,1777617⟩,⟨false,1786303⟩⟩, ⟨⟨true,171581⟩,⟨true,170207⟩⟩,
        ⟨⟨false,19298⟩,⟨false,19787⟩⟩, ⟨⟨true,2118⟩,⟨true,1721⟩⟩, ⟨⟨false,73⟩,⟨false,460⟩⟩,
        ⟨⟨true,209⟩,⟨false,178⟩⟩], [
        ⟨⟨false,3315244118196⟩,⟨false,3315945912347⟩⟩,
        ⟨⟨true,190413191512⟩,⟨true,190153232112⟩⟩,
        ⟨⟨false,19402401289⟩,⟨false,19437116133⟩⟩, ⟨⟨true,1613885893⟩,⟨true,1609465308⟩⟩,
        ⟨⟨false,174496184⟩,⟨false,175049266⟩⟩, ⟨⟨true,16037690⟩,⟨true,15968933⟩⟩,
        ⟨⟨false,1787389⟩,⟨false,1796114⟩⟩, ⟨⟨true,172551⟩,⟨true,171164⟩⟩,
        ⟨⟨false,19409⟩,⟨false,19905⟩⟩, ⟨⟨true,2129⟩,⟨true,1734⟩⟩, ⟨⟨false,75⟩,⟨false,461⟩⟩,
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
    ⟨true, ⟨⟨false,3101219131536⟩,⟨false,3102535666510⟩⟩, [
        ⟨⟨false,3083741805732⟩,⟨false,3085065021416⟩⟩,
        ⟨⟨true,327024849528⟩,⟨true,326670702909⟩⟩,
        ⟨⟨false,34815971358⟩,⟨false,34878059704⟩⟩, ⟨⟨true,3741847723⟩,⟨true,3732416182⟩⟩,
        ⟨⟨false,402382504⟩,⟨false,403716483⟩⟩, ⟨⟨true,43793354⟩,⟨true,43612400⟩⟩,
        ⟨⟨false,4750935⟩,⟨false,4774860⟩⟩, ⟨⟨true,523139⟩,⟨true,520007⟩⟩,
        ⟨⟨false,57159⟩,⟨false,57588⟩⟩, ⟨⟨true,6383⟩,⟨true,6294⟩⟩,
        ⟨⟨false,676⟩,⟨false,729⟩⟩, ⟨⟨true,102⟩,⟨true,54⟩⟩], [
        ⟨⟨false,3101219131536⟩,⟨false,3102535666510⟩⟩,
        ⟨⟨true,328899227187⟩,⟨true,328544402997⟩⟩,
        ⟨⟨false,35017976598⟩,⟨false,35080296782⟩⟩, ⟨⟨true,3763786109⟩,⟨true,3754311292⟩⟩,
        ⟨⟨false,404767736⟩,⟨false,406108514⟩⟩, ⟨⟨true,44055426⟩,⟨true,43873486⟩⟩,
        ⟨⟨false,4779647⟩,⟨false,4803701⟩⟩, ⟨⟨true,526326⟩,⟨true,523180⟩⟩,
        ⟨⟨false,57510⟩,⟨false,57943⟩⟩, ⟨⟨true,6423⟩,⟨true,6333⟩⟩,
        ⟨⟨false,678⟩,⟨false,735⟩⟩, ⟨⟨true,103⟩,⟨true,54⟩⟩, ⟨⟨true,13⟩,⟨false,37⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,4728704275727⟩,⟨false,4730596196765⟩⟩, [
        ⟨⟨false,4706366307036⟩,⟨false,4708268328696⟩⟩,
        ⟨⟨true,451854924279⟩,⟨true,451342859694⟩⟩,
        ⟨⟨false,44507734313⟩,⟨false,44591686822⟩⟩, ⟨⟨true,4506137040⟩,⟨true,4494173468⟩⟩,
        ⟨⟨false,462871298⟩,⟨false,464475740⟩⟩, ⟨⟨true,48669683⟩,⟨true,48461067⟩⟩,
        ⟨⟨false,5142936⟩,⟨false,5169641⟩⟩, ⟨⟨true,555367⟩,⟨true,551934⟩⟩,
        ⟨⟨false,59759⟩,⟨false,60254⟩⟩, ⟨⟨true,6625⟩,⟨true,6485⟩⟩,
        ⟨⟨false,672⟩,⟨false,774⟩⟩, ⟨⟨true,134⟩,⟨true,38⟩⟩], [
        ⟨⟨false,4728704275727⟩,⟨false,4730596196765⟩⟩,
        ⟨⟨true,454111492788⟩,⟨true,453598608664⟩⟩,
        ⟨⟨false,44740077719⟩,⟨false,44824308143⟩⟩, ⟨⟨true,4530514013⟩,⟨true,4518500509⟩⟩,
        ⟨⟨false,465453161⟩,⟨false,467065190⟩⟩, ⟨⟨true,48947862⟩,⟨true,48738177⟩⟩,
        ⟨⟨false,5172963⟩,⟨false,5199805⟩⟩, ⟨⟨true,558662⟩,⟨true,555215⟩⟩,
        ⟨⟨false,60119⟩,⟨false,60619⟩⟩, ⟨⟨true,6666⟩,⟨true,6524⟩⟩,
        ⟨⟨false,674⟩,⟨false,780⟩⟩, ⟨⟨true,135⟩,⟨true,38⟩⟩, ⟨⟨true,29⟩,⟨false,69⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,5554937974043⟩,⟨false,5557063967446⟩⟩, [
        ⟨⟨false,5531638594025⟩,⟨false,5533775909403⟩⟩,
        ⟨⟨true,491090598085⟩,⟨true,490509158402⟩⟩,
        ⟨⟨false,46424802539⟩,⟨false,46515332198⟩⟩, ⟨⟨true,4603036449⟩,⟨true,4590566244⟩⟩,
        ⟨⟨false,467830212⟩,⟨false,469470629⟩⟩, ⟨⟨true,48932197⟩,⟨true,48721098⟩⟩,
        ⟨⟨false,5156776⟩,⟨false,5183674⟩⟩, ⟨⟨true,556149⟩,⟨true,552662⟩⟩,
        ⟨⟨false,59779⟩,⟨false,60322⟩⟩, ⟨⟨true,6657⟩,⟨true,6469⟩⟩,
        ⟨⟨false,656⟩,⟨false,806⟩⟩, ⟨⟨true,166⟩,⟨true,22⟩⟩], [
        ⟨⟨false,5554937974043⟩,⟨false,5557063967446⟩⟩,
        ⟨⟨true,493395536922⟩,⟨true,492813248347⟩⟩,
        ⟨⟨false,46659632876⟩,⟨false,46750446963⟩⟩, ⟨⟨true,4627544460⟩,⟨true,4615023704⟩⟩,
        ⟨⟨false,470419026⟩,⟨false,472067079⟩⟩, ⟨⟨true,49210751⟩,⟨true,48998585⟩⟩,
        ⟨⟨false,5186822⟩,⟨false,5213859⟩⟩, ⟨⟨true,559446⟩,⟨true,555943⟩⟩,
        ⟨⟨false,60139⟩,⟨false,60687⟩⟩, ⟨⟨true,6698⟩,⟨true,6508⟩⟩,
        ⟨⟨false,658⟩,⟨false,812⟩⟩, ⟨⟨true,167⟩,⟨true,22⟩⟩, ⟨⟨true,45⟩,⟨false,101⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,5960717359727⟩,⟨false,5962930106224⟩⟩, [
        ⟨⟨false,5937338637721⟩,⟨false,5939562890107⟩⟩,
        ⟨⟨true,498347082764⟩,⟨true,497735232502⟩⟩,
        ⟨⟨false,46582620770⟩,⟨false,46674465962⟩⟩, ⟨⟨true,4606869281⟩,⟨true,4594350272⟩⟩,
        ⟨⟨false,467925795⟩,⟨false,469567987⟩⟩, ⟨⟨true,48934776⟩,⟨true,48723578⟩⟩,
        ⟨⟨false,5156823⟩,⟨false,5183769⟩⟩, ⟨⟨true,556181⟩,⟨true,552646⟩⟩,
        ⟨⟨false,59763⟩,⟨false,60354⟩⟩, ⟨⟨true,6689⟩,⟨true,6453⟩⟩,
        ⟨⟨false,640⟩,⟨false,838⟩⟩, ⟨⟨true,198⟩,⟨true,6⟩⟩], [
        ⟨⟨false,5960717359727⟩,⟨false,5962930106224⟩⟩,
        ⟨⟨true,500653928695⟩,⟨true,500041224385⟩⟩,
        ⟨⟨false,46817499157⟩,⟨false,46909629165⟩⟩, ⟨⟨true,4631378568⟩,⟨true,4618808987⟩⟩,
        ⟨⟨false,470514644⟩,⟨false,472164471⟩⟩, ⟨⟨true,49213331⟩,⟨true,49001066⟩⟩,
        ⟨⟨false,5186869⟩,⟨false,5213954⟩⟩, ⟨⟨true,559478⟩,⟨true,555927⟩⟩,
        ⟨⟨false,60123⟩,⟨false,60719⟩⟩, ⟨⟨true,6730⟩,⟨true,6492⟩⟩,
        ⟨⟨false,642⟩,⟨false,844⟩⟩, ⟨⟨true,199⟩,⟨true,6⟩⟩, ⟨⟨true,61⟩,⟨false,133⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,6153497320873⟩,⟨false,6155752482045⟩⟩, [
        ⟨⟨false,6130097448776⟩,⟨false,6132364225766⟩⟩,
        ⟨⟨true,496027306153⟩,⟨true,495401902018⟩⟩,
        ⟨⟨false,46624639789⟩,⟨false,46716817532⟩⟩, ⟨⟨true,4605992496⟩,⟨true,4593463135⟩⟩,
        ⟨⟨false,467945541⟩,⟨false,469588102⟩⟩, ⟨⟨true,48934328⟩,⟨true,48723078⟩⟩,
        ⟨⟨false,5156815⟩,⟨false,5183809⟩⟩, ⟨⟨true,556198⟩,⟨true,552615⟩⟩,
        ⟨⟨false,59747⟩,⟨false,60386⟩⟩, ⟨⟨true,6706⟩,⟨true,6422⟩⟩,
        ⟨⟨false,624⟩,⟨false,870⟩⟩, ⟨⟨true,215⟩,⟨false,25⟩⟩], [
        ⟨⟨false,6153497320873⟩,⟨false,6155752482045⟩⟩,
        ⟨⟨true,498333709762⟩,⟨true,497707454153⟩⟩,
        ⟨⟨false,46859528136⟩,⟨false,46951990706⟩⟩, ⟨⟨true,4630501546⟩,⟨true,4617921614⟩⟩,
        ⟨⟨false,470534397⟩,⟨false,472184593⟩⟩, ⟨⟨true,49212883⟩,⟨true,49000566⟩⟩,
        ⟨⟨false,5186861⟩,⟨false,5213994⟩⟩, ⟨⟨true,559495⟩,⟨true,555896⟩⟩,
        ⟨⟨false,60107⟩,⟨false,60751⟩⟩, ⟨⟨true,6747⟩,⟨true,6461⟩⟩,
        ⟨⟨false,626⟩,⟨false,876⟩⟩, ⟨⟨true,216⟩,⟨false,25⟩⟩, ⟨⟨true,77⟩,⟨false,165⟩⟩,
        ⟨⟨true,145⟩,⟨false,95⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,6242093257995⟩,⟨false,6244377101317⟩⟩, [
        ⟨⟨false,6218610938848⟩,⟨false,6220906618471⟩⟩,
        ⟨⟨true,492290321568⟩,⟨true,491658691476⟩⟩,
        ⟨⟨false,46788980855⟩,⟨false,46881645666⟩⟩, ⟨⟨true,4598483336⟩,⟨true,4585922988⟩⟩,
        ⟨⟨false,468300542⟩,⟨false,469945177⟩⟩, ⟨⟨true,48917055⟩,⟨true,48705642⟩⟩,
        ⟨⟨false,5157656⟩,⟨false,5184702⟩⟩, ⟨⟨true,556178⟩,⟨true,552545⟩⟩,
        ⟨⟨false,59731⟩,⟨false,60418⟩⟩, ⟨⟨true,6722⟩,⟨true,6390⟩⟩,
        ⟨⟨false,608⟩,⟨false,902⟩⟩, ⟨⟨true,231⟩,⟨false,57⟩⟩], [
        ⟨⟨false,6242093257995⟩,⟨false,6244377101317⟩⟩,
        ⟨⟨true,494592958346⟩,⟨true,493960481462⟩⟩,
        ⟨⟨false,47024047375⟩,⟨false,47116996917⟩⟩, ⟨⟨true,4622983707⟩,⟨true,4610372779⟩⟩,
        ⟨⟨false,470889829⟩,⟨false,472542101⟩⟩, ⟨⟨true,49195587⟩,⟨true,48983106⟩⟩,
        ⟨⟨false,5187704⟩,⟨false,5214891⟩⟩, ⟨⟨true,559475⟩,⟨true,555826⟩⟩,
        ⟨⟨false,60091⟩,⟨false,60783⟩⟩, ⟨⟨true,6763⟩,⟨true,6429⟩⟩,
        ⟨⟨false,610⟩,⟨false,908⟩⟩, ⟨⟨true,232⟩,⟨false,57⟩⟩, ⟨⟨true,93⟩,⟨false,197⟩⟩,
        ⟨⟨true,161⟩,⟨false,127⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,6281481481362⟩,⟨false,6283782236932⟩⟩, [
        ⟨⟨false,6257893665051⟩,⟨false,6260206410958⟩⟩,
        ⟨⟨true,489435905152⟩,⟨true,488801302101⟩⟩,
        ⟨⟨false,46999321115⟩,⟨false,47092388914⟩⟩, ⟨⟨true,4582763474⟩,⟨true,4570160885⟩⟩,
        ⟨⟨false,469491606⟩,⟨false,471140310⟩⟩, ⟨⟨true,48825640⟩,⟨true,48613798⟩⟩,
        ⟨⟨false,5164742⟩,⟨false,5191869⟩⟩, ⟨⟨true,555641⟩,⟨true,551958⟩⟩,
        ⟨⟨false,59751⟩,⟨false,60486⟩⟩, ⟨⟨true,6738⟩,⟨true,6358⟩⟩,
        ⟨⟨false,592⟩,⟨false,934⟩⟩, ⟨⟨true,247⟩,⟨false,89⟩⟩], [
        ⟨⟨false,6281481481362⟩,⟨false,6283782236932⟩⟩,
        ⟨⟨true,491730657743⟩,⟨true,491095212374⟩⟩,
        ⟨⟨false,47234985015⟩,⟨false,47328337659⟩⟩, ⟨⟨true,4607217983⟩,⟨true,4594564769⟩⟩,
        ⟨⟨false,472084460⟩,⟨false,473740803⟩⟩, ⟨⟨true,49103892⟩,⟨true,48890981⟩⟩,
        ⟨⟨false,5194810⟩,⟨false,5222079⟩⟩, ⟨⟨true,558936⟩,⟨true,555239⟩⟩,
        ⟨⟨false,60111⟩,⟨false,60851⟩⟩, ⟨⟨true,6779⟩,⟨true,6397⟩⟩,
        ⟨⟨false,594⟩,⟨false,940⟩⟩, ⟨⟨true,248⟩,⟨false,89⟩⟩, ⟨⟨true,109⟩,⟨false,229⟩⟩,
        ⟨⟨true,177⟩,⟨false,159⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,6298421720744⟩,⟨false,6300731571791⟩⟩, [
        ⟨⟨false,6274742916419⟩,⟨false,6277064834427⟩⟩,
        ⟨⟨true,487694441667⟩,⟨true,487058204396⟩⟩,
        ⟨⟨false,47180583773⟩,⟨false,47273918786⟩⟩, ⟨⟨true,4563761879⟩,⟨true,4551119714⟩⟩,
        ⟨⟨false,471497789⟩,⟨false,473151811⟩⟩, ⟨⟨true,48612341⟩,⟨true,48399800⟩⟩,
        ⟨⟨false,5187555⟩,⟨false,5214811⟩⟩, ⟨⟨true,553202⟩,⟨true,549464⟩⟩,
        ⟨⟨false,59998⟩,⟨false,60781⟩⟩, ⟨⟨true,6734⟩,⟨true,6306⟩⟩,
        ⟨⟨false,576⟩,⟨false,966⟩⟩, ⟨⟨true,263⟩,⟨false,121⟩⟩], [
        ⟨⟨false,6298421720744⟩,⟨false,6300731571791⟩⟩,
        ⟨⟨true,489979655188⟩,⟨true,489342578848⟩⟩,
        ⟨⟨false,47417254771⟩,⟨false,47510875006⟩⟩, ⟨⟨true,4588109300⟩,⟨true,4575416422⟩⟩,
        ⟨⟨false,474102109⟩,⟨false,475763782⟩⟩, ⟨⟨true,48889359⟩,⟨true,48675745⟩⟩,
        ⟨⟨false,5217759⟩,⟨false,5245158⟩⟩, ⟨⟨true,556485⟩,⟨true,552728⟩⟩,
        ⟨⟨false,60358⟩,⟨false,61146⟩⟩, ⟨⟨true,6775⟩,⟨true,6345⟩⟩,
        ⟨⟨false,578⟩,⟨false,972⟩⟩, ⟨⟨true,264⟩,⟨false,121⟩⟩, ⟨⟨true,125⟩,⟨false,261⟩⟩,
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
        (hz : (⟨⟨true,296022361324⟩,⟨true,285450134134⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 2 bands d0 d1 θ :=
    enclose (p := 2) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,296022361324⟩,⟨true,285450134134⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA112) (ab := accB112)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z38B0
