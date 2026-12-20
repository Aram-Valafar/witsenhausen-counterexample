import Discharge.CalEarly.P0Z4D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P0Z4B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P0Z4D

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

private def midA : Iv := ⟨⟨true,180388626432⟩,⟨true,173946175488⟩⟩
private def halfA : Iv := ⟨⟨false,3622503121142⟩,⟨false,3622505010189⟩⟩
private def midB : Iv := ⟨⟨false,7106267684504⟩,⟨false,7112792012966⟩⟩
private def halfB : Iv := ⟨⟨false,3664153189794⟩,⟨false,3664233178266⟩⟩
private def midDiff : Iv := ⟨⟨true,7286738188454⟩,⟨true,7286656310936⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3609743273133⟩,⟨true,3609701255214⟩⟩,
    ⟨⟨false,128620071354⟩,⟨false,128620073863⟩⟩, ⟨⟨true,11213627⟩,⟨true,10813114⟩⟩,
    ⟨⟨true,22855478⟩,⟨true,22855343⟩⟩, ⟨⟨false,13065⟩,⟨false,13553⟩⟩,
    ⟨⟨false,30104⟩,⟨false,30107⟩⟩, ⟨⟨true,17⟩,⟨true,15⟩⟩, ⟨⟨true,22⟩,⟨true,21⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3609697101070⟩,⟨false,3609747503934⟩⟩,
    ⟨⟨false,128639064900⟩,⟨false,128639253031⟩⟩, ⟨⟨false,427568440⟩,⟨false,427936981⟩⟩,
    ⟨⟨true,20336518⟩,⟨true,20332436⟩⟩, ⟨⟨true,476792⟩,⟨true,476438⟩⟩,
    ⟨⟨false,24023⟩,⟨false,24038⟩⟩, ⟨⟨false,521⟩,⟨false,525⟩⟩, ⟨⟨true,16⟩,⟨true,14⟩⟩,
    ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,477173061056⟩,⟨false,477459297684⟩⟩, [
        ⟨⟨false,475307837347⟩,⟨false,475594727812⟩⟩,
        ⟨⟨true,41322272721⟩,⟨true,41274930267⟩⟩, ⟨⟨false,3718515068⟩,⟨false,3724418050⟩⟩,
        ⟨⟨true,347129187⟩,⟨true,346279569⟩⟩, ⟨⟨false,33198607⟩,⟨false,33315510⟩⟩,
        ⟨⟨true,3278482⟩,⟨true,3262856⟩⟩, ⟨⟨false,327419⟩,⟨false,329495⟩⟩,
        ⟨⟨true,33713⟩,⟨true,33415⟩⟩, ⟨⟨false,3443⟩,⟨false,3513⟩⟩, ⟨⟨true,390⟩,⟨true,339⟩⟩,
        ⟨⟨false,17⟩,⟨false,66⟩⟩, ⟨⟨true,33⟩,⟨false,15⟩⟩], [
        ⟨⟨false,477173061056⟩,⟨false,477459297684⟩⟩,
        ⟨⟨true,41496004342⟩,⟨true,41448721939⟩⟩, ⟨⟨false,3735171761⟩,⟨false,3741100658⟩⟩,
        ⟨⟨true,348771105⟩,⟨true,347916726⟩⟩, ⟨⟨false,33362927⟩,⟨false,33480521⟩⟩,
        ⟨⟨true,3295359⟩,⟨true,3279636⟩⟩, ⟨⟨false,329159⟩,⟨false,331242⟩⟩,
        ⟨⟨true,33894⟩,⟨true,33598⟩⟩, ⟨⟨false,3461⟩,⟨false,3532⟩⟩, ⟨⟨true,393⟩,⟨true,342⟩⟩,
        ⟨⟨false,18⟩,⟨false,67⟩⟩, ⟨⟨true,33⟩,⟨false,15⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1014260896892⟩,⟨false,1014667927917⟩⟩, [
        ⟨⟨false,1012094677519⟩,⟨false,1012503419508⟩⟩,
        ⟨⟨true,56854849383⟩,⟨true,56780839962⟩⟩, ⟨⟨false,4317914540⟩,⟨false,4326276538⟩⟩,
        ⟨⟨true,373429731⟩,⟨true,372398379⟩⟩, ⟨⟨false,34413220⟩,⟨false,34543057⟩⟩,
        ⟨⟨true,3338234⟩,⟨true,3321678⟩⟩, ⟨⟨false,330335⟩,⟨false,332508⟩⟩,
        ⟨⟨true,33892⟩,⟨true,33546⟩⟩, ⟨⟨false,3433⟩,⟨false,3551⟩⟩, ⟨⟨true,422⟩,⟨true,323⟩⟩,
        ⟨⟨false,1⟩,⟨false,98⟩⟩, ⟨⟨true,65⟩,⟨false,31⟩⟩], [
        ⟨⟨false,1014260896892⟩,⟨false,1014667927917⟩⟩,
        ⟨⟨true,57041663524⟩,⟨true,56967773591⟩⟩, ⟨⟨false,4335180331⟩,⟨false,4343571866⟩⟩,
        ⟨⟨true,375101456⟩,⟨true,374065055⟩⟩, ⟨⟨false,34579012⟩,⟨false,34709559⟩⟩,
        ⟨⟨true,3355189⟩,⟨true,3338531⟩⟩, ⟨⟨false,332078⟩,⟨false,334259⟩⟩,
        ⟨⟨true,34073⟩,⟨true,33729⟩⟩, ⟨⟨false,3451⟩,⟨false,3570⟩⟩, ⟨⟨true,425⟩,⟨true,326⟩⟩,
        ⟨⟨false,2⟩,⟨false,99⟩⟩, ⟨⟨true,65⟩,⟨false,31⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,1557029548685⟩,⟨false,1557559382084⟩⟩, [
        ⟨⟨false,1554556680200⟩,⟨false,1555089306021⟩⟩,
        ⟨⟨true,41099255576⟩,⟨true,40998671062⟩⟩, ⟨⟨false,4928562117⟩,⟨false,4939438431⟩⟩,
        ⟨⟨true,346769969⟩,⟨true,345552617⟩⟩, ⟨⟨false,35654911⟩,⟨false,35797995⟩⟩,
        ⟨⟨true,3278021⟩,⟨true,3260509⟩⟩, ⟨⟨false,333320⟩,⟨false,335596⟩⟩,
        ⟨⟨true,33759⟩,⟨true,33362⟩⟩, ⟨⟨false,3423⟩,⟨false,3589⟩⟩, ⟨⟨true,438⟩,⟨true,291⟩⟩,
        ⟨⟨true,15⟩,⟨false,130⟩⟩, ⟨⟨true,81⟩,⟨false,63⟩⟩], [
        ⟨⟨false,1557029548685⟩,⟨false,1557559382084⟩⟩,
        ⟨⟨true,41272655468⟩,⟨true,41172251033⟩⟩, ⟨⟨false,4946450577⟩,⟨false,4957360161⟩⟩,
        ⟨⟨true,348411476⟩,⟨true,347188783⟩⟩, ⟨⟨false,35822209⟩,⟨false,35966026⟩⟩,
        ⟨⟨true,3294900⟩,⟨true,3277283⟩⟩, ⟨⟨false,335068⟩,⟨false,337351⟩⟩,
        ⟨⟨true,33939⟩,⟨true,33545⟩⟩, ⟨⟨false,3441⟩,⟨false,3608⟩⟩, ⟨⟨true,441⟩,⟨true,294⟩⟩,
        ⟨⟨true,14⟩,⟨false,131⟩⟩, ⟨⟨true,81⟩,⟨false,63⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2049504959434⟩,⟨false,2050331596740⟩⟩, [
        ⟨⟨false,2045101205109⟩,⟨false,2045931334713⟩⟩,
        ⟨⟨false,1566586183⟩,⟨false,1715804956⟩⟩, ⟨⟨false,8777914592⟩,⟨false,8794947837⟩⟩,
        ⟨⟨false,12153839⟩,⟨false,14258115⟩⟩, ⟨⟨false,70104302⟩,⟨false,70369412⟩⟩,
        ⟨⟨false,111041⟩,⟨false,144857⟩⟩, ⟨⟨false,673690⟩,⟨false,678124⟩⟩,
        ⟨⟨false,1004⟩,⟨false,1707⟩⟩, ⟨⟨false,7009⟩,⟨false,7248⟩⟩, ⟨⟨true,82⟩,⟨false,114⟩⟩,
        ⟨⟨false,5⟩,⟨false,198⟩⟩, ⟨⟨true,96⟩,⟨false,96⟩⟩], [
        ⟨⟨false,2049504959434⟩,⟨false,2050331596740⟩⟩,
        ⟨⟨false,1573328015⟩,⟨false,1722301137⟩⟩, ⟨⟨false,8813085626⟩,⟨false,8830182889⟩⟩,
        ⟨⟨false,12212813⟩,⟨false,14327423⟩⟩, ⟨⟨false,70442414⟩,⟨false,70708986⟩⟩,
        ⟨⟨false,111614⟩,⟨false,145643⟩⟩, ⟨⟨false,677242⟩,⟨false,681703⟩⟩,
        ⟨⟨false,1013⟩,⟨false,1717⟩⟩, ⟨⟨false,7047⟩,⟨false,7287⟩⟩, ⟨⟨true,84⟩,⟨false,112⟩⟩,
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
    ⟨true, ⟨⟨false,924232077227⟩,⟨false,924814996215⟩⟩, [
        ⟨⟨false,920452351909⟩,⟨false,921038333440⟩⟩,
        ⟨⟨true,81950113409⟩,⟨true,81847290853⟩⟩, ⟨⟨false,7530905706⟩,⟨false,7546971813⟩⟩,
        ⟨⟨true,716550639⟩,⟨true,714257322⟩⟩, ⟨⟨false,69533976⟩,⟨false,69845237⟩⟩,
        ⟨⟨true,6960893⟩,⟨true,6919839⟩⟩, ⟨⟨false,701362⟩,⟨false,706708⟩⟩,
        ⟨⟨true,72870⟩,⟨true,72162⟩⟩, ⟨⟨false,7504⟩,⟨false,7624⟩⟩, ⟨⟨true,824⟩,⟨true,771⟩⟩,
        ⟨⟨false,62⟩,⟨false,111⟩⟩, ⟨⟨true,37⟩,⟨false,11⟩⟩], [
        ⟨⟨false,924232077227⟩,⟨false,924814996215⟩⟩,
        ⟨⟨true,82308894319⟩,⟨true,82205651631⟩⟩, ⟨⟨false,7565796546⟩,⟨false,7581946850⟩⟩,
        ⟨⟨true,720036535⟩,⟨true,717729947⟩⟩, ⟨⟨false,69885986⟩,⟨false,70199153⟩⟩,
        ⟨⟨true,6997380⟩,⟨true,6956068⟩⟩, ⟨⟨false,705139⟩,⟨false,710517⟩⟩,
        ⟨⟨true,73272⟩,⟨true,72558⟩⟩, ⟨⟨false,7548⟩,⟨false,7668⟩⟩, ⟨⟨true,827⟩,⟨true,776⟩⟩,
        ⟨⟨false,63⟩,⟨false,111⟩⟩, ⟨⟨true,38⟩,⟨false,11⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,1597528916346⟩,⟨false,1598263789841⟩⟩, [
        ⟨⟨false,1593323046466⟩,⟨false,1594061260804⟩⟩,
        ⟨⟨true,103105679676⟩,⟨true,102956198769⟩⟩, ⟨⟨false,8380295299⟩,⟨false,8400699140⟩⟩,
        ⟨⟨true,754840695⟩,⟨true,752229289⟩⟩, ⟨⟨false,71332591⟩,⟨false,71666321⟩⟩,
        ⟨⟨true,7050838⟩,⟨true,7008200⟩⟩, ⟨⟨false,705797⟩,⟨false,711289⟩⟩,
        ⟨⟨true,73130⟩,⟨true,72373⟩⟩, ⟨⟨false,7497⟩,⟨false,7665⟩⟩, ⟨⟨true,856⟩,⟨true,755⟩⟩,
        ⟨⟨false,46⟩,⟨false,143⟩⟩, ⟨⟨true,69⟩,⟨false,27⟩⟩], [
        ⟨⟨false,1597528916346⟩,⟨false,1598263789841⟩⟩,
        ⟨⟨true,103483571993⟩,⟨true,103333601394⟩⟩, ⟨⟨false,8416088235⟩,⟨false,8436583055⟩⟩,
        ⟨⟨true,758371466⟩,⟨true,755746251⟩⟩, ⟨⟨false,71686838⟩,⟨false,72022508⟩⟩,
        ⟨⟨true,7087442⟩,⟨true,7044543⟩⟩, ⟨⟨false,709579⟩,⟨false,715103⟩⟩,
        ⟨⟨true,73533⟩,⟨true,72769⟩⟩, ⟨⟨false,7541⟩,⟨false,7709⟩⟩, ⟨⟨true,859⟩,⟨true,760⟩⟩,
        ⟨⟨false,47⟩,⟨false,143⟩⟩, ⟨⟨true,70⟩,⟨false,27⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,2036818379650⟩,⟨false,2037653663199⟩⟩, [
        ⟨⟨false,2032395608663⟩,⟨false,2033234456260⟩⟩,
        ⟨⟨true,91459784554⟩,⟨true,91279196299⟩⟩, ⟨⟨false,8812751413⟩,⟨false,8834979489⟩⟩,
        ⟨⟨true,736472575⟩,⟨true,733731047⟩⟩, ⟨⟨false,72171473⟩,⟨false,72514288⟩⟩,
        ⟨⟨true,7010774⟩,⟨true,6967481⟩⟩, ⟨⟨false,707754⟩,⟨false,713325⟩⟩,
        ⟨⟨true,73050⟩,⟨true,72245⟩⟩, ⟨⟨false,7484⟩,⟨false,7700⟩⟩, ⟨⟨true,872⟩,⟨true,723⟩⟩,
        ⟨⟨false,30⟩,⟨false,175⟩⟩, ⟨⟨true,85⟩,⟨false,59⟩⟩], [
        ⟨⟨false,2036818379650⟩,⟨false,2037653663199⟩⟩,
        ⟨⟨true,91828436725⟩,⟨true,91647395818⟩⟩, ⟨⟨false,8848965267⟩,⟨false,8871286408⟩⟩,
        ⟨⟨true,739983224⟩,⟨true,737227714⟩⟩, ⟨⟨false,72526707⟩,⟨false,72871479⟩⟩,
        ⟨⟨true,7047326⟩,⟨true,7003774⟩⟩, ⟨⟨false,711538⟩,⟨false,717142⟩⟩,
        ⟨⟨true,73453⟩,⟨true,72641⟩⟩, ⟨⟨false,7528⟩,⟨false,7744⟩⟩, ⟨⟨true,875⟩,⟨true,728⟩⟩,
        ⟨⟨false,31⟩,⟨false,175⟩⟩, ⟨⟨true,86⟩,⟨false,59⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,2293505465184⟩,⟨false,2294513816544⟩⟩, [
        ⟨⟨false,2288122728185⟩,⟨false,2289135191986⟩⟩,
        ⟨⟨true,69762369783⟩,⟨true,69552202909⟩⟩, ⟨⟨false,10726212806⟩,⟨false,10752007988⟩⟩,
        ⟨⟨true,561580664⟩,⟨true,558410155⟩⟩, ⟨⟨false,88673130⟩,⟨false,89073847⟩⟩,
        ⟨⟨true,5410143⟩,⟨true,5359171⟩⟩, ⟨⟨false,866678⟩,⟨false,873275⟩⟩,
        ⟨⟨true,56970⟩,⟨true,56008⟩⟩, ⟨⟨false,9120⟩,⟨false,9393⟩⟩, ⟨⟨true,724⟩,⟨true,526⟩⟩,
        ⟨⟨false,27⟩,⟨false,220⟩⟩, ⟨⟨true,101⟩,⟨false,91⟩⟩], [
        ⟨⟨false,2293505465184⟩,⟨false,2294513816544⟩⟩,
        ⟨⟨true,70043264847⟩,⟨true,69832651444⟩⟩, ⟨⟨false,10770712314⟩,⟨false,10796599779⟩⟩,
        ⟨⟨true,564287802⟩,⟨true,561101821⟩⟩, ⟨⟨false,89108148⟩,⟨false,89511110⟩⟩,
        ⟨⟨true,5438618⟩,⟨true,5387344⟩⟩, ⟨⟨false,871296⟩,⟨false,877930⟩⟩,
        ⟨⟨true,57288⟩,⟨true,56318⟩⟩, ⟨⟨false,9175⟩,⟨false,9447⟩⟩, ⟨⟨true,726⟩,⟨true,530⟩⟩,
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
        (hz : (⟨⟨true,962072674304⟩,⟨true,927712935936⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 0 bands d0 d1 θ :=
    enclose (p := 0) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,962072674304⟩,⟨true,927712935936⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P0Z4B0
