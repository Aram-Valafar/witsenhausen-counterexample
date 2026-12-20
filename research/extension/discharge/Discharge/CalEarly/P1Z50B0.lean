import Discharge.CalEarly.P1Z50D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z50B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P1Z50D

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

private def midA : Iv := ⟨⟨false,7363786864022⟩,⟨false,7365417396379⟩⟩
private def halfA : Iv := ⟨⟨false,3667216053106⟩,⟨false,3667235773089⟩⟩
private def midB : Iv := ⟨⟨false,14830890490695⟩,⟨false,14832579660931⟩⟩
private def halfB : Iv := ⟨⟨false,3799887573563⟩,⟨false,3799926491468⟩⟩
private def midDiff : Iv := ⟨⟨true,7467162264554⟩,⟨true,7467103626671⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3709161115421⟩,⟨true,3709128564012⟩⟩,
    ⟨⟨false,128645690953⟩,⟨false,128645735681⟩⟩, ⟨⟨false,442087751⟩,⟨false,442179695⟩⟩,
    ⟨⟨true,20177633⟩,⟨true,20176614⟩⟩, ⟨⟨true,490087⟩,⟨true,489997⟩⟩,
    ⟨⟨false,23674⟩,⟨false,23681⟩⟩, ⟨⟨false,535⟩,⟨false,539⟩⟩, ⟨⟨true,15⟩,⟨true,13⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3709129025401⟩,⟨false,3709160667860⟩⟩,
    ⟨⟨false,129433178369⟩,⟨false,129433526852⟩⟩, ⟨⟨false,825263920⟩,⟨false,825343574⟩⟩,
    ⟨⟨true,15648734⟩,⟨true,15647899⟩⟩, ⟨⟨true,777835⟩,⟨true,777778⟩⟩,
    ⟨⟨false,14875⟩,⟨false,14880⟩⟩, ⟨⟨false,820⟩,⟨false,823⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,946790881638⟩,⟨false,946948029591⟩⟩, [
        ⟨⟨false,942916062547⟩,⟨false,943076934649⟩⟩,
        ⟨⟨true,83943236063⟩,⟨true,83892893213⟩⟩, ⟨⟨false,7723016036⟩,⟨false,7733013617⟩⟩,
        ⟨⟨true,734393395⟩,⟨true,732781436⟩⟩, ⟨⟨false,71360191⟩,⟨false,71595779⟩⟩,
        ⟨⟨true,7135892⟩,⟨true,7103221⟩⟩, ⟨⟨false,720058⟩,⟨false,724474⟩⟩,
        ⟨⟨true,74702⟩,⟨true,74087⟩⟩, ⟨⟨false,7705⟩,⟨false,7812⟩⟩, ⟨⟨true,841⟩,⟨true,790⟩⟩,
        ⟨⟨false,64⟩,⟨false,114⟩⟩, ⟨⟨true,38⟩,⟨false,11⟩⟩], [
        ⟨⟨false,946790881638⟩,⟨false,946948029591⟩⟩,
        ⟨⟨true,84311078780⟩,⟨true,84260420788⟩⟩, ⟨⟨false,7758811156⟩,⟨false,7768877354⟩⟩,
        ⟨⟨true,737968109⟩,⟨true,736344911⟩⟩, ⟨⟨false,71721469⟩,⟨false,71958705⟩⟩,
        ⟨⟨true,7173305⟩,⟨true,7140407⟩⟩, ⟨⟨false,723933⟩,⟨false,728380⟩⟩,
        ⟨⟨true,75112⟩,⟨true,74494⟩⟩, ⟨⟨false,7747⟩,⟨false,7858⟩⟩, ⟨⟨true,849⟩,⟨true,795⟩⟩,
        ⟨⟨false,64⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,11⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1625809199290⟩,⟨false,1626012552993⟩⟩, [
        ⟨⟨false,1621503881936⟩,⟨false,1621710607139⟩⟩,
        ⟨⟨true,105305994569⟩,⟨true,105223727101⟩⟩, ⟨⟨false,8582153802⟩,⟨false,8595658688⟩⟩,
        ⟨⟨true,773090147⟩,⟨true,771206935⟩⟩, ⟨⟨false,73180686⟩,⟨false,73436087⟩⟩,
        ⟨⟨true,7226767⟩,⟨true,7192665⟩⟩, ⟨⟨false,724548⟩,⟨false,729099⟩⟩,
        ⟨⟨true,74964⟩,⟨true,74300⟩⟩, ⟨⟨false,7698⟩,⟨false,7853⟩⟩, ⟨⟨true,873⟩,⟨true,774⟩⟩,
        ⟨⟨false,48⟩,⟨false,146⟩⟩, ⟨⟨true,70⟩,⟨false,27⟩⟩], [
        ⟨⟨false,1625809199290⟩,⟨false,1626012552993⟩⟩,
        ⟨⟨true,105693166111⟩,⟨true,105610509506⟩⟩, ⟨⟨false,8618861318⟩,⟨false,8632441570⟩⟩,
        ⟨⟨true,776710234⟩,⟨true,774815253⟩⟩, ⟨⟨false,73544223⟩,⟨false,73801313⟩⟩,
        ⟨⟨true,7264303⟩,⟨true,7229965⟩⟩, ⟨⟨false,728429⟩,⟨false,733012⟩⟩,
        ⟨⟨true,75374⟩,⟨true,74707⟩⟩, ⟨⟨false,7740⟩,⟨false,7899⟩⟩, ⟨⟨true,881⟩,⟨true,779⟩⟩,
        ⟨⟨false,48⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,27⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2061933908196⟩,⟨false,2062177959726⟩⟩, [
        ⟨⟨false,2057413975699⟩,⟨false,2057661483189⟩⟩,
        ⟨⟨true,93763157445⟩,⟨true,93659251589⟩⟩, ⟨⟨false,9010429518⟩,⟨false,9025257352⟩⟩,
        ⟨⟨true,754903879⟩,⟨true,752917904⟩⟩, ⟨⟨false,74011315⟩,⟨false,74274270⟩⟩,
        ⟨⟨true,7187087⟩,⟨true,7152418⟩⟩, ⟨⟨false,726486⟩,⟨false,731111⟩⟩,
        ⟨⟨true,74886⟩,⟨true,74173⟩⟩, ⟨⟨false,7685⟩,⟨false,7888⟩⟩, ⟨⟨true,889⟩,⟨true,742⟩⟩,
        ⟨⟨false,32⟩,⟨false,178⟩⟩, ⟨⟨true,86⟩,⟨false,59⟩⟩], [
        ⟨⟨false,2061933908196⟩,⟨false,2062177959726⟩⟩,
        ⟨⟨true,94141187630⟩,⟨true,94036927719⟩⟩, ⟨⟨false,9047553517⟩,⟨false,9062458652⟩⟩,
        ⟨⟨true,758504053⟩,⟨true,756506148⟩⟩, ⟨⟨false,74375836⟩,⟨false,74640489⟩⟩,
        ⟨⟨true,7224575⟩,⟨true,7189666⟩⟩, ⟨⟨false,730370⟩,⟨false,735028⟩⟩,
        ⟨⟨true,75295⟩,⟨true,74580⟩⟩, ⟨⟨false,7727⟩,⟨false,7934⟩⟩, ⟨⟨true,897⟩,⟨true,747⟩⟩,
        ⟨⟨false,32⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,59⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2312799338606⟩,⟨false,2313102530803⟩⟩, [
        ⟨⟨false,2307342183719⟩,⟨false,2307649475500⟩⟩,
        ⟨⟨true,72565038257⟩,⟨true,72446137584⟩⟩, ⟨⟨false,10879240318⟩,⟨false,10895972269⟩⟩,
        ⟨⟨true,584138502⟩,⟨true,581911682⟩⟩, ⟨⟨false,90120564⟩,⟨false,90420306⟩⟩,
        ⟨⟨true,5624681⟩,⟨true,5584697⟩⟩, ⟨⟨false,881613⟩,⟨false,887000⟩⟩,
        ⟨⟨true,59190⟩,⟨true,58349⟩⟩, ⟨⟨false,9283⟩,⟨false,9539⟩⟩, ⟨⟨true,744⟩,⟨true,549⟩⟩,
        ⟨⟨false,28⟩,⟨false,223⟩⟩, ⟨⟨true,102⟩,⟨false,91⟩⟩], [
        ⟨⟨false,2312799338606⟩,⟨false,2313102530803⟩⟩,
        ⟨⟨true,72857413604⟩,⟨true,72738190856⟩⟩, ⟨⟨false,10924449979⟩,⟨false,10941254491⟩⟩,
        ⟨⟨true,586954576⟩,⟨true,584715014⟩⟩, ⟨⟨false,90562930⟩,⟨false,90864591⟩⟩,
        ⟨⟨true,5654287⟩,⟨true,5614027⟩⟩, ⟨⟨false,886308⟩,⟨false,891733⟩⟩,
        ⟨⟨true,59515⟩,⟨true,58672⟩⟩, ⟨⟨false,9334⟩,⟨false,9592⟩⟩, ⟨⟨true,751⟩,⟨true,553⟩⟩,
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
    ⟨true, ⟨⟨false,1982107786232⟩,⟨false,1982760935734⟩⟩, [
        ⟨⟨false,1973522591028⟩,⟨false,1974171421829⟩⟩,
        ⟨⟨true,181127611646⟩,⟨true,180953324274⟩⟩,
        ⟨⟨false,17117587943⟩,⟨false,17148796126⟩⟩, ⟨⟨true,1668473168⟩,⟨true,1663668228⟩⟩,
        ⟨⟨false,165439854⟩,⟨false,166126416⟩⟩, ⟨⟨true,16863307⟩,⟨true,16769207⟩⟩,
        ⟨⟨false,1726837⟩,⟨false,1739430⟩⟩, ⟨⟨true,181836⟩,⟨true,180149⟩⟩,
        ⟨⟨false,18986⟩,⟨false,19234⟩⟩, ⟨⟨true,2069⟩,⟨true,2001⟩⟩,
        ⟨⟨false,194⟩,⟨false,244⟩⟩, ⟨⟨true,52⟩,⟨true,2⟩⟩], [
        ⟨⟨false,1982107786232⟩,⟨false,1982760935734⟩⟩,
        ⟨⟨true,181963391654⟩,⟨true,181787826327⟩⟩,
        ⟨⟨false,17200582943⟩,⟨false,17232018302⟩⟩, ⟨⟨true,1676921303⟩,⟨true,1672081677⟩⟩,
        ⟨⟨false,166306346⟩,⟨false,166997843⟩⟩, ⟨⟨true,16954392⟩,⟨true,16859622⟩⟩,
        ⟨⟨false,1736373⟩,⟨false,1749056⟩⟩, ⟨⟨true,182858⟩,⟨true,181162⟩⟩,
        ⟨⟨false,19093⟩,⟨false,19344⟩⟩, ⟨⟨true,2083⟩,⟨true,2012⟩⟩,
        ⟨⟨false,195⟩,⟨false,246⟩⟩, ⟨⟨true,52⟩,⟨true,2⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,2868302306357⟩,⟨false,2869202705688⟩⟩, [
        ⟨⟨false,2859077603731⟩,⟨false,2859972552096⟩⟩,
        ⟨⟨true,211483786954⟩,⟨true,211245057802⟩⟩,
        ⟨⟨false,18393871771⟩,⟨false,18431369462⟩⟩, ⟨⟨true,1727821331⟩,⟨true,1722530693⟩⟩,
        ⟨⟨false,168295369⟩,⟨false,169017479⟩⟩, ⟨⟨true,17008946⟩,⟨true,16912289⟩⟩,
        ⟨⟨false,1734156⟩,⟨false,1746961⟩⟩, ⟨⟨true,182253⟩,⟨true,180513⟩⟩,
        ⟨⟨false,18987⟩,⟨false,19283⟩⟩, ⟨⟨true,2101⟩,⟨true,1985⟩⟩,
        ⟨⟨false,178⟩,⟨false,276⟩⟩, ⟨⟨true,84⟩,⟨false,14⟩⟩], [
        ⟨⟨false,2868302306357⟩,⟨false,2869202705688⟩⟩,
        ⟨⟨true,212349209573⟩,⟨true,212109058634⟩⟩,
        ⟨⟨false,18478298126⟩,⟨false,18516035425⟩⟩, ⟨⟨true,1736342171⟩,⟨true,1731015890⟩⟩,
        ⟨⟨false,169165537⟩,⟨false,169892657⟩⟩, ⟨⟨true,17100226⟩,⟨true,17002898⟩⟩,
        ⟨⟨false,1743702⟩,⟨false,1756598⟩⟩, ⟨⟨true,183276⟩,⟨true,181527⟩⟩,
        ⟨⟨false,19094⟩,⟨false,19393⟩⟩, ⟨⟨true,2115⟩,⟨true,1996⟩⟩,
        ⟨⟨false,179⟩,⟨false,278⟩⟩, ⟨⟨true,84⟩,⟨false,14⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,3220291396632⟩,⟨false,3221309958720⟩⟩, [
        ⟨⟨false,3210916508287⟩,⟨false,3211929785355⟩⟩,
        ⟨⟨true,203046228402⟩,⟨true,202785159239⟩⟩,
        ⟨⟨false,18693437304⟩,⟨false,18731935020⟩⟩, ⟨⟨true,1715420368⟩,⟨true,1710063955⟩⟩,
        ⟨⟨false,168852693⟩,⟨false,169579634⟩⟩, ⟨⟨true,16982612⟩,⟨true,16885573⟩⟩,
        ⟨⟨false,1735426⟩,⟨false,1748297⟩⟩, ⟨⟨true,182207⟩,⟨true,180419⟩⟩,
        ⟨⟨false,18972⟩,⟨false,19316⟩⟩, ⟨⟨true,2117⟩,⟨true,1953⟩⟩,
        ⟨⟨false,162⟩,⟨false,308⟩⟩, ⟨⟨true,100⟩,⟨false,46⟩⟩], [
        ⟨⟨false,3220291396632⟩,⟨false,3221309958720⟩⟩,
        ⟨⟨true,203905420388⟩,⟨true,203642950224⟩⟩,
        ⟨⟨false,18778144036⟩,⟨false,18816880669⟩⟩, ⟨⟨true,1723927980⟩,⟨true,1718535840⟩⟩,
        ⟨⟨false,169723510⟩,⟨false,170455463⟩⟩, ⟨⟨true,17073860⟩,⟨true,16976151⟩⟩,
        ⟨⟨false,1744975⟩,⟨false,1757935⟩⟩, ⟨⟨true,183230⟩,⟨true,181433⟩⟩,
        ⟨⟨false,19079⟩,⟨false,19426⟩⟩, ⟨⟨true,2131⟩,⟨true,1964⟩⟩,
        ⟨⟨false,163⟩,⟨false,310⟩⟩, ⟨⟨true,100⟩,⟨false,46⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,3344489297269⟩,⟨false,3345574564578⟩⟩, [
        ⟨⟨false,3334669800396⟩,⟨false,3335750170474⟩⟩,
        ⟨⟨true,192777870841⟩,⟨true,192509369636⟩⟩,
        ⟨⟨false,19579854062⟩,⟨false,19619474891⟩⟩, ⟨⟨true,1635915551⟩,⟨true,1630434064⟩⟩,
        ⟨⟨false,176237417⟩,⟨false,176979661⟩⟩, ⟨⟨true,16275222⟩,⟨true,16176005⟩⟩,
        ⟨⟨false,1805002⟩,⟨false,1818204⟩⟩, ⟨⟨true,175225⟩,⟨true,173358⟩⟩,
        ⟨⟨false,19666⟩,⟨false,20062⟩⟩, ⟨⟨true,2065⟩,⟨true,1853⟩⟩,
        ⟨⟨false,149⟩,⟨false,344⟩⟩, ⟨⟨true,116⟩,⟨false,78⟩⟩], [
        ⟨⟨false,3344489297269⟩,⟨false,3345574564578⟩⟩,
        ⟨⟨true,193597188102⟩,⟨true,193327290595⟩⟩,
        ⟨⟨false,19668265976⟩,⟨false,19708125199⟩⟩, ⟨⟨true,1644068028⟩,⟨true,1638550845⟩⟩,
        ⟨⟨false,177143176⟩,⟨false,177890470⟩⟩, ⟨⟨true,16362955⟩,⟨true,16263056⟩⟩,
        ⟨⟨false,1814911⟩,⟨false,1828204⟩⟩, ⟨⟨true,176206⟩,⟨true,174336⟩⟩,
        ⟨⟨false,19779⟩,⟨false,20175⟩⟩, ⟨⟨true,2079⟩,⟨true,1864⟩⟩,
        ⟨⟨false,151⟩,⟨false,346⟩⟩, ⟨⟨true,116⟩,⟨false,78⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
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
        (hz : (⟨⟨false,395136991232⟩,⟨false,403726925824⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 1 bands d0 d1 θ :=
    enclose (p := 1) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,395136991232⟩,⟨false,403726925824⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z50B0
