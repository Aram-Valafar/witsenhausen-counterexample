import Discharge.CalEarly.P0Z13D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P0Z13B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P0Z13D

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

private def midA : Iv := ⟨⟨false,12884901888⟩,⟨false,25769803776⟩⟩
private def halfA : Iv := ⟨⟨false,3622478220153⟩,⟨false,3622478632311⟩⟩
private def midB : Iv := ⟨⟨false,7301833049826⟩,⟨false,7314874919391⟩⟩
private def halfB : Iv := ⟨⟨false,3666469927784⟩,⟨false,3666626483306⟩⟩
private def midDiff : Iv := ⟨⟨true,7289105115615⟩,⟨true,7288948147938⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3611082378520⟩,⟨true,3610993893050⟩⟩,
    ⟨⟨false,128620106280⟩,⟨false,128620106831⟩⟩, ⟨⟨false,800989⟩,⟨false,1601981⟩⟩,
    ⟨⟨true,22857210⟩,⟨true,22857177⟩⟩, ⟨⟨true,1937⟩,⟨true,967⟩⟩,
    ⟨⟨false,30109⟩,⟨false,30112⟩⟩, ⟨⟨false,1⟩,⟨false,3⟩⟩, ⟨⟨true,22⟩,⟨true,21⟩⟩,
    ⟨⟨true,1⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3610993891536⟩,⟨false,3611082688174⟩⟩,
    ⟨⟨false,128644020112⟩,⟨false,128644367973⟩⟩, ⟨⟨false,438602575⟩,⟨false,439337231⟩⟩,
    ⟨⟨true,20216055⟩,⟨true,20207972⟩⟩, ⟨⟨true,487451⟩,⟨true,486762⟩⟩,
    ⟨⟨false,23744⟩,⟨false,23766⟩⟩, ⟨⟨false,532⟩,⟨false,536⟩⟩, ⟨⟨true,15⟩,⟨true,13⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,485458502957⟩,⟨false,486029335888⟩⟩, [
        ⟨⟨false,483555237365⟩,⟨false,484127363468⟩⟩,
        ⟨⟨true,42129724722⟩,⟨true,42035932111⟩⟩, ⟨⟨false,3790745233⟩,⟨false,3802710705⟩⟩,
        ⟨⟨true,354893867⟩,⟨true,353313847⟩⟩, ⟨⟨false,33899220⟩,⟨false,34101447⟩⟩,
        ⟨⟨true,3359476⟩,⟨true,3333988⟩⟩, ⟨⟨false,334760⟩,⟨false,337971⟩⟩,
        ⟨⟨true,34609⟩,⟨true,34184⟩⟩, ⟨⟨false,3526⟩,⟨false,3611⟩⟩, ⟨⟨true,401⟩,⟨true,349⟩⟩,
        ⟨⟨false,19⟩,⟨false,68⟩⟩, ⟨⟨true,33⟩,⟨false,15⟩⟩], [
        ⟨⟨false,485458502957⟩,⟨false,486029335888⟩⟩,
        ⟨⟨true,42307179859⟩,⟨true,42213418293⟩⟩, ⟨⟨false,3807766893⟩,⟨false,3819773529⟩⟩,
        ⟨⟨true,356574897⟩,⟨true,354988149⟩⟩, ⟨⟨false,34067365⟩,⟨false,34270559⟩⟩,
        ⟨⟨true,3376788⟩,⟨true,3351169⟩⟩, ⟨⟨false,336540⟩,⟨false,339768⟩⟩,
        ⟨⟨true,34800⟩,⟨true,34372⟩⟩, ⟨⟨false,3544⟩,⟨false,3631⟩⟩, ⟨⟨true,402⟩,⟨true,351⟩⟩,
        ⟨⟨false,19⟩,⟨false,68⟩⟩, ⟨⟨true,33⟩,⟨false,15⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1025635182580⟩,⟨false,1026431316815⟩⟩, [
        ⟨⟨false,1023426911063⟩,⟨false,1024225988938⟩⟩,
        ⟨⟨true,57834310680⟩,⟨true,57686880797⟩⟩, ⟨⟨false,4396796296⟩,⟨false,4412763393⟩⟩,
        ⟨⟨true,381608060⟩,⟨true,379757779⟩⟩, ⟨⟨false,35130353⟩,⟨false,35350645⟩⟩,
        ⟨⟨true,3420391⟩,⟨true,3393667⟩⟩, ⟨⟨false,337720⟩,⟨false,341049⟩⟩,
        ⟨⟨true,34792⟩,⟨true,34316⟩⟩, ⟨⟨false,3516⟩,⟨false,3649⟩⟩, ⟨⟨true,433⟩,⟨true,333⟩⟩,
        ⟨⟨false,3⟩,⟨false,100⟩⟩, ⟨⟨true,65⟩,⟨false,31⟩⟩], [
        ⟨⟨false,1025635182580⟩,⟨false,1026431316815⟩⟩,
        ⟨⟨true,58025028193⟩,⟨true,57877698616⟩⟩, ⟨⟨false,4414436469⟩,⟨false,4430448610⟩⟩,
        ⟨⟨true,383319420⟩,⟨true,381462089⟩⟩, ⟨⟨false,35299994⟩,⟨false,35521278⟩⟩,
        ⟨⟨true,3437780⟩,⟨true,3410924⟩⟩, ⟨⟨false,339504⟩,⟨false,342850⟩⟩,
        ⟨⟨true,34983⟩,⟨true,34504⟩⟩, ⟨⟨false,3534⟩,⟨false,3669⟩⟩, ⟨⟨true,434⟩,⟨true,335⟩⟩,
        ⟨⟨false,3⟩,⟨false,100⟩⟩, ⟨⟨true,65⟩,⟨false,31⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,1565192225872⟩,⟨false,1566213283912⟩⟩, [
        ⟨⟨false,1562680760703⟩,⟨false,1563706406622⟩⟩,
        ⟨⟨true,42251710901⟩,⟨true,42050683500⟩⟩, ⟨⟨false,4999240007⟩,⟨false,5019192361⟩⟩,
        ⟨⟨true,355361287⟩,⟨true,353242296⟩⟩, ⟨⟨false,36350499⟩,⟨false,36588732⟩⟩,
        ⟨⟨true,3361328⟩,⟨true,3333383⟩⟩, ⟨⟨false,340645⟩,⟨false,344089⟩⟩,
        ⟨⟨true,34661⟩,⟨true,34136⟩⟩, ⟨⟨false,3505⟩,⟨false,3687⟩⟩, ⟨⟨true,449⟩,⟨true,301⟩⟩,
        ⟨⟨true,13⟩,⟨false,132⟩⟩, ⟨⟨true,81⟩,⟨false,63⟩⟩], [
        ⟨⟨false,1565192225872⟩,⟨false,1566213283912⟩⟩,
        ⟨⟨true,42429196011⟩,⟨true,42228337803⟩⟩, ⟨⟨false,5017493176⟩,⟨false,5037494431⟩⟩,
        ⟨⟨true,357042949⟩,⟨true,354916590⟩⟩, ⟨⟨false,36521618⟩,⟨false,36760868⟩⟩,
        ⟨⟨true,3378641⟩,⟨true,3350563⟩⟩, ⟨⟨false,342434⟩,⟨false,345895⟩⟩,
        ⟨⟨true,34852⟩,⟨true,34324⟩⟩, ⟨⟨false,3523⟩,⟨false,3707⟩⟩, ⟨⟨true,450⟩,⟨true,303⟩⟩,
        ⟨⟨true,13⟩,⟨false,132⟩⟩, ⟨⟨true,81⟩,⟨false,63⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2048981963555⟩,⟨false,2050571707133⟩⟩, [
        ⟨⟨false,2044577600035⟩,⟨false,2046173218880⟩⟩, ⟨⟨true,403971850⟩,⟨true,109500458⟩⟩,
        ⟨⟨false,8769349212⟩,⟨false,8801204060⟩⟩, ⟨⟨true,4288234⟩,⟨true,598738⟩⟩,
        ⟨⟨false,70006192⟩,⟨false,70445290⟩⟩, ⟨⟨true,53948⟩,⟨true,705⟩⟩,
        ⟨⟨false,672477⟩,⟨false,679105⟩⟩, ⟨⟨true,800⟩,⟨false,148⟩⟩,
        ⟨⟨false,6993⟩,⟨false,7261⟩⟩, ⟨⟨true,104⟩,⟨false,95⟩⟩, ⟨⟨false,5⟩,⟨false,200⟩⟩,
        ⟨⟨true,96⟩,⟨false,96⟩⟩], [
        ⟨⟨false,2048981963555⟩,⟨false,2050571707133⟩⟩, ⟨⟨true,405097016⟩,⟨true,110825626⟩⟩,
        ⟨⟨false,8804501734⟩,⟨false,8836446322⟩⟩, ⟨⟨true,4308957⟩,⟨true,605415⟩⟩,
        ⟨⟨false,70343982⟩,⟨false,70785058⟩⟩, ⟨⟨true,54244⟩,⟨true,740⟩⟩,
        ⟨⟨false,676027⟩,⟨false,682689⟩⟩, ⟨⟨true,808⟩,⟨false,147⟩⟩,
        ⟨⟨false,7030⟩,⟨false,7302⟩⟩, ⟨⟨true,102⟩,⟨false,94⟩⟩, ⟨⟨false,5⟩,⟨false,200⟩⟩,
        ⟨⟨true,96⟩,⟨false,96⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,96⟩⟩,
        ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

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
    ⟨true, ⟨⟨false,941303572373⟩,⟨false,942477013153⟩⟩, [
        ⟨⟨false,937452743574⟩,⟨false,938629751412⟩⟩,
        ⟨⟨true,83532924219⟩,⟨true,83341004974⟩⟩, ⟨⟨false,7666614744⟩,⟨false,7694032986⟩⟩,
        ⟨⟨true,730594848⟩,⟨true,726939360⟩⟩, ⟨⟨false,70746851⟩,⟨false,71217556⟩⟩,
        ⟨⟨true,7097544⟩,⟨true,7038014⟩⟩, ⟨⟨false,713050⟩,⟨false,720525⟩⟩,
        ⟨⟨true,74290⟩,⟨true,73326⟩⟩, ⟨⟨false,7623⟩,⟨false,7771⟩⟩, ⟨⟨true,837⟩,⟨true,783⟩⟩,
        ⟨⟨false,63⟩,⟨false,113⟩⟩, ⟨⟨true,38⟩,⟨false,11⟩⟩], [
        ⟨⟨false,941303572373⟩,⟨false,942477013153⟩⟩,
        ⟨⟨true,83898464791⟩,⟨true,83706000146⟩⟩, ⟨⟨false,7702139975⟩,⟨false,7729669293⟩⟩,
        ⟨⟨true,734146642⟩,⟨true,730473811⟩⟩, ⟨⟨false,71104982⟩,⟨false,71578137⟩⟩,
        ⟨⟨true,7134716⟩,⟨true,7074857⟩⟩, ⟨⟨false,716886⟩,⟨false,724406⟩⟩,
        ⟨⟨true,74699⟩,⟨true,73730⟩⟩, ⟨⟨false,7666⟩,⟨false,7814⟩⟩, ⟨⟨true,841⟩,⟨true,787⟩⟩,
        ⟨⟨false,64⟩,⟨false,114⟩⟩, ⟨⟨true,38⟩,⟨false,11⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,1618938042737⟩,⟨false,1620412592219⟩⟩, [
        ⟨⟨false,1614657988322⟩,⟨false,1616136698407⟩⟩,
        ⟨⟨true,104848152965⟩,⟨true,104579077848⟩⟩, ⟨⟨false,8520939783⟩,⟨false,8554514563⟩⟩,
        ⟨⟨true,769187367⟩,⟨true,765106808⟩⟩, ⟨⟨false,72553203⟩,⟨false,73052654⟩⟩,
        ⟨⟨true,7188153⟩,⟨true,7126672⟩⟩, ⟨⟨false,717495⟩,⟨false,725137⟩⟩,
        ⟨⟨true,74551⟩,⟨true,73537⟩⟩, ⟨⟨false,7616⟩,⟨false,7812⟩⟩, ⟨⟨true,869⟩,⟨true,767⟩⟩,
        ⟨⟨false,47⟩,⟨false,145⟩⟩, ⟨⟨true,70⟩,⟨false,27⟩⟩], [
        ⟨⟨false,1618938042737⟩,⟨false,1620412592219⟩⟩,
        ⟨⟨true,105232925792⟩,⟨true,104963242983⟩⟩, ⟨⟨false,8557372316⟩,⟨false,8591065412⟩⟩,
        ⟨⟨true,772784306⟩,⟨true,768685804⟩⟩, ⟨⟨false,72913576⟩,⟨false,73415522⟩⟩,
        ⟨⟨true,7225442⟩,⟨true,7163630⟩⟩, ⟨⟨false,721337⟩,⟨false,729025⟩⟩,
        ⟨⟨true,74960⟩,⟨true,73942⟩⟩, ⟨⟨false,7659⟩,⟨false,7855⟩⟩, ⟨⟨true,873⟩,⟨true,771⟩⟩,
        ⟨⟨false,48⟩,⟨false,146⟩⟩, ⟨⟨true,70⟩,⟨false,27⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,2055694024312⟩,⟨false,2057351510219⟩⟩, [
        ⟨⟨false,2051198237623⟩,⟨false,2052860455768⟩⟩,
        ⟨⟨true,93281015832⟩,⟨true,92962424615⟩⟩, ⟨⟨false,8950247220⟩,⟨false,8986574409⟩⟩,
        ⟨⟨true,750953902⟩,⟨true,746692895⟩⟩, ⟨⟨false,73386094⟩,⟨false,73897426⟩⟩,
        ⟨⟨true,7148362⟩,⟨true,7086065⟩⟩, ⟨⟨false,719439⟩,⟨false,727170⟩⟩,
        ⟨⟨true,74472⟩,⟨true,73409⟩⟩, ⟨⟨false,7603⟩,⟨false,7847⟩⟩, ⟨⟨true,885⟩,⟨true,735⟩⟩,
        ⟨⟨false,31⟩,⟨false,177⟩⟩, ⟨⟨true,86⟩,⟨false,59⟩⟩], [
        ⟨⟨false,2055694024312⟩,⟨false,2057351510219⟩⟩,
        ⟨⟨true,93656601196⟩,⟨true,93337443572⟩⟩, ⟨⟨false,8987098320⟩,⟨false,9023546014⟩⟩,
        ⟨⟨true,754530826⟩,⟨true,750251681⟩⟩, ⟨⟨false,73747452⟩,⟨false,74261298⟩⟩,
        ⟨⟨true,7185604⟩,⟨true,7122975⟩⟩, ⟨⟨false,723283⟩,⟨false,731061⟩⟩,
        ⟨⟨true,74881⟩,⟨true,73814⟩⟩, ⟨⟨false,7646⟩,⟨false,7890⟩⟩, ⟨⟨true,889⟩,⟨true,739⟩⟩,
        ⟨⟨false,32⟩,⟨false,178⟩⟩, ⟨⟨true,86⟩,⟨false,59⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,2307714357358⟩,⟨false,2309692385448⟩⟩, [
        ⟨⟨false,2302275630183⟩,⟨false,2304259084561⟩⟩,
        ⟨⟨true,71981864135⟩,⟨true,71612176631⟩⟩, ⟨⟨false,10828258682⟩,⟨false,10870808704⟩⟩,
        ⟨⟨true,579324441⟩,⟨true,574330184⟩⟩, ⟨⟨false,89578714⟩,⟨false,90182039⟩⟩,
        ⟨⟨true,5577726⟩,⟨true,5503944⟩⟩, ⟨⟨false,875395⟩,⟨false,884576⟩⟩,
        ⟨⟨true,58692⟩,⟨true,57422⟩⟩, ⟨⟨false,9209⟩,⟨false,9515⟩⟩, ⟨⟨true,739⟩,⟨true,540⟩⟩,
        ⟨⟨false,27⟩,⟨false,222⟩⟩, ⟨⟨true,102⟩,⟨false,91⟩⟩], [
        ⟨⟨false,2307714357358⟩,⟨false,2309692385448⟩⟩,
        ⟨⟨true,72271263482⟩,⟨true,71900991101⟩⟩, ⟨⟨false,10873246263⟩,⟨false,10915921641⟩⟩,
        ⟨⟨true,582112290⟩,⟨true,577097693⟩⟩, ⟨⟨false,90018418⟩,⟨false,90624657⟩⟩,
        ⟨⟨true,5607030⟩,⟨true,5532864⟩⟩, ⟨⟨false,880053⟩,⟨false,889295⟩⟩,
        ⟨⟨true,59017⟩,⟨true,57742⟩⟩, ⟨⟨false,9260⟩,⟨false,9566⟩⟩, ⟨⟨true,743⟩,⟨true,544⟩⟩,
        ⟨⟨false,29⟩,⟨false,223⟩⟩, ⟨⟨true,102⟩,⟨false,91⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
        (hz : (⟨⟨false,68719476736⟩,⟨false,137438953472⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 0 bands d0 d1 θ :=
    enclose (p := 0) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,68719476736⟩,⟨false,137438953472⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P0Z13B1
