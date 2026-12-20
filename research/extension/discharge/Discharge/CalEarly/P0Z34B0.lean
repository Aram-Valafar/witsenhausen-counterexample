import Discharge.CalEarly.P0Z34D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P0Z34B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P0Z34D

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

private def midA : Iv := ⟨⟨false,202937204736⟩,⟨false,204547817472⟩⟩
private def halfA : Iv := ⟨⟨false,3622512162757⟩,⟨false,3622512705861⟩⟩
private def midB : Iv := ⟨⟨false,7494256797848⟩,⟨false,7495888022851⟩⟩
private def halfB : Iv := ⟨⟨false,3668807430354⟩,⟨false,3668827499519⟩⟩
private def midDiff : Iv := ⟨⟨true,7291340205379⟩,⟨true,7291319593112⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3612344164116⟩,⟨true,3612332527271⟩⟩,
    ⟨⟨false,128620061179⟩,⟨false,128620061905⟩⟩, ⟨⟨false,12615219⟩,⟨false,12715353⟩⟩,
    ⟨⟨true,22854850⟩,⟨true,22854809⟩⟩, ⟨⟨true,15367⟩,⟨true,15243⟩⟩,
    ⟨⟨false,30103⟩,⟨false,30106⟩⟩, ⟨⟨false,17⟩,⟨false,19⟩⟩, ⟨⟨true,22⟩,⟨true,21⟩⟩,
    ⟨⟨true,1⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3612332534094⟩,⟨false,3612344162130⟩⟩,
    ⟨⟨false,128649380812⟩,⟨false,128649428469⟩⟩, ⟨⟨false,449409800⟩,⟨false,449501993⟩⟩,
    ⟨⟨true,20096314⟩,⟨true,20095287⟩⟩, ⟨⟨true,496840⟩,⟨true,496748⟩⟩,
    ⟨⟨false,23493⟩,⟨false,23500⟩⟩, ⟨⟨false,540⟩,⟨false,544⟩⟩, ⟨⟨true,15⟩,⟨true,13⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,493749513438⟩,⟨false,493834368322⟩⟩, [
        ⟨⟨false,491814923001⟩,⟨false,491900187777⟩⟩,
        ⟨⟨true,42791048599⟩,⟨true,42775193225⟩⟩, ⟨⟨false,3859111659⟩,⟨false,3861118354⟩⟩,
        ⟨⟨true,360218297⟩,⟨true,359822772⟩⟩, ⟨⟨false,34534406⟩,⟨false,34599763⟩⟩,
        ⟨⟨true,3407109⟩,⟨true,3397277⟩⟩, ⟨⟨false,341179⟩,⟨false,342597⟩⟩,
        ⟨⟨true,35066⟩,⟨true,34843⟩⟩, ⟨⟨false,3594⟩,⟨false,3658⟩⟩, ⟨⟨true,405⟩,⟨true,357⟩⟩,
        ⟨⟨false,20⟩,⟨false,68⟩⟩, ⟨⟨true,33⟩,⟨false,15⟩⟩], [
        ⟨⟨false,493749513438⟩,⟨false,493834368322⟩⟩,
        ⟨⟨true,42971435702⟩,⟨true,42955678656⟩⟩, ⟨⟨false,3876426819⟩,⟨false,3878455900⟩⟩,
        ⟨⟨true,361925613⟩,⟨true,361526407⟩⟩, ⟨⟨false,34705533⟩,⟨false,34771431⟩⟩,
        ⟨⟨true,3424673⟩,⟨true,3414761⟩⟩, ⟨⟨false,342986⟩,⟨false,344423⟩⟩,
        ⟨⟨true,35256⟩,⟨true,35032⟩⟩, ⟨⟨false,3614⟩,⟨false,3677⟩⟩, ⟨⟨true,406⟩,⟨true,358⟩⟩,
        ⟨⟨false,20⟩,⟨false,68⟩⟩, ⟨⟨true,33⟩,⟨false,15⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1036986478573⟩,⟨false,1037116164742⟩⟩, [
        ⟨⟨false,1034745427711⟩,⟨false,1034876233661⟩⟩,
        ⟨⟨true,58568227236⟩,⟨true,58543979717⟩⟩, ⟨⟨false,4470257790⟩,⟨false,4473770194⟩⟩,
        ⟨⟨true,387026548⟩,⟨true,386502268⟩⟩, ⟨⟨false,35776885⟩,⟨false,35852210⟩⟩,
        ⟨⟨true,3468120⟩,⟨true,3457519⟩⟩, ⟨⟨false,344166⟩,⟨false,345674⟩⟩,
        ⟨⟨true,35249⟩,⟨true,34976⟩⟩, ⟨⟨false,3584⟩,⟨false,3696⟩⟩, ⟨⟨true,437⟩,⟨true,341⟩⟩,
        ⟨⟨false,4⟩,⟨false,100⟩⟩, ⟨⟨true,65⟩,⟨false,31⟩⟩], [
        ⟨⟨false,1036986478573⟩,⟨false,1037116164742⟩⟩,
        ⟨⟨true,58761966253⟩,⟨true,58737872266⟩⟩, ⟨⟨false,4488195267⟩,⟨false,4491733642⟩⟩,
        ⟨⟨true,388764334⟩,⟨true,388236097⟩⟩, ⟨⟨false,35949517⟩,⟨false,36025402⟩⟩,
        ⟨⟨true,3485763⟩,⟨true,3475079⟩⟩, ⟨⟨false,345978⟩,⟨false,347504⟩⟩,
        ⟨⟨true,35439⟩,⟨true,35166⟩⟩, ⟨⟨false,3604⟩,⟨false,3715⟩⟩, ⟨⟨true,438⟩,⟨true,342⟩⟩,
        ⟨⟨false,4⟩,⟨false,100⟩⟩, ⟨⟨true,65⟩,⟨false,31⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,1573689846739⟩,⟨false,1573863304663⟩⟩, [
        ⟨⟨false,1571147980774⟩,⟨false,1571323247076⟩⟩,
        ⟨⟨true,43057311835⟩,⟨true,43024324748⟩⟩, ⟨⟨false,5070163048⟩,⟨false,5075136998⟩⟩,
        ⟨⟨true,360870800⟩,⟨true,360221198⟩⟩, ⟨⟨false,36993943⟩,⟨false,37078982⟩⟩,
        ⟨⟨true,3409143⟩,⟨true,3397798⟩⟩, ⟨⟨false,347088⟩,⟨false,348686⟩⟩,
        ⟨⟨true,35118⟩,⟨true,34797⟩⟩, ⟨⟨false,3574⟩,⟨false,3734⟩⟩, ⟨⟨true,453⟩,⟨true,309⟩⟩,
        ⟨⟨true,12⟩,⟨false,132⟩⟩, ⟨⟨true,81⟩,⟨false,63⟩⟩], [
        ⟨⟨false,1573689846739⟩,⟨false,1573863304663⟩⟩,
        ⟨⟨true,43237907222⟩,⟨true,43205127680⟩⟩, ⟨⟨false,5088710118⟩,⟨false,5093713511⟩⟩,
        ⟨⟨true,362579026⟩,⟨true,361925205⟩⟩, ⟨⟨false,37168051⟩,⟨false,37253665⟩⟩,
        ⟨⟨true,3426711⟩,⟨true,3415281⟩⟩, ⟨⟨false,348906⟩,⟨false,350519⟩⟩,
        ⟨⟨true,35308⟩,⟨true,34987⟩⟩, ⟨⟨false,3594⟩,⟨false,3753⟩⟩, ⟨⟨true,454⟩,⟨true,310⟩⟩,
        ⟨⟨true,12⟩,⟨false,132⟩⟩, ⟨⟨true,81⟩,⟨false,63⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2049837438843⟩,⟨false,2050091455012⟩⟩, [
        ⟨⟨false,2045434201719⟩,⟨false,2045690391559⟩⟩,
        ⟨⟨true,1856181743⟩,⟨true,1807592682⟩⟩, ⟨⟨false,8783287766⟩,⟨false,8790137821⟩⟩,
        ⟨⟨true,14981650⟩,⟨true,13959459⟩⟩, ⟨⟨false,70165521⟩,⟨false,70312435⟩⟩,
        ⟨⟨true,147932⟩,⟨true,127249⟩⟩, ⟨⟨false,674446⟩,⟨false,677397⟩⟩,
        ⟨⟨true,1696⟩,⟨true,1165⟩⟩, ⟨⟨false,7018⟩,⟨false,7237⟩⟩, ⟨⟨true,114⟩,⟨false,79⟩⟩,
        ⟨⟨false,5⟩,⟨false,198⟩⟩, ⟨⟨true,96⟩,⟨false,96⟩⟩], [
        ⟨⟨false,2049837438843⟩,⟨false,2050091455012⟩⟩,
        ⟨⟨true,1863285212⟩,⟨true,1814994229⟩⟩, ⟨⟨false,8818468313⟩,⟨false,8825365525⟩⟩,
        ⟨⟨true,15054473⟩,⟨true,14024591⟩⟩, ⟨⟨false,70503824⟩,⟨false,70651828⟩⟩,
        ⟨⟨true,148729⟩,⟨true,127885⟩⟩, ⟨⟨false,678000⟩,⟨false,680980⟩⟩,
        ⟨⟨true,1706⟩,⟨true,1171⟩⟩, ⟨⟨false,7058⟩,⟨false,7277⟩⟩, ⟨⟨true,111⟩,⟨false,82⟩⟩,
        ⟨⟨false,5⟩,⟨false,198⟩⟩, ⟨⟨true,96⟩,⟨false,96⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
    ⟨true, ⟨⟨false,958454615800⟩,⟨false,958612806703⟩⟩, [
        ⟨⟨false,954527997469⟩,⟨false,954688224653⟩⟩,
        ⟨⟨true,85024105102⟩,⟨true,84991018017⟩⟩, ⟨⟨false,7829568271⟩,⟨false,7836510398⟩⟩,
        ⟨⟨true,744551053⟩,⟨true,743357607⟩⟩, ⟨⟨false,72430777⟩,⟨false,72613895⟩⟩,
        ⟨⟨true,7239763⟩,⟨true,7213419⟩⟩, ⟨⟨false,731564⟩,⟨false,735226⟩⟩,
        ⟨⟨true,75827⟩,⟨true,75306⟩⟩, ⟨⟨false,7837⟩,⟨false,7933⟩⟩, ⟨⟨true,858⟩,⟨true,808⟩⟩,
        ⟨⟨false,65⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,10⟩⟩], [
        ⟨⟨false,958454615800⟩,⟨false,958612806703⟩⟩,
        ⟨⟨true,85397186089⟩,⟨true,85363701138⟩⟩, ⟨⟨false,7865886258⟩,⟨false,7872898422⟩⟩,
        ⟨⟨true,748179188⟩,⟨true,746974986⟩⟩, ⟨⟨false,72797688⟩,⟨false,72982351⟩⟩,
        ⟨⟨true,7277756⟩,⟨true,7251199⟩⟩, ⟨⟨false,735500⟩,⟨false,739197⟩⟩,
        ⟨⟨true,76245⟩,⟨true,75720⟩⟩, ⟨⟨false,7880⟩,⟨false,7979⟩⟩, ⟨⟨true,861⟩,⟨true,811⟩⟩,
        ⟨⟨false,65⟩,⟨false,115⟩⟩, ⟨⟨true,39⟩,⟨false,10⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,1640400470939⟩,⟨false,1640606577704⟩⟩, [
        ⟨⟨false,1636040386443⟩,⟨false,1636247700286⟩⟩,
        ⟨⟨true,106516580326⟩,⟨true,106464154534⟩⟩, ⟨⟨false,8695505809⟩,⟨false,8705172232⟩⟩,
        ⟨⟨true,783542677⟩,⟨true,782124754⟩⟩, ⟨⟨false,74269005⟩,⟨false,74469182⟩⟩,
        ⟨⟨true,7331421⟩,⟨true,7303802⟩⟩, ⟨⟨false,736105⟩,⟨false,739891⟩⟩,
        ⟨⟨true,76091⟩,⟨true,75521⟩⟩, ⟨⟨false,7830⟩,⟨false,7974⟩⟩, ⟨⟨true,890⟩,⟨true,792⟩⟩,
        ⟨⟨false,49⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,26⟩⟩], [
        ⟨⟨false,1640400470939⟩,⟨false,1640606577704⟩⟩,
        ⟨⟨true,106909153950⟩,⟨true,106856247163⟩⟩, ⟨⟨false,8732744337⟩,⟨false,8742487620⟩⟩,
        ⟨⟨true,787216609⟩,⟨true,785787417⟩⟩, ⟨⟨false,74638202⟩,⟨false,74839958⟩⟩,
        ⟨⟨true,7369534⟩,⟨true,7341701⟩⟩, ⟨⟨false,740048⟩,⟨false,743869⟩⟩,
        ⟨⟨true,76510⟩,⟨true,75935⟩⟩, ⟨⟨false,7873⟩,⟨false,8020⟩⟩, ⟨⟨true,893⟩,⟨true,795⟩⟩,
        ⟨⟨false,49⟩,⟨false,147⟩⟩, ⟨⟨true,71⟩,⟨false,26⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,2074899963737⟩,⟨false,2075147788556⟩⟩, [
        ⟨⟨false,2070326920419⟩,⟨false,2070575820036⟩⟩,
        ⟨⟨true,95040331881⟩,⟨true,94974510828⟩⟩, ⟨⟨false,9120911326⟩,⟨false,9131452861⟩⟩,
        ⟨⟨true,765490020⟩,⟨true,763994582⟩⟩, ⟨⟨false,75093123⟩,⟨false,75299400⟩⟩,
        ⟨⟨true,7292069⟩,⟨true,7263965⟩⟩, ⟨⟨false,738028⟩,⟨false,741881⟩⟩,
        ⟨⟨true,76013⟩,⟨true,75395⟩⟩, ⟨⟨false,7817⟩,⟨false,8009⟩⟩, ⟨⟨true,906⟩,⟨true,760⟩⟩,
        ⟨⟨false,33⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,58⟩⟩], [
        ⟨⟨false,2074899963737⟩,⟨false,2075147788556⟩⟩,
        ⟨⟨true,95423839504⟩,⟨true,95357568142⟩⟩, ⟨⟨false,9158562731⟩,⟨false,9169183032⟩⟩,
        ⟨⟨true,769144219⟩,⟨true,767637363⟩⟩, ⟨⟨false,75463291⟩,⟨false,75671159⟩⟩,
        ⟨⟨true,7330133⟩,⟨true,7301813⟩⟩, ⟨⟨false,741973⟩,⟨false,745861⟩⟩,
        ⟨⟨true,76432⟩,⟨true,75809⟩⟩, ⟨⟨false,7860⟩,⟨false,8055⟩⟩, ⟨⟨true,909⟩,⟨true,763⟩⟩,
        ⟨⟨false,33⟩,⟨false,179⟩⟩, ⟨⟨true,87⟩,⟨false,58⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,2322806591313⟩,⟨false,2323113736126⟩⟩, [
        ⟨⟨false,2317308758054⟩,⟨false,2317617218499⟩⟩,
        ⟨⟨true,74103628464⟩,⟨true,74027705106⟩⟩, ⟨⟨false,10965724673⟩,⟨false,10977354698⟩⟩,
        ⟨⟨true,596994771⟩,⟨true,595367639⟩⟩, ⟨⟨false,90981840⟩,⟨false,91211439⟩⟩,
        ⟨⟨true,5751581⟩,⟨true,5719765⟩⟩, ⟨⟨false,890933⟩,⟨false,895360⟩⟩,
        ⟨⟨true,60547⟩,⟨true,59819⟩⟩, ⟨⟨false,9390⟩,⟨false,9631⟩⟩, ⟨⟨true,764⟩,⟨true,569⟩⟩,
        ⟨⟨false,29⟩,⟨false,223⟩⟩, ⟨⟨true,102⟩,⟨false,90⟩⟩], [
        ⟨⟨false,2322806591313⟩,⟨false,2323113736126⟩⟩,
        ⟨⟨true,74402655650⟩,⟨true,74326295535⟩⟩, ⟨⟨false,11011347757⟩,⟨false,11023051931⟩⟩,
        ⟨⟨true,599876181⟩,⟨true,598236981⟩⟩, ⟨⟨false,91428713⟩,⟨false,91660088⟩⟩,
        ⟨⟨true,5781882⟩,⟨true,5749816⟩⟩, ⟨⟨false,895678⟩,⟨false,900145⟩⟩,
        ⟨⟨true,60884⟩,⟨true,60151⟩⟩, ⟨⟨false,9443⟩,⟨false,9688⟩⟩, ⟨⟨true,767⟩,⟨true,572⟩⟩,
        ⟨⟨false,29⟩,⟨false,223⟩⟩, ⟨⟨true,103⟩,⟨false,90⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
        (hz : (⟨⟨false,1082331758592⟩,⟨false,1090921693184⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 0 bands d0 d1 θ :=
    enclose (p := 0) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,1082331758592⟩,⟨false,1090921693184⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P0Z34B0
