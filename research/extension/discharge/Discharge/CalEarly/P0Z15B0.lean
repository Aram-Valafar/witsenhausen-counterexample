import Discharge.CalEarly.P0Z15D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P0Z15B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P0Z15D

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

private def midA : Iv := ⟨⟨false,51539607552⟩,⟨false,57982058496⟩⟩
private def halfA : Iv := ⟨⟨false,3622480280928⟩,⟨false,3622480864817⟩⟩
private def midB : Iv := ⟨⟨false,7340960320385⟩,⟨false,7347482016959⟩⟩
private def halfB : Iv := ⟨⟨false,3666940431903⟩,⟨false,3667019093647⟩⟩
private def midDiff : Iv := ⟨⟨true,7289499958463⟩,⟨true,7289420712833⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3611305478718⟩,⟨true,3611260696078⟩⟩,
    ⟨⟨false,128620103321⟩,⟨false,128620104100⟩⟩, ⟨⟨false,3203951⟩,⟨false,3604450⟩⟩,
    ⟨⟨true,22857067⟩,⟨true,22857022⟩⟩, ⟨⟨true,4357⟩,⟨true,3871⟩⟩,
    ⟨⟨false,30109⟩,⟨false,30112⟩⟩, ⟨⟨false,4⟩,⟨false,6⟩⟩, ⟨⟨true,22⟩,⟨true,21⟩⟩,
    ⟨⟨true,1⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3611260772935⟩,⟨false,3611305478926⟩⟩,
    ⟨⟨false,128645069302⟩,⟨false,128645246391⟩⟩, ⟨⟨false,440804038⟩,⟨false,441171639⟩⟩,
    ⟨⟨true,20191804⟩,⟨true,20187751⟩⟩, ⟨⟨true,489154⟩,⟨true,488806⟩⟩,
    ⟨⟨false,23699⟩,⟨false,23712⟩⟩, ⟨⟨false,534⟩,⟨false,538⟩⟩, ⟨⟨true,15⟩,⟨true,13⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,487133181018⟩,⟨false,487426262351⟩⟩, [
        ⟨⟨false,485226293017⟩,⟨false,485520164534⟩⟩,
        ⟨⟨true,42216188134⟩,⟨true,42166785202⟩⟩, ⟨⟨false,3801325475⟩,⟨false,3807602663⟩⟩,
        ⟨⟨true,355093349⟩,⟨true,354191245⟩⟩, ⟨⟨false,33973157⟩,⟨false,34096861⟩⟩,
        ⟨⟨true,3356736⟩,⟨true,3340256⟩⟩, ⟨⟨false,335285⟩,⟨false,337468⟩⟩,
        ⟨⟨true,34534⟩,⟨true,34230⟩⟩, ⟨⟨false,3530⟩,⟨false,3600⟩⟩, ⟨⟨true,398⟩,⟨true,349⟩⟩,
        ⟨⟨false,19⟩,⟨false,68⟩⟩, ⟨⟨true,33⟩,⟨false,15⟩⟩], [
        ⟨⟨false,487133181018⟩,⟨false,487426262351⟩⟩,
        ⟨⟨true,42393894254⟩,⟨true,42344559772⟩⟩, ⟨⟨false,3818369999⟩,⟨false,3824677367⟩⟩,
        ⟨⟨true,356774375⟩,⟨true,355867323⟩⟩, ⟨⟨false,34141432⟩,⟨false,34265859⟩⟩,
        ⟨⟨true,3374026⟩,⟨true,3357442⟩⟩, ⟨⟨false,337067⟩,⟨false,339260⟩⟩,
        ⟨⟨true,34726⟩,⟨true,34412⟩⟩, ⟨⟨false,3549⟩,⟨false,3623⟩⟩, ⟨⟨true,401⟩,⟨true,351⟩⟩,
        ⟨⟨false,19⟩,⟨false,68⟩⟩, ⟨⟨true,33⟩,⟨false,15⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1027930442884⟩,⟨false,1028345637754⟩⟩, [
        ⟨⟨false,1025719262813⟩,⟨false,1026136359774⟩⟩,
        ⟨⟨true,57898171662⟩,⟨true,57820813044⟩⟩, ⟨⟨false,4407202486⟩,⟨false,4416052211⟩⟩,
        ⟨⟨true,381703877⟩,⟨true,380612874⟩⟩, ⟨⟨false,35202516⟩,⟨false,35339610⟩⟩,
        ⟨⟨true,3417258⟩,⟨true,3399812⟩⟩, ⟨⟨false,338237⟩,⟨false,340522⟩⟩,
        ⟨⟨true,34714⟩,⟨true,34362⟩⟩, ⟨⟨false,3520⟩,⟨false,3638⟩⟩, ⟨⟨true,430⟩,⟨true,333⟩⟩,
        ⟨⟨false,3⟩,⟨false,100⟩⟩, ⟨⟨true,65⟩,⟨false,31⟩⟩], [
        ⟨⟨false,1027930442884⟩,⟨false,1028345637754⟩⟩,
        ⟨⟨true,58089112723⟩,⟨true,58011883731⟩⟩, ⟨⟨false,4424863569⟩,⟨false,4433747157⟩⟩,
        ⟨⟨true,383415086⟩,⟨true,382318845⟩⟩, ⟨⟨false,35372284⟩,⟨false,35510118⟩⟩,
        ⟨⟨true,3434624⟩,⟨true,3417075⟩⟩, ⟨⟨false,340023⟩,⟨false,342317⟩⟩,
        ⟨⟨true,34906⟩,⟨true,34544⟩⟩, ⟨⟨false,3539⟩,⟨false,3661⟩⟩, ⟨⟨true,433⟩,⟨true,335⟩⟩,
        ⟨⟨false,3⟩,⟨false,100⟩⟩, ⟨⟨true,65⟩,⟨false,31⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,1566971841776⟩,⟨false,1567508529432⟩⟩, [
        ⟨⟨false,1564457294809⟩,⟨false,1564996989636⟩⟩,
        ⟨⟨true,42292999592⟩,⟨true,42187650584⟩⟩, ⟨⟨false,5011244113⟩,⟨false,5022651505⟩⟩,
        ⟨⟨true,355354149⟩,⟨true,354075191⟩⟩, ⟨⟨false,36429049⟩,⟨false,36579471⟩⟩,
        ⟨⟨true,3357808⟩,⟨true,3339403⟩⟩, ⟨⟨false,341186⟩,⟨false,343571⟩⟩,
        ⟨⟨true,34582⟩,⟨true,34182⟩⟩, ⟨⟨false,3510⟩,⟨false,3676⟩⟩, ⟨⟨true,446⟩,⟨true,301⟩⟩,
        ⟨⟨true,13⟩,⟨false,132⟩⟩, ⟨⟨true,81⟩,⟨false,63⟩⟩], [
        ⟨⟨false,1566971841776⟩,⟨false,1567508529432⟩⟩,
        ⟨⟨true,42470680926⟩,⟨true,42365522334⟩⟩, ⟨⟨false,5029520338⟩,⟨false,5040965253⟩⟩,
        ⟨⟨true,357035524⟩,⟨true,355751031⟩⟩, ⟨⟨false,36600309⟩,⟨false,36751487⟩⟩,
        ⟨⟨true,3375095⟩,⟨true,3356590⟩⟩, ⟨⟨false,342976⟩,⟨false,345370⟩⟩,
        ⟨⟨true,34774⟩,⟨true,34364⟩⟩, ⟨⟨false,3529⟩,⟨false,3699⟩⟩, ⟨⟨true,449⟩,⟨true,303⟩⟩,
        ⟨⟨true,13⟩,⟨false,132⟩⟩, ⟨⟨true,81⟩,⟨false,63⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2049375426371⟩,⟨false,2050201927905⟩⟩, [
        ⟨⟨false,2044972080712⟩,⟨false,2045802363797⟩⟩, ⟨⟨true,530935339⟩,⟨true,376579474⟩⟩,
        ⟨⟨false,8776523553⟩,⟨false,8794131515⟩⟩, ⟨⟨true,4476240⟩,⟨true,2306033⟩⟩,
        ⟨⟨false,70089555⟩,⟨false,70362244⟩⟩, ⟨⟨true,47691⟩,⟨true,12987⟩⟩,
        ⟨⟨false,673518⟩,⟨false,678058⟩⟩, ⟨⟨true,649⟩,⟨false,55⟩⟩,
        ⟨⟨false,7012⟩,⟨false,7248⟩⟩, ⟨⟨true,99⟩,⟨false,95⟩⟩, ⟨⟨false,5⟩,⟨false,200⟩⟩,
        ⟨⟨true,96⟩,⟨false,96⟩⟩], [
        ⟨⟨false,2049375426371⟩,⟨false,2050201927905⟩⟩, ⟨⟨true,532506176⟩,⟨true,378407364⟩⟩,
        ⟨⟨false,8811687895⟩,⟨false,8829362259⟩⟩, ⟨⟨true,4496655⟩,⟨true,2316030⟩⟩,
        ⟨⟨false,70427602⟩,⟨false,70701762⟩⟩, ⟨⟨true,47937⟩,⟨true,13037⟩⟩,
        ⟨⟨false,677075⟩,⟨false,681636⟩⟩, ⟨⟨true,655⟩,⟨false,62⟩⟩,
        ⟨⟨false,7048⟩,⟨false,7292⟩⟩, ⟨⟨true,101⟩,⟨false,94⟩⟩, ⟨⟨false,6⟩,⟨false,200⟩⟩,
        ⟨⟨true,96⟩,⟨false,96⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,96⟩⟩,
        ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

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
    ⟨true, ⟨⟨false,944764645664⟩,⟨false,945359094458⟩⟩, [
        ⟨⟨false,940895300864⟩,⟨false,941492496511⟩⟩,
        ⟨⟨true,83835086251⟩,⟨true,83734085868⟩⟩, ⟨⟨false,7710217913⟩,⟨false,7725898352⟩⟩,
        ⟨⟨true,733976127⟩,⟨true,731733874⟩⟩, ⟨⟨false,71274157⟩,⟨false,71579579⟩⟩,
        ⟨⟨true,7136681⟩,⟨true,7096243⟩⟩, ⟨⟨false,719509⟩,⟨false,724798⟩⟩,
        ⟨⟨true,74757⟩,⟨true,74049⟩⟩, ⟨⟨false,7703⟩,⟨false,7822⟩⟩, ⟨⟨true,842⟩,⟨true,790⟩⟩,
        ⟨⟨false,64⟩,⟨false,114⟩⟩, ⟨⟨true,38⟩,⟨false,10⟩⟩], [
        ⟨⟨false,944764645664⟩,⟨false,945359094458⟩⟩,
        ⟨⟨true,84202633102⟩,⟨true,84101175880⟩⟩, ⟨⟨false,7745978231⟩,⟨false,7761745715⟩⟩,
        ⟨⟨true,737550427⟩,⟨true,735294668⟩⟩, ⟨⟨false,71635248⟩,⟨false,71942587⟩⟩,
        ⟨⟨true,7174113⟩,⟨true,7133419⟩⟩, ⟨⟨false,723387⟩,⟨false,728709⟩⟩,
        ⟨⟨true,75171⟩,⟨true,74456⟩⟩, ⟨⟨false,7745⟩,⟨false,7867⟩⟩, ⟨⟨true,852⟩,⟨true,795⟩⟩,
        ⟨⟨false,64⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,10⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,1623272543164⟩,⟨false,1624022706175⟩⟩, [
        ⟨⟨false,1618972306900⟩,⟨false,1619725033976⟩⟩,
        ⟨⟨true,105208321584⟩,⟨true,105063344207⟩⟩, ⟨⟨false,8569632161⟩,⟨false,8589498850⟩⟩,
        ⟨⟨true,772740323⟩,⟨true,770188151⟩⟩, ⟨⟨false,73096827⟩,⟨false,73424288⟩⟩,
        ⟨⟨true,7227833⟩,⟨true,7185837⟩⟩, ⟨⟨false,724010⟩,⟨false,729442⟩⟩,
        ⟨⟨true,75020⟩,⟨true,74262⟩⟩, ⟨⟨false,7696⟩,⟨false,7863⟩⟩, ⟨⟨true,874⟩,⟨true,774⟩⟩,
        ⟨⟨false,48⟩,⟨false,146⟩⟩, ⟨⟨true,70⟩,⟨false,26⟩⟩], [
        ⟨⟨false,1623272543164⟩,⟨false,1624022706175⟩⟩,
        ⟨⟨true,105595221240⟩,⟨true,105449713209⟩⟩, ⟨⟨false,8606306402⟩,⟨false,8626267115⟩⟩,
        ⟨⟨true,776360114⟩,⟨true,773793886⟩⟩, ⟨⟨false,73460184⟩,⟨false,73789604⟩⟩,
        ⟨⟨true,7265387⟩,⟨true,7223126⟩⟩, ⟨⟨false,727894⟩,⟨false,733358⟩⟩,
        ⟨⟨true,75434⟩,⟨true,74669⟩⟩, ⟨⟨false,7738⟩,⟨false,7908⟩⟩, ⟨⟨true,884⟩,⟨true,779⟩⟩,
        ⟨⟨false,48⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,26⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,2059621155192⟩,⟨false,2060472946089⟩⟩, [
        ⟨⟨false,2055106457041⟩,⟨false,2055960978071⟩⟩,
        ⟨⟨true,93674467930⟩,⟨true,93500665508⟩⟩, ⟨⟨false,8997341208⟩,⟨false,9018888964⟩⟩,
        ⟨⟨true,754589175⟩,⟨true,751915317⟩⟩, ⟨⟨false,73925323⟩,⟨false,74261370⟩⟩,
        ⟨⟨true,7188283⟩,⟨true,7145661⟩⟩, ⟨⟨false,725940⟩,⟨false,731451⟩⟩,
        ⟨⟨true,74942⟩,⟨true,74135⟩⟩, ⟨⟨false,7683⟩,⟨false,7898⟩⟩, ⟨⟨true,890⟩,⟨true,742⟩⟩,
        ⟨⟨false,32⟩,⟨false,178⟩⟩, ⟨⟨true,86⟩,⟨false,58⟩⟩], [
        ⟨⟨false,2059621155192⟩,⟨false,2060472946089⟩⟩,
        ⟨⟨true,94052238953⟩,⟨true,93877941203⟩⟩, ⟨⟨false,9034431073⟩,⟨false,9056074887⟩⟩,
        ⟨⟨true,758189102⟩,⟨true,755501027⟩⟩, ⟨⟨false,74289655⟩,⟨false,74627677⟩⟩,
        ⟨⟨true,7225789⟩,⟨true,7182898⟩⟩, ⟨⟨false,729826⟩,⟨false,735369⟩⟩,
        ⟨⟨true,75356⟩,⟨true,74542⟩⟩, ⟨⟨false,7725⟩,⟨false,7943⟩⟩, ⟨⟨true,900⟩,⟨true,747⟩⟩,
        ⟨⟨false,32⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,58⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,2310895851036⟩,⟨false,2311918493858⟩⟩, [
        ⟨⟨false,2305442913966⟩,⟨false,2306468720895⟩⟩,
        ⟨⟨true,72450579377⟩,⟨true,72249111631⟩⟩, ⟨⟨false,10867703813⟩,⟨false,10892533392⟩⟩,
        ⟨⟨true,583743854⟩,⟨true,580680701⟩⟩, ⟨⟨false,90036538⟩,⟨false,90425377⟩⟩,
        ⟨⟨true,5626214⟩,⟨true,5576538⟩⟩, ⟨⟨false,880979⟩,⟨false,887445⟩⟩,
        ⟨⟨true,59263⟩,⟨true,58304⟩⟩, ⟨⟨false,9279⟩,⟨false,9550⟩⟩, ⟨⟨true,745⟩,⟨true,549⟩⟩,
        ⟨⟨false,28⟩,⟨false,223⟩⟩, ⟨⟨true,102⟩,⟨false,90⟩⟩], [
        ⟨⟨false,2310895851036⟩,⟨false,2311918493858⟩⟩,
        ⟨⟨true,72742634278⟩,⟨true,72540671505⟩⟩, ⟨⟨false,10912882275⟩,⟨false,10937807265⟩⟩,
        ⟨⟨true,586559667⟩,⟨true,583480980⟩⟩, ⟨⟨false,90478688⟩,⟨false,90869784⟩⟩,
        ⟨⟨true,5655839⟩,⟨true,5605857⟩⟩, ⟨⟨false,885680⟩,⟨false,892177⟩⟩,
        ⟨⟨true,59591⟩,⟨true,58625⟩⟩, ⟨⟨false,9331⟩,⟨false,9600⟩⟩, ⟨⟨true,754⟩,⟨true,553⟩⟩,
        ⟨⟨false,29⟩,⟨false,224⟩⟩, ⟨⟨true,102⟩,⟨false,90⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
        (hz : (⟨⟨false,274877906944⟩,⟨false,309237645312⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 0 bands d0 d1 θ :=
    enclose (p := 0) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,274877906944⟩,⟨false,309237645312⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P0Z15B0
