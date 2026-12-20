import Discharge.CalEarly.P2Z10D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z10B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P2Z10D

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

private def midA : Iv := ⟨⟨false,14580820010362⟩,⟨false,14582900146393⟩⟩
private def halfA : Iv := ⟨⟨false,3794166085860⟩,⟨false,3794214260023⟩⟩
private def midB : Iv := ⟨⟨false,22380669022010⟩,⟨false,22382865635169⟩⟩
private def halfB : Iv := ⟨⟨false,4005682925784⟩,⟨false,4005751228758⟩⟩
private def midDiff : Iv := ⟨⟨true,7799965488778⟩,⟨true,7799849011647⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3884611129592⟩,⟨true,3884551724728⟩⟩,
    ⟨⟨false,129382570497⟩,⟨false,129383005721⟩⟩, ⟨⟨false,813468851⟩,⟨false,813567000⟩⟩,
    ⟨⟨true,15771068⟩,⟨true,15770032⟩⟩, ⟨⟨true,770211⟩,⟨true,770142⟩⟩,
    ⟨⟨false,15080⟩,⟨false,15086⟩⟩, ⟨⟨false,810⟩,⟨false,813⟩⟩, ⟨⟨true,10⟩,⟨true,8⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3884548616685⟩,⟨false,3884614270192⟩⟩,
    ⟨⟨false,131911047976⟩,⟨false,131912049808⟩⟩, ⟨⟨false,1166194647⟩,⟨false,1166292584⟩⟩,
    ⟨⟨true,13630639⟩,⟨true,13630494⟩⟩, ⟨⟨true,1034949⟩,⟨true,1034850⟩⟩,
    ⟨⟨false,11001⟩,⟨false,11006⟩⟩, ⟨⟨false,1333⟩,⟨false,1337⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1140880138702⟩,⟨false,1141202355138⟩⟩, [
        ⟨⟨false,1134753186130⟩,⟨false,1135079006900⟩⟩,
        ⟨⟨true,117427141577⟩,⟨true,117323976265⟩⟩,
        ⟨⟨false,12207289863⟩,⟨false,12225797660⟩⟩, ⟨⟨true,1280776440⟩,⟨true,1277968102⟩⟩,
        ⟨⟨false,134584214⟩,⟨false,134977695⟩⟩, ⟨⟨true,14306578⟩,⟨true,14253887⟩⟩,
        ⟨⟨false,1517808⟩,⟨false,1524682⟩⟩, ⟨⟨true,163345⟩,⟨true,162437⟩⟩,
        ⟨⟨false,17455⟩,⟨false,17598⟩⟩, ⟨⟨true,1923⟩,⟨true,1867⟩⟩,
        ⟨⟨false,180⟩,⟨false,228⟩⟩, ⟨⟨true,48⟩,⟨false,2⟩⟩], [
        ⟨⟨false,1140880138702⟩,⟨false,1141202355138⟩⟩,
        ⟨⟨true,118068647135⟩,⟨true,117965419311⟩⟩,
        ⟨⟨false,12274842935⟩,⟨false,12293406493⟩⟩, ⟨⟨true,1287942659⟩,⟨true,1285122906⟩⟩,
        ⟨⟨false,135346117⟩,⟨false,135741431⟩⟩, ⟨⟨true,14388395⟩,⟨true,14335436⟩⟩,
        ⟨⟨false,1526579⟩,⟨false,1533490⟩⟩, ⟨⟨true,164297⟩,⟨true,163385⟩⟩,
        ⟨⟨false,17558⟩,⟨false,17700⟩⟩, ⟨⟨true,1935⟩,⟨true,1875⟩⟩,
        ⟨⟨false,180⟩,⟨false,232⟩⟩, ⟨⟨true,48⟩,⟨false,2⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1930976972464⟩,⟨false,1931471995501⟩⟩, [
        ⟨⟨false,1922622952318⟩,⟨false,1923123664381⟩⟩,
        ⟨⟨true,176279875734⟩,⟨true,176115024924⟩⟩,
        ⟨⟨false,16648418942⟩,⟨false,16675618775⟩⟩, ⟨⟨true,1621190257⟩,⟨true,1617382522⟩⟩,
        ⟨⟨false,160808479⟩,⟨false,161307168⟩⟩, ⟨⟨true,16363901⟩,⟨true,16300623⟩⟩,
        ⟨⟨false,1679025⟩,⟨false,1686959⟩⟩, ⟨⟨true,176267⟩,⟨true,175230⟩⟩,
        ⟨⟨false,18457⟩,⟨false,18657⟩⟩, ⟨⟨true,2032⟩,⟨true,1925⟩⟩,
        ⟨⟨false,166⟩,⟨false,262⟩⟩, ⟨⟨true,80⟩,⟨false,18⟩⟩], [
        ⟨⟨false,1930976972464⟩,⟨false,1931471995501⟩⟩,
        ⟨⟨true,177091600683⟩,⟨true,176926676022⟩⟩,
        ⟨⟨false,16729123168⟩,⟨false,16756393772⟩⟩, ⟨⟨true,1629385270⟩,⟨true,1625563773⟩⟩,
        ⟨⟨false,161651242⟩,⟨false,162152048⟩⟩, ⟨⟨true,16452171⟩,⟨true,16388595⟩⟩,
        ⟨⟨false,1688311⟩,⟨false,1696285⟩⟩, ⟨⟨true,177262⟩,⟨true,176219⟩⟩,
        ⟨⟨false,18566⟩,⟨false,18761⟩⟩, ⟨⟨true,2044⟩,⟨true,1933⟩⟩,
        ⟨⟨false,166⟩,⟨false,266⟩⟩, ⟨⟨true,80⟩,⟨false,18⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2462134380689⟩,⟨false,2462712046191⟩⟩, [
        ⟨⟨false,2453207335017⟩,⟨false,2453791589210⟩⟩,
        ⟨⟨true,200539140134⟩,⟨true,200337412525⟩⟩,
        ⟨⟨false,17791124774⟩,⟨false,17821829574⟩⟩, ⟨⟨true,1676946139⟩,⟨true,1672873187⟩⟩,
        ⟨⟨false,163570864⟩,⟨false,164087973⟩⟩, ⟨⟨true,16505559⟩,⟨true,16441024⟩⟩,
        ⟨⟨false,1686267⟩,⟨false,1694317⟩⟩, ⟨⟨true,176675⟩,⟨true,175588⟩⟩,
        ⟨⟨false,18457⟩,⟨false,18705⟩⟩, ⟨⟨true,2064⟩,⟨true,1909⟩⟩,
        ⟨⟨false,150⟩,⟨false,294⟩⟩, ⟨⟨true,112⟩,⟨false,34⟩⟩], [
        ⟨⟨false,2462134380689⟩,⟨false,2462712046191⟩⟩,
        ⟨⟨true,201378697360⟩,⟨true,201176889808⟩⟩,
        ⟨⟨false,17873214228⟩,⟨false,17903992761⟩⟩, ⟨⟨true,1685211860⟩,⟨true,1681124853⟩⟩,
        ⟨⟨false,164417267⟩,⟨false,164936518⟩⟩, ⟨⟨true,16594022⟩,⟨true,16529191⟩⟩,
        ⟨⟨false,1695564⟩,⟨false,1703655⟩⟩, ⟨⟨true,177672⟩,⟨true,176577⟩⟩,
        ⟨⟨false,18566⟩,⟨false,18809⟩⟩, ⟨⟨true,2076⟩,⟨true,1917⟩⟩,
        ⟨⟨false,150⟩,⟨false,298⟩⟩, ⟨⟨true,112⟩,⟨false,34⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2808766456013⟩,⟨false,2809376375233⟩⟩, [
        ⟨⟨false,2799779761915⟩,⟨false,2800396434921⟩⟩,
        ⟨⟨true,206277130792⟩,⟨true,206053074204⟩⟩,
        ⟨⟨false,17909773311⟩,⟨false,17941411121⟩⟩, ⟨⟨true,1679708128⟩,⟨true,1675601877⟩⟩,
        ⟨⟨false,163637256⟩,⟨false,164155550⟩⟩, ⟨⟨true,16507295⟩,⟨true,16442679⟩⟩,
        ⟨⟨false,1686290⟩,⟨false,1694388⟩⟩, ⟨⟨true,176707⟩,⟨true,175572⟩⟩,
        ⟨⟨false,18441⟩,⟨false,18737⟩⟩, ⟨⟨true,2096⟩,⟨true,1893⟩⟩,
        ⟨⟨false,134⟩,⟨false,326⟩⟩, ⟨⟨true,144⟩,⟨false,50⟩⟩], [
        ⟨⟨false,2808766456013⟩,⟨false,2809376375233⟩⟩,
        ⟨⟨true,207118062375⟩,⟨true,206893922876⟩⟩,
        ⟨⟨false,17991896146⟩,⟨false,18023607929⟩⟩, ⟨⟨true,1687974702⟩,⟨true,1683854382⟩⟩,
        ⟨⟨false,164483681⟩,⟨false,165004118⟩⟩, ⟨⟨true,16595758⟩,⟨true,16530847⟩⟩,
        ⟨⟨false,1695587⟩,⟨false,1703726⟩⟩, ⟨⟨true,177704⟩,⟨true,176561⟩⟩,
        ⟨⟨false,18550⟩,⟨false,18841⟩⟩, ⟨⟨true,2108⟩,⟨true,1901⟩⟩,
        ⟨⟨false,134⟩,⟨false,330⟩⟩, ⟨⟨true,144⟩,⟨false,50⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,3028351385542⟩,⟨false,3028982556628⟩⟩, [
        ⟨⟨false,3019338730612⟩,⟨false,3019976772094⟩⟩,
        ⟨⟨true,203468270834⟩,⟨true,203230341742⟩⟩,
        ⟨⟨false,17961376552⟩,⟨false,17993405748⟩⟩, ⟨⟨true,1678625662⟩,⟨true,1674506832⟩⟩,
        ⟨⟨false,163661640⟩,⟨false,164180374⟩⟩, ⟨⟨true,16506740⟩,⟨true,16442068⟩⟩,
        ⟨⟨false,1686285⟩,⟨false,1694431⟩⟩, ⟨⟨true,176723⟩,⟨true,175540⟩⟩,
        ⟨⟨false,18425⟩,⟨false,18769⟩⟩, ⟨⟨true,2112⟩,⟨true,1861⟩⟩,
        ⟨⟨false,118⟩,⟨false,358⟩⟩, ⟨⟨true,160⟩,⟨false,82⟩⟩], [
        ⟨⟨false,3028351385542⟩,⟨false,3028982556628⟩⟩,
        ⟨⟨true,204308656335⟩,⟨true,204070647607⟩⟩,
        ⟨⟨false,18043511660⟩,⟨false,18075614891⟩⟩, ⟨⟨true,1686891946⟩,⟨true,1682759048⟩⟩,
        ⟨⟨false,164508070⟩,⟨false,165028950⟩⟩, ⟨⟨true,16595203⟩,⟨true,16530235⟩⟩,
        ⟨⟨false,1695582⟩,⟨false,1703769⟩⟩, ⟨⟨true,177720⟩,⟨true,176529⟩⟩,
        ⟨⟨false,18534⟩,⟨false,18873⟩⟩, ⟨⟨true,2124⟩,⟨true,1869⟩⟩,
        ⟨⟨false,118⟩,⟨false,362⟩⟩, ⟨⟨true,160⟩,⟨false,82⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩,
        ⟨⟨true,144⟩,⟨false,96⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,3163378846224⟩,⟨false,3164034061515⟩⟩, [
        ⟨⟨false,3154240090891⟩,⟨false,3154902482978⟩⟩,
        ⟨⟨true,197758590843⟩,⟨true,197511781660⟩⟩,
        ⟨⟨false,18212798449⟩,⟨false,18245501230⟩⟩, ⟨⟨true,1667146011⟩,⟨true,1662980557⟩⟩,
        ⟨⟨false,164202848⟩,⟨false,164724730⟩⟩, ⟨⟨true,16480525⟩,⟨true,16415619⟩⟩,
        ⟨⟨false,1687563⟩,⟨false,1695767⟩⟩, ⟨⟨true,176681⟩,⟨true,175450⟩⟩,
        ⟨⟨false,18409⟩,⟨false,18801⟩⟩, ⟨⟨true,2128⟩,⟨true,1829⟩⟩,
        ⟨⟨false,102⟩,⟨false,390⟩⟩, ⟨⟨true,176⟩,⟨false,114⟩⟩], [
        ⟨⟨false,3163378846224⟩,⟨false,3164034061515⟩⟩,
        ⟨⟨true,198593217509⟩,⟨true,198346336831⟩⟩,
        ⟨⟨false,18295205190⟩,⟨false,18327981850⟩⟩, ⟨⟨true,1675399141⟩,⟨true,1671219582⟩⟩,
        ⟨⟨false,165049933⟩,⟨false,165573964⟩⟩, ⟨⟨true,16568955⟩,⟨true,16503754⟩⟩,
        ⟨⟨false,1696860⟩,⟨false,1705106⟩⟩, ⟨⟨true,177678⟩,⟨true,176439⟩⟩,
        ⟨⟨false,18518⟩,⟨false,18905⟩⟩, ⟨⟨true,2140⟩,⟨true,1837⟩⟩,
        ⟨⟨false,102⟩,⟨false,394⟩⟩, ⟨⟨true,176⟩,⟨false,114⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩,
        ⟨⟨true,160⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,3243980500645⟩,⟨false,3244656730240⟩⟩, [
        ⟨⟨false,3234629624171⟩,⟨false,3235313327960⟩⟩,
        ⟨⟨true,191967849664⟩,⟨true,191715231957⟩⟩,
        ⟨⟨false,18635778282⟩,⟨false,18669233076⟩⟩, ⟨⟨true,1635822718⟩,⟨true,1631580338⟩⟩,
        ⟨⟨false,166553056⟩,⟨false,167082759⟩⟩, ⟨⟨true,16301987⟩,⟨true,16236279⟩⟩,
        ⟨⟨false,1701271⟩,⟨false,1709585⟩⟩, ⟨⟨true,175638⟩,⟨true,174354⟩⟩,
        ⟨⟨false,18469⟩,⟨false,18909⟩⟩, ⟨⟨true,2143⟩,⟨true,1796⟩⟩, ⟨⟨false,86⟩,⟨false,422⟩⟩,
        ⟨⟨true,192⟩,⟨false,146⟩⟩], [
        ⟨⟨false,3243980500645⟩,⟨false,3244656730240⟩⟩,
        ⟨⟨true,192786768724⟩,⟨true,192534088222⟩⟩,
        ⟨⟨false,18719363804⟩,⟨false,18752892475⟩⟩, ⟨⟨true,1643986280⟩,⟨true,1639729726⟩⟩,
        ⟨⟨false,167407026⟩,⟨false,167938896⟩⟩, ⟨⟨true,16389884⟩,⟨true,16323875⟩⟩,
        ⟨⟨false,1710610⟩,⟨false,1718967⟩⟩, ⟨⟨true,176631⟩,⟨true,175337⟩⟩,
        ⟨⟨false,18578⟩,⟨false,19013⟩⟩, ⟨⟨true,2155⟩,⟨true,1804⟩⟩, ⟨⟨false,86⟩,⟨false,426⟩⟩,
        ⟨⟨true,192⟩,⟨false,146⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩, ⟨⟨true,176⟩,⟨false,160⟩⟩,
        ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,3290686003151⟩,⟨false,3291378333591⟩⟩, [
        ⟨⟨false,3281091219696⟩,⟨false,3281791237586⟩⟩,
        ⟨⟨true,187232814801⟩,⟨true,186976357142⟩⟩,
        ⟨⟨false,19121729147⟩,⟨false,19155862085⟩⟩, ⟨⟨true,1585596897⟩,⟨true,1581257904⟩⟩,
        ⟨⟨false,171780415⟩,⟨false,172322771⟩⟩, ⟨⟨true,15754279⟩,⟨true,15686874⟩⟩,
        ⟨⟨false,1759026⟩,⟨false,1767583⟩⟩, ⟨⟨true,169528⟩,⟨true,168173⟩⟩,
        ⟨⟨false,19101⟩,⟨false,19591⟩⟩, ⟨⟨true,2096⟩,⟨true,1701⟩⟩, ⟨⟨false,71⟩,⟨false,455⟩⟩,
        ⟨⟨true,208⟩,⟨false,178⟩⟩], [
        ⟨⟨false,3290686003151⟩,⟨false,3291378333591⟩⟩,
        ⟨⟨true,188026525116⟩,⟨true,187770010650⟩⟩,
        ⟨⟨false,19207938435⟩,⟨false,19242145897⟩⟩, ⟨⟨true,1593485499⟩,⟨true,1589132160⟩⟩,
        ⟨⟨false,172663387⟩,⟨false,173207949⟩⟩, ⟨⟨true,15839098⟩,⟨true,15771385⟩⟩,
        ⟨⟨false,1768694⟩,⟨false,1777295⟩⟩, ⟨⟨true,170488⟩,⟨true,169120⟩⟩,
        ⟨⟨false,19214⟩,⟨false,19701⟩⟩, ⟨⟨true,2108⟩,⟨true,1709⟩⟩, ⟨⟨false,71⟩,⟨false,459⟩⟩,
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
    ⟨true, ⟨⟨false,3051225405030⟩,⟨false,3052514738752⟩⟩, [
        ⟨⟨false,3034063152842⟩,⟨false,3035360259085⟩⟩,
        ⟨⟨true,321441312534⟩,⟨true,321083028647⟩⟩,
        ⟨⟨false,34186202352⟩,⟨false,34249381796⟩⟩, ⟨⟨true,3670882822⟩,⟨true,3661274086⟩⟩,
        ⟨⟨false,394326276⟩,⟨false,395684801⟩⟩, ⟨⟨true,42881894⟩,⟨true,42697808⟩⟩,
        ⟨⟨false,4646843⟩,⟨false,4671147⟩⟩, ⟨⟨true,511303⟩,⟨true,508135⟩⟩,
        ⟨⟨false,55800⟩,⟨false,56238⟩⟩, ⟨⟨true,6228⟩,⟨true,6138⟩⟩,
        ⟨⟨false,658⟩,⟨false,712⟩⟩, ⟨⟨true,102⟩,⟨true,52⟩⟩], [
        ⟨⟨false,3051225405030⟩,⟨false,3052514738752⟩⟩,
        ⟨⟨true,323280008344⟩,⟨true,322921128193⟩⟩,
        ⟨⟨false,34384175300⟩,⟨false,34447581151⟩⟩, ⟨⟨true,3692363061⟩,⟨true,3682711339⟩⟩,
        ⟨⟨false,396659393⟩,⟨false,398024704⟩⟩, ⟨⟨true,43138019⟩,⟨true,42952949⟩⟩,
        ⟨⟨false,4674870⟩,⟨false,4699313⟩⟩, ⟨⟨true,514419⟩,⟨true,511224⟩⟩,
        ⟨⟨false,56143⟩,⟨false,56581⟩⟩, ⟨⟨true,6267⟩,⟨true,6176⟩⟩,
        ⟨⟨false,661⟩,⟨false,716⟩⟩, ⟨⟨true,102⟩,⟨true,53⟩⟩, ⟨⟨true,13⟩,⟨false,37⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,4659673698772⟩,⟨false,4661528361947⟩⟩, [
        ⟨⟨false,4637719421251⟩,⟨false,4639585691183⟩⟩,
        ⟨⟨true,444658904551⟩,⟨true,444139290086⟩⟩,
        ⟨⟨false,43740293834⟩,⟨false,43825883334⟩⟩, ⟨⟨true,4423485700⟩,⟨true,4411283368⟩⟩,
        ⟨⟨false,453810087⟩,⟨false,455445168⟩⟩, ⟨⟨true,47672559⟩,⟨true,47460250⟩⟩,
        ⟨⟨false,5031423⟩,⟨false,5058556⟩⟩, ⟨⟨true,542897⟩,⟨true,539420⟩⟩,
        ⟨⟨false,58347⟩,⟨false,58849⟩⟩, ⟨⟨true,6467⟩,⟨true,6327⟩⟩,
        ⟨⟨false,654⟩,⟨false,757⟩⟩, ⟨⟨true,134⟩,⟨true,36⟩⟩], [
        ⟨⟨false,4659673698772⟩,⟨false,4661528361947⟩⟩,
        ⟨⟨true,446873911287⟩,⟨true,446353579652⟩⟩,
        ⟨⟨false,43968103498⟩,⟨false,44053964586⟩⟩, ⟨⟨true,4447361465⟩,⟨true,4435109505⟩⟩,
        ⟨⟨false,456336124⟩,⟨false,457978787⟩⟩, ⟨⟨true,47944475⟩,⟨true,47731094⟩⟩,
        ⟨⟨false,5060736⟩,⟨false,5088017⟩⟩, ⟨⟨true,546117⟩,⟨true,542613⟩⟩,
        ⟨⟨false,58698⟩,⟨false,59202⟩⟩, ⟨⟨true,6506⟩,⟨true,6365⟩⟩,
        ⟨⟨false,657⟩,⟨false,761⟩⟩, ⟨⟨true,134⟩,⟨true,37⟩⟩, ⟨⟨true,29⟩,⟨false,69⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,5479964527998⟩,⟨false,5482049792190⟩⟩, [
        ⟨⟨false,5457059102782⟩,⟨false,5459157327278⟩⟩,
        ⟨⟨true,483542057041⟩,⟨true,482950840918⟩⟩,
        ⟨⟨false,45636617961⟩,⟨false,45728988666⟩⟩, ⟨⟨true,4519194750⟩,⟨true,4506471776⟩⟩,
        ⟨⟨false,458699103⟩,⟨false,460371023⟩⟩, ⟨⟨true,47931055⟩,⟨true,47716213⟩⟩,
        ⟨⟨false,5045025⟩,⟨false,5072355⟩⟩, ⟨⟨true,543664⟩,⟨true,540131⟩⟩,
        ⟨⟨false,58366⟩,⟨false,58917⟩⟩, ⟨⟨true,6499⟩,⟨true,6311⟩⟩,
        ⟨⟨false,638⟩,⟨false,789⟩⟩, ⟨⟨true,166⟩,⟨true,20⟩⟩], [
        ⟨⟨false,5479964527998⟩,⟨false,5482049792190⟩⟩,
        ⟨⟨true,485804832900⟩,⟨true,485212874273⟩⟩,
        ⟨⟨false,45866879841⟩,⟨false,45959528545⟩⟩, ⟨⟨true,4543199531⟩,⟨true,4530426307⟩⟩,
        ⟨⟨false,461231969⟩,⟨false,462911524⟩⟩, ⟨⟨true,48203345⟩,⟨true,47987424⟩⟩,
        ⟨⟨false,5074357⟩,⟨false,5101836⟩⟩, ⟨⟨true,546885⟩,⟨true,543325⟩⟩,
        ⟨⟨false,58717⟩,⟨false,59270⟩⟩, ⟨⟨true,6538⟩,⟨true,6349⟩⟩,
        ⟨⟨false,641⟩,⟨false,793⟩⟩, ⟨⟨true,166⟩,⟨true,21⟩⟩, ⟨⟨true,45⟩,⟨false,101⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,5884686200924⟩,⟨false,5886857063782⟩⟩, [
        ⟨⟨false,5861702188707⟩,⟨false,5863886220408⟩⟩,
        ⟨⟨true,490749192700⟩,⟨true,490126275408⟩⟩,
        ⟨⟨false,45792881557⟩,⟨false,45886608569⟩⟩, ⟨⟨true,4522981670⟩,⟨true,4510208716⟩⟩,
        ⟨⟨false,458793255⟩,⟨false,460466984⟩⟩, ⟨⟨true,47933592⟩,⟨true,47718649⟩⟩,
        ⟨⟨false,5045071⟩,⟨false,5072450⟩⟩, ⟨⟨true,543696⟩,⟨true,540115⟩⟩,
        ⟨⟨false,58350⟩,⟨false,58949⟩⟩, ⟨⟨true,6531⟩,⟨true,6295⟩⟩,
        ⟨⟨false,622⟩,⟨false,821⟩⟩, ⟨⟨true,198⟩,⟨true,4⟩⟩], [
        ⟨⟨false,5884686200924⟩,⟨false,5886857063782⟩⟩,
        ⟨⟨true,493013852232⟩,⟨true,492390187615⟩⟩,
        ⟨⟨false,46023190784⟩,⟨false,46117196177⟩⟩, ⟨⟨true,4546987696⟩,⟨true,4534164484⟩⟩,
        ⟨⟨false,461326155⟩,⟨false,463007518⟩⟩, ⟨⟨true,48205883⟩,⟨true,47989861⟩⟩,
        ⟨⟨false,5074403⟩,⟨false,5101931⟩⟩, ⟨⟨true,546917⟩,⟨true,543309⟩⟩,
        ⟨⟨false,58701⟩,⟨false,59302⟩⟩, ⟨⟨true,6570⟩,⟨true,6333⟩⟩,
        ⟨⟨false,625⟩,⟨false,825⟩⟩, ⟨⟨true,198⟩,⟨true,5⟩⟩, ⟨⟨true,61⟩,⟨false,133⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,6077863699087⟩,⟨false,6080076607574⟩⟩, [
        ⟨⟨false,6054858340324⟩,⟨false,6057084536715⟩⟩,
        ⟨⟨true,488412419221⟩,⟨true,487775252336⟩⟩,
        ⟨⟨false,45835275141⟩,⟨false,45929353012⟩⟩, ⟨⟨true,4522095542⟩,⟨true,4509311702⟩⟩,
        ⟨⟨false,458813247⟩,⟨false,460487359⟩⟩, ⟨⟨true,47933139⟩,⟨true,47718142⟩⟩,
        ⟨⟨false,5045063⟩,⟨false,5072490⟩⟩, ⟨⟨true,543713⟩,⟨true,540084⟩⟩,
        ⟨⟨false,58334⟩,⟨false,58981⟩⟩, ⟨⟨true,6548⟩,⟨true,6264⟩⟩,
        ⟨⟨false,606⟩,⟨false,853⟩⟩, ⟨⟨true,215⟩,⟨false,27⟩⟩], [
        ⟨⟨false,6077863699087⟩,⟨false,6080076607574⟩⟩,
        ⟨⟨true,490676631578⟩,⟨true,490038720037⟩⟩,
        ⟨⟨false,46065594459⟩,⟨false,46159950716⟩⟩, ⟨⟨true,4546101330⟩,⟨true,4533267227⟩⟩,
        ⟨⟨false,461346152⟩,⟨false,463027897⟩⟩, ⟨⟨true,48205430⟩,⟨true,47989354⟩⟩,
        ⟨⟨false,5074395⟩,⟨false,5101971⟩⟩, ⟨⟨true,546934⟩,⟨true,543278⟩⟩,
        ⟨⟨false,58685⟩,⟨false,59334⟩⟩, ⟨⟨true,6587⟩,⟨true,6302⟩⟩,
        ⟨⟨false,609⟩,⟨false,857⟩⟩, ⟨⟨true,215⟩,⟨false,26⟩⟩, ⟨⟨true,77⟩,⟨false,165⟩⟩,
        ⟨⟨true,145⟩,⟨false,95⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,6167063378000⟩,⟨false,6169304939283⟩⟩, [
        ⟨⟨false,6143974810244⟩,⟨false,6146229894859⟩⟩,
        ⟨⟨true,484645519922⟩,⟨true,484001769208⟩⟩,
        ⟨⟨false,46001109000⟩,⟨false,46095704258⟩⟩, ⟨⟨true,4514510922⟩,⟨true,4501694055⟩⟩,
        ⟨⟨false,459172122⟩,⟨false,460848434⟩⟩, ⟨⟨true,47915663⟩,⟨true,47700494⟩⟩,
        ⟨⟨false,5045915⟩,⟨false,5073394⟩⟩, ⟨⟨true,543691⟩,⟨true,540013⟩⟩,
        ⟨⟨false,58318⟩,⟨false,59013⟩⟩, ⟨⟨true,6564⟩,⟨true,6232⟩⟩,
        ⟨⟨false,590⟩,⟨false,885⟩⟩, ⟨⟨true,231⟩,⟨false,59⟩⟩], [
        ⟨⟨false,6167063378000⟩,⟨false,6169304939283⟩⟩,
        ⟨⟨true,486905927008⟩,⟨true,486261436672⟩⟩,
        ⟨⟨false,46231608463⟩,⟨false,46326482013⟩⟩, ⟨⟨true,4538507930⟩,⟨true,4525640786⟩⟩,
        ⟨⟨false,461705464⟩,⟨false,463389414⟩⟩, ⟨⟨true,48187931⟩,⟨true,47971684⟩⟩,
        ⟨⟨false,5075249⟩,⟨false,5102877⟩⟩, ⟨⟨true,546912⟩,⟨true,543207⟩⟩,
        ⟨⟨false,58669⟩,⟨false,59366⟩⟩, ⟨⟨true,6603⟩,⟨true,6270⟩⟩,
        ⟨⟨false,593⟩,⟨false,889⟩⟩, ⟨⟨true,231⟩,⟨false,58⟩⟩, ⟨⟨true,93⟩,⟨false,197⟩⟩,
        ⟨⟨true,161⟩,⟨false,127⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,6206910537068⟩,⟨false,6209169100958⟩⟩, [
        ⟨⟨false,6183715130567⟩,⟨false,6185987383913⟩⟩,
        ⟨⟨true,481756438414⟩,⟨true,481109538522⟩⟩,
        ⟨⟨false,46214103595⟩,⟨false,46309127206⟩⟩, ⟨⟨true,4498585602⟩,⟨true,4485723705⟩⟩,
        ⟨⟨false,460379259⟩,⟨false,462059921⟩⟩, ⟨⟨true,47822980⟩,⟨true,47607350⟩⟩,
        ⟨⟨false,5053101⟩,⟨false,5080664⟩⟩, ⟨⟨true,543148⟩,⟨true,539418⟩⟩,
        ⟨⟨false,58338⟩,⟨false,59081⟩⟩, ⟨⟨true,6580⟩,⟨true,6200⟩⟩,
        ⟨⟨false,574⟩,⟨false,917⟩⟩, ⟨⟨true,247⟩,⟨false,91⟩⟩], [
        ⟨⟨false,6206910537068⟩,⟨false,6209169100958⟩⟩,
        ⟨⟨true,484008857506⟩,⟨true,483361222905⟩⟩,
        ⟨⟨false,46445208559⟩,⟨false,46540510578⟩⟩, ⟨⟨true,4522536100⟩,⟨true,4509623889⟩⟩,
        ⟨⟨false,462916218⟩,⟨false,464604522⟩⟩, ⟨⟨true,48094962⟩,⟨true,47878258⟩⟩,
        ⟨⟨false,5082458⟩,⟨false,5110170⟩⟩, ⟨⟨true,546369⟩,⟨true,542611⟩⟩,
        ⟨⟨false,58689⟩,⟨false,59434⟩⟩, ⟨⟨true,6619⟩,⟨true,6238⟩⟩,
        ⟨⟨false,577⟩,⟨false,921⟩⟩, ⟨⟨true,247⟩,⟨false,90⟩⟩, ⟨⟨true,109⟩,⟨false,229⟩⟩,
        ⟨⟨true,177⟩,⟨false,159⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,6224131548401⟩,⟨false,6226399309704⟩⟩, [
        ⟨⟨false,6200843604458⟩,⟨false,6203125139463⟩⟩,
        ⟨⟨true,479985772233⟩,⟨true,479337152739⟩⟩,
        ⟨⟨false,46398440149⟩,⟨false,46493748177⟩⟩, ⟨⟨true,4479258305⟩,⟨true,4466354203⟩⟩,
        ⟨⟨false,462420176⟩,⟨false,464106517⟩⟩, ⟨⟨true,47605953⟩,⟨true,47389574⟩⟩,
        ⟨⟨false,5076320⟩,⟨false,5104018⟩⟩, ⟨⟨true,540667⟩,⟨true,536878⟩⟩,
        ⟨⟨false,58586⟩,⟨false,59377⟩⟩, ⟨⟨true,6576⟩,⟨true,6148⟩⟩,
        ⟨⟨false,558⟩,⟨false,949⟩⟩, ⟨⟨true,263⟩,⟨false,123⟩⟩], [
        ⟨⟨false,6224131548401⟩,⟨false,6226399309704⟩⟩,
        ⟨⟨true,482228488087⟩,⟨true,481579137517⟩⟩,
        ⟨⟨false,46630569712⟩,⟨false,46726156539⟩⟩, ⟨⟨true,4503099842⟩,⟨true,4490145323⟩⟩,
        ⟨⟨false,464968802⟩,⟨false,466662802⟩⟩, ⟨⟨true,47876679⟩,⟨true,47659224⟩⟩,
        ⟨⟨false,5105814⟩,⟨false,5133659⟩⟩, ⟨⟨true,543874⟩,⟨true,540057⟩⟩,
        ⟨⟨false,58938⟩,⟨false,59733⟩⟩, ⟨⟨true,6615⟩,⟨true,6183⟩⟩,
        ⟨⟨false,561⟩,⟨false,953⟩⟩, ⟨⟨true,263⟩,⟨false,122⟩⟩, ⟨⟨true,125⟩,⟨false,261⟩⟩,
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
        (hz : (⟨⟨true,877494856783⟩,⟨true,866922629593⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 2 bands d0 d1 θ :=
    enclose (p := 2) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,877494856783⟩,⟨true,866922629593⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA112) (ab := accB112)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z10B1
