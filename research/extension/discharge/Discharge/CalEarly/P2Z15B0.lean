import Discharge.CalEarly.P2Z15D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z15B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P2Z15D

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

private def midA : Iv := ⟨⟨false,14599503970077⟩,⟨false,14601583873013⟩⟩
private def halfA : Iv := ⟨⟨false,3794590792316⟩,⟨false,3794638910947⟩⟩
private def midB : Iv := ⟨⟨false,22400385454242⟩,⟨false,22402581734990⟩⟩
private def halfB : Iv := ⟨⟨false,4006290691845⟩,⟨false,4006358951034⟩⟩
private def midDiff : Iv := ⟨⟨true,7800997861979⟩,⟨true,7800881484164⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3885146164922⟩,⟨true,3885086680754⟩⟩,
    ⟨⟨false,129386284329⟩,⟨false,129386718274⟩⟩, ⟨⟨false,814352032⟩,⟨false,814450159⟩⟩,
    ⟨⟨true,15761814⟩,⟨true,15760779⟩⟩, ⟨⟨true,770783⟩,⟨true,770714⟩⟩,
    ⟨⟨false,15064⟩,⟨false,15070⟩⟩, ⟨⟨false,809⟩,⟨false,814⟩⟩, ⟨⟨true,10⟩,⟨true,8⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3885083944947⟩,⟨false,3885148933251⟩⟩,
    ⟨⟨false,131919841979⟩,⟨false,131920842415⟩⟩, ⟨⟨false,1167072578⟩,⟨false,1167170494⟩⟩,
    ⟨⟨true,13629401⟩,⟨true,13629256⟩⟩, ⟨⟨true,1035776⟩,⟨true,1035677⟩⟩,
    ⟨⟨false,10994⟩,⟨false,11000⟩⟩, ⟨⟨false,1334⟩,⟨false,1339⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1143402771493⟩,⟨false,1143725869455⟩⟩, [
        ⟨⟨false,1137268159026⟩,⟨false,1137594874358⟩⟩,
        ⟨⟨true,117630491752⟩,⟨true,117527001925⟩⟩,
        ⟨⟨false,12222560092⟩,⟨false,12241119961⟩⟩, ⟨⟨true,1281776376⟩,⟨true,1278961347⟩⟩,
        ⟨⟨false,134625782⟩,⟨false,135020024⟩⟩, ⟨⟨true,14304451⟩,⟨true,14251684⟩⟩,
        ⟨⟨false,1516877⟩,⟨false,1523757⟩⟩, ⟨⟨true,163170⟩,⟨true,162263⟩⟩,
        ⟨⟨false,17430⟩,⟨false,17571⟩⟩, ⟨⟨true,1921⟩,⟨true,1861⟩⟩,
        ⟨⟨false,179⟩,⟨false,228⟩⟩, ⟨⟨true,48⟩,⟨false,2⟩⟩], [
        ⟨⟨false,1143402771493⟩,⟨false,1143725869455⟩⟩,
        ⟨⟨true,118272495284⟩,⟨true,118168943037⟩⟩,
        ⟨⟨false,12290133980⟩,⟨false,12308749697⟩⟩, ⟨⟨true,1288941496⟩,⟨true,1286115034⟩⟩,
        ⟨⟨false,135387213⟩,⟨false,135783292⟩⟩, ⟨⟨true,14386180⟩,⟨true,14333145⟩⟩,
        ⟨⟨false,1525633⟩,⟨false,1532553⟩⟩, ⟨⟨true,164121⟩,⟨true,163211⟩⟩,
        ⟨⟨false,17528⟩,⟨false,17674⟩⟩, ⟨⟨true,1931⟩,⟨true,1874⟩⟩,
        ⟨⟨false,180⟩,⟨false,231⟩⟩, ⟨⟨true,48⟩,⟨false,2⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1934759006420⟩,⟨false,1935255313907⟩⟩, [
        ⟨⟨false,1926396737955⟩,⟨false,1926898752817⟩⟩,
        ⟨⟨true,176537598432⟩,⟨true,176372257804⟩⟩,
        ⟨⟨false,16664858216⟩,⟨false,16692128400⟩⟩, ⟨⟨true,1622062502⟩,⟨true,1618246618⟩⟩,
        ⟨⟨false,160823532⟩,⟨false,161323061⟩⟩, ⟨⟨true,16358434⟩,⟨true,16295079⟩⟩,
        ⟨⟨false,1677731⟩,⟨false,1685672⟩⟩, ⟨⟨true,176058⟩,⟨true,175019⟩⟩,
        ⟨⟨false,18429⟩,⟨false,18625⟩⟩, ⟨⟨true,2029⟩,⟨true,1919⟩⟩,
        ⟨⟨false,165⟩,⟨false,262⟩⟩, ⟨⟨true,80⟩,⟨false,18⟩⟩], [
        ⟨⟨false,1934759006420⟩,⟨false,1935255313907⟩⟩,
        ⟨⟨true,177349756705⟩,⟨true,177184342361⟩⟩,
        ⟨⟨false,16745569976⟩,⟨false,16772911019⟩⟩, ⟨⟨true,1630254743⟩,⟨true,1626425077⟩⟩,
        ⟨⟨false,161665643⟩,⟨false,162167295⟩⟩, ⟨⟨true,16446601⟩,⟨true,16382946⟩⟩,
        ⟨⟨false,1687001⟩,⟨false,1694983⟩⟩, ⟨⟨true,177050⟩,⟨true,176008⟩⟩,
        ⟨⟨false,18530⟩,⟨false,18732⟩⟩, ⟨⟨true,2039⟩,⟨true,1932⟩⟩,
        ⟨⟨false,166⟩,⟨false,265⟩⟩, ⟨⟨true,80⟩,⟨false,18⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2466431944246⟩,⟨false,2467011067162⟩⟩, [
        ⟨⟨false,2457497323551⟩,⟨false,2458083054705⟩⟩,
        ⟨⟨true,200793554640⟩,⟨true,200591256649⟩⟩,
        ⟨⟨false,17806216450⟩,⟨false,17836995572⟩⟩, ⟨⟨true,1677698413⟩,⟨true,1673617283⟩⟩,
        ⟨⟨false,163577336⟩,⟨false,164095271⟩⟩, ⟨⟨true,16499524⟩,⟨true,16434916⟩⟩,
        ⟨⟨false,1684939⟩,⟨false,1692996⟩⟩, ⟨⟨true,176465⟩,⟨true,175376⟩⟩,
        ⟨⟨false,18429⟩,⟨false,18673⟩⟩, ⟨⟨true,2061⟩,⟨true,1903⟩⟩,
        ⟨⟨false,149⟩,⟨false,294⟩⟩, ⟨⟨true,112⟩,⟨false,34⟩⟩], [
        ⟨⟨false,2466431944246⟩,⟨false,2467011067162⟩⟩,
        ⟨⟨true,201633485124⟩,⟨true,201431107335⟩⟩,
        ⟨⟨false,17888309136⟩,⟨false,17919162082⟩⟩, ⟨⟨true,1685961079⟩,⟨true,1681865878⟩⟩,
        ⟨⟨false,164423073⟩,⟨false,164943150⟩⟩, ⟨⟨true,16587885⟩,⟨true,16522974⟩⟩,
        ⟨⟨false,1694220⟩,⟨false,1702320⟩⟩, ⟨⟨true,177457⟩,⟨true,176366⟩⟩,
        ⟨⟨false,18530⟩,⟨false,18780⟩⟩, ⟨⟨true,2071⟩,⟨true,1916⟩⟩,
        ⟨⟨false,150⟩,⟨false,297⟩⟩, ⟨⟨true,112⟩,⟨false,34⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2813182194745⟩,⟨false,2813793647623⟩⟩, [
        ⟨⟨false,2804188198795⟩,⟨false,2804806424602⟩⟩,
        ⟨⟨true,206515729597⟩,⟨true,206291066222⟩⟩,
        ⟨⟨false,17924319678⟩,⟨false,17956030840⟩⟩, ⟨⟨true,1680442969⟩,⟨true,1676328642⟩⟩,
        ⟨⟨false,163643192⟩,⟨false,164162303⟩⟩, ⟨⟨true,16501243⟩,⟨true,16436559⟩⟩,
        ⟨⟨false,1684962⟩,⟨false,1693067⟩⟩, ⟨⟨true,176497⟩,⟨true,175360⟩⟩,
        ⟨⟨false,18413⟩,⟨false,18705⟩⟩, ⟨⟨true,2093⟩,⟨true,1887⟩⟩,
        ⟨⟨false,133⟩,⟨false,326⟩⟩, ⟨⟨true,144⟩,⟨false,50⟩⟩], [
        ⟨⟨false,2813182194745⟩,⟨false,2813793647623⟩⟩,
        ⟨⟨true,207357025740⟩,⟨true,207132279607⟩⟩,
        ⟨⟨false,18006445465⟩,⟨false,18038230701⟩⟩, ⟨⟨true,1688706479⟩,⟨true,1684578073⟩⟩,
        ⟨⟨false,164488951⟩,⟨false,165010205⟩⟩, ⟨⟨true,16589605⟩,⟨true,16524617⟩⟩,
        ⟨⟨false,1694243⟩,⟨false,1702391⟩⟩, ⟨⟨true,177489⟩,⟨true,176350⟩⟩,
        ⟨⟨false,18514⟩,⟨false,18812⟩⟩, ⟨⟨true,2103⟩,⟨true,1900⟩⟩,
        ⟨⟨false,134⟩,⟨false,329⟩⟩, ⟨⟨true,144⟩,⟨false,50⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,3032702354923⟩,⟨false,3033335096264⟩⟩, [
        ⟨⟨false,3023682258034⟩,⟨false,3024321889829⟩⟩,
        ⟨⟨true,203696267874⟩,⟨true,203457718285⟩⟩,
        ⟨⟨false,17976201499⟩,⟨false,18008305364⟩⟩, ⟨⟨true,1679352684⟩,⟨true,1675225719⟩⟩,
        ⟨⟨false,163667796⟩,⟨false,164187353⟩⟩, ⟨⟨true,16500680⟩,⟨true,16435941⟩⟩,
        ⟨⟨false,1684957⟩,⟨false,1693110⟩⟩, ⟨⟨true,176513⟩,⟨true,175328⟩⟩,
        ⟨⟨false,18397⟩,⟨false,18737⟩⟩, ⟨⟨true,2109⟩,⟨true,1855⟩⟩,
        ⟨⟨false,117⟩,⟨false,358⟩⟩, ⟨⟨true,160⟩,⟨false,82⟩⟩], [
        ⟨⟨false,3032702354923⟩,⟨false,3033335096264⟩⟩,
        ⟨⟨true,204537013999⟩,⟨true,204298384943⟩⟩,
        ⟨⟨false,18058339665⟩,⟨false,18090517674⟩⟩, ⟨⟨true,1687615904⟩,⟨true,1683474852⟩⟩,
        ⟨⟨false,164513563⟩,⟨false,165035264⟩⟩, ⟨⟨true,16589042⟩,⟨true,16523998⟩⟩,
        ⟨⟨false,1694238⟩,⟨false,1702434⟩⟩, ⟨⟨true,177505⟩,⟨true,176318⟩⟩,
        ⟨⟨false,18498⟩,⟨false,18844⟩⟩, ⟨⟨true,2119⟩,⟨true,1868⟩⟩,
        ⟨⟨false,118⟩,⟨false,361⟩⟩, ⟨⟨true,160⟩,⟨false,82⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩,
        ⟨⟨true,144⟩,⟨false,96⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,3167603284462⟩,⟨false,3168260075858⟩⟩, [
        ⟨⟨false,3158456901178⟩,⟨false,3159120889994⟩⟩,
        ⟨⟨true,197984794937⟩,⟨true,197737363023⟩⟩,
        ⟨⟨false,18227993758⟩,⟨false,18260772355⟩⟩, ⟨⟨true,1667843678⟩,⟨true,1663669986⟩⟩,
        ⟨⟨false,164210945⟩,⟨false,164733658⟩⟩, ⟨⟨true,16474346⟩,⟨true,16409374⟩⟩,
        ⟨⟨false,1686245⟩,⟨false,1694452⟩⟩, ⟨⟨true,176471⟩,⟨true,175238⟩⟩,
        ⟨⟨false,18381⟩,⟨false,18769⟩⟩, ⟨⟨true,2125⟩,⟨true,1823⟩⟩,
        ⟨⟨false,101⟩,⟨false,390⟩⟩, ⟨⟨true,176⟩,⟨false,114⟩⟩], [
        ⟨⟨false,3167603284462⟩,⟨false,3168260075858⟩⟩,
        ⟨⟨true,198819767502⟩,⟨true,198572264278⟩⟩,
        ⟨⟨false,18310404526⟩,⟨false,18343257117⟩⟩, ⟨⟨true,1676093683⟩,⟨true,1671905868⟩⟩,
        ⟨⟨false,165057370⟩,⟨false,165582231⟩⟩, ⟨⟨true,16562673⟩,⟨true,16497395⟩⟩,
        ⟨⟨false,1695527⟩,⟨false,1703778⟩⟩, ⟨⟨true,177463⟩,⟨true,176228⟩⟩,
        ⟨⟨false,18482⟩,⟨false,18876⟩⟩, ⟨⟨true,2135⟩,⟨true,1836⟩⟩,
        ⟨⟨false,102⟩,⟨false,393⟩⟩, ⟨⟨true,176⟩,⟨false,114⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩,
        ⟨⟨true,160⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,3248077152792⟩,⟨false,3248754943277⟩⟩, [
        ⟨⟨false,3238718669693⟩,⟨false,3239403955169⟩⟩,
        ⟨⟨true,192198897518⟩,⟨true,191945660284⟩⟩,
        ⟨⟨false,18650929828⟩,⟨false,18684460768⟩⟩, ⟨⟨true,1636501236⟩,⟨true,1632250520⟩⟩,
        ⟨⟨false,166564232⟩,⟨false,167094778⟩⟩, ⟨⟨true,16295452⟩,⟨true,16229675⟩⟩,
        ⟨⟨false,1699989⟩,⟨false,1708307⟩⟩, ⟨⟨true,175424⟩,⟨true,174137⟩⟩,
        ⟨⟨false,18441⟩,⟨false,18877⟩⟩, ⟨⟨true,2140⟩,⟨true,1790⟩⟩, ⟨⟨false,85⟩,⟨false,422⟩⟩,
        ⟨⟨true,192⟩,⟨false,146⟩⟩], [
        ⟨⟨false,3248077152792⟩,⟨false,3248754943277⟩⟩,
        ⟨⟨true,193018152828⟩,⟨true,192764852992⟩⟩,
        ⟨⟨false,18734520920⟩,⟨false,18768125859⟩⟩, ⟨⟨true,1644661493⟩,⟨true,1640396590⟩⟩,
        ⟨⟨false,167417559⟩,⟨false,167950270⟩⟩, ⟨⟨true,16383244⟩,⟨true,16317157⟩⟩,
        ⟨⟨false,1709314⟩,⟨false,1717676⟩⟩, ⟨⟨true,176414⟩,⟨true,175125⟩⟩,
        ⟨⟨false,18542⟩,⟨false,18985⟩⟩, ⟨⟨true,2150⟩,⟨true,1803⟩⟩, ⟨⟨false,86⟩,⟨false,425⟩⟩,
        ⟨⟨true,192⟩,⟨false,146⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩, ⟨⟨true,176⟩,⟨false,160⟩⟩,
        ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,3294678038363⟩,⟨false,3295371904770⟩⟩, [
        ⟨⟨false,3285075930638⟩,⟨false,3285777505242⟩⟩,
        ⟨⟨true,187471911613⟩,⟨true,187214839571⟩⟩,
        ⟨⟨false,19136316362⟩,⟨false,19170525047⟩⟩, ⟨⟨true,1586307027⟩,⟨true,1581959692⟩⟩,
        ⟨⟨false,171791048⟩,⟨false,172334259⟩⟩, ⟨⟨true,15747514⟩,⟨true,15680042⟩⟩,
        ⟨⟨false,1757796⟩,⟨false,1766361⟩⟩, ⟨⟨true,169306⟩,⟨true,167949⟩⟩,
        ⟨⟨false,19074⟩,⟨false,19561⟩⟩, ⟨⟨true,2093⟩,⟨true,1695⟩⟩, ⟨⟨false,70⟩,⟨false,455⟩⟩,
        ⟨⟨true,208⟩,⟨false,178⟩⟩], [
        ⟨⟨false,3294678038363⟩,⟨false,3295371904770⟩⟩,
        ⟨⟨true,188265973949⟩,⟨true,188008845302⟩⟩,
        ⟨⟨false,19222530956⟩,⟨false,19256814289⟩⟩, ⟨⟨true,1594192212⟩,⟨true,1589830512⟩⟩,
        ⟨⟨false,172673405⟩,⟨false,173218816⟩⟩, ⟨⟨true,15832224⟩,⟨true,15764433⟩⟩,
        ⟨⟨false,1767451⟩,⟨false,1776059⟩⟩, ⟨⟨true,170260⟩,⟨true,168901⟩⟩,
        ⟨⟨false,19179⟩,⟨false,19674⟩⟩, ⟨⟨true,2103⟩,⟨true,1708⟩⟩, ⟨⟨false,71⟩,⟨false,458⟩⟩,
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
    ⟨true, ⟨⟨false,3059340470586⟩,⟨false,3060634209506⟩⟩, [
        ⟨⟨false,3042112555754⟩,⟨false,3043413883520⟩⟩,
        ⟨⟨true,322483243404⟩,⟨true,322125643702⟩⟩,
        ⟨⟨false,34317298336⟩,⟨false,34380318291⟩⟩, ⟨⟨true,3687028661⟩,⟨true,3677442448⟩⟩,
        ⟨⟨false,396294519⟩,⟨false,397650463⟩⟩, ⟨⟨true,43119103⟩,⟨true,42935257⟩⟩,
        ⟨⟨false,4675311⟩,⟨false,4699594⟩⟩, ⟨⟨true,514704⟩,⟨true,511530⟩⟩,
        ⟨⟨false,56203⟩,⟨false,56643⟩⟩, ⟨⟨true,6274⟩,⟨true,6186⟩⟩,
        ⟨⟨false,661⟩,⟨false,719⟩⟩, ⟨⟨true,102⟩,⟨true,53⟩⟩], [
        ⟨⟨false,3059340470586⟩,⟨false,3060634209506⟩⟩,
        ⟨⟨true,324330054641⟩,⟨true,323971844395⟩⟩,
        ⟨⟨false,34516257742⟩,⟨false,34579505274⟩⟩, ⟨⟨true,3708628048⟩,⟨true,3698998736⟩⟩,
        ⟨⟨false,398641906⟩,⟨false,400004659⟩⟩, ⟨⟨true,43376935⟩,⟨true,43192106⟩⟩,
        ⟨⟨false,4703544⟩,⟨false,4727959⟩⟩, ⟨⟨true,517839⟩,⟨true,514646⟩⟩,
        ⟨⟨false,56549⟩,⟨false,56988⟩⟩, ⟨⟨true,6314⟩,⟨true,6224⟩⟩,
        ⟨⟨false,667⟩,⟨false,722⟩⟩, ⟨⟨true,102⟩,⟨true,54⟩⟩, ⟨⟨true,13⟩,⟨false,37⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,4670884606720⟩,⟨false,4672745306170⟩⟩, [
        ⟨⟨false,4648847940019⟩,⟨false,4650719993794⟩⟩,
        ⟨⟨true,446035133577⟩,⟨true,445516771261⟩⟩,
        ⟨⟨false,43904876877⟩,⟨false,43990226849⟩⟩, ⟨⟨true,4442828569⟩,⟨true,4430656407⟩⟩,
        ⟨⟨false,456077328⟩,⟨false,457709237⟩⟩, ⟨⟨true,47937204⟩,⟨true,47725166⟩⟩,
        ⟨⟨false,5062390⟩,⟨false,5089501⟩⟩, ⟨⟨true,546523⟩,⟨true,543042⟩⟩,
        ⟨⟨false,58769⟩,⟨false,59275⟩⟩, ⟨⟨true,6514⟩,⟨true,6376⟩⟩,
        ⟨⟨false,657⟩,⟨false,764⟩⟩, ⟨⟨true,134⟩,⟨true,37⟩⟩], [
        ⟨⟨false,4670884606720⟩,⟨false,4672745306170⟩⟩,
        ⟨⟨true,448259861455⟩,⟨true,447740763991⟩⟩,
        ⟨⟨false,44133822561⟩,⟨false,44219445504⟩⟩, ⟨⟨true,4466837243⟩,⟨true,4454615328⟩⟩,
        ⟨⟨false,458618893⟩,⟨false,460258403⟩⟩, ⟨⟨true,48210936⟩,⟨true,47997833⟩⟩,
        ⟨⟨false,5091920⟩,⟨false,5119172⟩⟩, ⟨⟨true,549764⟩,⟨true,546263⟩⟩,
        ⟨⟨false,59125⟩,⟨false,59628⟩⟩, ⟨⟨true,6554⟩,⟨true,6414⟩⟩,
        ⟨⟨false,663⟩,⟨false,767⟩⟩, ⟨⟨true,134⟩,⟨true,38⟩⟩, ⟨⟨true,29⟩,⟨false,69⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,5492143687053⟩,⟨false,5494235551344⟩⟩, [
        ⟨⟨false,5469152442914⟩,⟨false,5471256993841⟩⟩,
        ⟨⟨true,485012681187⟩,⟨true,484423089925⟩⟩,
        ⟨⟨false,45808088918⟩,⟨false,45900191411⟩⟩, ⟨⟨true,4538989673⟩,⟨true,4526298370⟩⟩,
        ⟨⟨false,460994965⟩,⟨false,462663658⟩⟩, ⟨⟨true,48197469⟩,⟨true,47982895⟩⟩,
        ⟨⟨false,5076099⟩,⟨false,5103411⟩⟩, ⟨⟨true,547296⟩,⟨true,543760⟩⟩,
        ⟨⟨false,58789⟩,⟨false,59343⟩⟩, ⟨⟨true,6546⟩,⟨true,6360⟩⟩,
        ⟨⟨false,641⟩,⟨false,796⟩⟩, ⟨⟨true,166⟩,⟨true,21⟩⟩], [
        ⟨⟨false,5492143687053⟩,⟨false,5494235551344⟩⟩,
        ⟨⟨true,487285405169⟩,⟨true,486695052712⟩⟩,
        ⟨⟨false,46039501116⟩,⟨false,46131883022⟩⟩, ⟨⟨true,4563128252⟩,⟨true,4550386573⟩⟩,
        ⟨⟨false,463543417⟩,⟨false,465219756⟩⟩, ⟨⟨true,48471575⟩,⟨true,48255937⟩⟩,
        ⟨⟨false,5105649⟩,⟨false,5133102⟩⟩, ⟨⟨true,550540⟩,⟨true,546983⟩⟩,
        ⟨⟨false,59145⟩,⟨false,59696⟩⟩, ⟨⟨true,6586⟩,⟨true,6398⟩⟩,
        ⟨⟨false,647⟩,⟨false,799⟩⟩, ⟨⟨true,166⟩,⟨true,22⟩⟩, ⟨⟨true,45⟩,⟨false,101⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,5897037990279⟩,⟨false,5899215641081⟩⟩, [
        ⟨⟨false,5873967709978⟩,⟨false,5876158252538⟩⟩,
        ⟨⟨true,492246159345⟩,⟨true,491625084151⟩⟩,
        ⟨⟨false,45965256115⟩,⟨false,46058710758⟩⟩, ⟨⟨true,4542805503⟩,⟨true,4530064247⟩⟩,
        ⟨⟨false,461090030⟩,⟨false,462760533⟩⟩, ⟨⟨true,48200033⟩,⟨true,47985359⟩⟩,
        ⟨⟨false,5076146⟩,⟨false,5103506⟩⟩, ⟨⟨true,547328⟩,⟨true,543744⟩⟩,
        ⟨⟨false,58773⟩,⟨false,59375⟩⟩, ⟨⟨true,6578⟩,⟨true,6344⟩⟩,
        ⟨⟨false,625⟩,⟨false,828⟩⟩, ⟨⟨true,198⟩,⟨true,5⟩⟩], [
        ⟨⟨false,5897037990279⟩,⟨false,5899215641081⟩⟩,
        ⟨⟨true,494520781493⟩,⟨true,493898940227⟩⟩,
        ⟨⟨false,46196716109⟩,⟨false,46290450555⟩⟩, ⟨⟨true,4566945349⟩,⟨true,4554153699⟩⟩,
        ⟨⟨false,463638514⟩,⟨false,465316667⟩⟩, ⟨⟨true,48474140⟩,⟨true,48258402⟩⟩,
        ⟨⟨false,5105696⟩,⟨false,5133197⟩⟩, ⟨⟨true,550572⟩,⟨true,546967⟩⟩,
        ⟨⟨false,59129⟩,⟨false,59728⟩⟩, ⟨⟨true,6618⟩,⟨true,6382⟩⟩,
        ⟨⟨false,631⟩,⟨false,831⟩⟩, ⟨⟨true,198⟩,⟨true,6⟩⟩, ⟨⟨true,61⟩,⟨false,133⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,6090150437937⟩,⟨false,6092370194583⟩⟩, [
        ⟨⟨false,6067058949255⟩,⟨false,6069291714626⟩⟩,
        ⟨⟨true,489920895366⟩,⟨true,489285688387⟩⟩,
        ⟨⟨false,46007377432⟩,⟨false,46101179101⟩⟩, ⟨⟨true,4541926633⟩,⟨true,4529174625⟩⟩,
        ⟨⟨false,461109820⟩,⟨false,462780703⟩⟩, ⟨⟨true,48199585⟩,⟨true,47984858⟩⟩,
        ⟨⟨false,5076138⟩,⟨false,5103546⟩⟩, ⟨⟨true,547345⟩,⟨true,543713⟩⟩,
        ⟨⟨false,58757⟩,⟨false,59407⟩⟩, ⟨⟨true,6595⟩,⟨true,6313⟩⟩,
        ⟨⟨false,609⟩,⟨false,860⟩⟩, ⟨⟨true,215⟩,⟨false,26⟩⟩], [
        ⟨⟨false,6090150437937⟩,⟨false,6092370194583⟩⟩,
        ⟨⟨true,492195074016⟩,⟨true,491559103606⟩⟩,
        ⟨⟨false,46238847415⟩,⟨false,46332928892⟩⟩, ⟨⟨true,4566066242⟩,⟨true,4553263838⟩⟩,
        ⟨⟨false,463658310⟩,⟨false,465336845⟩⟩, ⟨⟨true,48473692⟩,⟨true,48257901⟩⟩,
        ⟨⟨false,5105688⟩,⟨false,5133237⟩⟩, ⟨⟨true,550589⟩,⟨true,546936⟩⟩,
        ⟨⟨false,59113⟩,⟨false,59760⟩⟩, ⟨⟨true,6635⟩,⟨true,6351⟩⟩,
        ⟨⟨false,615⟩,⟨false,863⟩⟩, ⟨⟨true,215⟩,⟨false,25⟩⟩, ⟨⟨true,77⟩,⟨false,165⟩⟩,
        ⟨⟨true,145⟩,⟨false,95⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,6179251153882⟩,⟨false,6181499568132⟩⟩, [
        ⟨⟨false,6156076751546⟩,⟨false,6158338407147⟩⟩,
        ⟨⟨true,486162918800⟩,⟨true,485521188894⟩⟩,
        ⟨⟨false,46172626811⟩,⟨false,46266940092⟩⟩, ⟨⟨true,4534376815⟩,⟨true,4521592193⟩⟩,
        ⟨⟨false,461466695⟩,⟨false,463139749⟩⟩, ⟨⟨true,48182221⟩,⟨true,47967327⟩⟩,
        ⟨⟨false,5076982⟩,⟨false,5104446⟩⟩, ⟨⟨true,547323⟩,⟨true,543643⟩⟩,
        ⟨⟨false,58741⟩,⟨false,59439⟩⟩, ⟨⟨true,6611⟩,⟨true,6281⟩⟩,
        ⟨⟨false,593⟩,⟨false,892⟩⟩, ⟨⟨true,231⟩,⟨false,58⟩⟩], [
        ⟨⟨false,6179251153882⟩,⟨false,6181499568132⟩⟩,
        ⟨⟨true,488433309729⟩,⟨true,487790821359⟩⟩,
        ⟨⟨false,46404275928⟩,⟨false,46498868924⟩⟩, ⟨⟨true,4558507701⟩,⟨true,4545672670⟩⟩,
        ⟨⟨false,464015618⟩,⟨false,465696329⟩⟩, ⟨⟨true,48456308⟩,⟨true,48240346⟩⟩,
        ⟨⟨false,5106534⟩,⟨false,5134139⟩⟩, ⟨⟨true,550567⟩,⟨true,546866⟩⟩,
        ⟨⟨false,59097⟩,⟨false,59792⟩⟩, ⟨⟨true,6651⟩,⟨true,6319⟩⟩,
        ⟨⟨false,599⟩,⟨false,895⟩⟩, ⟨⟨true,231⟩,⟨false,57⟩⟩, ⟨⟨true,93⟩,⟨false,197⟩⟩,
        ⟨⟨true,161⟩,⟨false,127⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,6219022939099⟩,⟨false,6221288341151⟩⟩, [
        ⟨⟨false,6195742048953⟩,⟨false,6198020856322⟩⟩,
        ⟨⟨true,483281315489⟩,⟨true,482636466787⟩⟩,
        ⟨⟨false,46384925395⟩,⟨false,46479662408⟩⟩, ⟨⟨true,4518514012⟩,⟨true,4505684897⟩⟩,
        ⟨⟨false,462668324⟩,⟨false,464345668⟩⟩, ⟨⟨true,48090015⟩,⟨true,47874672⟩⟩,
        ⟨⟨false,5084127⟩,⟨false,5111673⟩⟩, ⟨⟨true,546784⟩,⟨true,543052⟩⟩,
        ⟨⟨false,58761⟩,⟨false,59507⟩⟩, ⟨⟨true,6627⟩,⟨true,6249⟩⟩,
        ⟨⟨false,577⟩,⟨false,924⟩⟩, ⟨⟨true,247⟩,⟨false,90⟩⟩], [
        ⟨⟨false,6219022939099⟩,⟨false,6221288341151⟩⟩,
        ⟨⟨true,485543749919⟩,⟨true,484898147584⟩⟩,
        ⟨⟨false,46617177238⟩,⟨false,46712194091⟩⟩, ⟨⟨true,4542598632⟩,⟨true,4529719071⟩⟩,
        ⟨⟨false,465220841⟩,⟨false,466905852⟩⟩, ⟨⟨true,48363821⟩,⟨true,48147407⟩⟩,
        ⟨⟨false,5113700⟩,⟨false,5141388⟩⟩, ⟨⟨true,550026⟩,⟨true,546275⟩⟩,
        ⟨⟨false,59117⟩,⟨false,59860⟩⟩, ⟨⟨true,6667⟩,⟨true,6287⟩⟩,
        ⟨⟨false,583⟩,⟨false,927⟩⟩, ⟨⟨true,247⟩,⟨false,89⟩⟩, ⟨⟨true,109⟩,⟨false,229⟩⟩,
        ⟨⟨true,177⟩,⟨false,159⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,6236197745154⟩,⟨false,6238472327875⟩⟩, [
        ⟨⟨false,6212824652508⟩,⟨false,6215112723470⟩⟩,
        ⟨⟨true,481516219464⟩,⟨true,480869666149⟩⟩,
        ⟨⟨false,46568597231⟩,⟨false,46663615592⟩⟩, ⟨⟨true,4499265160⟩,⟨true,4486394324⟩⟩,
        ⟨⟨false,464700048⟩,⟨false,466383001⟩⟩, ⟨⟨true,47874061⟩,⟨true,47657980⟩⟩,
        ⟨⟨false,5107220⟩,⟨false,5134897⟩⟩, ⟨⟨true,544314⟩,⟨true,540528⟩⟩,
        ⟨⟨false,59008⟩,⟨false,59802⟩⟩, ⟨⟨true,6623⟩,⟨true,6197⟩⟩,
        ⟨⟨false,561⟩,⟨false,956⟩⟩, ⟨⟨true,263⟩,⟨false,122⟩⟩], [
        ⟨⟨false,6236197745154⟩,⟨false,6238472327875⟩⟩,
        ⟨⟨true,483768990167⟩,⟨true,483121686787⟩⟩,
        ⟨⟨false,46801869044⟩,⟨false,46897167637⟩⟩, ⟨⟨true,4523241356⟩,⟨true,4510319974⟩⟩,
        ⟨⟨false,467264172⟩,⟨false,468954809⟩⟩, ⟨⟨true,48146618⟩,⟨true,47929460⟩⟩,
        ⟨⟨false,5136928⟩,⟨false,5164750⟩⟩, ⟨⟨true,547544⟩,⟨true,543737⟩⟩,
        ⟨⟨false,59365⟩,⟨false,60157⟩⟩, ⟨⟨true,6663⟩,⟨true,6235⟩⟩,
        ⟨⟨false,567⟩,⟨false,959⟩⟩, ⟨⟨true,263⟩,⟨false,121⟩⟩, ⟨⟨true,125⟩,⟨false,261⟩⟩,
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
        (hz : (⟨⟨true,782344812071⟩,⟨true,771772584881⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 2 bands d0 d1 θ :=
    enclose (p := 2) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,782344812071⟩,⟨true,771772584881⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA112) (ab := accB112)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z15B0
