import Discharge.CalEarly.P1Z69D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z69B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P1Z69D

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

private def midA : Iv := ⟨⟨false,7425753176508⟩,⟨false,7427384037833⟩⟩
private def halfA : Iv := ⟨⟨false,3667968477232⟩,⟨false,3667988363038⟩⟩
private def midB : Iv := ⟨⟨false,14895090940422⟩,⟨false,14896780759719⟩⟩
private def halfB : Iv := ⟨⟨false,3801369286676⟩,⟨false,3801408358852⟩⟩
private def midDiff : Iv := ⟨⟨true,7469396721888⟩,⟨true,7469337763911⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3710367244052⟩,⟨true,3710333801467⟩⟩,
    ⟨⟨false,128647414145⟩,⟨false,128647460242⟩⟩, ⟨⟨false,445568198⟩,⟨false,445660259⟩⟩,
    ⟨⟨true,20139078⟩,⟨true,20138056⟩⟩, ⟨⟨true,493303⟩,⟨true,493212⟩⟩,
    ⟨⟨false,23588⟩,⟨false,23595⟩⟩, ⟨⟨false,538⟩,⟨false,542⟩⟩, ⟨⟨true,15⟩,⟨true,13⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3710334628373⟩,⟨false,3710366430976⟩⟩,
    ⟨⟨false,129446485139⟩,⟨false,129446837165⟩⟩, ⟨⟨false,828283249⟩,⟨false,828362968⟩⟩,
    ⟨⟨true,15617871⟩,⟨true,15617030⟩⟩, ⟨⟨true,779790⟩,⟨true,779734⟩⟩,
    ⟨⟨false,14823⟩,⟨false,14828⟩⟩, ⟨⟨false,822⟩,⟨false,826⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,952310512581⟩,⟨false,952468142472⟩⟩, [
        ⟨⟨false,948411559353⟩,⟨false,948572965544⟩⟩,
        ⟨⟨true,84450497970⟩,⟨true,84398881183⟩⟩, ⟨⟨false,7771001313⟩,⟨false,7781227169⟩⟩,
        ⟨⟨true,739094220⟩,⟨true,737449322⟩⟩, ⟨⟨false,71824144⟩,⟨false,72064117⟩⟩,
        ⟨⟨true,7183403⟩,⟨true,7150169⟩⟩, ⟨⟨false,724880⟩,⟨false,729369⟩⟩,
        ⟨⟨true,75211⟩,⟨true,74588⟩⟩, ⟨⟨false,7758⟩,⟨false,7868⟩⟩, ⟨⟨true,852⟩,⟨true,796⟩⟩,
        ⟨⟨false,64⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,11⟩⟩], [
        ⟨⟨false,952310512581⟩,⟨false,952468142472⟩⟩,
        ⟨⟨true,84820689132⟩,⟨true,84768756491⟩⟩, ⟨⟨false,7807029778⟩,⟨false,7817324921⟩⟩,
        ⟨⟨true,742692677⟩,⟨true,741036411⟩⟩, ⟨⟨false,72187848⟩,⟨false,72429494⟩⟩,
        ⟨⟨true,7221071⟩,⟨true,7187606⟩⟩, ⟨⟨false,728782⟩,⟨false,733302⟩⟩,
        ⟨⟨true,75623⟩,⟨true,75001⟩⟩, ⟨⟨false,7803⟩,⟨false,7912⟩⟩, ⟨⟨true,856⟩,⟨true,802⟩⟩,
        ⟨⟨false,65⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,11⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1632716799223⟩,⟨false,1632921441360⟩⟩, [
        ⟨⟨false,1628386053304⟩,⟨false,1628594072742⟩⟩,
        ⟨⟨true,105871696127⟩,⟨true,105787413842⟩⟩, ⟨⟨false,8632747243⟩,⟨false,8646531375⟩⟩,
        ⟨⟨true,777919035⟩,⟨true,775999532⟩⟩, ⟨⟨false,73650820⟩,⟨false,73910824⟩⟩,
        ⟨⟨true,7274606⟩,⟨true,7239925⟩⟩, ⟨⟨false,729388⟩,⟨false,734011⟩⟩,
        ⟨⟨true,75474⟩,⟨true,74801⟩⟩, ⟨⟨false,7751⟩,⟨false,7909⟩⟩, ⟨⟨true,884⟩,⟨true,780⟩⟩,
        ⟨⟨false,48⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,27⟩⟩], [
        ⟨⟨false,1632716799223⟩,⟨false,1632921441360⟩⟩,
        ⟨⟨true,106261279366⟩,⟨true,106176607195⟩⟩, ⟨⟨false,8669691234⟩,⟨false,8683551433⟩⟩,
        ⟨⟨true,781563027⟩,⟨true,779631629⟩⟩, ⟨⟨false,74016791⟩,⟨false,74278507⟩⟩,
        ⟨⟨true,7312394⟩,⟨true,7277482⟩⟩, ⟨⟨false,733296⟩,⟨false,737951⟩⟩,
        ⟨⟨true,75886⟩,⟨true,75215⟩⟩, ⟨⟨false,7796⟩,⟨false,7953⟩⟩, ⟨⟨true,888⟩,⟨true,786⟩⟩,
        ⟨⟨false,49⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,27⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2068068833707⟩,⟨false,2068314656617⟩⟩, [
        ⟨⟨false,2063524095364⟩,⟨false,2063773390468⟩⟩,
        ⟨⟨true,94358578527⟩,⟨true,94252290506⟩⟩, ⟨⟨false,9059760816⟩,⟨false,9074881819⟩⟩,
        ⟨⟨true,759790611⟩,⟨true,757767688⟩⟩, ⟨⟨false,74478670⟩,⟨false,74746265⟩⟩,
        ⟨⟨true,7235064⟩,⟨true,7199812⟩⟩, ⟨⟨false,731319⟩,⟨false,736018⟩⟩,
        ⟨⟨true,75396⟩,⟨true,74674⟩⟩, ⟨⟨false,7738⟩,⟨false,7944⟩⟩, ⟨⟨true,900⟩,⟨true,748⟩⟩,
        ⟨⟨false,32⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,59⟩⟩], [
        ⟨⟨false,2068068833707⟩,⟨false,2068314656617⟩⟩,
        ⟨⟨true,94739049174⟩,⟨true,94632406365⟩⟩, ⟨⟨false,9097119915⟩,⟨false,9112318905⟩⟩,
        ⟨⟨true,763414757⟩,⟨true,761379780⟩⟩, ⟨⟨false,74845624⟩,⟨false,75114933⟩⟩,
        ⟨⟨true,7272802⟩,⟨true,7237321⟩⟩, ⟨⟨false,735230⟩,⟨false,739961⟩⟩,
        ⟨⟨true,75808⟩,⟨true,75088⟩⟩, ⟨⟨false,7783⟩,⟨false,7988⟩⟩, ⟨⟨true,904⟩,⟨true,754⟩⟩,
        ⟨⟨false,33⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,59⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2317524958718⟩,⟨false,2317830007446⟩⟩, [
        ⟨⟨false,2312048619786⟩,⟨false,2312357799510⟩⟩,
        ⟨⟨true,73283904533⟩,⟨true,73162493063⟩⟩, ⟨⟨false,10917324687⟩,⟨false,10934377165⟩⟩,
        ⟨⟨true,590082205⟩,⟨true,587815498⟩⟩, ⟨⟨false,90485844⟩,⟨false,90790503⟩⟩,
        ⟨⟨true,5682750⟩,⟨true,5642154⟩⟩, ⟨⟨false,885427⟩,⟨false,890891⟩⟩,
        ⟨⟨true,59807⟩,⟨true,58954⟩⟩, ⟨⟨false,9325⟩,⟨false,9583⟩⟩, ⟨⟨true,757⟩,⟨true,556⟩⟩,
        ⟨⟨false,28⟩,⟨false,223⟩⟩, ⟨⟨true,102⟩,⟨false,91⟩⟩], [
        ⟨⟨false,2317524958718⟩,⟨false,2317830007446⟩⟩,
        ⟨⟨true,73579249188⟩,⟨true,73457515244⟩⟩, ⟨⟨false,10962718319⟩,⟨false,10979844104⟩⟩,
        ⟨⟨true,592927303⟩,⟨true,590647734⟩⟩, ⟨⟨false,90930137⟩,⟨false,91236726⟩⟩,
        ⟨⟨true,5712655⟩,⟨true,5671799⟩⟩, ⟨⟨false,890144⟩,⟨false,895647⟩⟩,
        ⟨⟨true,60133⟩,⟨true,59284⟩⟩, ⟨⟨false,9379⟩,⟨false,9637⟩⟩, ⟨⟨true,759⟩,⟨true,561⟩⟩,
        ⟨⟨false,29⟩,⟨false,224⟩⟩, ⟨⟨true,102⟩,⟨false,91⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
    ⟨true, ⟨⟨false,1995542940280⟩,⟨false,1996205323071⟩⟩, [
        ⟨⟨false,1986894414532⟩,⟨false,1987552428500⟩⟩,
        ⟨⟨true,182412371281⟩,⟨true,182235812465⟩⟩,
        ⟨⟨false,17243782011⟩,⟨false,17275371346⟩⟩, ⟨⟨true,1681220979⟩,⟨true,1676359722⟩⟩,
        ⟨⟨false,166739889⟩,⟨false,167434292⟩⟩, ⟨⟨true,16999578⟩,⟨true,16904426⟩⟩,
        ⟨⟨false,1741081⟩,⟨false,1753814⟩⟩, ⟨⟨true,183366⟩,⟨true,181667⟩⟩,
        ⟨⟨false,19146⟩,⟨false,19399⟩⟩, ⟨⟨true,2088⟩,⟨true,2021⟩⟩,
        ⟨⟨false,197⟩,⟨false,247⟩⟩, ⟨⟨true,52⟩,⟨true,2⟩⟩], [
        ⟨⟨false,1995542940280⟩,⟨false,1996205323071⟩⟩,
        ⟨⟨true,183254535071⟩,⟨true,183076684380⟩⟩,
        ⟨⟨false,17327429558⟩,⟨false,17359248515⟩⟩, ⟨⟨true,1689737365⟩,⟨true,1684841047⟩⟩,
        ⟨⟨false,167613529⟩,⟨false,168312924⟩⟩, ⟨⟨true,17091438⟩,⟨true,16995596⟩⟩,
        ⟨⟨false,1750697⟩,⟨false,1763523⟩⟩, ⟨⟨true,184402⟩,⟨true,182689⟩⟩,
        ⟨⟨false,19257⟩,⟨false,19509⟩⟩, ⟨⟨true,2101⟩,⟨true,2032⟩⟩,
        ⟨⟨false,197⟩,⟨false,248⟩⟩, ⟨⟨true,52⟩,⟨true,2⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,2883950989821⟩,⟨false,2884863590452⟩⟩, [
        ⟨⟨false,2874660596444⟩,⟨false,2875567691384⟩⟩,
        ⟨⟨true,212867622533⟩,⟨true,212626085117⟩⟩,
        ⟨⟨false,18524766088⟩,⟨false,18562688313⟩⟩, ⟨⟨true,1740807258⟩,⟨true,1735457079⟩⟩,
        ⟨⟨false,169607505⟩,⟨false,170337690⟩⟩, ⟨⟨true,17145871⟩,⟨true,17048147⟩⟩,
        ⟨⟨false,1748434⟩,⟨false,1761380⟩⟩, ⟨⟨true,183786⟩,⟨true,182032⟩⟩,
        ⟨⟨false,19147⟩,⟨false,19448⟩⟩, ⟨⟨true,2120⟩,⟨true,2005⟩⟩,
        ⟨⟨false,181⟩,⟨false,279⟩⟩, ⟨⟨true,84⟩,⟨false,14⟩⟩], [
        ⟨⟨false,2883950989821⟩,⟨false,2884863590452⟩⟩,
        ⟨⟨true,213739547660⟩,⟨true,213496573751⟩⟩,
        ⟨⟨false,18609851066⟩,⟨false,18648015415⟩⟩, ⟨⟨true,1749396674⟩,⟨true,1744010479⟩⟩,
        ⟨⟨false,170484840⟩,⟨false,171220090⟩⟩, ⟨⟨true,17237928⟩,⟨true,17139511⟩⟩,
        ⟨⟨false,1758061⟩,⟨false,1771100⟩⟩, ⟨⟨true,184822⟩,⟨true,183056⟩⟩,
        ⟨⟨false,19258⟩,⟨false,19558⟩⟩, ⟨⟨true,2133⟩,⟨true,2016⟩⟩,
        ⟨⟨false,181⟩,⟨false,280⟩⟩, ⟨⟨true,84⟩,⟨false,14⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,3235286743512⟩,⟨false,3236318327115⟩⟩, [
        ⟨⟨false,3225846625443⟩,⟨false,3226872871040⟩⟩,
        ⟨⟨true,204453020609⟩,⟨true,204189087660⟩⟩,
        ⟨⟨false,18823407691⟩,⟨false,18862331169⟩⟩, ⟨⟨true,1728446860⟩,⟨true,1723031017⟩⟩,
        ⟨⟨false,170162952⟩,⟨false,170897953⟩⟩, ⟨⟨true,17119627⟩,⟨true,17021521⟩⟩,
        ⟨⟨false,1749700⟩,⟨false,1762709⟩⟩, ⟨⟨true,183740⟩,⟨true,181938⟩⟩,
        ⟨⟨false,19132⟩,⟨false,19481⟩⟩, ⟨⟨true,2136⟩,⟨true,1973⟩⟩,
        ⟨⟨false,165⟩,⟨false,311⟩⟩, ⟨⟨true,100⟩,⟨false,46⟩⟩], [
        ⟨⟨false,3235286743512⟩,⟨false,3236318327115⟩⟩,
        ⟨⟨true,205318735458⟩,⟨true,205053386735⟩⟩,
        ⟨⟨false,18908772100⟩,⟨false,18947937022⟩⟩, ⟨⟨true,1737023097⟩,⟨true,1731571146⟩⟩,
        ⟨⟨false,171040932⟩,⟨false,171781008⟩⟩, ⟨⟨true,17211650⟩,⟨true,17112854⟩⟩,
        ⟨⟨false,1759330⟩,⟨false,1772431⟩⟩, ⟨⟨true,184776⟩,⟨true,182962⟩⟩,
        ⟨⟨false,19243⟩,⟨false,19591⟩⟩, ⟨⟨true,2149⟩,⟨true,1984⟩⟩,
        ⟨⟨false,165⟩,⟨false,312⟩⟩, ⟨⟨true,100⟩,⟨false,46⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,3358704356729⟩,⟨false,3359802667251⟩⟩, [
        ⟨⟨false,3348822553241⟩,⟨false,3349915913042⟩⟩,
        ⟨⟨true,194250707591⟩,⟨true,193979371654⟩⟩,
        ⟨⟨false,19703992642⟩,⟨false,19744036635⟩⟩, ⟨⟨true,1649475475⟩,⟨true,1643934765⟩⟩,
        ⟨⟨false,177497356⟩,⟨false,178247612⟩⟩, ⟨⟨true,16417109⟩,⟨true,16316840⟩⟩,
        ⟨⟨false,1818796⟩,⟨false,1832131⟩⟩, ⟨⟨true,176804⟩,⟨true,174927⟩⟩,
        ⟨⟨false,19822⟩,⟨false,20221⟩⟩, ⟨⟨true,2085⟩,⟨true,1873⟩⟩,
        ⟨⟨false,152⟩,⟨false,346⟩⟩, ⟨⟨true,116⟩,⟨false,78⟩⟩], [
        ⟨⟨false,3358704356729⟩,⟨false,3359802667251⟩⟩,
        ⟨⟨true,195076814296⟩,⟨true,194804068875⟩⟩,
        ⟨⟨false,19793036991⟩,⟨false,19833321924⟩⟩, ⟨⟨true,1657699022⟩,⟨true,1652122238⟩⟩,
        ⟨⟨false,178410035⟩,⟨false,179165402⟩⟩, ⟨⟨true,16505641⟩,⟨true,16404669⟩⟩,
        ⟨⟨false,1828781⟩,⟨false,1842210⟩⟩, ⟨⟨true,177802⟩,⟨true,175916⟩⟩,
        ⟨⟨false,19936⟩,⟨false,20335⟩⟩, ⟨⟨true,2097⟩,⟨true,1884⟩⟩,
        ⟨⟨false,152⟩,⟨false,348⟩⟩, ⟨⟨true,116⟩,⟨false,78⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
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
        (hz : (⟨⟨false,721554505728⟩,⟨false,730144440320⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 1 bands d0 d1 θ :=
    enclose (p := 1) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,721554505728⟩,⟨false,730144440320⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z69B0
