import Discharge.CalEarly.P1Z33D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z33B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P1Z33D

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

private def midA : Iv := ⟨⟨false,7256190540346⟩,⟨false,7259451128934⟩⟩
private def halfA : Iv := ⟨⟨false,3665924016785⟩,⟨false,3665963216757⟩⟩
private def midB : Iv := ⟨⟨false,14719442370085⟩,⟨false,14722819771264⟩⟩
private def halfB : Iv := ⟨⟨false,3797327812949⟩,⟨false,3797405425579⟩⟩
private def midDiff : Iv := ⟨⟨true,7463368642333⟩,⟨true,7463251829737⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3707112214273⟩,⟨true,3707049438611⟩⟩,
    ⟨⟨false,128642821103⟩,⟨false,128642908575⟩⟩, ⟨⟨false,436032114⟩,⟨false,436215827⟩⟩,
    ⟨⟨true,20244284⟩,⟨true,20242257⟩⟩, ⟨⟨true,484547⟩,⟨true,484370⟩⟩,
    ⟨⟨false,23822⟩,⟨false,23831⟩⟩, ⟨⟨false,530⟩,⟨false,533⟩⟩, ⟨⟨true,16⟩,⟨true,14⟩⟩,
    ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3707048808773⟩,⟨false,3707112899429⟩⟩,
    ⟨⟨false,129410383372⟩,⟨false,129411075208⟩⟩, ⟨⟨false,820014072⟩,⟨false,820173280⟩⟩,
    ⟨⟨true,15702840⟩,⟨true,15701184⟩⟩, ⟨⟨true,774488⟩,⟨true,774380⟩⟩,
    ⟨⟨false,14964⟩,⟨false,14971⟩⟩, ⟨⟨false,815⟩,⟨false,818⟩⟩, ⟨⟨true,10⟩,⟨true,8⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,937291275183⟩,⟨false,937592216745⟩⟩, [
        ⟨⟨false,933457992416⟩,⟨false,933764254623⟩⟩,
        ⟨⟨true,83084189679⟩,⟨true,82995506119⟩⟩, ⟨⟨false,7635707746⟩,⟨false,7651404949⟩⟩,
        ⟨⟨true,726440155⟩,⟨true,724095608⟩⟩, ⟨⟨false,70479183⟩,⟨false,70803726⟩⟩,
        ⟨⟨true,7055566⟩,⟨true,7012370⟩⟩, ⟨⟨false,710557⟩,⟨false,716205⟩⟩,
        ⟨⟨true,73836⟩,⟨true,73085⟩⟩, ⟨⟨false,7598⟩,⟨false,7724⟩⟩, ⟨⟨true,832⟩,⟨true,780⟩⟩,
        ⟨⟨false,63⟩,⟨false,112⟩⟩, ⟨⟨true,38⟩,⟨false,11⟩⟩], [
        ⟨⟨false,937291275183⟩,⟨false,937592216745⟩⟩,
        ⟨⟨true,83447836663⟩,⟨true,83358888151⟩⟩, ⟨⟨false,7671080949⟩,⟨false,7686851800⟩⟩,
        ⟨⟨true,729972665⟩,⟨true,727615460⟩⟩, ⟨⟨false,70835891⟩,⟨false,71162317⟩⟩,
        ⟨⟨true,7092529⟩,⟨true,7049071⟩⟩, ⟨⟨false,714382⟩,⟨false,720062⟩⟩,
        ⟨⟨true,74244⟩,⟨true,73482⟩⟩, ⟨⟨false,7642⟩,⟨false,7767⟩⟩, ⟨⟨true,837⟩,⟨true,784⟩⟩,
        ⟨⟨false,64⟩,⟨false,113⟩⟩, ⟨⟨true,38⟩,⟨false,11⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1613909955236⟩,⟨false,1614292202056⟩⟩, [
        ⟨⟨false,1609648374742⟩,⟨false,1610036311544⟩⟩,
        ⟨⟨true,104347637549⟩,⟨true,104207213424⟩⟩, ⟨⟨false,8489121029⟩,⟨false,8509535171⟩⟩,
        ⟨⟨true,764919641⟩,⟨true,762232065⟩⟩, ⟨⟨false,72284609⟩,⟨false,72633185⟩⟩,
        ⟨⟨true,7145885⟩,⟨true,7101011⟩⟩, ⟨⟨false,715002⟩,⟨false,720802⟩⟩,
        ⟨⟨true,74097⟩,⟨true,73296⟩⟩, ⟨⟨false,7591⟩,⟨false,7765⟩⟩, ⟨⟨true,864⟩,⟨true,764⟩⟩,
        ⟨⟨false,47⟩,⟨false,144⟩⟩, ⟨⟨true,70⟩,⟨false,27⟩⟩], [
        ⟨⟨false,1613909955236⟩,⟨false,1614292202056⟩⟩,
        ⟨⟨true,104730481090⟩,⟨true,104589729174⟩⟩, ⟨⟨false,8525400146⟩,⟨false,8545894673⟩⟩,
        ⟨⟨true,768497193⟩,⟨true,765796416⟩⟩, ⟨⟨false,72643558⟩,⟨false,72994059⟩⟩,
        ⟨⟨true,7182967⟩,⟨true,7137827⟩⟩, ⟨⟨false,718834⟩,⟨false,724664⟩⟩,
        ⟨⟨true,74505⟩,⟨true,73694⟩⟩, ⟨⟨false,7635⟩,⟨false,7808⟩⟩, ⟨⟨true,869⟩,⟨true,768⟩⟩,
        ⟨⟨false,48⟩,⟨false,145⟩⟩, ⟨⟨true,70⟩,⟨false,27⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2051359271088⟩,⟨false,2051801817020⟩⟩, [
        ⟨⟨false,2046881672053⟩,⟨false,2047330295068⟩⟩,
        ⟨⟨true,92753897288⟩,⟨true,92579035434⟩⟩, ⟨⟨false,8919558720⟩,⟨false,8941977373⟩⟩,
        ⟨⟨true,746634337⟩,⟨true,743806041⟩⟩, ⟨⟨false,73119992⟩,⟨false,73478274⟩⟩,
        ⟨⟨true,7105970⟩,⟨true,7060402⟩⟩, ⟨⟨false,716952⟩,⟨false,722834⟩⟩,
        ⟨⟨true,74018⟩,⟨true,73168⟩⟩, ⟨⟨false,7578⟩,⟨false,7800⟩⟩, ⟨⟨true,880⟩,⟨true,732⟩⟩,
        ⟨⟨false,31⟩,⟨false,176⟩⟩, ⟨⟨true,86⟩,⟨false,59⟩⟩], [
        ⟨⟨false,2051359271088⟩,⟨false,2051801817020⟩⟩,
        ⟨⟨true,93127537689⟩,⟨true,92952388630⟩⟩, ⟨⟨false,8956257204⟩,⟨false,8978758237⟩⟩,
        ⟨⟨true,750191830⟩,⟨true,747350165⟩⟩, ⟨⟨false,73479927⟩,⟨false,73840151⟩⟩,
        ⟨⟨true,7143001⟩,⟨true,7097169⟩⟩, ⟨⟨false,720787⟩,⟨false,726700⟩⟩,
        ⟨⟨true,74425⟩,⟨true,73566⟩⟩, ⟨⟨false,7622⟩,⟨false,7843⟩⟩, ⟨⟨true,885⟩,⟨true,736⟩⟩,
        ⟨⟨false,32⟩,⟨false,177⟩⟩, ⟨⟨true,86⟩,⟨false,59⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2304651692884⟩,⟨false,2305190774086⟩⟩, [
        ⟨⟨false,2299226568369⟩,⟨false,2299772813016⟩⟩,
        ⟨⟨true,71343224048⟩,⟨true,71142933634⟩⟩, ⟨⟨false,10807736546⟩,⟨false,10833559059⟩⟩,
        ⟨⟨true,574048803⟩,⟨true,570791545⟩⟩, ⟨⟨false,89405017⟩,⟨false,89822458⟩⟩,
        ⟨⟨true,5526189⟩,⟨true,5472704⟩⟩, ⟨⟨false,873829⟩,⟨false,880772⟩⟩,
        ⟨⟨true,58144⟩,⟨true,57130⟩⟩, ⟨⟨false,9193⟩,⟨false,9472⟩⟩, ⟨⟨true,734⟩,⟨true,537⟩⟩,
        ⟨⟨false,28⟩,⟨false,221⟩⟩, ⟨⟨true,102⟩,⟨false,91⟩⟩], [
        ⟨⟨false,2304651692884⟩,⟨false,2305190774086⟩⟩,
        ⟨⟨true,71630243954⟩,⟨true,71429710815⟩⟩, ⟨⟨false,10852613766⟩,⟨false,10878515196⟩⟩,
        ⟨⟨true,576813022⟩,⟨true,573541210⟩⟩, ⟨⟨false,89843722⟩,⟨false,90263383⟩⟩,
        ⟨⟨true,5555245⟩,⟨true,5501447⟩⟩, ⟨⟨false,878484⟩,⟨false,885468⟩⟩,
        ⟨⟨true,58466⟩,⟨true,57440⟩⟩, ⟨⟨false,9249⟩,⟨false,9524⟩⟩, ⟨⟨true,738⟩,⟨true,540⟩⟩,
        ⟨⟨false,29⟩,⟨false,222⟩⟩, ⟨⟨true,102⟩,⟨false,91⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
    ⟨true, ⟨⟨false,1959033225933⟩,⟨false,1960024531892⟩⟩, [
        ⟨⟨false,1950551424962⟩,⟨false,1951542249136⟩⟩,
        ⟨⟨true,179013026662⟩,⟨true,178750111409⟩⟩,
        ⟨⟨false,16900794450⟩,⟨false,16945408906⟩⟩, ⟨⟨true,1648430332⟩,⟨true,1641864648⟩⟩,
        ⟨⟨false,163206340⟩,⟨false,164111227⟩⟩, ⟨⟨true,16657315⟩,⟨true,16536882⟩⟩,
        ⟨⟨false,1702362⟩,⟨false,1718086⟩⟩, ⟨⟨true,179595⟩,⟨true,177543⟩⟩,
        ⟨⟨false,18705⟩,⟨false,18998⟩⟩, ⟨⟨true,2046⟩,⟨true,1970⟩⟩,
        ⟨⟨false,191⟩,⟨false,242⟩⟩, ⟨⟨true,52⟩,⟨true,2⟩⟩], [
        ⟨⟨false,1959033225933⟩,⟨false,1960024531892⟩⟩,
        ⟨⟨true,179838259483⟩,⟨true,179574181792⟩⟩,
        ⟨⟨false,16982718106⟩,⟨false,17027572221⟩⟩, ⟨⟨true,1656770364⟩,⟨true,1650166418⟩⟩,
        ⟨⟨false,164061046⟩,⟨false,164971463⟩⟩, ⟨⟨true,16747230⟩,⟨true,16626038⟩⟩,
        ⟨⟨false,1711761⟩,⟨false,1727590⟩⟩, ⟨⟨true,180610⟩,⟨true,178544⟩⟩,
        ⟨⟨false,18811⟩,⟨false,19108⟩⟩, ⟨⟨true,2058⟩,⟨true,1983⟩⟩,
        ⟨⟨false,193⟩,⟨false,243⟩⟩, ⟨⟨true,52⟩,⟨true,2⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,2841406300603⟩,⟨false,2842698072662⟩⟩, [
        ⟨⟨false,2832288176136⟩,⟨false,2833579188250⟩⟩,
        ⟨⟨true,209226610073⟩,⟨true,208871277830⟩⟩,
        ⟨⟨false,18168935561⟩,⟨false,18221690237⟩⟩, ⟨⟨true,1707486027⟩,⟨true,1700319772⟩⟩,
        ⟨⟨false,166040840⟩,⟨false,166988256⟩⟩, ⟨⟨true,16802265⟩,⟨true,16678860⟩⟩,
        ⟨⟨false,1709622⟩,⟨false,1725583⟩⟩, ⟨⟨true,180011⟩,⟨true,177905⟩⟩,
        ⟨⟨false,18706⟩,⟨false,19047⟩⟩, ⟨⟨true,2078⟩,⟨true,1954⟩⟩,
        ⟨⟨false,175⟩,⟨false,274⟩⟩, ⟨⟨true,84⟩,⟨false,14⟩⟩], [
        ⟨⟨false,2841406300603⟩,⟨false,2842698072662⟩⟩,
        ⟨⟨true,210081301635⟩,⟨true,209724680649⟩⟩,
        ⟨⟨false,18252281789⟩,⟨false,18305288578⟩⟩, ⟨⟨true,1715898336⟩,⟨true,1708692820⟩⟩,
        ⟨⟨false,166899199⟩,⟨false,167852219⟩⟩, ⟨⟨true,16892377⟩,⟨true,16768204⟩⟩,
        ⟨⟨false,1719029⟩,⟨false,1735098⟩⟩, ⟨⟨true,181026⟩,⟨true,178906⟩⟩,
        ⟨⟨false,18812⟩,⟨false,19157⟩⟩, ⟨⟨true,2090⟩,⟨true,1967⟩⟩,
        ⟨⟨false,177⟩,⟨false,275⟩⟩, ⟨⟨true,84⟩,⟨false,14⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,3194514864630⟩,⟨false,3195940663552⟩⟩, [
        ⟨⟨false,3185245757256⟩,⟨false,3186671200415⟩⟩,
        ⟨⟨true,200759983767⟩,⟨true,200371235101⟩⟩,
        ⟨⟨false,18469591004⟩,⟨false,18523876986⟩⟩, ⟨⟨true,1695041846⟩,⟨true,1687781394⟩⟩,
        ⟨⟨false,166599934⟩,⟨false,167553744⟩⟩, ⟨⟨true,16775856⟩,⟨true,16651985⟩⟩,
        ⟨⟨false,1710895⟩,⟨false,1726925⟩⟩, ⟨⟨true,179965⟩,⟨true,177811⟩⟩,
        ⟨⟨false,18691⟩,⟨false,19080⟩⟩, ⟨⟨true,2094⟩,⟨true,1922⟩⟩,
        ⟨⟨false,159⟩,⟨false,306⟩⟩, ⟨⟨true,100⟩,⟨false,46⟩⟩], [
        ⟨⟨false,3194514864630⟩,⟨false,3195940663552⟩⟩,
        ⟨⟨true,201608413941⟩,⟨true,201218401396⟩⟩,
        ⟨⟨false,18553218878⟩,⟨false,18607756296⟩⟩, ⟨⟨true,1703440877⟩,⟨true,1696141066⟩⟩,
        ⟨⟨false,167458942⟩,⟨false,168418366⟩⟩, ⟨⟨true,16865935⟩,⟨true,16741297⟩⟩,
        ⟨⟨false,1720306⟩,⟨false,1736442⟩⟩, ⟨⟨true,180980⟩,⟨true,178812⟩⟩,
        ⟨⟨false,18797⟩,⟨false,19190⟩⟩, ⟨⟨true,2106⟩,⟨true,1935⟩⟩,
        ⟨⟨false,161⟩,⟨false,307⟩⟩, ⟨⟨true,100⟩,⟨false,46⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,3320056731732⟩,⟨false,3321570004109⟩⟩, [
        ⟨⟨false,3310337970670⟩,⟨false,3311851507399⟩⟩,
        ⟨⟨true,190381505193⟩,⟨true,189979697797⟩⟩,
        ⟨⟨false,19365449579⟩,⟨false,19421649822⟩⟩, ⟨⟨true,1614696371⟩,⟨true,1607214504⟩⟩,
        ⟨⟨false,174061981⟩,⟨false,175042307⟩⟩, ⟨⟨true,16061157⟩,⟨true,15933822⟩⟩,
        ⟨⟨false,1781175⟩,⟨false,1797687⟩⟩, ⟨⟨true,172910⟩,⟨true,170665⟩⟩,
        ⟨⟨false,19393⟩,⟨false,19835⟩⟩, ⟨⟨true,2042⟩,⟨true,1821⟩⟩,
        ⟨⟨false,147⟩,⟨false,342⟩⟩, ⟨⟨true,116⟩,⟨false,78⟩⟩], [
        ⟨⟨false,3320056731732⟩,⟨false,3321570004109⟩⟩,
        ⟨⟨true,191189612211⟩,⟨true,190786551714⟩⟩,
        ⟨⟨false,19452823848⟩,⟨false,19509275696⟩⟩, ⟨⟨true,1622736367⟩,⟨true,1615214999⟩⟩,
        ⟨⟨false,174956305⟩,⟨false,175942318⟩⟩, ⟨⟨true,16147683⟩,⟨true,16019566⟩⟩,
        ⟨⟨false,1790952⟩,⟨false,1807570⟩⟩, ⟨⟨true,173887⟩,⟨true,171630⟩⟩,
        ⟨⟨false,19504⟩,⟨false,19948⟩⟩, ⟨⟨true,2053⟩,⟨true,1833⟩⟩,
        ⟨⟨false,149⟩,⟨false,343⟩⟩, ⟨⟨true,116⟩,⟨false,78⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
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
        (hz : (⟨⟨true,171798691840⟩,⟨true,154618822656⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 1 bands d0 d1 θ :=
    enclose (p := 1) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,171798691840⟩,⟨true,154618822656⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z33B0
