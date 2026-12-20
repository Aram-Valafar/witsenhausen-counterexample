import Discharge.CalEarly.P1Z47D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z47B1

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

private def midA : Iv := ⟨⟨false,7350742917071⟩,⟨false,7354003851929⟩⟩
private def halfA : Iv := ⟨⟨false,3667058450585⟩,⟨false,3667097825094⟩⟩
private def midB : Iv := ⟨⟨false,14817377745828⟩,⟨false,14820755830116⟩⟩
private def halfB : Iv := ⟨⟨false,3799576378168⟩,⟨false,3799654153098⟩⟩
private def midDiff : Iv := ⟨⟨true,7466751978189⟩,⟨true,7466634828755⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3708939936674⟩,⟨true,3708875227143⟩⟩,
    ⟨⟨false,128645334873⟩,⟨false,128645423781⟩⟩, ⟨⟨false,441354335⟩,⟨false,441538170⟩⟩,
    ⟨⟨true,20185734⟩,⟨true,20183703⟩⟩, ⟨⟨true,489493⟩,⟨true,489316⟩⟩,
    ⟨⟨false,23690⟩,⟨false,23699⟩⟩, ⟨⟨false,534⟩,⟨false,538⟩⟩, ⟨⟨true,15⟩,⟨true,13⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3708875977940⟩,⟨false,3708939241186⟩⟩,
    ⟨⟨false,129430394131⟩,⟨false,129431089691⟩⟩, ⟨⟨false,824627899⟩,⟨false,824787175⟩⟩,
    ⟨⟨true,15655264⟩,⟨true,15653602⟩⟩, ⟨⟨true,777475⟩,⟨true,777367⟩⟩,
    ⟨⟨false,14884⟩,⟨false,14891⟩⟩, ⟨⟨false,819⟩,⟨false,823⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,945632900607⟩,⟨false,945935908176⟩⟩, [
        ⟨⟨false,941758296020⟩,⟨false,942066842949⟩⟩,
        ⟨⟨true,83904521904⟩,⟨true,83813040580⟩⟩, ⟨⟨false,7717665401⟩,⟨false,7733860866⟩⟩,
        ⟨⟨true,734871429⟩,⟨true,732454951⟩⟩, ⟨⟨false,71345519⟩,⟨false,71679687⟩⟩,
        ⟨⟨true,7147879⟩,⟨true,7103437⟩⟩, ⟨⟨false,720250⟩,⟨false,726052⟩⟩,
        ⟨⟨true,74901⟩,⟨true,74124⟩⟩, ⟨⟨false,7711⟩,⟨false,7840⟩⟩, ⟨⟨true,846⟩,⟨true,791⟩⟩,
        ⟨⟨false,64⟩,⟨false,115⟩⟩, ⟨⟨true,39⟩,⟨false,10⟩⟩], [
        ⟨⟨false,945632900607⟩,⟨false,945935908176⟩⟩,
        ⟨⟨true,84272377368⟩,⟨true,84180632381⟩⟩, ⟨⟨false,7753474822⟩,⟨false,7769745092⟩⟩,
        ⟨⟨true,738450039⟩,⟨true,736020651⟩⟩, ⟨⟨false,71707110⟩,⟨false,72043196⟩⟩,
        ⟨⟨true,7185374⟩,⟨true,7140660⟩⟩, ⟨⟨false,724130⟩,⟨false,729969⟩⟩,
        ⟨⟨true,75315⟩,⟨true,74533⟩⟩, ⟨⟨false,7754⟩,⟨false,7884⟩⟩, ⟨⟨true,853⟩,⟨true,795⟩⟩,
        ⟨⟨false,64⟩,⟨false,115⟩⟩, ⟨⟨true,39⟩,⟨false,10⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1624359530692⟩,⟨false,1624745193117⟩⟩, [
        ⟨⟨false,1620053460998⟩,⟨false,1620444920875⟩⟩,
        ⟨⟨true,105295745292⟩,⟨true,105150972922⟩⟩, ⟨⟨false,8577464617⟩,⟨false,8598487980⟩⟩,
        ⟨⟨true,773694384⟩,⟨true,770927277⟩⟩, ⟨⟨false,73169065⟩,⟨false,73527778⟩⟩,
        ⟨⟨true,7239228⟩,⟨true,7193071⟩⟩, ⟨⟨false,724753⟩,⟨false,730704⟩⟩,
        ⟨⟨true,75164⟩,⟨true,74337⟩⟩, ⟨⟨false,7704⟩,⟨false,7881⟩⟩, ⟨⟨true,878⟩,⟨true,775⟩⟩,
        ⟨⟨false,48⟩,⟨false,147⟩⟩, ⟨⟨true,71⟩,⟨false,26⟩⟩], [
        ⟨⟨false,1624359530692⟩,⟨false,1624745193117⟩⟩,
        ⟨⟨true,105682967333⟩,⟨true,105537868338⟩⟩, ⟨⟨false,8614189099⟩,⟨false,8635294100⟩⟩,
        ⟨⟨true,777318551⟩,⟨true,774537972⟩⟩, ⟨⟨false,73532928⟩,⟨false,73893600⟩⟩,
        ⟨⟨true,7276844⟩,⟨true,7230412⟩⟩, ⟨⟨false,728638⟩,⟨false,734629⟩⟩,
        ⟨⟨true,75579⟩,⟨true,74747⟩⟩, ⟨⟨false,7747⟩,⟨false,7925⟩⟩, ⟨⟨true,885⟩,⟨true,779⟩⟩,
        ⟨⟨false,48⟩,⟨false,147⟩⟩, ⟨⟨true,71⟩,⟨false,26⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2060626711658⟩,⟨false,2061073335315⟩⟩, [
        ⟨⟨false,2056106239865⟩,⟨false,2056559067022⟩⟩,
        ⟨⟨true,93772633907⟩,⟨true,93592670964⟩⟩, ⟨⟨false,9004638356⟩,⟨false,9027694709⟩⟩,
        ⟨⟨true,755571707⟩,⟨true,752662710⟩⟩, ⟨⟨false,73996001⟩,⟨false,74364468⟩⟩,
        ⟨⟨true,7199762⟩,⟨true,7152913⟩⟩, ⟨⟨false,726678⟩,⟨false,732713⟩⟩,
        ⟨⟨true,75086⟩,⟨true,74210⟩⟩, ⟨⟨false,7691⟩,⟨false,7916⟩⟩, ⟨⟨true,894⟩,⟨true,743⟩⟩,
        ⟨⟨false,32⟩,⟨false,179⟩⟩, ⟨⟨true,87⟩,⟨false,58⟩⟩], [
        ⟨⟨false,2060626711658⟩,⟨false,2061073335315⟩⟩,
        ⟨⟨true,94150733866⟩,⟨true,93970484925⟩⟩, ⟨⟨false,9041778009⟩,⟨false,9064917960⟩⟩,
        ⟨⟨true,759176042⟩,⟨true,756253404⟩⟩, ⟨⟨false,74360840⟩,⟨false,74731279⟩⟩,
        ⟨⟨true,7237332⟩,⟨true,7190205⟩⟩, ⟨⟨false,730566⟩,⟨false,736640⟩⟩,
        ⟨⟨true,75501⟩,⟨true,74620⟩⟩, ⟨⟨false,7734⟩,⟨false,7960⟩⟩, ⟨⟨true,901⟩,⟨true,747⟩⟩,
        ⟨⟨false,32⟩,⟨false,179⟩⟩, ⟨⟨true,87⟩,⟨false,58⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2311752516856⟩,⟨false,2312295486369⟩⟩, [
        ⟨⟨false,2306294386946⟩,⟨false,2306844676197⟩⟩,
        ⟨⟨true,72566131915⟩,⟨true,72360503010⟩⟩, ⟨⟨false,10873076645⟩,⟨false,10899585041⟩⟩,
        ⟨⟨true,584935273⟩,⟨true,581592100⟩⟩, ⟨⟨false,90084598⟩,⟨false,90512702⟩⟩,
        ⟨⟨true,5640153⟩,⟨true,5585344⟩⟩, ⟨⟨false,881449⟩,⟨false,888549⟩⟩,
        ⟨⟨true,59434⟩,⟨true,58393⟩⟩, ⟨⟨false,9285⟩,⟨false,9567⟩⟩, ⟨⟨true,750⟩,⟨true,550⟩⟩,
        ⟨⟨false,28⟩,⟨false,224⟩⟩, ⟨⟨true,103⟩,⟨false,90⟩⟩], [
        ⟨⟨false,2311752516856⟩,⟨false,2312295486369⟩⟩,
        ⟨⟨true,72858586715⟩,⟨true,72652717163⟩⟩, ⟨⟨false,10918296638⟩,⟨false,10944885245⟩⟩,
        ⟨⟨true,587756439⟩,⟨true,584398436⟩⟩, ⟨⟨false,90527152⟩,⟨false,90957507⟩⟩,
        ⟨⟨true,5669855⟩,⟨true,5614729⟩⟩, ⟨⟨false,886147⟩,⟨false,893291⟩⟩,
        ⟨⟨true,59765⟩,⟨true,58720⟩⟩, ⟨⟨false,9336⟩,⟨false,9617⟩⟩, ⟨⟨true,755⟩,⟨true,553⟩⟩,
        ⟨⟨false,28⟩,⟨false,224⟩⟩, ⟨⟨true,103⟩,⟨false,90⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
    ⟨true, ⟨⟨false,1979290399572⟩,⟨false,1980299557254⟩⟩, [
        ⟨⟨false,1970723626087⟩,⟨false,1971732090516⟩⟩,
        ⟨⟨true,180836809444⟩,⟨true,180571478625⟩⟩,
        ⟨⟨false,17070382911⟩,⟨false,17115340961⟩⟩, ⟨⟨true,1664675534⟩,⟨true,1658062025⟩⟩,
        ⟨⟨false,164785520⟩,⟨false,165696872⟩⟩, ⟨⟨true,16814683⟩,⟨true,16693394⟩⟩,
        ⟨⟨false,1718074⟩,⟨false,1733910⟩⟩, ⟨⟨true,181204⟩,⟨true,179136⟩⟩,
        ⟨⟨false,18865⟩,⟨false,19163⟩⟩, ⟨⟨true,2063⟩,⟨true,1987⟩⟩,
        ⟨⟨false,194⟩,⟨false,243⟩⟩, ⟨⟨true,52⟩,⟨true,2⟩⟩], [
        ⟨⟨false,1979290399572⟩,⟨false,1980299557254⟩⟩,
        ⟨⟨true,181670186089⟩,⟨true,181403665785⟩⟩,
        ⟨⟨false,17153098010⟩,⟨false,17198299194⟩⟩, ⟨⟨true,1673094454⟩,⟨true,1666442250⟩⟩,
        ⟨⟨false,165648104⟩,⟨false,166565042⟩⟩, ⟨⟨true,16905405⟩,⟨true,16783350⟩⟩,
        ⟨⟨false,1727561⟩,⟨false,1743494⟩⟩, ⟨⟨true,182228⟩,⟨true,180146⟩⟩,
        ⟨⟨false,18974⟩,⟨false,19274⟩⟩, ⟨⟨true,2074⟩,⟨true,1999⟩⟩,
        ⟨⟨false,194⟩,⟨false,245⟩⟩, ⟨⟨true,52⟩,⟨true,2⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,2865019916080⟩,⟨false,2866334325790⟩⟩, [
        ⟨⟨false,2855814995803⟩,⟨false,2857128400920⟩⟩,
        ⟨⟨true,211149417207⟩,⟨true,210791623896⟩⟩,
        ⟨⟨false,18342199785⟩,⟨false,18395303548⟩⟩, ⟨⟨true,1723869706⟩,⟨true,1716655220⟩⟩,
        ⟨⟨false,167624964⟩,⟨false,168578867⟩⟩, ⟨⟨true,16959787⟩,⟨true,16835524⟩⟩,
        ⟨⟨false,1725335⟩,⟨false,1741408⟩⟩, ⟨⟨true,181620⟩,⟨true,179497⟩⟩,
        ⟨⟨false,18866⟩,⟨false,19212⟩⟩, ⟨⟨true,2095⟩,⟨true,1971⟩⟩,
        ⟨⟨false,178⟩,⟨false,275⟩⟩, ⟨⟨true,84⟩,⟨false,14⟩⟩], [
        ⟨⟨false,2865019916080⟩,⟨false,2866334325790⟩⟩,
        ⟨⟨true,212012322467⟩,⟨true,211653211927⟩⟩,
        ⟨⟨false,18426339898⟩,⟨false,18479699324⟩⟩, ⟨⟨true,1732360982⟩,⟨true,1725106800⟩⟩,
        ⟨⟨false,168491204⟩,⟨false,169450768⟩⟩, ⟨⟨true,17050706⟩,⟨true,16925667⟩⟩,
        ⟨⟨false,1734833⟩,⟨false,1751002⟩⟩, ⟨⟨true,182645⟩,⟨true,180508⟩⟩,
        ⟨⟨false,18975⟩,⟨false,19323⟩⟩, ⟨⟨true,2106⟩,⟨true,1983⟩⟩,
        ⟨⟨false,178⟩,⟨false,277⟩⟩, ⟨⟨true,84⟩,⟨false,14⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,3217129446466⟩,⟨false,3218579071193⟩⟩, [
        ⟨⟨false,3207773767333⟩,⟨false,3209222786830⟩⟩,
        ⟨⟨true,202697543758⟩,⟨true,202306627988⟩⟩,
        ⟨⟨false,18642419372⟩,⟨false,18697039621⟩⟩, ⟨⟨true,1711435557⟩,⟨true,1704127801⟩⟩,
        ⟨⟨false,168184055⟩,⟨false,169144305⟩⟩, ⟨⟨true,16933354⟩,⟨true,16808630⟩⟩,
        ⟨⟨false,1726614⟩,⟨false,1742753⟩⟩, ⟨⟨true,181574⟩,⟨true,179403⟩⟩,
        ⟨⟨false,18851⟩,⟨false,19245⟩⟩, ⟨⟨true,2111⟩,⟨true,1939⟩⟩,
        ⟨⟨false,162⟩,⟨false,307⟩⟩, ⟨⟨true,100⟩,⟨false,46⟩⟩], [
        ⟨⟨false,3217129446466⟩,⟨false,3218579071193⟩⟩,
        ⟨⟨true,203554192985⟩,⟨true,203161984629⟩⟩,
        ⟨⟨false,18726841114⟩,⟨false,18781716354⟩⟩, ⟨⟨true,1719913541⟩,⟨true,1712565995⟩⟩,
        ⟨⟨false,169050946⟩,⟨false,170016865⟩⟩, ⟨⟨true,17024240⟩,⟨true,16898740⟩⟩,
        ⟨⟨false,1736112⟩,⟨false,1752349⟩⟩, ⟨⟨true,182599⟩,⟨true,180414⟩⟩,
        ⟨⟨false,18960⟩,⟨false,19356⟩⟩, ⟨⟨true,2122⟩,⟨true,1951⟩⟩,
        ⟨⟨false,162⟩,⟨false,309⟩⟩, ⟨⟨true,100⟩,⟨false,46⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,3341471516320⟩,⟨false,3343008458184⟩⟩, [
        ⟨⟨false,3331670096173⟩,⟨false,3333207040183⟩⟩,
        ⟨⟨true,192413499201⟩,⟨true,192009746191⟩⟩,
        ⟨⟨false,19530495295⟩,⟨false,19586999536⟩⟩, ⟨⟨true,1631756732⟩,⟨true,1624231128⟩⟩,
        ⟨⟨false,175587106⟩,⟨false,176573418⟩⟩, ⟨⟨true,16224014⟩,⟨true,16095886⟩⟩,
        ⟨⟨false,1796400⟩,⟨false,1813010⟩⟩, ⟨⟨true,174566⟩,⟨true,172305⟩⟩,
        ⟨⟨false,19549⟩,⟨false,19995⟩⟩, ⟨⟨true,2059⟩,⟨true,1839⟩⟩,
        ⟨⟨false,150⟩,⟨false,343⟩⟩, ⟨⟨true,116⟩,⟨false,78⟩⟩], [
        ⟨⟨false,3341471516320⟩,⟨false,3343008458184⟩⟩,
        ⟨⟨true,193230160458⟩,⟨true,192825125055⟩⟩,
        ⟨⟨false,19618633741⟩,⟨false,19675393173⟩⟩, ⟨⟨true,1639878380⟩,⟨true,1632312848⟩⟩,
        ⟨⟨false,176489066⟩,⟨false,177481113⟩⟩, ⟨⟨true,16311372⟩,⟨true,16182450⟩⟩,
        ⟨⟨false,1806261⟩,⟨false,1822969⟩⟩, ⟨⟨true,175551⟩,⟨true,173279⟩⟩,
        ⟨⟨false,19662⟩,⟨false,20111⟩⟩, ⟨⟨true,2070⟩,⟨true,1850⟩⟩,
        ⟨⟨false,150⟩,⟨false,345⟩⟩, ⟨⟨true,116⟩,⟨false,78⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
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
        (hz : (⟨⟨false,326417514496⟩,⟨false,343597383680⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 1 bands d0 d1 θ :=
    enclose (p := 1) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,326417514496⟩,⟨false,343597383680⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z47B1
