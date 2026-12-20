import Discharge.CalEarly.P2Z39D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z39B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P2Z39D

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

private def midA : Iv := ⟨⟨false,14701264541709⟩,⟨false,14703343176871⟩⟩
private def halfA : Iv := ⟨⟨false,3796911841735⟩,⟨false,3796959659052⟩⟩
private def midB : Iv := ⟨⟨false,22507782920243⟩,⟨false,22509977395432⟩⟩
private def halfB : Iv := ⟨⟨false,4009606536796⟩,⟨false,4009674559514⟩⟩
private def midDiff : Iv := ⟨⟨true,7806634218562⟩,⟨true,7806518378533⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3888066402252⟩,⟨true,3888006695762⟩⟩,
    ⟨⟨false,129406703039⟩,⟨false,129407130064⟩⟩, ⟨⟨false,819156744⟩,⟨false,819254745⟩⟩,
    ⟨⟨true,15711729⟩,⟨true,15710705⟩⟩, ⟨⟨true,773894⟩,⟨true,773825⟩⟩,
    ⟨⟨false,14980⟩,⟨false,14986⟩⟩, ⟨⟨false,814⟩,⟨false,817⟩⟩, ⟨⟨true,10⟩,⟨true,8⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3888005774180⟩,⟨false,3888067356310⟩⟩,
    ⟨⟨false,131967940428⟩,⟨false,131968933303⟩⟩, ⟨⟨false,1171855733⟩,⟨false,1171953531⟩⟩,
    ⟨⟨true,13622961⟩,⟨true,13622828⟩⟩, ⟨⟨true,1040299⟩,⟨true,1040200⟩⟩,
    ⟨⟨false,10957⟩,⟨false,10961⟩⟩, ⟨⟨false,1345⟩,⟨false,1348⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1157253292490⟩,⟨false,1157581242426⟩⟩, [
        ⟨⟨false,1151035309526⟩,⟨false,1151366933656⟩⟩,
        ⟨⟨true,119142259964⟩,⟨true,119037092778⟩⟩,
        ⟨⟨false,12388580114⟩,⟨false,12407453317⟩⟩, ⟨⟨true,1300124906⟩,⟨true,1297260649⟩⟩,
        ⟨⟨false,136648335⟩,⟨false,137049702⟩⟩, ⟨⟨true,14529613⟩,⟨true,14475865⟩⟩,
        ⟨⟨false,1541792⟩,⟨false,1548812⟩⟩, ⟨⟨true,165965⟩,⟨true,165042⟩⟩,
        ⟨⟨false,17738⟩,⟨false,17883⟩⟩, ⟨⟨true,1957⟩,⟨true,1896⟩⟩,
        ⟨⟨false,184⟩,⟨false,233⟩⟩, ⟨⟨true,49⟩,⟨false,2⟩⟩], [
        ⟨⟨false,1157253292490⟩,⟨false,1157581242426⟩⟩,
        ⟨⟨true,119793454268⟩,⟨true,119688223305⟩⟩,
        ⟨⟨false,12457169681⟩,⟨false,12476099743⟩⟩, ⟨⟨true,1307402819⟩,⟨true,1304526916⟩⟩,
        ⟨⟨false,137422280⟩,⟨false,137825518⟩⟩, ⟨⟨true,14612741⟩,⟨true,14558720⟩⟩,
        ⟨⟨false,1550707⟩,⟨false,1557762⟩⟩, ⟨⟨true,166933⟩,⟨true,166007⟩⟩,
        ⟨⟨false,17843⟩,⟨false,17990⟩⟩, ⟨⟨true,1967⟩,⟨true,1908⟩⟩,
        ⟨⟨false,185⟩,⟨false,235⟩⟩, ⟨⟨true,49⟩,⟨false,2⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1955510762945⟩,⟨false,1956014137271⟩⟩, [
        ⟨⟨false,1947041247476⟩,⟨false,1947550412234⟩⟩,
        ⟨⟨true,178622459795⟩,⟨true,178454625808⟩⟩,
        ⟨⟨false,16878461636⟩,⟨false,16906166051⟩⟩, ⟨⟨true,1644386703⟩,⟨true,1640506977⟩⟩,
        ⟨⟨false,163176604⟩,⟨false,163684870⟩⟩, ⟨⟨true,16611428⟩,⟨true,16546927⟩⟩,
        ⟨⟨false,1704971⟩,⟨false,1713068⟩⟩, ⟨⟨true,179048⟩,⟨true,177995⟩⟩,
        ⟨⟨false,18754⟩,⟨false,18954⟩⟩, ⟨⟨true,2066⟩,⟨true,1956⟩⟩,
        ⟨⟨false,170⟩,⟨false,267⟩⟩, ⟨⟨true,81⟩,⟨false,18⟩⟩], [
        ⟨⟨false,1955510762945⟩,⟨false,1956014137271⟩⟩,
        ⟨⟨true,179445796610⟩,⟨true,179277887315⟩⟩,
        ⟨⟨false,16960354913⟩,⟨false,16988131431⟩⟩, ⟨⟨true,1652705654⟩,⟨true,1648811901⟩⟩,
        ⟨⟨false,164032395⟩,⟨false,164542816⟩⟩, ⟨⟨true,16701091⟩,⟨true,16636284⟩⟩,
        ⟨⟨false,1714405⟩,⟨false,1722544⟩⟩, ⟨⟨true,180059⟩,⟨true,179002⟩⟩,
        ⟨⟨false,18864⟩,⟨false,19064⟩⟩, ⟨⟨true,2076⟩,⟨true,1968⟩⟩,
        ⟨⟨false,171⟩,⟨false,269⟩⟩, ⟨⟨true,81⟩,⟨false,18⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2490003177650⟩,⟨false,2490590317369⟩⟩, [
        ⟨⟨false,2480956502800⟩,⟨false,2481550342927⟩⟩,
        ⟨⟨true,203045782131⟩,⟨true,202840622436⟩⟩,
        ⟨⟨false,18029398174⟩,⟨false,18060649842⟩⟩, ⟨⟨true,1700568681⟩,⟨true,1696420540⟩⟩,
        ⟨⟨false,165961119⟩,⟨false,166488025⟩⟩, ⟨⟨true,16754274⟩,⟨true,16688507⟩⟩,
        ⟨⟨false,1712278⟩,⟨false,1720493⟩⟩, ⟨⟨true,179461⟩,⟨true,178357⟩⟩,
        ⟨⟨false,18754⟩,⟨false,19002⟩⟩, ⟨⟨true,2098⟩,⟨true,1940⟩⟩,
        ⟨⟨false,154⟩,⟨false,299⟩⟩, ⟨⟨true,113⟩,⟨false,34⟩⟩], [
        ⟨⟨false,2490003177650⟩,⟨false,2490590317369⟩⟩,
        ⟨⟨true,203897163640⟩,⟨true,203691922506⟩⟩,
        ⟨⟨false,18112687787⟩,⟨false,18144014547⟩⟩, ⟨⟨true,1708958935⟩,⟨true,1704796470⟩⟩,
        ⟨⟨false,166820583⟩,⟨false,167349666⟩⟩, ⟨⟨true,16844132⟩,⟨true,16778057⟩⟩,
        ⟨⟨false,1721722⟩,⟨false,1729981⟩⟩, ⟨⟨true,180473⟩,⟨true,179364⟩⟩,
        ⟨⟨false,18864⟩,⟨false,19112⟩⟩, ⟨⟨true,2108⟩,⟨true,1952⟩⟩,
        ⟨⟨false,155⟩,⟨false,301⟩⟩, ⟨⟨true,113⟩,⟨false,34⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2837398567857⟩,⟨false,2838018455625⟩⟩, [
        ⟨⟨false,2828292008257⟩,⟨false,2828918763235⟩⟩,
        ⟨⟨true,208802676668⟩,⟨true,208575007781⟩⟩,
        ⟨⟨false,18148513957⟩,⟨false,18180705852⟩⟩, ⟨⟨true,1703343117⟩,⟨true,1699161412⟩⟩,
        ⟨⟨false,166027840⟩,⟨false,166555941⟩⟩, ⟨⟨true,16756019⟩,⟨true,16690174⟩⟩,
        ⟨⟨false,1712301⟩,⟨false,1720565⟩⟩, ⟨⟨true,179493⟩,⟨true,178341⟩⟩,
        ⟨⟨false,18738⟩,⟨false,19034⟩⟩, ⟨⟨true,2130⟩,⟨true,1924⟩⟩,
        ⟨⟨false,138⟩,⟨false,331⟩⟩, ⟨⟨true,145⟩,⟨false,50⟩⟩], [
        ⟨⟨false,2837398567857⟩,⟨false,2838018455625⟩⟩,
        ⟨⟨true,209655438698⟩,⟨true,209427685392⟩⟩,
        ⟨⟨false,18231837111⟩,⟨false,18264104345⟩⟩, ⟨⟨true,1711734228⟩,⟨true,1707538190⟩⟩,
        ⟨⟨false,166887326⟩,⟨false,167417605⟩⟩, ⟨⟨true,16845880⟩,⟨true,16779724⟩⟩,
        ⟨⟨false,1721745⟩,⟨false,1730053⟩⟩, ⟨⟨true,180505⟩,⟨true,179348⟩⟩,
        ⟨⟨false,18848⟩,⟨false,19144⟩⟩, ⟨⟨true,2140⟩,⟨true,1936⟩⟩,
        ⟨⟨false,139⟩,⟨false,333⟩⟩, ⟨⟨true,145⟩,⟨false,50⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,3056566097204⟩,⟨false,3057207473584⟩⟩, [
        ⟨⟨false,3047433659488⟩,⟨false,3048082020265⟩⟩,
        ⟨⟨true,206001957236⟩,⟨true,205760367303⟩⟩,
        ⟨⟨false,18199951072⟩,⟨false,18232534619⟩⟩, ⟨⟨true,1702264348⟩,⟨true,1698070069⟩⟩,
        ⟨⟨false,166052137⟩,⟨false,166580679⟩⟩, ⟨⟨true,16755465⟩,⟨true,16689565⟩⟩,
        ⟨⟨false,1712295⟩,⟨false,1720608⟩⟩, ⟨⟨true,179509⟩,⟨true,178309⟩⟩,
        ⟨⟨false,18722⟩,⟨false,19066⟩⟩, ⟨⟨true,2146⟩,⟨true,1892⟩⟩,
        ⟨⟨false,122⟩,⟨false,363⟩⟩, ⟨⟨true,161⟩,⟨false,82⟩⟩], [
        ⟨⟨false,3056566097204⟩,⟨false,3057207473584⟩⟩,
        ⟨⟨true,206854175035⟩,⟨true,206612503954⟩⟩,
        ⟨⟨false,18283286455⟩,⟨false,18315945405⟩⟩, ⟨⟨true,1710655170⟩,⟨true,1706446554⟩⟩,
        ⟨⟨false,166911630⟩,⟨false,167442351⟩⟩, ⟨⟨true,16845326⟩,⟨true,16779115⟩⟩,
        ⟨⟨false,1721739⟩,⟨false,1730096⟩⟩, ⟨⟨true,180521⟩,⟨true,179316⟩⟩,
        ⟨⟨false,18832⟩,⟨false,19176⟩⟩, ⟨⟨true,2156⟩,⟨true,1904⟩⟩,
        ⟨⟨false,123⟩,⟨false,365⟩⟩, ⟨⟨true,161⟩,⟨false,82⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩,
        ⟨⟨true,144⟩,⟨false,96⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,3190779384981⟩,⟨false,3191444843379⟩⟩, [
        ⟨⟨false,3181521639425⟩,⟨false,3182194388577⟩⟩,
        ⟨⟨true,200327536417⟩,⟨true,200077079555⟩⟩,
        ⟨⟨false,18449789086⟩,⟨false,18483045562⟩⟩, ⟨⟨true,1690858084⟩,⟨true,1686617297⟩⟩,
        ⟨⟨false,166589855⟩,⟨false,167121533⟩⟩, ⟨⟨true,16729421⟩,⟨true,16663291⟩⟩,
        ⟨⟨false,1713566⟩,⟨false,1721936⟩⟩, ⟨⟨true,179467⟩,⟨true,178219⟩⟩,
        ⟨⟨false,18706⟩,⟨false,19098⟩⟩, ⟨⟨true,2162⟩,⟨true,1860⟩⟩,
        ⟨⟨false,106⟩,⟨false,395⟩⟩, ⟨⟨true,177⟩,⟨false,114⟩⟩], [
        ⟨⟨false,3190779384981⟩,⟨false,3191444843379⟩⟩,
        ⟨⟨true,201174032143⟩,⟨true,200923502236⟩⟩,
        ⟨⟨false,18533394351⟩,⟨false,18566726071⟩⟩, ⟨⟨true,1699235832⟩,⟨true,1694980680⟩⟩,
        ⟨⟨false,167449995⟩,⟨false,167983855⟩⟩, ⟨⟨true,16819248⟩,⟨true,16752805⟩⟩,
        ⟨⟨false,1723014⟩,⟨false,1731425⟩⟩, ⟨⟨true,180479⟩,⟨true,179226⟩⟩,
        ⟨⟨false,18816⟩,⟨false,19208⟩⟩, ⟨⟨true,2172⟩,⟨true,1872⟩⟩,
        ⟨⟨false,107⟩,⟨false,397⟩⟩, ⟨⟨true,177⟩,⟨false,114⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩,
        ⟨⟨true,160⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,3270560200524⟩,⟨false,3271246575414⟩⟩, [
        ⟨⟨false,3261092481877⟩,⟨false,3261786443652⟩⟩,
        ⟨⟨true,194595634302⟩,⟨true,194339407711⟩⟩,
        ⟨⟨false,18868482071⟩,⟨false,18902486428⟩⟩, ⟨⟨true,1659851216⟩,⟨true,1655533915⟩⟩,
        ⟨⟨false,168916423⟩,⟨false,169455869⟩⟩, ⟨⟨true,16552671⟩,⟨true,16485742⟩⟩,
        ⟨⟨false,1727137⟩,⟨false,1735613⟩⟩, ⟨⟨true,178435⟩,⟨true,177133⟩⟩,
        ⟨⟨false,18765⟩,⟨false,19206⟩⟩, ⟨⟨true,2177⟩,⟨true,1827⟩⟩, ⟨⟨false,90⟩,⟨false,427⟩⟩,
        ⟨⟨true,193⟩,⟨false,146⟩⟩], [
        ⟨⟨false,3270560200524⟩,⟨false,3271246575414⟩⟩,
        ⟨⟨true,195426580989⟩,⟨true,195170289996⟩⟩,
        ⟨⟨false,18953254264⟩,⟨false,18987333865⟩⟩, ⟨⟨true,1668140286⟩,⟨true,1663808560⟩⟩,
        ⟨⟨false,169783378⟩,⟨false,170325023⟩⟩, ⟨⟨true,16641970⟩,⟨true,16574726⟩⟩,
        ⟨⟨false,1736627⟩,⟨false,1745147⟩⟩, ⟨⟨true,179444⟩,⟨true,178137⟩⟩,
        ⟨⟨false,18875⟩,⟨false,19316⟩⟩, ⟨⟨true,2187⟩,⟨true,1839⟩⟩, ⟨⟨false,91⟩,⟨false,429⟩⟩,
        ⟨⟨true,193⟩,⟨false,146⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩, ⟨⟨true,176⟩,⟨false,160⟩⟩,
        ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,3316594870216⟩,⟨false,3317297185949⟩⟩, [
        ⟨⟨false,3306886695154⟩,⟨false,3307596809285⟩⟩,
        ⟨⟨true,189928114488⟩,⟨true,189668092803⟩⟩,
        ⟨⟨false,19347555320⟩,⟨false,19382230783⟩⟩, ⟨⟨true,1610330813⟩,⟨true,1605917827⟩⟩,
        ⟨⟨false,174070948⟩,⟨false,174622927⟩⟩, ⟨⟨true,16012532⟩,⟨true,15943924⟩⟩,
        ⟨⟨false,1784100⟩,⟨false,1792818⟩⟩, ⟨⟨true,172409⟩,⟨true,171037⟩⟩,
        ⟨⟨false,19387⟩,⟨false,19877⟩⟩, ⟨⟨true,2130⟩,⟨true,1732⟩⟩, ⟨⟨false,75⟩,⟨false,460⟩⟩,
        ⟨⟨true,209⟩,⟨false,178⟩⟩], [
        ⟨⟨false,3316594870216⟩,⟨false,3317297185949⟩⟩,
        ⟨⟨true,190734206339⟩,⟨true,190474126202⟩⟩,
        ⟨⟨false,19434914734⟩,⟨false,19469666084⟩⟩, ⟨⟨true,1618348721⟩,⟨true,1613921136⟩⟩,
        ⟨⟨false,174966508⟩,⟨false,175520724⟩⟩, ⟨⟨true,16098794⟩,⟨true,16029864⟩⟩,
        ⟨⟨false,1793916⟩,⟨false,1802677⟩⟩, ⟨⟨true,173381⟩,⟨true,172004⟩⟩,
        ⟨⟨false,19501⟩,⟨false,19992⟩⟩, ⟨⟨true,2140⟩,⟨true,1744⟩⟩, ⟨⟨false,76⟩,⟨false,462⟩⟩,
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
    ⟨true, ⟨⟨false,3103973864580⟩,⟨false,3105291902474⟩⟩, [
        ⟨⟨false,3086497884200⟩,⟨false,3087822552345⟩⟩,
        ⟨⟨true,327157892862⟩,⟨true,326803954428⟩⟩,
        ⟨⟨false,34813474122⟩,⟨false,34875481829⟩⟩, ⟨⟨true,3739794174⟩,⟨true,3730379872⟩⟩,
        ⟨⟨false,401974448⟩,⟨false,403305370⟩⟩, ⟨⟨true,43728413⟩,⟨true,43547949⟩⟩,
        ⟨⟨false,4741738⟩,⟨false,4765578⟩⟩, ⟨⟨true,521884⟩,⟨true,518765⟩⟩,
        ⟨⟨false,56997⟩,⟨false,57425⟩⟩, ⟨⟨true,6362⟩,⟨true,6270⟩⟩,
        ⟨⟨false,672⟩,⟨false,727⟩⟩, ⟨⟨true,102⟩,⟨true,54⟩⟩], [
        ⟨⟨false,3103973864580⟩,⟨false,3105291902474⟩⟩,
        ⟨⟨true,329031241425⟩,⟨true,328676622462⟩⟩,
        ⟨⟨false,35015273452⟩,⟨false,35077512919⟩⟩, ⟨⟨true,3761700018⟩,⟨true,3752242510⟩⟩,
        ⟨⟨false,404355054⟩,⟨false,405692749⟩⟩, ⟨⟨true,43989856⟩,⟨true,43808414⟩⟩,
        ⟨⟨false,4770362⟩,⟨false,4794339⟩⟩, ⟨⟨true,525063⟩,⟨true,521925⟩⟩,
        ⟨⟨false,57347⟩,⟨false,57778⟩⟩, ⟨⟨true,6400⟩,⟨true,6314⟩⟩,
        ⟨⟨false,678⟩,⟨false,732⟩⟩, ⟨⟨true,103⟩,⟨true,54⟩⟩, ⟨⟨true,13⟩,⟨false,37⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,4732505526391⟩,⟨false,4734399504926⟩⟩, [
        ⟨⟨false,4710172271487⟩,⟨false,4712076279599⟩⟩,
        ⟨⟨true,451984234272⟩,⟨true,451472548272⟩⟩,
        ⟨⟨false,44498570974⟩,⟨false,44582402448⟩⟩, ⟨⟨true,4503062220⟩,⟨true,4491122139⟩⟩,
        ⟨⟨false,462344410⟩,⟨false,463944973⟩⟩, ⟨⟨true,48592102⟩,⟨true,48384080⟩⟩,
        ⟨⟨false,5132487⟩,⟨false,5159091⟩⟩, ⟨⟨true,553989⟩,⟨true,550570⟩⟩,
        ⟨⟨false,59587⟩,⟨false,60078⟩⟩, ⟨⟨true,6604⟩,⟨true,6461⟩⟩,
        ⟨⟨false,668⟩,⟨false,772⟩⟩, ⟨⟨true,134⟩,⟨true,38⟩⟩], [
        ⟨⟨false,4732505526391⟩,⟨false,4734399504926⟩⟩,
        ⟨⟨true,454239263427⟩,⟨true,453726754153⟩⟩,
        ⟨⟨false,44730648716⟩,⟨false,44814757977⟩⟩, ⟨⟨true,4527400335⟩,⟨true,4515410401⟩⟩,
        ⟨⟨false,464921015⟩,⟨false,466529141⟩⟩, ⟨⟨true,48869594⟩,⟨true,48660507⟩⟩,
        ⟨⟨false,5162421⟩,⟨false,5189172⟩⟩, ⟨⟨true,557277⟩,⟨true,553836⟩⟩,
        ⟨⟨false,59947⟩,⟨false,60441⟩⟩, ⟨⟨true,6643⟩,⟨true,6505⟩⟩,
        ⟨⟨false,674⟩,⟨false,777⟩⟩, ⟨⟨true,135⟩,⟨true,38⟩⟩, ⟨⟨true,29⟩,⟨false,69⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,5559065160714⟩,⟨false,5561193402647⟩⟩, [
        ⟨⟨false,5535772175442⟩,⟨false,5537911660785⟩⟩,
        ⟨⟨true,491192087578⟩,⟨true,490611136320⟩⟩,
        ⟨⟨false,46412297698⟩,⟨false,46502689616⟩⟩, ⟨⟨true,4599697157⟩,⟨true,4587252162⟩⟩,
        ⟨⟨false,467285122⟩,⟨false,468921508⟩⟩, ⟨⟨true,48853410⟩,⟨true,48642914⟩⟩,
        ⟨⟨false,5146251⟩,⟨false,5173049⟩⟩, ⟨⟨true,554765⟩,⟨true,551291⟩⟩,
        ⟨⟨false,59607⟩,⟨false,60146⟩⟩, ⟨⟨true,6636⟩,⟨true,6445⟩⟩,
        ⟨⟨false,652⟩,⟨false,804⟩⟩, ⟨⟨true,166⟩,⟨true,22⟩⟩], [
        ⟨⟨false,5559065160714⟩,⟨false,5561193402647⟩⟩,
        ⟨⟨true,493495355179⟩,⟨true,492913551150⟩⟩,
        ⟨⟨false,46646853227⟩,⟨false,46737529438⟩⟩, ⟨⟨true,4624165709⟩,⟨true,4611670246⟩⟩,
        ⟨⟨false,469868639⟩,⟨false,471512637⟩⟩, ⟨⟨true,49131275⟩,⟨true,48919718⟩⟩,
        ⟨⟨false,5176204⟩,⟨false,5203152⟩⟩, ⟨⟨true,558053⟩,⟨true,554557⟩⟩,
        ⟨⟨false,59967⟩,⟨false,60509⟩⟩, ⟨⟨true,6675⟩,⟨true,6489⟩⟩,
        ⟨⟨false,658⟩,⟨false,809⟩⟩, ⟨⟨true,167⟩,⟨true,22⟩⟩, ⟨⟨true,45⟩,⟨false,101⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,5964902429361⟩,⟨false,5967117487791⟩⟩, [
        ⟨⟨false,5941530475200⟩,⟨false,5943756958922⟩⟩,
        ⟨⟨true,498428048316⟩,⟨true,497816749292⟩⟩,
        ⟨⟨false,46569374581⟩,⟨false,46661076768⟩⟩, ⟨⟨true,4603505242⟩,⟨true,4591011716⟩⟩,
        ⟨⟨false,467379917⟩,⟨false,469018070⟩⟩, ⟨⟨true,48855964⟩,⟨true,48645370⟩⟩,
        ⟨⟨false,5146298⟩,⟨false,5173144⟩⟩, ⟨⟨true,554797⟩,⟨true,551275⟩⟩,
        ⟨⟨false,59591⟩,⟨false,60178⟩⟩, ⟨⟨true,6668⟩,⟨true,6429⟩⟩,
        ⟨⟨false,636⟩,⟨false,836⟩⟩, ⟨⟨true,198⟩,⟨true,6⟩⟩], [
        ⟨⟨false,5964902429361⟩,⟨false,5967117487791⟩⟩,
        ⟨⟨true,500733210706⟩,⟨true,500121053754⟩⟩,
        ⟨⟨false,46803977760⟩,⟨false,46895964631⟩⟩, ⟨⟨true,4627975054⟩,⟨true,4615431044⟩⟩,
        ⟨⟨false,469963468⟩,⟨false,471609233⟩⟩, ⟨⟨true,49133830⟩,⟨true,48922174⟩⟩,
        ⟨⟨false,5176251⟩,⟨false,5203247⟩⟩, ⟨⟨true,558085⟩,⟨true,554541⟩⟩,
        ⟨⟨false,59951⟩,⟨false,60541⟩⟩, ⟨⟨true,6707⟩,⟨true,6473⟩⟩,
        ⟨⟨false,642⟩,⟨false,841⟩⟩, ⟨⟨true,199⟩,⟨true,6⟩⟩, ⟨⟨true,61⟩,⟨false,133⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,6157660706291⟩,⟨false,6159918199586⟩⟩, [
        ⟨⟨false,6134267478859⟩,⟨false,6136536507617⟩⟩,
        ⟨⟨true,496098163943⟩,⟨true,495473344370⟩⟩,
        ⟨⟨false,46611639684⟩,⟨false,46703674418⟩⟩, ⟨⟨true,4602621726⟩,⟨true,4590117823⟩⟩,
        ⟨⟨false,467399853⟩,⟨false,469038376⟩⟩, ⟨⟨true,48855512⟩,⟨true,48644864⟩⟩,
        ⟨⟨false,5146290⟩,⟨false,5173184⟩⟩, ⟨⟨true,554814⟩,⟨true,551244⟩⟩,
        ⟨⟨false,59575⟩,⟨false,60210⟩⟩, ⟨⟨true,6685⟩,⟨true,6398⟩⟩,
        ⟨⟨false,620⟩,⟨false,868⟩⟩, ⟨⟨true,215⟩,⟨false,25⟩⟩], [
        ⟨⟨false,6157660706291⟩,⟨false,6159918199586⟩⟩,
        ⟨⟨true,498402880630⟩,⟨true,497777205716⟩⟩,
        ⟨⟨false,46846252925⟩,⟨false,46938572342⟩⟩, ⟨⟨true,4627091302⟩,⟨true,4614536911⟩⟩,
        ⟨⟨false,469983409⟩,⟨false,471629543⟩⟩, ⟨⟨true,49133378⟩,⟨true,48921668⟩⟩,
        ⟨⟨false,5176243⟩,⟨false,5203287⟩⟩, ⟨⟨true,558102⟩,⟨true,554510⟩⟩,
        ⟨⟨false,59935⟩,⟨false,60573⟩⟩, ⟨⟨true,6724⟩,⟨true,6442⟩⟩,
        ⟨⟨false,626⟩,⟨false,873⟩⟩, ⟨⟨true,216⟩,⟨false,25⟩⟩, ⟨⟨true,77⟩,⟨false,165⟩⟩,
        ⟨⟨true,145⟩,⟨false,95⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,6246223783039⟩,⟨false,6248509960084⟩⟩, [
        ⟨⟨false,6222747935523⟩,⟨false,6225045868120⟩⟩,
        ⟨⟨true,492357749152⟩,⟨true,491726720560⟩⟩,
        ⟨⟨false,46776327180⟩,⟨false,46868848286⟩⟩, ⟨⟨true,4595088432⟩,⟨true,4582553562⟩⟩,
        ⟨⟨false,467756364⟩,⟨false,469396961⟩⟩, ⟨⟨true,48838147⟩,⟨true,48627334⟩⟩,
        ⟨⟨false,5147134⟩,⟨false,5174085⟩⟩, ⟨⟨true,554792⟩,⟨true,551174⟩⟩,
        ⟨⟨false,59559⟩,⟨false,60242⟩⟩, ⟨⟨true,6701⟩,⟨true,6366⟩⟩,
        ⟨⟨false,604⟩,⟨false,900⟩⟩, ⟨⟨true,231⟩,⟨false,57⟩⟩], [
        ⟨⟨false,6246223783039⟩,⟨false,6248509960084⟩⟩,
        ⟨⟨true,494658686937⟩,⟨true,494026807681⟩⟩,
        ⟨⟨false,47011119354⟩,⟨false,47103925047⟩⟩, ⟨⟨true,4619549282⟩,⟨true,4606963917⟩⟩,
        ⟨⟨false,470340356⟩,⟨false,471988566⟩⟩, ⟨⟨true,49115991⟩,⟨true,48904118⟩⟩,
        ⟨⟨false,5177090⟩,⟨false,5204188⟩⟩, ⟨⟨true,558080⟩,⟨true,554440⟩⟩,
        ⟨⟨false,59919⟩,⟨false,60605⟩⟩, ⟨⟨true,6740⟩,⟨true,6410⟩⟩,
        ⟨⟨false,610⟩,⟨false,905⟩⟩, ⟨⟨true,232⟩,⟨false,57⟩⟩, ⟨⟨true,93⟩,⟨false,197⟩⟩,
        ⟨⟨true,161⟩,⟨false,127⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,6285587089089⟩,⟨false,6287890173460⟩⟩, [
        ⟨⟨false,6262005653595⟩,⟨false,6264320647088⟩⟩,
        ⟨⟨true,489502978312⟩,⟨true,488868984691⟩⟩,
        ⟨⟨false,46986849285⟩,⟨false,47079772516⟩⟩, ⟨⟨true,4579343655⟩,⟨true,4566766599⟩⟩,
        ⟨⟨false,468950154⟩,⟨false,470594815⟩⟩, ⟨⟨true,48746462⟩,⟨true,48535216⟩⟩,
        ⟨⟨false,5154246⟩,⟨false,5181278⟩⟩, ⟨⟨true,554253⟩,⟨true,550587⟩⟩,
        ⟨⟨false,59579⟩,⟨false,60310⟩⟩, ⟨⟨true,6717⟩,⟨true,6334⟩⟩,
        ⟨⟨false,588⟩,⟨false,932⟩⟩, ⟨⟨true,247⟩,⟨false,89⟩⟩], [
        ⟨⟨false,6285587089089⟩,⟨false,6287890173460⟩⟩,
        ⟨⟨true,491796019442⟩,⟨true,491161179611⟩⟩,
        ⟨⟨false,47222240206⟩,⟨false,47315448141⟩⟩, ⟨⟨true,4603758501⟩,⟨true,4591130916⟩⟩,
        ⟨⟨false,471537724⟩,⟨false,473190001⟩⟩, ⟨⟨true,49024024⟩,⟨true,48811721⟩⟩,
        ⟨⟨false,5184222⟩,⟨false,5211402⟩⟩, ⟨⟨true,557541⟩,⟨true,553852⟩⟩,
        ⟨⟨false,59939⟩,⟨false,60673⟩⟩, ⟨⟨true,6756⟩,⟨true,6378⟩⟩,
        ⟨⟨false,594⟩,⟨false,937⟩⟩, ⟨⟨true,248⟩,⟨false,89⟩⟩, ⟨⟨true,109⟩,⟨false,229⟩⟩,
        ⟨⟨true,177⟩,⟨false,159⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,6302512122925⟩,⟨false,6304824297239⟩⟩, [
        ⟨⟨false,6278839683546⟩,⟨false,6281163843268⟩⟩,
        ⟨⟨true,487762142657⟩,⟨true,487126518345⟩⟩,
        ⟨⟨false,47168143734⟩,⟨false,47261333523⟩⟩, ⟨⟨true,4560328683⟩,⟨true,4547712131⟩⟩,
        ⟨⟨false,470958794⟩,⟨false,472608766⟩⟩, ⟨⟨true,48532792⟩,⟨true,48320846⟩⟩,
        ⟨⟨false,5177112⟩,⟨false,5204271⟩⟩, ⟨⟨true,551809⟩,⟨true,548085⟩⟩,
        ⟨⟨false,59826⟩,⟨false,60605⟩⟩, ⟨⟨true,6713⟩,⟨true,6282⟩⟩,
        ⟨⟨false,572⟩,⟨false,964⟩⟩, ⟨⟨true,263⟩,⟨false,121⟩⟩], [
        ⟨⟨false,6302512122925⟩,⟨false,6304824297239⟩⟩,
        ⟨⟨true,490045638006⟩,⟨true,489409170724⟩⟩,
        ⟨⟨false,47404542986⟩,⟨false,47498017857⟩⟩, ⟨⟨true,4584636253⟩,⟨true,4571969082⟩⟩,
        ⟨⟨false,473557857⟩,⟨false,475215456⟩⟩, ⟨⟨true,48809115⟩,⟨true,48596111⟩⟩,
        ⟨⟨false,5207224⟩,⟨false,5234531⟩⟩, ⟨⟨true,555081⟩,⟨true,551334⟩⟩,
        ⟨⟨false,60186⟩,⟨false,60968⟩⟩, ⟨⟨true,6752⟩,⟨true,6326⟩⟩,
        ⟨⟨false,578⟩,⟨false,969⟩⟩, ⟨⟨true,264⟩,⟨false,121⟩⟩, ⟨⟨true,125⟩,⟨false,261⟩⟩,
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
        (hz : (⟨⟨true,264305679754⟩,⟨true,253733452564⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 2 bands d0 d1 θ :=
    enclose (p := 2) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,264305679754⟩,⟨true,253733452564⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA112) (ab := accB112)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z39B1
