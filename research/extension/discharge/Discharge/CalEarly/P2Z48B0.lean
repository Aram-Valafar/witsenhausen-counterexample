import Discharge.CalEarly.P2Z48D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z48B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P2Z48D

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

private def midA : Iv := ⟨⟨false,14736583748929⟩,⟨false,14738661944335⟩⟩
private def halfA : Iv := ⟨⟨false,3797720557043⟩,⟨false,3797768269889⟩⟩
private def midB : Iv := ⟨⟨false,22545063951939⟩,⟨false,22547257800981⟩⟩
private def halfB : Iv := ⟨⟨false,4010759645962⟩,⟨false,4010827586762⟩⟩
private def midDiff : Iv := ⟨⟨true,7808595856648⟩,⟨true,7808480203007⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3889082471588⟩,⟨true,3889022644651⟩⟩,
    ⟨⟨false,129413865848⟩,⟨false,129414290477⟩⟩, ⟨⟨false,820822232⟩,⟨false,820920187⟩⟩,
    ⟨⟨true,15694473⟩,⟨true,15693455⟩⟩, ⟨⟨true,774972⟩,⟨true,774903⟩⟩,
    ⟨⟨false,14951⟩,⟨false,14957⟩⟩, ⟨⟨false,816⟩,⟨false,819⟩⟩, ⟨⟨true,10⟩,⟨true,8⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3889022395623⟩,⟨false,3889082753092⟩⟩,
    ⟨⟨false,131984714331⟩,⟨false,131985704585⟩⟩, ⟨⟨false,1173516517⟩,⟨false,1173614275⟩⟩,
    ⟨⟨true,13620849⟩,⟨true,13620722⟩⟩, ⟨⟨true,1041877⟩,⟨true,1041779⟩⟩,
    ⟨⟨false,10944⟩,⟨false,10948⟩⟩, ⟨⟨false,1349⟩,⟨false,1352⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1162104832943⟩,⟨false,1162434486761⟩⟩, [
        ⟨⟨false,1155866363257⟩,⟨false,1156199714343⟩⟩,
        ⟨⟨true,119588423496⟩,⟨true,119482645388⟩⟩,
        ⟨⟨false,12429395629⟩,⟨false,12448372984⟩⟩, ⟨⟨true,1303838722⟩,⟨true,1300959836⟩⟩,
        ⟨⟨false,136978095⟩,⟨false,137381338⟩⟩, ⟨⟨true,14558490⟩,⟨true,14504509⟩⟩,
        ⟨⟨false,1544182⟩,⟨false,1551226⟩⟩, ⟨⟨true,166153⟩,⟨true,165228⟩⟩,
        ⟨⟨false,17751⟩,⟨false,17898⟩⟩, ⟨⟨true,1957⟩,⟨true,1896⟩⟩,
        ⟨⟨false,184⟩,⟨false,234⟩⟩, ⟨⟨true,49⟩,⟨false,2⟩⟩], [
        ⟨⟨false,1162104832943⟩,⟨false,1162434486761⟩⟩,
        ⟨⟨true,120241474686⟩,⟨true,120135632725⟩⟩,
        ⟨⟨false,12498150729⟩,⟨false,12517185175⟩⟩, ⟨⟨true,1311131061⟩,⟨true,1308240488⟩⟩,
        ⟨⟨false,137753240⟩,⟨false,138158359⟩⟩, ⟨⟨true,14641711⟩,⟨true,14587461⟩⟩,
        ⟨⟨false,1553103⟩,⟨false,1560182⟩⟩, ⟨⟨true,167123⟩,⟨true,166192⟩⟩,
        ⟨⟨false,17855⟩,⟨false,18003⟩⟩, ⟨⟨true,1968⟩,⟨true,1911⟩⟩,
        ⟨⟨false,185⟩,⟨false,235⟩⟩, ⟨⟨true,49⟩,⟨false,2⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1962774295244⟩,⟨false,1963280150244⟩⟩, [
        ⟨⟨false,1954280299016⟩,⟨false,1954791977284⟩⟩,
        ⟨⟨true,179210968989⟩,⟨true,179042219523⟩⟩,
        ⟨⟨false,16927232657⟩,⟨false,16955079126⟩⟩, ⟨⟨true,1648504813⟩,⟨true,1644606740⟩⟩,
        ⟨⟨false,163521584⟩,⟨false,164032054⟩⟩, ⟨⟨true,16640314⟩,⟨true,16575547⟩⟩,
        ⟨⟨false,1707268⟩,⟨false,1715390⟩⟩, ⟨⟨true,179223⟩,⟨true,178165⟩⟩,
        ⟨⟨false,18765⟩,⟨false,18968⟩⟩, ⟨⟨true,2066⟩,⟨true,1956⟩⟩,
        ⟨⟨false,170⟩,⟨false,268⟩⟩, ⟨⟨true,81⟩,⟨false,18⟩⟩], [
        ⟨⟨false,1962774295244⟩,⟨false,1963280150244⟩⟩,
        ⟨⟨true,180036363898⟩,⟨true,179867539067⟩⟩,
        ⟨⟨false,17009299125⟩,⟨false,17037217968⟩⟩, ⟨⟨true,1656838183⟩,⟨true,1652926042⟩⟩,
        ⟨⟨false,164378527⟩,⟨false,164891160⟩⟩, ⟨⟨true,16730060⟩,⟨true,16664998⟩⟩,
        ⟨⟨false,1716705⟩,⟨false,1724868⟩⟩, ⟨⟨true,180233⟩,⟨true,179173⟩⟩,
        ⟨⟨false,18870⟩,⟨false,19075⟩⟩, ⟨⟨true,2077⟩,⟨true,1971⟩⟩,
        ⟨⟨false,171⟩,⟨false,269⟩⟩, ⟨⟨true,81⟩,⟨false,18⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2498249937230⟩,⟨false,2498839890400⟩⟩, [
        ⟨⟨false,2489178891192⟩,⟨false,2489775580191⟩⟩,
        ⟨⟨true,203653655000⟩,⟨true,203447436196⟩⟩,
        ⟨⟨false,18077943965⟩,⟨false,18109347528⟩⟩, ⟨⟨true,1704624227⟩,⟨true,1700457270⟩⟩,
        ⟨⟨false,166300463⟩,⟨false,166829592⟩⟩, ⟨⟨true,16782752⟩,⟨true,16716717⟩⟩,
        ⟨⟨false,1714547⟩,⟨false,1722787⟩⟩, ⟨⟨true,179634⟩,⟨true,178523⟩⟩,
        ⟨⟨false,18765⟩,⟨false,19016⟩⟩, ⟨⟨true,2098⟩,⟨true,1940⟩⟩,
        ⟨⟨false,154⟩,⟨false,300⟩⟩, ⟨⟨true,113⟩,⟨false,34⟩⟩], [
        ⟨⟨false,2498249937230⟩,⟨false,2498839890400⟩⟩,
        ⟨⟨true,204507063151⟩,⟨true,204300762857⟩⟩,
        ⟨⟨false,18161403953⟩,⟨false,18192882887⟩⟩, ⟨⟨true,1713028695⟩,⟨true,1708847373⟩⟩,
        ⟨⟨false,167161067⟩,⟨false,167692380⟩⟩, ⟨⟨true,16872690⟩,⟨true,16806361⟩⟩,
        ⟨⟨false,1723995⟩,⟨false,1732277⟩⟩, ⟨⟨true,180644⟩,⟨true,179533⟩⟩,
        ⟨⟨false,18870⟩,⟨false,19123⟩⟩, ⟨⟨true,2109⟩,⟨true,1955⟩⟩,
        ⟨⟨false,155⟩,⟨false,301⟩⟩, ⟨⟨true,113⟩,⟨false,34⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2845869841395⟩,⟨false,2846492688868⟩⟩, [
        ⟨⟨false,2836739153673⟩,⟨false,2837368903593⟩⟩,
        ⟨⟨true,209397217450⟩,⟨true,209168428091⟩⟩,
        ⟨⟨false,18196573924⟩,⟨false,18228917725⟩⟩, ⟨⟨true,1707382775⟩,⟨true,1703182325⟩⟩,
        ⟨⟨false,166366688⟩,⟨false,166897005⟩⟩, ⟨⟨true,16784481⟩,⟨true,16718369⟩⟩,
        ⟨⟨false,1714570⟩,⟨false,1722858⟩⟩, ⟨⟨true,179666⟩,⟨true,178507⟩⟩,
        ⟨⟨false,18749⟩,⟨false,19048⟩⟩, ⟨⟨true,2130⟩,⟨true,1924⟩⟩,
        ⟨⟨false,138⟩,⟨false,332⟩⟩, ⟨⟨true,145⟩,⟨false,50⟩⟩], [
        ⟨⟨false,2845869841395⟩,⟨false,2846492688868⟩⟩,
        ⟨⟨true,210251998194⟩,⟨true,210023124362⟩⟩,
        ⟨⟨false,18280067203⟩,⟨false,18312486615⟩⟩, ⟨⟨true,1715788092⟩,⟨true,1711573265⟩⟩,
        ⟨⟨false,167227312⟩,⟨false,167759813⟩⟩, ⟨⟨true,16874419⟩,⟨true,16808013⟩⟩,
        ⟨⟨false,1724018⟩,⟨false,1732348⟩⟩, ⟨⟨true,180676⟩,⟨true,179517⟩⟩,
        ⟨⟨false,18854⟩,⟨false,19155⟩⟩, ⟨⟨true,2141⟩,⟨true,1939⟩⟩,
        ⟨⟨false,139⟩,⟨false,333⟩⟩, ⟨⟨true,145⟩,⟨false,50⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,3064915030309⟩,⟨false,3065559436195⟩⟩, [
        ⟨⟨false,3055758335326⟩,⟨false,3056409761842⟩⟩,
        ⟨⟨true,206586972225⟩,⟨true,206344241598⟩⟩,
        ⟨⟨false,18248267595⟩,⟨false,18281004414⟩⟩, ⟨⟨true,1706296677⟩,⟨true,1702083585⟩⟩,
        ⟨⟨false,166391194⟩,⟨false,166921957⟩⟩, ⟨⟨true,16783920⟩,⟨true,16717752⟩⟩,
        ⟨⟨false,1714565⟩,⟨false,1722901⟩⟩, ⟨⟨true,179682⟩,⟨true,178475⟩⟩,
        ⟨⟨false,18733⟩,⟨false,19080⟩⟩, ⟨⟨true,2146⟩,⟨true,1892⟩⟩,
        ⟨⟨false,122⟩,⟨false,364⟩⟩, ⟨⟨true,161⟩,⟨false,82⟩⟩], [
        ⟨⟨false,3064915030309⟩,⟨false,3065559436195⟩⟩,
        ⟨⟨true,207441205047⟩,⟨true,207198393233⟩⟩,
        ⟨⟨false,18331773209⟩,⟨false,18364585703⟩⟩, ⟨⟨true,1714701704⟩,⟨true,1710474232⟩⟩,
        ⟨⟨false,167251826⟩,⟨false,167784773⟩⟩, ⟨⟨true,16873858⟩,⟨true,16807396⟩⟩,
        ⟨⟨false,1724013⟩,⟨false,1732391⟩⟩, ⟨⟨true,180692⟩,⟨true,179485⟩⟩,
        ⟨⟨false,18838⟩,⟨false,19187⟩⟩, ⟨⟨true,2157⟩,⟨true,1907⟩⟩,
        ⟨⟨false,123⟩,⟨false,365⟩⟩, ⟨⟨true,161⟩,⟨false,82⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩,
        ⟨⟨true,144⟩,⟨false,96⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,3198890241701⟩,⟨false,3199558740757⟩⟩, [
        ⟨⟨false,3189608161602⟩,⟨false,3190283988213⟩⟩,
        ⟨⟨true,200915591097⟩,⟨true,200663993292⟩⟩,
        ⟨⟨false,18498258710⟩,⟨false,18531669503⟩⟩, ⟨⟨true,1694871128⟩,⟨true,1690611452⟩⟩,
        ⟨⟨false,166930369⟩,⟨false,167464280⟩⟩, ⟨⟨true,16757777⟩,⟨true,16691376⟩⟩,
        ⟨⟨false,1715842⟩,⟨false,1724236⟩⟩, ⟨⟨true,179640⟩,⟨true,178385⟩⟩,
        ⟨⟨false,18717⟩,⟨false,19112⟩⟩, ⟨⟨true,2162⟩,⟨true,1860⟩⟩,
        ⟨⟨false,106⟩,⟨false,396⟩⟩, ⟨⟨true,177⟩,⟨false,114⟩⟩], [
        ⟨⟨false,3198890241701⟩,⟨false,3199558740757⟩⟩,
        ⟨⟨true,201764092168⟩,⟨true,201512421291⟩⟩,
        ⟨⟨false,18582034938⟩,⟨false,18615521253⟩⟩, ⟨⟨true,1703263041⟩,⟨true,1698988938⟩⟩,
        ⟨⟨false,167791652⟩,⟨false,168327750⟩⟩, ⟨⟨true,16847683⟩,⟨true,16780988⟩⟩,
        ⟨⟨false,1725292⟩,⟨false,1733727⟩⟩, ⟨⟨true,180650⟩,⟨true,179395⟩⟩,
        ⟨⟨false,18822⟩,⟨false,19219⟩⟩, ⟨⟨true,2173⟩,⟨true,1875⟩⟩,
        ⟨⟨false,107⟩,⟨false,397⟩⟩, ⟨⟨true,177⟩,⟨false,114⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩,
        ⟨⟨true,160⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,3278431662718⟩,⟨false,3279121049695⟩⟩, [
        ⟨⟨false,3268939924462⟩,⟨false,3269636935102⟩⟩,
        ⟨⟨true,195196554161⟩,⟨true,194939195259⟩⟩,
        ⟨⟨false,18916322016⟩,⟨false,18950480437⟩⟩, ⟨⟨true,1663888462⟩,⟨true,1659552242⟩⟩,
        ⟨⟨false,169256772⟩,⟨false,169798453⟩⟩, ⟨⟨true,16580914⟩,⟨true,16513715⟩⟩,
        ⟨⟨false,1729431⟩,⟨false,1737932⟩⟩, ⟨⟨true,178606⟩,⟨true,177297⟩⟩,
        ⟨⟨false,18776⟩,⟨false,19220⟩⟩, ⟨⟨true,2177⟩,⟨true,1827⟩⟩, ⟨⟨false,90⟩,⟨false,428⟩⟩,
        ⟨⟨true,193⟩,⟨false,146⟩⟩], [
        ⟨⟨false,3278431662718⟩,⟨false,3279121049695⟩⟩,
        ⟨⟨true,196029518273⟩,⟨true,195772094937⟩⟩,
        ⟨⟨false,19001265091⟩,⟨false,19035499038⟩⟩, ⟨⟨true,1672191643⟩,⟨true,1667840928⟩⟩,
        ⟨⟨false,170124876⟩,⟨false,170668765⟩⟩, ⟨⟨true,16670292⟩,⟨true,16602796⟩⟩,
        ⟨⟨false,1738923⟩,⟨false,1747468⟩⟩, ⟨⟨true,179612⟩,⟨true,178303⟩⟩,
        ⟨⟨false,18882⟩,⟨false,19327⟩⟩, ⟨⟨true,2188⟩,⟨true,1842⟩⟩, ⟨⟨false,91⟩,⟨false,429⟩⟩,
        ⟨⟨true,193⟩,⟨false,146⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩, ⟨⟨true,176⟩,⟨false,160⟩⟩,
        ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,3324271213484⟩,⟨false,3324976494670⟩⟩, [
        ⟨⟨false,3314539769224⟩,⟨false,3315252885280⟩⟩,
        ⟨⟨true,190546216598⟩,⟨true,190285073784⟩⟩,
        ⟨⟨false,19393898061⟩,⟨false,19428726211⟩⟩, ⟨⟨true,1614495605⟩,⟨true,1610063820⟩⟩,
        ⟨⟨false,174400825⟩,⟨false,174955033⟩⟩, ⟨⟨true,16041578⟩,⟨true,15972703⟩⟩,
        ⟨⟨false,1786340⟩,⟨false,1795081⟩⟩, ⟨⟨true,172584⟩,⟨true,171201⟩⟩,
        ⟨⟨false,19397⟩,⟨false,19892⟩⟩, ⟨⟨true,2130⟩,⟨true,1732⟩⟩, ⟨⟨false,75⟩,⟨false,461⟩⟩,
        ⟨⟨true,209⟩,⟨false,178⟩⟩], [
        ⟨⟨false,3324271213484⟩,⟨false,3324976494670⟩⟩,
        ⟨⟨true,191354389715⟩,⟨true,191093188540⟩⟩,
        ⟨⟨false,19481423113⟩,⟨false,19516327433⟩⟩, ⟨⟨true,1622528031⟩,⟨true,1618081572⟩⟩,
        ⟨⟨false,175297508⟩,⟨false,175853957⟩⟩, ⟨⟨true,16127922⟩,⟨true,16058741⟩⟩,
        ⟨⟨false,1796158⟩,⟨false,1804944⟩⟩, ⟨⟨true,173554⟩,⟨true,172173⟩⟩,
        ⟨⟨false,19508⟩,⟨false,20003⟩⟩, ⟨⟨true,2141⟩,⟨true,1747⟩⟩, ⟨⟨false,76⟩,⟨false,462⟩⟩,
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
    ⟨true, ⟨⟨false,3119638885079⟩,⟨false,3120965477021⟩⟩, [
        ⟨⟨false,3102051781243⟩,⟨false,3103384650848⟩⟩,
        ⟨⟨true,329023127946⟩,⟨true,328670524434⟩⟩,
        ⟨⟨false,35035467573⟩,⟨false,35097140354⟩⟩, ⟨⟨true,3765984689⟩,⟨true,3756622175⟩⟩,
        ⟨⟨false,405064109⟩,⟨false,406388274⟩⟩, ⟨⟨true,44090430⟩,⟨true,43910765⟩⟩,
        ⟨⟨false,4784273⟩,⟨false,4808029⟩⟩, ⟨⟨true,526859⟩,⟨true,523748⟩⟩,
        ⟨⟨false,57581⟩,⟨false,58009⟩⟩, ⟨⟨true,6427⟩,⟨true,6341⟩⟩,
        ⟨⟨false,680⟩,⟨false,735⟩⟩, ⟨⟨true,104⟩,⟨true,54⟩⟩], [
        ⟨⟨false,3119638885079⟩,⟨false,3120965477021⟩⟩,
        ⟨⟨true,330909643533⟩,⟨true,330556332719⟩⟩,
        ⟨⟨false,35238814393⟩,⟨false,35300720892⟩⟩, ⟨⟨true,3788072435⟩,⟨true,3778666580⟩⟩,
        ⟨⟨false,407466024⟩,⟨false,408796985⟩⟩, ⟨⟨true,44354372⟩,⟨true,44173725⟩⟩,
        ⟨⟨false,4813191⟩,⟨false,4837083⟩⟩, ⟨⟨true,530072⟩,⟨true,526940⟩⟩,
        ⟨⟨false,57932⟩,⟨false,58362⟩⟩, ⟨⟨true,6468⟩,⟨true,6381⟩⟩,
        ⟨⟨false,685⟩,⟨false,740⟩⟩, ⟨⟨true,105⟩,⟨true,54⟩⟩, ⟨⟨true,13⟩,⟨false,37⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,4754116851025⟩,⟨false,4756022538365⟩⟩, [
        ⟨⟨false,4731646322408⟩,⟨false,4733561554817⟩⟩,
        ⟨⟨true,454414139815⟩,⟨true,453904874066⟩⟩,
        ⟨⟨false,44772972386⟩,⟨false,44856303521⟩⟩, ⟨⟨true,4534002631⟩,⟨true,4522131932⟩⟩,
        ⟨⟨false,465863116⟩,⟨false,467455301⟩⟩, ⟨⟨true,48992353⟩,⟨true,48785258⟩⟩,
        ⟨⟨false,5178436⟩,⟨false,5204954⟩⟩, ⟨⟨true,559268⟩,⟨true,555857⟩⟩,
        ⟨⟨false,60198⟩,⟨false,60692⟩⟩, ⟨⟨true,6671⟩,⟨true,6533⟩⟩,
        ⟨⟨false,676⟩,⟨false,780⟩⟩, ⟨⟨true,136⟩,⟨true,38⟩⟩], [
        ⟨⟨false,4754116851025⟩,⟨false,4756022538365⟩⟩,
        ⟨⟨true,456684723586⟩,⟨true,456174600907⟩⟩,
        ⟨⟨false,45006811987⟩,⟨false,45090423218⟩⟩, ⟨⟨true,4558541845⟩,⟨true,4546621145⟩⟩,
        ⟨⟨false,468462739⟩,⟨false,470062515⟩⟩, ⟨⟨true,49272496⟩,⟨true,49064330⟩⟩,
        ⟨⟨false,5208677⟩,⟨false,5235341⟩⟩, ⟨⟨true,562590⟩,⟨true,559160⟩⟩,
        ⟨⟨false,60556⟩,⟨false,61054⟩⟩, ⟨⟨true,6713⟩,⟨true,6574⟩⟩,
        ⟨⟨false,681⟩,⟨false,785⟩⟩, ⟨⟨true,137⟩,⟨true,38⟩⟩, ⟨⟨true,29⟩,⟨false,69⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,5582526952753⟩,⟨false,5584667989794⟩⟩, [
        ⟨⟨false,5559092019882⟩,⟨false,5561243774625⟩⟩,
        ⟨⟨true,493762805332⟩,⟨true,493184976943⟩⟩,
        ⟨⟨false,46696109169⟩,⟨false,46785940515⟩⟩, ⟨⟨true,4631225535⟩,⟨true,4618853702⟩⟩,
        ⟨⟨false,470840129⟩,⟨false,472467928⟩⟩, ⟨⟨true,49255850⟩,⟨true,49046296⟩⟩,
        ⟨⟨false,5192334⟩,⟨false,5219045⟩⟩, ⟨⟨true,560052⟩,⟨true,556586⟩⟩,
        ⟨⟨false,60218⟩,⟨false,60760⟩⟩, ⟨⟨true,6703⟩,⟨true,6517⟩⟩,
        ⟨⟨false,660⟩,⟨false,812⟩⟩, ⟨⟨true,168⟩,⟨true,22⟩⟩], [
        ⟨⟨false,5582526952753⟩,⟨false,5584667989794⟩⟩,
        ⟨⟨true,496081923409⟩,⟨true,495503207278⟩⟩,
        ⟨⟨false,46932444654⟩,⟨false,47022562634⟩⟩, ⟨⟨true,4655896287⟩,⟨true,4643473830⟩⟩,
        ⟨⟨false,473446727⟩,⟨false,475082173⟩⟩, ⟨⟨true,49536374⟩,⟨true,49325743⟩⟩,
        ⟨⟨false,5222594⟩,⟨false,5249451⟩⟩, ⟨⟨true,563375⟩,⟨true,559890⟩⟩,
        ⟨⟨false,60576⟩,⟨false,61122⟩⟩, ⟨⟨true,6745⟩,⟨true,6558⟩⟩,
        ⟨⟨false,665⟩,⟨false,817⟩⟩, ⟨⟨true,169⟩,⟨true,22⟩⟩, ⟨⟨true,45⟩,⟨false,101⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,5988692596532⟩,⟨false,5990920810192⟩⟩, [
        ⟨⟨false,5965178188020⟩,⟨false,5967417294034⟩⟩,
        ⟨⟨true,501029337785⟩,⟨true,500421566486⟩⟩,
        ⟨⟨false,46854211889⟩,⟨false,46945342786⟩⟩, ⟨⟨true,4635065805⟩,⟨true,4622645667⟩⟩,
        ⟨⟨false,470935935⟩,⟨false,472565499⟩⟩, ⟨⟨true,49258435⟩,⟨true,49048783⟩⟩,
        ⟨⟨false,5192381⟩,⟨false,5219140⟩⟩, ⟨⟨true,560084⟩,⟨true,556570⟩⟩,
        ⟨⟨false,60202⟩,⟨false,60792⟩⟩, ⟨⟨true,6735⟩,⟨true,6501⟩⟩,
        ⟨⟨false,644⟩,⟨false,844⟩⟩, ⟨⟨true,200⟩,⟨true,6⟩⟩], [
        ⟨⟨false,5988692596532⟩,⟨false,5990920810192⟩⟩,
        ⟨⟨true,503350366860⟩,⟨true,502741702547⟩⟩,
        ⟨⟨false,47090595531⟩,⟨false,47182013454⟩⟩, ⟨⟨true,4659737833⟩,⟨true,4647267051⟩⟩,
        ⟨⟨false,473542568⟩,⟨false,475179777⟩⟩, ⟨⟨true,49538960⟩,⟨true,49328230⟩⟩,
        ⟨⟨false,5222641⟩,⟨false,5249546⟩⟩, ⟨⟨true,563407⟩,⟨true,559874⟩⟩,
        ⟨⟨false,60560⟩,⟨false,61154⟩⟩, ⟨⟨true,6777⟩,⟨true,6542⟩⟩,
        ⟨⟨false,649⟩,⟨false,849⟩⟩, ⟨⟨true,201⟩,⟨true,6⟩⟩, ⟨⟨true,61⟩,⟨false,133⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,6181327995556⟩,⟨false,6183598758692⟩⟩, [
        ⟨⟨false,6157792462257⟩,⟨false,6160074224641⟩⟩,
        ⟨⟨true,498711945455⟩,⟨true,498090870766⟩⟩,
        ⟨⟨false,46896186475⟩,⟨false,46987643661⟩⟩, ⟨⟨true,4634189921⟩,⟨true,4621759608⟩⟩,
        ⟨⟨false,470955662⟩,⟨false,472585591⟩⟩, ⟨⟨true,49257988⟩,⟨true,49048283⟩⟩,
        ⟨⟨false,5192373⟩,⟨false,5219180⟩⟩, ⟨⟨true,560101⟩,⟨true,556539⟩⟩,
        ⟨⟨false,60186⟩,⟨false,60824⟩⟩, ⟨⟨true,6752⟩,⟨true,6470⟩⟩,
        ⟨⟨false,628⟩,⟨false,876⟩⟩, ⟨⟨true,217⟩,⟨false,25⟩⟩], [
        ⟨⟨false,6181327995556⟩,⟨false,6183598758692⟩⟩,
        ⟨⟨true,501032532718⟩,⟨true,500410567558⟩⟩,
        ⟨⟨false,47132580074⟩,⟨false,47224324288⟩⟩, ⟨⟨true,4658861713⟩,⟨true,4646380757⟩⟩,
        ⟨⟨false,473562300⟩,⟨false,475199875⟩⟩, ⟨⟨true,49538512⟩,⟨true,49327730⟩⟩,
        ⟨⟨false,5222633⟩,⟨false,5249586⟩⟩, ⟨⟨true,563424⟩,⟨true,559843⟩⟩,
        ⟨⟨false,60544⟩,⟨false,61186⟩⟩, ⟨⟨true,6794⟩,⟨true,6511⟩⟩,
        ⟨⟨false,633⟩,⟨false,881⟩⟩, ⟨⟨true,218⟩,⟨false,25⟩⟩, ⟨⟨true,77⟩,⟨false,165⟩⟩,
        ⟨⟨true,145⟩,⟨false,95⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,6269705002363⟩,⟨false,6272004458277⟩⟩, [
        ⟨⟨false,6246087224304⟩,⟨false,6248397894710⟩⟩,
        ⟨⟨true,494984064114⟩,⟨true,494356891547⟩⟩,
        ⟨⟨false,47060133701⟩,⟨false,47152067363⟩⟩, ⟨⟨true,4626698387⟩,⟨true,4614237789⟩⟩,
        ⟨⟨false,471309850⟩,⟨false,472941809⟩⟩, ⟨⟨true,49240752⟩,⟨true,49030884⟩⟩,
        ⟨⟨false,5193212⟩,⟨false,5220072⟩⟩, ⟨⟨true,560081⟩,⟨true,556469⟩⟩,
        ⟨⟨false,60170⟩,⟨false,60856⟩⟩, ⟨⟨true,6768⟩,⟨true,6438⟩⟩,
        ⟨⟨false,612⟩,⟨false,908⟩⟩, ⟨⟨true,233⟩,⟨false,57⟩⟩], [
        ⟨⟨false,6269705002363⟩,⟨false,6272004458277⟩⟩,
        ⟨⟨true,497300893594⟩,⟨true,496672835126⟩⟩,
        ⟨⟨false,47296705056⟩,⟨false,47388925655⟩⟩, ⟨⟨true,4651361517⟩,⟨true,4638850273⟩⟩,
        ⟨⟨false,473916921⟩,⟨false,475556526⟩⟩, ⟨⟨true,49521252⟩,⟨true,49310311⟩⟩,
        ⟨⟨false,5223473⟩,⟨false,5250478⟩⟩, ⟨⟨true,563404⟩,⟨true,559773⟩⟩,
        ⟨⟨false,60528⟩,⟨false,61218⟩⟩, ⟨⟨true,6810⟩,⟨true,6479⟩⟩,
        ⟨⟨false,617⟩,⟨false,913⟩⟩, ⟨⟨true,234⟩,⟨false,57⟩⟩, ⟨⟨true,93⟩,⟨false,197⟩⟩,
        ⟨⟨true,161⟩,⟨false,127⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,6308927335595⟩,⟨false,6311243670951⟩⟩, [
        ⟨⟨false,6285204488824⟩,⟨false,6287532188450⟩⟩,
        ⟨⟨true,492141406453⟩,⟨true,491511323540⟩⟩,
        ⟨⟨false,47269626927⟩,⟨false,47361954663⟩⟩, ⟨⟨true,4611040355⟩,⟨true,4598538477⟩⟩,
        ⟨⟨false,472496346⟩,⟨false,474132278⟩⟩, ⟨⟨true,49149678⟩,⟨true,48939389⟩⟩,
        ⟨⟨false,5200272⟩,⟨false,5227213⟩⟩, ⟨⟨true,559546⟩,⟨true,555884⟩⟩,
        ⟨⟨false,60189⟩,⟨false,60924⟩⟩, ⟨⟨true,6784⟩,⟨true,6406⟩⟩,
        ⟨⟨false,596⟩,⟨false,940⟩⟩, ⟨⟨true,249⟩,⟨false,89⟩⟩], [
        ⟨⟨false,6308927335595⟩,⟨false,6311243670951⟩⟩,
        ⟨⟨true,494450383025⟩,⟨true,493819418524⟩⟩,
        ⟨⟨false,47506793353⟩,⟨false,47599408141⟩⟩, ⟨⟨true,4635657793⟩,⟨true,4623105230⟩⟩,
        ⟨⟨false,475106969⟩,⟨false,476750551⟩⟩, ⟨⟨true,49429900⟩,⟨true,49218535⟩⟩,
        ⟨⟨false,5230554⟩,⟨false,5257639⟩⟩, ⟨⟨true,562867⟩,⟨true,559186⟩⟩,
        ⟨⟨false,60548⟩,⟨false,61286⟩⟩, ⟨⟨true,6826⟩,⟨true,6447⟩⟩,
        ⟨⟨false,601⟩,⟨false,945⟩⟩, ⟨⟨true,250⟩,⟨false,89⟩⟩, ⟨⟨true,109⟩,⟨false,229⟩⟩,
        ⟨⟨true,177⟩,⟨false,159⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,6325766417259⟩,⟨false,6328091811238⟩⟩, [
        ⟨⟨false,6301953106321⟩,⟨false,6304289938513⟩⟩,
        ⟨⟨true,490410135818⟩,⟨true,489778448770⟩⟩,
        ⟨⟨false,47449850373⟩,⟨false,47542439276⟩⟩, ⟨⟨true,4592145428⟩,⟨true,4579604890⟩⟩,
        ⟨⟨false,474491507⟩,⟨false,476132631⟩⟩, ⟨⟨true,48937527⟩,⟨true,48726554⟩⟩,
        ⟨⟨false,5222967⟩,⟨false,5250035⟩⟩, ⟨⟨true,557121⟩,⟨true,553402⟩⟩,
        ⟨⟨false,60434⟩,⟨false,61219⟩⟩, ⟨⟨true,6780⟩,⟨true,6354⟩⟩,
        ⟨⟨false,580⟩,⟨false,972⟩⟩, ⟨⟨true,265⟩,⟨false,121⟩⟩], [
        ⟨⟨false,6325766417259⟩,⟨false,6328091811238⟩⟩,
        ⟨⟨true,492709627092⟩,⟨true,492077061580⟩⟩,
        ⟨⟨false,47688018337⟩,⟨false,47780894674⟩⟩, ⟨⟨true,4616656358⟩,⟨true,4604065040⟩⟩,
        ⟨⟨false,477113533⟩,⟨false,478762323⟩⟩, ⟨⟨true,49216519⟩,⟨true,49004469⟩⟩,
        ⟨⟨false,5253380⟩,⟨false,5280594⟩⟩, ⟨⟨true,560426⟩,⟨true,556689⟩⟩,
        ⟨⟨false,60795⟩,⟨false,61581⟩⟩, ⟨⟨true,6822⟩,⟨true,6395⟩⟩,
        ⟨⟨false,585⟩,⟨false,977⟩⟩, ⟨⟨true,266⟩,⟨false,121⟩⟩, ⟨⟨true,125⟩,⟨false,261⟩⟩,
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
        (hz : (⟨⟨true,84577817521⟩,⟨true,74005590331⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 2 bands d0 d1 θ :=
    enclose (p := 2) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,84577817521⟩,⟨true,74005590331⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA112) (ab := accB112)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z48B0
