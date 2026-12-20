import Discharge.CalEarly.P1Z26D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z26B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P1Z26D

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

private def midA : Iv := ⟨⟨false,7213814142589⟩,⟨false,7217075181329⟩⟩
private def halfA : Iv := ⟨⟨false,3665420089780⟩,⟨false,3665459516653⟩⟩
private def midB : Iv := ⟨⟨false,14675558356430⟩,⟨false,14678936645663⟩⟩
private def halfB : Iv := ⟨⟨false,3796324124057⟩,⟨false,3796401947686⟩⟩
private def midDiff : Iv := ⟨⟨true,7461861464336⟩,⟨true,7461744213839⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3706297775681⟩,⟨true,3706235273885⟩⟩,
    ⟨⟨false,128641731861⟩,⟨false,128641821201⟩⟩, ⟨⟨false,433642829⟩,⟨false,433826702⟩⟩,
    ⟨⟨true,20270430⟩,⟨true,20268399⟩⟩, ⟨⟨true,482316⟩,⟨true,482139⟩⟩,
    ⟨⟨false,23881⟩,⟨false,23890⟩⟩, ⟨⟨false,528⟩,⟨false,531⟩⟩, ⟨⟨true,16⟩,⟨true,14⟩⟩,
    ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3706233650977⟩,⟨false,3706299453913⟩⟩,
    ⟨⟨false,129401511301⟩,⟨false,129402207981⟩⟩, ⟨⟨false,817943900⟩,⟨false,818103195⟩⟩,
    ⟨⟨true,15724328⟩,⟨true,15722665⟩⟩, ⟨⟨true,773148⟩,⟨true,773039⟩⟩,
    ⟨⟨false,15000⟩,⟨false,15007⟩⟩, ⟨⟨false,813⟩,⟨false,816⟩⟩, ⟨⟨true,10⟩,⟨true,8⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,933579562013⟩,⟨false,933879680706⟩⟩, [
        ⟨⟨false,929757783491⟩,⟨false,930063173153⟩⟩,
        ⟨⟨true,82795900261⟩,⟨true,82707916518⟩⟩, ⟨⟨false,7612843685⟩,⟨false,7628425563⟩⟩,
        ⟨⟨true,724585451⟩,⟨true,722256407⟩⟩, ⟨⟨false,70331670⟩,⟨false,70654307⟩⟩,
        ⟨⟨true,7043796⟩,⟨true,7000821⟩⟩, ⟨⟨false,709708⟩,⟨false,715327⟩⟩,
        ⟨⟨true,73778⟩,⟨true,73032⟩⟩, ⟨⟨false,7598⟩,⟨false,7721⟩⟩, ⟨⟨true,832⟩,⟨true,780⟩⟩,
        ⟨⟨false,63⟩,⟨false,112⟩⟩, ⟨⟨true,39⟩,⟨false,11⟩⟩], [
        ⟨⟨false,933579562013⟩,⟨false,933879680706⟩⟩,
        ⟨⟨true,83158621777⟩,⟨true,83070374156⟩⟩, ⟨⟨false,7648142717⟩,⟨false,7663797903⟩⟩,
        ⟨⟨true,728112096⟩,⟨true,725770444⟩⟩, ⟨⟨false,70687946⟩,⟨false,71012463⟩⟩,
        ⟨⟨true,7080730⟩,⟨true,7037494⟩⟩, ⟨⟨false,713530⟩,⟨false,719181⟩⟩,
        ⟨⟨true,74189⟩,⟨true,73430⟩⟩, ⟨⟨false,7640⟩,⟨false,7764⟩⟩, ⟨⟨true,836⟩,⟨true,784⟩⟩,
        ⟨⟨false,63⟩,⟨false,112⟩⟩, ⟨⟨true,39⟩,⟨false,11⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1609256787133⟩,⟨false,1609637687074⟩⟩, [
        ⟨⟨false,1605006369147⟩,⟨false,1605392960456⟩⟩,
        ⟨⟨true,104058243502⟩,⟨true,103918838034⟩⟩, ⟨⟨false,8466897212⟩,⟨false,8487178128⟩⟩,
        ⟨⟨true,763125019⟩,⟨true,760453772⟩⟩, ⟨⟨false,72141575⟩,⟨false,72488215⟩⟩,
        ⟨⟨true,7134417⟩,⟨true,7089766⟩⟩, ⟨⟨false,714175⟩,⟨false,719943⟩⟩,
        ⟨⟨true,74039⟩,⟨true,73245⟩⟩, ⟨⟨false,7591⟩,⟨false,7762⟩⟩, ⟨⟨true,864⟩,⟨true,764⟩⟩,
        ⟨⟨false,47⟩,⟨false,144⟩⟩, ⟨⟨true,71⟩,⟨false,27⟩⟩], [
        ⟨⟨false,1609256787133⟩,⟨false,1609637687074⟩⟩,
        ⟨⟨true,104440191784⟩,⟨true,104300459750⟩⟩, ⟨⟨false,8503104400⟩,⟨false,8523465348⟩⟩,
        ⟨⟨true,766696857⟩,⟨true,764012454⟩⟩, ⟨⟨false,72500100⟩,⟨false,72848666⟩⟩,
        ⟨⟨true,7171470⟩,⟨true,7126552⟩⟩, ⟨⟨false,718002⟩,⟨false,723803⟩⟩,
        ⟨⟨true,74450⟩,⟨true,73643⟩⟩, ⟨⟨false,7633⟩,⟨false,7805⟩⟩, ⟨⟨true,868⟩,⟨true,768⟩⟩,
        ⟨⟨false,47⟩,⟨false,144⟩⟩, ⟨⟨true,71⟩,⟨false,27⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2047236979574⟩,⟨false,2047677900058⟩⟩, [
        ⟨⟨false,2042770774017⟩,⟨false,2043217768064⟩⟩,
        ⟨⟨true,92469013328⟩,⟨true,92295273779⟩⟩, ⟨⟨false,8896880164⟩,⟨false,8919162159⟩⟩,
        ⟨⟨true,744873526⟩,⟨true,742061887⟩⟩, ⟨⟨false,72974697⟩,⟨false,73331022⟩⟩,
        ⟨⟨true,7094648⟩,⟨true,7049303⟩⟩, ⟨⟨false,716117⟩,⟨false,721965⟩⟩,
        ⟨⟨true,73960⟩,⟨true,73117⟩⟩, ⟨⟨false,7578⟩,⟨false,7797⟩⟩, ⟨⟨true,880⟩,⟨true,732⟩⟩,
        ⟨⟨false,31⟩,⟨false,176⟩⟩, ⟨⟨true,87⟩,⟨false,59⟩⟩], [
        ⟨⟨false,2047236979574⟩,⟨false,2047677900058⟩⟩,
        ⟨⟨true,92841775490⟩,⟨true,92667749933⟩⟩, ⟨⟨false,8933505584⟩,⟨false,8955869601⟩⟩,
        ⟨⟨true,748425381⟩,⟨true,745600413⟩⟩, ⟨⟨false,73334208⟩,⟨false,73692470⟩⟩,
        ⟨⟨true,7131651⟩,⟨true,7086038⟩⟩, ⟨⟨false,719946⟩,⟨false,725828⟩⟩,
        ⟨⟨true,74371⟩,⟨true,73515⟩⟩, ⟨⟨false,7620⟩,⟨false,7840⟩⟩, ⟨⟨true,884⟩,⟨true,736⟩⟩,
        ⟨⟨false,31⟩,⟨false,176⟩⟩, ⟨⟨true,87⟩,⟨false,59⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2301505995373⟩,⟨false,2302043569033⟩⟩, [
        ⟨⟨false,2296089582410⟩,⟨false,2296634312921⟩⟩,
        ⟨⟨true,70987092547⟩,⟨true,70787896576⟩⟩, ⟨⟨false,10790418338⟩,⟨false,10816101625⟩⟩,
        ⟨⟨true,571877790⟩,⟨true,568637210⟩⟩, ⟨⟨false,89291169⟩,⟨false,89706674⟩⟩,
        ⟨⟨true,5512511⟩,⟨true,5459248⟩⟩, ⟨⟨false,873160⟩,⟨false,880068⟩⟩,
        ⟨⟨true,58077⟩,⟨true,57071⟩⟩, ⟨⟨false,9195⟩,⟨false,9469⟩⟩, ⟨⟨true,734⟩,⟨true,537⟩⟩,
        ⟨⟨false,28⟩,⟨false,221⟩⟩, ⟨⟨true,103⟩,⟨false,91⟩⟩], [
        ⟨⟨false,2301505995373⟩,⟨false,2302043569033⟩⟩,
        ⟨⟨true,71273028775⟩,⟨true,71073591373⟩⟩, ⟨⟨false,10835238259⟩,⟨false,10861000070⟩⟩,
        ⟨⟨true,574635194⟩,⟨true,571380092⟩⟩, ⟨⟨false,89729532⟩,⟨false,90147251⟩⟩,
        ⟨⟨true,5541530⟩,⟨true,5487957⟩⟩, ⟨⟨false,877810⟩,⟨false,884759⟩⟩,
        ⟨⟨true,58401⟩,⟨true,57381⟩⟩, ⟨⟨false,9246⟩,⟨false,9521⟩⟩, ⟨⟨true,737⟩,⟨true,540⟩⟩,
        ⟨⟨false,28⟩,⟨false,221⟩⟩, ⟨⟨true,103⟩,⟨false,91⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
    ⟨true, ⟨⟨false,1950035052969⟩,⟨false,1951018910914⟩⟩, [
        ⟨⟨false,1941605588981⟩,⟨false,1942589276543⟩⟩,
        ⟨⟨true,178045085984⟩,⟨true,177780880740⟩⟩,
        ⟨⟨false,16795997066⟩,⟨false,16840857975⟩⟩, ⟨⟨true,1637082340⟩,⟨true,1630486428⟩⟩,
        ⟨⟨false,161962790⟩,⟨false,162870720⟩⟩, ⟨⟨true,16520676⟩,⟨true,16399993⟩⟩,
        ⟨⟨false,1687188⟩,⟨false,1702927⟩⟩, ⟨⟨true,177901⟩,⟨true,175852⟩⟩,
        ⟨⟨false,18513⟩,⟨false,18808⟩⟩, ⟨⟨true,2026⟩,⟨true,1948⟩⟩,
        ⟨⟨false,188⟩,⟨false,240⟩⟩, ⟨⟨true,51⟩,⟨true,2⟩⟩], [
        ⟨⟨false,1950035052969⟩,⟨false,1951018910914⟩⟩,
        ⟨⟨true,178864608137⟩,⟨true,178599264383⟩⟩,
        ⟨⟨false,16877298837⟩,⟨false,16922397340⟩⟩, ⟨⟨true,1645353673⟩,⟨true,1638719711⟩⟩,
        ⟨⟨false,162809899⟩,⟨false,163723340⟩⟩, ⟨⟨true,16609744⟩,⟨true,16488302⟩⟩,
        ⟨⟨false,1696495⟩,⟨false,1712335⟩⟩, ⟨⟨true,178908⟩,⟨true,176841⟩⟩,
        ⟨⟨false,18620⟩,⟨false,18915⟩⟩, ⟨⟨true,2036⟩,⟨true,1961⟩⟩,
        ⟨⟨false,191⟩,⟨false,241⟩⟩, ⟨⟨true,51⟩,⟨true,2⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,2830910870001⟩,⟨false,2832193143696⟩⟩, [
        ⟨⟨false,2821848363611⟩,⟨false,2823130239016⟩⟩,
        ⟨⟨true,208142398341⟩,⟨true,207784739826⟩⟩,
        ⟨⟨false,18057503108⟩,⟨false,18110560297⟩⟩, ⟨⟨true,1695763560⟩,⟨true,1688564600⟩⟩,
        ⟨⟨false,164775711⟩,⟨false,165726247⟩⟩, ⟨⟨true,16664383⟩,⟨true,16540727⟩⟩,
        ⟨⟨false,1694374⟩,⟨false,1710350⟩⟩, ⟨⟨true,178315⟩,⟨true,176208⟩⟩,
        ⟨⟨false,18514⟩,⟨false,18857⟩⟩, ⟨⟨true,2058⟩,⟨true,1932⟩⟩,
        ⟨⟨false,172⟩,⟨false,272⟩⟩, ⟨⟨true,83⟩,⟨false,14⟩⟩], [
        ⟨⟨false,2830910870001⟩,⟨false,2832193143696⟩⟩,
        ⟨⟨true,208991190322⟩,⟨true,208632268784⟩⟩,
        ⟨⟨false,18140216712⟩,⟨false,18193523872⟩⟩, ⟨⟨true,1704106545⟩,⟨true,1696868545⟩⟩,
        ⟨⟨false,165626439⟩,⟨false,166582560⟩⟩, ⟨⟨true,16753648⟩,⟨true,16629223⟩⟩,
        ⟨⟨false,1703693⟩,⟨false,1719769⟩⟩, ⟨⟨true,179322⟩,⟨true,177198⟩⟩,
        ⟨⟨false,18621⟩,⟨false,18964⟩⟩, ⟨⟨true,2068⟩,⟨true,1945⟩⟩,
        ⟨⟨false,175⟩,⟨false,273⟩⟩, ⟨⟨true,83⟩,⟨false,14⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,3184467898617⟩,⟨false,3185883690873⟩⟩, [
        ⟨⟨false,3175253599507⟩,⟨false,3176669412786⟩⟩,
        ⟨⟨true,199640183909⟩,⟨true,199248548546⟩⟩,
        ⟨⟨false,18359746770⟩,⟨false,18414365743⟩⟩, ⟨⟨true,1683240714⟩,⟨true,1675945673⟩⟩,
        ⟨⟨false,165338898⟩,⟨false,166295946⟩⟩, ⟨⟨true,16637753⟩,⟨true,16513627⟩⟩,
        ⟨⟨false,1695660⟩,⟨false,1711704⟩⟩, ⟨⟨true,178269⟩,⟨true,176114⟩⟩,
        ⟨⟨false,18499⟩,⟨false,18890⟩⟩, ⟨⟨true,2074⟩,⟨true,1900⟩⟩,
        ⟨⟨false,156⟩,⟨false,304⟩⟩, ⟨⟨true,99⟩,⟨false,46⟩⟩], [
        ⟨⟨false,3184467898617⟩,⟨false,3185883690873⟩⟩,
        ⟨⟨true,200482674496⟩,⟨true,200089801333⟩⟩,
        ⟨⟨false,18442744063⟩,⟨false,18497612400⟩⟩, ⟨⟨true,1691570306⟩,⟨true,1684236130⟩⟩,
        ⟨⟨false,166190283⟩,⟨false,167152925⟩⟩, ⟨⟨true,16726985⟩,⟨true,16602090⟩⟩,
        ⟨⟨false,1704983⟩,⟨false,1721125⟩⟩, ⟨⟨true,179276⟩,⟨true,177103⟩⟩,
        ⟨⟨false,18606⟩,⟨false,18997⟩⟩, ⟨⟨true,2084⟩,⟨true,1913⟩⟩,
        ⟨⟨false,159⟩,⟨false,305⟩⟩, ⟨⟨true,99⟩,⟨false,46⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,3310550634359⟩,⟨false,3312053997853⟩⟩, [
        ⟨⟨false,3300884049762⟩,⟨false,3302388073286⟩⟩,
        ⟨⟨true,189208911625⟩,⟨true,188803959766⟩⟩,
        ⟨⟨false,19260815830⟩,⟨false,19317390794⟩⟩, ⟨⟨true,1602374002⟩,⟨true,1594852141⟩⟩,
        ⟨⟨false,172853955⟩,⟨false,173838194⟩⟩, ⟨⟨true,15917569⟩,⟨true,15789894⟩⟩,
        ⟨⟨false,1766520⟩,⟨false,1783053⟩⟩, ⟨⟨true,171151⟩,⟨true,168905⟩⟩,
        ⟨⟨false,19209⟩,⟨false,19651⟩⟩, ⟨⟨true,2021⟩,⟨true,1798⟩⟩,
        ⟨⟨false,144⟩,⟨false,340⟩⟩, ⟨⟨true,115⟩,⟨false,78⟩⟩], [
        ⟨⟨false,3310550634359⟩,⟨false,3312053997853⟩⟩,
        ⟨⟨true,190010816002⟩,⟨true,189604637913⟩⟩,
        ⟨⟨false,19347586262⟩,⟨false,19404410764⟩⟩, ⟨⟨true,1610341795⟩,⟨true,1602780647⟩⟩,
        ⟨⟨false,173740942⟩,⟨false,174730854⟩⟩, ⟨⟨true,16003214⟩,⟨true,15874758⟩⟩,
        ⟨⟨false,1776211⟩,⟨false,1792841⟩⟩, ⟨⟨true,172122⟩,⟨true,169856⟩⟩,
        ⟨⟨false,19320⟩,⟨false,19762⟩⟩, ⟨⟨true,2030⟩,⟨true,1811⟩⟩,
        ⟨⟨false,147⟩,⟨false,341⟩⟩, ⟨⟨true,115⟩,⟨false,78⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
        (hz : (⟨⟨true,395136991232⟩,⟨true,377957122048⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 1 bands d0 d1 θ :=
    enclose (p := 1) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,395136991232⟩,⟨true,377957122048⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z26B1
