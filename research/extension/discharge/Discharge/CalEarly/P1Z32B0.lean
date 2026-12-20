import Discharge.CalEarly.P1Z32D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z32B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P1Z32D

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

private def midA : Iv := ⟨⟨false,7249670713622⟩,⟨false,7252931371463⟩⟩
private def halfA : Iv := ⟨⟨false,3665846297542⟩,⟨false,3665885532420⟩⟩
private def midB : Iv := ⟨⟨false,14712690231758⟩,⟨false,14716067769554⟩⟩
private def halfB : Iv := ⟨⟨false,3797173220590⟩,⟨false,3797250865676⟩⟩
private def midDiff : Iv := ⟨⟨true,7463136398094⟩,⟨true,7463019518134⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3706986735210⟩,⟨true,3706923993163⟩⟩,
    ⟨⟨false,128642651973⟩,⟨false,128642739734⟩⟩, ⟨⟨false,435664667⟩,⟨false,435848404⟩⟩,
    ⟨⟨true,20248310⟩,⟨true,20246283⟩⟩, ⟨⟨true,484204⟩,⟨true,484027⟩⟩,
    ⟨⟨false,23831⟩,⟨false,23840⟩⟩, ⟨⟨false,529⟩,⟨false,533⟩⟩, ⟨⟨true,16⟩,⟨true,14⟩⟩,
    ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3706923219070⟩,⟨false,3706987564623⟩⟩,
    ⟨⟨false,129409014355⟩,⟨false,129409706936⟩⟩, ⟨⟨false,819695660⟩,⟨false,819854880⟩⟩,
    ⟨⟨true,15706140⟩,⟨true,15704482⟩⟩, ⟨⟨true,774282⟩,⟨true,774174⟩⟩,
    ⟨⟨false,14970⟩,⟨false,14977⟩⟩, ⟨⟨false,815⟩,⟨false,818⟩⟩, ⟨⟨true,10⟩,⟨true,8⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,936719131659⟩,⟨false,937019946793⟩⟩, [
        ⟨⟨false,932888347577⟩,⟨false,933194476032⟩⟩,
        ⟨⟨true,83031664778⟩,⟨true,82943084291⟩⟩, ⟨⟨false,7630738760⟩,⟨false,7646417928⟩⟩,
        ⟨⟨true,725954377⟩,⟨true,723612456⟩⟩, ⟨⟨false,70431180⟩,⟨false,70755369⟩⟩,
        ⟨⟨true,7050667⟩,⟨true,7007514⟩⟩, ⟨⟨false,710058⟩,⟨false,715700⟩⟩,
        ⟨⟨true,73784⟩,⟨true,73034⟩⟩, ⟨⟨false,7591⟩,⟨false,7718⟩⟩, ⟨⟨true,832⟩,⟨true,780⟩⟩,
        ⟨⟨false,63⟩,⟨false,112⟩⟩, ⟨⟨true,38⟩,⟨false,11⟩⟩], [
        ⟨⟨false,936719131659⟩,⟨false,937019946793⟩⟩,
        ⟨⟨true,83395068804⟩,⟨true,83306223601⟩⟩, ⟨⟨false,7666087846⟩,⟨false,7681840594⟩⟩,
        ⟨⟨true,729484437⟩,⟨true,727129864⟩⟩, ⟨⟨false,70787636⟩,⟨false,71113710⟩⟩,
        ⟨⟨true,7087603⟩,⟨true,7044189⟩⟩, ⟨⟨false,713881⟩,⟨false,719554⟩⟩,
        ⟨⟨true,74194⟩,⟨true,73433⟩⟩, ⟨⟨false,7635⟩,⟨false,7761⟩⟩, ⟨⟨true,836⟩,⟨true,783⟩⟩,
        ⟨⟨false,63⟩,⟨false,113⟩⟩, ⟨⟨true,38⟩,⟨false,11⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1613192830868⟩,⟨false,1613574870387⟩⟩, [
        ⟨⟨false,1608933882308⟩,⟨false,1609321612304⟩⟩,
        ⟨⟨true,104289037553⟩,⟨true,104148761066⟩⟩, ⟨⟨false,8483879567⟩,⟨false,8504272347⟩⟩,
        ⟨⟨true,764420607⟩,⟨true,761735888⟩⟩, ⟨⟨false,72235960⟩,⟨false,72584166⟩⟩,
        ⟨⟨true,7140954⟩,⟨true,7096123⟩⟩, ⟨⟨false,714502⟩,⟨false,720296⟩⟩,
        ⟨⟨true,74045⟩,⟨true,73245⟩⟩, ⟨⟨false,7584⟩,⟨false,7759⟩⟩, ⟨⟨true,864⟩,⟨true,764⟩⟩,
        ⟨⟨false,47⟩,⟨false,144⟩⟩, ⟨⟨true,70⟩,⟨false,27⟩⟩], [
        ⟨⟨false,1613192830868⟩,⟨false,1613574870387⟩⟩,
        ⟨⟨true,104671631540⟩,⟨true,104531027540⟩⟩, ⟨⟨false,8520134241⟩,⟨false,8540607335⟩⟩,
        ⟨⟨true,767995692⟩,⟨true,765297778⟩⟩, ⟨⟨false,72594658⟩,⟨false,72944787⟩⟩,
        ⟨⟨true,7178007⟩,⟨true,7132911⟩⟩, ⟨⟨false,718331⟩,⟨false,724155⟩⟩,
        ⟨⟨true,74455⟩,⟨true,73645⟩⟩, ⟨⟨false,7628⟩,⟨false,7802⟩⟩, ⟨⟨true,868⟩,⟨true,767⟩⟩,
        ⟨⟨false,47⟩,⟨false,145⟩⟩, ⟨⟨true,70⟩,⟨false,27⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2050723781215⟩,⟨false,2051166076878⟩⟩, [
        ⟨⟨false,2046248747862⟩,⟨false,2046697120704⟩⟩,
        ⟨⟨true,92692168401⟩,⟨true,92517466505⟩⟩, ⟨⟨false,8914450091⟩,⟨false,8936847372⟩⟩,
        ⟨⟨true,746129217⟩,⟨true,743303767⟩⟩, ⟨⟨false,73071633⟩,⟨false,73429548⟩⟩,
        ⟨⟨true,7101024⟩,⟨true,7055501⟩⟩, ⟨⟨false,716453⟩,⟨false,722329⟩⟩,
        ⟨⟨true,73966⟩,⟨true,73117⟩⟩, ⟨⟨false,7571⟩,⟨false,7794⟩⟩, ⟨⟨true,880⟩,⟨true,732⟩⟩,
        ⟨⟨false,31⟩,⟨false,176⟩⟩, ⟨⟨true,86⟩,⟨false,59⟩⟩], [
        ⟨⟨false,2050723781215⟩,⟨false,2051166076878⟩⟩,
        ⟨⟨true,93065556198⟩,⟨true,92890567385⟩⟩, ⟨⟨false,8951124281⟩,⟨false,8973603865⟩⟩,
        ⟨⟨true,749684244⟩,⟨true,746845419⟩⟩, ⟨⟨false,73431320⟩,⟨false,73791171⟩⟩,
        ⟨⟨true,7138027⟩,⟨true,7092237⟩⟩, ⟨⟨false,720285⟩,⟨false,726191⟩⟩,
        ⟨⟨true,74375⟩,⟨true,73517⟩⟩, ⟨⟨false,7615⟩,⟨false,7837⟩⟩, ⟨⟨true,884⟩,⟨true,735⟩⟩,
        ⟨⟨false,31⟩,⟨false,177⟩⟩, ⟨⟨true,86⟩,⟨false,59⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2304166231341⟩,⟨false,2304705080377⟩⟩, [
        ⟨⟨false,2298743072595⟩,⟨false,2299289084967⟩⟩,
        ⟨⟨true,71268355019⟩,⟨true,71068217807⟩⟩, ⟨⟨false,10803825028⟩,⟨false,10829626557⟩⟩,
        ⟨⟨true,573431186⟩,⟨true,570176653⟩⟩, ⟨⟨false,89367519⟩,⟨false,89784621⟩⟩,
        ⟨⟨true,5520171⟩,⟨true,5466726⟩⟩, ⟨⟨false,873437⟩,⟨false,880377⟩⟩,
        ⟨⟨true,58081⟩,⟨true,57068⟩⟩, ⟨⟨false,9188⟩,⟨false,9468⟩⟩, ⟨⟨true,734⟩,⟨true,537⟩⟩,
        ⟨⟨false,28⟩,⟨false,221⟩⟩, ⟨⟨true,102⟩,⟨false,91⟩⟩], [
        ⟨⟨false,2304166231341⟩,⟨false,2304705080377⟩⟩,
        ⟨⟨true,71555065899⟩,⟨true,71354686269⟩⟩, ⟨⟨false,10848683409⟩,⟨false,10874563772⟩⟩,
        ⟨⟨true,576192403⟩,⟨true,572923307⟩⟩, ⟨⟨false,89806032⟩,⟨false,90225343⟩⟩,
        ⟨⟨true,5549190⟩,⟨true,5495436⟩⟩, ⟨⟨false,878092⟩,⟨false,885069⟩⟩,
        ⟨⟨true,58403⟩,⟨true,57381⟩⟩, ⟨⟨false,9242⟩,⟨false,9520⟩⟩, ⟨⟨true,737⟩,⟨true,539⟩⟩,
        ⟨⟨false,28⟩,⟨false,222⟩⟩, ⟨⟨true,102⟩,⟨false,91⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
    ⟨true, ⟨⟨false,1957645571153⟩,⟨false,1958635726884⟩⟩, [
        ⟨⟨false,1949170282775⟩,⟨false,1950160003246⟩⟩,
        ⟨⟨true,178880621797⟩,⟨true,178617513955⟩⟩,
        ⟨⟨false,16887736504⟩,⟨false,16932390883⟩⟩, ⟨⟨true,1647121622⟩,⟨true,1640550472⟩⟩,
        ⟨⟨false,163071640⟩,⟨false,163977176⟩⟩, ⟨⟨true,16643371⟩,⟨true,16522861⟩⟩,
        ⟨⟨false,1700883⟩,⟨false,1716616⟩⟩, ⟨⟨true,179437⟩,⟨true,177386⟩⟩,
        ⟨⟨false,18687⟩,⟨false,18981⟩⟩, ⟨⟨true,2044⟩,⟨true,1968⟩⟩,
        ⟨⟨false,191⟩,⟨false,242⟩⟩, ⟨⟨true,52⟩,⟨true,2⟩⟩], [
        ⟨⟨false,1957645571153⟩,⟨false,1958635726884⟩⟩,
        ⟨⟨true,179705195421⟩,⟨true,179440928576⟩⟩,
        ⟨⟨false,16969592915⟩,⟨false,17014486698⟩⟩, ⟨⟨true,1655454631⟩,⟨true,1648845244⟩⟩,
        ⟨⟨false,163925608⟩,⟨false,164836673⟩⟩, ⟨⟨true,16733208⟩,⟨true,16611942⟩⟩,
        ⟨⟨false,1710277⟩,⟨false,1726110⟩⟩, ⟨⟨true,180450⟩,⟨true,178386⟩⟩,
        ⟨⟨false,18792⟩,⟨false,19091⟩⟩, ⟨⟨true,2057⟩,⟨true,1981⟩⟩,
        ⟨⟨false,193⟩,⟨false,243⟩⟩, ⟨⟨true,52⟩,⟨true,2⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,2839788001691⟩,⟨false,2841078307170⟩⟩, [
        ⟨⟨false,2830676631910⟩,⟨false,2831966231616⟩⟩,
        ⟨⟨true,209083991868⟩,⟨true,208728311682⟩⟩,
        ⟨⟨false,18155381217⟩,⟨false,18208185619⟩⟩, ⟨⟨true,1706152994⟩,⟨true,1698980708⟩⟩,
        ⟨⟨false,165904854⟩,⟨false,166852949⟩⟩, ⟨⟨true,16788256⟩,⟨true,16664768⟩⟩,
        ⟨⟨false,1708139⟩,⟨false,1724109⟩⟩, ⟨⟨true,179853⟩,⟨true,177748⟩⟩,
        ⟨⟨false,18688⟩,⟨false,19030⟩⟩, ⟨⟨true,2076⟩,⟨true,1952⟩⟩,
        ⟨⟨false,175⟩,⟨false,274⟩⟩, ⟨⟨true,84⟩,⟨false,14⟩⟩], [
        ⟨⟨false,2839788001691⟩,⟨false,2841078307170⟩⟩,
        ⟨⟨true,209938011803⟩,⟨true,209581046540⟩⟩,
        ⟨⟨false,18238659564⟩,⟨false,18291715824⟩⟩, ⟨⟨true,1714558246⟩,⟨true,1707346725⟩⟩,
        ⟨⟨false,166762474⟩,⟨false,167716172⟩⟩, ⟨⟨true,16878288⟩,⟨true,16754041⟩⟩,
        ⟨⟨false,1717543⟩,⟨false,1733614⟩⟩, ⟨⟨true,180866⟩,⟨true,178748⟩⟩,
        ⟨⟨false,18793⟩,⟨false,19140⟩⟩, ⟨⟨true,2089⟩,⟨true,1965⟩⟩,
        ⟨⟨false,177⟩,⟨false,275⟩⟩, ⟨⟨true,84⟩,⟨false,14⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,3192965534743⟩,⟨false,3194389788817⟩⟩, [
        ⟨⟨false,3183703132122⟩,⟨false,3185127086585⟩⟩,
        ⟨⟨true,200614980730⟩,⟨true,200225800238⟩⟩,
        ⟨⟨false,18456132374⟩,⟨false,18510472305⟩⟩, ⟨⟨true,1693704630⟩,⟨true,1686437901⟩⟩,
        ⟨⟨false,166464138⟩,⟨false,167418648⟩⟩, ⟨⟨true,16761837⟩,⟨true,16637883⟩⟩,
        ⟨⟨false,1709414⟩,⟨false,1725452⟩⟩, ⟨⟨true,179807⟩,⟨true,177654⟩⟩,
        ⟨⟨false,18673⟩,⟨false,19063⟩⟩, ⟨⟨true,2092⟩,⟨true,1920⟩⟩,
        ⟨⟨false,159⟩,⟨false,306⟩⟩, ⟨⟨true,100⟩,⟨false,46⟩⟩], [
        ⟨⟨false,3192965534743⟩,⟨false,3194389788817⟩⟩,
        ⟨⟨true,201462737101⟩,⟨true,201072296440⟩⟩,
        ⟨⟨false,18539692455⟩,⟨false,18594283589⟩⟩, ⟨⟨true,1702096595⟩,⟨true,1694790538⟩⟩,
        ⟨⟨false,167322409⟩,⟨false,168282529⟩⟩, ⟨⟨true,16851837⟩,⟨true,16727125⟩⟩,
        ⟨⟨false,1718820⟩,⟨false,1734958⟩⟩, ⟨⟨true,180820⟩,⟨true,178654⟩⟩,
        ⟨⟨false,18778⟩,⟨false,19173⟩⟩, ⟨⟨true,2105⟩,⟨true,1933⟩⟩,
        ⟨⟨false,161⟩,⟨false,307⟩⟩, ⟨⟨true,100⟩,⟨false,46⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,3318590489556⟩,⟨false,3320102232136⟩⟩, [
        ⟨⟨false,3308878120229⟩,⟨false,3310390186077⟩⟩,
        ⟨⟨true,190229482147⟩,⟨true,189827204393⟩⟩,
        ⟨⟨false,19352609870⟩,⟨false,19408870070⟩⟩, ⟨⟨true,1613302620⟩,⟨true,1605813719⟩⟩,
        ⟨⟨false,173931512⟩,⟨false,174912633⟩⟩, ⟨⟨true,16046622⟩,⟨true,15919191⟩⟩,
        ⟨⟨false,1779748⟩,⟨false,1796264⟩⟩, ⟨⟨true,172747⟩,⟨true,170505⟩⟩,
        ⟨⟨false,19375⟩,⟨false,19818⟩⟩, ⟨⟨true,2040⟩,⟨true,1819⟩⟩,
        ⟨⟨false,147⟩,⟨false,342⟩⟩, ⟨⟨true,116⟩,⟨false,78⟩⟩], [
        ⟨⟨false,3318590489556⟩,⟨false,3320102232136⟩⟩,
        ⟨⟨true,191036886780⟩,⟨true,190633359759⟩⟩,
        ⟨⟨false,19439919040⟩,⟨false,19496430610⟩⟩, ⟨⟨true,1621335294⟩,⟨true,1613806918⟩⟩,
        ⟨⟨false,174825123⟩,⟨false,175811926⟩⟩, ⟨⟨true,16133068⟩,⟨true,16004865⟩⟩,
        ⟨⟨false,1789518⟩,⟨false,1806138⟩⟩, ⟨⟨true,173720⟩,⟨true,171467⟩⟩,
        ⟨⟨false,19485⟩,⟨false,19932⟩⟩, ⟨⟨true,2052⟩,⟨true,1831⟩⟩,
        ⟨⟨false,149⟩,⟨false,343⟩⟩, ⟨⟨true,116⟩,⟨false,78⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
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
        (hz : (⟨⟨true,206158430208⟩,⟨true,188978561024⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 1 bands d0 d1 θ :=
    enclose (p := 1) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,206158430208⟩,⟨true,188978561024⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z32B0
