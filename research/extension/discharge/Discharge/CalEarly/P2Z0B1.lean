import Discharge.CalEarly.P2Z0D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z0B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P2Z0D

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

private def midA : Iv := ⟨⟨false,14539307611406⟩,⟨false,14541388265576⟩⟩
private def halfA : Iv := ⟨⟨false,3793224083812⟩,⟨false,3793272381491⟩⟩
private def midB : Iv := ⟨⟨false,22336865442065⟩,⟨false,22339062794389⟩⟩
private def halfB : Iv := ⟨⟨false,4004333746841⟩,⟨false,4004402147327⟩⟩
private def midDiff : Iv := ⟨⟨true,7797674528816⟩,⟨true,7797557830656⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3883423706156⟩,⟨true,3883364405296⟩⟩,
    ⟨⟨false,129374358030⟩,⟨false,129374796101⟩⟩, ⟨⟨false,811505456⟩,⟨false,811603661⟩⟩,
    ⟨⟨true,15791696⟩,⟨true,15790655⟩⟩, ⟨⟨true,768939⟩,⟨true,768870⟩⟩,
    ⟨⟨false,15114⟩,⟨false,15121⟩⟩, ⟨⟨false,808⟩,⟨false,812⟩⟩, ⟨⟨true,10⟩,⟨true,8⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3883360541918⟩,⟨false,3883427602107⟩⟩,
    ⟨⟨false,131891550739⟩,⟨false,131892555677⟩⟩, ⟨⟨false,1164244358⟩,⟨false,1164342346⟩⟩,
    ⟨⟨true,13633457⟩,⟨true,13633306⟩⟩, ⟨⟨true,1033117⟩,⟨true,1033016⟩⟩,
    ⟨⟨false,11017⟩,⟨false,11022⟩⟩, ⟨⟨false,1329⟩,⟨false,1333⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1135297793157⟩,⟨false,1135618061018⟩⟩, [
        ⟨⟨false,1129201857602⟩,⟨false,1129525705919⟩⟩,
        ⟨⟨true,116842564696⟩,⟨true,116740080066⟩⟩,
        ⟨⟨false,12145518208⟩,⟨false,12163901770⟩⟩, ⟨⟨true,1274185797⟩,⟨true,1271396466⟩⟩,
        ⟨⟨false,133881318⟩,⟨false,134272125⟩⟩, ⟨⟨true,14230653⟩,⟨true,14178315⟩⟩,
        ⟨⟨false,1509643⟩,⟨false,1516474⟩⟩, ⟨⟨true,162453⟩,⟨true,161552⟩⟩,
        ⟨⟨false,17359⟩,⟨false,17502⟩⟩, ⟨⟨true,1913⟩,⟨true,1856⟩⟩,
        ⟨⟨false,179⟩,⟨false,228⟩⟩, ⟨⟨true,48⟩,⟨false,2⟩⟩], [
        ⟨⟨false,1135297793157⟩,⟨false,1135618061018⟩⟩,
        ⟨⟨true,117480769989⟩,⟨true,117378223267⟩⟩,
        ⟨⟨false,12212718327⟩,⟨false,12231157276⟩⟩, ⟨⟨true,1281313994⟩,⟨true,1278513319⟩⟩,
        ⟨⟨false,134639116⟩,⟨false,135031747⟩⟩, ⟨⟨true,14312017⟩,⟨true,14259422⟩⟩,
        ⟨⟨false,1518364⟩,⟨false,1525234⟩⟩, ⟨⟨true,163397⟩,⟨true,162493⟩⟩,
        ⟨⟨false,17461⟩,⟨false,17602⟩⟩, ⟨⟨true,1922⟩,⟨true,1867⟩⟩,
        ⟨⟨false,180⟩,⟨false,228⟩⟩, ⟨⟨true,48⟩,⟨false,2⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1922604974766⟩,⟨false,1923097158206⟩⟩, [
        ⟨⟨false,1914290328131⟩,⟨false,1914788165926⟩⟩,
        ⟨⟨true,175480891800⟩,⟨true,175317056260⟩⟩,
        ⟨⟨false,16569994860⟩,⟨false,16597023012⟩⟩, ⟨⟨true,1613285755⟩,⟨true,1609502510⟩⟩,
        ⟨⟨false,160001826⟩,⟨false,160497258⟩⟩, ⟨⟨true,16279617⟩,⟨true,16216748⟩⟩,
        ⟨⟨false,1670192⟩,⟨false,1678078⟩⟩, ⟨⟨true,175321⟩,⟨true,174291⟩⟩,
        ⟨⟨false,18358⟩,⟨false,18555⟩⟩, ⟨⟨true,2020⟩,⟨true,1914⟩⟩,
        ⟨⟨false,165⟩,⟨false,262⟩⟩, ⟨⟨true,80⟩,⟨false,18⟩⟩], [
        ⟨⟨false,1922604974766⟩,⟨false,1923097158206⟩⟩,
        ⟨⟨true,176288659849⟩,⟨true,176124750943⟩⟩,
        ⟨⟨false,16650294066⟩,⟨false,16677392534⟩⟩, ⟨⟨true,1621438571⟩,⟨true,1617641645⟩⟩,
        ⟨⟨false,160840147⟩,⟨false,161337686⟩⟩, ⟨⟨true,16367409⟩,⟨true,16304254⟩⟩,
        ⟨⟨false,1679424⟩,⟨false,1687351⟩⟩, ⟨⟨true,176307⟩,⟨true,175273⟩⟩,
        ⟨⟨false,18463⟩,⟨false,18660⟩⟩, ⟨⟨true,2029⟩,⟨true,1925⟩⟩,
        ⟨⟨false,166⟩,⟨false,262⟩⟩, ⟨⟨true,80⟩,⟨false,18⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2452619340771⟩,⟨false,2453193783984⟩⟩, [
        ⟨⟨false,2443733083916⟩,⟨false,2444314077614⟩⟩,
        ⟨⟨true,199683958868⟩,⟨true,199483400080⟩⟩,
        ⟨⟨false,17709882754⟩,⟨false,17740401420⟩⟩, ⟨⟨true,1668895824⟩,⟨true,1664848458⟩⟩,
        ⟨⟨false,162756640⟩,⟨false,163270419⟩⟩, ⟨⟨true,16420867⟩,⟨true,16356749⟩⟩,
        ⟨⟨false,1677414⟩,⟨false,1685415⟩⟩, ⟨⟨true,175728⟩,⟨true,174649⟩⟩,
        ⟨⟨false,18357⟩,⟨false,18603⟩⟩, ⟨⟨true,2052⟩,⟨true,1898⟩⟩,
        ⟨⟨false,149⟩,⟨false,294⟩⟩, ⟨⟨true,112⟩,⟨false,34⟩⟩], [
        ⟨⟨false,2452619340771⟩,⟨false,2453193783984⟩⟩,
        ⟨⟨true,200519486505⟩,⟨true,200318848279⟩⟩,
        ⟨⟨false,17791563387⟩,⟨false,17822155312⟩⟩, ⟨⟨true,1677119148⟩,⟨true,1673057804⟩⟩,
        ⟨⟨false,163598593⟩,⟨false,164114501⟩⟩, ⟨⟨true,16508852⟩,⟨true,16444445⟩⟩,
        ⟨⟨false,1686658⟩,⟨false,1694698⟩⟩, ⟨⟨true,176714⟩,⟨true,175631⟩⟩,
        ⟨⟨false,18462⟩,⟨false,18708⟩⟩, ⟨⟨true,2061⟩,⟨true,1909⟩⟩,
        ⟨⟨false,150⟩,⟨false,294⟩⟩, ⟨⟨true,112⟩,⟨false,34⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2798989158667⟩,⟨false,2799595686831⟩⟩, [
        ⟨⟨false,2790043334466⟩,⟨false,2790656577619⟩⟩,
        ⟨⟨true,205415459270⟩,⟨true,205192633393⟩⟩,
        ⟨⟨false,17828370992⟩,⟨false,17859820187⟩⟩, ⟨⟨true,1671653543⟩,⟨true,1667572970⟩⟩,
        ⟨⟨false,162822923⟩,⟨false,163337879⟩⟩, ⟨⟨true,16422599⟩,⟨true,16358404⟩⟩,
        ⟨⟨false,1677437⟩,⟨false,1685486⟩⟩, ⟨⟨true,175760⟩,⟨true,174633⟩⟩,
        ⟨⟨false,18341⟩,⟨false,18635⟩⟩, ⟨⟨true,2084⟩,⟨true,1882⟩⟩,
        ⟨⟨false,133⟩,⟨false,326⟩⟩, ⟨⟨true,144⟩,⟨false,50⟩⟩], [
        ⟨⟨false,2798989158667⟩,⟨false,2799595686831⟩⟩,
        ⟨⟨true,206252359148⟩,⟨true,206029450869⟩⟩,
        ⟨⟨false,17910084944⟩,⟨false,17941607641⟩⟩, ⟨⟨true,1679877719⟩,⟨true,1675783159⟩⟩,
        ⟨⟨false,163664898⟩,⟨false,164181983⟩⟩, ⟨⟨true,16510584⟩,⟨true,16446100⟩⟩,
        ⟨⟨false,1686681⟩,⟨false,1694769⟩⟩, ⟨⟨true,176746⟩,⟨true,175615⟩⟩,
        ⟨⟨false,18446⟩,⟨false,18740⟩⟩, ⟨⟨true,2093⟩,⟨true,1893⟩⟩,
        ⟨⟨false,134⟩,⟨false,326⟩⟩, ⟨⟨true,144⟩,⟨false,50⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,3018718020575⟩,⟨false,3019345719476⟩⟩, [
        ⟨⟨false,3009746206949⟩,⟨false,3010380737249⟩⟩,
        ⟨⟨true,202603788241⟩,⟨true,202367106657⟩⟩,
        ⟨⟨false,17880031655⟩,⟨false,17911872139⟩⟩, ⟨⟨true,1670569796⟩,⟨true,1666476650⟩⟩,
        ⟨⟨false,162847336⟩,⟨false,163362735⟩⟩, ⟨⟨true,16422041⟩,⟨true,16357791⟩⟩,
        ⟨⟨false,1677432⟩,⟨false,1685529⟩⟩, ⟨⟨true,175776⟩,⟨true,174601⟩⟩,
        ⟨⟨false,18325⟩,⟨false,18667⟩⟩, ⟨⟨true,2100⟩,⟨true,1850⟩⟩,
        ⟨⟨false,117⟩,⟨false,358⟩⟩, ⟨⟨true,160⟩,⟨false,82⟩⟩], [
        ⟨⟨false,3018718020575⟩,⟨false,3019345719476⟩⟩,
        ⟨⟨true,203440141395⟩,⟨true,203203380688⟩⟩,
        ⟨⟨false,17961757895⟩,⟨false,17993671942⟩⟩, ⟨⟨true,1678793682⟩,⟨true,1674686546⟩⟩,
        ⟨⟨false,163689318⟩,⟨false,164206845⟩⟩, ⟨⟨true,16510026⟩,⟨true,16445487⟩⟩,
        ⟨⟨false,1686676⟩,⟨false,1694812⟩⟩, ⟨⟨true,176762⟩,⟨true,175583⟩⟩,
        ⟨⟨false,18430⟩,⟨false,18772⟩⟩, ⟨⟨true,2109⟩,⟨true,1861⟩⟩,
        ⟨⟨false,118⟩,⟨false,358⟩⟩, ⟨⟨true,160⟩,⟨false,82⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩,
        ⟨⟨true,144⟩,⟨false,96⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,3154026916813⟩,⟨false,3154678646970⟩⟩, [
        ⟨⟨false,3144928728574⟩,⟨false,3145587596531⟩⟩,
        ⟨⟨true,196881914380⟩,⟨true,196636348248⟩⟩,
        ⟨⟨false,18132001553⟩,⟨false,18164515844⟩⟩, ⟨⟨true,1659064746⟩,⟨true,1654924935⟩⟩,
        ⟨⟨false,163389758⟩,⟨false,163908303⟩⟩, ⟨⟨true,16395766⟩,⟨true,16331282⟩⟩,
        ⟨⟨false,1678715⟩,⟨false,1686869⟩⟩, ⟨⟨true,175734⟩,⟨true,174511⟩⟩,
        ⟨⟨false,18309⟩,⟨false,18699⟩⟩, ⟨⟨true,2116⟩,⟨true,1818⟩⟩,
        ⟨⟨false,101⟩,⟨false,390⟩⟩, ⟨⟨true,176⟩,⟨false,114⟩⟩], [
        ⟨⟨false,3154026916813⟩,⟨false,3154678646970⟩⟩,
        ⟨⟨true,197712495980⟩,⟨true,197466858873⟩⟩,
        ⟨⟨false,18214000032⟩,⟨false,18246587731⟩⟩, ⟨⟨true,1667275447⟩,⟨true,1663121609⟩⟩,
        ⟨⟨false,164232392⟩,⟨false,164753072⟩⟩, ⟨⟨true,16483718⟩,⟨true,16418947⟩⟩,
        ⟨⟨false,1687963⟩,⟨false,1696152⟩⟩, ⟨⟨true,176720⟩,⟨true,175493⟩⟩,
        ⟨⟨false,18414⟩,⟨false,18804⟩⟩, ⟨⟨true,2125⟩,⟨true,1829⟩⟩,
        ⟨⟨false,102⟩,⟨false,390⟩⟩, ⟨⟨true,176⟩,⟨false,114⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩,
        ⟨⟨true,160⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,3234913086775⟩,⟨false,3235585865096⟩⟩, [
        ⟨⟨false,3225602032562⟩,⟨false,3226282246519⟩⟩,
        ⟨⟨true,191070774699⟩,⟨true,190819386664⟩⟩,
        ⟨⟨false,18556467847⟩,⟨false,18589735577⟩⟩, ⟨⟨true,1627631715⟩,⟨true,1623414834⟩⟩,
        ⟨⟨false,165748165⟩,⟨false,166274550⟩⟩, ⟨⟨true,16216609⟩,⟨true,16151319⟩⟩,
        ⟨⟨false,1692471⟩,⟨false,1700732⟩⟩, ⟨⟨true,174687⟩,⟨true,173409⟩⟩,
        ⟨⟨false,18369⟩,⟨false,18807⟩⟩, ⟨⟨true,2131⟩,⟨true,1785⟩⟩, ⟨⟨false,85⟩,⟨false,422⟩⟩,
        ⟨⟨true,192⟩,⟨false,146⟩⟩], [
        ⟨⟨false,3234913086775⟩,⟨false,3235585865096⟩⟩,
        ⟨⟨true,191885593696⟩,⟨true,191634143409⟩⟩,
        ⟨⟨false,18639649220⟩,⟨false,18672990349⟩⟩, ⟨⟨true,1635752536⟩,⟨true,1631521560⟩⟩,
        ⟨⟨false,166597708⟩,⟨false,167126238⟩⟩, ⟨⟨true,16304023⟩,⟨true,16238446⟩⟩,
        ⟨⟨false,1701760⟩,⟨false,1710057⟩⟩, ⟨⟨true,175669⟩,⟨true,174391⟩⟩,
        ⟨⟨false,18474⟩,⟨false,18913⟩⟩, ⟨⟨true,2140⟩,⟨true,1796⟩⟩, ⟨⟨false,86⟩,⟨false,422⟩⟩,
        ⟨⟨true,192⟩,⟨false,146⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩, ⟨⟨true,176⟩,⟨false,160⟩⟩,
        ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,3281851760979⟩,⟨false,3282540695653⟩⟩, [
        ⟨⟨false,3272295600257⟩,⟨false,3272992184427⟩⟩,
        ⟨⟨true,186312271001⟩,⟨true,186057027470⟩⟩,
        ⟨⟨false,19044809596⟩,⟨false,19078757912⟩⟩, ⟨⟨true,1577160649⟩,⟨true,1572846839⟩⟩,
        ⟨⟨false,171000848⟩,⟨false,171539929⟩⟩, ⟨⟨true,15666269⟩,⟨true,15599276⟩⟩,
        ⟨⟨false,1750502⟩,⟨false,1759007⟩⟩, ⟨⟨true,168547⟩,⟨true,167199⟩⟩,
        ⟨⟨false,19003⟩,⟨false,19494⟩⟩, ⟨⟨true,2084⟩,⟨true,1690⟩⟩, ⟨⟨false,70⟩,⟨false,455⟩⟩,
        ⟨⟨true,208⟩,⟨false,178⟩⟩], [
        ⟨⟨false,3281851760979⟩,⟨false,3282540695653⟩⟩,
        ⟨⟨true,187101758215⟩,⟨true,186846458434⟩⟩,
        ⟨⟨false,19130627441⟩,⟨false,19164649800⟩⟩, ⟨⟨true,1585005190⟩,⟨true,1580677107⟩⟩,
        ⟨⟨false,171879531⟩,⟨false,172420794⟩⟩, ⟨⟨true,15750591⟩,⟨true,15683304⟩⟩,
        ⟨⟨false,1760119⟩,⟨false,1768661⟩⟩, ⟨⟨true,169496⟩,⟨true,168143⟩⟩,
        ⟨⟨false,19115⟩,⟨false,19602⟩⟩, ⟨⟨true,2093⟩,⟨true,1700⟩⟩, ⟨⟨false,71⟩,⟨false,455⟩⟩,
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
    ⟨true, ⟨⟨false,3033283102314⟩,⟨false,3034562709171⟩⟩, [
        ⟨⟨false,3016227474294⟩,⟨false,3017515238640⟩⟩,
        ⟨⟨true,319497652941⟩,⟨true,319137914412⟩⟩,
        ⟨⟨false,33973022411⟩,⟨false,34036594672⟩⟩, ⟨⟨true,3647472164⟩,⟨true,3637798293⟩⟩,
        ⟨⟨false,391729212⟩,⟨false,393096972⟩⟩, ⟨⟨true,42594545⟩,⟨true,42409245⟩⟩,
        ⟨⟨false,4614653⟩,⟨false,4639101⟩⟩, ⟨⟨true,507717⟩,⟨true,504524⟩⟩,
        ⟨⟨false,55395⟩,⟨false,55835⟩⟩, ⟨⟨true,6181⟩,⟨true,6091⟩⟩,
        ⟨⟨false,653⟩,⟨false,707⟩⟩, ⟨⟨true,102⟩,⟨true,52⟩⟩], [
        ⟨⟨false,3033283102314⟩,⟨false,3034562709171⟩⟩,
        ⟨⟨true,321324576810⟩,⟨true,320964270457⟩⟩,
        ⟨⟨false,34169696020⟩,⟨false,34233492864⟩⟩, ⟨⟨true,3668807935⟩,⟨true,3659091155⟩⟩,
        ⟨⟨false,394046220⟩,⟨false,395420768⟩⟩, ⟨⟨true,42848866⟩,⟨true,42662583⟩⟩,
        ⟨⟨false,4642472⟩,⟨false,4667064⟩⟩, ⟨⟨true,510806⟩,⟨true,507597⟩⟩,
        ⟨⟨false,55735⟩,⟨false,56176⟩⟩, ⟨⟨true,6221⟩,⟨true,6129⟩⟩,
        ⟨⟨false,656⟩,⟨false,711⟩⟩, ⟨⟨true,102⟩,⟨true,52⟩⟩, ⟨⟨true,13⟩,⟨false,37⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,4634878545475⟩,⟨false,4636719877428⟩⟩, [
        ⟨⟨false,4613053134407⟩,⟨false,4614906605643⟩⟩,
        ⟨⟨true,442166583603⟩,⟨true,441644298627⟩⟩,
        ⟨⟨false,43482457625⟩,⟨false,43568638686⟩⟩, ⟨⟨true,4396441196⟩,⟨true,4384150761⟩⟩,
        ⟨⟨false,450911246⟩,⟨false,452557904⟩⟩, ⟨⟨true,47360353⟩,⟨true,47146603⟩⟩,
        ⟨⟨false,4997131⟩,⟨false,5024434⟩⟩, ⟨⟨true,539134⟩,⟨true,535634⟩⟩,
        ⟨⟨false,57926⟩,⟨false,58432⟩⟩, ⟨⟨true,6418⟩,⟨true,6278⟩⟩,
        ⟨⟨false,648⟩,⟨false,752⟩⟩, ⟨⟨true,134⟩,⟨true,36⟩⟩], [
        ⟨⟨false,4634878545475⟩,⟨false,4636719877428⟩⟩,
        ⟨⟨true,444367988898⟩,⟨true,443845022601⟩⟩,
        ⟨⟨false,43708817532⟩,⟨false,43795268061⟩⟩, ⟨⟨true,4420159982⟩,⟨true,4407820005⟩⟩,
        ⟨⟨false,453420131⟩,⟨false,455074366⟩⟩, ⟨⟨true,47630371⟩,⟨true,47415558⟩⟩,
        ⟨⟨false,5026232⟩,⟨false,5053683⟩⟩, ⟨⟨true,542330⟩,⟨true,538809⟩⟩,
        ⟨⟨false,58274⟩,⟨false,58782⟩⟩, ⟨⟨true,6459⟩,⟨true,6318⟩⟩,
        ⟨⟨false,652⟩,⟨false,756⟩⟩, ⟨⟨true,134⟩,⟨true,36⟩⟩, ⟨⟨true,29⟩,⟨false,69⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,5453023582302⟩,⟨false,5455094267997⟩⟩, [
        ⟨⟨false,5430249957721⟩,⟨false,5432334183958⟩⟩,
        ⟨⟨true,480938663976⟩,⟨true,480343978020⟩⟩,
        ⟨⟨false,45372832360⟩,⟨false,45465870053⟩⟩, ⟨⟨true,4491833890⟩,⟨true,4479017438⟩⟩,
        ⟨⟨false,455782609⟩,⟨false,457466449⟩⟩, ⟨⟨true,47617889⟩,⟨true,47401585⟩⟩,
        ⟨⟨false,5010678⟩,⟨false,5038182⟩⟩, ⟨⟨true,539897⟩,⟨true,536343⟩⟩,
        ⟨⟨false,57944⟩,⟨false,58500⟩⟩, ⟨⟨true,6450⟩,⟨true,6262⟩⟩,
        ⟨⟨false,632⟩,⟨false,784⟩⟩, ⟨⟨true,166⟩,⟨true,20⟩⟩], [
        ⟨⟨false,5453023582302⟩,⟨false,5455094267997⟩⟩,
        ⟨⟨true,483187678039⟩,⟨true,482592286847⟩⟩,
        ⟨⟨false,45601635753⟩,⟨false,45694949293⟩⟩, ⟨⟨true,4515681206⟩,⟨true,4502814596⟩⟩,
        ⟨⟨false,458298298⟩,⟨false,459989763⟩⟩, ⟨⟨true,47888276⟩,⟨true,47670906⟩⟩,
        ⟨⟨false,5039798⟩,⟨false,5067452⟩⟩, ⟨⟨true,543095⟩,⟨true,539519⟩⟩,
        ⟨⟨false,58293⟩,⟨false,58850⟩⟩, ⟨⟨true,6491⟩,⟨true,6302⟩⟩,
        ⟨⟨false,636⟩,⟨false,788⟩⟩, ⟨⟨true,166⟩,⟨true,20⟩⟩, ⟨⟨true,45⟩,⟨false,101⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,5857362260641⟩,⟨false,5859518128937⟩⟩, [
        ⟨⟨false,5834510179922⟩,⟨false,5836679806483⟩⟩,
        ⟨⟨true,488135912995⟩,⟨true,487509059761⟩⟩,
        ⟨⟨false,45528817174⟩,⟨false,45623227000⟩⟩, ⟨⟨true,4495613555⟩,⟨true,4482746635⟩⟩,
        ⟨⟨false,455876543⟩,⟨false,457562206⟩⟩, ⟨⟨true,47620421⟩,⟨true,47404014⟩⟩,
        ⟨⟨false,5010724⟩,⟨false,5038277⟩⟩, ⟨⟨true,539929⟩,⟨true,536327⟩⟩,
        ⟨⟨false,57928⟩,⟨false,58532⟩⟩, ⟨⟨true,6482⟩,⟨true,6246⟩⟩,
        ⟨⟨false,616⟩,⟨false,816⟩⟩, ⟨⟨true,198⟩,⟨true,4⟩⟩], [
        ⟨⟨false,5857362260641⟩,⟨false,5859518128937⟩⟩,
        ⟨⟨true,490386806921⟩,⟨true,489759243752⟩⟩,
        ⟨⟨false,45757667805⟩,⟨false,45852353859⟩⟩, ⟨⟨true,4519462116⟩,⟨true,4506545025⟩⟩,
        ⟨⟨false,458392265⟩,⟨false,460085555⟩⟩, ⟨⟨true,47890808⟩,⟨true,47673335⟩⟩,
        ⟨⟨false,5039844⟩,⟨false,5067547⟩⟩, ⟨⟨true,543127⟩,⟨true,539503⟩⟩,
        ⟨⟨false,58277⟩,⟨false,58882⟩⟩, ⟨⟨true,6523⟩,⟨true,6286⟩⟩,
        ⟨⟨false,620⟩,⟨false,820⟩⟩, ⟨⟨true,198⟩,⟨true,4⟩⟩, ⟨⟨true,61⟩,⟨false,133⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,6050684313890⟩,⟨false,6052882094239⟩⟩, [
        ⟨⟨false,6027810861315⟩,⟨false,6030022522073⟩⟩,
        ⟨⟨true,485796762401⟩,⟨true,485155406973⟩⟩,
        ⟨⟨false,45571255112⟩,⟨false,45666022155⟩⟩, ⟨⟨true,4494726527⟩,⟨true,4481848539⟩⟩,
        ⟨⟨false,455896552⟩,⟨false,457582605⟩⟩, ⟨⟨true,47619968⟩,⟨true,47403507⟩⟩,
        ⟨⟨false,5010716⟩,⟨false,5038317⟩⟩, ⟨⟨true,539946⟩,⟨true,536296⟩⟩,
        ⟨⟨false,57912⟩,⟨false,58564⟩⟩, ⟨⟨true,6499⟩,⟨true,6215⟩⟩,
        ⟨⟨false,600⟩,⟨false,848⟩⟩, ⟨⟨true,215⟩,⟨false,27⟩⟩], [
        ⟨⟨false,6050684313890⟩,⟨false,6052882094239⟩⟩,
        ⟨⟨true,488047208635⟩,⟨true,487405145982⟩⟩,
        ⟨⟨false,45800115849⟩,⟨false,45895159113⟩⟩, ⟨⟨true,4518574849⟩,⟨true,4505646688⟩⟩,
        ⟨⟨false,458412281⟩,⟨false,460105959⟩⟩, ⟨⟨true,47890355⟩,⟨true,47672828⟩⟩,
        ⟨⟨false,5039836⟩,⟨false,5067587⟩⟩, ⟨⟨true,543144⟩,⟨true,539472⟩⟩,
        ⟨⟨false,58261⟩,⟨false,58914⟩⟩, ⟨⟨true,6540⟩,⟨true,6255⟩⟩,
        ⟨⟨false,604⟩,⟨false,852⟩⟩, ⟨⟨true,215⟩,⟨false,27⟩⟩, ⟨⟨true,77⟩,⟨false,165⟩⟩,
        ⟨⟨true,145⟩,⟨false,95⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,6140104146918⟩,⟨false,6142330569357⟩⟩, [
        ⟨⟨false,6117147281587⟩,⟨false,6119387825219⟩⟩,
        ⟨⟨true,482020702616⟩,⟨true,481372632769⟩⟩,
        ⟨⟨false,45737485533⟩,⟨false,45832780772⟩⟩, ⟨⟨true,4487124153⟩,⟨true,4474212415⟩⟩,
        ⟨⟨false,456256250⟩,⟨false,457944546⟩⟩, ⟨⟨true,47602452⟩,⟨true,47385817⟩⟩,
        ⟨⟨false,5011570⟩,⟨false,5039225⟩⟩, ⟨⟨true,539924⟩,⟨true,536225⟩⟩,
        ⟨⟨false,57896⟩,⟨false,58596⟩⟩, ⟨⟨true,6515⟩,⟨true,6183⟩⟩,
        ⟨⟨false,584⟩,⟨false,880⟩⟩, ⟨⟨true,231⟩,⟨false,59⟩⟩], [
        ⟨⟨false,6140104146918⟩,⟨false,6142330569357⟩⟩,
        ⟨⟨true,484267334460⟩,⟨true,483618562531⟩⟩,
        ⟨⟨false,45966526835⟩,⟨false,46062098199⟩⟩, ⟨⟨true,4510963672⟩,⟨true,4498001751⟩⟩,
        ⟨⟨false,458772418⟩,⟨false,460468340⟩⟩, ⟨⟨true,47872817⟩,⟨true,47655116⟩⟩,
        ⟨⟨false,5040691⟩,⟨false,5068497⟩⟩, ⟨⟨true,543122⟩,⟨true,539401⟩⟩,
        ⟨⟨false,58245⟩,⟨false,58946⟩⟩, ⟨⟨true,6556⟩,⟨true,6223⟩⟩,
        ⟨⟨false,588⟩,⟨false,884⟩⟩, ⟨⟨true,231⟩,⟨false,59⟩⟩, ⟨⟨true,93⟩,⟨false,197⟩⟩,
        ⟨⟨true,161⟩,⟨false,127⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,6180119189882⟩,⟨false,6182362647856⟩⟩, [
        ⟨⟨false,6157055051826⟩,⟨false,6159312801510⟩⟩,
        ⟨⟨true,479119716820⟩,⟨true,478468433291⟩⟩,
        ⟨⟨false,45951337937⟩,⟨false,46047070712⟩⟩, ⟨⟨true,4471136195⟩,⟨true,4458178436⟩⟩,
        ⟨⟨false,457468018⟩,⟨false,459160759⟩⟩, ⟨⟨true,47509421⟩,⟨true,47292318⟩⟩,
        ⟨⟨false,5018782⟩,⟨false,5046522⟩⟩, ⟨⟨true,539380⟩,⟨true,535629⟩⟩,
        ⟨⟨false,57916⟩,⟨false,58664⟩⟩, ⟨⟨true,6531⟩,⟨true,6151⟩⟩,
        ⟨⟨false,568⟩,⟨false,912⟩⟩, ⟨⟨true,247⟩,⟨false,91⟩⟩], [
        ⟨⟨false,6180119189882⟩,⟨false,6182362647856⟩⟩,
        ⟨⟨true,481358328985⟩,⟨true,480706348435⟩⟩,
        ⟨⟨false,46180987081⟩,⟨false,46276996101⟩⟩, ⟨⟨true,4494929033⟩,⟨true,4481921047⟩⟩,
        ⟨⟨false,459987819⟩,⟨false,461688190⟩⟩, ⟨⟨true,47779500⟩,⟨true,47561331⟩⟩,
        ⟨⟨false,5047925⟩,⟨false,5075815⟩⟩, ⟨⟨true,542575⟩,⟨true,538802⟩⟩,
        ⟨⟨false,58265⟩,⟨false,59014⟩⟩, ⟨⟨true,6572⟩,⟨true,6191⟩⟩,
        ⟨⟨false,572⟩,⟨false,916⟩⟩, ⟨⟨true,247⟩,⟨false,91⟩⟩, ⟨⟨true,109⟩,⟨false,229⟩⟩,
        ⟨⟨true,177⟩,⟨false,159⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,6197443246580⟩,⟨false,6199695939264⟩⟩, [
        ⟨⟨false,6174286037280⟩,⟨false,6176553108734⟩⟩,
        ⟨⟨true,477338666550⟩,⟨true,476685632128⟩⟩,
        ⟨⟨false,46136733306⟩,⟨false,46232756785⟩⟩, ⟨⟨true,4451700211⟩,⟨true,4438699291⟩⟩,
        ⟨⟨false,459520167⟩,⟨false,461218715⟩⟩, ⟨⟨true,47291227⟩,⟨true,47073360⟩⟩,
        ⟨⟨false,5042121⟩,⟨false,5069998⟩⟩, ⟨⟨true,536887⟩,⟨true,533077⟩⟩,
        ⟨⟨false,58165⟩,⟨false,58962⟩⟩, ⟨⟨true,6527⟩,⟨true,6096⟩⟩,
        ⟨⟨false,552⟩,⟨false,944⟩⟩, ⟨⟨true,263⟩,⟨false,123⟩⟩], [
        ⟨⟨false,6197443246580⟩,⟨false,6199695939264⟩⟩,
        ⟨⟨true,479567520678⟩,⟨true,478913793007⟩⟩,
        ⟨⟨false,46367412708⟩,⟨false,46463712832⟩⟩, ⟨⟨true,4475383497⟩,⟨true,4462332246⟩⟩,
        ⟨⟨false,462051698⟩,⟨false,463757892⟩⟩, ⟨⟨true,47560042⟩,⟨true,47341107⟩⟩,
        ⟨⟨false,5071401⟩,⟨false,5099430⟩⟩, ⟨⟨true,540065⟩,⟨true,536234⟩⟩,
        ⟨⟨false,58517⟩,⟨false,59317⟩⟩, ⟨⟨true,6565⟩,⟨true,6136⟩⟩,
        ⟨⟨false,556⟩,⟨false,948⟩⟩, ⟨⟨true,263⟩,⟨false,123⟩⟩, ⟨⟨true,125⟩,⟨false,261⟩⟩,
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
        (hz : (⟨⟨true,1088939400586⟩,⟨true,1078367173396⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 2 bands d0 d1 θ :=
    enclose (p := 2) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,1088939400586⟩,⟨true,1078367173396⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA112) (ab := accB112)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z0B1
