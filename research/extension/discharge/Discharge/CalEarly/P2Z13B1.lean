import Discharge.CalEarly.P2Z13D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z13B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P2Z13D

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

private def midA : Iv := ⟨⟨false,14593275750424⟩,⟨false,14595355731052⟩⟩
private def halfA : Iv := ⟨⟨false,3794449167972⟩,⟨false,3794497305107⟩⟩
private def midB : Iv := ⟨⟨false,22393812977783⟩,⟨false,22396009369309⟩⟩
private def halfB : Iv := ⟨⟨false,4006088059383⟩,⟨false,4006156333155⟩⟩
private def midDiff : Iv := ⟨⟨true,7800653638260⟩,⟨true,7800537227358⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3884967762201⟩,⟨true,3884908326165⟩⟩,
    ⟨⟨false,129385045128⟩,⟨false,129385479498⟩⟩, ⟨⟨false,814057661⟩,⟨false,814155797⟩⟩,
    ⟨⟨true,15764896⟩,⟨true,15763862⟩⟩, ⟨⟨true,770592⟩,⟨true,770524⟩⟩,
    ⟨⟨false,15070⟩,⟨false,15076⟩⟩, ⟨⟨false,810⟩,⟨false,814⟩⟩, ⟨⟨true,10⟩,⟨true,8⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3884905444608⟩,⟨false,3884970676309⟩⟩,
    ⟨⟨false,131916909250⟩,⟨false,131917910151⟩⟩, ⟨⟨false,1166779912⟩,⟨false,1166877837⟩⟩,
    ⟨⟨true,13629812⟩,⟨true,13629666⟩⟩, ⟨⟨true,1035501⟩,⟨true,1035401⟩⟩,
    ⟨⟨false,10997⟩,⟨false,11001⟩⟩, ⟨⟨false,1334⟩,⟨false,1338⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1142561162288⟩,⟨false,1142883966132⟩⟩, [
        ⟨⟨false,1136424867588⟩,⟨false,1136751282875⟩⟩,
        ⟨⟨true,117603194833⟩,⟨true,117499824402⟩⟩,
        ⟨⟨false,12225895126⟩,⟨false,12244440361⟩⟩, ⟨⟨true,1282761708⟩,⟨true,1279947638⟩⟩,
        ⟨⟨false,134795966⟩,⟨false,135190256⟩⟩, ⟨⟨true,14329452⟩,⟨true,14276654⟩⟩,
        ⟨⟨false,1520267⟩,⟨false,1527160⟩⟩, ⟨⟨true,163612⟩,⟨true,162705⟩⟩,
        ⟨⟨false,17485⟩,⟨false,17628⟩⟩, ⟨⟨true,1926⟩,⟨true,1868⟩⟩,
        ⟨⟨false,180⟩,⟨false,229⟩⟩, ⟨⟨true,48⟩,⟨false,2⟩⟩], [
        ⟨⟨false,1142561162288⟩,⟨false,1142883966132⟩⟩,
        ⟨⟨true,118245694522⟩,⟨true,118142261437⟩⟩,
        ⟨⟨false,12293554529⟩,⟨false,12312155638⟩⟩, ⟨⟨true,1289939382⟩,⟨true,1287113869⟩⟩,
        ⟨⟨false,135559096⟩,⟨false,135955231⟩⟩, ⟨⟨true,14411401⟩,⟨true,14358340⟩⟩,
        ⟨⟨false,1529052⟩,⟨false,1535980⟩⟩, ⟨⟨true,164565⟩,⟨true,163654⟩⟩,
        ⟨⟨false,17587⟩,⟨false,17730⟩⟩, ⟨⟨true,1939⟩,⟨true,1879⟩⟩,
        ⟨⟨false,180⟩,⟨false,232⟩⟩, ⟨⟨true,48⟩,⟨false,2⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1933497316357⟩,⟨false,1933993195278⟩⟩, [
        ⟨⟨false,1925131439202⟩,⟨false,1925633017518⟩⟩,
        ⟨⟨true,176520446183⟩,⟨true,176355289516⟩⟩,
        ⟨⟨false,16672035725⟩,⟨false,16699287289⟩⟩, ⟨⟨true,1623570978⟩,⟨true,1619755866⟩⟩,
        ⟨⟨false,161051467⟩,⟨false,161551136⟩⟩, ⟨⟨true,16389290⟩,⟨true,16325887⟩⟩,
        ⟨⟨false,1681684⟩,⟨false,1689641⟩⟩, ⟨⟨true,176552⟩,⟨true,175514⟩⟩,
        ⟨⟨false,18489⟩,⟨false,18687⟩⟩, ⟨⟨true,2035⟩,⟨true,1926⟩⟩,
        ⟨⟨false,166⟩,⟨false,263⟩⟩, ⟨⟨true,80⟩,⟨false,18⟩⟩], [
        ⟨⟨false,1933497316357⟩,⟨false,1933993195278⟩⟩,
        ⟨⟨true,177333362898⟩,⟨true,177168132224⟩⟩,
        ⟨⟨false,16752861959⟩,⟨false,16780184430⟩⟩, ⟨⟨true,1631778705⟩,⟨true,1627949794⟩⟩,
        ⟨⟨false,161895559⟩,⟨false,162397357⟩⟩, ⟨⟨true,16477698⟩,⟨true,16414007⟩⟩,
        ⟨⟨false,1690986⟩,⟨false,1698978⟩⟩, ⟨⟨true,177548⟩,⟨true,176504⟩⟩,
        ⟨⟨false,18596⟩,⟨false,18792⟩⟩, ⟨⟨true,2048⟩,⟨true,1938⟩⟩,
        ⟨⟨false,166⟩,⟨false,266⟩⟩, ⟨⟨true,80⟩,⟨false,18⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2464998330814⟩,⟨false,2465576967460⟩⟩, [
        ⟨⟨false,2456059002536⟩,⟨false,2456644239302⟩⟩,
        ⟨⟨true,200796607072⟩,⟨true,200594527426⟩⟩,
        ⟨⟨false,17815588954⟩,⟨false,17846349835⟩⟩, ⟨⟨true,1679370712⟩,⟨true,1675290057⟩⟩,
        ⟨⟨false,163816128⟩,⟨false,164334243⟩⟩, ⟨⟨true,16531069⟩,⟨true,16466413⟩⟩,
        ⟨⟨false,1688936⟩,⟨false,1697007⟩⟩, ⟨⟨true,176961⟩,⟨true,175872⟩⟩,
        ⟨⟨false,18489⟩,⟨false,18735⟩⟩, ⟨⟨true,2067⟩,⟨true,1910⟩⟩,
        ⟨⟨false,150⟩,⟨false,295⟩⟩, ⟨⟨true,112⟩,⟨false,34⟩⟩], [
        ⟨⟨false,2464998330814⟩,⟨false,2465576967460⟩⟩,
        ⟨⟨true,201637377925⟩,⟨true,201435218183⟩⟩,
        ⟨⟨false,17897801555⟩,⟨false,17928636314⟩⟩, ⟨⟨true,1687649213⟩,⟨true,1683554461⟩⟩,
        ⟨⟨false,164663864⟩,⟨false,165184130⟩⟩, ⟨⟨true,16619671⟩,⟨true,16554725⟩⟩,
        ⟨⟨false,1698249⟩,⟨false,1706356⟩⟩, ⟨⟨true,177958⟩,⟨true,176862⟩⟩,
        ⟨⟨false,18596⟩,⟨false,18840⟩⟩, ⟨⟨true,2080⟩,⟨true,1922⟩⟩,
        ⟨⟨false,150⟩,⟨false,298⟩⟩, ⟨⟨true,112⟩,⟨false,34⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2811709178576⟩,⟨false,2812320119755⟩⟩, [
        ⟨⟨false,2802710177518⟩,⟨false,2803327884069⟩⟩,
        ⟨⟨true,206536547628⟩,⟨true,206312120412⟩⟩,
        ⟨⟨false,17934285665⟩,⟨false,17965980300⟩⟩, ⟨⟨true,1682133984⟩,⟨true,1678019998⟩⟩,
        ⟨⟨false,163882554⟩,⟨false,164401856⟩⟩, ⟨⟨true,16532806⟩,⟨true,16468072⟩⟩,
        ⟨⟨false,1688959⟩,⟨false,1697078⟩⟩, ⟨⟨true,176993⟩,⟨true,175856⟩⟩,
        ⟨⟨false,18473⟩,⟨false,18767⟩⟩, ⟨⟨true,2099⟩,⟨true,1894⟩⟩,
        ⟨⟨false,134⟩,⟨false,327⟩⟩, ⟨⟨true,144⟩,⟨false,50⟩⟩], [
        ⟨⟨false,2811709178576⟩,⟨false,2812320119755⟩⟩,
        ⟨⟨true,207378693472⟩,⟨true,207154183195⟩⟩,
        ⟨⟨false,18016531661⟩,⟨false,18048300412⟩⟩, ⟨⟨true,1690413337⟩,⟨true,1686285247⟩⟩,
        ⟨⟨false,164730313⟩,⟨false,165251764⟩⟩, ⟨⟨true,16621409⟩,⟨true,16556385⟩⟩,
        ⟨⟨false,1698272⟩,⟨false,1706427⟩⟩, ⟨⟨true,177990⟩,⟨true,176846⟩⟩,
        ⟨⟨false,18580⟩,⟨false,18872⟩⟩, ⟨⟨true,2112⟩,⟨true,1906⟩⟩,
        ⟨⟨false,134⟩,⟨false,330⟩⟩, ⟨⟨true,144⟩,⟨false,50⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,3031250928521⟩,⟨false,3031883145961⟩⟩, [
        ⟨⟨false,3022225975198⟩,⟨false,3022865074680⟩⟩,
        ⟨⟨true,203728530588⟩,⟨true,203490225844⟩⟩,
        ⟨⟨false,17985871692⟩,⟨false,18017957745⟩⟩, ⟨⟨true,1681051901⟩,⟨true,1676925339⟩⟩,
        ⟨⟨false,163906926⟩,⟨false,164426673⟩⟩, ⟨⟨true,16532251⟩,⟨true,16467461⟩⟩,
        ⟨⟨false,1688954⟩,⟨false,1697121⟩⟩, ⟨⟨true,177009⟩,⟨true,175824⟩⟩,
        ⟨⟨false,18457⟩,⟨false,18799⟩⟩, ⟨⟨true,2115⟩,⟨true,1862⟩⟩,
        ⟨⟨false,118⟩,⟨false,359⟩⟩, ⟨⟨true,160⟩,⟨false,82⟩⟩], [
        ⟨⟨false,3031250928521⟩,⟨false,3031883145961⟩⟩,
        ⟨⟨true,204570130544⟩,⟨true,204331746008⟩⟩,
        ⟨⟨false,18068129961⟩,⟨false,18100290184⟩⟩, ⟨⟨true,1689330965⟩,⟨true,1685190293⟩⟩,
        ⟨⟨false,164754693⟩,⟨false,165276588⟩⟩, ⟨⟨true,16620854⟩,⟨true,16555774⟩⟩,
        ⟨⟨false,1698267⟩,⟨false,1706470⟩⟩, ⟨⟨true,178006⟩,⟨true,176814⟩⟩,
        ⟨⟨false,18564⟩,⟨false,18904⟩⟩, ⟨⟨true,2128⟩,⟨true,1874⟩⟩,
        ⟨⟨false,118⟩,⟨false,362⟩⟩, ⟨⟨true,160⟩,⟨false,82⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩,
        ⟨⟨true,144⟩,⟨false,96⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,3166194027190⟩,⟨false,3166850292737⟩⟩, [
        ⟨⟨false,3157043055636⟩,⟨false,3157706509616⟩⟩,
        ⟨⟨true,198022505201⟩,⟨true,197775321713⟩⟩,
        ⟨⟨false,18237129375⟩,⟨false,18269888941⟩⟩, ⟨⟨true,1669579858⟩,⟨true,1665406693⟩⟩,
        ⟨⟨false,164447773⟩,⟨false,164970669⟩⟩, ⟨⟨true,16506053⟩,⟨true,16441033⟩⟩,
        ⟨⟨false,1690232⟩,⟨false,1698457⟩⟩, ⟨⟨true,176967⟩,⟨true,175734⟩⟩,
        ⟨⟨false,18441⟩,⟨false,18831⟩⟩, ⟨⟨true,2131⟩,⟨true,1830⟩⟩,
        ⟨⟨false,102⟩,⟨false,391⟩⟩, ⟨⟨true,176⟩,⟨false,114⟩⟩], [
        ⟨⟨false,3166194027190⟩,⟨false,3166850292737⟩⟩,
        ⟨⟨true,198858350131⟩,⟨true,198611094992⟩⟩,
        ⟨⟨false,18319659091⟩,⟨false,18352492681⟩⟩, ⟨⟨true,1677845777⟩,⟨true,1673658459⟩⟩,
        ⟨⟨false,165296192⟩,⟨false,165821236⟩⟩, ⟨⟨true,16594625⟩,⟨true,16529310⟩⟩,
        ⟨⟨false,1699545⟩,⟨false,1707807⟩⟩, ⟨⟨true,177964⟩,⟨true,176724⟩⟩,
        ⟨⟨false,18548⟩,⟨false,18936⟩⟩, ⟨⟨true,2144⟩,⟨true,1842⟩⟩,
        ⟨⟨false,102⟩,⟨false,394⟩⟩, ⟨⟨true,176⟩,⟨false,114⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩,
        ⟨⟨true,160⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,3246710473937⟩,⟨false,3247387743644⟩⟩, [
        ⟨⟨false,3237347604273⟩,⟨false,3238032359688⟩⟩,
        ⟨⟨true,192237872638⟩,⟨true,191984884641⟩⟩,
        ⟨⟨false,18659664097⟩,⟨false,18693175247⟩⟩, ⟨⟨true,1638289424⟩,⟨true,1634039375⟩⟩,
        ⟨⟨false,166795525⟩,⟨false,167326235⟩⟩, ⟨⟨true,16327702⟩,⟨true,16261877⟩⟩,
        ⟨⟨false,1703926⟩,⟨false,1712261⟩⟩, ⟨⟨true,175925⟩,⟨true,174638⟩⟩,
        ⟨⟨false,18501⟩,⟨false,18939⟩⟩, ⟨⟨true,2146⟩,⟨true,1797⟩⟩, ⟨⟨false,86⟩,⟨false,423⟩⟩,
        ⟨⟨true,192⟩,⟨false,146⟩⟩], [
        ⟨⟨false,3246710473937⟩,⟨false,3247387743644⟩⟩,
        ⟨⟨true,193058026430⟩,⟨true,192804975472⟩⟩,
        ⟨⟨false,18743371363⟩,⟨false,18776956537⟩⟩, ⟨⟨true,1646465865⟩,⟨true,1642201603⟩⟩,
        ⟨⟨false,167650821⟩,⟨false,168183696⟩⟩, ⟨⟨true,16415737⟩,⟨true,16349618⟩⟩,
        ⟨⟨false,1713279⟩,⟨false,1721651⟩⟩, ⟨⟨true,176919⟩,⟨true,175625⟩⟩,
        ⟨⟨false,18608⟩,⟨false,19044⟩⟩, ⟨⟨true,2159⟩,⟨true,1809⟩⟩, ⟨⟨false,86⟩,⟨false,426⟩⟩,
        ⟨⟨true,192⟩,⟨false,146⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩, ⟨⟨true,176⟩,⟨false,160⟩⟩,
        ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,3293346210448⟩,⟨false,3294039564380⟩⟩, [
        ⟨⟨false,3283739792689⟩,⟨false,3284440845406⟩⟩,
        ⟨⟨true,187509859593⟩,⟨true,187253036302⟩⟩,
        ⟨⟨false,19144899627⟩,⟨false,19179088197⟩⟩, ⟨⟨true,1588136974⟩,⟨true,1583790412⟩⟩,
        ⟨⟨false,172015306⟩,⟨false,172558659⟩⟩, ⟨⟨true,15780780⟩,⟨true,15713261⟩⟩,
        ⟨⟨false,1761598⟩,⟨false,1770176⟩⟩, ⟨⟨true,169826⟩,⟨true,168467⟩⟩,
        ⟨⟨false,19131⟩,⟨false,19620⟩⟩, ⟨⟨true,2099⟩,⟨true,1702⟩⟩, ⟨⟨false,71⟩,⟨false,456⟩⟩,
        ⟨⟨true,208⟩,⟨false,178⟩⟩], [
        ⟨⟨false,3293346210448⟩,⟨false,3294039564380⟩⟩,
        ⟨⟨true,188304841449⟩,⟨true,188047961181⟩⟩,
        ⟨⟨false,19231226860⟩,⟨false,19265490099⟩⟩, ⟨⟨true,1596038853⟩,⟨true,1591677899⟩⟩,
        ⟨⟨false,172899564⟩,⟨false,173445121⟩⟩, ⟨⟨true,15865743⟩,⟨true,15797922⟩⟩,
        ⟨⟨false,1771280⟩,⟨false,1779895⟩⟩, ⟨⟨true,170781⟩,⟨true,169416⟩⟩,
        ⟨⟨false,19242⟩,⟨false,19731⟩⟩, ⟨⟨true,2112⟩,⟨true,1714⟩⟩, ⟨⟨false,71⟩,⟨false,459⟩⟩,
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
    ⟨true, ⟨⟨false,3056632609519⟩,⟨false,3057924878031⟩⟩, [
        ⟨⟨false,3039438215428⟩,⟨false,3040738140136⟩⟩,
        ⟨⟨true,322027148450⟩,⟨true,321669305526⟩⟩,
        ⟨⟨false,34250466168⟩,⟨false,34313526619⟩⟩, ⟨⟨true,3677940942⟩,⟨true,3668351948⟩⟩,
        ⟨⟨false,395109385⟩,⟨false,396465112⟩⟩, ⟨⟨true,42968550⟩,⟨true,42784833⟩⟩,
        ⟨⟨false,4656557⟩,⟨false,4680809⟩⟩, ⟨⟨true,512388⟩,⟨true,509221⟩⟩,
        ⟨⟨false,55922⟩,⟨false,56358⟩⟩, ⟨⟨true,6241⟩,⟨true,6151⟩⟩,
        ⟨⟨false,660⟩,⟨false,713⟩⟩, ⟨⟨true,102⟩,⟨true,52⟩⟩], [
        ⟨⟨false,3056632609519⟩,⟨false,3057924878031⟩⟩,
        ⟨⟨true,323869393430⟩,⟨true,323510945657⟩⟩,
        ⟨⟨false,34448830921⟩,⟨false,34512118311⟩⟩, ⟨⟨true,3699464751⟩,⟨true,3689832740⟩⟩,
        ⟨⟨false,397447364⟩,⟨false,398809878⟩⟩, ⟨⟨true,43225223⟩,⟨true,43040515⟩⟩,
        ⟨⟨false,4684646⟩,⟨false,4709032⟩⟩, ⟨⟨true,515507⟩,⟨true,512318⟩⟩,
        ⟨⟨false,56268⟩,⟨false,56704⟩⟩, ⟨⟨true,6279⟩,⟨true,6189⟩⟩,
        ⟨⟨false,661⟩,⟨false,718⟩⟩, ⟨⟨true,102⟩,⟨true,53⟩⟩, ⟨⟨true,13⟩,⟨false,37⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,4667143964257⟩,⟨false,4669002648967⟩⟩, [
        ⟨⟨false,4645150846601⟩,⟨false,4647020977202⟩⟩,
        ⟨⟨true,445409943395⟩,⟨true,444891136722⟩⟩,
        ⟨⟨false,43818006033⟩,⟨false,43903416567⟩⟩, ⟨⟨true,4431638328⟩,⟨true,4419462668⟩⟩,
        ⟨⟨false,454684106⟩,⟨false,456315683⟩⟩, ⟨⟨true,47766702⟩,⟨true,47554834⟩⟩,
        ⟨⟨false,5041768⟩,⟨false,5068845⟩⟩, ⟨⟨true,544033⟩,⟨true,540556⟩⟩,
        ⟨⟨false,58473⟩,⟨false,58974⟩⟩, ⟨⟨true,6480⟩,⟨true,6340⟩⟩,
        ⟨⟨false,656⟩,⟨false,758⟩⟩, ⟨⟨true,134⟩,⟨true,36⟩⟩], [
        ⟨⟨false,4667143964257⟩,⟨false,4669002648967⟩⟩,
        ⟨⟨true,447629050351⟩,⟨true,447109515679⟩⟩,
        ⟨⟨false,44046252820⟩,⟨false,44131935556⟩⟩, ⟨⟨true,4455561435⟩,⟨true,4443336113⟩⟩,
        ⟨⟨false,457215319⟩,⟨false,458854484⟩⟩, ⟨⟨true,48039194⟩,⟨true,47826245⟩⟩,
        ⟨⟨false,5071149⟩,⟨false,5098364⟩⟩, ⟨⟨true,547259⟩,⟨true,543764⟩⟩,
        ⟨⟨false,58827⟩,⟨false,59329⟩⟩, ⟨⟨true,6518⟩,⟨true,6378⟩⟩,
        ⟨⟨false,657⟩,⟨false,763⟩⟩, ⟨⟨true,134⟩,⟨true,37⟩⟩, ⟨⟨true,29⟩,⟨false,69⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,5488080111476⟩,⟨false,5490169772925⟩⟩, [
        ⟨⟨false,5465134963352⟩,⟨false,5467237409868⟩⟩,
        ⟨⟨true,484326506496⟩,⟨true,483736338644⟩⟩,
        ⟨⟨false,45716120107⟩,⟨false,45808289145⟩⟩, ⟨⟨true,4527442574⟩,⟨true,4514747887⟩⟩,
        ⟨⟨false,459578433⟩,⟨false,461246749⟩⟩, ⟨⟨true,48025487⟩,⟨true,47811091⟩⟩,
        ⟨⟨false,5055387⟩,⟨false,5082661⟩⟩, ⟨⟨true,544801⟩,⟨true,541268⟩⟩,
        ⟨⟨false,58492⟩,⟨false,59042⟩⟩, ⟨⟨true,6512⟩,⟨true,6324⟩⟩,
        ⟨⟨false,640⟩,⟨false,790⟩⟩, ⟨⟨true,166⟩,⟨true,20⟩⟩], [
        ⟨⟨false,5488080111476⟩,⟨false,5490169772925⟩⟩,
        ⟨⟨true,486593430827⟩,⟨true,486002509217⟩⟩,
        ⟨⟨false,45946821741⟩,⟨false,46039269397⟩⟩, ⟨⟨true,4551494843⟩,⟨true,4538749878⟩⟩,
        ⟨⟨false,462116485⟩,⟨false,463792436⟩⟩, ⟨⟨true,48298349⟩,⟨true,48082872⟩⟩,
        ⟨⟨false,5084786⟩,⟨false,5112200⟩⟩, ⟨⟨true,548027⟩,⟨true,544477⟩⟩,
        ⟨⟨false,58846⟩,⟨false,59397⟩⟩, ⟨⟨true,6550⟩,⟨true,6362⟩⟩,
        ⟨⟨false,641⟩,⟨false,795⟩⟩, ⟨⟨true,166⟩,⟨true,21⟩⟩, ⟨⟨true,45⟩,⟨false,101⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,5892916851730⟩,⟨false,5895092237055⟩⟩, [
        ⟨⟨false,5869893077257⟩,⟨false,5872081453444⟩⟩,
        ⟨⟨true,491536613429⟩,⟨true,490914884318⟩⟩,
        ⟨⟨false,45872467504⟩,⟨false,45965988095⟩⟩, ⟨⟨true,4531231671⟩,⟨true,4518487158⟩⟩,
        ⟨⟨false,459672654⟩,⟨false,461342772⟩⟩, ⟨⟨true,48028025⟩,⟨true,47813529⟩⟩,
        ⟨⟨false,5055433⟩,⟨false,5082756⟩⟩, ⟨⟨true,544833⟩,⟨true,541252⟩⟩,
        ⟨⟨false,58476⟩,⟨false,59074⟩⟩, ⟨⟨true,6544⟩,⟨true,6308⟩⟩,
        ⟨⟨false,624⟩,⟨false,822⟩⟩, ⟨⟨true,198⟩,⟨true,4⟩⟩], [
        ⟨⟨false,5892916851730⟩,⟨false,5895092237055⟩⟩,
        ⟨⟨true,493805422570⟩,⟨true,493182934861⟩⟩,
        ⟨⟨false,46103216513⟩,⟨false,46197016111⟩⟩, ⟨⟨true,4555285191⟩,⟨true,4542490383⟩⟩,
        ⟨⟨false,462210739⟩,⟨false,463888493⟩⟩, ⟨⟨true,48300888⟩,⟨true,48085310⟩⟩,
        ⟨⟨false,5084833⟩,⟨false,5112295⟩⟩, ⟨⟨true,548059⟩,⟨true,544461⟩⟩,
        ⟨⟨false,58830⟩,⟨false,59429⟩⟩, ⟨⟨true,6582⟩,⟨true,6346⟩⟩,
        ⟨⟨false,625⟩,⟨false,827⟩⟩, ⟨⟨true,198⟩,⟨true,5⟩⟩, ⟨⟨true,61⟩,⟨false,133⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,6086050982933⟩,⟨false,6088268454019⟩⟩, [
        ⟨⟨false,6063005869503⟩,⟨false,6065236449584⟩⟩,
        ⟨⟨true,489200552924⟩,⟨true,488564649889⟩⟩,
        ⟨⟨false,45914847786⟩,⟨false,46008717339⟩⟩, ⟨⟨true,4530345812⟩,⟨true,4517590466⟩⟩,
        ⟨⟨false,459692640⟩,⟨false,461363139⟩⟩, ⟨⟨true,48027573⟩,⟨true,47813022⟩⟩,
        ⟨⟨false,5055425⟩,⟨false,5082796⟩⟩, ⟨⟨true,544850⟩,⟨true,541221⟩⟩,
        ⟨⟨false,58460⟩,⟨false,59106⟩⟩, ⟨⟨true,6561⟩,⟨true,6277⟩⟩,
        ⟨⟨false,608⟩,⟨false,854⟩⟩, ⟨⟨true,215⟩,⟨false,27⟩⟩], [
        ⟨⟨false,6086050982933⟩,⟨false,6088268454019⟩⟩,
        ⟨⟨true,491468915038⟩,⟨true,490832256069⟩⟩,
        ⟨⟨false,46145606881⟩,⟨false,46239755443⟩⟩, ⟨⟨true,4554399093⟩,⟨true,4541593452⟩⟩,
        ⟨⟨false,462230731⟩,⟨false,463908867⟩⟩, ⟨⟨true,48300435⟩,⟨true,48084803⟩⟩,
        ⟨⟨false,5084825⟩,⟨false,5112335⟩⟩, ⟨⟨true,548076⟩,⟨true,544430⟩⟩,
        ⟨⟨false,58814⟩,⟨false,59461⟩⟩, ⟨⟨true,6599⟩,⟨true,6315⟩⟩,
        ⟨⟨false,609⟩,⟨false,859⟩⟩, ⟨⟨true,215⟩,⟨false,26⟩⟩, ⟨⟨true,77⟩,⟨false,165⟩⟩,
        ⟨⟨true,145⟩,⟨false,95⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,6175184679206⟩,⟨false,6177430806282⟩⟩, [
        ⟨⟨false,6152056417838⟩,⟨false,6154315887743⟩⟩,
        ⟨⟨true,485436398974⟩,⟨true,484793951165⟩⟩,
        ⟨⟨false,46080562806⟩,⟨false,46174946507⟩⟩, ⟨⟨true,4522766513⟩,⟨true,4509978352⟩⟩,
        ⟨⟨false,460051270⟩,⟨false,461723957⟩⟩, ⟨⟨true,48010105⟩,⟨true,47795387⟩⟩,
        ⟨⟨false,5056276⟩,⟨false,5083699⟩⟩, ⟨⟨true,544828⟩,⟨true,541150⟩⟩,
        ⟨⟨false,58444⟩,⟨false,59138⟩⟩, ⟨⟨true,6577⟩,⟨true,6245⟩⟩,
        ⟨⟨false,592⟩,⟨false,886⟩⟩, ⟨⟨true,231⟩,⟨false,59⟩⟩], [
        ⟨⟨false,6175184679206⟩,⟨false,6177430806282⟩⟩,
        ⟨⟨true,487700958551⟩,⟨true,487057759804⟩⟩,
        ⟨⟨false,46311501919⟩,⟨false,46406164539⟩⟩, ⟨⟨true,4546811023⟩,⟨true,4533972552⟩⟩,
        ⟨⟨false,462589800⟩,⟨false,464270124⟩⟩, ⟨⟨true,48282945⟩,⟨true,48067144⟩⟩,
        ⟨⟨false,5085679⟩,⟨false,5113239⟩⟩, ⟨⟨true,548054⟩,⟨true,544359⟩⟩,
        ⟨⟨false,58798⟩,⟨false,59493⟩⟩, ⟨⟨true,6615⟩,⟨true,6283⟩⟩,
        ⟨⟨false,593⟩,⟨false,891⟩⟩, ⟨⟨true,231⟩,⟨false,58⟩⟩, ⟨⟨true,93⟩,⟨false,197⟩⟩,
        ⟨⟨true,161⟩,⟨false,127⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,6214981577056⟩,⟨false,6217244696865⟩⟩, [
        ⟨⟨false,6191746606870⟩,⟨false,6194023234319⟩⟩,
        ⟨⟨true,482550881433⟩,⟨true,481905303705⟩⟩,
        ⟨⟨false,46293300584⟩,⟨false,46388109897⟩⟩, ⟨⟨true,4506859945⟩,⟨true,4494027055⟩⟩,
        ⟨⟨false,461257021⟩,⟨false,462934028⟩⟩, ⟨⟨true,47917525⟩,⟨true,47702351⟩⟩,
        ⟨⟨false,5063455⟩,⟨false,5090959⟩⟩, ⟨⟨true,544287⟩,⟨true,540557⟩⟩,
        ⟨⟨false,58464⟩,⟨false,59206⟩⟩, ⟨⟨true,6593⟩,⟨true,6213⟩⟩,
        ⟨⟨false,576⟩,⟨false,918⟩⟩, ⟨⟨true,247⟩,⟨false,91⟩⟩], [
        ⟨⟨false,6214981577056⟩,⟨false,6217244696865⟩⟩,
        ⟨⟨true,484807462509⟩,⟨true,484161138702⟩⟩,
        ⟨⟨false,46524844496⟩,⟨false,46619932842⟩⟩, ⟨⟨true,4530857998⟩,⟨true,4517974759⟩⟩,
        ⟨⟨false,463799164⟩,⟨false,465483814⟩⟩, ⟨⟨true,48190082⟩,⟨true,47973820⟩⟩,
        ⟨⟨false,5092879⟩,⟨false,5120524⟩⟩, ⟨⟨true,547511⟩,⟨true,543763⟩⟩,
        ⟨⟨false,58818⟩,⟨false,59561⟩⟩, ⟨⟨true,6631⟩,⟨true,6251⟩⟩,
        ⟨⟨false,577⟩,⟨false,923⟩⟩, ⟨⟨true,247⟩,⟨false,90⟩⟩, ⟨⟨true,109⟩,⟨false,229⟩⟩,
        ⟨⟨true,177⟩,⟨false,159⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,6232171773500⟩,⟨false,6234444079558⟩⟩, [
        ⟨⟨false,6208844425507⟩,⟨false,6211130322618⟩⟩,
        ⟨⟨true,480783320679⟩,⟨true,480136032674⟩⟩,
        ⟨⟨false,46477320477⟩,⟨false,46572412340⟩⟩, ⟨⟨true,4487565156⟩,⟨true,4474690345⟩⟩,
        ⟨⟨false,463294579⟩,⟨false,464977225⟩⟩, ⟨⟨true,47700849⟩,⟨true,47484929⟩⟩,
        ⟨⟨false,5086634⟩,⟨false,5114273⟩⟩, ⟨⟨true,541811⟩,⟨true,538022⟩⟩,
        ⟨⟨false,58711⟩,⟨false,59502⟩⟩, ⟨⟨true,6589⟩,⟨true,6161⟩⟩,
        ⟨⟨false,560⟩,⟨false,950⟩⟩, ⟨⟨true,263⟩,⟨false,123⟩⟩], [
        ⟨⟨false,6232171773500⟩,⟨false,6234444079558⟩⟩,
        ⟨⟨true,483030214902⟩,⟨true,482382184413⟩⟩,
        ⟨⟨false,46709887298⟩,⟨false,46805258578⟩⟩, ⟨⟨true,4511454422⟩,⟨true,4498529161⟩⟩,
        ⟨⟨false,465848372⟩,⟨false,467538679⟩⟩, ⟨⟨true,47972151⟩,⟨true,47755142⟩⟩,
        ⟨⟨false,5116195⟩,⟨false,5143975⟩⟩, ⟨⟨true,545021⟩,⟨true,541213⟩⟩,
        ⟨⟨false,59067⟩,⟨false,59859⟩⟩, ⟨⟨true,6627⟩,⟨true,6196⟩⟩,
        ⟨⟨false,561⟩,⟨false,955⟩⟩, ⟨⟨true,263⟩,⟨false,122⟩⟩, ⟨⟨true,125⟩,⟨false,261⟩⟩,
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
        (hz : (⟨⟨true,814061493642⟩,⟨true,803489266452⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 2 bands d0 d1 θ :=
    enclose (p := 2) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,814061493642⟩,⟨true,803489266452⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA112) (ab := accB112)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z13B1
