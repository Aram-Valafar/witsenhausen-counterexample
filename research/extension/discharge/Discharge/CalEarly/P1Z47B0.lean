import Discharge.CalEarly.P1Z47D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z47B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P1Z47D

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

private def midA : Iv := ⟨⟨false,7347482016893⟩,⟨false,7350742917123⟩⟩
private def halfA : Iv := ⟨⟨false,3667019093581⟩,⟨false,3667058450637⟩⟩
private def midB : Iv := ⟨⟨false,14813999730312⟩,⟨false,14817377746286⟩⟩
private def halfB : Iv := ⟨⟨false,3799498619833⟩,⟨false,3799576378531⟩⟩
private def midDiff : Iv := ⟨⟨true,7466634829165⟩,⟨true,7466517713416⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3708876690836⟩,⟨true,3708812019824⟩⟩,
    ⟨⟨false,128645246223⟩,⟨false,128645334987⟩⟩, ⟨⟨false,441170986⟩,⟨false,441354810⟩⟩,
    ⟨⟨true,20187758⟩,⟨true,20185728⟩⟩, ⟨⟨true,489324⟩,⟨true,489146⟩⟩,
    ⟨⟨false,23694⟩,⟨false,23703⟩⟩, ⟨⟨false,534⟩,⟨false,538⟩⟩, ⟨⟨true,15⟩,⟨true,13⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3708812787428⟩,⟨false,3708875978541⟩⟩,
    ⟨⟨false,129429699007⟩,⟨false,129430394196⟩⟩, ⟨⟨false,824468897⟩,⟨false,824628167⟩⟩,
    ⟨⟨true,15656896⟩,⟨true,15655235⟩⟩, ⟨⟨true,777372⟩,⟨true,777264⟩⟩,
    ⟨⟨false,14887⟩,⟨false,14894⟩⟩, ⟨⟨false,819⟩,⟨false,822⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,945343832045⟩,⟨false,945646764395⟩⟩, [
        ⟨⟨false,941475314058⟩,⟨false,941783778273⟩⟩,
        ⟨⟨true,83824227992⟩,⟨true,83732835464⟩⟩, ⟨⟨false,7705559492⟩,⟨false,7721731829⟩⟩,
        ⟨⟨true,733296069⟩,⟨true,730884183⟩⟩, ⟨⟨false,71153329⟩,⟨false,71486697⟩⟩,
        ⟨⟨true,7124850⟩,⟨true,7080534⟩⟩, ⟨⟨false,717553⟩,⟨false,723338⟩⟩,
        ⟨⟨true,74583⟩,⟨true,73808⟩⟩, ⟨⟨false,7675⟩,⟨false,7801⟩⟩, ⟨⟨true,840⟩,⟨true,788⟩⟩,
        ⟨⟨false,64⟩,⟨false,114⟩⟩, ⟨⟨true,38⟩,⟨false,11⟩⟩], [
        ⟨⟨false,945343832045⟩,⟨false,945646764395⟩⟩,
        ⟨⟨true,84191293899⟩,⟨true,84099638006⟩⟩, ⟨⟨false,7741272353⟩,⟨false,7757519345⟩⟩,
        ⟨⟨true,736863147⟩,⟨true,734438372⟩⟩, ⟨⟨false,71513558⟩,⟨false,71848850⟩⟩,
        ⟨⟨true,7162184⟩,⟨true,7117598⟩⟩, ⟨⟨false,721414⟩,⟨false,727240⟩⟩,
        ⟨⟨true,74995⟩,⟨true,74214⟩⟩, ⟨⟨false,7717⟩,⟨false,7845⟩⟩, ⟨⟨true,847⟩,⟨true,792⟩⟩,
        ⟨⟨false,64⟩,⟨false,114⟩⟩, ⟨⟨true,38⟩,⟨false,11⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1623997593597⟩,⟨false,1624383132093⟩⟩, [
        ⟨⟨false,1619698906109⟩,⟨false,1620090236569⟩⟩,
        ⟨⟨true,105173423810⟩,⟨true,105028781017⟩⟩, ⟨⟨false,8562772107⟩,⟨false,8583763692⟩⟩,
        ⟨⟨true,771963461⟩,⟨true,769201954⟩⟩, ⟨⟨false,72967726⟩,⟨false,73325546⟩⟩,
        ⟨⟨true,7215650⟩,⟨true,7169630⟩⟩, ⟨⟨false,722021⟩,⟨false,727959⟩⟩,
        ⟨⟨true,74844⟩,⟨true,74021⟩⟩, ⟨⟨false,7668⟩,⟨false,7842⟩⟩, ⟨⟨true,872⟩,⟨true,772⟩⟩,
        ⟨⟨false,48⟩,⟨false,146⟩⟩, ⟨⟨true,70⟩,⟨false,27⟩⟩], [
        ⟨⟨false,1623997593597⟩,⟨false,1624383132093⟩⟩,
        ⟨⟨true,105559778636⟩,⟨true,105414809641⟩⟩, ⟨⟨false,8599395442⟩,⟨false,8620468490⟩⟩,
        ⟨⟨true,775575822⟩,⟨true,772800861⟩⟩, ⟨⟨false,73330208⟩,⟨false,73689994⟩⟩,
        ⟨⟨true,7253103⟩,⟨true,7206808⟩⟩, ⟨⟨false,725890⟩,⟨false,731866⟩⟩,
        ⟨⟨true,75257⟩,⟨true,74427⟩⟩, ⟨⟨false,7710⟩,⟨false,7886⟩⟩, ⟨⟨true,879⟩,⟨true,776⟩⟩,
        ⟨⟨false,48⟩,⟨false,146⟩⟩, ⟨⟨true,70⟩,⟨false,27⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2060305488939⟩,⟨false,2060751965114⟩⟩, [
        ⟨⟨false,2055791701087⟩,⟨false,2056244376720⟩⟩,
        ⟨⟨true,93623694458⟩,⟨true,93443874527⟩⟩, ⟨⟨false,8991338930⟩,⟨false,9014365320⟩⟩,
        ⟨⟨true,753763974⟩,⟨true,750860249⟩⟩, ⟨⟨false,73798981⟩,⟨false,74166592⟩⟩,
        ⟨⟨true,7175941⟩,⟨true,7129224⟩⟩, ⟨⟨false,723961⟩,⟨false,729981⟩⟩,
        ⟨⟨true,74765⟩,⟨true,73893⟩⟩, ⟨⟨false,7655⟩,⟨false,7877⟩⟩, ⟨⟨true,888⟩,⟨true,740⟩⟩,
        ⟨⟨false,32⟩,⟨false,178⟩⟩, ⟨⟨true,86⟩,⟨false,59⟩⟩], [
        ⟨⟨false,2060305488939⟩,⟨false,2060751965114⟩⟩,
        ⟨⟨true,94000888639⟩,⟨true,93820783224⟩⟩, ⟨⟨false,9028379604⟩,⟨false,9051489423⟩⟩,
        ⟨⟨true,757356379⟩,⟨true,754439029⟩⟩, ⟨⟨false,74162450⟩,⟨false,74532034⟩⟩,
        ⟨⟨true,7213344⟩,⟨true,7166349⟩⟩, ⟨⟨false,727832⟩,⟨false,733890⟩⟩,
        ⟨⟨true,75178⟩,⟨true,74299⟩⟩, ⟨⟨false,7697⟩,⟨false,7921⟩⟩, ⟨⟨true,895⟩,⟨true,744⟩⟩,
        ⟨⟨false,32⟩,⟨false,178⟩⟩, ⟨⟨true,86⟩,⟨false,59⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2311505731383⟩,⟨false,2312048558693⟩⟩, [
        ⟨⟨false,2306052767055⟩,⟨false,2306602910275⟩⟩,
        ⟨⟨true,72396390656⟩,⟨true,72190903503⟩⟩, ⟨⟨false,10862801387⟩,⟨false,10889282096⟩⟩,
        ⟨⟨true,582750042⟩,⟨true,579411662⟩⟩, ⟨⟨false,89932168⟩,⟨false,90359515⟩⟩,
        ⟨⟨true,5611177⟩,⟨true,5556481⟩⟩, ⟨⟨false,879323⟩,⟨false,886413⟩⟩,
        ⟨⟨true,59044⟩,⟨true,58009⟩⟩, ⟨⟨false,9256⟩,⟨false,9533⟩⟩, ⟨⟨true,743⟩,⟨true,546⟩⟩,
        ⟨⟨false,28⟩,⟨false,223⟩⟩, ⟨⟨true,102⟩,⟨false,91⟩⟩], [
        ⟨⟨false,2311505731383⟩,⟨false,2312048558693⟩⟩,
        ⟨⟨true,72687750165⟩,⟨true,72482022874⟩⟩, ⟨⟨false,10907944789⟩,⟨false,10934505551⟩⟩,
        ⟨⟨true,585556688⟩,⟨true,582203496⟩⟩, ⟨⟨false,90373653⟩,⟨false,90803247⟩⟩,
        ⟨⟨true,5640676⟩,⟨true,5585667⟩⟩, ⟨⟨false,884009⟩,⟨false,891140⟩⟩,
        ⟨⟨true,59375⟩,⟨true,58332⟩⟩, ⟨⟨false,9306⟩,⟨false,9585⟩⟩, ⟨⟨true,749⟩,⟨true,550⟩⟩,
        ⟨⟨false,29⟩,⟨false,223⟩⟩, ⟨⟨true,102⟩,⟨false,91⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
    ⟨true, ⟨⟨false,1978587606020⟩,⟨false,1979596125213⟩⟩, [
        ⟨⟨false,1970013756354⟩,⟨false,1971021571506⟩⟩,
        ⟨⟨true,180881936363⟩,⟨true,180616818688⟩⟩,
        ⟨⟨false,17084475613⟩,⟨false,17129417477⟩⟩, ⟨⟨true,1666952076⟩,⟨true,1660337519⟩⟩,
        ⟨⟨false,165098563⟩,⟨false,166010543⟩⟩, ⟨⟨true,16855127⟩,⟨true,16733694⟩⟩,
        ⟨⟨false,1723090⟩,⟨false,1738957⟩⟩, ⟨⟨true,181822⟩,⟨true,179751⟩⟩,
        ⟨⟨false,18940⟩,⟨false,19236⟩⟩, ⟨⟨true,2070⟩,⟨true,1996⟩⟩,
        ⟨⟨false,194⟩,⟨false,244⟩⟩, ⟨⟨true,52⟩,⟨true,2⟩⟩], [
        ⟨⟨false,1978587606020⟩,⟨false,1979596125213⟩⟩,
        ⟨⟨true,181716456649⟩,⟨true,181450148343⟩⟩,
        ⟨⟨false,17167347896⟩,⟨false,17212533146⟩⟩, ⟨⟨true,1675391290⟩,⟨true,1668737974⟩⟩,
        ⟨⟨false,165963666⟩,⟨false,166881238⟩⟩, ⟨⟨true,16946158⟩,⟨true,16823958⟩⟩,
        ⟨⟨false,1732612⟩,⟨false,1748581⟩⟩, ⟨⟨true,182850⟩,⟨true,180762⟩⟩,
        ⟨⟨false,19052⟩,⟨false,19348⟩⟩, ⟨⟨true,2084⟩,⟨true,2008⟩⟩,
        ⟨⟨false,194⟩,⟨false,246⟩⟩, ⟨⟨true,52⟩,⟨true,2⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,2864201003850⟩,⟨false,2865514606141⟩⟩, [
        ⟨⟨false,2854987389735⟩,⟨false,2856299975769⟩⟩,
        ⟨⟨true,211240163204⟩,⟨true,210882649292⟩⟩,
        ⟨⟨false,18359523231⟩,⟨false,18412615288⟩⟩, ⟨⟨true,1726354594⟩,⟨true,1719138071⟩⟩,
        ⟨⟨false,167950874⟩,⟨false,168905518⟩⟩, ⟨⟨true,17001030⟩,⟨true,16876607⟩⟩,
        ⟨⟨false,1730400⟩,⟨false,1746506⟩⟩, ⟨⟨true,182240⟩,⟨true,180115⟩⟩,
        ⟨⟨false,18941⟩,⟨false,19285⟩⟩, ⟨⟨true,2102⟩,⟨true,1980⟩⟩,
        ⟨⟨false,178⟩,⟨false,276⟩⟩, ⟨⟨true,84⟩,⟨false,14⟩⟩], [
        ⟨⟨false,2864201003850⟩,⟨false,2865514606141⟩⟩,
        ⟨⟨true,212104316264⟩,⟨true,211745483713⟩⟩,
        ⟨⟨false,18443826978⟩,⟨false,18497174986⟩⟩, ⟨⟨true,1734866564⟩,⟨true,1727610276⟩⟩,
        ⟨⟨false,168819661⟩,⟨false,169779964⟩⟩, ⟨⟨true,17092258⟩,⟨true,16967063⟩⟩,
        ⟨⟨false,1739932⟩,⟨false,1756140⟩⟩, ⟨⟨true,183270⟩,⟨true,181126⟩⟩,
        ⟨⟨false,19053⟩,⟨false,19397⟩⟩, ⟨⟨true,2116⟩,⟨true,1992⟩⟩,
        ⟨⟨false,178⟩,⟨false,278⟩⟩, ⟨⟨true,84⟩,⟨false,14⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,3216344951634⟩,⟨false,3217793727042⟩⟩, [
        ⟨⟨false,3206981041904⟩,⟨false,3208429198100⟩⟩,
        ⟨⟨true,202807299260⟩,⟨true,202416681844⟩⟩,
        ⟨⟨false,18658820825⟩,⟨false,18713426402⟩⟩, ⟨⟨true,1713969973⟩,⟨true,1706660463⟩⟩,
        ⟨⟨false,168507212⟩,⟨false,169468180⟩⟩, ⟨⟨true,16974752⟩,⟨true,16849869⟩⟩,
        ⟨⟨false,1731668⟩,⟨false,1747843⟩⟩, ⟨⟨true,182194⟩,⟨true,180021⟩⟩,
        ⟨⟨false,18926⟩,⟨false,19318⟩⟩, ⟨⟨true,2118⟩,⟨true,1948⟩⟩,
        ⟨⟨false,162⟩,⟨false,308⟩⟩, ⟨⟨true,100⟩,⟨false,46⟩⟩], [
        ⟨⟨false,3216344951634⟩,⟨false,3217793727042⟩⟩,
        ⟨⟨true,203665221176⟩,⟨true,203273309697⟩⟩,
        ⟨⟨false,18743404817⟩,⟨false,18798265676⟩⟩, ⟨⟨true,1722468728⟩,⟨true,1715119359⟩⟩,
        ⟨⟨false,169376643⟩,⟨false,170343280⟩⟩, ⟨⟨true,17065948⟩,⟨true,16940293⟩⟩,
        ⟨⟨false,1741202⟩,⟨false,1757477⟩⟩, ⟨⟨true,183224⟩,⟨true,181032⟩⟩,
        ⟨⟨false,19038⟩,⟨false,19430⟩⟩, ⟨⟨true,2132⟩,⟨true,1960⟩⟩,
        ⟨⟨false,162⟩,⟨false,310⟩⟩, ⟨⟨true,100⟩,⟨false,46⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,3340728238748⟩,⟨false,3342264335649⟩⟩, [
        ⟨⟨false,3330919025567⟩,⟨false,3332455109838⟩⟩,
        ⟨⟨true,192526839347⟩,⟨true,192123388756⟩⟩,
        ⟨⟨false,19546027475⟩,⟨false,19602514764⟩⟩, ⟨⟨true,1634415597⟩,⟨true,1626888664⟩⟩,
        ⟨⟨false,175894658⟩,⟨false,176881628⟩⟩, ⟨⟨true,16267278⟩,⟨true,16138998⟩⟩,
        ⟨⟨false,1801236⟩,⟨false,1817878⟩⟩, ⟨⟨true,175211⟩,⟨true,172948⟩⟩,
        ⟨⟨false,19619⟩,⟨false,20066⟩⟩, ⟨⟨true,2066⟩,⟨true,1848⟩⟩,
        ⟨⟨false,149⟩,⟨false,344⟩⟩, ⟨⟨true,116⟩,⟨false,78⟩⟩], [
        ⟨⟨false,3340728238748⟩,⟨false,3342264335649⟩⟩,
        ⟨⟨true,193344835856⟩,⟨true,192940101395⟩⟩,
        ⟨⟨false,19634320335⟩,⟨false,19691063091⟩⟩, ⟨⟨true,1642558959⟩,⟨true,1634992019⟩⟩,
        ⟨⟨false,176799047⟩,⟨false,177791754⟩⟩, ⟨⟨true,16354958⟩,⟨true,16225886⟩⟩,
        ⟨⟨false,1811129⟩,⟨false,1827876⟩⟩, ⟨⟨true,176205⟩,⟨true,173921⟩⟩,
        ⟨⟨false,19738⟩,⟨false,20180⟩⟩, ⟨⟨true,2080⟩,⟨true,1860⟩⟩,
        ⟨⟨false,150⟩,⟨false,346⟩⟩, ⟨⟨true,116⟩,⟨false,78⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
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
        (hz : (⟨⟨false,309237645312⟩,⟨false,326417514496⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 1 bands d0 d1 θ :=
    enclose (p := 1) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,309237645312⟩,⟨false,326417514496⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z47B0
