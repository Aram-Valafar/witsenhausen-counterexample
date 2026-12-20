import Discharge.CalEarly.P1Z54D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z54B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P1Z54D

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

private def midA : Iv := ⟨⟨false,7378461966460⟩,⟨false,7380092576730⟩⟩
private def halfA : Iv := ⟨⟨false,3667393689624⟩,⟨false,3667413448881⟩⟩
private def midB : Iv := ⟨⟨false,14846093633957⟩,⟨false,14847782957908⟩⟩
private def halfB : Iv := ⟨⟨false,3800237977868⟩,⟨false,3800276932302⟩⟩
private def midDiff : Iv := ⟨⟨true,7467690381180⟩,⟨true,7467631667495⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3709446224045⟩,⟨true,3709413475378⟩⟩,
    ⟨⟨false,128646094298⟩,⟨false,128646139349⟩⟩, ⟨⟨false,442912470⟩,⟨false,443004442⟩⟩,
    ⟨⟨true,20168513⟩,⟨true,20167494⟩⟩, ⟨⟨true,490850⟩,⟨true,490759⟩⟩,
    ⟨⟨false,23654⟩,⟨false,23660⟩⟩, ⟨⟨false,536⟩,⟨false,539⟩⟩, ⟨⟨true,15⟩,⟨true,13⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3709414009534⟩,⟨false,3709445703717⟩⟩,
    ⟨⟨false,129436317767⟩,⟨false,129436667089⟩⟩, ⟨⟨false,825979239⟩,⟨false,826058908⟩⟩,
    ⟨⟨true,15641407⟩,⟨true,15640570⟩⟩, ⟨⟨true,778299⟩,⟨true,778242⟩⟩,
    ⟨⟨false,14862⟩,⟨false,14868⟩⟩, ⟨⟨false,820⟩,⟨false,824⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,948094808896⟩,⟨false,948252059261⟩⟩, [
        ⟨⟨false,944211861265⟩,⟨false,944372860143⟩⟩,
        ⟨⟨true,84090042828⟩,⟨true,84039407698⟩⟩, ⟨⟨false,7739172691⟩,⟨false,7749224872⟩⟩,
        ⟨⟨true,736171147⟩,⟨true,734550843⟩⟩, ⟨⟨false,71554207⟩,⟨false,71790977⟩⟩,
        ⟨⟨true,7157426⟩,⟨true,7124595⟩⟩, ⟨⟨false,722427⟩,⟨false,726864⟩⟩,
        ⟨⟨true,74966⟩,⟨true,74353⟩⟩, ⟨⟨false,7733⟩,⟨false,7845⟩⟩, ⟨⟨true,846⟩,⟨true,793⟩⟩,
        ⟨⟨false,64⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,10⟩⟩], [
        ⟨⟨false,948094808896⟩,⟨false,948252059261⟩⟩,
        ⟨⟨true,84458775201⟩,⟨true,84407824576⟩⟩, ⟨⟨false,7775065304⟩,⟨false,7785186318⟩⟩,
        ⟨⟨true,739756638⟩,⟨true,738125061⟩⟩, ⟨⟨false,71916679⟩,⟨false,72155104⟩⟩,
        ⟨⟨true,7194974⟩,⟨true,7161910⟩⟩, ⟨⟨false,726313⟩,⟨false,730786⟩⟩,
        ⟨⟨true,75383⟩,⟨true,74761⟩⟩, ⟨⟨false,7780⟩,⟨false,7888⟩⟩, ⟨⟨true,854⟩,⟨true,799⟩⟩,
        ⟨⟨false,64⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,10⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1627441430459⟩,⟨false,1627645076658⟩⟩, [
        ⟨⟨false,1623127065230⟩,⟨false,1623334091115⟩⟩,
        ⟨⟨true,105486159943⟩,⟨true,105403432305⟩⟩, ⟨⟨false,8600157178⟩,⟨false,8613730018⟩⟩,
        ⟨⟨true,774972799⟩,⟨true,773080180⟩⟩, ⟨⟨false,73380597⟩,⟨false,73637265⟩⟩,
        ⟨⟨true,7248645⟩,⟨true,7214377⟩⟩, ⟨⟨false,726935⟩,⟨false,731510⟩⟩,
        ⟨⟨true,75229⟩,⟨true,74567⟩⟩, ⟨⟨false,7726⟩,⟨false,7886⟩⟩, ⟨⟨true,878⟩,⟨true,777⟩⟩,
        ⟨⟨false,48⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,26⟩⟩], [
        ⟨⟨false,1627441430459⟩,⟨false,1627645076658⟩⟩,
        ⟨⟨true,105874273413⟩,⟨true,105791156194⟩⟩, ⟨⟨false,8636965150⟩,⟨false,8650613582⟩⟩,
        ⟨⟨true,778603830⟩,⟨true,776699414⟩⟩, ⟨⟨false,73745342⟩,⟨false,74003699⟩⟩,
        ⟨⟨true,7286313⟩,⟨true,7251808⟩⟩, ⟨⟨false,730829⟩,⟨false,735439⟩⟩,
        ⟨⟨true,75646⟩,⟨true,74975⟩⟩, ⟨⟨false,7773⟩,⟨false,7929⟩⟩, ⟨⟨true,886⟩,⟨true,783⟩⟩,
        ⟨⟨false,48⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,26⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2063383023338⟩,⟨false,2063627481465⟩⟩, [
        ⟨⟨false,2058854523533⟩,⟨false,2059102447567⟩⟩,
        ⟨⟨true,93962910304⟩,⟨true,93858462704⟩⟩, ⟨⟨false,9027469354⟩,⟨false,9042367796⟩⟩,
        ⟨⟨true,756837185⟩,⟨true,754841778⟩⟩, ⟨⟨false,74208475⟩,⟨false,74472694⟩⟩,
        ⟨⟨true,7209116⟩,⟨true,7174281⟩⟩, ⟨⟨false,728864⟩,⟨false,733514⟩⟩,
        ⟨⟨true,75151⟩,⟨true,74441⟩⟩, ⟨⟨false,7713⟩,⟨false,7921⟩⟩, ⟨⟨true,894⟩,⟨true,745⟩⟩,
        ⟨⟨false,32⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,58⟩⟩], [
        ⟨⟨false,2063383023338⟩,⟨false,2063627481465⟩⟩,
        ⟨⟨true,94341907770⟩,⟨true,94237105646⟩⟩, ⟨⟨false,9064692438⟩,⟨false,9079668397⟩⟩,
        ⟨⟨true,760448379⟩,⟨true,758441017⟩⟩, ⟨⟨false,74574198⟩,⟨false,74840119⟩⟩,
        ⟨⟨true,7246733⟩,⟨true,7211663⟩⟩, ⟨⟨false,732761⟩,⟨false,737446⟩⟩,
        ⟨⟨true,75568⟩,⟨true,74848⟩⟩, ⟨⟨false,7760⟩,⟨false,7964⟩⟩, ⟨⟨true,902⟩,⟨true,751⟩⟩,
        ⟨⟨false,32⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,58⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2313914035354⟩,⟨false,2314217654304⟩⟩, [
        ⟨⟨false,2308450257843⟩,⟨false,2308757989430⟩⟩,
        ⟨⟨true,72801225005⟩,⟨true,72681755565⟩⟩, ⟨⟨false,10892396099⟩,⟨false,10909203776⟩⟩,
        ⟨⟨true,586483491⟩,⟨true,584246743⟩⟩, ⟨⟨false,90273896⟩,⟨false,90574932⟩⟩,
        ⟨⟨true,5651418⟩,⟨true,5611268⟩⟩, ⟨⟨false,883479⟩,⟨false,888893⟩⟩,
        ⟨⟨true,59510⟩,⟨true,58672⟩⟩, ⟨⟨false,9307⟩,⟨false,9564⟩⟩, ⟨⟨true,750⟩,⟨true,552⟩⟩,
        ⟨⟨false,28⟩,⟨false,223⟩⟩, ⟨⟨true,102⟩,⟨false,90⟩⟩], [
        ⟨⟨false,2313914035354⟩,⟨false,2314217654304⟩⟩,
        ⟨⟨true,73094773899⟩,⟨true,72974981992⟩⟩, ⟨⟨false,10937682870⟩,⟨false,10954563332⟩⟩,
        ⟨⟨true,589312948⟩,⟨true,587063429⟩⟩, ⟨⟨false,90717208⟩,⟨false,91020166⟩⟩,
        ⟨⟨true,5681177⟩,⟨true,5640760⟩⟩, ⟨⟨false,888184⟩,⟨false,893636⟩⟩,
        ⟨⟨true,59846⟩,⟨true,58995⟩⟩, ⟨⟨false,9361⟩,⟨false,9617⟩⟩, ⟨⟨true,757⟩,⟨true,557⟩⟩,
        ⟨⟨false,28⟩,⟨false,224⟩⟩, ⟨⟨true,102⟩,⟨false,90⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
    ⟨true, ⟨⟨false,1985279712039⟩,⟨false,1985935036322⟩⟩, [
        ⟨⟨false,1976684792826⟩,⟨false,1977335790509⟩⟩,
        ⟨⟨true,181374407693⟩,⟨true,181199578075⟩⟩,
        ⟨⟨false,17136972641⟩,⟨false,17168265280⟩⟩, ⟨⟨true,1670001878⟩,⟨true,1665185703⟩⟩,
        ⟨⟨false,165555015⟩,⟨false,166242958⟩⟩, ⟨⟨true,16871543⟩,⟨true,16777288⟩⟩,
        ⟨⟨false,1727296⟩,⟨false,1739910⟩⟩, ⟨⟨true,181844⟩,⟨true,180156⟩⟩,
        ⟨⟨false,18981⟩,⟨false,19232⟩⟩, ⟨⟨true,2069⟩,⟨true,2001⟩⟩,
        ⟨⟨false,194⟩,⟨false,244⟩⟩, ⟨⟨true,52⟩,⟨true,2⟩⟩], [
        ⟨⟨false,1985279712039⟩,⟨false,1985935036322⟩⟩,
        ⟨⟨true,182210951502⟩,⟨true,182034841455⟩⟩,
        ⟨⟨false,17220025425⟩,⟨false,17251545645⟩⟩, ⟨⟨true,1678454121⟩,⟨true,1673603202⟩⟩,
        ⟨⟨false,166421738⟩,⟨false,167114621⟩⟩, ⟨⟨true,16962633⟩,⟨true,16867708⟩⟩,
        ⟨⟨false,1736830⟩,⟨false,1749537⟩⟩, ⟨⟨true,182869⟩,⟨true,181173⟩⟩,
        ⟨⟨false,19090⟩,⟨false,19342⟩⟩, ⟨⟨true,2084⟩,⟨true,2012⟩⟩,
        ⟨⟨false,195⟩,⟨false,246⟩⟩, ⟨⟨true,52⟩,⟨true,2⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,2871997595858⟩,⟨false,2872900870268⟩⟩, [
        ⟨⟨false,2862763485273⟩,⟨false,2863661300420⟩⟩,
        ⟨⟨true,211728502362⟩,⟨true,211489100002⟩⟩,
        ⟨⟨false,18412622072⟩,⟨false,18450211519⟩⟩, ⟨⟨true,1729295505⟩,⟨true,1723993364⟩⟩,
        ⟨⟨false,168406603⟩,⟨false,169130102⟩⟩, ⟨⟨true,17016921⟩,⟨true,16920108⟩⟩,
        ⟨⟨false,1734597⟩,⟨false,1747422⟩⟩, ⟨⟨true,182261⟩,⟨true,180519⟩⟩,
        ⟨⟨false,18982⟩,⟨false,19281⟩⟩, ⟨⟨true,2101⟩,⟨true,1985⟩⟩,
        ⟨⟨false,178⟩,⟨false,276⟩⟩, ⟨⟨true,84⟩,⟨false,14⟩⟩], [
        ⟨⟨false,2871997595858⟩,⟨false,2872900870268⟩⟩,
        ⟨⟨true,212594661433⟩,⟨true,212353834780⟩⟩,
        ⟨⟨false,18497104249⟩,⟨false,18534933705⟩⟩, ⟨⟨true,1737820325⟩,⟨true,1732482483⟩⟩,
        ⟨⟨false,169276999⟩,⟨false,170005505⟩⟩, ⟨⟨true,17108205⟩,⟨true,17010721⟩⟩,
        ⟨⟨false,1744143⟩,⟨false,1757060⟩⟩, ⟨⟨true,183286⟩,⟨true,181536⟩⟩,
        ⟨⟨false,19091⟩,⟨false,19391⟩⟩, ⟨⟨true,2116⟩,⟨true,1996⟩⟩,
        ⟨⟨false,179⟩,⟨false,278⟩⟩, ⟨⟨true,84⟩,⟨false,14⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,3223831872964⟩,⟨false,3224853504146⟩⟩, [
        ⟨⟨false,3214447442128⟩,⟨false,3215463781117⟩⟩,
        ⟨⟨true,203286258172⟩,⟨true,203024500407⟩⟩,
        ⟨⟨false,18712454852⟩,⟨false,18751045210⟩⟩, ⟨⟨true,1716878273⟩,⟨true,1711510299⟩⟩,
        ⟨⟨false,168964914⟩,⟨false,169693243⟩⟩, ⟨⟨true,16990525⟩,⟨true,16893336⟩⟩,
        ⟨⟨false,1735873⟩,⟨false,1748759⟩⟩, ⟨⟨true,182215⟩,⟨true,180425⟩⟩,
        ⟨⟨false,18967⟩,⟨false,19314⟩⟩, ⟨⟨true,2117⟩,⟨true,1953⟩⟩,
        ⟨⟨false,162⟩,⟨false,308⟩⟩, ⟨⟨true,100⟩,⟨false,46⟩⟩], [
        ⟨⟨false,3223831872964⟩,⟨false,3224853504146⟩⟩,
        ⟨⟨true,204146178453⟩,⟨true,203883017188⟩⟩,
        ⟨⟨false,18797217903⟩,⟨false,18836047571⟩⟩, ⟨⟨true,1725389836⟩,⟨true,1719986074⟩⟩,
        ⟨⟨false,169835959⟩,⟨false,170569303⟩⟩, ⟨⟨true,17081776⟩,⟨true,16983915⟩⟩,
        ⟨⟨false,1745421⟩,⟨false,1758400⟩⟩, ⟨⟨true,183240⟩,⟨true,181442⟩⟩,
        ⟨⟨false,19076⟩,⟨false,19424⟩⟩, ⟨⟨true,2132⟩,⟨true,1964⟩⟩,
        ⟨⟨false,163⟩,⟨false,310⟩⟩, ⟨⟨true,100⟩,⟨false,46⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,3347844607706⟩,⟨false,3348932949333⟩⟩, [
        ⟨⟨false,3338015966414⟩,⟨false,3339099403742⟩⟩,
        ⟨⟨true,193030038913⟩,⟨true,192760855072⟩⟩,
        ⟨⟨false,19598076030⟩,⟨false,19637789571⟩⟩, ⟨⟨true,1637423759⟩,⟨true,1631930642⟩⟩,
        ⟨⟨false,176346827⟩,⟨false,177090461⟩⟩, ⟨⟨true,16283230⟩,⟨true,16183863⟩⟩,
        ⟨⟨false,1805457⟩,⟨false,1818671⟩⟩, ⟨⟨true,175228⟩,⟨true,173362⟩⟩,
        ⟨⟨false,19662⟩,⟨false,20060⟩⟩, ⟨⟨true,2065⟩,⟨true,1853⟩⟩,
        ⟨⟨false,149⟩,⟨false,344⟩⟩, ⟨⟨true,116⟩,⟨false,78⟩⟩], [
        ⟨⟨false,3347844607706⟩,⟨false,3348932949333⟩⟩,
        ⟨⟨true,193850109485⟩,⟨true,193579527102⟩⟩,
        ⟨⟨false,19686542854⟩,⟨false,19726495189⟩⟩, ⟨⟨true,1645580232⟩,⟨true,1640051363⟩⟩,
        ⟨⟨false,177252817⟩,⟨false,178001506⟩⟩, ⟨⟨true,16370968⟩,⟨true,16270914⟩⟩,
        ⟨⟨false,1815366⟩,⟨false,1828677⟩⟩, ⟨⟨true,176215⟩,⟨true,174342⟩⟩,
        ⟨⟨false,19776⟩,⟨false,20174⟩⟩, ⟨⟨true,2080⟩,⟨true,1864⟩⟩,
        ⟨⟨false,151⟩,⟨false,346⟩⟩, ⟨⟨true,116⟩,⟨false,78⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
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
        (hz : (⟨⟨false,472446402560⟩,⟨false,481036337152⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 1 bands d0 d1 θ :=
    enclose (p := 1) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,472446402560⟩,⟨false,481036337152⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z54B1
