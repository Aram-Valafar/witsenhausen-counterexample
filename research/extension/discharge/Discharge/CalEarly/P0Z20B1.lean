import Discharge.CalEarly.P0Z20D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P0Z20B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P0Z20D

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

private def midA : Iv := ⟨⟨false,122406567936⟩,⟨false,128849018880⟩⟩
private def halfA : Iv := ⟨⟨false,3622490481755⟩,⟨false,3622491821262⟩⟩
private def midB : Iv := ⟨⟨false,7412706598321⟩,⟨false,7419229818521⟩⟩
private def halfB : Iv := ⟨⟨false,3667809548629⟩,⟨false,3667888978380⟩⟩
private def midDiff : Iv := ⟨⟨true,7290380799641⟩,⟨true,7290300030385⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3611802694321⟩,⟨true,3611757138563⟩⟩,
    ⟨⟨false,128620088809⟩,⟨false,128620090588⟩⟩, ⟨⟨false,7609316⟩,⟨false,8009818⟩⟩,
    ⟨⟨true,22856356⟩,⟨true,22856259⟩⟩, ⟨⟨true,9681⟩,⟨true,9194⟩⟩,
    ⟨⟨false,30107⟩,⟨false,30110⟩⟩, ⟨⟨false,10⟩,⟨false,12⟩⟩, ⟨⟨true,22⟩,⟨true,21⟩⟩,
    ⟨⟨true,1⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3611757140596⟩,⟨false,3611802769395⟩⟩,
    ⟨⟨false,128647046912⟩,⟨false,128647230337⟩⟩, ⟨⟨false,444835117⟩,⟨false,445203262⟩⟩,
    ⟨⟨true,20147205⟩,⟨true,20143136⟩⟩, ⟨⟨true,492884⟩,⟨true,492534⟩⟩,
    ⟨⟨false,23599⟩,⟨false,23613⟩⟩, ⟨⟨false,537⟩,⟨false,541⟩⟩, ⟨⟨true,15⟩,⟨true,13⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,490218769182⟩,⟨false,490514002255⟩⟩, [
        ⟨⟨false,488297204208⟩,⟨false,488593266988⟩⟩,
        ⟨⟨true,42513316975⟩,⟨true,42463287983⟩⟩, ⟨⟨false,3830506411⟩,⟨false,3836900120⟩⟩,
        ⟨⟨true,358038519⟩,⟨true,357119894⟩⟩, ⟨⟨false,34272493⟩,⟨false,34398399⟩⟩,
        ⟨⟨true,3388123⟩,⟨true,3371356⟩⟩, ⟨⟨false,338566⟩,⟨false,340779⟩⟩,
        ⟨⟨true,34892⟩,⟨true,34574⟩⟩, ⟨⟨false,3568⟩,⟨false,3638⟩⟩, ⟨⟨true,403⟩,⟨true,353⟩⟩,
        ⟨⟨false,19⟩,⟨false,68⟩⟩, ⟨⟨true,33⟩,⟨false,15⟩⟩], [
        ⟨⟨false,490218769182⟩,⟨false,490514002255⟩⟩,
        ⟨⟨true,42692494231⟩,⟨true,42642536147⟩⟩, ⟨⟨false,3847701395⟩,⟨false,3854125628⟩⟩,
        ⟨⟨true,359735244⟩,⟨true,358811605⟩⟩, ⟨⟨false,34442416⟩,⟨false,34569053⟩⟩,
        ⟨⟨true,3405585⟩,⟨true,3388719⟩⟩, ⟨⟨false,340364⟩,⟨false,342592⟩⟩,
        ⟨⟨true,35083⟩,⟨true,34764⟩⟩, ⟨⟨false,3587⟩,⟨false,3660⟩⟩, ⟨⟨true,405⟩,⟨true,357⟩⟩,
        ⟨⟨false,20⟩,⟨false,68⟩⟩, ⟨⟨true,33⟩,⟨false,15⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1032156204062⟩,⟨false,1032573951038⟩⟩, [
        ⟨⟨false,1029928680598⟩,⟨false,1030348385866⟩⟩,
        ⟨⟨true,58263680982⟩,⟨true,58185323448⟩⟩, ⟨⟨false,4439679704⟩,⟨false,4448681203⟩⟩,
        ⟨⟨true,384820393⟩,⟨true,383710444⟩⟩, ⟨⟨false,35510798⟩,⟨false,35650257⟩⟩,
        ⟨⟨true,3449138⟩,⟨true,3431397⟩⟩, ⟨⟨false,341543⟩,⟨false,343858⟩⟩,
        ⟨⟨true,35075⟩,⟨true,34706⟩⟩, ⟨⟨false,3558⟩,⟨false,3676⟩⟩, ⟨⟨true,435⟩,⟨true,337⟩⟩,
        ⟨⟨false,3⟩,⟨false,100⟩⟩, ⟨⟨true,65⟩,⟨false,31⟩⟩], [
        ⟨⟨false,1032156204062⟩,⟨false,1032573951038⟩⟩,
        ⟨⟨true,58456178224⟩,⟨true,58377952942⟩⟩, ⟨⟨false,4457495747⟩,⟨false,4466531486⟩⟩,
        ⟨⟨true,386547547⟩,⟨true,385432292⟩⟩, ⟨⟨false,35682226⟩,⟨false,35822433⟩⟩,
        ⟨⟨true,3466680⟩,⟨true,3448836⟩⟩, ⟨⟨false,343345⟩,⟨false,345677⟩⟩,
        ⟨⟨true,35266⟩,⟨true,34896⟩⟩, ⟨⟨false,3577⟩,⟨false,3698⟩⟩, ⟨⟨true,437⟩,⟨true,341⟩⟩,
        ⟨⟨false,4⟩,⟨false,100⟩⟩, ⟨⟨true,65⟩,⟨false,31⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,1570065456240⟩,⟨false,1570604293184⟩⟩, [
        ⟨⟨false,1567536207750⟩,⟨false,1568078113528⟩⟩,
        ⟨⟨true,42726416567⟩,⟨true,42619676084⟩⟩, ⟨⟨false,5040429839⟩,⟨false,5051998090⟩⟩,
        ⟨⟨true,358639388⟩,⟨true,357341323⟩⟩, ⟨⟨false,36728392⟩,⟨false,36881168⟩⟩,
        ⟨⟨true,3390170⟩,⟨true,3371476⟩⟩, ⟨⟨false,344466⟩,⟨false,346879⟩⟩,
        ⟨⟨true,34944⟩,⟨true,34527⟩⟩, ⟨⟨false,3548⟩,⟨false,3714⟩⟩, ⟨⟨true,451⟩,⟨true,305⟩⟩,
        ⟨⟨true,13⟩,⟨false,132⟩⟩, ⟨⟨true,81⟩,⟨false,63⟩⟩], [
        ⟨⟨false,1570065456240⟩,⟨false,1570604293184⟩⟩,
        ⟨⟨true,42905738552⟩,⟨true,42799190937⟩⟩, ⟨⟨false,5058856560⟩,⟨false,5070462689⟩⟩,
        ⟨⟨true,360336944⟩,⟨true,359033289⟩⟩, ⟨⟨false,36901294⟩,⟨false,37054841⟩⟩,
        ⟨⟨true,3407639⟩,⟨true,3388840⟩⟩, ⟨⟨false,346270⟩,⟨false,348703⟩⟩,
        ⟨⟨true,35135⟩,⟨true,34717⟩⟩, ⟨⟨false,3567⟩,⟨false,3736⟩⟩, ⟨⟨true,453⟩,⟨true,309⟩⟩,
        ⟨⟨true,12⟩,⟨false,132⟩⟩, ⟨⟨true,81⟩,⟨false,63⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2049433746573⟩,⟨false,2050260322313⟩⟩, [
        ⟨⟨false,2045030095780⟩,⟨false,2045860534383⟩⟩,
        ⟨⟨true,1256236221⟩,⟨true,1100422084⟩⟩, ⟨⟨false,8776968053⟩,⟨false,8794742298⟩⟩,
        ⟨⟨true,10646944⟩,⟨true,8457874⟩⟩, ⟨⟨false,70093886⟩,⟨false,70368757⟩⟩,
        ⟨⟨true,110714⟩,⟨true,75760⟩⟩, ⟨⟨false,673564⟩,⟨false,678127⟩⟩,
        ⟨⟨true,1353⟩,⟨true,634⟩⟩, ⟨⟨false,7008⟩,⟨false,7245⟩⟩, ⟨⟨true,109⟩,⟨false,87⟩⟩,
        ⟨⟨false,5⟩,⟨false,199⟩⟩, ⟨⟨true,96⟩,⟨false,96⟩⟩], [
        ⟨⟨false,2049433746573⟩,⟨false,2050260322313⟩⟩,
        ⟨⟨true,1260894237⟩,⟨true,1105339826⟩⟩, ⟨⟨false,8812135858⟩,⟨false,8829975025⟩⟩,
        ⟨⟨true,10698908⟩,⟨true,8499400⟩⟩, ⟨⟨false,70431956⟩,⟨false,70708311⟩⟩,
        ⟨⟨true,111313⟩,⟨true,76160⟩⟩, ⟨⟨false,677117⟩,⟨false,681711⟩⟩,
        ⟨⟨true,1362⟩,⟨true,639⟩⟩, ⟨⟨false,7048⟩,⟨false,7289⟩⟩, ⟨⟨true,108⟩,⟨false,85⟩⟩,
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
    ⟨true, ⟨⟨false,951143323033⟩,⟨false,951741773689⟩⟩, [
        ⟨⟨false,947249518547⟩,⟨false,947850782006⟩⟩,
        ⟨⟨true,84383252251⟩,⟨true,84280495137⟩⟩, ⟨⟨false,7758824283⟩,⟨false,7774789183⟩⟩,
        ⟨⟨true,738462668⟩,⟨true,736181453⟩⟩, ⟨⟨false,71690454⟩,⟨false,72000859⟩⟩,
        ⟨⟨true,7176958⟩,⟨true,7135900⟩⟩, ⟨⟨false,723338⟩,⟨false,728702⟩⟩,
        ⟨⟨true,75142⟩,⟨true,74422⟩⟩, ⟨⟨false,7740⟩,⟨false,7862⟩⟩, ⟨⟨true,849⟩,⟨true,794⟩⟩,
        ⟨⟨false,64⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,11⟩⟩], [
        ⟨⟨false,951143323033⟩,⟨false,951741773689⟩⟩,
        ⟨⟨true,84753038658⟩,⟨true,84649822655⟩⟩, ⟨⟨false,7794794067⟩,⟨false,7810846839⟩⟩,
        ⟨⟨true,742057071⟩,⟨true,739762201⟩⟩, ⟨⟨false,72053468⟩,⟨false,72365817⟩⟩,
        ⟨⟨true,7214580⟩,⟨true,7173263⟩⟩, ⟨⟨false,727236⟩,⟨false,732627⟩⟩,
        ⟨⟨true,75555⟩,⟨true,74831⟩⟩, ⟨⟨false,7785⟩,⟨false,7905⟩⟩, ⟨⟨true,855⟩,⟨true,800⟩⟩,
        ⟨⟨false,64⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,11⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,1631256761666⟩,⟨false,1632012294336⟩⟩, [
        ⟨⟨false,1626931453411⟩,⟨false,1627689542805⟩⟩,
        ⟨⟨true,105796297402⟩,⟨true,105648741127⟩⟩, ⟨⟨false,8619509358⟩,⟨false,8639714146⟩⟩,
        ⟨⟨true,777268848⟩,⟨true,774674460⟩⟩, ⟨⟨false,73513983⟩,⟨false,73846614⟩⟩,
        ⟨⟨true,7268114⟩,⟨true,7225481⟩⟩, ⟨⟨false,727835⟩,⟨false,733342⟩⟩,
        ⟨⟨true,75405⟩,⟨true,74635⟩⟩, ⟨⟨false,7733⟩,⟨false,7903⟩⟩, ⟨⟨true,881⟩,⟨true,778⟩⟩,
        ⟨⟨false,48⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,27⟩⟩], [
        ⟨⟨false,1631256761666⟩,⟨false,1632012294336⟩⟩,
        ⟨⟨true,106185456785⟩,⟨true,106037367815⟩⟩, ⟨⟨false,8656393533⟩,⟨false,8676693193⟩⟩,
        ⟨⟨true,780908743⟩,⟨true,778300144⟩⟩, ⟨⟨false,73879260⟩,⟨false,74213878⟩⟩,
        ⟨⟨true,7305853⟩,⟨true,7262962⟩⟩, ⟨⟨false,731738⟩,⟨false,737274⟩⟩,
        ⟨⟨true,75818⟩,⟨true,75044⟩⟩, ⟨⟨false,7778⟩,⟨false,7946⟩⟩, ⟨⟨true,887⟩,⟨true,784⟩⟩,
        ⟨⟨false,48⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,27⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,2066710389872⟩,⟨false,2067567993270⟩⟩, [
        ⟨⟨false,2062170867901⟩,⟨false,2063031205723⟩⟩,
        ⟨⟨true,94278989270⟩,⟨true,94102237901⟩⟩, ⟨⟨false,9046703498⟩,⟨false,9068603301⟩⟩,
        ⟨⟨true,759132034⟩,⟨true,756415180⟩⟩, ⟨⟨false,74342242⟩,⟨false,74683504⟩⟩,
        ⟨⟨true,7228551⟩,⟨true,7185290⟩⟩, ⟨⟨false,729768⟩,⟨false,735352⟩⟩,
        ⟨⟨true,75327⟩,⟨true,74508⟩⟩, ⟨⟨false,7720⟩,⟨false,7938⟩⟩, ⟨⟨true,897⟩,⟨true,746⟩⟩,
        ⟨⟨false,32⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,59⟩⟩], [
        ⟨⟨false,2066710389872⟩,⟨false,2067567993270⟩⟩,
        ⟨⟨true,94659026965⟩,⟨true,94481778286⟩⟩, ⟨⟨false,9084003194⟩,⟨false,9105999899⟩⟩,
        ⟨⟨true,762752062⟩,⟨true,760020830⟩⟩, ⟨⟨false,74708499⟩,⟨false,75051762⟩⟩,
        ⟨⟨true,7266240⟩,⟨true,7222722⟩⟩, ⟨⟨false,733673⟩,⟨false,739287⟩⟩,
        ⟨⟨true,75740⟩,⟨true,74917⟩⟩, ⟨⟨false,7765⟩,⟨false,7981⟩⟩, ⟨⟨true,903⟩,⟨true,752⟩⟩,
        ⟨⟨false,32⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,59⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,2316351543317⟩,⟨false,2317379453971⟩⟩, [
        ⟨⟨false,2310879431258⟩,⟨false,2311910527096⟩⟩,
        ⟨⟨true,73187997747⟩,⟨true,72983527865⟩⟩, ⟨⟨false,10905763675⟩,⟨false,10930966455⟩⟩,
        ⟨⟨true,589282297⟩,⟨true,586173917⟩⟩, ⟨⟨false,90363118⟩,⟨false,90757385⟩⟩,
        ⟨⟨true,5674879⟩,⟨true,5624541⟩⟩, ⟨⟨false,884015⟩,⟨false,890551⟩⟩,
        ⟨⟨true,59722⟩,⟨true,58752⟩⟩, ⟨⟨false,9308⟩,⟨false,9581⟩⟩, ⟨⟨true,754⟩,⟨true,553⟩⟩,
        ⟨⟨false,28⟩,⟨false,223⟩⟩, ⟨⟨true,102⟩,⟨false,91⟩⟩], [
        ⟨⟨false,2316351543317⟩,⟨false,2317379453971⟩⟩,
        ⟨⟨true,73482817396⟩,⟨true,73277850925⟩⟩, ⟨⟨false,10951106732⟩,⟨false,10976405808⟩⟩,
        ⟨⟨true,592122420⟩,⟨true,588998337⟩⟩, ⟨⟨false,90806800⟩,⟨false,91203346⟩⟩,
        ⟨⟨true,5704727⟩,⟨true,5654093⟩⟩, ⟨⟨false,888725⟩,⟨false,895301⟩⟩,
        ⟨⟨true,60050⟩,⟨true,59079⟩⟩, ⟨⟨false,9362⟩,⟨false,9633⟩⟩, ⟨⟨true,758⟩,⟨true,558⟩⟩,
        ⟨⟨false,28⟩,⟨false,224⟩⟩, ⟨⟨true,102⟩,⟨false,91⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
        (hz : (⟨⟨false,652835028992⟩,⟨false,687194767360⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 0 bands d0 d1 θ :=
    enclose (p := 0) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,652835028992⟩,⟨false,687194767360⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P0Z20B1
