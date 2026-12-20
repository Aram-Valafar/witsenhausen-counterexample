import Discharge.CalEarly.P1Z58D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z58B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P1Z58D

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

private def midA : Iv := ⟨⟨false,7391507090508⟩,⟨false,7393137770033⟩⟩
private def halfA : Iv := ⟨⟨false,3667551885357⟩,⟨false,3667571679523⟩⟩
private def midB : Iv := ⟨⟨false,14859608699316⟩,⟨false,14861298159907⟩⟩
private def halfB : Iv := ⟨⟨false,3800549723446⟩,⟨false,3800588710356⟩⟩
private def midDiff : Iv := ⟨⟨true,7468160389876⟩,⟨true,7468101608806⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3709699944943⟩,⟨true,3709667008658⟩⟩,
    ⟨⟨false,128646455311⟩,⟨false,128646500648⟩⟩, ⟨⟨false,443645345⟩,⟨false,443737341⟩⟩,
    ⟨⟨true,20160401⟩,⟨true,20159380⟩⟩, ⟨⟨true,491528⟩,⟨true,491437⟩⟩,
    ⟨⟨false,23635⟩,⟨false,23642⟩⟩, ⟨⟨false,536⟩,⟨false,540⟩⟩, ⟨⟨true,15⟩,⟨true,13⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3709667619770⟩,⟨false,3709699347657⟩⟩,
    ⟨⟨false,129439114699⟩,⟨false,129439464766⟩⟩, ⟨⟨false,826614967⟩,⟨false,826694649⟩⟩,
    ⟨⟨true,15634901⟩,⟨true,15634063⟩⟩, ⟨⟨true,778710⟩,⟨true,778653⟩⟩,
    ⟨⟨false,14851⟩,⟨false,14857⟩⟩, ⟨⟨false,821⟩,⟨false,824⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,949255600789⟩,⟨false,949412947249⟩⟩, [
        ⟨⟨false,945367569662⟩,⟨false,945528681173⟩⟩,
        ⟨⟨true,84196778267⟩,⟨true,84145875422⟩⟩, ⟨⟨false,7749274553⟩,⟨false,7759374725⟩⟩,
        ⟨⟨true,737161208⟩,⟨true,735533985⟩⟩, ⟨⟨false,71651967⟩,⟨false,71889661⟩⟩,
        ⟨⟨true,7167441⟩,⟨true,7134490⟩⟩, ⟨⟨false,723440⟩,⟨false,727898⟩⟩,
        ⟨⟨true,75074⟩,⟨true,74459⟩⟩, ⟨⟨false,7748⟩,⟨false,7854⟩⟩, ⟨⟨true,849⟩,⟨true,794⟩⟩,
        ⟨⟨false,64⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,10⟩⟩], [
        ⟨⟨false,949255600789⟩,⟨false,949412947249⟩⟩,
        ⟨⟨true,84566005259⟩,⟨true,84514786774⟩⟩, ⟨⟨false,7785216338⟩,⟨false,7795385481⟩⟩,
        ⟨⟨true,740751709⟩,⟨true,739113176⟩⟩, ⟨⟨false,72014949⟩,⟨false,72254300⟩⟩,
        ⟨⟨true,7205044⟩,⟨true,7171860⟩⟩, ⟨⟨false,727339⟩,⟨false,731822⟩⟩,
        ⟨⟨true,75489⟩,⟨true,74868⟩⟩, ⟨⟨false,7790⟩,⟨false,7902⟩⟩, ⟨⟨true,855⟩,⟨true,802⟩⟩,
        ⟨⟨false,65⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,10⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1628894269613⟩,⟨false,1629098181336⟩⟩, [
        ⟨⟨false,1624574549900⟩,⟨false,1624781843381⟩⟩,
        ⟨⟨true,105605220139⟩,⟨true,105522068917⟩⟩, ⟨⟨false,8610809770⟩,⟨false,8624441330⟩⟩,
        ⟨⟨true,775989928⟩,⟨true,774089681⟩⟩, ⟨⟨false,73479668⟩,⟨false,73737300⟩⟩,
        ⟨⟨true,7258732⟩,⟨true,7224338⟩⟩, ⟨⟨false,727954⟩,⟨false,732548⟩⟩,
        ⟨⟨true,75337⟩,⟨true,74673⟩⟩, ⟨⟨false,7741⟩,⟨false,7895⟩⟩, ⟨⟨true,881⟩,⟨true,778⟩⟩,
        ⟨⟨false,48⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,26⟩⟩], [
        ⟨⟨false,1628894269613⟩,⟨false,1629098181336⟩⟩,
        ⟨⟨true,105993841598⟩,⟨true,105910300644⟩⟩, ⟨⟨false,8647667578⟩,⟨false,8661374880⟩⟩,
        ⟨⟨true,779626007⟩,⟨true,777713925⟩⟩, ⟨⟨false,73844922⟩,⟨false,74104250⟩⟩,
        ⟨⟨true,7296451⟩,⟨true,7261826⟩⟩, ⟨⟨false,731858⟩,⟨false,736477⟩⟩,
        ⟨⟨true,75752⟩,⟨true,75082⟩⟩, ⟨⟨false,7783⟩,⟨false,7943⟩⟩, ⟨⟨true,887⟩,⟨true,786⟩⟩,
        ⟨⟨false,49⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,26⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2064673152225⟩,⟨false,2064917977456⟩⟩, [
        ⟨⟨false,2060139429271⟩,⟨false,2060387724670⟩⟩,
        ⟨⟨true,94088238047⟩,⟨true,93983289477⟩⟩, ⟨⟨false,9037855781⟩,⟨false,9052815871⟩⟩,
        ⟨⟨true,757866514⟩,⟨true,755863341⟩⟩, ⟨⟨false,74306962⟩,⟨false,74572152⟩⟩,
        ⟨⟨true,7219233⟩,⟨true,7184270⟩⟩, ⟨⟨false,729882⟩,⟨false,734551⟩⟩,
        ⟨⟨true,75259⟩,⟨true,74547⟩⟩, ⟨⟨false,7728⟩,⟨false,7930⟩⟩, ⟨⟨true,897⟩,⟨true,746⟩⟩,
        ⟨⟨false,32⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,58⟩⟩], [
        ⟨⟨false,2064673152225⟩,⟨false,2064917977456⟩⟩,
        ⟨⟨true,94467749574⟩,⟨true,94362446324⟩⟩, ⟨⟨false,9075128405⟩,⟨false,9090166164⟩⟩,
        ⟨⟨true,761482769⟩,⟨true,759467602⟩⟩, ⟨⟨false,74673192⟩,⟨false,74940090⟩⟩,
        ⟨⟨true,7256901⟩,⟨true,7221709⟩⟩, ⟨⟨false,733788⟩,⟨false,738483⟩⟩,
        ⟨⟨true,75674⟩,⟨true,74955⟩⟩, ⟨⟨false,7770⟩,⟨false,7978⟩⟩, ⟨⟨true,903⟩,⟨true,754⟩⟩,
        ⟨⟨false,33⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,58⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2314907234910⟩,⟨false,2315211238892⟩⟩, [
        ⟨⟨false,2309439418702⟩,⟨false,2309747542786⟩⟩,
        ⟨⟨true,72952561812⟩,⟨true,72832564241⟩⟩, ⟨⟨false,10900412912⟩,⟨false,10917288008⟩⟩,
        ⟨⟨true,587735504⟩,⟨true,585490370⟩⟩, ⟨⟨false,90350878⟩,⟨false,90652945⟩⟩,
        ⟨⟨true,5663661⟩,⟨true,5623374⟩⟩, ⟨⟨false,884285⟩,⟨false,889714⟩⟩,
        ⟨⟨true,59642⟩,⟨true,58800⟩⟩, ⟨⟨false,9317⟩,⟨false,9572⟩⟩, ⟨⟨true,754⟩,⟨true,553⟩⟩,
        ⟨⟨false,28⟩,⟨false,223⟩⟩, ⟨⟨true,102⟩,⟨false,90⟩⟩], [
        ⟨⟨false,2314907234910⟩,⟨false,2315211238892⟩⟩,
        ⟨⟨true,73246736192⟩,⟨true,73126416064⟩⟩, ⟨⟨false,10945738452⟩,⟨false,10962686499⟩⟩,
        ⟨⟨true,590571087⟩,⟨true,588313145⟩⟩, ⟨⟨false,90794593⟩,⟨false,91098587⟩⟩,
        ⟨⟨true,5693484⟩,⟨true,5652935⟩⟩, ⟨⟨false,888996⟩,⟨false,894458⟩⟩,
        ⟨⟨true,59972⟩,⟨true,59124⟩⟩, ⟨⟨false,9368⟩,⟨false,9630⟩⟩, ⟨⟨true,758⟩,⟨true,560⟩⟩,
        ⟨⟨false,29⟩,⟨false,224⟩⟩, ⟨⟨true,102⟩,⟨false,90⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
    ⟨true, ⟨⟨false,1988104446863⟩,⟨false,1988761710433⟩⟩, [
        ⟨⟨false,1979496227387⟩,⟨false,1980149153824⟩⟩,
        ⟨⟨true,181644370049⟩,⟨true,181469063245⟩⟩,
        ⟨⟨false,17163475140⟩,⟨false,17194847832⟩⟩, ⟨⟨true,1672677761⟩,⟨true,1667849760⟩⟩,
        ⟨⟨false,165827774⟩,⟨false,166517363⟩⟩, ⟨⟨true,16900125⟩,⟨true,16805641⟩⟩,
        ⟨⟨false,1730283⟩,⟨false,1742923⟩⟩, ⟨⟨true,182167⟩,⟨true,180475⟩⟩,
        ⟨⟨false,19016⟩,⟨false,19267⟩⟩, ⟨⟨true,2074⟩,⟨true,2005⟩⟩,
        ⟨⟨false,194⟩,⟨false,245⟩⟩, ⟨⟨true,52⟩,⟨true,2⟩⟩], [
        ⟨⟨false,1988104446863⟩,⟨false,1988761710433⟩⟩,
        ⟨⟨true,182482253869⟩,⟨true,182305663718⟩⟩,
        ⟨⟨false,17246664835⟩,⟨false,17278265617⟩⟩, ⟨⟨true,1681144317⟩,⟨true,1676281495⟩⟩,
        ⟨⟨false,166695997⟩,⟨false,167390537⟩⟩, ⟨⟨true,16991377⟩,⟨true,16896220⟩⟩,
        ⟨⟨false,1739832⟩,⟨false,1752568⟩⟩, ⟨⟨true,183192⟩,⟨true,181494⟩⟩,
        ⟨⟨false,19124⟩,⟨false,19378⟩⟩, ⟨⟨true,2086⟩,⟨true,2016⟩⟩,
        ⟨⟨false,195⟩,⟨false,246⟩⟩, ⟨⟨true,52⟩,⟨true,2⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,2875288007830⟩,⟨false,2876193845364⟩⟩, [
        ⟨⟨false,2866040102073⟩,⟨false,2866940468830⟩⟩,
        ⟨⟨true,212019265607⟩,⟨true,211779273196⟩⟩,
        ⟨⟨false,18440110179⟩,⟨false,18477788795⟩⟩, ⟨⟨true,1732021265⟩,⟨true,1726706624⟩⟩,
        ⟨⟨false,168681897⟩,⟨false,169407086⟩⟩, ⟨⟨true,17045638⟩,⟨true,16948597⟩⟩,
        ⟨⟨false,1737593⟩,⟨false,1750442⟩⟩, ⟨⟨true,182584⟩,⟨true,180839⟩⟩,
        ⟨⟨false,19017⟩,⟨false,19316⟩⟩, ⟨⟨true,2106⟩,⟨true,1989⟩⟩,
        ⟨⟨false,178⟩,⟨false,277⟩⟩, ⟨⟨true,84⟩,⟨false,14⟩⟩], [
        ⟨⟨false,2875288007830⟩,⟨false,2876193845364⟩⟩,
        ⟨⟨true,212886789555⟩,⟨true,212645369774⟩⟩,
        ⟨⟨false,18524730540⟩,⟨false,18562649688⟩⟩, ⟨⟨true,1740560466⟩,⟨true,1735210047⟩⟩,
        ⟨⟨false,169553793⟩,⟨false,170284005⟩⟩, ⟨⟨true,17137087⟩,⟨true,17039367⟩⟩,
        ⟨⟨false,1747153⟩,⟨false,1760098⟩⟩, ⟨⟨true,183609⟩,⟨true,181859⟩⟩,
        ⟨⟨false,19125⟩,⟨false,19427⟩⟩, ⟨⟨true,2118⟩,⟨true,2000⟩⟩,
        ⟨⟨false,179⟩,⟨false,278⟩⟩, ⟨⟨true,84⟩,⟨false,14⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,3226984712603⟩,⟨false,3228009079502⟩⟩, [
        ⟨⟨false,3217586583574⟩,⟨false,3218605647129⟩⟩,
        ⟨⟨true,203581849229⟩,⟨true,203319489728⟩⟩,
        ⟨⟨false,18739748608⟩,⟨false,18778428390⟩⟩, ⟨⟨true,1719612571⟩,⟨true,1714232113⟩⟩,
        ⟨⟨false,169239811⟩,⟨false,169969831⟩⟩, ⟨⟨true,17019261⟩,⟨true,16921843⟩⟩,
        ⟨⟨false,1738867⟩,⟨false,1751779⟩⟩, ⟨⟨true,182538⟩,⟨true,180745⟩⟩,
        ⟨⟨false,19002⟩,⟨false,19349⟩⟩, ⟨⟨true,2122⟩,⟨true,1957⟩⟩,
        ⟨⟨false,162⟩,⟨false,309⟩⟩, ⟨⟨true,100⟩,⟨false,46⟩⟩], [
        ⟨⟨false,3226984712603⟩,⟨false,3228009079502⟩⟩,
        ⟨⟨true,204443138671⟩,⟨true,204179372576⟩⟩,
        ⟨⟨false,18824649640⟩,⟨false,18863569266⟩⟩, ⟨⟨true,1728138519⟩,⟨true,1722722207⟩⟩,
        ⟨⟨false,170112356⟩,⟨false,170847404⟩⟩, ⟨⟨true,17110677⟩,⟨true,17012582⟩⟩,
        ⟨⟨false,1748429⟩,⟨false,1761436⟩⟩, ⟨⟨true,183563⟩,⟨true,181765⟩⟩,
        ⟨⟨false,19110⟩,⟨false,19460⟩⟩, ⟨⟨true,2134⟩,⟨true,1968⟩⟩,
        ⟨⟨false,163⟩,⟨false,310⟩⟩, ⟨⟨true,100⟩,⟨false,46⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,3350833043673⟩,⟨false,3351924125610⟩⟩, [
        ⟨⟨false,3340991320211⟩,⟨false,3342077486601⟩⟩,
        ⟨⟨true,193339546913⟩,⟨true,193069767396⟩⟩,
        ⟨⟨false,19624140766⟩,⟨false,19663943181⟩⟩, ⟨⟨true,1640270491⟩,⟨true,1634764931⟩⟩,
        ⟨⟨false,176611117⟩,⟨false,177356432⟩⟩, ⟨⟨true,16312996⟩,⟨true,16213399⟩⟩,
        ⟨⟨false,1808351⟩,⟨false,1821588⟩⟩, ⟨⟨true,175562⟩,⟨true,173693⟩⟩,
        ⟨⟨false,19696⟩,⟨false,20095⟩⟩, ⟨⟨true,2070⟩,⟨true,1857⟩⟩,
        ⟨⟨false,149⟩,⟨false,345⟩⟩, ⟨⟨true,116⟩,⟨false,78⟩⟩], [
        ⟨⟨false,3350833043673⟩,⟨false,3351924125610⟩⟩,
        ⟨⟨true,194161042803⟩,⟨true,193889862047⟩⟩,
        ⟨⟨false,19712740250⟩,⟨false,19752781999⟩⟩, ⟨⟨true,1648441866⟩,⟨true,1642900487⟩⟩,
        ⟨⟨false,177518554⟩,⟨false,178268937⟩⟩, ⟨⟨true,16400897⟩,⟨true,16300617⟩⟩,
        ⟨⟨false,1818272⟩,⟨false,1831609⟩⟩, ⟨⟨true,176547⟩,⟨true,174674⟩⟩,
        ⟨⟨false,19810⟩,⟨false,20209⟩⟩, ⟨⟨true,2082⟩,⟨true,1868⟩⟩,
        ⟨⟨false,151⟩,⟨false,346⟩⟩, ⟨⟨true,116⟩,⟨false,78⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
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
        (hz : (⟨⟨false,541165879296⟩,⟨false,549755813888⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 1 bands d0 d1 θ :=
    enclose (p := 1) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,541165879296⟩,⟨false,549755813888⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z58B1
