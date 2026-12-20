import Discharge.CalEarly.P1Z8D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z8B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P1Z8D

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

private def midA : Iv := ⟨⟨false,7106270528489⟩,⟨false,7107901623596⟩⟩
private def halfA : Iv := ⟨⟨false,3664154623437⟩,⟨false,3664174627107⟩⟩
private def midB : Iv := ⟨⟨false,14564214244575⟩,⟨false,14565904525450⟩⟩
private def halfB : Iv := ⟨⟨false,3793789092644⟩,⟨false,3793828274749⟩⟩
private def midDiff : Iv := ⟨⟨true,7458002901855⟩,⟨true,7457943716082⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3704212251713⟩,⟨true,3704181259589⟩⟩,
    ⟨⟨false,128639076666⟩,⟨false,128639123761⟩⟩, ⟨⟨false,427568444⟩,⟨false,427660589⟩⟩,
    ⟨⟨true,20336486⟩,⟨true,20335461⟩⟩, ⟨⟨true,476532⟩,⟨true,476438⟩⟩,
    ⟨⟨false,24030⟩,⟨false,24038⟩⟩, ⟨⟨false,521⟩,⟨false,525⟩⟩, ⟨⟨true,16⟩,⟨true,14⟩⟩,
    ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3704179262195⟩,⟨false,3704214262946⟩⟩,
    ⟨⟨false,129379281195⟩,⟨false,129379635750⟩⟩, ⟨⟨false,812683621⟩,⟨false,812763386⟩⟩,
    ⟨⟨true,15779309⟩,⟨true,15778465⟩⟩, ⟨⟨true,769690⟩,⟨true,769633⟩⟩,
    ⟨⟨false,15094⟩,⟨false,15100⟩⟩, ⟨⟨false,809⟩,⟨false,813⟩⟩, ⟨⟨true,10⟩,⟨true,8⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,924234479709⟩,⟨false,924390086147⟩⟩, [
        ⟨⟨false,920458191378⟩,⟨false,920617258013⟩⟩,
        ⟨⟨true,81872566308⟩,⟨true,81825522105⟩⟩, ⟨⟨false,7526993214⟩,⟨false,7536393225⟩⟩,
        ⟨⟨true,715239325⟩,⟨true,713715784⟩⟩, ⟨⟨false,69465434⟩,⟨false,69688930⟩⟩,
        ⟨⟨true,6942579⟩,⟨true,6911496⟩⟩, ⟨⟨false,700365⟩,⟨false,704579⟩⟩,
        ⟨⟨true,72626⟩,⟨true,72042⟩⟩, ⟨⟨false,7489⟩,⟨false,7596⟩⟩, ⟨⟨true,819⟩,⟨true,769⟩⟩,
        ⟨⟨false,62⟩,⟨false,111⟩⟩, ⟨⟨true,37⟩,⟨false,11⟩⟩], [
        ⟨⟨false,924234479709⟩,⟨false,924390086147⟩⟩,
        ⟨⟨true,82230825216⟩,⟨true,82183475427⟩⟩, ⟨⟨false,7561836760⟩,⟨false,7571302778⟩⟩,
        ⟨⟨true,718717298⟩,⟨true,717182964⟩⟩, ⟨⟨false,69816820⟩,⟨false,70041904⟩⟩,
        ⟨⟨true,6978956⟩,⟨true,6947655⟩⟩, ⟨⟨false,704132⟩,⟨false,708373⟩⟩,
        ⟨⟨true,73022⟩,⟨true,72442⟩⟩, ⟨⟨false,7532⟩,⟨false,7639⟩⟩, ⟨⟨true,824⟩,⟨true,774⟩⟩,
        ⟨⟨false,62⟩,⟨false,111⟩⟩, ⟨⟨true,38⟩,⟨false,11⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1597531675392⟩,⟨false,1597730607893⟩⟩, [
        ⟨⟨false,1593330132598⟩,⟨false,1593532526473⟩⟩,
        ⟨⟨true,102995360787⟩,⟨true,102918115722⟩⟩, ⟨⟨false,8375359092⟩,⟨false,8388140311⟩⟩,
        ⟨⟨true,753412110⟩,⟨true,751626004⟩⟩, ⟨⟨false,71260375⟩,⟨false,71503094⟩⟩,
        ⟨⟨true,7032116⟩,⟨true,6999640⟩⟩, ⟨⟨false,704786⟩,⟨false,709134⟩⟩,
        ⟨⟨true,72885⟩,⟨true,72252⟩⟩, ⟨⟨false,7482⟩,⟨false,7637⟩⟩, ⟨⟨true,851⟩,⟨true,753⟩⟩,
        ⟨⟨false,46⟩,⟨false,143⟩⟩, ⟨⟨true,69⟩,⟨false,27⟩⟩], [
        ⟨⟨false,1597531675392⟩,⟨false,1597730607893⟩⟩,
        ⟨⟨true,103372687743⟩,⟨true,103295064695⟩⟩, ⟨⟨false,8411102198⟩,⟨false,8423955979⟩⟩,
        ⟨⟨true,756934785⟩,⟨true,755137378⟩⟩, ⟨⟨false,71613990⟩,⟨false,71858333⟩⟩,
        ⟨⟨true,7068613⟩,⟨true,7035912⟩⟩, ⟨⟨false,708560⟩,⟨false,712935⟩⟩,
        ⟨⟨true,73281⟩,⟨true,72653⟩⟩, ⟨⟨false,7525⟩,⟨false,7680⟩⟩, ⟨⟨true,856⟩,⟨true,758⟩⟩,
        ⟨⟨false,46⟩,⟨false,143⟩⟩, ⟨⟨true,70⟩,⟨false,27⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2036882679935⟩,⟨false,2037120385231⟩⟩, [
        ⟨⟨false,2032463903928⟩,⟨false,2032705133986⟩⟩,
        ⟨⟨true,91328664942⟩,⟨true,91230462855⟩⟩, ⟨⟨false,8808895578⟩,⟨false,8822986844⟩⟩,
        ⟨⟨true,734984778⟩,⟨true,733096152⟩⟩, ⟨⟨false,72102571⟩,⟨false,72352857⟩⟩,
        ⟨⟨true,6991862⟩,⟨true,6958818⟩⟩, ⟨⟨false,706753⟩,⟨false,711176⟩⟩,
        ⟨⟨true,72805⟩,⟨true,72124⟩⟩, ⟨⟨false,7469⟩,⟨false,7672⟩⟩, ⟨⟨true,867⟩,⟨true,721⟩⟩,
        ⟨⟨false,30⟩,⟨false,175⟩⟩, ⟨⟨true,85⟩,⟨false,59⟩⟩], [
        ⟨⟨false,2036882679935⟩,⟨false,2037120385231⟩⟩,
        ⟨⟨true,91696729833⟩,⟨true,91598185172⟩⟩, ⟨⟨false,8845060937⟩,⟨false,8859226740⟩⟩,
        ⟨⟨true,738487252⟩,⟨true,736587165⟩⟩, ⟨⟨false,72457181⟩,⟨false,72709106⟩⟩,
        ⟨⟨true,7028309⟩,⟨true,6995040⟩⟩, ⟨⟨false,710530⟩,⟨false,714979⟩⟩,
        ⟨⟨true,73201⟩,⟨true,72525⟩⟩, ⟨⟨false,7512⟩,⟨false,7715⟩⟩, ⟨⟨true,872⟩,⟨true,726⟩⟩,
        ⟨⟨false,30⟩,⟨false,175⟩⟩, ⟨⟨true,86⟩,⟨false,59⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2293683775877⟩,⟨false,2293980371450⟩⟩, [
        ⟨⟨false,2288304049715⟩,⟨false,2288604790420⟩⟩,
        ⟨⟨true,69610528349⟩,⟨true,69497375564⟩⟩, ⟨⟨false,10725093328⟩,⟨false,10741056876⟩⟩,
        ⟨⟨true,559765371⟩,⟨true,557637198⟩⟩, ⟨⟨false,88642008⟩,⟨false,88929259⟩⟩,
        ⟨⟨true,5386930⟩,⟨true,5348521⟩⟩, ⟨⟨false,866166⟩,⟨false,871359⟩⟩,
        ⟨⟨true,56670⟩,⟨true,55861⟩⟩, ⟨⟨false,9113⟩,⟨false,9369⟩⟩, ⟨⟨true,718⟩,⟨true,522⟩⟩,
        ⟨⟨false,27⟩,⟨false,221⟩⟩, ⟨⟨true,101⟩,⟨false,91⟩⟩], [
        ⟨⟨false,2293683775877⟩,⟨false,2293980371450⟩⟩,
        ⟨⟨true,69890706166⟩,⟨true,69777243223⟩⟩, ⟨⟨false,10769560155⟩,⟨false,10785593240⟩⟩,
        ⟨⟨true,562462472⟩,⟨true,560321912⟩⟩, ⟨⟨false,89076615⟩,⟨false,89365729⟩⟩,
        ⟨⟨true,5415272⟩,⟨true,5376604⟩⟩, ⟨⟨false,870777⟩,⟨false,875999⟩⟩,
        ⟨⟨true,56980⟩,⟨true,56173⟩⟩, ⟨⟨false,9166⟩,⟨false,9418⟩⟩, ⟨⟨true,722⟩,⟨true,526⟩⟩,
        ⟨⟨false,28⟩,⟨false,221⟩⟩, ⟨⟨true,102⟩,⟨false,91⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
    ⟨true, ⟨⟨false,1927424597187⟩,⟨false,1928042133594⟩⟩, [
        ⟨⟨false,1919096329607⟩,⟨false,1919710388254⟩⟩,
        ⟨⟨true,175907620343⟩,⟨true,175735233726⟩⟩,
        ⟨⟨false,16604328682⟩,⟨false,16635311857⟩⟩, ⟨⟨true,1616830404⟩,⟨true,1612067306⟩⟩,
        ⟨⟨false,160155908⟩,⟨false,160834810⟩⟩, ⟨⟨true,16312594⟩,⟨true,16219786⟩⟩,
        ⟨⟨false,1668979⟩,⟨false,1681368⟩⟩, ⟨⟨true,175644⟩,⟨true,173990⟩⟩,
        ⟨⟨false,18322⟩,⟨false,18568⟩⟩, ⟨⟨true,1997⟩,⟨true,1928⟩⟩,
        ⟨⟨false,186⟩,⟨false,238⟩⟩, ⟨⟨true,51⟩,⟨true,2⟩⟩], [
        ⟨⟨false,1927424597187⟩,⟨false,1928042133594⟩⟩,
        ⟨⟨true,176717477539⟩,⟨true,176543898942⟩⟩,
        ⟨⟨false,16684677400⟩,⟨false,16715878014⟩⟩, ⟨⟨true,1625002140⟩,⟨true,1620205541⟩⟩,
        ⟨⟨false,160993410⟩,⟨false,161677098⟩⟩, ⟨⟨true,16400576⟩,⟨true,16307115⟩⟩,
        ⟨⟨false,1678186⟩,⟨false,1690660⟩⟩, ⟨⟨true,176634⟩,⟨true,174972⟩⟩,
        ⟨⟨false,18429⟩,⟨false,18673⟩⟩, ⟨⟨true,2010⟩,⟨true,1939⟩⟩,
        ⟨⟨false,188⟩,⟨false,239⟩⟩, ⟨⟨true,51⟩,⟨true,2⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,2804520428920⟩,⟨false,2805373415043⟩⟩, [
        ⟨⟨false,2795562272225⟩,⟨false,2796410776574⟩⟩,
        ⟨⟨true,205858825980⟩,⟨true,205620963941⟩⟩,
        ⟨⟨false,17861238608⟩,⟨false,17898554325⟩⟩, ⟨⟨true,1675210715⟩,⟨true,1669961164⟩⟩,
        ⟨⟨false,162961492⟩,⟨false,163675862⟩⟩, ⟨⟨true,16455590⟩,⟨true,16360240⟩⟩,
        ⟨⟨false,1676155⟩,⟨false,1688758⟩⟩, ⟨⟨true,176054⟩,⟨true,174346⟩⟩,
        ⟨⟨false,18323⟩,⟨false,18617⟩⟩, ⟨⟨true,2029⟩,⟨true,1912⟩⟩,
        ⟨⟨false,170⟩,⟨false,270⟩⟩, ⟨⟨true,83⟩,⟨false,14⟩⟩], [
        ⟨⟨false,2804520428920⟩,⟨false,2805373415043⟩⟩,
        ⟨⟨true,206697838615⟩,⟨true,206458646217⟩⟩,
        ⟨⟨false,17942993824⟩,⟨false,17980539118⟩⟩, ⟨⟨true,1683453829⟩,⟨true,1678169839⟩⟩,
        ⟨⟨false,163802604⟩,⟨false,164521825⟩⟩, ⟨⟨true,16543767⟩,⟨true,16447757⟩⟩,
        ⟨⟨false,1685372⟩,⟨false,1698059⟩⟩, ⟨⟨true,177044⟩,⟨true,175329⟩⟩,
        ⟨⟨false,18430⟩,⟨false,18722⟩⟩, ⟨⟨true,2042⟩,⟨true,1923⟩⟩,
        ⟨⟨false,172⟩,⟨false,271⟩⟩, ⟨⟨true,83⟩,⟨false,14⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,3159234962347⟩,⟨false,3160202801040⟩⟩, [
        ⟨⟨false,3150124674622⟩,⟨false,3151088221496⟩⟩,
        ⟨⟨true,197325951894⟩,⟨true,197064680170⟩⟩,
        ⟨⟨false,18164639731⟩,⟨false,18203013575⟩⟩, ⟨⟨true,1662641460⟩,⟨true,1657322344⟩⟩,
        ⟨⟨false,163526606⟩,⟨false,164246031⟩⟩, ⟨⟨true,16428878⟩,⟨true,16333143⟩⟩,
        ⟨⟨false,1677446⟩,⟨false,1690112⟩⟩, ⟨⟨true,176008⟩,⟨true,174252⟩⟩,
        ⟨⟨false,18308⟩,⟨false,18650⟩⟩, ⟨⟨true,2045⟩,⟨true,1880⟩⟩,
        ⟨⟨false,154⟩,⟨false,302⟩⟩, ⟨⟨true,99⟩,⟨false,46⟩⟩], [
        ⟨⟨false,3159234962347⟩,⟨false,3160202801040⟩⟩,
        ⟨⟨true,198158648330⟩,⟨true,197896067883⟩⟩,
        ⟨⟨false,18246679185⟩,⟨false,18285282104⟩⟩, ⟨⟨true,1670871157⟩,⟨true,1665517514⟩⟩,
        ⟨⟨false,164368374⟩,⟨false,165092655⟩⟩, ⟨⟨true,16517024⟩,⟨true,16420624⟩⟩,
        ⟨⟨false,1686664⟩,⟨false,1699415⟩⟩, ⟨⟨true,176998⟩,⟨true,175234⟩⟩,
        ⟨⟨false,18415⟩,⟨false,18755⟩⟩, ⟨⟨true,2058⟩,⟨true,1891⟩⟩,
        ⟨⟨false,156⟩,⟨false,303⟩⟩, ⟨⟨true,99⟩,⟨false,46⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,3286720249197⟩,⟨false,3287754782700⟩⟩, [
        ⟨⟨false,3277153001057⟩,⟨false,3278183670852⟩⟩,
        ⟨⟨true,186779378446⟩,⟨true,186510069687⟩⟩,
        ⟨⟨false,19075622175⟩,⟨false,19115208186⟩⟩, ⟨⟨true,1580889760⟩,⟨true,1575434603⟩⟩,
        ⟨⟨false,171123269⟩,⟨false,171859414⟩⟩, ⟨⟨true,15700958⟩,⟨true,15602860⟩⟩,
        ⟨⟨false,1749058⟩,⟨false,1762074⟩⟩, ⟨⟨true,168818⟩,⟨true,166985⟩⟩,
        ⟨⟨false,19025⟩,⟨false,19417⟩⟩, ⟨⟨true,1991⟩,⟨true,1778⟩⟩,
        ⟨⟨false,142⟩,⟨false,338⟩⟩, ⟨⟨true,115⟩,⟨false,78⟩⟩], [
        ⟨⟨false,3286720249197⟩,⟨false,3287754782700⟩⟩,
        ⟨⟨true,187571070471⟩,⟨true,187300459530⟩⟩,
        ⟨⟨false,19161473424⟩,⟨false,19201287920⟩⟩, ⟨⟨true,1588753987⟩,⟨true,1583264336⟩⟩,
        ⟨⟨false,172000998⟩,⟨false,172742051⟩⟩, ⟨⟨true,15785487⟩,⟨true,15686714⟩⟩,
        ⟨⟨false,1758644⟩,⟨false,1771752⟩⟩, ⟨⟨true,169768⟩,⟨true,167929⟩⟩,
        ⟨⟨false,19136⟩,⟨false,19525⟩⟩, ⟨⟨true,2004⟩,⟨true,1789⟩⟩,
        ⟨⟨false,144⟩,⟨false,339⟩⟩, ⟨⟨true,115⟩,⟨false,78⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
        (hz : (⟨⟨true,962072674304⟩,⟨true,953482739712⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 1 bands d0 d1 θ :=
    enclose (p := 1) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,962072674304⟩,⟨true,953482739712⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z8B0
