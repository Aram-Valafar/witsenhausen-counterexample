import Discharge.CalEarly.P2Z73D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z73B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P2Z73D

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

private def midA : Iv := ⟨⟨false,14840505993269⟩,⟨false,14842585094102⟩⟩
private def halfA : Iv := ⟨⟨false,3800109158670⟩,⟨false,3800157086639⟩⟩
private def midB : Iv := ⟨⟨false,22654774152252⟩,⟨false,22656969290568⟩⟩
private def halfB : Iv := ⟨⟨false,4014159000309⟩,⟨false,4014227109832⟩⟩
private def midDiff : Iv := ⟨⟨true,7814384196467⟩,⟨true,7814268158980⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3892080664933⟩,⟨true,3892018259315⟩⟩,
    ⟨⟨false,129435163089⟩,⟨false,129435592654⟩⟩, ⟨⟨false,825716338⟩,⟨false,825814385⟩⟩,
    ⟨⟨true,15644101⟩,⟨true,15643073⟩⟩, ⟨⟨true,778140⟩,⟨true,778071⟩⟩,
    ⟨⟨false,14866⟩,⟨false,14872⟩⟩, ⟨⟨false,820⟩,⟨false,824⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3892019452160⟩,⟨false,3892079504543⟩⟩,
    ⟨⟨false,132034300806⟩,⟨false,132035296457⟩⟩, ⟨⟨false,1178405086⟩,⟨false,1178502927⟩⟩,
    ⟨⟨true,13615016⟩,⟨true,13614879⟩⟩, ⟨⟨true,1046544⟩,⟨true,1046446⟩⟩,
    ⟨⟨false,10905⟩,⟨false,10909⟩⟩, ⟨⟨false,1359⟩,⟨false,1363⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1176513717447⟩,⟨false,1176848998692⟩⟩, [
        ⟨⟨false,1170195028692⟩,⟨false,1170534322279⟩⟩,
        ⟨⟨true,121098920045⟩,⟨true,120988808102⟩⟩,
        ⟨⟨false,12588640734⟩,⟨false,12608462842⟩⟩, ⟨⟨true,1320900933⟩,⟨true,1317891612⟩⟩,
        ⟨⟨false,138788113⟩,⟨false,139209601⟩⟩, ⟨⟨true,14755402⟩,⟨true,14699001⟩⟩,
        ⟨⟨false,1565182⟩,⟨false,1572536⟩⟩, ⟨⟨true,168472⟩,⟨true,167507⟩⟩,
        ⟨⟨false,18000⟩,⟨false,18150⟩⟩, ⟨⟨true,1982⟩,⟨true,1924⟩⟩,
        ⟨⟨false,186⟩,⟨false,237⟩⟩, ⟨⟨true,49⟩,⟨false,1⟩⟩], [
        ⟨⟨false,1176513717447⟩,⟨false,1176848998692⟩⟩,
        ⟨⟨true,121760488284⟩,⟨true,121650324360⟩⟩,
        ⟨⟨false,12658307541⟩,⟨false,12678187760⟩⟩, ⟨⟨true,1328291587⟩,⟨true,1325270222⟩⟩,
        ⟨⟨false,139573836⟩,⟨false,139997262⟩⟩, ⟨⟨true,14839783⟩,⟨true,14783095⟩⟩,
        ⟨⟨false,1574224⟩,⟨false,1581620⟩⟩, ⟨⟨true,169452⟩,⟨true,168484⟩⟩,
        ⟨⟨false,18108⟩,⟨false,18256⟩⟩, ⟨⟨true,1994⟩,⟨true,1932⟩⟩,
        ⟨⟨false,187⟩,⟨false,238⟩⟩, ⟨⟨true,49⟩,⟨false,1⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1984330496989⟩,⟨false,1984844562242⟩⟩, [
        ⟨⟨false,1975734803638⟩,⟨false,1976255161420⟩⟩,
        ⟨⟨true,181271731907⟩,⟨true,181096050440⟩⟩,
        ⟨⟨false,17129023394⟩,⟨false,17158093821⟩⟩, ⟨⟨true,1668948868⟩,⟨true,1664877206⟩⟩,
        ⟨⟨false,165596077⟩,⟨false,166129235⟩⟩, ⟨⟨true,16858791⟩,⟨true,16791172⟩⟩,
        ⟨⟨false,1729968⟩,⟨false,1738440⟩⟩, ⟨⟨true,181681⟩,⟨true,180582⟩⟩,
        ⟨⟨false,19026⟩,⟨false,19231⟩⟩, ⟨⟨true,2091⟩,⟨true,1984⟩⟩,
        ⟨⟨false,172⟩,⟨false,271⟩⟩, ⟨⟨true,81⟩,⟨false,17⟩⟩], [
        ⟨⟨false,1984330496989⟩,⟨false,1984844562242⟩⟩,
        ⟨⟨true,182107324369⟩,⟨true,181931583982⟩⟩,
        ⟨⟨false,17212135029⟩,⟨false,17241279053⟩⟩, ⟨⟨true,1677391282⟩,⟨true,1673305122⟩⟩,
        ⟨⟨false,166464451⟩,⟨false,166999849⟩⟩, ⟨⟨true,16949771⟩,⟨true,16881832⟩⟩,
        ⟨⟨false,1739532⟩,⟨false,1748055⟩⟩, ⟨⟨true,182707⟩,⟨true,181602⟩⟩,
        ⟨⟨false,19136⟩,⟨false,19341⟩⟩, ⟨⟨true,2103⟩,⟨true,1992⟩⟩,
        ⟨⟨false,173⟩,⟨false,272⟩⟩, ⟨⟨true,81⟩,⟨false,17⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2522713100460⟩,⟨false,2523312362673⟩⟩, [
        ⟨⟨false,2513536734416⟩,⟨false,2514143262505⟩⟩,
        ⟨⟨true,205857859358⟩,⟨true,205643171662⟩⟩,
        ⟨⟨false,18286844298⟩,⟨false,18319612986⟩⟩, ⟨⟨true,1725442465⟩,⟨true,1721091748⟩⟩,
        ⟨⟨false,168393941⟩,⟨false,168946433⟩⟩, ⟨⟨true,17002278⟩,⟨true,16933345⟩⟩,
        ⟨⟨false,1737301⟩,⟨false,1745894⟩⟩, ⟨⟨true,182095⟩,⟨true,180945⟩⟩,
        ⟨⟨false,19026⟩,⟨false,19279⟩⟩, ⟨⟨true,2123⟩,⟨true,1968⟩⟩,
        ⟨⟨false,156⟩,⟨false,303⟩⟩, ⟨⟨true,113⟩,⟨false,33⟩⟩], [
        ⟨⟨false,2522713100460⟩,⟨false,2523312362673⟩⟩,
        ⟨⟨true,206721649146⟩,⟨true,206506897582⟩⟩,
        ⟨⟨false,18371359108⟩,⟨false,18404204422⟩⟩, ⟨⟨true,1733956497⟩,⟨true,1729590976⟩⟩,
        ⟨⟨false,169266007⟩,⟨false,169820758⟩⟩, ⟨⟨true,17093456⟩,⟨true,17024201⟩⟩,
        ⟨⟨false,1746877⟩,⟨false,1755519⟩⟩, ⟨⟨true,183122⟩,⟨true,181965⟩⟩,
        ⟨⟨false,19136⟩,⟨false,19389⟩⟩, ⟨⟨true,2135⟩,⟨true,1976⟩⟩,
        ⟨⟨false,157⟩,⟨false,304⟩⟩, ⟨⟨true,113⟩,⟨false,33⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2870995398878⟩,⟨false,2871628014068⟩⟩, [
        ⟨⟨false,2861759181691⟩,⟨false,2862399242989⟩⟩,
        ⟨⟨true,211618098580⟩,⟨true,211379948127⟩⟩,
        ⟨⟨false,18405864226⟩,⟨false,18439603700⟩⟩, ⟨⟨true,1728212086⟩,⟨true,1723826884⟩⟩,
        ⟨⟨false,168460432⟩,⟨false,169014147⟩⟩, ⟨⟨true,17004016⟩,⟨true,16935002⟩⟩,
        ⟨⟨false,1737324⟩,⟨false,1745965⟩⟩, ⟨⟨true,182127⟩,⟨true,180929⟩⟩,
        ⟨⟨false,19010⟩,⟨false,19311⟩⟩, ⟨⟨true,2155⟩,⟨true,1952⟩⟩,
        ⟨⟨false,140⟩,⟨false,335⟩⟩, ⟨⟨true,145⟩,⟨false,49⟩⟩], [
        ⟨⟨false,2870995398878⟩,⟨false,2871628014068⟩⟩,
        ⟨⟨true,212483266188⟩,⟨true,212245049012⟩⟩,
        ⟨⟨false,18490412468⟩,⟨false,18524228812⟩⟩, ⟨⟨true,1736726969⟩,⟨true,1732326957⟩⟩,
        ⟨⟨false,169332520⟩,⟨false,169888491⟩⟩, ⟨⟨true,17095195⟩,⟨true,17025860⟩⟩,
        ⟨⟨false,1746900⟩,⟨false,1755590⟩⟩, ⟨⟨true,183154⟩,⟨true,181949⟩⟩,
        ⟨⟨false,19120⟩,⟨false,19421⟩⟩, ⟨⟨true,2167⟩,⟨true,1960⟩⟩,
        ⟨⟨false,141⟩,⟨false,336⟩⟩, ⟨⟨true,145⟩,⟨false,49⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,3089680758674⟩,⟨false,3090335152323⟩⟩, [
        ⟨⟨false,3080418601983⟩,⟨false,3081080566360⟩⟩,
        ⟨⟨true,208815052151⟩,⟨true,208562457048⟩⟩,
        ⟨⟨false,18457409922⟩,⟨false,18491554516⟩⟩, ⟨⟨true,1727129308⟩,⟨true,1722731140⟩⟩,
        ⟨⟨false,168484862⟩,⟨false,169039029⟩⟩, ⟨⟨true,17003456⟩,⟨true,16934387⟩⟩,
        ⟨⟨false,1737319⟩,⟨false,1746008⟩⟩, ⟨⟨true,182143⟩,⟨true,180897⟩⟩,
        ⟨⟨false,18994⟩,⟨false,19343⟩⟩, ⟨⟨true,2171⟩,⟨true,1920⟩⟩,
        ⟨⟨false,124⟩,⟨false,367⟩⟩, ⟨⟨true,161⟩,⟨false,81⟩⟩], [
        ⟨⟨false,3089680758674⟩,⟨false,3090335152323⟩⟩,
        ⟨⟨true,209679673395⟩,⟨true,209427014898⟩⟩,
        ⟨⟨false,18541970459⟩,⟨false,18576191991⟩⟩, ⟨⟨true,1735643902⟩,⟨true,1731230919⟩⟩,
        ⟨⟨false,169356956⟩,⟨false,169913380⟩⟩, ⟨⟨true,17094635⟩,⟨true,17025245⟩⟩,
        ⟨⟨false,1746895⟩,⟨false,1755633⟩⟩, ⟨⟨true,183170⟩,⟨true,181917⟩⟩,
        ⟨⟨false,19104⟩,⟨false,19453⟩⟩, ⟨⟨true,2183⟩,⟨true,1928⟩⟩,
        ⟨⟨false,125⟩,⟨false,368⟩⟩, ⟨⟨true,161⟩,⟨false,81⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩,
        ⟨⟨true,144⟩,⟨false,96⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,3222957203264⟩,⟨false,3223635750121⟩⟩, [
        ⟨⟨false,3213570334919⟩,⟨false,3214256771283⟩⟩,
        ⟨⟨true,203174053842⟩,⟨true,202912320184⟩⟩,
        ⟨⟨false,18706031332⟩,⟨false,18740873250⟩⟩, ⟨⟨true,1715767430⟩,⟨true,1711321192⟩⟩,
        ⟨⟨false,169021000⟩,⟨false,169578395⟩⟩, ⟨⟨true,16977464⟩,⟨true,16908156⟩⟩,
        ⟨⟨false,1738591⟩,⟨false,1747335⟩⟩, ⟨⟨true,182101⟩,⟨true,180807⟩⟩,
        ⟨⟨false,18978⟩,⟨false,19375⟩⟩, ⟨⟨true,2187⟩,⟨true,1888⟩⟩,
        ⟨⟨false,108⟩,⟨false,399⟩⟩, ⟨⟨true,177⟩,⟨false,113⟩⟩], [
        ⟨⟨false,3222957203264⟩,⟨false,3223635750121⟩⟩,
        ⟨⟨true,204032974703⟩,⟨true,203771185995⟩⟩,
        ⟨⟨false,18790860980⟩,⟨false,18825779689⟩⟩, ⟨⟨true,1724268976⟩,⟨true,1719807892⟩⟩,
        ⟨⟨false,169893742⟩,⟨false,170453399⟩⟩, ⟨⟨true,17068611⟩,⟨true,16998981⟩⟩,
        ⟨⟨false,1748167⟩,⟨false,1756961⟩⟩, ⟨⟨true,183128⟩,⟨true,181827⟩⟩,
        ⟨⟨false,19088⟩,⟨false,19485⟩⟩, ⟨⟨true,2199⟩,⟨true,1896⟩⟩,
        ⟨⟨false,109⟩,⟨false,400⟩⟩, ⟨⟨true,177⟩,⟨false,113⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩,
        ⟨⟨true,160⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,3301797640254⟩,⟨false,3302497018989⟩⟩, [
        ⟨⟨false,3292202942306⟩,⟨false,3292910517473⟩⟩,
        ⟨⟨true,197505350038⟩,⟨true,197237719480⟩⟩,
        ⟨⟨false,19120421457⟩,⟨false,19156031637⟩⟩, ⟨⟨true,1685056330⟩,⟨true,1680531248⟩⟩,
        ⟨⟨false,171327077⟩,⟨false,171892466⟩⟩, ⟨⟨true,16802143⟩,⟨true,16732015⟩⟩,
        ⟨⟨false,1752061⟩,⟨false,1760917⟩⟩, ⟨⟨true,181075⟩,⟨true,179729⟩⟩,
        ⟨⟨false,19037⟩,⟨false,19482⟩⟩, ⟨⟨true,2202⟩,⟨true,1855⟩⟩, ⟨⟨false,92⟩,⟨false,431⟩⟩,
        ⟨⟨true,193⟩,⟨false,145⟩⟩], [
        ⟨⟨false,3301797640254⟩,⟨false,3302497018989⟩⟩,
        ⟨⟨true,198348869150⟩,⟨true,198081192567⟩⟩,
        ⟨⟨false,19206407829⟩,⟨false,19242094808⟩⟩, ⟨⟨true,1693469910⟩,⟨true,1688929923⟩⟩,
        ⟨⟨false,172206587⟩,⟨false,172774250⟩⟩, ⟨⟨true,16892763⟩,⟨true,16822309⟩⟩,
        ⟨⟨false,1761680⟩,⟨false,1770584⟩⟩, ⟨⟨true,182099⟩,⟨true,180745⟩⟩,
        ⟨⟨false,19147⟩,⟨false,19592⟩⟩, ⟨⟨true,2214⟩,⟨true,1863⟩⟩, ⟨⟨false,93⟩,⟨false,432⟩⟩,
        ⟨⟨true,193⟩,⟨false,145⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩, ⟨⟨true,176⟩,⟨false,160⟩⟩,
        ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,3347067227238⟩,⟨false,3347782386781⟩⟩, [
        ⟨⟨false,3337235751509⟩,⟨false,3337959326783⟩⟩,
        ⟨⟨true,192912437281⟩,⟨true,192640962018⟩⟩,
        ⟨⟨false,19592141603⟩,⟨false,19628435287⟩⟩, ⟨⟨true,1636264726⟩,⟨true,1631641843⟩⟩,
        ⟨⟨false,176408984⟩,⟨false,176987212⟩⟩, ⟨⟨true,16269272⟩,⟨true,16197428⟩⟩,
        ⟨⟨false,1808292⟩,⟨false,1817397⟩⟩, ⟨⟨true,175124⟩,⟨true,173704⟩⟩,
        ⟨⟨false,19651⟩,⟨false,20147⟩⟩, ⟨⟨true,2155⟩,⟨true,1760⟩⟩, ⟨⟨false,77⟩,⟨false,464⟩⟩,
        ⟨⟨true,209⟩,⟨false,177⟩⟩], [
        ⟨⟨false,3347067227238⟩,⟨false,3347782386781⟩⟩,
        ⟨⟨true,193731466008⟩,⟨true,193459951323⟩⟩,
        ⟨⟨false,19680678872⟩,⟨false,19717049999⟩⟩, ⟨⟨true,1644410785⟩,⟨true,1639772811⟩⟩,
        ⟨⟨false,177316733⟩,⟨false,177897275⟩⟩, ⟨⟨true,16356893⟩,⟨true,16284715⟩⟩,
        ⟨⟨false,1818234⟩,⟨false,1827383⟩⟩, ⟨⟨true,176112⟩,⟨true,174684⟩⟩,
        ⟨⟨false,19764⟩,⟨false,20260⟩⟩, ⟨⟨true,2167⟩,⟨true,1768⟩⟩, ⟨⟨false,78⟩,⟨false,465⟩⟩,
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
    ⟨true, ⟨⟨false,3166257057881⟩,⟨false,3167611217527⟩⟩, [
        ⟨⟨false,3148391420363⟩,⟨false,3149751791576⟩⟩,
        ⟨⟨true,334087328731⟩,⟨true,333729180711⟩⟩,
        ⟨⟨false,35590442904⟩,⟨false,35653032824⟩⟩, ⟨⟨true,3827300799⟩,⟨true,3817799880⟩⟩,
        ⟨⟨false,411839077⟩,⟨false,413183058⟩⟩, ⟨⟨true,44846741⟩,⟨true,44664330⟩⟩,
        ⟨⟨false,4868437⟩,⟨false,4892568⟩⟩, ⟨⟨true,536349⟩,⟨true,533182⟩⟩,
        ⟨⟨false,58641⟩,⟨false,59078⟩⟩, ⟨⟨true,6550⟩,⟨true,6461⟩⟩,
        ⟨⟨false,694⟩,⟨false,749⟩⟩, ⟨⟨true,105⟩,⟨true,55⟩⟩], [
        ⟨⟨false,3166257057881⟩,⟨false,3167611217527⟩⟩,
        ⟨⟨true,336004574923⟩,⟨true,335645694397⟩⟩,
        ⟨⟨false,35797190248⟩,⟨false,35860018843⟩⟩, ⟨⟨true,3849767606⟩,⟨true,3840222527⟩⟩,
        ⟨⟨false,414283239⟩,⟨false,415634137⟩⟩, ⟨⟨true,45115434⟩,⟨true,44932029⟩⟩,
        ⟨⟨false,4897888⟩,⟨false,4922157⟩⟩, ⟨⟨true,539619⟩,⟨true,536436⟩⟩,
        ⟨⟨false,59002⟩,⟨false,59439⟩⟩, ⟨⟨true,6592⟩,⟨true,6502⟩⟩,
        ⟨⟨false,699⟩,⟨false,755⟩⟩, ⟨⟨true,106⟩,⟨true,56⟩⟩, ⟨⟨true,13⟩,⟨false,37⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,4818382945152⟩,⟨false,4820326360781⟩⟩, [
        ⟨⟨false,4795576151730⟩,⟨false,4797529026474⟩⟩,
        ⟨⟨true,460897104703⟩,⟨true,460380590782⟩⟩,
        ⟨⟨false,45443122767⟩,⟨false,45527594114⟩⟩, ⟨⟨true,4604784770⟩,⟨true,4592749473⟩⟩,
        ⟨⟨false,473417841⟩,⟨false,475032737⟩⟩, ⟨⟨true,49813848⟩,⟨true,49603697⟩⟩,
        ⟨⟨false,5268033⟩,⟨false,5294958⟩⟩, ⟨⟨true,569220⟩,⟨true,565747⟩⟩,
        ⟨⟨false,61298⟩,⟨false,61799⟩⟩, ⟨⟨true,6799⟩,⟨true,6657⟩⟩,
        ⟨⟨false,690⟩,⟨false,794⟩⟩, ⟨⟨true,137⟩,⟨true,39⟩⟩], [
        ⟨⟨false,4818382945152⟩,⟨false,4820326360781⟩⟩,
        ⟨⟨true,463203156319⟩,⟨true,462685754986⟩⟩,
        ⟨⟨false,45680753787⟩,⟨false,45765510967⟩⟩, ⟨⟨true,4629735666⟩,⟨true,4617649446⟩⟩,
        ⟨⟨false,476062431⟩,⟨false,477685055⟩⟩, ⟨⟨true,50098969⟩,⟨true,49887744⟩⟩,
        ⟨⟨false,5298829⟩,⟨false,5325898⟩⟩, ⟨⟨true,572598⟩,⟨true,569114⟩⟩,
        ⟨⟨false,61668⟩,⟨false,62167⟩⟩, ⟨⟨true,6842⟩,⟨true,6699⟩⟩,
        ⟨⟨false,696⟩,⟨false,800⟩⟩, ⟨⟨true,138⟩,⟨true,40⟩⟩, ⟨⟨true,29⟩,⟨false,69⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,5652270116273⟩,⟨false,5654452345355⟩⟩, [
        ⟨⟨false,5628491320582⟩,⟨false,5630684173634⟩⟩,
        ⟨⟨true,500531513673⟩,⟨true,499946040606⟩⟩,
        ⟨⟨false,47381433324⟩,⟨false,47472442389⟩⟩, ⟨⟨true,4702831625⟩,⟨true,4690292051⟩⟩,
        ⟨⟨false,478439918⟩,⟨false,480090677⟩⟩, ⟨⟨true,50079865⟩,⟨true,49867243⟩⟩,
        ⟨⟨false,5282068⟩,⟨false,5309190⟩⟩, ⟨⟨true,570012⟩,⟨true,566485⟩⟩,
        ⟨⟨false,61318⟩,⟨false,61867⟩⟩, ⟨⟨true,6831⟩,⟨true,6641⟩⟩,
        ⟨⟨false,674⟩,⟨false,826⟩⟩, ⟨⟨true,169⟩,⟨true,23⟩⟩], [
        ⟨⟨false,5652270116273⟩,⟨false,5654452345355⟩⟩,
        ⟨⟨true,502886511531⟩,⟨true,502300119371⟩⟩,
        ⟨⟨false,47621582801⟩,⟨false,47712884316⟩⟩, ⟨⟨true,4727915320⟩,⟨true,4715324197⟩⟩,
        ⟨⟨false,481091552⟩,⟨false,482750092⟩⟩, ⟨⟨true,50365375⟩,⟨true,50151668⟩⟩,
        ⟨⟨false,5312888⟩,⟨false,5340151⟩⟩, ⟨⟨true,573391⟩,⟨true,569852⟩⟩,
        ⟨⟨false,61688⟩,⟨false,62235⟩⟩, ⟨⟨true,6874⟩,⟨true,6683⟩⟩,
        ⟨⟨false,680⟩,⟨false,832⟩⟩, ⟨⟨true,170⟩,⟨true,24⟩⟩, ⟨⟨true,45⟩,⟨false,101⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,6059405222009⟩,⟨false,6061675736605⟩⟩, [
        ⟨⟨false,6035546604151⟩,⟨false,6037827915292⟩⟩,
        ⟨⟨true,507823878709⟩,⟨true,507208447975⟩⟩,
        ⟨⟨false,47540229895⟩,⟨false,47632540832⟩⟩, ⟨⟨true,4706691292⟩,⟨true,4694103274⟩⟩,
        ⟨⟨false,478536272⟩,⟨false,480188801⟩⟩, ⟨⟨true,50082466⟩,⟨true,49869744⟩⟩,
        ⟨⟨false,5282115⟩,⟨false,5309286⟩⟩, ⟨⟨true,570044⟩,⟨true,566469⟩⟩,
        ⟨⟨false,61302⟩,⟨false,61899⟩⟩, ⟨⟨true,6863⟩,⟨true,6625⟩⟩,
        ⟨⟨false,658⟩,⟨false,858⟩⟩, ⟨⟨true,201⟩,⟨true,7⟩⟩], [
        ⟨⟨false,6059405222009⟩,⟨false,6061675736605⟩⟩,
        ⟨⟨true,510180797269⟩,⟨true,509564442098⟩⟩,
        ⟨⟨false,47780427804⟩,⟨false,47873031580⟩⟩, ⟨⟨true,4731776273⟩,⟨true,4719136690⟩⟩,
        ⟨⟨false,481187941⟩,⟨false,482848249⟩⟩, ⟨⟨true,50367978⟩,⟨true,50154172⟩⟩,
        ⟨⟨false,5312935⟩,⟨false,5340247⟩⟩, ⟨⟨true,573423⟩,⟨true,569836⟩⟩,
        ⟨⟨false,61672⟩,⟨false,62267⟩⟩, ⟨⟨true,6906⟩,⟨true,6667⟩⟩,
        ⟨⟨false,664⟩,⟨false,864⟩⟩, ⟨⟨true,202⟩,⟨true,8⟩⟩, ⟨⟨true,61⟩,⟨false,133⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,6251679202381⟩,⟨false,6253992620206⟩⟩, [
        ⟨⟨false,6227799519506⟩,⟨false,6230123839965⟩⟩,
        ⟨⟨true,505512723087⟩,⟨true,504884053000⟩⟩,
        ⟨⟨false,47582086783⟩,⟨false,47674721959⟩⟩, ⟨⟨true,4705817852⟩,⟨true,4693219721⟩⟩,
        ⟨⟨false,478555950⟩,⟨false,480208835⟩⟩, ⟨⟨true,50082020⟩,⟨true,49869245⟩⟩,
        ⟨⟨false,5282107⟩,⟨false,5309326⟩⟩, ⟨⟨true,570061⟩,⟨true,566438⟩⟩,
        ⟨⟨false,61286⟩,⟨false,61931⟩⟩, ⟨⟨true,6880⟩,⟨true,6594⟩⟩,
        ⟨⟨false,642⟩,⟨false,890⟩⟩, ⟨⟨true,218⟩,⟨false,24⟩⟩], [
        ⟨⟨false,6251679202381⟩,⟨false,6253992620206⟩⟩,
        ⟨⟨true,507869201079⟩,⟨true,507239609083⟩⟩,
        ⟨⟨false,47822294616⟩,⟨false,47915222637⟩⟩, ⟨⟨true,4730902597⟩,⟨true,4718252900⟩⟩,
        ⟨⟨false,481207625⟩,⟨false,482868289⟩⟩, ⟨⟨true,50367532⟩,⟨true,50153673⟩⟩,
        ⟨⟨false,5312927⟩,⟨false,5340287⟩⟩, ⟨⟨true,573440⟩,⟨true,569805⟩⟩,
        ⟨⟨false,61656⟩,⟨false,62299⟩⟩, ⟨⟨true,6923⟩,⟨true,6636⟩⟩,
        ⟨⟨false,648⟩,⟨false,896⟩⟩, ⟨⟨true,219⟩,⟨false,23⟩⟩, ⟨⟨true,77⟩,⟨false,165⟩⟩,
        ⟨⟨true,145⟩,⟨false,95⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,6339510301585⟩,⟨false,6341852462055⟩⟩, [
        ⟨⟨false,6315548872735⟩,⟨false,6317902148889⟩⟩,
        ⟨⟨true,501807665638⟩,⟨true,501172957917⟩⟩,
        ⟨⟨false,47745041427⟩,⟨false,47838148526⟩⟩, ⟨⟨true,4698370963⟩,⟨true,4685742862⟩⟩,
        ⟨⟨false,478908074⟩,⟨false,480562967⟩⟩, ⟨⟨true,50064881⟩,⟨true,49851946⟩⟩,
        ⟨⟨false,5282939⟩,⟨false,5310215⟩⟩, ⟨⟨true,570042⟩,⟨true,566370⟩⟩,
        ⟨⟨false,61270⟩,⟨false,61963⟩⟩, ⟨⟨true,6896⟩,⟨true,6562⟩⟩,
        ⟨⟨false,626⟩,⟨false,922⟩⟩, ⟨⟨true,234⟩,⟨false,56⟩⟩], [
        ⟨⟨false,6339510301585⟩,⟨false,6341852462055⟩⟩,
        ⟨⟨true,504160408294⟩,⟨true,503524783164⟩⟩,
        ⟨⟨false,47985425977⟩,⟨false,48078825826⟩⟩, ⟨⟨true,4723447099⟩,⟨true,4710767422⟩⟩,
        ⟨⟨false,481560177⟩,⟨false,483222851⟩⟩, ⟨⟨true,50350371⟩,⟨true,50136355⟩⟩,
        ⟨⟨false,5313761⟩,⟨false,5341176⟩⟩, ⟨⟨true,573421⟩,⟨true,569737⟩⟩,
        ⟨⟨false,61640⟩,⟨false,62331⟩⟩, ⟨⟨true,6939⟩,⟨true,6604⟩⟩,
        ⟨⟨false,632⟩,⟨false,928⟩⟩, ⟨⟨true,235⟩,⟨false,55⟩⟩, ⟨⟨true,93⟩,⟨false,197⟩⟩,
        ⟨⟨true,161⟩,⟨false,127⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,6378320215507⟩,⟨false,6380679191364⟩⟩, [
        ⟨⟨false,6354254779016⟩,⟨false,6356625017996⟩⟩,
        ⟨⟨true,498994299462⟩,⟨true,498356720964⟩⟩,
        ⟨⟨false,47952420433⟩,⟨false,48045916190⟩⟩, ⟨⟨true,4682867572⟩,⟨true,4670198747⟩⟩,
        ⟨⟨false,480083114⟩,⟨false,481741928⟩⟩, ⟨⟨true,49974664⟩,⟨true,49761318⟩⟩,
        ⟨⟨false,5289932⟩,⟨false,5317290⟩⟩, ⟨⟨true,569511⟩,⟨true,565790⟩⟩,
        ⟨⟨false,61289⟩,⟨false,62030⟩⟩, ⟨⟨true,6912⟩,⟨true,6530⟩⟩,
        ⟨⟨false,610⟩,⟨false,954⟩⟩, ⟨⟨true,250⟩,⟨false,88⟩⟩], [
        ⟨⟨false,6378320215507⟩,⟨false,6380679191364⟩⟩,
        ⟨⟨true,501339266819⟩,⟨true,500700775141⟩⟩,
        ⟨⟨false,48193394300⟩,⟨false,48287182930⟩⟩, ⟨⟨true,4707898446⟩,⟨true,4695178009⟩⟩,
        ⟨⟨false,482738738⟩,⟨false,484405335⟩⟩, ⟨⟨true,50259879⟩,⟨true,50045446⟩⟩,
        ⟨⟨false,5320775⟩,⟨false,5348271⟩⟩, ⟨⟨true,572890⟩,⟨true,569154⟩⟩,
        ⟨⟨false,61659⟩,⟨false,62399⟩⟩, ⟨⟨true,6955⟩,⟨true,6572⟩⟩,
        ⟨⟨false,616⟩,⟨false,960⟩⟩, ⟨⟨true,251⟩,⟨false,87⟩⟩, ⟨⟨true,109⟩,⟨false,229⟩⟩,
        ⟨⟨true,177⟩,⟨false,159⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,6394908577234⟩,⟨false,6397276531035⟩⟩, [
        ⟨⟨false,6370753972720⟩,⟨false,6373133261906⟩⟩,
        ⟨⟨true,497288319496⟩,⟨true,496649160921⟩⟩,
        ⟨⟨false,48130062504⟩,⟨false,48223814730⟩⟩, ⟨⟨true,4664237903⟩,⟨true,4651531100⟩⟩,
        ⟨⟨false,482050836⟩,⟨false,483714755⟩⟩, ⟨⟨true,49765370⟩,⟨true,49551347⟩⟩,
        ⟨⟨false,5312326⟩,⟨false,5339812⟩⟩, ⟨⟨true,567118⟩,⟨true,563340⟩⟩,
        ⟨⟨false,61526⟩,⟨false,62317⟩⟩, ⟨⟨true,6908⟩,⟨true,6478⟩⟩,
        ⟨⟨false,594⟩,⟨false,986⟩⟩, ⟨⟨true,266⟩,⟨false,120⟩⟩], [
        ⟨⟨false,6394908577234⟩,⟨false,6397276531035⟩⟩,
        ⟨⟨true,499623934754⟩,⟨true,498983866041⟩⟩,
        ⟨⟨false,48372024129⟩,⟨false,48466069611⟩⟩, ⟨⟨true,4689163706⟩,⟨true,4676405194⟩⟩,
        ⟨⟨false,484717714⟩,⟨false,486389430⟩⟩, ⟨⟨true,50049369⟩,⟨true,49834261⟩⟩,
        ⟨⟨false,5343302⟩,⟨false,5370924⟩⟩, ⟨⟨true,570483⟩,⟨true,566690⟩⟩,
        ⟨⟨false,61898⟩,⟨false,62690⟩⟩, ⟨⟨true,6951⟩,⟨true,6520⟩⟩,
        ⟨⟨false,600⟩,⟨false,992⟩⟩, ⟨⟨true,267⟩,⟨false,119⟩⟩, ⟨⟨true,125⟩,⟨false,261⟩⟩,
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
        (hz : (⟨⟨false,444033541986⟩,⟨false,454605769176⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 2 bands d0 d1 θ :=
    enclose (p := 2) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,444033541986⟩,⟨false,454605769176⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA112) (ab := accB112)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z73B0
