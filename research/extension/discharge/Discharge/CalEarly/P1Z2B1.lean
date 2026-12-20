import Discharge.CalEarly.P1Z2D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z2B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P1Z2D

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

private def midA : Iv := ⟨⟨false,7088350195480⟩,⟨false,7089981385844⟩⟩
private def halfA : Iv := ⟨⟨false,3663945528707⟩,⟨false,3663965580407⟩⟩
private def midB : Iv := ⟨⟨false,14545664006234⟩,⟨false,14547354475248⟩⟩
private def halfB : Iv := ⟨⟨false,3793368282042⟩,⟨false,3793407509002⟩⟩
private def midDiff : Iv := ⟨⟨true,7457373089406⟩,⟨true,7457313810751⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3703871650799⟩,⟨true,3703840718711⟩⟩,
    ⟨⟨false,128638648416⟩,⟨false,128638695923⟩⟩, ⟨⟨false,426554757⟩,⟨false,426646937⟩⟩,
    ⟨⟨true,20347453⟩,⟨true,20346426⟩⟩, ⟨⟨true,475576⟩,⟨true,475484⟩⟩,
    ⟨⟨false,24055⟩,⟨false,24062⟩⟩, ⟨⟨false,520⟩,⟨false,524⟩⟩, ⟨⟨true,16⟩,⟨true,14⟩⟩,
    ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3703838508896⟩,⟨false,3703873874453⟩⟩,
    ⟨⟨false,129375614564⟩,⟨false,129375970155⟩⟩, ⟨⟨false,811806170⟩,⟨false,811885956⟩⟩,
    ⟨⟨true,15788531⟩,⟨true,15787684⟩⟩, ⟨⟨true,769122⟩,⟨true,769064⟩⟩,
    ⟨⟨false,15109⟩,⟨false,15116⟩⟩, ⟨⟨false,808⟩,⟨false,812⟩⟩, ⟨⟨true,10⟩,⟨true,8⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,922687390047⟩,⟨false,922842892798⟩⟩, [
        ⟨⟨false,918915551070⟩,⟨false,919074500232⟩⟩,
        ⟨⟨true,81756292783⟩,⟨true,81709427222⟩⟩, ⟨⟨false,7518136147⟩,⟨false,7527505490⟩⟩,
        ⟨⟨true,714561335⟩,⟨true,713042009⟩⟩, ⟨⟨false,69415674⟩,⟨false,69638649⟩⟩,
        ⟨⟨true,6939130⟩,⟨true,6908107⟩⟩, ⟨⟨false,700178⟩,⟨false,704388⟩⟩,
        ⟨⟨true,72621⟩,⟨true,72040⟩⟩, ⟨⟨false,7493⟩,⟨false,7598⟩⟩, ⟨⟨true,819⟩,⟨true,770⟩⟩,
        ⟨⟨false,62⟩,⟨false,111⟩⟩, ⟨⟨true,37⟩,⟨false,11⟩⟩], [
        ⟨⟨false,922687390047⟩,⟨false,922842892798⟩⟩,
        ⟨⟨true,82114212978⟩,⟨true,82067042520⟩⟩, ⟨⟨false,7552954724⟩,⟨false,7562389943⟩⟩,
        ⟨⟨true,718037589⟩,⟨true,716507490⟩⟩, ⟨⟨false,69766968⟩,⟨false,69991526⟩⟩,
        ⟨⟨true,6975501⟩,⟨true,6944266⟩⟩, ⟨⟨false,703949⟩,⟨false,708184⟩⟩,
        ⟨⟨true,73019⟩,⟨true,72439⟩⟩, ⟨⟨false,7533⟩,⟨false,7639⟩⟩, ⟨⟨true,824⟩,⟨true,774⟩⟩,
        ⟨⟨false,63⟩,⟨false,111⟩⟩, ⟨⟨true,37⟩,⟨false,11⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1595589242558⟩,⟨false,1595787905431⟩⟩, [
        ⟨⟨false,1591391918465⟩,⟨false,1591594050688⟩⟩,
        ⟨⟨true,102881434828⟩,⟨true,102804456056⟩⟩, ⟨⟨false,8366943466⟩,⟨false,8379688919⟩⟩,
        ⟨⟨true,752769880⟩,⟨true,750988195⟩⟩, ⟨⟨false,71213116⟩,⟨false,71455310⟩⟩,
        ⟨⟨true,7028832⟩,⟨true,6996415⟩⟩, ⟨⟨false,704610⟩,⟨false,708956⟩⟩,
        ⟨⟨true,72881⟩,⟨true,72251⟩⟩, ⟨⟨false,7486⟩,⟨false,7639⟩⟩, ⟨⟨true,851⟩,⟨true,754⟩⟩,
        ⟨⟨false,46⟩,⟨false,143⟩⟩, ⟨⟨true,69⟩,⟨false,27⟩⟩], [
        ⟨⟨false,1595589242558⟩,⟨false,1595787905431⟩⟩,
        ⟨⟨true,103258440993⟩,⟨true,103181084993⟩⟩, ⟨⟨false,8402662864⟩,⟨false,8415480729⟩⟩,
        ⟨⟨true,756290923⟩,⟨true,754497949⟩⟩, ⟨⟨false,71566641⟩,⟨false,71810457⟩⟩,
        ⟨⟨true,7065321⟩,⟨true,7032686⟩⟩, ⟨⟨false,708388⟩,⟨false,712758⟩⟩,
        ⟨⟨true,73279⟩,⟨true,72650⟩⟩, ⟨⟨false,7526⟩,⟨false,7680⟩⟩, ⟨⟨true,856⟩,⟨true,758⟩⟩,
        ⟨⟨false,47⟩,⟨false,143⟩⟩, ⟨⟨true,69⟩,⟨false,27⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2035165685052⟩,⟨false,2035402990089⟩⟩, [
        ⟨⟨false,2030751273065⟩,⟨false,2030992109333⟩⟩,
        ⟨⟨true,91218433390⟩,⟨true,91120526108⟩⟩, ⟨⟨false,8800191239⟩,⟨false,8814246534⟩⟩,
        ⟨⟨true,734362264⟩,⟨true,732478125⟩⟩, ⟨⟨false,72054048⟩,⟨false,72303801⟩⟩,
        ⟨⟨true,6988657⟩,⟨true,6955671⟩⟩, ⟨⟨false,706572⟩,⟨false,710994⟩⟩,
        ⟨⟨true,72801⟩,⟨true,72123⟩⟩, ⟨⟨false,7473⟩,⟨false,7674⟩⟩, ⟨⟨true,867⟩,⟨true,722⟩⟩,
        ⟨⟨false,30⟩,⟨false,175⟩⟩, ⟨⟨true,85⟩,⟨false,59⟩⟩], [
        ⟨⟨false,2035165685052⟩,⟨false,2035402990089⟩⟩,
        ⟨⟨true,91586187378⟩,⟨true,91487938273⟩⟩, ⟨⟨false,8836332251⟩,⟨false,8850461937⟩⟩,
        ⟨⟨true,737863148⟩,⟨true,735967557⟩⟩, ⟨⟨false,72408566⟩,⟨false,72659957⟩⟩,
        ⟨⟨true,7025095⟩,⟨true,6991892⟩⟩, ⟨⟨false,710353⟩,⟨false,714799⟩⟩,
        ⟨⟨true,73199⟩,⟨true,72522⟩⟩, ⟨⟨false,7513⟩,⟨false,7715⟩⟩, ⟨⟨true,872⟩,⟨true,726⟩⟩,
        ⟨⟨false,31⟩,⟨false,175⟩⟩, ⟨⟨true,85⟩,⟨false,59⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2292384625067⟩,⟨false,2292680806081⟩⟩, [
        ⟨⟨false,2287008202708⟩,⟨false,2287308534392⟩⟩,
        ⟨⟨true,69470832074⟩,⟨true,69357966495⟩⟩, ⟨⟨false,10718508301⟩,⟨false,10734434674⟩⟩,
        ⟨⟨true,558990507⟩,⟨true,556866778⟩⟩, ⟨⟨false,88604108⟩,⟨false,88890844⟩⟩,
        ⟨⟨true,5383051⟩,⟨true,5344701⟩⟩, ⟨⟨false,866017⟩,⟨false,871209⟩⟩,
        ⟨⟨true,56668⟩,⟨true,55860⟩⟩, ⟨⟨false,9117⟩,⟨false,9369⟩⟩, ⟨⟨true,718⟩,⟨true,525⟩⟩,
        ⟨⟨false,27⟩,⟨false,221⟩⟩, ⟨⟨true,101⟩,⟨false,91⟩⟩], [
        ⟨⟨false,2292384625067⟩,⟨false,2292680806081⟩⟩,
        ⟨⟨true,69750622677⟩,⟨true,69637447774⟩⟩, ⟨⟨false,10762956106⟩,⟨false,10778951855⟩⟩,
        ⟨⟨true,561685691⟩,⟨true,559549564⟩⟩, ⟨⟨false,89038636⟩,⟨false,89327239⟩⟩,
        ⟨⟨true,5411385⟩,⟨true,5372782⟩⟩, ⟨⟨false,870634⟩,⟨false,875854⟩⟩,
        ⟨⟨true,56978⟩,⟨true,56170⟩⟩, ⟨⟨false,9167⟩,⟨false,9419⟩⟩, ⟨⟨true,722⟩,⟨true,527⟩⟩,
        ⟨⟨false,29⟩,⟨false,221⟩⟩, ⟨⟨true,101⟩,⟨false,91⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
    ⟨true, ⟨⟨false,1923687070692⟩,⟨false,1924302245790⟩⟩, [
        ⟨⟨false,1915381259003⟩,⟨false,1915993034972⟩⟩,
        ⟨⟨true,175497837080⟩,⟨true,175325362262⟩⟩,
        ⟨⟨false,16559465086⟩,⟨false,16590465514⟩⟩, ⟨⟨true,1611916098⟩,⟨true,1607152507⟩⟩,
        ⟨⟨false,159615010⟩,⟨false,160293627⟩⟩, ⟨⟨true,16252634⟩,⟨true,16159905⟩⟩,
        ⟨⟨false,1662310⟩,⟨false,1674682⟩⟩, ⟨⟨true,174894⟩,⟨true,173247⟩⟩,
        ⟨⟨false,18237⟩,⟨false,18485⟩⟩, ⟨⟨true,1988⟩,⟨true,1919⟩⟩,
        ⟨⟨false,185⟩,⟨false,235⟩⟩, ⟨⟨true,51⟩,⟨true,2⟩⟩], [
        ⟨⟨false,1923687070692⟩,⟨false,1924302245790⟩⟩,
        ⟨⟨true,176305225795⟩,⟨true,176131566401⟩⟩,
        ⟨⟨false,16639542856⟩,⟨false,16670759906⟩⟩, ⟨⟨true,1620057726⟩,⟨true,1615260739⟩⟩,
        ⟨⟨false,160449174⟩,⟨false,161132558⟩⟩, ⟨⟨true,16340237⟩,⟨true,16246857⟩⟩,
        ⟨⟨false,1671471⟩,⟨false,1683933⟩⟩, ⟨⟨true,175880⟩,⟨true,174220⟩⟩,
        ⟨⟨false,18343⟩,⟨false,18589⟩⟩, ⟨⟨true,1997⟩,⟨true,1929⟩⟩,
        ⟨⟨false,186⟩,⟨false,237⟩⟩, ⟨⟨true,51⟩,⟨true,2⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,2800155683231⟩,⟨false,2801005511163⟩⟩, [
        ⟨⟨false,2791221482653⟩,⟨false,2792066919950⟩⟩,
        ⟨⟨true,205396602662⟩,⟨true,205158482208⟩⟩,
        ⟨⟨false,17813361336⟩,⟨false,17850700748⟩⟩, ⟨⟨true,1670123778⟩,⟨true,1664873760⟩⟩,
        ⟨⟨false,162410656⟩,⟨false,163124705⟩⟩, ⟨⟨true,16395048⟩,⟨true,16299787⟩⟩,
        ⟨⟨false,1669455⟩,⟨false,1682038⟩⟩, ⟨⟨true,175303⟩,⟨true,173601⟩⟩,
        ⟨⟨false,18238⟩,⟨false,18534⟩⟩, ⟨⟨true,2020⟩,⟨true,1903⟩⟩,
        ⟨⟨false,169⟩,⟨false,267⟩⟩, ⟨⟨true,83⟩,⟨false,14⟩⟩], [
        ⟨⟨false,2800155683231⟩,⟨false,2801005511163⟩⟩,
        ⟨⟨true,206233060137⟩,⟨true,205993617319⟩⟩,
        ⟨⟨false,17894840641⟩,⟨false,17932408776⟩⟩, ⟨⟨true,1678336493⟩,⟨true,1673052145⟩⟩,
        ⟨⟨false,163248412⟩,⟨false,163967294⟩⟩, ⟨⟨true,16482845⟩,⟨true,16386926⟩⟩,
        ⟨⟨false,1678624⟩,⟨false,1691298⟩⟩, ⟨⟨true,176289⟩,⟨true,174574⟩⟩,
        ⟨⟨false,18344⟩,⟨false,18638⟩⟩, ⟨⟨true,2029⟩,⟨true,1913⟩⟩,
        ⟨⟨false,170⟩,⟨false,269⟩⟩, ⟨⟨true,83⟩,⟨false,14⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,3155060501078⟩,⟨false,3156024954969⟩⟩, [
        ⟨⟨false,3145973791674⟩,⟨false,3146934048223⟩⟩,
        ⟨⟨true,196847107218⟩,⟨true,196585461629⟩⟩,
        ⟨⟨false,18117510921⟩,⟨false,18155915039⟩⟩, ⟨⟨true,1657517140⟩,⟨true,1652197103⟩⟩,
        ⟨⟨false,162977728⟩,⟨false,163696861⟩⟩, ⟨⟨true,16368232⟩,⟨true,16272582⟩⟩,
        ⟨⟨false,1670752⟩,⟨false,1683397⟩⟩, ⟨⟨true,175257⟩,⟨true,173506⟩⟩,
        ⟨⟨false,18223⟩,⟨false,18567⟩⟩, ⟨⟨true,2036⟩,⟨true,1871⟩⟩,
        ⟨⟨false,153⟩,⟨false,299⟩⟩, ⟨⟨true,99⟩,⟨false,46⟩⟩], [
        ⟨⟨false,3155060501078⟩,⟨false,3156024954969⟩⟩,
        ⟨⟨true,197677229629⟩,⟨true,197414283413⟩⟩,
        ⟨⟨false,18199275450⟩,⟨false,18237907788⟩⟩, ⟨⟨true,1665716385⟩,⟨true,1660361931⟩⟩,
        ⟨⟨false,163816143⟩,⟨false,164540120⟩⟩, ⟨⟨true,16455997⟩,⟨true,16359687⟩⟩,
        ⟨⟨false,1679922⟩,⟨false,1692659⟩⟩, ⟨⟨true,176242⟩,⟨true,174479⟩⟩,
        ⟨⟨false,18329⟩,⟨false,18671⟩⟩, ⟨⟨true,2045⟩,⟨true,1881⟩⟩,
        ⟨⟨false,154⟩,⟨false,301⟩⟩, ⟨⟨true,99⟩,⟨false,46⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,3282777259702⟩,⟨false,3283808409819⟩⟩, [
        ⟨⟨false,3273232420924⟩,⟨false,3274259806055⟩⟩,
        ⟨⟨true,186277383218⟩,⟨true,186007642527⟩⟩,
        ⟨⟨false,19030816295⟩,⟨false,19070441935⟩⟩, ⟨⟨true,1575530267⟩,⟨true,1570072982⟩⟩,
        ⟨⟨false,170598529⟩,⟨false,171334539⟩⟩, ⟨⟨true,15637799⟩,⟨true,15539764⟩⟩,
        ⟨⟨false,1742629⟩,⟨false,1755628⟩⟩, ⟨⟨true,168038⟩,⟨true,166211⟩⟩,
        ⟨⟨false,18943⟩,⟨false,19336⟩⟩, ⟨⟨true,1982⟩,⟨true,1769⟩⟩,
        ⟨⟨false,141⟩,⟨false,335⟩⟩, ⟨⟨true,115⟩,⟨false,78⟩⟩], [
        ⟨⟨false,3282777259702⟩,⟨false,3283808409819⟩⟩,
        ⟨⟨true,187066382925⟩,⟨true,186795348325⟩⟩,
        ⟨⟨false,19116404764⟩,⟨false,19156258026⟩⟩, ⟨⟨true,1583362778⟩,⟨true,1577871104⟩⟩,
        ⟨⟨false,171473039⟩,⟨false,172213943⟩⟩, ⟨⟨true,15721930⟩,⟨true,15623225⟩⟩,
        ⟨⟨false,1752171⟩,⟨false,1765268⟩⟩, ⟨⟨true,168984⟩,⟨true,167142⟩⟩,
        ⟨⟨false,19052⟩,⟨false,19445⟩⟩, ⟨⟨true,1991⟩,⟨true,1779⟩⟩,
        ⟨⟨false,142⟩,⟨false,337⟩⟩, ⟨⟨true,115⟩,⟨false,78⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
        (hz : (⟨⟨true,1056561954816⟩,⟨true,1047972020224⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 1 bands d0 d1 θ :=
    enclose (p := 1) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,1056561954816⟩,⟨true,1047972020224⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z2B1
