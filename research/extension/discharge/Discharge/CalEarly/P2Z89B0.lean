import Discharge.CalEarly.P2Z89D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z89B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P2Z89D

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

private def midA : Iv := ⟨⟨false,14907050020064⟩,⟨false,14909129948893⟩⟩
private def halfA : Iv := ⟨⟨false,3801645877791⟩,⟨false,3801694002586⟩⟩
private def midB : Iv := ⟨⟨false,22725036748016⟩,⟨false,22727233065676⟩⟩
private def halfB : Iv := ⟨⟨false,4016340850157⟩,⟨false,4016409114201⟩⟩
private def midDiff : Iv := ⟨⟨true,7818103116784⟩,⟨true,7817986727950⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3894006388832⟩,⟨true,3893942071756⟩⟩,
    ⟨⟨false,129448978253⟩,⟨false,129449412340⟩⟩, ⟨⟨false,828845256⟩,⟨false,828943386⟩⟩,
    ⟨⟨true,15612149⟩,⟨true,15611114⟩⟩, ⟨⟨true,780166⟩,⟨true,780097⟩⟩,
    ⟨⟨false,14814⟩,⟨false,14819⟩⟩, ⟨⟨false,824⟩,⟨false,828⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3893944136260⟩,⟨false,3894004356724⟩⟩,
    ⟨⟨false,132066236959⟩,⟨false,132067237550⟩⟩, ⟨⟨false,1181536939⟩,⟨false,1181634858⟩⟩,
    ⟨⟨true,13611567⟩,⟨true,13611423⟩⟩, ⟨⟨true,1049552⟩,⟨true,1049453⟩⟩,
    ⟨⟨false,10878⟩,⟨false,10883⟩⟩, ⟨⟨false,1367⟩,⟨false,1371⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1185846195572⟩,⟨false,1186185200700⟩⟩, [
        ⟨⟨false,1179475500107⟩,⟨false,1179818751846⟩⟩,
        ⟨⟨true,122077735464⟩,⟨true,121964508444⟩⟩,
        ⟨⟨false,12691819515⟩,⟨false,12712251531⟩⟩, ⟨⟨true,1331967690⟩,⟨true,1328864119⟩⟩,
        ⟨⟨false,139961295⟩,⟨false,140395957⟩⟩, ⟨⟨true,14883229⟩,⟨true,14825085⟩⟩,
        ⟨⟨false,1578799⟩,⟨false,1586378⟩⟩, ⟨⟨true,169975⟩,⟨true,168986⟩⟩,
        ⟨⟨false,18159⟩,⟨false,18316⟩⟩, ⟨⟨true,2001⟩,⟨true,1943⟩⟩,
        ⟨⟨false,189⟩,⟨false,238⟩⟩, ⟨⟨true,49⟩,⟨false,1⟩⟩], [
        ⟨⟨false,1185846195572⟩,⟨false,1186185200700⟩⟩,
        ⟨⟨true,122744824784⟩,⟨true,122631555015⟩⟩,
        ⟨⟨false,12762077589⟩,⟨false,12782568383⟩⟩, ⟨⟨true,1339422129⟩,⟨true,1336306272⟩⟩,
        ⟨⟨false,140753874⟩,⟨false,141190532⟩⟩, ⟨⟨true,14968361⟩,⟨true,14909925⟩⟩,
        ⟨⟨false,1587927⟩,⟨false,1595541⟩⟩, ⟨⟨true,170965⟩,⟨true,169971⟩⟩,
        ⟨⟨false,18269⟩,⟨false,18422⟩⟩, ⟨⟨true,2010⟩,⟨true,1953⟩⟩,
        ⟨⟨false,190⟩,⟨false,239⟩⟩, ⟨⟨true,49⟩,⟨false,1⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1998279411847⟩,⟨false,1998798908849⟩⟩, [
        ⟨⟨false,1989617819976⟩,⟨false,1990143958178⟩⟩,
        ⟨⟨true,182606219126⟩,⟨true,182425540375⟩⟩,
        ⟨⟨false,17259690619⟩,⟨false,17289646161⟩⟩, ⟨⟨true,1682204384⟩,⟨true,1678007155⟩⟩,
        ⟨⟨false,166940181⟩,⟨false,167489744⟩⟩, ⟨⟨true,17000593⟩,⟨true,16930917⟩⟩,
        ⟨⟨false,1744683⟩,⟨false,1753414⟩⟩, ⟨⟨true,183278⟩,⟨true,182152⟩⟩,
        ⟨⟨false,19192⟩,⟨false,19404⟩⟩, ⟨⟨true,2110⟩,⟨true,2003⟩⟩,
        ⟨⟨false,175⟩,⟨false,272⟩⟩, ⟨⟨true,81⟩,⟨false,17⟩⟩], [
        ⟨⟨false,1998279411847⟩,⟨false,1998798908849⟩⟩,
        ⟨⟨true,183448419195⟩,⟨true,183267694255⟩⟩,
        ⟨⟨false,17343479856⟩,⟨false,17373509811⟩⟩, ⟨⟨true,1690717523⟩,⟨true,1686505514⟩⟩,
        ⟨⟨false,167815972⟩,⟨false,168367833⟩⟩, ⟨⟨true,17092372⟩,⟨true,17022366⟩⟩,
        ⟨⟨false,1754341⟩,⟨false,1763110⟩⟩, ⟨⟨true,184311⟩,⟨true,183178⟩⟩,
        ⟨⟨false,19306⟩,⟨false,19515⟩⟩, ⟨⟨true,2119⟩,⟨true,2013⟩⟩,
        ⟨⟨false,176⟩,⟨false,273⟩⟩, ⟨⟨true,81⟩,⟨false,17⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2538534428044⟩,⟨false,2539139846538⟩⟩, [
        ⟨⟨false,2529289824243⟩,⟨false,2529902902400⟩⟩,
        ⟨⟨true,207284860692⟩,⟨true,207064054128⟩⟩,
        ⟨⟨false,18422090260⟩,⟨false,18455847033⟩⟩, ⟨⟨true,1738939825⟩,⟨true,1734456134⟩⟩,
        ⟨⟨false,169750278⟩,⟨false,170319660⟩⟩, ⟨⟨true,17144763⟩,⟨true,17073735⟩⟩,
        ⟨⟨false,1752052⟩,⟨false,1760905⟩⟩, ⟨⟨true,183693⟩,⟨true,182517⟩⟩,
        ⟨⟨false,19192⟩,⟨false,19452⟩⟩, ⟨⟨true,2142⟩,⟨true,1987⟩⟩,
        ⟨⟨false,159⟩,⟨false,304⟩⟩, ⟨⟨true,113⟩,⟨false,33⟩⟩], [
        ⟨⟨false,2538534428044⟩,⟨false,2539139846538⟩⟩,
        ⟨⟨true,208155376790⟩,⟨true,207934519985⟩⟩,
        ⟨⟨false,18507288901⟩,⟨false,18541123134⟩⟩, ⟨⟨true,1747524912⟩,⟨true,1743026138⟩⟩,
        ⟨⟨false,170629775⟩,⟨false,171201480⟩⟩, ⟨⟨true,17236739⟩,⟨true,17165381⟩⟩,
        ⟨⟨false,1761721⟩,⟨false,1770611⟩⟩, ⟨⟨true,184728⟩,⟨true,183544⟩⟩,
        ⟨⟨false,19306⟩,⟨false,19563⟩⟩, ⟨⟨true,2151⟩,⟨true,1997⟩⟩,
        ⟨⟨false,160⟩,⟨false,305⟩⟩, ⟨⟨true,113⟩,⟨false,33⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2887242287461⟩,⟨false,2887881358356⟩⟩, [
        ⟨⟨false,2877937697054⟩,⟨false,2878584617962⟩⟩,
        ⟨⟨true,213055863724⟩,⟨true,212810938542⟩⟩,
        ⟨⟨false,18541359759⟩,⟨false,18576109704⟩⟩, ⟨⟨true,1741716613⟩,⟨true,1737197722⟩⟩,
        ⟨⟨false,169816941⟩,⟨false,170387565⟩⟩, ⟨⟨true,17146506⟩,⟨true,17075397⟩⟩,
        ⟨⟨false,1752075⟩,⟨false,1760977⟩⟩, ⟨⟨true,183725⟩,⟨true,182501⟩⟩,
        ⟨⟨false,19176⟩,⟨false,19484⟩⟩, ⟨⟨true,2174⟩,⟨true,1971⟩⟩,
        ⟨⟨false,143⟩,⟨false,336⟩⟩, ⟨⟨true,145⟩,⟨false,49⟩⟩], [
        ⟨⟨false,2887242287461⟩,⟨false,2887881358356⟩⟩,
        ⟨⟨true,213927761002⟩,⟨true,213682782816⟩⟩,
        ⟨⟨false,18626591920⟩,⟨false,18661419576⟩⟩, ⟨⟨true,1750302559⟩,⟨true,1745768571⟩⟩,
        ⟨⟨false,170696459⟩,⟨false,171269406⟩⟩, ⟨⟨true,17238483⟩,⟨true,17167043⟩⟩,
        ⟨⟨false,1761744⟩,⟨false,1770683⟩⟩, ⟨⟨true,184760⟩,⟨true,183528⟩⟩,
        ⟨⟨false,19290⟩,⟨false,19595⟩⟩, ⟨⟨true,2183⟩,⟨true,1981⟩⟩,
        ⟨⟨false,144⟩,⟨false,337⟩⟩, ⟨⟨true,145⟩,⟨false,49⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,3105697357718⟩,⟨false,3106358350322⟩⟩, [
        ⟨⟨false,3096366870739⟩,⟨false,3097035842737⟩⟩,
        ⟨⟨true,210257443642⟩,⟨true,209997700577⟩⟩,
        ⟨⟨false,18592810315⟩,⟨false,18627974429⟩⟩, ⟨⟨true,1740635967⟩,⟨true,1736103872⟩⟩,
        ⟨⟨false,169841321⟩,⟨false,170412402⟩⟩, ⟨⟨true,17145948⟩,⟨true,17074782⟩⟩,
        ⟨⟨false,1752070⟩,⟨false,1761020⟩⟩, ⟨⟨true,183741⟩,⟨true,182469⟩⟩,
        ⟨⟨false,19160⟩,⟨false,19516⟩⟩, ⟨⟨true,2190⟩,⟨true,1939⟩⟩,
        ⟨⟨false,127⟩,⟨false,368⟩⟩, ⟨⟨true,161⟩,⟨false,81⟩⟩], [
        ⟨⟨false,3105697357718⟩,⟨false,3106358350322⟩⟩,
        ⟨⟨true,211128795542⟩,⟨true,210869002842⟩⟩,
        ⟨⟨false,18678054748⟩,⟨false,18713296641⟩⟩, ⟨⟨true,1749221624⟩,⟨true,1744674428⟩⟩,
        ⟨⟨false,170720844⟩,⟨false,171294251⟩⟩, ⟨⟨true,17237925⟩,⟨true,17166428⟩⟩,
        ⟨⟨false,1761739⟩,⟨false,1770726⟩⟩, ⟨⟨true,184776⟩,⟨true,183496⟩⟩,
        ⟨⟨false,19274⟩,⟨false,19627⟩⟩, ⟨⟨true,2199⟩,⟨true,1949⟩⟩,
        ⟨⟨false,128⟩,⟨false,369⟩⟩, ⟨⟨true,161⟩,⟨false,81⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩,
        ⟨⟨true,144⟩,⟨false,96⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,3238527741759⟩,⟨false,3239212929128⟩⟩, [
        ⟨⟨false,3229072971993⟩,⟨false,3229766466376⟩⟩,
        ⟨⟨true,204635846184⟩,⟨true,204366760785⟩⟩,
        ⟨⟨false,18840556887⟩,⟨false,18876435804⟩⟩, ⟨⟨true,1729314760⟩,⟨true,1724733486⟩⟩,
        ⟨⟨false,170375516⟩,⟨false,170949896⟩⟩, ⟨⟨true,17120050⟩,⟨true,17048644⟩⟩,
        ⟨⟨false,1753336⟩,⟨false,1762342⟩⟩, ⟨⟨true,183699⟩,⟨true,182379⟩⟩,
        ⟨⟨false,19144⟩,⟨false,19548⟩⟩, ⟨⟨true,2206⟩,⟨true,1907⟩⟩,
        ⟨⟨false,111⟩,⟨false,400⟩⟩, ⟨⟨true,177⟩,⟨false,113⟩⟩], [
        ⟨⟨false,3238527741759⟩,⟨false,3239212929128⟩⟩,
        ⟨⟨true,205501517684⟩,⟨true,205232391170⟩⟩,
        ⟨⟨false,18926069473⟩,⟨false,18962026030⟩⟩, ⟨⟨true,1737887418⟩,⟨true,1733291007⟩⟩,
        ⟨⟨false,171255685⟩,⟨false,171832391⟩⟩, ⟨⟨true,17211995⟩,⟨true,17140252⟩⟩,
        ⟨⟨false,1763005⟩,⟨false,1772051⟩⟩, ⟨⟨true,184734⟩,⟨true,183406⟩⟩,
        ⟨⟨false,19258⟩,⟨false,19659⟩⟩, ⟨⟨true,2215⟩,⟨true,1917⟩⟩,
        ⟨⟨false,112⟩,⟨false,401⟩⟩, ⟨⟨true,177⟩,⟨false,113⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩,
        ⟨⟨true,160⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,3316921993152⟩,⟨false,3317627979681⟩⟩, [
        ⟨⟨false,3307260556597⟩,⟨false,3307975165208⟩⟩,
        ⟨⟨true,198999182680⟩,⟨true,198724096087⟩⟩,
        ⟨⟨false,19252608609⟩,⟨false,19289271487⟩⟩, ⟨⟨true,1698776557⟩,⟨true,1694114701⟩⟩,
        ⟨⟨false,172668654⟩,⟨false,173251197⟩⟩, ⟨⟨true,16945707⟩,⟨true,16873466⟩⟩,
        ⟨⟨false,1766733⟩,⟨false,1775850⟩⟩, ⟨⟨true,182680⟩,⟨true,181305⟩⟩,
        ⟨⟨false,19203⟩,⟨false,19655⟩⟩, ⟨⟨true,2221⟩,⟨true,1874⟩⟩, ⟨⟨false,95⟩,⟨false,432⟩⟩,
        ⟨⟨true,193⟩,⟨false,145⟩⟩], [
        ⟨⟨false,3316921993152⟩,⟨false,3317627979681⟩⟩,
        ⟨⟨true,199849538418⟩,⟨true,199574420030⟩⟩,
        ⟨⟨false,19339271480⟩,⟨false,19376012011⟩⟩, ⟨⟨true,1707261738⟩,⟨true,1702584675⟩⟩,
        ⟨⟨false,173555553⟩,⟨false,174140433⟩⟩, ⟨⟨true,17037130⟩,⟨true,16964549⟩⟩,
        ⟨⟨false,1776442⟩,⟨false,1785601⟩⟩, ⟨⟨true,183713⟩,⟨true,182329⟩⟩,
        ⟨⟨false,19317⟩,⟨false,19766⟩⟩, ⟨⟨true,2230⟩,⟨true,1884⟩⟩, ⟨⟨false,96⟩,⟨false,433⟩⟩,
        ⟨⟨true,193⟩,⟨false,145⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩, ⟨⟨true,176⟩,⟨false,160⟩⟩,
        ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,3361829861993⟩,⟨false,3362551559653⟩⟩, [
        ⟨⟨false,3351933505260⟩,⟨false,3352664050438⟩⟩,
        ⟨⟨true,194442716294⟩,⟨true,194163736216⟩⟩,
        ⟨⟨false,19720611868⟩,⟨false,19757969040⟩⟩, ⟨⟨true,1650366610⟩,⟨true,1645605218⟩⟩,
        ⟨⟨false,177711110⟩,⟨false,178306736⟩⟩, ⟨⟨true,16416939⟩,⟨true,16342951⟩⟩,
        ⟨⟨false,1822536⟩,⟨false,1831904⟩⟩, ⟨⟨true,176775⟩,⟨true,175326⟩⟩,
        ⟨⟨false,19815⟩,⟨false,20316⟩⟩, ⟨⟨true,2176⟩,⟨true,1780⟩⟩, ⟨⟨false,80⟩,⟨false,465⟩⟩,
        ⟨⟨true,209⟩,⟨false,177⟩⟩], [
        ⟨⟨false,3361829861993⟩,⟨false,3362551559653⟩⟩,
        ⟨⟨true,195268772383⟩,⟨true,194989767459⟩⟩,
        ⟨⟨false,19809805921⟩,⟨false,19847241385⟩⟩, ⟨⟨true,1658586320⟩,⟨true,1653809536⟩⟩,
        ⟨⟨false,178626035⟩,⟨false,179224035⟩⟩, ⟨⟨true,16505386⟩,⟨true,16431051⟩⟩,
        ⟨⟨false,1832564⟩,⟨false,1841972⟩⟩, ⟨⟨true,177771⟩,⟨true,176313⟩⟩,
        ⟨⟨false,19931⟩,⟨false,20431⟩⟩, ⟨⟨true,2184⟩,⟨true,1789⟩⟩, ⟨⟨false,81⟩,⟨false,466⟩⟩,
        ⟨⟨true,209⟩,⟨false,177⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩, ⟨⟨true,192⟩,⟨false,192⟩⟩,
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
    ⟨true, ⟨⟨false,3196525528377⟩,⟨false,3197897900765⟩⟩, [
        ⟨⟨false,3178478823794⟩,⟨false,3179857473978⟩⟩,
        ⟨⟨true,337377491382⟩,⟨true,337014646078⟩⟩,
        ⟨⟨false,35950993342⟩,⟨false,36014406977⟩⟩, ⟨⟨true,3867184259⟩,⟨true,3857557164⟩⟩,
        ⟨⟨false,416243228⟩,⟨false,417605262⟩⟩, ⟨⟨true,45339231⟩,⟨true,45154346⟩⟩,
        ⟨⟨false,4923186⟩,⟨false,4947645⟩⟩, ⟨⟨true,542527⟩,⟨true,539326⟩⟩,
        ⟨⟨false,59330⟩,⟨false,59773⟩⟩, ⟨⟨true,6628⟩,⟨true,6539⟩⟩,
        ⟨⟨false,702⟩,⟨false,758⟩⟩, ⟨⟨true,106⟩,⟨true,56⟩⟩], [
        ⟨⟨false,3196525528377⟩,⟨false,3197897900765⟩⟩,
        ⟨⟨true,339314714646⟩,⟨true,338951126122⟩⟩,
        ⟨⟨false,36159952522⟩,⟨false,36223608087⟩⟩, ⟨⟨true,3889897766⟩,⟨true,3880225907⟩⟩,
        ⟨⟨false,418714887⟩,⟨false,420083931⟩⟩, ⟨⟨true,45611026⟩,⟨true,45425125⟩⟩,
        ⟨⟨false,4952981⟩,⟨false,4977582⟩⟩, ⟨⟨true,545840⟩,⟨true,542619⟩⟩,
        ⟨⟨false,59698⟩,⟨false,60142⟩⟩, ⟨⟨true,6669⟩,⟨true,6581⟩⟩,
        ⟨⟨false,708⟩,⟨false,763⟩⟩, ⟨⟨true,106⟩,⟨true,56⟩⟩, ⟨⟨true,13⟩,⟨false,37⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,4860072003868⟩,⟨false,4862040327437⟩⟩, [
        ⟨⟨false,4837046723040⟩,⟨false,4839024600755⟩⟩,
        ⟨⟨true,465106175150⟩,⟨true,464583299892⟩⟩,
        ⟨⟨false,45878243369⟩,⟨false,45963768328⟩⟩, ⟨⟨true,4650808588⟩,⟨true,4638620201⟩⟩,
        ⟨⟨false,478327113⟩,⟨false,479962988⟩⟩, ⟨⟨true,50348676⟩,⟨true,50135755⟩⟩,
        ⟨⟨false,5326304⟩,⟨false,5353590⟩⟩, ⟨⟨true,575695⟩,⟨true,572191⟩⟩,
        ⟨⟨false,62011⟩,⟨false,62520⟩⟩, ⟨⟨true,6881⟩,⟨true,6737⟩⟩,
        ⟨⟨false,699⟩,⟨false,803⟩⟩, ⟨⟨true,138⟩,⟨true,40⟩⟩], [
        ⟨⟨false,4860072003868⟩,⟨false,4862040327437⟩⟩,
        ⟨⟨true,467435273484⟩,⟨true,466911498268⟩⟩,
        ⟨⟨false,46118339707⟩,⟨false,46204154259⟩⟩, ⟨⟨true,4676027356⟩,⟨true,4663787365⟩⟩,
        ⟨⟨false,481000970⟩,⟨false,482644666⟩⟩, ⟨⟨true,50637054⟩,⟨true,50423024⟩⟩,
        ⟨⟨false,5357455⟩,⟨false,5384887⟩⟩, ⟨⟨true,579122⟩,⟨true,575596⟩⟩,
        ⟨⟨false,62390⟩,⟨false,62897⟩⟩, ⟨⟨true,6922⟩,⟨true,6781⟩⟩,
        ⟨⟨false,705⟩,⟨false,808⟩⟩, ⟨⟨true,138⟩,⟨true,40⟩⟩, ⟨⟨true,29⟩,⟨false,69⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,5697491816998⟩,⟨false,5699701226682⟩⟩, [
        ⟨⟨false,5673489620296⟩,⟨false,5675709756992⟩⟩,
        ⟨⟨true,504925150239⟩,⟨true,504332780707⟩⟩,
        ⟨⟨false,47826340462⟩,⟨false,47918453809⟩⟩, ⟨⟨true,4749388864⟩,⟨true,4736692232⟩⟩,
        ⟨⟨false,483378262⟩,⟨false,485050287⟩⟩, ⟨⟨true,50616335⟩,⟨true,50400915⟩⟩,
        ⟨⟨false,5340431⟩,⟨false,5367915⟩⟩, ⟨⟨true,576492⟩,⟨true,572934⟩⟩,
        ⟨⟨false,62031⟩,⟨false,62588⟩⟩, ⟨⟨true,6913⟩,⟨true,6721⟩⟩,
        ⟨⟨false,683⟩,⟨false,835⟩⟩, ⟨⟨true,170⟩,⟨true,24⟩⟩], [
        ⟨⟨false,5697491816998⟩,⟨false,5699701226682⟩⟩,
        ⟨⟨true,507303460857⟩,⟨true,506710159450⟩⟩,
        ⟨⟨false,48068969853⟩,⟨false,48161379460⟩⟩, ⟨⟨true,4774741254⟩,⟨true,4761992376⟩⟩,
        ⟨⟨false,486059213⟩,⟨false,487739111⟩⟩, ⟨⟨true,50905097⟩,⟨true,50688569⟩⟩,
        ⟨⟨false,5371605⟩,⟨false,5399234⟩⟩, ⟨⟨true,579919⟩,⟨true,576341⟩⟩,
        ⟨⟨false,62410⟩,⟨false,62965⟩⟩, ⟨⟨true,6954⟩,⟨true,6765⟩⟩,
        ⟨⟨false,689⟩,⟨false,840⟩⟩, ⟨⟨true,170⟩,⟨true,24⟩⟩, ⟨⟨true,45⟩,⟨false,101⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,6105250266090⟩,⟨false,6107548682521⟩⟩, [
        ⟨⟨false,6081168022824⟩,⟨false,6083477339919⟩⟩,
        ⟨⟨true,512234207047⟩,⟨true,511611735166⟩⟩,
        ⟨⟨false,47985581493⟩,⟨false,48079003043⟩⟩, ⟨⟨true,4753261113⟩,⟨true,4740515790⟩⟩,
        ⟨⟨false,483474967⟩,⟨false,485148766⟩⟩, ⟨⟨true,50618945⟩,⟨true,50403428⟩⟩,
        ⟨⟨false,5340478⟩,⟨false,5368012⟩⟩, ⟨⟨true,576524⟩,⟨true,572918⟩⟩,
        ⟨⟨false,62015⟩,⟨false,62620⟩⟩, ⟨⟨true,6945⟩,⟨true,6705⟩⟩,
        ⟨⟨false,667⟩,⟨false,867⟩⟩, ⟨⟨true,202⟩,⟨true,8⟩⟩], [
        ⟨⟨false,6105250266090⟩,⟨false,6107548682521⟩⟩,
        ⟨⟨true,514614444603⟩,⟨true,513991035488⟩⟩,
        ⟨⟨false,48228259494⟩,⟨false,48321977694⟩⟩, ⟨⟨true,4778614793⟩,⟨true,4765817204⟩⟩,
        ⟨⟨false,486155954⟩,⟨false,487837626⟩⟩, ⟨⟨true,50907708⟩,⟨true,50691082⟩⟩,
        ⟨⟨false,5371652⟩,⟨false,5399331⟩⟩, ⟨⟨true,579951⟩,⟨true,576325⟩⟩,
        ⟨⟨false,62394⟩,⟨false,62997⟩⟩, ⟨⟨true,6986⟩,⟨true,6749⟩⟩,
        ⟨⟨false,673⟩,⟨false,872⟩⟩, ⟨⟨true,202⟩,⟨true,8⟩⟩, ⟨⟨true,61⟩,⟨false,133⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,6297292934564⟩,⟨false,6299634483419⟩⟩, [
        ⟨⟨false,6273189664090⟩,⟨false,6275542219950⟩⟩,
        ⟨⟨true,509927070948⟩,⟨true,509291337054⟩⟩,
        ⟨⟨false,48027362407⟩,⟨false,48121108420⟩⟩, ⟨⟨true,4752389247⟩,⟨true,4739633816⟩⟩,
        ⟨⟨false,483494609⟩,⟨false,485168766⟩⟩, ⟨⟨true,50618499⟩,⟨true,50402930⟩⟩,
        ⟨⟨false,5340469⟩,⟨false,5368052⟩⟩, ⟨⟨true,576541⟩,⟨true,572887⟩⟩,
        ⟨⟨false,61999⟩,⟨false,62652⟩⟩, ⟨⟨true,6962⟩,⟨true,6674⟩⟩,
        ⟨⟨false,651⟩,⟨false,899⟩⟩, ⟨⟨true,219⟩,⟨false,23⟩⟩], [
        ⟨⟨false,6297292934564⟩,⟨false,6299634483419⟩⟩,
        ⟨⟨true,512306868728⟩,⟨true,511670200120⟩⟩,
        ⟨⟨false,48270050316⟩,⟨false,48364092986⟩⟩, ⟨⟨true,4777742694⟩,⟨true,4764934992⟩⟩,
        ⟨⟨false,486175603⟩,⟨false,487857632⟩⟩, ⟨⟨true,50907262⟩,⟨true,50690584⟩⟩,
        ⟨⟨false,5371643⟩,⟨false,5399371⟩⟩, ⟨⟨true,579968⟩,⟨true,576294⟩⟩,
        ⟨⟨false,62378⟩,⟨false,63029⟩⟩, ⟨⟨true,7003⟩,⟨true,6718⟩⟩,
        ⟨⟨false,657⟩,⟨false,904⟩⟩, ⟨⟨true,219⟩,⟨false,23⟩⟩, ⟨⟨true,77⟩,⟨false,165⟩⟩,
        ⟨⟨true,145⟩,⟨false,95⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,6384775724579⟩,⟨false,6387146050437⟩⟩, [
        ⟨⟨false,6360591025628⟩,⟨false,6362972571369⟩⟩,
        ⟨⟨true,506236587354⟩,⟨true,505594825070⟩⟩,
        ⟨⟨false,48189682784⟩,⟨false,48283900278⟩⟩, ⟨⟨true,4744970907⟩,⟨true,4732185545⟩⟩,
        ⟨⟨false,483845409⟩,⟨false,485521573⟩⟩, ⟨⟨true,50601425⟩,⟨true,50385694⟩⟩,
        ⟨⟨false,5341298⟩,⟨false,5368938⟩⟩, ⟨⟨true,576522⟩,⟨true,572819⟩⟩,
        ⟨⟨false,61983⟩,⟨false,62684⟩⟩, ⟨⟨true,6978⟩,⟨true,6642⟩⟩,
        ⟨⟨false,635⟩,⟨false,931⟩⟩, ⟨⟨true,235⟩,⟨false,55⟩⟩], [
        ⟨⟨false,6384775724579⟩,⟨false,6387146050437⟩⟩,
        ⟨⟨true,508612664098⟩,⟨true,507969971587⟩⟩,
        ⟨⟨false,48432546744⟩,⟨false,48527060806⟩⟩, ⟨⟨true,4770315776⟩,⟨true,4757478131⟩⟩,
        ⟨⟨false,486526831⟩,⟨false,488210866⟩⟩, ⟨⟨true,50890167⟩,⟨true,50673326⟩⟩,
        ⟨⟨false,5372473⟩,⟨false,5400258⟩⟩, ⟨⟨true,579949⟩,⟨true,576226⟩⟩,
        ⟨⟨false,62362⟩,⟨false,63061⟩⟩, ⟨⟨true,7019⟩,⟨true,6686⟩⟩,
        ⟨⟨false,641⟩,⟨false,936⟩⟩, ⟨⟨true,235⟩,⟨false,55⟩⟩, ⟨⟨true,93⟩,⟨false,197⟩⟩,
        ⟨⟨true,161⟩,⟨false,127⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,6423323419824⟩,⟨false,6425710522018⟩⟩, [
        ⟨⟨false,6399035387442⟩,⟨false,6401433856393⟩⟩,
        ⟨⟨true,503441851859⟩,⟨true,502797230936⟩⟩,
        ⟨⟨false,48395716546⟩,⟨false,48490321134⟩⟩, ⟨⟨true,4729565952⟩,⟨true,4716740005⟩⟩,
        ⟨⟨false,485013156⟩,⟨false,486693228⟩⟩, ⟨⟨true,50511756⟩,⟨true,50295611⟩⟩,
        ⟨⟨false,5348251⟩,⟨false,5375972⟩⟩, ⟨⟨true,575997⟩,⟨true,572242⟩⟩,
        ⟨⟨false,62002⟩,⟨false,62751⟩⟩, ⟨⟨true,6994⟩,⟨true,6610⟩⟩,
        ⟨⟨false,619⟩,⟨false,963⟩⟩, ⟨⟨true,251⟩,⟨false,87⟩⟩], [
        ⟨⟨false,6423323419824⟩,⟨false,6425710522018⟩⟩,
        ⟨⟨true,505810202629⟩,⟨true,505164655699⟩⟩,
        ⟨⟨false,48639166174⟩,⟨false,48734067444⟩⟩, ⟨⟨true,4754865831⟩,⟨true,4741987567⟩⟩,
        ⟨⟨false,487698079⟩,⟨false,489386024⟩⟩, ⟨⟨true,50800221⟩,⟨true,50582969⟩⟩,
        ⟨⟨false,5379446⟩,⟨false,5407312⟩⟩, ⟨⟨true,579422⟩,⟨true,575647⟩⟩,
        ⟨⟨false,62381⟩,⟨false,63128⟩⟩, ⟨⟨true,7035⟩,⟨true,6654⟩⟩,
        ⟨⟨false,625⟩,⟨false,968⟩⟩, ⟨⟨true,251⟩,⟨false,87⟩⟩, ⟨⟨true,109⟩,⟨false,229⟩⟩,
        ⟨⟨true,177⟩,⟨false,159⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,6439752944607⟩,⟨false,6442148974561⟩⟩, [
        ⟨⟨false,6415376565281⟩,⟨false,6417784033759⟩⟩,
        ⟨⟨true,501751899105⟩,⟨true,501105707712⟩⟩,
        ⟨⟨false,48571722235⟩,⟨false,48666581465⟩⟩, ⟨⟨true,4711104492⟩,⟨true,4698240807⟩⟩,
        ⟨⟨false,486963477⟩,⟨false,488648619⟩⟩, ⟨⟨true,50304271⟩,⟨true,50087459⟩⟩,
        ⟨⟨false,5370456⟩,⟨false,5398302⟩⟩, ⟨⟨true,573625⟩,⟨true,569810⟩⟩,
        ⟨⟨false,62238⟩,⟨false,63035⟩⟩, ⟨⟨true,6990⟩,⟨true,6558⟩⟩,
        ⟨⟨false,603⟩,⟨false,995⟩⟩, ⟨⟨true,267⟩,⟨false,119⟩⟩], [
        ⟨⟨false,6439752944607⟩,⟨false,6442148974561⟩⟩,
        ⟨⟨true,504110982170⟩,⟨true,503463867807⟩⟩,
        ⟨⟨false,48816150892⟩,⟨false,48911307181⟩⟩, ⟨⟨true,4736300206⟩,⟨true,4723384116⟩⟩,
        ⟨⟨false,489659555⟩,⟨false,491352591⟩⟩, ⟨⟨true,50591532⟩,⟨true,50373610⟩⟩,
        ⟨⟨false,5401783⟩,⟨false,5429773⟩⟩, ⟨⟨true,577035⟩,⟨true,573200⟩⟩,
        ⟨⟨false,62617⟩,⟨false,63415⟩⟩, ⟨⟨true,7031⟩,⟨true,6602⟩⟩,
        ⟨⟨false,609⟩,⟨false,1000⟩⟩, ⟨⟨true,267⟩,⟨false,119⟩⟩, ⟨⟨true,125⟩,⟨false,261⟩⟩,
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
        (hz : (⟨⟨false,782344812071⟩,⟨false,792917039262⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 2 bands d0 d1 θ :=
    enclose (p := 2) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,782344812071⟩,⟨false,792917039262⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA112) (ab := accB112)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z89B0
