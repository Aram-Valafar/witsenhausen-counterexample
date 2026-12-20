import Discharge.CalEarly.P2Z2D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z2B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P2Z2D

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

private def midA : Iv := ⟨⟨false,14547609262230⟩,⟨false,14549689812756⟩⟩
private def halfA : Iv := ⟨⟨false,3793412286605⟩,⟨false,3793460559569⟩⟩
private def midB : Iv := ⟨⟨false,22345624975460⟩,⟨false,22347822179901⟩⟩
private def halfB : Iv := ⟨⟨false,4004603426619⟩,⟨false,4004671807580⟩⟩
private def midDiff : Iv := ⟨⟨true,7798132367147⟩,⟨true,7798015713228⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3883661024349⟩,⟨true,3883601702675⟩⟩,
    ⟨⟨false,129375996060⟩,⟨false,129376433560⟩⟩, ⟨⟨false,811898221⟩,⟨false,811996413⟩⟩,
    ⟨⟨true,15787563⟩,⟨true,15786524⟩⟩, ⟨⟨true,769193⟩,⟨true,769124⟩⟩,
    ⟨⟨false,15107⟩,⟨false,15114⟩⟩, ⟨⟨false,808⟩,⟨false,812⟩⟩, ⟨⟨true,10⟩,⟨true,8⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3883597990409⟩,⟨false,3883664769180⟩⟩,
    ⟨⟨false,131895445220⟩,⟨false,131896449536⟩⟩, ⟨⟨false,1164634342⟩,⟨false,1164732320⟩⟩,
    ⟨⟨true,13632886⟩,⟨true,13632737⟩⟩, ⟨⟨true,1033482⟩,⟨true,1033382⟩⟩,
    ⟨⟨false,11014⟩,⟨false,11019⟩⟩, ⟨⟨false,1330⟩,⟨false,1334⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1136411675844⟩,⟨false,1136732332317⟩⟩, [
        ⟨⟨false,1130309552038⟩,⟨false,1130633793755⟩⟩,
        ⟨⟨true,116959201730⟩,⟨true,116856581336⟩⟩,
        ⟨⟨false,12157842355⟩,⟨false,12176250695⟩⟩, ⟨⟨true,1275500622⟩,⟨true,1272707499⟩⟩,
        ⟨⟨false,134021535⟩,⟨false,134412876⟩⟩, ⟨⟨true,14245797⟩,⟨true,14193394⟩⟩,
        ⟨⟨false,1511273⟩,⟨false,1518111⟩⟩, ⟨⟨true,162631⟩,⟨true,161728⟩⟩,
        ⟨⟨false,17377⟩,⟨false,17522⟩⟩, ⟨⟨true,1915⟩,⟨true,1856⟩⟩,
        ⟨⟨false,179⟩,⟨false,228⟩⟩, ⟨⟨true,48⟩,⟨false,2⟩⟩], [
        ⟨⟨false,1136411675844⟩,⟨false,1136732332317⟩⟩,
        ⟨⟨true,117598065425⟩,⟨true,117495382854⟩⟩,
        ⟨⟨false,12225112882⟩,⟨false,12243576684⟩⟩, ⟨⟨true,1282636406⟩,⟨true,1279831923⟩⟩,
        ⟨⟨false,134780152⟩,⟨false,135173320⟩⟩, ⟨⟨true,14327255⟩,⟨true,14274584⟩⟩,
        ⟨⟨false,1520001⟩,⟨false,1526883⟩⟩, ⟨⟨true,163581⟩,⟨true,162671⟩⟩,
        ⟨⟨false,17480⟩,⟨false,17623⟩⟩, ⟨⟨true,1924⟩,⟨true,1867⟩⟩,
        ⟨⟨false,180⟩,⟨false,229⟩⟩, ⟨⟨true,48⟩,⟨false,2⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1924275795124⟩,⟨false,1924768544925⟩⟩, [
        ⟨⟨false,1915953292180⟩,⟨false,1916451703290⟩⟩,
        ⟨⟨true,175640330384⟩,⟨true,175476292308⟩⟩,
        ⟨⟨false,16585643025⟩,⟨false,16612705424⟩⟩, ⟨⟨true,1614862822⟩,⟨true,1611074690⟩⟩,
        ⟨⟨false,160162752⟩,⟨false,160658832⟩⟩, ⟨⟨true,16296429⟩,⟨true,16233485⟩⟩,
        ⟨⟨false,1671953⟩,⟨false,1679846⟩⟩, ⟨⟨true,175510⟩,⟨true,174477⟩⟩,
        ⟨⟨false,18376⟩,⟨false,18577⟩⟩, ⟨⟨true,2022⟩,⟨true,1914⟩⟩,
        ⟨⟨false,165⟩,⟨false,262⟩⟩, ⟨⟨true,80⟩,⟨false,18⟩⟩], [
        ⟨⟨false,1924275795124⟩,⟨false,1924768544925⟩⟩,
        ⟨⟨true,176448887898⟩,⟨true,176284776356⟩⟩,
        ⟨⟨false,16666023033⟩,⟨false,16693155838⟩⟩, ⟨⟨true,1623024058⟩,⟨true,1619222227⟩⟩,
        ⟨⟨false,161001961⟩,⟨false,161500150⟩⟩, ⟨⟨true,16384320⟩,⟨true,16321079⟩⟩,
        ⟨⟨false,1681196⟩,⟨false,1689134⟩⟩, ⟨⟨true,176502⟩,⟨true,175459⟩⟩,
        ⟨⟨false,18482⟩,⟨false,18682⟩⟩, ⟨⟨true,2031⟩,⟨true,1925⟩⟩,
        ⟨⟨false,166⟩,⟨false,263⟩⟩, ⟨⟨true,80⟩,⟨false,18⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2454518485467⟩,⟨false,2455093571408⟩⟩, [
        ⟨⟨false,2445624089660⟩,⟨false,2446205733735⟩⟩,
        ⟨⟨true,199854621649⟩,⟨true,199653829656⟩⟩,
        ⟨⟨false,17726093684⟩,⟨false,17756649477⟩⟩, ⟨⟨true,1670502008⟩,⟨true,1666449536⟩⟩,
        ⟨⟨false,162919078⟩,⟨false,163433519⟩⟩, ⟨⟨true,16437762⟩,⟨true,16373567⟩⟩,
        ⟨⟨false,1679178⟩,⟨false,1687189⟩⟩, ⟨⟨true,175917⟩,⟨true,174835⟩⟩,
        ⟨⟨false,18375⟩,⟨false,18625⟩⟩, ⟨⟨true,2054⟩,⟨true,1898⟩⟩,
        ⟨⟨false,149⟩,⟨false,294⟩⟩, ⟨⟨true,112⟩,⟨false,34⟩⟩], [
        ⟨⟨false,2454518485467⟩,⟨false,2455093571408⟩⟩,
        ⟨⟨true,200690953264⟩,⟨true,200490081731⟩⟩,
        ⟨⟨false,17807855873⟩,⟨false,17838485030⟩⟩, ⟨⟨true,1678733792⟩,⟨true,1674667325⟩⟩,
        ⟨⟨false,163761922⟩,⟨false,164278493⟩⟩, ⟨⟨true,16525845⟩,⟨true,16461350⟩⟩,
        ⟨⟨false,1688432⟩,⟨false,1696488⟩⟩, ⟨⟨true,176909⟩,⟨true,175817⟩⟩,
        ⟨⟨false,18481⟩,⟨false,18730⟩⟩, ⟨⟨true,2063⟩,⟨true,1909⟩⟩,
        ⟨⟨false,150⟩,⟨false,295⟩⟩, ⟨⟨true,112⟩,⟨false,34⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2800940715821⟩,⟨false,2801547920399⟩⟩, [
        ⟨⟨false,2791986736474⟩,⟨false,2792600663798⟩⟩,
        ⟨⟨true,205587418942⟩,⟨true,205364347496⟩⟩,
        ⟨⟨false,17844613948⟩,⟨false,17876100768⟩⟩, ⟨⟨true,1673260583⟩,⟨true,1669174880⟩⟩,
        ⟨⟨false,162985385⟩,⟨false,163501003⟩⟩, ⟨⟨true,16439494⟩,⟨true,16375222⟩⟩,
        ⟨⟨false,1679201⟩,⟨false,1687260⟩⟩, ⟨⟨true,175949⟩,⟨true,174819⟩⟩,
        ⟨⟨false,18359⟩,⟨false,18657⟩⟩, ⟨⟨true,2086⟩,⟨true,1882⟩⟩,
        ⟨⟨false,133⟩,⟨false,326⟩⟩, ⟨⟨true,144⟩,⟨false,50⟩⟩], [
        ⟨⟨false,2800940715821⟩,⟨false,2801547920399⟩⟩,
        ⟨⟨true,206425123226⟩,⟨true,206201969269⟩⟩,
        ⟨⟨false,17926409470⟩,⟨false,17957969894⟩⟩, ⟨⟨true,1681493215⟩,⟨true,1677393513⟩⟩,
        ⟨⟨false,163828248⟩,⟨false,164346000⟩⟩, ⟨⟨true,16527577⟩,⟨true,16463005⟩⟩,
        ⟨⟨false,1688455⟩,⟨false,1696559⟩⟩, ⟨⟨true,176941⟩,⟨true,175801⟩⟩,
        ⟨⟨false,18465⟩,⟨false,18762⟩⟩, ⟨⟨true,2095⟩,⟨true,1893⟩⟩,
        ⟨⟨false,134⟩,⟨false,327⟩⟩, ⟨⟨true,144⟩,⟨false,50⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,3020640791197⟩,⟨false,3021269182716⟩⟩, [
        ⟨⟨false,3011660828149⟩,⟨false,3012296058861⟩⟩,
        ⟨⟨true,202776310292⟩,⟨true,202539379777⟩⟩,
        ⟨⟨false,17896263119⟩,⟨false,17928141252⟩⟩, ⟨⟨true,1672177093⟩,⟨true,1668078814⟩⟩,
        ⟨⟨false,163009793⟩,⟨false,163525854⟩⟩, ⟨⟨true,16438936⟩,⟨true,16374609⟩⟩,
        ⟨⟨false,1679196⟩,⟨false,1687303⟩⟩, ⟨⟨true,175965⟩,⟨true,174787⟩⟩,
        ⟨⟨false,18343⟩,⟨false,18689⟩⟩, ⟨⟨true,2102⟩,⟨true,1850⟩⟩,
        ⟨⟨false,117⟩,⟨false,358⟩⟩, ⟨⟨true,160⟩,⟨false,82⟩⟩], [
        ⟨⟨false,3020640791197⟩,⟨false,3021269182716⟩⟩,
        ⟨⟨true,203613467982⟩,⟨true,203376458230⟩⟩,
        ⟨⟨false,17978070928⟩,⟨false,18010022722⟩⟩, ⟨⟨true,1680409433⟩,⟨true,1676297154⟩⟩,
        ⟨⟨false,163852662⟩,⟨false,164370857⟩⟩, ⟨⟨true,16527019⟩,⟨true,16462392⟩⟩,
        ⟨⟨false,1688450⟩,⟨false,1696602⟩⟩, ⟨⟨true,176957⟩,⟨true,175769⟩⟩,
        ⟨⟨false,18449⟩,⟨false,18794⟩⟩, ⟨⟨true,2111⟩,⟨true,1861⟩⟩,
        ⟨⟨false,118⟩,⟨false,359⟩⟩, ⟨⟨true,160⟩,⟨false,82⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩,
        ⟨⟨true,144⟩,⟨false,96⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,3155893372148⟩,⟨false,3156545797517⟩⟩, [
        ⟨⟨false,3146787089369⟩,⟨false,3147446660328⟩⟩,
        ⟨⟨true,197056876669⟩,⟨true,196811062491⟩⟩,
        ⟨⟨false,18148123341⟩,⟨false,18180675239⟩⟩, ⟨⟨true,1660677128⟩,⟨true,1656532191⟩⟩,
        ⟨⟨false,163551971⟩,⟨false,164071180⟩⟩, ⟨⟨true,16412675⟩,⟨true,16348114⟩⟩,
        ⟨⟨false,1680478⟩,⟨false,1688641⟩⟩, ⟨⟨true,175923⟩,⟨true,174697⟩⟩,
        ⟨⟨false,18327⟩,⟨false,18721⟩⟩, ⟨⟨true,2118⟩,⟨true,1818⟩⟩,
        ⟨⟨false,101⟩,⟨false,390⟩⟩, ⟨⟨true,176⟩,⟨false,114⟩⟩], [
        ⟨⟨false,3155893372148⟩,⟨false,3156545797517⟩⟩,
        ⟨⟨true,197888265349⟩,⟨true,197642380080⟩⟩,
        ⟨⟨false,18230203266⟩,⟨false,18262828670⟩⟩, ⟨⟨true,1668896285⟩,⟨true,1664737317⟩⟩,
        ⟨⟨false,164395495⟩,⟨false,164916839⟩⟩, ⟨⟨true,16500723⟩,⟨true,16435863⟩⟩,
        ⟨⟨false,1689736⟩,⟨false,1697942⟩⟩, ⟨⟨true,176915⟩,⟨true,175679⟩⟩,
        ⟨⟨false,18433⟩,⟨false,18826⟩⟩, ⟨⟨true,2127⟩,⟨true,1829⟩⟩,
        ⟨⟨false,102⟩,⟨false,391⟩⟩, ⟨⟨true,176⟩,⟨false,114⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩,
        ⟨⟨true,160⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,3236722578660⟩,⟨false,3237396045418⟩⟩, [
        ⟨⟨false,3227403579040⟩,⟨false,3228084489142⟩⟩,
        ⟨⟨true,191249821176⟩,⟨true,190998187774⟩⟩,
        ⟨⟨false,18572292003⟩,⟨false,18605597054⟩⟩, ⟨⟨true,1629266072⟩,⟨true,1625044092⟩⟩,
        ⟨⟨false,165908735⟩,⟨false,166435781⟩⟩, ⟨⟨true,16233642⟩,⟨true,16168275⟩⟩,
        ⟨⟨false,1694225⟩,⟨false,1702496⟩⟩, ⟨⟨true,174876⟩,⟨true,173595⟩⟩,
        ⟨⟨false,18387⟩,⟨false,18829⟩⟩, ⟨⟨true,2133⟩,⟨true,1785⟩⟩, ⟨⟨false,85⟩,⟨false,422⟩⟩,
        ⟨⟨true,192⟩,⟨false,146⟩⟩], [
        ⟨⟨false,3236722578660⟩,⟨false,3237396045418⟩⟩,
        ⟨⟨true,192065458267⟩,⟨true,191813762490⟩⟩,
        ⟨⟨false,18655554001⟩,⟨false,18688932550⟩⟩, ⟨⟨true,1637395411⟩,⟨true,1633159330⟩⟩,
        ⟨⟨false,166759163⟩,⟨false,167288357⟩⟩, ⟨⟨true,16321154⟩,⟨true,16255487⟩⟩,
        ⟨⟨false,1703524⟩,⟨false,1711841⟩⟩, ⟨⟨true,175866⟩,⟨true,174577⟩⟩,
        ⟨⟨false,18493⟩,⟨false,18934⟩⟩, ⟨⟨true,2142⟩,⟨true,1796⟩⟩, ⟨⟨false,86⟩,⟨false,423⟩⟩,
        ⟨⟨true,192⟩,⟨false,146⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩, ⟨⟨true,176⟩,⟨false,160⟩⟩,
        ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,3283614542328⟩,⟨false,3284304154324⟩⟩, [
        ⟨⟨false,3274050676501⟩,⟨false,3274747945587⟩⟩,
        ⟨⟨true,186496018979⟩,⟨true,186240533196⟩⟩,
        ⟨⟨false,19060154776⟩,⟨false,19094139927⟩⟩, ⟨⟨true,1578844139⟩,⟨true,1574525291⟩⟩,
        ⟨⟨false,171156345⟩,⟨false,171696077⟩⟩, ⟨⟨true,15683829⟩,⟨true,15616759⟩⟩,
        ⟨⟨false,1752200⟩,⟨false,1760715⟩⟩, ⟨⟨true,168743⟩,⟨true,167391⟩⟩,
        ⟨⟨false,19021⟩,⟨false,19514⟩⟩, ⟨⟨true,2086⟩,⟨true,1690⟩⟩, ⟨⟨false,70⟩,⟨false,455⟩⟩,
        ⟨⟨true,208⟩,⟨false,178⟩⟩], [
        ⟨⟨false,3283614542328⟩,⟨false,3284304154324⟩⟩,
        ⟨⟨true,187286348937⟩,⟨true,187030806775⟩⟩,
        ⟨⟨false,19146050700⟩,⟨false,19180109999⟩⟩, ⟨⟨true,1586697464⟩,⟨true,1582364336⟩⟩,
        ⟨⟨false,172035884⟩,⟨false,172577803⟩⟩, ⟨⟨true,15768251⟩,⟨true,15700876⟩⟩,
        ⟨⟨false,1761830⟩,⟨false,1770391⟩⟩, ⟨⟨true,169696⟩,⟨true,168338⟩⟩,
        ⟨⟨false,19133⟩,⟨false,19623⟩⟩, ⟨⟨true,2095⟩,⟨true,1700⟩⟩, ⟨⟨false,71⟩,⟨false,456⟩⟩,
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
    ⟨true, ⟨⟨false,3036861534990⟩,⟨false,3038143080204⟩⟩, [
        ⟨⟨false,3019784645360⟩,⟨false,3021074271491⟩⟩,
        ⟨⟨true,319885264886⟩,⟨true,319525815430⟩⟩,
        ⟨⟨false,34015531672⟩,⟨false,34079025848⟩⟩, ⟨⟨true,3652140014⟩,⟨true,3642479087⟩⟩,
        ⟨⟨false,392246993⟩,⟨false,393612919⟩⟩, ⟨⟨true,42651831⟩,⟨true,42466766⟩⟩,
        ⟨⟨false,4621067⟩,⟨false,4645491⟩⟩, ⟨⟨true,508435⟩,⟨true,505245⟩⟩,
        ⟨⟨false,55476⟩,⟨false,55912⟩⟩, ⟨⟨true,6192⟩,⟨true,6101⟩⟩,
        ⟨⟨false,653⟩,⟨false,708⟩⟩, ⟨⟨true,102⟩,⟨true,52⟩⟩], [
        ⟨⟨false,3036861534990⟩,⟨false,3038143080204⟩⟩,
        ⟨⟨true,321714535943⟩,⟨true,321354513005⟩⟩,
        ⟨⟨false,34212464338⟩,⟨false,34276183448⟩⟩, ⟨⟨true,3673504585⟩,⟨true,3663800735⟩⟩,
        ⟨⟨false,394567207⟩,⟨false,395939927⟩⟩, ⟨⟨true,42906512⟩,⟨true,42720469⟩⟩,
        ⟨⟨false,4648931⟩,⟨false,4673494⟩⟩, ⟨⟨true,511526⟩,⟨true,508319⟩⟩,
        ⟨⟨false,55814⟩,⟨false,56257⟩⟩, ⟨⟨true,6229⟩,⟨true,6139⟩⟩,
        ⟨⟨false,659⟩,⟨false,711⟩⟩, ⟨⟨true,102⟩,⟨true,52⟩⟩, ⟨⟨true,13⟩,⟨false,37⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,4639824598770⟩,⟨false,4641668587733⟩⟩, [
        ⟨⟨false,4617973488107⟩,⟨false,4619829510374⟩⟩,
        ⟨⟨true,442663680401⟩,⟨true,442141926829⟩⟩,
        ⟨⟨false,43533877059⟩,⟨false,43619940434⟩⟩, ⟨⟨true,4401834034⟩,⟨true,4389561120⟩⟩,
        ⟨⟨false,451489231⟩,⟨false,453133582⟩⟩, ⟨⟨true,47422597⟩,⟨true,47209128⟩⟩,
        ⟨⟨false,5003964⟩,⟨false,5031236⟩⟩, ⟨⟨true,539887⟩,⟨true,536388⟩⟩,
        ⟨⟨false,58011⟩,⟨false,58512⟩⟩, ⟨⟨true,6429⟩,⟨true,6289⟩⟩,
        ⟨⟨false,648⟩,⟨false,753⟩⟩, ⟨⟨true,134⟩,⟨true,36⟩⟩], [
        ⟨⟨false,4639824598770⟩,⟨false,4641668587733⟩⟩,
        ⟨⟨true,444867797886⟩,⟨true,444345355852⟩⟩,
        ⟨⟨false,43760526032⟩,⟨false,43846859283⟩⟩, ⟨⟨true,4425584118⟩,⟨true,4413261642⟩⟩,
        ⟨⟨false,454001523⟩,⟨false,455653471⟩⟩, ⟨⟨true,47692993⟩,⟨true,47478464⟩⟩,
        ⟨⟨false,5033111⟩,⟨false,5060533⟩⟩, ⟨⟨true,543085⟩,⟨true,539568⟩⟩,
        ⟨⟨false,58358⟩,⟨false,58866⟩⟩, ⟨⟨true,6467⟩,⟨true,6328⟩⟩,
        ⟨⟨false,655⟩,⟨false,756⟩⟩, ⟨⟨true,134⟩,⟨true,36⟩⟩, ⟨⟨true,29⟩,⟨false,69⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,5458398146787⟩,⟨false,5460471738352⟩⟩, [
        ⟨⟨false,5435598236811⟩,⟨false,5437685253388⟩⟩,
        ⟨⟨true,481457938764⟩,⟨true,480863943791⟩⟩,
        ⟨⟨false,45425439569⟩,⟨false,45518344523⟩⟩, ⟨⟨true,4497289877⟩,⟨true,4484492027⟩⟩,
        ⟨⟨false,456364115⟩,⟨false,458045584⟩⟩, ⟨⟨true,47680323⟩,⟨true,47464304⟩⟩,
        ⟨⟨false,5017521⟩,⟨false,5044994⟩⟩, ⟨⟨true,540651⟩,⟨true,537097⟩⟩,
        ⟨⟨false,58030⟩,⟨false,58580⟩⟩, ⟨⟨true,6461⟩,⟨true,6273⟩⟩,
        ⟨⟨false,632⟩,⟨false,785⟩⟩, ⟨⟨true,166⟩,⟨true,20⟩⟩], [
        ⟨⟨false,5458398146787⟩,⟨false,5460471738352⟩⟩,
        ⟨⟨true,483709697024⟩,⟨true,483114989395⟩⟩,
        ⟨⟨false,45654533773⟩,⟨false,45747714989⟩⟩, ⟨⟨true,4521168594⟩,⟨true,4508320555⟩⟩,
        ⟨⟨false,458883216⟩,⟨false,460572330⟩⟩, ⟨⟨true,47951091⟩,⟨true,47734007⟩⟩,
        ⟨⟨false,5046689⟩,⟨false,5074311⟩⟩, ⟨⟨true,543850⟩,⟨true,540278⟩⟩,
        ⟨⟨false,58377⟩,⟨false,58934⟩⟩, ⟨⟨true,6499⟩,⟨true,6312⟩⟩,
        ⟨⟨false,639⟩,⟨false,788⟩⟩, ⟨⟨true,166⟩,⟨true,20⟩⟩, ⟨⟨true,45⟩,⟨false,101⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,5862813354805⟩,⟨false,5864972212023⟩⟩, [
        ⟨⟨false,5839934962556⟩,⟨false,5842107460670⟩⟩,
        ⟨⟨true,488657162949⟩,⟨true,488031093884⟩⟩,
        ⟨⟨false,45581480069⟩,⟨false,45675753997⟩⟩, ⟨⟨true,4501070989⟩,⟨true,4488222768⟩⟩,
        ⟨⟨false,456458091⟩,⟨false,458141382⟩⟩, ⟨⟨true,47682856⟩,⟨true,47466735⟩⟩,
        ⟨⟨false,5017567⟩,⟨false,5045089⟩⟩, ⟨⟨true,540683⟩,⟨true,537081⟩⟩,
        ⟨⟨false,58014⟩,⟨false,58612⟩⟩, ⟨⟨true,6493⟩,⟨true,6257⟩⟩,
        ⟨⟨false,616⟩,⟨false,817⟩⟩, ⟨⟨true,198⟩,⟨true,4⟩⟩], [
        ⟨⟨false,5862813354805⟩,⟨false,5864972212023⟩⟩,
        ⟨⟨true,490910801831⟩,⟨true,490284015391⟩⟩,
        ⟨⟨false,45810621537⟩,⟨false,45905172103⟩⟩, ⟨⟨true,4524950958⟩,⟨true,4512052528⟩⟩,
        ⟨⟨false,458977226⟩,⟨false,460668162⟩⟩, ⟨⟨true,47953625⟩,⟨true,47736438⟩⟩,
        ⟨⟨false,5046735⟩,⟨false,5074406⟩⟩, ⟨⟨true,543882⟩,⟨true,540262⟩⟩,
        ⟨⟨false,58361⟩,⟨false,58966⟩⟩, ⟨⟨true,6531⟩,⟨true,6296⟩⟩,
        ⟨⟨false,623⟩,⟨false,820⟩⟩, ⟨⟨true,198⟩,⟨true,4⟩⟩, ⟨⟨true,61⟩,⟨false,133⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,6056106497229⟩,⟨false,6058307293170⟩⟩, [
        ⟨⟨false,6033206738186⟩,⟨false,6035421296557⟩⟩,
        ⟨⟨true,486318487845⟩,⟨true,485677967152⟩⟩,
        ⟨⟨false,45623909135⟩,⟨false,45718539004⟩⟩, ⟨⟨true,4500184141⟩,⟨true,4487324885⟩⟩,
        ⟨⟨false,456478096⟩,⟨false,458161778⟩⟩, ⟨⟨true,47682403⟩,⟨true,47466228⟩⟩,
        ⟨⟨false,5017559⟩,⟨false,5045129⟩⟩, ⟨⟨true,540700⟩,⟨true,537050⟩⟩,
        ⟨⟨false,57998⟩,⟨false,58644⟩⟩, ⟨⟨true,6510⟩,⟨true,6226⟩⟩,
        ⟨⟨false,600⟩,⟨false,849⟩⟩, ⟨⟨true,215⟩,⟨false,27⟩⟩], [
        ⟨⟨false,6056106497229⟩,⟨false,6058307293170⟩⟩,
        ⟨⟨true,488571679138⟩,⟨true,487930443773⟩⟩,
        ⟨⟨false,45853060702⟩,⟨false,45947967213⟩⟩, ⟨⟨true,4524063872⟩,⟨true,4511154405⟩⟩,
        ⟨⟨false,458997237⟩,⟨false,460688562⟩⟩, ⟨⟨true,47953172⟩,⟨true,47735931⟩⟩,
        ⟨⟨false,5046727⟩,⟨false,5074446⟩⟩, ⟨⟨true,543899⟩,⟨true,540231⟩⟩,
        ⟨⟨false,58345⟩,⟨false,58998⟩⟩, ⟨⟨true,6548⟩,⟨true,6265⟩⟩,
        ⟨⟨false,607⟩,⟨false,852⟩⟩, ⟨⟨true,215⟩,⟨false,27⟩⟩, ⟨⟨true,77⟩,⟨false,165⟩⟩,
        ⟨⟨true,145⟩,⟨false,95⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,6145482273351⟩,⟨false,6147711713528⟩⟩, [
        ⟨⟨false,6122499142340⟩,⟨false,6124742584644⟩⟩,
        ⟨⟨true,482544261302⟩,⟨true,481897052363⟩⟩,
        ⟨⟨false,45790060194⟩,⟨false,45885216088⟩⟩, ⟨⟨true,4492585319⟩,⟨true,4479692457⟩⟩,
        ⟨⟨false,456837629⟩,⟨false,458523544⟩⟩, ⟨⟨true,47664897⟩,⟨true,47448545⟩⟩,
        ⟨⟨false,5018413⟩,⟨false,5046036⟩⟩, ⟨⟨true,540678⟩,⟨true,536979⟩⟩,
        ⟨⟨false,57982⟩,⟨false,58676⟩⟩, ⟨⟨true,6526⟩,⟨true,6194⟩⟩,
        ⟨⟨false,584⟩,⟨false,881⟩⟩, ⟨⟨true,231⟩,⟨false,59⟩⟩], [
        ⟨⟨false,6145482273351⟩,⟨false,6147711713528⟩⟩,
        ⟨⟨true,484793640023⟩,⟨true,484145721545⟩⟩,
        ⟨⟨false,46019392240⟩,⟨false,46114824687⟩⟩, ⟨⟨true,4516456254⟩,⟨true,4503513169⟩⟩,
        ⟨⟨false,459357206⟩,⟨false,461050770⟩⟩, ⟨⟨true,47935643⟩,⟨true,47718229⟩⟩,
        ⟨⟨false,5047582⟩,⟨false,5075356⟩⟩, ⟨⟨true,543877⟩,⟨true,540160⟩⟩,
        ⟨⟨false,58329⟩,⟨false,59030⟩⟩, ⟨⟨true,6564⟩,⟨true,6233⟩⟩,
        ⟨⟨false,591⟩,⟨false,884⟩⟩, ⟨⟨true,231⟩,⟨false,59⟩⟩, ⟨⟨true,93⟩,⟨false,197⟩⟩,
        ⟨⟨true,161⟩,⟨false,127⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,6185463696860⟩,⟨false,6187710165987⟩⟩, [
        ⟨⟨false,6162373380030⟩,⟨false,6164634020919⟩⟩,
        ⟨⟨true,479645659368⟩,⟨true,478995249686⟩⟩,
        ⟨⟨false,46003740818⟩,⟨false,46099332414⟩⟩, ⟨⟨true,4476609907⟩,⟨true,4463671220⟩⟩,
        ⟨⟨false,458048471⟩,⟨false,459738813⟩⟩, ⟨⟨true,47571935⟩,⟨true,47355119⟩⟩,
        ⟨⟨false,5025620⟩,⟨false,5053328⟩⟩, ⟨⟨true,540135⟩,⟨true,536383⟩⟩,
        ⟨⟨false,58002⟩,⟨false,58744⟩⟩, ⟨⟨true,6542⟩,⟨true,6162⟩⟩,
        ⟨⟨false,568⟩,⟨false,913⟩⟩, ⟨⟨true,247⟩,⟨false,91⟩⟩], [
        ⟨⟨false,6185463696860⟩,⟨false,6187710165987⟩⟩,
        ⟨⟨true,481887024754⟩,⟨true,481235910568⟩⟩,
        ⟨⟨false,46233680242⟩,⟨false,46329548499⟩⟩, ⟨⟨true,4500434190⟩,⟨true,4487445248⟩⟩,
        ⟨⟨false,460571677⟩,⟨false,462269671⟩⟩, ⟨⟨true,47842397⟩,⟨true,47624515⟩⟩,
        ⟨⟨false,5054812⟩,⟨false,5082669⟩⟩, ⟨⟨true,543330⟩,⟨true,539561⟩⟩,
        ⟨⟨false,58349⟩,⟨false,59098⟩⟩, ⟨⟨true,6580⟩,⟨true,6201⟩⟩,
        ⟨⟨false,575⟩,⟨false,916⟩⟩, ⟨⟨true,247⟩,⟨false,91⟩⟩, ⟨⟨true,109⟩,⟨false,229⟩⟩,
        ⟨⟨true,177⟩,⟨false,159⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,6202767103935⟩,⟨false,6205022800298⟩⟩, [
        ⟨⟨false,6179583822823⟩,⟨false,6181853777447⟩⟩,
        ⟨⟨true,477866689946⟩,⟨true,477214535648⟩⟩,
        ⟨⟨false,46188924020⟩,⟨false,46284805060⟩⟩, ⟨⟨true,4457195702⟩,⟨true,4444214043⟩⟩,
        ⟨⟨false,460098369⟩,⟨false,461794494⟩⟩, ⟨⟨true,47353976⟩,⟨true,47136399⟩⟩,
        ⟨⟨false,5048935⟩,⟨false,5076780⟩⟩, ⟨⟨true,537645⟩,⟨true,533832⟩⟩,
        ⟨⟨false,58250⟩,⟨false,59042⟩⟩, ⟨⟨true,6538⟩,⟨true,6107⟩⟩,
        ⟨⟨false,552⟩,⟨false,945⟩⟩, ⟨⟨true,263⟩,⟨false,123⟩⟩], [
        ⟨⟨false,6202767103935⟩,⟨false,6205022800298⟩⟩,
        ⟨⟨true,480098308273⟩,⟨true,479445453219⟩⟩,
        ⟨⟨false,46419892571⟩,⟨false,46516050661⟩⟩, ⟨⟨true,4480910548⟩,⟨true,4467878537⟩⟩,
        ⟨⟨false,462633291⟩,⟨false,464337086⟩⟩, ⟨⟨true,47623172⟩,⟨true,47404528⟩⟩,
        ⟨⟨false,5078264⟩,⟨false,5106257⟩⟩, ⟨⟨true,540823⟩,⟨true,536995⟩⟩,
        ⟨⟨false,58600⟩,⟨false,59401⟩⟩, ⟨⟨true,6574⟩,⟨true,6146⟩⟩,
        ⟨⟨false,559⟩,⟨false,948⟩⟩, ⟨⟨true,263⟩,⟨false,123⟩⟩, ⟨⟨true,125⟩,⟨false,261⟩⟩,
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
        (hz : (⟨⟨true,1046650491825⟩,⟨true,1036078264635⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 2 bands d0 d1 θ :=
    enclose (p := 2) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,1046650491825⟩,⟨true,1036078264635⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA112) (ab := accB112)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z2B1
