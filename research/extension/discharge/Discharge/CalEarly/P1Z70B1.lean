import Discharge.CalEarly.P1Z70D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z70B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P1Z70D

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

private def midA : Iv := ⟨⟨false,7430645786069⟩,⟨false,7432276673365⟩⟩
private def halfA : Iv := ⟨⟨false,3668028147361⟩,⟨false,3668048046259⟩⟩
private def midB : Iv := ⟨⟨false,14900160446047⟩,⟨false,14901850316591⟩⟩
private def halfB : Iv := ⟨⟨false,3801486512613⟩,⟨false,3801525596970⟩⟩
private def midDiff : Iv := ⟨⟨true,7469573643227⟩,⟨true,7469514659976⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3710462715241⟩,⟨true,3710429216124⟩⟩,
    ⟨⟨false,128647552449⟩,⟨false,128647598655⟩⟩, ⟨⟨false,445842779⟩,⟨false,445934850⟩⟩,
    ⟨⟨true,20136027⟩,⟨true,20135005⟩⟩, ⟨⟨true,493557⟩,⟨true,493466⟩⟩,
    ⟨⟨false,23581⟩,⟨false,23588⟩⟩, ⟨⟨false,538⟩,⟨false,542⟩⟩, ⟨⟨true,15⟩,⟨true,13⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3710430058058⟩,⟨false,3710461887137⟩⟩,
    ⟨⟨false,129447541429⟩,⟨false,129447893736⟩⟩, ⟨⟨false,828521516⟩,⟨false,828601241⟩⟩,
    ⟨⟨true,15615443⟩,⟨true,15614602⟩⟩, ⟨⟨true,779945⟩,⟨true,779888⟩⟩,
    ⟨⟨false,14819⟩,⟨false,14824⟩⟩, ⟨⟨false,823⟩,⟨false,826⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,952747858723⟩,⟨false,952905528937⟩⟩, [
        ⟨⟨false,948844549299⟩,⟨false,949005997055⟩⟩,
        ⟨⟨true,84517929591⟩,⟨true,84466219776⟩⟩, ⟨⟨false,7779672299⟩,⟨false,7789917112⟩⟩,
        ⟨⟨true,740140720⟩,⟨true,738492611⟩⟩, ⟨⟨false,71946186⟩,⟨false,72186658⟩⟩,
        ⟨⟨true,7197584⟩,⟨true,7164279⟩⟩, ⟨⟨false,726507⟩,⟨false,730999⟩⟩,
        ⟨⟨true,75400⟩,⟨true,74775⟩⟩, ⟨⟨false,7780⟩,⟨false,7890⟩⟩, ⟨⟨true,854⟩,⟨true,799⟩⟩,
        ⟨⟨false,64⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,10⟩⟩], [
        ⟨⟨false,952747858723⟩,⟨false,952905528937⟩⟩,
        ⟨⟨true,84888645090⟩,⟨true,84836619189⟩⟩, ⟨⟨false,7815762067⟩,⟨false,7826076268⟩⟩,
        ⟨⟨true,743746282⟩,⟨true,742086786⟩⟩, ⟨⟨false,72310706⟩,⟨false,72552852⟩⟩,
        ⟨⟨true,7235350⟩,⟨true,7201809⟩⟩, ⟨⟨false,730419⟩,⟨false,734944⟩⟩,
        ⟨⟨true,75816⟩,⟨true,75188⟩⟩, ⟨⟨false,7824⟩,⟨false,7933⟩⟩, ⟨⟨true,858⟩,⟨true,807⟩⟩,
        ⟨⟨false,65⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,10⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1633263922755⟩,⟨false,1633468669293⟩⟩, [
        ⟨⟨false,1628928095963⟩,⟨false,1629136222140⟩⟩,
        ⟨⟨true,105963404975⟩,⟨true,105878978307⟩⟩, ⟨⟨false,8642862578⟩,⟨false,8656671046⟩⟩,
        ⟨⟨true,779050798⟩,⟨true,777127546⟩⟩, ⟨⟨false,73777817⟩,⟨false,74038368⟩⟩,
        ⟨⟨true,7289083⟩,⟨true,7254327⟩⟩, ⟨⟨false,731031⟩,⟨false,735659⟩⟩,
        ⟨⟨true,75664⟩,⟨true,74990⟩⟩, ⟨⟨false,7773⟩,⟨false,7931⟩⟩, ⟨⟨true,886⟩,⟨true,783⟩⟩,
        ⟨⟨false,48⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,26⟩⟩], [
        ⟨⟨false,1633263922755⟩,⟨false,1633468669293⟩⟩,
        ⟨⟨true,106353555129⟩,⟨true,106268738256⟩⟩, ⟨⟨false,8679870356⟩,⟨false,8693755008⟩⟩,
        ⟨⟨true,782702043⟩,⟨true,780766871⟩⟩, ⟨⟨false,74144615⟩,⟨false,74406878⟩⟩,
        ⟨⟨true,7326967⟩,⟨true,7291976⟩⟩, ⟨⟨false,734950⟩,⟨false,739610⟩⟩,
        ⟨⟨true,76080⟩,⟨true,75403⟩⟩, ⟨⟨false,7817⟩,⟨false,7974⟩⟩, ⟨⟨true,890⟩,⟨true,791⟩⟩,
        ⟨⟨false,49⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,26⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2068555010406⟩,⟨false,2068800975967⟩⟩, [
        ⟨⟨false,2064005573922⟩,⟨false,2064255014095⟩⟩,
        ⟨⟨true,94465207695⟩,⟨true,94358751886⟩⟩, ⟨⟨false,9069110977⟩,⟨false,9084256744⟩⟩,
        ⟨⟨true,760963940⟩,⟨true,758937345⟩⟩, ⟨⟨false,74603357⟩,⟨false,74871483⟩⟩,
        ⟨⟨true,7249671⟩,⟨true,7214345⟩⟩, ⟨⟨false,732956⟩,⟨false,737657⟩⟩,
        ⟨⟨true,75586⟩,⟨true,74864⟩⟩, ⟨⟨false,7760⟩,⟨false,7966⟩⟩, ⟨⟨true,902⟩,⟨true,751⟩⟩,
        ⟨⟨false,32⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,58⟩⟩], [
        ⟨⟨false,2068555010406⟩,⟨false,2068800975967⟩⟩,
        ⟨⟨true,94846266094⟩,⟨true,94739455144⟩⟩, ⟨⟨false,9106532705⟩,⟨false,9121756570⟩⟩,
        ⟨⟨true,764595402⟩,⟨true,762556731⟩⟩, ⟨⟨false,74971130⟩,⟨false,75240981⟩⟩,
        ⟨⟨true,7287508⟩,⟨true,7251944⟩⟩, ⟨⟨false,736875⟩,⟨false,741612⟩⟩,
        ⟨⟨true,76002⟩,⟨true,75277⟩⟩, ⟨⟨false,7804⟩,⟨false,8009⟩⟩, ⟨⟨true,906⟩,⟨true,759⟩⟩,
        ⟨⟨false,33⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,58⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2317900173552⟩,⟨false,2318205371648⟩⟩, [
        ⟨⟨false,2312420189002⟩,⟨false,2312729521198⟩⟩,
        ⟨⟨true,73407386397⟩,⟨true,73285800695⟩⟩, ⟨⟨false,10924575672⟩,⟨false,10941653651⟩⟩,
        ⟨⟨true,591499388⟩,⟨true,589228990⟩⟩, ⟨⟨false,90582918⟩,⟨false,90888095⟩⟩,
        ⟨⟨true,5700459⟩,⟨true,5659794⟩⟩, ⟨⟨false,886716⟩,⟨false,892181⟩⟩,
        ⟨⟨true,60034⟩,⟨true,59183⟩⟩, ⟨⟨false,9343⟩,⟨false,9601⟩⟩, ⟨⟨true,759⟩,⟨true,560⟩⟩,
        ⟨⟨false,28⟩,⟨false,223⟩⟩, ⟨⟨true,102⟩,⟨false,90⟩⟩], [
        ⟨⟨false,2317900173552⟩,⟨false,2318205371648⟩⟩,
        ⟨⟨true,73703441110⟩,⟨true,73581532593⟩⟩, ⟨⟨false,10970018081⟩,⟨false,10987169477⟩⟩,
        ⟨⟨true,594353359⟩,⟨true,592070075⟩⟩, ⟨⟨false,91027857⟩,⟨false,91334974⟩⟩,
        ⟨⟨true,5730482⟩,⟨true,5689549⟩⟩, ⟨⟨false,891441⟩,⟨false,896945⟩⟩,
        ⟨⟨true,60367⟩,⟨true,59513⟩⟩, ⟨⟨false,9397⟩,⟨false,9652⟩⟩, ⟨⟨true,762⟩,⟨true,566⟩⟩,
        ⟨⟨false,29⟩,⟨false,223⟩⟩, ⟨⟨true,102⟩,⟨false,90⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
    ⟨true, ⟨⟨false,1996608375863⟩,⟨false,1997271493213⟩⟩, [
        ⟨⟨false,1987960102475⟩,⟨false,1988618850922⟩⟩,
        ⟨⟨true,182457238658⟩,⟨true,182280492560⟩⟩,
        ⟨⟨false,17243287604⟩,⟨false,17274901721⟩⟩, ⟨⟨true,1680737395⟩,⟨true,1675873739⟩⟩,
        ⟨⟨false,166649419⟩,⟨false,167343972⟩⟩, ⟨⟨true,16986222⟩,⟨true,16891076⟩⟩,
        ⟨⟨false,1739280⟩,⟨false,1752007⟩⟩, ⟨⟨true,183132⟩,⟨true,181433⟩⟩,
        ⟨⟨false,19120⟩,⟨false,19370⟩⟩, ⟨⟨true,2086⟩,⟨true,2015⟩⟩,
        ⟨⟨false,195⟩,⟨false,246⟩⟩, ⟨⟨true,52⟩,⟨true,2⟩⟩], [
        ⟨⟨false,1996608375863⟩,⟨false,1997271493213⟩⟩,
        ⟨⟨true,183299158532⟩,⟨true,183121120266⟩⟩,
        ⟨⟨false,17326889729⟩,⟨false,17358733467⟩⟩, ⟨⟨true,1689247075⟩,⟨true,1684348357⟩⟩,
        ⟨⟨false,167522160⟩,⟨false,168221696⟩⟩, ⟨⟨true,17077960⟩,⟨true,16982134⟩⟩,
        ⟨⟨false,1748880⟩,⟨false,1761708⟩⟩, ⟨⟨true,184169⟩,⟨true,182454⟩⟩,
        ⟨⟨false,19229⟩,⟨false,19480⟩⟩, ⟨⟨true,2096⟩,⟨true,2027⟩⟩,
        ⟨⟨false,197⟩,⟨false,247⟩⟩, ⟨⟨true,52⟩,⟨true,2⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,2885191599423⟩,⟨false,2886105170149⟩⟩, [
        ⟨⟨false,2875902151487⟩,⟨false,2876810216775⟩⟩,
        ⟨⟨true,212894671239⟩,⟨true,212652899903⟩⟩,
        ⟨⟨false,18522886462⟩,⟨false,18560833926⟩⟩, ⟨⟨true,1740230919⟩,⟨true,1734878584⟩⟩,
        ⟨⟨false,169511160⟩,⟨false,170241460⟩⟩, ⟨⟨true,17132148⟩,⟨true,17034434⟩⟩,
        ⟨⟨false,1746610⟩,⟨false,1759550⟩⟩, ⟨⟨true,183550⟩,⟨true,181798⟩⟩,
        ⟨⟨false,19121⟩,⟨false,19419⟩⟩, ⟨⟨true,2118⟩,⟨true,1999⟩⟩,
        ⟨⟨false,179⟩,⟨false,278⟩⟩, ⟨⟨true,84⟩,⟨false,14⟩⟩], [
        ⟨⟨false,2885191599423⟩,⟨false,2886105170149⟩⟩,
        ⟨⟨true,213766306032⟩,⟨true,213523098024⟩⟩,
        ⟨⟨false,18607923079⟩,⟨false,18646112647⟩⟩, ⟨⟨true,1748813448⟩,⟨true,1743425092⟩⟩,
        ⟨⟨false,170387583⟩,⟨false,171122940⟩⟩, ⟨⟨true,17224080⟩,⟨true,17125684⟩⟩,
        ⟨⟨false,1756221⟩,⟨false,1769260⟩⟩, ⟨⟨true,184588⟩,⟨true,182819⟩⟩,
        ⟨⟨false,19230⟩,⟨false,19529⟩⟩, ⟨⟨true,2128⟩,⟨true,2011⟩⟩,
        ⟨⟨false,181⟩,⟨false,279⟩⟩, ⟨⟨true,84⟩,⟨false,14⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,3236475809513⟩,⟨false,3237508428074⟩⟩, [
        ⟨⟨false,3227036428922⟩,⟨false,3228063710582⟩⟩,
        ⟨⟨true,204471725615⟩,⟨true,204207552177⟩⟩,
        ⟨⟨false,18821942457⟩,⟨false,18860891859⟩⟩, ⟨⟨true,1727847793⟩,⟨true,1722429712⟩⟩,
        ⟨⟨false,170067892⟩,⟨false,170803016⟩⟩, ⟨⟨true,17105828⟩,⟨true,17007737⟩⟩,
        ⟨⟨false,1747880⟩,⟨false,1760885⟩⟩, ⟨⟨true,183504⟩,⟨true,181704⟩⟩,
        ⟨⟨false,19106⟩,⟨false,19452⟩⟩, ⟨⟨true,2134⟩,⟨true,1967⟩⟩,
        ⟨⟨false,163⟩,⟨false,310⟩⟩, ⟨⟨true,100⟩,⟨false,46⟩⟩], [
        ⟨⟨false,3236475809513⟩,⟨false,3237508428074⟩⟩,
        ⟨⟨true,205337138731⟩,⟨true,205071549356⟩⟩,
        ⟨⟨false,18907259149⟩,⟨false,18946449972⟩⟩, ⟨⟨true,1736417099⟩,⟨true,1730962919⟩⟩,
        ⟨⟨false,170944960⟩,⟨false,171685150⟩⟩, ⟨⟨true,17197726⟩,⟨true,17098955⟩⟩,
        ⟨⟨false,1757493⟩,⟨false,1770597⟩⟩, ⟨⟨true,184542⟩,⟨true,182725⟩⟩,
        ⟨⟨false,19215⟩,⟨false,19562⟩⟩, ⟨⟨true,2144⟩,⟨true,1979⟩⟩,
        ⟨⟨false,165⟩,⟨false,311⟩⟩, ⟨⟨true,100⟩,⟨false,46⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,3359831991015⟩,⟨false,3360931338169⟩⟩, [
        ⟨⟨false,3349950859684⟩,⟨false,3351045257417⟩⟩,
        ⟨⟨true,194271079328⟩,⟨true,193999504054⟩⟩,
        ⟨⟨false,19702656320⟩,⟨false,19742726716⟩⟩, ⟨⟨true,1648842169⟩,⟨true,1643299122⟩⟩,
        ⟨⟨false,177407454⟩,⟨false,178157848⟩⟩, ⟨⟨true,16402634⟩,⟨true,16302377⟩⟩,
        ⟨⟨false,1817059⟩,⟨false,1830392⟩⟩, ⟨⟨true,176558⟩,⟨true,174685⟩⟩,
        ⟨⟨false,19797⟩,⟨false,20194⟩⟩, ⟨⟨true,2082⟩,⟨true,1867⟩⟩,
        ⟨⟨false,150⟩,⟨false,345⟩⟩, ⟨⟨true,116⟩,⟨false,78⟩⟩], [
        ⟨⟨false,3359831991015⟩,⟨false,3360931338169⟩⟩,
        ⟨⟨true,195096867054⟩,⟨true,194823882164⟩⟩,
        ⟨⟨false,19791655539⟩,⟨false,19831966858⟩⟩, ⟨⟨true,1657058448⟩,⟨true,1651479329⟩⟩,
        ⟨⟨false,178319266⟩,⟨false,179074757⟩⟩, ⟨⟨true,16491038⟩,⟨true,16390086⟩⟩,
        ⟨⟨false,1827029⟩,⟨false,1840464⟩⟩, ⟨⟨true,177561⟩,⟨true,175666⟩⟩,
        ⟨⟨false,19909⟩,⟨false,20308⟩⟩, ⟨⟨true,2092⟩,⟨true,1879⟩⟩,
        ⟨⟨false,152⟩,⟨false,347⟩⟩, ⟨⟨true,116⟩,⟨false,78⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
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
        (hz : (⟨⟨false,747324309504⟩,⟨false,755914244096⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 1 bands d0 d1 θ :=
    enclose (p := 1) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,747324309504⟩,⟨false,755914244096⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z70B1
