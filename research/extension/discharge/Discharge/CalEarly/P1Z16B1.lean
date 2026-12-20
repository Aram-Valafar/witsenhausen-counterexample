import Discharge.CalEarly.P1Z16D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z16B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P1Z16D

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

private def midA : Iv := ⟨⟨false,7148631112576⟩,⟨false,7151892843878⟩⟩
private def halfA : Iv := ⟨⟨false,3664650578420⟩,⟨false,3664690354392⟩⟩
private def midB : Iv := ⟨⟨false,14608067043804⟩,⟨false,14611446699476⟩⟩
private def halfB : Iv := ⟨⟨false,3794785352804⟩,⟨false,3794863501210⟩⟩
private def midDiff : Iv := ⟨⟨true,7459553855599⟩,⟨true,7459435931226⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3705050393478⟩,⟨true,3704988228075⟩⟩,
    ⟨⟨false,128640102298⟩,⟨false,128640194520⟩⟩, ⟨⟨false,429962967⟩,⟨false,430147087⟩⟩,
    ⟨⟨true,20310524⟩,⟨true,20308483⟩⟩, ⟨⟨true,478869⟩,⟨true,478691⟩⟩,
    ⟨⟨false,23971⟩,⟨false,23980⟩⟩, ⟨⟨false,524⟩,⟨false,528⟩⟩, ⟨⟨true,16⟩,⟨true,14⟩⟩,
    ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3704985162128⟩,⟨false,3705053514751⟩⟩,
    ⟨⟨false,129387984240⟩,⟨false,129388688377⟩⟩, ⟨⟨false,814756751⟩,⟨false,814916185⟩⟩,
    ⟨⟨true,15757578⟩,⟨true,15755903⟩⟩, ⟨⟨true,771084⟩,⟨true,770976⟩⟩,
    ⟨⟨false,15056⟩,⟨false,15062⟩⟩, ⟨⟨false,810⟩,⟨false,814⟩⟩, ⟨⟨true,10⟩,⟨true,8⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,927902407385⟩,⟨false,928201256453⟩⟩, [
        ⟨⟨false,924105463687⟩,⟨false,924409511378⟩⟩,
        ⟨⟨true,82274266278⟩,⟨true,82187301751⟩⟩, ⟨⟨false,7563455703⟩,⟨false,7578859121⟩⟩,
        ⟨⟨true,719753663⟩,⟨true,717450566⟩⟩, ⟨⟨false,69853850⟩,⟨false,70172974⟩⟩,
        ⟨⟨true,6994970⟩,⟨true,6952450⟩⟩, ⟨⟨false,704736⟩,⟨false,710296⟩⟩,
        ⟨⟨true,73255⟩,⟨true,72514⟩⟩, ⟨⟨false,7541⟩,⟨false,7666⟩⟩, ⟨⟨true,826⟩,⟨true,775⟩⟩,
        ⟨⟨false,63⟩,⟨false,111⟩⟩, ⟨⟨true,38⟩,⟨false,11⟩⟩], [
        ⟨⟨false,927902407385⟩,⟨false,928201256453⟩⟩,
        ⟨⟨true,82634571163⟩,⟨true,82547345044⟩⟩, ⟨⟨false,7598514676⟩,⟨false,7613990698⟩⟩,
        ⟨⟨true,723255881⟩,⟨true,720940302⟩⟩, ⟨⟨false,70207628⟩,⟨false,70528618⟩⟩,
        ⟨⟨true,7031639⟩,⟨true,6988866⟩⟩, ⟨⟨false,708535⟩,⟨false,714128⟩⟩,
        ⟨⟨true,73658⟩,⟨true,72916⟩⟩, ⟨⟨false,7582⟩,⟨false,7708⟩⟩, ⟨⟨true,831⟩,⟨true,779⟩⟩,
        ⟨⟨false,63⟩,⟨false,111⟩⟩, ⟨⟨true,39⟩,⟨false,11⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1602135471384⟩,⟨false,1602514313155⟩⟩, [
        ⟨⟨false,1597911215101⟩,⟨false,1598295772013⟩⟩,
        ⟨⟨true,103475835494⟩,⟨true,103337892422⟩⟩, ⟨⟨false,8414777557⟩,⟨false,8434846864⟩⟩,
        ⟨⟨true,758160081⟩,⟨true,755517086⟩⟩, ⟨⟨false,71657257⟩,⟨false,72000232⟩⟩,
        ⟨⟨true,7085251⟩,⟨true,7041059⟩⟩, ⟨⟨false,709184⟩,⟨false,714894⟩⟩,
        ⟨⟨true,73516⟩,⟨true,72726⟩⟩, ⟨⟨false,7534⟩,⟨false,7707⟩⟩, ⟨⟨true,858⟩,⟨true,759⟩⟩,
        ⟨⟨false,47⟩,⟨false,143⟩⟩, ⟨⟨true,70⟩,⟨false,27⟩⟩], [
        ⟨⟨false,1602135471384⟩,⟨false,1602514313155⟩⟩,
        ⟨⟨true,103855300913⟩,⟨true,103717033949⟩⟩, ⟨⟨false,8450741419⟩,⟨false,8470890006⟩⟩,
        ⟨⟨true,761707326⟩,⟨true,759051298⟩⟩, ⟨⟨false,72013276⟩,⟨false,72358159⟩⟩,
        ⟨⟨true,7122039⟩,⟨true,7077593⟩⟩, ⟨⟨false,712992⟩,⟨false,718733⟩⟩,
        ⟨⟨true,73919⟩,⟨true,73128⟩⟩, ⟨⟨false,7575⟩,⟨false,7749⟩⟩, ⟨⟨true,863⟩,⟨true,763⟩⟩,
        ⟨⟨false,47⟩,⟨false,143⟩⟩, ⟨⟨true,71⟩,⟨false,27⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2040933564518⟩,⟨false,2041372001092⟩⟩, [
        ⟨⟨false,2036492854310⟩,⟨false,2036937384321⟩⟩,
        ⟨⟨true,91855147172⟩,⟨true,91682994007⟩⟩, ⟨⟨false,8846096435⟩,⟨false,8868166691⟩⟩,
        ⟨⟨true,739847377⟩,⟨true,737063858⟩⟩, ⟨⟨false,72493315⟩,⟨false,72845989⟩⟩,
        ⟨⟨true,7045335⟩,⟨true,7000452⟩⟩, ⟨⟨false,711132⟩,⟨false,716924⟩⟩,
        ⟨⟨true,73437⟩,⟨true,72598⟩⟩, ⟨⟨false,7521⟩,⟨false,7742⟩⟩, ⟨⟨true,874⟩,⟨true,727⟩⟩,
        ⟨⟨false,31⟩,⟨false,175⟩⟩, ⟨⟨true,86⟩,⟨false,59⟩⟩], [
        ⟨⟨false,2040933564518⟩,⟨false,2041372001092⟩⟩,
        ⟨⟨true,92225395757⟩,⟨true,92052959377⟩⟩, ⟨⟨false,8882479997⟩,⟨false,8904631532⟩⟩,
        ⟨⟨true,743374565⟩,⟨true,740577843⟩⟩, ⟨⟨false,72850323⟩,⟨false,73204918⟩⟩,
        ⟨⟨true,7082072⟩,⟨true,7036934⟩⟩, ⟨⟨false,714943⟩,⟨false,720766⟩⟩,
        ⟨⟨true,73839⟩,⟨true,73000⟩⟩, ⟨⟨false,7562⟩,⟨false,7784⟩⟩, ⟨⟨true,879⟩,⟨true,731⟩⟩,
        ⟨⟨false,31⟩,⟨false,175⟩⟩, ⟨⟨true,87⟩,⟨false,59⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2296711557570⟩,⟨false,2297246829978⟩⟩, [
        ⟨⟨false,2291314603646⟩,⟨false,2291857050668⟩⟩,
        ⟨⟨true,70241031997⟩,⟨true,70043355379⟩⟩, ⟨⟨false,10751680060⟩,⟨false,10777155342⟩⟩,
        ⟨⟨true,565719574⟩,⟨true,562505913⟩⟩, ⟨⟨false,88919114⟩,⟨false,89331196⟩⟩,
        ⟨⟨true,5452395⟩,⟨true,5399555⟩⟩, ⟨⟨false,869263⟩,⟨false,876123⟩⟩,
        ⟨⟨true,57442⟩,⟨true,56439⟩⟩, ⟨⟨false,9151⟩,⟨false,9426⟩⟩, ⟨⟨true,727⟩,⟨true,531⟩⟩,
        ⟨⟨false,28⟩,⟨false,220⟩⟩, ⟨⟨true,102⟩,⟨false,91⟩⟩], [
        ⟨⟨false,2296711557570⟩,⟨false,2297246829978⟩⟩,
        ⟨⟨true,70523886841⟩,⟨true,70325971820⟩⟩, ⟨⟨false,10796313004⟩,⟨false,10821866017⟩⟩,
        ⟨⟨true,568446909⟩,⟨true,565218807⟩⟩, ⟨⟨false,89355522⟩,⟨false,89769805⟩⟩,
        ⟨⟨true,5481090⟩,⟨true,5427956⟩⟩, ⟨⟨false,873902⟩,⟨false,880796⟩⟩,
        ⟨⟨true,57760⟩,⟨true,56750⟩⟩, ⟨⟨false,9199⟩,⟨false,9479⟩⟩, ⟨⟨true,731⟩,⟨true,534⟩⟩,
        ⟨⟨false,28⟩,⟨false,221⟩⟩, ⟨⟨true,103⟩,⟨false,91⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
    ⟨true, ⟨⟨false,1936290795550⟩,⟨false,1937263322685⟩⟩, [
        ⟨⟨false,1927925651170⟩,⟨false,1928898465222⟩⟩,
        ⟨⟨true,176735623090⟩,⟨true,176469527067⟩⟩,
        ⟨⟨false,16667036643⟩,⟨false,16712288843⟩⟩, ⟨⟨true,1624173593⟩,⟨true,1617524285⟩⟩,
        ⟨⟨false,160635791⟩,⟨false,161550079⟩⟩, ⟨⟨true,16383436⟩,⟨true,16262049⟩⟩,
        ⟨⟨false,1672668⟩,⟨false,1688479⟩⟩, ⟨⟨true,176363⟩,⟨true,174309⟩⟩,
        ⟨⟨false,18347⟩,⟨false,18641⟩⟩, ⟨⟨true,2003⟩,⟨true,1929⟩⟩,
        ⟨⟨false,187⟩,⟨false,239⟩⟩, ⟨⟨true,51⟩,⟨true,2⟩⟩], [
        ⟨⟨false,1936290795550⟩,⟨false,1937263322685⟩⟩,
        ⟨⟨true,177548643388⟩,⟨true,177281442601⟩⟩,
        ⟨⟨false,16747675965⟩,⟨false,16793163197⟩⟩, ⟨⟨true,1632375828⟩,⟨true,1625688687⟩⟩,
        ⟨⟨false,161475648⟩,⟨false,162395422⟩⟩, ⟨⟨true,16471730⟩,⟨true,16349583⟩⟩,
        ⟨⟨false,1681886⟩,⟨false,1697804⟩⟩, ⟨⟨true,177359⟩,⟨true,175287⟩⟩,
        ⟨⟨false,18451⟩,⟨false,18751⟩⟩, ⟨⟨true,2018⟩,⟨true,1939⟩⟩,
        ⟨⟨false,188⟩,⟨false,240⟩⟩, ⟨⟨true,51⟩,⟨true,2⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,2814872014461⟩,⟨false,2816139829180⟩⟩, [
        ⟨⟨false,2805876218025⟩,⟨false,2807144167570⟩⟩,
        ⟨⟨true,206731799857⟩,⟨true,206370704188⟩⟩,
        ⟨⟨false,17923640697⟩,⟨false,17977186453⟩⟩, ⟨⟨true,1682615258⟩,⟨true,1675357291⟩⟩,
        ⟨⟨false,163436071⟩,⟨false,164393273⟩⟩, ⟨⟨true,16526495⟩,⟨true,16402118⟩⟩,
        ⟨⟨false,1679819⟩,⟨false,1695870⟩⟩, ⟨⟨true,176773⟩,⟨true,174663⟩⟩,
        ⟨⟨false,18348⟩,⟨false,18690⟩⟩, ⟨⟨true,2035⟩,⟨true,1913⟩⟩,
        ⟨⟨false,171⟩,⟨false,271⟩⟩, ⟨⟨true,83⟩,⟨false,14⟩⟩], [
        ⟨⟨false,2814872014461⟩,⟨false,2816139829180⟩⟩,
        ⟨⟨true,207573967575⟩,⟨true,207211644909⟩⟩,
        ⟨⟨false,18005685644⟩,⟨false,18059478730⟩⟩, ⟨⟨true,1690888816⟩,⟨true,1683592029⟩⟩,
        ⟨⟨false,164279525⟩,⟨false,165242294⟩⟩, ⟨⟨true,16614981⟩,⟨true,16489839⟩⟩,
        ⟨⟨false,1689049⟩,⟨false,1705205⟩⟩, ⟨⟨true,177769⟩,⟨true,175642⟩⟩,
        ⟨⟨false,18452⟩,⟨false,18800⟩⟩, ⟨⟨true,2050⟩,⟨true,1923⟩⟩,
        ⟨⟨false,172⟩,⟨false,272⟩⟩, ⟨⟨true,83⟩,⟨false,14⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,3169119754417⟩,⟨false,3170520308227⟩⟩, [
        ⟨⟨false,3159971665656⟩,⟨false,3161372793607⟩⟩,
        ⟨⟨true,198205749548⟩,⟨true,197809834382⟩⟩,
        ⟨⟨false,18226841631⟩,⟨false,18281992047⟩⟩, ⟨⟨true,1670050540⟩,⟨true,1662694017⟩⟩,
        ⟨⟨false,164001192⟩,⟨false,164965046⟩⟩, ⟨⟨true,16499772⟩,⟨true,16374920⟩⟩,
        ⟨⟨false,1681110⟩,⟨false,1697231⟩⟩, ⟨⟨true,176727⟩,⟨true,174568⟩⟩,
        ⟨⟨false,18333⟩,⟨false,18723⟩⟩, ⟨⟨true,2051⟩,⟨true,1881⟩⟩,
        ⟨⟨false,155⟩,⟨false,303⟩⟩, ⟨⟨true,99⟩,⟨false,46⟩⟩], [
        ⟨⟨false,3169119754417⟩,⟨false,3170520308227⟩⟩,
        ⟨⟨true,199041594067⟩,⟨true,198644477596⟩⟩,
        ⟨⟨false,18309171199⟩,⟨false,18364568476⟩⟩, ⟨⟨true,1678310659⟩,⟨true,1670915216⟩⟩,
        ⟨⟨false,164845304⟩,⟨false,165814733⟩⟩, ⟨⟨true,16588224⟩,⟨true,16462608⟩⟩,
        ⟨⟨false,1690342⟩,⟨false,1706568⟩⟩, ⟨⟨true,177723⟩,⟨true,175547⟩⟩,
        ⟨⟨false,18437⟩,⟨false,18833⟩⟩, ⟨⟨true,2066⟩,⟨true,1891⟩⟩,
        ⟨⟨false,156⟩,⟨false,304⟩⟩, ⟨⟨true,99⟩,⟨false,46⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,3296038289048⟩,⟨false,3297526564561⟩⟩, [
        ⟨⟨false,3286434763143⟩,⟨false,3287924279878⟩⟩,
        ⟨⟨true,187703830658⟩,⟨true,187294208801⟩⟩,
        ⟨⟨false,19134141936⟩,⟨false,19191309253⟩⟩, ⟨⟨true,1588614428⟩,⟨true,1581023370⟩⟩,
        ⟨⟨false,171569907⟩,⟨false,172561910⟩⟩, ⟨⟨true,15774393⟩,⟨true,15645880⟩⟩,
        ⟨⟨false,1752484⟩,⟨false,1769105⟩⟩, ⟨⟨true,169556⟩,⟨true,167308⟩⟩,
        ⟨⟨false,19049⟩,⟨false,19489⟩⟩, ⟨⟨true,1997⟩,⟨true,1779⟩⟩,
        ⟨⟨false,143⟩,⟨false,339⟩⟩, ⟨⟨true,115⟩,⟨false,78⟩⟩], [
        ⟨⟨false,3296038289048⟩,⟨false,3297526564561⟩⟩,
        ⟨⟨true,188498801077⟩,⟨true,188087990695⟩⟩,
        ⟨⟨false,19220271785⟩,⟨false,19277686120⟩⟩, ⟨⟨true,1596510119⟩,⟨true,1588879982⟩⟩,
        ⟨⟨false,172449889⟩,⟨false,173447536⟩⟩, ⟨⟨true,15859237⟩,⟨true,15729942⟩⟩,
        ⟨⟨false,1762084⟩,⟨false,1778815⟩⟩, ⟨⟨true,170517⟩,⟨true,168246⟩⟩,
        ⟨⟨false,19155⟩,⟨false,19603⟩⟩, ⟨⟨true,2012⟩,⟨true,1789⟩⟩,
        ⟨⟨false,144⟩,⟨false,340⟩⟩, ⟨⟨true,115⟩,⟨false,78⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
        (hz : (⟨⟨true,738734374912⟩,⟨true,721554505728⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 1 bands d0 d1 θ :=
    enclose (p := 1) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,738734374912⟩,⟨true,721554505728⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z16B1
