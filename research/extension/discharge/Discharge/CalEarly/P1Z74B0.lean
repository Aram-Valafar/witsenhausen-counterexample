import Discharge.CalEarly.P1Z74D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z74B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P1Z74D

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

private def midA : Iv := ⟨⟨false,7442062177938⟩,⟨false,7443693125841⟩⟩
private def halfA : Iv := ⟨⟨false,3668167530290⟩,⟨false,3668187459742⟩⟩
private def midB : Iv := ⟨⟨false,14911989889369⟩,⟨false,14913679879548⟩⟩
private def halfB : Iv := ⟨⟨false,3801760181137⟩,⟨false,3801799293970⟩⟩
private def midDiff : Iv := ⟨⟨true,7469986753709⟩,⟨true,7469927711429⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3710685650775⟩,⟨true,3710651973666⟩⟩,
    ⟨⟨false,128647876450⟩,⟨false,128647922912⟩⟩, ⟨⟨false,446483361⟩,⟨false,446575454⟩⟩,
    ⟨⟨true,20128909⟩,⟨true,20127886⟩⟩, ⟨⟨true,494148⟩,⟨true,494056⟩⟩,
    ⟨⟨false,23564⟩,⟨false,23571⟩⟩, ⟨⟨false,538⟩,⟨false,542⟩⟩, ⟨⟨true,15⟩,⟨true,13⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3710652896695⟩,⟨false,3710684741569⟩⟩,
    ⟨⟨false,129450009390⟩,⟨false,129450362350⟩⟩, ⟨⟨false,829077416⟩,⟨false,829157153⟩⟩,
    ⟨⟨true,15609783⟩,⟨true,15608942⟩⟩, ⟨⟨true,780304⟩,⟨true,780248⟩⟩,
    ⟨⟨false,14810⟩,⟨false,14815⟩⟩, ⟨⟨false,824⟩,⟨false,828⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,953769239337⟩,⟨false,953927003509⟩⟩, [
        ⟨⟨false,949863910299⟩,⟨false,950025455942⟩⟩,
        ⟨⟨true,84584579031⟩,⟨true,84532624603⟩⟩, ⟨⟨false,7783686623⟩,⟨false,7793972978⟩⟩,
        ⟨⟨true,740337099⟩,⟨true,738683470⟩⟩, ⟨⟨false,71946824⟩,⟨false,72187958⟩⟩,
        ⟨⟨true,7195971⟩,⟨true,7162581⟩⟩, ⟨⟨false,726155⟩,⟨false,730661⟩⟩,
        ⟨⟨true,75345⟩,⟨true,74720⟩⟩, ⟨⟨false,7773⟩,⟨false,7883⟩⟩, ⟨⟨true,853⟩,⟨true,798⟩⟩,
        ⟨⟨false,64⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,11⟩⟩], [
        ⟨⟨false,953769239337⟩,⟨false,953927003509⟩⟩,
        ⟨⟨true,84955391103⟩,⟨true,84903120642⟩⟩, ⟨⟨false,7819776792⟩,⟨false,7830132607⟩⟩,
        ⟨⟨true,743941831⟩,⟨true,742276805⟩⟩, ⟨⟨false,72311170⟩,⟨false,72553980⟩⟩,
        ⟨⟨true,7233705⟩,⟨true,7200089⟩⟩, ⟨⟨false,730064⟩,⟨false,734601⟩⟩,
        ⟨⟨true,75764⟩,⟨true,75134⟩⟩, ⟨⟨false,7816⟩,⟨false,7928⟩⟩, ⟨⟨true,858⟩,⟨true,805⟩⟩,
        ⟨⟨false,65⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,10⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1634541565117⟩,⟨false,1634746555500⟩⟩, [
        ⟨⟨false,1630204093941⟩,⟨false,1630412470412⟩⟩,
        ⟨⟨true,106021193058⟩,⟨true,105936377606⟩⟩, ⟨⟨false,8646120699⟩,⟨false,8659978795⟩⟩,
        ⟨⟨true,779195709⟩,⟨true,777266592⟩⟩, ⟨⟨false,73775132⟩,⟨false,74036355⟩⟩,
        ⟨⟨true,7287259⟩,⟨true,7252423⟩⟩, ⟨⟨false,730666⟩,⟨false,735308⟩⟩,
        ⟨⟨true,75608⟩,⟨true,74934⟩⟩, ⟨⟨false,7766⟩,⟨false,7924⟩⟩, ⟨⟨true,885⟩,⟨true,782⟩⟩,
        ⟨⟨false,48⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,27⟩⟩], [
        ⟨⟨false,1634541565117⟩,⟨false,1634746555500⟩⟩,
        ⟨⟨true,106411413899⟩,⟨true,106326208365⟩⟩, ⟨⟨false,8683127224⟩,⟨false,8697061561⟩⟩,
        ⟨⟨true,782846017⟩,⟨true,780904974⟩⟩, ⟨⟨false,74141750⟩,⟨false,74404685⟩⟩,
        ⟨⟨true,7325116⟩,⟨true,7290047⟩⟩, ⟨⟨false,734582⟩,⟨false,739255⟩⟩,
        ⟨⟨true,76027⟩,⟨true,75348⟩⟩, ⟨⟨false,7809⟩,⟨false,7969⟩⟩, ⟨⟨true,890⟩,⟨true,789⟩⟩,
        ⟨⟨false,49⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,26⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2069690474000⟩,⟨false,2069936772740⟩⟩, [
        ⟨⟨false,2065139174010⟩,⟨false,2065388956458⟩⟩,
        ⟨⟨true,94515885298⟩,⟨true,94408967666⟩⟩, ⟨⟨false,9072802682⟩,⟨false,9088001298⟩⟩,
        ⟨⟨true,761082478⟩,⟨true,759049767⟩⟩, ⟨⟨false,74602254⟩,⟨false,74871073⟩⟩,
        ⟨⟨true,7247754⟩,⟨true,7212346⟩⟩, ⟨⟨false,732596⟩,⟨false,737314⟩⟩,
        ⟨⟨true,75530⟩,⟨true,74807⟩⟩, ⟨⟨false,7753⟩,⟨false,7959⟩⟩, ⟨⟨true,901⟩,⟨true,750⟩⟩,
        ⟨⟨false,32⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,59⟩⟩], [
        ⟨⟨false,2069690474000⟩,⟨false,2069936772740⟩⟩,
        ⟨⟨true,94897001103⟩,⟨true,94789728497⟩⟩, ⟨⟨false,9110223955⟩,⟨false,9125500729⟩⟩,
        ⟨⟨true,764712961⟩,⟨true,762668162⟩⟩, ⟨⟨false,74969853⟩,⟨false,75240389⟩⟩,
        ⟨⟨true,7285560⟩,⟨true,7249918⟩⟩, ⟨⟨false,736515⟩,⟨false,741262⟩⟩,
        ⟨⟨true,75949⟩,⟨true,75221⟩⟩, ⟨⟨false,7796⟩,⟨false,8004⟩⟩, ⟨⟨true,906⟩,⟨true,757⟩⟩,
        ⟨⟨false,33⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,58⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2318776895963⟩,⟨false,2319082442930⟩⟩, [
        ⟨⟨false,2313295469706⟩,⟨false,2313605163139⟩⟩,
        ⟨⟨true,73473589360⟩,⟨true,73351514783⟩⟩, ⟨⟨false,10927417066⟩,⟨false,10944554292⟩⟩,
        ⟨⟨true,591651222⟩,⟨true,589373970⟩⟩, ⟨⟨false,90582665⟩,⟨false,90888622⟩⟩,
        ⟨⟨true,5698083⟩,⟨true,5657327⟩⟩, ⟨⟨false,886438⟩,⟨false,891921⟩⟩,
        ⟨⟨true,59969⟩,⟨true,59113⟩⟩, ⟨⟨false,9338⟩,⟨false,9594⟩⟩, ⟨⟨true,759⟩,⟨true,558⟩⟩,
        ⟨⟨false,28⟩,⟨false,223⟩⟩, ⟨⟨true,102⟩,⟨false,91⟩⟩], [
        ⟨⟨false,2318776895963⟩,⟨false,2319082442930⟩⟩,
        ⟨⟨true,73769717849⟩,⟨true,73647320692⟩⟩, ⟨⟨false,10972859472⟩,⟨false,10990070190⟩⟩,
        ⟨⟨true,594503985⟩,⟨true,592213827⟩⟩, ⟨⟨false,91027471⟩,⟨false,91335357⟩⟩,
        ⟨⟨true,5728070⟩,⟨true,5687047⟩⟩, ⟨⟨false,891160⟩,⟨false,896679⟩⟩,
        ⟨⟨true,60302⟩,⟨true,59442⟩⟩, ⟨⟨false,9390⟩,⟨false,9650⟩⟩, ⟨⟨true,762⟩,⟨true,564⟩⟩,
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
    ⟨true, ⟨⟨false,1999097115664⟩,⟨false,1999761950552⟩⟩, [
        ⟨⟨false,1990431828045⟩,⟨false,1991092280745⟩⟩,
        ⟨⟨true,182752333744⟩,⟨true,182575172213⟩⟩,
        ⟨⟨false,17277182131⟩,⟨false,17308872575⟩⟩, ⟨⟨true,1684595731⟩,⟨true,1679719532⟩⟩,
        ⟨⟨false,167084114⟩,⟨false,167780597⟩⟩, ⟨⟨true,17035669⟩,⟨true,16940236⟩⟩,
        ⟨⟨false,1744851⟩,⟨false,1757624⟩⟩, ⟨⟨true,183774⟩,⟨true,182064⟩⟩,
        ⟨⟨false,19191⟩,⟨false,19443⟩⟩, ⟨⟨true,2093⟩,⟨true,2025⟩⟩,
        ⟨⟨false,197⟩,⟨false,247⟩⟩, ⟨⟨true,52⟩,⟨true,2⟩⟩], [
        ⟨⟨false,1999097115664⟩,⟨false,1999761950552⟩⟩,
        ⟨⟨true,183596187530⟩,⟨true,183417730417⟩⟩,
        ⟨⟨false,17361002464⟩,⟨false,17392923176⟩⟩, ⟨⟨true,1693130187⟩,⟨true,1688218836⟩⟩,
        ⟨⟨false,167959653⟩,⟨false,168661136⟩⟩, ⟨⟨true,17127731⟩,⟨true,17031609⟩⟩,
        ⟨⟨false,1754489⟩,⟨false,1767355⟩⟩, ⟨⟨true,184812⟩,⟨true,183091⟩⟩,
        ⟨⟨false,19303⟩,⟨false,19552⟩⟩, ⟨⟨true,2104⟩,⟨true,2035⟩⟩,
        ⟨⟨false,198⟩,⟨false,248⟩⟩, ⟨⟨true,52⟩,⟨true,3⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,2888089319115⟩,⟨false,2889005157796⟩⟩, [
        ⟨⟨false,2878781540572⟩,⟨false,2879691858961⟩⟩,
        ⟨⟨true,213233741830⟩,⟨true,212991459723⟩⟩,
        ⟨⟨false,18559407493⟩,⟨false,18597442305⟩⟩, ⟨⟨true,1744244916⟩,⟨true,1738878937⟩⟩,
        ⟨⟨false,169954927⟩,⟨false,170687257⟩⟩, ⟨⟨true,17182133⟩,⟨true,17084127⟩⟩,
        ⟨⟨false,1752214⟩,⟨false,1765198⟩⟩, ⟨⟨true,184194⟩,⟨true,182430⟩⟩,
        ⟨⟨false,19192⟩,⟨false,19492⟩⟩, ⟨⟨true,2125⟩,⟨true,2009⟩⟩,
        ⟨⟨false,181⟩,⟨false,279⟩⟩, ⟨⟨true,84⟩,⟨false,14⟩⟩], [
        ⟨⟨false,2888089319115⟩,⟨false,2889005157796⟩⟩,
        ⟨⟨true,214107388308⟩,⟨true,213863665807⟩⟩,
        ⟨⟨false,18644666864⟩,⟨false,18682944467⟩⟩, ⟨⟨true,1752852490⟩,⟨true,1747450396⟩⟩,
        ⟨⟨false,170834169⟩,⟨false,171571564⟩⟩, ⟨⟨true,17274395⟩,⟨true,17175693⟩⟩,
        ⟨⟨false,1761862⟩,⟨false,1774943⟩⟩, ⟨⟨true,185232⟩,⟨true,183458⟩⟩,
        ⟨⟨false,19304⟩,⟨false,19601⟩⟩, ⟨⟨true,2136⟩,⟨true,2019⟩⟩,
        ⟨⟨false,182⟩,⟨false,280⟩⟩, ⟨⟨true,84⟩,⟨false,13⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,3239253281056⟩,⟨false,3240288318993⟩⟩, [
        ⟨⟨false,3229795898946⟩,⟨false,3230825584728⟩⟩,
        ⟨⟨true,204825173172⟩,⟨true,204560480924⟩⟩,
        ⟨⟨false,18857806352⟩,⟨false,18896842741⟩⟩, ⟨⟨true,1731895178⟩,⟨true,1726463557⟩⟩,
        ⟨⟨false,170509881⟩,⟨false,171247026⟩⟩, ⟨⟨true,17155913⟩,⟨true,17057526⟩⟩,
        ⟨⟨false,1753480⟩,⟨false,1766526⟩⟩, ⟨⟨true,184148⟩,⟨true,182336⟩⟩,
        ⟨⟨false,19177⟩,⟨false,19525⟩⟩, ⟨⟨true,2141⟩,⟨true,1977⟩⟩,
        ⟨⟨false,165⟩,⟨false,311⟩⟩, ⟨⟨true,100⟩,⟨false,46⟩⟩], [
        ⟨⟨false,3239253281056⟩,⟨false,3240288318993⟩⟩,
        ⟨⟨true,205692614727⟩,⟨true,205426502777⟩⟩,
        ⟨⟨false,18943344907⟩,⟨false,18982623400⟩⟩, ⟨⟨true,1740489581⟩,⟨true,1735021760⟩⟩,
        ⟨⟨false,171389767⟩,⟨false,172131987⟩⟩, ⟨⟨true,17248141⟩,⟨true,17149061⟩⟩,
        ⟨⟨false,1763130⟩,⟨false,1776273⟩⟩, ⟨⟨true,185186⟩,⟨true,183364⟩⟩,
        ⟨⟨false,19289⟩,⟨false,19634⟩⟩, ⟨⟨true,2152⟩,⟨true,1987⟩⟩,
        ⟨⟨false,166⟩,⟨false,312⟩⟩, ⟨⟨true,100⟩,⟨false,45⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,3362466218455⟩,⟨false,3363567988866⟩⟩, [
        ⟨⟨false,3352567917412⟩,⟨false,3353664722827⟩⟩,
        ⟨⟨true,194640181099⟩,⟨true,194368093441⟩⟩,
        ⟨⟨false,19736862102⟩,⟨false,19777018324⟩⟩, ⟨⟨true,1653063650⟩,⟨true,1647507213⟩⟩,
        ⟨⟨false,177831093⟩,⟨false,178583477⟩⟩, ⟨⟨true,16454676⟩,⟨true,16354122⟩⟩,
        ⟨⟨false,1822446⟩,⟨false,1835822⟩⟩, ⟨⟨true,177226⟩,⟨true,175339⟩⟩,
        ⟨⟨false,19867⟩,⟨false,20263⟩⟩, ⟨⟨true,2090⟩,⟨true,1877⟩⟩,
        ⟨⟨false,152⟩,⟨false,346⟩⟩, ⟨⟨true,116⟩,⟨false,78⟩⟩], [
        ⟨⟨false,3362466218455⟩,⟨false,3363567988866⟩⟩,
        ⟨⟨true,195468084604⟩,⟨true,195194583552⟩⟩,
        ⟨⟨false,19826073975⟩,⟨false,19866471806⟩⟩, ⟨⟨true,1661306006⟩,⟨true,1655713400⟩⟩,
        ⟨⟨false,178745615⟩,⟨false,179503115⟩⟩, ⟨⟨true,16543418⟩,⟨true,16442163⟩⟩,
        ⟨⟨false,1832455⟩,⟨false,1845927⟩⟩, ⟨⟨true,178226⟩,⟨true,176330⟩⟩,
        ⟨⟨false,19982⟩,⟨false,20376⟩⟩, ⟨⟨true,2100⟩,⟨true,1887⟩⟩,
        ⟨⟨false,153⟩,⟨false,347⟩⟩, ⟨⟨true,116⟩,⟨false,77⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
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
        (hz : (⟨⟨false,807453851648⟩,⟨false,816043786240⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 1 bands d0 d1 θ :=
    enclose (p := 1) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,807453851648⟩,⟨false,816043786240⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z74B0
