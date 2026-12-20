import Discharge.CalEarly.P1Z62D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z62B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P1Z62D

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

private def midA : Iv := ⟨⟨false,7402922028431⟩,⟨false,7404552768556⟩⟩
private def halfA : Iv := ⟨⟨false,3667690535608⟩,⟨false,3667710360321⟩⟩
private def midB : Iv := ⟨⟨false,14871435277174⟩,⟨false,14873124857331⟩⟩
private def halfB : Iv := ⟨⟨false,3800822713130⟩,⟨false,3800861728458⟩⟩
private def midDiff : Iv := ⟨⟨true,7468572088777⟩,⟨true,7468513248740⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3709922177490⟩,⟨true,3709889063220⟩⟩,
    ⟨⟨false,128646773120⟩,⟨false,128646818711⟩⟩, ⟨⟨false,444286447⟩,⟨false,444378466⟩⟩,
    ⟨⟨true,20153298⟩,⟨true,20152276⟩⟩, ⟨⟨true,492120⟩,⟨true,492028⟩⟩,
    ⟨⟨false,23619⟩,⟨false,23626⟩⟩, ⟨⟨false,537⟩,⟨false,541⟩⟩, ⟨⟨true,15⟩,⟨true,13⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3709889755485⟩,⟨false,3709921499052⟩⟩,
    ⟨⟨false,129441566925⟩,⟨false,129441917646⟩⟩, ⟨⟨false,827171141⟩,⟨false,827250836⟩⟩,
    ⟨⟨true,15629217⟩,⟨true,15628378⟩⟩, ⟨⟨true,779071⟩,⟨true,779013⟩⟩,
    ⟨⟨false,14842⟩,⟨false,14847⟩⟩, ⟨⟨false,821⟩,⟨false,825⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,950272640187⟩,⟨false,950430081390⟩⟩, [
        ⟨⟨false,946382592732⟩,⟨false,946543803000⟩⟩,
        ⟨⟨true,84263198999⟩,⟨true,84212053215⟩⟩, ⟨⟨false,7753282278⟩,⟨false,7763423737⟩⟩,
        ⟨⟨true,737358276⟩,⟨true,735725549⟩⟩, ⟨⟨false,71652805⟩,⟨false,71891156⟩⟩,
        ⟨⟨true,7165855⟩,⟨true,7132832⟩⟩, ⟨⟨false,723098⟩,⟨false,727561⟩⟩,
        ⟨⟨true,75023⟩,⟨true,74404⟩⟩, ⟨⟨false,7737⟩,⟨false,7848⟩⟩, ⟨⟨true,848⟩,⟨true,794⟩⟩,
        ⟨⟨false,64⟩,⟨false,114⟩⟩, ⟨⟨true,38⟩,⟨false,11⟩⟩], [
        ⟨⟨false,950272640187⟩,⟨false,950430081390⟩⟩,
        ⟨⟨true,84632522918⟩,⟨true,84581061546⟩⟩, ⟨⟨false,7789224563⟩,⟨false,7799435069⟩⟩,
        ⟨⟨true,740947958⟩,⟨true,739303920⟩⟩, ⟨⟨false,72015613⟩,⟨false,72255630⟩⟩,
        ⟨⟨true,7203430⟩,⟨true,7170174⟩⟩, ⟨⟨false,726990⟩,⟨false,731484⟩⟩,
        ⟨⟨true,75437⟩,⟨true,74812⟩⟩, ⟨⟨false,7783⟩,⟨false,7892⟩⟩, ⟨⟨true,854⟩,⟨true,800⟩⟩,
        ⟨⟨false,64⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,11⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1630167021574⟩,⟨false,1630371176670⟩⟩, [
        ⟨⟨false,1625845666019⟩,⟨false,1626053194137⟩⟩,
        ⟨⟨true,105662840888⟩,⟨true,105579302938⟩⟩, ⟨⟨false,8614066057⟩,⟨false,8627746979⟩⟩,
        ⟨⟨true,776135845⟩,⟨true,774229750⟩⟩, ⟨⟨false,73477203⟩,⟨false,73735501⟩⟩,
        ⟨⟨true,7256937⟩,⟨true,7222475⟩⟩, ⟨⟨false,727600⟩,⟨false,732196⟩⟩,
        ⟨⟨true,75286⟩,⟨true,74617⟩⟩, ⟨⟨false,7730⟩,⟨false,7889⟩⟩, ⟨⟨true,880⟩,⟨true,778⟩⟩,
        ⟨⟨false,48⟩,⟨false,146⟩⟩, ⟨⟨true,70⟩,⟨false,27⟩⟩], [
        ⟨⟨false,1630167021574⟩,⟨false,1630371176670⟩⟩,
        ⟨⟨true,106051533545⟩,⟨true,105967605997⟩⟩, ⟨⟨false,8650922715⟩,⟨false,8664679449⟩⟩,
        ⟨⟨true,779771001⟩,⟨true,777853068⟩⟩, ⟨⟨false,73842273⟩,⟨false,74102281⟩⟩,
        ⟨⟨true,7294633⟩,⟨true,7259932⟩⟩, ⟨⟨false,731498⟩,⟨false,736126⟩⟩,
        ⟨⟨true,75700⟩,⟨true,75026⟩⟩, ⟨⟨false,7776⟩,⟨false,7933⟩⟩, ⟨⟨true,886⟩,⟨true,784⟩⟩,
        ⟨⟨false,48⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,27⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2065803578630⟩,⟨false,2066048736228⟩⟩, [
        ⟨⟨false,2061268001420⟩,⟨false,2061516623089⟩⟩,
        ⟨⟨true,94138781760⟩,⟨true,94033373245⟩⟩, ⟨⟨false,9041544240⟩,⟨false,9056556917⟩⟩,
        ⟨⟨true,757986134⟩,⟨true,755976853⟩⟩, ⟨⟨false,74306078⟩,⟨false,74571949⟩⟩,
        ⟨⟨true,7217344⟩,⟨true,7182311⟩⟩, ⟨⟨false,729534⟩,⟨false,734205⟩⟩,
        ⟨⟨true,75208⟩,⟨true,74490⟩⟩, ⟨⟨false,7717⟩,⟨false,7924⟩⟩, ⟨⟨true,896⟩,⟨true,746⟩⟩,
        ⟨⟨false,32⟩,⟨false,178⟩⟩, ⟨⟨true,86⟩,⟨false,59⟩⟩], [
        ⟨⟨false,2065803578630⟩,⟨false,2066048736228⟩⟩,
        ⟨⟨true,94518351235⟩,⟨true,94412588216⟩⟩, ⟨⟨false,9078816517⟩,⟨false,9093906923⟩⟩,
        ⟨⟨true,761601413⟩,⟨true,759580143⟩⟩, ⟨⟨false,74672127⟩,⟨false,74939722⟩⟩,
        ⟨⟨true,7254991⟩,⟨true,7219719⟩⟩, ⟨⟨false,733434⟩,⟨false,738137⟩⟩,
        ⟨⟨true,75622⟩,⟨true,74899⟩⟩, ⟨⟨false,7763⟩,⟨false,7968⟩⟩, ⟨⟨true,902⟩,⟨true,752⟩⟩,
        ⟨⟨false,32⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,59⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2315778103803⟩,⟨false,2316082455839⟩⟩, [
        ⟨⟨false,2310308858382⟩,⟨false,2310617327726⟩⟩,
        ⟨⟨true,73018703303⟩,⟨true,72898218482⟩⟩, ⟨⟨false,10903244544⟩,⟨false,10920178666⟩⟩,
        ⟨⟨true,587889014⟩,⟨true,585637031⟩⟩, ⟨⟨false,90350786⟩,⟨false,90653623⟩⟩,
        ⟨⟨true,5661320⟩,⟨true,5620950⟩⟩, ⟨⟨false,884018⟩,⟨false,889452⟩⟩,
        ⟨⟨true,59580⟩,⟨true,58731⟩⟩, ⟨⟨false,9308⟩,⟨false,9567⟩⟩, ⟨⟨true,752⟩,⟨true,553⟩⟩,
        ⟨⟨false,28⟩,⟨false,223⟩⟩, ⟨⟨true,102⟩,⟨false,91⟩⟩], [
        ⟨⟨false,2315778103803⟩,⟨false,2316082455839⟩⟩,
        ⟨⟨true,73312952297⟩,⟨true,73192145166⟩⟩, ⟨⟨false,10948570162⟩,⟨false,10965577301⟩⟩,
        ⟨⟨true,590723390⟩,⟨true,588458602⟩⟩, ⟨⟨false,90794365⟩,⟨false,91099142⟩⟩,
        ⟨⟨true,5691117⟩,⟨true,5650475⟩⟩, ⟨⟨false,888724⟩,⟨false,894198⟩⟩,
        ⟨⟨true,59910⟩,⟨true,59056⟩⟩, ⟨⟨false,9364⟩,⟨false,9620⟩⟩, ⟨⟨true,757⟩,⟨true,558⟩⟩,
        ⟨⟨false,28⟩,⟨false,224⟩⟩, ⟨⟨true,102⟩,⟨false,91⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
    ⟨true, ⟨⟨false,1990580147698⟩,⟨false,1991239113184⟩⟩, [
        ⟨⟨false,1981955021294⟩,⟨false,1982609636511⟩⟩,
        ⟨⟨true,181937734198⟩,⟨true,181762015599⟩⟩,
        ⟨⟨false,17197155950⟩,⟨false,17228604306⟩⟩, ⟨⟨true,1676510405⟩,⟨true,1671669977⟩⟩,
        ⟨⟨false,166259453⟩,⟨false,166950959⟩⟩, ⟨⟨true,16949214⟩,⟨true,16854451⟩⟩,
        ⟨⟨false,1735813⟩,⟨false,1748498⟩⟩, ⟨⟨true,182800⟩,⟨true,181106⟩⟩,
        ⟨⟨false,19088⟩,⟨false,19340⟩⟩, ⟨⟨true,2083⟩,⟨true,2013⟩⟩,
        ⟨⟨false,195⟩,⟨false,246⟩⟩, ⟨⟨true,52⟩,⟨true,2⟩⟩], [
        ⟨⟨false,1990580147698⟩,⟨false,1991239113184⟩⟩,
        ⟨⟨true,182777539054⟩,⟨true,182600533726⟩⟩,
        ⟨⟨false,17280562340⟩,⟨false,17312239426⟩⟩, ⟨⟨true,1685001567⟩,⟨true,1680126218⟩⟩,
        ⟨⟨false,167130455⟩,⟨false,167826925⟩⟩, ⟨⟨true,17040787⟩,⟨true,16945343⟩⟩,
        ⟨⟨false,1745401⟩,⟨false,1758177⟩⟩, ⟨⟨true,183833⟩,⟨true,182123⟩⟩,
        ⟨⟨false,19196⟩,⟨false,19448⟩⟩, ⟨⟨true,2095⟩,⟨true,2026⟩⟩,
        ⟨⟨false,197⟩,⟨false,247⟩⟩, ⟨⟨true,52⟩,⟨true,2⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,2878171535597⟩,⟨false,2879079621959⟩⟩, [
        ⟨⟨false,2868905412631⟩,⟨false,2869808013577⟩⟩,
        ⟨⟨true,212356424950⟩,⟨true,212115925970⟩⟩,
        ⟨⟨false,18476405288⟩,⟨false,18514170518⟩⟩, ⟨⟨true,1736008788⟩,⟨true,1730680631⟩⟩,
        ⟨⟨false,169122601⟩,⟨false,169849804⟩⟩, ⟨⟨true,17095263⟩,⟨true,16997937⟩⟩,
        ⟨⟨false,1743154⟩,⟨false,1756052⟩⟩, ⟨⟨true,183219⟩,⟨true,181471⟩⟩,
        ⟨⟨false,19089⟩,⟨false,19389⟩⟩, ⟨⟨true,2115⟩,⟨true,1997⟩⟩,
        ⟨⟨false,179⟩,⟨false,278⟩⟩, ⟨⟨true,84⟩,⟨false,14⟩⟩], [
        ⟨⟨false,2878171535597⟩,⟨false,2879079621959⟩⟩,
        ⟨⟨true,213225947316⟩,⟨true,212984017281⟩⟩,
        ⟨⟨false,18561246867⟩,⟨false,18599253305⟩⟩, ⟨⟨true,1744572864⟩,⟨true,1739208823⟩⟩,
        ⟨⟨false,169997291⟩,⟨false,170729532⟩⟩, ⟨⟨true,17187034⟩,⟨true,17089020⟩⟩,
        ⟨⟨false,1752751⟩,⟨false,1765741⟩⟩, ⟨⟨true,184253⟩,⟨true,182488⟩⟩,
        ⟨⟨false,19197⟩,⟨false,19497⟩⟩, ⟨⟨true,2127⟩,⟨true,2010⟩⟩,
        ⟨⟨false,181⟩,⟨false,279⟩⟩, ⟨⟨true,84⟩,⟨false,14⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,3229747894988⟩,⟨false,3230774661821⟩⟩, [
        ⟨⟨false,3220331877608⟩,⟨false,3221353326083⟩⟩,
        ⟨⟨true,203933370897⟩,⟨true,203670496824⟩⟩,
        ⟨⟨false,18775387009⟩,⟨false,18814153043⟩⟩, ⟨⟨true,1723633457⟩,⟨true,1718239600⟩⟩,
        ⟨⟨false,169678739⟩,⟨false,170410764⟩⟩, ⟨⟨true,17068985⟩,⟨true,16971281⟩⟩,
        ⟨⟨false,1744423⟩,⟨false,1757383⟩⟩, ⟨⟨true,183173⟩,⟨true,181377⟩⟩,
        ⟨⟨false,19074⟩,⟨false,19422⟩⟩, ⟨⟨true,2131⟩,⟨true,1965⟩⟩,
        ⟨⟨false,163⟩,⟨false,310⟩⟩, ⟨⟨true,100⟩,⟨false,46⟩⟩], [
        ⟨⟨false,3229747894988⟩,⟨false,3230774661821⟩⟩,
        ⟨⟨true,204796675495⟩,⟨true,204532391108⟩⟩,
        ⟨⟨false,18860508372⟩,⟨false,18899514921⟩⟩, ⟨⟨true,1732184339⟩,⟨true,1726754504⟩⟩,
        ⟨⟨false,170554073⟩,⟨false,171291147⟩⟩, ⟨⟨true,17160723⟩,⟨true,17062329⟩⟩,
        ⟨⟨false,1754021⟩,⟨false,1767075⟩⟩, ⟨⟨true,184207⟩,⟨true,182394⟩⟩,
        ⟨⟨false,19182⟩,⟨false,19530⟩⟩, ⟨⟨true,2143⟩,⟨true,1978⟩⟩,
        ⟨⟨false,165⟩,⟨false,311⟩⟩, ⟨⟨true,100⟩,⟨false,46⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,3353452518050⟩,⟨false,3354546003913⟩⟩, [
        ⟨⟨false,3343593740238⟩,⟨false,3344682295222⟩⟩,
        ⟨⟨true,193706767127⟩,⟨true,193436479469⟩⟩,
        ⟨⟨false,19658116677⟩,⟨false,19698004189⟩⟩, ⟨⟨true,1644465911⟩,⟨true,1638947108⟩⟩,
        ⟨⟨false,177031647⟩,⟨false,177778944⟩⟩, ⟨⟨true,16364678⟩,⟨true,16264799⟩⟩,
        ⟨⟨false,1813695⟩,⟨false,1826984⟩⟩, ⟨⟨true,176219⟩,⟨true,174350⟩⟩,
        ⟨⟨false,19766⟩,⟨false,20164⟩⟩, ⟨⟨true,2079⟩,⟨true,1865⟩⟩,
        ⟨⟨false,150⟩,⟨false,345⟩⟩, ⟨⟨true,116⟩,⟨false,78⟩⟩], [
        ⟨⟨false,3353452518050⟩,⟨false,3354546003913⟩⟩,
        ⟨⟨true,194530365599⟩,⟨true,194258673227⟩⟩,
        ⟨⟨false,19746927262⟩,⟨false,19787054774⟩⟩, ⟨⟨true,1652663204⟩,⟨true,1647108457⟩⟩,
        ⟨⟨false,177941767⟩,⟨false,178694155⟩⟩, ⟨⟨true,16452916⟩,⟨true,16352338⟩⟩,
        ⟨⟨false,1823653⟩,⟨false,1837035⟩⟩, ⟨⟨true,177216⟩,⟨true,175328⟩⟩,
        ⟨⟨false,19878⟩,⟨false,20278⟩⟩, ⟨⟨true,2091⟩,⟨true,1878⟩⟩,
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
        (hz : (⟨⟨false,601295421440⟩,⟨false,609885356032⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 1 bands d0 d1 θ :=
    enclose (p := 1) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,601295421440⟩,⟨false,609885356032⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z62B0
