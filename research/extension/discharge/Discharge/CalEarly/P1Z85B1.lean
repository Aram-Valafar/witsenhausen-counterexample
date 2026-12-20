import Discharge.CalEarly.P1Z85D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z85B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P1Z85D

set_option maxHeartbeats 4000000
set_option maxRecDepth 12000
set_option Elab.async false

private def grid : List SN := [
    ⟨true,1099511627776⟩, ⟨true,1065151889408⟩, ⟨true,1030792151040⟩, ⟨true,996432412672⟩,
    ⟨true,962072674304⟩, ⟨true,927712935936⟩, ⟨true,893353197568⟩, ⟨true,858993459200⟩,
    ⟨true,824633720832⟩, ⟨true,790273982464⟩, ⟨true,755914244096⟩, ⟨true,721554505728⟩,
    ⟨true,687194767360⟩, ⟨true,652835028992⟩, ⟨true,618475290624⟩, ⟨true,584115552256⟩,
    ⟨true,549755813888⟩, ⟨true,515396075520⟩, ⟨true,481036337152⟩, ⟨true,446676598784⟩,
    ⟨true,412316860416⟩, ⟨true,377957122048⟩, ⟨true,343597383680⟩, ⟨true,309237645312⟩,
    ⟨true,274877906944⟩, ⟨true,240518168576⟩, ⟨true,206158430208⟩, ⟨true,171798691840⟩,
    ⟨true,137438953472⟩, ⟨true,103079215104⟩, ⟨true,68719476736⟩, ⟨true,34359738368⟩,
    ⟨false,0⟩, ⟨false,34359738368⟩, ⟨false,68719476736⟩, ⟨false,103079215104⟩,
    ⟨false,137438953472⟩, ⟨false,171798691840⟩, ⟨false,206158430208⟩, ⟨false,240518168576⟩,
    ⟨false,274877906944⟩, ⟨false,309237645312⟩, ⟨false,343597383680⟩, ⟨false,377957122048⟩,
    ⟨false,412316860416⟩, ⟨false,446676598784⟩, ⟨false,481036337152⟩, ⟨false,515396075520⟩,
    ⟨false,549755813888⟩, ⟨false,584115552256⟩, ⟨false,618475290624⟩, ⟨false,652835028992⟩,
    ⟨false,687194767360⟩, ⟨false,721554505728⟩, ⟨false,755914244096⟩, ⟨false,790273982464⟩,
    ⟨false,824633720832⟩, ⟨false,858993459200⟩, ⟨false,893353197568⟩, ⟨false,927712935936⟩,
    ⟨false,962072674304⟩, ⟨false,996432412672⟩, ⟨false,1030792151040⟩,
    ⟨false,1065151889408⟩, ⟨false,1099511627776⟩]

