import Discharge.CalEarly.P2Z20D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z20B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P2Z20D

set_option maxHeartbeats 4000000
set_option maxRecDepth 12000
set_option Elab.async false

private def grid : List SN := [
    ⟨true,1099511627776⟩, ⟨true,1082331758592⟩, ⟨true,1065151889408⟩, ⟨true,1047972020224⟩,
    ⟨true,1030792151040⟩, ⟨true,1013612281856⟩, ⟨true,996432412672⟩, ⟨true,979252543488⟩,
    ⟨true,962072674304⟩, ⟨true,944892805120⟩, ⟨true,927712935936⟩, ⟨true,910533066752⟩,
    ⟨true,893353197568⟩, ⟨true,876173328384⟩, ⟨true,858993459200⟩, ⟨true,841813590016⟩,
    ⟨true,824633720832⟩, ⟨true,807453851648⟩, ⟨true,790273982464⟩, ⟨true,773094113280⟩,
    ⟨true,755914244096⟩, ⟨true,738734374912⟩, ⟨true,721554505728⟩, ⟨true,704374636544⟩,
    ⟨true,687194767360⟩, ⟨true,670014898176⟩, ⟨true,652835028992⟩, ⟨true,635655159808⟩,
    ⟨true,618475290624⟩, ⟨true,601295421440⟩, ⟨true,584115552256⟩, ⟨true,566935683072⟩,
    ⟨true,549755813888⟩, ⟨true,532575944704⟩, ⟨true,515396075520⟩, ⟨true,498216206336⟩,
    ⟨true,481036337152⟩, ⟨true,463856467968⟩, ⟨true,446676598784⟩, ⟨true,429496729600⟩,
    ⟨true,412316860416⟩, ⟨true,395136991232⟩, ⟨true,377957122048⟩, ⟨true,360777252864⟩,
    ⟨true,343597383680⟩, ⟨true,326417514496⟩, ⟨true,309237645312⟩, ⟨true,292057776128⟩,
    ⟨true,274877906944⟩, ⟨true,257698037760⟩, ⟨true,240518168576⟩, ⟨true,223338299392⟩,
    ⟨true,206158430208⟩, ⟨true,188978561024⟩, ⟨true,171798691840⟩, ⟨true,154618822656⟩,
    ⟨true,137438953472⟩, ⟨true,120259084288⟩, ⟨true,103079215104⟩, ⟨true,85899345920⟩,
    ⟨true,68719476736⟩, ⟨true,51539607552⟩, ⟨true,34359738368⟩, ⟨true,17179869184⟩,
    ⟨false,0⟩, ⟨false,17179869184⟩, ⟨false,34359738368⟩, ⟨false,51539607552⟩,
    ⟨false,68719476736⟩, ⟨false,85899345920⟩, ⟨false,103079215104⟩, ⟨false,120259084288⟩,
    ⟨false,137438953472⟩, ⟨false,154618822656⟩, ⟨false,171798691840⟩, ⟨false,188978561024⟩,
    ⟨false,206158430208⟩, ⟨false,223338299392⟩, ⟨false,240518168576⟩, ⟨false,257698037760⟩,
    ⟨false,274877906944⟩, ⟨false,292057776128⟩, ⟨false,309237645312⟩, ⟨false,326417514496⟩,
    ⟨false,343597383680⟩, ⟨false,360777252864⟩, ⟨false,377957122048⟩, ⟨false,395136991232⟩,
    ⟨false,412316860416⟩, ⟨false,429496729600⟩, ⟨false,446676598784⟩, ⟨false,463856467968⟩,
    ⟨false,481036337152⟩, ⟨false,498216206336⟩, ⟨false,515396075520⟩, ⟨false,532575944704⟩,
    ⟨false,549755813888⟩, ⟨false,566935683072⟩, ⟨false,584115552256⟩, ⟨false,601295421440⟩,
    ⟨false,618475290624⟩, ⟨false,635655159808⟩, ⟨false,652835028992⟩, ⟨false,670014898176⟩,
    ⟨false,687194767360⟩, ⟨false,704374636544⟩, ⟨false,721554505728⟩, ⟨false,738734374912⟩,
    ⟨false,755914244096⟩, ⟨false,773094113280⟩, ⟨false,790273982464⟩, ⟨false,807453851648⟩,
    ⟨false,824633720832⟩, ⟨false,841813590016⟩, ⟨false,858993459200⟩, ⟨false,876173328384⟩,
    ⟨false,893353197568⟩, ⟨false,910533066752⟩, ⟨false,927712935936⟩, ⟨false,944892805120⟩,
    ⟨false,962072674304⟩, ⟨false,979252543488⟩, ⟨false,996432412672⟩,
    ⟨false,1013612281856⟩, ⟨false,1030792151040⟩, ⟨false,1047972020224⟩,
    ⟨false,1065151889408⟩, ⟨false,1082331758592⟩, ⟨false,1099511627776⟩]

