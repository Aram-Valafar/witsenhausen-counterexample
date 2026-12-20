import Discharge.CalEarly.P2Z3D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z3B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P2Z3D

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

private def midA : Iv := ⟨⟨false,14551760243085⟩,⟨false,14553840741791⟩⟩
private def halfA : Iv := ⟨⟨false,3793506425065⟩,⟨false,3793554685673⟩⟩
private def midB : Iv := ⟨⟨false,22350004963931⟩,⟨false,22352202094441⟩⟩
private def halfB : Iv := ⟨⟨false,4004738295777⟩,⟨false,4004806666980⟩⟩
private def midDiff : Iv := ⟨⟨true,7798361352651⟩,⟨true,7798244720845⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3883779714674⟩,⟨true,3883720382599⟩⟩,
    ⟨⟨false,129376815911⟩,⟨false,129377253126⟩⟩, ⟨⟨false,812094586⟩,⟨false,812192774⟩⟩,
    ⟨⟨true,15785499⟩,⟨true,15784459⟩⟩, ⟨⟨true,769321⟩,⟨true,769251⟩⟩,
    ⟨⟨false,15104⟩,⟨false,15111⟩⟩, ⟨⟨false,808⟩,⟨false,812⟩⟩, ⟨⟨true,10⟩,⟨true,8⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3883716745880⟩,⟨false,3883783383957⟩⟩,
    ⟨⟨false,131897393391⟩,⟨false,131898397396⟩⟩, ⟨⟨false,1164829348⟩,⟨false,1164927322⟩⟩,
    ⟨⟨true,13632603⟩,⟨true,13632454⟩⟩, ⟨⟨true,1033665⟩,⟨true,1033565⟩⟩,
    ⟨⟨false,11012⟩,⟨false,11017⟩⟩, ⟨⟨false,1330⟩,⟨false,1334⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1136969101391⟩,⟨false,1137289952342⟩⟩, [
        ⟨⟨false,1130863880653⟩,⟨false,1131188319200⟩⟩,
        ⟨⟨true,117017572351⟩,⟨true,116914884012⟩⟩,
        ⟨⟨false,12164010079⟩,⟨false,12182430821⟩⟩, ⟨⟨true,1276158652⟩,⟨true,1273363635⟩⟩,
        ⟨⟨false,134091710⟩,⟨false,134483322⟩⟩, ⟨⟨true,14253375⟩,⟨true,14200937⟩⟩,
        ⟨⟨false,1512086⟩,⟨false,1518933⟩⟩, ⟨⟨true,162720⟩,⟨true,161816⟩⟩,
        ⟨⟨false,17386⟩,⟨false,17530⟩⟩, ⟨⟨true,1917⟩,⟨true,1856⟩⟩,
        ⟨⟨false,179⟩,⟨false,228⟩⟩, ⟨⟨true,48⟩,⟨false,2⟩⟩], [
        ⟨⟨false,1136969101391⟩,⟨false,1137289952342⟩⟩,
        ⟨⟨true,117656765547⟩,⟨true,117554014992⟩⟩,
        ⟨⟨false,12231315844⟩,⟨false,12249792086⟩⟩, ⟨⟨true,1283298234⟩,⟨true,1280491843⟩⟩,
        ⟨⟨false,134850738⟩,⟨false,135244173⟩⟩, ⟨⟨true,14334877⟩,⟨true,14282177⟩⟩,
        ⟨⟨false,1520819⟩,⟨false,1527709⟩⟩, ⟨⟨true,163669⟩,⟨true,162763⟩⟩,
        ⟨⟨false,17491⟩,⟨false,17632⟩⟩, ⟨⟨true,1927⟩,⟨true,1870⟩⟩,
        ⟨⟨false,180⟩,⟨false,230⟩⟩, ⟨⟨true,48⟩,⟨false,2⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1925111875409⟩,⟨false,1925604908608⟩⟩, [
        ⟨⟨false,1916785440898⟩,⟨false,1917284138825⟩⟩,
        ⟨⟨true,175720116731⟩,⟨true,175555977301⟩⟩,
        ⟨⟨false,16593473972⟩,⟨false,16620553507⟩⟩, ⟨⟨true,1615652072⟩,⟨true,1611861496⟩⟩,
        ⟨⟨false,160243290⟩,⟨false,160739698⟩⟩, ⟨⟨true,16304840⟩,⟨true,16241856⟩⟩,
        ⟨⟨false,1672831⟩,⟨false,1680738⟩⟩, ⟨⟨true,175606⟩,⟨true,174571⟩⟩,
        ⟨⟨false,18385⟩,⟨false,18585⟩⟩, ⟨⟨true,2024⟩,⟨true,1914⟩⟩,
        ⟨⟨false,165⟩,⟨false,262⟩⟩, ⟨⟨true,80⟩,⟨false,18⟩⟩], [
        ⟨⟨false,1925111875409⟩,⟨false,1925604908608⟩⟩,
        ⟨⟨true,176529069327⟩,⟨true,176364856387⟩⟩,
        ⟨⟨false,16673894412⟩,⟨false,16701044410⟩⟩, ⟨⟨true,1623817522⟩,⟨true,1620013232⟩⟩,
        ⟨⟨false,161082945⟩,⟨false,161581457⟩⟩, ⟨⟨true,16392778⟩,⟨true,16329501⟩⟩,
        ⟨⟨false,1682081⟩,⟨false,1690029⟩⟩, ⟨⟨true,176594⟩,⟨true,175560⟩⟩,
        ⟨⟨false,18494⟩,⟨false,18691⟩⟩, ⟨⟨true,2035⟩,⟨true,1928⟩⟩,
        ⟨⟨false,166⟩,⟨false,264⟩⟩, ⟨⟨true,80⟩,⟨false,18⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2455468781139⟩,⟨false,2456044188690⟩⟩, [
        ⟨⟨false,2446570312362⟩,⟨false,2447152281829⟩⟩,
        ⟨⟨true,199940022954⟩,⟨true,199739114269⟩⟩,
        ⟨⟨false,17734206162⟩,⟨false,17764780541⟩⟩, ⟨⟨true,1671305823⟩,⟨true,1667250799⟩⟩,
        ⟨⟨false,163000370⟩,⟨false,163515149⟩⟩, ⟨⟨true,16446213⟩,⟨true,16381976⟩⟩,
        ⟨⟨false,1680062⟩,⟨false,1688083⟩⟩, ⟨⟨true,176013⟩,⟨true,174929⟩⟩,
        ⟨⟨false,18384⟩,⟨false,18633⟩⟩, ⟨⟨true,2056⟩,⟨true,1898⟩⟩,
        ⟨⟨false,149⟩,⟨false,294⟩⟩, ⟨⟨true,112⟩,⟨false,34⟩⟩], [
        ⟨⟨false,2455468781139⟩,⟨false,2456044188690⟩⟩,
        ⟨⟨true,200776756915⟩,⟨true,200575768638⟩⟩,
        ⟨⟨false,17816009167⟩,⟨false,17846656961⟩⟩, ⟨⟨true,1679541840⟩,⟨true,1675472811⟩⟩,
        ⟨⟨false,163843661⟩,⟨false,164360567⟩⟩, ⟨⟨true,16534343⟩,⟨true,16469814⟩⟩,
        ⟨⟨false,1689321⟩,⟨false,1697385⟩⟩, ⟨⟨true,177001⟩,⟨true,175918⟩⟩,
        ⟨⟨false,18493⟩,⟨false,18739⟩⟩, ⟨⟨true,2067⟩,⟨true,1912⟩⟩,
        ⟨⟨false,150⟩,⟨false,296⟩⟩, ⟨⟨true,112⟩,⟨false,34⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2801917225035⟩,⟨false,2802524768085⟩⟩, [
        ⟨⟨false,2792959164609⟩,⟨false,2793573434249⟩⟩,
        ⟨⟨true,205673468918⟩,⟨true,205450274582⟩⟩,
        ⟨⟨false,17852742445⟩,⟨false,17884248098⟩⟩, ⟨⟨true,1674064822⟩,⟨true,1669976562⟩⟩,
        ⟨⟨false,163066687⟩,⟨false,163582645⟩⟩, ⟨⟨true,16447945⟩,⟨true,16383631⟩⟩,
        ⟨⟨false,1680085⟩,⟨false,1688154⟩⟩, ⟨⟨true,176045⟩,⟨true,174913⟩⟩,
        ⟨⟨false,18368⟩,⟨false,18665⟩⟩, ⟨⟨true,2088⟩,⟨true,1882⟩⟩,
        ⟨⟨false,133⟩,⟨false,326⟩⟩, ⟨⟨true,144⟩,⟨false,50⟩⟩], [
        ⟨⟨false,2801917225035⟩,⟨false,2802524768085⟩⟩,
        ⟨⟨true,206511575753⟩,⟨true,206288298863⟩⟩,
        ⟨⟨false,17934578790⟩,⟨false,17966158097⟩⟩, ⟨⟨true,1682301692⟩,⟨true,1678199415⟩⟩,
        ⟨⟨false,163909999⟩,⟨false,164428086⟩⟩, ⟨⟨true,16536077⟩,⟨true,16471468⟩⟩,
        ⟨⟨false,1689344⟩,⟨false,1697456⟩⟩, ⟨⟨true,177033⟩,⟨true,175902⟩⟩,
        ⟨⟨false,18477⟩,⟨false,18771⟩⟩, ⟨⟨true,2099⟩,⟨true,1896⟩⟩,
        ⟨⟨false,134⟩,⟨false,328⟩⟩, ⟨⟨true,144⟩,⟨false,50⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,3021602907158⟩,⟨false,3022231645255⟩⟩, [
        ⟨⟨false,3012618865885⟩,⟨false,3013254447052⟩⟩,
        ⟨⟨true,202862641428⟩,⟨true,202625586338⟩⟩,
        ⟨⟨false,17904385874⟩,⟨false,17936282847⟩⟩, ⟨⟨true,1672981459⟩,⟨true,1668880627⟩⟩,
        ⟨⟨false,163091092⟩,⟨false,163607492⟩⟩, ⟨⟨true,16447388⟩,⟨true,16383018⟩⟩,
        ⟨⟨false,1680080⟩,⟨false,1688197⟩⟩, ⟨⟨true,176061⟩,⟨true,174881⟩⟩,
        ⟨⟨false,18352⟩,⟨false,18697⟩⟩, ⟨⟨true,2104⟩,⟨true,1850⟩⟩,
        ⟨⟨false,117⟩,⟨false,358⟩⟩, ⟨⟨true,160⟩,⟨false,82⟩⟩], [
        ⟨⟨false,3021602907158⟩,⟨false,3022231645255⟩⟩,
        ⟨⟨true,203700201730⟩,⟨true,203463067369⟩⟩,
        ⟨⟨false,17986234500⟩,⟨false,18018205191⟩⟩, ⟨⟨true,1681218039⟩,⟨true,1677103185⟩⟩,
        ⟨⟨false,163934410⟩,⟨false,164452941⟩⟩, ⟨⟨true,16535519⟩,⟨true,16470855⟩⟩,
        ⟨⟨false,1689339⟩,⟨false,1697499⟩⟩, ⟨⟨true,177049⟩,⟨true,175870⟩⟩,
        ⟨⟨false,18461⟩,⟨false,18803⟩⟩, ⟨⟨true,2115⟩,⟨true,1864⟩⟩,
        ⟨⟨false,118⟩,⟨false,360⟩⟩, ⟨⟨true,160⟩,⟨false,82⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩,
        ⟨⟨true,144⟩,⟨false,96⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,3156827335754⟩,⟨false,3157480108990⟩⟩, [
        ⟨⟨false,3147717002183⟩,⟨false,3148376924885⟩⟩,
        ⟨⟨true,197144427647⟩,⟨true,196898489338⟩⟩,
        ⟨⟨false,18156191274⟩,⟨false,18188761985⟩⟩, ⟨⟨true,1661484035⟩,⟨true,1657336552⟩⟩,
        ⟨⟨false,163633149⟩,⟨false,164152697⟩⟩, ⟨⟨true,16421132⟩,⟨true,16356527⟩⟩,
        ⟨⟨false,1681360⟩,⟨false,1689534⟩⟩, ⟨⟨true,176019⟩,⟨true,174791⟩⟩,
        ⟨⟨false,18336⟩,⟨false,18729⟩⟩, ⟨⟨true,2120⟩,⟨true,1818⟩⟩,
        ⟨⟨false,101⟩,⟨false,390⟩⟩, ⟨⟨true,176⟩,⟨false,114⟩⟩], [
        ⟨⟨false,3156827335754⟩,⟨false,3157480108990⟩⟩,
        ⟨⟨true,197976220210⟩,⟨true,197730210780⟩⟩,
        ⟨⟨false,18238311955⟩,⟨false,18270956231⟩⟩, ⟨⟨true,1669707436⟩,⟨true,1665545898⟩⟩,
        ⟨⟨false,164477120⟩,⟨false,164998803⟩⟩, ⟨⟨true,16509229⟩,⟨true,16444332⟩⟩,
        ⟨⟨false,1690625⟩,⟨false,1698839⟩⟩, ⟨⟨true,177007⟩,⟨true,175780⟩⟩,
        ⟨⟨false,18445⟩,⟨false,18835⟩⟩, ⟨⟨true,2131⟩,⟨true,1832⟩⟩,
        ⟨⟨false,102⟩,⟨false,392⟩⟩, ⟨⟨true,176⟩,⟨false,114⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩,
        ⟨⟨true,160⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,3237628071856⟩,⟨false,3238301883093⟩⟩, [
        ⟨⟨false,3228305095984⟩,⟨false,3228986354392⟩⟩,
        ⟨⟨true,191339413408⟩,⟨true,191087657214⟩⟩,
        ⟨⟨false,18580211184⟩,⟨false,18613534906⟩⟩, ⟨⟨true,1630083962⟩,⟨true,1625859448⟩⟩,
        ⟨⟨false,165989094⟩,⟨false,166516476⟩⟩, ⟨⟨true,16242159⟩,⟨true,16176749⟩⟩,
        ⟨⟨false,1695100⟩,⟨false,1703383⟩⟩, ⟨⟨true,174973⟩,⟨true,173691⟩⟩,
        ⟨⟨false,18396⟩,⟨false,18837⟩⟩, ⟨⟨true,2135⟩,⟨true,1785⟩⟩, ⟨⟨false,85⟩,⟨false,422⟩⟩,
        ⟨⟨true,192⟩,⟨false,146⟩⟩], [
        ⟨⟨false,3237628071856⟩,⟨false,3238301883093⟩⟩,
        ⟨⟨true,192155459886⟩,⟨true,191903641284⟩⟩,
        ⟨⟨false,18663513524⟩,⟨false,18696910806⟩⟩, ⟨⟨true,1638217574⟩,⟨true,1633978939⟩⟩,
        ⟨⟨false,166839966⟩,⟨false,167369497⟩⟩, ⟨⟨true,16329723⟩,⟨true,16264018⟩⟩,
        ⟨⟨false,1704409⟩,⟨false,1712733⟩⟩, ⟨⟨true,175958⟩,⟨true,174678⟩⟩,
        ⟨⟨false,18505⟩,⟨false,18943⟩⟩, ⟨⟨true,2146⟩,⟨true,1799⟩⟩, ⟨⟨false,86⟩,⟨false,424⟩⟩,
        ⟨⟨true,192⟩,⟨false,146⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩, ⟨⟨true,176⟩,⟨false,160⟩⟩,
        ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,3284496694553⟩,⟨false,3285186645473⟩⟩, [
        ⟨⟨false,3274928972552⟩,⟨false,3275626584326⟩⟩,
        ⟨⟨true,186587960510⟩,⟨true,186332353492⟩⟩,
        ⟨⟨false,19067834622⟩,⟨false,19101838200⟩⟩, ⟨⟨true,1579686579⟩,⟨true,1575365230⟩⟩,
        ⟨⟨false,171234169⟩,⟨false,171774234⟩⟩, ⟨⟨true,15692611⟩,⟨true,15625500⟩⟩,
        ⟨⟨false,1753047⟩,⟨false,1761575⟩⟩, ⟨⟨true,168844⟩,⟨true,167487⟩⟩,
        ⟨⟨false,19030⟩,⟨false,19522⟩⟩, ⟨⟨true,2088⟩,⟨true,1690⟩⟩, ⟨⟨false,70⟩,⟨false,455⟩⟩,
        ⟨⟨true,208⟩,⟨false,178⟩⟩], [
        ⟨⟨false,3284496694553⟩,⟨false,3285186645473⟩⟩,
        ⟨⟨true,187378712174⟩,⟨true,187123048740⟩⟩,
        ⟨⟨false,19153769618⟩,⟨false,19187847401⟩⟩, ⟨⟨true,1587544310⟩,⟨true,1583208658⟩⟩,
        ⟨⟨false,172114139⟩,⟨false,172656391⟩⟩, ⟨⟨true,15777085⟩,⟨true,15709673⟩⟩,
        ⟨⟨false,1762686⟩,⟨false,1771257⟩⟩, ⟨⟨true,169792⟩,⟨true,168442⟩⟩,
        ⟨⟨false,19145⟩,⟨false,19632⟩⟩, ⟨⟨true,2099⟩,⟨true,1703⟩⟩, ⟨⟨false,71⟩,⟨false,457⟩⟩,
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
    ⟨true, ⟨⟨false,3038652628139⟩,⟨false,3039935143882⟩⟩, [
        ⟨⟨false,3021565095895⟩,⟨false,3022855654128⟩⟩,
        ⟨⟨true,320079280453⟩,⟨true,319719975883⟩⟩,
        ⟨⟨false,34036810017⟩,⟨false,34100265058⟩⟩, ⟨⟨true,3654476610⟩,⟨true,3644822173⟩⟩,
        ⟨⟨false,392506187⟩,⟨false,393871192⟩⟩, ⟨⟨true,42680505⟩,⟨true,42495569⟩⟩,
        ⟨⟨false,4624280⟩,⟨false,4648687⟩⟩, ⟨⟨true,508795⟩,⟨true,505605⟩⟩,
        ⟨⟨false,55516⟩,⟨false,55951⟩⟩, ⟨⟨true,6195⟩,⟨true,6105⟩⟩,
        ⟨⟨false,653⟩,⟨false,709⟩⟩, ⟨⟨true,102⟩,⟨true,52⟩⟩], [
        ⟨⟨false,3038652628139⟩,⟨false,3039935143882⟩⟩,
        ⟨⟨true,321909726460⟩,⟨true,321549845566⟩⟩,
        ⟨⟨false,34233872362⟩,⟨false,34297552521⟩⟩, ⟨⟨true,3675855599⟩,⟨true,3666158230⟩⟩,
        ⟨⟨false,394828008⟩,⟨false,396199811⟩⟩, ⟨⟨true,42935368⟩,⟨true,42749446⟩⟩,
        ⟨⟨false,4652166⟩,⟨false,4676708⟩⟩, ⟨⟨true,511887⟩,⟨true,508681⟩⟩,
        ⟨⟨false,55856⟩,⟨false,56297⟩⟩, ⟨⟨true,6233⟩,⟨true,6144⟩⟩,
        ⟨⟨false,660⟩,⟨false,711⟩⟩, ⟨⟨true,102⟩,⟨true,52⟩⟩, ⟨⟨true,13⟩,⟨false,37⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,4642300054419⟩,⟨false,4644145373716⟩⟩, [
        ⟨⟨false,4620436080195⟩,⟨false,4622293379614⟩⟩,
        ⟨⟨true,442912484715⟩,⟨true,442390997350⟩⟩,
        ⟨⟨false,43559614438⟩,⟨false,43645618849⟩⟩, ⟨⟨true,4404533455⟩,⟨true,4392269326⟩⟩,
        ⟨⟨false,451778551⟩,⟨false,453421755⟩⟩, ⟨⟨true,47453753⟩,⟨true,47240435⟩⟩,
        ⟨⟨false,5007388⟩,⟨false,5034642⟩⟩, ⟨⟨true,540262⟩,⟨true,536765⟩⟩,
        ⟨⟨false,58051⟩,⟨false,58553⟩⟩, ⟨⟨true,6433⟩,⟨true,6293⟩⟩,
        ⟨⟨false,648⟩,⟨false,754⟩⟩, ⟨⟨true,134⟩,⟨true,36⟩⟩], [
        ⟨⟨false,4642300054419⟩,⟨false,4644145373716⟩⟩,
        ⟨⟨true,445117959820⟩,⟨true,444595780408⟩⟩,
        ⟨⟨false,43786408110⟩,⟨false,43872682608⟩⟩, ⟨⟨true,4428299209⟩,⟨true,4415985501⟩⟩,
        ⟨⟨false,454292562⟩,⟨false,455943356⟩⟩, ⟨⟨true,47724342⟩,⟨true,47509953⟩⟩,
        ⟨⟨false,5036558⟩,⟨false,5063954⟩⟩, ⟨⟨true,543466⟩,⟨true,539946⟩⟩,
        ⟨⟨false,58401⟩,⟨false,58906⟩⟩, ⟨⟨true,6471⟩,⟨true,6333⟩⟩,
        ⟨⟨false,656⟩,⟨false,756⟩⟩, ⟨⟨true,134⟩,⟨true,36⟩⟩, ⟨⟨true,29⟩,⟨false,69⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,5461087979307⟩,⟨false,5463163025740⟩⟩, [
        ⟨⟨false,5438274912665⟩,⟨false,5440363326180⟩⟩,
        ⟨⟨true,481717838894⟩,⟨true,481124189975⟩⟩,
        ⟨⟨false,45451771232⟩,⟨false,45544609688⟩⟩, ⟨⟨true,4500020900⟩,⟨true,4487232367⟩⟩,
        ⟨⟨false,456655195⟩,⟨false,458335487⟩⟩, ⟨⟨true,47711576⟩,⟨true,47495711⟩⟩,
        ⟨⟨false,5020950⟩,⟨false,5048406⟩⟩, ⟨⟨true,541026⟩,⟨true,537475⟩⟩,
        ⟨⟨false,58070⟩,⟨false,58621⟩⟩, ⟨⟨true,6465⟩,⟨true,6277⟩⟩,
        ⟨⟨false,632⟩,⟨false,786⟩⟩, ⟨⟨true,166⟩,⟨true,20⟩⟩], [
        ⟨⟨false,5461087979307⟩,⟨false,5463163025740⟩⟩,
        ⟨⟨true,483970970792⟩,⟨true,483376605488⟩⟩,
        ⟨⟨false,45681011003⟩,⟨false,45774125939⟩⟩, ⟨⟨true,4523915328⟩,⟨true,4511076598⟩⟩,
        ⟨⟨false,459176022⟩,⟨false,460863945⟩⟩, ⟨⟨true,47982536⟩,⟨true,47765597⟩⟩,
        ⟨⟨false,5050142⟩,⟨false,5077736⟩⟩, ⟨⟨true,544232⟩,⟨true,540656⟩⟩,
        ⟨⟨false,58420⟩,⟨false,58974⟩⟩, ⟨⟨true,6503⟩,⟨true,6317⟩⟩,
        ⟨⟨false,640⟩,⟨false,788⟩⟩, ⟨⟨true,166⟩,⟨true,20⟩⟩, ⟨⟨true,45⟩,⟨false,101⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,5865541465125⟩,⟨false,5867701818776⟩⟩, [
        ⟨⟨false,5842649903140⟩,⟨false,5844823838834⟩⟩,
        ⟨⟨true,488918051067⟩,⟨true,488292374658⟩⟩,
        ⟨⟨false,45607839592⟩,⟨false,45702045435⟩⟩, ⟨⟨true,4503802735⟩,⟨true,4490963885⟩⟩,
        ⟨⟨false,456749194⟩,⟨false,458431305⟩⟩, ⟨⟨true,47714109⟩,⟨true,47498142⟩⟩,
        ⟨⟨false,5020996⟩,⟨false,5048501⟩⟩, ⟨⟨true,541058⟩,⟨true,537459⟩⟩,
        ⟨⟨false,58054⟩,⟨false,58653⟩⟩, ⟨⟨true,6497⟩,⟨true,6261⟩⟩,
        ⟨⟨false,616⟩,⟨false,818⟩⟩, ⟨⟨true,198⟩,⟨true,4⟩⟩], [
        ⟨⟨false,5865541465125⟩,⟨false,5867701818776⟩⟩,
        ⟨⟨true,491173063967⟩,⟨true,490546666440⟩⟩,
        ⟨⟨false,45837126634⟩,⟨false,45931609339⟩⟩, ⟨⟨true,4527698415⟩,⟨true,4514809345⟩⟩,
        ⟨⟨false,459270055⟩,⟨false,460959797⟩⟩, ⟨⟨true,47985071⟩,⟨true,47768029⟩⟩,
        ⟨⟨false,5050188⟩,⟨false,5077831⟩⟩, ⟨⟨true,544264⟩,⟨true,540640⟩⟩,
        ⟨⟨false,58404⟩,⟨false,59006⟩⟩, ⟨⟨true,6535⟩,⟨true,6301⟩⟩,
        ⟨⟨false,624⟩,⟨false,820⟩⟩, ⟨⟨true,198⟩,⟨true,4⟩⟩, ⟨⟨true,61⟩,⟨false,133⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,6058820152093⟩,⟨false,6061022457825⟩⟩, [
        ⟨⟨false,6035907225850⟩,⟨false,6038123234840⟩⟩,
        ⟨⟨true,486579613697⟩,⟨true,485939510932⟩⟩,
        ⟨⟨false,45650264224⟩,⟨false,45744825368⟩⟩, ⟨⟨true,4502915978⟩,⟨true,4490066112⟩⟩,
        ⟨⟨false,456769199⟩,⟨false,458451695⟩⟩, ⟨⟨true,47713656⟩,⟨true,47497635⟩⟩,
        ⟨⟨false,5020988⟩,⟨false,5048541⟩⟩, ⟨⟨true,541075⟩,⟨true,537428⟩⟩,
        ⟨⟨false,58038⟩,⟨false,58685⟩⟩, ⟨⟨true,6514⟩,⟨true,6230⟩⟩,
        ⟨⟨false,600⟩,⟨false,850⟩⟩, ⟨⟨true,215⟩,⟨false,27⟩⟩], [
        ⟨⟨false,6058820152093⟩,⟨false,6061022457825⟩⟩,
        ⟨⟨true,488834179061⟩,⟨true,488193357874⟩⟩,
        ⟨⟨false,45879561361⟩,⟨false,45974399376⟩⟩, ⟨⟨true,4526811420⟩,⟨true,4513911330⟩⟩,
        ⟨⟨false,459290065⟩,⟨false,460980195⟩⟩, ⟨⟨true,47984618⟩,⟨true,47767522⟩⟩,
        ⟨⟨false,5050180⟩,⟨false,5077871⟩⟩, ⟨⟨true,544281⟩,⟨true,540609⟩⟩,
        ⟨⟨false,58388⟩,⟨false,59038⟩⟩, ⟨⟨true,6552⟩,⟨true,6270⟩⟩,
        ⟨⟨false,608⟩,⟨false,852⟩⟩, ⟨⟨true,215⟩,⟨false,27⟩⟩, ⟨⟨true,77⟩,⟨false,165⟩⟩,
        ⟨⟨true,145⟩,⟨false,95⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,6148173904651⟩,⟨false,6150404855691⟩⟩, [
        ⟨⟨false,6125177626816⟩,⟨false,6127422520289⟩⟩,
        ⟨⟨true,482806303563⟩,⟨true,482159525623⟩⟩,
        ⟨⟨false,45816375611⟩,⟨false,45911461698⟩⟩, ⟨⟨true,4495318934⟩,⟨true,4482435536⟩⟩,
        ⟨⟨false,457128648⟩,⟨false,458813377⟩⟩, ⟨⟨true,47696151⟩,⟨true,47479957⟩⟩,
        ⟨⟨false,5021842⟩,⟨false,5049448⟩⟩, ⟨⟨true,541053⟩,⟨true,537357⟩⟩,
        ⟨⟨false,58022⟩,⟨false,58717⟩⟩, ⟨⟨true,6530⟩,⟨true,6198⟩⟩,
        ⟨⟨false,584⟩,⟨false,882⟩⟩, ⟨⟨true,231⟩,⟨false,59⟩⟩], [
        ⟨⟨false,6148173904651⟩,⟨false,6150404855691⟩⟩,
        ⟨⟨true,485057057270⟩,⟨true,484409566026⟩⟩,
        ⟨⟨false,46045853185⟩,⟨false,46141216051⟩⟩, ⟨⟨true,4519205580⟩,⟨true,4506271946⟩⟩,
        ⟨⟨false,459649957⟩,⟨false,461342316⟩⟩, ⟨⟨true,47967093⟩,⟨true,47749823⟩⟩,
        ⟨⟨false,5051034⟩,⟨false,5078781⟩⟩, ⟨⟨true,544259⟩,⟨true,540538⟩⟩,
        ⟨⟨false,58372⟩,⟨false,59070⟩⟩, ⟨⟨true,6568⟩,⟨true,6238⟩⟩,
        ⟨⟨false,592⟩,⟨false,884⟩⟩, ⟨⟨true,231⟩,⟨false,59⟩⟩, ⟨⟨true,93⟩,⟨false,197⟩⟩,
        ⟨⟨true,161⟩,⟨false,127⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,6188138526434⟩,⟨false,6190386503136⟩⟩, [
        ⟨⟨false,6165035106220⟩,⟨false,6167297194541⟩⟩,
        ⟨⟨true,479908892994⟩,⟨true,479258920777⟩⟩,
        ⟨⟨false,46029970393⟩,⟨false,46125491249⟩⟩, ⟨⟨true,4479349789⟩,⟨true,4466420667⟩⟩,
        ⟨⟨false,458339026⟩,⟨false,460028171⟩⟩, ⟨⟨true,47603222⟩,⟨true,47386567⟩⟩,
        ⟨⟨false,5029047⟩,⟨false,5056740⟩⟩, ⟨⟨true,540510⟩,⟨true,536761⟩⟩,
        ⟨⟨false,58042⟩,⟨false,58785⟩⟩, ⟨⟨true,6546⟩,⟨true,6166⟩⟩,
        ⟨⟨false,568⟩,⟨false,914⟩⟩, ⟨⟨true,247⟩,⟨false,91⟩⟩], [
        ⟨⟨false,6188138526434⟩,⟨false,6190386503136⟩⟩,
        ⟨⟨true,482151636540⟩,⟨true,481500956033⟩⟩,
        ⟨⟨false,46260055106⟩,⟨false,46355852859⟩⟩, ⟨⟨true,4503189803⟩,⟨true,4490210408⟩⟩,
        ⟨⟨false,460863962⟩,⟨false,462560740⟩⟩, ⟨⟨true,47873881⟩,⟨true,47656144⟩⟩,
        ⟨⟨false,5058262⟩,⟨false,5086092⟩⟩, ⟨⟨true,543712⟩,⟨true,539939⟩⟩,
        ⟨⟨false,58392⟩,⟨false,59138⟩⟩, ⟨⟨true,6584⟩,⟨true,6206⟩⟩,
        ⟨⟨false,576⟩,⟨false,916⟩⟩, ⟨⟨true,247⟩,⟨false,91⟩⟩, ⟨⟨true,109⟩,⟨false,229⟩⟩,
        ⟨⟨true,177⟩,⟨false,159⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,6205431616304⟩,⟨false,6207688816514⟩⟩, [
        ⟨⟨false,6182235285259⟩,⟨false,6184506683294⟩⟩,
        ⟨⟨true,478130963235⟩,⟨true,477479249544⟩⟩,
        ⟨⟨false,46215047586⟩,⟨false,46310857254⟩⟩, ⟨⟨true,4459946466⟩,⟨true,4446974469⟩⟩,
        ⟨⟨false,460387798⟩,⟨false,462082714⟩⟩, ⟨⟨true,47385378⟩,⟨true,47167964⟩⟩,
        ⟨⟨false,5052351⟩,⟨false,5080179⟩⟩, ⟨⟨true,538021⟩,⟨true,534211⟩⟩,
        ⟨⟨false,58290⟩,⟨false,59083⟩⟩, ⟨⟨true,6542⟩,⟨true,6111⟩⟩,
        ⟨⟨false,552⟩,⟨false,946⟩⟩, ⟨⟨true,263⟩,⟨false,123⟩⟩], [
        ⟨⟨false,6205431616304⟩,⟨false,6207688816514⟩⟩,
        ⟨⟨true,480363965207⟩,⟨true,479711546962⟩⟩,
        ⟨⟨false,46446160860⟩,⟨false,46542247818⟩⟩, ⟨⟨true,4483677103⟩,⟨true,4470654733⟩⟩,
        ⟨⟨false,462924445⟩,⟨false,464627013⟩⟩, ⟨⟨true,47654776⟩,⟨true,47436277⟩⟩,
        ⟨⟨false,5081703⟩,⟨false,5109667⟩⟩, ⟨⟨true,541206⟩,⟨true,537375⟩⟩,
        ⟨⟨false,58642⟩,⟨false,59439⟩⟩, ⟨⟨true,6578⟩,⟨true,6151⟩⟩,
        ⟨⟨false,560⟩,⟨false,948⟩⟩, ⟨⟨true,263⟩,⟨false,123⟩⟩, ⟨⟨true,125⟩,⟨false,261⟩⟩,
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
        (hz : (⟨⟨true,1025506037445⟩,⟨true,1014933810255⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 2 bands d0 d1 θ :=
    enclose (p := 2) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,1025506037445⟩,⟨true,1014933810255⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA112) (ab := accB112)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z3B1
