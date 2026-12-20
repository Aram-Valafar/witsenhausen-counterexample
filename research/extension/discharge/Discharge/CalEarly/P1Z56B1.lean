import Discharge.CalEarly.P1Z56D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z56B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P1Z56D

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

private def midA : Iv := ⟨⟨false,7384984459244⟩,⟨false,7386615104142⟩⟩
private def halfA : Iv := ⟨⟨false,3667472752597⟩,⟨false,3667492529309⟩⟩
private def midB : Iv := ⟨⟨false,14852851030146⟩,⟨false,14854540422417⟩⟩
private def halfB : Iv := ⟨⟨false,3800393818301⟩,⟨false,3800432788972⟩⟩
private def midDiff : Iv := ⟨⟨true,7467925318278⟩,⟨true,7467866570899⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3709573050987⟩,⟨true,3709540208511⟩⟩,
    ⟨⟨false,128646274511⟩,⟨false,128646319706⟩⟩, ⟨⟨false,443278932⟩,⟨false,443370916⟩⟩,
    ⟨⟨true,20164458⟩,⟨true,20163437⟩⟩, ⟨⟨true,491190⟩,⟨true,491097⟩⟩,
    ⟨⟨false,23644⟩,⟨false,23651⟩⟩, ⟨⟨false,536⟩,⟨false,540⟩⟩, ⟨⟨true,15⟩,⟨true,13⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3709540781145⟩,⟨false,3709572492179⟩⟩,
    ⟨⟨false,129437715485⟩,⟨false,129438065179⟩⟩, ⟨⟨false,826297116⟩,⟨false,826376792⟩⟩,
    ⟨⟨true,15638153⟩,⟨true,15637315⟩⟩, ⟨⟨true,778504⟩,⟨true,778447⟩⟩,
    ⟨⟨false,14857⟩,⟨false,14862⟩⟩, ⟨⟨false,821⟩,⟨false,824⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,948675000357⟩,⟨false,948832296083⟩⟩, [
        ⟨⟨false,944789510573⟩,⟨false,944950565818⟩⟩,
        ⟨⟨true,84143390904⟩,⟨true,84092621993⟩⟩, ⟨⟨false,7744221708⟩,⟨false,7754297869⟩⟩,
        ⟨⟨true,736665986⟩,⟨true,735042222⟩⟩, ⟨⟨false,71603069⟩,⟨false,71840296⟩⟩,
        ⟨⟨true,7162432⟩,⟨true,7129540⟩⟩, ⟨⟨false,722937⟩,⟨false,727378⟩⟩,
        ⟨⟨true,75023⟩,⟨true,74405⟩⟩, ⟨⟨false,7740⟩,⟨false,7851⟩⟩, ⟨⟨true,848⟩,⟨true,794⟩⟩,
        ⟨⟨false,64⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,10⟩⟩], [
        ⟨⟨false,948675000357⟩,⟨false,948832296083⟩⟩,
        ⟨⟨true,84512370489⟩,⟨true,84461286009⟩⟩, ⟨⟨false,7780138898⟩,⟨false,7790283959⟩⟩,
        ⟨⟨true,740253980⟩,⟨true,738618924⟩⟩, ⟨⟨false,71965794⟩,⟨false,72204681⟩⟩,
        ⟨⟨true,7200005⟩,⟨true,7166883⟩⟩, ⟨⟨false,726826⟩,⟨false,731303⟩⟩,
        ⟨⟨true,75437⟩,⟨true,74815⟩⟩, ⟨⟨false,7783⟩,⟨false,7894⟩⟩, ⟨⟨true,855⟩,⟨true,801⟩⟩,
        ⟨⟨false,65⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,10⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1628167619484⟩,⟨false,1628371395692⟩⟩, [
        ⟨⟨false,1623850576637⟩,⟨false,1624057736308⟩⟩,
        ⟨⟨true,105545669165⟩,⟨true,105462729832⟩⟩, ⟨⟨false,8605481501⟩,⟨false,8619083681⟩⟩,
        ⟨⟨true,775481169⟩,⟨true,773584734⟩⟩, ⟨⟨false,73430115⟩,⟨false,73687258⟩⟩,
        ⟨⟨true,7253688⟩,⟨true,7219356⟩⟩, ⟨⟨false,727450⟩,⟨false,732026⟩⟩,
        ⟨⟨true,75286⟩,⟨true,74619⟩⟩, ⟨⟨false,7733⟩,⟨false,7892⟩⟩, ⟨⟨true,880⟩,⟨true,778⟩⟩,
        ⟨⟨false,48⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,26⟩⟩], [
        ⟨⟨false,1628167619484⟩,⟨false,1628371395692⟩⟩,
        ⟨⟨true,105934036532⟩,⟨true,105850707538⟩⟩, ⟨⟨false,8642314382⟩,⟨false,8655992230⟩⟩,
        ⟨⟨true,779114723⟩,⟨true,777206470⟩⟩, ⟨⟨false,73795110⟩,⟨false,74053953⟩⟩,
        ⟨⟨true,7291381⟩,⟨true,7256813⟩⟩, ⟨⟨false,731344⟩,⟨false,735956⟩⟩,
        ⟨⟨true,75700⟩,⟨true,75029⟩⟩, ⟨⟨false,7776⟩,⟨false,7935⟩⟩, ⟨⟨true,887⟩,⟨true,785⟩⟩,
        ⟨⟨false,49⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,26⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2064027850230⟩,⟨false,2064272489133⟩⟩, [
        ⟨⟨false,2059496738486⟩,⟨false,2059744848166⟩⟩,
        ⟨⟨true,94025553673⟩,⟨true,93920855678⟩⟩, ⟨⟨false,9032660575⟩,⟨false,9047589821⟩⟩,
        ⟨⟨true,757351658⟩,⟨true,755352362⟩⟩, ⟨⟨false,74257703⟩,⟨false,74522397⟩⟩,
        ⟨⟨true,7214175⟩,⟨true,7179273⟩⟩, ⟨⟨false,729379⟩,⟨false,734030⟩⟩,
        ⟨⟨true,75208⟩,⟨true,74493⟩⟩, ⟨⟨false,7720⟩,⟨false,7927⟩⟩, ⟨⟨true,896⟩,⟨true,746⟩⟩,
        ⟨⟨false,32⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,58⟩⟩], [
        ⟨⟨false,2064027850230⟩,⟨false,2064272489133⟩⟩,
        ⟨⟨true,94404808073⟩,⟨true,94299755469⟩⟩, ⟨⟨false,9069908422⟩,⟨false,9084915261⟩⟩,
        ⟨⟨true,760965379⟩,⟨true,758954113⟩⟩, ⟨⟨false,74623673⟩,⟨false,74890083⟩⟩,
        ⟨⟨true,7251816⟩,⟨true,7216682⟩⟩, ⟨⟨false,733275⟩,⟨false,737962⟩⟩,
        ⟨⟨true,75622⟩,⟨true,74902⟩⟩, ⟨⟨false,7763⟩,⟨false,7970⟩⟩, ⟨⟨true,903⟩,⟨true,753⟩⟩,
        ⟨⟨false,33⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,58⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2314410358606⟩,⟨false,2314714167298⟩⟩, [
        ⟨⟨false,2308944561553⟩,⟨false,2309252489356⟩⟩,
        ⟨⟨true,72876876497⟩,⟨true,72757143073⟩⟩, ⟨⟨false,10896402171⟩,⟨false,10913243541⟩⟩,
        ⟨⟨true,587109344⟩,⟨true,584868391⟩⟩, ⟨⟨false,90312368⟩,⟨false,90613909⟩⟩,
        ⟨⟨true,5657541⟩,⟨true,5617316⟩⟩, ⟨⟨false,883885⟩,⟨false,889301⟩⟩,
        ⟨⟨true,59580⟩,⟨true,58735⟩⟩, ⟨⟨false,9310⟩,⟨false,9569⟩⟩, ⟨⟨true,752⟩,⟨true,553⟩⟩,
        ⟨⟨false,28⟩,⟨false,223⟩⟩, ⟨⟨true,102⟩,⟨false,90⟩⟩], [
        ⟨⟨false,2314410358606⟩,⟨false,2314714167298⟩⟩,
        ⟨⟨true,73170738058⟩,⟨true,73050682108⟩⟩, ⟨⟨false,10941708320⟩,⟨false,10958622554⟩⟩,
        ⟨⟨true,589941854⟩,⟨true,587688123⟩⟩, ⟨⟨false,90755877⟩,⟨false,91059351⟩⟩,
        ⟨⟨true,5687331⟩,⟨true,5646844⟩⟩, ⟨⟨false,888591⟩,⟨false,894046⟩⟩,
        ⟨⟨true,59909⟩,⟨true,59059⟩⟩, ⟨⟨false,9364⟩,⟨false,9622⟩⟩, ⟨⟨true,758⟩,⟨true,559⟩⟩,
        ⟨⟨false,29⟩,⟨false,224⟩⟩, ⟨⟨true,102⟩,⟨false,90⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
    ⟨true, ⟨⟨false,1986691461747⟩,⟨false,1987347754906⟩⟩, [
        ⟨⟨false,1978089895608⟩,⟨false,1978741856883⟩⟩,
        ⟨⟨true,181509326914⟩,⟨true,181334258868⟩⟩,
        ⟨⟨false,17150217555⟩,⟨false,17181550193⟩⟩, ⟨⟨true,1671339151⟩,⟨true,1666517076⟩⟩,
        ⟨⟨false,165691326⟩,⟨false,166380090⟩⟩, ⟨⟨true,16885825⟩,⟨true,16791457⟩⟩,
        ⟨⟨false,1728791⟩,⟨false,1741413⟩⟩, ⟨⟨true,182008⟩,⟨true,180315⟩⟩,
        ⟨⟨false,18997⟩,⟨false,19248⟩⟩, ⟨⟨true,2072⟩,⟨true,2002⟩⟩,
        ⟨⟨false,194⟩,⟨false,244⟩⟩, ⟨⟨true,52⟩,⟨true,2⟩⟩], [
        ⟨⟨false,1986691461747⟩,⟨false,1987347754906⟩⟩,
        ⟨⟨true,182346540393⟩,⟨true,182170190466⟩⟩,
        ⟨⟨false,17233338758⟩,⟨false,17264899230⟩⟩, ⟨⟨true,1679798549⟩,⟨true,1674941688⟩⟩,
        ⟨⟨false,166558798⟩,⟨false,167252509⟩⟩, ⟨⟨true,16976999⟩,⟨true,16881956⟩⟩,
        ⟨⟨false,1738331⟩,⟨false,1751054⟩⟩, ⟨⟨true,183033⟩,⟨true,181333⟩⟩,
        ⟨⟨false,19108⟩,⟨false,19358⟩⟩, ⟨⟨true,2084⟩,⟨true,2013⟩⟩,
        ⟨⟨false,195⟩,⟨false,246⟩⟩, ⟨⟨true,52⟩,⟨true,2⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,2873642129434⟩,⟨false,2874546684467⟩⟩, [
        ⟨⟨false,2864401124550⟩,⟨false,2865300214545⟩⟩,
        ⟨⟨true,211873819235⟩,⟨true,211634122035⟩⟩,
        ⟨⟨false,18426359644⟩,⟨false,18463993646⟩⟩, ⟨⟨true,1730657709⟩,⟨true,1725349331⟩⟩,
        ⟨⟨false,168544182⟩,⟨false,169268519⟩⟩, ⟨⟨true,17031271⟩,⟨true,16934346⟩⟩,
        ⟨⟨false,1736099⟩,⟨false,1748929⟩⟩, ⟨⟨true,182425⟩,⟨true,180678⟩⟩,
        ⟨⟨false,18998⟩,⟨false,19297⟩⟩, ⟨⟨true,2104⟩,⟨true,1986⟩⟩,
        ⟨⟨false,178⟩,⟨false,276⟩⟩, ⟨⟨true,84⟩,⟨false,14⟩⟩], [
        ⟨⟨false,2873642129434⟩,⟨false,2874546684467⟩⟩,
        ⟨⟨true,212740660404⟩,⟨true,212499537379⟩⟩,
        ⟨⟨false,18510910878⟩,⟨false,18548785147⟩⟩, ⟨⟨true,1739189715⟩,⟨true,1733845601⟩⟩,
        ⟨⟨false,169415325⟩,⟨false,170144684⟩⟩, ⟨⟨true,17122640⟩,⟨true,17025037⟩⟩,
        ⟨⟨false,1745647⟩,⟨false,1758581⟩⟩, ⟨⟨true,183450⟩,⟨true,181697⟩⟩,
        ⟨⟨false,19109⟩,⟨false,19407⟩⟩, ⟨⟨true,2116⟩,⟨true,1997⟩⟩,
        ⟨⟨false,179⟩,⟨false,278⟩⟩, ⟨⟨true,84⟩,⟨false,14⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,3225407615745⟩,⟨false,3226430613818⟩⟩, [
        ⟨⟨false,3216016339104⟩,⟨false,3217034039404⟩⟩,
        ⟨⟨true,203433989213⟩,⟨true,203171930766⟩⟩,
        ⟨⟨false,18726095237⟩,⟨false,18764730274⟩⟩, ⟨⟨true,1718244749⟩,⟨true,1712870543⟩⟩,
        ⟨⟨false,169102294⟩,⟨false,169831462⟩⟩, ⟨⟨true,17004886⟩,⟨true,16907583⟩⟩,
        ⟨⟨false,1737374⟩,⟨false,1750266⟩⟩, ⟨⟨true,182379⟩,⟨true,180584⟩⟩,
        ⟨⟨false,18983⟩,⟨false,19330⟩⟩, ⟨⟨true,2120⟩,⟨true,1954⟩⟩,
        ⟨⟨false,162⟩,⟨false,308⟩⟩, ⟨⟨true,100⟩,⟨false,46⟩⟩], [
        ⟨⟨false,3225407615745⟩,⟨false,3226430613818⟩⟩,
        ⟨⟨true,204294593736⟩,⟨true,204031130248⟩⟩,
        ⟨⟨false,18810927241⟩,⟨false,18849801857⟩⟩, ⟨⟨true,1726763501⟩,⟨true,1721353475⟩⟩,
        ⟨⟨false,169974086⟩,⟨false,170708283⟩⟩, ⟨⟨true,17096221⟩,⟨true,16998242⟩⟩,
        ⟨⟨false,1746924⟩,⟨false,1759921⟩⟩, ⟨⟨true,183404⟩,⟨true,181603⟩⟩,
        ⟨⟨false,19094⟩,⟨false,19440⟩⟩, ⟨⟨true,2132⟩,⟨true,1965⟩⟩,
        ⟨⟨false,163⟩,⟨false,310⟩⟩, ⟨⟨true,100⟩,⟨false,46⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,3349338126515⟩,⟨false,3350427837341⟩⟩, [
        ⟨⟨false,3339502947522⟩,⟨false,3340587748423⟩⟩,
        ⟨⟨true,193184730401⟩,⟨true,192915248912⟩⟩,
        ⟨⟨false,19611101720⟩,⟨false,19650859665⟩⟩, ⟨⟨true,1638846471⟩,⟨true,1633347140⟩⟩,
        ⟨⟨false,176478904⟩,⟨false,177223370⟩⟩, ⟨⟨true,16298105⟩,⟨true,16198625⟩⟩,
        ⟨⟨false,1806908⟩,⟨false,1820130⟩⟩, ⟨⟨true,175398⟩,⟨true,173526⟩⟩,
        ⟨⟨false,19677⟩,⟨false,20076⟩⟩, ⟨⟨true,2068⟩,⟨true,1854⟩⟩,
        ⟨⟨false,149⟩,⟨false,344⟩⟩, ⟨⟨true,116⟩,⟨false,78⟩⟩], [
        ⟨⟨false,3349338126515⟩,⟨false,3350427837341⟩⟩,
        ⟨⟨true,194005513302⟩,⟨true,193734631926⟩⟩,
        ⟨⟨false,19699634838⟩,⟨false,19739631850⟩⟩, ⟨⟨true,1647010394⟩,⟨true,1641475275⟩⟩,
        ⟨⟨false,177385615⟩,⟨false,178135150⟩⟩, ⟨⟨true,16385926⟩,⟨true,16285760⟩⟩,
        ⟨⟨false,1816819⟩,⟨false,1830146⟩⟩, ⟨⟨true,176383⟩,⟨true,174509⟩⟩,
        ⟨⟨false,19794⟩,⟨false,20189⟩⟩, ⟨⟨true,2080⟩,⟨true,1865⟩⟩,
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
        (hz : (⟨⟨false,506806140928⟩,⟨false,515396075520⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 1 bands d0 d1 θ :=
    enclose (p := 1) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,506806140928⟩,⟨false,515396075520⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z56B1
