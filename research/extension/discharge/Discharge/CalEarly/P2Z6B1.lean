import Discharge.CalEarly.P2Z6D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z6B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P2Z6D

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

private def midA : Iv := ⟨⟨false,14564213807381⟩,⟨false,14566294150643⟩⟩
private def halfA : Iv := ⟨⟨false,3793788988660⟩,⟨false,3793837212211⟩⟩
private def midB : Iv := ⟨⟨false,22363145816317⟩,⟨false,22365342725066⟩⟩
private def halfB : Iv := ⟨⟨false,4005143020271⟩,⟨false,4005211362217⟩⟩
private def midDiff : Iv := ⟨⟨true,7799048574425⟩,⟨true,7798932008934⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3884135910531⟩,⟨true,3884076547253⟩⟩,
    ⟨⟨false,129379278812⟩,⟨false,129379715174⟩⟩, ⟨⟨false,812683621⟩,⟨false,812781791⟩⟩,
    ⟨⟨true,15779309⟩,⟨true,15778271⟩⟩, ⟨⟨true,769703⟩,⟨true,769633⟩⟩,
    ⟨⟨false,15094⟩,⟨false,15100⟩⟩, ⟨⟨false,809⟩,⟨false,813⟩⟩, ⟨⟨true,10⟩,⟨true,8⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3884073137144⟩,⟨false,3884139353202⟩⟩,
    ⟨⟨false,131903241632⟩,⟨false,131904244705⟩⟩, ⟨⟨false,1165414422⟩,⟨false,1165512379⟩⟩,
    ⟨⟨true,13631756⟩,⟨true,13631609⟩⟩, ⟨⟨true,1034216⟩,⟨true,1034115⟩⟩,
    ⟨⟨false,11008⟩,⟨false,11012⟩⟩, ⟨⟨false,1331⟩,⟨false,1335⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1138643317380⟩,⟨false,1138964752678⟩⟩, [
        ⟨⟨false,1132528794380⟩,⟨false,1132853824431⟩⟩,
        ⟨⟨true,117192892920⟩,⟨true,117090000448⟩⟩,
        ⟨⟨false,12182535884⟩,⟨false,12200993878⟩⟩, ⟨⟨true,1278135225⟩,⟨true,1275334503⟩⟩,
        ⟨⟨false,134302515⟩,⟨false,134694923⟩⟩, ⟨⟨true,14276149⟩,⟨true,14223598⟩⟩,
        ⟨⟨false,1514537⟩,⟨false,1521393⟩⟩, ⟨⟨true,162986⟩,⟨true,162081⟩⟩,
        ⟨⟨false,17418⟩,⟨false,17560⟩⟩, ⟨⟨true,1920⟩,⟨true,1861⟩⟩,
        ⟨⟨false,179⟩,⟨false,228⟩⟩, ⟨⟨true,48⟩,⟨false,2⟩⟩], [
        ⟨⟨false,1138643317380⟩,⟨false,1138964752678⟩⟩,
        ⟨⟨true,117833075889⟩,⟨true,117730121070⟩⟩,
        ⟨⟨false,12249947502⟩,⟨false,12268461111⟩⟩, ⟨⟨true,1285286204⟩,⟨true,1282474095⟩⟩,
        ⟨⟨false,135062767⟩,⟨false,135457010⟩⟩, ⟨⟨true,14357783⟩,⟨true,14304970⟩⟩,
        ⟨⟨false,1523284⟩,⟨false,1530184⟩⟩, ⟨⟨true,163936⟩,⟨true,163027⟩⟩,
        ⟨⟨false,17519⟩,⟨false,17662⟩⟩, ⟨⟨true,1930⟩,⟨true,1874⟩⟩,
        ⟨⟨false,180⟩,⟨false,231⟩⟩, ⟨⟨true,48⟩,⟨false,2⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1927622800068⟩,⟨false,1928116684828⟩⟩, [
        ⟨⟨false,1919284556943⟩,⟨false,1919784116835⟩⟩,
        ⟨⟨true,175959744370⟩,⟨true,175795300457⟩⟩,
        ⟨⟨false,16616994284⟩,⟨false,16644125307⟩⟩, ⟨⟨true,1618022697⟩,⟨true,1614224785⟩⟩,
        ⟨⟨false,160485213⟩,⟨false,160982594⟩⟩, ⟨⟨true,16330122⟩,⟨true,16267005⟩⟩,
        ⟨⟨false,1675486⟩,⟨false,1683400⟩⟩, ⟨⟨true,175888⟩,⟨true,174851⟩⟩,
        ⟨⟨false,18420⟩,⟨false,18618⟩⟩, ⟨⟨true,2027⟩,⟨true,1919⟩⟩,
        ⟨⟨false,165⟩,⟨false,262⟩⟩, ⟨⟨true,80⟩,⟨false,18⟩⟩], [
        ⟨⟨false,1927622800068⟩,⟨false,1928116684828⟩⟩,
        ⟨⟨true,176769883680⟩,⟨true,176605366105⟩⟩,
        ⟨⟨false,16697536194⟩,⟨false,16724737812⟩⟩, ⟨⟨true,1626200802⟩,⟨true,1622389153⟩⟩,
        ⟨⟨false,161326191⟩,⟨false,161825690⟩⟩, ⟨⟨true,16418198⟩,⟨true,16354791⟩⟩,
        ⟨⟨false,1684745⟩,⟨false,1692707⟩⟩, ⟨⟨true,176880⟩,⟨true,175839⟩⟩,
        ⟨⟨false,18524⟩,⟨false,18721⟩⟩, ⟨⟨true,2038⟩,⟨true,1932⟩⟩,
        ⟨⟨false,166⟩,⟨false,265⟩⟩, ⟨⟨true,80⟩,⟨false,18⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2458322564999⟩,⟨false,2458898938903⟩⟩, [
        ⟨⟨false,2449411863102⟩,⟨false,2449994810373⟩⟩,
        ⟨⟨true,200196506917⟩,⟨true,199995247690⟩⟩,
        ⟨⟨false,17758571701⟩,⟨false,17789201902⟩⟩, ⟨⟨true,1673720185⟩,⟨true,1669657496⟩⟩,
        ⟨⟨false,163244565⟩,⟨false,163760336⟩⟩, ⟨⟨true,16471615⟩,⟨true,16407248⟩⟩,
        ⟨⟨false,1682721⟩,⟨false,1690752⟩⟩, ⟨⟨true,176295⟩,⟨true,175209⟩⟩,
        ⟨⟨false,18419⟩,⟨false,18666⟩⟩, ⟨⟨true,2059⟩,⟨true,1903⟩⟩,
        ⟨⟨false,149⟩,⟨false,294⟩⟩, ⟨⟨true,112⟩,⟨false,34⟩⟩], [
        ⟨⟨false,2458322564999⟩,⟨false,2458898938903⟩⟩,
        ⟨⟨true,201034449397⟩,⟨true,200833110422⟩⟩,
        ⟨⟨false,17840497316⟩,⟨false,17871201069⟩⟩, ⟨⟨true,1681968918⟩,⟨true,1677892197⟩⟩,
        ⟨⟨false,164089183⟩,⟨false,164607093⟩⟩, ⟨⟨true,16559885⟩,⟨true,16495225⟩⟩,
        ⟨⟨false,1691989⟩,⟨false,1700068⟩⟩, ⟨⟨true,177288⟩,⟨true,176197⟩⟩,
        ⟨⟨false,18524⟩,⟨false,18769⟩⟩, ⟨⟨true,2070⟩,⟨true,1916⟩⟩,
        ⟨⟨false,150⟩,⟨false,297⟩⟩, ⟨⟨true,112⟩,⟨false,34⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2804849678798⟩,⟨false,2805458238799⟩⟩, [
        ⟨⟨false,2795879360936⟩,⟨false,2796494659148⟩⟩,
        ⟨⟨true,205931899736⟩,⟨true,205708336300⟩⟩,
        ⟨⟨false,17877156069⟩,⟨false,17908718284⟩⟩, ⟨⟨true,1676480465⟩,⟨true,1672384514⟩⟩,
        ⟨⟨false,163310915⟩,⟨false,163827866⟩⟩, ⟨⟨true,16473349⟩,⟨true,16408902⟩⟩,
        ⟨⟨false,1682744⟩,⟨false,1690823⟩⟩, ⟨⟨true,176327⟩,⟨true,175193⟩⟩,
        ⟨⟨false,18403⟩,⟨false,18698⟩⟩, ⟨⟨true,2091⟩,⟨true,1887⟩⟩,
        ⟨⟨false,133⟩,⟨false,326⟩⟩, ⟨⟨true,144⟩,⟨false,50⟩⟩], [
        ⟨⟨false,2804849678798⟩,⟨false,2805458238799⟩⟩,
        ⟨⟨true,206771215729⟩,⟨true,206547569574⟩⟩,
        ⟨⟨false,17959115038⟩,⟨false,17990751049⟩⟩, ⟨⟨true,1684730049⟩,⟨true,1680620056⟩⟩,
        ⟨⟨false,164155555⟩,⟨false,164674645⟩⟩, ⟨⟨true,16561620⟩,⟨true,16496880⟩⟩,
        ⟨⟨false,1692012⟩,⟨false,1700139⟩⟩, ⟨⟨true,177320⟩,⟨true,176181⟩⟩,
        ⟨⟨false,18508⟩,⟨false,18801⟩⟩, ⟨⟨true,2102⟩,⟨true,1900⟩⟩,
        ⟨⟨false,134⟩,⟨false,329⟩⟩, ⟨⟨true,144⟩,⟨false,50⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,3024492181194⟩,⟨false,3025121960583⟩⟩, [
        ⟨⟨false,3015495891068⟩,⟨false,3016132525193⟩⟩,
        ⟨⟨true,203121915597⟩,⟨true,202884486371⟩⟩,
        ⟨⟨false,17928782274⟩,⟨false,17960735834⟩⟩, ⟨⟨true,1675397487⟩,⟨true,1671288959⟩⟩,
        ⟨⟨false,163335310⟩,⟨false,163852704⟩⟩, ⟨⟨true,16472794⟩,⟨true,16408290⟩⟩,
        ⟨⟨false,1682739⟩,⟨false,1690866⟩⟩, ⟨⟨true,176343⟩,⟨true,175161⟩⟩,
        ⟨⟨false,18387⟩,⟨false,18730⟩⟩, ⟨⟨true,2107⟩,⟨true,1855⟩⟩,
        ⟨⟨false,117⟩,⟨false,358⟩⟩, ⟨⟨true,160⟩,⟨false,82⟩⟩], [
        ⟨⟨false,3024492181194⟩,⟨false,3025121960583⟩⟩,
        ⟨⟨true,203960685253⟩,⟨true,203723176582⟩⟩,
        ⟨⟨false,18010753516⟩,⟨false,18042780938⟩⟩, ⟨⟨true,1683646780⟩,⟨true,1679524208⟩⟩,
        ⟨⟨false,164179958⟩,⟨false,164699489⟩⟩, ⟨⟨true,16561065⟩,⟨true,16496267⟩⟩,
        ⟨⟨false,1692007⟩,⟨false,1700182⟩⟩, ⟨⟨true,177336⟩,⟨true,176149⟩⟩,
        ⟨⟨false,18492⟩,⟨false,18833⟩⟩, ⟨⟨true,2118⟩,⟨true,1868⟩⟩,
        ⟨⟨false,118⟩,⟨false,361⟩⟩, ⟨⟨true,160⟩,⟨false,82⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩,
        ⟨⟨true,144⟩,⟨false,96⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,3159632173840⟩,⟨false,3160285992250⟩⟩, [
        ⟨⟨false,3150509673687⟩,⟨false,3151170653230⟩⟩,
        ⟨⟨true,197407360251⟩,⟨true,197161049142⟩⟩,
        ⟨⟨false,18180423260⟩,⟨false,18213050492⟩⟩, ⟨⟨true,1663907683⟩,⟨true,1659752516⟩⟩,
        ⟨⟨false,163877002⟩,⟨false,164397546⟩⟩, ⟨⟨true,16446556⟩,⟨true,16381818⟩⟩,
        ⟨⟨false,1684017⟩,⟨false,1692203⟩⟩, ⟨⟨true,176301⟩,⟨true,175071⟩⟩,
        ⟨⟨false,18371⟩,⟨false,18762⟩⟩, ⟨⟨true,2123⟩,⟨true,1823⟩⟩,
        ⟨⟨false,101⟩,⟨false,390⟩⟩, ⟨⟨true,176⟩,⟨false,114⟩⟩], [
        ⟨⟨false,3159632173840⟩,⟨false,3160285992250⟩⟩,
        ⟨⟨true,198240365984⟩,⟨true,197993983575⟩⟩,
        ⟨⟨false,18262666377⟩,⟨false,18295367316⟩⟩, ⟨⟨true,1672143807⟩,⟨true,1667974562⟩⟩,
        ⟨⟨false,164722304⟩,⟨false,165244987⟩⟩, ⟨⟨true,16534795⟩,⟨true,16469763⟩⟩,
        ⟨⟨false,1693288⟩,⟨false,1701522⟩⟩, ⟨⟨true,177294⟩,⟨true,176059⟩⟩,
        ⟨⟨false,18476⟩,⟨false,18865⟩⟩, ⟨⟨true,2134⟩,⟨true,1836⟩⟩,
        ⟨⟨false,102⟩,⟨false,393⟩⟩, ⟨⟨true,176⟩,⟨false,114⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩,
        ⟨⟨true,160⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,3240347543986⟩,⟨false,3241022390235⟩⟩, [
        ⟨⟨false,3231012625010⟩,⟨false,3231694929974⟩⟩,
        ⟨⟨true,191608466400⟩,⟨true,191356341424⟩⟩,
        ⟨⟨false,18603997172⟩,⟨false,18637376982⟩⟩, ⟨⟨true,1632540534⟩,⟨true,1628308382⟩⟩,
        ⟨⟨false,166230488⟩,⟨false,166758859⟩⟩, ⟨⟨true,16267772⟩,⟨true,16202231⟩⟩,
        ⟨⟨false,1697744⟩,⟨false,1706038⟩⟩, ⟨⟨true,175256⟩,⟨true,173973⟩⟩,
        ⟨⟨false,18431⟩,⟨false,18870⟩⟩, ⟨⟨true,2138⟩,⟨true,1790⟩⟩, ⟨⟨false,85⟩,⟨false,422⟩⟩,
        ⟨⟨true,192⟩,⟨false,146⟩⟩], [
        ⟨⟨false,3240347543986⟩,⟨false,3241022390235⟩⟩,
        ⟨⟨true,192425742556⟩,⟨true,192173554974⟩⟩,
        ⟨⟨false,18687420710⟩,⟨false,18720874226⟩⟩, ⟨⟨true,1640686963⟩,⟨true,1636440669⟩⟩,
        ⟨⟨false,167082682⟩,⟨false,167613209⟩⟩, ⟨⟨true,16355473⟩,⟨true,16289637⟩⟩,
        ⟨⟨false,1707057⟩,⟨false,1715400⟩⟩, ⟨⟨true,176247⟩,⟨true,174957⟩⟩,
        ⟨⟨false,18536⟩,⟨false,18973⟩⟩, ⟨⟨true,2149⟩,⟨true,1803⟩⟩, ⟨⟨false,86⟩,⟨false,425⟩⟩,
        ⟨⟨true,192⟩,⟨false,146⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩, ⟨⟨true,176⟩,⟨false,160⟩⟩,
        ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,3287146200924⟩,⟨false,3287837170204⟩⟩, [
        ⟨⟨false,3277566895751⟩,⟨false,3278265537249⟩⟩,
        ⟨⟨true,186864055598⟩,⟨true,186608084462⟩⟩,
        ⟨⟨false,19090903197⟩,⟨false,19124962128⟩⟩, ⟨⟨true,1582216740⟩,⟨true,1577887849⟩⟩,
        ⟨⟨false,171467965⟩,⟨false,172009006⟩⟩, ⟨⟨true,15719012⟩,⟨true,15651773⟩⟩,
        ⟨⟨false,1755610⟩,⟨false,1764146⟩⟩, ⟨⟨true,169136⟩,⟨true,167782⟩⟩,
        ⟨⟨false,19064⟩,⟨false,19555⟩⟩, ⟨⟨true,2091⟩,⟨true,1695⟩⟩, ⟨⟨false,70⟩,⟨false,455⟩⟩,
        ⟨⟨true,208⟩,⟨false,178⟩⟩], [
        ⟨⟨false,3287146200924⟩,⟨false,3287837170204⟩⟩,
        ⟨⟨true,187656073860⟩,⟨true,187400046103⟩⟩,
        ⟨⟨false,19176955578⟩,⟨false,19211088864⟩⟩, ⟨⟨true,1590087681⟩,⟨true,1585744472⟩⟩,
        ⟨⟨false,172349213⟩,⟨false,172892452⟩⟩, ⟨⟨true,15803629⟩,⟨true,15736088⟩⟩,
        ⟨⟨false,1765252⟩,⟨false,1773840⟩⟩, ⟨⟨true,170092⟩,⟨true,168728⟩⟩,
        ⟨⟨false,19173⟩,⟨false,19662⟩⟩, ⟨⟨true,2102⟩,⟨true,1708⟩⟩, ⟨⟨false,71⟩,⟨false,458⟩⟩,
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
    ⟨true, ⟨⟨false,3044033426365⟩,⟨false,3045318858962⟩⟩, [
        ⟨⟨false,3026913918790⟩,⟨false,3028207278514⟩⟩,
        ⟨⟨true,320662166931⟩,⟨true,320303298380⟩⟩,
        ⟨⟨false,34100740071⟩,⟨false,34164077363⟩⟩, ⟨⟨true,3661497110⟩,⟨true,3651862198⟩⟩,
        ⟨⟨false,393284996⟩,⟨false,394647233⟩⟩, ⟨⟨true,42766679⟩,⟨true,42582102⟩⟩,
        ⟨⟨false,4633934⟩,⟨false,4658297⟩⟩, ⟨⟨true,509868⟩,⟨true,506686⟩⟩,
        ⟨⟨false,55638⟩,⟨false,56075⟩⟩, ⟨⟨true,6211⟩,⟨true,6120⟩⟩,
        ⟨⟨false,657⟩,⟨false,709⟩⟩, ⟨⟨true,102⟩,⟨true,52⟩⟩], [
        ⟨⟨false,3044033426365⟩,⟨false,3045318858962⟩⟩,
        ⟨⟨true,322496143153⟩,⟨true,322136689762⟩⟩,
        ⟨⟨false,34298192064⟩,⟨false,34361755016⟩⟩, ⟨⟨true,3682919424⟩,⟨true,3673241554⟩⟩,
        ⟨⟨false,395611655⟩,⟨false,396980677⟩⟩, ⟨⟨true,43022080⟩,⟨true,42836519⟩⟩,
        ⟨⟨false,4661884⟩,⟨false,4686373⟩⟩, ⟨⟨true,512968⟩,⟨true,509769⟩⟩,
        ⟨⟨false,55976⟩,⟨false,56420⟩⟩, ⟨⟨true,6248⟩,⟨true,6158⟩⟩,
        ⟨⟨false,661⟩,⟨false,715⟩⟩, ⟨⟨true,102⟩,⟨true,52⟩⟩, ⟨⟨true,13⟩,⟨false,37⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,4649736151930⟩,⟨false,4651585468977⟩⟩, [
        ⟨⟨false,4627833531638⟩,⟨false,4629694669235⟩⟩,
        ⟨⟨true,443659922959⟩,⟨true,443139236207⟩⟩,
        ⟨⟨false,43636937394⟩,⟨false,43722764465⟩⟩, ⟨⟨true,4412643775⟩,⟨true,4400406051⟩⟩,
        ⟨⟨false,452647866⟩,⟨false,454287595⟩⟩, ⟨⟨true,47547384⟩,⟨true,47334490⟩⟩,
        ⟨⟨false,5017670⟩,⟨false,5044876⟩⟩, ⟨⟨true,541388⟩,⟨true,537901⟩⟩,
        ⟨⟨false,58179⟩,⟨false,58682⟩⟩, ⟨⟨true,6450⟩,⟨true,6309⟩⟩,
        ⟨⟨false,653⟩,⟨false,754⟩⟩, ⟨⟨true,134⟩,⟨true,36⟩⟩], [
        ⟨⟨false,4649736151930⟩,⟨false,4651585468977⟩⟩,
        ⟨⟨true,445869476957⟩,⟨true,445348087426⟩⟩,
        ⟨⟨false,43864165823⟩,⟨false,43950263616⟩⟩, ⟨⟨true,4436456601⟩,⟨true,4424169283⟩⟩,
        ⟨⟨false,455167023⟩,⟨false,456814342⟩⟩, ⟨⟨true,47818535⟩,⟨true,47604577⟩⟩,
        ⟨⟨false,5046907⟩,⟨false,5074242⟩⟩, ⟨⟨true,544597⟩,⟨true,541088⟩⟩,
        ⟨⟨false,58526⟩,⟨false,59033⟩⟩, ⟨⟨true,6487⟩,⟨true,6347⟩⟩,
        ⟨⟨false,657⟩,⟨false,760⟩⟩, ⟨⟨true,134⟩,⟨true,36⟩⟩, ⟨⟨true,29⟩,⟨false,69⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,5469167692754⟩,⟨false,5471247110939⟩⟩, [
        ⟨⟨false,5446315099983⟩,⟨false,5448407711380⟩⟩,
        ⟨⟨true,482498591912⟩,⟨true,481905983349⟩⟩,
        ⟨⟨false,45530878611⟩,⟨false,45623517101⟩⟩, ⟨⟨true,4508226103⟩,⟨true,4495465585⟩⟩,
        ⟨⟨false,457529812⟩,⟨false,459206514⟩⟩, ⟨⟨true,47805496⟩,⟨true,47590059⟩⟩,
        ⟨⟨false,5031249⟩,⟨false,5058655⟩⟩, ⟨⟨true,542153⟩,⟨true,538611⟩⟩,
        ⟨⟨false,58198⟩,⟨false,58750⟩⟩, ⟨⟨true,6482⟩,⟨true,6293⟩⟩,
        ⟨⟨false,637⟩,⟨false,786⟩⟩, ⟨⟨true,166⟩,⟨true,20⟩⟩], [
        ⟨⟨false,5469167692754⟩,⟨false,5471247110939⟩⟩,
        ⟨⟨true,484755850802⟩,⟨true,484162514693⟩⟩,
        ⟨⟨false,45760555761⟩,⟨false,45853471370⟩⟩, ⟨⟨true,4532167751⟩,⟨true,4519357017⟩⟩,
        ⟨⟨false,460055788⟩,⟨false,461740130⟩⟩, ⟨⟨true,48077016⟩,⟨true,47860513⟩⟩,
        ⟨⟨false,5060507⟩,⟨false,5088040⟩⟩, ⟨⟨true,545364⟩,⟨true,541799⟩⟩,
        ⟨⟨false,58545⟩,⟨false,59101⟩⟩, ⟨⟨true,6519⟩,⟨true,6331⟩⟩,
        ⟨⟨false,641⟩,⟨false,792⟩⟩, ⟨⟨true,166⟩,⟨true,20⟩⟩, ⟨⟨true,45⟩,⟨false,101⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,5873736063950⟩,⟨false,5875900914131⟩⟩, [
        ⟨⟨false,5850804936572⟩,⟨false,5852983192186⟩⟩,
        ⟨⟨true,489701769671⟩,⟨true,489077273441⟩⟩,
        ⟨⟨false,45687030591⟩,⟨false,45781031725⟩⟩, ⟨⟨true,4512010113⟩,⟨true,4499199425⟩⟩,
        ⟨⟨false,457623878⟩,⟨false,459302394⟩⟩, ⟨⟨true,47808031⟩,⟨true,47592492⟩⟩,
        ⟨⟨false,5031295⟩,⟨false,5058750⟩⟩, ⟨⟨true,542185⟩,⟨true,538595⟩⟩,
        ⟨⟨false,58182⟩,⟨false,58782⟩⟩, ⟨⟨true,6514⟩,⟨true,6277⟩⟩,
        ⟨⟨false,621⟩,⟨false,818⟩⟩, ⟨⟨true,198⟩,⟨true,4⟩⟩], [
        ⟨⟨false,5873736063950⟩,⟨false,5875900914131⟩⟩,
        ⟨⟨true,491960910707⟩,⟨true,491335682162⟩⟩,
        ⟨⟨false,45916755045⟩,⟨false,46011033677⟩⟩, ⟨⟨true,4535953012⟩,⟨true,4523092091⟩⟩,
        ⟨⟨false,460149886⟩,⟨false,461836044⟩⟩, ⟨⟨true,48079551⟩,⟨true,47862948⟩⟩,
        ⟨⟨false,5060553⟩,⟨false,5088135⟩⟩, ⟨⟨true,545396⟩,⟨true,541783⟩⟩,
        ⟨⟨false,58529⟩,⟨false,59133⟩⟩, ⟨⟨true,6551⟩,⟨true,6315⟩⟩,
        ⟨⟨false,625⟩,⟨false,824⟩⟩, ⟨⟨true,198⟩,⟨true,4⟩⟩, ⟨⟨true,61⟩,⟨false,133⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,6066971384421⟩,⟨false,6069178226756⟩⟩, [
        ⟨⟨false,6044018900379⟩,⟨false,6046239268439⟩⟩,
        ⟨⟨true,487364045446⟩,⟨true,486725198652⟩⟩,
        ⟨⟨false,45729441918⟩,⟨false,45823796446⟩⟩, ⟨⟨true,4511123627⟩,⟨true,4498301977⟩⟩,
        ⟨⟨false,457643878⟩,⟨false,459322777⟩⟩, ⟨⟨true,47807578⟩,⟨true,47591985⟩⟩,
        ⟨⟨false,5031287⟩,⟨false,5058790⟩⟩, ⟨⟨true,542202⟩,⟨true,538564⟩⟩,
        ⟨⟨false,58166⟩,⟨false,58814⟩⟩, ⟨⟨true,6531⟩,⟨true,6246⟩⟩,
        ⟨⟨false,605⟩,⟨false,850⟩⟩, ⟨⟨true,215⟩,⟨false,27⟩⟩], [
        ⟨⟨false,6066971384421⟩,⟨false,6069178226756⟩⟩,
        ⟨⟨true,489622739100⟩,⟨true,488983162673⟩⟩,
        ⟨⟨false,45959176464⟩,⟨false,46053808498⟩⟩, ⟨⟨true,4535066286⟩,⟨true,4522194400⟩⟩,
        ⟨⟨false,460169891⟩,⟨false,461856433⟩⟩, ⟨⟨true,48079098⟩,⟨true,47862441⟩⟩,
        ⟨⟨false,5060545⟩,⟨false,5088175⟩⟩, ⟨⟨true,545413⟩,⟨true,541752⟩⟩,
        ⟨⟨false,58513⟩,⟨false,59165⟩⟩, ⟨⟨true,6568⟩,⟨true,6284⟩⟩,
        ⟨⟨false,609⟩,⟨false,856⟩⟩, ⟨⟨true,215⟩,⟨false,27⟩⟩, ⟨⟨true,77⟩,⟨false,165⟩⟩,
        ⟨⟨true,145⟩,⟨false,95⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,6156259085856⟩,⟨false,6158494576702⟩⟩, [
        ⟨⟨false,6133223311355⟩,⟨false,6135472565499⟩⟩,
        ⟨⟨true,483593483671⟩,⟨true,482948000892⟩⟩,
        ⟨⟨false,45895434327⟩,⟨false,45990310554⟩⟩, ⟨⟨true,4503531908⟩,⟨true,4490676940⟩⟩,
        ⟨⟨false,458003081⟩,⟨false,459684198⟩⟩, ⟨⟨true,47790086⟩,⟨true,47574321⟩⟩,
        ⟨⟨false,5032141⟩,⟨false,5059694⟩⟩, ⟨⟨true,542180⟩,⟨true,538493⟩⟩,
        ⟨⟨false,58150⟩,⟨false,58846⟩⟩, ⟨⟨true,6547⟩,⟨true,6214⟩⟩,
        ⟨⟨false,589⟩,⟨false,882⟩⟩, ⟨⟨true,231⟩,⟨false,59⟩⟩], [
        ⟨⟨false,6156259085856⟩,⟨false,6158494576702⟩⟩,
        ⟨⟨true,485848368407⟩,⟨true,485202161075⟩⟩,
        ⟨⟨false,46125349186⟩,⟨false,46220502824⟩⟩, ⟨⟨true,4527465781⟩,⟨true,4514560566⟩⟩,
        ⟨⟨false,460529535⟩,⟨false,462218297⟩⟩, ⟨⟨true,48061583⟩,⟨true,47844752⟩⟩,
        ⟨⟨false,5061399⟩,⟨false,5089082⟩⟩, ⟨⟨true,545391⟩,⟨true,541681⟩⟩,
        ⟨⟨false,58497⟩,⟨false,59197⟩⟩, ⟨⟨true,6584⟩,⟨true,6252⟩⟩,
        ⟨⟨false,593⟩,⟨false,888⟩⟩, ⟨⟨true,231⟩,⟨false,59⟩⟩, ⟨⟨true,93⟩,⟨false,197⟩⟩,
        ⟨⟨true,161⟩,⟨false,127⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,6196173334485⟩,⟨false,6198425841108⟩⟩, [
        ⟨⟨false,6173030547815⟩,⟨false,6175296985607⟩⟩,
        ⟨⟨true,480699644951⟩,⟨true,480050987256⟩⟩,
        ⟨⟨false,46108771726⟩,⟨false,46204079966⟩⟩, ⟨⟨true,4487581554⟩,⟨true,4474681163⟩⟩,
        ⟨⟨false,459212069⟩,⟨false,460897575⟩⟩, ⟨⟨true,47697265⟩,⟨true,47481037⟩⟩,
        ⟨⟨false,5039338⟩,⟨false,5066975⟩⟩, ⟨⟨true,541637⟩,⟨true,537897⟩⟩,
        ⟨⟨false,58170⟩,⟨false,58914⟩⟩, ⟨⟨true,6563⟩,⟨true,6182⟩⟩,
        ⟨⟨false,573⟩,⟨false,914⟩⟩, ⟨⟨true,247⟩,⟨false,91⟩⟩], [
        ⟨⟨false,6196173334485⟩,⟨false,6198425841108⟩⟩,
        ⟨⟨true,482946529035⟩,⟨true,482297151753⟩⟩,
        ⟨⟨false,46339293020⟩,⟨false,46434878792⟩⟩, ⟨⟨true,4511468852⟩,⟨true,4498518175⟩⟩,
        ⟨⟨false,461742146⟩,⟨false,463435300⟩⟩, ⟨⟨true,47968474⟩,⟨true,47751183⟩⟩,
        ⟨⟨false,5068619⟩,⟨false,5096384⟩⟩, ⟨⟨true,544845⟩,⟨true,541085⟩⟩,
        ⟨⟨false,58517⟩,⟨false,59265⟩⟩, ⟨⟨true,6600⟩,⟨true,6220⟩⟩,
        ⟨⟨false,577⟩,⟨false,920⟩⟩, ⟨⟨true,247⟩,⟨false,91⟩⟩, ⟨⟨true,109⟩,⟨false,229⟩⟩,
        ⟨⟨true,177⟩,⟨false,159⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,6213435503164⟩,⟨false,6215697222105⟩⟩, [
        ⟨⟨false,6190199965839⟩,⟨false,6192475701317⟩⟩,
        ⟨⟨true,478924831172⟩,⟨true,478274441395⟩⟩,
        ⟨⟨false,46293531203⟩,⟨false,46389126363⟩⟩, ⟨⟨true,4468210846⟩,⟨true,4455267864⟩⟩,
        ⟨⟨false,461257474⟩,⟨false,462948710⟩⟩, ⟨⟨true,47479771⟩,⟨true,47262790⟩⟩,
        ⟨⟨false,5062603⟩,⟨false,5090376⟩⟩, ⟨⟨true,539151⟩,⟨true,535351⟩⟩,
        ⟨⟨false,58418⟩,⟨false,59211⟩⟩, ⟨⟨true,6559⟩,⟨true,6128⟩⟩,
        ⟨⟨false,557⟩,⟨false,946⟩⟩, ⟨⟨true,263⟩,⟨false,123⟩⟩], [
        ⟨⟨false,6213435503164⟩,⟨false,6215697222105⟩⟩,
        ⟨⟨true,481161990127⟩,⟨true,480510884453⟩⟩,
        ⟨⟨false,46525079354⟩,⟨false,46620952441⟩⟩, ⟨⟨true,4491988943⟩,⟨true,4478995576⟩⟩,
        ⟨⟨false,463799242⟩,⟨false,465498143⟩⟩, ⟨⟨true,47749721⟩,⟨true,47531671⟩⟩,
        ⟨⟨false,5092021⟩,⟨false,5119922⟩⟩, ⟨⟨true,542343⟩,⟨true,538525⟩⟩,
        ⟨⟨false,58766⟩,⟨false,59565⟩⟩, ⟨⟨true,6594⟩,⟨true,6165⟩⟩,
        ⟨⟨false,561⟩,⟨false,952⟩⟩, ⟨⟨true,263⟩,⟨false,123⟩⟩, ⟨⟨true,125⟩,⟨false,261⟩⟩,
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
        (hz : (⟨⟨true,962072674304⟩,⟨true,951500447114⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 2 bands d0 d1 θ :=
    enclose (p := 2) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,962072674304⟩,⟨true,951500447114⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA112) (ab := accB112)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z6B1
