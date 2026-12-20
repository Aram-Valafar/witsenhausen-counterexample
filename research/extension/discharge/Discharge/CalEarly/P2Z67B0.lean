import Discharge.CalEarly.P2Z67D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z67B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P2Z67D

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

private def midA : Iv := ⟨⟨false,14815558805999⟩,⟨false,14817637596380⟩⟩
private def halfA : Iv := ⟨⟨false,3799534506351⟩,⟨false,3799582360549⟩⟩
private def midB : Iv := ⟨⟨false,22628435381683⟩,⟨false,22630630077897⟩⟩
private def halfB : Iv := ⟨⟨false,4013342069328⟩,⟨false,4013410120973⟩⟩
private def midDiff : Iv := ⟨⟨true,7812992481518⟩,⟨true,7812876575681⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3891359875015⟩,⟨true,3891298186404⟩⟩,
    ⟨⟨false,129430019798⟩,⟨false,129430447671⟩⟩, ⟨⟨false,824542334⟩,⟨false,824640350⟩⟩,
    ⟨⟨true,15656139⟩,⟨true,15655114⟩⟩, ⟨⟨true,777380⟩,⟨true,777312⟩⟩,
    ⟨⟨false,14887⟩,⟨false,14893⟩⟩, ⟨⟨false,819⟩,⟨false,822⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3891299052049⟩,⟨false,3891359041832⟩⟩,
    ⟨⟨false,132022365261⟩,⟨false,132023359061⟩⟩, ⟨⟨false,1177231283⟩,⟨false,1177329096⟩⟩,
    ⟨⟨true,13616366⟩,⟨true,13616231⟩⟩, ⟨⟨true,1045420⟩,⟨true,1045322⟩⟩,
    ⟨⟨false,10914⟩,⟨false,10918⟩⟩, ⟨⟨false,1357⟩,⟨false,1360⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1173036433165⟩,⟨false,1173370330253⟩⟩, [
        ⟨⟨false,1166737115072⟩,⟨false,1167074937513⟩⟩,
        ⟨⟨true,120734280351⟩,⟨true,120625325396⟩⟩,
        ⟨⟨false,12550209651⟩,⟨false,12569805274⟩⟩, ⟨⟨true,1316779689⟩,⟨true,1313805364⟩⟩,
        ⟨⟨false,138351287⟩,⟨false,138767873⟩⟩, ⟨⟨true,14707813⟩,⟨true,14652061⟩⟩,
        ⟨⟨false,1560114⟩,⟨false,1567384⟩⟩, ⟨⟨true,167911⟩,⟨true,166956⟩⟩,
        ⟨⟨false,17939⟩,⟨false,18090⟩⟩, ⟨⟨true,1977⟩,⟨true,1920⟩⟩,
        ⟨⟨false,185⟩,⟨false,236⟩⟩, ⟨⟨true,49⟩,⟨false,1⟩⟩], [
        ⟨⟨false,1173036433165⟩,⟨false,1173370330253⟩⟩,
        ⟨⟨true,121393792515⟩,⟨true,121284782156⟩⟩,
        ⟨⟨false,12619656302⟩,⟨false,12639309791⟩⟩, ⟨⟨true,1324146598⟩,⟨true,1321160318⟩⟩,
        ⟨⟨false,139134451⟩,⟨false,139552969⟩⟩, ⟨⟨true,14791910⟩,⟨true,14735883⟩⟩,
        ⟨⟨false,1569125⟩,⟨false,1576442⟩⟩, ⟨⟨true,168887⟩,⟨true,167930⟩⟩,
        ⟨⟨false,18045⟩,⟨false,18197⟩⟩, ⟨⟨true,1990⟩,⟨true,1929⟩⟩,
        ⟨⟨false,187⟩,⟨false,237⟩⟩, ⟨⟨true,49⟩,⟨false,1⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1979130563221⟩,⟨false,1979642608840⟩⟩, [
        ⟨⟨false,1970559421944⟩,⟨false,1971077630489⟩⟩,
        ⟨⟨true,180774402723⟩,⟨true,180600579029⟩⟩,
        ⟨⟨false,17080339408⟩,⟨false,17109080905⟩⟩, ⟨⟨true,1664011436⟩,⟨true,1659986421⟩⟩,
        ⟨⟨false,165095519⟩,⟨false,165622579⟩⟩, ⟨⟨true,16805996⟩,⟨true,16739138⟩⟩,
        ⟨⟨false,1724487⟩,⟨false,1732869⟩⟩, ⟨⟨true,181088⟩,⟨true,179998⟩⟩,
        ⟨⟨false,18962⟩,⟨false,19167⟩⟩, ⟨⟨true,2086⟩,⟨true,1980⟩⟩,
        ⟨⟨false,171⟩,⟨false,270⟩⟩, ⟨⟨true,81⟩,⟨false,17⟩⟩], [
        ⟨⟨false,1979130563221⟩,⟨false,1979642608840⟩⟩,
        ⟨⟨true,181607533949⟩,⟨true,181433646595⟩⟩,
        ⟨⟨false,17163198694⟩,⟨false,17192013499⟩⟩, ⟨⟨true,1672427517⟩,⟨true,1668388112⟩⟩,
        ⟨⟨false,165961130⟩,⟨false,166490418⟩⟩, ⟨⟨true,16896674⟩,⟨true,16829513⟩⟩,
        ⟨⟨false,1734024⟩,⟨false,1742452⟩⟩, ⟨⟨true,182106⟩,⟨true,181013⟩⟩,
        ⟨⟨false,19072⟩,⟨false,19279⟩⟩, ⟨⟨true,2099⟩,⟨true,1989⟩⟩,
        ⟨⟨false,173⟩,⟨false,271⟩⟩, ⟨⟨true,81⟩,⟨false,17⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2516813425461⟩,⟨false,2517410398166⟩⟩, [
        ⟨⟨false,2507662485131⟩,⟨false,2508266577263⟩⟩,
        ⟨⟨true,205325967988⟩,⟨true,205113556780⟩⟩,
        ⟨⟨false,18236450237⟩,⟨false,18268851569⟩⟩, ⟨⟨true,1720414734⟩,⟨true,1716113432⟩⟩,
        ⟨⟨false,167888819⟩,⟨false,168435029⟩⟩, ⟨⟨true,16949230⟩,⟨true,16881075⟩⟩,
        ⟨⟨false,1731809⟩,⟨false,1740311⟩⟩, ⟨⟨true,181502⟩,⟨true,180360⟩⟩,
        ⟨⟨false,18962⟩,⟨false,19215⟩⟩, ⟨⟨true,2118⟩,⟨true,1964⟩⟩,
        ⟨⟨false,155⟩,⟨false,302⟩⟩, ⟨⟨true,113⟩,⟨false,33⟩⟩], [
        ⟨⟨false,2516813425461⟩,⟨false,2517410398166⟩⟩,
        ⟨⟨true,206187252218⟩,⟨true,205974772071⟩⟩,
        ⟨⟨false,18320710372⟩,⟨false,18353188028⟩⟩, ⟨⟨true,1728902307⟩,⟨true,1724586310⟩⟩,
        ⟨⟨false,168758112⟩,⟨false,169306575⟩⟩, ⟨⟨true,17040101⟩,⟨true,16971639⟩⟩,
        ⟨⟨false,1741356⟩,⟨false,1749902⟩⟩, ⟨⟨true,182520⟩,⟨true,181376⟩⟩,
        ⟨⟨false,19072⟩,⟨false,19327⟩⟩, ⟨⟨true,2131⟩,⟨true,1973⟩⟩,
        ⟨⟨false,157⟩,⟨false,303⟩⟩, ⟨⟨true,113⟩,⟨false,33⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2864936467088⟩,⟨false,2865566681112⟩⟩, [
        ⟨⟨false,2855725726266⟩,⟨false,2856363236153⟩⟩,
        ⟨⟨true,211082180699⟩,⟨true,210846552304⟩⟩,
        ⟨⟨false,18355376848⟩,⟨false,18388740592⟩⟩, ⟨⟨true,1723181674⟩,⟨true,1718846158⟩⟩,
        ⟨⟨false,167955246⟩,⟨false,168502669⟩⟩, ⟨⟨true,16950964⟩,⟨true,16882732⟩⟩,
        ⟨⟨false,1731832⟩,⟨false,1740382⟩⟩, ⟨⟨true,181534⟩,⟨true,180344⟩⟩,
        ⟨⟨false,18946⟩,⟨false,19247⟩⟩, ⟨⟨true,2150⟩,⟨true,1948⟩⟩,
        ⟨⟨false,139⟩,⟨false,334⟩⟩, ⟨⟨true,145⟩,⟨false,49⟩⟩], [
        ⟨⟨false,2864936467088⟩,⟨false,2865566681112⟩⟩,
        ⟨⟨true,211944841490⟩,⟨true,211709141271⟩⟩,
        ⟨⟨false,18439670378⟩,⟨false,18473110698⟩⟩, ⟨⟨true,1731670097⟩,⟨true,1727319878⟩⟩,
        ⟨⟨false,168824559⟩,⟨false,169374236⟩⟩, ⟨⟨true,17041836⟩,⟨true,16973296⟩⟩,
        ⟨⟨false,1741379⟩,⟨false,1749973⟩⟩, ⟨⟨true,182552⟩,⟨true,181360⟩⟩,
        ⟨⟨false,19056⟩,⟨false,19359⟩⟩, ⟨⟨true,2163⟩,⟨true,1957⟩⟩,
        ⟨⟨false,141⟩,⟨false,335⟩⟩, ⟨⟨true,145⟩,⟨false,49⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,3083708185828⟩,⟨false,3084360124764⟩⟩, [
        ⟨⟨false,3074471489377⟩,⟨false,3075130847011⟩⟩,
        ⟨⟨true,208277397979⟩,⟨true,208027465138⟩⟩,
        ⟨⟨false,18406958266⟩,⟨false,18440723730⟩⟩, ⟨⟨true,1722098094⟩,⟨true,1717749701⟩⟩,
        ⟨⟨false,167979695⟩,⟨false,168527565⟩⟩, ⟨⟨true,16950404⟩,⟨true,16882117⟩⟩,
        ⟨⟨false,1731827⟩,⟨false,1740425⟩⟩, ⟨⟨true,181550⟩,⟨true,180312⟩⟩,
        ⟨⟨false,18930⟩,⟨false,19279⟩⟩, ⟨⟨true,2166⟩,⟨true,1916⟩⟩,
        ⟨⟨false,123⟩,⟨false,366⟩⟩, ⟨⟨true,161⟩,⟨false,81⟩⟩], [
        ⟨⟨false,3083708185828⟩,⟨false,3084360124764⟩⟩,
        ⟨⟨true,209139512034⟩,⟨true,208889510687⟩⟩,
        ⟨⟨false,18491264105⟩,⟨false,18525106204⟩⟩, ⟨⟨true,1730586228⟩,⟨true,1726223127⟩⟩,
        ⟨⟨false,168849015⟩,⟨false,169399142⟩⟩, ⟨⟨true,17041276⟩,⟨true,16972681⟩⟩,
        ⟨⟨false,1741374⟩,⟨false,1750016⟩⟩, ⟨⟨true,182568⟩,⟨true,181328⟩⟩,
        ⟨⟨false,19040⟩,⟨false,19391⟩⟩, ⟨⟨true,2179⟩,⟨true,1925⟩⟩,
        ⟨⟨false,125⟩,⟨false,367⟩⟩, ⟨⟨true,161⟩,⟨false,81⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩,
        ⟨⟨true,144⟩,⟨false,96⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,3217152134806⟩,⟨false,3217828211382⟩⟩, [
        ⟨⟨false,3207790565584⟩,⟨false,3208474376298⟩⟩,
        ⟨⟨true,202629112236⟩,⟨true,202370117678⟩⟩,
        ⟨⟨false,18655908369⟩,⟨false,18690364563⟩⟩, ⟨⟨true,1710720929⟩,⟨true,1706324891⟩⟩,
        ⟨⟨false,168516564⟩,⟨false,169067636⟩⟩, ⟨⟨true,16924375⟩,⟨true,16855852⟩⟩,
        ⟨⟨false,1733099⟩,⟨false,1741753⟩⟩, ⟨⟨true,181508⟩,⟨true,180222⟩⟩,
        ⟨⟨false,18914⟩,⟨false,19311⟩⟩, ⟨⟨true,2182⟩,⟨true,1884⟩⟩,
        ⟨⟨false,107⟩,⟨false,398⟩⟩, ⟨⟨true,177⟩,⟨false,113⟩⟩], [
        ⟨⟨false,3217152134806⟩,⟨false,3217828211382⟩⟩,
        ⟨⟨true,203485518396⟩,⟨true,203226463612⟩⟩,
        ⟨⟨false,18740483681⟩,⟨false,18775016361⟩⟩, ⟨⟨true,1719196002⟩,⟨true,1714785217⟩⟩,
        ⟨⟨false,169386533⟩,⟨false,169939865⟩⟩, ⟨⟨true,17015215⟩,⟨true,16946384⟩⟩,
        ⟨⟨false,1742649⟩,⟨false,1751347⟩⟩, ⟨⟨true,182526⟩,⟨true,181238⟩⟩,
        ⟨⟨false,19024⟩,⟨false,19423⟩⟩, ⟨⟨true,2195⟩,⟨true,1893⟩⟩,
        ⟨⟨false,109⟩,⟨false,399⟩⟩, ⟨⟨true,177⟩,⟨false,113⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩,
        ⟨⟨true,160⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,3296160382982⟩,⟨false,3296857303704⟩⟩, [
        ⟨⟨false,3286590546737⟩,⟨false,3287295505447⟩⟩,
        ⟨⟨true,196948356631⟩,⟨true,196683504675⟩⟩,
        ⟨⟨false,19071178165⟩,⟨false,19106396689⟩⟩, ⟨⟨true,1679944780⟩,⟨true,1675470558⟩⟩,
        ⟨⟨false,170827511⟩,⟨false,171386512⟩⟩, ⟨⟨true,16748682⟩,⟨true,16679348⟩⟩,
        ⟨⟨false,1746598⟩,⟨false,1755363⟩⟩, ⟨⟨true,180479⟩,⟨true,179141⟩⟩,
        ⟨⟨false,18973⟩,⟨false,19418⟩⟩, ⟨⟨true,2197⟩,⟨true,1851⟩⟩, ⟨⟨false,91⟩,⟨false,430⟩⟩,
        ⟨⟨true,193⟩,⟨false,145⟩⟩], [
        ⟨⟨false,3296160382982⟩,⟨false,3296857303704⟩⟩,
        ⟨⟨true,197789328692⟩,⟨true,197524425421⟩⟩,
        ⟨⟨false,19156912628⟩,⟨false,19192207635⟩⟩, ⟨⟨true,1688331703⟩,⟨true,1683842674⟩⟩,
        ⟨⟨false,171704260⟩,⟨false,172265535⟩⟩, ⟨⟨true,16838997⟩,⟨true,16769351⟩⟩,
        ⟨⟨false,1756188⟩,⟨false,1764998⟩⟩, ⟨⟨true,181495⟩,⟨true,180153⟩⟩,
        ⟨⟨false,19083⟩,⟨false,19530⟩⟩, ⟨⟨true,2210⟩,⟨true,1860⟩⟩, ⟨⟨false,93⟩,⟨false,431⟩⟩,
        ⟨⟨true,193⟩,⟨false,145⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩, ⟨⟨true,176⟩,⟨false,160⟩⟩,
        ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,3341566228763⟩,⟨false,3342278956472⟩⟩, [
        ⟨⟨false,3331758914940⟩,⟨false,3332479897615⟩⟩,
        ⟨⟨true,192341714009⟩,⟨true,192073035922⟩⟩,
        ⟨⟨false,19544298571⟩,⟨false,19580196496⟩⟩, ⟨⟨true,1631009388⟩,⟨true,1626438027⟩⟩,
        ⟨⟨false,175924281⟩,⟨false,176496029⟩⟩, ⟨⟨true,16214264⟩,⟨true,16143225⟩⟩,
        ⟨⟨false,1802993⟩,⟨false,1812003⟩⟩, ⟨⟨true,174509⟩,⟨true,173098⟩⟩,
        ⟨⟨false,19590⟩,⟨false,20084⟩⟩, ⟨⟨true,2150⟩,⟨true,1756⟩⟩, ⟨⟨false,76⟩,⟨false,463⟩⟩,
        ⟨⟨true,209⟩,⟨false,177⟩⟩], [
        ⟨⟨false,3341566228763⟩,⟨false,3342278956472⟩⟩,
        ⟨⟨true,193158123817⟩,⟨true,192889400906⟩⟩,
        ⟨⟨false,19632591361⟩,⟨false,19668566411⟩⟩, ⟨⟨true,1639128016⟩,⟨true,1634541660⟩⟩,
        ⟨⟨false,176829352⟩,⟨false,177403409⟩⟩, ⟨⟨true,16301572⟩,⟨true,16230216⟩⟩,
        ⟨⟨false,1812904⟩,⟨false,1821958⟩⟩, ⟨⟨true,175491⟩,⟨true,174078⟩⟩,
        ⟨⟨false,19701⟩,⟨false,20201⟩⟩, ⟨⟨true,2163⟩,⟨true,1765⟩⟩, ⟨⟨false,78⟩,⟨false,464⟩⟩,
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
    ⟨true, ⟨⟨false,3154993936273⟩,⟨false,3156341335691⟩⟩, [
        ⟨⟨false,3137195642198⟩,⟨false,3138549228679⟩⟩,
        ⟨⟨true,332863336184⟩,⟨true,332506931374⟩⟩,
        ⟨⟨false,35456344300⟩,⟨false,35518628573⟩⟩, ⟨⟨true,3812470656⟩,⟨true,3803016554⟩⟩,
        ⟨⟨false,410201821⟩,⟨false,411539107⟩⟩, ⟨⟨true,44663698⟩,⟨true,44482210⟩⟩,
        ⟨⟨false,4848095⟩,⟨false,4872101⟩⟩, ⟨⟨true,534049⟩,⟨true,530904⟩⟩,
        ⟨⟨false,58386⟩,⟨false,58820⟩⟩, ⟨⟨true,6520⟩,⟨true,6433⟩⟩,
        ⟨⟨false,690⟩,⟨false,747⟩⟩, ⟨⟨true,105⟩,⟨true,55⟩⟩], [
        ⟨⟨false,3154993936273⟩,⟨false,3156341335691⟩⟩,
        ⟨⟨true,334773154156⟩,⟨true,334416020817⟩⟩,
        ⟨⟨false,35662269387⟩,⟨false,35724791132⟩⟩, ⟨⟨true,3834845773⟩,⟨true,3825347735⟩⟩,
        ⟨⟨false,412635768⟩,⟨false,413979933⟩⟩, ⟨⟨true,44931239⟩,⟨true,44748763⟩⟩,
        ⟨⟨false,4877419⟩,⟨false,4901560⟩⟩, ⟨⟨true,537307⟩,⟨true,534141⟩⟩,
        ⟨⟨false,58743⟩,⟨false,59181⟩⟩, ⟨⟨true,6561⟩,⟨true,6473⟩⟩,
        ⟨⟨false,696⟩,⟨false,750⟩⟩, ⟨⟨true,105⟩,⟨true,55⟩⟩, ⟨⟨true,13⟩,⟨false,37⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,4802862548811⟩,⟨false,4804796715385⟩⟩, [
        ⟨⟨false,4780137040101⟩,⟨false,4782080630632⟩⟩,
        ⟨⟨true,459330668548⟩,⟨true,458816516380⟩⟩,
        ⟨⟨false,45281242172⟩,⟨false,45365322432⟩⟩, ⟨⟨true,4587667603⟩,⟨true,4575689126⟩⟩,
        ⟨⟨false,471592493⟩,⟨false,473199614⟩⟩, ⟨⟨true,49615040⟩,⟨true,49405933⟩⟩,
        ⟨⟨false,5246382⟩,⟨false,5273170⟩⟩, ⟨⟨true,566805⟩,⟨true,563361⟩⟩,
        ⟨⟨false,61033⟩,⟨false,61534⟩⟩, ⟨⟨true,6768⟩,⟨true,6628⟩⟩,
        ⟨⟨false,686⟩,⟨false,792⟩⟩, ⟨⟨true,137⟩,⟨true,39⟩⟩], [
        ⟨⟨false,4802862548811⟩,⟨false,4804796715385⟩⟩,
        ⟨⟨true,461628148631⟩,⟨true,461113113703⟩⟩,
        ⟨⟨false,45517956550⟩,⟨false,45602321249⟩⟩, ⟨⟨true,4612518932⟩,⟨true,4600489782⟩⟩,
        ⟨⟨false,474226216⟩,⟨false,475841011⟩⟩, ⟨⟨true,49898956⟩,⟨true,49688771⟩⟩,
        ⟨⟨false,5277042⟩,⟨false,5303975⟩⟩, ⟨⟨true,570175⟩,⟨true,566708⟩⟩,
        ⟨⟨false,61400⟩,⟨false,61902⟩⟩, ⟨⟨true,6810⟩,⟨true,6669⟩⟩,
        ⟨⟨false,692⟩,⟨false,795⟩⟩, ⟨⟨true,137⟩,⟨true,39⟩⟩, ⟨⟨true,29⟩,⟨false,69⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,5635430494374⟩,⟨false,5637602628085⟩⟩, [
        ⟨⟨false,5611734817048⟩,⟨false,5613917536552⟩⟩,
        ⟨⟨true,498896178693⟩,⟨true,498313266619⟩⟩,
        ⟨⟨false,47215900605⟩,⟨false,47306499717⟩⟩, ⟨⟨true,4685515461⟩,⟨true,4673034189⟩⟩,
        ⟨⟨false,476603724⟩,⟨false,478246603⟩⟩, ⟨⟨true,49880447⟩,⟨true,49668876⟩⟩,
        ⟨⟨false,5260385⟩,⟨false,5287368⟩⟩, ⟨⟨true,567596⟩,⟨true,564098⟩⟩,
        ⟨⟨false,61053⟩,⟨false,61602⟩⟩, ⟨⟨true,6800⟩,⟨true,6612⟩⟩,
        ⟨⟨false,670⟩,⟨false,824⟩⟩, ⟨⟨true,169⟩,⟨true,23⟩⟩], [
        ⟨⟨false,5635430494374⟩,⟨false,5637602628085⟩⟩,
        ⟨⟨true,501242505765⟩,⟨true,500658679350⟩⟩,
        ⟨⟨false,47455127996⟩,⟨false,47546018149⟩⟩, ⟨⟨true,4710499287⟩,⟨true,4697966712⟩⟩,
        ⟨⟨false,479244478⟩,⟨false,480895084⟩⟩, ⟨⟨true,50164748⟩,⟨true,49952093⟩⟩,
        ⟨⟨false,5291065⟩,⟨false,5318193⟩⟩, ⟨⟨true,570967⟩,⟨true,567446⟩⟩,
        ⟨⟨false,61420⟩,⟨false,61970⟩⟩, ⟨⟨true,6842⟩,⟨true,6653⟩⟩,
        ⟨⟨false,676⟩,⟨false,827⟩⟩, ⟨⟨true,169⟩,⟨true,23⟩⟩, ⟨⟨true,45⟩,⟨false,101⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,6042332428874⟩,⟨false,6044592579015⟩⟩, [
        ⟨⟨false,6018557013248⟩,⟨false,6020827921344⟩⟩,
        ⟨⟨true,506182302878⟩,⟨true,505569487074⟩⟩,
        ⟨⟨false,47374531062⟩,⟨false,47466429691⟩⟩, ⟨⟨true,4689370425⟩,⟨true,4676840807⟩⟩,
        ⟨⟨false,476699948⟩,⟨false,478344591⟩⟩, ⟨⟨true,49883044⟩,⟨true,49671375⟩⟩,
        ⟨⟨false,5260432⟩,⟨false,5287463⟩⟩, ⟨⟨true,567628⟩,⟨true,564082⟩⟩,
        ⟨⟨false,61037⟩,⟨false,61634⟩⟩, ⟨⟨true,6832⟩,⟨true,6596⟩⟩,
        ⟨⟨false,654⟩,⟨false,856⟩⟩, ⟨⟨true,201⟩,⟨true,7⟩⟩], [
        ⟨⟨false,6042332428874⟩,⟨false,6044592579015⟩⟩,
        ⟨⟨true,508530548322⟩,⟨true,507916812841⟩⟩,
        ⟨⟨false,47613806822⟩,⟨false,47705996877⟩⟩, ⟨⟨true,4714355535⟩,⟨true,4701774592⟩⟩,
        ⟨⟨false,479340736⟩,⟨false,480993108⟩⟩, ⟨⟨true,50167346⟩,⟨true,49954593⟩⟩,
        ⟨⟨false,5291112⟩,⟨false,5318288⟩⟩, ⟨⟨true,570999⟩,⟨true,567430⟩⟩,
        ⟨⟨false,61404⟩,⟨false,62002⟩⟩, ⟨⟨true,6874⟩,⟨true,6637⟩⟩,
        ⟨⟨false,660⟩,⟨false,859⟩⟩, ⟨⟨true,201⟩,⟨true,7⟩⟩, ⟨⟨true,61⟩,⟨false,133⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,6234693150679⟩,⟨false,6236996118304⟩⟩, [
        ⟨⟨false,6210896655842⟩,⟨false,6213210487427⟩⟩,
        ⟨⟨true,503869639199⟩,⟨true,503243592488⟩⟩,
        ⟨⟨false,47416416466⟩,⟨false,47508639244⟩⟩, ⟨⟨true,4688496389⟩,⟨true,4675956660⟩⟩,
        ⟨⟨false,476719639⟩,⟨false,478364638⟩⟩, ⟨⟨true,49882598⟩,⟨true,49670876⟩⟩,
        ⟨⟨false,5260424⟩,⟨false,5287503⟩⟩, ⟨⟨true,567645⟩,⟨true,564051⟩⟩,
        ⟨⟨false,61021⟩,⟨false,61666⟩⟩, ⟨⟨true,6849⟩,⟨true,6565⟩⟩,
        ⟨⟨false,638⟩,⟨false,888⟩⟩, ⟨⟨true,218⟩,⟨false,24⟩⟩], [
        ⟨⟨false,6234693150679⟩,⟨false,6236996118304⟩⟩,
        ⟨⟨true,506217443776⟩,⟨true,505590479918⟩⟩,
        ⟨⟨false,47655702156⟩,⟨false,47748216370⟩⟩, ⟨⟨true,4713481265⟩,⟨true,4700890208⟩⟩,
        ⟨⟨false,479360431⟩,⟨false,481013160⟩⟩, ⟨⟨true,50166900⟩,⟨true,49954094⟩⟩,
        ⟨⟨false,5291104⟩,⟨false,5318328⟩⟩, ⟨⟨true,571016⟩,⟨true,567399⟩⟩,
        ⟨⟨false,61388⟩,⟨false,62034⟩⟩, ⟨⟨true,6891⟩,⟨true,6606⟩⟩,
        ⟨⟨false,644⟩,⟨false,891⟩⟩, ⟨⟨true,218⟩,⟨false,24⟩⟩, ⟨⟨true,77⟩,⟨false,165⟩⟩,
        ⟨⟨true,145⟩,⟨false,95⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,6322655081810⟩,⟨false,6324986779148⟩⟩, [
        ⟨⟨false,6298776721714⟩,⟨false,6301119496131⟩⟩,
        ⟨⟨true,500159106887⟩,⟨true,499527019059⟩⟩,
        ⟨⟨false,47579609404⟩,⟨false,47672304278⟩⟩, ⟨⟨true,4681038769⟩,⟨true,4668469063⟩⟩,
        ⟨⟨false,477072258⟩,⟨false,478719268⟩⟩, ⟨⟨true,49865436⟩,⟨true,49653553⟩⟩,
        ⟨⟨false,5261258⟩,⟨false,5288392⟩⟩, ⟨⟨true,567625⟩,⟨true,563983⟩⟩,
        ⟨⟨false,61005⟩,⟨false,61698⟩⟩, ⟨⟨true,6865⟩,⟨true,6533⟩⟩,
        ⟨⟨false,622⟩,⟨false,920⟩⟩, ⟨⟨true,234⟩,⟨false,56⟩⟩], [
        ⟨⟨false,6322655081810⟩,⟨false,6324986779148⟩⟩,
        ⟨⟨true,502503170758⟩,⟨true,501870170287⟩⟩,
        ⟨⟨false,47819072060⟩,⟨false,47912058277⟩⟩, ⟨⟨true,4706015029⟩,⟨true,4693393975⟩⟩,
        ⟨⟨false,479713481⟩,⟨false,481368221⟩⟩, ⟨⟨true,50149717⟩,⟨true,49936751⟩⟩,
        ⟨⟨false,5291939⟩,⟨false,5319219⟩⟩, ⟨⟨true,570996⟩,⟨true,567331⟩⟩,
        ⟨⟨false,61372⟩,⟨false,62066⟩⟩, ⟨⟨true,6907⟩,⟨true,6574⟩⟩,
        ⟨⟨false,628⟩,⟨false,923⟩⟩, ⟨⟨true,234⟩,⟨false,56⟩⟩, ⟨⟨true,93⟩,⟨false,197⟩⟩,
        ⟨⟨true,161⟩,⟨false,127⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,6361563675612⟩,⟨false,6363912202970⟩⟩, [
        ⟨⟨false,6337581054163⟩,⟨false,6339940806246⟩⟩,
        ⟨⟨true,497338729606⟩,⟨true,496703766427⟩⟩,
        ⟨⟨false,47787494642⟩,⟨false,47880578765⟩⟩, ⟨⟨true,4665498339⟩,⟨true,4652887852⟩⟩,
        ⟨⟨false,478250044⟩,⟨false,479900978⟩⟩, ⟨⟨true,49775013⟩,⟨true,49562718⟩⟩,
        ⟨⟨false,5268267⟩,⟨false,5295482⟩⟩, ⟨⟨true,567094⟩,⟨true,563401⟩⟩,
        ⟨⟨false,61024⟩,⟨false,61765⟩⟩, ⟨⟨true,6881⟩,⟨true,6501⟩⟩,
        ⟨⟨false,606⟩,⟨false,952⟩⟩, ⟨⟨true,250⟩,⟨false,88⟩⟩], [
        ⟨⟨false,6361563675612⟩,⟨false,6363912202970⟩⟩,
        ⟨⟨true,499674999610⟩,⟨true,499039128031⟩⟩,
        ⟨⟨false,48027547996⟩,⟨false,48120923578⟩⟩, ⟨⟨true,4690429231⟩,⟨true,4677767361⟩⟩,
        ⟨⟨false,480894795⟩,⟨false,482553462⟩⟩, ⟨⟨true,50059020⟩,⟨true,49845635⟩⟩,
        ⟨⟨false,5298972⟩,⟨false,5326332⟩⟩, ⟨⟨true,570465⟩,⟨true,566747⟩⟩,
        ⟨⟨false,61391⟩,⟨false,62134⟩⟩, ⟨⟨true,6923⟩,⟨true,6542⟩⟩,
        ⟨⟨false,612⟩,⟨false,955⟩⟩, ⟨⟨true,250⟩,⟨false,88⟩⟩, ⟨⟨true,109⟩,⟨false,229⟩⟩,
        ⟨⟨true,177⟩,⟨false,159⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,6378211927324⟩,⟨false,6380569451478⟩⟩, [
        ⟨⟨false,6354139828308⟩,⟨false,6356508649640⟩⟩,
        ⟨⟨true,495626706977⟩,⟨true,494990160108⟩⟩,
        ⟨⟨false,47965753623⟩,⟨false,48059094904⟩⟩, ⟨⟨true,4646805260⟩,⟨true,4634156702⟩⟩,
        ⟨⟨false,480224327⟩,⟨false,481880376⟩⟩, ⟨⟨true,49565036⟩,⟨true,49352065⟩⟩,
        ⟨⟨false,5290735⟩,⟨false,5318074⟩⟩, ⟨⟨true,564693⟩,⟨true,560942⟩⟩,
        ⟨⟨false,61263⟩,⟨false,62053⟩⟩, ⟨⟨true,6877⟩,⟨true,6449⟩⟩,
        ⟨⟨false,590⟩,⟨false,984⟩⟩, ⟨⟨true,266⟩,⟨false,120⟩⟩], [
        ⟨⟨false,6378211927324⟩,⟨false,6380569451478⟩⟩,
        ⟨⟨true,497953593063⟩,⟨true,497316140845⟩⟩,
        ⟨⟨false,48206798025⟩,⟨false,48300431151⟩⟩, ⟨⟨true,4671630735⟩,⟨true,4658930701⟩⟩,
        ⟨⟨false,482880367⟩,⟨false,484544166⟩⟩, ⟨⟨true,49847825⟩,⟨true,49633762⟩⟩,
        ⟨⟨false,5321573⟩,⟨false,5349056⟩⟩, ⟨⟨true,568050⟩,⟨true,564273⟩⟩,
        ⟨⟨false,61632⟩,⟨false,62427⟩⟩, ⟨⟨true,6919⟩,⟨true,6490⟩⟩,
        ⟨⟨false,596⟩,⟨false,987⟩⟩, ⟨⟨true,266⟩,⟨false,120⟩⟩, ⟨⟨true,125⟩,⟨false,261⟩⟩,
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
        (hz : (⟨⟨false,317166815705⟩,⟨false,327739042895⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 2 bands d0 d1 θ :=
    enclose (p := 2) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,317166815705⟩,⟨false,327739042895⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA112) (ab := accB112)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z67B0
