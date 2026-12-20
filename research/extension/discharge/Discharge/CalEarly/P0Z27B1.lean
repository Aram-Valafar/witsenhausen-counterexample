import Discharge.CalEarly.P0Z27D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P0Z27B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P0Z27D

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

private def midA : Iv := ⟨⟨false,177167400960⟩,⟨false,180388626432⟩⟩
private def halfA : Iv := ⟨⟨false,3622504057075⟩,⟨false,3622505010187⟩⟩
private def midB : Iv := ⟨⟨false,7468158380117⟩,⟨false,7471420561669⟩⟩
private def halfB : Iv := ⟨⟨false,3668486922081⟩,⟨false,3668526925051⟩⟩
private def midDiff : Iv := ⟨⟨true,7291031935237⟩,⟨true,7290990979157⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3612170205451⟩,⟨true,3612147097412⟩⟩,
    ⟨⟨false,128620071355⟩,⟨false,128620072623⟩⟩, ⟨⟨false,11013359⟩,⟨false,11213617⟩⟩,
    ⟨⟨true,22855413⟩,⟨true,22855343⟩⟩, ⟨⟨true,13553⟩,⟨true,13307⟩⟩,
    ⟨⟨false,30104⟩,⟨false,30107⟩⟩, ⟨⟨false,15⟩,⟨false,17⟩⟩, ⟨⟨true,22⟩,⟨true,21⟩⟩,
    ⟨⟨true,1⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3612147100252⟩,⟨false,3612170221959⟩⟩,
    ⟨⟨false,128648623846⟩,⟨false,128648717990⟩⟩, ⟨⟨false,447946636⟩,⟨false,448130914⟩⟩,
    ⟨⟨true,20112622⟩,⟨true,20110579⟩⟩, ⟨⟨true,495582⟩,⟨true,495401⟩⟩,
    ⟨⟨false,23526⟩,⟨false,23536⟩⟩, ⟨⟨false,539⟩,⟨false,543⟩⟩, ⟨⟨true,15⟩,⟨true,13⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,492616841397⟩,⟨false,492772185002⟩⟩, [
        ⟨⟨false,490686097823⟩,⟨false,490841998330⟩⟩,
        ⟨⟨true,42706007024⟩,⟨true,42678628877⟩⟩, ⟨⟨false,3850545588⟩,⟨false,3854035153⟩⟩,
        ⟨⟨true,359611013⟩,⟨true,359038414⟩⟩, ⟨⟨false,34460681⟩,⟨false,34546551⟩⟩,
        ⟨⟨true,3402379⟩,⟨true,3390197⟩⟩, ⟨⟨false,340486⟩,⟨false,342176⟩⟩,
        ⟨⟨true,35029⟩,⟨true,34775⟩⟩, ⟨⟨false,3587⟩,⟨false,3655⟩⟩, ⟨⟨true,405⟩,⟨true,357⟩⟩,
        ⟨⟨false,20⟩,⟨false,68⟩⟩, ⟨⟨true,33⟩,⟨false,15⟩⟩], [
        ⟨⟨false,492616841397⟩,⟨false,492772185002⟩⟩,
        ⟨⟨true,42886049903⟩,⟨true,42858761199⟩⟩, ⟨⟨false,3867827575⟩,⟨false,3871342260⟩⟩,
        ⟨⟨true,361315593⟩,⟨true,360738864⟩⟩, ⟨⟨false,34631495⟩,⟨false,34717974⟩⟩,
        ⟨⟨true,3419922⟩,⟨true,3407653⟩⟩, ⟨⟨false,342294⟩,⟨false,343997⟩⟩,
        ⟨⟨true,35220⟩,⟨true,34963⟩⟩, ⟨⟨false,3608⟩,⟨false,3673⟩⟩, ⟨⟨true,406⟩,⟨true,357⟩⟩,
        ⟨⟨false,20⟩,⟨false,68⟩⟩, ⟨⟨true,33⟩,⟨false,15⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1035437507037⟩,⟨false,1035663634895⟩⟩, [
        ⟨⟨false,1033200341462⟩,⟨false,1033427878360⟩⟩,
        ⟨⟨true,58478843380⟩,⟨true,58436335475⟩⟩, ⟨⟨false,4461286162⟩,⟨false,4466654420⟩⟩,
        ⟨⟨true,386425152⟩,⟨true,385702577⟩⟩, ⟨⟨false,35702592⟩,⟨false,35799640⟩⟩,
        ⟨⟨true,3463439⟩,⟨true,3450419⟩⟩, ⟨⟨false,343473⟩,⟨false,345255⟩⟩,
        ⟨⟨true,35212⟩,⟨true,34908⟩⟩, ⟨⟨false,3577⟩,⟨false,3693⟩⟩, ⟨⟨true,437⟩,⟨true,341⟩⟩,
        ⟨⟨false,4⟩,⟨false,100⟩⟩, ⟨⟨true,65⟩,⟨false,31⟩⟩], [
        ⟨⟨false,1035437507037⟩,⟨false,1035663634895⟩⟩,
        ⟨⟨true,58672234757⟩,⟨true,58629873608⟩⟩, ⟨⟨false,4479190465⟩,⟨false,4484587469⟩⟩,
        ⟨⟨true,388160211⟩,⟨true,387433231⟩⟩, ⟨⟨false,35874910⟩,⟨false,35972592⟩⟩,
        ⟨⟨true,3481059⟩,⟨true,3467952⟩⟩, ⟨⟨false,345285⟩,⟨false,347083⟩⟩,
        ⟨⟨true,35403⟩,⟨true,35097⟩⟩, ⟨⟨false,3598⟩,⟨false,3711⟩⟩, ⟨⟨true,438⟩,⟨true,341⟩⟩,
        ⟨⟨false,4⟩,⟨false,100⟩⟩, ⟨⟨true,65⟩,⟨false,31⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,1572525345726⟩,⟨false,1572820962743⟩⟩, [
        ⟨⟨false,1569987186761⟩,⟨false,1570285044068⟩⟩,
        ⟨⟨true,42963702720⟩,⟨true,42905837038⟩⟩, ⟨⟨false,5061219296⟩,⟨false,5068421295⟩⟩,
        ⟨⟨true,360275361⟩,⟨true,359406342⟩⟩, ⟨⟨false,36919009⟩,⟨false,37026976⟩⟩,
        ⟨⟨true,3404513⟩,⟨true,3390678⟩⟩, ⟨⟨false,346394⟩,⟨false,348268⟩⟩,
        ⟨⟨true,35081⟩,⟨true,34729⟩⟩, ⟨⟨false,3567⟩,⟨false,3731⟩⟩, ⟨⟨true,453⟩,⟨true,309⟩⟩,
        ⟨⟨true,12⟩,⟨false,132⟩⟩, ⟨⟨true,81⟩,⟨false,63⟩⟩], [
        ⟨⟨false,1572525345726⟩,⟨false,1572820962743⟩⟩,
        ⟨⟨true,43143947056⟩,⟨true,43086284372⟩⟩, ⟨⟨false,5079733145⟩,⟨false,5086967409⟩⟩,
        ⟨⟨true,361980869⟩,⟨true,361107177⟩⟩, ⟨⟨false,37092799⟩,⟨false,37201421⟩⟩,
        ⟨⟨true,3422060⟩,⟨true,3408133⟩⟩, ⟨⟨false,348209⟩,⟨false,350100⟩⟩,
        ⟨⟨true,35272⟩,⟨true,34918⟩⟩, ⟨⟨false,3588⟩,⟨false,3749⟩⟩, ⟨⟨true,454⟩,⟨true,309⟩⟩,
        ⟨⟨true,12⟩,⟨false,132⟩⟩, ⟨⟨true,81⟩,⟨false,63⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2049698413555⟩,⟨false,2050143306086⟩⟩, [
        ⟨⟨false,2045295031920⟩,⟨false,2045742678442⟩⟩,
        ⟨⟨true,1680575254⟩,⟨true,1595933136⟩⟩, ⟨⟨false,8781159360⟩,⟨false,8791685832⟩⟩,
        ⟨⟨true,13803057⟩,⟨true,12387894⟩⟩, ⟨⟨false,70141572⟩,⟨false,70331588⟩⟩,
        ⟨⟨true,138784⟩,⟨true,113290⟩⟩, ⟨⟨false,674152⟩,⟨false,677648⟩⟩,
        ⟨⟨true,1623⟩,⟨true,1029⟩⟩, ⟨⟨false,7015⟩,⟨false,7241⟩⟩, ⟨⟨true,114⟩,⟨false,81⟩⟩,
        ⟨⟨false,5⟩,⟨false,198⟩⟩, ⟨⟨true,96⟩,⟨false,96⟩⟩], [
        ⟨⟨false,2049698413555⟩,⟨false,2050143306086⟩⟩,
        ⟨⟨true,1686995808⟩,⟨true,1602639627⟩⟩, ⟨⟨false,8816335908⟩,⟨false,8826915123⟩⟩,
        ⟨⟨true,13870543⟩,⟨true,12446782⟩⟩, ⟨⟨false,70479800⟩,⟨false,70671039⟩⟩,
        ⟨⟨true,139533⟩,⟨true,113869⟩⟩, ⟨⟨false,677708⟩,⟨false,681232⟩⟩,
        ⟨⟨true,1633⟩,⟨true,1034⟩⟩, ⟨⟨false,7056⟩,⟨false,7279⟩⟩, ⟨⟨true,111⟩,⟨false,84⟩⟩,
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
    ⟨true, ⟨⟨false,956107897999⟩,⟨false,956413725628⟩⟩, [
        ⟨⟨false,952192424441⟩,⟨false,952500559122⟩⟩,
        ⟨⟨true,84812175193⟩,⟨true,84755584912⟩⟩, ⟨⟨false,7805542860⟩,⟨false,7815535900⟩⟩,
        ⟨⟨true,742433491⟩,⟨true,740871777⟩⟩, ⟨⟨false,72170030⟩,⟨false,72396277⟩⟩,
        ⟨⟨true,7217050⟩,⟨true,7185717⟩⟩, ⟨⟨false,728588⟩,⟨false,732828⟩⟩,
        ⟨⟨true,75571⟩,⟨true,74981⟩⟩, ⟨⟨false,7801⟩,⟨false,7907⟩⟩, ⟨⟨true,855⟩,⟨true,802⟩⟩,
        ⟨⟨false,65⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,11⟩⟩], [
        ⟨⟨false,956107897999⟩,⟨false,956413725628⟩⟩,
        ⟨⟨true,85184112136⟩,⟨true,85127103999⟩⟩, ⟨⟨false,7841737921⟩,⟨false,7851806985⟩⟩,
        ⟨⟨true,746049482⟩,⟨true,744476028⟩⟩, ⟨⟨false,72535529⟩,⟨false,72763454⟩⟩,
        ⟨⟨true,7254906⟩,⟨true,7223348⟩⟩, ⟨⟨false,732510⟩,⟨false,736780⟩⟩,
        ⟨⟨true,75987⟩,⟨true,75394⟩⟩, ⟨⟨false,7845⟩,⟨false,7949⟩⟩, ⟨⟨true,858⟩,⟨true,809⟩⟩,
        ⟨⟨false,65⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,10⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,1637466483136⟩,⟨false,1637856737652⟩⟩, [
        ⟨⟨false,1633118326778⟩,⟨false,1633510253739⟩⟩,
        ⟨⟨true,106274362928⟩,⟨true,106189827374⟩⟩, ⟨⟨false,8669463921⟩,⟨false,8682694147⟩⟩,
        ⟨⟨true,781347097⟩,⟨true,779530896⟩⟩, ⟨⟨false,74002344⟩,⟨false,74247395⟩⟩,
        ⟨⟨true,7308480⟩,⟨true,7275774⟩⟩, ⟨⟨false,733110⟩,⟨false,737483⟩⟩,
        ⟨⟨true,75834⟩,⟨true,75196⟩⟩, ⟨⟨false,7794⟩,⟨false,7948⟩⟩, ⟨⟨true,887⟩,⟨true,786⟩⟩,
        ⟨⟨false,49⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,27⟩⟩], [
        ⟨⟨false,1637466483136⟩,⟨false,1637856737652⟩⟩,
        ⟨⟨true,106665744362⟩,⟨true,106580711017⟩⟩, ⟨⟨false,8706576974⟩,⟨false,8719890103⟩⟩,
        ⟨⟨true,785008752⟩,⟨true,783180284⟩⟩, ⟨⟨false,74370119⟩,⟨false,74616887⟩⟩,
        ⟨⟨true,7346455⟩,⟨true,7313523⟩⟩, ⟨⟨false,737039⟩,⟨false,741440⟩⟩,
        ⟨⟨true,76250⟩,⟨true,75609⟩⟩, ⟨⟨false,7838⟩,⟨false,7990⟩⟩, ⟨⟨true,890⟩,⟨true,793⟩⟩,
        ⟨⟨false,49⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,26⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,2072270278033⟩,⟨false,2072722347401⟩⟩, [
        ⟨⟨false,2067708673438⟩,⟨false,2068162387806⟩⟩,
        ⟨⟨true,94781897800⟩,⟨true,94678644848⟩⟩, ⟨⟨false,9095604978⟩,⟨false,9109986178⟩⟩,
        ⟨⟨true,763258426⟩,⟨true,761349575⟩⟩, ⟨⟨false,74828301⟩,⟨false,75080307⟩⟩,
        ⟨⟨true,7269031⟩,⟨true,7235793⟩⟩, ⟨⟨false,735035⟩,⟨false,739481⟩⟩,
        ⟨⟨true,75756⟩,⟨true,75070⟩⟩, ⟨⟨false,7781⟩,⟨false,7983⟩⟩, ⟨⟨true,903⟩,⟨true,754⟩⟩,
        ⟨⟨false,33⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,59⟩⟩], [
        ⟨⟨false,2072270278033⟩,⟨false,2072722347401⟩⟩,
        ⟨⟨true,95164190629⟩,⟨true,95060472171⟩⟩, ⟨⟨false,9133132021⟩,⟨false,9147598066⟩⟩,
        ⟨⟨true,766900289⟩,⟨true,764979012⟩⟩, ⟨⟨false,75197049⟩,⟨false,75450788⟩⟩,
        ⟨⟨true,7306957⟩,⟨true,7273491⟩⟩, ⟨⟨false,738969⟩,⟨false,743442⟩⟩,
        ⟨⟨true,76172⟩,⟨true,75483⟩⟩, ⟨⟨false,7825⟩,⟨false,8025⟩⟩, ⟨⟨true,906⟩,⟨true,761⟩⟩,
        ⟨⟨false,33⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,58⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,2320729315583⟩,⟨false,2321277542200⟩⟩, [
        ⟨⟨false,2315240274691⟩,⟨false,2315790459823⟩⟩,
        ⟨⟨true,73794296877⟩,⟨true,73675061404⟩⟩, ⟨⟨false,10945255113⟩,⟨false,10961465524⟩⟩,
        ⟨⟨true,594292165⟩,⟨true,592164659⟩⟩, ⟨⟨false,90763937⟩,⟨false,91049206⟩⟩,
        ⟨⟨true,5723774⟩,⟨true,5685696⟩⟩, ⟨⟨false,888433⟩,⟨false,893581⟩⟩,
        ⟨⟨true,60239⟩,⟨true,59430⟩⟩, ⟨⟨false,9362⟩,⟨false,9615⟩⟩, ⟨⟨true,761⟩,⟨true,563⟩⟩,
        ⟨⟨false,29⟩,⟨false,223⟩⟩, ⟨⟨true,102⟩,⟨false,91⟩⟩], [
        ⟨⟨false,2320729315583⟩,⟨false,2321277542200⟩⟩,
        ⟨⟨true,74091853425⟩,⟨true,73972161875⟩⟩, ⟨⟨false,10990779181⟩,⟨false,11007071155⟩⟩,
        ⟨⟨true,597158677⟩,⟨true,595017868⟩⟩, ⟨⟨false,91209650⟩,⟨false,91496870⟩⟩,
        ⟨⟨true,5753907⟩,⟨true,5715570⟩⟩, ⟨⟨false,893169⟩,⟨false,898349⟩⟩,
        ⟨⟨true,60573⟩,⟨true,59759⟩⟩, ⟨⟨false,9413⟩,⟨false,9666⟩⟩, ⟨⟨true,763⟩,⟨true,569⟩⟩,
        ⟨⟨false,29⟩,⟨false,223⟩⟩, ⟨⟨true,102⟩,⟨false,90⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
        (hz : (⟨⟨false,944892805120⟩,⟨false,962072674304⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 0 bands d0 d1 θ :=
    enclose (p := 0) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,944892805120⟩,⟨false,962072674304⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P0Z27B1
