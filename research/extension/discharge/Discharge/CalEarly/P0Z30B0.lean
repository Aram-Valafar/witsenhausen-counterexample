import Discharge.CalEarly.P0Z30D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P0Z30B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P0Z30D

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

private def midA : Iv := ⟨⟨false,190052302848⟩,⟨false,191662915584⟩⟩
private def halfA : Iv := ⟨⟨false,3622507972534⟩,⟨false,3622508481291⟩⟩
private def midB : Iv := ⟨⟨false,7481207312138⟩,⟨false,7482838467862⟩⟩
private def halfB : Iv := ⟨⟨false,3668647036756⟩,⟨false,3668667070989⟩⟩
private def midDiff : Iv := ⟨⟨true,7291175552278⟩,⟨true,7291155009290⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3612251256095⟩,⟨true,3612239658268⟩⟩,
    ⟨⟨false,128620066766⟩,⟨false,128620067444⟩⟩, ⟨⟨false,11814296⟩,⟨false,11914428⟩⟩,
    ⟨⟨true,22855141⟩,⟨true,22855101⟩⟩, ⟨⟨true,14399⟩,⟨true,14275⟩⟩,
    ⟨⟨false,30104⟩,⟨false,30106⟩⟩, ⟨⟨false,16⟩,⟨false,18⟩⟩, ⟨⟨true,22⟩,⟨true,21⟩⟩,
    ⟨⟨true,1⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3612239664791⟩,⟨false,3612251254411⟩⟩,
    ⟨⟨false,128649001136⟩,⟨false,128649048492⟩⟩, ⟨⟨false,448678489⟩,⟨false,448770657⟩⟩,
    ⟨⟨true,20104472⟩,⟨true,20103446⟩⟩, ⟨⟨true,496169⟩,⟨true,496076⟩⟩,
    ⟨⟨false,23511⟩,⟨false,23518⟩⟩, ⟨⟨false,540⟩,⟨false,544⟩⟩, ⟨⟨true,15⟩,⟨true,13⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,493182853002⟩,⟨false,493267570565⟩⟩, [
        ⟨⟨false,491250636111⟩,⟨false,491335760598⟩⟩,
        ⟨⟨true,42740179382⟩,⟨true,42724349498⟩⟩, ⟨⟨false,3854382397⟩,⟨false,3856381633⟩⟩,
        ⟨⟨true,359764581⟩,⟨true,359370218⟩⟩, ⟨⟨false,34490044⟩,⟨false,34555227⟩⟩,
        ⟨⟨true,3402645⟩,⟨true,3392838⟩⟩, ⟨⟨false,340723⟩,⟨false,342142⟩⟩,
        ⟨⟨true,35020⟩,⟨true,34797⟩⟩, ⟨⟨false,3588⟩,⟨false,3652⟩⟩, ⟨⟨true,405⟩,⟨true,357⟩⟩,
        ⟨⟨false,20⟩,⟨false,68⟩⟩, ⟨⟨true,33⟩,⟨false,15⟩⟩], [
        ⟨⟨false,493182853002⟩,⟨false,493267570565⟩⟩,
        ⟨⟨true,42920339523⟩,⟨true,42904607640⟩⟩, ⟨⟨false,3871675299⟩,⟨false,3873696872⟩⟩,
        ⟨⟨true,361469656⟩,⟨true,361071628⟩⟩, ⟨⟨false,34660940⟩,⟨false,34726672⟩⟩,
        ⟨⟨true,3420188⟩,⟨true,3410297⟩⟩, ⟨⟨false,342534⟩,⟨false,343965⟩⟩,
        ⟨⟨true,35211⟩,⟨true,34984⟩⟩, ⟨⟨false,3609⟩,⟨false,3672⟩⟩, ⟨⟨true,406⟩,⟨true,358⟩⟩,
        ⟨⟨false,20⟩,⟨false,68⟩⟩, ⟨⟨true,33⟩,⟨false,15⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1036211617122⟩,⟨false,1036341134746⟩⟩, [
        ⟨⟨false,1033973125256⟩,⟨false,1034103758441⟩⟩,
        ⟨⟨true,58508962266⟩,⟨true,58484749777⟩⟩, ⟨⟨false,4465160389⟩,⟨false,4468662770⟩⟩,
        ⟨⟨true,386555391⟩,⟨true,386032442⟩⟩, ⟨⟨false,35731681⟩,⟨false,35806813⟩⟩,
        ⟨⟨true,3463611⟩,⟨true,3453037⟩⟩, ⟨⟨false,343708⟩,⟨false,345218⟩⟩,
        ⟨⟨true,35203⟩,⟨true,34930⟩⟩, ⟨⟨false,3578⟩,⟨false,3690⟩⟩, ⟨⟨true,437⟩,⟨true,341⟩⟩,
        ⟨⟨false,4⟩,⟨false,100⟩⟩, ⟨⟨true,65⟩,⟨false,31⟩⟩], [
        ⟨⟨false,1036211617122⟩,⟨false,1036341134746⟩⟩,
        ⟨⟨true,58702465668⟩,⟨true,58678406324⟩⟩, ⟨⟨false,4483075184⟩,⟨false,4486603486⟩⟩,
        ⟨⟨true,388290909⟩,⟨true,387764031⟩⟩, ⟨⟨false,35904079⟩,⟨false,35979784⟩⟩,
        ⟨⟨true,3481233⟩,⟨true,3470572⟩⟩, ⟨⟨false,345523⟩,⟨false,347043⟩⟩,
        ⟨⟨true,35394⟩,⟨true,35118⟩⟩, ⟨⟨false,3599⟩,⟨false,3710⟩⟩, ⟨⟨true,438⟩,⟨true,342⟩⟩,
        ⟨⟨false,4⟩,⟨false,100⟩⟩, ⟨⟨true,65⟩,⟨false,31⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,1573119992054⟩,⟨false,1573293317342⟩⟩, [
        ⟨⟨false,1570580503567⟩,⟨false,1570755633123⟩⟩,
        ⟨⟨true,42989783076⟩,⟨true,42956861413⟩⟩, ⟨⟨false,5065428228⟩,⟨false,5070392424⟩⟩,
        ⟨⟨true,360382637⟩,⟨true,359734321⟩⟩, ⟨⟨false,36949570⟩,⟨false,37034418⟩⟩,
        ⟨⟨true,3404594⟩,⟨true,3393273⟩⟩, ⟨⟨false,346635⟩,⟨false,348231⟩⟩,
        ⟨⟨true,35072⟩,⟨true,34751⟩⟩, ⟨⟨false,3568⟩,⟨false,3728⟩⟩, ⟨⟨true,453⟩,⟨true,309⟩⟩,
        ⟨⟨true,12⟩,⟨false,132⟩⟩, ⟨⟨true,81⟩,⟨false,63⟩⟩], [
        ⟨⟨false,1573119992054⟩,⟨false,1573293317342⟩⟩,
        ⟨⟨true,43170134303⟩,⟨true,43137419844⟩⟩, ⟨⟨false,5083953033⟩,⟨false,5088946621⟩⟩,
        ⟨⟨true,362088572⟩,⟨true,361436065⟩⟩, ⟨⟨false,37123445⟩,⟨false,37208884⟩⟩,
        ⟨⟨true,3422141⟩,⟨true,3410732⟩⟩, ⟨⟨false,348453⟩,⟨false,350060⟩⟩,
        ⟨⟨true,35263⟩,⟨true,34939⟩⟩, ⟨⟨false,3589⟩,⟨false,3748⟩⟩, ⟨⟨true,454⟩,⟨true,310⟩⟩,
        ⟨⟨true,12⟩,⟨false,132⟩⟩, ⟨⟨true,81⟩,⟨false,63⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2049814226210⟩,⟨false,2050068243996⟩⟩, [
        ⟨⟨false,2045411082363⟩,⟨false,2045667269626⟩⟩,
        ⟨⟨true,1739634789⟩,⟨true,1691119986⟩⟩, ⟨⟨false,8783110277⟩,⟨false,8789951482⟩⟩,
        ⟨⟨true,14057573⟩,⟨true,13036353⟩⟩, ⟨⟨false,70163868⟩,⟨false,70310658⟩⟩,
        ⟨⟨true,139110⟩,⟨true,118442⟩⟩, ⟨⟨false,674427⟩,⟨false,677376⟩⟩,
        ⟨⟨true,1607⟩,⟨true,1071⟩⟩, ⟨⟨false,7016⟩,⟨false,7238⟩⟩, ⟨⟨true,114⟩,⟨false,80⟩⟩,
        ⟨⟨false,5⟩,⟨false,198⟩⟩, ⟨⟨true,96⟩,⟨false,96⟩⟩], [
        ⟨⟨false,2049814226210⟩,⟨false,2050068243996⟩⟩,
        ⟨⟨true,1746275443⟩,⟨true,1698058545⟩⟩, ⟨⟨false,8818289972⟩,⟨false,8825178314⟩⟩,
        ⟨⟨true,14125962⟩,⟨true,13097077⟩⟩, ⟨⟨false,70502159⟩,⟨false,70650049⟩⟩,
        ⟨⟨true,139862⟩,⟨true,119027⟩⟩, ⟨⟨false,677984⟩,⟨false,680960⟩⟩,
        ⟨⟨true,1615⟩,⟨true,1078⟩⟩, ⟨⟨false,7057⟩,⟨false,7275⟩⟩, ⟨⟨true,111⟩,⟨false,82⟩⟩,
        ⟨⟨false,6⟩,⟨false,199⟩⟩, ⟨⟨true,96⟩,⟨false,96⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
    ⟨true, ⟨⟨false,957280772587⟩,⟨false,957438857207⟩⟩, [
        ⟨⟨false,953359285122⟩,⟨false,953519415503⟩⟩,
        ⟨⟨true,84916209051⟩,⟨true,84883239915⟩⟩, ⟨⟨false,7819332614⟩,⟨false,7826253479⟩⟩,
        ⟨⟨true,743550850⟩,⟨true,742360624⟩⟩, ⟨⟨false,72331566⟩,⟨false,72514233⟩⟩,
        ⟨⟨true,7229653⟩,⟨true,7203367⟩⟩, ⟨⟨false,730526⟩,⟨false,734188⟩⟩,
        ⟨⟨true,75721⟩,⟨true,75196⟩⟩, ⟨⟨false,7825⟩,⟨false,7923⟩⟩, ⟨⟨true,857⟩,⟨true,806⟩⟩,
        ⟨⟨false,65⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,10⟩⟩], [
        ⟨⟨false,957280772587⟩,⟨false,957438857207⟩⟩,
        ⟨⟨true,85288789081⟩,⟨true,85255422872⟩⟩, ⟨⟨false,7855600819⟩,⟨false,7862591588⟩⟩,
        ⟨⟨true,747173922⟩,⟨true,745972956⟩⟩, ⟨⟨false,72697959⟩,⟨false,72882168⟩⟩,
        ⟨⟨true,7267590⟩,⟨true,7241094⟩⟩, ⟨⟨false,734461⟩,⟨false,738148⟩⟩,
        ⟨⟨true,76137⟩,⟨true,75611⟩⟩, ⟨⟨false,7870⟩,⟨false,7968⟩⟩, ⟨⟨true,860⟩,⟨true,811⟩⟩,
        ⟨⟨false,65⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,10⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,1638932929991⟩,⟨false,1639138757362⟩⟩, [
        ⟨⟨false,1634578256285⟩,⟨false,1634785300484⟩⟩,
        ⟨⟨true,106396331952⟩,⟨true,106344082494⟩⟩, ⟨⟨false,8684712598⟩,⟨false,8694353276⟩⟩,
        ⟨⟨true,782515413⟩,⟨true,781101030⟩⟩, ⟨⟨false,74168466⟩,⟨false,74368167⟩⟩,
        ⟨⟨true,7321240⟩,⟨true,7293684⟩⟩, ⟨⟨false,735066⟩,⟨false,738851⟩⟩,
        ⟨⟨true,75985⟩,⟨true,75411⟩⟩, ⟨⟨false,7818⟩,⟨false,7964⟩⟩, ⟨⟨true,889⟩,⟨true,790⟩⟩,
        ⟨⟨false,49⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,26⟩⟩], [
        ⟨⟨false,1638932929991⟩,⟨false,1639138757362⟩⟩,
        ⟨⟨true,106788391124⟩,⟨true,106735661537⟩⟩, ⟨⟨false,8721900679⟩,⟨false,8731618077⟩⟩,
        ⟨⟨true,786184246⟩,⟨true,784758608⟩⟩, ⟨⟨false,74537141⟩,⟨false,74738421⟩⟩,
        ⟨⟨true,7359297⟩,⟨true,7331529⟩⟩, ⟨⟨false,739004⟩,⟨false,742817⟩⟩,
        ⟨⟨true,76402⟩,⟨true,75826⟩⟩, ⟨⟨false,7863⟩,⟨false,8009⟩⟩, ⟨⟨true,892⟩,⟨true,795⟩⟩,
        ⟨⟨false,49⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,26⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,2073594693210⟩,⟨false,2073842136012⟩⟩, [
        ⟨⟨false,2069026929136⟩,⟨false,2069275455728⟩⟩,
        ⟨⟨true,94913864668⟩,⟨true,94848241205⟩⟩, ⟨⟨false,9110381854⟩,⟨false,9120897604⟩⟩,
        ⟨⟨true,764450688⟩,⟨true,762958765⟩⟩, ⟨⟨false,74993162⟩,⟨false,75198967⟩⟩,
        ⟨⟨true,7281858⟩,⟨true,7253817⟩⟩, ⟨⟨false,736989⟩,⟨false,740842⟩⟩,
        ⟨⟨true,75907⟩,⟨true,75285⟩⟩, ⟨⟨false,7805⟩,⟨false,7999⟩⟩, ⟨⟨true,905⟩,⟨true,758⟩⟩,
        ⟨⟨false,33⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,58⟩⟩], [
        ⟨⟨false,2073594693210⟩,⟨false,2073842136012⟩⟩,
        ⟨⟨true,95296851787⟩,⟨true,95230778896⟩⟩, ⟨⟨false,9147983099⟩,⟨false,9158577477⟩⟩,
        ⟨⟨true,768099769⟩,⟨true,766596445⟩⟩, ⟨⟨false,75362811⟩,⟨false,75570204⟩⟩,
        ⟨⟨true,7319864⟩,⟨true,7291614⟩⟩, ⟨⟨false,740929⟩,⟨false,744813⟩⟩,
        ⟨⟨true,76324⟩,⟨true,75700⟩⟩, ⟨⟨false,7850⟩,⟨false,8044⟩⟩, ⟨⟨true,908⟩,⟨true,763⟩⟩,
        ⟨⟨false,33⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,58⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,2321795805029⟩,⟨false,2322102549886⟩⟩, [
        ⟨⟨false,2316302075811⟩,⟨false,2316610144466⟩⟩,
        ⟨⟨true,73951388175⟩,⟨true,73875661144⟩⟩, ⟨⟨false,10957541607⟩,⟨false,10969144856⟩⟩,
        ⟨⟨true,595735073⟩,⟨true,594111451⟩⟩, ⟨⟨false,90903151⟩,⟨false,91132294⟩⟩,
        ⟨⟨true,5739269⟩,⟨true,5707516⟩⟩, ⟨⟨false,890106⟩,⟨false,894533⟩⟩,
        ⟨⟨true,60419⟩,⟨true,59688⟩⟩, ⟨⟨false,9381⟩,⟨false,9626⟩⟩, ⟨⟨true,763⟩,⟨true,567⟩⟩,
        ⟨⟨false,29⟩,⟨false,223⟩⟩, ⟨⟨true,102⟩,⟨false,90⟩⟩], [
        ⟨⟨false,2321795805029⟩,⟨false,2322102549886⟩⟩,
        ⟨⟨true,74249784393⟩,⟨true,74173621516⟩⟩, ⟨⟨false,11003125204⟩,⟨false,11014802449⟩⟩,
        ⟨⟨true,598610309⟩,⟨true,596974637⟩⟩, ⟨⟨false,91349612⟩,⟨false,91580525⟩⟩,
        ⟨⟨true,5769498⟩,⟨true,5737505⟩⟩, ⟨⟨false,894844⟩,⟨false,899310⟩⟩,
        ⟨⟨true,60753⟩,⟨true,60022⟩⟩, ⟨⟨false,9436⟩,⟨false,9679⟩⟩, ⟨⟨true,766⟩,⟨true,572⟩⟩,
        ⟨⟨false,29⟩,⟨false,223⟩⟩, ⟨⟨true,102⟩,⟨false,90⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
        (hz : (⟨⟨false,1013612281856⟩,⟨false,1022202216448⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 0 bands d0 d1 θ :=
    enclose (p := 0) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,1013612281856⟩,⟨false,1022202216448⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P0Z30B0