private def midA : Iv := ⟨⟨false,7475498336354⟩,⟨false,7476313897982⟩⟩
private def halfA : Iv := ⟨⟨false,3668576952369⟩,⟨false,3668586961301⟩⟩
private def midB : Iv := ⟨⟨false,14946638066070⟩,⟨false,14947483234301⟩⟩
private def halfB : Iv := ⟨⟨false,3802562777343⟩,⟨false,3802582375023⟩⟩
private def midDiff : Iv := ⟨⟨true,7471169336322⟩,⟨true,7471139729714⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3711323166444⟩,⟨true,3711306095576⟩⟩,
    ⟨⟨false,128648835785⟩,⟨false,128648859397⟩⟩, ⟨⟨false,448358656⟩,⟨false,448404737⟩⟩,
    ⟨⟨true,20108037⟩,⟨true,20107522⟩⟩, ⟨⟨true,495832⟩,⟨true,495782⟩⟩,
    ⟨⟨false,23520⟩,⟨false,23526⟩⟩, ⟨⟨false,539⟩,⟨false,543⟩⟩, ⟨⟨true,15⟩,⟨true,13⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3711306647439⟩,⟨false,3711322618038⟩⟩,
    ⟨⟨false,129457263426⟩,⟨false,129457440861⟩⟩, ⟨⟨false,830705047⟩,⟨false,830744936⟩⟩,
    ⟨⟨true,15593241⟩,⟨true,15592817⟩⟩, ⟨⟨true,781334⟩,⟨true,781302⟩⟩,
    ⟨⟨false,14782⟩,⟨false,14788⟩⟩, ⟨⟨false,826⟩,⟨false,829⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,956768091047⟩,⟨false,956852154568⟩⟩, [
        ⟨⟨false,952848464153⟩,⟨false,952935322369⟩⟩,
        ⟨⟨true,84866567423⟩,⟨true,84835669956⟩⟩, ⟨⟨false,7814776902⟩,⟨false,7821889240⟩⟩,
        ⟨⟨true,743156234⟩,⟨true,741913584⟩⟩, ⟨⟨false,72286774⟩,⟨false,72477752⟩⟩,
        ⟨⟨true,7226222⟩,⟨true,7198798⟩⟩, ⟨⟨false,730055⟩,⟨false,733863⟩⟩,
        ⟨⟨true,75688⟩,⟨true,75145⟩⟩, ⟨⟨false,7822⟩,⟨false,7918⟩⟩, ⟨⟨true,857⟩,⟨true,806⟩⟩,
        ⟨⟨false,65⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,10⟩⟩], [
        ⟨⟨false,956768091047⟩,⟨false,956852154568⟩⟩,
        ⟨⟨true,85238910921⟩,⟨true,85207667616⟩⟩, ⟨⟨false,7851026339⟩,⟨false,7858205383⟩⟩,
        ⟨⟨true,746777225⟩,⟨true,745523991⟩⟩, ⟨⟨false,72652970⟩,⟨false,72845486⟩⟩,
        ⟨⟨true,7264141⟩,⟨true,7236506⟩⟩, ⟨⟨false,733986⟩,⟨false,737821⟩⟩,
        ⟨⟨true,76104⟩,⟨true,75563⟩⟩, ⟨⟨false,7862⟩,⟨false,7966⟩⟩, ⟨⟨true,860⟩,⟨true,809⟩⟩,
        ⟨⟨false,65⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,10⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1638291864420⟩,⟨false,1638405160438⟩⟩, [
        ⟨⟨false,1633939077899⟩,⟨false,1634054463046⟩⟩,
        ⟨⟨true,106343581344⟩,⟨true,106290793804⟩⟩, ⟨⟨false,8679891506⟩,⟨false,8689901402⟩⟩,
        ⟨⟨true,782118985⟩,⟨true,780640983⟩⟩, ⟨⟨false,74123014⟩,⟨false,74331712⟩⟩,
        ⟨⟨true,7317817⟩,⟨true,7289081⟩⟩, ⟨⟨false,734592⟩,⟨false,738527⟩⟩,
        ⟨⟨true,75952⟩,⟨true,75360⟩⟩, ⟨⟨false,7815⟩,⟨false,7959⟩⟩, ⟨⟨true,889⟩,⟨true,790⟩⟩,
        ⟨⟨false,49⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,26⟩⟩], [
        ⟨⟨false,1638291864420⟩,⟨false,1638405160438⟩⟩,
        ⟨⟨true,106735398789⟩,⟨true,106682185334⟩⟩, ⟨⟨false,8717060680⟩,⟨false,8727144055⟩⟩,
        ⟨⟨true,785785735⟩,⟨true,784296627⟩⟩, ⟨⟨false,74491491⟩,⟨false,74701766⟩⟩,
        ⟨⟨true,7355856⟩,⟨true,7326905⟩⟩, ⟨⟨false,738529⟩,⟨false,742492⟩⟩,
        ⟨⟨true,76369⟩,⟨true,75778⟩⟩, ⟨⟨false,7855⟩,⟨false,8007⟩⟩, ⟨⟨true,892⟩,⟨true,793⟩⟩,
        ⟨⟨false,49⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,26⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2073034784037⟩,⟨false,2073179501316⟩⟩, [
        ⟨⟨false,2068468835932⟩,⟨false,2068615573908⟩⟩,
        ⟨⟨true,94859956855⟩,⟨true,94792022453⟩⟩, ⟨⟨false,9105589433⟩,⟨false,9116572641⟩⟩,
        ⟨⟨true,764053958⟩,⟨true,762492789⟩⟩, ⟨⟨false,74947673⟩,⟨false,75162801⟩⟩,
        ⟨⟨true,7278441⟩,⟨true,7249201⟩⟩, ⟨⟨false,736515⟩,⟨false,740518⟩⟩,
        ⟨⟨true,75874⟩,⟨true,75234⟩⟩, ⟨⟨false,7802⟩,⟨false,7994⟩⟩, ⟨⟨true,905⟩,⟨true,758⟩⟩,
        ⟨⟨false,33⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,58⟩⟩], [
        ⟨⟨false,2073034784037⟩,⟨false,2073179501316⟩⟩,
        ⟨⟨true,95242699973⟩,⟨true,95174371790⟩⟩, ⟨⟨false,9143171842⟩,⟨false,9154230423⟩⟩,
        ⟨⟨true,767700961⟩,⟨true,766128530⟩⟩, ⟨⟨false,75317126⟩,⟨false,75533841⟩⟩,
        ⟨⟨true,7316429⟩,⟨true,7286975⟩⟩, ⟨⟨false,740454⟩,⟨false,744488⟩⟩,
        ⟨⟨true,76291⟩,⟨true,75652⟩⟩, ⟨⟨false,7842⟩,⟨false,8042⟩⟩, ⟨⟨true,908⟩,⟨true,761⟩⟩,
        ⟨⟨false,33⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,58⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2321383254830⟩,⟨false,2321568838814⟩⟩, [
        ⟨⟨false,2315890743027⟩,⟨false,2316078765579⟩⟩,
        ⟨⟨true,73885690970⟩,⟨true,73808030961⟩⟩, ⟨⟨false,10953735739⟩,⟨false,10965867480⟩⟩,
        ⟨⟨true,595252847⟩,⟨true,593546292⟩⟩, ⟨⟨false,90865287⟩,⟨false,91105775⟩⟩,
        ⟨⟨true,5735155⟩,⟨true,5701939⟩⟩, ⟨⟨false,889697⟩,⟨false,894305⟩⟩,
        ⟨⟨true,60380⟩,⟨true,59630⟩⟩, ⟨⟨false,9378⟩,⟨false,9622⟩⟩, ⟨⟨true,763⟩,⟨true,567⟩⟩,
        ⟨⟨false,29⟩,⟨false,223⟩⟩, ⟨⟨true,102⟩,⟨false,90⟩⟩], [
        ⟨⟨false,2321383254830⟩,⟨false,2321568838814⟩⟩,
        ⟨⟨true,74183791119⟩,⟨true,74105762502⟩⟩, ⟨⟨false,10999305176⟩,⟨false,11011506967⟩⟩,
        ⟨⟨true,598125577⟩,⟨true,596407136⟩⟩, ⟨⟨false,91311594⟩,⟨false,91553849⟩⟩,
        ⟨⟨true,5765366⟩,⟨true,5731901⟩⟩, ⟨⟨false,894438⟩,⟨false,899084⟩⟩,
        ⟨⟨true,60714⟩,⟨true,59961⟩⟩, ⟨⟨false,9428⟩,⟨false,9678⟩⟩, ⟨⟨true,766⟩,⟨true,570⟩⟩,
        ⟨⟨false,29⟩,⟨false,223⟩⟩, ⟨⟨true,102⟩,⟨false,90⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,96⟩,⟨false,96⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 (grid.drop 48) = accA48 := by
    decide +kernel

private theorem integralA :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R BandAcc.zero (grid.drop 0) = accA48 :=
    joinBand grid 0 stepA0 <|
    joinBand grid 16 stepA16 <|
    joinBand grid 32 stepA32 <|
    stepA48

private def accB0 : BandAcc :=
    ⟨true, ⟨⟨false,2006409161328⟩,⟨false,2006897070705⟩⟩, [
        ⟨⟨false,1997714726120⟩,⟨false,1998196375315⟩⟩,
        ⟨⟨true,183376658309⟩,⟨true,183244981952⟩⟩,
        ⟨⟨false,17340652396⟩,⟨false,17365469071⟩⟩, ⟨⟨true,1689857286⟩,⟨true,1685885579⟩⟩,
        ⟨⟨false,167695487⟩,⟨false,168279485⟩⟩, ⟨⟨true,17083680⟩,⟨true,17001867⟩⟩,
        ⟨⟨false,1751150⟩,⟨false,1762295⟩⟩, ⟨⟨true,184232⟩,⟨true,182715⟩⟩,
        ⟨⟨false,19256⟩,⟨false,19488⟩⟩, ⟨⟨true,2097⟩,⟨true,2033⟩⟩,
        ⟨⟨false,198⟩,⟨false,247⟩⟩, ⟨⟨true,52⟩,⟨true,2⟩⟩], [
        ⟨⟨false,2006409161328⟩,⟨false,2006897070705⟩⟩,
        ⟨⟨true,184223401319⟩,⟨true,184090378652⟩⟩,
        ⟨⟨false,17424754665⟩,⟨false,17449794267⟩⟩, ⟨⟨true,1698418256⟩,⟨true,1694413338⟩⟩,
        ⟨⟨false,168573932⟩,⟨false,169162610⟩⟩, ⟨⟨true,17175994⟩,⟨true,17093544⟩⟩,
        ⟨⟨false,1760818⟩,⟨false,1772051⟩⟩, ⟨⟨true,185271⟩,⟨true,183748⟩⟩,
        ⟨⟨false,19368⟩,⟨false,19599⟩⟩, ⟨⟨true,2110⟩,⟨true,2043⟩⟩,
        ⟨⟨false,199⟩,⟨false,248⟩⟩, ⟨⟨true,52⟩,⟨true,3⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,2896601162423⟩,⟨false,2897312117097⟩⟩, [
        ⟨⟨false,2887263843541⟩,⟨false,2887966981346⟩⟩,
        ⟨⟨true,213884661985⟩,⟨true,213701836749⟩⟩,
        ⟨⟨false,18624546027⟩,⟨false,18654777970⟩⟩, ⟨⟨true,1749520212⟩,⟨true,1745116749⟩⟩,
        ⟨⟨false,170569447⟩,⟨false,171185742⟩⟩, ⟨⟨true,17230069⟩,⟨true,17145895⟩⟩,
        ⟨⟨false,1758519⟩,⟨false,1769864⟩⟩, ⟨⟨true,184652⟩,⟨true,183082⟩⟩,
        ⟨⟨false,19257⟩,⟨false,19537⟩⟩, ⟨⟨true,2129⟩,⟨true,2017⟩⟩,
        ⟨⟨false,182⟩,⟨false,279⟩⟩, ⟨⟨true,84⟩,⟨false,14⟩⟩], [
        ⟨⟨false,2896601162423⟩,⟨false,2897312117097⟩⟩,
        ⟨⟨true,214761223229⟩,⟨true,214576898571⟩⟩,
        ⟨⟨false,18710088047⟩,⟨false,18740555393⟩⟩, ⟨⟨true,1758154305⟩,⟨true,1753716690⟩⟩,
        ⟨⟨false,171451594⟩,⟨false,172072635⟩⟩, ⟨⟨true,17322581⟩,⟨true,17237764⟩⟩,
        ⟨⟨false,1768197⟩,⟨false,1779630⟩⟩, ⟨⟨true,185691⟩,⟨true,184115⟩⟩,
        ⟨⟨false,19369⟩,⟨false,19648⟩⟩, ⟨⟨true,2142⟩,⟨true,2027⟩⟩,
        ⟨⟨false,183⟩,⟨false,280⟩⟩, ⟨⟨true,84⟩,⟨false,13⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,3247421715737⟩,⟨false,3248243723195⟩⟩, [
        ⟨⟨false,3237934913267⟩,⟨false,3238749156646⟩⟩,
        ⟨⟨true,205477956537⟩,⟨true,205278114573⟩⟩,
        ⟨⟨false,18922949042⟩,⟨false,18953924958⟩⟩, ⟨⟨true,1737165720⟩,⟨true,1732710297⟩⟩,
        ⟨⟨false,171124855⟩,⟨false,171745210⟩⟩, ⟨⟨true,17203811⟩,⟨true,17119306⟩⟩,
        ⟨⟨false,1759786⟩,⟨false,1771192⟩⟩, ⟨⟨true,184606⟩,⟨true,182988⟩⟩,
        ⟨⟨false,19242⟩,⟨false,19570⟩⟩, ⟨⟨true,2145⟩,⟨true,1985⟩⟩,
        ⟨⟨false,166⟩,⟨false,311⟩⟩, ⟨⟨true,100⟩,⟨false,46⟩⟩], [
        ⟨⟨false,3247421715737⟩,⟨false,3248243723195⟩⟩,
        ⟨⟨true,206348314861⟩,⟨true,206146992236⟩⟩,
        ⟨⟨false,19008770288⟩,⟨false,19039980913⟩⟩, ⟨⟨true,1745786627⟩,⟨true,1741296986⟩⟩,
        ⟨⟨false,172007646⟩,⟨false,172632756⟩⟩, ⟨⟨true,17296292⟩,⟨true,17211139⟩⟩,
        ⟨⟨false,1769466⟩,⟨false,1780960⟩⟩, ⟨⟨true,185645⟩,⟨true,184021⟩⟩,
        ⟨⟨false,19354⟩,⟨false,19681⟩⟩, ⟨⟨true,2158⟩,⟨true,1995⟩⟩,
        ⟨⟨false,167⟩,⟨false,312⟩⟩, ⟨⟨true,100⟩,⟨false,45⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,3370226130231⟩,⟨false,3371104677611⟩⟩, [
        ⟨⟨false,3360299790975⟩,⟨false,3361170851808⟩⟩,
        ⟨⟨true,195323975664⟩,⟨true,195119437090⟩⟩,
        ⟨⟨false,19799544387⟩,⟨false,19831261470⟩⟩, ⟨⟨true,1658536635⟩,⟨true,1654002463⟩⟩,
        ⟨⟨false,178428917⟩,⟨false,179059159⟩⟩, ⟨⟨true,16504054⟩,⟨true,16417999⟩⟩,
        ⟨⟨false,1828623⟩,⟨false,1840285⟩⟩, ⟨⟨true,177695⟩,⟨true,176008⟩⟩,
        ⟨⟨false,19932⟩,⟨false,20308⟩⟩, ⟨⟨true,2095⟩,⟨true,1886⟩⟩,
        ⟨⟨false,153⟩,⟨false,346⟩⟩, ⟨⟨true,116⟩,⟨false,78⟩⟩], [
        ⟨⟨false,3370226130231⟩,⟨false,3371104677611⟩⟩,
        ⟨⟨true,196154910290⟩,⟨true,195948894573⟩⟩,
        ⟨⟨false,19889029189⟩,⟨false,19920980141⟩⟩, ⟨⟨true,1666806345⟩,⟨true,1662238074⟩⟩,
        ⟨⟨false,179346268⟩,⟨false,179981293⟩⟩, ⟨⟨true,16593058⟩,⟨true,16506347⟩⟩,
        ⟨⟨false,1838659⟩,⟨false,1850414⟩⟩, ⟨⟨true,178697⟩,⟨true,177005⟩⟩,
        ⟨⟨false,20046⟩,⟨false,20422⟩⟩, ⟨⟨true,2106⟩,⟨true,1895⟩⟩,
        ⟨⟨false,154⟩,⟨false,347⟩⟩, ⟨⟨true,116⟩,⟨false,77⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,96⟩,⟨false,96⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 (grid.drop 48) = accB48 := by
    decide +kernel

private theorem integralB :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R BandAcc.zero (grid.drop 0) = accB48 :=
    joinBand grid 0 stepB0 <|
    joinBand grid 16 stepB16 <|
    joinBand grid 32 stepB32 <|
    stepB48

theorem enclosed {θ : ℝ}
        (hz : (⟨⟨false,983547510784⟩,⟨false,987842478080⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 1 bands d0 d1 θ :=
    enclose (p := 1) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,983547510784⟩,⟨false,987842478080⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z85B1
