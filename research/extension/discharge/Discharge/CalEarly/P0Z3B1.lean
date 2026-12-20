import Discharge.CalEarly.P0Z3D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P0Z3B1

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

private def midA : Iv := ⟨⟨true,183609851904⟩,⟨true,180388626432⟩⟩
private def halfA : Iv := ⟨⟨false,3622505010180⟩,⟨false,3622505980465⟩⟩
private def midB : Iv := ⟨⟨false,7103011234221⟩,⟨false,7106273450410⟩⟩
private def halfB : Iv := ⟨⟨false,3664116075944⟩,⟨false,3664156096379⟩⟩
private def midDiff : Iv := ⟨⟨true,7286662076842⟩,⟨true,7286621086125⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3609701292980⟩,⟨true,3609680341301⟩⟩,
    ⟨⟨false,128620070072⟩,⟨false,128620071363⟩⟩, ⟨⟨true,11413851⟩,⟨true,11213592⟩⟩,
    ⟨⟨true,22855346⟩,⟨true,22855275⟩⟩, ⟨⟨false,13549⟩,⟨false,13794⟩⟩,
    ⟨⟨false,30104⟩,⟨false,30107⟩⟩, ⟨⟨true,17⟩,⟨true,15⟩⟩, ⟨⟨true,22⟩,⟨true,21⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3609678168337⟩,⟨false,3609703485102⟩⟩,
    ⟨⟨false,128638994466⟩,⟨false,128639088760⟩⟩, ⟨⟨false,427384164⟩,⟨false,427568455⟩⟩,
    ⟨⟨true,20338491⟩,⟨true,20336447⟩⟩, ⟨⟨true,476444⟩,⟨true,476265⟩⟩,
    ⟨⟨false,24032⟩,⟨false,24042⟩⟩, ⟨⟨false,521⟩,⟨false,525⟩⟩, ⟨⟨true,16⟩,⟨true,14⟩⟩,
    ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,477036207173⟩,⟨false,477185429103⟩⟩, [
        ⟨⟨false,475170770204⟩,⟨false,475320424316⟩⟩,
        ⟨⟨true,41306605063⟩,⟨true,41280770334⟩⟩, ⟨⟨false,3720527562⟩,⟨false,3723688720⟩⟩,
        ⟨⟨true,347121201⟩,⟨true,346597060⟩⟩, ⟨⟨false,33240938⟩,⟨false,33320261⟩⟩,
        ⟨⟨true,3279479⟩,⟨true,3268145⟩⟩, ⟨⟨false,328060⟩,⟨false,329644⟩⟩,
        ⟨⟨true,33731⟩,⟨true,33495⟩⟩, ⟨⟨false,3453⟩,⟨false,3516⟩⟩, ⟨⟨true,391⟩,⟨true,340⟩⟩,
        ⟨⟨false,17⟩,⟨false,66⟩⟩, ⟨⟨true,33⟩,⟨false,15⟩⟩], [
        ⟨⟨false,477036207173⟩,⟨false,477185429103⟩⟩,
        ⟨⟨true,41480404920⟩,⟨true,41454649423⟩⟩, ⟨⟨false,3737198795⟩,⟨false,3740380441⟩⟩,
        ⟨⟨true,348764262⟩,⟨true,348236226⟩⟩, ⟨⟨false,33405512⟩,⟨false,33485414⟩⟩,
        ⟨⟨true,3296370⟩,⟨true,3284958⟩⟩, ⟨⟨false,329803⟩,⟨false,331398⟩⟩,
        ⟨⟨true,33914⟩,⟨true,33674⟩⟩, ⟨⟨false,3471⟩,⟨false,3535⟩⟩, ⟨⟨true,393⟩,⟨true,344⟩⟩,
        ⟨⟨false,18⟩,⟨false,67⟩⟩, ⟨⟨true,33⟩,⟨false,15⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1014072762039⟩,⟨false,1014291461028⟩⟩, [
        ⟨⟨false,1011906081384⟩,⟨false,1012126013288⟩⟩,
        ⟨⟨true,56845252816⟩,⟨true,56805110635⟩⟩, ⟨⟨false,4321021778⟩,⟨false,4325955773⟩⟩,
        ⟨⟨true,373447532⟩,⟨true,372780413⟩⟩, ⟨⟨false,34459345⟩,⟨false,34549392⟩⟩,
        ⟨⟨true,3339328⟩,⟨true,3327186⟩⟩, ⟨⟨false,330988⟩,⟨false,332662⟩⟩,
        ⟨⟨true,33910⟩,⟨true,33626⟩⟩, ⟨⟨false,3443⟩,⟨false,3554⟩⟩, ⟨⟨true,423⟩,⟨true,324⟩⟩,
        ⟨⟨false,1⟩,⟨false,98⟩⟩, ⟨⟨true,65⟩,⟨false,31⟩⟩], [
        ⟨⟨false,1014072762039⟩,⟨false,1014291461028⟩⟩,
        ⟨⟨true,57032159685⟩,⟨true,56992152413⟩⟩, ⟨⟨false,4338303505⟩,⟨false,4343261510⟩⟩,
        ⟨⟨true,375120470⟩,⟨true,374449183⟩⟩, ⟨⟨false,34625393⟩,⟨false,34716045⟩⟩,
        ⟨⟨true,3356297⟩,⟨true,3344073⟩⟩, ⟨⟨false,332733⟩,⟨false,334422⟩⟩,
        ⟨⟨true,34093⟩,⟨true,33805⟩⟩, ⟨⟨false,3461⟩,⟨false,3573⟩⟩, ⟨⟨true,425⟩,⟨true,328⟩⟩,
        ⟨⟨false,2⟩,⟨false,99⟩⟩, ⟨⟨true,65⟩,⟨false,31⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,1556945441512⟩,⟨false,1557234935992⟩⟩, [
        ⟨⟨false,1554472623752⟩,⟨false,1554764172417⟩⟩,
        ⟨⟨true,41095768948⟩,⟨true,41041565511⟩⟩, ⟨⟨false,4931254886⟩,⟨false,4938005644⟩⟩,
        ⟨⟨true,346813898⟩,⟨true,346000486⟩⟩, ⟨⟨false,35699433⟩,⟨false,35800449⟩⟩,
        ⟨⟨true,3279213⟩,⟨true,3266246⟩⟩, ⟨⟨false,333969⟩,⟨false,335736⟩⟩,
        ⟨⟨true,33778⟩,⟨true,33443⟩⟩, ⟨⟨false,3433⟩,⟨false,3592⟩⟩, ⟨⟨true,439⟩,⟨true,292⟩⟩,
        ⟨⟨true,15⟩,⟨false,130⟩⟩, ⟨⟨true,81⟩,⟨false,63⟩⟩], [
        ⟨⟨false,1556945441512⟩,⟨false,1557234935992⟩⟩,
        ⟨⟨true,41269286515⟩,⟨true,41215274680⟩⟩, ⟨⟨false,4949157965⟩,⟨false,4955936359⟩⟩,
        ⟨⟨true,348456689⟩,⟨true,347638836⟩⟩, ⟨⟨false,35866986⟩,⟨false,35968624⟩⟩,
        ⟨⟨true,3296106⟩,⟨true,3283056⟩⟩, ⟨⟨false,335718⟩,⟨false,337500⟩⟩,
        ⟨⟨true,33960⟩,⟨true,33622⟩⟩, ⟨⟨false,3451⟩,⟨false,3611⟩⟩, ⟨⟨true,441⟩,⟨true,296⟩⟩,
        ⟨⟨true,14⟩,⟨false,131⟩⟩, ⟨⟨true,81⟩,⟨false,63⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2049703718437⟩,⟨false,2050148612179⟩⟩, [
        ⟨⟨false,2045300461560⟩,⟨false,2045747883202⟩⟩,
        ⟨⟨false,1586286196⟩,⟨false,1666899796⟩⟩, ⟨⟨false,8781362824⟩,⟨false,8791435765⟩⟩,
        ⟨⟨false,12118247⟩,⟨false,13481559⟩⟩, ⟨⟨false,70143917⟩,⟨false,70327968⟩⟩,
        ⟨⟨false,108817⟩,⟨false,133628⟩⟩, ⟨⟨false,674179⟩,⟨false,677597⟩⟩,
        ⟨⟨false,962⟩,⟨false,1548⟩⟩, ⟨⟨false,7016⟩,⟨false,7239⟩⟩, ⟨⟨true,84⟩,⟨false,113⟩⟩,
        ⟨⟨false,5⟩,⟨false,198⟩⟩, ⟨⟨true,96⟩,⟨false,96⟩⟩], [
        ⟨⟨false,2049703718437⟩,⟨false,2050148612179⟩⟩,
        ⟨⟨false,1592840002⟩,⟨false,1673176254⟩⟩, ⟨⟨false,8816539044⟩,⟨false,8826664744⟩⟩,
        ⟨⟨false,12174751⟩,⟨false,13546597⟩⟩, ⟨⟨false,70482139⟩,⟨false,70667413⟩⟩,
        ⟨⟨false,109363⟩,⟨false,134341⟩⟩, ⟨⟨false,677736⟩,⟨false,681181⟩⟩,
        ⟨⟨false,970⟩,⟨false,1560⟩⟩, ⟨⟨false,7055⟩,⟨false,7279⟩⟩, ⟨⟨true,84⟩,⟨false,110⟩⟩,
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
    ⟨true, ⟨⟨false,923952163204⟩,⟨false,924250120952⟩⟩, [
        ⟨⟨false,920176941324⟩,⟨false,920477321044⟩⟩,
        ⟨⟨true,81861522609⟩,⟨true,81806172813⟩⟩, ⟨⟨false,7525700516⟩,⟨false,7535499452⟩⟩,
        ⟨⟨true,715165836⟩,⟨true,713637272⟩⟩, ⟨⟨false,69461951⟩,⟨false,69682864⟩⟩,
        ⟨⟨true,6942085⟩,⟨true,6911562⟩⟩, ⟨⟨false,700412⟩,⟨false,704536⟩⟩,
        ⟨⟨true,72623⟩,⟨true,72053⟩⟩, ⟨⟨false,7492⟩,⟨false,7596⟩⟩, ⟨⟨true,819⟩,⟨true,770⟩⟩,
        ⟨⟨false,62⟩,⟨false,111⟩⟩, ⟨⟨true,37⟩,⟨false,11⟩⟩], [
        ⟨⟨false,923952163204⟩,⟨false,924250120952⟩⟩,
        ⟨⟨true,82219783208⟩,⟨true,82164048393⟩⟩, ⟨⟨false,7560538678⟩,⟨false,7570409618⟩⟩,
        ⟨⟨true,718643914⟩,⟨true,717104132⟩⟩, ⟨⟨false,69813331⟩,⟨false,70035851⟩⟩,
        ⟨⟨true,6978464⟩,⟨true,6947717⟩⟩, ⟨⟨false,704180⟩,⟨false,708334⟩⟩,
        ⟨⟨true,73020⟩,⟨true,72450⟩⟩, ⟨⟨false,7534⟩,⟨false,7639⟩⟩, ⟨⟨true,824⟩,⟨true,774⟩⟩,
        ⟨⟨false,62⟩,⟨false,111⟩⟩, ⟨⟨true,38⟩,⟨false,11⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,1597177329801⟩,⟨false,1597554785380⟩⟩, [
        ⟨⟨false,1592976876787⟩,⟨false,1593356618590⟩⟩,
        ⟨⟨true,102984143412⟩,⟨true,102900560534⟩⟩, ⟨⟨false,8374231377⟩,⟨false,8387261898⟩⟩,
        ⟨⟨true,753340399⟩,⟨true,751559153⟩⟩, ⟨⟨false,71257652⟩,⟨false,71497167⟩⟩,
        ⟨⟨true,7031633⟩,⟨true,6999754⟩⟩, ⟨⟨false,704836⟩,⟨false,709091⟩⟩,
        ⟨⟨true,72882⟩,⟨true,72264⟩⟩, ⟨⟨false,7485⟩,⟨false,7637⟩⟩, ⟨⟨true,851⟩,⟨true,754⟩⟩,
        ⟨⟨false,46⟩,⟨false,143⟩⟩, ⟨⟨true,69⟩,⟨false,27⟩⟩], [
        ⟨⟨false,1597177329801⟩,⟨false,1597554785380⟩⟩,
        ⟨⟨true,103361477287⟩,⟨true,103277433278⟩⟩, ⟨⟨false,8409969290⟩,⟨false,8423078439⟩⟩,
        ⟨⟨true,756863195⟩,⟨true,755070222⟩⟩, ⟨⟨false,71611259⟩,⟨false,71852419⟩⟩,
        ⟨⟨true,7068129⟩,⟨true,7036022⟩⟩, ⟨⟨false,708610⟩,⟨false,712896⟩⟩,
        ⟨⟨true,73280⟩,⟨true,72661⟩⟩, ⟨⟨false,7527⟩,⟨false,7680⟩⟩, ⟨⟨true,856⟩,⟨true,758⟩⟩,
        ⟨⟨false,46⟩,⟨false,143⟩⟩, ⟨⟨true,70⟩,⟨false,27⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,2036548797967⟩,⟨false,2036985552329⟩⟩, [
        ⟨⟨false,2032131177682⟩,⟨false,2032570206031⟩⟩,
        ⟨⟨true,91317532317⟩,⟨true,91214464873⟩⟩, ⟨⟨false,8807754818⟩,⟨false,8822009081⟩⟩,
        ⟨⟨true,734914121⟩,⟨true,733035509⟩⟩, ⟨⟨false,72099775⟩,⟨false,72346550⟩⟩,
        ⟨⟨true,6991385⟩,⟨true,6958955⟩⟩, ⟨⟨false,706803⟩,⟨false,711133⟩⟩,
        ⟨⟨true,72802⟩,⟨true,72136⟩⟩, ⟨⟨false,7472⟩,⟨false,7672⟩⟩, ⟨⟨true,867⟩,⟨true,722⟩⟩,
        ⟨⟨false,30⟩,⟨false,175⟩⟩, ⟨⟨true,85⟩,⟨false,59⟩⟩], [
        ⟨⟨false,2036548797967⟩,⟨false,2036985552329⟩⟩,
        ⟨⟨true,91685606869⟩,⟨true,91582111856⟩⟩, ⟨⟨false,8843914853⟩,⟨false,8858249751⟩⟩,
        ⟨⟨true,738416728⟩,⟨true,736526221⟩⟩, ⟨⟨false,72454377⟩,⟨false,72702812⟩⟩,
        ⟨⟨true,7027829⟩,⟨true,6995173⟩⟩, ⟨⟨false,710580⟩,⟨false,714939⟩⟩,
        ⟨⟨true,73200⟩,⟨true,72533⟩⟩, ⟨⟨false,7514⟩,⟨false,7715⟩⟩, ⟨⟨true,872⟩,⟨true,726⟩⟩,
        ⟨⟨false,30⟩,⟨false,175⟩⟩, ⟨⟨true,86⟩,⟨false,59⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,2293387800851⟩,⟨false,2293921519806⟩⟩, [
        ⟨⟨false,2288009233467⟩,⟨false,2288545582782⟩⟩,
        ⟨⟨true,69596579244⟩,⟨true,69476525936⟩⟩, ⟨⟨false,10724168280⟩,⟨false,10740378798⟩⟩,
        ⟨⟨true,559677860⟩,⟨true,557560114⟩⟩, ⟨⟨false,88640540⟩,⟨false,88923520⟩⟩,
        ⟨⟨true,5386350⟩,⟨true,5348698⟩⟩, ⟨⟨false,866224⟩,⟨false,871301⟩⟩,
        ⟨⟨true,56667⟩,⟨true,55874⟩⟩, ⟨⟨false,9116⟩,⟨false,9367⟩⟩, ⟨⟨true,718⟩,⟨true,523⟩⟩,
        ⟨⟨false,27⟩,⟨false,221⟩⟩, ⟨⟨true,101⟩,⟨false,91⟩⟩], [
        ⟨⟨false,2293387800851⟩,⟨false,2293921519806⟩⟩,
        ⟨⟨true,69876768058⟩,⟨true,69756300266⟩⟩, ⟨⟨false,10768629557⟩,⟨false,10784917109⟩⟩,
        ⟨⟨true,562375128⟩,⟨true,560244460⟩⟩, ⟨⟨false,89075134⟩,⟨false,89360002⟩⟩,
        ⟨⟨true,5414687⟩,⟨true,5376778⟩⟩, ⟨⟨false,870836⟩,⟨false,875949⟩⟩,
        ⟨⟨true,56979⟩,⟨true,56181⟩⟩, ⟨⟨false,9168⟩,⟨false,9418⟩⟩, ⟨⟨true,722⟩,⟨true,526⟩⟩,
        ⟨⟨false,28⟩,⟨false,221⟩⟩, ⟨⟨true,102⟩,⟨false,91⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
        (hz : (⟨⟨true,979252543488⟩,⟨true,962072674304⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 0 bands d0 d1 θ :=
    enclose (p := 0) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,979252543488⟩,⟨true,962072674304⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P0Z3B1
