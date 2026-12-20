import Discharge.CalEarly.P1Z88D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z88B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P1Z88D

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

private def midA : Iv := ⟨⟨false,7479576165436⟩,⟨false,7480391737888⟩⟩
private def halfA : Iv := ⟨⟨false,3668627007247⟩,⟨false,3668637021637⟩⟩
private def midB : Iv := ⟨⟨false,14950863943592⟩,⟨false,14951709133202⟩⟩
private def halfB : Iv := ⟨⟨false,3802660770905⟩,⟨false,3802680373682⟩⟩
private def midDiff : Iv := ⟨⟨true,7471317395317⟩,⟨true,7471287778154⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3711403032097⟩,⟨true,3711385928454⟩⟩,
    ⟨⟨false,128648953849⟩,⟨false,128648977509⟩⟩, ⟨⟨false,448587242⟩,⟨false,448633327⟩⟩,
    ⟨⟨true,20105490⟩,⟨true,20104974⟩⟩, ⟨⟨true,496042⟩,⟨true,495993⟩⟩,
    ⟨⟨false,23514⟩,⟨false,23520⟩⟩, ⟨⟨false,540⟩,⟨false,544⟩⟩, ⟨⟨true,15⟩,⟨true,13⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3711386495774⟩,⟨false,3711402468230⟩⟩,
    ⟨⟨false,129458150765⟩,⟨false,129458328316⟩⟩, ⟨⟨false,830903482⟩,⟨false,830943373⟩⟩,
    ⟨⟨true,15591230⟩,⟨true,15590803⟩⟩, ⟨⟨true,781463⟩,⟨true,781431⟩⟩,
    ⟨⟨false,14779⟩,⟨false,14785⟩⟩, ⟨⟨false,826⟩,⟨false,830⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,957134510094⟩,⟨false,957218573580⟩⟩, [
        ⟨⟨false,953214514160⟩,⟨false,953301371073⟩⟩,
        ⟨⟨true,84886516062⟩,⟨true,84855565883⟩⟩, ⟨⟨false,7815514791⟩,⟨false,7822636122⟩⟩,
        ⟨⟨true,743128658⟩,⟨true,741884856⟩⟩, ⟨⟨false,72274689⟩,⟨false,72465792⟩⟩,
        ⟨⟨true,7224125⟩,⟨true,7196691⟩⟩, ⟨⟨false,729749⟩,⟨false,733557⟩⟩,
        ⟨⟨true,75649⟩,⟨true,75105⟩⟩, ⟨⟨false,7816⟩,⟨false,7914⟩⟩, ⟨⟨true,857⟩,⟨true,805⟩⟩,
        ⟨⟨false,65⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,11⟩⟩], [
        ⟨⟨false,957134510094⟩,⟨false,957218573580⟩⟩,
        ⟨⟨true,85258845253⟩,⟨true,85227549167⟩⟩, ⟨⟨false,7851758170⟩,⟨false,7858946220⟩⟩,
        ⟨⟨true,746748598⟩,⟨true,745494204⟩⟩, ⟨⟨false,72640730⟩,⟨false,72833375⟩⟩,
        ⟨⟨true,7262026⟩,⟨true,7234376⟩⟩, ⟨⟨false,733681⟩,⟨false,737516⟩⟩,
        ⟨⟨true,76063⟩,⟨true,75521⟩⟩, ⟨⟨false,7857⟩,⟨false,7960⟩⟩, ⟨⟨true,860⟩,⟨true,809⟩⟩,
        ⟨⟨false,65⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,10⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1638750012665⟩,⟨false,1638863358433⟩⟩, [
        ⟨⟨false,1634397081318⟩,⟨false,1634512515327⟩⟩,
        ⟨⟨true,106357508960⟩,⟨true,106304637717⟩⟩, ⟨⟨false,8680180213⟩,⟨false,8690200708⟩⟩,
        ⟨⟨true,782062086⟩,⟨true,780582900⟩⟩, ⟨⟨false,74109090⟩,⟨false,74317912⟩⟩,
        ⟨⟨true,7315606⟩,⟨true,7286862⟩⟩, ⟨⟨false,734279⟩,⟨false,738215⟩⟩,
        ⟨⟨true,75912⟩,⟨true,75320⟩⟩, ⟨⟨false,7809⟩,⟨false,7955⟩⟩, ⟨⟨true,889⟩,⟨true,789⟩⟩,
        ⟨⟨false,49⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,27⟩⟩], [
        ⟨⟨false,1638750012665⟩,⟨false,1638863358433⟩⟩,
        ⟨⟨true,106749297398⟩,⟨true,106696000206⟩⟩, ⟨⟨false,8717342412⟩,⟨false,8727436396⟩⟩,
        ⟨⟨true,785727722⟩,⟨true,784237435⟩⟩, ⟨⟨false,74477412⟩,⟨false,74687811⟩⟩,
        ⟨⟨true,7353628⟩,⟨true,7324663⟩⟩, ⟨⟨false,738217⟩,⟨false,742179⟩⟩,
        ⟨⟨true,76326⟩,⟨true,75736⟩⟩, ⟨⟨false,7850⟩,⟨false,8001⟩⟩, ⟨⟨true,892⟩,⟨true,793⟩⟩,
        ⟨⟨false,49⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,26⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2073442208089⟩,⟨false,2073587008239⟩⟩, [
        ⟨⟨false,2068875989090⟩,⟨false,2069022809701⟩⟩,
        ⟨⟨true,94869525451⟩,⟨true,94801492813⟩⟩, ⟨⟨false,9106129196⟩,⟨false,9117123422⟩⟩,
        ⟨⟨true,763982303⟩,⟨true,762419880⟩⟩, ⟨⟨false,74934617⟩,⟨false,75149874⟩⟩,
        ⟨⟨true,7276178⟩,⟨true,7246930⟩⟩, ⟨⟨false,736204⟩,⟨false,740212⟩⟩,
        ⟨⟨true,75834⟩,⟨true,75194⟩⟩, ⟨⟨false,7796⟩,⟨false,7990⟩⟩, ⟨⟨true,905⟩,⟨true,757⟩⟩,
        ⟨⟨false,33⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,59⟩⟩], [
        ⟨⟨false,2073442208089⟩,⟨false,2073587008239⟩⟩,
        ⟨⟨true,95252232154⟩,⟨true,95183805716⟩⟩, ⟨⟨false,9143705066⟩,⟨false,9154774674⟩⟩,
        ⟨⟨true,767628160⟩,⟨true,766054488⟩⟩, ⟨⟨false,75303914⟩,⟨false,75520762⟩⟩,
        ⟨⟨true,7314153⟩,⟨true,7284680⟩⟩, ⟨⟨false,740146⟩,⟨false,744177⟩⟩,
        ⟨⟨true,76248⟩,⟨true,75610⟩⟩, ⟨⟨false,7837⟩,⟨false,8036⟩⟩, ⟨⟨true,908⟩,⟨true,761⟩⟩,
        ⟨⟨false,33⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,58⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2321698570996⟩,⟨false,2321884249512⟩⟩, [
        ⟨⟨false,2316205850934⟩,⟨false,2316393968457⟩⟩,
        ⟨⟨true,73899755937⟩,⟨true,73821993331⟩⟩, ⟨⟨false,10954148089⟩,⟨false,10966292204⟩⟩,
        ⟨⟨true,595169846⟩,⟨true,593461912⟩⟩, ⟨⟨false,90855359⟩,⟨false,91095991⟩⟩,
        ⟨⟨true,5732396⟩,⟨true,5699169⟩⟩, ⟨⟨false,889454⟩,⟨false,894069⟩⟩,
        ⟨⟨true,60331⟩,⟨true,59580⟩⟩, ⟨⟨false,9374⟩,⟨false,9619⟩⟩, ⟨⟨true,763⟩,⟨true,566⟩⟩,
        ⟨⟨false,29⟩,⟨false,223⟩⟩, ⟨⟨true,102⟩,⟨false,91⟩⟩], [
        ⟨⟨false,2321698570996⟩,⟨false,2321884249512⟩⟩,
        ⟨⟨true,74197813904⟩,⟨true,74119682672⟩⟩, ⟨⟨false,10999712554⟩,⟨false,11011926744⟩⟩,
        ⟨⟨true,598041183⟩,⟨true,596321373⟩⟩, ⟨⟨false,91301542⟩,⟨false,91543944⟩⟩,
        ⟨⟨true,5762585⟩,⟨true,5729104⟩⟩, ⟨⟨false,894195⟩,⟨false,898839⟩⟩,
        ⟨⟨true,60664⟩,⟨true,59911⟩⟩, ⟨⟨false,9424⟩,⟨false,9672⟩⟩, ⟨⟨true,766⟩,⟨true,569⟩⟩,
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
    ⟨true, ⟨⟨false,2007302928734⟩,⟨false,2007791356998⟩⟩, [
        ⟨⟨false,1998601616729⟩,⟨false,1999083778204⟩⟩,
        ⟨⟨true,183490903537⟩,⟨true,183359107562⟩⟩,
        ⟨⟨false,17354354873⟩,⟨false,17379194355⟩⟩, ⟨⟨true,1691460027⟩,⟨true,1687484371⟩⟩,
        ⟨⟨false,167879853⟩,⟨false,168464488⟩⟩, ⟨⟨true,17104951⟩,⟨true,17023041⟩⟩,
        ⟨⟨false,1753579⟩,⟨false,1764740⟩⟩, ⟨⟨true,184511⟩,⟨true,182996⟩⟩,
        ⟨⟨false,19291⟩,⟨false,19519⟩⟩, ⟨⟨true,2101⟩,⟨true,2034⟩⟩,
        ⟨⟨false,198⟩,⟨false,248⟩⟩, ⟨⟨true,52⟩,⟨true,2⟩⟩], [
        ⟨⟨false,2007302928734⟩,⟨false,2007791356998⟩⟩,
        ⟨⟨true,184338450280⟩,⟨true,184205306619⟩⟩,
        ⟨⟨false,17438549662⟩,⟨false,17463612325⟩⟩, ⟨⟨true,1700031663⟩,⟨true,1696022753⟩⟩,
        ⟨⟨false,168759517⟩,⟨false,169348845⟩⟩, ⟨⟨true,17197410⟩,⟨true,17114858⟩⟩,
        ⟨⟨false,1763264⟩,⟨false,1774510⟩⟩, ⟨⟨true,185555⟩,⟨true,184026⟩⟩,
        ⟨⟨false,19402⟩,⟨false,19632⟩⟩, ⟨⟨true,2115⟩,⟨true,2046⟩⟩,
        ⟨⟨false,199⟩,⟨false,248⟩⟩, ⟨⟨true,52⟩,⟨true,3⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,2897641429082⟩,⟨false,2898353091780⟩⟩, [
        ⟨⟨false,2888296634626⟩,⟨false,2889000472903⟩⟩,
        ⟨⟨true,214018364407⟩,⟨true,213835390377⟩⟩,
        ⟨⟨false,18639444076⟩,⟨false,18669702489⟩⟩, ⟨⟨true,1751194847⟩,⟨true,1746787040⟩⟩,
        ⟨⟨false,170758060⟩,⟨false,171375024⟩⟩, ⟨⟨true,17251596⟩,⟨true,17167319⟩⟩,
        ⟨⟨false,1760962⟩,⟨false,1772325⟩⟩, ⟨⟨true,184931⟩,⟨true,183364⟩⟩,
        ⟨⟨false,19292⟩,⟨false,19568⟩⟩, ⟨⟨true,2133⟩,⟨true,2018⟩⟩,
        ⟨⟨false,182⟩,⟨false,280⟩⟩, ⟨⟨true,84⟩,⟨false,14⟩⟩], [
        ⟨⟨false,2897641429082⟩,⟨false,2898353091780⟩⟩,
        ⟨⟨true,214895765336⟩,⟨true,214711290370⟩⟩,
        ⟨⟨false,18725080743⟩,⟨false,18755574824⟩⟩, ⟨⟨true,1759839738⟩,⟨true,1755397728⟩⟩,
        ⟨⟨false,171641431⟩,⟨false,172263158⟩⟩, ⟨⟨true,17344254⟩,⟨true,17259328⟩⟩,
        ⟨⟨false,1770658⟩,⟨false,1782105⟩⟩, ⟨⟨true,185976⟩,⟨true,184394⟩⟩,
        ⟨⟨false,19403⟩,⟨false,19681⟩⟩, ⟨⟨true,2147⟩,⟨true,2030⟩⟩,
        ⟨⟨false,183⟩,⟨false,280⟩⟩, ⟨⟨true,84⟩,⟨false,13⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,3248419072440⟩,⟨false,3249241842816⟩⟩, [
        ⟨⟨false,3238924946929⟩,⟨false,3239739945500⟩⟩,
        ⟨⟨true,205618253072⟩,⟨true,205418259555⟩⟩,
        ⟨⟨false,18937542432⟩,⟨false,18968544779⟩⟩, ⟨⟨true,1738855998⟩,⟨true,1734396274⟩⟩,
        ⟨⟨false,171312629⟩,⟨false,171933646⟩⟩, ⟨⟨true,17225386⟩,⟨true,17140775⟩⟩,
        ⟨⟨false,1762228⟩,⟨false,1773649⟩⟩, ⟨⟨true,184885⟩,⟨true,183270⟩⟩,
        ⟨⟨false,19277⟩,⟨false,19601⟩⟩, ⟨⟨true,2149⟩,⟨true,1986⟩⟩,
        ⟨⟨false,166⟩,⟨false,312⟩⟩, ⟨⟨true,100⟩,⟨false,46⟩⟩], [
        ⟨⟨false,3248419072440⟩,⟨false,3249241842816⟩⟩,
        ⟨⟨true,206489458927⟩,⟨true,206287983224⟩⟩,
        ⟨⟨false,19023457904⟩,⟨false,19054695223⟩⟩, ⟨⟨true,1747487733⟩,⟨true,1742993725⟩⟩,
        ⟨⟨false,172196642⟩,⟨false,172822432⟩⟩, ⟨⟨true,17318011⟩,⟨true,17232751⟩⟩,
        ⟨⟨false,1771924⟩,⟨false,1783432⟩⟩, ⟨⟨true,185930⟩,⟨true,184300⟩⟩,
        ⟨⟨false,19388⟩,⟨false,19714⟩⟩, ⟨⟨true,2163⟩,⟨true,1998⟩⟩,
        ⟨⟨false,167⟩,⟨false,312⟩⟩, ⟨⟨true,100⟩,⟨false,45⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,3371172498765⟩,⟨false,3372051813832⟩⟩, [
        ⟨⟨false,3361239174847⟩,⟨false,3362110995548⟩⟩,
        ⟨⟨true,195470351109⟩,⟨true,195265662442⟩⟩,
        ⟨⟨false,19813463226⟩,⟨false,19845206423⟩⟩, ⟨⟨true,1660299814⟩,⟨true,1655761384⟩⟩,
        ⟨⟨false,178608848⟩,⟨false,179239748⟩⟩, ⟨⟨true,16526476⟩,⟨true,16440318⟩⟩,
        ⟨⟨false,1830974⟩,⟨false,1842652⟩⟩, ⟨⟨true,177982⟩,⟨true,176304⟩⟩,
        ⟨⟨false,19964⟩,⟨false,20339⟩⟩, ⟨⟨true,2099⟩,⟨true,1887⟩⟩,
        ⟨⟨false,153⟩,⟨false,347⟩⟩, ⟨⟨true,116⟩,⟨false,78⟩⟩], [
        ⟨⟨false,3371172498765⟩,⟨false,3372051813832⟩⟩,
        ⟨⟨true,196302169832⟩,⟨true,196096002496⟩⟩,
        ⟨⟨false,19903038321⟩,⟨false,19935015657⟩⟩, ⟨⟨true,1668580780⟩,⟨true,1664008183⟩⟩,
        ⟨⟨false,179527376⟩,⟨false,180163073⟩⟩, ⟨⟨true,16615631⟩,⟨true,16528810⟩⟩,
        ⟨⟨false,1841025⟩,⟨false,1852792⟩⟩, ⟨⟨true,178992⟩,⟨true,177295⟩⟩,
        ⟨⟨false,20079⟩,⟨false,20454⟩⟩, ⟨⟨true,2111⟩,⟨true,1898⟩⟩,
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
        (hz : (⟨⟨false,1005022347264⟩,⟨false,1009317314560⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 1 bands d0 d1 θ :=
    enclose (p := 1) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,1005022347264⟩,⟨false,1009317314560⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z88B0
