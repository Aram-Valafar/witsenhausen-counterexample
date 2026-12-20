import Discharge.CalEarly.P1Z91D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z91B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P1Z91D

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

private def midA : Iv := ⟨⟨false,7484469631723⟩,⟨false,7485285217165⟩⟩
private def halfA : Iv := ⟨⟨false,3668687109071⟩,⟨false,3668697130010⟩⟩
private def midB : Iv := ⟨⟨false,14955935137255⟩,⟨false,14956780352521⟩⟩
private def halfB : Iv := ⟨⟨false,3802778396457⟩,⟨false,3802798005350⟩⟩
private def midDiff : Iv := ⟨⟨true,7471495135359⟩,⟨true,7471465505530⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3711498903264⟩,⟨true,3711481764437⟩⟩,
    ⟨⟨false,128649095836⟩,⟨false,128649119551⟩⟩, ⟨⟨false,448861523⟩,⟨false,448907613⟩⟩,
    ⟨⟨true,20102432⟩,⟨true,20101915⟩⟩, ⟨⟨true,496294⟩,⟨true,496245⟩⟩,
    ⟨⟨false,23507⟩,⟨false,23514⟩⟩, ⟨⟨false,540⟩,⟨false,544⟩⟩, ⟨⟨true,15⟩,⟨true,13⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3711482346160⟩,⟨false,3711498324993⟩⟩,
    ⟨⟨false,129459216343⟩,⟨false,129459394038⟩⟩, ⟨⟨false,831141592⟩,⟨false,831181486⟩⟩,
    ⟨⟨true,15588815⟩,⟨true,15588388⟩⟩, ⟨⟨true,781616⟩,⟨true,781585⟩⟩,
    ⟨⟨false,14775⟩,⟨false,14780⟩⟩, ⟨⟨false,826⟩,⟨false,830⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,957574427860⟩,⟨false,957658491377⟩⟩, [
        ⟨⟨false,953652509546⟩,⟨false,953739364942⟩⟩,
        ⟨⟨true,84926943053⟩,⟨true,84895932124⟩⟩, ⟨⟨false,7819346202⟩,⟨false,7826478743⟩⟩,
        ⟨⟨true,743503329⟩,⟨true,742257855⟩⟩, ⟨⟨false,72311790⟩,⟨false,72503121⟩⟩,
        ⟨⟨true,7227912⟩,⟨true,7200446⟩⟩, ⟨⟨false,730136⟩,⟨false,733947⟩⟩,
        ⟨⟨true,75687⟩,⟨true,75147⟩⟩, ⟨⟨false,7819⟩,⟨false,7919⟩⟩, ⟨⟨true,857⟩,⟨true,805⟩⟩,
        ⟨⟨false,65⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,11⟩⟩], [
        ⟨⟨false,957574427860⟩,⟨false,957658491377⟩⟩,
        ⟨⟨true,85299459729⟩,⟨true,85268102699⟩⟩, ⟨⟨false,7855608208⟩,⟨false,7862807526⟩⟩,
        ⟨⟨true,747125162⟩,⟨true,745869091⟩⟩, ⟨⟨false,72678023⟩,⟨false,72870902⟩⟩,
        ⟨⟨true,7265833⟩,⟨true,7238150⟩⟩, ⟨⟨false,734068⟩,⟨false,737907⟩⟩,
        ⟨⟨true,76103⟩,⟨true,75561⟩⟩, ⟨⟨false,7859⟩,⟨false,7963⟩⟩, ⟨⟨true,860⟩,⟨true,809⟩⟩,
        ⟨⟨false,65⟩,⟨false,115⟩⟩, ⟨⟨true,39⟩,⟨false,10⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1639300032594⟩,⟨false,1639413438211⟩⟩, [
        ⟨⟨false,1634945073994⟩,⟨false,1635060566618⟩⟩,
        ⟨⟨true,106402565160⟩,⟨true,106349598081⟩⟩, ⟨⟨false,8684219677⟩,⟨false,8694253909⟩⟩,
        ⟨⟨true,782446893⟩,⟨true,780965865⟩⟩, ⟨⟨false,74146689⟩,⟨false,74355748⟩⟩,
        ⟨⟨true,7319420⟩,⟨true,7290643⟩⟩, ⟨⟨false,734667⟩,⟨false,738605⟩⟩,
        ⟨⟨true,75950⟩,⟨true,75362⟩⟩, ⟨⟨false,7812⟩,⟨false,7960⟩⟩, ⟨⟨true,889⟩,⟨true,789⟩⟩,
        ⟨⟨false,49⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,27⟩⟩], [
        ⟨⟨false,1639300032594⟩,⟨false,1639413438211⟩⟩,
        ⟨⟨true,106794546120⟩,⟨true,106741152878⟩⟩, ⟨⟨false,8721400754⟩,⟨false,8731508534⟩⟩,
        ⟨⟨true,786114441⟩,⟨true,784622296⟩⟩, ⟨⟨false,74515201⟩,⟨false,74725848⟩⟩,
        ⟨⟨true,7357462⟩,⟨true,7328466⟩⟩, ⟨⟨false,738606⟩,⟨false,742572⟩⟩,
        ⟨⟨true,76367⟩,⟨true,75776⟩⟩, ⟨⟨false,7852⟩,⟨false,8004⟩⟩, ⟨⟨true,892⟩,⟨true,793⟩⟩,
        ⟨⟨false,49⟩,⟨false,147⟩⟩, ⟨⟨true,71⟩,⟨false,26⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2073931366187⟩,⟨false,2074076265948⟩⟩, [
        ⟨⟨false,2069363169111⟩,⟨false,2069510088571⟩⟩,
        ⟨⟨true,94916914897⟩,⟨true,94848770484⟩⟩, ⟨⟨false,9110069683⟩,⟨false,9121078073⟩⟩,
        ⟨⟨true,764371638⟩,⟨true,762807364⟩⟩, ⟨⟨false,74971999⟩,⟨false,75187496⟩⟩,
        ⟨⟨true,7280003⟩,⟨true,7250721⟩⟩, ⟨⟨false,736592⟩,⟨false,740601⟩⟩,
        ⟨⟨true,75872⟩,⟨true,75236⟩⟩, ⟨⟨false,7799⟩,⟨false,7995⟩⟩, ⟨⟨true,905⟩,⟨true,757⟩⟩,
        ⟨⟨false,33⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,59⟩⟩], [
        ⟨⟨false,2073931366187⟩,⟨false,2074076265948⟩⟩,
        ⟨⟨true,95299816387⟩,⟨true,95231277955⟩⟩, ⟨⟨false,9147664322⟩,⟨false,9158748155⟩⟩,
        ⟨⟨true,768019417⟩,⟨true,766443870⟩⟩, ⟨⟨false,75341486⟩,⟨false,75558582⟩⟩,
        ⟨⟨true,7317997⟩,⟨true,7288496⟩⟩, ⟨⟨false,740533⟩,⟨false,744570⟩⟩,
        ⟨⟨true,76289⟩,⟨true,75650⟩⟩, ⟨⟨false,7839⟩,⟨false,8039⟩⟩, ⟨⟨true,908⟩,⟨true,761⟩⟩,
        ⟨⟨false,33⟩,⟨false,179⟩⟩, ⟨⟨true,87⟩,⟨false,58⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2322077239526⟩,⟨false,2322263031625⟩⟩, [
        ⟨⟨false,2316582982093⟩,⟨false,2316771213062⟩⟩,
        ⟨⟨true,73956816754⟩,⟨true,73878938041⟩⟩, ⟨⟨false,10957207970⟩,⟨false,10969367381⟩⟩,
        ⟨⟨true,595641898⟩,⟨true,593932012⟩⟩, ⟨⟨false,90884760⟩,⟨false,91125632⟩⟩,
        ⟨⟨true,5737008⟩,⟨true,5703750⟩⟩, ⟨⟨false,889763⟩,⟨false,894378⟩⟩,
        ⟨⟨true,60378⟩,⟨true,59631⟩⟩, ⟨⟨false,9376⟩,⟨false,9624⟩⟩, ⟨⟨true,763⟩,⟨true,566⟩⟩,
        ⟨⟨false,29⟩,⟨false,223⟩⟩, ⟨⟨true,102⟩,⟨false,91⟩⟩], [
        ⟨⟨false,2322077239526⟩,⟨false,2322263031625⟩⟩,
        ⟨⟨true,74255110944⟩,⟨true,74176863379⟩⟩, ⟨⟨false,11002787201⟩,⟨false,11015016752⟩⟩,
        ⟨⟨true,598515548⟩,⟨true,596793772⟩⟩, ⟨⟨false,91331090⟩,⟨false,91573746⟩⟩,
        ⟨⟨true,5767224⟩,⟨true,5733713⟩⟩, ⟨⟨false,894505⟩,⟨false,899153⟩⟩,
        ⟨⟨true,60712⟩,⟨true,59960⟩⟩, ⟨⟨false,9426⟩,⟨false,9675⟩⟩, ⟨⟨true,766⟩,⟨true,570⟩⟩,
        ⟨⟨false,29⟩,⟨false,223⟩⟩, ⟨⟨true,103⟩,⟨false,90⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
    ⟨true, ⟨⟨false,2008376096570⟩,⟨false,2008865148098⟩⟩, [
        ⟨⟨false,1999669722860⟩,⟨false,2000152501603⟩⟩,
        ⟨⟨true,183593547519⟩,⟨true,183461608328⟩⟩,
        ⟨⟨false,17364446031⟩,⟨false,17389309778⟩⟩, ⟨⟨true,1692479048⟩,⟨true,1688499738⟩⟩,
        ⟨⟨false,167983909⟩,⟨false,168569060⟩⟩, ⟨⟨true,17115850⟩,⟨true,17033866⟩⟩,
        ⟨⟨false,1754719⟩,⟨false,1765888⟩⟩, ⟨⟨true,184635⟩,⟨true,183119⟩⟩,
        ⟨⟨false,19303⟩,⟨false,19531⟩⟩, ⟨⟨true,2102⟩,⟨true,2035⟩⟩,
        ⟨⟨false,198⟩,⟨false,248⟩⟩, ⟨⟨true,52⟩,⟨true,3⟩⟩], [
        ⟨⟨false,2008376096570⟩,⟨false,2008865148098⟩⟩,
        ⟨⟨true,184441604809⟩,⟨true,184308316752⟩⟩,
        ⟨⟨false,17448693025⟩,⟨false,17473780143⟩⟩, ⟨⟨true,1701056144⟩,⟨true,1697043551⟩⟩,
        ⟨⟨false,168864142⟩,⟨false,169453993⟩⟩, ⟨⟨true,17208369⟩,⟨true,17125740⟩⟩,
        ⟨⟨false,1764413⟩,⟨false,1775670⟩⟩, ⟨⟨true,185680⟩,⟨true,184150⟩⟩,
        ⟨⟨false,19415⟩,⟨false,19643⟩⟩, ⟨⟨true,2115⟩,⟨true,2048⟩⟩,
        ⟨⟨false,199⟩,⟨false,248⟩⟩, ⟨⟨true,52⟩,⟨true,3⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,2898890453028⟩,⟨false,2899602966043⟩⟩, [
        ⟨⟨false,2889540409352⟩,⟨false,2890245091287⟩⟩,
        ⟨⟨true,214128878453⟩,⟨true,213945726611⟩⟩,
        ⟨⟨false,18649909248⟩,⟨false,18680194783⟩⟩, ⟨⟨true,1752232792⟩,⟨true,1747821110⟩⟩,
        ⟨⟨false,170863078⟩,⟨false,171480579⟩⟩, ⟨⟨true,17262547⟩,⟨true,17178193⟩⟩,
        ⟨⟨false,1762106⟩,⟨false,1773475⟩⟩, ⟨⟨true,185055⟩,⟨true,183487⟩⟩,
        ⟨⟨false,19304⟩,⟨false,19580⟩⟩, ⟨⟨true,2134⟩,⟨true,2019⟩⟩,
        ⟨⟨false,182⟩,⟨false,280⟩⟩, ⟨⟨true,84⟩,⟨false,13⟩⟩], [
        ⟨⟨false,2898890453028⟩,⟨false,2899602966043⟩⟩,
        ⟨⟨true,215006799370⟩,⟨true,214822145352⟩⟩,
        ⟨⟨false,18735598605⟩,⟨false,18766120001⟩⟩, ⟨⟨true,1760883163⟩,⟨true,1756437258⟩⟩,
        ⟨⟨false,171747020⟩,⟨false,172369287⟩⟩, ⟨⟨true,17355264⟩,⟨true,17270263⟩⟩,
        ⟨⟨false,1771808⟩,⟨false,1783269⟩⟩, ⟨⟨true,186101⟩,⟨true,184518⟩⟩,
        ⟨⟨false,19416⟩,⟨false,19692⟩⟩, ⟨⟨true,2147⟩,⟨true,2032⟩⟩,
        ⟨⟨false,183⟩,⟨false,280⟩⟩, ⟨⟨true,84⟩,⟨false,13⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,3249616609177⟩,⟨false,3250440295807⟩⟩, [
        ⟨⟨false,3240117270707⟩,⟨false,3240933178997⟩⟩,
        ⟨⟨true,205730572951⟩,⟨true,205530398479⟩⟩,
        ⟨⟨false,18947934968⟩,⟨false,18978964489⟩⟩, ⟨⟨true,1739897132⟩,⟨true,1735433542⟩⟩,
        ⟨⟨false,171417499⟩,⟨false,172039053⟩⟩, ⟨⟨true,17236343⟩,⟨true,17151657⟩⟩,
        ⟨⟨false,1763371⟩,⟨false,1774799⟩⟩, ⟨⟨true,185009⟩,⟨true,183393⟩⟩,
        ⟨⟨false,19289⟩,⟨false,19613⟩⟩, ⟨⟨true,2150⟩,⟨true,1987⟩⟩,
        ⟨⟨false,166⟩,⟨false,312⟩⟩, ⟨⟨true,100⟩,⟨false,45⟩⟩], [
        ⟨⟨false,3249616609177⟩,⟨false,3250440295807⟩⟩,
        ⟨⟨true,206602300394⟩,⟨true,206400642492⟩⟩,
        ⟨⟨false,19033903056⟩,⟨false,19065167748⟩⟩, ⟨⟨true,1748534349⟩,⟨true,1744036459⟩⟩,
        ⟨⟨false,172302081⟩,⟨false,172928412⟩⟩, ⟨⟨true,17329027⟩,⟨true,17243692⟩⟩,
        ⟨⟨false,1773074⟩,⟨false,1784596⟩⟩, ⟨⟨true,186055⟩,⟨true,184424⟩⟩,
        ⟨⟨false,19401⟩,⟨false,19725⟩⟩, ⟨⟨true,2163⟩,⟨true,2000⟩⟩,
        ⟨⟨false,167⟩,⟨false,312⟩⟩, ⟨⟨true,100⟩,⟨false,45⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,3372308872371⟩,⟨false,3373189109436⟩⟩, [
        ⟨⟨false,3362370564454⟩,⟨false,3363243300573⟩⟩,
        ⟨⟨true,195587846053⟩,⟨true,195382978156⟩⟩,
        ⟨⟨false,19823398950⟩,⟨false,19855169181⟩⟩, ⟨⟨true,1661382724⟩,⟨true,1656840431⟩⟩,
        ⟨⟨false,178709778⟩,⟨false,179341216⟩⟩, ⟨⟨true,16537818⟩,⟨true,16451581⟩⟩,
        ⟨⟨false,1832078⟩,⟨false,1843762⟩⟩, ⟨⟨true,178112⟩,⟨true,176430⟩⟩,
        ⟨⟨false,19976⟩,⟨false,20350⟩⟩, ⟨⟨true,2100⟩,⟨true,1888⟩⟩,
        ⟨⟨false,153⟩,⟨false,347⟩⟩, ⟨⟨true,116⟩,⟨false,77⟩⟩], [
        ⟨⟨false,3372308872371⟩,⟨false,3373189109436⟩⟩,
        ⟨⟨true,196420207304⟩,⟨true,196213859492⟩⟩,
        ⟨⟨false,19913024684⟩,⟨false,19945029251⟩⟩, ⟨⟨true,1669669364⟩,⟨true,1665092890⟩⟩,
        ⟨⟨false,179628857⟩,⟨false,180265090⟩⟩, ⟨⟨true,16627029⟩,⟨true,16540136⟩⟩,
        ⟨⟨false,1842136⟩,⟨false,1853919⟩⟩, ⟨⟨true,179121⟩,⟨true,177424⟩⟩,
        ⟨⟨false,20091⟩,⟨false,20465⟩⟩, ⟨⟨true,2111⟩,⟨true,1900⟩⟩,
        ⟨⟨false,154⟩,⟨false,347⟩⟩, ⟨⟨true,116⟩,⟨false,77⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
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
        (hz : (⟨⟨false,1030792151040⟩,⟨false,1035087118336⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 1 bands d0 d1 θ :=
    enclose (p := 1) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,1030792151040⟩,⟨false,1035087118336⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z91B0
