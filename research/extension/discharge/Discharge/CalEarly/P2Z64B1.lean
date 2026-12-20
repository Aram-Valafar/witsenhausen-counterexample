import Discharge.CalEarly.P2Z64D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z64B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P2Z64D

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

private def midA : Iv := ⟨⟨false,14805165243314⟩,⟨false,14807243904345⟩⟩
private def halfA : Iv := ⟨⟨false,3799295328498⟩,⟨false,3799343151962⟩⟩
private def midB : Iv := ⟨⟨false,22617462456969⟩,⟨false,22619656968994⟩⟩
private def halfB : Iv := ⟨⟨false,4013001885153⟩,⟨false,4013069912692⟩⟩
private def midDiff : Iv := ⟨⟨true,7812413064650⟩,⟨true,7812297213653⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3891059748352⟩,⟨true,3890998390978⟩⟩,
    ⟨⟨false,129427882771⟩,⟨false,129428309938⟩⟩, ⟨⟨false,824053059⟩,⟨false,824151061⟩⟩,
    ⟨⟨true,15661164⟩,⟨true,15660141⟩⟩, ⟨⟨true,777063⟩,⟨true,776995⟩⟩,
    ⟨⟨false,14895⟩,⟨false,14901⟩⟩, ⟨⟨false,819⟩,⟨false,822⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3890999087794⟩,⟨false,3891059084000⟩⟩,
    ⟨⟨false,132017398649⟩,⟨false,132018391678⟩⟩, ⟨⟨false,1176742301⟩,⟨false,1176840102⟩⟩,
    ⟨⟨true,13616938⟩,⟨true,13616804⟩⟩, ⟨⟨true,1044953⟩,⟨true,1044853⟩⟩,
    ⟨⟨false,10918⟩,⟨false,10922⟩⟩, ⟨⟨false,1356⟩,⟨false,1359⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1171591150096⟩,⟨false,1171924472452⟩⟩, [
        ⟨⟨false,1165293306532⟩,⟨false,1165630515812⟩⟩,
        ⟨⟨true,120645618059⟩,⟨true,120537160094⟩⟩,
        ⟨⟨false,12547317750⟩,⟨false,12566823961⟩⟩, ⟨⟨true,1317114515⟩,⟨true,1314152651⟩⟩,
        ⟨⟨false,138455580⟩,⟨false,138870627⟩⟩, ⟨⟨true,14725781⟩,⟨true,14670211⟩⟩,
        ⟨⟨false,1562797⟩,⟨false,1570047⟩⟩, ⟨⟨true,168274⟩,⟨true,167323⟩⟩,
        ⟨⟨false,17985⟩,⟨false,18137⟩⟩, ⟨⟨true,1981⟩,⟨true,1922⟩⟩,
        ⟨⟨false,186⟩,⟨false,237⟩⟩, ⟨⟨true,49⟩,⟨false,1⟩⟩], [
        ⟨⟨false,1171591150096⟩,⟨false,1171924472452⟩⟩,
        ⟨⟨true,121305303878⟩,⟨true,121196788789⟩⟩,
        ⟨⟨false,12616816509⟩,⟨false,12636380570⟩⟩, ⟨⟨true,1324490491⟩,⟨true,1321516688⟩⟩,
        ⟨⟨false,139240092⟩,⟨false,139657058⟩⟩, ⟨⟨true,14810065⟩,⟨true,14754215⟩⟩,
        ⟨⟨false,1571832⟩,⟨false,1579126⟩⟩, ⟨⟨true,169254⟩,⟨true,168301⟩⟩,
        ⟨⟨false,18093⟩,⟨false,18244⟩⟩, ⟨⟨true,1993⟩,⟨true,1932⟩⟩,
        ⟨⟨false,187⟩,⟨false,238⟩⟩, ⟨⟨true,49⟩,⟨false,1⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1976968874177⟩,⟨false,1977480081029⟩⟩, [
        ⟨⟨false,1968398090361⟩,⟨false,1968915403683⟩⟩,
        ⟨⟨true,180674123997⟩,⟨true,180501102610⟩⟩,
        ⟨⟨false,17079706987⟩,⟨false,17108319972⟩⟩, ⟨⟨true,1664747946⟩,⟨true,1660739152⟩⟩,
        ⟨⟨false,165248769⟩,⟨false,165773983⟩⟩, ⟨⟨true,16829112⟩,⟨true,16762466⟩⟩,
        ⟨⟨false,1727684⟩,⟨false,1736041⟩⟩, ⟨⟨true,181499⟩,⟨true,180416⟩⟩,
        ⟨⟨false,19013⟩,⟨false,19220⟩⟩, ⟨⟨true,2090⟩,⟨true,1982⟩⟩,
        ⟨⟨false,172⟩,⟨false,271⟩⟩, ⟨⟨true,81⟩,⟨false,17⟩⟩], [
        ⟨⟨false,1976968874177⟩,⟨false,1977480081029⟩⟩,
        ⟨⟨true,181507631610⟩,⟨true,181334544236⟩⟩,
        ⟨⟨false,17162642841⟩,⟨false,17191329128⟩⟩, ⟨⟨true,1673175682⟩,⟨true,1669152514⟩⟩,
        ⟨⟨false,166115988⟩,⟨false,166643410⟩⟩, ⟨⟨true,16920004⟩,⟨true,16853041⟩⟩,
        ⟨⟨false,1737245⟩,⟨false,1745654⟩⟩, ⟨⟨true,182521⟩,⟨true,181433⟩⟩,
        ⟨⟨false,19124⟩,⟨false,19332⟩⟩, ⟨⟨true,2102⟩,⟨true,1992⟩⟩,
        ⟨⟨false,173⟩,⟨false,272⟩⟩, ⟨⟨true,81⟩,⟨false,17⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2514360564808⟩,⟨false,2514956586579⟩⟩, [
        ⟨⟨false,2505209006854⟩,⟨false,2505812085098⟩⟩,
        ⟨⟨true,205240526363⟩,⟨true,205029102876⟩⟩,
        ⟨⟨false,18237778510⟩,⟨false,18270038079⟩⟩, ⟨⟨true,1721303380⟩,⟨true,1717018956⟩⟩,
        ⟨⟨false,168052428⟩,⟨false,168596769⟩⟩, ⟨⟨true,16973008⟩,⟨true,16905061⟩⟩,
        ⟨⟨false,1735045⟩,⟨false,1743523⟩⟩, ⟨⟨true,181915⟩,⟨true,180781⟩⟩,
        ⟨⟨false,19013⟩,⟨false,19268⟩⟩, ⟨⟨true,2122⟩,⟨true,1966⟩⟩,
        ⟨⟨false,156⟩,⟨false,303⟩⟩, ⟨⟨true,113⟩,⟨false,33⟩⟩], [
        ⟨⟨false,2514360564808⟩,⟨false,2514956586579⟩⟩,
        ⟨⟨true,206102263373⟩,⟨true,205890768463⟩⟩,
        ⟨⟨false,18322120389⟩,⟨false,18354456285⟩⟩, ⟨⟨true,1729802936⟩,⟨true,1725503836⟩⟩,
        ⟨⟨false,168923348⟩,⟨false,169469921⟩⟩, ⟨⟨true,17064100⟩,⟨true,16995826⟩⟩,
        ⟨⟨false,1744620⟩,⟨false,1753143⟩⟩, ⟨⟨true,182937⟩,⟨true,181799⟩⟩,
        ⟨⟨false,19124⟩,⟨false,19380⟩⟩, ⟨⟨true,2134⟩,⟨true,1976⟩⟩,
        ⟨⟨false,157⟩,⟨false,304⟩⟩, ⟨⟨true,113⟩,⟨false,33⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2862417302223⟩,⟨false,2863046518887⟩⟩, [
        ⟨⟨false,2853205650707⟩,⟨false,2853842099410⟩⟩,
        ⟨⟨true,211014036633⟩,⟨true,210779506698⟩⟩,
        ⟨⟨false,18357292648⟩,⟨false,18390513324⟩⟩, ⟨⟨true,1724088857⟩,⟨true,1719770190⟩⟩,
        ⟨⟨false,168119426⟩,⟨false,168664982⟩⟩, ⟨⟨true,16974761⟩,⟨true,16906734⟩⟩,
        ⟨⟨false,1735068⟩,⟨false,1743595⟩⟩, ⟨⟨true,181947⟩,⟨true,180765⟩⟩,
        ⟨⟨false,18997⟩,⟨false,19300⟩⟩, ⟨⟨true,2154⟩,⟨true,1950⟩⟩,
        ⟨⟨false,140⟩,⟨false,335⟩⟩, ⟨⟨true,145⟩,⟨false,49⟩⟩], [
        ⟨⟨false,2862417302223⟩,⟨false,2863046518887⟩⟩,
        ⟨⟨true,211877159480⟩,⟨true,211642555209⟩⟩,
        ⟨⟨false,18441668213⟩,⟨false,18474965459⟩⟩, ⟨⟨true,1732589279⟩,⟨true,1728255918⟩⟩,
        ⟨⟨false,168990369⟩,⟨false,169538157⟩⟩, ⟨⟨true,17065854⟩,⟨true,16997499⟩⟩,
        ⟨⟨false,1744643⟩,⟨false,1753215⟩⟩, ⟨⟨true,182969⟩,⟨true,181783⟩⟩,
        ⟨⟨false,19108⟩,⟨false,19412⟩⟩, ⟨⟨true,2166⟩,⟨true,1960⟩⟩,
        ⟨⟨false,141⟩,⟨false,336⟩⟩, ⟨⟨true,145⟩,⟨false,49⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,3081225003914⟩,⟨false,3081875923218⟩⟩, [
        ⟨⟨false,3071987543585⟩,⟨false,3072645816159⟩⟩,
        ⟨⟨true,208220459696⟩,⟨true,207971689885⟩⟩,
        ⟨⟨false,18408583470⟩,⟨false,18442203124⟩⟩, ⟨⟨true,1723013355⟩,⟨true,1718681925⟩⟩,
        ⟨⟨false,168143646⟩,⟨false,168689650⟩⟩, ⟨⟨true,16974208⟩,⟨true,16906125⟩⟩,
        ⟨⟨false,1735062⟩,⟨false,1743638⟩⟩, ⟨⟨true,181963⟩,⟨true,180733⟩⟩,
        ⟨⟨false,18981⟩,⟨false,19332⟩⟩, ⟨⟨true,2170⟩,⟨true,1918⟩⟩,
        ⟨⟨false,124⟩,⟨false,367⟩⟩, ⟨⟨true,161⟩,⟨false,81⟩⟩], [
        ⟨⟨false,3081225003914⟩,⟨false,3081875923218⟩⟩,
        ⟨⟨true,209083039890⟩,⟨true,208834199030⟩⟩,
        ⟨⟨false,18492971228⟩,⟨false,18526667511⟩⟩, ⟨⟨true,1731513489⟩,⟨true,1727167365⟩⟩,
        ⟨⟨false,169014596⟩,⟨false,169562832⟩⟩, ⟨⟨true,17065301⟩,⟨true,16996890⟩⟩,
        ⟨⟨false,1744637⟩,⟨false,1753258⟩⟩, ⟨⟨true,182985⟩,⟨true,181751⟩⟩,
        ⟨⟨false,19092⟩,⟨false,19444⟩⟩, ⟨⟨true,2182⟩,⟨true,1928⟩⟩,
        ⟨⟨false,125⟩,⟨false,368⟩⟩, ⟨⟨true,161⟩,⟨false,81⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩,
        ⟨⟨true,144⟩,⟨false,96⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,3214738783709⟩,⟨false,3215413834170⟩⟩, [
        ⟨⟨false,3205376692049⟩,⟨false,3206059409240⟩⟩,
        ⟨⟨true,202576397044⟩,⟨true,202318601780⟩⟩,
        ⟨⟨false,18657055222⟩,⟨false,18691361582⟩⟩, ⟨⟨true,1711670491⟩,⟨true,1707291722⟩⟩,
        ⟨⟨false,168678341⟩,⟨false,169227527⟩⟩, ⟨⟨true,16948312⟩,⟨true,16879993⟩⟩,
        ⟨⟨false,1736327⟩,⟨false,1744959⟩⟩, ⟨⟨true,181922⟩,⟨true,180643⟩⟩,
        ⟨⟨false,18965⟩,⟨false,19364⟩⟩, ⟨⟨true,2186⟩,⟨true,1886⟩⟩,
        ⟨⟨false,108⟩,⟨false,399⟩⟩, ⟨⟨true,177⟩,⟨false,113⟩⟩], [
        ⟨⟨false,3214738783709⟩,⟨false,3215413834170⟩⟩,
        ⟨⟨true,203433286611⟩,⟨true,203175428532⟩⟩,
        ⟨⟨false,18741711357⟩,⟨false,18776094198⟩⟩, ⟨⟨true,1720157632⟩,⟨true,1715764125⟩⟩,
        ⟨⟨false,169549936⟩,⟨false,170101355⟩⟩, ⟨⟨true,17039370⟩,⟨true,16970722⟩⟩,
        ⟨⟨false,1745903⟩,⟨false,1754582⟩⟩, ⟨⟨true,182943⟩,⟨true,181661⟩⟩,
        ⟨⟨false,19076⟩,⟨false,19476⟩⟩, ⟨⟨true,2198⟩,⟨true,1896⟩⟩,
        ⟨⟨false,109⟩,⟨false,400⟩⟩, ⟨⟨true,177⟩,⟨false,113⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩,
        ⟨⟨true,160⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,3293817032465⟩,⟨false,3294512932181⟩⟩, [
        ⟨⟨false,3284246801700⟩,⟨false,3284950670326⟩⟩,
        ⟨⟨true,196894892887⟩,⟨true,196631259501⟩⟩,
        ⟨⟨false,19072073753⟩,⟨false,19107138981⟩⟩, ⟨⟨true,1680935030⟩,⟨true,1676478514⟩⟩,
        ⟨⟨false,170984617⟩,⟨false,171541684⟩⟩, ⟨⟨true,16773095⟩,⟨true,16703970⟩⟩,
        ⟨⟨false,1749780⟩,⟨false,1758525⟩⟩, ⟨⟨true,180900⟩,⟨true,179566⟩⟩,
        ⟨⟨false,19024⟩,⟨false,19471⟩⟩, ⟨⟨true,2201⟩,⟨true,1853⟩⟩, ⟨⟨false,92⟩,⟨false,431⟩⟩,
        ⟨⟨true,193⟩,⟨false,145⟩⟩], [
        ⟨⟨false,3293817032465⟩,⟨false,3294512932181⟩⟩,
        ⟨⟨true,197736368901⟩,⟨true,197472681547⟩⟩,
        ⟨⟨false,19157886682⟩,⟨false,19193028393⟩⟩, ⟨⟨true,1689334264⟩,⟨true,1684862943⟩⟩,
        ⟨⟨false,171862968⟩,⟨false,172422286⟩⟩, ⟨⟨true,16863628⟩,⟨true,16794171⟩⟩,
        ⟨⟨false,1759396⟩,⟨false,1768186⟩⟩, ⟨⟨true,181914⟩,⟨true,180581⟩⟩,
        ⟨⟨false,19135⟩,⟨false,19583⟩⟩, ⟨⟨true,2213⟩,⟨true,1863⟩⟩, ⟨⟨false,93⟩,⟨false,432⟩⟩,
        ⟨⟨true,193⟩,⟨false,145⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩, ⟨⟨true,176⟩,⟨false,160⟩⟩,
        ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,3339279751928⟩,⟨false,3339991469546⟩⟩, [
        ⟨⟨false,3329472003240⟩,⟨false,3330191905555⟩⟩,
        ⟨⟨true,192284960151⟩,⟨true,192017510235⟩⟩,
        ⟨⟨false,19545278366⟩,⟨false,19581020584⟩⟩, ⟨⟨true,1632016799⟩,⟨true,1627463572⟩⟩,
        ⟨⟨false,176076942⟩,⟨false,176646689⟩⟩, ⟨⟨true,16239418⟩,⟨true,16168600⟩⟩,
        ⟨⟨false,1806069⟩,⟨false,1815054⟩⟩, ⟨⟨true,174945⟩,⟨true,173538⟩⟩,
        ⟨⟨false,19639⟩,⟨false,20136⟩⟩, ⟨⟨true,2155⟩,⟨true,1758⟩⟩, ⟨⟨false,77⟩,⟨false,464⟩⟩,
        ⟨⟨true,209⟩,⟨false,177⟩⟩], [
        ⟨⟨false,3339279751928⟩,⟨false,3339991469546⟩⟩,
        ⟨⟨true,193101882731⟩,⟨true,192834385272⟩⟩,
        ⟨⟨false,19633647370⟩,⟨false,19669466711⟩⟩, ⟨⟨true,1640148114⟩,⟨true,1635579899⟩⟩,
        ⟨⟨false,176983561⟩,⟨false,177555593⟩⟩, ⟨⟨true,16326952⟩,⟨true,16255792⟩⟩,
        ⟨⟨false,1816004⟩,⟨false,1825039⟩⟩, ⟨⟨true,175923⟩,⟨true,174520⟩⟩,
        ⟨⟨false,19752⟩,⟨false,20251⟩⟩, ⟨⟨true,2166⟩,⟨true,1768⟩⟩, ⟨⟨false,78⟩,⟨false,465⟩⟩,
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
    ⟨true, ⟨⟨false,3150314973036⟩,⟨false,3151659566749⟩⟩, [
        ⟨⟨false,3132562760730⟩,⟨false,3133913541271⟩⟩,
        ⟨⟨true,332185931429⟩,⟨true,331830228903⟩⟩,
        ⟨⟨false,35364631743⟩,⟨false,35426770387⟩⟩, ⟨⟨true,3800534921⟩,⟨true,3791107214⟩⟩,
        ⟨⟨false,408696249⟩,⟨false,410029153⟩⟩, ⟨⟨true,44476037⟩,⟨true,44295229⟩⟩,
        ⟨⟨false,4825157⟩,⟨false,4849061⟩⟩, ⟨⟨true,531242⟩,⟨true,528113⟩⟩,
        ⟨⟨false,58047⟩,⟨false,58478⟩⟩, ⟨⟨true,6482⟩,⟨true,6392⟩⟩,
        ⟨⟨false,685⟩,⟨false,742⟩⟩, ⟨⟨true,105⟩,⟨true,54⟩⟩], [
        ⟨⟨false,3150314973036⟩,⟨false,3151659566749⟩⟩,
        ⟨⟨true,334089763070⟩,⟨true,333733335189⟩⟩,
        ⟨⟨false,35569800510⟩,⟨false,35632175747⟩⟩, ⟨⟨true,3822815942⟩,⟨true,3813344471⟩⟩,
        ⟨⟨false,411118673⟩,⟨false,412458430⟩⟩, ⟨⟨true,44742180⟩,⟨true,44560382⟩⟩,
        ⟨⟨false,4854311⟩,⟨false,4878349⟩⟩, ⟨⟨true,534484⟩,⟨true,531330⟩⟩,
        ⟨⟨false,58403⟩,⟨false,58838⟩⟩, ⟨⟨true,6520⟩,⟨true,6430⟩⟩,
        ⟨⟨false,689⟩,⟨false,748⟩⟩, ⟨⟨true,105⟩,⟨true,54⟩⟩, ⟨⟨true,13⟩,⟨false,37⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,4796413796747⟩,⟨false,4798344123905⟩⟩, [
        ⟨⟨false,4773747047351⟩,⟨false,4775686796104⟩⟩,
        ⟨⟨true,458421922847⟩,⟨true,457908712816⟩⟩,
        ⟨⟨false,45164261003⟩,⟨false,45248150526⟩⟩, ⟨⟨true,4573176811⟩,⟨true,4561231560⟩⟩,
        ⟨⟨false,469840767⟩,⟨false,471442598⟩⟩, ⟨⟨true,49404083⟩,⟨true,49195765⟩⟩,
        ⟨⟨false,5221296⟩,⟨false,5247964⟩⟩, ⟨⟨true,563800⟩,⟨true,560374⟩⟩,
        ⟨⟨false,60675⟩,⟨false,61172⟩⟩, ⟨⟨true,6727⟩,⟨true,6585⟩⟩,
        ⟨⟨false,681⟩,⟨false,787⟩⟩, ⟨⟨true,137⟩,⟨true,38⟩⟩], [
        ⟨⟨false,4796413796747⟩,⟨false,4798344123905⟩⟩,
        ⟨⟨true,460712137538⟩,⟨true,460198048584⟩⟩,
        ⟨⟨false,45400095580⟩,⟨false,45484268479⟩⟩, ⟨⟨true,4597922384⟩,⟨true,4585926661⟩⟩,
        ⟨⟨false,472461888⟩,⟨false,474071366⟩⟩, ⟨⟨true,49686505⟩,⟨true,49477105⟩⟩,
        ⟨⟨false,5251776⟩,⟨false,5278590⟩⟩, ⟨⟨true,567150⟩,⟨true,563698⟩⟩,
        ⟨⟨false,61039⟩,⟨false,61541⟩⟩, ⟨⟨true,6767⟩,⟨true,6624⟩⟩,
        ⟨⟨false,685⟩,⟨false,793⟩⟩, ⟨⟨true,137⟩,⟨true,38⟩⟩, ⟨⟨true,29⟩,⟨false,69⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,5628432949592⟩,⟨false,5630600892224⟩⟩, [
        ⟨⟨false,5604798947879⟩,⟨false,5606977472552⟩⟩,
        ⟨⟨true,497913545692⟩,⟨true,497331646874⟩⟩,
        ⟨⟨false,47093101130⟩,⟨false,47183496528⟩⟩, ⟨⟨true,4670625202⟩,⟨true,4658178664⟩⟩,
        ⟨⟨false,474826312⟩,⟨false,476463755⟩⟩, ⟨⟨true,49667867⟩,⟨true,49457093⟩⟩,
        ⟨⟨false,5235197⟩,⟨false,5262060⟩⟩, ⟨⟨true,564584⟩,⟨true,561103⟩⟩,
        ⟨⟨false,60695⟩,⟨false,61240⟩⟩, ⟨⟨true,6759⟩,⟨true,6569⟩⟩,
        ⟨⟨false,665⟩,⟨false,819⟩⟩, ⟨⟨true,169⟩,⟨true,22⟩⟩], [
        ⟨⟨false,5628432949592⟩,⟨false,5630600892224⟩⟩,
        ⟨⟨true,500252407761⟩,⟨true,499669598551⟩⟩,
        ⟨⟨false,47331435841⟩,⟨false,47422121186⟩⟩, ⟨⟨true,4695502459⟩,⟨true,4683004827⟩⟩,
        ⟨⟨false,477454413⟩,⟨false,479099556⟩⟩, ⟨⟨true,49950669⟩,⟨true,49738813⟩⟩,
        ⟨⟨false,5265700⟩,⟨false,5292707⟩⟩, ⟨⟨true,567936⟩,⟨true,564428⟩⟩,
        ⟨⟨false,61059⟩,⟨false,61609⟩⟩, ⟨⟨true,6799⟩,⟨true,6608⟩⟩,
        ⟨⟨false,669⟩,⟨false,825⟩⟩, ⟨⟨true,169⟩,⟨true,22⟩⟩, ⟨⟨true,45⟩,⟨false,101⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,6035237822973⟩,⟨false,6037493670158⟩⟩, [
        ⟨⟨false,6011524514056⟩,⟨false,6013791114677⟩⟩,
        ⟨⟨true,505174895147⟩,⟨true,504563107798⟩⟩,
        ⟨⟨false,47250872281⟩,⟨false,47342563385⟩⟩, ⟨⟨true,4674452127⟩,⟨true,4661957479⟩⟩,
        ⟨⟨false,474921655⟩,⟨false,476560851⟩⟩, ⟨⟨true,49670436⟩,⟨true,49459563⟩⟩,
        ⟨⟨false,5235244⟩,⟨false,5262155⟩⟩, ⟨⟨true,564616⟩,⟨true,561087⟩⟩,
        ⟨⟨false,60679⟩,⟨false,61272⟩⟩, ⟨⟨true,6791⟩,⟨true,6553⟩⟩,
        ⟨⟨false,649⟩,⟨false,851⟩⟩, ⟨⟨true,201⟩,⟨true,6⟩⟩], [
        ⟨⟨false,6035237822973⟩,⟨false,6037493670158⟩⟩,
        ⟨⟨true,507515661612⟩,⟨true,506902958555⟩⟩,
        ⟨⟨false,47489254917⟩,⟨false,47581236354⟩⟩, ⟨⟨true,4699330652⟩,⟨true,4686784893⟩⟩,
        ⟨⟨false,477549789⟩,⟨false,479196685⟩⟩, ⟨⟨true,49953240⟩,⟨true,49741285⟩⟩,
        ⟨⟨false,5265747⟩,⟨false,5292802⟩⟩, ⟨⟨true,567968⟩,⟨true,564412⟩⟩,
        ⟨⟨false,61043⟩,⟨false,61641⟩⟩, ⟨⟨true,6831⟩,⟨true,6592⟩⟩,
        ⟨⟨false,653⟩,⟨false,857⟩⟩, ⟨⟨true,201⟩,⟨true,6⟩⟩, ⟨⟨true,61⟩,⟨false,133⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,6227634686929⟩,⟨false,6229933315921⟩⟩, [
        ⟨⟨false,6203900165718⟩,⟨false,6206209654774⟩⟩,
        ⟨⟨true,502851111975⟩,⟨true,502226092990⟩⟩,
        ⟨⟨false,47293022748⟩,⟨false,47385038870⟩⟩, ⟨⟨true,4673570968⟩,⟨true,4661066157⟩⟩,
        ⟨⟨false,474941541⟩,⟨false,476581098⟩⟩, ⟨⟨true,49669985⟩,⟨true,49459058⟩⟩,
        ⟨⟨false,5235236⟩,⟨false,5262195⟩⟩, ⟨⟨true,564633⟩,⟨true,561056⟩⟩,
        ⟨⟨false,60663⟩,⟨false,61304⟩⟩, ⟨⟨true,6808⟩,⟨true,6522⟩⟩,
        ⟨⟨false,633⟩,⟨false,883⟩⟩, ⟨⟨true,218⟩,⟨false,25⟩⟩], [
        ⟨⟨false,6227634686929⟩,⟨false,6229933315921⟩⟩,
        ⟨⟨true,505191433992⟩,⟨true,504565501843⟩⟩,
        ⟨⟨false,47531415417⟩,⟨false,47623721876⟩⟩, ⟨⟨true,4698449252⟩,⟨true,4685893331⟩⟩,
        ⟨⟨false,477569679⟩,⟨false,479216937⟩⟩, ⟨⟨true,49952789⟩,⟨true,49740780⟩⟩,
        ⟨⟨false,5265739⟩,⟨false,5292842⟩⟩, ⟨⟨true,567985⟩,⟨true,564381⟩⟩,
        ⟨⟨false,61027⟩,⟨false,61673⟩⟩, ⟨⟨true,6848⟩,⟨true,6561⟩⟩,
        ⟨⟨false,637⟩,⟨false,889⟩⟩, ⟨⟨true,218⟩,⟨false,25⟩⟩, ⟨⟨true,77⟩,⟨false,165⟩⟩,
        ⟨⟨true,145⟩,⟨false,95⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,6315651166116⟩,⟨false,6317978519431⟩⟩, [
        ⟨⟨false,6291834526883⟩,⟨false,6294172953788⟩⟩,
        ⟨⟨true,499133509296⟩,⟨true,498502445454⟩⟩,
        ⟨⟨false,47456719866⟩,⟨false,47549209029⟩⟩, ⟨⟨true,4666082144⟩,⟨true,4653547260⟩⟩,
        ⟨⟨false,475295997⟩,⟨false,476937570⟩⟩, ⟨⟨true,49652716⟩,⟨true,49441630⟩⟩,
        ⟨⟨false,5236077⟩,⟨false,5263090⟩⟩, ⟨⟨true,564613⟩,⟨true,560986⟩⟩,
        ⟨⟨false,60647⟩,⟨false,61336⟩⟩, ⟨⟨true,6824⟩,⟨true,6490⟩⟩,
        ⟨⟨false,617⟩,⟨false,915⟩⟩, ⟨⟨true,234⟩,⟨false,57⟩⟩], [
        ⟨⟨false,6315651166116⟩,⟨false,6317978519431⟩⟩,
        ⟨⟨true,501470074961⟩,⟨true,500838102473⟩⟩,
        ⟨⟨false,47695290423⟩,⟨false,47788069830⟩⟩, ⟨⟨true,4690951756⟩,⟨true,4678365747⟩⟩,
        ⟨⟨false,477924567⟩,⟨false,479573847⟩⟩, ⟨⟨true,49935498⟩,⟨true,49723329⟩⟩,
        ⟨⟨false,5266582⟩,⟨false,5293739⟩⟩, ⟨⟨true,567965⟩,⟨true,564311⟩⟩,
        ⟨⟨false,61011⟩,⟨false,61705⟩⟩, ⟨⟨true,6864⟩,⟨true,6529⟩⟩,
        ⟨⟨false,621⟩,⟨false,921⟩⟩, ⟨⟨true,234⟩,⟨false,57⟩⟩, ⟨⟨true,93⟩,⟨false,197⟩⟩,
        ⟨⟨true,161⟩,⟨false,127⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,6354600932618⟩,⟨false,6356945122042⟩⟩, [
        ⟨⟨false,6330679771937⟩,⟨false,6333035182862⟩⟩,
        ⟨⟨true,496308099353⟩,⟨true,495674156775⟩⟩,
        ⟨⟨false,47665123532⟩,⟨false,47758002666⟩⟩, ⟨⟨true,4650492254⟩,⟨true,4637916479⟩⟩,
        ⟨⟨false,476478320⟩,⟨false,478123833⟩⟩, ⟨⟨true,49561886⟩,⟨true,49350385⟩⟩,
        ⟨⟨false,5243122⟩,⟨false,5270217⟩⟩, ⟨⟨true,564078⟩,⟨true,560402⟩⟩,
        ⟨⟨false,60666⟩,⟨false,61404⟩⟩, ⟨⟨true,6840⟩,⟨true,6458⟩⟩,
        ⟨⟨false,601⟩,⟨false,947⟩⟩, ⟨⟨true,250⟩,⟨false,89⟩⟩], [
        ⟨⟨false,6354600932618⟩,⟨false,6356945122042⟩⟩,
        ⟨⟨true,498636846340⟩,⟨true,498001999369⟩⟩,
        ⟨⟨false,47904287061⟩,⟨false,47997456557⟩⟩, ⟨⟨true,4675316290⟩,⟨true,4662689366⟩⟩,
        ⟨⟨false,479110437⟩,⟨false,480763658⟩⟩, ⟨⟨true,49844393⟩,⟨true,49631805⟩⟩,
        ⟨⟨false,5273649⟩,⟨false,5300888⟩⟩, ⟨⟨true,567429⟩,⟨true,563724⟩⟩,
        ⟨⟨false,61031⟩,⟨false,61773⟩⟩, ⟨⟨true,6880⟩,⟨true,6497⟩⟩,
        ⟨⟨false,605⟩,⟨false,953⟩⟩, ⟨⟨true,250⟩,⟨false,89⟩⟩, ⟨⟨true,109⟩,⟨false,229⟩⟩,
        ⟨⟨true,177⟩,⟨false,159⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,6371274191141⟩,⟨false,6373627385233⟩⟩, [
        ⟨⟨false,6347263330023⟩,⟨false,6349627818210⟩⟩,
        ⟨⟨true,494592659057⟩,⟨true,493957130285⟩⟩,
        ⟨⟨false,47843826136⟩,⟨false,47936962967⟩⟩, ⟨⟨true,4631743593⟩,⟨true,4619129641⟩⟩,
        ⟨⟨false,478459419⟩,⟨false,480110061⟩⟩, ⟨⟨true,49351084⟩,⟨true,49138906⟩⟩,
        ⟨⟨false,5265687⟩,⟨false,5292910⟩⟩, ⟨⟨true,561666⟩,⟨true,557932⟩⟩,
        ⟨⟨false,60906⟩,⟨false,61695⟩⟩, ⟨⟨true,6836⟩,⟨true,6406⟩⟩,
        ⟨⟨false,585⟩,⟨false,979⟩⟩, ⟨⟨true,266⟩,⟨false,121⟩⟩], [
        ⟨⟨false,6371274191141⟩,⟨false,6373627385233⟩⟩,
        ⟨⟨true,496911994202⟩,⟨true,496275564096⟩⟩,
        ⟨⟨false,48083984140⟩,⟨false,48177411710⟩⟩, ⟨⟨true,4656461796⟩,⟨true,4643796606⟩⟩,
        ⟨⟨false,481102877⟩,⟨false,482761241⟩⟩, ⟨⟨true,49632368⟩,⟨true,49419101⟩⟩,
        ⟨⟨false,5296347⟩,⟨false,5323714⟩⟩, ⟨⟨true,565002⟩,⟨true,561238⟩⟩,
        ⟨⟨false,61276⟩,⟨false,62068⟩⟩, ⟨⟨true,6876⟩,⟨true,6445⟩⟩,
        ⟨⟨false,589⟩,⟨false,985⟩⟩, ⟨⟨true,266⟩,⟨false,121⟩⟩, ⟨⟨true,125⟩,⟨false,261⟩⟩,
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
        (hz : (⟨⟨false,264305679754⟩,⟨false,274877906944⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 2 bands d0 d1 θ :=
    enclose (p := 2) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,264305679754⟩,⟨false,274877906944⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA112) (ab := accB112)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z64B1
