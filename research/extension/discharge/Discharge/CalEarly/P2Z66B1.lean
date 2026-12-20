import Discharge.CalEarly.P2Z66D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z66B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P2Z66D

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

private def midA : Iv := ⟨⟨false,14813480041756⟩,⟨false,14815558806267⟩⟩
private def halfA : Iv := ⟨⟨false,3799486658513⟩,⟨false,3799534506564⟩⟩
private def midB : Iv := ⟨⟨false,22626240723174⟩,⟨false,22628435382550⟩⟩
private def halfB : Iv := ⟨⟨false,4013274022900⟩,⟨false,4013342069724⟩⟩
private def midDiff : Iv := ⟨⟨true,7812876576284⟩,⟨true,7812760681415⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3891299826410⟩,⟨true,3891238229998⟩⟩,
    ⟨⟨false,129429592109⟩,⟨false,129430019842⟩⟩, ⟨⟨false,824444484⟩,⟨false,824542498⟩⟩,
    ⟨⟨true,15657143⟩,⟨true,15656118⟩⟩, ⟨⟨true,777317⟩,⟨true,777248⟩⟩,
    ⟨⟨false,14888⟩,⟨false,14894⟩⟩, ⟨⟨false,819⟩,⟨false,822⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3891239035927⟩,⟨false,3891299052944⟩⟩,
    ⟨⟨false,132021371631⟩,⟨false,132022365278⟩⟩, ⟨⟨false,1177133483⟩,⟨false,1177231293⟩⟩,
    ⟨⟨true,13616480⟩,⟨true,13616346⟩⟩, ⟨⟨true,1045326⟩,⟨true,1045228⟩⟩,
    ⟨⟨false,10915⟩,⟨false,10919⟩⟩, ⟨⟨false,1357⟩,⟨false,1360⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1172747208081⟩,⟨false,1173080990121⟩⟩, [
        ⟨⟨false,1166442916632⟩,⟨false,1166780614493⟩⟩,
        ⟨⟨true,120766920700⟩,⟨true,120658078580⟩⟩,
        ⟨⟨false,12560110352⟩,⟨false,12579691791⟩⟩, ⟨⟨true,1318487160⟩,⟨true,1315513667⟩⟩,
        ⟨⟨false,138601164⟩,⟨false,139017835⟩⟩, ⟨⟨true,14741649⟩,⟨true,14685863⟩⟩,
        ⟨⟨false,1564488⟩,⟨false,1571767⟩⟩, ⟨⟨true,168462⟩,⟨true,167509⟩⟩,
        ⟨⟨false,18007⟩,⟨false,18157⟩⟩, ⟨⟨true,1984⟩,⟨true,1926⟩⟩,
        ⟨⟨false,186⟩,⟨false,238⟩⟩, ⟨⟨true,49⟩,⟨false,1⟩⟩], [
        ⟨⟨false,1172747208081⟩,⟨false,1173080990121⟩⟩,
        ⟨⟨true,121427291336⟩,⟨true,121318393234⟩⟩,
        ⟨⟨false,12629682475⟩,⟨false,12649321853⟩⟩, ⟨⟨true,1325871052⟩,⟨true,1322885595⟩⟩,
        ⟨⟨false,139386525⟩,⟨false,139805128⟩⟩, ⟨⟨true,14826025⟩,⟨true,14769959⟩⟩,
        ⟨⟨false,1573531⟩,⟨false,1580857⟩⟩, ⟨⟨true,169443⟩,⟨true,168485⟩⟩,
        ⟨⟨false,18114⟩,⟨false,18263⟩⟩, ⟨⟨true,1995⟩,⟨true,1936⟩⟩,
        ⟨⟨false,187⟩,⟨false,238⟩⟩, ⟨⟨true,49⟩,⟨true,0⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1978697992809⟩,⟨false,1979209870506⟩⟩, [
        ⟨⟨false,1970119034252⟩,⟨false,1970637061462⟩⟩,
        ⟨⟨true,180839609121⟩,⟨true,180665970670⟩⟩,
        ⟨⟨false,17095916742⟩,⟨false,17124639032⟩⟩, ⟨⟨true,1666392849⟩,⟨true,1662368547⟩⟩,
        ⟨⟨false,165415628⟩,⟨false,165942865⟩⟩, ⟨⟨true,16846720⟩,⟨true,16779817⟩⟩,
        ⟨⟨false,1729511⟩,⟨false,1737906⟩⟩, ⟨⟨true,181700⟩,⟨true,180613⟩⟩,
        ⟨⟨false,19035⟩,⟨false,19240⟩⟩, ⟨⟨true,2093⟩,⟨true,1986⟩⟩,
        ⟨⟨false,172⟩,⟨false,272⟩⟩, ⟨⟨true,81⟩,⟨false,17⟩⟩], [
        ⟨⟨false,1978697992809⟩,⟨false,1979209870506⟩⟩,
        ⟨⟨true,181673936710⟩,⟨true,181500233844⟩⟩,
        ⟨⟨false,17178936709⟩,⟨false,17207732400⟩⟩, ⟨⟨true,1674829366⟩,⟨true,1670790657⟩⟩,
        ⟨⟨false,166283766⟩,⟨false,166813229⟩⟩, ⟨⟨true,16937708⟩,⟨true,16870496⟩⟩,
        ⟨⟨false,1739081⟩,⟨false,1747523⟩⟩, ⟨⟨true,182725⟩,⟨true,181629⟩⟩,
        ⟨⟨false,19145⟩,⟨false,19351⟩⟩, ⟨⟨true,2104⟩,⟨true,1996⟩⟩,
        ⟨⟨false,173⟩,⟨false,272⟩⟩, ⟨⟨true,81⟩,⟨false,16⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2516322602535⟩,⟨false,2516919384836⟩⟩, [
        ⟨⟨false,2507162578022⟩,⟨false,2507766465447⟩⟩,
        ⟨⟨true,205417537169⟩,⟨true,205205357299⟩⟩,
        ⟨⟨false,18254559502⟩,⟨false,18286941182⟩⟩, ⟨⟨true,1722978490⟩,⟨true,1718677632⟩⟩,
        ⟨⟨false,168220812⟩,⟨false,168767242⟩⟩, ⟨⟨true,16990703⟩,⟨true,16922491⟩⟩,
        ⟨⟨false,1736879⟩,⟨false,1745391⟩⟩, ⟨⟨true,182116⟩,⟨true,180979⟩⟩,
        ⟨⟨false,19035⟩,⟨false,19288⟩⟩, ⟨⟨true,2125⟩,⟨true,1970⟩⟩,
        ⟨⟨false,156⟩,⟨false,304⟩⟩, ⟨⟨true,113⟩,⟨false,33⟩⟩], [
        ⟨⟨false,2516322602535⟩,⟨false,2516919384836⟩⟩,
        ⟨⟨true,206280108987⟩,⟨true,206067859372⟩⟩,
        ⟨⟨false,18338986274⟩,⟨false,18371444374⟩⟩, ⟨⟨true,1731486868⟩,⟨true,1727171304⟩⟩,
        ⟨⟨false,169092661⟩,⟨false,169641331⟩⟩, ⟨⟨true,17081886⟩,⟨true,17013364⟩⟩,
        ⟨⟨false,1746460⟩,⟨false,1755019⟩⟩, ⟨⟨true,183141⟩,⟨true,181995⟩⟩,
        ⟨⟨false,19145⟩,⟨false,19399⟩⟩, ⟨⟨true,2136⟩,⟨true,1980⟩⟩,
        ⟨⟨false,157⟩,⟨false,304⟩⟩, ⟨⟨true,113⟩,⟨false,32⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2864432380835⟩,⟨false,2865062395177⟩⟩, [
        ⟨⟨false,2855212245711⟩,⟨false,2855849542017⟩⟩,
        ⟨⟨true,211192397674⟩,⟨true,210957029540⟩⟩,
        ⟨⟨false,18374105059⟩,⟨false,18407450645⟩⟩, ⟨⟨true,1725764873⟩,⟨true,1721429679⟩⟩,
        ⟨⟨false,168287833⟩,⟨false,168835478⟩⟩, ⟨⟨true,16992457⟩,⟨true,16924164⟩⟩,
        ⟨⟨false,1736902⟩,⟨false,1745463⟩⟩, ⟨⟨true,182148⟩,⟨true,180963⟩⟩,
        ⟨⟨false,19019⟩,⟨false,19320⟩⟩, ⟨⟨true,2157⟩,⟨true,1954⟩⟩,
        ⟨⟨false,140⟩,⟨false,336⟩⟩, ⟨⟨true,145⟩,⟨false,49⟩⟩], [
        ⟨⟨false,2864432380835⟩,⟨false,2865062395177⟩⟩,
        ⟨⟨true,212056355751⟩,⟨true,211820914980⟩⟩,
        ⟨⟨false,18458565532⟩,⟨false,18491987781⟩⟩, ⟨⟨true,1734274113⟩,⟨true,1729924205⟩⟩,
        ⟨⟨false,169159705⟩,⟨false,169709591⟩⟩, ⟨⟨true,17083642⟩,⟨true,17015038⟩⟩,
        ⟨⟨false,1746483⟩,⟨false,1755091⟩⟩, ⟨⟨true,183173⟩,⟨true,181979⟩⟩,
        ⟨⟨false,19129⟩,⟨false,19431⟩⟩, ⟨⟨true,2168⟩,⟨true,1964⟩⟩,
        ⟨⟨false,141⟩,⟨false,336⟩⟩, ⟨⟨true,145⟩,⟨false,48⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,3083211296153⟩,⟨false,3083863030966⟩⟩, [
        ⟨⟨false,3073965357619⟩,⟨false,3074624496216⟩⟩,
        ⟨⟨true,208399402226⟩,⟨true,208149747438⟩⟩,
        ⟨⟨false,18425383921⟩,⟨false,18459129619⟩⟩, ⟨⟨true,1724689639⟩,⟨true,1720341652⟩⟩,
        ⟨⟨false,168312047⟩,⟨false,168860142⟩⟩, ⟨⟨true,16991904⟩,⟨true,16923556⟩⟩,
        ⟨⟨false,1736896⟩,⟨false,1745506⟩⟩, ⟨⟨true,182164⟩,⟨true,180931⟩⟩,
        ⟨⟨false,19003⟩,⟨false,19352⟩⟩, ⟨⟨true,2173⟩,⟨true,1922⟩⟩,
        ⟨⟨false,124⟩,⟨false,368⟩⟩, ⟨⟨true,161⟩,⟨false,81⟩⟩], [
        ⟨⟨false,3083211296153⟩,⟨false,3083863030966⟩⟩,
        ⟨⟨true,209262817771⟩,⟨true,209013093644⟩⟩,
        ⟨⟨false,18509856584⟩,⟨false,18543679006⟩⟩, ⟨⟨true,1733198592⟩,⟨true,1728835889⟩⟩,
        ⟨⟨false,169183925⟩,⟨false,169734260⟩⟩, ⟨⟨true,17083089⟩,⟨true,17014429⟩⟩,
        ⟨⟨false,1746477⟩,⟨false,1755134⟩⟩, ⟨⟨true,183189⟩,⟨true,181947⟩⟩,
        ⟨⟨false,19113⟩,⟨false,19463⟩⟩, ⟨⟨true,2184⟩,⟨true,1932⟩⟩,
        ⟨⟨false,125⟩,⟨false,368⟩⟩, ⟨⟨true,161⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩,
        ⟨⟨true,144⟩,⟨false,96⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,3216669209541⟩,⟨false,3217345080699⟩⟩, [
        ⟨⟨false,3207298693398⟩,⟨false,3207982282918⟩⟩,
        ⟨⟨true,202757769827⟩,⟨true,202499063917⟩⟩,
        ⟨⟨false,18673746073⟩,⟨false,18708180682⟩⟩, ⟨⟨true,1713351871⟩,⟨true,1708956404⟩⟩,
        ⟨⟨false,168846499⟩,⟨false,169397784⟩⟩, ⟨⟨true,16966017⟩,⟨true,16897432⟩⟩,
        ⟨⟨false,1738158⟩,⟨false,1746826⟩⟩, ⟨⟨true,182122⟩,⟨true,180841⟩⟩,
        ⟨⟨false,18987⟩,⟨false,19384⟩⟩, ⟨⟨true,2189⟩,⟨true,1890⟩⟩,
        ⟨⟨false,108⟩,⟨false,400⟩⟩, ⟨⟨true,177⟩,⟨false,113⟩⟩], [
        ⟨⟨false,3216669209541⟩,⟨false,3217345080699⟩⟩,
        ⟨⟨true,203615497250⟩,⟨true,203356730254⟩⟩,
        ⟨⟨false,18758486996⟩,⟨false,18792998177⟩⟩, ⟨⟨true,1721847836⟩,⟨true,1717437612⟩⟩,
        ⟨⟨false,169719020⟩,⟨false,170272550⟩⟩, ⟨⟨true,17057174⟩,⟨true,16988276⟩⟩,
        ⟨⟨false,1747742⟩,⟨false,1756457⟩⟩, ⟨⟨true,183147⟩,⟨true,181857⟩⟩,
        ⟨⟨false,19097⟩,⟨false,19495⟩⟩, ⟨⟨true,2200⟩,⟨true,1900⟩⟩,
        ⟨⟨false,109⟩,⟨false,400⟩⟩, ⟨⟨true,177⟩,⟨false,112⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩,
        ⟨⟨true,160⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,3295691454104⟩,⟨false,3296388170422⟩⟩, [
        ⟨⟨false,3286112944730⟩,⟨false,3286817682633⟩⟩,
        ⟨⟨true,197080286392⟩,⟨true,196815729130⟩⟩,
        ⟨⟨false,19088471224⟩,⟨false,19123666690⟩⟩, ⟨⟨true,1682638096⟩,⟨true,1678164664⟩⟩,
        ⟨⟨false,171151153⟩,⟨false,171710340⟩⟩, ⟨⟨true,16790924⟩,⟨true,16721528⟩⟩,
        ⟨⟨false,1751602⟩,⟨false,1760382⟩⟩, ⟨⟨true,181101⟩,⟨true,179764⟩⟩,
        ⟨⟨false,19046⟩,⟨false,19491⟩⟩, ⟨⟨true,2204⟩,⟨true,1857⟩⟩, ⟨⟨false,92⟩,⟨false,432⟩⟩,
        ⟨⟨true,193⟩,⟨false,145⟩⟩], [
        ⟨⟨false,3295691454104⟩,⟨false,3296388170422⟩⟩,
        ⟨⟨true,197922611038⟩,⟨true,197658001588⟩⟩,
        ⟨⟨false,19174368131⟩,⟨false,19209640177⟩⟩, ⟨⟨true,1691046213⟩,⟨true,1686557961⟩⟩,
        ⟨⟨false,172030424⟩,⟨false,172591873⟩⟩, ⟨⟨true,16881557⟩,⟨true,16811844⟩⟩,
        ⟨⟨false,1761227⟩,⟨false,1770053⟩⟩, ⟨⟨true,182120⟩,⟨true,180778⟩⟩,
        ⟨⟨false,19156⟩,⟨false,19602⟩⟩, ⟨⟨true,2215⟩,⟨true,1867⟩⟩, ⟨⟨false,93⟩,⟨false,432⟩⟩,
        ⟨⟨true,193⟩,⟨false,144⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩, ⟨⟨true,176⟩,⟨false,160⟩⟩,
        ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,3341108669951⟩,⟨false,3341821195443⟩⟩, [
        ⟨⟨false,3331292876193⟩,⟨false,3332013639835⟩⟩,
        ⟨⟨true,192474937217⟩,⟨true,192206557191⟩⟩,
        ⟨⟨false,19561208527⟩,⟨false,19597082363⟩⟩, ⟨⟨true,1633767838⟩,⟨true,1629197475⟩⟩,
        ⟨⟨false,176238521⟩,⟨false,176810421⟩⟩, ⟨⟨true,16257763⟩,⟨true,16186667⟩⟩,
        ⟨⟨false,1807835⟩,⟨false,1816860⟩⟩, ⟨⟨true,175151⟩,⟨true,173743⟩⟩,
        ⟨⟨false,19660⟩,⟨false,20156⟩⟩, ⟨⟨true,2158⟩,⟨true,1762⟩⟩, ⟨⟨false,77⟩,⟨false,465⟩⟩,
        ⟨⟨true,209⟩,⟨false,177⟩⟩], [
        ⟨⟨false,3341108669951⟩,⟨false,3341821195443⟩⟩,
        ⟨⟨true,193292732402⟩,⟨true,193024306655⟩⟩,
        ⟨⟨false,19649659033⟩,⟨false,19685610086⟩⟩, ⟨⟨true,1641908291⟩,⟨true,1637322924⟩⟩,
        ⟨⟨false,177146035⟩,⟨false,177720229⟩⟩, ⟨⟨true,16345398⟩,⟨true,16273979⟩⟩,
        ⟨⟨false,1817783⟩,⟨false,1826851⟩⟩, ⟨⟨true,176137⟩,⟨true,174722⟩⟩,
        ⟨⟨false,19773⟩,⟨false,20268⟩⟩, ⟨⟨true,2168⟩,⟨true,1772⟩⟩, ⟨⟨false,78⟩,⟨false,465⟩⟩,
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
    ⟨true, ⟨⟨false,3154057485766⟩,⟨false,3155404323411⟩⟩, [
        ⟨⟨false,3136282929386⟩,⟨false,3137635962198⟩⟩,
        ⟨⟨true,332592340409⟩,⟨true,332236059295⟩⟩,
        ⟨⟨false,35409124843⟩,⟨false,35471364879⟩⟩, ⟨⟨true,3805451961⟩,⟨true,3796008736⟩⟩,
        ⟨⟨false,409238712⟩,⟨false,410573840⟩⟩, ⟨⟨true,44536643⟩,⟨true,44355534⟩⟩,
        ⟨⟨false,4831886⟩,⟨false,4855833⟩⟩, ⟨⟨true,532001⟩,⟨true,528870⟩⟩,
        ⟨⟨false,58132⟩,⟨false,58566⟩⟩, ⟨⟨true,6491⟩,⟨true,6400⟩⟩,
        ⟨⟨false,686⟩,⟨false,744⟩⟩, ⟨⟨true,105⟩,⟨true,54⟩⟩], [
        ⟨⟨false,3154057485766⟩,⟨false,3155404323411⟩⟩,
        ⟨⟨true,334498634900⟩,⟨true,334141627139⟩⟩,
        ⟨⟨false,35614566041⟩,⟨false,35677043071⟩⟩, ⟨⟨true,3827763342⟩,⟨true,3818276277⟩⟩,
        ⟨⟨false,411664522⟩,⟨false,413006504⟩⟩, ⟨⟨true,44803161⟩,⟨true,44621062⟩⟩,
        ⟨⟨false,4861084⟩,⟨false,4885166⟩⟩, ⟨⟨true,535248⟩,⟨true,532093⟩⟩,
        ⟨⟨false,58490⟩,⟨false,58928⟩⟩, ⟨⟨true,6529⟩,⟨true,6441⟩⟩,
        ⟨⟨false,691⟩,⟨false,748⟩⟩, ⟨⟨true,105⟩,⟨true,54⟩⟩, ⟨⟨true,13⟩,⟨false,37⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,4801571949026⟩,⟨false,4803505346886⟩⟩, [
        ⟨⟨false,4778878229390⟩,⟨false,4780821060710⟩⟩,
        ⟨⟨true,458942081434⟩,⟨true,458428087385⟩⟩,
        ⟨⟨false,45217973042⟩,⟨false,45301992305⟩⟩, ⟨⟨true,4578852012⟩,⟨true,4566887930⟩⟩,
        ⟨⟨false,470445522⟩,⟨false,472049940⟩⟩, ⟨⟨true,49469905⟩,⟨true,49261248⟩⟩,
        ⟨⟨false,5228456⟩,⟨false,5255173⟩⟩, ⟨⟨true,564596⟩,⟨true,561164⟩⟩,
        ⟨⟨false,60762⟩,⟨false,61262⟩⟩, ⟨⟨true,6737⟩,⟨true,6593⟩⟩,
        ⟨⟨false,682⟩,⟨false,789⟩⟩, ⟨⟨true,137⟩,⟨true,38⟩⟩], [
        ⟨⟨false,4801571949026⟩,⟨false,4803505346886⟩⟩,
        ⟨⟨true,461235137993⟩,⟨true,460720263501⟩⟩,
        ⟨⟨false,45454111306⟩,⟨false,45538414418⟩⟩, ⟨⟨true,4603630552⟩,⟨true,4591615911⟩⟩,
        ⟨⟨false,473070245⟩,⟨false,474682311⟩⟩, ⟨⟨true,49752715⟩,⟨true,49542983⟩⟩,
        ⟨⟨false,5258982⟩,⟨false,5285848⟩⟩, ⟨⟨true,567954⟩,⟨true,564499⟩⟩,
        ⟨⟨false,61130⟩,⟨false,61635⟩⟩, ⟨⟨true,6776⟩,⟨true,6635⟩⟩,
        ⟨⟨false,687⟩,⟨false,793⟩⟩, ⟨⟨true,137⟩,⟨true,38⟩⟩, ⟨⟨true,29⟩,⟨false,69⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,5634030094439⟩,⟨false,5636201389084⟩⟩, [
        ⟨⟨false,5610368514496⟩,⟨false,5612550404023⟩⟩,
        ⟨⟨true,498456588580⟩,⟨true,497873839528⟩⟩,
        ⟨⟨false,47148024161⟩,⟨false,47238555553⟩⟩, ⟨⟨true,4676366287⟩,⟨true,4663900426⟩⟩,
        ⟨⟨false,475434651⟩,⟨false,477074720⟩⟩, ⟨⟨true,49733892⟩,⟨true,49522776⟩⟩,
        ⟨⟨false,5242371⟩,⟨false,5269282⟩⟩, ⟨⟨true,565381⟩,⟨true,561894⟩⟩,
        ⟨⟨false,60782⟩,⟨false,61330⟩⟩, ⟨⟨true,6769⟩,⟨true,6577⟩⟩,
        ⟨⟨false,666⟩,⟨false,821⟩⟩, ⟨⟨true,169⟩,⟨true,22⟩⟩], [
        ⟨⟨false,5634030094439⟩,⟨false,5636201389084⟩⟩,
        ⟨⟨true,500798325374⟩,⟨true,500214664380⟩⟩,
        ⟨⟨false,47386664357⟩,⟨false,47477486180⟩⟩, ⟨⟨true,4701276614⟩,⟨true,4688759568⟩⟩,
        ⟨⟨false,478066358⟩,⟨false,479714126⟩⟩, ⟨⟨true,50017079⟩,⟨true,49804890⟩⟩,
        ⟨⟨false,5272917⟩,⟨false,5299976⟩⟩, ⟨⟨true,568740⟩,⟨true,565230⟩⟩,
        ⟨⟨false,61150⟩,⟨false,61703⟩⟩, ⟨⟨true,6808⟩,⟨true,6619⟩⟩,
        ⟨⟨false,671⟩,⟨false,825⟩⟩, ⟨⟨true,169⟩,⟨true,22⟩⟩, ⟨⟨true,45⟩,⟨false,101⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,6040912612303⟩,⟨false,6043171901026⟩⟩, [
        ⟨⟨false,6017171697496⟩,⟨false,6019441752621⟩⟩,
        ⟨⟨true,505720003942⟩,⟨true,505107348425⟩⟩,
        ⟨⟨false,47305850114⟩,⟨false,47397677991⟩⟩, ⟨⟨true,4680194758⟩,⟨true,4667680757⟩⟩,
        ⟨⟨false,475530034⟩,⟨false,477171863⟩⟩, ⟨⟨true,49736463⟩,⟨true,49525249⟩⟩,
        ⟨⟨false,5242418⟩,⟨false,5269377⟩⟩, ⟨⟨true,565413⟩,⟨true,561878⟩⟩,
        ⟨⟨false,60766⟩,⟨false,61362⟩⟩, ⟨⟨true,6801⟩,⟨true,6561⟩⟩,
        ⟨⟨false,650⟩,⟨false,853⟩⟩, ⟨⟨true,201⟩,⟨true,6⟩⟩], [
        ⟨⟨false,6040912612303⟩,⟨false,6043171901026⟩⟩,
        ⟨⟨true,508063645903⟩,⟨true,507450073118⟩⟩,
        ⟨⟨false,47544538251⟩,⟨false,47636656949⟩⟩, ⟨⟨true,4705106355⟩,⟨true,4692541145⟩⟩,
        ⟨⟨false,478161776⟩,⟨false,479811301⟩⟩, ⟨⟨true,50019651⟩,⟨true,49807363⟩⟩,
        ⟨⟨false,5272964⟩,⟨false,5300071⟩⟩, ⟨⟨true,568772⟩,⟨true,565214⟩⟩,
        ⟨⟨false,61134⟩,⟨false,61735⟩⟩, ⟨⟨true,6840⟩,⟨true,6603⟩⟩,
        ⟨⟨false,655⟩,⟨false,857⟩⟩, ⟨⟨true,201⟩,⟨true,6⟩⟩, ⟨⟨true,61⟩,⟨false,133⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,6233280562537⟩,⟨false,6235582661611⟩⟩, [
        ⟨⟨false,6209518440144⟩,⟨false,6211831412290⟩⟩,
        ⟨⟨true,503396721531⟩,⟨true,502770831573⟩⟩,
        ⟨⟨false,47347991106⟩,⟨false,47440144031⟩⟩, ⟨⟨true,4679313795⟩,⟨true,4666789634⟩⟩,
        ⟨⟨false,475549916⟩,⟨false,477192106⟩⟩, ⟨⟨true,49736012⟩,⟨true,49524744⟩⟩,
        ⟨⟨false,5242410⟩,⟨false,5269417⟩⟩, ⟨⟨true,565430⟩,⟨true,561847⟩⟩,
        ⟨⟨false,60750⟩,⟨false,61394⟩⟩, ⟨⟨true,6818⟩,⟨true,6530⟩⟩,
        ⟨⟨false,634⟩,⟨false,885⟩⟩, ⟨⟨true,218⟩,⟨false,25⟩⟩], [
        ⟨⟨false,6233280562537⟩,⟨false,6235582661611⟩⟩,
        ⟨⟨true,505739919140⟩,⟨true,505113114460⟩⟩,
        ⟨⟨false,47586689273⟩,⟨false,47679133022⟩⟩, ⟨⟨true,4704225154⟩,⟨true,4691649782⟩⟩,
        ⟨⟨false,478181663⟩,⟨false,479831549⟩⟩, ⟨⟨true,50019200⟩,⟨true,49806858⟩⟩,
        ⟨⟨false,5272956⟩,⟨false,5300111⟩⟩, ⟨⟨true,568789⟩,⟨true,565183⟩⟩,
        ⟨⟨false,61118⟩,⟨false,61767⟩⟩, ⟨⟨true,6857⟩,⟨true,6572⟩⟩,
        ⟨⟨false,639⟩,⟨false,889⟩⟩, ⟨⟨true,218⟩,⟨false,25⟩⟩, ⟨⟨true,77⟩,⟨false,165⟩⟩,
        ⟨⟨true,145⟩,⟨false,95⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,6321253401643⟩,⟨false,6323584229356⟩⟩, [
        ⟨⟨false,6297409201049⟩,⟨false,6299751115339⟩⟩,
        ⟨⟨true,499680945854⟩,⟨true,499049012203⟩⟩,
        ⟨⟨false,47511608671⟩,⟨false,47604234582⟩⟩, ⟨⟨true,4671828554⟩,⟨true,4659274325⟩⟩,
        ⟨⟨false,475904206⟩,⟨false,477548413⟩⟩, ⟨⟨true,49718753⟩,⟨true,49507322⟩⟩,
        ⟨⟨false,5243251⟩,⟨false,5270312⟩⟩, ⟨⟨true,565410⟩,⟨true,561777⟩⟩,
        ⟨⟨false,60734⟩,⟨false,61426⟩⟩, ⟨⟨true,6834⟩,⟨true,6498⟩⟩,
        ⟨⟨false,618⟩,⟨false,917⟩⟩, ⟨⟨true,234⟩,⟨false,57⟩⟩], [
        ⟨⟨false,6321253401643⟩,⟨false,6323584229356⟩⟩,
        ⟨⟨true,502020388905⟩,⟨true,501387545052⟩⟩,
        ⟨⟨false,47750484638⟩,⟨false,47843401288⟩⟩, ⟨⟨true,4696731243⟩,⟨true,4684125792⟩⟩,
        ⟨⟨false,478536387⟩,⟨false,480188290⟩⟩, ⟨⟨true,50001917⟩,⟨true,49789416⟩⟩,
        ⟨⟨false,5273798⟩,⟨false,5301008⟩⟩, ⟨⟨true,568769⟩,⟨true,565113⟩⟩,
        ⟨⟨false,61102⟩,⟨false,61799⟩⟩, ⟨⟨true,6873⟩,⟨true,6540⟩⟩,
        ⟨⟨false,623⟩,⟨false,921⟩⟩, ⟨⟨true,234⟩,⟨false,57⟩⟩, ⟨⟨true,93⟩,⟨false,197⟩⟩,
        ⟨⟨true,161⟩,⟨false,127⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,6360170227347⟩,⟨false,6362517886294⟩⟩, [
        ⟨⟨false,6336221590076⟩,⟨false,6338580483432⟩⟩,
        ⟨⟨true,496857877369⟩,⟨true,496223066506⟩⟩,
        ⟨⟨false,47719843203⟩,⟨false,47812858884⟩⟩, ⟨⟨true,4656251043⟩,⟨true,4643655945⟩⟩,
        ⟨⟨false,477085610⟩,⟨false,478733753⟩⟩, ⟨⟨true,49627993⟩,⟨true,49416146⟩⟩,
        ⟨⟨false,5250292⟩,⟨false,5277432⟩⟩, ⟨⟨true,564876⟩,⟨true,561193⟩⟩,
        ⟨⟨false,60753⟩,⟨false,61494⟩⟩, ⟨⟨true,6850⟩,⟨true,6466⟩⟩,
        ⟨⟨false,602⟩,⟨false,949⟩⟩, ⟨⟨true,250⟩,⟨false,89⟩⟩], [
        ⟨⟨false,6360170227347⟩,⟨false,6362517886294⟩⟩,
        ⟨⟨true,499189507940⟩,⟨true,498553791135⟩⟩,
        ⟨⟨false,47959311684⟩,⟨false,48052618220⟩⟩, ⟨⟨true,4681108194⟩,⟨true,4668461844⟩⟩,
        ⟨⟨false,479721337⟩,⟨false,481377178⟩⟩, ⟨⟨true,49910879⟩,⟨true,49697959⟩⟩,
        ⟨⟨false,5280861⟩,⟨false,5308150⟩⟩, ⟨⟨true,568233⟩,⟨true,564528⟩⟩,
        ⟨⟨false,61122⟩,⟨false,61867⟩⟩, ⟨⟨true,6889⟩,⟨true,6508⟩⟩,
        ⟨⟨false,607⟩,⟨false,953⟩⟩, ⟨⟨true,250⟩,⟨false,89⟩⟩, ⟨⟨true,109⟩,⟨false,229⟩⟩,
        ⟨⟨true,177⟩,⟨false,159⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,6376823477939⟩,⟨false,6379180135261⟩⟩, [
        ⟨⟨false,6352785243715⟩,⟨false,6355153207978⟩⟩,
        ⟨⟨true,495144456501⟩,⟨true,494508060654⟩⟩,
        ⟨⟨false,47898339565⟩,⟨false,47991612714⟩⟩, ⟨⟨true,4637523586⟩,⟨true,4624890344⟩⟩,
        ⟨⟨false,479064513⟩,⟨false,480717782⟩⟩, ⟨⟨true,49417419⟩,⟨true,49204898⟩⟩,
        ⟨⟨false,5272834⟩,⟨false,5300101⟩⟩, ⟨⟨true,562466⟩,⟨true,558727⟩⟩,
        ⟨⟨false,60992⟩,⟨false,61785⟩⟩, ⟨⟨true,6846⟩,⟨true,6414⟩⟩,
        ⟨⟨false,586⟩,⟨false,981⟩⟩, ⟨⟨true,266⟩,⟨false,121⟩⟩], [
        ⟨⟨false,6376823477939⟩,⟨false,6379180135261⟩⟩,
        ⟨⟨true,497466685862⟩,⟨true,496829387140⟩⟩,
        ⟨⟨false,48138801419⟩,⟨false,48232365804⟩⟩, ⟨⟨true,4662275020⟩,⟨true,4649590437⟩⟩,
        ⟨⟨false,481711568⟩,⟨false,483372548⟩⟩, ⟨⟨true,49699084⟩,⟨true,49485486⟩⟩,
        ⟨⟨false,5303535⟩,⟨false,5330952⟩⟩, ⟨⟨true,565807⟩,⟨true,562046⟩⟩,
        ⟨⟨false,61367⟩,⟨false,62162⟩⟩, ⟨⟨true,6885⟩,⟨true,6456⟩⟩,
        ⟨⟨false,591⟩,⟨false,985⟩⟩, ⟨⟨true,266⟩,⟨false,121⟩⟩, ⟨⟨true,125⟩,⟨false,261⟩⟩,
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
        (hz : (⟨⟨false,306594588514⟩,⟨false,317166815705⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 2 bands d0 d1 θ :=
    enclose (p := 2) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,306594588514⟩,⟨false,317166815705⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA112) (ab := accB112)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z66B1
