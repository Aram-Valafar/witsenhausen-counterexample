import Discharge.CalEarly.P2Z5D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z5B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P2Z5D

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

private def midA : Iv := ⟨⟨false,14557986908661⟩,⟨false,14560067329643⟩⟩
private def halfA : Iv := ⟨⟨false,3793647679074⟩,⟨false,3793695921152⟩⟩
private def midB : Iv := ⟨⟨false,22356575223828⟩,⟨false,22358772243451⟩⟩
private def halfB : Iv := ⟨⟨false,4004940636088⟩,⟨false,4005008992660⟩⟩
private def midDiff : Iv := ⟨⟨true,7798704913809⟩,⟨true,7798588315165⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3883957805473⟩,⟨true,3883898425231⟩⟩,
    ⟨⟨false,129378046735⟩,⟨false,129378483523⟩⟩, ⟨⟨false,812389115⟩,⟨false,812487294⟩⟩,
    ⟨⟨true,15782403⟩,⟨true,15781365⟩⟩, ⟨⟨true,769511⟩,⟨true,769442⟩⟩,
    ⟨⟨false,15099⟩,⟨false,15105⟩⟩, ⟨⟨false,808⟩,⟨false,812⟩⟩, ⟨⟨true,10⟩,⟨true,8⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3883894934387⟩,⟨false,3883961328879⟩⟩,
    ⟨⟨false,131900316814⟩,⟨false,131901320352⟩⟩, ⟨⟨false,1165121875⟩,⟨false,1165219840⟩⟩,
    ⟨⟨true,13632178⟩,⟨true,13632031⟩⟩, ⟨⟨true,1033940⟩,⟨true,1033840⟩⟩,
    ⟨⟨false,11010⟩,⟨false,11015⟩⟩, ⟨⟨false,1331⟩,⟨false,1335⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1137805845520⟩,⟨false,1138126988498⟩⟩, [
        ⟨⟨false,1131702292757⟩,⟨false,1132027029286⟩⟩,
        ⟨⟨true,117044749237⟩,⟨true,116941942233⟩⟩,
        ⟨⟨false,12160703224⟩,⟨false,12179138532⟩⟩, ⟨⟨true,1275180574⟩,⟨true,1272384595⟩⟩,
        ⟨⟨false,133922754⟩,⟨false,134314314⟩⟩, ⟨⟨true,14228555⟩,⟨true,14176142⟩⟩,
        ⟨⟨false,1508719⟩,⟨false,1515556⟩⟩, ⟨⟨true,162283⟩,⟨true,161379⟩⟩,
        ⟨⟨false,17333⟩,⟨false,17473⟩⟩, ⟨⟨true,1909⟩,⟨true,1851⟩⟩,
        ⟨⟨false,179⟩,⟨false,228⟩⟩, ⟨⟨true,47⟩,⟨false,2⟩⟩], [
        ⟨⟨false,1137805845520⟩,⟨false,1138126988498⟩⟩,
        ⟨⟨true,117683449940⟩,⟨true,117580580938⟩⟩,
        ⟨⟨false,12227924089⟩,⟨false,12246414872⟩⟩, ⟨⟨true,1282307688⟩,⟨true,1279500356⟩⟩,
        ⟨⟨false,134680091⟩,⟨false,135073469⟩⟩, ⟨⟨true,14309835⟩,⟨true,14257160⟩⟩,
        ⟨⟨false,1517428⟩,⟨false,1524303⟩⟩, ⟨⟨true,163227⟩,⟨true,162319⟩⟩,
        ⟨⟨false,17433⟩,⟨false,17575⟩⟩, ⟨⟨true,1922⟩,⟨true,1861⟩⟩,
        ⟨⟨false,179⟩,⟨false,228⟩⟩, ⟨⟨true,47⟩,⟨false,2⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1926366834220⟩,⟨false,1926860293033⟩⟩, [
        ⟨⟨false,1918043983075⟩,⟨false,1918543114646⟩⟩,
        ⟨⟨true,175737222594⟩,⟨true,175572900213⟩⟩,
        ⟨⟨false,16586346669⟩,⟨false,16613444758⟩⟩, ⟨⟨true,1614153820⟩,⟨true,1610362461⟩⟩,
        ⟨⟨false,160016907⟩,⟨false,160513177⟩⟩, ⟨⟨true,16274203⟩,⟨true,16211258⟩⟩,
        ⟨⟨false,1668905⟩,⟨false,1676800⟩⟩, ⟨⟨true,175114⟩,⟨true,174082⟩⟩,
        ⟨⟨false,18325⟩,⟨false,18524⟩⟩, ⟨⟨true,2016⟩,⟨true,1908⟩⟩,
        ⟨⟨false,165⟩,⟨false,262⟩⟩, ⟨⟨true,79⟩,⟨false,18⟩⟩], [
        ⟨⟨false,1926366834220⟩,⟨false,1926860293033⟩⟩,
        ⟨⟨true,176545421894⟩,⟨true,176381026284⟩⟩,
        ⟨⟨false,16666653415⟩,⟨false,16693821916⟩⟩, ⟨⟨true,1622303884⟩,⟨true,1618498843⟩⟩,
        ⟨⟨false,160854589⟩,⟨false,161352963⟩⟩, ⟨⟨true,16361890⟩,⟨true,16298655⟩⟩,
        ⟨⟨false,1678127⟩,⟨false,1686059⟩⟩, ⟨⟨true,176101⟩,⟨true,175062⟩⟩,
        ⟨⟨false,18431⟩,⟨false,18628⟩⟩, ⟨⟨true,2030⟩,⟨true,1919⟩⟩,
        ⟨⟨false,165⟩,⟨false,262⟩⟩, ⟨⟨true,79⟩,⟨false,18⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2456895129603⟩,⟨false,2457471020121⟩⟩, [
        ⟨⟨false,2448001338534⟩,⟨false,2448583799140⟩⟩,
        ⟨⟨true,199937007133⟩,⟨true,199735881202⟩⟩,
        ⟨⟨false,17724892935⟩,⟨false,17755485506⟩⟩, ⟨⟨true,1669644444⟩,⟨true,1665588935⟩⟩,
        ⟨⟨false,162763182⟩,⟨false,163277779⟩⟩, ⟨⟨true,16414887⟩,⟨true,16350698⟩⟩,
        ⟨⟨false,1676092⟩,⟨false,1684102⟩⟩, ⟨⟨true,175520⟩,⟨true,174437⟩⟩,
        ⟨⟨false,18323⟩,⟨false,18572⟩⟩, ⟨⟨true,2048⟩,⟨true,1892⟩⟩,
        ⟨⟨false,149⟩,⟨false,294⟩⟩, ⟨⟨true,111⟩,⟨false,34⟩⟩], [
        ⟨⟨false,2456895129603⟩,⟨false,2457471020121⟩⟩,
        ⟨⟨true,200772906219⟩,⟨true,200571700988⟩⟩,
        ⟨⟨false,17806576831⟩,⟨false,17837242759⟩⟩, ⟨⟨true,1677864734⟩,⟨true,1673795246⟩⟩,
        ⟨⟨false,163604477⟩,⟨false,164121203⟩⟩, ⟨⟨true,16502766⟩,⟨true,16438283⟩⟩,
        ⟨⟨false,1685325⟩,⟨false,1693370⟩⟩, ⟨⟨true,176508⟩,⟨true,175418⟩⟩,
        ⟨⟨false,18430⟩,⟨false,18676⟩⟩, ⟨⟨true,2062⟩,⟨true,1903⟩⟩,
        ⟨⟨false,149⟩,⟨false,294⟩⟩, ⟨⟨true,111⟩,⟨false,34⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2803382902951⟩,⟨false,2803990954262⟩⟩, [
        ⟨⟨false,2794429816915⟩,⟨false,2795044602410⟩⟩,
        ⟨⟨true,205652732265⟩,⟨true,205429302873⟩⟩,
        ⟨⟨false,17842837440⟩,⟨false,17874359590⟩⟩, ⟨⟨true,1672384787⟩,⟨true,1668296172⟩⟩,
        ⟨⟨false,162828929⟩,⟨false,163344700⟩⟩, ⟨⟨true,16416601⟩,⟨true,16352336⟩⟩,
        ⟨⟨false,1676115⟩,⟨false,1684173⟩⟩, ⟨⟨true,175552⟩,⟨true,174421⟩⟩,
        ⟨⟨false,18307⟩,⟨false,18604⟩⟩, ⟨⟨true,2080⟩,⟨true,1876⟩⟩,
        ⟨⟨false,133⟩,⟨false,326⟩⟩, ⟨⟨true,143⟩,⟨false,50⟩⟩], [
        ⟨⟨false,2803382902951⟩,⟨false,2803990954262⟩⟩,
        ⟨⟨true,206489994927⟩,⟨true,206266483275⟩⟩,
        ⟨⟨false,17924554386⟩,⟨false,17956150134⟩⟩, ⟨⟨true,1680605920⟩,⟨true,1676503315⟩⟩,
        ⟨⟨false,163670247⟩,⟨false,164188145⟩⟩, ⟨⟨true,16504481⟩,⟨true,16439921⟩⟩,
        ⟨⟨false,1685348⟩,⟨false,1693441⟩⟩, ⟨⟨true,176540⟩,⟨true,175402⟩⟩,
        ⟨⟨false,18414⟩,⟨false,18708⟩⟩, ⟨⟨true,2094⟩,⟨true,1887⟩⟩,
        ⟨⟨false,133⟩,⟨false,326⟩⟩, ⟨⟨true,143⟩,⟨false,50⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,3023046995205⟩,⟨false,3023676253725⟩⟩, [
        ⟨⟨false,3014067779769⟩,⟨false,3014703889801⟩⟩,
        ⟨⟨true,202830473390⟩,⟨true,202593174545⟩⟩,
        ⟨⟨false,17894776418⟩,⟨false,17926691178⟩⟩, ⟨⟨true,1671293230⟩,⟨true,1667191978⟩⟩,
        ⟨⟨false,162853562⟩,⟨false,163369780⟩⟩, ⟨⟨true,16416037⟩,⟨true,16351717⟩⟩,
        ⟨⟨false,1676110⟩,⟨false,1684216⟩⟩, ⟨⟨true,175568⟩,⟨true,174389⟩⟩,
        ⟨⟨false,18291⟩,⟨false,18636⟩⟩, ⟨⟨true,2096⟩,⟨true,1844⟩⟩,
        ⟨⟨false,117⟩,⟨false,358⟩⟩, ⟨⟨true,159⟩,⟨false,82⟩⟩], [
        ⟨⟨false,3023046995205⟩,⟨false,3023676253725⟩⟩,
        ⟨⟨true,203667185400⟩,⟨true,203429807583⟩⟩,
        ⟨⟨false,17976505764⟩,⟨false,18008494182⟩⟩, ⟨⟨true,1679514068⟩,⟨true,1675398824⟩⟩,
        ⟨⟨false,163694887⟩,⟨false,164213230⟩⟩, ⟨⟨true,16503916⟩,⟨true,16439302⟩⟩,
        ⟨⟨false,1685343⟩,⟨false,1693484⟩⟩, ⟨⟨true,176556⟩,⟨true,175370⟩⟩,
        ⟨⟨false,18398⟩,⟨false,18740⟩⟩, ⟨⟨true,2110⟩,⟨true,1855⟩⟩,
        ⟨⟨false,117⟩,⟨false,358⟩⟩, ⟨⟨true,159⟩,⟨false,82⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩,
        ⟨⟨true,144⟩,⟨false,96⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,3158229201865⟩,⟨false,3158882497464⟩⟩, [
        ⟨⟨false,3149123425918⟩,⟨false,3149783880000⟩⟩,
        ⟨⟨true,197106812382⟩,⟨true,196860626713⟩⟩,
        ⟨⟨false,18147116486⟩,⟨false,18179706205⟩⟩, ⟨⟨true,1659758832⟩,⟨true,1655610807⟩⟩,
        ⟨⟨false,163397922⟩,⟨false,163917301⟩⟩, ⟨⟨true,16389642⟩,⟨true,16325090⟩⟩,
        ⟨⟨false,1677399⟩,⟨false,1685561⟩⟩, ⟨⟨true,175526⟩,⟨true,174299⟩⟩,
        ⟨⟨false,18275⟩,⟨false,18668⟩⟩, ⟨⟨true,2112⟩,⟨true,1812⟩⟩,
        ⟨⟨false,101⟩,⟨false,390⟩⟩, ⟨⟨true,175⟩,⟨false,114⟩⟩], [
        ⟨⟨false,3158229201865⟩,⟨false,3158882497464⟩⟩,
        ⟨⟨true,197937738111⟩,⟨true,197691481634⟩⟩,
        ⟨⟨false,18229119048⟩,⟨false,18261782262⟩⟩, ⟨⟨true,1667966426⟩,⟨true,1663804370⟩⟩,
        ⟨⟨false,164239904⟩,⟨false,164761410⟩⟩, ⟨⟨true,16477488⟩,⟨true,16412640⟩⟩,
        ⟨⟨false,1686635⟩,⟨false,1694831⟩⟩, ⟨⟨true,176514⟩,⟨true,175280⟩⟩,
        ⟨⟨false,18382⟩,⟨false,18772⟩⟩, ⟨⟨true,2126⟩,⟨true,1823⟩⟩,
        ⟨⟨false,101⟩,⟨false,390⟩⟩, ⟨⟨true,175⟩,⟨false,114⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩,
        ⟨⟨true,160⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,3238987246505⟩,⟨false,3239661575024⟩⟩, [
        ⟨⟨false,3229668626308⟩,⟨false,3230350411325⟩⟩,
        ⟨⟨true,191300534027⟩,⟨true,191048529651⟩⟩,
        ⟨⟨false,18571538214⟩,⟨false,18604881700⟩⟩, ⟨⟨true,1628306673⟩,⟨true,1624081488⟩⟩,
        ⟨⟨false,165759410⟩,⟨false,166286640⟩⟩, ⟨⟨true,16210127⟩,⟨true,16144769⟩⟩,
        ⟨⟨false,1691191⟩,⟨false,1699463⟩⟩, ⟨⟨true,174476⟩,⟨true,173194⟩⟩,
        ⟨⟨false,18335⟩,⟨false,18777⟩⟩, ⟨⟨true,2127⟩,⟨true,1779⟩⟩, ⟨⟨false,85⟩,⟨false,422⟩⟩,
        ⟨⟨true,191⟩,⟨false,146⟩⟩], [
        ⟨⟨false,3238987246505⟩,⟨false,3239661575024⟩⟩,
        ⟨⟨true,192115687524⟩,⟨true,191863621061⟩⟩,
        ⟨⟨false,18654725215⟩,⟨false,18688142197⟩⟩, ⟨⟨true,1636424207⟩,⟨true,1632184923⟩⟩,
        ⟨⟨false,166608319⟩,⟨false,167137691⟩⟩, ⟨⟨true,16297435⟩,⟨true,16231778⟩⟩,
        ⟨⟨false,1700469⟩,⟨false,1708775⟩⟩, ⟨⟨true,175460⟩,⟨true,174172⟩⟩,
        ⟨⟨false,18442⟩,⟨false,18881⟩⟩, ⟨⟨true,2141⟩,⟨true,1790⟩⟩, ⟨⟨false,85⟩,⟨false,422⟩⟩,
        ⟨⟨true,191⟩,⟨false,146⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩, ⟨⟨true,176⟩,⟨false,160⟩⟩,
        ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,3285820875614⟩,⟨false,3286511335484⟩⟩, [
        ⟨⟨false,3276257432683⟩,⟨false,3276955562864⟩⟩,
        ⟨⟨true,186550114721⟩,⟨true,186294260001⟩⟩,
        ⟨⟨false,19059312795⟩,⟨false,19093336461⟩⟩, ⟨⟨true,1577867435⟩,⟨true,1573545312⟩⟩,
        ⟨⟨false,171011536⟩,⟨false,171551470⟩⟩, ⟨⟨true,15659559⟩,⟨true,15592497⟩⟩,
        ⟨⟨false,1749274⟩,⟨false,1757790⟩⟩, ⟨⟨true,168331⟩,⟨true,166976⟩⟩,
        ⟨⟨false,18972⟩,⟨false,19465⟩⟩, ⟨⟨true,2080⟩,⟨true,1684⟩⟩, ⟨⟨false,70⟩,⟨false,455⟩⟩,
        ⟨⟨true,207⟩,⟨false,178⟩⟩], [
        ⟨⟨false,3285820875614⟩,⟨false,3286511335484⟩⟩,
        ⟨⟨true,187339952314⟩,⟨true,187084041517⟩⟩,
        ⟨⟨false,19145135996⟩,⟨false,19179233812⟩⟩, ⟨⟨true,1585708572⟩,⟨true,1581372175⟩⟩,
        ⟨⟨false,171889612⟩,⟨false,172431727⟩⟩, ⟨⟨true,15743771⟩,⟨true,15676402⟩⟩,
        ⟨⟨false,1758884⟩,⟨false,1767435⟩⟩, ⟨⟨true,169278⟩,⟨true,167919⟩⟩,
        ⟨⟨false,19083⟩,⟨false,19570⟩⟩, ⟨⟨true,2094⟩,⟨true,1694⟩⟩, ⟨⟨false,70⟩,⟨false,455⟩⟩,
        ⟨⟨true,207⟩,⟨false,178⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩, ⟨⟨true,192⟩,⟨false,192⟩⟩,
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
    ⟨true, ⟨⟨false,3041341616492⟩,⟨false,3042625589690⟩⟩, [
        ⟨⟨false,3024220818130⟩,⟨false,3025512767557⟩⟩,
        ⟨⟨true,320532028102⟩,⟨true,320172963406⟩⟩,
        ⟨⟨false,34103133505⟩,⟨false,34166549135⟩⟩, ⟨⟨true,3663493273⟩,⟨true,3653841410⟩⟩,
        ⟨⟨false,393681778⟩,⟨false,395047043⟩⟩, ⟨⟨true,42829825⟩,⟨true,42644756⟩⟩,
        ⟨⟨false,4642879⟩,⟨false,4667314⟩⟩, ⟨⟨true,511088⟩,⟨true,507898⟩⟩,
        ⟨⟨false,55797⟩,⟨false,56234⟩⟩, ⟨⟨true,6230⟩,⟨true,6139⟩⟩,
        ⟨⟨false,659⟩,⟨false,710⟩⟩, ⟨⟨true,102⟩,⟨true,53⟩⟩], [
        ⟨⟨false,3041341616492⟩,⟨false,3042625589690⟩⟩,
        ⟨⟨true,322367004588⟩,⟨true,322007357968⟩⟩,
        ⟨⟨false,34300785730⟩,⟨false,34364427106⟩⟩, ⟨⟨true,3684947220⟩,⟨true,3675252335⟩⟩,
        ⟨⟨false,396012937⟩,⟨false,397385005⟩⟩, ⟨⟨true,43085841⟩,⟨true,42899781⟩⟩,
        ⟨⟨false,4670904⟩,⟨false,4695476⟩⟩, ⟨⟨true,514200⟩,⟨true,510990⟩⟩,
        ⟨⟨false,56137⟩,⟨false,56580⟩⟩, ⟨⟨true,6267⟩,⟨true,6178⟩⟩,
        ⟨⟨false,661⟩,⟨false,717⟩⟩, ⟨⟨true,102⟩,⟨true,53⟩⟩, ⟨⟨true,13⟩,⟨false,37⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,4646016277521⟩,⟨false,4647863594366⟩⟩, [
        ⟨⟨false,4624109069995⟩,⟨false,4625968276725⟩⟩,
        ⟨⟨true,443533343779⟩,⟨true,443012295929⟩⟩,
        ⟨⟨false,43645854325⟩,⟨false,43731799661⟩⟩, ⟨⟨true,4415639364⟩,⟨true,4403378458⟩⟩,
        ⟨⟨false,453160864⟩,⟨false,454804453⟩⟩, ⟨⟨true,47622881⟩,⟨true,47409401⟩⟩,
        ⟨⟨false,5027842⟩,⟨false,5055126⟩⟩, ⟨⟨true,542729⟩,⟨true,539231⟩⟩,
        ⟨⟨false,58347⟩,⟨false,58851⟩⟩, ⟨⟨true,6469⟩,⟨true,6328⟩⟩,
        ⟨⟨false,654⟩,⟨false,755⟩⟩, ⟨⟨true,134⟩,⟨true,37⟩⟩], [
        ⟨⟨false,4646016277521⟩,⟨false,4647863594366⟩⟩,
        ⟨⟨true,445744397352⟩,⟨true,445222650411⟩⟩,
        ⟨⟨false,43873341432⟩,⟨false,43959557620⟩⟩, ⟨⟨true,4439490001⟩,⟨true,4427179416⟩⟩,
        ⟨⟨false,455685142⟩,⟨false,457336328⟩⟩, ⟨⟨true,47894710⟩,⟨true,47680154⟩⟩,
        ⟨⟨false,5057158⟩,⟨false,5084585⟩⟩, ⟨⟨true,545950⟩,⟨true,542428⟩⟩,
        ⟨⟨false,58698⟩,⟨false,59206⟩⟩, ⟨⟨true,6506⟩,⟨true,6368⟩⟩,
        ⟨⟨false,657⟩,⟨false,762⟩⟩, ⟨⟨true,134⟩,⟨true,37⟩⟩, ⟨⟨true,29⟩,⟨false,69⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,5465125919308⟩,⟨false,5467203150240⟩⟩, [
        ⟨⟨false,5442267084045⟩,⟨false,5444357585032⟩⟩,
        ⟨⟨true,482399420966⟩,⟨true,481806343304⟩⟩,
        ⟨⟨false,45543085695⟩,⟨false,45635859230⟩⟩, ⟨⟨true,4511481949⟩,⟨true,4498696509⟩⟩,
        ⟨⟨false,458060701⟩,⟨false,459741421⟩⟩, ⟨⟨true,47882177⟩,⟨true,47666142⟩⟩,
        ⟨⟨false,5041495⟩,⟨false,5068982⟩⟩, ⟨⟨true,543500⟩,⟨true,539946⟩⟩,
        ⟨⟨false,58366⟩,⟨false,58919⟩⟩, ⟨⟨true,6501⟩,⟨true,6312⟩⟩,
        ⟨⟨false,638⟩,⟨false,787⟩⟩, ⟨⟨true,166⟩,⟨true,21⟩⟩], [
        ⟨⟨false,5465125919308⟩,⟨false,5467203150240⟩⟩,
        ⟨⟨true,484658309190⟩,⟨true,484064507825⟩⟩,
        ⟨⟨false,45773030509⟩,⟨false,45866081307⟩⟩, ⟨⟨true,4535462001⟩,⟨true,4522626256⟩⟩,
        ⟨⟨false,460591836⟩,⟨false,462280207⟩⟩, ⟨⟨true,48154381⟩,⟨true,47937266⟩⟩,
        ⟨⟨false,5070832⟩,⟨false,5098458⟩⟩, ⟨⟨true,546723⟩,⟨true,543143⟩⟩,
        ⟨⟨false,58717⟩,⟨false,59274⟩⟩, ⟨⟨true,6538⟩,⟨true,6352⟩⟩,
        ⟨⟨false,641⟩,⟨false,794⟩⟩, ⟨⟨true,166⟩,⟨true,21⟩⟩, ⟨⟨true,45⟩,⟨false,101⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,5869636838068⟩,⟨false,5871799438591⟩⟩, [
        ⟨⟨false,5846699098920⟩,⟨false,5848875183817⟩⟩,
        ⟨⟨true,489622941328⟩,⟨true,488997913471⟩⟩,
        ⟨⟨false,45699971244⟩,⟨false,45794112815⟩⟩, ⟨⟨true,4515290429⟩,⟨true,4502454538⟩⟩,
        ⟨⟨false,458155542⟩,⟨false,459838088⟩⟩, ⟨⟨true,47884736⟩,⟨true,47668601⟩⟩,
        ⟨⟨false,5041542⟩,⟨false,5069077⟩⟩, ⟨⟨true,543532⟩,⟨true,539930⟩⟩,
        ⟨⟨false,58350⟩,⟨false,58951⟩⟩, ⟨⟨true,6533⟩,⟨true,6296⟩⟩,
        ⟨⟨false,622⟩,⟨false,819⟩⟩, ⟨⟨true,198⟩,⟨true,5⟩⟩], [
        ⟨⟨false,5869636838068⟩,⟨false,5871799438591⟩⟩,
        ⟨⟨true,491883723860⟩,⟨true,491257967538⟩⟩,
        ⟨⟨false,45929963753⟩,⟨false,46024382967⟩⟩, ⟨⟨true,4539271745⟩,⟨true,4526385529⟩⟩,
        ⟨⟨false,460686710⟩,⟨false,462376908⟩⟩, ⟨⟨true,48156941⟩,⟨true,47939726⟩⟩,
        ⟨⟨false,5070879⟩,⟨false,5098553⟩⟩, ⟨⟨true,546755⟩,⟨true,543127⟩⟩,
        ⟨⟨false,58701⟩,⟨false,59306⟩⟩, ⟨⟨true,6570⟩,⟨true,6336⟩⟩,
        ⟨⟨false,625⟩,⟨false,826⟩⟩, ⟨⟨true,198⟩,⟨true,5⟩⟩, ⟨⟨true,61⟩,⟨false,133⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,6062893841811⟩,⟨false,6065098414451⟩⟩, [
        ⟨⟨false,6039934868901⟩,⟨false,6042153045950⟩⟩,
        ⟨⟨true,487295290139⟩,⟨true,486655878170⟩⟩,
        ⟨⟨false,45742137089⟩,⟨false,45836632007⟩⟩, ⟨⟨true,4514410656⟩,⟨true,4501563834⟩⟩,
        ⟨⟨false,458175353⟩,⟨false,459858284⟩⟩, ⟨⟨true,47884288⟩,⟨true,47668100⟩⟩,
        ⟨⟨false,5041534⟩,⟨false,5069117⟩⟩, ⟨⟨true,543549⟩,⟨true,539899⟩⟩,
        ⟨⟨false,58334⟩,⟨false,58983⟩⟩, ⟨⟨true,6550⟩,⟨true,6265⟩⟩,
        ⟨⟨false,606⟩,⟨false,851⟩⟩, ⟨⟨true,215⟩,⟨false,26⟩⟩], [
        ⟨⟨false,6062893841811⟩,⟨false,6065098414451⟩⟩,
        ⟨⟨true,489555628660⟩,⟨true,488915490898⟩⟩,
        ⟨⟨false,45972139595⟩,⟨false,46066912164⟩⟩, ⟨⟨true,4538391734⟩,⟨true,4525494587⟩⟩,
        ⟨⟨false,460706525⟩,⟨false,462397109⟩⟩, ⟨⟨true,48156493⟩,⟨true,47939225⟩⟩,
        ⟨⟨false,5070871⟩,⟨false,5098593⟩⟩, ⟨⟨true,546772⟩,⟨true,543096⟩⟩,
        ⟨⟨false,58685⟩,⟨false,59338⟩⟩, ⟨⟨true,6587⟩,⟨true,6305⟩⟩,
        ⟨⟨false,609⟩,⟨false,858⟩⟩, ⟨⟨true,215⟩,⟨false,26⟩⟩, ⟨⟨true,77⟩,⟨false,165⟩⟩,
        ⟨⟨true,145⟩,⟨false,95⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,6152214565144⟩,⟨false,6154447784688⟩⟩, [
        ⟨⟨false,6129172475120⟩,⟨false,6131419537030⟩⟩,
        ⟨⟨true,483528162971⟩,⟨true,482882097791⟩⟩,
        ⟨⟨false,45907782459⟩,⟨false,46002799761⟩⟩, ⟨⟨true,4506843116⟩,⟨true,4493962957⟩⟩,
        ⟨⟨false,458533043⟩,⟨false,460218191⟩⟩, ⟨⟨true,47866887⟩,⟨true,47650528⟩⟩,
        ⟨⟨false,5042380⟩,⟨false,5070019⟩⟩, ⟨⟨true,543527⟩,⟨true,539829⟩⟩,
        ⟨⟨false,58318⟩,⟨false,59015⟩⟩, ⟨⟨true,6566⟩,⟨true,6233⟩⟩,
        ⟨⟨false,590⟩,⟨false,883⟩⟩, ⟨⟨true,231⟩,⟨false,58⟩⟩], [
        ⟨⟨false,6152214565144⟩,⟨false,6154447784688⟩⟩,
        ⟨⟨true,485784704666⟩,⟨true,485137918778⟩⟩,
        ⟨⟨false,46137964522⟩,⟨false,46233259378⟩⟩, ⟨⟨true,4530815448⟩,⟨true,4517884958⟩⟩,
        ⟨⟨false,461064651⟩,⟨false,462757454⟩⟩, ⟨⟨true,48139069⟩,⟨true,47921628⟩⟩,
        ⟨⟨false,5071719⟩,⟨false,5099496⟩⟩, ⟨⟨true,546750⟩,⟨true,543026⟩⟩,
        ⟨⟨false,58669⟩,⟨false,59370⟩⟩, ⟨⟨true,6603⟩,⟨true,6273⟩⟩,
        ⟨⟨false,593⟩,⟨false,890⟩⟩, ⟨⟨true,231⟩,⟨false,58⟩⟩, ⟨⟨true,93⟩,⟨false,197⟩⟩,
        ⟨⟨true,161⟩,⟨false,127⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,6192153994351⟩,⟨false,6194404234612⟩⟩, [
        ⟨⟨false,6169004983524⟩,⟨false,6171269234498⟩⟩,
        ⟨⟨true,480634677504⟩,⟨true,479985429257⟩⟩,
        ⟨⟨false,46120936904⟩,⟨false,46216387090⟩⟩, ⟨⟨true,4490917848⟩,⟨true,4477992201⟩⟩,
        ⟨⟨false,459739288⟩,⟨false,461428827⟩⟩, ⟨⟨true,47774337⟩,⟨true,47557516⟩⟩,
        ⟨⟨false,5049551⟩,⟨false,5077273⟩⟩, ⟨⟨true,542986⟩,⟨true,539238⟩⟩,
        ⟨⟨false,58338⟩,⟨false,59083⟩⟩, ⟨⟨true,6582⟩,⟨true,6201⟩⟩,
        ⟨⟨false,574⟩,⟨false,915⟩⟩, ⟨⟨true,247⟩,⟨false,90⟩⟩], [
        ⟨⟨false,6192153994351⟩,⟨false,6194404234612⟩⟩,
        ⟨⟨true,482883231095⟩,⟨true,482233267123⟩⟩,
        ⟨⟨false,46351724032⟩,⟨false,46447451886⟩⟩, ⟨⟨true,4514843734⟩,⟨true,4501867724⟩⟩,
        ⟨⟨false,462274505⟩,⟨false,463971704⟩⟩, ⟨⟨true,48046236⟩,⟨true,47828335⟩⟩,
        ⟨⟨false,5078914⟩,⟨false,5106772⟩⟩, ⟨⟨true,546207⟩,⟨true,542431⟩⟩,
        ⟨⟨false,58689⟩,⟨false,59438⟩⟩, ⟨⟨true,6619⟩,⟨true,6241⟩⟩,
        ⟨⟨false,577⟩,⟨false,922⟩⟩, ⟨⟨true,247⟩,⟨false,90⟩⟩, ⟨⟨true,109⟩,⟨false,229⟩⟩,
        ⟨⟨true,177⟩,⟨false,159⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,6209431617922⟩,⟨false,6211691076096⟩⟩, [
        ⟨⟨false,6186189872349⟩,⟨false,6188463426947⟩⟩,
        ⟨⟨true,478859223881⟩,⟨true,478208239870⟩⟩,
        ⟨⟨false,46305664505⟩,⟨false,46401402286⟩⟩, ⟨⟨true,4471560658⟩,⟨true,4458592335⟩⟩,
        ⟨⟨false,461782204⟩,⟨false,463477483⟩⟩, ⟨⟨true,47557220⟩,⟨true,47339646⟩⟩,
        ⟨⟨false,5072767⟩,⟨false,5100622⟩⟩, ⟨⟨true,540508⟩,⟨true,536701⟩⟩,
        ⟨⟨false,58585⟩,⟨false,59379⟩⟩, ⟨⟨true,6578⟩,⟨true,6149⟩⟩,
        ⟨⟨false,558⟩,⟨false,947⟩⟩, ⟨⟨true,263⟩,⟨false,122⟩⟩], [
        ⟨⟨false,6209431617922⟩,⟨false,6211691076096⟩⟩,
        ⟨⟨true,481098059119⟩,⟨true,480446363093⟩⟩,
        ⟨⟨false,46537477246⟩,⟨false,46633493089⟩⟩, ⟨⟨true,4495377532⟩,⟨true,4482358751⟩⟩,
        ⟨⟨false,464329089⟩,⟨false,466032043⟩⟩, ⟨⟨true,47827863⟩,⟨true,47609204⟩⟩,
        ⟨⟨false,5102266⟩,⟨false,5130256⟩⟩, ⟨⟨true,543713⟩,⟨true,539877⟩⟩,
        ⟨⟨false,58938⟩,⟨false,59736⟩⟩, ⟨⟨true,6615⟩,⟨true,6186⟩⟩,
        ⟨⟨false,561⟩,⟨false,954⟩⟩, ⟨⟨true,263⟩,⟨false,122⟩⟩, ⟨⟨true,125⟩,⟨false,261⟩⟩,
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
        (hz : (⟨⟨true,993789355874⟩,⟨true,983217128684⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 2 bands d0 d1 θ :=
    enclose (p := 2) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,993789355874⟩,⟨true,983217128684⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA112) (ab := accB112)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z5B0