private def midA : Iv := ⟨⟨false,14620266385391⟩,⟨false,14622346029567⟩⟩
private def halfA : Iv := ⟨⟨false,3795063274298⟩,⟨false,3795111331410⟩⟩
private def midB : Iv := ⟨⟨false,22422296108897⟩,⟨false,22424492021057⟩⟩
private def halfB : Iv := ⟨⟨false,4006966449203⟩,⟨false,4007034660083⟩⟩
private def midDiff : Iv := ⟨⟨true,7802145991492⟩,⟨true,7802029723503⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3885741124038⟩,⟨true,3885681587715⟩⟩,
    ⟨⟨false,129390424089⟩,⟨false,129390856621⟩⟩, ⟨⟨false,815333096⟩,⟨false,815431197⟩⟩,
    ⟨⟨true,15751550⟩,⟨true,15750518⟩⟩, ⟨⟨true,771418⟩,⟨true,771349⟩⟩,
    ⟨⟨false,15047⟩,⟨false,15052⟩⟩, ⟨⟨false,810⟩,⟨false,814⟩⟩, ⟨⟨true,10⟩,⟨true,8⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3885679229008⟩,⟨false,3885743515240⟩⟩,
    ⟨⟨false,131929627813⟩,⟨false,131930626705⟩⟩, ⟨⟨false,1168048276⟩,⟨false,1168146168⟩⟩,
    ⟨⟨true,13628044⟩,⟨true,13627902⟩⟩, ⟨⟨true,1036696⟩,⟨true,1036597⟩⟩,
    ⟨⟨false,10988⟩,⟨false,10992⟩⟩, ⟨⟨false,1336⟩,⟨false,1340⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1146213430360⟩,⟨false,1146537511457⟩⟩, [
        ⟨⟨false,1140063216633⟩,⟨false,1140390927121⟩⟩,
        ⟨⟨true,117924674945⟩,⟨true,117820841649⟩⟩,
        ⟨⟨false,12253630673⟩,⟨false,12272253204⟩⟩, ⟨⟨true,1285089829⟩,⟨true,1282265212⟩⟩,
        ⟨⟨false,134978993⟩,⟨false,135374584⟩⟩, ⟨⟨true,14342586⟩,⟨true,14289638⟩⟩,
        ⟨⟨false,1520971⟩,⟨false,1527884⟩⟩, ⟨⟨true,163617⟩,⟨true,162707⟩⟩,
        ⟨⟨false,17478⟩,⟨false,17620⟩⟩, ⟨⟨true,1923⟩,⟨true,1867⟩⟩,
        ⟨⟨false,179⟩,⟨false,228⟩⟩, ⟨⟨true,48⟩,⟨false,2⟩⟩], [
        ⟨⟨false,1146213430360⟩,⟨false,1146537511457⟩⟩,
        ⟨⟨true,118568337680⟩,⟨true,118464441743⟩⟩,
        ⟨⟨false,12321381921⟩,⟨false,12340060490⟩⟩, ⟨⟨true,1292274048⟩,⟨true,1289437965⟩⟩,
        ⟨⟨false,135742483⟩,⟨false,136139917⟩⟩, ⟨⟨true,14424543⟩,⟨true,14371323⟩⟩,
        ⟨⟨false,1529755⟩,⟨false,1536701⟩⟩, ⟨⟨true,164570⟩,⟨true,163658⟩⟩,
        ⟨⟨false,17579⟩,⟨false,17724⟩⟩, ⟨⟨true,1937⟩,⟨true,1877⟩⟩,
        ⟨⟨false,180⟩,⟨false,232⟩⟩, ⟨⟨true,49⟩,⟨false,2⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1938971964256⟩,⟨false,1939469703966⟩⟩, [
        ⟨⟨false,1930589900444⟩,⟨false,1931093364980⟩⟩,
        ⟨⟨true,176939474210⟩,⟨true,176773621537⟩⟩,
        ⟨⟨false,16704286532⟩,⟨false,16731643267⟩⟩, ⟨⟨true,1626034892⟩,⟨true,1622206662⟩⟩,
        ⟨⟨false,161228743⟩,⟨false,161729916⟩⟩, ⟨⟨true,16400757⟩,⟨true,16337190⟩⟩,
        ⟨⟨false,1682161⟩,⟨false,1690137⟩⟩, ⟨⟨true,176532⟩,⟨true,175490⟩⟩,
        ⟨⟨false,18480⟩,⟨false,18678⟩⟩, ⟨⟨true,2031⟩,⟨true,1925⟩⟩,
        ⟨⟨false,165⟩,⟨false,262⟩⟩, ⟨⟨true,80⟩,⟨false,18⟩⟩], [
        ⟨⟨false,1938971964256⟩,⟨false,1939469703966⟩⟩,
        ⟨⟨true,177753621001⟩,⟨true,177587694360⟩⟩,
        ⟨⟨false,16785201745⟩,⟨false,16812629574⟩⟩, ⟨⟨true,1634248325⟩,⟨true,1630406273⟩⟩,
        ⟨⟨false,162073081⟩,⟨false,162576379⟩⟩, ⟨⟨true,16489162⟩,⟨true,16425299⟩⟩,
        ⟨⟨false,1691459⟩,⟨false,1699468⟩⟩, ⟨⟨true,177527⟩,⟨true,176484⟩⟩,
        ⟨⟨false,18585⟩,⟨false,18784⟩⟩, ⟨⟨true,2046⟩,⟨true,1935⟩⟩,
        ⟨⟨false,166⟩,⟨false,266⟩⟩, ⟨⟨true,81⟩,⟨false,18⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2471218559826⟩,⟨false,2471799307722⟩⟩, [
        ⟨⟨false,2462263435694⟩,⟨false,2462850811026⟩⟩,
        ⟨⟨true,201223588059⟩,⟨true,201020700792⟩⟩,
        ⟨⟨false,17847054612⟩,⟨false,17877927552⟩⟩, ⟨⟨true,1681743656⟩,⟨true,1677649635⟩⟩,
        ⟨⟨false,163986324⟩,⟨false,164505944⟩⟩, ⟨⟨true,16542050⟩,⟨true,16477229⟩⟩,
        ⟨⟨false,1689384⟩,⟨false,1697475⟩⟩, ⟨⟨true,176939⟩,⟨true,175848⟩⟩,
        ⟨⟨false,18480⟩,⟨false,18726⟩⟩, ⟨⟨true,2063⟩,⟨true,1909⟩⟩,
        ⟨⟨false,149⟩,⟨false,294⟩⟩, ⟨⟨true,112⟩,⟨false,34⟩⟩], [
        ⟨⟨false,2471218559826⟩,⟨false,2471799307722⟩⟩,
        ⟨⟨true,202065543379⟩,⟨true,201862576057⟩⟩,
        ⟨⟨false,17929352651⟩,⟨false,17960299652⟩⟩, ⟨⟨true,1690027620⟩,⟨true,1685919481⟩⟩,
        ⟨⟨false,164834292⟩,⟨false,165356059⟩⟩, ⟨⟨true,16630647⟩,⟨true,16565531⟩⟩,
        ⟨⟨false,1698689⟩,⟨false,1706816⟩⟩, ⟨⟨true,177934⟩,⟨true,176842⟩⟩,
        ⟨⟨false,18585⟩,⟨false,18832⟩⟩, ⟨⟨true,2078⟩,⟨true,1919⟩⟩,
        ⟨⟨false,150⟩,⟨false,298⟩⟩, ⟨⟨true,113⟩,⟨false,34⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2818100232291⟩,⟨false,2818713395051⟩⟩, [
        ⟨⟨false,2809085692691⟩,⟨false,2809705647852⟩⟩,
        ⟨⟨true,206948993396⟩,⟨true,206723709667⟩⟩,
        ⟨⟨false,17965237351⟩,⟨false,17997043576⟩⟩, ⟨⟨true,1684490326⟩,⟨true,1680363059⟩⟩,
        ⟨⟨false,164052236⟩,⟨false,164573036⟩⟩, ⟨⟨true,16543771⟩,⟨true,16478873⟩⟩,
        ⟨⟨false,1689407⟩,⟨false,1697546⟩⟩, ⟨⟨true,176971⟩,⟨true,175832⟩⟩,
        ⟨⟨false,18464⟩,⟨false,18758⟩⟩, ⟨⟨true,2095⟩,⟨true,1893⟩⟩,
        ⟨⟨false,133⟩,⟨false,326⟩⟩, ⟨⟨true,144⟩,⟨false,50⟩⟩], [
        ⟨⟨false,2818100232291⟩,⟨false,2818713395051⟩⟩,
        ⟨⟨true,207792315418⟩,⟨true,207566948679⟩⟩,
        ⟨⟨false,18047568523⟩,⟨false,18079449051⟩⟩, ⟨⟨true,1692775138⟩,⟨true,1688633740⟩⟩,
        ⟨⟨false,164900224⟩,⟨false,165423174⟩⟩, ⟨⟨true,16632368⟩,⟨true,16567175⟩⟩,
        ⟨⟨false,1698712⟩,⟨false,1706887⟩⟩, ⟨⟨true,177966⟩,⟨true,176826⟩⟩,
        ⟨⟨false,18569⟩,⟨false,18864⟩⟩, ⟨⟨true,2110⟩,⟨true,1903⟩⟩,
        ⟨⟨false,134⟩,⟨false,330⟩⟩, ⟨⟨true,145⟩,⟨false,50⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,3037548426676⟩,⟨false,3038182918616⟩⟩, [
        ⟨⟨false,3028507800362⟩,⟨false,3029149202324⟩⟩,
        ⟨⟨true,204130929519⟩,⟨true,203891751172⟩⟩,
        ⟨⟨false,18017090617⟩,⟨false,18049289595⟩⟩, ⟨⟨true,1683400678⟩,⟨true,1679260771⟩⟩,
        ⟨⟨false,164076826⟩,⟨false,164598072⟩⟩, ⟨⟨true,16543208⟩,⟨true,16478256⟩⟩,
        ⟨⟨false,1689402⟩,⟨false,1697589⟩⟩, ⟨⟨true,176987⟩,⟨true,175800⟩⟩,
        ⟨⟨false,18448⟩,⟨false,18790⟩⟩, ⟨⟨true,2111⟩,⟨true,1861⟩⟩,
        ⟨⟨false,117⟩,⟨false,358⟩⟩, ⟨⟨true,160⟩,⟨false,82⟩⟩], [
        ⟨⟨false,3037548426676⟩,⟨false,3038182918616⟩⟩,
        ⟨⟨true,204973701845⟩,⟨true,204734443776⟩⟩,
        ⟨⟨false,18099434166⟩,⟨false,18131707510⟩⟩, ⟨⟨true,1691685198⟩,⟨true,1687531158⟩⟩,
        ⟨⟨false,164924821⟩,⟨false,165448217⟩⟩, ⟨⟨true,16631805⟩,⟨true,16566558⟩⟩,
        ⟨⟨false,1698707⟩,⟨false,1706930⟩⟩, ⟨⟨true,177982⟩,⟨true,176794⟩⟩,
        ⟨⟨false,18553⟩,⟨false,18896⟩⟩, ⟨⟨true,2126⟩,⟨true,1871⟩⟩,
        ⟨⟨false,118⟩,⟨false,362⟩⟩, ⟨⟨true,161⟩,⟨false,82⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩,
        ⟨⟨true,144⟩,⟨false,96⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,3172308849655⟩,⟨false,3172967398151⟩⟩, [
        ⟨⟨false,3163142073833⟩,⟨false,3163807839308⟩⟩,
        ⟨⟨true,198425543812⟩,⟨true,198177485385⟩⟩,
        ⟨⟨false,18268609317⟩,⟨false,18301482919⟩⟩, ⟨⟨true,1671904355⟩,⟨true,1667717738⟩⟩,
        ⟨⟨false,164619371⟩,⟨false,165143774⟩⟩, ⟨⟨true,16516902⟩,⟨true,16451716⟩⟩,
        ⟨⟨false,1690690⟩,⟨false,1698929⟩⟩, ⟨⟨true,176945⟩,⟨true,175710⟩⟩,
        ⟨⟨false,18432⟩,⟨false,18822⟩⟩, ⟨⟨true,2127⟩,⟨true,1829⟩⟩,
        ⟨⟨false,101⟩,⟨false,390⟩⟩, ⟨⟨true,176⟩,⟨false,114⟩⟩], [
        ⟨⟨false,3172308849655⟩,⟨false,3172967398151⟩⟩,
        ⟨⟨true,199262548935⟩,⟨true,199014418925⟩⟩,
        ⟨⟨false,18351225170⟩,⟨false,18384172982⟩⟩, ⟨⟨true,1680175674⟩,⟨true,1675974889⟩⟩,
        ⟨⟨false,165468021⟩,⟨false,165994576⟩⟩, ⟨⟨true,16605468⟩,⟨true,16539988⟩⟩,
        ⟨⟨false,1699995⟩,⟨false,1708273⟩⟩, ⟨⟨true,177940⟩,⟨true,176704⟩⟩,
        ⟨⟨false,18537⟩,⟨false,18928⟩⟩, ⟨⟨true,2142⟩,⟨true,1839⟩⟩,
        ⟨⟨false,102⟩,⟨false,394⟩⟩, ⟨⟨true,177⟩,⟨false,114⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩,
        ⟨⟨true,160⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,3252640912245⟩,⟨false,3253320442948⟩⟩, [
        ⟨⟨false,3243262408029⟩,⟨false,3243949453067⟩⟩,
        ⟨⟨true,192649815862⟩,⟨true,192395958801⟩⟩,
        ⟨⟨false,18690804139⟩,⟨false,18724429373⟩⟩, ⟨⟨true,1640616647⟩,⟨true,1636353083⟩⟩,
        ⟨⟨false,166968568⟩,⟨false,167500793⟩⟩, ⟨⟨true,16338317⟩,⟨true,16272329⟩⟩,
        ⟨⟨false,1704411⟩,⟨false,1712760⟩⟩, ⟨⟨true,175900⟩,⟨true,174612⟩⟩,
        ⟨⟨false,18492⟩,⟨false,18930⟩⟩, ⟨⟨true,2142⟩,⟨true,1796⟩⟩, ⟨⟨false,85⟩,⟨false,422⟩⟩,
        ⟨⟨true,192⟩,⟨false,146⟩⟩], [
        ⟨⟨false,3252640912245⟩,⟨false,3253320442948⟩⟩,
        ⟨⟨true,193471131166⟩,⟨true,193217211211⟩⟩,
        ⟨⟨false,18774598270⟩,⟨false,18808297712⟩⟩, ⟨⟨true,1648798371⟩,⟨true,1644520574⟩⟩,
        ⟨⟨false,167824106⟩,⟨false,168358504⟩⟩, ⟨⟨true,16426347⟩,⟨true,16360062⟩⟩,
        ⟨⟨false,1713757⟩,⟨false,1722146⟩⟩, ⟨⟨true,176892⟩,⟨true,175602⟩⟩,
        ⟨⟨false,18597⟩,⟨false,19037⟩⟩, ⟨⟨true,2157⟩,⟨true,1806⟩⟩, ⟨⟨false,86⟩,⟨false,426⟩⟩,
        ⟨⟨true,193⟩,⟨false,146⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩, ⟨⟨true,176⟩,⟨false,160⟩⟩,
        ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,3299125782217⟩,⟨false,3299821361189⟩⟩, [
        ⟨⟨false,3289504250566⟩,⟨false,3290207556781⟩⟩,
        ⟨⟨true,187934510504⟩,⟨true,187676826389⟩⟩,
        ⟨⟨false,19175000363⟩,⟨false,19209302131⟩⟩, ⟨⟨true,1590544568⟩,⟨true,1586184548⟩⟩,
        ⟨⟨false,172182771⟩,⟨false,172727637⟩⟩, ⟨⟨true,15791690⟩,⟨true,15724007⟩⟩,
        ⟨⟨false,1762083⟩,⟨false,1770676⟩⟩, ⟨⟨true,169796⟩,⟨true,168435⟩⟩,
        ⟨⟨false,19125⟩,⟨false,19613⟩⟩, ⟨⟨true,2095⟩,⟨true,1701⟩⟩, ⟨⟨false,70⟩,⟨false,455⟩⟩,
        ⟨⟨true,208⟩,⟨false,178⟩⟩], [
        ⟨⟨false,3299125782217⟩,⟨false,3299821361189⟩⟩,
        ⟨⟨true,188730694114⟩,⟨true,188472953083⟩⟩,
        ⟨⟨false,19261411669⟩,⟨false,19295788288⟩⟩, ⟨⟨true,1598451879⟩,⟨true,1594077444⟩⟩,
        ⟨⟨false,173067269⟩,⟨false,173614344⟩⟩, ⟨⟨true,15876647⟩,⟨true,15808660⟩⟩,
        ⟨⟨false,1771759⟩,⟨false,1780389⟩⟩, ⟨⟨true,170751⟩,⟨true,169391⟩⟩,
        ⟨⟨false,19232⟩,⟨false,19724⟩⟩, ⟨⟨true,2110⟩,⟨true,1711⟩⟩, ⟨⟨false,71⟩,⟨false,459⟩⟩,
        ⟨⟨true,209⟩,⟨false,178⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩, ⟨⟨true,192⟩,⟨false,192⟩⟩,
        ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 (grid.drop 112) = accA112 := by
    decide +kernel

private theorem integralA :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R BandAcc.zero (grid.drop 0) = accA112 :=
    joinBand grid 0 stepA0 <|
    joinBand grid 16 stepA16 <|
    joinBand grid 32 stepA32 <|
    joinBand grid 48 stepA48 <|
    joinBand grid 64 stepA64 <|
    joinBand grid 80 stepA80 <|
    joinBand grid 96 stepA96 <|
    stepA112

private def accB0 : BandAcc :=
    ⟨true, ⟨⟨false,3068387231255⟩,⟨false,3069685886478⟩⟩, [
        ⟨⟨false,3051105458854⟩,⟨false,3052411507651⟩⟩,
        ⟨⟨true,323464143123⟩,⟨true,323107282861⟩⟩,
        ⟨⟨false,34424979777⟩,⟨false,34487800042⟩⟩, ⟨⟨true,3698863984⟩,⟨true,3689310909⟩⟩,
        ⟨⟨false,397608620⟩,⟨false,398959865⟩⟩, ⟨⟨true,43264617⟩,⟨true,43081394⟩⟩,
        ⟨⟨false,4691632⟩,⟨false,4715836⟩⟩, ⟨⟨true,516526⟩,⟨true,513357⟩⟩,
        ⟨⟨false,56409⟩,⟨false,56846⟩⟩, ⟨⟨true,6298⟩,⟨true,6210⟩⟩,
        ⟨⟨false,665⟩,⟨false,722⟩⟩, ⟨⟨true,102⟩,⟨true,54⟩⟩], [
        ⟨⟨false,3068387231255⟩,⟨false,3069685886478⟩⟩,
        ⟨⟨true,325316905806⟩,⟨true,324959420575⟩⟩,
        ⟨⟨false,34624596640⟩,⟨false,34687645399⟩⟩, ⟨⟨true,3720536526⟩,⟨true,3710940321⟩⟩,
        ⟨⟨false,399964174⟩,⟨false,401322217⟩⟩, ⟨⟨true,43523364⟩,⟨true,43339155⟩⟩,
        ⟨⟨false,4719962⟩,⟨false,4744303⟩⟩, ⟨⟨true,519669⟩,⟨true,516487⟩⟩,
        ⟨⟨false,56759⟩,⟨false,57192⟩⟩, ⟨⟨true,6336⟩,⟨true,6247⟩⟩,
        ⟨⟨false,672⟩,⟨false,725⟩⟩, ⟨⟨true,102⟩,⟨true,54⟩⟩, ⟨⟨true,13⟩,⟨false,37⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,4683380006822⟩,⟨false,4685247441679⟩⟩, [
        ⟨⟨false,4661278261641⟩,⟨false,4663156781101⟩⟩,
        ⟨⟨true,447292488592⟩,⟨true,446775479006⟩⟩,
        ⟨⟨false,44035086693⟩,⟨false,44120136587⟩⟩, ⟨⟨true,4456499235⟩,⟨true,4444371821⟩⟩,
        ⟨⟨false,457544021⟩,⟨false,459170045⟩⟩, ⟨⟨true,48095297⟩,⟨true,47884004⟩⟩,
        ⟨⟨false,5079774⟩,⟨false,5106797⟩⟩, ⟨⟨true,548432⟩,⟨true,544956⟩⟩,
        ⟨⟨false,58985⟩,⟨false,59484⟩⟩, ⟨⟨true,6538⟩,⟨true,6400⟩⟩,
        ⟨⟨false,661⟩,⟨false,767⟩⟩, ⟨⟨true,134⟩,⟨true,38⟩⟩], [
        ⟨⟨false,4683380006822⟩,⟨false,4685247441679⟩⟩,
        ⟨⟨true,449524091948⟩,⟨true,449006329050⟩⟩,
        ⟨⟨false,44264765892⟩,⟨false,44350089819⟩⟩, ⟨⟨true,4480587396⟩,⟨true,4468410197⟩⟩,
        ⟨⟨false,460094278⟩,⟨false,461727897⟩⟩, ⟨⟨true,48369995⟩,⟨true,48157624⟩⟩,
        ⟨⟨false,5109406⟩,⟨false,5136573⟩⟩, ⟨⟨true,551684⟩,⟨true,548193⟩⟩,
        ⟨⟨false,59344⟩,⟨false,59840⟩⟩, ⟨⟨true,6576⟩,⟨true,6437⟩⟩,
        ⟨⟨false,668⟩,⟨false,770⟩⟩, ⟨⟨true,134⟩,⟨true,38⟩⟩, ⟨⟨true,29⟩,⟨false,69⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,5505716852462⟩,⟨false,5507816080591⟩⟩, [
        ⟨⟨false,5482659050094⟩,⟨false,5484770671158⟩⟩,
        ⟨⟨true,486325943442⟩,⟨true,485738106184⟩⟩,
        ⟨⟨false,45941298966⟩,⟨false,46033063450⟩⟩, ⟨⟨true,4552820163⟩,⟨true,4540176313⟩⟩,
        ⟨⟨false,462470595⟩,⟨false,464133223⟩⟩, ⟨⟨true,48356050⟩,⟨true,48142235⟩⟩,
        ⟨⟨false,5093512⟩,⟨false,5120732⟩⟩, ⟨⟨true,549208⟩,⟨true,545676⟩⟩,
        ⟨⟨false,59005⟩,⟨false,59552⟩⟩, ⟨⟨true,6570⟩,⟨true,6384⟩⟩,
        ⟨⟨false,645⟩,⟨false,799⟩⟩, ⟨⟨true,166⟩,⟨true,22⟩⟩], [
        ⟨⟨false,5505716852462⟩,⟨false,5507816080591⟩⟩,
        ⟨⟨true,488605623909⟩,⟨true,488017006580⟩⟩,
        ⟨⟨false,46173449103⟩,⟨false,46265494066⟩⟩, ⟨⟨true,4577038473⟩,⟨true,4564344215⟩⟩,
        ⟨⟨false,465027748⟩,⟨false,466698025⟩⟩, ⟨⟨true,48631123⟩,⟨true,48416223⟩⟩,
        ⟨⟨false,5123165⟩,⟨false,5150529⟩⟩, ⟨⟨true,552460⟩,⟨true,548915⟩⟩,
        ⟨⟨false,59364⟩,⟨false,59908⟩⟩, ⟨⟨true,6608⟩,⟨true,6421⟩⟩,
        ⟨⟨false,652⟩,⟨false,802⟩⟩, ⟨⟨true,166⟩,⟨true,22⟩⟩, ⟨⟨true,45⟩,⟨false,101⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,5910803173270⟩,⟨false,5912988397161⟩⟩, [
        ⟨⟨false,5887666268437⟩,⟨false,5889864085793⟩⟩,
        ⟨⟨true,493564410789⟩,⟨true,492945322678⟩⟩,
        ⟨⟨false,46098607303⟩,⟨false,46191715991⟩⟩, ⟨⟨true,4556639679⟩,⟨true,4543946123⟩⟩,
        ⟨⟨false,462565772⟩,⟨false,464230203⟩⟩, ⟨⟨true,48358617⟩,⟨true,48144702⟩⟩,
        ⟨⟨false,5093559⟩,⟨false,5120827⟩⟩, ⟨⟨true,549240⟩,⟨true,545660⟩⟩,
        ⟨⟨false,58989⟩,⟨false,59584⟩⟩, ⟨⟨true,6602⟩,⟨true,6368⟩⟩,
        ⟨⟨false,629⟩,⟨false,831⟩⟩, ⟨⟨true,198⟩,⟨true,6⟩⟩], [
        ⟨⟨false,5910803173270⟩,⟨false,5912988397161⟩⟩,
        ⟨⟨true,495845991363⟩,⟨true,495226118238⟩⟩,
        ⟨⟨false,46330805292⟩,⟨false,46424194850⟩⟩, ⟨⟨true,4580859258⟩,⟨true,4568115276⟩⟩,
        ⟨⟨false,465122958⟩,⟨false,466795040⟩⟩, ⟨⟨true,48633693⟩,⟨true,48418691⟩⟩,
        ⟨⟨false,5123212⟩,⟨false,5150624⟩⟩, ⟨⟨true,552492⟩,⟨true,548899⟩⟩,
        ⟨⟨false,59348⟩,⟨false,59940⟩⟩, ⟨⟨true,6640⟩,⟨true,6405⟩⟩,
        ⟨⟨false,636⟩,⟨false,834⟩⟩, ⟨⟨true,198⟩,⟨true,6⟩⟩, ⟨⟨true,61⟩,⟨false,133⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,6103843342091⟩,⟨false,6106070738823⟩⟩, [
        ⟨⟨false,6080685241562⟩,⟨false,6082925347185⟩⟩,
        ⟨⟨true,491240340135⟩,⟨true,490607246087⟩⟩,
        ⟨⟨false,46140706367⟩,⟨false,46234158928⟩⟩, ⟨⟨true,4555761265⟩,⟨true,4543057043⟩⟩,
        ⟨⟨false,462585554⟩,⟨false,464250363⟩⟩, ⟨⟨true,48358169⟩,⟨true,48144201⟩⟩,
        ⟨⟨false,5093551⟩,⟨false,5120867⟩⟩, ⟨⟨true,549257⟩,⟨true,545629⟩⟩,
        ⟨⟨false,58973⟩,⟨false,59616⟩⟩, ⟨⟨true,6619⟩,⟨true,6337⟩⟩,
        ⟨⟨false,613⟩,⟨false,863⟩⟩, ⟨⟨true,215⟩,⟨false,25⟩⟩], [
        ⟨⟨false,6103843342091⟩,⟨false,6106070738823⟩⟩,
        ⟨⟨true,493521477465⟩,⟨true,492887601033⟩⟩,
        ⟨⟨false,46372914340⟩,⟨false,46466647775⟩⟩, ⟨⟨true,4579980609⟩,⟨true,4567225958⟩⟩,
        ⟨⟨false,465142745⟩,⟨false,466815205⟩⟩, ⟨⟨true,48633245⟩,⟨true,48418190⟩⟩,
        ⟨⟨false,5123204⟩,⟨false,5150664⟩⟩, ⟨⟨true,552509⟩,⟨true,548868⟩⟩,
        ⟨⟨false,59332⟩,⟨false,59972⟩⟩, ⟨⟨true,6657⟩,⟨true,6374⟩⟩,
        ⟨⟨false,620⟩,⟨false,866⟩⟩, ⟨⟨true,215⟩,⟨false,25⟩⟩, ⟨⟨true,77⟩,⟨false,165⟩⟩,
        ⟨⟨true,145⟩,⟨false,95⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,6192834176654⟩,⟨false,6195090236335⟩⟩, [
        ⟨⟨false,6169593264065⟩,⟨false,6171862262615⟩⟩,
        ⟨⟨true,487486933512⟩,⟨true,486847381377⟩⟩,
        ⟨⟨false,46305757991⟩,⟨false,46399716806⟩⟩, ⟨⟨true,4548220302⟩,⟨true,4535483820⟩⟩,
        ⟨⟨false,462942021⟩,⟨false,464608979⟩⟩, ⟨⟨true,48340824⟩,⟨true,48126687⟩⟩,
        ⟨⟨false,5094395⟩,⟨false,5121766⟩⟩, ⟨⟨true,549237⟩,⟨true,545559⟩⟩,
        ⟨⟨false,58957⟩,⟨false,59648⟩⟩, ⟨⟨true,6635⟩,⟨true,6305⟩⟩,
        ⟨⟨false,597⟩,⟨false,895⟩⟩, ⟨⟨true,231⟩,⟨false,57⟩⟩], [
        ⟨⟨false,6192834176654⟩,⟨false,6195090236335⟩⟩,
        ⟨⟨true,489764287671⟩,⟨true,489123958055⟩⟩,
        ⟨⟨false,46538144891⟩,⟨false,46632384483⟩⟩, ⟨⟨true,4572430931⟩,⟨true,4559644010⟩⟩,
        ⟨⟨false,465499647⟩,⟨false,467174259⟩⟩, ⟨⟨true,48615878⟩,⟨true,48400655⟩⟩,
        ⟨⟨false,5124048⟩,⟨false,5151564⟩⟩, ⟨⟨true,552487⟩,⟨true,548798⟩⟩,
        ⟨⟨false,59316⟩,⟨false,60004⟩⟩, ⟨⟨true,6673⟩,⟨true,6342⟩⟩,
        ⟨⟨false,604⟩,⟨false,898⟩⟩, ⟨⟨true,231⟩,⟨false,57⟩⟩, ⟨⟨true,93⟩,⟨false,197⟩⟩,
        ⟨⟨true,161⟩,⟨false,127⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,6232522339611⟩,⟨false,6234795370656⟩⟩, [
        ⟨⟨false,6209175155186⟩,⟨false,6211461286896⟩⟩,
        ⟨⟨true,484611257234⟩,⟨true,483968618226⟩⟩,
        ⟨⟨false,46517629648⟩,⟨false,46612007655⟩⟩, ⟨⟨true,4532388660⟩,⟨true,4519608179⟩⟩,
        ⟨⟨false,464141351⟩,⟨false,465812547⟩⟩, ⟨⟨true,48248792⟩,⟨true,48034208⟩⟩,
        ⟨⟨false,5101525⟩,⟨false,5128978⟩⟩, ⟨⟨true,548698⟩,⟨true,544971⟩⟩,
        ⟨⟨false,58977⟩,⟨false,59716⟩⟩, ⟨⟨true,6651⟩,⟨true,6273⟩⟩,
        ⟨⟨false,581⟩,⟨false,927⟩⟩, ⟨⟨true,247⟩,⟨false,89⟩⟩], [
        ⟨⟨false,6232522339611⟩,⟨false,6234795370656⟩⟩,
        ⟨⟨true,486880670656⟩,⟨true,486237258923⟩⟩,
        ⟨⟨false,46750618110⟩,⟨false,46845277011⟩⟩, ⟨⟨true,4556553112⟩,⟨true,4543722154⟩⟩,
        ⟨⟨false,466702562⟩,⟨false,468381421⟩⟩, ⟨⟨true,48523564⟩,⟨true,48307891⟩⟩,
        ⟨⟨false,5131204⟩,⟨false,5158799⟩⟩, ⟨⟨true,551948⟩,⟨true,548207⟩⟩,
        ⟨⟨false,59336⟩,⟨false,60072⟩⟩, ⟨⟨true,6689⟩,⟨true,6310⟩⟩,
        ⟨⟨false,588⟩,⟨false,930⟩⟩, ⟨⟨true,247⟩,⟨false,89⟩⟩, ⟨⟨true,109⟩,⟨false,229⟩⟩,
        ⟨⟨true,177⟩,⟨false,159⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,6249645926401⟩,⟨false,6251928119541⟩⟩, [
        ⟨⟨false,6226206804640⟩,⟨false,6228502179989⟩⟩,
        ⟨⟨true,482851321205⟩,⟨true,482206993024⟩⟩,
        ⟨⟨false,46700775496⟩,⟨false,46795431740⟩⟩, ⟨⟨true,4513193791⟩,⟨true,4500372054⟩⟩,
        ⟨⟨false,466167502⟩,⟨false,467844242⟩⟩, ⟨⟨true,48033417⟩,⟨true,47818105⟩⟩,
        ⟨⟨false,5124556⟩,⟨false,5152142⟩⟩, ⟨⟨true,546238⟩,⟨true,542451⟩⟩,
        ⟨⟨false,59224⟩,⟨false,60011⟩⟩, ⟨⟨true,6647⟩,⟨true,6221⟩⟩,
        ⟨⟨false,565⟩,⟨false,959⟩⟩, ⟨⟨true,263⟩,⟨false,121⟩⟩], [
        ⟨⟨false,6249645926401⟩,⟨false,6251928119541⟩⟩,
        ⟨⟨true,485111098115⟩,⟨true,484466000706⟩⟩,
        ⟨⟨false,46934781113⟩,⟨false,47029718650⟩⟩, ⟨⟨true,4537250104⟩,⟨true,4524377805⟩⟩,
        ⟨⟨false,468740287⟩,⟨false,470424707⟩⟩, ⟨⟨true,48306944⟩,⟨true,48090537⟩⟩,
        ⟨⟨false,5154369⟩,⟨false,5182099⟩⟩, ⟨⟨true,549474⟩,⟨true,545673⟩⟩,
        ⟨⟨false,59583⟩,⟨false,60368⟩⟩, ⟨⟨true,6685⟩,⟨true,6258⟩⟩,
        ⟨⟨false,572⟩,⟨false,962⟩⟩, ⟨⟨true,263⟩,⟨false,121⟩⟩, ⟨⟨true,125⟩,⟨false,261⟩⟩,
        ⟨⟨true,193⟩,⟨false,191⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 (grid.drop 112) = accB112 := by
    decide +kernel

private theorem integralB :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R BandAcc.zero (grid.drop 0) = accB112 :=
    joinBand grid 0 stepB0 <|
    joinBand grid 16 stepB16 <|
    joinBand grid 32 stepB32 <|
    joinBand grid 48 stepB48 <|
    joinBand grid 64 stepB64 <|
    joinBand grid 80 stepB80 <|
    joinBand grid 96 stepB96 <|
    stepB112

theorem enclosed {θ : ℝ}
        (hz : (⟨⟨true,676622540170⟩,⟨true,666050312980⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 2 bands d0 d1 θ :=
    enclose (p := 2) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,676622540170⟩,⟨true,666050312980⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA112) (ab := accB112)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z20B0
