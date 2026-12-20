import Discharge.CalEarly.P0Z14D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P0Z14B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P0Z14D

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

private def midA : Iv := ⟨⟨false,25769803776⟩,⟨false,38654705664⟩⟩
private def halfA : Iv := ⟨⟨false,3622478632308⟩,⟨false,3622479319236⟩⟩
private def midB : Iv := ⟨⟨false,7314874919354⟩,⟨false,7327917342944⟩⟩
private def halfB : Iv := ⟨⟨false,3666626483268⟩,⟨false,3666783318045⟩⟩
private def midDiff : Iv := ⟨⟨true,7289262637280⟩,⟨true,7289105115578⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3611171480226⟩,⟨true,3611082378019⟩⟩,
    ⟨⟨false,128620105370⟩,⟨false,128620106285⟩⟩, ⟨⟨false,1601977⟩,⟨false,2402970⟩⟩,
    ⟨⟨true,22857181⟩,⟨true,22857130⟩⟩, ⟨⟨true,2905⟩,⟨true,1935⟩⟩,
    ⟨⟨false,30109⟩,⟨false,30112⟩⟩, ⟨⟨false,2⟩,⟨false,4⟩⟩, ⟨⟨true,22⟩,⟨true,21⟩⟩,
    ⟨⟨true,1⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3611082685102⟩,⟨false,3611171481354⟩⟩,
    ⟨⟨false,128644367499⟩,⟨false,128644717653⟩⟩, ⟨⟨false,439336437⟩,⟨false,440071289⟩⟩,
    ⟨⟨true,20207977⟩,⟨true,20199889⟩⟩, ⟨⟨true,488134⟩,⟨true,487443⟩⟩,
    ⟨⟨false,23726⟩,⟨false,23748⟩⟩, ⟨⟨false,533⟩,⟨false,537⟩⟩, ⟨⟨true,15⟩,⟨true,13⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,486016061570⟩,⟨false,486587620901⟩⟩, [
        ⟨⟨false,484113847171⟩,⟨false,484686726818⟩⟩,
        ⟨⟨true,42141154601⟩,⟨true,42047031867⟩⟩, ⟨⟨false,3788608214⟩,⟨false,3800623981⟩⟩,
        ⟨⟨true,354425733⟩,⟨true,352839971⟩⟩, ⟨⟨false,33828621⟩,⟨false,34031423⟩⟩,
        ⟨⟨true,3350191⟩,⟨true,3324654⟩⟩, ⟨⟨false,333590⟩,⟨false,336799⟩⟩,
        ⟨⟨true,34466⟩,⟨true,34041⟩⟩, ⟨⟨false,3507⟩,⟨false,3594⟩⟩, ⟨⟨true,397⟩,⟨true,347⟩⟩,
        ⟨⟨false,18⟩,⟨false,68⟩⟩, ⟨⟨true,33⟩,⟨false,15⟩⟩], [
        ⟨⟨false,486016061570⟩,⟨false,486587620901⟩⟩,
        ⟨⟨true,42318372338⟩,⟨true,42224282103⟩⟩, ⟨⟨false,3805594593⟩,⟨false,3817651486⟩⟩,
        ⟨⟨true,356102095⟩,⟨true,354509600⟩⟩, ⟨⟨false,33996178⟩,⟨false,34199949⟩⟩,
        ⟨⟨true,3367432⟩,⟨true,3341761⟩⟩, ⟨⟨false,335360⟩,⟨false,338589⟩⟩,
        ⟨⟨true,34655⟩,⟨true,34226⟩⟩, ⟨⟨false,3528⟩,⟨false,3615⟩⟩, ⟨⟨true,400⟩,⟨true,349⟩⟩,
        ⟨⟨false,19⟩,⟨false,68⟩⟩, ⟨⟨true,33⟩,⟨false,15⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1026399494638⟩,⟨false,1027196482326⟩⟩, [
        ⟨⟨false,1024193351774⟩,⟨false,1024993317423⟩⟩,
        ⟨⟨true,57810657820⟩,⟨true,57662605601⟩⟩, ⟨⟨false,4392493020⟩,⟨false,4408522640⟩⟩,
        ⟨⟨true,381010347⟩,⟨true,379154074⟩⟩, ⟨⟨false,35052042⟩,⟨false,35272899⟩⟩,
        ⟨⟨true,3410646⟩,⟨true,3383878⟩⟩, ⟨⟨false,336523⟩,⟨false,339849⟩⟩,
        ⟨⟨true,34646⟩,⟨true,34172⟩⟩, ⟨⟨false,3497⟩,⟨false,3632⟩⟩, ⟨⟨true,429⟩,⟨true,331⟩⟩,
        ⟨⟨false,2⟩,⟨false,100⟩⟩, ⟨⟨true,65⟩,⟨false,31⟩⟩], [
        ⟨⟨false,1026399494638⟩,⟨false,1027196482326⟩⟩,
        ⟨⟨true,58001073000⟩,⟨true,57853122580⟩⟩, ⟨⟨false,4410094059⟩,⟨false,4426168675⟩⟩,
        ⟨⟨true,382716810⟩,⟨true,380853477⟩⟩, ⟨⟨false,35221084⟩,⟨false,35442935⟩⟩,
        ⟨⟨true,3427965⟩,⟨true,3401061⟩⟩, ⟨⟨false,338297⟩,⟨false,341643⟩⟩,
        ⟨⟨true,34835⟩,⟨true,34357⟩⟩, ⟨⟨false,3518⟩,⟨false,3653⟩⟩, ⟨⟨true,432⟩,⟨true,333⟩⟩,
        ⟨⟨false,3⟩,⟨false,100⟩⟩, ⟨⟨true,65⟩,⟨false,31⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,1565750200090⟩,⟨false,1566771987080⟩⟩, [
        ⟨⟨false,1563239779560⟩,⟨false,1564266199117⟩⟩,
        ⟨⟨true,42193033902⟩,⟨true,41991070080⟩⟩, ⟨⟨false,4997080992⟩,⟨false,5017118777⟩⟩,
        ⟨⟨true,354635072⟩,⟨true,352508295⟩⟩, ⟨⟨false,36279818⟩,⟨false,36518748⟩⟩,
        ⟨⟨true,3351133⟩,⟨true,3323134⟩⟩, ⟨⟨false,339474⟩,⟨false,342916⟩⟩,
        ⟨⟨true,34514⟩,⟨true,33990⟩⟩, ⟨⟨false,3487⟩,⟨false,3670⟩⟩, ⟨⟨true,445⟩,⟨true,299⟩⟩,
        ⟨⟨true,14⟩,⟨false,132⟩⟩, ⟨⟨true,81⟩,⟨false,63⟩⟩], [
        ⟨⟨false,1565750200090⟩,⟨false,1566771987080⟩⟩,
        ⟨⟨true,42370151770⟩,⟨true,42168358940⟩⟩, ⟨⟨false,5015298874⟩,⟨false,5035385523⟩⟩,
        ⟨⟨true,356311609⟩,⟨true,354177457⟩⟩, ⟨⟨false,36450353⟩,⟨false,36690302⟩⟩,
        ⟨⟨true,3368376⟩,⟨true,3340239⟩⟩, ⟨⟨false,341251⟩,⟨false,344714⟩⟩,
        ⟨⟨true,34703⟩,⟨true,34175⟩⟩, ⟨⟨false,3508⟩,⟨false,3691⟩⟩, ⟨⟨true,448⟩,⟨true,301⟩⟩,
        ⟨⟨true,13⟩,⟨false,132⟩⟩, ⟨⟨true,81⟩,⟨false,63⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2048984983079⟩,⟨false,2050574750550⟩⟩, [
        ⟨⟨false,2044580594064⟩,⟨false,2046176301402⟩⟩, ⟨⟨true,356604823⟩,⟨true,60978892⟩⟩,
        ⟨⟨false,8769270556⟩,⟨false,8801255771⟩⟩, ⟨⟨true,3096771⟩,⟨false,607567⟩⟩,
        ⟨⟨false,70004966⟩,⟨false,70445778⟩⟩, ⟨⟨true,34563⟩,⟨false,18874⟩⟩,
        ⟨⟨false,672463⟩,⟨false,679105⟩⟩, ⟨⟨true,511⟩,⟨false,438⟩⟩,
        ⟨⟨false,6997⟩,⟨false,7260⟩⟩, ⟨⟨true,98⟩,⟨false,98⟩⟩, ⟨⟨false,4⟩,⟨false,200⟩⟩,
        ⟨⟨true,96⟩,⟨false,96⟩⟩], [
        ⟨⟨false,2048984983079⟩,⟨false,2050574750550⟩⟩, ⟨⟨true,357126866⟩,⟨true,61703407⟩⟩,
        ⟨⟨false,8804423091⟩,⟨false,8836497659⟩⟩, ⟨⟨true,3107731⟩,⟨false,610680⟩⟩,
        ⟨⟨false,70342758⟩,⟨false,70785551⟩⟩, ⟨⟨true,34712⟩,⟨false,18987⟩⟩,
        ⟨⟨false,676010⟩,⟨false,682692⟩⟩, ⟨⟨true,515⟩,⟨false,439⟩⟩,
        ⟨⟨false,7035⟩,⟨false,7303⟩⟩, ⟨⟨true,99⟩,⟨false,100⟩⟩, ⟨⟨false,6⟩,⟨false,200⟩⟩,
        ⟨⟨true,96⟩,⟨false,96⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,96⟩⟩,
        ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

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
    ⟨true, ⟨⟨false,942454726097⟩,⟨false,943629716357⟩⟩, [
        ⟨⟨false,938592118852⟩,⟨false,939770680791⟩⟩,
        ⟨⟨true,83714021789⟩,⟨true,83521708875⟩⟩, ⟨⟨false,7690046611⟩,⟨false,7717539092⟩⟩,
        ⟨⟨true,733436378⟩,⟨true,729768445⟩⟩, ⟨⟨false,71078457⟩,⟨false,71551091⟩⟩,
        ⟨⟨true,7136216⟩,⟨true,7076400⟩⟩, ⟨⟨false,717470⟩,⟨false,724990⟩⟩,
        ⟨⟨true,74804⟩,⟨true,73835⟩⟩, ⟨⟨false,7679⟩,⟨false,7831⟩⟩, ⟨⟨true,846⟩,⟨true,788⟩⟩,
        ⟨⟨false,64⟩,⟨false,113⟩⟩, ⟨⟨true,39⟩,⟨false,11⟩⟩], [
        ⟨⟨false,942454726097⟩,⟨false,943629716357⟩⟩,
        ⟨⟨true,84080985969⟩,⟨true,83888125390⟩⟩, ⟨⟨false,7725738442⟩,⟨false,7753342482⟩⟩,
        ⟨⟨true,737007541⟩,⟨true,733322179⟩⟩, ⟨⟨false,71438806⟩,⟨false,71913911⟩⟩,
        ⟨⟨true,7173643⟩,⟨true,7113496⟩⟩, ⟨⟨false,721335⟩,⟨false,728900⟩⟩,
        ⟨⟨true,75220⟩,⟨true,74240⟩⟩, ⟨⟨false,7724⟩,⟨false,7874⟩⟩, ⟨⟨true,852⟩,⟨true,793⟩⟩,
        ⟨⟨false,64⟩,⟨false,115⟩⟩, ⟨⟨true,39⟩,⟨false,10⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,1620380020747⟩,⟨false,1621856470934⟩⟩, [
        ⟨⟨false,1616086197902⟩,⟨false,1617566798600⟩⟩,
        ⟨⟨true,105096116941⟩,⟨true,104826561059⟩⟩, ⟨⟨false,8548354139⟩,⟨false,8582020667⟩⟩,
        ⟨⟨true,772264403⟩,⟨true,768169544⟩⟩, ⟨⟨false,72898476⟩,⟨false,73400020⟩⟩,
        ⟨⟨true,7227635⟩,⟨true,7165858⟩⟩, ⟨⟨false,721964⟩,⟨false,729648⟩⟩,
        ⟨⟨true,75068⟩,⟨true,74048⟩⟩, ⟨⟨false,7672⟩,⟨false,7872⟩⟩, ⟨⟨true,878⟩,⟨true,772⟩⟩,
        ⟨⟨false,48⟩,⟨false,145⟩⟩, ⟨⟨true,71⟩,⟨false,27⟩⟩], [
        ⟨⟨false,1620380020747⟩,⟨false,1621856470934⟩⟩,
        ⟨⟨true,105482430906⟩,⟨true,105212264784⟩⟩, ⟨⟨false,8584960133⟩,⟨false,8618745502⟩⟩,
        ⟨⟨true,775881118⟩,⟨true,771768221⟩⟩, ⟨⟨false,73261091⟩,⟨false,73765154⟩⟩,
        ⟨⟨true,7265184⟩,⟨true,7203069⟩⟩, ⟨⟨false,725835⟩,⟨false,733565⟩⟩,
        ⟨⟨true,75484⟩,⟨true,74453⟩⟩, ⟨⟨false,7717⟩,⟨false,7915⟩⟩, ⟨⟨true,884⟩,⟨true,777⟩⟩,
        ⟨⟨false,48⟩,⟨false,147⟩⟩, ⟨⟨true,71⟩,⟨false,26⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,2056973011395⟩,⟨false,2058632449697⟩⟩, [
        ⟨⟨false,2052464524998⟩,⟨false,2054128682375⟩⟩,
        ⟨⟨true,93570430558⟩,⟨true,93251377941⟩⟩, ⟨⟨false,8975532450⟩,⟨false,9011944121⟩⟩,
        ⟨⟨true,754146719⟩,⟨true,749872207⟩⟩, ⟨⟨false,73724915⟩,⟨false,74238282⟩⟩,
        ⟨⟨true,7188208⟩,⟨true,7125620⟩⟩, ⟨⟨false,723889⟩,⟨false,731660⟩⟩,
        ⟨⟨true,74990⟩,⟨true,73921⟩⟩, ⟨⟨false,7659⟩,⟨false,7907⟩⟩, ⟨⟨true,894⟩,⟨true,740⟩⟩,
        ⟨⟨false,32⟩,⟨false,177⟩⟩, ⟨⟨true,87⟩,⟨false,59⟩⟩], [
        ⟨⟨false,2056973011395⟩,⟨false,2058632449697⟩⟩,
        ⟨⟨true,93947615271⟩,⟨true,93627993540⟩⟩, ⟨⟨false,9012553774⟩,⟨false,9049086460⟩⟩,
        ⟨⟨true,757743601⟩,⟨true,753450863⟩⟩, ⟨⟨false,74088507⟩,⟨false,74604407⟩⟩,
        ⟨⟨true,7225708⟩,⟨true,7162780⟩⟩, ⟨⟨false,727761⟩,⟨false,735579⟩⟩,
        ⟨⟨true,75406⟩,⟨true,74326⟩⟩, ⟨⟨false,7704⟩,⟨false,7950⟩⟩, ⟨⟨true,900⟩,⟨true,745⟩⟩,
        ⟨⟨false,32⟩,⟨false,179⟩⟩, ⟨⟨true,87⟩,⟨false,58⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,2308694851926⟩,⟨false,2310674575961⟩⟩, [
        ⟨⟨false,2303246339044⟩,⟨false,2305231475822⟩⟩,
        ⟨⟨true,72317517799⟩,⟨true,71947447121⟩⟩, ⟨⟨false,10847742921⟩,⟨false,10890362716⟩⟩,
        ⟨⟨true,583193658⟩,⟨true,578188240⟩⟩, ⟨⟨false,89840773⟩,⟨false,90445767⟩⟩,
        ⟨⟨true,5626211⟩,⟨true,5552194⟩⟩, ⟨⟨false,878872⟩,⟨false,888088⟩⟩,
        ⟨⟨true,59319⟩,⟨true,58045⟩⟩, ⟨⟨false,9253⟩,⟨false,9561⟩⟩, ⟨⟨true,749⟩,⟨true,546⟩⟩,
        ⟨⟨false,28⟩,⟨false,222⟩⟩, ⟨⟨true,103⟩,⟨false,91⟩⟩], [
        ⟨⟨false,2308694851926⟩,⟨false,2310674575961⟩⟩,
        ⟨⟨true,72608856288⟩,⟨true,72238198178⟩⟩, ⟨⟨false,10892862144⟩,⟨false,10935607778⟩⟩,
        ⟨⟨true,586005806⟩,⟨true,580979971⟩⟩, ⟨⟨false,90282219⟩,⟨false,90890149⟩⟩,
        ⟨⟨true,5655835⟩,⟨true,5581415⟩⟩, ⟨⟨false,883555⟩,⟨false,892824⟩⟩,
        ⟨⟨true,59651⟩,⟨true,58366⟩⟩, ⟨⟨false,9308⟩,⟨false,9613⟩⟩, ⟨⟨true,754⟩,⟨true,551⟩⟩,
        ⟨⟨false,28⟩,⟨false,224⟩⟩, ⟨⟨true,103⟩,⟨false,90⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
        (hz : (⟨⟨false,137438953472⟩,⟨false,206158430208⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 0 bands d0 d1 θ :=
    enclose (p := 0) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,137438953472⟩,⟨false,206158430208⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P0Z14B0
