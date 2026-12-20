import Discharge.CalEarly.P0Z31D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P0Z31B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P0Z31D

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

private def midA : Iv := ⟨⟨false,194884141056⟩,⟨false,196494753792⟩⟩
private def halfA : Iv := ⟨⟨false,3622509511669⟩,⟨false,3622510033305⟩⟩
private def midB : Iv := ⟨⟨false,7486100804380⟩,⟨false,7487731986084⟩⟩
private def halfB : Iv := ⟨⟨false,3668707151655⟩,⟨false,3668727198988⟩⟩
private def midDiff : Iv := ⟨⟨true,7291237232292⟩,⟨true,7291216663324⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3612286058178⟩,⟨true,3612274450560⟩⟩,
    ⟨⟨false,128620064713⟩,⟨false,128620065410⟩⟩, ⟨⟨false,12114644⟩,⟨false,12214776⟩⟩,
    ⟨⟨true,22855035⟩,⟨true,22854994⟩⟩, ⟨⟨true,14762⟩,⟨true,14638⟩⟩,
    ⟨⟨false,30103⟩,⟨false,30106⟩⟩, ⟨⟨false,17⟩,⟨false,19⟩⟩, ⟨⟨true,22⟩,⟨true,21⟩⟩,
    ⟨⟨true,1⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3612274452354⟩,⟨false,3612286061221⟩⟩,
    ⟨⟨false,128649143233⟩,⟨false,128649190703⟩⟩, ⟨⟨false,448952755⟩,⟨false,449044932⟩⟩,
    ⟨⟨true,20101413⟩,⟨true,20100386⟩⟩, ⟨⟨true,496421⟩,⟨true,496328⟩⟩,
    ⟨⟨false,23504⟩,⟨false,23511⟩⟩, ⟨⟨false,540⟩,⟨false,544⟩⟩, ⟨⟨true,15⟩,⟨true,13⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,493395272420⟩,⟨false,493480041474⟩⟩, [
        ⟨⟨false,491461714626⟩,⟨false,491546891459⟩⟩,
        ⟨⟨true,42764394990⟩,⟨true,42748556833⟩⟩, ⟨⟨false,3857054099⟩,⟨false,3859055912⟩⟩,
        ⟨⟨true,360056457⟩,⟨true,359661651⟩⟩, ⟨⟨false,34521823⟩,⟨false,34587083⟩⟩,
        ⟨⟨true,3406141⟩,⟨true,3396321⟩⟩, ⟨⟨false,341110⟩,⟨false,342529⟩⟩,
        ⟨⟨true,35062⟩,⟨true,34838⟩⟩, ⟨⟨false,3594⟩,⟨false,3657⟩⟩, ⟨⟨true,405⟩,⟨true,357⟩⟩,
        ⟨⟨false,20⟩,⟨false,68⟩⟩, ⟨⟨true,33⟩,⟨false,15⟩⟩], [
        ⟨⟨false,493395272420⟩,⟨false,493480041474⟩⟩,
        ⟨⟨true,42944701334⟩,⟨true,42928961299⟩⟩, ⟨⟨false,3874362946⟩,⟨false,3876387124⟩⟩,
        ⟨⟨true,361763286⟩,⟨true,361364804⟩⟩, ⟨⟨false,34692914⟩,⟨false,34758718⟩⟩,
        ⟨⟨true,3423704⟩,⟨true,3413803⟩⟩, ⟨⟨false,342920⟩,⟨false,344353⟩⟩,
        ⟨⟨true,35252⟩,⟨true,35031⟩⟩, ⟨⟨false,3613⟩,⟨false,3677⟩⟩, ⟨⟨true,406⟩,⟨true,358⟩⟩,
        ⟨⟨false,20⟩,⟨false,68⟩⟩, ⟨⟨true,33⟩,⟨false,15⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1036502099505⟩,⟨false,1036631680363⟩⟩, [
        ⟨⟨false,1034262030756⟩,⟨false,1034392728457⟩⟩,
        ⟨⟨true,58542048252⟩,⟨true,58517825840⟩⟩, ⟨⟨false,4468302789⟩,⟨false,4471808687⟩⟩,
        ⟨⟨true,386873189⟩,⟨true,386349696⟩⟩, ⟨⟨false,35764899⟩,⟨false,35840122⟩⟩,
        ⟨⟨true,3467189⟩,⟨true,3456601⟩⟩, ⟨⟨false,344100⟩,⟨false,345607⟩⟩,
        ⟨⟨true,35245⟩,⟨true,34972⟩⟩, ⟨⟨false,3584⟩,⟨false,3695⟩⟩, ⟨⟨true,437⟩,⟨true,341⟩⟩,
        ⟨⟨false,4⟩,⟨false,100⟩⟩, ⟨⟨true,65⟩,⟨false,31⟩⟩], [
        ⟨⟨false,1036502099505⟩,⟨false,1036631680363⟩⟩,
        ⟨⟨true,58735710785⟩,⟨true,58711641670⟩⟩, ⟨⟨false,4486234253⟩,⟨false,4489766097⟩⟩,
        ⟨⟨true,388610502⟩,⟨true,388083064⟩⟩, ⟨⟨false,35937497⟩,⟨false,36013283⟩⟩,
        ⟨⟨true,3484829⟩,⟨true,3474160⟩⟩, ⟨⟨false,345912⟩,⟨false,347435⟩⟩,
        ⟨⟨true,35435⟩,⟨true,35166⟩⟩, ⟨⟨false,3603⟩,⟨false,3715⟩⟩, ⟨⟨true,438⟩,⟨true,342⟩⟩,
        ⟨⟨false,4⟩,⟨false,100⟩⟩, ⟨⟨true,65⟩,⟨false,31⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,1573333584850⟩,⟨false,1573506959909⟩⟩, [
        ⟨⟨false,1570792751422⟩,⟨false,1570967931877⟩⟩,
        ⟨⟨true,43031624528⟩,⟨true,42998684388⟩⟩, ⟨⟨false,5068107426⟩,⟨false,5073074800⟩⟩,
        ⟨⟨true,360725797⟩,⟨true,360077007⟩⟩, ⟨⟨false,36981375⟩,⟨false,37066304⟩⟩,
        ⟨⟨true,3408252⟩,⟨true,3396919⟩⟩, ⟨⟨false,347022⟩,⟨false,348618⟩⟩,
        ⟨⟨true,35114⟩,⟨true,34793⟩⟩, ⟨⟨false,3574⟩,⟨false,3733⟩⟩, ⟨⟨true,453⟩,⟨true,309⟩⟩,
        ⟨⟨true,12⟩,⟨false,132⟩⟩, ⟨⟨true,81⟩,⟨false,63⟩⟩], [
        ⟨⟨false,1573333584850⟩,⟨false,1573506959909⟩⟩,
        ⟨⟨true,43212147616⟩,⟨true,43179414793⟩⟩, ⟨⟨false,5086648191⟩,⟨false,5091644979⟩⟩,
        ⟨⟨true,362433571⟩,⟨true,361780569⟩⟩, ⟨⟨false,37155443⟩,⟨false,37240958⟩⟩,
        ⟨⟨true,3425815⟩,⟨true,3414402⟩⟩, ⟨⟨false,348836⟩,⟨false,350449⟩⟩,
        ⟨⟨true,35304⟩,⟨true,34987⟩⟩, ⟨⟨false,3593⟩,⟨false,3753⟩⟩, ⟨⟨true,454⟩,⟨true,310⟩⟩,
        ⟨⟨true,12⟩,⟨false,132⟩⟩, ⟨⟨true,81⟩,⟨false,63⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2049822753260⟩,⟨false,2050076770452⟩⟩, [
        ⟨⟨false,2045419556749⟩,⟨false,2045675744443⟩⟩,
        ⟨⟨true,1804834785⟩,⟨true,1756301146⟩⟩, ⟨⟨false,8783213148⟩,⟨false,8790056672⟩⟩,
        ⟨⟨true,14681552⟩,⟨true,13660085⟩⟩, ⟨⟨false,70165074⟩,⟨false,70311889⟩⟩,
        ⟨⟨true,146121⟩,⟨true,125442⟩⟩, ⟨⟨false,674444⟩,⟨false,677394⟩⟩,
        ⟨⟨true,1689⟩,⟨true,1156⟩⟩, ⟨⟨false,7018⟩,⟨false,7237⟩⟩, ⟨⟨true,114⟩,⟨false,79⟩⟩,
        ⟨⟨false,5⟩,⟨false,198⟩⟩, ⟨⟨true,96⟩,⟨false,96⟩⟩], [
        ⟨⟨false,2049822753260⟩,⟨false,2050076770452⟩⟩,
        ⟨⟨true,1811788220⟩,⟨true,1763552530⟩⟩, ⟨⟨false,8818393454⟩,⟨false,8825284122⟩⟩,
        ⟨⟨true,14753461⟩,⟨true,13724311⟩⟩, ⟨⟨false,70503365⟩,⟨false,70651289⟩⟩,
        ⟨⟨true,146908⟩,⟨true,126080⟩⟩, ⟨⟨false,677995⟩,⟨false,680976⟩⟩,
        ⟨⟨true,1696⟩,⟨true,1165⟩⟩, ⟨⟨false,7058⟩,⟨false,7277⟩⟩, ⟨⟨true,112⟩,⟨false,81⟩⟩,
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
    ⟨true, ⟨⟨false,957720768175⟩,⟨false,957878892675⟩⟩, [
        ⟨⟨false,953798253962⟩,⟨false,953958420981⟩⟩,
        ⟨⟨true,84946666453⟩,⟨true,84913650295⟩⟩, ⟨⟨false,7821383852⟩,⟨false,7828312746⟩⟩,
        ⟨⟨true,743678628⟩,⟨true,742487310⟩⟩, ⟨⟨false,72337463⟩,⟨false,72520264⟩⟩,
        ⟨⟨true,7229620⟩,⟨true,7203325⟩⟩, ⟨⟨false,730458⟩,⟨false,734122⟩⟩,
        ⟨⟨true,75705⟩,⟨true,75183⟩⟩, ⟨⟨false,7823⟩,⟨false,7920⟩⟩, ⟨⟨true,857⟩,⟨true,805⟩⟩,
        ⟨⟨false,65⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,11⟩⟩], [
        ⟨⟨false,957720768175⟩,⟨false,957878892675⟩⟩,
        ⟨⟨true,85319310201⟩,⟨true,85285896758⟩⟩, ⟨⟨false,7857655016⟩,⟨false,7864653844⟩⟩,
        ⟨⟨true,747301681⟩,⟨true,746099624⟩⟩, ⟨⟨false,72703824⟩,⟨false,72888166⟩⟩,
        ⟨⟨true,7267553⟩,⟨true,7241042⟩⟩, ⟨⟨false,734390⟩,⟨false,738081⟩⟩,
        ⟨⟨true,76124⟩,⟨true,75596⟩⟩, ⟨⟨false,7867⟩,⟨false,7965⟩⟩, ⟨⟨true,860⟩,⟨true,809⟩⟩,
        ⟨⟨false,65⟩,⟨false,115⟩⟩, ⟨⟨true,39⟩,⟨false,10⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,1639483037572⟩,⟨false,1639688969663⟩⟩, [
        ⟨⟨false,1635127458750⟩,⟨false,1635334604483⟩⟩,
        ⟨⟨true,106424238487⟩,⟨true,106371917580⟩⟩, ⟨⟨false,8686520080⟩,⟨false,8696170255⟩⟩,
        ⟨⟨true,782625871⟩,⟨true,781210350⟩⟩, ⟨⟨false,74173227⟩,⟨false,74373061⟩⟩,
        ⟨⟨true,7321135⟩,⟨true,7293571⟩⟩, ⟨⟨false,734994⟩,⟨false,738780⟩⟩,
        ⟨⟨true,75968⟩,⟨true,75398⟩⟩, ⟨⟨false,7816⟩,⟨false,7961⟩⟩, ⟨⟨true,889⟩,⟨true,789⟩⟩,
        ⟨⟨false,49⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,27⟩⟩], [
        ⟨⟨false,1639483037572⟩,⟨false,1639688969663⟩⟩,
        ⟨⟨true,106816352686⟩,⟨true,106763551460⟩⟩, ⟨⟨false,8723710551⟩,⟨false,8733437472⟩⟩,
        ⟨⟨true,786294654⟩,⟨true,784867875⟩⟩, ⟨⟨false,74541867⟩,⟨false,74743280⟩⟩,
        ⟨⟨true,7359188⟩,⟨true,7331405⟩⟩, ⟨⟨false,738931⟩,⟨false,742746⟩⟩,
        ⟨⟨true,76388⟩,⟨true,75811⟩⟩, ⟨⟨false,7860⟩,⟨false,8006⟩⟩, ⟨⟨true,892⟩,⟨true,793⟩⟩,
        ⟨⟨false,49⟩,⟨false,147⟩⟩, ⟨⟨true,71⟩,⟨false,26⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,2074083942858⟩,⟨false,2074331528846⟩⟩, [
        ⟨⟨false,2069515201644⟩,⟨false,2069763868698⟩⟩,
        ⟨⟨true,94939523532⟩,⟨true,94873818714⟩⟩, ⟨⟨false,9112332754⟩,⟨false,9122858069⟩⟩,
        ⟨⟨true,764552199⟩,⟨true,763059120⟩⟩, ⟨⟨false,74998465⟩,⟨false,75204411⟩⟩,
        ⟨⟨true,7281723⟩,⟨true,7253672⟩⟩, ⟨⟨false,736919⟩,⟨false,740775⟩⟩,
        ⟨⟨true,75890⟩,⟨true,75272⟩⟩, ⟨⟨false,7803⟩,⟨false,7996⟩⟩, ⟨⟨true,905⟩,⟨true,757⟩⟩,
        ⟨⟨false,33⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,59⟩⟩], [
        ⟨⟨false,2074083942858⟩,⟨false,2074331528846⟩⟩,
        ⟨⟨true,95322561195⟩,⟨true,95256406765⟩⟩, ⟨⟨false,9149936659⟩,⟨false,9160540634⟩⟩,
        ⟨⟨true,768201221⟩,⟨true,766696728⟩⟩, ⟨⟨false,75368080⟩,⟨false,75575615⟩⟩,
        ⟨⟨true,7319724⟩,⟨true,7291457⟩⟩, ⟨⟨false,740857⟩,⟨false,744743⟩⟩,
        ⟨⟨true,76310⟩,⟨true,75685⟩⟩, ⟨⟨false,7847⟩,⟨false,8041⟩⟩, ⟨⟨true,908⟩,⟨true,761⟩⟩,
        ⟨⟨false,33⟩,⟨false,179⟩⟩, ⟨⟨true,87⟩,⟨false,58⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,2322174586854⟩,⟨false,2322481481626⟩⟩, [
        ⟨⟨false,2316680100048⟩,⟨false,2316988316338⟩⟩,
        ⟨⟨true,73984126060⟩,⟨true,73908316884⟩⟩, ⟨⟨false,10959052789⟩,⟨false,10970666375⟩⟩,
        ⟨⟨true,595860953⟩,⟨true,594236131⟩⟩, ⟨⟨false,90907578⟩,⟨false,91136862⟩⟩,
        ⟨⟨true,5739083⟩,⟨true,5707319⟩⟩, ⟨⟨false,890053⟩,⟨false,894486⟩⟩,
        ⟨⟨true,60398⟩,⟨true,59674⟩⟩, ⟨⟨false,9379⟩,⟨false,9624⟩⟩, ⟨⟨true,763⟩,⟨true,566⟩⟩,
        ⟨⟨false,29⟩,⟨false,223⟩⟩, ⟨⟨true,102⟩,⟨false,91⟩⟩], [
        ⟨⟨false,2322174586854⟩,⟨false,2322481481626⟩⟩,
        ⟨⟨true,74282584994⟩,⟨true,74206339775⟩⟩, ⟨⟨false,11004638610⟩,⟨false,11016326227⟩⟩,
        ⟨⟨true,598736104⟩,⟨true,597099218⟩⟩, ⟨⟨false,91354015⟩,⟨false,91585069⟩⟩,
        ⟨⟨true,5769306⟩,⟨true,5737295⟩⟩, ⟨⟨false,894791⟩,⟨false,899255⟩⟩,
        ⟨⟨true,60738⟩,⟨true,60003⟩⟩, ⟨⟨false,9433⟩,⟨false,9676⟩⟩, ⟨⟨true,766⟩,⟨true,570⟩⟩,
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
        (hz : (⟨⟨false,1039382085632⟩,⟨false,1047972020224⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 0 bands d0 d1 θ :=
    enclose (p := 0) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,1039382085632⟩,⟨false,1047972020224⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P0Z31B1
