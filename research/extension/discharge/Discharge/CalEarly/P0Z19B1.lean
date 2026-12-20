import Discharge.CalEarly.P0Z19D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P0Z19B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P0Z19D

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

private def midA : Iv := ⟨⟨false,109521666048⟩,⟨false,115964116992⟩⟩
private def halfA : Iv := ⟨⟨false,3622488008829⟩,⟨false,3622489210950⟩⟩
private def midB : Iv := ⟨⟨false,7399660574202⟩,⟨false,7406183517374⟩⟩
private def halfB : Iv := ⟨⟨false,3667650899324⟩,⟨false,3667730189433⟩⟩
private def midDiff : Iv := ⟨⟨true,7290219400382⟩,⟨true,7290138908154⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3611711592102⟩,⟨true,3611666191114⟩⟩,
    ⟨⟨false,128620092266⟩,⟨false,128620093863⟩⟩, ⟨⟨false,6808350⟩,⟨false,7208852⟩⟩,
    ⟨⟨true,22856528⟩,⟨true,22856441⟩⟩, ⟨⟨true,8714⟩,⟨true,8226⟩⟩,
    ⟨⟨false,30108⟩,⟨false,30110⟩⟩, ⟨⟨false,9⟩,⟨false,11⟩⟩, ⟨⟨true,22⟩,⟨true,21⟩⟩,
    ⟨⟨true,1⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3611666192588⟩,⟨false,3611711667727⟩⟩,
    ⟨⟨false,128646682078⟩,⟨false,128646864347⟩⟩, ⟨⟨false,444102638⟩,⟨false,444470684⟩⟩,
    ⟨⟨true,20155328⟩,⟨true,20151260⟩⟩, ⟨⟨true,492208⟩,⟨true,491857⟩⟩,
    ⟨⟨false,23616⟩,⟨false,23631⟩⟩, ⟨⟨false,537⟩,⟨false,541⟩⟩, ⟨⟨true,15⟩,⟨true,13⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,489656267185⟩,⟨false,489951108325⟩⟩, [
        ⟨⟨false,487737065429⟩,⟨false,488032728424⟩⟩,
        ⟨⟨true,42462716815⟩,⟨true,42412806238⟩⟩, ⟨⟨false,3825809809⟩,⟨false,3832181737⟩⟩,
        ⟨⟨true,357585971⟩,⟨true,356670375⟩⟩, ⟨⟨false,34228416⟩,⟨false,34353926⟩⟩,
        ⟨⟨true,3383661⟩,⟨true,3366945⟩⟩, ⟨⟨false,338116⟩,⟨false,340326⟩⟩,
        ⟨⟨true,34845⟩,⟨true,34528⟩⟩, ⟨⟨false,3564⟩,⟨false,3634⟩⟩, ⟨⟨true,402⟩,⟨true,352⟩⟩,
        ⟨⟨false,19⟩,⟨false,68⟩⟩, ⟨⟨true,33⟩,⟨false,15⟩⟩], [
        ⟨⟨false,489656267185⟩,⟨false,489951108325⟩⟩,
        ⟨⟨true,42641668241⟩,⟨true,42591828087⟩⟩, ⟨⟨false,3842982625⟩,⟨false,3849385026⟩⟩,
        ⟨⟨true,359280464⟩,⟨true,358359866⟩⟩, ⟨⟨false,34398115⟩,⟨false,34524347⟩⟩,
        ⟨⟨true,3401103⟩,⟨true,3384286⟩⟩, ⟨⟨false,339914⟩,⟨false,342135⟩⟩,
        ⟨⟨true,35033⟩,⟨true,34719⟩⟩, ⟨⟨false,3582⟩,⟨false,3655⟩⟩, ⟨⟨true,405⟩,⟨true,355⟩⟩,
        ⟨⟨false,20⟩,⟨false,68⟩⟩, ⟨⟨true,33⟩,⟨false,15⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1031386161442⟩,⟨false,1031803443952⟩⟩, [
        ⟨⟨false,1029161188481⟩,⟨false,1029580418305⟩⟩,
        ⟨⟨true,58204628648⟩,⟨true,58126464476⟩⟩, ⟨⟨false,4434615112⟩,⟨false,4443588353⟩⟩,
        ⟨⟨true,384350168⟩,⟨true,383243651⟩⟩, ⟨⟨false,35465879⟩,⟨false,35604911⟩⟩,
        ⟨⟨true,3444635⟩,⟨true,3426942⟩⟩, ⟨⟨false,341092⟩,⟨false,343401⟩⟩,
        ⟨⟨true,35028⟩,⟨true,34660⟩⟩, ⟨⟨false,3554⟩,⟨false,3672⟩⟩, ⟨⟨true,434⟩,⟨true,336⟩⟩,
        ⟨⟨false,3⟩,⟨false,100⟩⟩, ⟨⟨true,65⟩,⟨false,31⟩⟩], [
        ⟨⟨false,1031386161442⟩,⟨false,1031803443952⟩⟩,
        ⟨⟨true,58396891366⟩,⟨true,58318858862⟩⟩, ⟨⟨false,4452408562⟩,⟨false,4461415988⟩⟩,
        ⟨⟨true,386075069⟩,⟨true,384963258⟩⟩, ⟨⟨false,35637079⟩,⟨false,35776857⟩⟩,
        ⟨⟨true,3462153⟩,⟨true,3444359⟩⟩, ⟨⟨false,342894⟩,⟨false,345216⟩⟩,
        ⟨⟨true,35216⟩,⟨true,34851⟩⟩, ⟨⟨false,3572⟩,⟨false,3693⟩⟩, ⟨⟨true,437⟩,⟨true,339⟩⟩,
        ⟨⟨false,4⟩,⟨false,100⟩⟩, ⟨⟨true,65⟩,⟨false,31⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,1569501025614⟩,⟨false,1570039471635⟩⟩, [
        ⟨⟨false,1566974144998⟩,⟨false,1567515647565⟩⟩,
        ⟨⟨true,42659006171⟩,⟨true,42552538148⟩⟩, ⟨⟨false,5035732798⟩,⟨false,5047270385⟩⟩,
        ⟨⟨true,358151885⟩,⟨true,356857362⟩⟩, ⟨⟨false,36684321⟩,⟨false,36836663⟩⟩,
        ⟨⟨true,3385625⟩,⟨true,3366978⟩⟩, ⟨⟨false,344016⟩,⟨false,346425⟩⟩,
        ⟨⟨true,34897⟩,⟨true,34481⟩⟩, ⟨⟨false,3544⟩,⟨false,3710⟩⟩, ⟨⟨true,450⟩,⟨true,304⟩⟩,
        ⟨⟨true,13⟩,⟨false,132⟩⟩, ⟨⟨true,81⟩,⟨false,63⟩⟩], [
        ⟨⟨false,1569501025614⟩,⟨false,1570039471635⟩⟩,
        ⟨⟨true,42838085010⟩,⟨true,42731809288⟩⟩, ⟨⟨false,5054137349⟩,⟨false,5065712760⟩⟩,
        ⟨⟨true,359847167⟩,⟨true,358547063⟩⟩, ⟨⟨false,36856994⟩,⟨false,37010110⟩⟩,
        ⟨⟨true,3403067⟩,⟨true,3384317⟩⟩, ⟨⟨false,345822⟩,⟨false,348243⟩⟩,
        ⟨⟨true,35085⟩,⟨true,34672⟩⟩, ⟨⟨false,3562⟩,⟨false,3731⟩⟩, ⟨⟨true,453⟩,⟨true,307⟩⟩,
        ⟨⟨true,12⟩,⟨false,132⟩⟩, ⟨⟨true,81⟩,⟨false,63⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2049419732746⟩,⟨false,2050246294014⟩⟩, [
        ⟨⟨false,2045016148062⟩,⟨false,2045846555892⟩⟩,
        ⟨⟨true,1139414951⟩,⟨true,983893544⟩⟩, ⟨⟨false,8776869077⟩,⟨false,8794610010⟩⟩,
        ⟨⟨true,9719289⟩,⟨true,7533992⟩⟩, ⟨⟨false,70092983⟩,⟨false,70367411⟩⟩,
        ⟨⟨true,101845⟩,⟨true,66943⟩⟩, ⟨⟨false,673556⟩,⟨false,678113⟩⟩,
        ⟨⟨true,1263⟩,⟨true,541⟩⟩, ⟨⟨false,7012⟩,⟨false,7245⟩⟩, ⟨⟨true,107⟩,⟨false,89⟩⟩,
        ⟨⟨false,5⟩,⟨false,199⟩⟩, ⟨⟨true,96⟩,⟨false,96⟩⟩], [
        ⟨⟨false,2049419732746⟩,⟨false,2050246294014⟩⟩,
        ⟨⟨true,1143609290⟩,⟨true,988346986⟩⟩, ⟨⟨false,8812036180⟩,⟨false,8829842318⟩⟩,
        ⟨⟨true,9766810⟩,⟨true,7571083⟩⟩, ⟨⟨false,70431048⟩,⟨false,70706956⟩⟩,
        ⟨⟨true,102398⟩,⟨true,67293⟩⟩, ⟨⟨false,677111⟩,⟨false,681696⟩⟩,
        ⟨⟨true,1267⟩,⟨true,551⟩⟩, ⟨⟨false,7047⟩,⟨false,7289⟩⟩, ⟨⟨true,108⟩,⟨false,88⟩⟩,
        ⟨⟨false,6⟩,⟨false,200⟩⟩, ⟨⟨true,96⟩,⟨false,96⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
    ⟨true, ⟨⟨false,949979863911⟩,⟨false,950577574253⟩⟩, [
        ⟨⟨false,946091137686⟩,⟨false,946691660905⟩⟩,
        ⟨⟨true,84276329785⟩,⟨true,84173885609⟩⟩, ⟨⟨false,7748717911⟩,⟨false,7764631521⟩⟩,
        ⟨⟨true,737472727⟩,⟨true,735198681⟩⟩, ⟨⟨false,71592807⟩,⟨false,71902272⟩⟩,
        ⟨⟨true,7166958⟩,⟨true,7126024⟩⟩, ⟨⟨false,722324⟩,⟨false,727672⟩⟩,
        ⟨⟨true,75035⟩,⟨true,74317⟩⟩, ⟨⟨false,7728⟩,⟨false,7849⟩⟩, ⟨⟨true,848⟩,⟨true,793⟩⟩,
        ⟨⟨false,64⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,11⟩⟩], [
        ⟨⟨false,949979863911⟩,⟨false,950577574253⟩⟩,
        ⟨⟨true,84645621522⟩,⟨true,84542718949⟩⟩, ⟨⟨false,7784638592⟩,⟨false,7800639903⟩⟩,
        ⟨⟨true,741062133⟩,⟨true,738774466⟩⟩, ⟨⟨false,71955307⟩,⟨false,72266718⟩⟩,
        ⟨⟨true,7204533⟩,⟨true,7163331⟩⟩, ⟨⟨false,726216⟩,⟨false,731593⟩⟩,
        ⟨⟨true,75448⟩,⟨true,74726⟩⟩, ⟨⟨false,7773⟩,⟨false,7893⟩⟩, ⟨⟨true,855⟩,⟨true,798⟩⟩,
        ⟨⟨false,64⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,11⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,1629800916596⟩,⟨false,1630555458981⟩⟩, [
        ⟨⟨false,1625480959651⟩,⟨false,1626238065532⟩⟩,
        ⟨⟨true,105677107310⟩,⟨true,105530006173⟩⟩, ⟨⟨false,8608855452⟩,⟨false,8628999076⟩⟩,
        ⟨⟨true,776252099⟩,⟨true,773665532⟩⟩, ⟨⟨false,73415041⟩,⟨false,73746691⟩⟩,
        ⟨⟨true,7258045⟩,⟨true,7215541⟩⟩, ⟨⟨false,726818⟩,⟨false,732308⟩⟩,
        ⟨⟨true,75298⟩,⟨true,74530⟩⟩, ⟨⟨false,7721⟩,⟨false,7890⟩⟩, ⟨⟨true,880⟩,⟨true,777⟩⟩,
        ⟨⟨false,48⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,27⟩⟩], [
        ⟨⟨false,1629800916596⟩,⟨false,1630555458981⟩⟩,
        ⟨⟨true,106065758760⟩,⟨true,105918125446⟩⟩, ⟨⟨false,8645689867⟩,⟨false,8665928180⟩⟩,
        ⟨⟨true,779886961⟩,⟨true,777286218⟩⟩, ⟨⟨false,73779802⟩,⟨false,74113442⟩⟩,
        ⟨⟨true,7295739⟩,⟨true,7252965⟩⟩, ⟨⟨false,730714⟩,⟨false,736235⟩⟩,
        ⟨⟨true,75711⟩,⟨true,74939⟩⟩, ⟨⟨false,7766⟩,⟨false,7934⟩⟩, ⟨⟨true,887⟩,⟨true,782⟩⟩,
        ⟨⟨false,48⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,27⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,2065417143121⟩,⟨false,2066273675389⟩⟩, [
        ⟨⟨false,2060882841836⟩,⟨false,2061742113504⟩⟩,
        ⟨⟨true,94153576455⟩,⟨true,93977341315⟩⟩, ⟨⟨false,9036313523⟩,⟨false,9058150124⟩⟩,
        ⟨⟨true,758103204⟩,⟨true,755394263⟩⟩, ⟨⟨false,74243884⟩,⟨false,74584156⟩⟩,
        ⟨⟨true,7218453⟩,⟨true,7175321⟩⟩, ⟨⟨false,728752⟩,⟨false,734319⟩⟩,
        ⟨⟨true,75220⟩,⟨true,74403⟩⟩, ⟨⟨false,7708⟩,⟨false,7925⟩⟩, ⟨⟨true,896⟩,⟨true,745⟩⟩,
        ⟨⟨false,32⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,59⟩⟩], [
        ⟨⟨false,2065417143121⟩,⟨false,2066273675389⟩⟩,
        ⟨⟨true,94533100193⟩,⟨true,94356368264⟩⟩, ⟨⟨false,9073563745⟩,⟨false,9095497065⟩⟩,
        ⟨⟨true,761718189⟩,⟨true,758994898⟩⟩, ⟨⟨false,74609623⟩,⟨false,74951899⟩⟩,
        ⟨⟨true,7256098⟩,⟨true,7212696⟩⟩, ⟨⟨false,732650⟩,⟨false,738251⟩⟩,
        ⟨⟨true,75633⟩,⟨true,74812⟩⟩, ⟨⟨false,7753⟩,⟨false,7969⟩⟩, ⟨⟨true,903⟩,⟨true,750⟩⟩,
        ⟨⟨false,32⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,59⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,2315354602984⟩,⟨false,2316381541249⟩⟩, [
        ⟨⟨false,2309886530296⟩,⟨false,2310916655972⟩⟩,
        ⟨⟨true,73036649484⟩,⟨true,72832701180⟩⟩, ⟨⟨false,10897735153⟩,⟨false,10922871869⟩⟩,
        ⟨⟨true,588031667⟩,⟨true,584931461⟩⟩, ⟨⟨false,90286166⟩,⟨false,90679430⟩⟩,
        ⟨⟨true,5662664⟩,⟨true,5612455⟩⟩, ⟨⟨false,883211⟩,⟨false,889735⟩⟩,
        ⟨⟨true,59594⟩,⟨true,58627⟩⟩, ⟨⟨false,9299⟩,⟨false,9570⟩⟩, ⟨⟨true,752⟩,⟨true,552⟩⟩,
        ⟨⟨false,28⟩,⟨false,224⟩⟩, ⟨⟨true,102⟩,⟨false,91⟩⟩], [
        ⟨⟨false,2315354602984⟩,⟨false,2316381541249⟩⟩,
        ⟨⟨true,73330844110⟩,⟨true,73126399672⟩⟩, ⟨⟨false,10943039465⟩,⟨false,10968272286⟩⟩,
        ⟨⟨true,590865678⟩,⟨true,587749812⟩⟩, ⟨⟨false,90729438⟩,⟨false,91124979⟩⟩,
        ⟨⟨true,5692456⟩,⟨true,5641943⟩⟩, ⟨⟨false,887917⟩,⟨false,894479⟩⟩,
        ⟨⟨true,59921⟩,⟨true,58950⟩⟩, ⟨⟨false,9354⟩,⟨false,9623⟩⟩, ⟨⟨true,758⟩,⟨true,556⟩⟩,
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
        (hz : (⟨⟨false,584115552256⟩,⟨false,618475290624⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 0 bands d0 d1 θ :=
    enclose (p := 0) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,584115552256⟩,⟨false,618475290624⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P0Z19B1
