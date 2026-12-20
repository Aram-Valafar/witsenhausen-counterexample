import Discharge.CalEarly.P1Z61D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z61B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P1Z61D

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

private def midA : Iv := ⟨⟨false,7399660574322⟩,⟨false,7401291297133⟩⟩
private def halfA : Iv := ⟨⟨false,3667650899443⟩,⟨false,3667670715428⟩⟩
private def midB : Iv := ⟨⟨false,14868056169632⟩,⟨false,14869745715627⟩⟩
private def halfB : Iv := ⟨⟨false,3800744695862⟩,⟨false,3800783703070⟩⟩
private def midDiff : Iv := ⟨⟨true,7468454418496⟩,⟨true,7468395595307⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3709858663518⟩,⟨true,3709825596150⟩⟩,
    ⟨⟨false,128646682134⟩,⟨false,128646727653⟩⟩, ⟨⟨false,444103290⟩,⟨false,444195302⟩⟩,
    ⟨⟨true,20155328⟩,⟨true,20154306⟩⟩, ⟨⟨true,491952⟩,⟨true,491860⟩⟩,
    ⟨⟨false,23623⟩,⟨false,23631⟩⟩, ⟨⟨false,537⟩,⟨false,540⟩⟩, ⟨⟨true,15⟩,⟨true,13⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3709826269179⟩,⟨false,3709858004315⟩⟩,
    ⟨⟨false,129440865821⟩,⟨false,129441216355⟩⟩, ⟨⟨false,827012242⟩,⟨false,827091934⟩⟩,
    ⟨⟨true,15630841⟩,⟨true,15630001⟩⟩, ⟨⟨true,778968⟩,⟨true,778910⟩⟩,
    ⟨⟨false,14845⟩,⟨false,14850⟩⟩, ⟨⟨false,821⟩,⟨false,825⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,949981928648⟩,⟨false,950139342760⟩⟩, [
        ⟨⟨false,946093151525⟩,⟨false,946254333657⟩⟩,
        ⟨⟨true,84236481402⟩,⟨true,84185402749⟩⟩, ⟨⟨false,7750754823⟩,⟨false,7760884258⟩⟩,
        ⟨⟨true,737110670⟩,⟨true,735479683⟩⟩, ⟨⟨false,71628366⟩,⟨false,71866488⟩⟩,
        ⟨⟨true,7163354⟩,⟨true,7130357⟩⟩, ⟨⟨false,722843⟩,⟨false,727302⟩⟩,
        ⟨⟨true,74998⟩,⟨true,74377⟩⟩, ⟨⟨false,7735⟩,⟨false,7845⟩⟩, ⟨⟨true,848⟩,⟨true,793⟩⟩,
        ⟨⟨false,64⟩,⟨false,114⟩⟩, ⟨⟨true,38⟩,⟨false,11⟩⟩], [
        ⟨⟨false,949981928648⟩,⟨false,950139342760⟩⟩,
        ⟨⟨true,84605681624⟩,⟨true,84554287415⟩⟩, ⟨⟨false,7786684825⟩,⟨false,7796883260⟩⟩,
        ⟨⟨true,740699104⟩,⟨true,739056808⟩⟩, ⟨⟨false,71991046⟩,⟨false,72230832⟩⟩,
        ⟨⟨true,7200916⟩,⟨true,7167685⟩⟩, ⟨⟨false,726736⟩,⟨false,731223⟩⟩,
        ⟨⟨true,75409⟩,⟨true,74787⟩⟩, ⟨⟨false,7781⟩,⟨false,7890⟩⟩, ⟨⟨true,853⟩,⟨true,799⟩⟩,
        ⟨⟨false,64⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,11⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1629803232971⟩,⟨false,1630007318488⟩⟩, [
        ⟨⟨false,1625483215323⟩,⟨false,1625690676431⟩⟩,
        ⟨⟨true,105633046290⟩,⟨true,105549614485⟩⟩, ⟨⟨false,8611401269⟩,⟨false,8625067483⟩⟩,
        ⟨⟨true,775881498⟩,⟨true,773977313⟩⟩, ⟨⟨false,73452435⟩,⟨false,73710496⟩⟩,
        ⟨⟨true,7254421⟩,⟨true,7219982⟩⟩, ⟨⟨false,727344⟩,⟨false,731937⟩⟩,
        ⟨⟨true,75261⟩,⟨true,74590⟩⟩, ⟨⟨false,7728⟩,⟨false,7886⟩⟩, ⟨⟨true,880⟩,⟨true,777⟩⟩,
        ⟨⟨false,48⟩,⟨false,146⟩⟩, ⟨⟨true,70⟩,⟨false,27⟩⟩], [
        ⟨⟨false,1629803232971⟩,⟨false,1630007318488⟩⟩,
        ⟨⟨true,106021611922⟩,⟨true,105937790545⟩⟩, ⟨⟨false,8648245481⟩,⟨false,8661987460⟩⟩,
        ⟨⟨true,779515397⟩,⟨true,777599378⟩⟩, ⟨⟨false,73817378⟩,⟨false,74077145⟩⟩,
        ⟨⟨true,7292101⟩,⟨true,7257426⟩⟩, ⟨⟨false,731243⟩,⟨false,735865⟩⟩,
        ⟨⟨true,75672⟩,⟨true,75001⟩⟩, ⟨⟨false,7774⟩,⟨false,7931⟩⟩, ⟨⟨true,885⟩,⟨true,783⟩⟩,
        ⟨⟨false,48⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,27⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2065480450103⟩,⟨false,2065725512689⟩⟩, [
        ⟨⟨false,2060946178026⟩,⟨false,2061194706717⟩⟩,
        ⟨⟨true,94107423347⟩,⟨true,94002140302⟩⟩, ⟨⟨false,9038945865⟩,⟨false,9053943097⟩⟩,
        ⟨⟨true,757728738⟩,⟨true,755721410⟩⟩, ⟨⟨false,74281453⟩,⟨false,74547091⟩⟩,
        ⟨⟨true,7214821⟩,⟨true,7179812⟩⟩, ⟨⟨false,729278⟩,⟨false,733947⟩⟩,
        ⟨⟨true,75183⟩,⟨true,74463⟩⟩, ⟨⟨false,7715⟩,⟨false,7921⟩⟩, ⟨⟨true,896⟩,⟨true,745⟩⟩,
        ⟨⟨false,32⟩,⟨false,178⟩⟩, ⟨⟨true,86⟩,⟨false,59⟩⟩], [
        ⟨⟨false,2065480450103⟩,⟨false,2065725512689⟩⟩,
        ⟨⟨true,94486864284⟩,⟨true,94381226760⟩⟩, ⟨⟨false,9076205763⟩,⟨false,9091280685⟩⟩,
        ⟨⟨true,761342763⟩,⟨true,759323439⟩⟩, ⟨⟨false,74647378⟩,⟨false,74914731⟩⟩,
        ⟨⟨true,7252451⟩,⟨true,7217206⟩⟩, ⟨⟨false,733179⟩,⟨false,737876⟩⟩,
        ⟨⟨true,75594⟩,⟨true,74874⟩⟩, ⟨⟨false,7761⟩,⟨false,7966⟩⟩, ⟨⟨true,901⟩,⟨true,751⟩⟩,
        ⟨⟨false,32⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,59⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2315529110234⟩,⟨false,2315833362776⟩⟩, [
        ⟨⟨false,2310060874232⟩,⟨false,2310369245318⟩⟩,
        ⟨⟨true,72980851370⟩,⟨true,72860498777⟩⟩, ⟨⟨false,10901237771⟩,⟨false,10918155009⟩⟩,
        ⟨⟨true,587576023⟩,⟨true,585326145⟩⟩, ⟨⟨false,90331532⟩,⟨false,90634119⟩⟩,
        ⟨⟨true,5658266⟩,⟨true,5617923⟩⟩, ⟨⟨false,883815⟩,⟨false,889247⟩⟩,
        ⟨⟨true,59547⟩,⟨true,58698⟩⟩, ⟨⟨false,9307⟩,⟨false,9564⟩⟩, ⟨⟨true,752⟩,⟨true,552⟩⟩,
        ⟨⟨false,28⟩,⟨false,223⟩⟩, ⟨⟨true,102⟩,⟨false,91⟩⟩], [
        ⟨⟨false,2315529110234⟩,⟨false,2315833362776⟩⟩,
        ⟨⟨true,73274944010⟩,⟨true,73154269108⟩⟩, ⟨⟨false,10946553697⟩,⟨false,10963543915⟩⟩,
        ⟨⟨true,590408876⟩,⟨true,588146193⟩⟩, ⟨⟨false,90775009⟩,⟨false,91079530⟩⟩,
        ⟨⟨true,5688043⟩,⟨true,5647430⟩⟩, ⟨⟨false,888524⟩,⟨false,893991⟩⟩,
        ⟨⟨true,59876⟩,⟨true,59026⟩⟩, ⟨⟨false,9362⟩,⟨false,9619⟩⟩, ⟨⟨true,756⟩,⟨true,557⟩⟩,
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
    ⟨true, ⟨⟨false,1989872417674⟩,⟨false,1990530896521⟩⟩, [
        ⟨⟨false,1981250627634⟩,⟨false,1981904758833⟩⟩,
        ⟨⟨true,181870053396⟩,⟨true,181694454508⟩⟩,
        ⟨⟨false,17190507829⟩,⟨false,17221936096⟩⟩, ⟨⟨true,1675838801⟩,⟨true,1671001343⟩⟩,
        ⟨⟨false,166190962⟩,⟨false,166882050⟩⟩, ⟨⟨true,16942035⟩,⟨true,16847324⟩⟩,
        ⟨⟨false,1735063⟩,⟨false,1747741⟩⟩, ⟨⟨true,182720⟩,⟨true,181025⟩⟩,
        ⟨⟨false,19079⟩,⟨false,19329⟩⟩, ⟨⟨true,2082⟩,⟨true,2011⟩⟩,
        ⟨⟨false,194⟩,⟨false,246⟩⟩, ⟨⟨true,52⟩,⟨true,2⟩⟩], [
        ⟨⟨false,1989872417674⟩,⟨false,1990530896521⟩⟩,
        ⟨⟨true,182709521934⟩,⟨true,182532637049⟩⟩,
        ⟨⟨false,17273879838⟩,⟨false,17305536703⟩⟩, ⟨⟨true,1684326369⟩,⟨true,1679454005⟩⟩,
        ⟨⟨false,167061584⟩,⟨false,167757640⟩⟩, ⟨⟨true,17033566⟩,⟨true,16938177⟩⟩,
        ⟨⟨false,1744646⟩,⟨false,1757416⟩⟩, ⟨⟨true,183751⟩,⟨true,182040⟩⟩,
        ⟨⟨false,19187⟩,⟨false,19440⟩⟩, ⟨⟨true,2092⟩,⟨true,2025⟩⟩,
        ⟨⟨false,197⟩,⟨false,247⟩⟩, ⟨⟨true,52⟩,⟨true,2⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,2877347249325⟩,⟨false,2878254692725⟩⟩, [
        ⟨⟨false,2868084587051⟩,⟨false,2868986547860⟩⟩,
        ⟨⟨true,212283526833⟩,⟨true,212043175832⟩⟩,
        ⟨⟨false,18469509642⟩,⟨false,18507252497⟩⟩, ⟨⟨true,1735324643⟩,⟨true,1729999626⟩⟩,
        ⟨⟨false,169053474⟩,⟨false,169780244⟩⟩, ⟨⟨true,17088053⟩,⟨true,16990776⟩⟩,
        ⟨⟨false,1742403⟩,⟨false,1755293⟩⟩, ⟨⟨true,183139⟩,⟨true,181390⟩⟩,
        ⟨⟨false,19080⟩,⟨false,19378⟩⟩, ⟨⟨true,2114⟩,⟨true,1995⟩⟩,
        ⟨⟨false,178⟩,⟨false,278⟩⟩, ⟨⟨true,84⟩,⟨false,14⟩⟩], [
        ⟨⟨false,2877347249325⟩,⟨false,2878254692725⟩⟩,
        ⟨⟨true,213152706627⟩,⟨true,212910925348⟩⟩,
        ⟨⟨false,18554316522⟩,⟨false,18592300445⟩⟩, ⟨⟨true,1743885108⟩,⟨true,1738524222⟩⟩,
        ⟨⟨false,169927784⟩,⟨false,170659593⟩⟩, ⟨⟨true,17179780⟩,⟨true,17081821⟩⟩,
        ⟨⟨false,1751995⟩,⟨false,1764978⟩⟩, ⟨⟨true,184171⟩,⟨true,182405⟩⟩,
        ⟨⟨false,19188⟩,⟨false,19489⟩⟩, ⟨⟨true,2124⟩,⟨true,2009⟩⟩,
        ⟨⟨false,181⟩,⟨false,279⟩⟩, ⟨⟨true,84⟩,⟨false,14⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,3228957990226⟩,⟨false,3229984070899⟩⟩, [
        ⟨⟨false,3219545409287⟩,⟨false,3220566174324⟩⟩,
        ⟨⟨true,203859264802⟩,⟨true,203596541627⟩⟩,
        ⟨⟨false,18768539978⟩,⟨false,18807283569⟩⟩, ⟨⟨true,1722947180⟩,⟨true,1717556452⟩⟩,
        ⟨⟨false,169609710⟩,⟨false,170341304⟩⟩, ⟨⟨true,17061770⟩,⟨true,16964114⟩⟩,
        ⟨⟨false,1743672⟩,⟨false,1756625⟩⟩, ⟨⟨true,183093⟩,⟨true,181296⟩⟩,
        ⟨⟨false,19065⟩,⟨false,19411⟩⟩, ⟨⟨true,2130⟩,⟨true,1963⟩⟩,
        ⟨⟨false,162⟩,⟨false,310⟩⟩, ⟨⟨true,100⟩,⟨false,46⟩⟩], [
        ⟨⟨false,3228957990226⟩,⟨false,3229984070899⟩⟩,
        ⟨⟨true,204722225758⟩,⟨true,204458093053⟩⟩,
        ⟨⟨false,18853626689⟩,⟨false,18892610661⟩⟩, ⟨⟨true,1731494444⟩,⟨true,1726067761⟩⟩,
        ⟨⟨false,170484668⟩,⟨false,171221305⟩⟩, ⟨⟨true,17153464⟩,⟨true,17055126⟩⟩,
        ⟨⟨false,1753265⟩,⟨false,1766312⟩⟩, ⟨⟨true,184125⟩,⟨true,182311⟩⟩,
        ⟨⟨false,19173⟩,⟨false,19522⟩⟩, ⟨⟨true,2140⟩,⟨true,1977⟩⟩,
        ⟨⟨false,165⟩,⟨false,311⟩⟩, ⟨⟨true,100⟩,⟨false,46⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,3352703658894⟩,⟨false,3353796457467⟩⟩, [
        ⟨⟨false,3342848163771⟩,⟨false,3343936034204⟩⟩,
        ⟨⟨true,193629186971⟩,⟨true,193359048703⟩⟩,
        ⟨⟨false,19651576403⟩,⟨false,19691441601⟩⟩, ⟨⟨true,1643751577⟩,⟨true,1638235891⟩⟩,
        ⟨⟨false,176965263⟩,⟨false,177712130⟩⟩, ⟨⟨true,16357204⟩,⟨true,16257376⟩⟩,
        ⟨⟨false,1812970⟩,⟨false,1826251⟩⟩, ⟨⟨true,176134⟩,⟨true,174265⟩⟩,
        ⟨⟨false,19758⟩,⟨false,20153⟩⟩, ⟨⟨true,2078⟩,⟨true,1863⟩⟩,
        ⟨⟨false,149⟩,⟨false,345⟩⟩, ⟨⟨true,116⟩,⟨false,78⟩⟩], [
        ⟨⟨false,3352703658894⟩,⟨false,3353796457467⟩⟩,
        ⟨⟨true,194452427796⟩,⟨true,194180885488⟩⟩,
        ⟨⟨false,19740353661⟩,⟨false,19780458731⟩⟩, ⟨⟨true,1651945118⟩,⟨true,1646393520⟩⟩,
        ⟨⟨false,177875021⟩,⟨false,178626974⟩⟩, ⟨⟨true,16445399⟩,⟨true,16344878⟩⟩,
        ⟨⟨false,1822923⟩,⟨false,1836298⟩⟩, ⟨⟨true,177132⟩,⟨true,175241⟩⟩,
        ⟨⟨false,19870⟩,⟨false,20270⟩⟩, ⟨⟨true,2088⟩,⟨true,1877⟩⟩,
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
        (hz : (⟨⟨false,584115552256⟩,⟨false,592705486848⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 1 bands d0 d1 θ :=
    enclose (p := 1) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,584115552256⟩,⟨false,592705486848⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z61B0
