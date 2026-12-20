import Discharge.CalEarly.P2Z21D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z21B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P2Z21D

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

private def midA : Iv := ⟨⟨false,14626495614912⟩,⟨false,14628575181464⟩⟩
private def halfA : Iv := ⟨⟨false,3795205139128⟩,⟨false,3795253177790⟩⟩
private def midB : Iv := ⟨⟨false,22428870025174⟩,⟨false,22431065826773⟩⟩
private def halfB : Iv := ⟨⟨false,4007169271129⟩,⟨false,4007237467524⟩⟩
private def midDiff : Iv := ⟨⟨true,7802490645312⟩,⟨true,7802374410260⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3885919696713⟩,⟨true,3885860177287⟩⟩,
    ⟨⟨false,129391668744⟩,⟨false,129392100855⟩⟩, ⟨⟨false,815627363⟩,⟨false,815725455⟩⟩,
    ⟨⟨true,15748475⟩,⟨true,15747444⟩⟩, ⟨⟨true,771608⟩,⟨true,771540⟩⟩,
    ⟨⟨false,15042⟩,⟨false,15047⟩⟩, ⟨⟨false,811⟩,⟨false,814⟩⟩, ⟨⟨true,10⟩,⟨true,8⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3885857899156⟩,⟨false,3885922007335⟩⟩,
    ⟨⟨false,131932566583⟩,⟨false,131933565014⟩⟩, ⟨⟨false,1168341031⟩,⟨false,1168438916⟩⟩,
    ⟨⟨true,13627641⟩,⟨true,13627500⟩⟩, ⟨⟨true,1036972⟩,⟨true,1036873⟩⟩,
    ⟨⟨false,10985⟩,⟨false,10990⟩⟩, ⟨⟨false,1337⟩,⟨false,1341⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1147058219407⟩,⟨false,1147382596122⟩⟩, [
        ⟨⟨false,1140896928304⟩,⟨false,1141224935668⟩⟩,
        ⟨⟨true,118074212655⟩,⟨true,117970292756⟩⟩,
        ⟨⟨false,12275676406⟩,⟨false,12294321936⟩⟩, ⟨⟨true,1288074060⟩,⟨true,1285244645⟩⟩,
        ⟨⟨false,135362627⟩,⟨false,135759087⟩⟩, ⟨⟨true,14390679⟩,⟨true,14337583⟩⟩,
        ⟨⟨false,1526848⟩,⟨false,1533782⟩⟩, ⟨⟨true,164333⟩,⟨true,163419⟩⟩,
        ⟨⟨false,17562⟩,⟨false,17709⟩⟩, ⟨⟨true,1936⟩,⟨true,1875⟩⟩,
        ⟨⟨false,180⟩,⟨false,232⟩⟩, ⟨⟨true,48⟩,⟨false,2⟩⟩], [
        ⟨⟨false,1147058219407⟩,⟨false,1147382596122⟩⟩,
        ⟨⟨true,118719372495⟩,⟨true,118615389610⟩⟩,
        ⟨⟨false,12343620357⟩,⟨false,12362322066⟩⟩, ⟨⟨true,1295282396⟩,⟨true,1292441477⟩⟩,
        ⟨⟨false,136129070⟩,⟨false,136527373⟩⟩, ⟨⟨true,14472988⟩,⟨true,14419629⟩⟩,
        ⟨⟨false,1535674⟩,⟨false,1542644⟩⟩, ⟨⟨true,165288⟩,⟨true,164375⟩⟩,
        ⟨⟨false,17664⟩,⟨false,17811⟩⟩, ⟨⟨true,1946⟩,⟨true,1888⟩⟩,
        ⟨⟨false,183⟩,⟨false,233⟩⟩, ⟨⟨true,49⟩,⟨false,2⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1940238052625⟩,⟨false,1940736223002⟩⟩, [
        ⟨⟨false,1931840454762⟩,⟨false,1932344352424⟩⟩,
        ⟨⟨true,177163951861⟩,⟨true,176997976056⟩⟩,
        ⟨⟨false,16735216845⟩,⟨false,16762606946⟩⟩, ⟨⟨true,1629940813⟩,⟨true,1626105935⟩⟩,
        ⟨⟨false,161701659⟩,⟨false,162203966⟩⟩, ⟨⟨true,16457246⟩,⟨true,16393499⟩⟩,
        ⟨⟨false,1688805⟩,⟨false,1696803⟩⟩, ⟨⟨true,177317⟩,⟨true,176273⟩⟩,
        ⟨⟨false,18571⟩,⟨false,18771⟩⟩, ⟨⟨true,2045⟩,⟨true,1934⟩⟩,
        ⟨⟨false,166⟩,⟨false,266⟩⟩, ⟨⟨true,80⟩,⟨false,18⟩⟩], [
        ⟨⟨false,1940238052625⟩,⟨false,1940736223002⟩⟩,
        ⟨⟨true,177980057226⟩,⟨true,177814007032⟩⟩,
        ⟨⟨false,16816369543⟩,⟨false,16843830921⟩⟩, ⟨⟨true,1638182564⟩,⟨true,1634333819⟩⟩,
        ⟨⟨false,162549337⟩,⟨false,163053770⟩⟩, ⟨⟨true,16546038⟩,⟨true,16482001⟩⟩,
        ⟨⟨false,1698150⟩,⟨false,1706187⟩⟩, ⟨⟨true,178314⟩,⟨true,177268⟩⟩,
        ⟨⟨false,18674⟩,⟨false,18876⟩⟩, ⟨⟨true,2055⟩,⟨true,1947⟩⟩,
        ⟨⟨false,169⟩,⟨false,267⟩⟩, ⟨⟨true,81⟩,⟨false,18⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2472656919665⟩,⟨false,2473238156166⟩⟩, [
        ⟨⟨false,2463684733441⟩,⟨false,2464272600800⟩⟩,
        ⟨⟨true,201485254519⟩,⟨true,201282232193⟩⟩,
        ⟨⟨false,17881034356⟩,⟨false,17911945411⟩⟩, ⟨⟨true,1685857746⟩,⟨true,1681756442⟩⟩,
        ⟨⟨false,164472404⟩,⟨false,164993214⟩⟩, ⟨⟨true,16599353⟩,⟨true,16534348⟩⟩,
        ⟨⟨false,1696075⟩,⟨false,1704188⟩⟩, ⟨⟨true,177728⟩,⟨true,176632⟩⟩,
        ⟨⟨false,18571⟩,⟨false,18819⟩⟩, ⟨⟨true,2077⟩,⟨true,1918⟩⟩,
        ⟨⟨false,150⟩,⟨false,298⟩⟩, ⟨⟨true,112⟩,⟨false,34⟩⟩], [
        ⟨⟨false,2472656919665⟩,⟨false,2473238156166⟩⟩,
        ⟨⟨true,202329272450⟩,⟨true,202126169632⟩⟩,
        ⟨⟨false,17963576478⟩,⟨false,17994561784⟩⟩, ⟨⟨true,1694170431⟩,⟨true,1690054968⟩⟩,
        ⟨⟨false,165323738⟩,⟨false,165846698⟩⟩, ⟨⟨true,16688339⟩,⟨true,16623042⟩⟩,
        ⟨⟨false,1705431⟩,⟨false,1713584⟩⟩, ⟨⟨true,178725⟩,⟨true,177627⟩⟩,
        ⟨⟨false,18674⟩,⟨false,18924⟩⟩, ⟨⟨true,2087⟩,⟨true,1931⟩⟩,
        ⟨⟨false,153⟩,⟨false,299⟩⟩, ⟨⟨true,113⟩,⟨false,34⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2819578042600⟩,⟨false,2820191719480⟩⟩, [
        ⟨⟨false,2810546118528⟩,⟨false,2811166592003⟩⟩,
        ⟨⟨true,207230401225⟩,⟨true,207004981641⟩⟩,
        ⟨⟨false,17999859709⟩,⟨false,18031706506⟩⟩, ⟨⟨true,1688624443⟩,⟨true,1684489743⟩⟩,
        ⟨⟨false,164538921⟩,⟨false,165060917⟩⟩, ⟨⟨true,16601092⟩,⟨true,16536009⟩⟩,
        ⟨⟨false,1696098⟩,⟨false,1704259⟩⟩, ⟨⟨true,177760⟩,⟨true,176616⟩⟩,
        ⟨⟨false,18555⟩,⟨false,18851⟩⟩, ⟨⟨true,2109⟩,⟨true,1902⟩⟩,
        ⟨⟨false,134⟩,⟨false,330⟩⟩, ⟨⟨true,144⟩,⟨false,50⟩⟩], [
        ⟨⟨false,2819578042600⟩,⟨false,2820191719480⟩⟩,
        ⟨⟨true,208075795845⟩,⟨true,207850292795⟩⟩,
        ⟨⟨false,18082435272⟩,⟨false,18114356563⟩⟩, ⟨⟨true,1696937982⟩,⟨true,1692789109⟩⟩,
        ⟨⟨false,165390276⟩,⟨false,165914425⟩⟩, ⟨⟨true,16690079⟩,⟨true,16624704⟩⟩,
        ⟨⟨false,1705454⟩,⟨false,1713655⟩⟩, ⟨⟨true,178757⟩,⟨true,177611⟩⟩,
        ⟨⟨false,18658⟩,⟨false,18956⟩⟩, ⟨⟨true,2119⟩,⟨true,1915⟩⟩,
        ⟨⟨false,137⟩,⟨false,331⟩⟩, ⟨⟨true,145⟩,⟨false,50⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,3039004647283⟩,⟨false,3039639665567⟩⟩, [
        ⟨⟨false,3029946793784⟩,⟨false,3030588725500⟩⟩,
        ⟨⟨true,204424631093⟩,⟨true,204185320539⟩⟩,
        ⟨⟨false,18051399868⟩,⟨false,18083638155⟩⟩, ⟨⟨true,1687543380⟩,⟨true,1683396104⟩⟩,
        ⟨⟨false,164563271⟩,⟨false,165085709⟩⟩, ⟨⟨true,16600537⟩,⟨true,16535398⟩⟩,
        ⟨⟨false,1696093⟩,⟨false,1704302⟩⟩, ⟨⟨true,177776⟩,⟨true,176584⟩⟩,
        ⟨⟨false,18539⟩,⟨false,18883⟩⟩, ⟨⟨true,2125⟩,⟨true,1870⟩⟩,
        ⟨⟨false,118⟩,⟨false,362⟩⟩, ⟨⟨true,160⟩,⟨false,82⟩⟩], [
        ⟨⟨false,3039004647283⟩,⟨false,3039639665567⟩⟩,
        ⟨⟨true,205269480335⟩,⟨true,205030089582⟩⟩,
        ⟨⟨false,18133987689⟩,⟨false,18166300530⟩⟩, ⟨⟨true,1695856630⟩,⟨true,1691695177⟩⟩,
        ⟨⟨false,165414633⟩,⟨false,165939226⟩⟩, ⟨⟨true,16689524⟩,⟨true,16624093⟩⟩,
        ⟨⟨false,1705449⟩,⟨false,1713698⟩⟩, ⟨⟨true,178773⟩,⟨true,177579⟩⟩,
        ⟨⟨false,18642⟩,⟨false,18988⟩⟩, ⟨⟨true,2135⟩,⟨true,1883⟩⟩,
        ⟨⟨false,121⟩,⟨false,363⟩⟩, ⟨⟨true,161⟩,⟨false,82⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩,
        ⟨⟨true,144⟩,⟨false,96⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,3173722935449⟩,⟨false,3174382012242⟩⟩, [
        ⟨⟨false,3164539282634⟩,⟨false,3165205579250⟩⟩,
        ⟨⟨true,198728343306⟩,⟨true,198480157598⟩⟩,
        ⟨⟨false,18302220050⟩,⟨false,18335131679⟩⟩, ⟨⟨true,1676091614⟩,⟨true,1671897758⟩⟩,
        ⟨⟨false,165103156⟩,⟨false,165628734⟩⟩, ⟨⟨true,16574388⟩,⟨true,16509015⟩⟩,
        ⟨⟨false,1697369⟩,⟨false,1705638⟩⟩, ⟨⟨true,177734⟩,⟨true,176494⟩⟩,
        ⟨⟨false,18523⟩,⟨false,18915⟩⟩, ⟨⟨true,2141⟩,⟨true,1838⟩⟩,
        ⟨⟨false,102⟩,⟨false,394⟩⟩, ⟨⟨true,176⟩,⟨false,114⟩⟩], [
        ⟨⟨false,3173722935449⟩,⟨false,3174382012242⟩⟩,
        ⟨⟨true,199567447682⟩,⟨true,199319189903⟩⟩,
        ⟨⟨false,18385078839⟩,⟨false,18418064868⟩⟩, ⟨⟨true,1684391739⟩,⟨true,1680183674⟩⟩,
        ⟨⟨false,165955164⟩,⟨false,166482906⟩⟩, ⟨⟨true,16663343⟩,⟨true,16597678⟩⟩,
        ⟨⟨false,1706727⟩,⟨false,1715034⟩⟩, ⟨⟨true,178731⟩,⟨true,177489⟩⟩,
        ⟨⟨false,18626⟩,⟨false,19020⟩⟩, ⟨⟨true,2151⟩,⟨true,1851⟩⟩,
        ⟨⟨false,105⟩,⟨false,395⟩⟩, ⟨⟨true,177⟩,⟨false,114⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩,
        ⟨⟨true,160⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,3254012492993⟩,⟨false,3254692546928⟩⟩, [
        ⟨⟨false,3244617535901⟩,⟨false,3245305106585⟩⟩,
        ⟨⟨true,192959975750⟩,⟨true,192705996218⟩⟩,
        ⟨⟨false,18723569661⟩,⟨false,18757231737⟩⟩, ⟨⟨true,1644888662⟩,⟨true,1640618035⟩⟩,
        ⟨⟨false,167444374⟩,⟨false,167977751⟩⟩, ⟨⟨true,16396530⟩,⟨true,16330354⟩⟩,
        ⟨⟨false,1711025⟩,⟨false,1719402⟩⟩, ⟨⟨true,176695⟩,⟨true,175401⟩⟩,
        ⟨⟨false,18583⟩,⟨false,19023⟩⟩, ⟨⟨true,2156⟩,⟨true,1805⟩⟩, ⟨⟨false,86⟩,⟨false,426⟩⟩,
        ⟨⟨true,192⟩,⟨false,146⟩⟩], [
        ⟨⟨false,3254012492993⟩,⟨false,3254692546928⟩⟩,
        ⟨⟨true,193783432828⟩,⟨true,193529389900⟩⟩,
        ⟨⟨false,18807602724⟩,⟨false,18841339197⟩⟩, ⟨⟨true,1653099560⟩,⟨true,1648814656⟩⟩,
        ⟨⟨false,168303240⟩,⟨false,168838796⟩⟩, ⟨⟨true,16484953⟩,⟨true,16418485⟩⟩,
        ⟨⟨false,1720425⟩,⟨false,1728841⟩⟩, ⟨⟨true,177688⟩,⟨true,176393⟩⟩,
        ⟨⟨false,18686⟩,⟨false,19128⟩⟩, ⟨⟨true,2166⟩,⟨true,1818⟩⟩, ⟨⟨false,89⟩,⟨false,427⟩⟩,
        ⟨⟨true,193⟩,⟨false,146⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩, ⟨⟨true,176⟩,⟨false,160⟩⟩,
        ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,3300462604509⟩,⟨false,3301158698426⟩⟩, [
        ⟨⟨false,3290825054169⟩,⟨false,3291528877433⟩⟩,
        ⟨⟨true,188250645164⟩,⟨true,187992842726⟩⟩,
        ⟨⟨false,19206902000⟩,⟨false,19241239552⟩⟩, ⟨⟨true,1594931422⟩,⟨true,1590564538⟩⟩,
        ⟨⟨false,172644000⟩,⟨false,173189987⟩⟩, ⟨⟨true,15851703⟩,⟨true,15783837⟩⟩,
        ⟨⟨false,1768480⟩,⟨false,1777097⟩⟩, ⟨⟨true,170616⟩,⟨true,169250⟩⟩,
        ⟨⟨false,19211⟩,⟨false,19704⟩⟩, ⟨⟨true,2109⟩,⟨true,1710⟩⟩, ⟨⟨false,71⟩,⟨false,459⟩⟩,
        ⟨⟨true,208⟩,⟨false,178⟩⟩], [
        ⟨⟨false,3300462604509⟩,⟨false,3301158698426⟩⟩,
        ⟨⟨true,189049028243⟩,⟨true,188791168384⟩⟩,
        ⟨⟨false,19293544914⟩,⟨false,19327957510⟩⟩, ⟨⟨true,1602868814⟩,⟨true,1598487469⟩⟩,
        ⟨⟨false,173531720⟩,⟨false,174079919⟩⟩, ⟨⟨true,15937064⟩,⟨true,15868900⟩⟩,
        ⟨⟨false,1778206⟩,⟨false,1786865⟩⟩, ⟨⟨true,171573⟩,⟨true,170208⟩⟩,
        ⟨⟨false,19318⟩,⟨false,19810⟩⟩, ⟨⟨true,2119⟩,⟨true,1723⟩⟩, ⟨⟨false,74⟩,⟨false,460⟩⟩,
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
    ⟨true, ⟨⟨false,3071107439580⟩,⟨false,3072407573912⟩⟩, [
        ⟨⟨false,3053826982550⟩,⟨false,3055134461045⟩⟩,
        ⟨⟨true,323595592119⟩,⟨true,323238932947⟩⟩,
        ⟨⟨false,34422539324⟩,⟨false,34485280308⟩⟩, ⟨⟨true,3696841920⟩,⟨true,3687305916⟩⟩,
        ⟨⟨false,397206746⟩,⟨false,398554957⟩⟩, ⟨⟨true,43200663⟩,⟨true,43017929⟩⟩,
        ⟨⟨false,4682566⟩,⟨false,4706699⟩⟩, ⟨⟨true,515290⟩,⟨true,512133⟩⟩,
        ⟨⟨false,56249⟩,⟨false,56685⟩⟩, ⟨⟨true,6277⟩,⟨true,6187⟩⟩,
        ⟨⟨false,661⟩,⟨false,718⟩⟩, ⟨⟨true,102⟩,⟨true,53⟩⟩], [
        ⟨⟨false,3071107439580⟩,⟨false,3072407573912⟩⟩,
        ⟨⟨true,325447341503⟩,⟨true,325090054455⟩⟩,
        ⟨⟨false,34621953398⟩,⟨false,34684922789⟩⟩, ⟨⟨true,3718482420⟩,⟨true,3708903354⟩⟩,
        ⟨⟨false,399557744⟩,⟨false,400912730⟩⟩, ⟨⟨true,43458788⟩,⟨true,43275075⟩⟩,
        ⟨⟨false,4710820⟩,⟨false,4735088⟩⟩, ⟨⟨true,518427⟩,⟨true,515251⟩⟩,
        ⟨⟨false,56596⟩,⟨false,57032⟩⟩, ⟨⟨true,6315⟩,⟨true,6227⟩⟩,
        ⟨⟨false,666⟩,⟨false,722⟩⟩, ⟨⟨true,102⟩,⟨true,54⟩⟩, ⟨⟨true,13⟩,⟨false,37⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,4687136620408⟩,⟨false,4689006081474⟩⟩, [
        ⟨⟨false,4665039519647⟩,⟨false,4666919995403⟩⟩,
        ⟨⟨true,447420299094⟩,⟨true,446903657787⟩⟩,
        ⟨⟨false,44026058234⟩,⟨false,44110988731⟩⟩, ⟨⟨true,4453467870⟩,⟨true,4441363765⟩⟩,
        ⟨⟨false,457024748⟩,⟨false,458646916⟩⟩, ⟨⟨true,48018862⟩,⟨true,47808154⟩⟩,
        ⟨⟨false,5069475⟩,⟨false,5096409⟩⟩, ⟨⟨true,547076⟩,⟨true,543611⟩⟩,
        ⟨⟨false,58813⟩,⟨false,59312⟩⟩, ⟨⟨true,6516⟩,⟨true,6377⟩⟩,
        ⟨⟨false,657⟩,⟨false,763⟩⟩, ⟨⟨true,134⟩,⟨true,37⟩⟩], [
        ⟨⟨false,4687136620408⟩,⟨false,4689006081474⟩⟩,
        ⟨⟨true,449650384897⟩,⟨true,449132986586⟩⟩,
        ⟨⟨false,44255475607⟩,⟨false,44340680007⟩⟩, ⟨⟨true,4477517752⟩,⟨true,4465363944⟩⟩,
        ⟨⟨false,459569829⟩,⟨false,461199562⟩⟩, ⟨⟨true,48292873⟩,⟨true,48081101⟩⟩,
        ⟨⟨false,5099020⟩,⟨false,5126102⟩⟩, ⟨⟨true,550321⟩,⟨true,546839⟩⟩,
        ⟨⟨false,59170⟩,⟨false,59668⟩⟩, ⟨⟨true,6555⟩,⟨true,6417⟩⟩,
        ⟨⟨false,662⟩,⟨false,767⟩⟩, ⟨⟨true,134⟩,⟨true,38⟩⟩, ⟨⟨true,29⟩,⟨false,69⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,5509797192551⟩,⟨false,5511898635872⟩⟩, [
        ⟨⟨false,5486745701495⟩,⟨false,5488859460330⟩⟩,
        ⟨⟨true,486426158900⟩,⟨true,485838798627⟩⟩,
        ⟨⟨false,45928957092⟩,⟨false,46020585442⟩⟩, ⟨⟨true,4549526632⟩,⟨true,4536907822⟩⟩,
        ⟨⟨false,461933285⟩,⟨false,463591911⟩⟩, ⟨⟨true,48278418⟩,⟨true,48065199⟩⟩,
        ⟨⟨false,5083137⟩,⟨false,5110269⟩⟩, ⟨⟨true,547847⟩,⟨true,544325⟩⟩,
        ⟨⟨false,58832⟩,⟨false,59380⟩⟩, ⟨⟨true,6548⟩,⟨true,6361⟩⟩,
        ⟨⟨false,641⟩,⟨false,795⟩⟩, ⟨⟨true,166⟩,⟨true,21⟩⟩], [
        ⟨⟨false,5509797192551⟩,⟨false,5511898635872⟩⟩,
        ⟨⟨true,488704191090⟩,⟨true,488116046909⟩⟩,
        ⟨⟨false,46160836340⟩,⟨false,46252745036⟩⟩, ⟨⟨true,4573706070⟩,⟨true,4561036935⟩⟩,
        ⟨⟨false,464485226⟩,⟨false,466151465⟩⟩, ⟨⟨true,48552801⟩,⟨true,48338517⟩⟩,
        ⟨⟨false,5112702⟩,⟨false,5139982⟩⟩, ⟨⟨true,551094⟩,⟨true,547555⟩⟩,
        ⟨⟨false,59190⟩,⟨false,59736⟩⟩, ⟨⟨true,6587⟩,⟨true,6401⟩⟩,
        ⟨⟨false,646⟩,⟨false,799⟩⟩, ⟨⟨true,166⟩,⟨true,22⟩⟩, ⟨⟨true,45⟩,⟨false,101⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,5914941161009⟩,⟨false,5917128662960⟩⟩, [
        ⟨⟨false,5891810938509⟩,⟨false,5894010954421⟩⟩,
        ⟨⟨true,493644201309⟩,⟨true,493025652778⟩⟩,
        ⟨⟨false,46085528326⟩,⟨false,46178495555⟩⟩, ⟨⟨true,4553321552⟩,⟨true,4540653316⟩⟩,
        ⟨⟨false,462027681⟩,⟨false,463688100⟩⟩, ⟨⟨true,48280961⟩,⟨true,48067643⟩⟩,
        ⟨⟨false,5083184⟩,⟨false,5110364⟩⟩, ⟨⟨true,547879⟩,⟨true,544309⟩⟩,
        ⟨⟨false,58816⟩,⟨false,59412⟩⟩, ⟨⟨true,6580⟩,⟨true,6345⟩⟩,
        ⟨⟨false,625⟩,⟨false,827⟩⟩, ⟨⟨true,198⟩,⟨true,5⟩⟩], [
        ⟨⟨false,5914941161009⟩,⟨false,5917128662960⟩⟩,
        ⟨⟨true,495924121370⟩,⟨true,495304783992⟩⟩,
        ⟨⟨false,46317455036⟩,⟨false,46410702993⟩⟩, ⟨⟨true,4577502248⟩,⟨true,4564783665⟩⟩,
        ⟨⟨false,464579657⟩,⟨false,466247686⟩⟩, ⟨⟨true,48555346⟩,⟨true,48340961⟩⟩,
        ⟨⟨false,5112749⟩,⟨false,5140077⟩⟩, ⟨⟨true,551126⟩,⟨true,547539⟩⟩,
        ⟨⟨false,59174⟩,⟨false,59768⟩⟩, ⟨⟨true,6619⟩,⟨true,6385⟩⟩,
        ⟨⟨false,630⟩,⟨false,831⟩⟩, ⟨⟨true,198⟩,⟨true,6⟩⟩, ⟨⟨true,61⟩,⟨false,133⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,6107959646089⟩,⟨false,6110189340985⟩⟩, [
        ⟨⟨false,6084808104854⟩,⟨false,6087050429394⟩⟩,
        ⟨⟨true,491310041768⟩,⟨true,490677520719⟩⟩,
        ⟨⟨false,46127873148⟩,⟨false,46221184273⟩⟩, ⟨⟨true,4552436417⟩,⟨true,4539757484⟩⟩,
        ⟨⟨false,462047651⟩,⟨false,463708447⟩⟩, ⟨⟨true,48280509⟩,⟨true,48067136⟩⟩,
        ⟨⟨false,5083176⟩,⟨false,5110404⟩⟩, ⟨⟨true,547896⟩,⟨true,544278⟩⟩,
        ⟨⟨false,58800⟩,⟨false,59444⟩⟩, ⟨⟨true,6597⟩,⟨true,6314⟩⟩,
        ⟨⟨false,609⟩,⟨false,859⟩⟩, ⟨⟨true,215⟩,⟨false,26⟩⟩], [
        ⟨⟨false,6107959646089⟩,⟨false,6110189340985⟩⟩,
        ⟨⟨true,493589515212⟩,⟨true,492956207952⟩⟩,
        ⟨⟨false,46359809933⟩,⟨false,46453401799⟩⟩, ⟨⟨true,4576616874⟩,⟨true,4563887594⟩⟩,
        ⟨⟨false,464599633⟩,⟨false,466268037⟩⟩, ⟨⟨true,48554894⟩,⟨true,48340454⟩⟩,
        ⟨⟨false,5112741⟩,⟨false,5140117⟩⟩, ⟨⟨true,551143⟩,⟨true,547508⟩⟩,
        ⟨⟨false,59158⟩,⟨false,59800⟩⟩, ⟨⟨true,6636⟩,⟨true,6354⟩⟩,
        ⟨⟨false,614⟩,⟨false,863⟩⟩, ⟨⟨true,215⟩,⟨false,25⟩⟩, ⟨⟨true,77⟩,⟨false,165⟩⟩,
        ⟨⟨true,145⟩,⟨false,95⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,6196917532147⟩,⟨false,6199175891591⟩⟩, [
        ⟨⟨false,6173683005645⟩,⟨false,6175954224314⟩⟩,
        ⟨⟨true,487553202491⟩,⟨true,486914240441⟩⟩,
        ⟨⟨false,46293271539⟩,⟨false,46387088228⟩⟩, ⟨⟨true,4544871297⟩,⟨true,4532160119⟩⟩,
        ⟨⟨false,462405630⟩,⟨false,464068577⟩⟩, ⟨⟨true,48263074⟩,⟨true,48049533⟩⟩,
        ⟨⟨false,5084026⟩,⟨false,5111307⟩⟩, ⟨⟨true,547874⟩,⟨true,544208⟩⟩,
        ⟨⟨false,58784⟩,⟨false,59476⟩⟩, ⟨⟨true,6613⟩,⟨true,6282⟩⟩,
        ⟨⟨false,593⟩,⟨false,891⟩⟩, ⟨⟨true,231⟩,⟨false,58⟩⟩], [
        ⟨⟨false,6196917532147⟩,⟨false,6199175891591⟩⟩,
        ⟨⟨true,489828880683⟩,⟨true,489189137316⟩⟩,
        ⟨⟨false,46525388007⟩,⟨false,46619485345⟩⟩, ⟨⟨true,4569042996⟩,⟨true,4556281459⟩⟩,
        ⟨⟨false,464958049⟩,⟨false,466628606⟩⟩, ⟨⟨true,48537437⟩,⟨true,48322827⟩⟩,
        ⟨⟨false,5113592⟩,⟨false,5141020⟩⟩, ⟨⟨true,551121⟩,⟨true,547437⟩⟩,
        ⟨⟨false,59142⟩,⟨false,59832⟩⟩, ⟨⟨true,6652⟩,⟨true,6322⟩⟩,
        ⟨⟨false,598⟩,⟨false,895⟩⟩, ⟨⟨true,231⟩,⟨false,57⟩⟩, ⟨⟨true,93⟩,⟨false,197⟩⟩,
        ⟨⟨true,161⟩,⟨false,127⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,6236580634369⟩,⟨false,6238855960251⟩⟩, [
        ⟨⟨false,6213239744914⟩,⟨false,6215528091341⟩⟩,
        ⟨⟨true,484677172402⟩,⟨true,484035131528⟩⟩,
        ⟨⟨false,46505325645⟩,⟨false,46599560669⟩⟩, ⟨⟨true,4529014649⟩,⟨true,4516259534⟩⟩,
        ⟨⟨false,463607691⟩,⟨false,465274876⟩⟩, ⟨⟨true,48170769⟩,⟨true,47956781⟩⟩,
        ⟨⟨false,5091185⟩,⟨false,5118546⟩⟩, ⟨⟨true,547335⟩,⟨true,543617⟩⟩,
        ⟨⟨false,58804⟩,⟨false,59544⟩⟩, ⟨⟨true,6629⟩,⟨true,6250⟩⟩,
        ⟨⟨false,577⟩,⟨false,923⟩⟩, ⟨⟨true,247⟩,⟨false,90⟩⟩], [
        ⟨⟨false,6236580634369⟩,⟨false,6238855960251⟩⟩,
        ⟨⟨true,486944897348⟩,⟨true,486302079888⟩⟩,
        ⟨⟨false,46738045045⟩,⟨false,46832560835⟩⟩, ⟨⟨true,4553140033⟩,⟨true,4540334516⟩⟩,
        ⟨⟨false,466163712⟩,⟨false,467838514⟩⟩, ⟨⟨true,48444850⟩,⟨true,48229791⟩⟩,
        ⟨⟨false,5120772⟩,⟨false,5148283⟩⟩, ⟨⟨true,550578⟩,⟨true,546843⟩⟩,
        ⟨⟨false,59162⟩,⟨false,59900⟩⟩, ⟨⟨true,6668⟩,⟨true,6290⟩⟩,
        ⟨⟨false,582⟩,⟨false,927⟩⟩, ⟨⟨true,247⟩,⟨false,89⟩⟩, ⟨⟨true,109⟩,⟨false,229⟩⟩,
        ⟨⟨true,177⟩,⟨false,159⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,6253688879966⟩,⟨false,6255973362377⟩⟩, [
        ⟨⟨false,6230256037282⟩,⟨false,6232553621440⟩⟩,
        ⟨⟨true,482917870725⟩,⟨true,482274144292⟩⟩,
        ⟨⟨false,46688503330⟩,⟨false,46783015932⟩⟩, ⟨⟨true,4509806322⟩,⟨true,4497010037⟩⟩,
        ⟨⟨false,465636316⟩,⟨false,467309038⟩⟩, ⟨⟨true,47955024⟩,⟨true,47740302⟩⟩,
        ⟨⟨false,5114269⟩,⟨false,5141762⟩⟩, ⟨⟨true,544866⟩,⟨true,541093⟩⟩,
        ⟨⟨false,59051⟩,⟨false,59839⟩⟩, ⟨⟨true,6625⟩,⟨true,6198⟩⟩,
        ⟨⟨false,561⟩,⟨false,955⟩⟩, ⟨⟨true,263⟩,⟨false,122⟩⟩], [
        ⟨⟨false,6253688879966⟩,⟨false,6255973362377⟩⟩,
        ⟨⟨true,485175952413⟩,⟨true,484531452876⟩⟩,
        ⟨⟨false,46922241131⟩,⟨false,47017034885⟩⟩, ⟨⟨true,4533823388⟩,⟨true,4520976601⟩⟩,
        ⟨⟨false,468203935⟩,⟨false,469884292⟩⟩, ⟨⟨true,48227853⟩,⟨true,48012061⟩⟩,
        ⟨⟨false,5143991⟩,⟨false,5171633⟩⟩, ⟨⟨true,548096⟩,⟨true,544304⟩⟩,
        ⟨⟨false,59410⟩,⟨false,60197⟩⟩, ⟨⟨true,6664⟩,⟨true,6238⟩⟩,
        ⟨⟨false,566⟩,⟨false,959⟩⟩, ⟨⟨true,263⟩,⟨false,121⟩⟩, ⟨⟨true,125⟩,⟨false,261⟩⟩,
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
        (hz : (⟨⟨true,644905858600⟩,⟨true,634333631409⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 2 bands d0 d1 θ :=
    enclose (p := 2) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,644905858600⟩,⟨true,634333631409⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA112) (ab := accB112)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z21B1
