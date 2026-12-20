import Discharge.CalEarly.P0Z3D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P0Z3B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P0Z3D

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

private def midA : Iv := ⟨⟨true,186831077376⟩,⟨true,183609851904⟩⟩
private def halfA : Iv := ⟨⟨false,3622505980458⟩,⟨false,3622506967917⟩⟩
private def midB : Iv := ⟨⟨false,7099752931242⟩,⟨false,7103015182069⟩⟩
private def halfB : Iv := ⟨⟨false,3664078028159⟩,⟨false,3664118066058⟩⟩
private def midDiff : Iv := ⟨⟨true,7286625033973⟩,⟨true,7286584008618⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3609680347735⟩,⟨true,3609659395914⟩⟩,
    ⟨⟨false,128620068766⟩,⟨false,128620070079⟩⟩, ⟨⟨true,11614084⟩,⟨true,11413825⟩⟩,
    ⟨⟨true,22855279⟩,⟨true,22855207⟩⟩, ⟨⟨false,13791⟩,⟨false,14036⟩⟩,
    ⟨⟨false,30104⟩,⟨false,30107⟩⟩, ⟨⟨true,18⟩,⟨true,16⟩⟩, ⟨⟨true,22⟩,⟨true,21⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3609657203742⟩,⟨false,3609682559066⟩⟩,
    ⟨⟨false,128638916361⟩,⟨false,128639010804⟩⟩, ⟨⟨false,427199871⟩,⟨false,427384176⟩⟩,
    ⟨⟨true,20340487⟩,⟨true,20338441⟩⟩, ⟨⟨true,476270⟩,⟨true,476092⟩⟩,
    ⟨⟨false,24037⟩,⟨false,24046⟩⟩, ⟨⟨false,521⟩,⟨false,525⟩⟩, ⟨⟨true,16⟩,⟨true,14⟩⟩,
    ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,476899386583⟩,⟨false,477048554915⟩⟩, [
        ⟨⟨false,475035308074⟩,⟨false,475184908374⟩⟩,
        ⟨⟨true,41285349570⟩,⟨true,41259522658⟩⟩, ⟨⟨false,3717821145⟩,⟨false,3720980288⟩⟩,
        ⟨⟨true,346799801⟩,⟨true,346276059⟩⟩, ⟨⟨false,33203910⟩,⟨false,33283164⟩⟩,
        ⟨⟨true,3275239⟩,⟨true,3263920⟩⟩, ⟨⟨false,327581⟩,⟨false,329161⟩⟩,
        ⟨⟨true,33677⟩,⟨true,33438⟩⟩, ⟨⟨false,3446⟩,⟨false,3510⟩⟩, ⟨⟨true,389⟩,⟨true,339⟩⟩,
        ⟨⟨false,17⟩,⟨false,66⟩⟩, ⟨⟨true,33⟩,⟨false,15⟩⟩], [
        ⟨⟨false,476899386583⟩,⟨false,477048554915⟩⟩,
        ⟨⟨true,41458988317⟩,⟨true,41433240596⟩⟩, ⟨⟨false,3734473794⟩,⟨false,3737653407⟩⟩,
        ⟨⟨true,348440739⟩,⟨true,347913107⟩⟩, ⟨⟨false,33368246⟩,⟨false,33448071⟩⟩,
        ⟨⟨true,3292104⟩,⟨true,3280703⟩⟩, ⟨⟨false,329318⟩,⟨false,330911⟩⟩,
        ⟨⟨true,33860⟩,⟨true,33623⟩⟩, ⟨⟨false,3468⟩,⟨false,3527⟩⟩, ⟨⟨true,392⟩,⟨true,343⟩⟩,
        ⟨⟨false,18⟩,⟨false,67⟩⟩, ⟨⟨true,33⟩,⟨false,15⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1013884664080⟩,⟨false,1014103297301⟩⟩, [
        ⟨⟨false,1011719683233⟩,⟨false,1011939548868⟩⟩,
        ⟨⟨true,56811718997⟩,⟨true,56771583666⟩⟩, ⟨⟨false,4317633892⟩,⟨false,4322565092⟩⟩,
        ⟨⟨true,373087473⟩,⟨true,372420886⟩⟩, ⟨⟨false,34420116⟩,⟨false,34510082⟩⟩,
        ⟨⟨true,3334958⟩,⟨true,3322835⟩⟩, ⟨⟨false,330502⟩,⟨false,332173⟩⟩,
        ⟨⟨true,33856⟩,⟨true,33569⟩⟩, ⟨⟨false,3436⟩,⟨false,3548⟩⟩, ⟨⟨true,421⟩,⟨true,323⟩⟩,
        ⟨⟨false,1⟩,⟨false,98⟩⟩, ⟨⟨true,65⟩,⟨false,31⟩⟩], [
        ⟨⟨false,1013884664080⟩,⟨false,1014103297301⟩⟩,
        ⟨⟨true,56998445468⟩,⟨true,56958444955⟩⟩, ⟨⟨false,4334895936⟩,⟨false,4339851125⟩⟩,
        ⟨⟨true,374758227⟩,⟨true,374087473⟩⟩, ⟨⟨false,34585926⟩,⟨false,34676479⟩⟩,
        ⟨⟨true,3351899⟩,⟨true,3339694⟩⟩, ⟨⟨false,332242⟩,⟨false,333925⟩⟩,
        ⟨⟨true,34039⟩,⟨true,33754⟩⟩, ⟨⟨false,3458⟩,⟨false,3565⟩⟩, ⟨⟨true,424⟩,⟨true,327⟩⟩,
        ⟨⟨false,2⟩,⟨false,99⟩⟩, ⟨⟨true,65⟩,⟨false,31⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,1556809364021⟩,⟨false,1557098803903⟩⟩, [
        ⟨⟨false,1554337899366⟩,⟨false,1554629393267⟩⟩,
        ⟨⟨true,41049810566⟩,⟨true,40995614414⟩⟩, ⟨⟨false,4928559081⟩,⟨false,4935307871⟩⟩,
        ⟨⟨true,346414637⟩,⟨true,345601626⟩⟩, ⟨⟨false,35662448⟩,⟨false,35763390⟩⟩,
        ⟨⟨true,3274714⟩,⟨true,3261765⟩⟩, ⟨⟨false,333489⟩,⟨false,335253⟩⟩,
        ⟨⟨true,33723⟩,⟨true,33386⟩⟩, ⟨⟨false,3426⟩,⟨false,3586⟩⟩, ⟨⟨true,437⟩,⟨true,291⟩⟩,
        ⟨⟨true,15⟩,⟨false,130⟩⟩, ⟨⟨true,81⟩,⟨false,63⟩⟩], [
        ⟨⟨false,1556809364021⟩,⟨false,1557098803903⟩⟩,
        ⟨⟨true,41223128061⟩,⟨true,41169123464⟩⟩, ⟨⟨false,4946443598⟩,⟨false,4953220009⟩⟩,
        ⟨⟨true,348055185⟩,⟨true,347237726⟩⟩, ⟨⟨false,35829765⟩,⟨false,35931315⟩⟩,
        ⟨⟨true,3291579⟩,⟨true,3278546⟩⟩, ⟨⟨false,335234⟩,⟨false,337010⟩⟩,
        ⟨⟨true,33905⟩,⟨true,33571⟩⟩, ⟨⟨false,3448⟩,⟨false,3603⟩⟩, ⟨⟨true,440⟩,⟨true,295⟩⟩,
        ⟨⟨true,14⟩,⟨false,131⟩⟩, ⟨⟨true,81⟩,⟨false,63⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2049709118131⟩,⟨false,2050154012956⟩⟩, [
        ⟨⟨false,2045305808221⟩,⟨false,2045753231004⟩⟩,
        ⟨⟨false,1654220617⟩,⟨false,1734835118⟩⟩, ⟨⟨false,8781468343⟩,⟨false,8791541518⟩⟩,
        ⟨⟨false,12850043⟩,⟨false,14213376⟩⟩, ⟨⟨false,70145316⟩,⟨false,70329375⟩⟩,
        ⟨⟨false,117704⟩,⟨false,142506⟩⟩, ⟨⟨false,674202⟩,⟨false,677616⟩⟩,
        ⟨⟨false,1073⟩,⟨false,1662⟩⟩, ⟨⟨false,7014⟩,⟨false,7242⟩⟩, ⟨⟨true,80⟩,⟨false,114⟩⟩,
        ⟨⟨false,5⟩,⟨false,198⟩⟩, ⟨⟨true,96⟩,⟨false,96⟩⟩], [
        ⟨⟨false,2049709118131⟩,⟨false,2050154012956⟩⟩,
        ⟨⟨false,1661141441⟩,⟨false,1741478596⟩⟩, ⟨⟨false,8816645263⟩,⟨false,8826771209⟩⟩,
        ⟨⟨false,12910989⟩,⟨false,14282872⟩⟩, ⟨⟨false,70483555⟩,⟨false,70668823⟩⟩,
        ⟨⟨false,118304⟩,⟨false,143279⟩⟩, ⟨⟨false,677755⟩,⟨false,681196⟩⟩,
        ⟨⟨false,1084⟩,⟨false,1668⟩⟩, ⟨⟨false,7058⟩,⟨false,7278⟩⟩, ⟨⟨true,82⟩,⟨false,111⟩⟩,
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
    ⟨true, ⟨⟨false,923670748006⟩,⟨false,923968642009⟩⟩, [
        ⟨⟨false,919895193731⟩,⟨false,920195511195⟩⟩,
        ⟨⟨true,81853104829⟩,⟨true,81797744132⟩⟩, ⟨⟨false,7526354521⟩,⟨false,7536156743⟩⟩,
        ⟨⟨true,715356942⟩,⟨true,713827717⟩⟩, ⟨⟨false,69492509⟩,⟨false,69713534⟩⟩,
        ⟨⟨true,6946307⟩,⟨true,6915763⟩⟩, ⟨⟨false,700956⟩,⟨false,705084⟩⟩,
        ⟨⟨true,72689⟩,⟨true,72119⟩⟩, ⟨⟨false,7501⟩,⟨false,7604⟩⟩, ⟨⟨true,819⟩,⟨true,771⟩⟩,
        ⟨⟨false,62⟩,⟨false,111⟩⟩, ⟨⟨true,37⟩,⟨false,11⟩⟩], [
        ⟨⟨false,923670748006⟩,⟨false,923968642009⟩⟩,
        ⟨⟨true,82211461232⟩,⟨true,82155715734⟩⟩, ⟨⟨false,7561208059⟩,⟨false,7571082281⟩⟩,
        ⟨⟨true,718837141⟩,⟨true,717296687⟩⟩, ⟨⟨false,69844154⟩,⟨false,70066799⟩⟩,
        ⟨⟨true,6982718⟩,⟨true,6951954⟩⟩, ⟨⟨false,704730⟩,⟨false,708884⟩⟩,
        ⟨⟨true,73086⟩,⟨true,72519⟩⟩, ⟨⟨false,7543⟩,⟨false,7647⟩⟩, ⟨⟨true,825⟩,⟨true,775⟩⟩,
        ⟨⟨false,63⟩,⟨false,111⟩⟩, ⟨⟨true,37⟩,⟨false,11⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,1596824017460⟩,⟨false,1597201374084⟩⟩, [
        ⟨⟨false,1592622895514⟩,⟨false,1593002544798⟩⟩,
        ⟨⟨true,102985528187⟩,⟨true,102901918641⟩⟩, ⟨⟨false,8375551987⟩,⟨false,8388587554⟩⟩,
        ⟨⟨true,753573653⟩,⟨true,751791524⟩⟩, ⟨⟨false,71290775⟩,⟨false,71530422⟩⟩,
        ⟨⟨true,7036013⟩,⟨true,7004110⟩⟩, ⟨⟨false,705392⟩,⟨false,709652⟩⟩,
        ⟨⟨true,72949⟩,⟨true,72330⟩⟩, ⟨⟨false,7494⟩,⟨false,7645⟩⟩, ⟨⟨true,851⟩,⟨true,755⟩⟩,
        ⟨⟨false,46⟩,⟨false,143⟩⟩, ⟨⟨true,69⟩,⟨false,27⟩⟩], [
        ⟨⟨false,1596824017460⟩,⟨false,1597201374084⟩⟩,
        ⟨⟨true,103362978903⟩,⟨true,103278908447⟩⟩, ⟨⟨false,8411306562⟩,⟨false,8424420756⟩⟩,
        ⟨⟨true,757098643⟩,⟨true,755304785⟩⟩, ⟨⟨false,71644653⟩,⟨false,71885957⟩⟩,
        ⟨⟨true,7072541⟩,⟨true,7040414⟩⟩, ⟨⟨false,709171⟩,⟨false,713458⟩⟩,
        ⟨⟨true,73346⟩,⟨true,72730⟩⟩, ⟨⟨false,7536⟩,⟨false,7688⟩⟩, ⟨⟨true,857⟩,⟨true,759⟩⟩,
        ⟨⟨false,47⟩,⟨false,143⟩⟩, ⟨⟨true,69⟩,⟨false,27⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,2036236467666⟩,⟨false,2036673101986⟩⟩, [
        ⟨⟨false,2031818367327⟩,⟨false,2032257282088⟩⟩,
        ⟨⟨true,91325710403⟩,⟨true,91222602228⟩⟩, ⟨⟨false,8808697530⟩,⟨false,8822957733⟩⟩,
        ⟨⟨true,735169089⟩,⟨true,733289597⟩⟩, ⟨⟨false,72131640⟩,⟨false,72378544⟩⟩,
        ⟨⟨true,6995837⟩,⟨true,6963385⟩⟩, ⟨⟨false,707355⟩,⟨false,711690⟩⟩,
        ⟨⟨true,72869⟩,⟨true,72202⟩⟩, ⟨⟨false,7481⟩,⟨false,7680⟩⟩, ⟨⟨true,867⟩,⟨true,723⟩⟩,
        ⟨⟨false,30⟩,⟨false,175⟩⟩, ⟨⟨true,85⟩,⟨false,59⟩⟩], [
        ⟨⟨false,2036236467666⟩,⟨false,2036673101986⟩⟩,
        ⟨⟨true,91693912663⟩,⟨true,91590377139⟩⟩, ⟨⟨false,8844873591⟩,⟨false,8859214439⟩⟩,
        ⟨⟨true,738673921⟩,⟨true,736782539⟩⟩, ⟨⟨false,72486511⟩,⟨false,72735088⟩⟩,
        ⟨⟨true,7032315⟩,⟨true,6999638⟩⟩, ⟨⟨false,711136⟩,⟨false,715497⟩⟩,
        ⟨⟨true,73266⟩,⟨true,72602⟩⟩, ⟨⟨false,7523⟩,⟨false,7723⟩⟩, ⟨⟨true,873⟩,⟨true,727⟩⟩,
        ⟨⟨false,31⟩,⟨false,175⟩⟩, ⟨⟨true,85⟩,⟨false,59⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,2293151406364⟩,⟨false,2293685014483⟩⟩, [
        ⟨⟨false,2287772468501⟩,⟨false,2288308714151⟩⟩,
        ⟨⟨true,69602946795⟩,⟨true,69482840044⟩⟩, ⟨⟨false,10724892451⟩,⟨false,10741110193⟩⟩,
        ⟨⟨true,559985130⟩,⟨true,557866299⟩⟩, ⟨⟨false,88664579⟩,⟨false,88947709⟩⟩,
        ⟨⟨true,5391830⟩,⟨true,5354155⟩⟩, ⟨⟨false,866648⟩,⟨false,871731⟩⟩,
        ⟨⟨true,56749⟩,⟨true,55956⟩⟩, ⟨⟨false,9123⟩,⟨false,9374⟩⟩, ⟨⟨true,718⟩,⟨true,526⟩⟩,
        ⟨⟨false,27⟩,⟨false,220⟩⟩, ⟨⟨true,101⟩,⟨false,91⟩⟩], [
        ⟨⟨false,2293151406364⟩,⟨false,2293685014483⟩⟩,
        ⟨⟨true,69883289520⟩,⟨true,69762768563⟩⟩, ⟨⟨false,10769365831⟩,⟨false,10785660614⟩⟩,
        ⟨⟨true,562685138⟩,⟨true,560553392⟩⟩, ⟨⟨false,89099379⟩,⟨false,89384410⟩⟩,
        ⟨⟨true,5420209⟩,⟨true,5382277⟩⟩, ⟨⟨false,871263⟩,⟨false,876378⟩⟩,
        ⟨⟨true,57061⟩,⟨true,56270⟩⟩, ⟨⟨false,9173⟩,⟨false,9426⟩⟩, ⟨⟨true,723⟩,⟨true,529⟩⟩,
        ⟨⟨false,29⟩,⟨false,221⟩⟩, ⟨⟨true,101⟩,⟨false,91⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
        (hz : (⟨⟨true,996432412672⟩,⟨true,979252543488⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 0 bands d0 d1 θ :=
    enclose (p := 0) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,996432412672⟩,⟨true,979252543488⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P0Z3B0
