import Discharge.CalEarly.P1Z63D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z63B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P1Z63D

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

private def midA : Iv := ⟨⟨false,7406183517159⟩,⟨false,7407814274598⟩⟩
private def halfA : Iv := ⟨⟨false,3667730189219⟩,⟨false,3667750022660⟩⟩
private def midB : Iv := ⟨⟨false,14874814452950⟩,⟨false,14876504067269⟩⟩
private def halfB : Iv := ⟨⟨false,3800900746568⟩,⟨false,3800939770016⟩⟩
private def midDiff : Iv := ⟨⟨true,7468689792673⟩,⟨true,7468630935788⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3709985708207⟩,⟨true,3709952547033⟩⟩,
    ⟨⟨false,128646864252⟩,⟨false,128646909917⟩⟩, ⟨⟨false,444469592⟩,⟨false,444561616⟩⟩,
    ⟨⟨true,20151267⟩,⟨true,20150246⟩⟩, ⟨⟨true,492289⟩,⟨true,492198⟩⟩,
    ⟨⟨false,23615⟩,⟨false,23622⟩⟩, ⟨⟨false,537⟩,⟨false,541⟩⟩, ⟨⟨true,15⟩,⟨true,13⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3709953258534⟩,⟨false,3709985010533⟩⟩,
    ⟨⟨false,129442268403⟩,⟨false,129442619310⟩⟩, ⟨⟨false,827330034⟩,⟨false,827409732⟩⟩,
    ⟨⟨true,15627595⟩,⟨true,15626756⟩⟩, ⟨⟨true,779173⟩,⟨true,779117⟩⟩,
    ⟨⟨false,14840⟩,⟨false,14844⟩⟩, ⟨⟨false,822⟩,⟨false,825⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,950563454992⟩,⟨false,950720923160⟩⟩, [
        ⟨⟨false,946672136736⟩,⟨false,946833374996⟩⟩,
        ⟨⟨true,84289926434⟩,⟨true,84238713487⟩⟩, ⟨⟨false,7755810686⟩,⟨false,7765964181⟩⟩,
        ⟨⟨true,737605978⟩,⟨true,735971515⟩⟩, ⟨⟨false,71677253⟩,⟨false,71915836⟩⟩,
        ⟨⟨true,7168360⟩,⟨true,7135305⟩⟩, ⟨⟨false,723350⟩,⟨false,727820⟩⟩,
        ⟨⟨true,75049⟩,⟨true,74432⟩⟩, ⟨⟨false,7740⟩,⟨false,7851⟩⟩, ⟨⟨true,848⟩,⟨true,794⟩⟩,
        ⟨⟨false,64⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,11⟩⟩], [
        ⟨⟨false,950563454992⟩,⟨false,950720923160⟩⟩,
        ⟨⟨true,84659374103⟩,⟨true,84607845527⟩⟩, ⟨⟨false,7791765268⟩,⟨false,7801987849⟩⟩,
        ⟨⟨true,741196912⟩,⟨true,739551132⟩⟩, ⟨⟨false,72040188⟩,⟨false,72280436⟩⟩,
        ⟨⟨true,7205950⟩,⟨true,7172658⟩⟩, ⟨⟨false,727246⟩,⟨false,731744⟩⟩,
        ⟨⟨true,75463⟩,⟨true,74839⟩⟩, ⟨⟨false,7785⟩,⟨false,7894⟩⟩, ⟨⟨true,855⟩,⟨true,800⟩⟩,
        ⟨⟨false,65⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,11⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1630530926489⟩,⟨false,1630735151079⟩⟩, [
        ⟨⟨false,1626208232573⟩,⟨false,1626415827548⟩⟩,
        ⟨⟨true,105692645936⟩,⟨true,105609001810⟩⟩, ⟨⟨false,8616731822⟩,⟨false,8630427473⟩⟩,
        ⟨⟨true,776390291⟩,⟨true,774482285⟩⟩, ⟨⟨false,73501974⟩,⟨false,73760519⟩⟩,
        ⟨⟨true,7259461⟩,⟨true,7224966⟩⟩, ⟨⟨false,727853⟩,⟨false,732458⟩⟩,
        ⟨⟨true,75312⟩,⟨true,74645⟩⟩, ⟨⟨false,7733⟩,⟨false,7892⟩⟩, ⟨⟨true,880⟩,⟨true,778⟩⟩,
        ⟨⟨false,48⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,27⟩⟩], [
        ⟨⟨false,1630530926489⟩,⟨false,1630735151079⟩⟩,
        ⟨⟨true,106081465678⟩,⟨true,105997431899⟩⟩, ⟨⟨false,8653600943⟩,⟨false,8667372442⟩⟩,
        ⟨⟨true,780026709⟩,⟨true,778106857⟩⟩, ⟨⟨false,73867175⟩,⟨false,74127422⟩⟩,
        ⟨⟨true,7297168⟩,⟨true,7262433⟩⟩, ⟨⟨false,731755⟩,⟨false,736387⟩⟩,
        ⟨⟨true,75726⟩,⟨true,75053⟩⟩, ⟨⟨false,7778⟩,⟨false,7935⟩⟩, ⟨⟨true,887⟩,⟨true,784⟩⟩,
        ⟨⟨false,49⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,27⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2066126826987⟩,⟨false,2066372079516⟩⟩, [
        ⟨⟨false,2061589944181⟩,⟨false,2061838658680⟩⟩,
        ⟨⟨true,94170150437⟩,⟨true,94064616423⟩⟩, ⟨⟨false,9044143611⟩,⟨false,9059171738⟩⟩,
        ⟨⟨true,758243619⟩,⟨true,756232397⟩⟩, ⟨⟨false,74330704⟩,⟨false,74596823⟩⟩,
        ⟨⟨true,7219876⟩,⟨true,7184809⟩⟩, ⟨⟨false,729786⟩,⟨false,734467⟩⟩,
        ⟨⟨true,75234⟩,⟨true,74518⟩⟩, ⟨⟨false,7720⟩,⟨false,7927⟩⟩, ⟨⟨true,896⟩,⟨true,746⟩⟩,
        ⟨⟨false,32⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,59⟩⟩], [
        ⟨⟨false,2066126826987⟩,⟨false,2066372079516⟩⟩,
        ⟨⟨true,94549848510⟩,⟨true,94443959942⟩⟩, ⟨⟨false,9081428268⟩,⟨false,9096534178⟩⟩,
        ⟨⟨true,761860168⟩,⟨true,759836944⟩⟩, ⟨⟨false,74696884⟩,⟨false,74964718⟩⟩,
        ⟨⟨true,7257533⟩,⟨true,7222228⟩⟩, ⟨⟨false,733691⟩,⟨false,738397⟩⟩,
        ⟨⟨true,75648⟩,⟨true,74926⟩⟩, ⟨⟨false,7765⟩,⟨false,7970⟩⟩, ⟨⟨true,903⟩,⟨true,752⟩⟩,
        ⟨⟨false,33⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,59⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2316027236657⟩,⟨false,2316331688106⟩⟩, [
        ⟨⟨false,2310556981267⟩,⟨false,2310865548726⟩⟩,
        ⟨⟨true,73056563704⟩,⟨true,72935946637⟩⟩, ⟨⟨false,10905252486⟩,⟨false,10922203489⟩⟩,
        ⟨⟨true,588202080⟩,⟨true,585948001⟩⟩, ⟨⟨false,90370046⟩,⟨false,90673145⟩⟩,
        ⟨⟨true,5664385⟩,⟨true,5623977⟩⟩, ⟨⟨false,884215⟩,⟨false,889658⟩⟩,
        ⟨⟨true,59611⟩,⟨true,58764⟩⟩, ⟨⟨false,9311⟩,⟨false,9570⟩⟩, ⟨⟨true,752⟩,⟨true,553⟩⟩,
        ⟨⟨false,28⟩,⟨false,224⟩⟩, ⟨⟨true,102⟩,⟨false,91⟩⟩], [
        ⟨⟨false,2316027236657⟩,⟨false,2316331688106⟩⟩,
        ⟨⟨true,73350969108⟩,⟨true,73230029690⟩⟩, ⟨⟨false,10950587792⟩,⟨false,10967611878⟩⟩,
        ⟨⟨true,591037993⟩,⟨true,588771092⟩⟩, ⟨⟨false,90813728⟩,⟨false,91118756⟩⟩,
        ⟨⟨true,5694190⟩,⟨true,5653517⟩⟩, ⟨⟨false,888927⟩,⟨false,894403⟩⟩,
        ⟨⟨true,59941⟩,⟨true,59089⟩⟩, ⟨⟨false,9365⟩,⟨false,9622⟩⟩, ⟨⟨true,758⟩,⟨true,558⟩⟩,
        ⟨⟨false,29⟩,⟨false,224⟩⟩, ⟨⟨true,102⟩,⟨false,91⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
    ⟨true, ⟨⟨false,1991288187446⟩,⟨false,1991947640053⟩⟩, [
        ⟨⟨false,1982659723060⟩,⟨false,1983314822759⟩⟩,
        ⟨⟨true,182005446090⟩,⟨true,181829607705⟩⟩,
        ⟨⟨false,17203807258⟩,⟨false,17235275712⟩⟩, ⟨⟨true,1677182341⟩,⟨true,1672338944⟩⟩,
        ⟨⟨false,166327981⟩,⟨false,167019899⟩⟩, ⟨⟨true,16956394⟩,⟨true,16861579⟩⟩,
        ⟨⟨false,1736564⟩,⟨false,1749255⟩⟩, ⟨⟨true,182879⟩,⟨true,181184⟩⟩,
        ⟨⟨false,19095⟩,⟨false,19347⟩⟩, ⟨⟨true,2084⟩,⟨true,2013⟩⟩,
        ⟨⟨false,195⟩,⟨false,246⟩⟩, ⟨⟨true,52⟩,⟨true,2⟩⟩], [
        ⟨⟨false,1991288187446⟩,⟨false,1991947640053⟩⟩,
        ⟨⟨true,182845587435⟩,⟨true,182668461587⟩⟩,
        ⟨⟨false,17287248049⟩,⟨false,17318945354⟩⟩, ⟨⟨true,1685677099⟩,⟨true,1680798762⟩⟩,
        ⟨⟨false,167199357⟩,⟨false,167896248⟩⟩, ⟨⟨true,17048010⟩,⟨true,16952509⟩⟩,
        ⟨⟨false,1746161⟩,⟨false,1758937⟩⟩, ⟨⟨true,183912⟩,⟨true,182203⟩⟩,
        ⟨⟨false,19206⟩,⟨false,19458⟩⟩, ⟨⟨true,2095⟩,⟨true,2026⟩⟩,
        ⟨⟨false,197⟩,⟨false,247⟩⟩, ⟨⟨true,52⟩,⟨true,2⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,2878996158918⟩,⟨false,2879904888916⟩⟩, [
        ⟨⟨false,2869726573661⟩,⟨false,2870629815321⟩⟩,
        ⟨⟨true,212429355558⟩,⟨true,212188708511⟩⟩,
        ⟨⟨false,18483304197⟩,⟨false,18521091811⟩⟩, ⟨⟨true,1736693267⟩,⟨true,1731361972⟩⟩,
        ⟨⟨false,169191766⟩,⟨false,169919396⟩⟩, ⟨⟨true,17102478⟩,⟨true,17005099⟩⟩,
        ⟨⟨false,1743906⟩,⟨false,1756809⟩⟩, ⟨⟨true,183298⟩,⟨true,181549⟩⟩,
        ⟨⟨false,19096⟩,⟨false,19396⟩⟩, ⟨⟨true,2116⟩,⟨true,1997⟩⟩,
        ⟨⟨false,179⟩,⟨false,278⟩⟩, ⟨⟨true,84⟩,⟨false,14⟩⟩], [
        ⟨⟨false,2878996158918⟩,⟨false,2879904888916⟩⟩,
        ⟨⟨true,213299220669⟩,⟨true,213057141794⟩⟩,
        ⟨⟨false,18568180498⟩,⟨false,18606209441⟩⟩, ⟨⟨true,1745260957⟩,⟨true,1739893759⟩⟩,
        ⟨⟨false,170066834⟩,⟨false,170799502⟩⟩, ⟨⟨true,17194292⟩,⟨true,17096219⟩⟩,
        ⟨⟨false,1753514⟩,⟨false,1766503⟩⟩, ⟨⟨true,184332⟩,⟨true,182568⟩⟩,
        ⟨⟨false,19207⟩,⟨false,19507⟩⟩, ⟨⟨true,2127⟩,⟨true,2010⟩⟩,
        ⟨⟨false,181⟩,⟨false,279⟩⟩, ⟨⟨true,84⟩,⟨false,14⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,3230538139108⟩,⟨false,3231565592769⟩⟩, [
        ⟨⟨false,3221118683700⟩,⟨false,3222140816155⟩⟩,
        ⟨⟨true,204007509350⟩,⟨true,203744484289⟩⟩,
        ⟨⟨false,18782237310⟩,⟨false,18821025790⟩⟩, ⟨⟨true,1724320074⟩,⟨true,1718923079⟩⟩,
        ⟨⟨false,169747804⟩,⟨false,170480258⟩⟩, ⟨⟨true,17076203⟩,⟨true,16978448⟩⟩,
        ⟨⟨false,1745174⟩,⟨false,1758140⟩⟩, ⟨⟨true,183252⟩,⟨true,181455⟩⟩,
        ⟨⟨false,19081⟩,⟨false,19429⟩⟩, ⟨⟨true,2132⟩,⟨true,1965⟩⟩,
        ⟨⟨false,163⟩,⟨false,310⟩⟩, ⟨⟨true,100⟩,⟨false,46⟩⟩], [
        ⟨⟨false,3230538139108⟩,⟨false,3231565592769⟩⟩,
        ⟨⟨true,204871157766⟩,⟨true,204606721613⟩⟩,
        ⟨⟨false,18867393344⟩,⟨false,18906422464⟩⟩, ⟨⟨true,1732874568⟩,⟨true,1727441585⟩⟩,
        ⟨⟨false,170623519⟩,⟨false,171361015⟩⟩, ⟨⟨true,17167985⟩,⟨true,17069536⟩⟩,
        ⟨⟨false,1754784⟩,⟨false,1767837⟩⟩, ⟨⟨true,184286⟩,⟨true,182474⟩⟩,
        ⟨⟨false,19192⟩,⟨false,19540⟩⟩, ⟨⟨true,2143⟩,⟨true,1978⟩⟩,
        ⟨⟨false,165⟩,⟨false,311⟩⟩, ⟨⟨true,100⟩,⟨false,46⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,3354201727620⟩,⟨false,3355295901440⟩⟩, [
        ⟨⟨false,3344339665488⟩,⟨false,3345428905552⟩⟩,
        ⟨⟨true,193784378648⟩,⟨true,193513941517⟩⟩,
        ⟨⟨false,19664660318⟩,⟨false,19704570134⟩⟩, ⟨⟨true,1645180573⟩,⟨true,1639658650⟩⟩,
        ⟨⟨false,177098064⟩,⟨false,177845788⟩⟩, ⟨⟨true,16372151⟩,⟨true,16272225⟩⟩,
        ⟨⟨false,1814420⟩,⟨false,1827713⟩⟩, ⟨⟨true,176300⟩,⟨true,174431⟩⟩,
        ⟨⟨false,19773⟩,⟨false,20171⟩⟩, ⟨⟨true,2080⟩,⟨true,1865⟩⟩,
        ⟨⟨false,150⟩,⟨false,345⟩⟩, ⟨⟨true,116⟩,⟨false,78⟩⟩], [
        ⟨⟨false,3354201727620⟩,⟨false,3355295901440⟩⟩,
        ⟨⟨true,194608334952⟩,⟨true,194336492422⟩⟩,
        ⟨⟨false,19753504241⟩,⟨false,19793654195⟩⟩, ⟨⟨true,1653381610⟩,⟨true,1647823726⟩⟩,
        ⟨⟨false,178008558⟩,⟨false,178761363⟩⟩, ⟨⟨true,16460436⟩,⟨true,16359805⟩⟩,
        ⟨⟨false,1824391⟩,⟨false,1837771⟩⟩, ⟨⟨true,177298⟩,⟨true,175411⟩⟩,
        ⟨⟨false,19888⟩,⟨false,20286⟩⟩, ⟨⟨true,2091⟩,⟨true,1878⟩⟩,
        ⟨⟨false,152⟩,⟨false,347⟩⟩, ⟨⟨true,116⟩,⟨false,78⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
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
        (hz : (⟨⟨false,618475290624⟩,⟨false,627065225216⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 1 bands d0 d1 θ :=
    enclose (p := 1) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,618475290624⟩,⟨false,627065225216⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z63B0
