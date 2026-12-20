import Discharge.CalEarly.P2Z44D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z44B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P2Z44D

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

private def midA : Iv := ⟨⟨false,14719962014121⟩,⟨false,14722040416465⟩⟩
private def halfA : Iv := ⟨⟨false,3797339763772⟩,⟨false,3797387525776⟩⟩
private def midB : Iv := ⟨⟨false,22527518610540⟩,⟨false,22529712754222⟩⟩
private def halfB : Iv := ⟨⟨false,4010216832642⟩,⟨false,4010284811985⟩⟩
private def midDiff : Iv := ⟨⟨true,7807672337757⟩,⟨true,7807556596416⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3888604142926⟩,⟨true,3888544357347⟩⟩,
    ⟨⟨false,129410490048⟩,⟨false,129410915805⟩⟩, ⟨⟨false,820038566⟩,⟨false,820136542⟩⟩,
    ⟨⟨true,15702586⟩,⟨true,15701564⟩⟩, ⟨⟨true,774464⟩,⟨true,774396⟩⟩,
    ⟨⟨false,14965⟩,⟨false,14971⟩⟩, ⟨⟨false,815⟩,⟨false,818⟩⟩, ⟨⟨true,10⟩,⟨true,8⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3888543807156⟩,⟨false,3888604725590⟩⟩,
    ⟨⟨false,131976815174⟩,⟨false,131977806662⟩⟩, ⟨⟨false,1172734886⟩,⟨false,1172832663⟩⟩,
    ⟨⟨true,13621835⟩,⟨true,13621706⟩⟩, ⟨⟨true,1041133⟩,⟨true,1041035⟩⟩,
    ⟨⟨false,10950⟩,⟨false,10954⟩⟩, ⟨⟨false,1347⟩,⟨false,1350⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1159818767355⟩,⟨false,1160147617996⟩⟩, [
        ⟨⟨false,1153592998697⟩,⟨false,1153925536787⟩⟩,
        ⟨⟨true,119349037850⟩,⟨true,119243539813⟩⟩,
        ⟨⟨false,12404101209⟩,⟨false,12423027465⟩⟩, ⟨⟨true,1301140053⟩,⟨true,1298268985⟩⟩,
        ⟨⟨false,136690305⟩,⟨false,137092435⟩⟩, ⟨⟨true,14527404⟩,⟨true,14473572⟩⟩,
        ⟨⟨false,1540838⟩,⟨false,1547865⟩⟩, ⟨⟨true,165789⟩,⟨true,164864⟩⟩,
        ⟨⟨false,17714⟩,⟨false,17855⟩⟩, ⟨⟨true,1952⟩,⟨true,1892⟩⟩,
        ⟨⟨false,183⟩,⟨false,234⟩⟩, ⟨⟨true,49⟩,⟨false,2⟩⟩], [
        ⟨⟨false,1159818767355⟩,⟨false,1160147617996⟩⟩,
        ⟨⟨true,120000737693⟩,⟨true,119895175967⟩⟩,
        ⟨⟨false,12472711789⟩,⟨false,12491694990⟩⟩, ⟨⟨true,1308416825⟩,⟨true,1305534098⟩⟩,
        ⟨⟨false,137463766⟩,⟨false,137867777⟩⟩, ⟨⟨true,14610440⟩,⟨true,14556340⟩⟩,
        ⟨⟨false,1549740⟩,⟨false,1556802⟩⟩, ⟨⟨true,166751⟩,⟨true,165827⟩⟩,
        ⟨⟨false,17816⟩,⟨false,17963⟩⟩, ⟨⟨true,1963⟩,⟨true,1904⟩⟩,
        ⟨⟨false,184⟩,⟨false,235⟩⟩, ⟨⟨true,49⟩,⟨false,2⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1959352033824⟩,⟨false,1959856719537⟩⟩, [
        ⟨⟨false,1950874140791⟩,⟨false,1951384635556⟩⟩,
        ⟨⟨true,178884274828⟩,⟨true,178715942254⟩⟩,
        ⟨⟨false,16895158584⟩,⟨false,16922934568⟩⟩, ⟨⟨true,1645271330⟩,⟨true,1641383315⟩⟩,
        ⟨⟨false,163191566⟩,⟨false,163700686⟩⟩, ⟨⟨true,16605824⟩,⟨true,16541235⟩⟩,
        ⟨⟨false,1703649⟩,⟨false,1711750⟩⟩, ⟨⟨true,178835⟩,⟨true,177777⟩⟩,
        ⟨⟨false,18727⟩,⟨false,18922⟩⟩, ⟨⟨true,2061⟩,⟨true,1951⟩⟩,
        ⟨⟨false,169⟩,⟨false,268⟩⟩, ⟨⟨true,81⟩,⟨false,18⟩⟩], [
        ⟨⟨false,1959352033824⟩,⟨false,1959856719537⟩⟩,
        ⟨⟨true,179708051107⟩,⟨true,179539643358⟩⟩,
        ⟨⟨false,16977059343⟩,⟨false,17004907520⟩⟩, ⟨⟨true,1653587437⟩,⟨true,1649685382⟩⟩,
        ⟨⟨false,164046687⟩,⟨false,164557977⟩⟩, ⟨⟨true,16695376⟩,⟨true,16630488⟩⟩,
        ⟨⟨false,1713070⟩,⟨false,1721213⟩⟩, ⟨⟨true,179841⟩,⟨true,178783⟩⟩,
        ⟨⟨false,18831⟩,⟨false,19034⟩⟩, ⟨⟨true,2072⟩,⟨true,1964⟩⟩,
        ⟨⟨false,170⟩,⟨false,269⟩⟩, ⟨⟨true,81⟩,⟨false,18⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2494364655822⟩,⟨false,2494953282920⟩⟩, [
        ⟨⟨false,2485310285422⟩,⟨false,2485905632718⟩⟩,
        ⟨⟨true,203304214875⟩,⟨true,203098475298⟩⟩,
        ⟨⟨false,18044730124⟩,⟨false,18076057346⟩⟩, ⟨⟨true,1701331803⟩,⟨true,1697175348⟩⟩,
        ⟨⟨false,165967390⟩,⟨false,166495136⟩⟩, ⟨⟨true,16748097⟩,⟨true,16682241⟩⟩,
        ⟨⟨false,1710919⟩,⟨false,1719139⟩⟩, ⟨⟨true,179246⟩,⟨true,178135⟩⟩,
        ⟨⟨false,18727⟩,⟨false,18970⟩⟩, ⟨⟨true,2093⟩,⟨true,1935⟩⟩,
        ⟨⟨false,153⟩,⟨false,300⟩⟩, ⟨⟨true,113⟩,⟨false,34⟩⟩], [
        ⟨⟨false,2494364655822⟩,⟨false,2494953282920⟩⟩,
        ⟨⟨true,204155975020⟩,⟨true,203950154137⟩⟩,
        ⟨⟨false,18128022870⟩,⟨false,18159425274⟩⟩, ⟨⟨true,1709718927⟩,⟨true,1705548137⟩⟩,
        ⟨⟨false,166826163⟩,⟨false,167356107⟩⟩, ⟨⟨true,16837843⟩,⟨true,16771688⟩⟩,
        ⟨⟨false,1720352⟩,⟨false,1728611⟩⟩, ⟨⟨true,180252⟩,⟨true,179141⟩⟩,
        ⟨⟨false,18831⟩,⟨false,19082⟩⟩, ⟨⟨true,2104⟩,⟨true,1948⟩⟩,
        ⟨⟨false,154⟩,⟨false,301⟩⟩, ⟨⟨true,113⟩,⟨false,34⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2841878861968⟩,⟨false,2842500314455⟩⟩, [
        ⟨⟨false,2832764882297⟩,⟨false,2833393221372⟩⟩,
        ⟨⟨true,209045176469⟩,⟨true,208816891210⟩⟩,
        ⟨⟨false,18163295995⟩,⟨false,18195562454⟩⟩, ⟨⟨true,1704088646⟩,⟨true,1699898735⟩⟩,
        ⟨⟨false,166033568⟩,⟨false,166562504⟩⟩, ⟨⟨true,16749826⟩,⟨true,16683890⟩⟩,
        ⟨⟨false,1710942⟩,⟨false,1719210⟩⟩, ⟨⟨true,179278⟩,⟨true,178119⟩⟩,
        ⟨⟨false,18711⟩,⟨false,19002⟩⟩, ⟨⟨true,2125⟩,⟨true,1919⟩⟩,
        ⟨⟨false,137⟩,⟨false,332⟩⟩, ⟨⟨true,145⟩,⟨false,50⟩⟩], [
        ⟨⟨false,2841878861968⟩,⟨false,2842500314455⟩⟩,
        ⟨⟨true,209898308358⟩,⟨true,209669938825⟩⟩,
        ⟨⟨false,18246622007⟩,⟨false,18278963897⟩⟩, ⟨⟨true,1712476621⟩,⟨true,1708272360⟩⟩,
        ⟨⟨false,166892365⟩,⟨false,167423496⟩⟩, ⟨⟨true,16839572⟩,⟨true,16773340⟩⟩,
        ⟨⟨false,1720375⟩,⟨false,1728682⟩⟩, ⟨⟨true,180284⟩,⟨true,179125⟩⟩,
        ⟨⟨false,18815⟩,⟨false,19114⟩⟩, ⟨⟨true,2136⟩,⟨true,1932⟩⟩,
        ⟨⟨false,138⟩,⟨false,333⟩⟩, ⟨⟨true,145⟩,⟨false,50⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,3060981622800⟩,⟨false,3061624600818⟩⟩, [
        ⟨⟨false,3051841624530⟩,⟨false,3052491607245⟩⟩,
        ⟨⟨true,206233815256⟩,⟨true,205991595352⟩⟩,
        ⟨⟨false,18215012437⟩,⟨false,18247671873⟩⟩, ⟨⟨true,1703002043⟩,⟨true,1698799491⟩⟩,
        ⟨⟨false,166058087⟩,⟨false,166587470⟩⟩, ⟨⟨true,16749265⟩,⟨true,16683273⟩⟩,
        ⟨⟨false,1710937⟩,⟨false,1719253⟩⟩, ⟨⟨true,179294⟩,⟨true,178087⟩⟩,
        ⟨⟨false,18695⟩,⟨false,19034⟩⟩, ⟨⟨true,2141⟩,⟨true,1887⟩⟩,
        ⟨⟨false,121⟩,⟨false,364⟩⟩, ⟨⟨true,161⟩,⟨false,82⟩⟩], [
        ⟨⟨false,3060981622800⟩,⟨false,3061624600818⟩⟩,
        ⟨⟨true,207086398975⟩,⟨true,206844098077⟩⟩,
        ⟨⟨false,18298350789⟩,⟨false,18331085720⟩⟩, ⟨⟨true,1711389723⟩,⟨true,1707172824⟩⟩,
        ⟨⟨false,166916889⟩,⟨false,167448467⟩⟩, ⟨⟨true,16839011⟩,⟨true,16772723⟩⟩,
        ⟨⟨false,1720370⟩,⟨false,1728725⟩⟩, ⟨⟨true,180300⟩,⟨true,179093⟩⟩,
        ⟨⟨false,18799⟩,⟨false,19146⟩⟩, ⟨⟨true,2152⟩,⟨true,1900⟩⟩,
        ⟨⟨false,122⟩,⟨false,365⟩⟩, ⟨⟨true,161⟩,⟨false,82⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩,
        ⟨⟨true,144⟩,⟨false,96⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,3195068838494⟩,⟨false,3195735904439⟩⟩, [
        ⟨⟨false,3185803346134⟩,⟨false,3186477723700⟩⟩,
        ⟨⟨true,200557585043⟩,⟨true,200306496081⟩⟩,
        ⟨⟨false,18465221327⟩,⟨false,18498554833⟩⟩, ⟨⟨true,1691566411⟩,⟨true,1687317249⟩⟩,
        ⟨⟨false,166597744⟩,⟨false,167130273⟩⟩, ⟨⟨true,16723100⟩,⟨true,16656878⟩⟩,
        ⟨⟨false,1712214⟩,⟨false,1720589⟩⟩, ⟨⟨true,179252⟩,⟨true,177997⟩⟩,
        ⟨⟨false,18679⟩,⟨false,19066⟩⟩, ⟨⟨true,2157⟩,⟨true,1855⟩⟩,
        ⟨⟨false,105⟩,⟨false,396⟩⟩, ⟨⟨true,177⟩,⟨false,114⟩⟩], [
        ⟨⟨false,3195068838494⟩,⟨false,3195735904439⟩⟩,
        ⟨⟨true,201404431956⟩,⟨true,201153270121⟩⟩,
        ⟨⟨false,18548830534⟩,⟨false,18582239383⟩⟩, ⟨⟨true,1699940960⟩,⟨true,1695677416⟩⟩,
        ⟨⟨false,167457197⟩,⟨false,167991926⟩⟩, ⟨⟨true,16812815⟩,⟨true,16746290⟩⟩,
        ⟨⟨false,1721650⟩,⟨false,1730061⟩⟩, ⟨⟨true,180258⟩,⟨true,179003⟩⟩,
        ⟨⟨false,18783⟩,⟨false,19178⟩⟩, ⟨⟨true,2168⟩,⟨true,1868⟩⟩,
        ⟨⟨false,106⟩,⟨false,397⟩⟩, ⟨⟨true,177⟩,⟨false,114⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩,
        ⟨⟨true,160⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,3274722848336⟩,⟨false,3275410815647⟩⟩, [
        ⟨⟨false,3265247403080⟩,⟨false,3265942978306⟩⟩,
        ⟨⟨true,194830476151⟩,⟨true,194573620712⟩⟩,
        ⟨⟨false,18883872828⟩,⟨false,18917954541⟩⟩, ⟨⟨true,1660540320⟩,⟨true,1656214556⟩⟩,
        ⟨⟨false,168927391⟩,⟨false,169467698⟩⟩, ⟨⟨true,16545994⟩,⟨true,16478971⟩⟩,
        ⟨⟨false,1725824⟩,⟨false,1734307⟩⟩, ⟨⟨true,178215⟩,⟨true,176908⟩⟩,
        ⟨⟨false,18738⟩,⟨false,19174⟩⟩, ⟨⟨true,2172⟩,⟨true,1822⟩⟩, ⟨⟨false,89⟩,⟨false,428⟩⟩,
        ⟨⟨true,193⟩,⟨false,146⟩⟩], [
        ⟨⟨false,3274722848336⟩,⟨false,3275410815647⟩⟩,
        ⟨⟨true,195661764339⟩,⟨true,195404844680⟩⟩,
        ⟨⟨false,18968650512⟩,⟨false,19002807567⟩⟩, ⟨⟨true,1668826018⟩,⟨true,1664485803⟩⟩,
        ⟨⟨false,169793676⟩,⟨false,170336202⟩⟩, ⟨⟨true,16635177⟩,⟨true,16567850⟩⟩,
        ⟨⟨false,1735300⟩,⟨false,1743818⟩⟩, ⟨⟨true,179219⟩,⟨true,177910⟩⟩,
        ⟨⟨false,18843⟩,⟨false,19286⟩⟩, ⟨⟨true,2183⟩,⟨true,1835⟩⟩, ⟨⟨false,90⟩,⟨false,429⟩⟩,
        ⟨⟨true,193⟩,⟨false,146⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩, ⟨⟨true,176⟩,⟨false,160⟩⟩,
        ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,3320654135113⟩,⟨false,3321358018563⟩⟩, [
        ⟨⟨false,3310938511725⟩,⟨false,3311650214544⟩⟩,
        ⟨⟨true,190170903372⟩,⟨true,189910257905⟩⟩,
        ⟨⟨false,19362389896⟩,⟨false,19397142309⟩⟩, ⟨⟨true,1611050919⟩,⟨true,1606629464⟩⟩,
        ⟨⟨false,174081413⟩,⟨false,174634262⟩⟩, ⟨⟨true,16005623⟩,⟨true,15936918⟩⟩,
        ⟨⟨false,1782845⟩,⟨false,1791564⟩⟩, ⟨⟨true,172179⟩,⟨true,170801⟩⟩,
        ⟨⟨false,19361⟩,⟨false,19849⟩⟩, ⟨⟨true,2125⟩,⟨true,1727⟩⟩, ⟨⟨false,74⟩,⟨false,461⟩⟩,
        ⟨⟨true,209⟩,⟨false,178⟩⟩], [
        ⟨⟨false,3320654135113⟩,⟨false,3321358018563⟩⟩,
        ⟨⟨true,190977352157⟩,⟨true,190716648493⟩⟩,
        ⟨⟨false,19449754561⟩,⟨false,19484582959⟩⟩, ⟨⟨true,1619065341⟩,⟨true,1614629256⟩⟩,
        ⟨⟨false,174976332⟩,⟨false,175531434⟩⟩, ⟨⟨true,16091765⟩,⟨true,16022751⟩⟩,
        ⟨⟨false,1792641⟩,⟨false,1801403⟩⟩, ⟨⟨true,173150⟩,⟨true,171769⟩⟩,
        ⟨⟨false,19471⟩,⟨false,19966⟩⟩, ⟨⟨true,2136⟩,⟨true,1740⟩⟩, ⟨⟨false,75⟩,⟨false,462⟩⟩,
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
    ⟨true, ⟨⟨false,3112255473780⟩,⟨false,3113578032163⟩⟩, [
        ⟨⟨false,3094712379360⟩,⟨false,3096041377212⟩⟩,
        ⟨⟨true,328222081792⟩,⟨true,327868857976⟩⟩,
        ⟨⟨false,34947472465⟩,⟨false,35009312245⟩⟩, ⟨⟨true,3756307711⟩,⟨true,3746917461⟩⟩,
        ⟨⟨false,403988925⟩,⟨false,405317037⟩⟩, ⟨⟨true,43971311⟩,⟨true,43791128⟩⟩,
        ⟨⟨false,4770904⟩,⟨false,4794729⟩⟩, ⟨⟨true,525369⟩,⟨true,522250⟩⟩,
        ⟨⟨false,57412⟩,⟨false,57841⟩⟩, ⟨⟨true,6411⟩,⟨true,6323⟩⟩,
        ⟨⟨false,678⟩,⟨false,733⟩⟩, ⟨⟨true,102⟩,⟨true,54⟩⟩], [
        ⟨⟨false,3112255473780⟩,⟨false,3113578032163⟩⟩,
        ⟨⟨true,330103731018⟩,⟨true,329749811833⟩⟩,
        ⟨⟨false,35150281379⟩,⟨false,35212354129⟩⟩, ⟨⟨true,3778335567⟩,⟨true,3768902001⟩⟩,
        ⟨⟨false,406384152⟩,⟨false,407719056⟩⟩, ⟨⟨true,44234502⟩,⟨true,44053341⟩⟩,
        ⟨⟨false,4799742⟩,⟨false,4823696⟩⟩, ⟨⟨true,528569⟩,⟨true,525431⟩⟩,
        ⟨⟨false,57764⟩,⟨false,58196⟩⟩, ⟨⟨true,6450⟩,⟨true,6361⟩⟩,
        ⟨⟨false,682⟩,⟨false,737⟩⟩, ⟨⟨true,104⟩,⟨true,54⟩⟩, ⟨⟨true,13⟩,⟨false,37⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,4743931778539⟩,⟨false,4745831945115⟩⟩, [
        ⟨⟨false,4721514388203⟩,⟨false,4723424322865⟩⟩,
        ⟨⟨true,453388337915⟩,⟨true,452877948190⟩⟩,
        ⟨⟨false,44666648011⟩,⟨false,44750228707⟩⟩, ⟨⟨true,4522831448⟩,⟨true,4510923451⟩⟩,
        ⟨⟨false,464663605⟩,⟨false,466260721⟩⟩, ⟨⟨true,48862974⟩,⟨true,48655274⟩⟩,
        ⟨⟨false,5164205⟩,⟨false,5190793⟩⟩, ⟨⟨true,557706⟩,⟨true,554285⟩⟩,
        ⟨⟨false,60021⟩,⟨false,60517⟩⟩, ⟨⟨true,6654⟩,⟨true,6514⟩⟩,
        ⟨⟨false,674⟩,⟨false,778⟩⟩, ⟨⟨true,134⟩,⟨true,38⟩⟩], [
        ⟨⟨false,4743931778539⟩,⟨false,4745831945115⟩⟩,
        ⟨⟨true,455653303005⟩,⟨true,455142071355⟩⟩,
        ⟨⟨false,44899887743⟩,⟨false,44983747670⟩⟩, ⟨⟨true,4547305613⟩,⟨true,4535347633⟩⟩,
        ⟨⟨false,467256112⟩,⟨false,468860808⟩⟩, ⟨⟨true,49142330⟩,⟨true,48933563⟩⟩,
        ⟨⟨false,5194357⟩,⟨false,5221092⟩⟩, ⟨⟨true,561014⟩,⟨true,557576⟩⟩,
        ⟨⟨false,60384⟩,⟨false,60882⟩⟩, ⟨⟨true,6695⟩,⟨true,6554⟩⟩,
        ⟨⟨false,678⟩,⟨false,782⟩⟩, ⟨⟨true,136⟩,⟨true,38⟩⟩, ⟨⟨true,29⟩,⟨false,69⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,5571470330923⟩,⟨false,5573605335300⟩⟩, [
        ⟨⟨false,5548089735099⟩,⟨false,5550235699713⟩⟩,
        ⟨⟨true,492691751008⟩,⟨true,492112473189⟩⟩,
        ⟨⟨false,46587354148⟩,⟨false,46677465876⟩⟩, ⟨⟨true,4619924772⟩,⟨true,4607513437⟩⟩,
        ⟨⟨false,469633366⟩,⟨false,471266244⟩⟩, ⟨⟨true,49126075⟩,⟨true,48915908⟩⟩,
        ⟨⟨false,5178079⟩,⟨false,5204859⟩⟩, ⟨⟨true,558490⟩,⟨true,555013⟩⟩,
        ⟨⟨false,60041⟩,⟨false,60585⟩⟩, ⟨⟨true,6686⟩,⟨true,6498⟩⟩,
        ⟨⟨false,658⟩,⟨false,810⟩⟩, ⟨⟨true,166⟩,⟨true,22⟩⟩], [
        ⟨⟨false,5571470330923⟩,⟨false,5573605335300⟩⟩,
        ⟨⟨true,495005184719⟩,⟨true,494425034748⟩⟩,
        ⟨⟨false,46823086173⟩,⟨false,46913483669⟩⟩, ⟨⟨true,4644530274⟩,⟨true,4632068339⟩⟩,
        ⟨⟨false,472232840⟩,⟨false,473873345⟩⟩, ⟨⟨true,49405812⟩,⟨true,49194573⟩⟩,
        ⟨⟨false,5208252⟩,⟨false,5235182⟩⟩, ⟨⟨true,561798⟩,⟨true,558305⟩⟩,
        ⟨⟨false,60404⟩,⟨false,60950⟩⟩, ⟨⟨true,6727⟩,⟨true,6538⟩⟩,
        ⟨⟨false,662⟩,⟨false,814⟩⟩, ⟨⟨true,168⟩,⟨true,22⟩⟩, ⟨⟨true,45⟩,⟨false,101⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,5977481366489⟩,⟨false,5979703377836⟩⟩, [
        ⟨⟨false,5954021348543⟩,⟨false,5956254498481⟩⟩,
        ⟨⟨true,499954261075⟩,⟨true,499344853203⟩⟩,
        ⟨⟨false,46745342966⟩,⟨false,46836760647⟩⟩, ⟨⟨true,4623762065⟩,⟨true,4611302224⟩⟩,
        ⟨⟨false,469729083⟩,⟨false,471363729⟩⟩, ⟨⟨true,49128658⟩,⟨true,48918393⟩⟩,
        ⟨⟨false,5178126⟩,⟨false,5204954⟩⟩, ⟨⟨true,558522⟩,⟨true,554997⟩⟩,
        ⟨⟨false,60025⟩,⟨false,60617⟩⟩, ⟨⟨true,6718⟩,⟨true,6482⟩⟩,
        ⟨⟨false,642⟩,⟨false,842⟩⟩, ⟨⟨true,198⟩,⟨true,6⟩⟩], [
        ⟨⟨false,5977481366489⟩,⟨false,5979703377836⟩⟩,
        ⟨⟨true,502269604220⟩,⟨true,501659318972⟩⟩,
        ⟨⟨false,46981123107⟩,⟨false,47072826939⟩⟩, ⟨⟨true,4648368842⟩,⟨true,4635858381⟩⟩,
        ⟨⟨false,472328592⟩,⟨false,473970865⟩⟩, ⟨⟨true,49408395⟩,⟨true,49197058⟩⟩,
        ⟨⟨false,5208299⟩,⟨false,5235277⟩⟩, ⟨⟨true,561830⟩,⟨true,558289⟩⟩,
        ⟨⟨false,60388⟩,⟨false,60982⟩⟩, ⟨⟨true,6759⟩,⟨true,6522⟩⟩,
        ⟨⟨false,646⟩,⟨false,846⟩⟩, ⟨⟨true,200⟩,⟨true,6⟩⟩, ⟨⟨true,61⟩,⟨false,133⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,6170174590546⟩,⟨false,6172439097399⟩⟩, [
        ⟨⟨false,6146693437696⟩,⟨false,6148969191248⟩⟩,
        ⟨⟨true,497635915146⟩,⟨true,497013103744⟩⟩,
        ⟨⟨false,46787335320⟩,⟨false,46879081798⟩⟩, ⟨⟨true,4622885823⟩,⟨true,4610415735⟩⟩,
        ⟨⟨false,469748817⟩,⟨false,471383830⟩⟩, ⟨⟨true,49128210⟩,⟨true,48917893⟩⟩,
        ⟨⟨false,5178118⟩,⟨false,5204994⟩⟩, ⟨⟨true,558539⟩,⟨true,554966⟩⟩,
        ⟨⟨false,60009⟩,⟨false,60649⟩⟩, ⟨⟨true,6735⟩,⟨true,6451⟩⟩,
        ⟨⟨false,626⟩,⟨false,874⟩⟩, ⟨⟨true,215⟩,⟨false,25⟩⟩], [
        ⟨⟨false,6170174590546⟩,⟨false,6172439097399⟩⟩,
        ⟨⟨true,499950816273⟩,⟨true,499327130055⟩⟩,
        ⟨⟨false,47023125423⟩,⟨false,47115158050⟩⟩, ⟨⟨true,4647492365⟩,⟨true,4634971653⟩⟩,
        ⟨⟨false,472348335⟩,⟨false,473990972⟩⟩, ⟨⟨true,49407947⟩,⟨true,49196558⟩⟩,
        ⟨⟨false,5208291⟩,⟨false,5235317⟩⟩, ⟨⟨true,561847⟩,⟨true,558258⟩⟩,
        ⟨⟨false,60372⟩,⟨false,61014⟩⟩, ⟨⟨true,6776⟩,⟨true,6491⟩⟩,
        ⟨⟨false,630⟩,⟨false,878⟩⟩, ⟨⟨true,217⟩,⟨false,25⟩⟩, ⟨⟨true,77⟩,⟨false,165⟩⟩,
        ⟨⟨true,145⟩,⟨false,95⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,6258639130277⟩,⟨false,6260932325661⟩⟩, [
        ⟨⟨false,6235075651794⟩,⟨false,6237380311216⟩⟩,
        ⟨⟨true,493904394233⟩,⟨true,493275433795⟩⟩,
        ⟨⟨false,46951440005⟩,⟨false,47043667185⟩⟩, ⟨⟨true,4615387243⟩,⟨true,4602886590⟩⟩,
        ⟨⟨false,470103330⟩,⟨false,471740390⟩⟩, ⟨⟨true,49110956⟩,⟨true,48900480⟩⟩,
        ⟨⟨false,5178958⟩,⟨false,5205886⟩⟩, ⟨⟨true,558519⟩,⟨true,554896⟩⟩,
        ⟨⟨false,59993⟩,⟨false,60681⟩⟩, ⟨⟨true,6751⟩,⟨true,6419⟩⟩,
        ⟨⟨false,610⟩,⟨false,906⟩⟩, ⟨⟨true,231⟩,⟨false,57⟩⟩], [
        ⟨⟨false,6258639130277⟩,⟨false,6260932325661⟩⟩,
        ⟨⟨true,496215533958⟩,⟨true,495585703323⟩⟩,
        ⟨⟨false,47187408029⟩,⟨false,47279921269⟩⟩, ⟨⟨true,4639985113⟩,⟨true,4627433832⟩⟩,
        ⟨⟨false,472703281⟩,⟨false,474347965⟩⟩, ⟨⟨true,49390674⟩,⟨true,49179124⟩⟩,
        ⟨⟨false,5209132⟩,⟨false,5236210⟩⟩, ⟨⟨true,561827⟩,⟨true,558188⟩⟩,
        ⟨⟨false,60356⟩,⟨false,61046⟩⟩, ⟨⟨true,6792⟩,⟨true,6459⟩⟩,
        ⟨⟨false,614⟩,⟨false,910⟩⟩, ⟨⟨true,233⟩,⟨false,57⟩⟩, ⟨⟨true,93⟩,⟨false,197⟩⟩,
        ⟨⟨true,161⟩,⟨false,127⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,6297927755967⟩,⟨false,6300237843908⟩⟩, [
        ⟨⟨false,6274259037555⟩,⟨false,6276580741012⟩⟩,
        ⟨⟨true,491057037546⟩,⟨true,490425141772⟩⟩,
        ⟨⟨false,47161271725⟩,⟨false,47253896536⟩⟩, ⟨⟨true,4599704502⟩,⟨true,4587162189⟩⟩,
        ⟨⟨false,471291650⟩,⟨false,472932721⟩⟩, ⟨⟨true,49019747⟩,⟨true,48808846⟩⟩,
        ⟨⟨false,5186029⟩,⟨false,5213038⟩⟩, ⟨⟨true,557983⟩,⟨true,554310⟩⟩,
        ⟨⟨false,60013⟩,⟨false,60749⟩⟩, ⟨⟨true,6767⟩,⟨true,6387⟩⟩,
        ⟨⟨false,594⟩,⟨false,938⟩⟩, ⟨⟨true,247⟩,⟨false,89⟩⟩], [
        ⟨⟨false,6297927755967⟩,⟨false,6300237843908⟩⟩,
        ⟨⟨true,493360311859⟩,⟨true,492727550269⟩⟩,
        ⟨⟨false,47397835745⟩,⟨false,47490746726⟩⟩, ⟨⟨true,4624256612⟩,⟨true,4611663628⟩⟩,
        ⟨⟨false,473895162⟩,⟨false,475543860⟩⟩, ⟨⟨true,49299185⟩,⟨true,49087210⟩⟩,
        ⟨⟨false,5216224⟩,⟨false,5243381⟩⟩, ⟨⟨true,561290⟩,⟨true,557601⟩⟩,
        ⟨⟨false,60376⟩,⟨false,61114⟩⟩, ⟨⟨true,6808⟩,⟨true,6427⟩⟩,
        ⟨⟨false,598⟩,⟨false,942⟩⟩, ⟨⟨true,249⟩,⟨false,89⟩⟩, ⟨⟨true,109⟩,⟨false,229⟩⟩,
        ⟨⟨true,177⟩,⟨false,159⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,6314807240724⟩,⟨false,6317126402012⟩⟩, [
        ⟨⟨false,6291047848910⟩,⟨false,6293378700727⟩⟩,
        ⟨⟨true,489321695729⟩,⟨true,488688183818⟩⟩,
        ⟨⟨false,47341910257⟩,⟨false,47434798650⟩⟩, ⟨⟨true,4580766968⟩,⟨true,4568185628⟩⟩,
        ⟨⟨false,473291215⟩,⟨false,474937527⟩⟩, ⟨⟨true,48807139⟩,⟨true,48595544⟩⟩,
        ⟨⟨false,5208773⟩,⟨false,5235908⟩⟩, ⟨⟨true,555553⟩,⟨true,551821⟩⟩,
        ⟨⟨false,60258⟩,⟨false,61044⟩⟩, ⟨⟨true,6763⟩,⟨true,6335⟩⟩,
        ⟨⟨false,578⟩,⟨false,970⟩⟩, ⟨⟨true,263⟩,⟨false,121⟩⟩], [
        ⟨⟨false,6314807240724⟩,⟨false,6317126402012⟩⟩,
        ⟨⟨true,491615463263⟩,⟨true,490981088714⟩⟩,
        ⟨⟨false,47579478037⟩,⟨false,47672652975⟩⟩, ⟨⟨true,4605212339⟩,⟨true,4592580236⟩⟩,
        ⟨⟨false,475906155⟩,⟨false,477560107⟩⟩, ⟨⟨true,49085342⟩,⟨true,48872676⟩⟩,
        ⟨⟨false,5239098⟩,⟨false,5266385⟩⟩, ⟨⟨true,558845⟩,⟨true,555102⟩⟩,
        ⟨⟨false,60623⟩,⟨false,61409⟩⟩, ⟨⟨true,6804⟩,⟨true,6375⟩⟩,
        ⟨⟨false,582⟩,⟨false,974⟩⟩, ⟨⟨true,265⟩,⟨false,121⟩⟩, ⟨⟨true,125⟩,⟨false,261⟩⟩,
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
        (hz : (⟨⟨true,169155635042⟩,⟨true,158583407852⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 2 bands d0 d1 θ :=
    enclose (p := 2) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,169155635042⟩,⟨true,158583407852⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA112) (ab := accB112)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z44B0
