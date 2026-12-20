import Discharge.CalEarly.P2Z24D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z24B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P2Z24D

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

private def midA : Iv := ⟨⟨false,14638954773011⟩,⟨false,14641034184318⟩⟩
private def halfA : Iv := ⟨⟨false,3795489035215⟩,⟨false,3795537036974⟩⟩
private def midB : Iv := ⟨⟨false,22442018854252⟩,⟨false,22444214434738⟩⟩
private def halfB : Iv := ⟨⟨false,4007575046021⟩,⟨false,4007643213451⟩⟩
private def midDiff : Iv := ⟨⟨true,7803180250424⟩,⟨true,7803064081238⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3886277014646⟩,⟨true,3886217463972⟩⟩,
    ⟨⟨false,129394161840⟩,⟨false,129394593102⟩⟩, ⟨⟨false,816215828⟩,⟨false,816313905⟩⟩,
    ⟨⟨true,15742332⟩,⟨true,15741301⟩⟩, ⟨⟨true,771991⟩,⟨true,771921⟩⟩,
    ⟨⟨false,15032⟩,⟨false,15037⟩⟩, ⟨⟨false,811⟩,⟨false,815⟩⟩, ⟨⟨true,10⟩,⟨true,8⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3886215412036⟩,⟨false,3886279099073⟩⟩,
    ⟨⟨false,131938448305⟩,⟨false,131939445808⟩⟩, ⟨⟨false,1168926602⟩,⟨false,1169024473⟩⟩,
    ⟨⟨true,13626842⟩,⟨true,13626702⟩⟩, ⟨⟨true,1037526⟩,⟨true,1037427⟩⟩,
    ⟨⟨false,10981⟩,⟨false,10985⟩⟩, ⟨⟨false,1338⟩,⟨false,1342⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1148750005577⟩,⟨false,1149074974522⟩⟩, [
        ⟨⟨false,1142579309203⟩,⟨false,1142907916030⟩⟩,
        ⟨⟨true,118251424562⟩,⟨true,118147297824⟩⟩,
        ⟨⟨false,12294407326⟩,⟨false,12313090612⟩⟩, ⟨⟨true,1290073084⟩,⟨true,1287237886⟩⟩,
        ⟨⟨false,135575880⟩,⟨false,135973151⟩⟩, ⟨⟨true,14413720⟩,⟨true,14360518⟩⟩,
        ⟨⟨false,1529328⟩,⟨false,1536274⟩⟩, ⟨⟨true,164602⟩,⟨true,163690⟩⟩,
        ⟨⟨false,17592⟩,⟨false,17736⟩⟩, ⟨⟨true,1939⟩,⟨true,1879⟩⟩,
        ⟨⟨false,180⟩,⟨false,232⟩⟩, ⟨⟨true,48⟩,⟨false,2⟩⟩], [
        ⟨⟨false,1148750005577⟩,⟨false,1149074974522⟩⟩,
        ⟨⟨true,118897585414⟩,⟨true,118793395554⟩⟩,
        ⟨⟨false,12362458362⟩,⟨false,12381197935⟩⟩, ⟨⟨true,1297292956⟩,⟨true,1294446233⟩⟩,
        ⟨⟨false,136343567⟩,⟨false,136742685⟩⟩, ⟨⟨true,14496166⟩,⟨true,14442696⟩⟩,
        ⟨⟨false,1538165⟩,⟨false,1545152⟩⟩, ⟨⟨true,165562⟩,⟨true,164644⟩⟩,
        ⟨⟨false,17695⟩,⟨false,17838⟩⟩, ⟨⟨true,1951⟩,⟨true,1891⟩⟩,
        ⟨⟨false,183⟩,⟨false,233⟩⟩, ⟨⟨true,49⟩,⟨false,2⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1942773283078⟩,⟨false,1943272316133⟩⟩, [
        ⟨⟨false,1934363751566⟩,⟨false,1934868522417⟩⟩,
        ⟨⟨true,177406012864⟩,⟨true,177239728791⟩⟩,
        ⟨⟨false,16758986159⟩,⟨false,16786428408⟩⟩, ⟨⟨true,1632337494⟩,⟨true,1628495178⟩⟩,
        ⟨⟨false,161946328⟩,⟨false,162449620⟩⟩, ⟨⟨true,16482817⟩,⟨true,16418950⟩⟩,
        ⟨⟨false,1691488⟩,⟨false,1699501⟩⟩, ⟨⟨true,177604⟩,⟨true,176559⟩⟩,
        ⟨⟨false,18601⟩,⟨false,18799⟩⟩, ⟨⟨true,2048⟩,⟨true,1938⟩⟩,
        ⟨⟨false,166⟩,⟨false,266⟩⟩, ⟨⟨true,80⟩,⟨false,18⟩⟩], [
        ⟨⟨false,1942773283078⟩,⟨false,1943272316133⟩⟩,
        ⟨⟨true,178223317988⟩,⟨true,178056959360⟩⟩,
        ⟨⟨false,16840261709⟩,⟨false,16867775363⟩⟩, ⟨⟨true,1640592049⟩,⟨true,1636735837⟩⟩,
        ⟨⟨false,162795351⟩,⟨false,163300769⟩⟩, ⟨⟨true,16571758⟩,⟨true,16507587⟩⟩,
        ⟨⟨false,1700843⟩,⟨false,1708900⟩⟩, ⟨⟨true,178603⟩,⟨true,177556⟩⟩,
        ⟨⟨false,18708⟩,⟨false,18906⟩⟩, ⟨⟨true,2060⟩,⟨true,1950⟩⟩,
        ⟨⟨false,169⟩,⟨false,267⟩⟩, ⟨⟨true,81⟩,⟨false,18⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2475536934472⟩,⟨false,2476119149689⟩⟩, [
        ⟨⟨false,2466552387269⟩,⟨false,2467141244921⟩⟩,
        ⟨⟨true,201744275398⟩,⟨true,201540898382⟩⟩,
        ⟨⟨false,17905654492⟩,⟨false,17936622067⟩⟩, ⟨⟨true,1688298474⟩,⟨true,1684189399⟩⟩,
        ⟨⟨false,164719361⟩,⟨false,165241181⟩⟩, ⟨⟨true,16625043⟩,⟨true,16559919⟩⟩,
        ⟨⟨false,1698765⟩,⟨false,1706894⟩⟩, ⟨⟨true,178015⟩,⟨true,176918⟩⟩,
        ⟨⟨false,18601⟩,⟨false,18847⟩⟩, ⟨⟨true,2080⟩,⟨true,1922⟩⟩,
        ⟨⟨false,150⟩,⟨false,298⟩⟩, ⟨⟨true,112⟩,⟨false,34⟩⟩], [
        ⟨⟨false,2475536934472⟩,⟨false,2476119149689⟩⟩,
        ⟨⟨true,202589515046⟩,⟨true,202386057365⟩⟩,
        ⟨⟨false,17988320613⟩,⟨false,18019362573⟩⟩, ⟨⟨true,1696624020⟩,⟨true,1692500758⟩⟩,
        ⟨⟨false,165572042⟩,⟨false,166096011⟩⟩, ⟨⟨true,16714180⟩,⟨true,16648748⟩⟩,
        ⟨⟨false,1708130⟩,⟨false,1716303⟩⟩, ⟨⟨true,179014⟩,⟨true,177915⟩⟩,
        ⟨⟨false,18708⟩,⟨false,18954⟩⟩, ⟨⟨true,2092⟩,⟨true,1934⟩⟩,
        ⟨⟨false,153⟩,⟨false,299⟩⟩, ⟨⟨true,113⟩,⟨false,34⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2822536991430⟩,⟨false,2823151698122⟩⟩, [
        ⟨⟨false,2813492681940⟩,⟨false,2814114196982⟩⟩,
        ⟨⟨true,207491376808⟩,⟨true,207265583881⟩⟩,
        ⟨⟨false,18024528154⟩,⟨false,18056432217⟩⟩, ⟨⟨true,1691066458⟩,⟨true,1686923956⟩⟩,
        ⟨⟨false,164785912⟩,⟨false,165308921⟩⟩, ⟨⟨true,16626783⟩,⟨true,16561581⟩⟩,
        ⟨⟨false,1698788⟩,⟨false,1706965⟩⟩, ⟨⟨true,178047⟩,⟨true,176902⟩⟩,
        ⟨⟨false,18585⟩,⟨false,18879⟩⟩, ⟨⟨true,2112⟩,⟨true,1906⟩⟩,
        ⟨⟨false,134⟩,⟨false,330⟩⟩, ⟨⟨true,144⟩,⟨false,50⟩⟩], [
        ⟨⟨false,2822536991430⟩,⟨false,2823151698122⟩⟩,
        ⟨⟨true,208337993783⟩,⟨true,208112117215⟩⟩,
        ⟨⟨false,18107227731⟩,⟨false,18139206423⟩⟩, ⟨⟨true,1699392857⟩,⟨true,1695236161⟩⟩,
        ⟨⟨false,165638616⟩,⟨false,166163770⟩⟩, ⟨⟨true,16715921⟩,⟨true,16650412⟩⟩,
        ⟨⟨false,1708153⟩,⟨false,1716374⟩⟩, ⟨⟨true,179046⟩,⟨true,177899⟩⟩,
        ⟨⟨false,18692⟩,⟨false,18986⟩⟩, ⟨⟨true,2124⟩,⟨true,1918⟩⟩,
        ⟨⟨false,137⟩,⟨false,331⟩⟩, ⟨⟨true,145⟩,⟨false,50⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,3041920416745⟩,⟨false,3042556489321⟩⟩, [
        ⟨⟨false,3032850186389⟩,⟨false,3033493184204⟩⟩,
        ⟨⟨true,204686448927⟩,⟨true,204446759993⟩⟩,
        ⟨⟨false,18076051124⟩,⟨false,18108346707⟩⟩, ⟨⟨true,1689985777⟩,⟨true,1685830700⟩⟩,
        ⟨⟨false,164810252⟩,⟨false,165333706⟩⟩, ⟨⟨true,16626228⟩,⟨true,16560971⟩⟩,
        ⟨⟨false,1698783⟩,⟨false,1707008⟩⟩, ⟨⟨true,178063⟩,⟨true,176870⟩⟩,
        ⟨⟨false,18569⟩,⟨false,18911⟩⟩, ⟨⟨true,2128⟩,⟨true,1874⟩⟩,
        ⟨⟨false,118⟩,⟨false,362⟩⟩, ⟨⟨true,160⟩,⟨false,82⟩⟩], [
        ⟨⟨false,3041920416745⟩,⟨false,3042556489321⟩⟩,
        ⟨⟨true,205532520712⟩,⟨true,205292751412⟩⟩,
        ⟨⟨false,18158762953⟩,⟨false,18191133225⟩⟩, ⟨⟨true,1698311888⟩,⟨true,1694142614⟩⟩,
        ⟨⟨false,165662963⟩,⟨false,166188561⟩⟩, ⟨⟨true,16715366⟩,⟨true,16649801⟩⟩,
        ⟨⟨false,1708148⟩,⟨false,1716417⟩⟩, ⟨⟨true,179062⟩,⟨true,177867⟩⟩,
        ⟨⟨false,18676⟩,⟨false,19018⟩⟩, ⟨⟨true,2140⟩,⟨true,1886⟩⟩,
        ⟨⟨false,121⟩,⟨false,363⟩⟩, ⟨⟨true,161⟩,⟨false,82⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩,
        ⟨⟨true,144⟩,⟨false,96⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,3176554459032⟩,⟨false,3177214594027⟩⟩, [
        ⟨⟨false,3167358511383⟩,⟨false,3168025877996⟩⟩,
        ⟨⟨true,198993809735⟩,⟨true,198745247000⟩⟩,
        ⟨⟨false,18326707402⟩,⟨false,18359676256⟩⟩, ⟨⟨true,1678541605⟩,⟨true,1674339964⟩⟩,
        ⟨⟨false,165349772⟩,⟨false,165876369⟩⟩, ⟨⟨true,16600094⟩,⟨true,16534605⟩⟩,
        ⟨⟨false,1700059⟩,⟨false,1708343⟩⟩, ⟨⟨true,178021⟩,⟨true,176780⟩⟩,
        ⟨⟨false,18553⟩,⟨false,18943⟩⟩, ⟨⟨true,2144⟩,⟨true,1842⟩⟩,
        ⟨⟨false,102⟩,⟨false,394⟩⟩, ⟨⟨true,176⟩,⟨false,114⟩⟩], [
        ⟨⟨false,3176554459032⟩,⟨false,3177214594027⟩⟩,
        ⟨⟨true,199834140460⟩,⟨true,199585505477⟩⟩,
        ⟨⟨false,18409690014⟩,⟨false,18442733407⟩⟩, ⟨⟨true,1686854599⟩,⟨true,1682638725⟩⟩,
        ⟨⟨false,166203135⟩,⟨false,166731879⟩⟩, ⟨⟨true,16689201⟩,⟨true,16623403⟩⟩,
        ⟨⟨false,1709426⟩,⟨false,1717753⟩⟩, ⟨⟨true,179020⟩,⟨true,177777⟩⟩,
        ⟨⟨false,18660⟩,⟨false,19050⟩⟩, ⟨⟨true,2156⟩,⟨true,1854⟩⟩,
        ⟨⟨false,105⟩,⟨false,395⟩⟩, ⟨⟨true,177⟩,⟨false,114⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩,
        ⟨⟨true,160⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,3256759057244⟩,⟨false,3257440159258⟩⟩, [
        ⟨⟨false,3247352027657⟩,⟨false,3248040658082⟩⟩,
        ⟨⟨true,193231532324⟩,⟨true,192977179773⟩⟩,
        ⟨⟨false,18747613292⟩,⟨false,18781332169⟩⟩, ⟨⟨true,1647371405⟩,⟨true,1643093036⟩⟩,
        ⟨⟨false,167688542⟩,⟨false,168222933⟩⟩, ⟨⟨true,16422421⟩,⟨true,16356130⟩⟩,
        ⟨⟨false,1713701⟩,⟨false,1722093⟩⟩, ⟨⟨true,176982⟩,⟨true,175688⟩⟩,
        ⟨⟨false,18613⟩,⟨false,19051⟩⟩, ⟨⟨true,2159⟩,⟨true,1809⟩⟩, ⟨⟨false,86⟩,⟨false,426⟩⟩,
        ⟨⟨true,192⟩,⟨false,146⟩⟩], [
        ⟨⟨false,3256759057244⟩,⟨false,3257440159258⟩⟩,
        ⟨⟨true,194056232163⟩,⟨true,193801816034⟩⟩,
        ⟨⟨false,18831768949⟩,⟨false,18865562366⟩⟩, ⟨⟨true,1655595264⟩,⟨true,1651302595⟩⟩,
        ⟨⟨false,168548755⟩,⟨false,169085310⟩⟩, ⟨⟨true,16510995⟩,⟨true,16444395⟩⟩,
        ⟨⟨false,1723108⟩,⟨false,1731546⟩⟩, ⟨⟨true,177978⟩,⟨true,176682⟩⟩,
        ⟨⟨false,18720⟩,⟨false,19158⟩⟩, ⟨⟨true,2171⟩,⟨true,1821⟩⟩, ⟨⟨false,89⟩,⟨false,427⟩⟩,
        ⟨⟨true,193⟩,⟨false,146⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩, ⟨⟨true,176⟩,⟨false,160⟩⟩,
        ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,3303139715775⟩,⟨false,3303836841217⟩⟩, [
        ⟨⟨false,3293490450193⟩,⟨false,3294195316456⟩⟩,
        ⟨⟨true,188529191784⟩,⟨true,188271020968⟩⟩,
        ⟨⟨false,19230233567⟩,⟨false,19264627187⟩⟩, ⟨⟨true,1597487200⟩,⟨true,1593112673⟩⟩,
        ⟨⟨false,172880628⟩,⟨false,173427615⟩⟩, ⟨⟨true,15878377⟩,⟨true,15810400⟩⟩,
        ⟨⟨false,1771074⟩,⟨false,1779706⟩⟩, ⟨⟨true,170913⟩,⟨true,169547⟩⟩,
        ⟨⟨false,19240⟩,⟨false,19728⟩⟩, ⟨⟨true,2112⟩,⟨true,1714⟩⟩, ⟨⟨false,71⟩,⟨false,459⟩⟩,
        ⟨⟨true,208⟩,⟨false,178⟩⟩], [
        ⟨⟨false,3303139715775⟩,⟨false,3303836841217⟩⟩,
        ⟨⟨true,189328854271⟩,⟨true,189070625842⟩⟩,
        ⟨⟨false,19316995290⟩,⟨false,19351464099⟩⟩, ⟨⟨true,1605437943⟩,⟨true,1601048930⟩⟩,
        ⟨⟨false,173769653⟩,⟨false,174318840⟩⟩, ⟨⟨true,15963894⟩,⟨true,15895602⟩⟩,
        ⟨⟨false,1780809⟩,⟨false,1789488⟩⟩, ⟨⟨true,171875⟩,⟨true,170507⟩⟩,
        ⟨⟨false,19350⟩,⟨false,19840⟩⟩, ⟨⟨true,2124⟩,⟨true,1726⟩⟩, ⟨⟨false,74⟩,⟨false,460⟩⟩,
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
    ⟨true, ⟨⟨false,3076556434870⟩,⟨false,3077859533493⟩⟩, [
        ⟨⟨false,3059243572173⟩,⟨false,3060553897002⟩⟩,
        ⟨⟨true,324186097306⟩,⟨true,323829885918⟩⟩,
        ⟨⟨false,34487331480⟩,⟨false,34549951683⟩⟩, ⟨⟨true,3703959630⟩,⟨true,3694443668⟩⟩,
        ⟨⟨false,397996675⟩,⟨false,399342034⟩⟩, ⟨⟨true,43288090⟩,⟨true,43105730⟩⟩,
        ⟨⟨false,4692371⟩,⟨false,4716450⟩⟩, ⟨⟨true,516382⟩,⟨true,513231⟩⟩,
        ⟨⟨false,56373⟩,⟨false,56806⟩⟩, ⟨⟨true,6292⟩,⟨true,6202⟩⟩,
        ⟨⟨false,665⟩,⟨false,720⟩⟩, ⟨⟨true,102⟩,⟨true,54⟩⟩], [
        ⟨⟨false,3076556434870⟩,⟨false,3077859533493⟩⟩,
        ⟨⟨true,326041425885⟩,⟨true,325684577923⟩⟩,
        ⟨⟨false,34687140752⟩,⟨false,34749989919⟩⟩, ⟨⟨true,3725644091⟩,⟨true,3716085037⟩⟩,
        ⟨⟨false,400352573⟩,⟨false,401704716⟩⟩, ⟨⟨true,43546767⟩,⟨true,43363423⟩⟩,
        ⟨⟨false,4720686⟩,⟨false,4744899⟩⟩, ⟨⟨true,519522⟩,⟨true,516358⟩⟩,
        ⟨⟨false,56720⟩,⟨false,57155⟩⟩, ⟨⟨true,6332⟩,⟨true,6240⟩⟩,
        ⟨⟨false,670⟩,⟨false,724⟩⟩, ⟨⟨true,102⟩,⟨true,54⟩⟩, ⟨⟨true,13⟩,⟨false,37⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,4694660942242⟩,⟨false,4696534463565⟩⟩, [
        ⟨⟨false,4672524693932⟩,⟨false,4674409067127⟩⟩,
        ⟨⟨true,448177036676⟩,⟨true,447661213018⟩⟩,
        ⟨⟨false,44104386455⟩,⟨false,44189135655⟩⟩, ⟨⟨true,4461687503⟩,⟨true,4449610441⟩⟩,
        ⟨⟨false,457906228⟩,⟨false,459524831⟩⟩, ⟨⟨true,48113837⟩,⟨true,47903567⟩⟩,
        ⟨⟨false,5079914⟩,⟨false,5106790⟩⟩, ⟨⟨true,548222⟩,⟨true,544763⟩⟩,
        ⟨⟨false,58941⟩,⟨false,59439⟩⟩, ⟨⟨true,6532⟩,⟨true,6392⟩⟩,
        ⟨⟨false,661⟩,⟨false,765⟩⟩, ⟨⟨true,134⟩,⟨true,38⟩⟩], [
        ⟨⟨false,4694660942242⟩,⟨false,4696534463565⟩⟩,
        ⟨⟨true,450411256464⟩,⟨true,449894664847⟩⟩,
        ⟨⟨false,44334244655⟩,⟨false,44419268406⟩⟩, ⟨⟨true,4485785143⟩,⟨true,4473658343⟩⟩,
        ⟨⟨false,460456525⟩,⟨false,462082706⟩⟩, ⟨⟨true,48388426⟩,⟨true,48177088⟩⟩,
        ⟨⟨false,5109527⟩,⟨false,5136549⟩⟩, ⟨⟨true,551469⟩,⟨true,547999⟩⟩,
        ⟨⟨false,59296⟩,⟨false,59796⟩⟩, ⟨⟨true,6572⟩,⟨true,6430⟩⟩,
        ⟨⟨false,666⟩,⟨false,769⟩⟩, ⟨⟨true,134⟩,⟨true,38⟩⟩, ⟨⟨true,29⟩,⟨false,69⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,5517969517924⟩,⟨false,5520075399916⟩⟩, [
        ⟨⟨false,5494877992270⟩,⟨false,5496996012518⟩⟩,
        ⟨⟨true,487216458447⟩,⟨true,486630157235⟩⟩,
        ⟨⟨false,46009083973⟩,⟨false,46100508219⟩⟩, ⟨⟨true,4557841957⟩,⟨true,4545251818⟩⟩,
        ⟨⟨false,462820104⟩,⟨false,464475062⟩⟩, ⟨⟨true,48373685⟩,⟨true,48160911⟩⟩,
        ⟨⟨false,5093594⟩,⟨false,5120666⟩⟩, ⟨⟨true,548994⟩,⟨true,545479⟩⟩,
        ⟨⟨false,58961⟩,⟨false,59507⟩⟩, ⟨⟨true,6564⟩,⟨true,6376⟩⟩,
        ⟨⟨false,645⟩,⟨false,797⟩⟩, ⟨⟨true,166⟩,⟨true,22⟩⟩], [
        ⟨⟨false,5517969517924⟩,⟨false,5520075399916⟩⟩,
        ⟨⟨true,489498673124⟩,⟨true,488911576618⟩⟩,
        ⟨⟨false,46241406690⟩,⟨false,46333111939⟩⟩, ⟨⟨true,4582069298⟩,⟨true,4569428797⟩⟩,
        ⟨⟨false,465377271⟩,⟨false,467039856⟩⟩, ⟨⟨true,48648649⟩,⟨true,48434802⟩⟩,
        ⟨⟨false,5123226⟩,⟨false,5150445⟩⟩, ⟨⟨true,552242⟩,⟨true,548715⟩⟩,
        ⟨⟨false,59316⟩,⟨false,59864⟩⟩, ⟨⟨true,6604⟩,⟨true,6414⟩⟩,
        ⟨⟨false,650⟩,⟨false,801⟩⟩, ⟨⟨true,166⟩,⟨true,22⟩⟩, ⟨⟨true,45⟩,⟨false,101⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,5923228840383⟩,⟨false,5925420906853⟩⟩, [
        ⟨⟨false,5900058543794⟩,⟨false,5902262944219⟩⟩,
        ⟨⟨true,494437481139⟩,⟨true,493820131611⟩⟩,
        ⟨⟨false,46165739289⟩,⟨false,46258497653⟩⟩, ⟨⟨true,4561639067⟩,⟨true,4548999647⟩⟩,
        ⟨⟨false,462914566⟩,⟨false,464571311⟩⟩, ⟨⟨true,48376231⟩,⟨true,48163357⟩⟩,
        ⟨⟨false,5093641⟩,⟨false,5120761⟩⟩, ⟨⟨true,549026⟩,⟨true,545463⟩⟩,
        ⟨⟨false,58945⟩,⟨false,59539⟩⟩, ⟨⟨true,6596⟩,⟨true,6360⟩⟩,
        ⟨⟨false,629⟩,⟨false,829⟩⟩, ⟨⟨true,198⟩,⟨true,6⟩⟩], [
        ⟨⟨false,5923228840383⟩,⟨false,5925420906853⟩⟩,
        ⟨⟨true,496721584836⟩,⟨true,496103435041⟩⟩,
        ⟨⟨false,46398109499⟩,⟨false,46491149249⟩⟩, ⟨⟨true,4585867663⟩,⟨true,4573177867⟩⟩,
        ⟨⟨false,465471769⟩,⟨false,467136139⟩⟩, ⟨⟨true,48651196⟩,⟨true,48437249⟩⟩,
        ⟨⟨false,5123273⟩,⟨false,5150540⟩⟩, ⟨⟨true,552274⟩,⟨true,548699⟩⟩,
        ⟨⟨false,59300⟩,⟨false,59896⟩⟩, ⟨⟨true,6636⟩,⟨true,6398⟩⟩,
        ⟨⟨false,634⟩,⟨false,833⟩⟩, ⟨⟨true,198⟩,⟨true,6⟩⟩, ⟨⟨true,61⟩,⟨false,133⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,6116203957841⟩,⟨false,6118438257500⟩⟩, [
        ⟨⟨false,6093012350103⟩,⟨false,6095259098476⟩⟩,
        ⟨⟨true,492104034320⟩,⟨true,491472787711⟩⟩,
        ⟨⟨false,46208070819⟩,⟨false,46301171184⟩⟩, ⟨⟨true,4560754202⟩,⟨true,4548104135⟩⟩,
        ⟨⟨false,462934532⟩,⟨false,464591650⟩⟩, ⟨⟨true,48375779⟩,⟨true,48162850⟩⟩,
        ⟨⟨false,5093633⟩,⟨false,5120801⟩⟩, ⟨⟨true,549043⟩,⟨true,545432⟩⟩,
        ⟨⟨false,58929⟩,⟨false,59571⟩⟩, ⟨⟨true,6613⟩,⟨true,6329⟩⟩,
        ⟨⟨false,613⟩,⟨false,861⟩⟩, ⟨⟨true,215⟩,⟨false,25⟩⟩], [
        ⟨⟨false,6116203957841⟩,⟨false,6118438257500⟩⟩,
        ⟨⟨true,494387691559⟩,⟨true,493755647302⟩⟩,
        ⟨⟨false,46440451105⟩,⟨false,46533832855⟩⟩, ⟨⟨true,4584982560⟩,⟨true,4572282118⟩⟩,
        ⟨⟨false,465491739⟩,⟨false,467156484⟩⟩, ⟨⟨true,48650744⟩,⟨true,48436742⟩⟩,
        ⟨⟨false,5123265⟩,⟨false,5150580⟩⟩, ⟨⟨true,552291⟩,⟨true,548668⟩⟩,
        ⟨⟨false,59284⟩,⟨false,59928⟩⟩, ⟨⟨true,6653⟩,⟨true,6367⟩⟩,
        ⟨⟨false,618⟩,⟨false,865⟩⟩, ⟨⟨true,215⟩,⟨false,25⟩⟩, ⟨⟨true,77⟩,⟨false,165⟩⟩,
        ⟨⟨true,145⟩,⟨false,95⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,6205095968898⟩,⟨false,6207358936317⟩⟩, [
        ⟨⟨false,6181821436838⟩,⟨false,6184097080965⟩⟩,
        ⟨⟨true,488349935684⟩,⟨true,487712286874⟩⟩,
        ⟨⟨false,46373350582⟩,⟨false,46466953299⟩⟩, ⟨⟨true,4553194393⟩,⟨true,4540512295⟩⟩,
        ⟨⟨false,463292265⟩,⟨false,464951522⟩⟩, ⟨⟨true,48358356⟩,⟨true,48145261⟩⟩,
        ⟨⟨false,5094483⟩,⟨false,5121704⟩⟩, ⟨⟨true,549021⟩,⟨true,545362⟩⟩,
        ⟨⟨false,58913⟩,⟨false,59603⟩⟩, ⟨⟨true,6629⟩,⟨true,6297⟩⟩,
        ⟨⟨false,597⟩,⟨false,893⟩⟩, ⟨⟨true,231⟩,⟨false,57⟩⟩], [
        ⟨⟨false,6205095968898⟩,⟨false,6207358936317⟩⟩,
        ⟨⟨true,490629800397⟩,⟨true,489991358804⟩⟩,
        ⟨⟨false,46605910425⟩,⟨false,46699794436⟩⟩, ⟨⟨true,4577413999⟩,⟨true,4564681515⟩⟩,
        ⟨⟨false,465849911⟩,⟨false,467516793⟩⟩, ⟨⟨true,48633298⟩,⟨true,48419128⟩⟩,
        ⟨⟨false,5124115⟩,⟨false,5151483⟩⟩, ⟨⟨true,552269⟩,⟨true,548598⟩⟩,
        ⟨⟨false,59268⟩,⟨false,59960⟩⟩, ⟨⟨true,6669⟩,⟨true,6335⟩⟩,
        ⟨⟨false,602⟩,⟨false,897⟩⟩, ⟨⟨true,231⟩,⟨false,57⟩⟩, ⟨⟨true,93⟩,⟨false,197⟩⟩,
        ⟨⟨true,161⟩,⟨false,127⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,6244708985552⟩,⟨false,6246988909543⟩⟩, [
        ⟨⟨false,6221328220010⟩,⟨false,6223620980736⟩⟩,
        ⟨⟨true,485477457215⟩,⟨true,484836748653⟩⟩,
        ⟨⟨false,46585148754⟩,⟨false,46679167086⟩⟩, ⟨⟨true,4537356433⟩,⟨true,4524630689⟩⟩,
        ⟨⟨false,464492943⟩,⟨false,466156411⟩⟩, ⟨⟨true,48266153⟩,⟨true,48052617⟩⟩,
        ⟨⟨false,5101634⟩,⟨false,5128938⟩⟩, ⟨⟨true,548482⟩,⟨true,544771⟩⟩,
        ⟨⟨false,58933⟩,⟨false,59671⟩⟩, ⟨⟨true,6645⟩,⟨true,6265⟩⟩,
        ⟨⟨false,581⟩,⟨false,925⟩⟩, ⟨⟨true,247⟩,⟨false,89⟩⟩], [
        ⟨⟨false,6244708985552⟩,⟨false,6246988909543⟩⟩,
        ⟨⟨true,487749378138⟩,⟨true,487107881475⟩⟩,
        ⟨⟨false,46818310828⟩,⟨false,46912610575⟩⟩, ⟨⟨true,4561529776⟩,⟨true,4548753608⟩⟩,
        ⟨⟨false,467054191⟩,⟨false,468725288⟩⟩, ⟨⟨true,48540815⟩,⟨true,48326197⟩⟩,
        ⟨⟨false,5131286⟩,⟨false,5158738⟩⟩, ⟨⟨true,551728⟩,⟨true,548006⟩⟩,
        ⟨⟨false,59288⟩,⟨false,60028⟩⟩, ⟨⟨true,6685⟩,⟨true,6303⟩⟩,
        ⟨⟨false,586⟩,⟨false,929⟩⟩, ⟨⟨true,247⟩,⟨false,89⟩⟩, ⟨⟨true,109⟩,⟨false,229⟩⟩,
        ⟨⟨true,177⟩,⟨false,159⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,6261786582768⟩,⟨false,6264075652163⟩⟩, [
        ⟨⟨false,6238314022795⟩,⟨false,6240616009301⟩⟩,
        ⟨⟨true,483721244437⟩,⟨true,483078859526⟩⟩,
        ⟨⟨false,46768011434⟩,⟨false,46862305499⟩⟩, ⟨⟨true,4518180446⟩,⟨true,4505413815⟩⟩,
        ⟨⟨false,466518226⟩,⟨false,468187191⟩⟩, ⟨⟨true,48050753⟩,⟨true,47836494⟩⟩,
        ⟨⟨false,5124681⟩,⟨false,5152117⟩⟩, ⟨⟨true,546017⟩,⟨true,542251⟩⟩,
        ⟨⟨false,59180⟩,⟨false,59966⟩⟩, ⟨⟨true,6641⟩,⟨true,6213⟩⟩,
        ⟨⟨false,565⟩,⟨false,957⟩⟩, ⟨⟨true,263⟩,⟨false,121⟩⟩], [
        ⟨⟨false,6261786582768⟩,⟨false,6264075652163⟩⟩,
        ⟨⟨true,485983538404⟩,⟨true,485340368838⟩⟩,
        ⟨⟨false,47002190228⟩,⟨false,47096766089⟩⟩, ⟨⟨true,4542245645⟩,⟨true,4529428494⟩⟩,
        ⟨⟨false,469091054⟩,⟨false,470767667⟩⟩, ⟨⟨true,48324167⟩,⟨true,48108821⟩⟩,
        ⟨⟨false,5154468⟩,⟨false,5182053⟩⟩, ⟨⟨true,549250⟩,⟨true,545469⟩⟩,
        ⟨⟨false,59535⟩,⟨false,60324⟩⟩, ⟨⟨true,6681⟩,⟨true,6251⟩⟩,
        ⟨⟨false,570⟩,⟨false,961⟩⟩, ⟨⟨true,263⟩,⟨false,121⟩⟩, ⟨⟨true,125⟩,⟨false,261⟩⟩,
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
        (hz : (⟨⟨true,581472495458⟩,⟨true,570900268268⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 2 bands d0 d1 θ :=
    enclose (p := 2) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,581472495458⟩,⟨true,570900268268⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA112) (ab := accB112)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z24B1
