import Discharge.CalEarly.P2Z7D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z7B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P2Z7D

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

private def midA : Iv := ⟨⟨false,14568365202712⟩,⟨false,14570445494164⟩⟩
private def halfA : Iv := ⟨⟨false,3793883225921⟩,⟨false,3793931437123⟩⟩
private def midB : Iv := ⟨⟨false,22367526396064⟩,⟨false,22369723230907⟩⟩
private def halfB : Iv := ⟨⟨false,4005277967425⟩,⟨false,4005346299624⟩⟩
private def midDiff : Iv := ⟨⟨true,7799277736744⟩,⟨true,7799161193350⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3884254684098⟩,⟨true,3884195310422⟩⟩,
    ⟨⟨false,129380100896⟩,⟨false,129380536973⟩⟩, ⟨⟨false,812879944⟩,⟨false,812978110⟩⟩,
    ⟨⟨true,15777247⟩,⟨true,15776210⟩⟩, ⟨⟨true,769830⟩,⟨true,769761⟩⟩,
    ⟨⟨false,15090⟩,⟨false,15096⟩⟩, ⟨⟨false,809⟩,⟨false,813⟩⟩, ⟨⟨true,10⟩,⟨true,8⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3884191975837⟩,⟨false,3884258051243⟩⟩,
    ⟨⟨false,131905192288⟩,⟨false,131906195051⟩⟩, ⟨⟨false,1165609465⟩,⟨false,1165707417⟩⟩,
    ⟨⟨true,13631475⟩,⟨true,13631329⟩⟩, ⟨⟨true,1034399⟩,⟨true,1034300⟩⟩,
    ⟨⟨false,11006⟩,⟨false,11011⟩⟩, ⟨⟨false,1332⟩,⟨false,1336⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1139202036560⟩,⟨false,1139523666951⟩⟩, [
        ⟨⟨false,1133084409036⟩,⟨false,1133409636545⟩⟩,
        ⟨⟨true,117251402761⟩,⟨true,117148442156⟩⟩,
        ⟨⟨false,12188718705⟩,⟨false,12207189137⟩⟩, ⟨⟨true,1278794908⟩,⟨true,1275992286⟩⟩,
        ⟨⟨false,134372870⟩,⟨false,134765548⟩⟩, ⟨⟨true,14283749⟩,⟨true,14231164⟩⟩,
        ⟨⟨false,1515352⟩,⟨false,1522217⟩⟩, ⟨⟨true,163075⟩,⟨true,162170⟩⟩,
        ⟨⟨false,17426⟩,⟨false,17569⟩⟩, ⟨⟨true,1921⟩,⟨true,1862⟩⟩,
        ⟨⟨false,179⟩,⟨false,228⟩⟩, ⟨⟨true,48⟩,⟨false,2⟩⟩], [
        ⟨⟨false,1139202036560⟩,⟨false,1139523666951⟩⟩,
        ⟨⟨true,117891916069⟩,⟨true,117788893069⟩⟩,
        ⟨⟨false,12256165651⟩,⟨false,12274691737⟩⟩, ⟨⟨true,1285949693⟩,⟨true,1283135680⟩⟩,
        ⟨⟨false,135133537⟩,⟨false,135528048⟩⟩, ⟨⟨true,14365427⟩,⟨true,14312580⟩⟩,
        ⟨⟨false,1524107⟩,⟨false,1531008⟩⟩, ⟨⟨true,164028⟩,⟨true,163118⟩⟩,
        ⟨⟨false,17528⟩,⟨false,17672⟩⟩, ⟨⟨true,1931⟩,⟨true,1874⟩⟩,
        ⟨⟨false,180⟩,⟨false,231⟩⟩, ⟨⟨true,48⟩,⟨false,2⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1928460670488⟩,⟨false,1928954839593⟩⟩, [
        ⟨⟨false,1920118486584⟩,⟨false,1920618334275⟩⟩,
        ⟨⟨true,176039709887⟩,⟨true,175875164350⟩⟩,
        ⟨⟨false,16624843556⟩,⟨false,16651991766⟩⟩, ⟨⟨true,1618813870⟩,⟨true,1615013501⟩⟩,
        ⟨⟨false,160565951⟩,⟨false,161063661⟩⟩, ⟨⟨true,16338556⟩,⟨true,16275405⟩⟩,
        ⟨⟨false,1676368⟩,⟨false,1684292⟩⟩, ⟨⟨true,175981⟩,⟨true,174945⟩⟩,
        ⟨⟨false,18428⟩,⟨false,18627⟩⟩, ⟨⟨true,2028⟩,⟨true,1920⟩⟩,
        ⟨⟨false,165⟩,⟨false,262⟩⟩, ⟨⟨true,80⟩,⟨false,18⟩⟩], [
        ⟨⟨false,1928460670488⟩,⟨false,1928954839593⟩⟩,
        ⟨⟨true,176850245247⟩,⟨true,176685625996⟩⟩,
        ⟨⟨false,16705426009⟩,⟨false,16732644860⟩⟩, ⟨⟨true,1626996194⟩,⟨true,1623182090⟩⟩,
        ⟨⟨false,161407381⟩,⟨false,161907201⟩⟩, ⟨⟨true,16426683⟩,⟨true,16363236⟩⟩,
        ⟨⟨false,1685636⟩,⟨false,1693600⟩⟩, ⟨⟨true,176975⟩,⟨true,175935⟩⟩,
        ⟨⟨false,18534⟩,⟨false,18731⟩⟩, ⟨⟨true,2039⟩,⟨true,1932⟩⟩,
        ⟨⟨false,166⟩,⟨false,265⟩⟩, ⟨⟨true,80⟩,⟨false,18⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2459274792909⟩,⟨false,2459851489437⟩⟩, [
        ⟨⟨false,2450360008625⟩,⟨false,2450943282330⟩⟩,
        ⟨⟨true,200282095028⟩,⟨true,200080718815⟩⟩,
        ⟨⟨false,17766702922⟩,⟨false,17797351757⟩⟩, ⟨⟨true,1674525945⟩,⟨true,1670460691⟩⟩,
        ⟨⟨false,163326061⟩,⟨false,163842169⟩⟩, ⟨⟨true,16480092⟩,⟨true,16415688⟩⟩,
        ⟨⟨false,1683606⟩,⟨false,1691646⟩⟩, ⟨⟨true,176388⟩,⟨true,175303⟩⟩,
        ⟨⟨false,18427⟩,⟨false,18675⟩⟩, ⟨⟨true,2060⟩,⟨true,1904⟩⟩,
        ⟨⟨false,149⟩,⟨false,294⟩⟩, ⟨⟨true,112⟩,⟨false,34⟩⟩], [
        ⟨⟨false,2459274792909⟩,⟨false,2459851489437⟩⟩,
        ⟨⟨true,201120440829⟩,⟨true,200918984817⟩⟩,
        ⟨⟨false,17848669460⟩,⟨false,17879391894⟩⟩, ⟨⟨true,1682778917⟩,⟨true,1678699635⟩⟩,
        ⟨⟨false,164171130⟩,⟨false,164689372⟩⟩, ⟨⟨true,16568412⟩,⟨true,16503711⟩⟩,
        ⟨⟨false,1692882⟩,⟨false,1700964⟩⟩, ⟨⟨true,177384⟩,⟨true,176293⟩⟩,
        ⟨⟨false,18534⟩,⟨false,18779⟩⟩, ⟨⟨true,2071⟩,⟨true,1916⟩⟩,
        ⟨⟨false,150⟩,⟨false,297⟩⟩, ⟨⟨true,112⟩,⟨false,34⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2805828139750⟩,⟨false,2806437039291⟩⟩, [
        ⟨⟨false,2796853731398⟩,⟨false,2797469373014⟩⟩,
        ⟨⟨true,206018137090⟩,⟨true,205794450479⟩⟩,
        ⟨⟨false,17885303326⟩,⟨false,17916884424⟩⟩, ⟨⟨true,1677286649⟩,⟨true,1673188125⟩⟩,
        ⟨⟨false,163392422⟩,⟨false,163909711⟩⟩, ⟨⟨true,16481827⟩,⟨true,16417343⟩⟩,
        ⟨⟨false,1683629⟩,⟨false,1691717⟩⟩, ⟨⟨true,176420⟩,⟨true,175287⟩⟩,
        ⟨⟨false,18411⟩,⟨false,18707⟩⟩, ⟨⟨true,2092⟩,⟨true,1888⟩⟩,
        ⟨⟨false,133⟩,⟨false,326⟩⟩, ⟨⟨true,144⟩,⟨false,50⟩⟩], [
        ⟨⟨false,2805828139750⟩,⟨false,2806437039291⟩⟩,
        ⟨⟨true,206857856616⟩,⟨true,206634087233⟩⟩,
        ⟨⟨false,17967303221⟩,⟨false,17998958166⟩⟩, ⟨⟨true,1685540473⟩,⟨true,1681427914⟩⟩,
        ⟨⟨false,164237512⟩,⟨false,164756937⟩⟩, ⟨⟨true,16570147⟩,⟨true,16505366⟩⟩,
        ⟨⟨false,1692905⟩,⟨false,1701035⟩⟩, ⟨⟨true,177416⟩,⟨true,176277⟩⟩,
        ⟨⟨false,18518⟩,⟨false,18811⟩⟩, ⟨⟨true,2103⟩,⟨true,1900⟩⟩,
        ⟨⟨false,134⟩,⟨false,329⟩⟩, ⟨⟨true,144⟩,⟨false,50⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,3025456248919⟩,⟨false,3026086375960⟩⟩, [
        ⟨⟨false,3016455871162⟩,⟨false,3017092856826⟩⟩,
        ⟨⟨true,203208434026⟩,⟨true,202970879950⟩⟩,
        ⟨⟨false,17936923787⟩,⟨false,17968896240⟩⟩, ⟨⟨true,1676203801⟩,⟨true,1672092698⟩⟩,
        ⟨⟨false,163416814⟩,⟨false,163934546⟩⟩, ⟨⟨true,16481272⟩,⟨true,16416731⟩⟩,
        ⟨⟨false,1683624⟩,⟨false,1691760⟩⟩, ⟨⟨true,176436⟩,⟨true,175255⟩⟩,
        ⟨⟨false,18395⟩,⟨false,18739⟩⟩, ⟨⟨true,2108⟩,⟨true,1856⟩⟩,
        ⟨⟨false,117⟩,⟨false,358⟩⟩, ⟨⟨true,160⟩,⟨false,82⟩⟩], [
        ⟨⟨false,3025456248919⟩,⟨false,3026086375960⟩⟩,
        ⟨⟨true,204047607282⟩,⟨true,203809973701⟩⟩,
        ⟨⟨false,18018935959⟩,⟨false,18050982324⟩⟩, ⟨⟨true,1684457334⟩,⟨true,1680332195⟩⟩,
        ⟨⟨false,164261911⟩,⟨false,164781778⟩⟩, ⟨⟨true,16569592⟩,⟨true,16504753⟩⟩,
        ⟨⟨false,1692900⟩,⟨false,1701078⟩⟩, ⟨⟨true,177432⟩,⟨true,176245⟩⟩,
        ⟨⟨false,18502⟩,⟨false,18843⟩⟩, ⟨⟨true,2119⟩,⟨true,1868⟩⟩,
        ⟨⟨false,118⟩,⟨false,361⟩⟩, ⟨⟨true,160⟩,⟨false,82⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩,
        ⟨⟨true,144⟩,⟨false,96⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,3160568103300⟩,⟨false,3161222270656⟩⟩, [
        ⟨⟨false,3151441542926⟩,⟨false,3152102875302⟩⟩,
        ⟨⟨true,197495097792⟩,⟨true,197248662283⟩⟩,
        ⟨⟨false,18188509985⟩,⟨false,18221156089⟩⟩, ⟨⟨true,1664716535⟩,⟨true,1660558797⟩⟩,
        ⟨⟨false,163958387⟩,⟨false,164479267⟩⟩, ⟨⟨true,16455039⟩,⟨true,16390267⟩⟩,
        ⟨⟨false,1684902⟩,⟨false,1693097⟩⟩, ⟨⟨true,176394⟩,⟨true,175165⟩⟩,
        ⟨⟨false,18379⟩,⟨false,18771⟩⟩, ⟨⟨true,2124⟩,⟨true,1824⟩⟩,
        ⟨⟨false,101⟩,⟨false,390⟩⟩, ⟨⟨true,176⟩,⟨false,114⟩⟩], [
        ⟨⟨false,3160568103300⟩,⟨false,3161222270656⟩⟩,
        ⟨⟨true,198328508401⟩,⟨true,198082001527⟩⟩,
        ⟨⟨false,18270793970⟩,⟨false,18303513835⟩⟩, ⟨⟨true,1672956903⟩,⟨true,1668785094⟩⟩,
        ⟨⟨false,164804137⟩,⟨false,165327155⟩⟩, ⟨⟨true,16543327⟩,⟨true,16478255⟩⟩,
        ⟨⟨false,1694181⟩,⟨false,1702417⟩⟩, ⟨⟨true,177390⟩,⟨true,176155⟩⟩,
        ⟨⟨false,18486⟩,⟨false,18875⟩⟩, ⟨⟨true,2135⟩,⟨true,1836⟩⟩,
        ⟨⟨false,102⟩,⟨false,393⟩⟩, ⟨⟨true,176⟩,⟨false,114⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩,
        ⟨⟨true,160⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,3241255033206⟩,⟨false,3241930225018⟩⟩, [
        ⟨⟨false,3231916128456⟩,⟨false,3232598782831⟩⟩,
        ⟨⟨true,191698242957⟩,⟨true,191445994905⟩⟩,
        ⟨⟨false,18611935313⟩,⟨false,18645333855⟩⟩, ⟨⟨true,1633360357⟩,⟨true,1629125646⟩⟩,
        ⟨⟨false,166311054⟩,⟨false,166839758⟩⟩, ⟨⟨true,16276315⟩,⟨true,16210740⟩⟩,
        ⟨⟨false,1698624⟩,⟨false,1706928⟩⟩, ⟨⟨true,175349⟩,⟨true,174067⟩⟩,
        ⟨⟨false,18439⟩,⟨false,18879⟩⟩, ⟨⟨true,2139⟩,⟨true,1791⟩⟩, ⟨⟨false,85⟩,⟨false,422⟩⟩,
        ⟨⟨true,192⟩,⟨false,146⟩⟩], [
        ⟨⟨false,3241255033206⟩,⟨false,3241930225018⟩⟩,
        ⟨⟨true,192515929476⟩,⟨true,192263618770⟩⟩,
        ⟨⟨false,18695399311⟩,⟨false,18728871610⟩⟩, ⟨⟨true,1641511060⟩,⟨true,1637262215⟩⟩,
        ⟨⟨false,167163693⟩,⟨false,167694551⟩⟩, ⟨⟨true,16364069⟩,⟨true,16298191⟩⟩,
        ⟨⟨false,1707946⟩,⟨false,1716289⟩⟩, ⟨⟨true,176343⟩,⟨true,175053⟩⟩,
        ⟨⟨false,18546⟩,⟨false,18983⟩⟩, ⟨⟨true,2150⟩,⟨true,1803⟩⟩, ⟨⟨false,86⟩,⟨false,425⟩⟩,
        ⟨⟨true,192⟩,⟨false,146⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩, ⟨⟨true,176⟩,⟨false,160⟩⟩,
        ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,3288030387266⟩,⟨false,3288721696561⟩⟩, [
        ⟨⟨false,3278447216199⟩,⟨false,3279146201497⟩⟩,
        ⟨⟨true,186956177591⟩,⟨true,186700084928⟩⟩,
        ⟨⟨false,19098602398⟩,⟨false,19132679821⟩⟩, ⟨⟨true,1583061072⟩,⟨true,1578729655⟩⟩,
        ⟨⟨false,171546001⟩,⟨false,172087370⟩⟩, ⟨⟨true,15727819⟩,⟨true,15660547⟩⟩,
        ⟨⟨false,1756461⟩,⟨false,1765007⟩⟩, ⟨⟨true,169231⟩,⟨true,167877⟩⟩,
        ⟨⟨false,19072⟩,⟨false,19563⟩⟩, ⟨⟨true,2092⟩,⟨true,1696⟩⟩, ⟨⟨false,70⟩,⟨false,455⟩⟩,
        ⟨⟨true,208⟩,⟨false,178⟩⟩], [
        ⟨⟨false,3288030387266⟩,⟨false,3288721696561⟩⟩,
        ⟨⟨true,187748618505⟩,⟨true,187492469184⟩⟩,
        ⟨⟨false,19184693970⟩,⟨false,19218845792⟩⟩, ⟨⟨true,1590936422⟩,⟨true,1586590689⟩⟩,
        ⟨⟨false,172427681⟩,⟨false,172971242⟩⟩, ⟨⟨true,15812490⟩,⟨true,15744906⟩⟩,
        ⟨⟨false,1766112⟩,⟨false,1774702⟩⟩, ⟨⟨true,170191⟩,⟨true,168827⟩⟩,
        ⟨⟨false,19183⟩,⟨false,19672⟩⟩, ⟨⟨true,2103⟩,⟨true,1708⟩⟩, ⟨⟨false,71⟩,⟨false,458⟩⟩,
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
    ⟨true, ⟨⟨false,3045829535364⟩,⟨false,3047115941818⟩⟩, [
        ⟨⟨false,3028699353598⟩,⟨false,3029993648603⟩⟩,
        ⟨⟨true,320856742708⟩,⟨true,320498019986⟩⟩,
        ⟨⟨false,34122081808⟩,⟨false,34185379726⟩⟩, ⟨⟨true,3663840852⟩,⟨true,3654212469⟩⟩,
        ⟨⟨false,393545009⟩,⟨false,394906319⟩⟩, ⟨⟨true,42795447⟩,⟨true,42610992⟩⟩,
        ⟨⟨false,4637159⟩,⟨false,4661504⟩⟩, ⟨⟨true,510228⟩,⟨true,507047⟩⟩,
        ⟨⟨false,55679⟩,⟨false,56115⟩⟩, ⟨⟨true,6213⟩,⟨true,6123⟩⟩,
        ⟨⟨false,657⟩,⟨false,710⟩⟩, ⟨⟨true,102⟩,⟨true,52⟩⟩], [
        ⟨⟨false,3045829535364⟩,⟨false,3047115941818⟩⟩,
        ⟨⟨true,322691897467⟩,⟨true,322332587052⟩⟩,
        ⟨⟨false,34319663885⟩,⟨false,34383187650⟩⟩, ⟨⟨true,3685277627⟩,⟨true,3675606282⟩⟩,
        ⟨⟨false,395873280⟩,⟨false,397241379⟩⟩, ⟨⟨true,43051032⟩,⟨true,42865590⟩⟩,
        ⟨⟨false,4665129⟩,⟨false,4689603⟩⟩, ⟨⟨true,513332⟩,⟨true,510135⟩⟩,
        ⟨⟨false,56019⟩,⟨false,56459⟩⟩, ⟨⟨true,6253⟩,⟨true,6162⟩⟩,
        ⟨⟨false,661⟩,⟨false,716⟩⟩, ⟨⟨true,102⟩,⟨true,53⟩⟩, ⟨⟨true,13⟩,⟨false,37⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,4652218098648⟩,⟨false,4654068750398⟩⟩, [
        ⟨⟨false,4630302577990⟩,⟨false,4632164996903⟩⟩,
        ⟨⟨true,443909411226⟩,⟨true,443388992054⟩⟩,
        ⟨⟨false,43662748709⟩,⟨false,43748516501⟩⟩, ⟨⟨true,4415351239⟩,⟨true,4403122338⟩⟩,
        ⟨⟨false,452938081⟩,⟨false,454576656⟩⟩, ⟨⟨true,47578640⟩,⟨true,47365893⟩⟩,
        ⟨⟨false,5021108⟩,⟨false,5048290⟩⟩, ⟨⟨true,541768⟩,⟨true,538279⟩⟩,
        ⟨⟨false,58220⟩,⟨false,58722⟩⟩, ⟨⟨true,6452⟩,⟨true,6312⟩⟩,
        ⟨⟨false,653⟩,⟨false,755⟩⟩, ⟨⟨true,134⟩,⟨true,36⟩⟩], [
        ⟨⟨false,4652218098648⟩,⟨false,4654068750398⟩⟩,
        ⟨⟨true,446120326883⟩,⟨true,445599201335⟩⟩,
        ⟨⟨false,43890122278⟩,⟨false,43976161006⟩⟩, ⟨⟨true,4439179776⟩,⟨true,4426901281⟩⟩,
        ⟨⟨false,455458963⟩,⟨false,457105115⟩⟩, ⟨⟨true,47849985⟩,⟨true,47636166⟩⟩,
        ⟨⟨false,5050361⟩,⟨false,5077680⟩⟩, ⟨⟨true,544979⟩,⟨true,541473⟩⟩,
        ⟨⟨false,58569⟩,⟨false,59075⟩⟩, ⟨⟨true,6492⟩,⟨true,6351⟩⟩,
        ⟨⟨false,657⟩,⟨false,761⟩⟩, ⟨⟨true,134⟩,⟨true,37⟩⟩, ⟨⟨true,29⟩,⟨false,69⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,5471864340038⟩,⟨false,5473945217769⟩⟩, [
        ⟨⟨false,5448998553300⟩,⟨false,5451092566066⟩⟩,
        ⟨⟨true,482759194223⟩,⟨true,482166933227⟩⟩,
        ⟨⟨false,45557285259⟩,⟨false,45649856923⟩⟩, ⟨⟨true,4510965224⟩,⟨true,4498214070⟩⟩,
        ⟨⟨false,457821791⟩,⟨false,459497309⟩⟩, ⟨⟨true,47836848⟩,⟨true,47621561⟩⟩,
        ⟨⟨false,5034693⟩,⟨false,5062073⟩⟩, ⟨⟨true,542533⟩,⟨true,538989⟩⟩,
        ⟨⟨false,58239⟩,⟨false,58790⟩⟩, ⟨⟨true,6484⟩,⟨true,6296⟩⟩,
        ⟨⟨false,637⟩,⟨false,787⟩⟩, ⟨⟨true,166⟩,⟨true,20⟩⟩], [
        ⟨⟨false,5471864340038⟩,⟨false,5473945217769⟩⟩,
        ⟨⟨true,485017830816⟩,⟨true,484424838536⟩⟩,
        ⟨⟨false,45787108422⟩,⟨false,45879957421⟩⟩, ⟨⟨true,4534922634⟩,⟨true,4522121260⟩⟩,
        ⟨⟨false,460349496⟩,⟨false,462032641⟩⟩, ⟨⟨true,48108565⟩,⟨true,47892201⟩⟩,
        ⟨⟨false,5063964⟩,⟨false,5091484⟩⟩, ⟨⟨true,545746⟩,⟨true,542184⟩⟩,
        ⟨⟨false,58588⟩,⟨false,59143⟩⟩, ⟨⟨true,6524⟩,⟨true,6335⟩⟩,
        ⟨⟨false,641⟩,⟨false,793⟩⟩, ⟨⟨true,166⟩,⟨true,21⟩⟩, ⟨⟨true,45⟩,⟨false,101⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,5876471023667⟩,⟨false,5878637375027⟩⟩, [
        ⟨⟨false,5853526689235⟩,⟨false,5855706386927⟩⟩,
        ⟨⟨true,489963361059⟩,⟨true,489339259005⟩⟩,
        ⟨⟨false,45713465132⟩,⟨false,45807397852⟩⟩, ⟨⟨true,4514749960⟩,⟨true,4501948685⟩⟩,
        ⟨⟨false,457915878⟩,⟨false,459593209⟩⟩, ⟨⟨true,47839383⟩,⟨true,47623996⟩⟩,
        ⟨⟨false,5034739⟩,⟨false,5062168⟩⟩, ⟨⟨true,542565⟩,⟨true,538973⟩⟩,
        ⟨⟨false,58223⟩,⟨false,58822⟩⟩, ⟨⟨true,6516⟩,⟨true,6280⟩⟩,
        ⟨⟨false,621⟩,⟨false,819⟩⟩, ⟨⟨true,198⟩,⟨true,4⟩⟩], [
        ⟨⟨false,5876471023667⟩,⟨false,5878637375027⟩⟩,
        ⟨⟨true,492223880170⟩,⟨true,491599042064⟩⟩,
        ⟨⟨false,45943335609⟩,⟨false,46037546046⟩⟩, ⟨⟨true,4538708623⟩,⟨true,4525857105⟩⟩,
        ⟨⟨false,460443615⟩,⟨false,462128574⟩⟩, ⟨⟨true,48111101⟩,⟨true,47894636⟩⟩,
        ⟨⟨false,5064010⟩,⟨false,5091579⟩⟩, ⟨⟨true,545778⟩,⟨true,542168⟩⟩,
        ⟨⟨false,58572⟩,⟨false,59175⟩⟩, ⟨⟨true,6556⟩,⟨true,6319⟩⟩,
        ⟨⟨false,625⟩,⟨false,825⟩⟩, ⟨⟨true,198⟩,⟨true,5⟩⟩, ⟨⟨true,61⟩,⟨false,133⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,6069691888593⟩,⟨false,6071900245465⟩⟩, [
        ⟨⟨false,6046726200026⟩,⟨false,6048948023213⟩⟩,
        ⟨⟨true,487625874534⟩,⟨true,486987447167⟩⟩,
        ⟨⟨false,45755872020⟩,⟨false,45850157502⟩⟩, ⟨⟨true,4513863561⟩,⟨true,4501051347⟩⟩,
        ⟨⟨false,457935875⟩,⟨false,459613590⟩⟩, ⟨⟨true,47838930⟩,⟨true,47623489⟩⟩,
        ⟨⟨false,5034731⟩,⟨false,5062208⟩⟩, ⟨⟨true,542582⟩,⟨true,538942⟩⟩,
        ⟨⟨false,58207⟩,⟨false,58854⟩⟩, ⟨⟨true,6533⟩,⟨true,6249⟩⟩,
        ⟨⟨false,605⟩,⟨false,851⟩⟩, ⟨⟨true,215⟩,⟨false,27⟩⟩], [
        ⟨⟨false,6069691888593⟩,⟨false,6071900245465⟩⟩,
        ⟨⟨true,489885946314⟩,⟨true,489246785573⟩⟩,
        ⟨⟨false,45985752589⟩,⟨false,46080315797⟩⟩, ⟨⟨true,4537821987⟩,⟨true,4524959526⟩⟩,
        ⟨⟨false,460463619⟩,⟨false,462148960⟩⟩, ⟨⟨true,48110648⟩,⟨true,47894129⟩⟩,
        ⟨⟨false,5064002⟩,⟨false,5091619⟩⟩, ⟨⟨true,545795⟩,⟨true,542137⟩⟩,
        ⟨⟨false,58556⟩,⟨false,59207⟩⟩, ⟨⟨true,6573⟩,⟨true,6288⟩⟩,
        ⟨⟨false,609⟩,⟨false,857⟩⟩, ⟨⟨true,215⟩,⟨false,26⟩⟩, ⟨⟨true,77⟩,⟨false,165⟩⟩,
        ⟨⟨true,145⟩,⟨false,95⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,6158957579506⟩,⟨false,6161194585960⟩⟩, [
        ⟨⟨false,6135908620857⟩,⟨false,6138159330655⟩⟩,
        ⟨⟨true,483856228593⟩,⟨true,483211178292⟩⟩,
        ⟨⟨false,45921824780⟩,⟨false,46016630884⟩⟩, ⟨⟨true,4506273620⟩,⟨true,4493428159⟩⟩,
        ⟨⟨false,458294998⟩,⟨false,459974926⟩⟩, ⟨⟨true,47821440⟩,⟨true,47605827⟩⟩,
        ⟨⟨false,5035584⟩,⟨false,5063112⟩⟩, ⟨⟨true,542560⟩,⟨true,538871⟩⟩,
        ⟨⟨false,58191⟩,⟨false,58886⟩⟩, ⟨⟨true,6549⟩,⟨true,6217⟩⟩,
        ⟨⟨false,589⟩,⟨false,883⟩⟩, ⟨⟨true,231⟩,⟨false,59⟩⟩], [
        ⟨⟨false,6158957579506⟩,⟨false,6161194585960⟩⟩,
        ⟨⟨true,486112492367⟩,⟨true,485466713758⟩⟩,
        ⟨⟨false,46151885622⟩,⟨false,46246969356⟩⟩, ⟨⟨true,4530223257⟩,⟨true,4517327540⟩⟩,
        ⟨⟨false,460823180⟩,⟨false,462510737⟩⟩, ⟨⟨true,48093138⟩,⟨true,47876445⟩⟩,
        ⟨⟨false,5064856⟩,⟨false,5092526⟩⟩, ⟨⟨true,545773⟩,⟨true,542066⟩⟩,
        ⟨⟨false,58540⟩,⟨false,59239⟩⟩, ⟨⟨true,6589⟩,⟨true,6256⟩⟩,
        ⟨⟨false,593⟩,⟨false,889⟩⟩, ⟨⟨true,231⟩,⟨false,58⟩⟩, ⟨⟨true,93⟩,⟨false,197⟩⟩,
        ⟨⟨true,161⟩,⟨false,127⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,6198855047751⟩,⟨false,6201109066682⟩⟩, [
        ⟨⟨false,6175699120307⟩,⟨false,6177967010021⟩⟩,
        ⟨⟨true,480963579741⟩,⟨true,480315360960⟩⟩,
        ⟨⟨false,46135076436⟩,⟨false,46230313640⟩⟩, ⟨⟨true,4490329529⟩,⟨true,4477438744⟩⟩,
        ⟨⟨false,459503522⟩,⟨false,461187828⟩⟩, ⟨⟨true,47728653⟩,⟨true,47512581⟩⟩,
        ⟨⟨false,5042780⟩,⟨false,5070388⟩⟩, ⟨⟨true,542017⟩,⟨true,538275⟩⟩,
        ⟨⟨false,58211⟩,⟨false,58954⟩⟩, ⟨⟨true,6565⟩,⟨true,6185⟩⟩,
        ⟨⟨false,573⟩,⟨false,915⟩⟩, ⟨⟨true,247⟩,⟨false,91⟩⟩], [
        ⟨⟨false,6198855047751⟩,⟨false,6201109066682⟩⟩,
        ⟨⟨true,483211846024⟩,⟨true,482562903896⟩⟩,
        ⟨⟨false,46365743484⟩,⟨false,46461258433⟩⟩, ⟨⟨true,4514232602⟩,⟨true,4501291526⟩⟩,
        ⟨⟨false,462035325⟩,⟨false,463727268⟩⟩, ⟨⟨true,48000066⟩,⟨true,47782911⟩⟩,
        ⟨⟨false,5072072⟩,⟨false,5099827⟩⟩, ⟨⟨true,545227⟩,⟨true,541470⟩⟩,
        ⟨⟨false,58560⟩,⟨false,59307⟩⟩, ⟨⟨true,6605⟩,⟨true,6224⟩⟩,
        ⟨⟨false,577⟩,⟨false,921⟩⟩, ⟨⟨true,247⟩,⟨false,90⟩⟩, ⟨⟨true,109⟩,⟨false,229⟩⟩,
        ⟨⟨true,177⟩,⟨false,159⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,6216106919501⟩,⟨false,6218370147021⟩⟩, [
        ⟨⟨false,6192858294741⟩,⟨false,6195135478134⟩⟩,
        ⟨⟨true,479189803615⟩,⟨true,478539855876⟩⟩,
        ⟨⟨false,46319730105⟩,⟨false,46415253608⟩⟩, ⟨⟨true,4470969681⟩,⟨true,4458036402⟩⟩,
        ⟨⟨false,461547805⟩,⟨false,463237826⟩⟩, ⟨⟨true,47511277⟩,⟨true,47294455⟩⟩,
        ⟨⟨false,5066032⟩,⟨false,5093778⟩⟩, ⟨⟨true,539531⟩,⟨true,535730⟩⟩,
        ⟨⟨false,58459⟩,⟨false,59251⟩⟩, ⟨⟨true,6561⟩,⟨true,6131⟩⟩,
        ⟨⟨false,557⟩,⟨false,947⟩⟩, ⟨⟨true,263⟩,⟨false,123⟩⟩], [
        ⟨⟨false,6216106919501⟩,⟨false,6218370147021⟩⟩,
        ⟨⟨true,481428350244⟩,⟨true,480777682839⟩⟩,
        ⟨⟨false,46551423447⟩,⟨false,46647225084⟩⟩, ⟨⟨true,4494763612⟩,⟨true,4481779943⟩⟩,
        ⟨⟨false,464091292⟩,⟨false,465788971⟩⟩, ⟨⟨true,47781432⟩,⟨true,47563519⟩⟩,
        ⟨⟨false,5095460⟩,⟨false,5123353⟩⟩, ⟨⟨true,542726⟩,⟨true,538911⟩⟩,
        ⟨⟨false,58809⟩,⟨false,59607⟩⟩, ⟨⟨true,6600⟩,⟨true,6169⟩⟩,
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
        (hz : (⟨⟨true,940928219924⟩,⟨true,930355992734⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 2 bands d0 d1 θ :=
    enclose (p := 2) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,940928219924⟩,⟨true,930355992734⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA112) (ab := accB112)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z7B1
