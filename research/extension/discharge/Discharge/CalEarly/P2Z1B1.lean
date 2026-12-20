import Discharge.CalEarly.P2Z1D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z1B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P2Z1D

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

private def midA : Iv := ⟨⟨false,14543458385002⟩,⟨false,14545538987350⟩⟩
private def halfA : Iv := ⟨⟨false,3793318172854⟩,⟨false,3793366458174⟩⟩
private def midB : Iv := ⟨⟨false,22341245134834⟩,⟨false,22343442413213⟩⟩
private def halfB : Iv := ⟨⟨false,4004468576971⟩,⟨false,4004536967694⟩⟩
private def midDiff : Iv := ⟨⟨true,7797903425866⟩,⟨true,7797786749828⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3883542354842⟩,⟨true,3883483043574⟩⟩,
    ⟨⟨false,129375176765⟩,⟨false,129375614552⟩⟩, ⟨⟨false,811701844⟩,⟨false,811800042⟩⟩,
    ⟨⟨true,15789629⟩,⟨true,15788588⟩⟩, ⟨⟨true,769066⟩,⟨true,768997⟩⟩,
    ⟨⟨false,15111⟩,⟨false,15117⟩⟩, ⟨⟨false,808⟩,⟨false,812⟩⟩, ⟨⟨true,10⟩,⟨true,8⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3883479255755⟩,⟨false,3883546175230⟩⟩,
    ⟨⟨false,131893497668⟩,⟨false,131894502296⟩⟩, ⟨⟨false,1164439345⟩,⟨false,1164537329⟩⟩,
    ⟨⟨true,13633172⟩,⟨true,13633021⟩⟩, ⟨⟨true,1033300⟩,⟨true,1033199⟩⟩,
    ⟨⟨false,11015⟩,⟨false,11020⟩⟩, ⟨⟨false,1329⟩,⟨false,1333⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1135854573175⟩,⟨false,1136175035277⟩⟩, [
        ⟨⟨false,1129755544452⟩,⟨false,1130079589393⟩⟩,
        ⟨⟨true,116900865856⟩,⟨true,116798313366⟩⟩,
        ⟨⟨false,12151678401⟩,⟨false,12170074348⟩⟩, ⟨⟨true,1274843002⟩,⟨true,1272051777⟩⟩,
        ⟨⟨false,133951401⟩,⟨false,134342478⟩⟩, ⟨⟨true,14238219⟩,⟨true,14185854⟩⟩,
        ⟨⟨false,1510457⟩,⟨false,1517293⟩⟩, ⟨⟨true,162541⟩,⟨true,161639⟩⟩,
        ⟨⟨false,17369⟩,⟨false,17509⟩⟩, ⟨⟨true,1913⟩,⟨true,1856⟩⟩,
        ⟨⟨false,179⟩,⟨false,228⟩⟩, ⟨⟨true,48⟩,⟨false,2⟩⟩], [
        ⟨⟨false,1135854573175⟩,⟨false,1136175035277⟩⟩,
        ⟨⟨true,117539400247⟩,⟨true,117436785615⟩⟩,
        ⟨⟨false,12218913710⟩,⟨false,12237365086⟩⟩, ⟨⟨true,1281974989⟩,⟨true,1279172418⟩⟩,
        ⟨⟨false,134709613⟩,⟨false,135102505⟩⟩, ⟨⟨true,14319636⟩,⟨true,14267001⟩⟩,
        ⟨⟨false,1519184⟩,⟨false,1526059⟩⟩, ⟨⟨true,163489⟩,⟨true,162581⟩⟩,
        ⟨⟨false,17470⟩,⟨false,17613⟩⟩, ⟨⟨true,1923⟩,⟨true,1867⟩⟩,
        ⟨⟨false,180⟩,⟨false,228⟩⟩, ⟨⟨true,48⟩,⟨false,2⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1923440161678⟩,⟨false,1923932628223⟩⟩, [
        ⟨⟨false,1915121588046⟩,⟨false,1915619712406⟩⟩,
        ⟨⟨true,175560588751⟩,⟨true,175396651975⟩⟩,
        ⟨⟨false,16577816660⟩,⟨false,16604861929⟩⟩, ⟨⟨true,1614074048⟩,⟨true,1610288363⟩⟩,
        ⟨⟨false,160082260⟩,⟨false,160578019⟩⟩, ⟨⟨true,16288016⟩,⟨true,16225116⟩⟩,
        ⟨⟨false,1671069⟩,⟨false,1678961⟩⟩, ⟨⟨true,175415⟩,⟨true,174383⟩⟩,
        ⟨⟨false,18368⟩,⟨false,18563⟩⟩, ⟨⟨true,2020⟩,⟨true,1914⟩⟩,
        ⟨⟨false,165⟩,⟨false,262⟩⟩, ⟨⟨true,80⟩,⟨false,18⟩⟩], [
        ⟨⟨false,1923440161678⟩,⟨false,1923932628223⟩⟩,
        ⟨⟨true,176368751415⟩,⟨true,176204741215⟩⟩,
        ⟨⟨false,16658156247⟩,⟨false,16685271886⟩⟩, ⟨⟨true,1622231071⟩,⟨true,1618431699⟩⟩,
        ⟨⟨false,160921031⟩,⟨false,161418888⟩⟩, ⟨⟨true,16375863⟩,⟨true,16312661⟩⟩,
        ⟨⟨false,1680313⟩,⟨false,1688243⟩⟩, ⟨⟨true,176405⟩,⟨true,175365⟩⟩,
        ⟨⟨false,18472⟩,⟨false,18671⟩⟩, ⟨⟨true,2030⟩,⟨true,1925⟩⟩,
        ⟨⟨false,166⟩,⟨false,262⟩⟩, ⟨⟨true,80⟩,⟨false,18⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2453568672107⟩,⟨false,2454143436615⟩⟩, [
        ⟨⟨false,2444678346964⟩,⟨false,2445259665757⟩⟩,
        ⟨⟨true,199769266964⟩,⟨true,199568591609⟩⟩,
        ⟨⟨false,17717985885⟩,⟨false,17748523105⟩⟩, ⟨⟨true,1669698671⟩,⟨true,1665648760⟩⟩,
        ⟨⟨false,162837831⟩,⟨false,163351939⟩⟩, ⟨⟨true,16429307⟩,⟨true,16365156⟩⟩,
        ⟨⟨false,1678293⟩,⟨false,1686303⟩⟩, ⟨⟨true,175822⟩,⟨true,174741⟩⟩,
        ⟨⟨false,18367⟩,⟨false,18611⟩⟩, ⟨⟨true,2052⟩,⟨true,1898⟩⟩,
        ⟨⟨false,149⟩,⟨false,294⟩⟩, ⟨⟨true,112⟩,⟨false,34⟩⟩], [
        ⟨⟨false,2453568672107⟩,⟨false,2454143436615⟩⟩,
        ⟨⟨true,200605196472⟩,⟨true,200404441618⟩⟩,
        ⟨⟨false,17799707277⟩,⟨false,17830317818⟩⟩, ⟨⟨true,1677926223⟩,⟨true,1673862325⟩⟩,
        ⟨⟨false,163680235⟩,⟨false,164196467⟩⟩, ⟨⟨true,16517347⟩,⟨true,16452894⟩⟩,
        ⟨⟨false,1687549⟩,⟨false,1695594⟩⟩, ⟨⟨true,176812⟩,⟨true,175723⟩⟩,
        ⟨⟨false,18471⟩,⟨false,18719⟩⟩, ⟨⟨true,2062⟩,⟨true,1909⟩⟩,
        ⟨⟨false,150⟩,⟨false,294⟩⟩, ⟨⟨true,112⟩,⟨false,34⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2799964693796⟩,⟨false,2800571560087⟩⟩, [
        ⟨⟨false,2791014793208⟩,⟨false,2791628378335⟩⟩,
        ⟨⟨true,205501415740⟩,⟨true,205278467113⟩⟩,
        ⟨⟨false,17836490137⟩,⟨false,17867958129⟩⟩, ⟨⟨true,1672456817⟩,⟨true,1668373690⟩⟩,
        ⟨⟨false,162904124⟩,⟨false,163419412⟩⟩, ⟨⟨true,16431039⟩,⟨true,16366811⟩⟩,
        ⟨⟨false,1678316⟩,⟨false,1686374⟩⟩, ⟨⟨true,175854⟩,⟨true,174725⟩⟩,
        ⟨⟨false,18351⟩,⟨false,18643⟩⟩, ⟨⟨true,2084⟩,⟨true,1882⟩⟩,
        ⟨⟨false,133⟩,⟨false,326⟩⟩, ⟨⟨true,144⟩,⟨false,50⟩⟩], [
        ⟨⟨false,2799964693796⟩,⟨false,2800571560087⟩⟩,
        ⟨⟨true,206338717702⟩,⟨true,206115686610⟩⟩,
        ⟨⟨false,17918244850⟩,⟨false,17949786411⟩⟩, ⟨⟨true,1680685220⟩,⟨true,1676588094⟩⟩,
        ⟨⟨false,163746552⟩,⟨false,164263961⟩⟩, ⟨⟨true,16519079⟩,⟨true,16454549⟩⟩,
        ⟨⟨false,1687572⟩,⟨false,1695665⟩⟩, ⟨⟨true,176844⟩,⟨true,175707⟩⟩,
        ⟨⟨false,18455⟩,⟨false,18751⟩⟩, ⟨⟨true,2094⟩,⟨true,1893⟩⟩,
        ⟨⟨false,134⟩,⟨false,326⟩⟩, ⟨⟨true,144⟩,⟨false,50⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,3019679162442⟩,⟨false,3020307207560⟩⟩, [
        ⟨⟨false,3010703275287⟩,⟨false,3011338155679⟩⟩,
        ⟨⟨true,202690025910⟩,⟨true,202453219897⟩⟩,
        ⟨⟨false,17888145052⟩,⟨false,17920004347⟩⟩, ⟨⟨true,1671373197⟩,⟨true,1667277497⟩⟩,
        ⟨⟨false,162928534⟩,⟨false,163444264⟩⟩, ⟨⟨true,16430481⟩,⟨true,16366198⟩⟩,
        ⟨⟨false,1678311⟩,⟨false,1686417⟩⟩, ⟨⟨true,175870⟩,⟨true,174693⟩⟩,
        ⟨⟨false,18335⟩,⟨false,18675⟩⟩, ⟨⟨true,2100⟩,⟨true,1850⟩⟩,
        ⟨⟨false,117⟩,⟨false,358⟩⟩, ⟨⟨true,160⟩,⟨false,82⟩⟩], [
        ⟨⟨false,3019679162442⟩,⟨false,3020307207560⟩⟩,
        ⟨⟨true,203526781217⟩,⟨true,203289896006⟩⟩,
        ⟨⟨false,17969912051⟩,⟨false,18001844978⟩⟩, ⟨⟨true,1679601311⟩,⟨true,1675491608⟩⟩,
        ⟨⟨false,163770968⟩,⟨false,164288821⟩⟩, ⟨⟨true,16518521⟩,⟨true,16453936⟩⟩,
        ⟨⟨false,1687567⟩,⟨false,1695708⟩⟩, ⟨⟨true,176860⟩,⟨true,175675⟩⟩,
        ⟨⟨false,18439⟩,⟨false,18783⟩⟩, ⟨⟨true,2110⟩,⟨true,1861⟩⟩,
        ⟨⟨false,118⟩,⟨false,358⟩⟩, ⟨⟨true,160⟩,⟨false,82⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩,
        ⟨⟨true,144⟩,⟨false,96⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,3154959899278⟩,⟨false,3155611976950⟩⟩, [
        ⟨⟨false,3145857664953⟩,⟨false,3146516884297⟩⟩,
        ⟨⟨true,196969372260⟩,⟨true,196723682140⟩⟩,
        ⟨⟨false,18140060111⟩,⟨false,18172593186⟩⟩, ⟨⟨true,1659870691⟩,⟨true,1655728328⟩⟩,
        ⟨⟨false,163470833⟩,⟨false,163989713⟩⟩, ⟨⟨true,16404215⟩,⟨true,16339697⟩⟩,
        ⟨⟨false,1679593⟩,⟨false,1687756⟩⟩, ⟨⟨true,175828⟩,⟨true,174603⟩⟩,
        ⟨⟨false,18319⟩,⟨false,18707⟩⟩, ⟨⟨true,2116⟩,⟨true,1818⟩⟩,
        ⟨⟨false,101⟩,⟨false,390⟩⟩, ⟨⟨true,176⟩,⟨false,114⟩⟩], [
        ⟨⟨false,3154959899278⟩,⟨false,3155611976950⟩⟩,
        ⟨⟨true,197800357282⟩,⟨true,197554596114⟩⟩,
        ⟨⟨false,18222099285⟩,⟨false,18254705841⟩⟩, ⟨⟨true,1668085622⟩,⟨true,1663929223⟩⟩,
        ⟨⟨false,164313920⟩,⟨false,164834925⟩⟩, ⟨⟨true,16492219⟩,⟨true,16427401⟩⟩,
        ⟨⟨false,1688853⟩,⟨false,1697048⟩⟩, ⟨⟨true,176818⟩,⟨true,175585⟩⟩,
        ⟨⟨false,18423⟩,⟨false,18815⟩⟩, ⟨⟨true,2126⟩,⟨true,1829⟩⟩,
        ⟨⟨false,102⟩,⟨false,390⟩⟩, ⟨⟨true,176⟩,⟨false,114⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩,
        ⟨⟨true,160⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,3235817583744⟩,⟨false,3236490706185⟩⟩, [
        ⟨⟨false,3226502558019⟩,⟨false,3227183119932⟩⟩,
        ⟨⟨true,191160274952⟩,⟨true,190908764271⟩⟩,
        ⟨⟨false,18564377570⟩,⟨false,18597663939⟩⟩, ⟨⟨true,1628448650⟩,⟨true,1624229229⟩⟩,
        ⟨⟨false,165828419⟩,⟨false,166355138⟩⟩, ⟨⟨true,16225119⟩,⟨true,16159797⟩⟩,
        ⟨⟨false,1693344⟩,⟨false,1701616⟩⟩, ⟨⟨true,174781⟩,⟨true,173501⟩⟩,
        ⟨⟨false,18379⟩,⟨false,18815⟩⟩, ⟨⟨true,2131⟩,⟨true,1785⟩⟩, ⟨⟨false,85⟩,⟨false,422⟩⟩,
        ⟨⟨true,192⟩,⟨false,146⟩⟩], [
        ⟨⟨false,3235817583744⟩,⟨false,3236490706185⟩⟩,
        ⟨⟨true,191975502881⟩,⟨true,191723929870⟩⟩,
        ⟨⟨false,18647599224⟩,⟨false,18680959070⟩⟩, ⟨⟨true,1636573732⟩,⟨true,1632340208⟩⟩,
        ⟨⟨false,166678414⟩,⟨false,167207267⟩⟩, ⟨⟨true,16312586⟩,⟨true,16246962⟩⟩,
        ⟨⟨false,1702645⟩,⟨false,1710950⟩⟩, ⟨⟨true,175769⟩,⟨true,174483⟩⟩,
        ⟨⟨false,18483⟩,⟨false,18923⟩⟩, ⟨⟨true,2141⟩,⟨true,1796⟩⟩, ⟨⟨false,86⟩,⟨false,422⟩⟩,
        ⟨⟨true,192⟩,⟨false,146⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩, ⟨⟨true,176⟩,⟨false,160⟩⟩,
        ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,3282732897912⟩,⟨false,3283422171152⟩⟩, [
        ⟨⟨false,3273172885856⟩,⟨false,3273869812368⟩⟩,
        ⟨⟨true,186404122488⟩,⟨true,186148757869⟩⟩,
        ⟨⟨false,19052479782⟩,⟨false,19086446492⟩⟩, ⟨⟨true,1578002155⟩,⟨true,1573685838⟩⟩,
        ⟨⟨false,171078565⟩,⟨false,171617974⟩⟩, ⟨⟨true,15675044⟩,⟨true,15608019⟩⟩,
        ⟨⟨false,1751347⟩,⟨false,1759862⟩⟩, ⟨⟨true,168645⟩,⟨true,167294⟩⟩,
        ⟨⟨false,19013⟩,⟨false,19502⟩⟩, ⟨⟨true,2084⟩,⟨true,1690⟩⟩, ⟨⟨false,70⟩,⟨false,455⟩⟩,
        ⟨⟨true,208⟩,⟨false,178⟩⟩], [
        ⟨⟨false,3282732897912⟩,⟨false,3283422171152⟩⟩,
        ⟨⟨true,187194030962⟩,⟨true,186938610011⟩⟩,
        ⟨⟨false,19138336634⟩,⟨false,19172377470⟩⟩, ⟨⟨true,1585851092⟩,⟨true,1581520490⟩⟩,
        ⟨⟨false,171957684⟩,⟨false,172499267⟩⟩, ⟨⟨true,15759420⟩,⟨true,15692087⟩⟩,
        ⟨⟨false,1760979⟩,⟨false,1769527⟩⟩, ⟨⟨true,169597⟩,⟨true,168240⟩⟩,
        ⟨⟨false,19123⟩,⟨false,19612⟩⟩, ⟨⟨true,2094⟩,⟨true,1700⟩⟩, ⟨⟨false,71⟩,⟨false,455⟩⟩,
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
    ⟨true, ⟨⟨false,3035071693434⟩,⟨false,3036352269004⟩⟩, [
        ⟨⟨false,3018005438558⟩,⟨false,3019294133369⟩⟩,
        ⟨⟨true,319691389083⟩,⟨true,319331794979⟩⟩,
        ⟨⟨false,33994269142⟩,⟨false,34057802387⟩⟩, ⟨⟨true,3649805203⟩,⟨true,3640137793⟩⟩,
        ⟨⟨false,391988000⟩,⟨false,393354845⟩⟩, ⟨⟨true,42623176⟩,⟨true,42437994⟩⟩,
        ⟨⟨false,4617855⟩,⟨false,4642296⟩⟩, ⟨⟨true,508076⟩,⟨true,504884⟩⟩,
        ⟨⟨false,55437⟩,⟨false,55873⟩⟩, ⟨⟨true,6186⟩,⟨true,6096⟩⟩,
        ⟨⟨false,653⟩,⟨false,708⟩⟩, ⟨⟨true,102⟩,⟨true,52⟩⟩], [
        ⟨⟨false,3035071693434⟩,⟨false,3036352269004⟩⟩,
        ⟨⟨true,321519486102⟩,⟨true,321159321339⟩⟩,
        ⟨⟨false,34191072226⟩,⟨false,34254830236⟩⟩, ⟨⟨true,3671155363⟩,⟨true,3661445044⟩⟩,
        ⟨⟨false,394306613⟩,⟨false,395680245⟩⟩, ⟨⟨true,42877678⟩,⟨true,42691512⟩⟩,
        ⟨⟨false,4645702⟩,⟨false,4670273⟩⟩, ⟨⟨true,511167⟩,⟨true,507956⟩⟩,
        ⟨⟨false,55775⟩,⟨false,56216⟩⟩, ⟨⟨true,6223⟩,⟨true,6134⟩⟩,
        ⟨⟨false,658⟩,⟨false,711⟩⟩, ⟨⟨true,102⟩,⟨true,52⟩⟩, ⟨⟨true,13⟩,⟨false,37⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,4637350762924⟩,⟨false,4639193422748⟩⟩, [
        ⟨⟨false,4615512506661⟩,⟨false,4617367252810⟩⟩,
        ⟨⟨true,442415046741⟩,⟨true,441893027300⟩⟩,
        ⟨⟨false,43508158127⟩,⟨false,43594280383⟩⟩, ⟨⟨true,4399136620⟩,⟨true,4386854929⟩⟩,
        ⟨⟨false,451200125⟩,⟨false,452845631⟩⟩, ⟨⟨true,47391461⟩,⟨true,47177855⟩⟩,
        ⟨⟨false,5000545⟩,⟨false,5027837⟩⟩, ⟨⟨true,539509⟩,⟨true,536012⟩⟩,
        ⟨⟨false,57969⟩,⟨false,58470⟩⟩, ⟨⟨true,6423⟩,⟨true,6283⟩⟩,
        ⟨⟨false,648⟩,⟨false,753⟩⟩, ⟨⟨true,134⟩,⟨true,36⟩⟩], [
        ⟨⟨false,4637350762924⟩,⟨false,4639193422748⟩⟩,
        ⟨⟨true,444617807629⟩,⟨true,444095103291⟩⟩,
        ⟨⟨false,43734662506⟩,⟨false,43821054442⟩⟩, ⟨⟨true,4422871044⟩,⟨true,4410539808⟩⟩,
        ⟨⟨false,453710718⟩,⟨false,455363809⟩⟩, ⟨⟨true,47661673⟩,⟨true,47446994⟩⟩,
        ⟨⟨false,5029671⟩,⟨false,5057103⟩⟩, ⟨⟨true,542707⟩,⟨true,539186⟩⟩,
        ⟨⟨false,58316⟩,⟨false,58823⟩⟩, ⟨⟨true,6461⟩,⟨true,6323⟩⟩,
        ⟨⟨false,654⟩,⟨false,756⟩⟩, ⟨⟨true,134⟩,⟨true,36⟩⟩, ⟨⟨true,29⟩,⟨false,69⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,5455710014949⟩,⟨false,5457782152905⟩⟩, [
        ⟨⟨false,5432923252334⟩,⟨false,5435008873096⟩⟩,
        ⟨⟨true,481198213832⟩,⟨true,480603873184⟩⟩,
        ⟨⟨false,45399126622⟩,⟨false,45492097982⟩⟩, ⟨⟨true,4494560884⟩,⟨true,4481753716⟩⟩,
        ⟨⟨false,456073247⟩,⟨false,457755906⟩⟩, ⟨⟨true,47649093⟩,⟨true,47432934⟩⟩,
        ⟨⟨false,5014097⟩,⟨false,5041589⟩⟩, ⟨⟨true,540273⟩,⟨true,536721⟩⟩,
        ⟨⟨false,57988⟩,⟨false,58538⟩⟩, ⟨⟨true,6455⟩,⟨true,6267⟩⟩,
        ⟨⟨false,632⟩,⟨false,785⟩⟩, ⟨⟨true,166⟩,⟨true,20⟩⟩], [
        ⟨⟨false,5455710014949⟩,⟨false,5457782152905⟩⟩,
        ⟨⟨true,483448599490⟩,⟨true,482853549887⟩⟩,
        ⟨⟨false,45628075355⟩,⟨false,45721322782⟩⟩, ⟨⟨true,4518423889⟩,⟨true,4505566550⟩⟩,
        ⟨⟨false,458590646⟩,⟨false,460280936⟩⟩, ⟨⟨true,47919676⟩,⟨true,47702440⟩⟩,
        ⟨⟨false,5043242⟩,⟨false,5070875⟩⟩, ⟨⟨true,543472⟩,⟨true,539896⟩⟩,
        ⟨⟨false,58335⟩,⟨false,58891⟩⟩, ⟨⟨true,6493⟩,⟨true,6307⟩⟩,
        ⟨⟨false,638⟩,⟨false,788⟩⟩, ⟨⟨true,166⟩,⟨true,20⟩⟩, ⟨⟨true,45⟩,⟨false,101⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,5860086953796⟩,⟨false,5862244315888⟩⟩, [
        ⟨⟨false,5837221721988⟩,⟨false,5839392783686⟩⟩,
        ⟨⟨true,488396450299⟩,⟨true,487769988964⟩⟩,
        ⟨⟨false,45555139277⟩,⟨false,45649481185⟩⟩, ⟨⟨true,4498341273⟩,⟨true,4485483684⟩⟩,
        ⟨⟨false,456167203⟩,⟨false,457851683⟩⟩, ⟨⟨true,47651626⟩,⟨true,47435363⟩⟩,
        ⟨⟨false,5014143⟩,⟨false,5041684⟩⟩, ⟨⟨true,540305⟩,⟨true,536705⟩⟩,
        ⟨⟨false,57972⟩,⟨false,58570⟩⟩, ⟨⟨true,6487⟩,⟨true,6251⟩⟩,
        ⟨⟨false,616⟩,⟨false,817⟩⟩, ⟨⟨true,198⟩,⟨true,4⟩⟩], [
        ⟨⟨false,5860086953796⟩,⟨false,5862244315888⟩⟩,
        ⟨⟨true,490648716195⟩,⟨true,490021541199⟩⟩,
        ⟨⟨false,45784135259⟩,⟨false,45878753618⟩⟩, ⟨⟨true,4522205524⟩,⟨true,4509297751⟩⟩,
        ⟨⟨false,458684635⟩,⟨false,460376747⟩⟩, ⟨⟨true,47922209⟩,⟨true,47704870⟩⟩,
        ⟨⟨false,5043288⟩,⟨false,5070970⟩⟩, ⟨⟨true,543504⟩,⟨true,539880⟩⟩,
        ⟨⟨false,58319⟩,⟨false,58923⟩⟩, ⟨⟨true,6525⟩,⟨true,6291⟩⟩,
        ⟨⟨false,622⟩,⟨false,820⟩⟩, ⟨⟨true,198⟩,⟨true,4⟩⟩, ⟨⟨true,61⟩,⟨false,133⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,6053394551643⟩,⟨false,6055593839120⟩⟩, [
        ⟨⟨false,6030507950512⟩,⟨false,6032721059429⟩⟩,
        ⟨⟨true,486057537456⟩,⟨true,485416599210⟩⟩,
        ⟨⟨false,45597572779⟩,⟨false,45692271263⟩⟩, ⟨⟨true,4497454336⟩,⟨true,4484585696⟩⟩,
        ⟨⟨false,456187211⟩,⟨false,457872080⟩⟩, ⟨⟨true,47651173⟩,⟨true,47434856⟩⟩,
        ⟨⟨false,5014135⟩,⟨false,5041724⟩⟩, ⟨⟨true,540322⟩,⟨true,536674⟩⟩,
        ⟨⟨false,57956⟩,⟨false,58602⟩⟩, ⟨⟨true,6504⟩,⟨true,6220⟩⟩,
        ⟨⟨false,600⟩,⟨false,849⟩⟩, ⟨⟨true,215⟩,⟨false,27⟩⟩], [
        ⟨⟨false,6053394551643⟩,⟨false,6055593839120⟩⟩,
        ⟨⟨true,488309355714⟩,⟨true,487667706510⟩⟩,
        ⟨⟨false,45826578862⟩,⟨false,45921553802⟩⟩, ⟨⟨true,4521318348⟩,⟨true,4508399521⟩⟩,
        ⟨⟨false,458704649⟩,⟨false,460397149⟩⟩, ⟨⟨true,47921756⟩,⟨true,47704363⟩⟩,
        ⟨⟨false,5043280⟩,⟨false,5071010⟩⟩, ⟨⟨true,543521⟩,⟨true,539849⟩⟩,
        ⟨⟨false,58303⟩,⟨false,58955⟩⟩, ⟨⟨true,6542⟩,⟨true,6260⟩⟩,
        ⟨⟨false,606⟩,⟨false,852⟩⟩, ⟨⟨true,215⟩,⟨false,27⟩⟩, ⟨⟨true,77⟩,⟨false,165⟩⟩,
        ⟨⟨true,145⟩,⟨false,95⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,6142792354587⟩,⟨false,6145020285228⟩⟩, [
        ⟨⟨false,6119822361092⟩,⟨false,6122064353419⟩⟩,
        ⟨⟨true,482282394365⟩,⟨true,481634754785⟩⟩,
        ⟨⟨false,45763763517⟩,⟨false,45858989109⟩⟩, ⟨⟨true,4489853740⟩,⟨true,4476951420⟩⟩,
        ⟨⟨false,456546823⟩,⟨false,458233934⟩⟩, ⟨⟨true,47633663⟩,⟨true,47417171⟩⟩,
        ⟨⟨false,5014989⟩,⟨false,5042632⟩⟩, ⟨⟨true,540300⟩,⟨true,536603⟩⟩,
        ⟨⟨false,57940⟩,⟨false,58634⟩⟩, ⟨⟨true,6520⟩,⟨true,6188⟩⟩,
        ⟨⟨false,584⟩,⟨false,881⟩⟩, ⟨⟨true,231⟩,⟨false,59⟩⟩], [
        ⟨⟨false,6142792354587⟩,⟨false,6145020285228⟩⟩,
        ⟨⟨true,484530399144⟩,⟨true,483882053744⟩⟩,
        ⟨⟨false,45992950124⟩,⟨false,46088452079⟩⟩, ⟨⟨true,4513708952⟩,⟨true,4500756438⟩⟩,
        ⟨⟨false,459064704⟩,⟨false,460759444⟩⟩, ⟨⟨true,47904225⟩,⟨true,47686655⟩⟩,
        ⟨⟨false,5044135⟩,⟨false,5071920⟩⟩, ⟨⟨true,543499⟩,⟨true,539778⟩⟩,
        ⟨⟨false,58287⟩,⟨false,58987⟩⟩, ⟨⟨true,6558⟩,⟨true,6228⟩⟩,
        ⟨⟨false,590⟩,⟨false,884⟩⟩, ⟨⟨true,231⟩,⟨false,59⟩⟩, ⟨⟨true,93⟩,⟨false,197⟩⟩,
        ⟨⟨true,161⟩,⟨false,127⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,6182790585158⟩,⟨false,6185035548039⟩⟩, [
        ⟨⟨false,6159713362397⟩,⟨false,6161972557042⟩⟩,
        ⟨⟨true,479382600688⟩,⟨true,478731753898⟩⟩,
        ⟨⟨false,45977530019⟩,⟨false,46073192228⟩⟩, ⟨⟨true,4473872057⟩,⟨true,4460923813⟩⟩,
        ⟨⟨false,457758126⟩,⟨false,459449675⟩⟩, ⟨⟨true,47540668⟩,⟨true,47323708⟩⟩,
        ⟨⟨false,5022199⟩,⟨false,5049924⟩⟩, ⟨⟨true,539757⟩,⟨true,536007⟩⟩,
        ⟨⟨false,57960⟩,⟨false,58702⟩⟩, ⟨⟨true,6536⟩,⟨true,6156⟩⟩,
        ⟨⟨false,568⟩,⟨false,913⟩⟩, ⟨⟨true,247⟩,⟨false,91⟩⟩], [
        ⟨⟨false,6182790585158⟩,⟨false,6185035548039⟩⟩,
        ⟨⟨true,481622588962⟩,⟨true,480971041399⟩⟩,
        ⟨⟨false,46207324230⟩,⟨false,46303262924⟩⟩, ⟨⟨true,4497680601⟩,⟨true,4484682127⟩⟩,
        ⟨⟨false,460279639⟩,⟨false,461978820⟩⟩, ⟨⟨true,47810946⟩,⟨true,47592907⟩⟩,
        ⟨⟨false,5051367⟩,⟨false,5079237⟩⟩, ⟨⟨true,542952⟩,⟨true,539179⟩⟩,
        ⟨⟨false,58307⟩,⟨false,59055⟩⟩, ⟨⟨true,6574⟩,⟨true,6196⟩⟩,
        ⟨⟨false,574⟩,⟨false,916⟩⟩, ⟨⟨true,247⟩,⟨false,91⟩⟩, ⟨⟨true,109⟩,⟨false,229⟩⟩,
        ⟨⟨true,177⟩,⟨false,159⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,6200104314508⟩,⟨false,6202358508363⟩⟩, [
        ⟨⟨false,6176934073999⟩,⟨false,6179202586391⟩⟩,
        ⟨⟨true,477602591091⟩,⟨true,476949996552⟩⟩,
        ⟨⟨false,46162819280⟩,⟨false,46258771564⟩⟩, ⟨⟨true,4454446965⟩,⟨true,4441455653⟩⟩,
        ⟨⟨false,459809149⟩,⟨false,461506493⟩⟩, ⟨⟨true,47322592⟩,⟨true,47104869⟩⟩,
        ⟨⟨false,5045527⟩,⟨false,5073389⟩⟩, ⟨⟨true,537266⟩,⟨true,533456⟩⟩,
        ⟨⟨false,58208⟩,⟨false,59000⟩⟩, ⟨⟨true,6532⟩,⟨true,6101⟩⟩,
        ⟨⟨false,552⟩,⟨false,945⟩⟩, ⟨⟨true,263⟩,⟨false,123⟩⟩], [
        ⟨⟨false,6200104314508⟩,⟨false,6202358508363⟩⟩,
        ⟨⟨true,479832826821⟩,⟨true,479179535263⟩⟩,
        ⟨⟨false,46393643186⟩,⟨false,46489872344⟩⟩, ⟨⟨true,4478146014⟩,⟨true,4465104373⟩⟩,
        ⟨⟨false,462342386⟩,⟨false,464047378⟩⟩, ⟨⟨true,47591605⟩,⟨true,47372801⟩⟩,
        ⟨⟨false,5074830⟩,⟨false,5102841⟩⟩, ⟨⟨true,540443⟩,⟨true,536613⟩⟩,
        ⟨⟨false,58559⟩,⟨false,59358⟩⟩, ⟨⟨true,6567⟩,⟨true,6141⟩⟩,
        ⟨⟨false,558⟩,⟨false,948⟩⟩, ⟨⟨true,263⟩,⟨false,123⟩⟩, ⟨⟨true,125⟩,⟨false,261⟩⟩,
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
        (hz : (⟨⟨true,1067794946206⟩,⟨true,1057222719015⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 2 bands d0 d1 θ :=
    enclose (p := 2) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,1067794946206⟩,⟨true,1057222719015⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA112) (ab := accB112)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z1B1
