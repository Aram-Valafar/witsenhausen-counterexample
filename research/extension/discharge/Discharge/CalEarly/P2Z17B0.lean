import Discharge.CalEarly.P2Z17D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z17B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P2Z17D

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

private def midA : Iv := ⟨⟨false,14607808625464⟩,⟨false,14609888424892⟩⟩
private def halfA : Iv := ⟨⟨false,3794779711104⟩,⟨false,3794827805124⟩⟩
private def midB : Iv := ⟨⟨false,22409149273050⟩,⟨false,22411345406347⟩⟩
private def halfB : Iv := ⟨⟨false,4006560936477⟩,⟨false,4006629176335⟩⟩
private def midDiff : Iv := ⟨⟨true,7801456981457⟩,⟨true,7801340647584⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3885384086274⟩,⟨true,3885324581236⟩⟩,
    ⟨⟨false,129387938553⟩,⟨false,129388371934⟩⟩, ⟨⟨false,814744489⟩,⟨false,814842606⟩⟩,
    ⟨⟨true,15757706⟩,⟨true,15756672⟩⟩, ⟨⟨true,771037⟩,⟨true,770969⟩⟩,
    ⟨⟨false,15057⟩,⟨false,15063⟩⟩, ⟨⟨false,810⟩,⟨false,814⟩⟩, ⟨⟨true,10⟩,⟨true,8⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3885321996280⟩,⟨false,3885386703726⟩⟩,
    ⟨⟨false,131923754454⟩,⟨false,131924754272⟩⟩, ⟨⟨false,1167462828⟩,⟨false,1167560735⟩⟩,
    ⟨⟨true,13628855⟩,⟨true,13628712⟩⟩, ⟨⟨true,1036144⟩,⟨true,1036044⟩⟩,
    ⟨⟨false,10992⟩,⟨false,10997⟩⟩, ⟨⟨false,1335⟩,⟨false,1339⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1144526056663⟩,⟨false,1144849547551⟩⟩, [
        ⟨⟨false,1138385209427⟩,⟨false,1138712322466⟩⟩,
        ⟨⟨true,117748059797⟩,⟨true,117644432716⟩⟩,
        ⟨⟨false,12234976917⟩,⟨false,12253561826⟩⟩, ⟨⟨true,1283100506⟩,⟨true,1280281650⟩⟩,
        ⟨⟨false,134766928⟩,⟨false,135161715⟩⟩, ⟨⟨true,14319692⟩,⟨true,14266846⟩⟩,
        ⟨⟨false,1518512⟩,⟨false,1525408⟩⟩, ⟨⟨true,163352⟩,⟨true,162443⟩⟩,
        ⟨⟨false,17450⟩,⟨false,17590⟩⟩, ⟨⟨true,1922⟩,⟨true,1862⟩⟩,
        ⟨⟨false,179⟩,⟨false,228⟩⟩, ⟨⟨true,48⟩,⟨false,2⟩⟩], [
        ⟨⟨false,1144526056663⟩,⟨false,1144849547551⟩⟩,
        ⟨⟨true,118390726389⟩,⟨true,118287036796⟩⟩,
        ⟨⟨false,12302621680⟩,⟨false,12321262513⟩⟩, ⟨⟨true,1290273262⟩,⟨true,1287442956⟩⟩,
        ⟨⟨false,135529184⟩,⟨false,135925806⟩⟩, ⟨⟨true,14401508⟩,⟨true,14348402⟩⟩,
        ⟨⟨false,1527282⟩,⟨false,1534211⟩⟩, ⟨⟨true,164301⟩,⟨true,163390⟩⟩,
        ⟨⟨false,17552⟩,⟨false,17694⟩⟩, ⟨⟨true,1932⟩,⟨true,1875⟩⟩,
        ⟨⟨false,180⟩,⟨false,232⟩⟩, ⟨⟨true,48⟩,⟨false,2⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1936442836343⟩,⟨false,1936939716181⟩⟩, [
        ⟨⟨false,1928072656693⟩,⟨false,1928575250854⟩⟩,
        ⟨⟨true,176698213377⟩,⟨true,176532668122⟩⟩,
        ⟨⟨false,16680615697⟩,⟨false,16707920467⟩⟩, ⟨⟨true,1623650008⟩,⟨true,1619829191⟩⟩,
        ⟨⟨false,160985461⟩,⟨false,161485653⟩⟩, ⟨⟨true,16375349⟩,⟨true,16311903⟩⟩,
        ⟨⟨false,1679500⟩,⟨false,1687460⟩⟩, ⟨⟨true,176250⟩,⟨true,175210⟩⟩,
        ⟨⟨false,18451⟩,⟨false,18646⟩⟩, ⟨⟨true,2030⟩,⟨true,1920⟩⟩,
        ⟨⟨false,165⟩,⟨false,262⟩⟩, ⟨⟨true,80⟩,⟨false,18⟩⟩], [
        ⟨⟨false,1936442836343⟩,⟨false,1936939716181⟩⟩,
        ⟨⟨true,177511166339⟩,⟨true,177345547262⟩⟩,
        ⟨⟨false,16761408757⟩,⟨false,16788784488⟩⟩, ⟨⟨true,1631850721⟩,⟨true,1628016106⟩⟩,
        ⟨⟨false,161828466⟩,⟨false,162330774⟩⟩, ⟨⟨true,16463606⟩,⟨true,16399871⟩⟩,
        ⟨⟨false,1688784⟩,⟨false,1696775⟩⟩, ⟨⟨true,177240⟩,⟨true,176199⟩⟩,
        ⟨⟨false,18554⟩,⟨false,18752⟩⟩, ⟨⟨true,2041⟩,⟨true,1933⟩⟩,
        ⟨⟨false,166⟩,⟨false,266⟩⟩, ⟨⟨true,80⟩,⟨false,18⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2468345130152⟩,⟨false,2468924902458⟩⟩, [
        ⟨⟨false,2459402315196⟩,⟨false,2459988703385⟩⟩,
        ⟨⟨true,200965426892⟩,⟨true,200762893395⟩⟩,
        ⟨⟨false,17822537559⟩,⟨false,17853354175⟩⟩, ⟨⟨true,1679315042⟩,⟨true,1675228766⟩⟩,
        ⟨⟨false,163740776⟩,⟨false,164259392⟩⟩, ⟨⟨true,16516520⟩,⟨true,16451822⟩⟩,
        ⟨⟨false,1686712⟩,⟨false,1694790⟩⟩, ⟨⟨true,176657⟩,⟨true,175567⟩⟩,
        ⟨⟨false,18451⟩,⟨false,18694⟩⟩, ⟨⟨true,2062⟩,⟨true,1904⟩⟩,
        ⟨⟨false,149⟩,⟨false,294⟩⟩, ⟨⟨true,112⟩,⟨false,34⟩⟩], [
        ⟨⟨false,2468345130152⟩,⟨false,2468924902458⟩⟩,
        ⟨⟨true,201806166585⟩,⟨true,201603553187⟩⟩,
        ⟨⟨false,17904712307⟩,⟨false,17935602842⟩⟩, ⟨⟨true,1687586222⟩,⟨true,1683485852⟩⟩,
        ⟨⟨false,164587408⟩,⟨false,165108161⟩⟩, ⟨⟨true,16604969⟩,⟨true,16539981⟩⟩,
        ⟨⟨false,1696009⟩,⟨false,1704116⟩⟩, ⟨⟨true,177647⟩,⟨true,176557⟩⟩,
        ⟨⟨false,18554⟩,⟨false,18800⟩⟩, ⟨⟨true,2073⟩,⟨true,1917⟩⟩,
        ⟨⟨false,150⟩,⟨false,298⟩⟩, ⟨⟨true,112⟩,⟨false,34⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2815147934747⟩,⟨false,2815760070955⟩⟩, [
        ⟨⟨false,2806145728451⟩,⟨false,2806764645347⟩⟩,
        ⟨⟨true,206688893568⟩,⟨true,206463982257⟩⟩,
        ⟨⟨false,17940672578⟩,⟨false,17972421732⟩⟩, ⟨⟨true,1682060442⟩,⟨true,1677940951⟩⟩,
        ⟨⟨false,163806656⟩,⟨false,164326447⟩⟩, ⟨⟨true,16518240⟩,⟨true,16453465⟩⟩,
        ⟨⟨false,1686735⟩,⟨false,1694861⟩⟩, ⟨⟨true,176689⟩,⟨true,175551⟩⟩,
        ⟨⟨false,18435⟩,⟨false,18726⟩⟩, ⟨⟨true,2094⟩,⟨true,1888⟩⟩,
        ⟨⟨false,133⟩,⟨false,326⟩⟩, ⟨⟨true,144⟩,⟨false,50⟩⟩], [
        ⟨⟨false,2815147934747⟩,⟨false,2815760070955⟩⟩,
        ⟨⟨true,207530999341⟩,⟨true,207306005164⟩⟩,
        ⟨⟨false,18022880441⟩,⟨false,18054703761⟩⟩, ⟨⟨true,1690332470⟩,⟨true,1686198871⟩⟩,
        ⟨⟨false,164653308⟩,⟨false,165175238⟩⟩, ⟨⟨true,16606689⟩,⟨true,16541625⟩⟩,
        ⟨⟨false,1696032⟩,⟨false,1704187⟩⟩, ⟨⟨true,177679⟩,⟨true,176541⟩⟩,
        ⟨⟨false,18538⟩,⟨false,18832⟩⟩, ⟨⟨true,2105⟩,⟨true,1901⟩⟩,
        ⟨⟨false,134⟩,⟨false,330⟩⟩, ⟨⟨true,144⟩,⟨false,50⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,3034639308585⟩,⟨false,3035272749537⟩⟩, [
        ⟨⟨false,3025611007037⟩,⟨false,3026251346245⟩⟩,
        ⟨⟨true,203869991043⟩,⟨true,203631190157⟩⟩,
        ⟨⟨false,17992542975⟩,⟨false,18024684851⟩⟩, ⟨⟨true,1680970413⟩,⟨true,1676838282⟩⟩,
        ⟨⟨false,163831256⟩,⟨false,164351491⟩⟩, ⟨⟨true,16517677⟩,⟨true,16452848⟩⟩,
        ⟨⟨false,1686730⟩,⟨false,1694904⟩⟩, ⟨⟨true,176705⟩,⟨true,175519⟩⟩,
        ⟨⟨false,18419⟩,⟨false,18758⟩⟩, ⟨⟨true,2110⟩,⟨true,1856⟩⟩,
        ⟨⟨false,117⟩,⟨false,358⟩⟩, ⟨⟨true,160⟩,⟨false,82⟩⟩], [
        ⟨⟨false,3034639308585⟩,⟨false,3035272749537⟩⟩,
        ⟨⟨true,204711546928⟩,⟨true,204472666462⟩⟩,
        ⟨⟨false,18074763219⟩,⟨false,18106979325⟩⟩, ⟨⟨true,1689242149⟩,⟨true,1685095905⟩⟩,
        ⟨⟨false,164677913⟩,⟨false,165200291⟩⟩, ⟨⟨true,16606126⟩,⟨true,16541007⟩⟩,
        ⟨⟨false,1696027⟩,⟨false,1704230⟩⟩, ⟨⟨true,177695⟩,⟨true,176509⟩⟩,
        ⟨⟨false,18522⟩,⟨false,18864⟩⟩, ⟨⟨true,2121⟩,⟨true,1869⟩⟩,
        ⟨⟨false,118⟩,⟨false,362⟩⟩, ⟨⟨true,160⟩,⟨false,82⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩,
        ⟨⟨true,144⟩,⟨false,96⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,3169484024944⟩,⟨false,3170141518550⟩⟩, [
        ⟨⟨false,3160329491773⟩,⟨false,3160994190589⟩⟩,
        ⟨⟨true,198160953541⟩,⟨true,197913271231⟩⟩,
        ⟨⟨false,18244225780⟩,⟨false,18277042345⟩⟩, ⟨⟨true,1669466483⟩,⟨true,1665287633⟩⟩,
        ⟨⟨false,164374163⟩,⟨false,164897557⟩⟩, ⟨⟨true,16491353⟩,⟨true,16426292⟩⟩,
        ⟨⟨false,1688018⟩,⟨false,1696245⟩⟩, ⟨⟨true,176663⟩,⟨true,175429⟩⟩,
        ⟨⟨false,18403⟩,⟨false,18790⟩⟩, ⟨⟨true,2126⟩,⟨true,1824⟩⟩,
        ⟨⟨false,101⟩,⟨false,390⟩⟩, ⟨⟨true,176⟩,⟨false,114⟩⟩], [
        ⟨⟨false,3169484024944⟩,⟨false,3170141518550⟩⟩,
        ⟨⟨true,198996738413⟩,⟨true,198748984667⟩⟩,
        ⟨⟨false,18326718509⟩,⟨false,18359609154⟩⟩, ⟨⟨true,1677725008⟩,⟨true,1673532007⟩⟩,
        ⟨⟨false,165221478⟩,⟨false,165747013⟩⟩, ⟨⟨true,16579771⟩,⟨true,16514415⟩⟩,
        ⟨⟨false,1697315⟩,⟨false,1705574⟩⟩, ⟨⟨true,177653⟩,⟨true,176419⟩⟩,
        ⟨⟨false,18506⟩,⟨false,18896⟩⟩, ⟨⟨true,2137⟩,⟨true,1837⟩⟩,
        ⟨⟨false,102⟩,⟨false,394⟩⟩, ⟨⟨true,176⟩,⟨false,114⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩,
        ⟨⟨true,160⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,3249901148398⟩,⟨false,3250579634340⟩⟩, [
        ⟨⟨false,3240534664042⟩,⟨false,3241220652684⟩⟩,
        ⟨⟨true,192379125589⟩,⟨true,192125640632⟩⟩,
        ⟨⟨false,18666865224⟩,⟨false,18700433844⟩⟩, ⟨⟨true,1638145944⟩,⟨true,1633890103⟩⟩,
        ⟨⟨false,166725814⟩,⟨false,167257038⟩⟩, ⟨⟨true,16312584⟩,⟨true,16246715⟩⟩,
        ⟨⟨false,1701753⟩,⟨false,1710091⟩⟩, ⟨⟨true,175617⟩,⟨true,174329⟩⟩,
        ⟨⟨false,18463⟩,⟨false,18898⟩⟩, ⟨⟨true,2141⟩,⟨true,1791⟩⟩, ⟨⟨false,85⟩,⟨false,422⟩⟩,
        ⟨⟨true,192⟩,⟨false,146⟩⟩], [
        ⟨⟨false,3249901148398⟩,⟨false,3250579634340⟩⟩,
        ⟨⟨true,193199204184⟩,⟨true,192945656494⟩⟩,
        ⟨⟨false,18750537460⟩,⟨false,18784180163⟩⟩, ⟨⟨true,1646314782⟩,⟨true,1642044724⟩⟩,
        ⟨⟨false,167580025⟩,⟨false,168113407⟩⟩, ⟨⟨true,16400464⟩,⟨true,16334300⟩⟩,
        ⟨⟨false,1711092⟩,⟨false,1719459⟩⟩, ⟨⟨true,176604⟩,⟨true,175316⟩⟩,
        ⟨⟨false,18566⟩,⟨false,19005⟩⟩, ⟨⟨true,2152⟩,⟨true,1804⟩⟩, ⟨⟨false,86⟩,⟨false,426⟩⟩,
        ⟨⟨true,192⟩,⟨false,146⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩, ⟨⟨true,176⟩,⟨false,160⟩⟩,
        ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,3296455599275⟩,⟨false,3297150150068⟩⟩, [
        ⟨⟨false,3286845729319⟩,⟨false,3287547995896⟩⟩,
        ⟨⟨true,187656814791⟩,⟨true,187399498131⟩⟩,
        ⟨⟨false,19151775339⟩,⟨false,19186021215⟩⟩, ⟨⟨true,1588000618⟩,⟨true,1583648224⟩⟩,
        ⟨⟨false,171947580⟩,⟨false,172491462⟩⟩, ⟨⟨true,15765171⟩,⟨true,15697606⟩⟩,
        ⟨⟨false,1759510⟩,⟨false,1768089⟩⟩, ⟨⟨true,169503⟩,⟨true,168146⟩⟩,
        ⟨⟨false,19096⟩,⟨false,19582⟩⟩, ⟨⟨true,2094⟩,⟨true,1696⟩⟩, ⟨⟨false,70⟩,⟨false,455⟩⟩,
        ⟨⟨true,208⟩,⟨false,178⟩⟩], [
        ⟨⟨false,3296455599275⟩,⟨false,3297150150068⟩⟩,
        ⟨⟨true,188451724941⟩,⟨true,188194351531⟩⟩,
        ⟨⟨false,19238068541⟩,⟨false,19272389154⟩⟩, ⟨⟨true,1595894647⟩,⟨true,1591527853⟩⟩,
        ⟨⟨false,172830792⟩,⟨false,173376869⟩⟩, ⟨⟨true,15849973⟩,⟨true,15782105⟩⟩,
        ⟨⟨false,1769176⟩,⟨false,1777788⟩⟩, ⟨⟨true,170457⟩,⟨true,169097⟩⟩,
        ⟨⟨false,19203⟩,⟨false,19693⟩⟩, ⟨⟨true,2105⟩,⟨true,1709⟩⟩, ⟨⟨false,71⟩,⟨false,459⟩⟩,
        ⟨⟨true,208⟩,⟨false,178⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩, ⟨⟨true,192⟩,⟨false,192⟩⟩,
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
    ⟨true, ⟨⟨false,3062955376082⟩,⟨false,3064251079051⟩⟩, [
        ⟨⟨false,3045705942166⟩,⟨false,3047009156079⟩⟩,
        ⟨⟨true,322875178652⟩,⟨true,322517873992⟩⟩,
        ⟨⟨false,34360322816⟩,⟨false,34423263077⟩⟩, ⟨⟨true,3691757364⟩,⟨true,3682184378⟩⟩,
        ⟨⟨false,396819536⟩,⟨false,398173608⟩⟩, ⟨⟨true,43177237⟩,⟨true,42993643⟩⟩,
        ⟨⟨false,4681828⟩,⟨false,4706086⟩⟩, ⟨⟨true,515434⟩,⟨true,512261⟩⟩,
        ⟨⟨false,56286⟩,⟨false,56722⟩⟩, ⟨⟨true,6282⟩,⟨true,6195⟩⟩,
        ⟨⟨false,663⟩,⟨false,719⟩⟩, ⟨⟨true,102⟩,⟨true,54⟩⟩], [
        ⟨⟨false,3062955376082⟩,⟨false,3064251079051⟩⟩,
        ⟨⟨true,324724367733⟩,⟨true,324366446778⟩⟩,
        ⟨⟨false,34559544898⟩,⟨false,34622713099⟩⟩, ⟨⟨true,3713385977⟩,⟨true,3703769879⟩⟩,
        ⟨⟨false,399170188⟩,⟨false,400531060⟩⟩, ⟨⟨true,43435435⟩,⟨true,43250856⟩⟩,
        ⟨⟨false,4710102⟩,⟨false,4734490⟩⟩, ⟨⟨true,518568⟩,⟨true,515380⟩⟩,
        ⟨⟨false,56632⟩,⟨false,57070⟩⟩, ⟨⟨true,6324⟩,⟨true,6232⟩⟩,
        ⟨⟨false,667⟩,⟨false,723⟩⟩, ⟨⟨true,102⟩,⟨true,54⟩⟩, ⟨⟨true,13⟩,⟨false,37⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,4675877853095⟩,⟨false,4677741243361⟩⟩, [
        ⟨⟨false,4653815182922⟩,⟨false,4655689819869⟩⟩,
        ⟨⟨true,446537557309⟩,⟨true,446019735030⟩⟩,
        ⟨⟨false,43956904723⟩,⟨false,44042134900⟩⟩, ⟨⟨true,4448290731⟩,⟨true,4436136436⟩⟩,
        ⟨⟨false,456663323⟩,⟨false,458292889⟩⟩, ⟨⟨true,48000363⟩,⟨true,47788629⟩⟩,
        ⟨⟨false,5069334⟩,⟨false,5096411⟩⟩, ⟨⟨true,547287⟩,⟨true,543807⟩⟩,
        ⟨⟨false,58857⟩,⟨false,59355⟩⟩, ⟨⟨true,6522⟩,⟨true,6385⟩⟩,
        ⟨⟨false,659⟩,⟨false,764⟩⟩, ⟨⟨true,134⟩,⟨true,38⟩⟩], [
        ⟨⟨false,4675877853095⟩,⟨false,4677741243361⟩⟩,
        ⟨⟨true,448765032301⟩,⟨true,448246467628⟩⟩,
        ⟨⟨false,44186143473⟩,⟨false,44271647043⟩⟩, ⟨⟨true,4472331168⟩,⟨true,4460127099⟩⟩,
        ⟨⟨false,459208360⟩,⟨false,460845521⟩⟩, ⟨⟨true,48274483⟩,⟨true,48061673⟩⟩,
        ⟨⟨false,5098906⟩,⟨false,5126128⟩⟩, ⟨⟨true,550529⟩,⟨true,547034⟩⟩,
        ⟨⟨false,59211⟩,⟨false,59714⟩⟩, ⟨⟨true,6564⟩,⟨true,6422⟩⟩,
        ⟨⟨false,663⟩,⟨false,768⟩⟩, ⟨⟨true,134⟩,⟨true,38⟩⟩, ⟨⟨true,29⟩,⟨false,69⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,5497567795458⟩,⟨false,5499662601685⟩⟩, [
        ⟨⟨false,5474549956349⟩,⟨false,5476657331959⟩⟩,
        ⟨⟨true,485537454051⟩,⟨true,484948563229⟩⟩,
        ⟨⟨false,45861316060⟩,⟨false,45953283602⟩⟩, ⟨⟨true,4544515717⟩,⟨true,4531843367⟩⟩,
        ⟨⟨false,461584531⟩,⟨false,463250813⟩⟩, ⟨⟨true,48260823⟩,⟨true,48046560⟩⟩,
        ⟨⟨false,5083053⟩,⟨false,5110330⟩⟩, ⟨⟨true,548060⟩,⟨true,544527⟩⟩,
        ⟨⟨false,58877⟩,⟨false,59423⟩⟩, ⟨⟨true,6554⟩,⟨true,6369⟩⟩,
        ⟨⟨false,643⟩,⟨false,796⟩⟩, ⟨⟨true,166⟩,⟨true,22⟩⟩], [
        ⟨⟨false,5497567795458⟩,⟨false,5499662601685⟩⟩,
        ⟨⟨true,487812957525⟩,⟨true,487223297981⟩⟩,
        ⟨⟨false,46093023094⟩,⟨false,46185270467⟩⟩, ⟨⟨true,4568686161⟩,⟨true,4555963404⟩⟩,
        ⟨⟨false,464136459⟩,⟨false,465810382⟩⟩, ⟨⟨true,48535317⟩,⟨true,48319973⟩⟩,
        ⟨⟨false,5112647⟩,⟨false,5140070⟩⟩, ⟨⟨true,551305⟩,⟨true,547755⟩⟩,
        ⟨⟨false,59231⟩,⟨false,59782⟩⟩, ⟨⟨true,6596⟩,⟨true,6406⟩⟩,
        ⟨⟨false,647⟩,⟨false,800⟩⟩, ⟨⟨true,166⟩,⟨true,22⟩⟩, ⟨⟨true,45⟩,⟨false,101⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,5902538879665⟩,⟨false,5904719556045⟩⟩, [
        ⟨⟨false,5879441977890⟩,⟨false,5881635426931⟩⟩,
        ⟨⟨true,492772927069⟩,⟨true,492152645535⟩⟩,
        ⟨⟨false,46018539684⟩,⟨false,46111856207⟩⟩, ⟨⟨true,4548333021⟩,⟨true,4535610820⟩⟩,
        ⟨⟨false,461679640⟩,⟨false,463347732⟩⟩, ⟨⟨true,48263389⟩,⟨true,48049025⟩⟩,
        ⟨⟨false,5083100⟩,⟨false,5110425⟩⟩, ⟨⟨true,548092⟩,⟨true,544511⟩⟩,
        ⟨⟨false,58861⟩,⟨false,59455⟩⟩, ⟨⟨true,6586⟩,⟨true,6353⟩⟩,
        ⟨⟨false,627⟩,⟨false,828⟩⟩, ⟨⟨true,198⟩,⟨true,6⟩⟩], [
        ⟨⟨false,5902538879665⟩,⟨false,5904719556045⟩⟩,
        ⟨⟨true,495050329486⟩,⟨true,494429274324⟩⟩,
        ⟨⟨false,46250294540⟩,⟨false,46343891277⟩⟩, ⟨⟨true,4572504733⟩,⟨true,4559732100⟩⟩,
        ⟨⟨false,464231602⟩,⟨false,465907335⟩⟩, ⟨⟨true,48537883⟩,⟨true,48322439⟩⟩,
        ⟨⟨false,5112694⟩,⟨false,5140165⟩⟩, ⟨⟨true,551337⟩,⟨true,547739⟩⟩,
        ⟨⟨false,59215⟩,⟨false,59814⟩⟩, ⟨⟨true,6628⟩,⟨true,6390⟩⟩,
        ⟨⟨false,631⟩,⟨false,832⟩⟩, ⟨⟨true,198⟩,⟨true,6⟩⟩, ⟨⟨true,61⟩,⟨false,133⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,6095622415844⟩,⟨false,6097845224860⟩⟩, [
        ⟨⟨false,6072504310761⟩,⟨false,6074740008789⟩⟩,
        ⟨⟨true,490448140448⟩,⟨true,489813777484⟩⟩,
        ⟨⟨false,46060652100⟩,⟨false,46154314385⟩⟩, ⟨⟨true,4547454334⟩,⟨true,4534721414⟩⟩,
        ⟨⟨false,461699427⟩,⟨false,463367897⟩⟩, ⟨⟨true,48262941⟩,⟨true,48048524⟩⟩,
        ⟨⟨false,5083092⟩,⟨false,5110465⟩⟩, ⟨⟨true,548109⟩,⟨true,544480⟩⟩,
        ⟨⟨false,58845⟩,⟨false,59487⟩⟩, ⟨⟨true,6603⟩,⟨true,6322⟩⟩,
        ⟨⟨false,611⟩,⟨false,860⟩⟩, ⟨⟨true,215⟩,⟨false,25⟩⟩], [
        ⟨⟨false,6095622415844⟩,⟨false,6097845224860⟩⟩,
        ⟨⟨true,492725099467⟩,⟨true,492089965514⟩⟩,
        ⟨⟨false,46292416943⟩,⟨false,46386359449⟩⟩, ⟨⟨true,4571625809⟩,⟨true,4558842457⟩⟩,
        ⟨⟨false,464251396⟩,⟨false,465927506⟩⟩, ⟨⟨true,48537435⟩,⟨true,48321938⟩⟩,
        ⟨⟨false,5112686⟩,⟨false,5140205⟩⟩, ⟨⟨true,551354⟩,⟨true,547708⟩⟩,
        ⟨⟨false,59199⟩,⟨false,59846⟩⟩, ⟨⟨true,6645⟩,⟨true,6359⟩⟩,
        ⟨⟨false,615⟩,⟨false,864⟩⟩, ⟨⟨true,215⟩,⟨false,25⟩⟩, ⟨⟨true,77⟩,⟨false,165⟩⟩,
        ⟨⟨true,145⟩,⟨false,95⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,6184679169454⟩,⟨false,6186930638204⟩⟩, [
        ⟨⟨false,6161478191362⟩,⟨false,6163742780693⟩⟩,
        ⟨⟨true,486691992292⟩,⟨true,486051132357⟩⟩,
        ⟨⟨false,46225822359⟩,⟨false,46319994106⟩⟩, ⟨⟨true,4539908060⟩,⟨true,4527142668⟩⟩,
        ⟨⟨false,462056137⟩,⟨false,463726771⟩⟩, ⟨⟨true,48245586⟩,⟨true,48030999⟩⟩,
        ⟨⟨false,5083936⟩,⟨false,5111364⟩⟩, ⟨⟨true,548088⟩,⟨true,544410⟩⟩,
        ⟨⟨false,58829⟩,⟨false,59519⟩⟩, ⟨⟨true,6619⟩,⟨true,6290⟩⟩,
        ⟨⟨false,595⟩,⟨false,892⟩⟩, ⟨⟨true,231⟩,⟨false,57⟩⟩], [
        ⟨⟨false,6184679169454⟩,⟨false,6186930638204⟩⟩,
        ⟨⟨true,488965165408⟩,⟨true,488323539427⟩⟩,
        ⟨⟨false,46457766254⟩,⟨false,46552218129⟩⟩, ⟨⟨true,4564070815⟩,⟨true,4551254979⟩⟩,
        ⟨⟨false,464608543⟩,⟨false,466286819⟩⟩, ⟨⟨true,48520056⟩,⟨true,48304392⟩⟩,
        ⟨⟨false,5113531⟩,⟨false,5141106⟩⟩, ⟨⟨true,551332⟩,⟨true,547638⟩⟩,
        ⟨⟨false,59183⟩,⟨false,59878⟩⟩, ⟨⟨true,6661⟩,⟨true,6327⟩⟩,
        ⟨⟨false,599⟩,⟨false,896⟩⟩, ⟨⟨true,231⟩,⟨false,57⟩⟩, ⟨⟨true,93⟩,⟨false,197⟩⟩,
        ⟨⟨true,161⟩,⟨false,127⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,6224417489800⟩,⟨false,6226685939777⟩⟩, [
        ⟨⟨false,6201110110325⟩,⟨false,6203391843983⟩⟩,
        ⟨⟨true,483812760917⟩,⟨true,483168794972⟩⟩,
        ⟨⟨false,46437950089⟩,⟨false,46532543758⟩⟩, ⟨⟨true,4524057728⟩,⟨true,4511248041⟩⟩,
        ⟨⟨false,463256845⟩,⟨false,464931752⟩⟩, ⟨⟨true,48153452⟩,⟨true,47938413⟩⟩,
        ⟨⟨false,5091073⟩,⟨false,5118587⟩⟩, ⟨⟨true,547549⟩,⟨true,543821⟩⟩,
        ⟨⟨false,58849⟩,⟨false,59587⟩⟩, ⟨⟨true,6635⟩,⟨true,6258⟩⟩,
        ⟨⟨false,579⟩,⟨false,924⟩⟩, ⟨⟨true,247⟩,⟨false,89⟩⟩], [
        ⟨⟨false,6224417489800⟩,⟨false,6226685939777⟩⟩,
        ⟨⟨true,486077983844⟩,⟨true,485433256649⟩⟩,
        ⟨⟨false,46670496247⟩,⟨false,46765370157⟩⟩, ⟨⟨true,4548174252⟩,⟨true,4535314082⟩⟩,
        ⟨⟨false,465812842⟩,⟨false,467495398⟩⟩, ⟨⟨true,48427639⟩,⟨true,48211523⟩⟩,
        ⟨⟨false,5120693⟩,⟨false,5148351⟩⟩, ⟨⟨true,550791⟩,⟨true,547047⟩⟩,
        ⟨⟨false,59203⟩,⟨false,59946⟩⟩, ⟨⟨true,6677⟩,⟨true,6295⟩⟩,
        ⟨⟨false,583⟩,⟨false,928⟩⟩, ⟨⟨true,247⟩,⟨false,89⟩⟩, ⟨⟨true,109⟩,⟨false,229⟩⟩,
        ⟨⟨true,177⟩,⟨false,159⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,6241571793009⟩,⟨false,6243849416224⟩⟩, [
        ⟨⟨false,6218172317178⟩,⟨false,6220463306441⟩⟩,
        ⟨⟨true,482049730391⟩,⟨true,481404066020⟩⟩,
        ⟨⟨false,46621411381⟩,⟨false,46716285150⟩⟩, ⟨⟨true,4504830485⟩,⟨true,4491979265⟩⟩,
        ⟨⟨false,465286338⟩,⟨false,466966827⟩⟩, ⟨⟨true,47937732⟩,⟨true,47721958⟩⟩,
        ⟨⟨false,5114141⟩,⟨false,5141787⟩⟩, ⟨⟨true,545084⟩,⟨true,541301⟩⟩,
        ⟨⟨false,59096⟩,⟨false,59882⟩⟩, ⟨⟨true,6631⟩,⟨true,6206⟩⟩,
        ⟨⟨false,563⟩,⟨false,956⟩⟩, ⟨⟨true,263⟩,⟨false,121⟩⟩], [
        ⟨⟨false,6241571793009⟩,⟨false,6243849416224⟩⟩,
        ⟨⟨true,484305300486⟩,⟨true,483658878404⟩⟩,
        ⟨⟨false,46854976384⟩,⟨false,46950130782⟩⟩, ⟨⟨true,4528838700⟩,⟨true,4515936902⟩⟩,
        ⟨⟨false,467853928⟩,⟨false,469542086⟩⟩, ⟨⟨true,48210669⟩,⟨true,47993816⟩⟩,
        ⟨⟨false,5143899⟩,⟨false,5171688⟩⟩, ⟨⟨true,548313⟩,⟨true,544510⟩⟩,
        ⟨⟨false,59450⟩,⟨false,60242⟩⟩, ⟨⟨true,6673⟩,⟨true,6243⟩⟩,
        ⟨⟨false,567⟩,⟨false,960⟩⟩, ⟨⟨true,263⟩,⟨false,121⟩⟩, ⟨⟨true,125⟩,⟨false,261⟩⟩,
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
        (hz : (⟨⟨true,740055903311⟩,⟨true,729483676120⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 2 bands d0 d1 θ :=
    enclose (p := 2) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,740055903311⟩,⟨true,729483676120⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA112) (ab := accB112)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z17B0
