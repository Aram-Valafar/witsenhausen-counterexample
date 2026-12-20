import Discharge.CalEarly.P0Z9D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P0Z9B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P0Z9D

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

private def midA : Iv := ⟨⟨true,103079215104⟩,⟨true,90194313216⟩⟩
private def halfA : Iv := ⟨⟨false,3622484814631⟩,⟨false,3622486875409⟩⟩
private def midB : Iv := ⟨⟨false,7184477000229⟩,⟨false,7197522194005⟩⟩
private def halfB : Iv := ⟨⟨false,3665071400702⟩,⟨false,3665229631814⟩⟩
private def midDiff : Iv := ⟨⟨true,7287716507221⟩,⟨true,7287556215333⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3610295875554⟩,⟨true,3610209850943⟩⟩,
    ⟨⟨false,128620095359⟩,⟨false,128620098093⟩⟩, ⟨⟨true,6407886⟩,⟨true,5606887⟩⟩,
    ⟨⟨true,22856750⟩,⟨true,22856604⟩⟩, ⟨⟨false,6775⟩,⟨false,7746⟩⟩,
    ⟨⟨false,30108⟩,⟨false,30111⟩⟩, ⟨⟨true,10⟩,⟨true,7⟩⟩, ⟨⟨true,22⟩,⟨true,21⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3610205538853⟩,⟨false,3610300495503⟩⟩,
    ⟨⟨false,128640978907⟩,⟨false,128641340552⟩⟩, ⟨⟨false,431987494⟩,⟨false,432723333⟩⟩,
    ⟨⟨true,20288526⟩,⟨true,20280406⟩⟩, ⟨⟨true,481285⟩,⟨true,480591⟩⟩,
    ⟨⟨false,23908⟩,⟨false,23931⟩⟩, ⟨⟨false,526⟩,⟨false,530⟩⟩, ⟨⟨true,16⟩,⟨true,14⟩⟩,
    ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,480469756079⟩,⟨false,481034223676⟩⟩, [
        ⟨⟨false,478590745478⟩,⟨false,479156393294⟩⟩,
        ⟨⟨true,41643031686⟩,⟨true,41551264423⟩⟩, ⟨⟨false,3742646602⟩,⟨false,3754266655⟩⟩,
        ⟨⟨true,349987166⟩,⟨true,348454984⟩⟩, ⟨⟨false,33399900⟩,⟨false,33595940⟩⟩,
        ⟨⟨true,3306574⟩,⟨true,3281868⟩⟩, ⟨⟨false,329244⟩,⟨false,332355⟩⟩,
        ⟨⟨true,34007⟩,⟨true,33595⟩⟩, ⟨⟨false,3460⟩,⟨false,3545⟩⟩, ⟨⟨true,393⟩,⟨true,341⟩⟩,
        ⟨⟨false,18⟩,⟨false,67⟩⟩, ⟨⟨true,33⟩,⟨false,15⟩⟩], [
        ⟨⟨false,480469756079⟩,⟨false,481034223676⟩⟩,
        ⟨⟨true,41818041555⟩,⟨true,41726299972⟩⟩, ⟨⟨false,3759417587⟩,⟨false,3771076352⟩⟩,
        ⟨⟨true,351641794⟩,⟨true,350103032⟩⟩, ⟨⟨false,33565263⟩,⟨false,33762250⟩⟩,
        ⟨⟨true,3323585⟩,⟨true,3298750⟩⟩, ⟨⟨false,330991⟩,⟨false,334121⟩⟩,
        ⟨⟨true,34190⟩,⟨true,33779⟩⟩, ⟨⟨false,3479⟩,⟨false,3566⟩⟩, ⟨⟨true,395⟩,⟨true,345⟩⟩,
        ⟨⟨false,18⟩,⟨false,68⟩⟩, ⟨⟨true,33⟩,⟨false,15⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1018790330223⟩,⟨false,1019578973275⟩⟩, [
        ⟨⟨false,1016609224751⟩,⟨false,1017400650565⟩⟩,
        ⟨⟨true,57229412522⟩,⟨true,57085295524⟩⟩, ⟨⟨false,4342978659⟩,⟨false,4358497944⟩⟩,
        ⟨⟨true,376399290⟩,⟨true,374603605⟩⟩, ⟨⟨false,34615292⟩,⟨false,34828964⟩⟩,
        ⟨⟨true,3366604⟩,⟨true,3340694⟩⟩, ⟨⟨false,332155⟩,⟨false,335382⟩⟩,
        ⟨⟨true,34186⟩,⟨true,33726⟩⟩, ⟨⟨false,3449⟩,⟨false,3583⟩⟩, ⟨⟨true,425⟩,⟨true,325⟩⟩,
        ⟨⟨false,2⟩,⟨false,99⟩⟩, ⟨⟨true,65⟩,⟨false,31⟩⟩], [
        ⟨⟨false,1018790330223⟩,⟨false,1019578973275⟩⟩,
        ⟨⟨true,57417536014⟩,⟨true,57273512560⟩⟩, ⟨⟨false,4360360200⟩,⟨false,4375922024⟩⟩,
        ⟨⟨true,378083808⟩,⟨true,376281227⟩⟩, ⟨⟨false,34782131⟩,⟨false,34996766⟩⟩,
        ⟨⟨true,3383692⟩,⟨true,3357651⟩⟩, ⟨⟨false,333906⟩,⟨false,337153⟩⟩,
        ⟨⟨true,34370⟩,⟨true,33910⟩⟩, ⟨⟨false,3468⟩,⟨false,3604⟩⟩, ⟨⟨true,427⟩,⟨true,329⟩⟩,
        ⟨⟨false,2⟩,⟨false,100⟩⟩, ⟨⟨true,65⟩,⟨false,31⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,1560209100748⟩,⟨false,1561223805747⟩⟩, [
        ⟨⟨false,1557721915655⟩,⟨false,1558741025662⟩⟩,
        ⟨⟨true,41528336191⟩,⟨true,41331750294⟩⟩, ⟨⟨false,4951230998⟩,⟨false,4970698076⟩⟩,
        ⟨⟨true,349852046⟩,⟨true,347789023⟩⟩, ⟨⟨false,35851474⟩,⟨false,36083054⟩⟩,
        ⟨⟨true,3306669⟩,⟨true,3279535⟩⟩, ⟨⟨false,335128⟩,⟨false,338471⟩⟩,
        ⟨⟨true,34054⟩,⟨true,33542⟩⟩, ⟨⟨false,3439⟩,⟨false,3621⟩⟩, ⟨⟨true,441⟩,⟨true,293⟩⟩,
        ⟨⟨true,14⟩,⟨false,131⟩⟩, ⟨⟨true,81⟩,⟨false,63⟩⟩], [
        ⟨⟨false,1560209100748⟩,⟨false,1561223805747⟩⟩,
        ⟨⟨true,41703077468⟩,⟨true,41506653613⟩⟩, ⟨⟨false,4969233529⟩,⟨false,4988747051⟩⟩,
        ⟨⟨true,351506435⟩,⟨true,349436188⟩⟩, ⟨⟨false,36019817⟩,⟨false,36252385⟩⟩,
        ⟨⟨true,3323680⟩,⟨true,3296414⟩⟩, ⟨⟨false,336882⟩,⟨false,340246⟩⟩,
        ⟨⟨true,34238⟩,⟨true,33726⟩⟩, ⟨⟨false,3458⟩,⟨false,3642⟩⟩, ⟨⟨true,443⟩,⟨true,297⟩⟩,
        ⟨⟨true,14⟩,⟨false,132⟩⟩, ⟨⟨true,81⟩,⟨false,63⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2049022807226⟩,⟨false,2050612714225⟩⟩, [
        ⟨⟨false,2044618383780⟩,⟨false,2046213908047⟩⟩,
        ⟨⟨false,808666559⟩,⟨false,1098560110⟩⟩, ⟨⟨false,8769982318⟩,⟨false,8801324168⟩⟩,
        ⟨⟨false,6141984⟩,⟨false,9772671⟩⟩, ⟨⟨false,70013476⟩,⟨false,70445815⟩⟩,
        ⟨⟨false,53618⟩,⟨false,106070⟩⟩, ⟨⟨false,672566⟩,⟨false,679097⟩⟩,
        ⟨⟨false,405⟩,⟨false,1343⟩⟩, ⟨⟨false,6994⟩,⟨false,7260⟩⟩, ⟨⟨true,90⟩,⟨false,111⟩⟩,
        ⟨⟨false,5⟩,⟨false,199⟩⟩, ⟨⟨true,96⟩,⟨false,96⟩⟩], [
        ⟨⟨false,2049022807226⟩,⟨false,2050612714225⟩⟩,
        ⟨⟨false,812750085⟩,⟨false,1102453893⟩⟩, ⟨⟨false,8805137661⟩,⟨false,8836567539⟩⟩,
        ⟨⟨false,6175027⟩,⟨false,9819697⟩⟩, ⟨⟨false,70351301⟩,⟨false,70785596⟩⟩,
        ⟨⟨false,53925⟩,⟨false,106639⟩⟩, ⟨⟨false,676116⟩,⟨false,682683⟩⟩,
        ⟨⟨false,410⟩,⟨false,1347⟩⟩, ⟨⟨false,7034⟩,⟨false,7302⟩⟩, ⟨⟨true,90⟩,⟨false,108⟩⟩,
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
    ⟨true, ⟨⟨false,931015437154⟩,⟨false,932176451664⟩⟩, [
        ⟨⟨false,927202756772⟩,⟨false,928367737682⟩⟩,
        ⟨⟨true,82663199114⟩,⟨true,82468488647⟩⟩, ⟨⟨false,7589784774⟩,⟨false,7617791474⟩⟩,
        ⟨⟨true,723721783⟩,⟨true,719981788⟩⟩, ⟨⟨false,70102632⟩,⟨false,70584171⟩⟩,
        ⟨⟨true,7038210⟩,⟨true,6977352⟩⟩, ⟨⟨false,707268⟩,⟨false,714903⟩⟩,
        ⟨⟨true,73749⟩,⟨true,72775⟩⟩, ⟨⟨false,7568⟩,⟨false,7721⟩⟩, ⟨⟨true,832⟩,⟨true,778⟩⟩,
        ⟨⟨false,63⟩,⟨false,112⟩⟩, ⟨⟨true,39⟩,⟨false,11⟩⟩], [
        ⟨⟨false,931015437154⟩,⟨false,932176451664⟩⟩,
        ⟨⟨true,83025259420⟩,⟨true,82830033620⟩⟩, ⟨⟨false,7624990610⟩,⟨false,7653106929⟩⟩,
        ⟨⟨true,727243502⟩,⟨true,723486169⟩⟩, ⟨⟨false,70457900⟩,⟨false,70941900⟩⟩,
        ⟨⟨true,7075104⟩,⟨true,7013918⟩⟩, ⟨⟨false,711078⟩,⟨false,718757⟩⟩,
        ⟨⟨true,74160⟩,⟨true,73171⟩⟩, ⟨⟨false,7613⟩,⟨false,7762⟩⟩, ⟨⟨true,836⟩,⟨true,782⟩⟩,
        ⟨⟨false,63⟩,⟨false,112⟩⟩, ⟨⟨true,39⟩,⟨false,11⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,1606041545393⟩,⟨false,1607501004966⟩⟩, [
        ⟨⟨false,1601800281102⟩,⟨false,1603264598305⟩⟩,
        ⟨⟨true,103924464360⟩,⟨true,103649333024⟩⟩, ⟨⟨false,8442425697⟩,⟨false,8476794929⟩⟩,
        ⟨⟨true,762286861⟩,⟨true,758109142⟩⟩, ⟨⟨false,71908943⟩,⟨false,72420004⟩⟩,
        ⟨⟨true,7128961⟩,⟨true,7066103⟩⟩, ⟨⟨false,711727⟩,⟨false,719528⟩⟩,
        ⟨⟨true,74010⟩,⟨true,72987⟩⟩, ⟨⟨false,7561⟩,⟨false,7762⟩⟩, ⟨⟨true,864⟩,⟨true,762⟩⟩,
        ⟨⟨false,47⟩,⟨false,144⟩⟩, ⟨⟨true,71⟩,⟨false,27⟩⟩], [
        ⟨⟨false,1606041545393⟩,⟨false,1607501004966⟩⟩,
        ⟨⟨true,104305738429⟩,⟨true,104030032692⟩⟩, ⟨⟨false,8478539044⟩,⟨false,8513025068⟩⟩,
        ⟨⟨true,765853786⟩,⟨true,761658122⟩⟩, ⟨⟨false,72266458⟩,⟨false,72780028⟩⟩,
        ⟨⟨true,7165975⟩,⟨true,7102786⟩⟩, ⟨⟨false,715541⟩,⟨false,723387⟩⟩,
        ⟨⟨true,74422⟩,⟨true,73383⟩⟩, ⟨⟨false,7606⟩,⟨false,7803⟩⟩, ⟨⟨true,868⟩,⟨true,766⟩⟩,
        ⟨⟨false,47⟩,⟨false,144⟩⟩, ⟨⟨true,71⟩,⟨false,27⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,2044266872657⟩,⟨false,2045909029746⟩⟩, [
        ⟨⟨false,2039809567618⟩,⟨false,2041457216352⟩⟩,
        ⟨⟨true,92336963707⟩,⟨true,92009791986⟩⟩, ⟨⟨false,8872217232⟩,⟨false,8909480147⟩⟩,
        ⟨⟨true,744050001⟩,⟨true,739684053⟩⟩, ⟨⟨false,72741074⟩,⟨false,73264458⟩⟩,
        ⟨⟨true,7089254⟩,⟨true,7025558⟩⟩, ⟨⟨false,713663⟩,⟨false,721556⟩⟩,
        ⟨⟨true,73932⟩,⟨true,72859⟩⟩, ⟨⟨false,7548⟩,⟨false,7797⟩⟩, ⟨⟨true,880⟩,⟨true,730⟩⟩,
        ⟨⟨false,31⟩,⟨false,176⟩⟩, ⟨⟨true,87⟩,⟨false,59⟩⟩], [
        ⟨⟨false,2044266872657⟩,⟨false,2045909029746⟩⟩,
        ⟨⟨true,92709045974⟩,⟨true,92381342552⟩⟩, ⟨⟨false,8908748867⟩,⟨false,8946130780⟩⟩,
        ⟨⟨true,747596949⟩,⟨true,743212859⟩⟩, ⟨⟨false,73099573⟩,⟨false,73625480⟩⟩,
        ⟨⟨true,7126218⟩,⟨true,7062190⟩⟩, ⟨⟨false,717481⟩,⟨false,725417⟩⟩,
        ⟨⟨true,74343⟩,⟨true,73255⟩⟩, ⟨⟨false,7593⟩,⟨false,7838⟩⟩, ⟨⟨true,884⟩,⟨true,734⟩⟩,
        ⟨⟨false,31⟩,⟨false,176⟩⟩, ⟨⟨true,87⟩,⟨false,59⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,2298987571726⟩,⟨false,2300953033962⟩⟩, [
        ⟨⟨false,2293578160545⟩,⟨false,2295549932899⟩⟩,
        ⟨⟨true,70822009054⟩,⟨true,70441779912⟩⟩, ⟨⟨false,10768251701⟩,⟨false,10812034932⟩⟩,
        ⟨⟨true,570862302⟩,⟨true,565723550⟩⟩, ⟨⟨false,89072343⟩,⟨false,89692596⟩⟩,
        ⟨⟨true,5506000⟩,⟨true,5430244⟩⟩, ⟨⟨false,870783⟩,⟨false,880197⟩⟩,
        ⟨⟨true,58044⟩,⟨true,56756⟩⟩, ⟨⟨false,9165⟩,⟨false,9475⟩⟩, ⟨⟨true,734⟩,⟨true,535⟩⟩,
        ⟨⟨false,28⟩,⟨false,221⟩⟩, ⟨⟨true,103⟩,⟨false,91⟩⟩], [
        ⟨⟨false,2298987571726⟩,⟨false,2300953033962⟩⟩,
        ⟨⟨true,71107111856⟩,⟨true,70726338226⟩⟩, ⟨⟨false,10812990517⟩,⟨false,10856897571⟩⟩,
        ⟨⟨true,573613741⟩,⟨true,568454583⟩⟩, ⟨⟨false,89509789⟩,⟨false,90132968⟩⟩,
        ⟨⟨true,5534974⟩,⟨true,5458827⟩⟩, ⟨⟨false,875425⟩,⟨false,884888⟩⟩,
        ⟨⟨true,58366⟩,⟨true,57064⟩⟩, ⟨⟨false,9221⟩,⟨false,9525⟩⟩, ⟨⟨true,737⟩,⟨true,537⟩⟩,
        ⟨⟨false,28⟩,⟨false,221⟩⟩, ⟨⟨true,103⟩,⟨false,91⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
        (hz : (⟨⟨true,549755813888⟩,⟨true,481036337152⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 0 bands d0 d1 θ :=
    enclose (p := 0) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,549755813888⟩,⟨true,481036337152⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P0Z9B0
