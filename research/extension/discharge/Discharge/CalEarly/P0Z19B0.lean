import Discharge.CalEarly.P0Z19D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P0Z19B0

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

private def midA : Iv := ⟨⟨false,103079215104⟩,⟨false,109521666048⟩⟩
private def halfA : Iv := ⟨⟨false,3622486875404⟩,⟨false,3622488008833⟩⟩
private def midB : Iv := ⟨⟨false,7393137769855⟩,⟨false,7399660574514⟩⟩
private def halfB : Iv := ⟨⟨false,3667571679346⟩,⟨false,3667650899634⟩⟩
private def midDiff : Iv := ⟨⟨true,7290138908466⟩,⟨true,7290058554751⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3611666194979⟩,⟨true,3611620794104⟩⟩,
    ⟨⟨false,128620093858⟩,⟨false,128620095363⟩⟩, ⟨⟨false,6407865⟩,⟨false,6808366⟩⟩,
    ⟨⟨true,22856607⟩,⟨true,22856525⟩⟩, ⟨⟨true,8230⟩,⟨true,7743⟩⟩,
    ⟨⟨false,30108⟩,⟨false,30110⟩⟩, ⟨⟨false,9⟩,⟨false,11⟩⟩, ⟨⟨true,22⟩,⟨true,21⟩⟩,
    ⟨⟨true,1⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3611620872566⟩,⟨false,3611666193618⟩⟩,
    ⟨⟨false,128646500542⟩,⟨false,128646682234⟩⟩, ⟨⟨false,443736326⟩,⟨false,444104322⟩⟩,
    ⟨⟨true,20159386⟩,⟨true,20155320⟩⟩, ⟨⟨true,491869⟩,⟨true,491518⟩⟩,
    ⟨⟨false,23625⟩,⟨false,23640⟩⟩, ⟨⟨false,537⟩,⟨false,540⟩⟩, ⟨⟨true,15⟩,⟨true,13⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,489375264285⟩,⟨false,489669909593⟩⟩, [
        ⟨⟨false,487458990581⟩,⟨false,487754457210⟩⟩,
        ⟨⟨true,42417493327⟩,⟨true,42367619456⟩⟩, ⟨⟨false,3819978618⟩,⟨false,3826342256⟩⟩,
        ⟨⟨true,356887965⟩,⟨true,355973853⟩⟩, ⟨⟨false,34147709⟩,⟨false,34272970⟩⟩,
        ⟨⟨true,3374377⟩,⟨true,3357702⟩⟩, ⟨⟨false,337060⟩,⟨false,339264⟩⟩,
        ⟨⟨true,34723⟩,⟨true,34408⟩⟩, ⟨⟨false,3548⟩,⟨false,3622⟩⟩, ⟨⟨true,401⟩,⟨true,351⟩⟩,
        ⟨⟨false,19⟩,⟨false,68⟩⟩, ⟨⟨true,33⟩,⟨false,15⟩⟩], [
        ⟨⟨false,489375264285⟩,⟨false,489669909593⟩⟩,
        ⟨⟨true,42596094987⟩,⟨true,42546291486⟩⟩, ⟨⟨false,3837110918⟩,⟨false,3843504964⟩⟩,
        ⟨⟨true,358577811⟩,⟨true,357658702⟩⟩, ⟨⟨false,34316873⟩,⟨false,34442864⟩⟩,
        ⟨⟨true,3391759⟩,⟨true,3374978⟩⟩, ⟨⟨false,338850⟩,⟨false,341066⟩⟩,
        ⟨⟨true,34912⟩,⟨true,34598⟩⟩, ⟨⟨false,3570⟩,⟨false,3641⟩⟩, ⟨⟨true,403⟩,⟨true,353⟩⟩,
        ⟨⟨false,19⟩,⟨false,68⟩⟩, ⟨⟨true,33⟩,⟨false,15⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1031001427680⟩,⟨false,1031418478094⟩⟩, [
        ⟨⟨false,1028780124363⟩,⟨false,1029199120402⟩⟩,
        ⟨⟨true,58132888666⟩,⟨true,58054765586⟩⟩, ⟨⟨false,4427304651⟩,⟨false,4436266524⟩⟩,
        ⟨⟨true,383567875⟩,⟨true,382463241⟩⟩, ⟨⟨false,35380369⟩,⟨false,35519120⟩⟩,
        ⟨⟨true,3435069⟩,⟨true,3417423⟩⟩, ⟨⟨false,340021⟩,⟨false,342326⟩⟩,
        ⟨⟨true,34903⟩,⟨true,34540⟩⟩, ⟨⟨false,3538⟩,⟨false,3660⟩⟩, ⟨⟨true,433⟩,⟨true,335⟩⟩,
        ⟨⟨false,3⟩,⟨false,100⟩⟩, ⟨⟨true,65⟩,⟨false,31⟩⟩], [
        ⟨⟨false,1031001427680⟩,⟨false,1031418478094⟩⟩,
        ⟨⟨true,58324759590⟩,⟨true,58246768023⟩⟩, ⟨⟨false,4445055179⟩,⟨false,4454051153⟩⟩,
        ⟨⟨true,385287989⟩,⟨true,384178069⟩⟩, ⟨⟨false,35551031⟩,⟨false,35690526⟩⟩,
        ⟨⟨true,3452527⟩,⟨true,3434777⟩⟩, ⟨⟨false,341815⟩,⟨false,344132⟩⟩,
        ⟨⟨true,35092⟩,⟨true,34730⟩⟩, ⟨⟨false,3560⟩,⟨false,3679⟩⟩, ⟨⟨true,435⟩,⟨true,337⟩⟩,
        ⟨⟨false,3⟩,⟨false,100⟩⟩, ⟨⟨true,65⟩,⟨false,31⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,1569219136615⟩,⟨false,1569757387265⟩⟩, [
        ⟨⟨false,1566695190875⟩,⟨false,1567236497496⟩⟩,
        ⟨⟨true,42560938349⟩,⟨true,42454508071⟩⟩, ⟨⟨false,5029888051⟩,⟨false,5041417283⟩⟩,
        ⟨⟨true,357286565⟩,⟨true,355993538⟩⟩, ⟨⟨false,36603555⟩,⟨false,36755656⟩⟩,
        ⟨⟨true,3375786⟩,⟨true,3357182⟩⟩, ⟨⟨false,342961⟩,⟨false,345365⟩⟩,
        ⟨⟨true,34772⟩,⟨true,34360⟩⟩, ⟨⟨false,3528⟩,⟨false,3698⟩⟩, ⟨⟨true,449⟩,⟨true,303⟩⟩,
        ⟨⟨true,13⟩,⟨false,132⟩⟩, ⟨⟨true,81⟩,⟨false,63⟩⟩], [
        ⟨⟨false,1569219136615⟩,⟨false,1569757387265⟩⟩,
        ⟨⟨true,42739583696⟩,⟨true,42633345669⟩⟩, ⟨⟨false,5048252060⟩,⟨false,5059819038⟩⟩,
        ⟨⟨true,358976923⟩,⟨true,357678323⟩⟩, ⟨⟨false,36775704⟩,⟨false,36928569⟩⟩,
        ⟨⟨true,3393167⟩,⟨true,3374459⟩⟩, ⟨⟨false,344757⟩,⟨false,347176⟩⟩,
        ⟨⟨true,34961⟩,⟨true,34550⟩⟩, ⟨⟨false,3550⟩,⟨false,3717⟩⟩, ⟨⟨true,451⟩,⟨true,305⟩⟩,
        ⟨⟨true,13⟩,⟨false,132⟩⟩, ⟨⟨true,81⟩,⟨false,63⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2049413294174⟩,⟨false,2050239848440⟩⟩, [
        ⟨⟨false,2045009775883⟩,⟨false,2045840176650⟩⟩, ⟨⟨true,997058676⟩,⟨true,841539456⟩⟩,
        ⟨⟨false,8776736988⟩,⟨false,8794477487⟩⟩, ⟨⟨true,8171956⟩,⟨true,5986718⟩⟩,
        ⟨⟨false,70091206⟩,⟨false,70365634⟩⟩, ⟨⟨true,82965⟩,⟨true,48061⟩⟩,
        ⟨⟨false,673534⟩,⟨false,678090⟩⟩, ⟨⟨true,1018⟩,⟨true,301⟩⟩,
        ⟨⟨false,7007⟩,⟨false,7252⟩⟩, ⟨⟨true,104⟩,⟨false,91⟩⟩, ⟨⟨false,5⟩,⟨false,200⟩⟩,
        ⟨⟨true,96⟩,⟨false,96⟩⟩], [
        ⟨⟨false,2049413294174⟩,⟨false,2050239848440⟩⟩,
        ⟨⟨true,1000476990⟩,⟨true,845216883⟩⟩, ⟨⟨false,8811903158⟩,⟨false,8829708930⟩⟩,
        ⟨⟨true,8210014⟩,⟨true,6014341⟩⟩, ⟨⟨false,70429266⟩,⟨false,70705166⟩⟩,
        ⟨⟨true,83394⟩,⟨true,48293⟩⟩, ⟨⟨false,677086⟩,⟨false,681673⟩⟩,
        ⟨⟨true,1025⟩,⟨true,307⟩⟩, ⟨⟨false,7050⟩,⟨false,7290⟩⟩, ⟨⟨true,104⟩,⟨false,91⟩⟩,
        ⟨⟨false,5⟩,⟨false,200⟩⟩, ⟨⟨true,96⟩,⟨false,96⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
    ⟨true, ⟨⟨false,949398753279⟩,⟨false,949996093742⟩⟩, [
        ⟨⟨false,945509093182⟩,⟨false,946109240433⟩⟩,
        ⟨⟨true,84261603780⟩,⟨true,84159359384⟩⟩, ⟨⟨false,7750588193⟩,⟨false,7766472681⟩⟩,
        ⟨⟨true,737935304⟩,⟨true,735664523⟩⟩, ⟨⟨false,71665165⟩,⟨false,71974328⟩⟩,
        ⟨⟨true,7176756⟩,⟨true,7135843⟩⟩, ⟨⟨false,723582⟩,⟨false,728927⟩⟩,
        ⟨⟨true,75190⟩,⟨true,74472⟩⟩, ⟨⟨false,7748⟩,⟨false,7869⟩⟩, ⟨⟨true,853⟩,⟨true,795⟩⟩,
        ⟨⟨false,64⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,10⟩⟩], [
        ⟨⟨false,949398753279⟩,⟨false,949996093742⟩⟩,
        ⟨⟨true,84631129053⟩,⟨true,84528425856⟩⟩, ⟨⟨false,7786545132⟩,⟨false,7802517331⟩⟩,
        ⟨⟨true,741529635⟩,⟨true,739245227⟩⟩, ⟨⟨false,72028297⟩,⟨false,72339406⟩⟩,
        ⟨⟨true,7214408⟩,⟨true,7173230⟩⟩, ⟨⟨false,727480⟩,⟨false,732859⟩⟩,
        ⟨⟨true,75607⟩,⟨true,74883⟩⟩, ⟨⟨false,7792⟩,⟨false,7913⟩⟩, ⟨⟨true,857⟩,⟨true,802⟩⟩,
        ⟨⟨false,65⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,10⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,1629073691345⟩,⟨false,1629827739081⟩⟩, [
        ⟨⟨false,1624752053079⟩,⟨false,1625508664850⟩⟩,
        ⟨⟨true,105684219199⟩,⟨true,105537430330⟩⟩, ⟨⟨false,8612214739⟩,⟨false,8632324960⟩⟩,
        ⟨⟨true,776808162⟩,⟨true,774224845⟩⟩, ⟨⟨false,73493105⟩,⟨false,73824477⟩⟩,
        ⟨⟨true,7268188⟩,⟨true,7225705⟩⟩, ⟨⟨false,728097⟩,⟨false,733583⟩⟩,
        ⟨⟨true,75454⟩,⟨true,74686⟩⟩, ⟨⟨false,7741⟩,⟨false,7910⟩⟩, ⟨⟨true,885⟩,⟨true,779⟩⟩,
        ⟨⟨false,48⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,26⟩⟩], [
        ⟨⟨false,1629073691345⟩,⟨false,1629827739081⟩⟩,
        ⟨⟨true,106073151030⟩,⟨true,105925829457⟩⟩, ⟨⟨false,8649088268⟩,⟨false,8669293206⟩⟩,
        ⟨⟨true,780448122⟩,⟨true,777850627⟩⟩, ⟨⟨false,73858512⟩,⟨false,74191869⟩⟩,
        ⟨⟨true,7305961⟩,⟨true,7263207⟩⟩, ⟨⟨false,732000⟩,⟨false,737523⟩⟩,
        ⟨⟨true,75871⟩,⟨true,75097⟩⟩, ⟨⟨false,7785⟩,⟨false,7954⟩⟩, ⟨⟨true,889⟩,⟨true,786⟩⟩,
        ⟨⟨false,49⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,26⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,2064771238023⟩,⟨false,2065627235245⟩⟩, [
        ⟨⟨false,2060235666698⟩,⟨false,2061094401197⟩⟩,
        ⟨⟨true,94175508889⟩,⟨true,93999649829⟩⟩, ⟨⟨false,9038855462⟩,⟨false,9060654901⟩⟩,
        ⟨⟨true,758706006⟩,⟨true,756000656⟩⟩, ⟨⟨false,74319246⟩,⟨false,74659222⟩⟩,
        ⟨⟨true,7228755⟩,⟨true,7185643⟩⟩, ⟨⟨false,730021⟩,⟨false,735586⟩⟩,
        ⟨⟨true,75376⟩,⟨true,74560⟩⟩, ⟨⟨false,7728⟩,⟨false,7945⟩⟩, ⟨⟨true,901⟩,⟨true,747⟩⟩,
        ⟨⟨false,32⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,58⟩⟩], [
        ⟨⟨false,2064771238023⟩,⟨false,2065627235245⟩⟩,
        ⟨⟨true,94555336513⟩,⟨true,94378980071⟩⟩, ⟨⟨false,9076143447⟩,⟨false,9098039622⟩⟩,
        ⟨⟨true,762326164⟩,⟨true,759606467⟩⟩, ⟨⟨false,74685629⟩,⟨false,75027600⟩⟩,
        ⟨⟨true,7266477⟩,⟨true,7223095⟩⟩, ⟨⟨false,733927⟩,⟨false,739528⟩⟩,
        ⟨⟨true,75793⟩,⟨true,74970⟩⟩, ⟨⟨false,7772⟩,⟨false,7989⟩⟩, ⟨⟨true,905⟩,⟨true,754⟩⟩,
        ⟨⟨false,33⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,58⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,2314856967817⟩,⟨false,2315883420448⟩⟩, [
        ⟨⟨false,2309387906732⟩,⟨false,2310417541731⟩⟩,
        ⟨⟨true,73055797042⟩,⟨true,72852250382⟩⟩, ⟨⟨false,10899724407⟩,⟨false,10924817266⟩⟩,
        ⟨⟨true,588753044⟩,⟨true,585657312⟩⟩, ⟨⟨false,90344270⟩,⟨false,90737113⟩⟩,
        ⟨⟨true,5675208⟩,⟨true,5625034⟩⟩, ⟨⟨false,884202⟩,⟨false,890721⟩⟩,
        ⟨⟨true,59784⟩,⟨true,58817⟩⟩, ⟨⟨false,9315⟩,⟨false,9587⟩⟩, ⟨⟨true,759⟩,⟨true,554⟩⟩,
        ⟨⟨false,28⟩,⟨false,223⟩⟩, ⟨⟨true,102⟩,⟨false,90⟩⟩], [
        ⟨⟨false,2314856967817⟩,⟨false,2315883420448⟩⟩,
        ⟨⟨true,73350355371⟩,⟨true,73146311930⟩⟩, ⟨⟨false,10945057791⟩,⟨false,10970246767⟩⟩,
        ⟨⟨true,591593357⟩,⟨true,588481971⟩⟩, ⟨⟨false,90788047⟩,⟨false,91183160⟩⟩,
        ⟨⟨true,5705095⟩,⟨true,5654614⟩⟩, ⟨⟨false,888914⟩,⟨false,895474⟩⟩,
        ⟨⟨true,60115⟩,⟨true,59141⟩⟩, ⟨⟨false,9368⟩,⟨false,9641⟩⟩, ⟨⟨true,760⟩,⟨true,560⟩⟩,
        ⟨⟨false,29⟩,⟨false,224⟩⟩, ⟨⟨true,102⟩,⟨false,90⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
        (hz : (⟨⟨false,549755813888⟩,⟨false,584115552256⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 0 bands d0 d1 θ :=
    enclose (p := 0) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,549755813888⟩,⟨false,584115552256⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P0Z19B0
