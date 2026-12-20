import Discharge.CalEarly.P2Z54D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z54B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P2Z54D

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

private def midA : Iv := ⟨⟨false,14761519338949⟩,⟨false,14763597456754⟩⟩
private def halfA : Iv := ⟨⟨false,3798292456779⟩,⟨false,3798340151192⟩⟩
private def midB : Iv := ⟨⟨false,22571386218293⟩,⟨false,22573579956853⟩⟩
private def halfB : Iv := ⟨⟨false,4011574422560⟩,⟨false,4011642348911⟩⟩
private def midDiff : Iv := ⟨⟨true,7809982500101⟩,⟨true,7809866879341⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3889800707075⟩,⟨true,3889740572404⟩⟩,
    ⟨⟨false,129418945811⟩,⟨false,129419370018⟩⟩, ⟨⟨false,821997411⟩,⟨false,822095359⟩⟩,
    ⟨⟨true,15682332⟩,⟨true,15681314⟩⟩, ⟨⟨true,775732⟩,⟨true,775663⟩⟩,
    ⟨⟨false,14931⟩,⟨false,14937⟩⟩, ⟨⟨false,817⟩,⟨false,820⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3889740728528⟩,⟨false,3889800583422⟩⟩,
    ⟨⟨false,131996580869⟩,⟨false,131997570662⟩⟩, ⟨⟨false,1174689240⟩,⟨false,1174786989⟩⟩,
    ⟨⟨true,13619399⟩,⟨true,13619271⟩⟩, ⟨⟨true,1042993⟩,⟨true,1042895⟩⟩,
    ⟨⟨false,10935⟩,⟨false,10938⟩⟩, ⟨⟨false,1351⟩,⟨false,1355⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1165543894145⟩,⟨false,1165874815079⟩⟩, [
        ⟨⟨false,1159286301114⟩,⟨false,1159620960568⟩⟩,
        ⟨⟨true,119948712055⟩,⟨true,119842243264⟩⟩,
        ⟨⟨false,12467426545⟩,⟨false,12486535566⟩⟩, ⟨⟨true,1307903746⟩,⟨true,1305004589⟩⟩,
        ⟨⟨false,137410596⟩,⟨false,137816675⟩⟩, ⟨⟨true,14605353⟩,⟨true,14550997⟩⟩,
        ⟨⟨false,1549202⟩,⟨false,1556295⟩⟩, ⟨⟨true,166703⟩,⟨true,165773⟩⟩,
        ⟨⟨false,17811⟩,⟨false,17957⟩⟩, ⟨⟨true,1963⟩,⟨true,1903⟩⟩,
        ⟨⟨false,184⟩,⟨false,235⟩⟩, ⟨⟨true,49⟩,⟨false,2⟩⟩], [
        ⟨⟨false,1165543894145⟩,⟨false,1165874815079⟩⟩,
        ⟨⟨true,120603795984⟩,⟨true,120497264437⟩⟩,
        ⟨⟨false,12536399111⟩,⟨false,12555565475⟩⟩, ⟨⟨true,1315219521⟩,⟨true,1312308609⟩⟩,
        ⟨⟨false,138188267⟩,⟨false,138596231⟩⟩, ⟨⟨true,14688848⟩,⟨true,14634219⟩⟩,
        ⟨⟨false,1558151⟩,⟨false,1565281⟩⟩, ⟨⟨true,167676⟩,⟨true,166740⟩⟩,
        ⟨⟨false,17917⟩,⟨false,18062⟩⟩, ⟨⟨true,1973⟩,⟨true,1915⟩⟩,
        ⟨⟨false,185⟩,⟨false,235⟩⟩, ⟨⟨true,49⟩,⟨false,1⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1967921448685⟩,⟨false,1968429150388⟩⟩, [
        ⟨⟨false,1959403206743⟩,⟨false,1959916792856⟩⟩,
        ⟨⟨true,179702618383⟩,⟨true,179532789837⟩⟩,
        ⟨⟨false,16975444376⟩,⟨false,17003478711⟩⟩, ⟨⟨true,1653375623⟩,⟨true,1649450859⟩⟩,
        ⟨⟨false,164017438⟩,⟨false,164531411⟩⟩, ⟨⟨true,16692305⟩,⟨true,16627102⟩⟩,
        ⟨⟨false,1712693⟩,⟨false,1720874⟩⟩, ⟨⟨true,179804⟩,⟨true,178744⟩⟩,
        ⟨⟨false,18826⟩,⟨false,19028⟩⟩, ⟨⟨true,2072⟩,⟨true,1963⟩⟩,
        ⟨⟨false,170⟩,⟨false,269⟩⟩, ⟨⟨true,81⟩,⟨false,18⟩⟩], [
        ⟨⟨false,1967921448685⟩,⟨false,1968429150388⟩⟩,
        ⟨⟨true,180530447730⟩,⟨true,180360545369⟩⟩,
        ⟨⟨false,17057760183⟩,⟨false,17085867191⟩⟩, ⟨⟨true,1661734989⟩,⟨true,1657796075⟩⟩,
        ⟨⟨false,164877113⟩,⟨false,165393259⟩⟩, ⟨⟨true,16782348⟩,⟨true,16716834⟩⟩,
        ⟨⟨false,1722163⟩,⟨false,1730382⟩⟩, ⟨⟨true,180821⟩,⟨true,179753⟩⟩,
        ⟨⟨false,18939⟩,⟨false,19138⟩⟩, ⟨⟨true,2082⟩,⟨true,1975⟩⟩,
        ⟨⟨false,171⟩,⟨false,269⟩⟩, ⟨⟨true,81⟩,⟨false,17⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2504092699625⟩,⟨false,2504684747049⟩⟩, [
        ⟨⟨false,2494996544878⟩,⟨false,2495595396898⟩⟩,
        ⟨⟨true,204179542036⟩,⟨true,203972029708⟩⟩,
        ⟨⟨false,18127862984⟩,⟨false,18159474227⟩⟩, ⟨⟨true,1709584008⟩,⟨true,1705388920⟩⟩,
        ⟨⟨false,166800890⟩,⟨false,167333614⟩⟩, ⟨⟨true,16834991⟩,⟨true,16768515⟩⟩,
        ⟨⟨false,1719987⟩,⟨false,1728284⟩⟩, ⟨⟨true,180216⟩,⟨true,179104⟩⟩,
        ⟨⟨false,18826⟩,⟨false,19076⟩⟩, ⟨⟨true,2104⟩,⟨true,1947⟩⟩,
        ⟨⟨false,154⟩,⟨false,301⟩⟩, ⟨⟨true,113⟩,⟨false,34⟩⟩], [
        ⟨⟨false,2504092699625⟩,⟨false,2504684747049⟩⟩,
        ⟨⟨true,205035428728⟩,⟨true,204827836568⟩⟩,
        ⟨⟨false,18211574622⟩,⟨false,18243261535⟩⟩, ⟨⟨true,1718014600⟩,⟨true,1713805057⟩⟩,
        ⟨⟨false,167664232⟩,⟨false,168199152⟩⟩, ⟨⟨true,16925227⟩,⟨true,16858441⟩⟩,
        ⟨⟨false,1729469⟩,⟨false,1737802⟩⟩, ⟨⟨true,181233⟩,⟨true,180114⟩⟩,
        ⟨⟨false,18939⟩,⟨false,19186⟩⟩, ⟨⟨true,2114⟩,⟨true,1959⟩⟩,
        ⟨⟨false,155⟩,⟨false,301⟩⟩, ⟨⟨true,113⟩,⟨false,33⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2851871297739⟩,⟨false,2852496345680⟩⟩, [
        ⟨⟨false,2842715451976⟩,⟨false,2843347472776⟩⟩,
        ⟨⟨true,209927049104⟩,⟨true,209696851004⟩⟩,
        ⟨⟨false,18246587926⟩,⟨false,18279143464⟩⟩, ⟨⟨true,1712345156⟩,⟨true,1708116436⟩⟩,
        ⟨⟨false,166867179⟩,⟨false,167401096⟩⟩, ⟨⟨true,16836722⟩,⟨true,16770169⟩⟩,
        ⟨⟨false,1720010⟩,⟨false,1728355⟩⟩, ⟨⟨true,180248⟩,⟨true,179088⟩⟩,
        ⟨⟨false,18810⟩,⟨false,19108⟩⟩, ⟨⟨true,2136⟩,⟨true,1931⟩⟩,
        ⟨⟨false,138⟩,⟨false,333⟩⟩, ⟨⟨true,145⟩,⟨false,50⟩⟩], [
        ⟨⟨false,2851871297739⟩,⟨false,2852496345680⟩⟩,
        ⟨⟨true,210784309646⟩,⟨true,210554028750⟩⟩,
        ⟨⟨false,18330332887⟩,⟨false,18362964343⟩⟩, ⟨⟨true,1720776600⟩,⟨true,1716533412⟩⟩,
        ⟨⟨false,167730542⟩,⟨false,168266658⟩⟩, ⟨⟨true,16926959⟩,⟨true,16860096⟩⟩,
        ⟨⟨false,1729492⟩,⟨false,1737873⟩⟩, ⟨⟨true,181265⟩,⟨true,180098⟩⟩,
        ⟨⟨false,18923⟩,⟨false,19218⟩⟩, ⟨⟨true,2146⟩,⟨true,1943⟩⟩,
        ⟨⟨false,139⟩,⟨false,333⟩⟩, ⟨⟨true,145⟩,⟨false,49⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,3070830128242⟩,⟨false,3071476785423⟩⟩, [
        ⟨⟨false,3061648291897⟩,⟨false,3062302040873⟩⟩,
        ⟨⟨true,207118501763⟩,⟨true,206874303474⟩⟩,
        ⟨⟨false,18298246840⟩,⟨false,18331196710⟩⟩, ⟨⟨true,1711259837⟩,⟨true,1707018438⟩⟩,
        ⟨⟨false,166891668⟩,⟨false,167426028⟩⟩, ⟨⟨true,16836161⟩,⟨true,16769553⟩⟩,
        ⟨⟨false,1720005⟩,⟨false,1728398⟩⟩, ⟨⟨true,180264⟩,⟨true,179056⟩⟩,
        ⟨⟨false,18794⟩,⟨false,19140⟩⟩, ⟨⟨true,2152⟩,⟨true,1899⟩⟩,
        ⟨⟨false,122⟩,⟨false,365⟩⟩, ⟨⟨true,161⟩,⟨false,82⟩⟩], [
        ⟨⟨false,3070830128242⟩,⟨false,3071476785423⟩⟩,
        ⟨⟨true,207975214760⟩,⟨true,207730936967⟩⟩,
        ⟨⟨false,18382004129⟩,⟨false,18415029973⟩⟩, ⟨⟨true,1719690987⟩,⟨true,1715435120⟩⟩,
        ⟨⟨false,167755039⟩,⟨false,168291598⟩⟩, ⟨⟨true,16926398⟩,⟨true,16859480⟩⟩,
        ⟨⟨false,1729487⟩,⟨false,1737916⟩⟩, ⟨⟨true,181281⟩,⟨true,180066⟩⟩,
        ⟨⟨false,18907⟩,⟨false,19250⟩⟩, ⟨⟨true,2162⟩,⟨true,1911⟩⟩,
        ⟨⟨false,123⟩,⟨false,365⟩⟩, ⟨⟨true,161⟩,⟨false,81⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩,
        ⟨⟨true,144⟩,⟨false,96⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,3204637437172⟩,⟨false,3205308198285⟩⟩, [
        ⟨⟨false,3195330378411⟩,⟨false,3196008539486⟩⟩,
        ⟨⟨true,201454403882⟩,⟨true,201201311142⟩⟩,
        ⟨⟨false,18547910293⟩,⟨false,18581536543⟩⟩, ⟨⟨true,1699849493⟩,⟨true,1695561363⟩⟩,
        ⟨⟨false,167430121⟩,⟨false,167967631⟩⟩, ⟨⟨true,16810056⟩,⟨true,16743215⟩⟩,
        ⟨⟨false,1721281⟩,⟨false,1729731⟩⟩, ⟨⟨true,180222⟩,⟨true,178966⟩⟩,
        ⟨⟨false,18778⟩,⟨false,19172⟩⟩, ⟨⟨true,2168⟩,⟨true,1867⟩⟩,
        ⟨⟨false,106⟩,⟨false,397⟩⟩, ⟨⟨true,177⟩,⟨false,114⟩⟩], [
        ⟨⟨false,3204637437172⟩,⟨false,3205308198285⟩⟩,
        ⟨⟨true,202305392693⟩,⟨true,202052228575⟩⟩,
        ⟨⟨false,18631937836⟩,⟨false,18665639908⟩⟩, ⟨⟨true,1708267541⟩,⟨true,1703964907⟩⟩,
        ⟨⟨false,168294142⟩,⟨false,168833857⟩⟩, ⟨⟨true,16900259⟩,⟨true,16833110⟩⟩,
        ⟨⟨false,1730764⟩,⟨false,1739251⟩⟩, ⟨⟨true,181239⟩,⟨true,179976⟩⟩,
        ⟨⟨false,18891⟩,⟨false,19282⟩⟩, ⟨⟨true,2178⟩,⟨true,1879⟩⟩,
        ⟨⟨false,107⟩,⟨false,397⟩⟩, ⟨⟨true,177⟩,⟨false,113⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩,
        ⟨⟨true,160⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,3284010197997⟩,⟨false,3284701829833⟩⟩, [
        ⟨⟨false,3274493921921⟩,⟨false,3275193250836⟩⟩,
        ⟨⟨true,195747467232⟩,⟨true,195488603400⟩⟩,
        ⟨⟨false,18965091267⟩,⟨false,18999466865⟩⟩, ⟨⟨true,1668932006⟩,⟨true,1664567133⟩⟩,
        ⟨⟨false,169751649⟩,⟨false,170296949⟩⟩, ⟨⟨true,16633564⟩,⟨true,16565922⟩⟩,
        ⟨⟨false,1734841⟩,⟨false,1743403⟩⟩, ⟨⟨true,179190⟩,⟨true,177880⟩⟩,
        ⟨⟨false,18837⟩,⟨false,19280⟩⟩, ⟨⟨true,2183⟩,⟨true,1834⟩⟩, ⟨⟨false,90⟩,⟨false,429⟩⟩,
        ⟨⟨true,193⟩,⟨false,146⟩⟩], [
        ⟨⟨false,3284010197997⟩,⟨false,3284701829833⟩⟩,
        ⟨⟨true,196582951657⟩,⟨true,196324025117⟩⟩,
        ⟨⟨false,19050283218⟩,⟨false,19084734645⟩⟩, ⟨⟨true,1677261508⟩,⟨true,1672882066⟩⟩,
        ⟨⟨false,170622482⟩,⟨false,171169999⟩⟩, ⟨⟨true,16723239⟩,⟨true,16655286⟩⟩,
        ⟨⟨false,1744364⟩,⟨false,1752963⟩⟩, ⟨⟨true,180202⟩,⟨true,178887⟩⟩,
        ⟨⟨false,18950⟩,⟨false,19390⟩⟩, ⟨⟨true,2193⟩,⟨true,1846⟩⟩, ⟨⟨false,91⟩,⟨false,429⟩⟩,
        ⟨⟨true,193⟩,⟨false,145⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩, ⟨⟨true,176⟩,⟨false,160⟩⟩,
        ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,3329712425282⟩,⟨false,3330419920933⟩⟩, [
        ⟨⟨false,3319957149399⟩,⟨false,3320672554006⟩⟩,
        ⟨⟨true,191110959192⟩,⟨true,190848310034⟩⟩,
        ⟨⟨false,19441257655⟩,⟨false,19476303648⟩⟩, ⟨⟨true,1619683823⟩,⟨true,1615223252⟩⟩,
        ⟨⟨false,174880755⟩,⟨false,175438600⟩⟩, ⟨⟨true,16095782⟩,⟨true,16026460⟩⟩,
        ⟨⟨false,1791587⟩,⟨false,1800391⟩⟩, ⟨⟨true,173185⟩,⟨true,171800⟩⟩,
        ⟨⟨false,19455⟩,⟨false,19951⟩⟩, ⟨⟨true,2136⟩,⟨true,1739⟩⟩, ⟨⟨false,75⟩,⟨false,462⟩⟩,
        ⟨⟨true,209⟩,⟨false,178⟩⟩], [
        ⟨⟨false,3329712425282⟩,⟨false,3330419920933⟩⟩,
        ⟨⟨true,191921725056⟩,⟨true,191659019392⟩⟩,
        ⟨⟨false,19529024093⟩,⟨false,19564146559⟩⟩, ⟨⟨true,1627743345⟩,⟨true,1623268030⟩⟩,
        ⟨⟨false,175780086⟩,⟨false,176340181⟩⟩, ⟨⟨true,16182433⟩,⟨true,16112793⟩⟩,
        ⟨⟨false,1801434⟩,⟨false,1810275⟩⟩, ⟨⟨true,174161⟩,⟨true,172773⟩⟩,
        ⟨⟨false,19573⟩,⟨false,20066⟩⟩, ⟨⟨true,2146⟩,⟨true,1751⟩⟩, ⟨⟨false,76⟩,⟨false,462⟩⟩,
        ⟨⟨true,209⟩,⟨false,177⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩, ⟨⟨true,192⟩,⟨false,192⟩⟩,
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
    ⟨true, ⟨⟨false,3130752833819⟩,⟨false,3132085715097⟩⟩, [
        ⟨⟨false,3113099419189⟩,⟨false,3114438434822⟩⟩,
        ⟨⟨true,330229551076⟩,⟨true,329876889584⟩⟩,
        ⟨⟨false,35167850177⟩,⟨false,35229478203⟩⟩, ⟨⟨true,3780572404⟩,⟨true,3771218801⟩⟩,
        ⟨⟨false,406680917⟩,⟨false,408003826⟩⟩, ⟨⟨true,44270148⟩,⟨true,44090635⟩⟩,
        ⟨⟨false,4804363⟩,⟨false,4828109⟩⟩, ⟨⟨true,529111⟩,⟨true,526000⟩⟩,
        ⟨⟨false,57833⟩,⟨false,58263⟩⟩, ⟨⟨true,6458⟩,⟨true,6370⟩⟩,
        ⟨⟨false,683⟩,⟨false,739⟩⟩, ⟨⟨true,104⟩,⟨true,54⟩⟩], [
        ⟨⟨false,3130752833819⟩,⟨false,3132085715097⟩⟩,
        ⟨⟨true,332123391607⟩,⟨true,331770010124⟩⟩,
        ⟨⟨false,35372007020⟩,⟨false,35433869930⟩⟩, ⟨⟨true,3802750389⟩,⟨true,3793353322⟩⟩,
        ⟨⟨false,409092902⟩,⟨false,410422616⟩⟩, ⟨⟨true,44535223⟩,⟨true,44354723⟩⟩,
        ⟨⟨false,4833410⟩,⟨false,4857287⟩⟩, ⟨⟨true,532337⟩,⟨true,529212⟩⟩,
        ⟨⟨false,58187⟩,⟨false,58620⟩⟩, ⟨⟨true,6498⟩,⟨true,6410⟩⟩,
        ⟨⟨false,686⟩,⟨false,743⟩⟩, ⟨⟨true,105⟩,⟨true,54⟩⟩, ⟨⟨true,13⟩,⟨false,37⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,4769444620569⟩,⟨false,4771358916388⟩⟩, [
        ⟨⟨false,4746894027975⟩,⟨false,4748817672027⟩⟩,
        ⟨⟨true,455958909093⟩,⟨true,455449830411⟩⟩,
        ⟨⟨false,44932891322⟩,⟨false,45016131612⟩⟩, ⟨⟨true,4550843113⟩,⟨true,4538986636⟩⟩,
        ⟨⟨false,467666532⟩,⟨false,469256945⟩⟩, ⟨⟨true,49187554⟩,⟨true,48980662⟩⟩,
        ⟨⟨false,5199827⟩,⟨false,5226333⟩⟩, ⟨⟨true,561627⟩,⟨true,558220⟩⟩,
        ⟨⟨false,60459⟩,⟨false,60955⟩⟩, ⟨⟨true,6703⟩,⟨true,6563⟩⟩,
        ⟨⟨false,679⟩,⟨false,784⟩⟩, ⟨⟨true,136⟩,⟨true,38⟩⟩], [
        ⟨⟨false,4769444620569⟩,⟨false,4771358916388⟩⟩,
        ⟨⟨true,458237949033⟩,⟨true,457727997585⟩⟩,
        ⟨⟨false,45167634195⟩,⟨false,45251155928⟩⟩, ⟨⟨true,4575480339⟩,⟨true,4563573731⟩⟩,
        ⟨⟨false,470276876⟩,⟨false,471874888⟩⟩, ⟨⟨true,49468884⟩,⟨true,49260919⟩⟩,
        ⟨⟨false,5230203⟩,⟨false,5256844⟩⟩, ⟨⟨true,564963⟩,⟨true,561542⟩⟩,
        ⟨⟨false,60821⟩,⟨false,61321⟩⟩, ⟨⟨true,6744⟩,⟨true,6605⟩⟩,
        ⟨⟨false,682⟩,⟨false,788⟩⟩, ⟨⟨true,137⟩,⟨true,38⟩⟩, ⟨⟨true,29⟩,⟨false,69⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,5599164509917⟩,⟨false,5601314950454⟩⟩, [
        ⟨⟨false,5575647704905⟩,⟨false,5577808649069⟩⟩,
        ⟨⟨true,495375721758⟩,⟨true,494798312215⟩⟩,
        ⟨⟨false,46859669976⟩,⟨false,46949388503⟩⟩, ⟨⟨true,4648261744⟩,⟨true,4635905651⟩⟩,
        ⟨⟨false,472654383⟩,⟨false,474280320⟩⟩, ⟨⟨true,49451653⟩,⟨true,49242305⟩⟩,
        ⟨⟨false,5213756⟩,⟨false,5240456⟩⟩, ⟨⟨true,562413⟩,⟨true,558951⟩⟩,
        ⟨⟨false,60479⟩,⟨false,61023⟩⟩, ⟨⟨true,6735⟩,⟨true,6547⟩⟩,
        ⟨⟨false,663⟩,⟨false,816⟩⟩, ⟨⟨true,168⟩,⟨true,22⟩⟩], [
        ⟨⟨false,5599164509917⟩,⟨false,5601314950454⟩⟩,
        ⟨⟨true,497703394613⟩,⟨true,497125080911⟩⟩,
        ⟨⟨false,47096914118⟩,⟨false,47186920656⟩⟩, ⟨⟨true,4673030807⟩,⟨true,4660623967⟩⟩,
        ⟨⟨false,475271719⟩,⟨false,476905308⟩⟩, ⟨⟨true,49733360⟩,⟨true,49522940⟩⟩,
        ⟨⟨false,5244156⟩,⟨false,5270988⟩⟩, ⟨⟨true,565749⟩,⟨true,562276⟩⟩,
        ⟨⟨false,60841⟩,⟨false,61389⟩⟩, ⟨⟨true,6776⟩,⟨true,6589⟩⟩,
        ⟨⟨false,666⟩,⟨false,820⟩⟩, ⟨⟨true,169⟩,⟨true,22⟩⟩, ⟨⟨true,45⟩,⟨false,101⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,6005562326655⟩,⟨false,6007800203252⟩⟩, [
        ⟨⟨false,5981965964508⟩,⟨false,5984214516052⟩⟩,
        ⟨⟨true,502648358706⟩,⟨true,502041161733⟩⟩,
        ⟨⟨false,47017941571⟩,⟨false,47108954523⟩⟩, ⟨⟨true,4652106560⟩,⟨true,4639702315⟩⟩,
        ⟨⟨false,472750325⟩,⟨false,474378018⟩⟩, ⟨⟨true,49454242⟩,⟨true,49244796⟩⟩,
        ⟨⟨false,5213803⟩,⟨false,5240551⟩⟩, ⟨⟨true,562445⟩,⟨true,558935⟩⟩,
        ⟨⟨false,60463⟩,⟨false,61055⟩⟩, ⟨⟨true,6767⟩,⟨true,6531⟩⟩,
        ⟨⟨false,647⟩,⟨false,848⟩⟩, ⟨⟨true,200⟩,⟨true,6⟩⟩], [
        ⟨⟨false,6005562326655⟩,⟨false,6007800203252⟩⟩,
        ⟨⟨true,504977944897⟩,⟨true,504369838445⟩⟩,
        ⟨⟨false,47255233937⟩,⟨false,47346535291⟩⟩, ⟨⟨true,4676876902⟩,⟨true,4664421891⟩⟩,
        ⟨⟨false,475367695⟩,⟨false,477003041⟩⟩, ⟨⟨true,49735950⟩,⟨true,49525432⟩⟩,
        ⟨⟨false,5244203⟩,⟨false,5271083⟩⟩, ⟨⟨true,565781⟩,⟨true,562260⟩⟩,
        ⟨⟨false,60825⟩,⟨false,61421⟩⟩, ⟨⟨true,6808⟩,⟨true,6573⟩⟩,
        ⟨⟨false,650⟩,⟨false,852⟩⟩, ⟨⟨true,201⟩,⟨true,6⟩⟩, ⟨⟨true,61⟩,⟨false,133⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,6198110986910⟩,⟨false,6200391495637⟩⟩, [
        ⟨⟨false,6174493514789⟩,⟨false,6176784804250⟩⟩,
        ⟨⟨true,500332426196⟩,⟨true,499712016505⟩⟩,
        ⟨⟨false,47059888801⟩,⟨false,47151225725⟩⟩, ⟨⟨true,4651231238⟩,⟨true,4638816881⟩⟩,
        ⟨⟨false,472770044⟩,⟨false,474398093⟩⟩, ⟨⟨true,49453796⟩,⟨true,49244296⟩⟩,
        ⟨⟨false,5213795⟩,⟨false,5240591⟩⟩, ⟨⟨true,562462⟩,⟨true,558904⟩⟩,
        ⟨⟨false,60447⟩,⟨false,61087⟩⟩, ⟨⟨true,6784⟩,⟨true,6500⟩⟩,
        ⟨⟨false,631⟩,⟨false,880⟩⟩, ⟨⟨true,217⟩,⟨false,25⟩⟩], [
        ⟨⟨false,6198110986910⟩,⟨false,6200391495637⟩⟩,
        ⟨⟨true,502661570875⟩,⟨true,502040254243⟩⟩,
        ⟨⟨false,47297191111⟩,⟨false,47388816444⟩⟩, ⟨⟨true,4676001344⟩,⟨true,4663536223⟩⟩,
        ⟨⟨false,475387417⟩,⟨false,477023124⟩⟩, ⟨⟨true,49735503⟩,⟨true,49524932⟩⟩,
        ⟨⟨false,5244195⟩,⟨false,5271123⟩⟩, ⟨⟨true,565798⟩,⟨true,562229⟩⟩,
        ⟨⟨false,60809⟩,⟨false,61453⟩⟩, ⟨⟨true,6825⟩,⟨true,6542⟩⟩,
        ⟨⟨false,634⟩,⟨false,884⟩⟩, ⟨⟨true,218⟩,⟨false,25⟩⟩, ⟨⟨true,77⟩,⟨false,165⟩⟩,
        ⟨⟨true,145⟩,⟨false,95⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,6286356791113⟩,⟨false,6288666001470⟩⟩, [
        ⟨⟨false,6262657194862⟩,⟨false,6264977399218⟩⟩,
        ⟨⟨true,496610013587⟩,⟨true,495983555206⟩⟩,
        ⟨⟨false,47223598882⟩,⟨false,47315408266⟩⟩, ⟨⟨true,4643750338⟩,⟨true,4631305968⟩⟩,
        ⟨⟨false,473123743⟩,⟨false,474753803⟩⟩, ⟨⟨true,49436583⟩,⟨true,49226924⟩⟩,
        ⟨⟨false,5214632⟩,⟨false,5241482⟩⟩, ⟨⟨true,562442⟩,⟨true,558835⟩⟩,
        ⟨⟨false,60431⟩,⟨false,61119⟩⟩, ⟨⟨true,6800⟩,⟨true,6468⟩⟩,
        ⟨⟨false,615⟩,⟨false,912⟩⟩, ⟨⟨true,233⟩,⟨false,57⟩⟩], [
        ⟨⟨false,6286356791113⟩,⟨false,6288666001470⟩⟩,
        ⟨⟨true,498935405898⟩,⟨true,498308045094⟩⟩,
        ⟨⟨false,47461078700⟩,⟨false,47553176400⟩⟩, ⟨⟨true,4668511802⟩,⟨true,4656016652⟩⟩,
        ⟨⟨false,475741547⟩,⟨false,477379268⟩⟩, ⟨⟨true,49718266⟩,⟨true,49507537⟩⟩,
        ⟨⟨false,5245034⟩,⟨false,5272015⟩⟩, ⟨⟨true,565778⟩,⟨true,562159⟩⟩,
        ⟨⟨false,60793⟩,⟨false,61485⟩⟩, ⟨⟨true,6841⟩,⟨true,6510⟩⟩,
        ⟨⟨false,618⟩,⟨false,916⟩⟩, ⟨⟨true,234⟩,⟨false,57⟩⟩, ⟨⟨true,93⟩,⟨false,197⟩⟩,
        ⟨⟨true,161⟩,⟨false,127⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,6325479843566⟩,⟨false,6327805915595⟩⟩, [
        ⟨⟨false,6301675434581⟩,⟨false,6304012648716⟩⟩,
        ⟨⟨true,493774399424⟩,⟨true,493145055769⟩⟩,
        ⟨⟨false,47432584286⟩,⟨false,47524784192⟩⟩, ⟨⟨true,4628129410⟩,⟨true,4615644141⟩⟩,
        ⟨⟨false,474307492⟩,⟨false,475941488⟩⟩, ⟨⟨true,49345716⟩,⟨true,49135639⟩⟩,
        ⟨⟨false,5221675⟩,⟨false,5248607⟩⟩, ⟨⟨true,561909⟩,⟨true,558251⟩⟩,
        ⟨⟨false,60450⟩,⟨false,61187⟩⟩, ⟨⟨true,6816⟩,⟨true,6436⟩⟩,
        ⟨⟨false,599⟩,⟨false,944⟩⟩, ⟨⟨true,249⟩,⟨false,89⟩⟩], [
        ⟨⟨false,6325479843566⟩,⟨false,6327805915595⟩⟩,
        ⟨⟨true,496091957527⟩,⟨true,495461715705⟩⟩,
        ⟨⟨false,47670657785⟩,⟨false,47763146130⟩⟩, ⟨⟨true,4652845283⟩,⟨true,4640309201⟩⟩,
        ⟨⟨false,476928842⟩,⟨false,478570504⟩⟩, ⟨⟨true,49627119⟩,⟨true,49415972⟩⟩,
        ⟨⟨false,5252099⟩,⟨false,5279160⟩⟩, ⟨⟨true,565242⟩,⟨true,561573⟩⟩,
        ⟨⟨false,60813⟩,⟨false,61553⟩⟩, ⟨⟨true,6857⟩,⟨true,6478⟩⟩,
        ⟨⟨false,602⟩,⟨false,948⟩⟩, ⟨⟨true,250⟩,⟨false,89⟩⟩, ⟨⟨true,109⟩,⟨false,229⟩⟩,
        ⟨⟨true,177⟩,⟨false,159⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,6342258469713⟩,⟨false,6344593579479⟩⟩, [
        ⟨⟨false,6318363909399⟩,⟨false,6320710234136⟩⟩,
        ⟨⟨true,492049223371⟩,⟨true,491418288157⟩⟩,
        ⟨⟨false,47612186048⟩,⟨false,47704644614⟩⟩, ⟨⟨true,4609298326⟩,⟨true,4596774775⟩⟩,
        ⟨⟨false,476296055⟩,⟨false,477935191⟩⟩, ⟨⟨true,49134252⟩,⟨true,48923495⟩⟩,
        ⟨⟨false,5244296⟩,⟨false,5271357⟩⟩, ⟨⟨true,559494⟩,⟨true,555776⟩⟩,
        ⟨⟨false,60692⟩,⟨false,61480⟩⟩, ⟨⟨true,6812⟩,⟨true,6384⟩⟩,
        ⟨⟨false,583⟩,⟨false,976⟩⟩, ⟨⟨true,265⟩,⟨false,121⟩⟩], [
        ⟨⟨false,6342258469713⟩,⟨false,6344593579479⟩⟩,
        ⟨⟨true,494357328308⟩,⟨true,493725497991⟩⟩,
        ⟨⟨false,47851257765⟩,⟨false,47944005150⟩⟩, ⟨⟨true,4633908037⟩,⟨true,4621333581⟩⟩,
        ⟨⟨false,478928772⟩,⟨false,480575590⟩⟩, ⟨⟨true,49414425⟩,⟨true,49202603⟩⟩,
        ⟨⟨false,5274857⟩,⟨false,5302042⟩⟩, ⟨⟨true,562812⟩,⟨true,559083⟩⟩,
        ⟨⟨false,61058⟩,⟨false,61848⟩⟩, ⟨⟨true,6853⟩,⟨true,6426⟩⟩,
        ⟨⟨false,586⟩,⟨false,980⟩⟩, ⟨⟨true,266⟩,⟨false,121⟩⟩, ⟨⟨true,125⟩,⟨false,261⟩⟩,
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
        (hz : (⟨⟨false,42288908761⟩,⟨false,52861135951⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 2 bands d0 d1 θ :=
    enclose (p := 2) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,42288908761⟩,⟨false,52861135951⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA112) (ab := accB112)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z54B0
