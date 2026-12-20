import Discharge.CalEarly.P1Z11D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z11B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P1Z11D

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

private def midA : Iv := ⟨⟨false,7117674922277⟩,⟨false,7119305956771⟩⟩
private def halfA : Iv := ⟨⟨false,3664287958757⟩,⟨false,3664307931866⟩⟩
private def midB : Iv := ⟨⟨false,14576020019048⟩,⟨false,14577710180217⟩⟩
private def halfB : Iv := ⟨⟨false,3794057138008⟩,⟨false,3794096291584⟩⟩
private def midDiff : Iv := ⟨⟨true,7458404223447⟩,⟨true,7458345096767⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3704429252480⟩,⟨true,3704398244793⟩⟩,
    ⟨⟨false,128639351337⟩,⟨false,128639398169⟩⟩, ⟨⟨false,428213326⟩,⟨false,428305449⟩⟩,
    ⟨⟨true,20329501⟩,⟨true,20328476⟩⟩, ⟨⟨true,477138⟩,⟨true,477047⟩⟩,
    ⟨⟨false,24015⟩,⟨false,24022⟩⟩, ⟨⟨false,521⟩,⟨false,525⟩⟩, ⟨⟨true,16⟩,⟨true,14⟩⟩,
    ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3704396359914⟩,⟨false,3704431151194⟩⟩,
    ⟨⟨false,129381620308⟩,⟨false,129381974208⟩⟩, ⟨⟨false,813241888⟩,⟨false,813321641⟩⟩,
    ⟨⟨true,15773448⟩,⟨true,15772606⟩⟩, ⟨⟨true,770052⟩,⟨true,769996⟩⟩,
    ⟨⟨false,15085⟩,⟨false,15090⟩⟩, ⟨⟨false,809⟩,⟨false,813⟩⟩, ⟨⟨true,10⟩,⟨true,8⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,925220553308⟩,⟨false,925376225254⟩⟩, [
        ⟨⟨false,921437651778⟩,⟨false,921596791980⟩⟩,
        ⟨⟨true,81988801559⟩,⟨true,81941656700⟩⟩, ⟨⟨false,7540160379⟩,⟨false,7549580859⟩⟩,
        ⟨⟨true,716711671⟩,⟨true,715184615⟩⟩, ⟨⟨false,69628660⟩,⟨false,69852712⟩⟩,
        ⟨⟨true,6960829⟩,⟨true,6929669⟩⟩, ⟨⟨false,702395⟩,⟨false,706619⟩⟩,
        ⟨⟨true,72852⟩,⟨true,72272⟩⟩, ⟨⟨false,7517⟩,⟨false,7621⟩⟩, ⟨⟨true,823⟩,⟨true,771⟩⟩,
        ⟨⟨false,62⟩,⟨false,111⟩⟩, ⟨⟨true,37⟩,⟨false,11⟩⟩], [
        ⟨⟨false,925220553308⟩,⟨false,925376225254⟩⟩,
        ⟨⟨true,82347798404⟩,⟨true,82300347237⟩⟩, ⟨⟨false,7575085853⟩,⟨false,7584572497⟩⟩,
        ⟨⟨true,720198786⟩,⟨true,718660917⟩⟩, ⟨⟨false,69981064⟩,⟨false,70206710⟩⟩,
        ⟨⟨true,6997320⟩,⟨true,6965938⟩⟩, ⟨⟨false,706178⟩,⟨false,710429⟩⟩,
        ⟨⟨true,73256⟩,⟨true,72669⟩⟩, ⟨⟨false,7557⟩,⟨false,7664⟩⟩, ⟨⟨true,826⟩,⟨true,777⟩⟩,
        ⟨⟨false,63⟩,⟨false,111⟩⟩, ⟨⟨true,38⟩,⟨false,11⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1598769531371⟩,⟨false,1598968635279⟩⟩, [
        ⟨⟨false,1594560548062⟩,⟨false,1594763107712⟩⟩,
        ⟨⟨true,103141095234⟩,⟨true,103063705663⟩⟩, ⟨⟨false,8390190622⟩,⟨false,8402997475⟩⟩,
        ⟨⟨true,754979517⟩,⟨true,753189362⟩⟩, ⟨⟨false,71429004⟩,⟨false,71672335⟩⟩,
        ⟨⟨true,7050683⟩,⟨true,7018122⟩⟩, ⟨⟨false,706835⟩,⟨false,711194⟩⟩,
        ⟨⟨true,73112⟩,⟨true,72483⟩⟩, ⟨⟨false,7510⟩,⟨false,7662⟩⟩, ⟨⟨true,855⟩,⟨true,755⟩⟩,
        ⟨⟨false,46⟩,⟨false,143⟩⟩, ⟨⟨true,69⟩,⟨false,27⟩⟩], [
        ⟨⟨false,1598769531371⟩,⟨false,1598968635279⟩⟩,
        ⟨⟨true,103519207653⟩,⟨true,103441439202⟩⟩, ⟨⟨false,8426018369⟩,⟨false,8438897952⟩⟩,
        ⟨⟨true,758511496⟩,⟨true,756710011⟩⟩, ⟨⟨false,71783648⟩,⟨false,72028606⟩⟩,
        ⟨⟨true,7087292⟩,⟨true,7054505⟩⟩, ⟨⟨false,710625⟩,⟨false,715009⟩⟩,
        ⟨⟨true,73516⟩,⟨true,72880⟩⟩, ⟨⟨false,7550⟩,⟨false,7705⟩⟩, ⟨⟨true,858⟩,⟨true,761⟩⟩,
        ⟨⟨false,47⟩,⟨false,143⟩⟩, ⟨⟨true,70⟩,⟨false,27⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2037977131503⟩,⟨false,2038215091434⟩⟩, [
        ⟨⟨false,2033551361171⟩,⟨false,2033792840061⟩⟩,
        ⟨⟨true,91492271365⟩,⟨true,91393915925⟩⟩, ⟨⟨false,8822835982⟩,⟨false,8836951991⟩⟩,
        ⟨⟨true,736599513⟩,⟨true,734706994⟩⟩, ⟨⟨false,72268610⟩,⟨false,72519492⟩⟩,
        ⟨⟨true,7010574⟩,⟨true,6977445⟩⟩, ⟨⟨false,708793⟩,⟨false,713229⟩⟩,
        ⟨⟨true,73032⟩,⟨true,72355⟩⟩, ⟨⟨false,7497⟩,⟨false,7697⟩⟩, ⟨⟨true,871⟩,⟨true,723⟩⟩,
        ⟨⟨false,30⟩,⟨false,175⟩⟩, ⟨⟨true,85⟩,⟨false,59⟩⟩], [
        ⟨⟨false,2037977131503⟩,⟨false,2038215091434⟩⟩,
        ⟨⟨true,91861145472⟩,⟨true,91762446498⟩⟩, ⟨⟨false,8859084681⟩,⟨false,8873275397⟩⟩,
        ⟨⟨true,740111364⟩,⟨true,738207355⟩⟩, ⟨⟨false,72624249⟩,⟨false,72876767⟩⟩,
        ⟨⟨true,7047134⟩,⟨true,7013776⟩⟩, ⟨⟨false,712587⟩,⟨false,717046⟩⟩,
        ⟨⟨true,73436⟩,⟨true,72752⟩⟩, ⟨⟨false,7537⟩,⟨false,7740⟩⟩, ⟨⟨true,874⟩,⟨true,729⟩⟩,
        ⟨⟨false,31⟩,⟨false,175⟩⟩, ⟨⟨true,86⟩,⟨false,59⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2294512640771⟩,⟨false,2294809500097⟩⟩, [
        ⟨⟨false,2289127595641⟩,⟨false,2289428594111⟩⟩,
        ⟨⟨true,69804563540⟩,⟨true,69691268397⟩⟩, ⟨⟨false,10735693724⟩,⟨false,10751680506⟩⟩,
        ⟨⟨true,561740998⟩,⟨true,559609275⟩⟩, ⟨⟨false,88769090⟩,⟨false,89056872⟩⟩,
        ⟨⟨true,5409871⟩,⟨true,5371385⟩⟩, ⟨⟨false,867742⟩,⟨false,872946⟩⟩,
        ⟨⟨true,56949⟩,⟨true,56141⟩⟩, ⟨⟨false,9133⟩,⟨false,9387⟩⟩, ⟨⟨true,722⟩,⟨true,526⟩⟩,
        ⟨⟨false,27⟩,⟨false,220⟩⟩, ⟨⟨true,101⟩,⟨false,91⟩⟩], [
        ⟨⟨false,2294512640771⟩,⟨false,2294809500097⟩⟩,
        ⟨⟨true,70085731664⟩,⟨true,69972125346⟩⟩, ⟨⟨false,10780224334⟩,⟨false,10796280833⟩⟩,
        ⟨⟨true,564449589⟩,⟨true,562305468⟩⟩, ⟨⟨false,89204493⟩,⟨false,89494132⟩⟩,
        ⟨⟨true,5438351⟩,⟨true,5399607⟩⟩, ⟨⟨false,872369⟩,⟨false,877600⟩⟩,
        ⟨⟨true,57264⟩,⟨true,56451⟩⟩, ⟨⟨false,9184⟩,⟨false,9439⟩⟩, ⟨⟨true,725⟩,⟨true,531⟩⟩,
        ⟨⟨false,28⟩,⟨false,221⟩⟩, ⟨⟨true,102⟩,⟨false,91⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
    ⟨true, ⟨⟨false,1929807676000⟩,⟨false,1930426720278⟩⟩, [
        ⟨⟨false,1921473198080⟩,⟨false,1922088720011⟩⟩,
        ⟨⟨true,176081119864⟩,⟨true,175908777145⟩⟩,
        ⟨⟨false,16616791831⟩,⟨false,16647755489⟩⟩, ⟨⟨true,1617669957⟩,⟨true,1612910417⟩⟩,
        ⟨⟨false,160204100⟩,⟨false,160882446⟩⟩, ⟨⟨true,16313837⟩,⟨true,16221108⟩⟩,
        ⟨⟨false,1668748⟩,⟨false,1681129⟩⟩, ⟨⟨true,175583⟩,⟨true,173929⟩⟩,
        ⟨⟨false,18312⟩,⟨false,18555⟩⟩, ⟨⟨true,1995⟩,⟨true,1926⟩⟩,
        ⟨⟨false,185⟩,⟨false,236⟩⟩, ⟨⟨true,51⟩,⟨true,2⟩⟩], [
        ⟨⟨false,1929807676000⟩,⟨false,1930426720278⟩⟩,
        ⟨⟨true,176891399642⟩,⟨true,176717861419⟩⟩,
        ⟨⟨false,16697164345⟩,⟨false,16728345702⟩⟩, ⟨⟨true,1625842332⟩,⟨true,1621049277⟩⟩,
        ⟨⟨false,161041484⟩,⟨false,161724613⟩⟩, ⟨⟨true,16401788⟩,⟨true,16308405⟩⟩,
        ⟨⟨false,1677949⟩,⟨false,1690414⟩⟩, ⟨⟨true,176568⟩,⟨true,174909⟩⟩,
        ⟨⟨false,18418⟩,⟨false,18664⟩⟩, ⟨⟨true,2006⟩,⟨true,1939⟩⟩,
        ⟨⟨false,187⟩,⟨false,239⟩⟩, ⟨⟨true,51⟩,⟨true,2⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,2807303066602⟩,⟨false,2808158068876⟩⟩, [
        ⟨⟨false,2798339122960⟩,⟨false,2799189591788⟩⟩,
        ⟨⟨true,206025357839⟩,⟨true,205787640621⟩⟩,
        ⟨⟨false,17872867636⟩,⟨false,17910154945⟩⟩, ⟨⟨true,1675985713⟩,⟨true,1670740500⟩⟩,
        ⟨⟨false,163005352⟩,⟨false,163719095⟩⟩, ⟨⟨true,16456549⟩,⟨true,16361284⟩⟩,
        ⟨⟨false,1675908⟩,⟨false,1688498⟩⟩, ⟨⟨true,175992⟩,⟨true,174284⟩⟩,
        ⟨⟨false,18313⟩,⟨false,18604⟩⟩, ⟨⟨true,2027⟩,⟨true,1910⟩⟩,
        ⟨⟨false,169⟩,⟨false,268⟩⟩, ⟨⟨true,83⟩,⟨false,14⟩⟩], [
        ⟨⟨false,2807303066602⟩,⟨false,2808158068876⟩⟩,
        ⟨⟨true,206864761000⟩,⟨true,206625709770⟩⟩,
        ⟨⟨false,17954644460⟩,⟨false,17992161609⟩⟩, ⟨⟨true,1684229327⟩,⟨true,1678949660⟩⟩,
        ⟨⟨false,163846333⟩,⟨false,164564931⟩⟩, ⟨⟨true,16544691⟩,⟨true,16448766⟩⟩,
        ⟨⟨false,1685118⟩,⟨false,1697795⟩⟩, ⟨⟨true,176977⟩,⟨true,175265⟩⟩,
        ⟨⟨false,18419⟩,⟨false,18713⟩⟩, ⟨⟨true,2038⟩,⟨true,1923⟩⟩,
        ⟨⟨false,171⟩,⟨false,271⟩⟩, ⟨⟨true,83⟩,⟨false,14⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,3161896546526⟩,⟨false,3162866545714⟩⟩, [
        ⟨⟨false,3152780317375⟩,⟨false,3153745972138⟩⟩,
        ⟨⟨true,197486722448⟩,⟨true,197225664987⟩⟩,
        ⟨⟨false,18176579987⟩,⟨false,18214922213⟩⟩, ⟨⟨true,1663398262⟩,⟨true,1658083627⟩⟩,
        ⟨⟨false,163571540⟩,⟨false,164290329⟩⟩, ⟨⟨true,16429775⟩,⟨true,16334124⟩⟩,
        ⟨⟨false,1677202⟩,⟨false,1689854⟩⟩, ⟨⟨true,175946⟩,⟨true,174189⟩⟩,
        ⟨⟨false,18298⟩,⟨false,18637⟩⟩, ⟨⟨true,2043⟩,⟨true,1878⟩⟩,
        ⟨⟨false,153⟩,⟨false,300⟩⟩, ⟨⟨true,99⟩,⟨false,46⟩⟩], [
        ⟨⟨false,3161896546526⟩,⟨false,3162866545714⟩⟩,
        ⟨⟨true,198319800359⟩,⟨true,198057430491⟩⟩,
        ⟨⟨false,18258641583⟩,⟨false,18297213146⟩⟩, ⟨⟨true,1671628427⟩,⟨true,1666279250⟩⟩,
        ⟨⟨false,164413178⟩,⟨false,165136829⟩⟩, ⟨⟨true,16517884⟩,⟨true,16421572⟩⟩,
        ⟨⟨false,1686415⟩,⟨false,1699153⟩⟩, ⟨⟨true,176931⟩,⟨true,175170⟩⟩,
        ⟨⟨false,18404⟩,⟨false,18746⟩⟩, ⟨⟨true,2054⟩,⟨true,1891⟩⟩,
        ⟨⟨false,155⟩,⟨false,303⟩⟩, ⟨⟨true,99⟩,⟨false,46⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,3289234710602⟩,⟨false,3290271403667⟩⟩, [
        ⟨⟨false,3279661777374⟩,⟨false,3280694551843⟩⟩,
        ⟨⟨true,186949049133⟩,⟨true,186679989675⟩⟩,
        ⟨⟨false,19087054502⟩,⟨false,19126604135⟩⟩, ⟨⟨true,1581670387⟩,⟨true,1576220265⟩⟩,
        ⟨⟨false,171167905⟩,⟨false,171903351⟩⟩, ⟨⟨true,15701706⟩,⟨true,15603704⟩⟩,
        ⟨⟨false,1748844⟩,⟨false,1761849⟩⟩, ⟨⟨true,168749⟩,⟨true,166919⟩⟩,
        ⟨⟨false,19015⟩,⟨false,19405⟩⟩, ⟨⟨true,1989⟩,⟨true,1776⟩⟩,
        ⟨⟨false,141⟩,⟨false,336⟩⟩, ⟨⟨true,115⟩,⟨false,78⟩⟩], [
        ⟨⟨false,3289234710602⟩,⟨false,3290271403667⟩⟩,
        ⟨⟨true,187741134723⟩,⟨true,187470769285⟩⟩,
        ⟨⟨false,19172927728⟩,⟨false,19212706113⟩⟩, ⟨⟨true,1589535007⟩,⟨true,1584050376⟩⟩,
        ⟨⟨false,172045524⟩,⟨false,172785873⟩⟩, ⟨⟨true,15786196⟩,⟨true,15687520⟩⟩,
        ⟨⟨false,1758431⟩,⟨false,1771519⟩⟩, ⟨⟨true,169698⟩,⟨true,167859⟩⟩,
        ⟨⟨false,19125⟩,⟨false,19517⟩⟩, ⟨⟨true,2000⟩,⟨true,1789⟩⟩,
        ⟨⟨false,143⟩,⟨false,339⟩⟩, ⟨⟨true,115⟩,⟨false,78⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
        (hz : (⟨⟨true,901943132160⟩,⟨true,893353197568⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 1 bands d0 d1 θ :=
    enclose (p := 1) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,901943132160⟩,⟨true,893353197568⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z11B1
