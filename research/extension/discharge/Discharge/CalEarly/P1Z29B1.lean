import Discharge.CalEarly.P1Z29D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z29B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P1Z29D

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

private def midA : Iv := ⟨⟨false,7233371752806⟩,⟨false,7236632583782⟩⟩
private def halfA : Iv := ⟨⟨false,3665652304901⟩,⟨false,3665691627048⟩⟩
private def midB : Iv := ⟨⟨false,14695811081620⟩,⟨false,14699188960970⟩⟩
private def halfB : Iv := ⟨⟨false,3796787023909⟩,⟨false,3796864750144⟩⟩
private def midDiff : Iv := ⟨⟨true,7462556377191⟩,⟨true,7462439328813⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3706673304270⟩,⟨true,3706610701596⟩⟩,
    ⟨⟨false,128642231628⟩,⟨false,128642320104⟩⟩, ⟨⟨false,434745834⟩,⟨false,434929632⟩⟩,
    ⟨⟨true,20258372⟩,⟨true,20256342⟩⟩, ⟨⟨true,483346⟩,⟨true,483170⟩⟩,
    ⟨⟨false,23854⟩,⟨false,23863⟩⟩, ⟨⟨false,529⟩,⟨false,532⟩⟩, ⟨⟨true,16⟩,⟨true,14⟩⟩,
    ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3706609511518⟩,⟨false,3706674549671⟩⟩,
    ⟨⟨false,129405598309⟩,⟨false,129406292754⟩⟩, ⟨⟨false,818899507⟩,⟨false,819058762⟩⟩,
    ⟨⟨true,15714399⟩,⟨true,15712739⟩⟩, ⟨⟨true,773767⟩,⟨true,773659⟩⟩,
    ⟨⟨false,14984⟩,⟨false,14991⟩⟩, ⟨⟨false,814⟩,⟨false,817⟩⟩, ⟨⟨true,10⟩,⟨true,8⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,935290541468⟩,⟨false,935591040182⟩⟩, [
        ⟨⟨false,931461275791⟩,⟨false,931767067370⟩⟩,
        ⟨⟨true,82953136954⟩,⟨true,82864845401⟩⟩, ⟨⟨false,7627732953⟩,⟨false,7643368726⟩⟩,
        ⟨⟨true,726042324⟩,⟨true,723705439⟩⟩, ⟨⟨false,70475763⟩,⟨false,70799451⟩⟩,
        ⟨⟨true,7058520⟩,⟨true,7015410⟩⟩, ⟨⟨false,711206⟩,⟨false,716844⟩⟩,
        ⟨⟨true,73937⟩,⟨true,73189⟩⟩, ⟨⟨false,7612⟩,⟨false,7739⟩⟩, ⟨⟨true,835⟩,⟨true,782⟩⟩,
        ⟨⟨false,63⟩,⟨false,112⟩⟩, ⟨⟨true,39⟩,⟨false,11⟩⟩], [
        ⟨⟨false,935290541468⟩,⟨false,935591040182⟩⟩,
        ⟨⟨true,83316587125⟩,⟨true,83228031006⟩⟩, ⟨⟨false,7663104383⟩,⟨false,7678813662⟩⟩,
        ⟨⟨true,729576337⟩,⟨true,727226807⟩⟩, ⟨⟨false,70832792⟩,⟨false,71158365⟩⟩,
        ⟨⟨true,7095533⟩,⟨true,7052159⟩⟩, ⟨⟨false,715037⟩,⟨false,720707⟩⟩,
        ⟨⟨true,74348⟩,⟨true,73589⟩⟩, ⟨⟨false,7655⟩,⟨false,7780⟩⟩, ⟨⟨true,838⟩,⟨true,787⟩⟩,
        ⟨⟨false,64⟩,⟨false,113⟩⟩, ⟨⟨true,39⟩,⟨false,11⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1611402014013⟩,⟨false,1611783535322⟩⟩, [
        ⟨⟨false,1607143706860⟩,⟨false,1607530918202⟩⟩,
        ⟨⟨true,104233759484⟩,⟨true,104093912814⟩⟩, ⟨⟨false,8482608274⟩,⟨false,8502953071⟩⟩,
        ⟨⟨true,764621951⟩,⟨true,761942175⟩⟩, ⟨⟨false,72287621⟩,⟨false,72635366⟩⟩,
        ⟨⟨true,7149244⟩,⟨true,7104454⟩⟩, ⟨⟨false,715679⟩,⟨false,721464⟩⟩,
        ⟨⟨true,74198⟩,⟨true,73402⟩⟩, ⟨⟨false,7605⟩,⟨false,7780⟩⟩, ⟨⟨true,867⟩,⟨true,766⟩⟩,
        ⟨⟨false,47⟩,⟨false,144⟩⟩, ⟨⟨true,71⟩,⟨false,27⟩⟩], [
        ⟨⟨false,1611402014013⟩,⟨false,1611783535322⟩⟩,
        ⟨⟨true,104616456371⟩,⟨true,104476282292⟩⟩, ⟨⟨false,8518888843⟩,⟨false,8539313884⟩⟩,
        ⟨⟨true,768201215⟩,⟨true,765508237⟩⟩, ⟨⟨false,72646903⟩,⟨false,72996573⟩⟩,
        ⟨⟨true,7186377⟩,⟨true,7141315⟩⟩, ⟨⟨false,719514⟩,⟨false,725335⟩⟩,
        ⟨⟨true,74610⟩,⟨true,73802⟩⟩, ⟨⟨false,7648⟩,⟨false,7821⟩⟩, ⟨⟨true,870⟩,⟨true,771⟩⟩,
        ⟨⟨false,48⟩,⟨false,145⟩⟩, ⟨⟨true,71⟩,⟨false,27⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2049137112325⟩,⟨false,2049578782568⟩⟩, [
        ⟨⟨false,2044663217150⟩,⟨false,2045110960779⟩⟩,
        ⟨⟨true,92653952209⟩,⟨true,92479734388⟩⟩, ⟨⟨false,8912191167⟩,⟨false,8934537086⟩⟩,
        ⟨⟨true,746388784⟩,⟨true,743568658⟩⟩, ⟨⟨false,73119863⟩,⟨false,73477289⟩⟩,
        ⟨⟨true,7109520⟩,⟨true,7064034⟩⟩, ⟨⟨false,717618⟩,⟨false,723486⟩⟩,
        ⟨⟨true,74120⟩,⟨true,73274⟩⟩, ⟨⟨false,7592⟩,⟨false,7815⟩⟩, ⟨⟨true,883⟩,⟨true,734⟩⟩,
        ⟨⟨false,31⟩,⟨false,176⟩⟩, ⟨⟨true,87⟩,⟨false,59⟩⟩], [
        ⟨⟨false,2049137112325⟩,⟨false,2049578782568⟩⟩,
        ⟨⟨true,93027472171⟩,⟨true,92852967470⟩⟩, ⟨⟨false,8948889530⟩,⟨false,8971317677⟩⟩,
        ⟨⟨true,749948087⟩,⟨true,747114581⟩⟩, ⟨⟨false,73480130⟩,⟨false,73839492⟩⟩,
        ⟨⟨true,7146602⟩,⟨true,7100845⟩⟩, ⟨⟨false,721456⟩,⟨false,727359⟩⟩,
        ⟨⟨true,74531⟩,⟨true,73674⟩⟩, ⟨⟨false,7635⟩,⟨false,7856⟩⟩, ⟨⟨true,886⟩,⟨true,739⟩⟩,
        ⟨⟨false,32⟩,⟨false,177⟩⟩, ⟨⟨true,87⟩,⟨false,59⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2302954978162⟩,⟨false,2303493247088⟩⟩, [
        ⟨⟨false,2297532679701⟩,⟨false,2298078105920⟩⟩,
        ⟨⟨true,71211547588⟩,⟨true,71011893535⟩⟩, ⟨⟨false,10802129228⟩,⟨false,10827875304⟩⟩,
        ⟨⟨true,573731349⟩,⟨true,570482644⟩⟩, ⟨⟨false,89403670⟩,⟨false,89820207⟩⟩,
        ⟨⟨true,5530612⟩,⟨true,5477217⟩⟩, ⟨⟨false,874337⟩,⟨false,881265⟩⟩,
        ⟨⟨true,58269⟩,⟨true,57262⟩⟩, ⟨⟨false,9206⟩,⟨false,9485⟩⟩, ⟨⟨true,737⟩,⟨true,539⟩⟩,
        ⟨⟨false,28⟩,⟨false,221⟩⟩, ⟨⟨true,103⟩,⟨false,91⟩⟩], [
        ⟨⟨false,2302954978162⟩,⟨false,2303493247088⟩⟩,
        ⟨⟨true,71498411293⟩,⟨true,71298514873⟩⟩, ⟨⟨false,10847005696⟩,⟨false,10872830511⟩⟩,
        ⟨⟨true,576497821⟩,⟨true,573234544⟩⟩, ⟨⟨false,89842628⟩,⟨false,90261374⟩⟩,
        ⟨⟨true,5559728⟩,⟨true,5506017⟩⟩, ⟨⟨false,878994⟩,⟨false,885963⟩⟩,
        ⟨⟨true,58593⟩,⟨true,57574⟩⟩, ⟨⟨false,9256⟩,⟨false,9534⟩⟩, ⟨⟨true,739⟩,⟨true,544⟩⟩,
        ⟨⟨false,29⟩,⟨false,222⟩⟩, ⟨⟨true,103⟩,⟨false,91⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
    ⟨true, ⟨⟨false,1954181722137⟩,⟨false,1955169009394⟩⟩, [
        ⟨⟨false,1945732842717⟩,⟨false,1946719821149⟩⟩,
        ⟨⟨true,178440260965⟩,⟨true,178176629204⟩⟩,
        ⟨⟨false,16834925564⟩,⟨false,16879667711⟩⟩, ⟨⟨true,1640979846⟩,⟨true,1634400149⟩⟩,
        ⟨⟨false,162363544⟩,⟨false,163269540⟩⟩, ⟨⟨true,16562129⟩,⟨true,16441663⟩⟩,
        ⟨⟨false,1691576⟩,⟨false,1707293⟩⟩, ⟨⟨true,178366⟩,⟨true,176320⟩⟩,
        ⟨⟨false,18563⟩,⟨false,18859⟩⟩, ⟨⟨true,2030⟩,⟨true,1956⟩⟩,
        ⟨⟨false,189⟩,⟨false,240⟩⟩, ⟨⟨true,51⟩,⟨true,2⟩⟩], [
        ⟨⟨false,1954181722137⟩,⟨false,1955169009394⟩⟩,
        ⟨⟨true,179261746246⟩,⟨true,178996965765⟩⟩,
        ⟨⟨false,16916427389⟩,⟨false,16961407907⟩⟩, ⟨⟨true,1649272047⟩,⟨true,1642654244⟩⟩,
        ⟨⟨false,163212847⟩,⟨false,164124355⟩⟩, ⟨⟨true,16651433⟩,⟨true,16530205⟩⟩,
        ⟨⟨false,1700907⟩,⟨false,1716725⟩⟩, ⟨⟨true,179375⟩,⟨true,177310⟩⟩,
        ⟨⟨false,18671⟩,⟨false,18965⟩⟩, ⟨⟨true,2042⟩,⟨true,1968⟩⟩,
        ⟨⟨false,191⟩,⟨false,242⟩⟩, ⟨⟨true,51⟩,⟨true,2⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,2835748014789⟩,⟨false,2837034662439⟩⟩, [
        ⟨⟨false,2826665373129⟩,⟨false,2827951461201⟩⟩,
        ⟨⟨true,208568019666⟩,⟨true,208211399844⟩⟩,
        ⟨⟨false,18097907828⟩,⟨false,18150816963⟩⟩, ⟨⟨true,1699733226⟩,⟨true,1692552178⟩⟩,
        ⟨⟨false,165180274⟩,⟨false,166128780⟩⟩, ⟨⟨true,16706033⟩,⟨true,16582596⟩⟩,
        ⟨⟨false,1698774⟩,⟨false,1714726⟩⟩, ⟨⟨true,178780⟩,⟨true,176677⟩⟩,
        ⟨⟨false,18564⟩,⟨false,18908⟩⟩, ⟨⟨true,2062⟩,⟨true,1940⟩⟩,
        ⟨⟨false,173⟩,⟨false,272⟩⟩, ⟨⟨true,83⟩,⟨false,14⟩⟩], [
        ⟨⟨false,2835748014789⟩,⟨false,2837034662439⟩⟩,
        ⟨⟨true,209418811646⟩,⟨true,209060917908⟩⟩,
        ⟨⟨false,18180823362⟩,⟨false,18233983258⟩⟩, ⟨⟨true,1708097179⟩,⟨true,1700877032⟩⟩,
        ⟨⟨false,166033200⟩,⟨false,166987295⟩⟩, ⟨⟨true,16795530⟩,⟨true,16671329⟩⟩,
        ⟨⟨false,1708115⟩,⟨false,1724169⟩⟩, ⟨⟨true,179789⟩,⟨true,177668⟩⟩,
        ⟨⟨false,18672⟩,⟨false,19014⟩⟩, ⟨⟨true,2074⟩,⟨true,1952⟩⟩,
        ⟨⟨false,175⟩,⟨false,274⟩⟩, ⟨⟨true,83⟩,⟨false,14⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,3189098011026⟩,⟨false,3190518411679⟩⟩, [
        ⟨⟨false,3179863726269⟩,⟨false,3181283980664⟩⟩,
        ⟨⟨true,200072946017⟩,⟨true,199682601484⟩⟩,
        ⟨⟨false,18399864766⟩,⟨false,18454322932⟩⟩, ⟨⟨true,1687222917⟩,⟨true,1679946527⟩⟩,
        ⟨⟨false,165742885⟩,⟨false,166697861⟩⟩, ⟨⟨true,16679431⟩,⟨true,16555528⟩⟩,
        ⟨⟨false,1700060⟩,⟨false,1716080⟩⟩, ⟨⟨true,178734⟩,⟨true,176583⟩⟩,
        ⟨⟨false,18549⟩,⟨false,18941⟩⟩, ⟨⟨true,2078⟩,⟨true,1908⟩⟩,
        ⟨⟨false,157⟩,⟨false,304⟩⟩, ⟨⟨true,99⟩,⟨false,46⟩⟩], [
        ⟨⟨false,3189098011026⟩,⟨false,3190518411679⟩⟩,
        ⟨⟨true,200917443128⟩,⟨true,200525849760⟩⟩,
        ⟨⟨false,18483063722⟩,⟨false,18537771975⟩⟩, ⟨⟨true,1695573495⟩,⟨true,1688257906⟩⟩,
        ⟨⟨false,166596466⟩,⟨false,167557039⟩⟩, ⟨⟨true,16768895⟩,⟨true,16644226⟩⟩,
        ⟨⟨false,1709401⟩,⟨false,1725523⟩⟩, ⟨⟨true,179743⟩,⟨true,177574⟩⟩,
        ⟨⟨false,18657⟩,⟨false,19047⟩⟩, ⟨⟨true,2090⟩,⟨true,1920⟩⟩,
        ⟨⟨false,159⟩,⟨false,306⟩⟩, ⟨⟨true,99⟩,⟨false,46⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,3314930880477⟩,⟨false,3316438807246⟩⟩, [
        ⟨⟨false,3305245252074⟩,⟨false,3306753663230⟩⟩,
        ⟨⟨true,189662790039⟩,⟨true,189259245211⟩⟩,
        ⟨⟨false,19299071615⟩,⟨false,19355467644⟩⟩, ⟨⟨true,1606526347⟩,⟨true,1599025430⟩⟩,
        ⟨⟨false,173241910⟩,⟨false,174223794⟩⟩, ⟨⟨true,15960799⟩,⟨true,15833379⟩⟩,
        ⟨⟨false,1770769⟩,⟨false,1787267⟩⟩, ⟨⟨true,171633⟩,⟨true,169392⟩⟩,
        ⟨⟨false,19257⟩,⟨false,19701⟩⟩, ⟨⟨true,2025⟩,⟨true,1806⟩⟩,
        ⟨⟨false,145⟩,⟨false,340⟩⟩, ⟨⟨true,115⟩,⟨false,78⟩⟩], [
        ⟨⟨false,3314930880477⟩,⟨false,3316438807246⟩⟩,
        ⟨⟨true,190466786962⟩,⟨true,190062004504⟩⟩,
        ⟨⟨false,19386035605⟩,⟨false,19442681888⟩⟩, ⟨⟨true,1614515910⟩,⟨true,1606975648⟩⟩,
        ⟨⟨false,174131021⟩,⟨false,175118573⟩⟩, ⟨⟨true,16046685⟩,⟨true,15918490⟩⟩,
        ⟨⟨false,1780473⟩,⟨false,1797083⟩⟩, ⟨⟨true,172605⟩,⟨true,170344⟩⟩,
        ⟨⟨false,19367⟩,⟨false,19811⟩⟩, ⟨⟨true,2036⟩,⟨true,1818⟩⟩,
        ⟨⟨false,147⟩,⟨false,342⟩⟩, ⟨⟨true,115⟩,⟨false,78⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
        (hz : (⟨⟨true,292057776128⟩,⟨true,274877906944⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 1 bands d0 d1 θ :=
    enclose (p := 1) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,292057776128⟩,⟨true,274877906944⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z29B1
