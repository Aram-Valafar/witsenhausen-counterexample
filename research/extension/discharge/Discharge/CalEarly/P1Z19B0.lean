import Discharge.CalEarly.P1Z19D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z19B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P1Z19D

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

private def midA : Iv := ⟨⟨false,7164925571374⟩,⟨false,7168187129533⟩⟩
private def halfA : Iv := ⟨⟨false,3664842301544⟩,⟨false,3664881990239⟩⟩
private def midB : Iv := ⟨⟨false,14624937308313⟩,⟨false,14628316622352⟩⟩
private def halfB : Iv := ⟨⟨false,3795169435389⟩,⟨false,3795247502583⟩⟩
private def midDiff : Iv := ⟨⟨true,7460129492820⟩,⟨true,7460011736936⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3705361634588⟩,⟨true,3705299329722⟩⟩,
    ⟨⟨false,128640504481⟩,⟨false,128640595982⟩⟩, ⟨⟨false,430883392⟩,⟨false,431067449⟩⟩,
    ⟨⟨true,20300514⟩,⟨true,20298478⟩⟩, ⟨⟨true,479733⟩,⟨true,479555⟩⟩,
    ⟨⟨false,23949⟩,⟨false,23958⟩⟩, ⟨⟨false,525⟩,⟨false,529⟩⟩, ⟨⟨true,16⟩,⟨true,14⟩⟩,
    ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3705296679916⟩,⟨false,3705364339715⟩⟩,
    ⟨⟨false,129391352131⟩,⟨false,129392054405⟩⟩, ⟨⟨false,815553798⟩,⟨false,815713196⟩⟩,
    ⟨⟨true,15749244⟩,⟨true,15747572⟩⟩, ⟨⟨true,771600⟩,⟨true,771493⟩⟩,
    ⟨⟨false,15042⟩,⟨false,15049⟩⟩, ⟨⟨false,811⟩,⟨false,814⟩⟩, ⟨⟨true,10⟩,⟨true,8⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,929317941514⟩,⟨false,929617108384⟩⟩, [
        ⟨⟨false,925519469023⟩,⟨false,925823854801⟩⟩,
        ⟨⟨true,82352332112⟩,⟨true,82265082126⟩⟩, ⟨⟨false,7566482361⟩,⟨false,7581928752⟩⟩,
        ⟨⟨true,719673532⟩,⟨true,717365436⟩⟩, ⟨⟨false,69810600⟩,⟨false,70130220⟩⟩,
        ⟨⟨true,6987306⟩,⟨true,6944741⟩⟩, ⟨⟨false,703615⟩,⟨false,709178⟩⟩,
        ⟨⟨true,73102⟩,⟨true,72366⟩⟩, ⟨⟨false,7523⟩,⟨false,7648⟩⟩, ⟨⟨true,825⟩,⟨true,772⟩⟩,
        ⟨⟨false,62⟩,⟨false,111⟩⟩, ⟨⟨true,38⟩,⟨false,11⟩⟩], [
        ⟨⟨false,929317941514⟩,⟨false,929617108384⟩⟩,
        ⟨⟨true,82712594776⟩,⟨true,82625083070⟩⟩, ⟨⟨false,7601519659⟩,⟨false,7617038717⟩⟩,
        ⟨⟨true,723171891⟩,⟨true,720851309⟩⟩, ⟨⟨false,70163818⟩,⟨false,70485302⟩⟩,
        ⟨⟨true,7023900⟩,⟨true,6981080⟩⟩, ⟨⟨false,707399⟩,⟨false,712999⟩⟩,
        ⟨⟨true,73506⟩,⟨true,72760⟩⟩, ⟨⟨false,7565⟩,⟨false,7691⟩⟩, ⟨⟨true,829⟩,⟨true,778⟩⟩,
        ⟨⟨false,63⟩,⟨false,111⟩⟩, ⟨⟨true,38⟩,⟨false,11⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1603911569389⟩,⟨false,1604290917890⟩⟩, [
        ⟨⟨false,1599686655608⟩,⟨false,1600071708975⟩⟩,
        ⟨⟨true,103530948224⟩,⟨true,103392579529⟩⟩, ⟨⟨false,8416091632⟩,⟨false,8436208547⟩⟩,
        ⟨⟨true,757967985⟩,⟨true,755320079⟩⟩, ⟨⟨false,71607018⟩,⟨false,71950450⟩⟩,
        ⟨⟨true,7077158⟩,⟨true,7032923⟩⟩, ⟨⟨false,708036⟩,⟨false,713753⟩⟩,
        ⟨⟨true,73362⟩,⟨true,72576⟩⟩, ⟨⟨false,7516⟩,⟨false,7689⟩⟩, ⟨⟨true,857⟩,⟨true,756⟩⟩,
        ⟨⟨false,46⟩,⟨false,143⟩⟩, ⟨⟨true,70⟩,⟨false,27⟩⟩], [
        ⟨⟨false,1603911569389⟩,⟨false,1604290917890⟩⟩,
        ⟨⟨true,103910315385⟩,⟨true,103771622716⟩⟩, ⟨⟨false,8452030321⟩,⟨false,8472226564⟩⟩,
        ⟨⟨true,761511154⟩,⟨true,758850215⟩⟩, ⟨⟨false,71962466⟩,⟨false,72307802⟩⟩,
        ⟨⟨true,7113867⟩,⟨true,7069377⟩⟩, ⟨⟨false,711828⟩,⟨false,717579⟩⟩,
        ⟨⟨true,73766⟩,⟨true,72971⟩⟩, ⟨⟨false,7558⟩,⟨false,7732⟩⟩, ⟨⟨true,861⟩,⟨true,762⟩⟩,
        ⟨⟨false,47⟩,⟨false,143⟩⟩, ⟨⟨true,70⟩,⟨false,27⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2042505054433⟩,⟨false,2042944103867⟩⟩, [
        ⟨⟨false,2038063192883⟩,⟨false,2038508328818⟩⟩,
        ⟨⟨true,91893336296⟩,⟨true,91720702933⟩⟩, ⟨⟨false,8848392317⟩,⟨false,8870513549⟩⟩,
        ⟨⟨true,739597334⟩,⟨true,736808539⟩⟩, ⟨⟨false,72446491⟩,⟨false,72799656⟩⟩,
        ⟨⟨true,7037041⟩,⟨true,6992112⟩⟩, ⟨⟨false,709997⟩,⟨false,715795⟩⟩,
        ⟨⟨true,73282⟩,⟨true,72448⟩⟩, ⟨⟨false,7503⟩,⟨false,7724⟩⟩, ⟨⟨true,873⟩,⟨true,724⟩⟩,
        ⟨⟨false,30⟩,⟨false,175⟩⟩, ⟨⟨true,86⟩,⟨false,59⟩⟩], [
        ⟨⟨false,2042505054433⟩,⟨false,2042944103867⟩⟩,
        ⟨⟨true,92263457502⟩,⟨true,92090540902⟩⟩, ⟨⟨false,8884752424⟩,⟨false,8906954987⟩⟩,
        ⟨⟨true,743120348⟩,⟨true,740318340⟩⟩, ⟨⟨false,72802933⟩,⟨false,73158013⟩⟩,
        ⟨⟨true,7073699⟩,⟨true,7028516⟩⟩, ⟨⟨false,713790⟩,⟨false,719624⟩⟩,
        ⟨⟨true,73686⟩,⟨true,72843⟩⟩, ⟨⟨false,7545⟩,⟨false,7767⟩⟩, ⟨⟨true,877⟩,⟨true,730⟩⟩,
        ⟨⟨false,31⟩,⟨false,175⟩⟩, ⟨⟨true,86⟩,⟨false,59⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2297905059844⟩,⟨false,2298440899297⟩⟩, [
        ⟨⟨false,2292507242567⟩,⟨false,2293050251973⟩⟩,
        ⟨⟨true,70298039620⟩,⟨true,70099883446⟩⟩, ⟨⟨false,10753392613⟩,⟨false,10778923020⟩⟩,
        ⟨⟨true,565430733⟩,⟨true,562211294⟩⟩, ⟨⟨false,88884211⟩,⟨false,89296855⟩⟩,
        ⟨⟨true,5442171⟩,⟨true,5389271⟩⟩, ⟨⟨false,868396⟩,⟨false,875265⟩⟩,
        ⟨⟨true,57252⟩,⟨true,56254⟩⟩, ⟨⟨false,9134⟩,⟨false,9413⟩⟩, ⟨⟨true,726⟩,⟨true,527⟩⟩,
        ⟨⟨false,27⟩,⟨false,220⟩⟩, ⟨⟨true,102⟩,⟨false,91⟩⟩], [
        ⟨⟨false,2297905059844⟩,⟨false,2298440899297⟩⟩,
        ⟨⟨true,70580747331⟩,⟨true,70382352708⟩⟩, ⟨⟨false,10798008113⟩,⟨false,10823616312⟩⟩,
        ⟨⟨true,568152909⟩,⟨true,564919046⟩⟩, ⟨⟨false,89320188⟩,⟨false,89735031⟩⟩,
        ⟨⟨true,5470768⟩,⟨true,5417579⟩⟩, ⟨⟨false,873018⟩,⟨false,879927⟩⟩,
        ⟨⟨true,57571⟩,⟨true,56561⟩⟩, ⟨⟨false,9186⟩,⟨false,9466⟩⟩, ⟨⟨true,728⟩,⟨true,531⟩⟩,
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
    ⟨true, ⟨⟨false,1939715654348⟩,⟨false,1940690999811⟩⟩, [
        ⟨⟨false,1931324468036⟩,⟨false,1932299976585⟩⟩,
        ⟨⟨true,177170318477⟩,⟨true,176904736255⟩⟩,
        ⟨⟨false,16719112303⟩,⟨false,16764279263⟩⟩, ⟨⟨true,1630225321⟩,⟨true,1623584167⟩⟩,
        ⟨⟨false,161333024⟩,⟨false,162246913⟩⟩, ⟨⟨true,16463394⟩,⟨true,16341960⟩⟩,
        ⟨⟨false,1681819⟩,⟨false,1697651⟩⟩, ⟨⟨true,177420⟩,⟨true,175358⟩⟩,
        ⟨⟨false,18468⟩,⟨false,18763⟩⟩, ⟨⟨true,2019⟩,⟨true,1945⟩⟩,
        ⟨⟨false,188⟩,⟨false,240⟩⟩, ⟨⟨true,51⟩,⟨true,2⟩⟩], [
        ⟨⟨false,1939715654348⟩,⟨false,1940690999811⟩⟩,
        ⟨⟨true,177986381729⟩,⟨true,177719684677⟩⟩,
        ⟨⟨false,16800100780⟩,⟨false,16845503794⟩⟩, ⟨⟨true,1638467720⟩,⟨true,1631788599⟩⟩,
        ⟨⟨false,162177469⟩,⟨false,163096861⟩⟩, ⟨⟨true,16552211⟩,⟨true,16430027⟩⟩,
        ⟨⟨false,1691103⟩,⟨false,1707036⟩⟩, ⟨⟨true,178415⟩,⟨true,176345⟩⟩,
        ⟨⟨false,18574⟩,⟨false,18871⟩⟩, ⟨⟨true,2032⟩,⟨true,1956⟩⟩,
        ⟨⟨false,188⟩,⟨false,241⟩⟩, ⟨⟨true,52⟩,⟨true,2⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,2818869517240⟩,⟨false,2820140929395⟩⟩, [
        ⟨⟨false,2809845383704⟩,⟨false,2811116787409⟩⟩,
        ⟨⟨true,207241410936⟩,⟨true,206881242807⟩⟩,
        ⟨⟨false,17980330304⟩,⟨false,18033774223⟩⟩, ⟨⟨true,1688941896⟩,⟨true,1681692278⟩⟩,
        ⟨⟨false,164149592⟩,⟨false,165106447⟩⟩, ⟨⟨true,16607421⟩,⟨true,16482991⟩⟩,
        ⟨⟨false,1689026⟩,⟨false,1705099⟩⟩, ⟨⟨true,177834⟩,⟨true,175716⟩⟩,
        ⟨⟨false,18469⟩,⟨false,18812⟩⟩, ⟨⟨true,2051⟩,⟨true,1929⟩⟩,
        ⟨⟨false,172⟩,⟨false,272⟩⟩, ⟨⟨true,83⟩,⟨false,14⟩⟩], [
        ⟨⟨false,2818869517240⟩,⟨false,2820140929395⟩⟩,
        ⟨⟨true,208086759656⟩,⟨true,207725353624⟩⟩,
        ⟨⟨false,18062732539⟩,⟨false,18116424871⟩⟩, ⟨⟨true,1697256107⟩,⟨true,1689967524⟩⟩,
        ⟨⟨false,164997669⟩,⟨false,165960100⟩⟩, ⟨⟨true,16696432⟩,⟨true,16571247⟩⟩,
        ⟨⟨false,1698321⟩,⟨false,1714493⟩⟩, ⟨⟨true,178829⟩,⟨true,176703⟩⟩,
        ⟨⟨false,18575⟩,⟨false,18920⟩⟩, ⟨⟨true,2064⟩,⟨true,1940⟩⟩,
        ⟨⟨false,172⟩,⟨false,273⟩⟩, ⟨⟨true,84⟩,⟨false,14⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,3172944492306⟩,⟨false,3174348838133⟩⟩, [
        ⟨⟨false,3163768675585⟩,⟨false,3165173445033⟩⟩,
        ⟨⟨true,198741349898⟩,⟨true,198346587918⟩⟩,
        ⟨⟨false,18282327868⟩,⟨false,18337362797⟩⟩, ⟨⟨true,1676439010⟩,⟨true,1669091753⟩⟩,
        ⟨⟨false,164711392⟩,⟨false,165674844⟩⟩, ⟨⟨true,16580882⟩,⟨true,16455978⟩⟩,
        ⟨⟨false,1690307⟩,⟨false,1706448⟩⟩, ⟨⟨true,177788⟩,⟨true,175622⟩⟩,
        ⟨⟨false,18454⟩,⟨false,18845⟩⟩, ⟨⟨true,2067⟩,⟨true,1897⟩⟩,
        ⟨⟨false,156⟩,⟨false,304⟩⟩, ⟨⟨true,99⟩,⟨false,46⟩⟩], [
        ⟨⟨false,3172944492306⟩,⟨false,3174348838133⟩⟩,
        ⟨⟨true,199580406677⟩,⟨true,199184432310⟩⟩,
        ⟨⟨false,18365013051⟩,⟨false,18420295919⟩⟩, ⟨⟨true,1684739874⟩,⟨true,1677353551⟩⟩,
        ⟨⟨false,165560121⟩,⟨false,166529156⟩⟩, ⟨⟨true,16669861⟩,⟨true,16544201⟩⟩,
        ⟨⟨false,1699604⟩,⟨false,1715844⟩⟩, ⟨⟨true,178783⟩,⟨true,176609⟩⟩,
        ⟨⟨false,18560⟩,⟨false,18953⟩⟩, ⟨⟨true,2080⟩,⟨true,1908⟩⟩,
        ⟨⟨false,156⟩,⟨false,305⟩⟩, ⟨⟨true,100⟩,⟨false,46⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,3299653656709⟩,⟨false,3301145686617⟩⟩, [
        ⟨⟨false,3290023786965⟩,⟨false,3291516899654⟩⟩,
        ⟨⟨true,188264229031⟩,⟨true,187855864912⟩⟩,
        ⟨⟨false,19186884793⟩,⟨false,19243918732⟩⟩, ⟨⟨true,1595298893⟩,⟨true,1587719493⟩⟩,
        ⟨⟨false,172248310⟩,⟨false,173239600⟩⟩, ⟨⟨true,15858936⟩,⟨true,15730411⟩⟩,
        ⟨⟨false,1761306⟩,⟨false,1777946⟩⟩, ⟨⟨true,170660⟩,⟨true,168401⟩⟩,
        ⟨⟨false,19164⟩,⟨false,19607⟩⟩, ⟨⟨true,2013⟩,⟨true,1795⟩⟩,
        ⟨⟨false,144⟩,⟨false,340⟩⟩, ⟨⟨true,115⟩,⟨false,78⟩⟩], [
        ⟨⟨false,3299653656709⟩,⟨false,3301145686617⟩⟩,
        ⟨⟨true,189062560893⟩,⟨true,188652996857⟩⟩,
        ⟨⟨false,19273354234⟩,⟨false,19330636267⟩⟩, ⟨⟨true,1603237062⟩,⟨true,1595618436⟩⟩,
        ⟨⟨false,173132717⟩,⟨false,174129666⟩⟩, ⟨⟨true,15944327⟩,⟨true,15815031⟩⟩,
        ⟨⟨false,1770972⟩,⟨false,1787710⟩⟩, ⟨⟨true,171620⟩,⟨true,169351⟩⟩,
        ⟨⟨false,19274⟩,⟨false,19719⟩⟩, ⟨⟨true,2026⟩,⟨true,1806⟩⟩,
        ⟨⟨false,144⟩,⟨false,341⟩⟩, ⟨⟨true,116⟩,⟨false,78⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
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
        (hz : (⟨⟨true,652835028992⟩,⟨true,635655159808⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 1 bands d0 d1 θ :=
    enclose (p := 1) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,652835028992⟩,⟨true,635655159808⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z19B0
