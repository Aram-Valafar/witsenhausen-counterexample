import Discharge.CalEarly.P2Z75D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z75B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P2Z75D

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

private def midA : Iv := ⟨⟨false,14850901753168⟩,⟨false,14852980983363⟩⟩
private def halfA : Iv := ⟨⟨false,3800348857639⟩,⟨false,3800396816353⟩⟩
private def midB : Iv := ⟨⟨false,22665750202560⟩,⟨false,22667945525106⟩⟩
private def halfB : Iv := ⟨⟨false,4014499591748⟩,⟨false,4014567725395⟩⟩
private def midDiff : Iv := ⟨⟨true,7814964541745⟩,⟨true,7814848449389⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3892381196409⟩,⟨true,3892318524494⟩⟩,
    ⟨⟨false,129437312141⟩,⟨false,129437742413⟩⟩, ⟨⟨false,826205400⟩,⟨false,826303460⟩⟩,
    ⟨⟨true,15639093⟩,⟨true,15638063⟩⟩, ⟨⟨true,778456⟩,⟨true,778387⟩⟩,
    ⟨⟨false,14858⟩,⟨false,14864⟩⟩, ⟨⟨false,821⟩,⟨false,824⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3892319821201⟩,⟨false,3892379932155⟩⟩,
    ⟨⟨false,132039280477⟩,⟨false,132040276900⟩⟩, ⟨⟨false,1178894272⟩,⟨false,1178992127⟩⟩,
    ⟨⟨true,13614464⟩,⟨true,13614325⟩⟩, ⟨⟨true,1047013⟩,⟨true,1046913⟩⟩,
    ⟨⟨false,10901⟩,⟨false,10905⟩⟩, ⟨⟨false,1360⟩,⟨false,1364⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1177966180164⟩,⟨false,1178302040179⟩⟩, [
        ⟨⟨false,1171632774709⟩,⟨false,1171972681192⟩⟩,
        ⟨⟨true,121314586531⟩,⟨true,121204007385⟩⟩,
        ⟨⟨false,12617871999⟩,⟨false,12637793648⟩⟩, ⟨⟨true,1324685587⟩,⟨true,1321659498⟩⟩,
        ⟨⟨false,139258609⟩,⟨false,139682642⟩⟩, ⟨⟨true,14813315⟩,⟨true,14756556⟩⟩,
        ⟨⟨false,1572123⟩,⟨false,1579531⟩⟩, ⟨⟨true,169303⟩,⟨true,168336⟩⟩,
        ⟨⟨false,18099⟩,⟨false,18250⟩⟩, ⟨⟨true,1993⟩,⟨true,1934⟩⟩,
        ⟨⟨false,187⟩,⟨false,238⟩⟩, ⟨⟨true,49⟩,⟨false,1⟩⟩], [
        ⟨⟨false,1177966180164⟩,⟨false,1178302040179⟩⟩,
        ⟨⟨true,121978049561⟩,⟨true,121867419583⟩⟩,
        ⟨⟨false,12687775464⟩,⟨false,12707755420⟩⟩, ⟨⟨true,1332105242⟩,⟨true,1329067050⟩⟩,
        ⟨⟨false,140047822⟩,⟨false,140473804⟩⟩, ⟨⟨true,14898121⟩,⟨true,14841068⟩⟩,
        ⟨⟨false,1581218⟩,⟨false,1588666⟩⟩, ⟨⟨true,170294⟩,⟨true,169318⟩⟩,
        ⟨⟨false,18205⟩,⟨false,18357⟩⟩, ⟨⟨true,2005⟩,⟨true,1947⟩⟩,
        ⟨⟨false,188⟩,⟨false,239⟩⟩, ⟨⟨true,49⟩,⟨true,0⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1986502097656⟩,⟨false,1987017007250⟩⟩, [
        ⟨⟨false,1977886233238⟩,⟨false,1978407486954⟩⟩,
        ⟨⟨true,181586610058⟩,⟨true,181410182716⟩⟩,
        ⟨⟨false,17169096939⟩,⟨false,17198313317⟩⟩, ⟨⟨true,1673819876⟩,⟨true,1669725459⟩⟩,
        ⟨⟨false,166169096⟩,⟨false,166705501⟩⟩, ⟨⟨true,16926244⟩,⟨true,16858191⟩⟩,
        ⟨⟨false,1737765⟩,⟨false,1746304⟩⟩, ⟨⟨true,182593⟩,⟨true,181488⟩⟩,
        ⟨⟨false,19131⟩,⟨false,19338⟩⟩, ⟨⟨true,2102⟩,⟨true,1994⟩⟩,
        ⟨⟨false,173⟩,⟨false,272⟩⟩, ⟨⟨true,81⟩,⟨false,17⟩⟩], [
        ⟨⟨false,1986502097656⟩,⟨false,1987017007250⟩⟩,
        ⟨⟨true,182424639945⟩,⟨true,182248155304⟩⟩,
        ⟨⟨false,17252496750⟩,⟨false,17281786979⟩⟩, ⟨⟨true,1682296058⟩,⟨true,1678187069⟩⟩,
        ⟨⟨false,167041399⟩,⟨false,167580051⟩⟩, ⟨⟨true,17017686⟩,⟨true,16949308⟩⟩,
        ⟨⟨false,1747392⟩,⟨false,1755972⟩⟩, ⟨⟨true,183627⟩,⟨true,182513⟩⟩,
        ⟨⟨false,19242⟩,⟨false,19449⟩⟩, ⟨⟨true,2114⟩,⟨true,2007⟩⟩,
        ⟨⟨false,174⟩,⟨false,273⟩⟩, ⟨⟨true,81⟩,⟨false,16⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2525176647814⟩,⟨false,2525776867104⟩⟩, [
        ⟨⟨false,2515978401587⟩,⟨false,2516585945917⟩⟩,
        ⟨⟨true,206216501482⟩,⟨true,206000904379⟩⟩,
        ⟨⟨false,18330315480⟩,⟨false,18363248989⟩⟩, ⟨⟨true,1730541737⟩,⟨true,1726166612⟩⟩,
        ⟨⟨false,168981183⟩,⟨false,169537045⟩⟩, ⟨⟨true,17070612⟩,⟨true,17001233⟩⟩,
        ⟨⟨false,1745153⟩,⟨false,1753810⟩⟩, ⟨⟨true,183010⟩,⟨true,181854⟩⟩,
        ⟨⟨false,19131⟩,⟨false,19386⟩⟩, ⟨⟨true,2134⟩,⟨true,1978⟩⟩,
        ⟨⟨false,157⟩,⟨false,304⟩⟩, ⟨⟨true,113⟩,⟨false,33⟩⟩], [
        ⟨⟨false,2525176647814⟩,⟨false,2525776867104⟩⟩,
        ⟨⟨true,207082842458⟩,⟨true,206867183233⟩⟩,
        ⟨⟨false,18415125612⟩,⟨false,18448136004⟩⟩, ⟨⟨true,1739089973⟩,⟨true,1734699965⟩⟩,
        ⟨⟨false,169857203⟩,⟨false,170415335⟩⟩, ⟨⟨true,17162251⟩,⟨true,17092543⟩⟩,
        ⟨⟨false,1754790⟩,⟨false,1763489⟩⟩, ⟨⟨true,184045⟩,⟨true,182880⟩⟩,
        ⟨⟨false,19242⟩,⟨false,19497⟩⟩, ⟨⟨true,2146⟩,⟨true,1991⟩⟩,
        ⟨⟨false,158⟩,⟨false,305⟩⟩, ⟨⟨true,113⟩,⟨false,32⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2873525356051⟩,⟨false,2874158974948⟩⟩, [
        ⟨⟨false,2864266922399⟩,⟨false,2864908048865⟩⟩,
        ⟨⟨true,211997445463⟩,⟨true,211758291668⟩⟩,
        ⟨⟨false,18450002635⟩,⟨false,18483912661⟩⟩, ⟨⟨true,1733332195⟩,⟨true,1728922332⟩⟩,
        ⟨⟨false,169048304⟩,⟨false,169605396⟩⟩, ⟨⟨true,17072369⟩,⟨true,17002910⟩⟩,
        ⟨⟨false,1745176⟩,⟨false,1753883⟩⟩, ⟨⟨true,183042⟩,⟨true,181838⟩⟩,
        ⟨⟨false,19115⟩,⟨false,19418⟩⟩, ⟨⟨true,2166⟩,⟨true,1962⟩⟩,
        ⟨⟨false,141⟩,⟨false,336⟩⟩, ⟨⟨true,145⟩,⟨false,49⟩⟩], [
        ⟨⟨false,2873525356051⟩,⟨false,2874158974948⟩⟩,
        ⟨⟨true,212865174611⟩,⟨true,212625955849⟩⟩,
        ⟨⟨false,18534846517⟩,⟨false,18568833674⟩⟩, ⟨⟨true,1741881295⟩,⟨true,1737456536⟩⟩,
        ⟨⟨false,169924346⟩,⟨false,170483708⟩⟩, ⟨⟨true,17164009⟩,⟨true,17094221⟩⟩,
        ⟨⟨false,1754813⟩,⟨false,1763562⟩⟩, ⟨⟨true,184077⟩,⟨true,182864⟩⟩,
        ⟨⟨false,19226⟩,⟨false,19529⟩⟩, ⟨⟨true,2178⟩,⟨true,1975⟩⟩,
        ⟨⟨false,142⟩,⟨false,337⟩⟩, ⟨⟨true,145⟩,⟨false,48⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,3092174733002⟩,⟨false,3092830152709⟩⟩, [
        ⟨⟨false,3082890520222⟩,⟨false,3083553571993⟩⟩,
        ⟨⟨true,209207065613⟩,⟨true,208953414869⟩⟩,
        ⟨⟨false,18501227732⟩,⟨false,18535542943⟩⟩, ⟨⟨true,1732258171⟩,⟨true,1727835377⟩⟩,
        ⟨⟨false,169072490⟩,⟨false,169630033⟩⟩, ⟨⟨true,17071817⟩,⟨true,17002302⟩⟩,
        ⟨⟨false,1745170⟩,⟨false,1753926⟩⟩, ⟨⟨true,183058⟩,⟨true,181806⟩⟩,
        ⟨⟨false,19099⟩,⟨false,19450⟩⟩, ⟨⟨true,2182⟩,⟨true,1930⟩⟩,
        ⟨⟨false,125⟩,⟨false,368⟩⟩, ⟨⟨true,161⟩,⟨false,81⟩⟩], [
        ⟨⟨false,3092174733002⟩,⟨false,3092830152709⟩⟩,
        ⟨⟨true,210074252784⟩,⟨true,209820540399⟩⟩,
        ⟨⟨false,18586083791⟩,⟨false,18620476193⟩⟩, ⟨⟨true,1740806981⟩,⟨true,1736369291⟩⟩,
        ⟨⟨false,169948538⟩,⟨false,170508354⟩⟩, ⟨⟨true,17163457⟩,⟨true,17093613⟩⟩,
        ⟨⟨false,1754807⟩,⟨false,1763605⟩⟩, ⟨⟨true,184093⟩,⟨true,182832⟩⟩,
        ⟨⟨false,19210⟩,⟨false,19561⟩⟩, ⟨⟨true,2194⟩,⟨true,1943⟩⟩,
        ⟨⟨false,126⟩,⟨false,369⟩⟩, ⟨⟨true,161⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩,
        ⟨⟨true,144⟩,⟨false,96⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,3225381421394⟩,⟨false,3226061000802⟩⟩, [
        ⟨⟨false,3215972872531⟩,⟨false,3216660403574⟩⟩,
        ⟨⟨true,203576360236⟩,⟨true,203313543160⟩⟩,
        ⟨⟨false,18749097174⟩,⟨false,18784111164⟩⟩, ⟨⟨true,1720943309⟩,⟨true,1716472404⟩⟩,
        ⟨⟨false,169605847⟩,⟨false,170166620⟩⟩, ⟨⟨true,17045983⟩,⟨true,16976233⟩⟩,
        ⟨⟨false,1746429⟩,⟨false,1755246⟩⟩, ⟨⟨true,183017⟩,⟨true,181716⟩⟩,
        ⟨⟨false,19083⟩,⟨false,19482⟩⟩, ⟨⟨true,2198⟩,⟨true,1898⟩⟩,
        ⟨⟨false,109⟩,⟨false,400⟩⟩, ⟨⟨true,177⟩,⟨false,113⟩⟩], [
        ⟨⟨false,3225381421394⟩,⟨false,3226061000802⟩⟩,
        ⟨⟨true,204437870536⟩,⟨true,204175000173⟩⟩,
        ⟨⟨false,18834220954⟩,⟨false,18869311986⟩⟩, ⟨⟨true,1729479155⟩,⟨true,1724993318⟩⟩,
        ⟨⟨false,170482539⟩,⟨false,171045589⟩⟩, ⟨⟨true,17137593⟩,⟨true,17067511⟩⟩,
        ⟨⟨false,1756069⟩,⟨false,1764925⟩⟩, ⟨⟨true,184052⟩,⟨true,182742⟩⟩,
        ⟨⟨false,19194⟩,⟨false,19593⟩⟩, ⟨⟨true,2210⟩,⟨true,1911⟩⟩,
        ⟨⟨false,110⟩,⟨false,401⟩⟩, ⟨⟨true,177⟩,⟨false,112⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩,
        ⟨⟨true,160⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,3304152016255⟩,⟨false,3304852422435⟩⟩, [
        ⟨⟨false,3294536129601⟩,⟨false,3295244795245⟩⟩,
        ⟨⟨true,197916942453⟩,⟨true,197648214825⟩⟩,
        ⟨⟨false,19162504204⟩,⟨false,19198287949⟩⟩, ⟨⟨true,1690326969⟩,⟨true,1685777109⟩⟩,
        ⟨⟨false,171903210⟩,⟨false,172471982⟩⟩, ⟨⟨true,16871440⟩,⟨true,16800873⟩⟩,
        ⟨⟨false,1759832⟩,⟨false,1768760⟩⟩, ⟨⟨true,181997⟩,⟨true,180643⟩⟩,
        ⟨⟨false,19142⟩,⟨false,19589⟩⟩, ⟨⟨true,2213⟩,⟨true,1865⟩⟩, ⟨⟨false,93⟩,⟨false,432⟩⟩,
        ⟨⟨true,193⟩,⟨false,145⟩⟩], [
        ⟨⟨false,3304152016255⟩,⟨false,3304852422435⟩⟩,
        ⟨⟨true,198763098435⟩,⟨true,198494326578⟩⟩,
        ⟨⟨false,19248780347⟩,⟨false,19284641136⟩⟩, ⟨⟨true,1698775242⟩,⟨true,1694210383⟩⟩,
        ⟨⟨false,172786633⟩,⟨false,173357696⟩⟩, ⟨⟨true,16962528⟩,⟨true,16891625⟩⟩,
        ⟨⟨false,1769512⟩,⟨false,1778478⟩⟩, ⟨⟨true,183031⟩,⟨true,181665⟩⟩,
        ⟨⟨false,19253⟩,⟨false,19700⟩⟩, ⟨⟨true,2225⟩,⟨true,1878⟩⟩, ⟨⟨false,94⟩,⟨false,433⟩⟩,
        ⟨⟨true,193⟩,⟨false,144⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩, ⟨⟨true,176⟩,⟨false,160⟩⟩,
        ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,3349364927809⟩,⟨false,3350081103890⟩⟩, [
        ⟨⟨false,3339512805289⟩,⟨false,3340237460893⟩⟩,
        ⟨⟨true,193332172323⟩,⟨true,193059594097⟩⟩,
        ⟨⟨false,19633143454⟩,⟨false,19669611723⟩⟩, ⟨⟨true,1641672078⟩,⟨true,1637024297⟩⟩,
        ⟨⟨false,176968324⟩,⟨false,177549944⟩⟩, ⟨⟨true,16340593⟩,⟨true,16268310⟩⟩,
        ⟨⟨false,1815823⟩,⟨false,1824997⟩⟩, ⟨⟨true,176074⟩,⟨true,174648⟩⟩,
        ⟨⟨false,19754⟩,⟨false,20251⟩⟩, ⟨⟨true,2168⟩,⟨true,1770⟩⟩, ⟨⟨false,78⟩,⟨false,465⟩⟩,
        ⟨⟨true,209⟩,⟨false,177⟩⟩], [
        ⟨⟨false,3349364927809⟩,⟨false,3350081103890⟩⟩,
        ⟨⟨true,194153906476⟩,⟨true,193881290676⟩⟩,
        ⟨⟨false,19721962076⟩,⟨false,19758508019⟩⟩, ⟨⟨true,1649853845⟩,⟨true,1645190881⟩⟩,
        ⟨⟨false,177879866⟩,⟨false,178463816⟩⟩, ⟨⟨true,16428697⟩,⟨true,16356069⟩⟩,
        ⟨⟨false,1825821⟩,⟨false,1835036⟩⟩, ⟨⟨true,177074⟩,⟨true,175634⟩⟩,
        ⟨⟨false,19869⟩,⟨false,20365⟩⟩, ⟨⟨true,2178⟩,⟨true,1783⟩⟩, ⟨⟨false,79⟩,⟨false,466⟩⟩,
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
    ⟨true, ⟨⟨false,3170964070033⟩,⟨false,3172321057605⟩⟩, [
        ⟨⟨false,3153088551010⟩,⟨false,3154451770680⟩⟩,
        ⟨⟨true,334428494775⟩,⟨true,334069596558⟩⟩,
        ⟨⟨false,35610168354⟩,⟨false,35672867045⟩⟩, ⟨⟨true,3827672469⟩,⟨true,3818159031⟩⟩,
        ⟨⟨false,411690438⟩,⟨false,413035593⟩⟩, ⟨⟨true,44810586⟩,⟨true,44628095⟩⟩,
        ⟨⟨false,4862318⟩,⟨false,4886447⟩⟩, ⟨⟨true,535439⟩,⟨true,532277⟩⟩,
        ⟨⟨false,58516⟩,⟨false,58953⟩⟩, ⟨⟨true,6532⟩,⟨true,6446⟩⟩,
        ⟨⟨false,691⟩,⟨false,748⟩⟩, ⟨⟨true,105⟩,⟨true,55⟩⟩], [
        ⟨⟨false,3170964070033⟩,⟨false,3172321057605⟩⟩,
        ⟨⟨true,336345919174⟩,⟨true,335986288351⟩⟩,
        ⟨⟨false,35816840835⟩,⟨false,35879778333⟩⟩, ⟨⟨true,3850121068⟩,⟨true,3840563461⟩⟩,
        ⟨⟨false,414131524⟩,⟨false,415483595⟩⟩, ⟨⟨true,45078824⟩,⟨true,44895339⟩⟩,
        ⟨⟨false,4891702⟩,⟨false,4915972⟩⟩, ⟨⟨true,538702⟩,⟨true,535524⟩⟩,
        ⟨⟨false,58875⟩,⟨false,59315⟩⟩, ⟨⟨true,6574⟩,⟨true,6487⟩⟩,
        ⟨⟨false,696⟩,⟨false,752⟩⟩, ⟨⟨true,105⟩,⟨true,56⟩⟩, ⟨⟨true,13⟩,⟨false,37⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,4824867906690⟩,⟨false,4826815190859⟩⟩, [
        ⟨⟨false,4802052338706⟩,⟨false,4804009109367⟩⟩,
        ⟨⟨true,461291709781⟩,⟨true,460774170142⟩⟩,
        ⟨⟨false,45460637190⟩,⟨false,45545243279⟩⟩, ⟨⟨true,4604495867⟩,⟨true,4592446572⟩⟩,
        ⟨⟨false,473178558⟩,⟨false,474794629⟩⟩, ⟨⟨true,49767402⟩,⟨true,49557197⟩⟩,
        ⟨⟨false,5260843⟩,⟨false,5287766⟩⟩, ⟨⟨true,568200⟩,⟨true,564738⟩⟩,
        ⟨⟨false,61161⟩,⟨false,61665⟩⟩, ⟨⟨true,6779⟩,⟨true,6641⟩⟩,
        ⟨⟨false,687⟩,⟨false,793⟩⟩, ⟨⟨true,137⟩,⟨true,39⟩⟩], [
        ⟨⟨false,4824867906690⟩,⟨false,4826815190859⟩⟩,
        ⟨⟨true,463597607611⟩,⟨true,463079180561⟩⟩,
        ⟨⟨false,45698147905⟩,⟨false,45783039937⟩⟩, ⟨⟨true,4629423398⟩,⟨true,4617323181⟩⟩,
        ⟨⟨false,475819542⟩,⟨false,477443325⟩⟩, ⟨⟨true,50052019⟩,⟨true,49840731⟩⟩,
        ⟨⟨false,5291567⟩,⟨false,5318634⟩⟩, ⟨⟨true,571574⟩,⟨true,568093⟩⟩,
        ⟨⟨false,61532⟩,⟨false,62036⟩⟩, ⟨⟨true,6821⟩,⟨true,6683⟩⟩,
        ⟨⟨false,693⟩,⟨false,797⟩⟩, ⟨⟨true,137⟩,⟨true,40⟩⟩, ⟨⟨true,29⟩,⟨false,69⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,5659305641216⟩,⟨false,5661492092386⟩⟩, [
        ⟨⟨false,5635519470195⟩,⟨false,5637716573800⟩⟩,
        ⟨⟨true,500909430162⟩,⟨true,500322836520⟩⟩,
        ⟨⟨false,47396151040⟩,⟨false,47487297535⟩⟩, ⟨⟨true,4702307387⟩,⟨true,4689754100⟩⟩,
        ⟨⟨false,478183864⟩,⟨false,479835744⟩⟩, ⟨⟨true,50032298⟩,⟨true,49819623⟩⟩,
        ⟨⟨false,5274809⟩,⟨false,5301925⟩⟩, ⟨⟨true,568986⟩,⟨true,565472⟩⟩,
        ⟨⟨false,61181⟩,⟨false,61733⟩⟩, ⟨⟨true,6811⟩,⟨true,6625⟩⟩,
        ⟨⟨false,671⟩,⟨false,825⟩⟩, ⟨⟨true,169⟩,⟨true,23⟩⟩], [
        ⟨⟨false,5659305641216⟩,⟨false,5661492092386⟩⟩,
        ⟨⟨true,503264156477⟩,⟨true,502676643788⟩⟩,
        ⟨⟨false,47636171806⟩,⟨false,47727610855⟩⟩, ⟨⟨true,4727367159⟩,⟨true,4714762316⟩⟩,
        ⟨⟨false,480831857⟩,⟨false,482491499⟩⟩, ⟨⟨true,50317295⟩,⟨true,50103537⟩⟩,
        ⟨⟨false,5305554⟩,⟨false,5332814⟩⟩, ⟨⟨true,572361⟩,⟨true,568828⟩⟩,
        ⟨⟨false,61552⟩,⟨false,62104⟩⟩, ⟨⟨true,6853⟩,⟨true,6667⟩⟩,
        ⟨⟨false,677⟩,⟨false,829⟩⟩, ⟨⟨true,169⟩,⟨true,24⟩⟩, ⟨⟨true,45⟩,⟨false,101⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,6066537995280⟩,⟨false,6068812844299⟩⟩, [
        ⟨⟨false,6042672364682⟩,⟨false,6044958038251⟩⟩,
        ⟨⟨true,508182155960⟩,⟨true,507565574924⟩⟩,
        ⟨⟨false,47554224005⟩,⟨false,47646670513⟩⟩, ⟨⟨true,4706142831⟩,⟨true,4693541261⟩⟩,
        ⟨⟨false,478279441⟩,⟨false,479933082⟩⟩, ⟨⟨true,50034875⟩,⟨true,49822100⟩⟩,
        ⟨⟨false,5274856⟩,⟨false,5302020⟩⟩, ⟨⟨true,569018⟩,⟨true,565456⟩⟩,
        ⟨⟨false,61165⟩,⟨false,61765⟩⟩, ⟨⟨true,6843⟩,⟨true,6609⟩⟩,
        ⟨⟨false,655⟩,⟨false,857⟩⟩, ⟨⟨true,201⟩,⟨true,7⟩⟩], [
        ⟨⟨false,6066537995280⟩,⟨false,6068812844299⟩⟩,
        ⟨⟨true,510538790892⟩,⟨true,509921285490⟩⟩,
        ⟨⟨false,47794292814⟩,⟨false,47887032260⟩⟩, ⟨⟨true,4731203875⟩,⟨true,4718550734⟩⟩,
        ⟨⟨false,480927468⟩,⟨false,482588873⟩⟩, ⟨⟨true,50319872⟩,⟨true,50106014⟩⟩,
        ⟨⟨false,5305601⟩,⟨false,5332909⟩⟩, ⟨⟨true,572393⟩,⟨true,568812⟩⟩,
        ⟨⟨false,61536⟩,⟨false,62136⟩⟩, ⟨⟨true,6885⟩,⟨true,6651⟩⟩,
        ⟨⟨false,661⟩,⟨false,861⟩⟩, ⟨⟨true,201⟩,⟨true,8⟩⟩, ⟨⟨true,61⟩,⟨false,133⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,6258775833297⟩,⟨false,6261093621299⟩⟩, [
        ⟨⟨false,6234889016332⟩,⟨false,6237217735688⟩⟩,
        ⟨⟨true,505861126429⟩,⟨true,505231298300⟩⟩,
        ⟨⟨false,47596322372⟩,⟨false,47689094053⟩⟩, ⟨⟨true,4705262756⟩,⟨true,4692651019⟩⟩,
        ⟨⟨false,478299303⟩,⟨false,479953305⟩⟩, ⟨⟨true,50034424⟩,⟨true,49821596⟩⟩,
        ⟨⟨false,5274848⟩,⟨false,5302060⟩⟩, ⟨⟨true,569035⟩,⟨true,565425⟩⟩,
        ⟨⟨false,61149⟩,⟨false,61797⟩⟩, ⟨⟨true,6860⟩,⟨true,6578⟩⟩,
        ⟨⟨false,639⟩,⟨false,889⟩⟩, ⟨⟨true,218⟩,⟨false,24⟩⟩], [
        ⟨⟨false,6258775833297⟩,⟨false,6261093621299⟩⟩,
        ⟨⟨true,508217317455⟩,⟨true,507586567504⟩⟩,
        ⟨⟨false,47836401202⟩,⟨false,47929465825⟩⟩, ⟨⟨true,4730323563⟩,⟨true,4717660252⟩⟩,
        ⟨⟨false,480947337⟩,⟨false,482609101⟩⟩, ⟨⟨true,50319421⟩,⟨true,50105510⟩⟩,
        ⟨⟨false,5305593⟩,⟨false,5332949⟩⟩, ⟨⟨true,572410⟩,⟨true,568781⟩⟩,
        ⟨⟨false,61520⟩,⟨false,62168⟩⟩, ⟨⟨true,6902⟩,⟨true,6620⟩⟩,
        ⟨⟨false,645⟩,⟨false,893⟩⟩, ⟨⟨true,218⟩,⟨false,23⟩⟩, ⟨⟨true,77⟩,⟨false,165⟩⟩,
        ⟨⟨true,145⟩,⟨false,95⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,6346552453963⟩,⟨false,6348898989981⟩⟩, [
        ⟨⟨false,6322583737830⟩,⟨false,6324941418613⟩⟩,
        ⟨⟨true,502153565025⟩,⟨true,501517698438⟩⟩,
        ⟨⟨false,47759582283⟩,⟨false,47852826694⟩⟩, ⟨⟨true,4697793624⟩,⟨true,4685151834⟩⟩,
        ⟨⟨false,478652848⟩,⟨false,480308864⟩⟩, ⟨⟨true,50017198⟩,⟨true,49804210⟩⟩,
        ⟨⟨false,5275688⟩,⟨false,5302952⟩⟩, ⟨⟨true,569015⟩,⟨true,565355⟩⟩,
        ⟨⟨false,61133⟩,⟨false,61829⟩⟩, ⟨⟨true,6876⟩,⟨true,6546⟩⟩,
        ⟨⟨false,623⟩,⟨false,921⟩⟩, ⟨⟨true,234⟩,⟨false,56⟩⟩], [
        ⟨⟨false,6346552453963⟩,⟨false,6348898989981⟩⟩,
        ⟨⟨true,504506009560⟩,⟨true,503869225662⟩⟩,
        ⟨⟨false,47999838546⟩,⟨false,48093375808⟩⟩, ⟨⟨true,4722845772⟩,⟨true,4710152407⟩⟩,
        ⟨⟨false,481301315⟩,⟨false,482965095⟩⟩, ⟨⟨true,50302174⟩,⟨true,50088104⟩⟩,
        ⟨⟨false,5306434⟩,⟨false,5333843⟩⟩, ⟨⟨true,572390⟩,⟨true,568711⟩⟩,
        ⟨⟨false,61504⟩,⟨false,62200⟩⟩, ⟨⟨true,6918⟩,⟨true,6588⟩⟩,
        ⟨⟨false,629⟩,⟨false,925⟩⟩, ⟨⟨true,234⟩,⟨false,55⟩⟩, ⟨⟨true,93⟩,⟨false,197⟩⟩,
        ⟨⟨true,161⟩,⟨false,127⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,6385321307309⟩,⟨false,6387684652620⟩⟩, [
        ⟨⟨false,6361248535286⟩,⟨false,6363623172879⟩⟩,
        ⟨⟨true,499341014615⟩,⟨true,498702277675⟩⟩,
        ⟨⟨false,47967057031⟩,⟨false,48060690330⟩⟩, ⟨⟨true,4682271729⟩,⟨true,4669589153⟩⟩,
        ⟨⟨false,479830129⟩,⟨false,481490076⟩⟩, ⟨⟨true,49926746⟩,⟨true,49713343⟩⟩,
        ⟨⟨false,5282707⟩,⟨false,5310049⟩⟩, ⟨⟨true,568484⟩,⟨true,564772⟩⟩,
        ⟨⟨false,61152⟩,⟨false,61897⟩⟩, ⟨⟨true,6892⟩,⟨true,6514⟩⟩,
        ⟨⟨false,607⟩,⟨false,953⟩⟩, ⟨⟨true,250⟩,⟨false,88⟩⟩], [
        ⟨⟨false,6385321307309⟩,⟨false,6387684652620⟩⟩,
        ⟨⟨true,501685674548⟩,⟨true,501046024538⟩⟩,
        ⟨⟨false,48207903738⟩,⟨false,48301830012⟩⟩, ⟨⟨true,4707278495⟩,⟨true,4694544309⟩⟩,
        ⟨⟨false,482482130⟩,⟨false,484149843⟩⟩, ⟨⟨true,50211446⟩,⟨true,49996961⟩⟩,
        ⟨⟨false,5313475⟩,⟨false,5340963⟩⟩, ⟨⟨true,571857⟩,⟨true,568127⟩⟩,
        ⟨⟨false,61523⟩,⟨false,62268⟩⟩, ⟨⟨true,6934⟩,⟨true,6556⟩⟩,
        ⟨⟨false,613⟩,⟨false,957⟩⟩, ⟨⟨true,250⟩,⟨false,87⟩⟩, ⟨⟨true,109⟩,⟨false,229⟩⟩,
        ⟨⟨true,177⟩,⟨false,159⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,6401884767464⟩,⟨false,6404257082863⟩⟩, [
        ⟨⟨false,6377722862929⟩,⟨false,6380106542865⟩⟩,
        ⟨⟨true,497636656754⟩,⟨true,496996340263⟩⟩,
        ⟨⟨false,48144627775⟩,⟨false,48238517509⟩⟩, ⟨⟨true,4663639446⟩,⟨true,4650918868⟩⟩,
        ⟨⟨false,481799182⟩,⟨false,483464238⟩⟩, ⟨⟨true,49717199⟩,⟨true,49503122⟩⟩,
        ⟨⟨false,5305142⟩,⟨false,5332611⟩⟩, ⟨⟨true,566084⟩,⟨true,562316⟩⟩,
        ⟨⟨false,61391⟩,⟨false,62185⟩⟩, ⟨⟨true,6888⟩,⟨true,6462⟩⟩,
        ⟨⟨false,591⟩,⟨false,985⟩⟩, ⟨⟨true,266⟩,⟨false,120⟩⟩], [
        ⟨⟨false,6401884767464⟩,⟨false,6404257082863⟩⟩,
        ⟨⟨true,499971963239⟩,⟨true,499330736725⟩⟩,
        ⟨⟨false,48386462916⟩,⟨false,48480645998⟩⟩, ⟨⟨true,4688541009⟩,⟨true,4675768730⟩⟩,
        ⟨⟨false,484462456⟩,⟨false,486135292⟩⟩, ⟨⟨true,50000681⟩,⟨true,49785520⟩⟩,
        ⟨⟨false,5336041⟩,⟨false,5363655⟩⟩, ⟨⟨true,569442⟩,⟨true,565656⟩⟩,
        ⟨⟨false,61763⟩,⟨false,62560⟩⟩, ⟨⟨true,6930⟩,⟨true,6504⟩⟩,
        ⟨⟨false,597⟩,⟨false,989⟩⟩, ⟨⟨true,266⟩,⟨false,119⟩⟩, ⟨⟨true,125⟩,⟨false,261⟩⟩,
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
        (hz : (⟨⟨false,496894677937⟩,⟨false,507466905127⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 2 bands d0 d1 θ :=
    enclose (p := 2) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,496894677937⟩,⟨false,507466905127⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA112) (ab := accB112)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z75B1
