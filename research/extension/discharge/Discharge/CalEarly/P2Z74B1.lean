import Discharge.CalEarly.P2Z74D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z74B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P2Z74D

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

private def midA : Iv := ⟨⟨false,14846743371672⟩,⟨false,14848822550121⟩⟩
private def halfA : Iv := ⟨⟨false,3800252959668⟩,⟨false,3800300906084⟩⟩
private def midB : Iv := ⟨⟨false,22661359672159⟩,⟨false,22663554921011⟩⟩
private def halfB : Iv := ⟨⟨false,4014363340816⟩,⟨false,4014431464812⟩⟩
private def midDiff : Iv := ⟨⟨true,7814732370892⟩,⟨true,7814616300485⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3892260961912⟩,⟨true,3892198409485⟩⟩,
    ⟨⟨false,129436452095⟩,⟨false,129436882086⟩⟩, ⟨⟨false,826009783⟩,⟨false,826107838⟩⟩,
    ⟨⟨true,15641096⟩,⟨true,15640067⟩⟩, ⟨⟨true,778331⟩,⟨true,778262⟩⟩,
    ⟨⟨false,14861⟩,⟨false,14867⟩⟩, ⟨⟨false,820⟩,⟨false,824⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3892199651681⟩,⟨false,3892259752172⟩⟩,
    ⟨⟨false,132037288150⟩,⟨false,132038284263⟩⟩, ⟨⟨false,1178698591⟩,⟨false,1178796439⟩⟩,
    ⟨⟨true,13614683⟩,⟨true,13614546⟩⟩, ⟨⟨true,1046825⟩,⟨true,1046727⟩⟩,
    ⟨⟨false,10902⟩,⟨false,10906⟩⟩, ⟨⟨false,1360⟩,⟨false,1364⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1177384940950⟩,⟨false,1177720569300⟩⟩, [
        ⟨⟨false,1171054778368⟩,⟨false,1171394438619⟩⟩,
        ⟨⟨true,121253588662⟩,⟨true,121143203191⟩⟩,
        ⟨⟨false,12611438244⟩,⟨false,12631321963⟩⟩, ⟨⟨true,1323995128⟩,⟨true,1320974905⟩⟩,
        ⟨⟨false,139185370⟩,⟨false,139608581⟩⟩, ⟨⟨true,14805334⟩,⟨true,14748680⟩⟩,
        ⟨⟨false,1571273⟩,⟨false,1578667⟩⟩, ⟨⟨true,169212⟩,⟨true,168242⟩⟩,
        ⟨⟨false,18087⟩,⟨false,18241⟩⟩, ⟨⟨true,1993⟩,⟨true,1932⟩⟩,
        ⟨⟨false,187⟩,⟨false,238⟩⟩, ⟨⟨true,49⟩,⟨false,1⟩⟩], [
        ⟨⟨false,1177384940950⟩,⟨false,1177720569300⟩⟩,
        ⟨⟨true,121916707226⟩,⟨true,121806270346⟩⟩,
        ⟨⟨false,12681304800⟩,⟨false,12701246782⟩⟩, ⟨⟨true,1331410797⟩,⟨true,1328378486⟩⟩,
        ⟨⟨false,139974155⟩,⟨false,140399316⟩⟩, ⟨⟨true,14890086⟩,⟨true,14833148⟩⟩,
        ⟨⟨false,1580363⟩,⟨false,1587794⟩⟩, ⟨⟨true,170198⟩,⟨true,169226⟩⟩,
        ⟨⟨false,18195⟩,⟨false,18346⟩⟩, ⟨⟨true,2004⟩,⟨true,1946⟩⟩,
        ⟨⟨false,188⟩,⟨false,239⟩⟩, ⟨⟨true,49⟩,⟨true,0⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1985633106603⟩,⟨false,1986147678249⟩⟩, [
        ⟨⟨false,1977021352524⟩,⟨false,1977542246599⟩⟩,
        ⟨⟨true,181503422234⟩,⟨true,181327305747⟩⟩,
        ⟨⟨false,17160946666⟩,⟨false,17190107968⟩⟩, ⟨⟨true,1672992626⟩,⟨true,1668906026⟩⟩,
        ⟨⟨false,166085165⟩,⟨false,166620547⟩⟩, ⟨⟨true,16917386⟩,⟨true,16849460⟩⟩,
        ⟨⟨false,1736849⟩,⟨false,1745370⟩⟩, ⟨⟨true,182496⟩,⟨true,181386⟩⟩,
        ⟨⟨false,19119⟩,⟨false,19329⟩⟩, ⟨⟨true,2102⟩,⟨true,1992⟩⟩,
        ⟨⟨false,173⟩,⟨false,272⟩⟩, ⟨⟨true,81⟩,⟨false,17⟩⟩], [
        ⟨⟨false,1985633106603⟩,⟨false,1986147678249⟩⟩,
        ⟨⟨true,182341039752⟩,⟨true,182164865169⟩⟩,
        ⟨⟨false,17244304161⟩,⟨false,17273539272⟩⟩, ⟨⟨true,1681464386⟩,⟨true,1677363235⟩⟩,
        ⟨⟨false,166957006⟩,⟨false,167494629⟩⟩, ⟨⟨true,17008775⟩,⟨true,16940530⟩⟩,
        ⟨⟨false,1746466⟩,⟨false,1755028⟩⟩, ⟨⟨true,183524⟩,⟨true,182415⟩⟩,
        ⟨⟨false,19232⟩,⟨false,19438⟩⟩, ⟨⟨true,2113⟩,⟨true,2006⟩⟩,
        ⟨⟨false,174⟩,⟨false,273⟩⟩, ⟨⟨true,81⟩,⟨false,16⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2524190850679⟩,⟨false,2524790686907⟩⟩, [
        ⟨⟨false,2514996861213⟩,⟨false,2515603997962⟩⟩,
        ⟨⟨true,206127532036⟩,⟨true,205912315716⟩⟩,
        ⟨⟨false,18321878589⟩,⟨false,18354750589⟩⟩, ⟨⟨true,1729699328⟩,⟨true,1725332483⟩⟩,
        ⟨⟨false,168896486⟩,⟨false,169451292⟩⟩, ⟨⟨true,17061712⟩,⟨true,16992459⟩⟩,
        ⟨⟨false,1744234⟩,⟨false,1752874⟩⟩, ⟨⟨true,182912⟩,⟨true,181752⟩⟩,
        ⟨⟨false,19119⟩,⟨false,19377⟩⟩, ⟨⟨true,2134⟩,⟨true,1976⟩⟩,
        ⟨⟨false,157⟩,⟨false,304⟩⟩, ⟨⟨true,113⟩,⟨false,33⟩⟩], [
        ⟨⟨false,2524190850679⟩,⟨false,2524790686907⟩⟩,
        ⟨⟨true,206993453199⟩,⟨true,206778173910⟩⟩,
        ⟨⟨false,18406646011⟩,⟨false,18439594858⟩⟩, ⟨⟨true,1738243120⟩,⟨true,1733861415⟩⟩,
        ⟨⟨false,169772036⟩,⟨false,170329115⟩⟩, ⟨⟨true,17153298⟩,⟨true,17083723⟩⟩,
        ⟨⟨false,1753862⟩,⟨false,1762543⟩⟩, ⟨⟨true,183942⟩,⟨true,182782⟩⟩,
        ⟨⟨false,19232⟩,⟨false,19486⟩⟩, ⟨⟨true,2145⟩,⟨true,1990⟩⟩,
        ⟨⟨false,158⟩,⟨false,305⟩⟩, ⟨⟨true,113⟩,⟨false,32⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2872512991250⟩,⟨false,2873146208433⟩⟩, [
        ⟨⟨false,2863258822895⟩,⟨false,2863899522508⟩⟩,
        ⟨⟨true,211907799476⟩,⟨true,211669067420⟩⟩,
        ⟨⟨false,18441549998⟩,⟨false,18475397107⟩⟩, ⟨⟨true,1732489336⟩,⟨true,1728087793⟩⟩,
        ⟨⟨false,168963594⟩,⟨false,169519627⟩⟩, ⟨⟨true,17063469⟩,⟨true,16994135⟩⟩,
        ⟨⟨false,1744257⟩,⟨false,1752946⟩⟩, ⟨⟨true,182944⟩,⟨true,181736⟩⟩,
        ⟨⟨false,19103⟩,⟨false,19409⟩⟩, ⟨⟨true,2166⟩,⟨true,1960⟩⟩,
        ⟨⟨false,141⟩,⟨false,336⟩⟩, ⟨⟨true,145⟩,⟨false,49⟩⟩], [
        ⟨⟨false,2872512991250⟩,⟨false,2873146208433⟩⟩,
        ⟨⟨true,212775108595⟩,⟨true,212536310724⟩⟩,
        ⟨⟨false,18526351161⟩,⟨false,18560275368⟩⟩, ⟨⟨true,1741033990⟩,⟨true,1736617575⟩⟩,
        ⟨⟨false,169839168⟩,⟨false,170397475⟩⟩, ⟨⟨true,17155056⟩,⟨true,17085401⟩⟩,
        ⟨⟨false,1753885⟩,⟨false,1762616⟩⟩, ⟨⟨true,183974⟩,⟨true,182766⟩⟩,
        ⟨⟨false,19216⟩,⟨false,19518⟩⟩, ⟨⟨true,2177⟩,⟨true,1974⟩⟩,
        ⟨⟨false,142⟩,⟨false,337⟩⟩, ⟨⟨true,145⟩,⟨false,48⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,3091176761331⟩,⟨false,3091831770386⟩⟩, [
        ⟨⟨false,3081896811142⟩,⟨false,3082559426840⟩⟩,
        ⟨⟨true,209117129091⟩,⟨true,208863923439⟩⟩,
        ⟨⟨false,18492781067⟩,⟨false,18527032798⟩⟩, ⟨⟨true,1731415178⟩,⟨true,1727000717⟩⟩,
        ⟨⟨false,168987784⟩,⟨false,169544267⟩⟩, ⟨⟨true,17062917⟩,⟨true,16993527⟩⟩,
        ⟨⟨false,1744251⟩,⟨false,1752989⟩⟩, ⟨⟨true,182960⟩,⟨true,181704⟩⟩,
        ⟨⟨false,19087⟩,⟨false,19441⟩⟩, ⟨⟨true,2182⟩,⟨true,1928⟩⟩,
        ⟨⟨false,125⟩,⟨false,368⟩⟩, ⟨⟨true,161⟩,⟨false,81⟩⟩], [
        ⟨⟨false,3091176761331⟩,⟨false,3091831770386⟩⟩,
        ⟨⟨true,209983896177⟩,⟨true,209730628025⟩⟩,
        ⟨⟨false,18577594407⟩,⟨false,18611923298⟩⟩, ⟨⟨true,1739959544⟩,⟨true,1735530209⟩⟩,
        ⟨⟨false,169863363⟩,⟨false,170422123⟩⟩, ⟨⟨true,17154504⟩,⟨true,17084793⟩⟩,
        ⟨⟨false,1753879⟩,⟨false,1762659⟩⟩, ⟨⟨true,183990⟩,⟨true,182734⟩⟩,
        ⟨⟨false,19200⟩,⟨false,19550⟩⟩, ⟨⟨true,2193⟩,⟨true,1942⟩⟩,
        ⟨⟨false,126⟩,⟨false,369⟩⟩, ⟨⟨true,161⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩,
        ⟨⟨true,144⟩,⟨false,96⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,3224411349575⟩,⟨false,3225090515722⟩⟩, [
        ⟨⟨false,3215007036478⟩,⟨false,3215694128295⟩⟩,
        ⟨⟨true,203485210334⟩,⟨true,203222851128⟩⟩,
        ⟨⟨false,18740705215⟩,⟨false,18775654629⟩⟩, ⟨⟨true,1720097775⟩,⟨true,1715635270⟩⟩,
        ⟨⟨false,169521261⟩,⟨false,170080971⟩⟩, ⟨⟨true,17037080⟩,⟨true,16967452⟩⟩,
        ⟨⟨false,1745511⟩,⟨false,1754309⟩⟩, ⟨⟨true,182919⟩,⟨true,181614⟩⟩,
        ⟨⟨false,19071⟩,⟨false,19473⟩⟩, ⟨⟨true,2198⟩,⟨true,1896⟩⟩,
        ⟨⟨false,109⟩,⟨false,400⟩⟩, ⟨⟨true,177⟩,⟨false,113⟩⟩], [
        ⟨⟨false,3224411349575⟩,⟨false,3225090515722⟩⟩,
        ⟨⟨true,204346299299⟩,⟨true,204083885940⟩⟩,
        ⟨⟨false,18825786336⟩,⟨false,18860812762⟩⟩, ⟨⟨true,1728629171⟩,⟨true,1724151761⟩⟩,
        ⟨⟨false,170397486⟩,⟨false,170959473⟩⟩, ⟨⟨true,17128635⟩,⟨true,17058685⟩⟩,
        ⟨⟨false,1755141⟩,⟨false,1763979⟩⟩, ⟨⟨true,183949⟩,⟨true,182644⟩⟩,
        ⟨⟨false,19184⟩,⟨false,19582⟩⟩, ⟨⟨true,2209⟩,⟨true,1910⟩⟩,
        ⟨⟨false,110⟩,⟨false,401⟩⟩, ⟨⟨true,177⟩,⟨false,112⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩,
        ⟨⟨true,160⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,3303209875699⟩,⟨false,3303909870661⟩⟩, [
        ⟨⟨false,3293598152070⟩,⟨false,3294306380020⟩⟩,
        ⟨⟨true,197823787478⟩,⟨true,197555524281⟩⟩,
        ⟨⟨false,19154258535⟩,⟨false,19189976716⟩⟩, ⟨⟨true,1689470621⟩,⟨true,1684929274⟩⟩,
        ⟨⟨false,171819433⟩,⟨false,172387129⟩⟩, ⟨⟨true,16862480⟩,⟨true,16792032⟩⟩,
        ⟨⟨false,1758916⟩,⟨false,1767825⟩⟩, ⟨⟨true,181899⟩,⟨true,180540⟩⟩,
        ⟨⟨false,19130⟩,⟨false,19580⟩⟩, ⟨⟨true,2213⟩,⟨true,1863⟩⟩, ⟨⟨false,93⟩,⟨false,432⟩⟩,
        ⟨⟨true,193⟩,⟨false,145⟩⟩], [
        ⟨⟨false,3303209875699⟩,⟨false,3303909870661⟩⟩,
        ⟨⟨true,198669516754⟩,⟨true,198401208436⟩⟩,
        ⟨⟨false,19240492417⟩,⟨false,19276287617⟩⟩, ⟨⟨true,1697914412⟩,⟨true,1693358095⟩⟩,
        ⟨⟨false,172702390⟩,⟨false,173272382⟩⟩, ⟨⟨true,16953509⟩,⟨true,16882739⟩⟩,
        ⟨⟨false,1768590⟩,⟨false,1777538⟩⟩, ⟨⟨true,182927⟩,⟨true,181567⟩⟩,
        ⟨⟨false,19243⟩,⟨false,19689⟩⟩, ⟨⟨true,2224⟩,⟨true,1877⟩⟩, ⟨⟨false,94⟩,⟨false,433⟩⟩,
        ⟨⟨true,193⟩,⟨false,144⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩, ⟨⟨true,176⟩,⟨false,160⟩⟩,
        ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,3348445450439⟩,⟨false,3349161219661⟩⟩, [
        ⟨⟨false,3338597374642⟩,⟨false,3339321596521⟩⟩,
        ⟨⟨true,193236734581⟩,⟨true,192964623857⟩⟩,
        ⟨⟨false,19625130515⟩,⟨false,19661532531⟩⟩, ⟨⟨true,1640791841⟩,⟨true,1636152683⟩⟩,
        ⟨⟨false,176887017⟩,⟨false,177467544⟩⟩, ⟨⟨true,16331375⟩,⟨true,16259216⟩⟩,
        ⟨⟨false,1814934⟩,⟨false,1824088⟩⟩, ⟨⟨true,175972⟩,⟨true,174542⟩⟩,
        ⟨⟨false,19742⟩,⟨false,20242⟩⟩, ⟨⟨true,2167⟩,⟨true,1768⟩⟩, ⟨⟨false,78⟩,⟨false,465⟩⟩,
        ⟨⟨true,209⟩,⟨false,177⟩⟩], [
        ⟨⟨false,3348445450439⟩,⟨false,3349161219661⟩⟩,
        ⟨⟨true,194058030085⟩,⟨true,193785880883⟩⟩,
        ⟨⟨false,19713908107⟩,⟨false,19750387782⟩⟩, ⟨⟨true,1648968996⟩,⟨true,1644314687⟩⟩,
        ⟨⟨false,177798102⟩,⟨false,178380967⟩⟩, ⟨⟨true,16419420⟩,⟨true,16346928⟩⟩,
        ⟨⟨false,1824927⟩,⟨false,1834122⟩⟩, ⟨⟨true,176965⟩,⟨true,175533⟩⟩,
        ⟨⟨false,19859⟩,⟨false,20354⟩⟩, ⟨⟨true,2177⟩,⟨true,1782⟩⟩, ⟨⟨false,79⟩,⟨false,466⟩⟩,
        ⟨⟨true,209⟩,⟨false,176⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩, ⟨⟨true,192⟩,⟨false,192⟩⟩,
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
    ⟨true, ⟨⟨false,3169080271874⟩,⟨false,3170436127360⟩⟩, [
        ⟨⟨false,3151216004486⟩,⟨false,3152578087962⟩⟩,
        ⟨⟨true,334223884972⟩,⟨true,333865278671⟩⟩,
        ⟨⟨false,35587763370⟩,⟨false,35650410900⟩⟩, ⟨⟨true,3825195917⟩,⟨true,3815690315⟩⟩,
        ⟨⟨false,411417159⟩,⟨false,412761202⟩⟩, ⟨⟨true,44780047⟩,⟨true,44597713⟩⟩,
        ⟨⟨false,4858924⟩,⟨false,4883033⟩⟩, ⟨⟨true,535057⟩,⟨true,531895⟩⟩,
        ⟨⟨false,58473⟩,⟨false,58910⟩⟩, ⟨⟨true,6527⟩,⟨true,6442⟩⟩,
        ⟨⟨false,690⟩,⟨false,748⟩⟩, ⟨⟨true,105⟩,⟨true,55⟩⟩], [
        ⟨⟨false,3169080271874⟩,⟨false,3170436127360⟩⟩,
        ⟨⟨true,336140068907⟩,⟨true,335780730665⟩⟩,
        ⟨⟨false,35794298612⟩,⟨false,35857184746⟩⟩, ⟨⟨true,3847629226⟩,⟨true,3838079485⟩⟩,
        ⟨⟨false,413856547⟩,⟨false,415207492⟩⟩, ⟨⟨true,45048099⟩,⟨true,44864762⟩⟩,
        ⟨⟨false,4888290⟩,⟨false,4912540⟩⟩, ⟨⟨true,538318⟩,⟨true,535140⟩⟩,
        ⟨⟨false,58835⟩,⟨false,59271⟩⟩, ⟨⟨true,6570⟩,⟨true,6482⟩⟩,
        ⟨⟨false,696⟩,⟨false,751⟩⟩, ⟨⟨true,105⟩,⟨true,56⟩⟩, ⟨⟨true,13⟩,⟨false,37⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,4822272639997⟩,⟨false,4824218375581⟩⟩, [
        ⟨⟨false,4799470649768⟩,⟨false,4801425865976⟩⟩,
        ⟨⟨true,461029917671⟩,⟨true,460512773453⟩⟩,
        ⟨⟨false,45433596724⟩,⟨false,45518137362⟩⟩, ⟨⟨true,4601638000⟩,⟨true,4589598217⟩⟩,
        ⟨⟨false,472873947⟩,⟨false,474488721⟩⟩, ⟨⟨true,49734238⟩,⟨true,49524209⟩⟩,
        ⟨⟨false,5257230⟩,⟨false,5284131⟩⟩, ⟨⟨true,567800⟩,⟨true,564337⟩⟩,
        ⟨⟨false,61116⟩,⟨false,61620⟩⟩, ⟨⟨true,6774⟩,⟨true,6637⟩⟩,
        ⟨⟨false,686⟩,⟨false,793⟩⟩, ⟨⟨true,137⟩,⟨true,39⟩⟩], [
        ⟨⟨false,4822272639997⟩,⟨false,4824218375581⟩⟩,
        ⟨⟨true,463334384413⟩,⟨true,462816353570⟩⟩,
        ⟨⟨false,45670954474⟩,⟨false,45755780821⟩⟩, ⟨⟨true,4626548931⟩,⟨true,4614458259⟩⟩,
        ⟨⟨false,475513121⟩,⟨false,477135595⟩⟩, ⟨⟨true,50018661⟩,⟨true,49807538⟩⟩,
        ⟨⟨false,5287934⟩,⟨false,5314981⟩⟩, ⟨⟨true,571172⟩,⟨true,567691⟩⟩,
        ⟨⟨false,61490⟩,⟨false,61992⟩⟩, ⟨⟨true,6817⟩,⟨true,6678⟩⟩,
        ⟨⟨false,693⟩,⟨false,796⟩⟩, ⟨⟨true,137⟩,⟨true,40⟩⟩, ⟨⟨true,29⟩,⟨false,69⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,5656490086546⟩,⟨false,5658674847616⟩⟩, [
        ⟨⟨false,5632717798572⟩,⟨false,5634913205700⟩⟩,
        ⟨⟨true,500636150980⟩,⟨true,500049986069⟩⟩,
        ⟨⟨false,47368502530⟩,⟨false,47459580422⟩⟩, ⟨⟨true,4699416431⟩,⟨true,4686872900⟩⟩,
        ⟨⟨false,477877450⟩,⟨false,479528020⟩⟩, ⟨⟨true,49999031⟩,⟨true,49786535⟩⟩,
        ⟨⟨false,5271189⟩,⟨false,5298285⟩⟩, ⟨⟨true,568586⟩,⟨true,565071⟩⟩,
        ⟨⟨false,61136⟩,⟨false,61688⟩⟩, ⟨⟨true,6806⟩,⟨true,6621⟩⟩,
        ⟨⟨false,670⟩,⟨false,825⟩⟩, ⟨⟨true,169⟩,⟨true,23⟩⟩], [
        ⟨⟨false,5656490086546⟩,⟨false,5658674847616⟩⟩,
        ⟨⟨true,502989429701⟩,⟨true,502402346550⟩⟩,
        ⟨⟨false,47608369428⟩,⟨false,47699739634⟩⟩, ⟨⟨true,4724459549⟩,⟨true,4711864507⟩⟩,
        ⟨⟨false,480523631⟩,⟨false,482181948⟩⟩, ⟨⟨true,50283835⟩,⟨true,50070242⟩⟩,
        ⟨⟨false,5301915⟩,⟨false,5329156⟩⟩, ⟨⟨true,571959⟩,⟨true,568426⟩⟩,
        ⟨⟨false,61510⟩,⟨false,62060⟩⟩, ⟨⟨true,6849⟩,⟨true,6662⟩⟩,
        ⟨⟨false,677⟩,⟨false,828⟩⟩, ⟨⟨true,169⟩,⟨true,24⟩⟩, ⟨⟨true,45⟩,⟨false,101⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,6063683534658⟩,⟨false,6065956648629⟩⟩, [
        ⟨⟨false,6039831800971⟩,⟨false,6042115733065⟩⟩,
        ⟨⟨true,507907841163⟩,⟨true,507291697870⟩⟩,
        ⟨⟨false,47526548018⟩,⟨false,47618925525⟩⟩, ⟨⟨true,4703251101⟩,⟨true,4690659301⟩⟩,
        ⟨⟨false,477973003⟩,⟨false,479625338⟩⟩, ⟨⟨true,50001607⟩,⟨true,49789011⟩⟩,
        ⟨⟨false,5271236⟩,⟨false,5298380⟩⟩, ⟨⟨true,568618⟩,⟨true,565055⟩⟩,
        ⟨⟨false,61120⟩,⟨false,61720⟩⟩, ⟨⟨true,6838⟩,⟨true,6605⟩⟩,
        ⟨⟨false,654⟩,⟨false,857⟩⟩, ⟨⟨true,201⟩,⟨true,7⟩⟩], [
        ⟨⟨false,6063683534658⟩,⟨false,6065956648629⟩⟩,
        ⟨⟨true,510263028120⟩,⟨true,509645961262⟩⟩,
        ⟨⟨false,47766462947⟩,⟨false,47859133156⟩⟩, ⟨⟨true,4728295489⟩,⟨true,4715652164⟩⟩,
        ⟨⟨false,480619219⟩,⟨false,482279300⟩⟩, ⟨⟨true,50286412⟩,⟨true,50072719⟩⟩,
        ⟨⟨false,5301962⟩,⟨false,5329251⟩⟩, ⟨⟨true,571991⟩,⟨true,568410⟩⟩,
        ⟨⟨false,61494⟩,⟨false,62092⟩⟩, ⟨⟨true,6881⟩,⟨true,6646⟩⟩,
        ⟨⟨false,661⟩,⟨false,860⟩⟩, ⟨⟨true,201⟩,⟨true,8⟩⟩, ⟨⟨true,61⟩,⟨false,133⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,6255935829619⟩,⟨false,6258251868277⟩⟩, [
        ⟨⟨false,6232062907211⟩,⟨false,6234389870772⟩⟩,
        ⟨⟨true,505586561356⟩,⟨true,504957172378⟩⟩,
        ⟨⟨false,47568651118⟩,⟨false,47661353790⟩⟩, ⟨⟨true,4702370930⟩,⟨true,4689768961⟩⟩,
        ⟨⟨false,477992867⟩,⟨false,479645562⟩⟩, ⟨⟨true,50001156⟩,⟨true,49788507⟩⟩,
        ⟨⟨false,5271228⟩,⟨false,5298420⟩⟩, ⟨⟨true,568635⟩,⟨true,565024⟩⟩,
        ⟨⟨false,61104⟩,⟨false,61752⟩⟩, ⟨⟨true,6855⟩,⟨true,6574⟩⟩,
        ⟨⟨false,638⟩,⟨false,889⟩⟩, ⟨⟨true,218⟩,⟨false,24⟩⟩], [
        ⟨⟨false,6255935829619⟩,⟨false,6258251868277⟩⟩,
        ⟨⟨true,507941304356⟩,⟨true,507310994356⟩⟩,
        ⟨⟨false,47808576069⟩,⟨false,47901571446⟩⟩, ⟨⟨true,4727415077⟩,⟨true,4714761587⟩⟩,
        ⟨⟨false,480639089⟩,⟨false,482299531⟩⟩, ⟨⟨true,50285961⟩,⟨true,50072215⟩⟩,
        ⟨⟨false,5301954⟩,⟨false,5329291⟩⟩, ⟨⟨true,572008⟩,⟨true,568379⟩⟩,
        ⟨⟨false,61478⟩,⟨false,62124⟩⟩, ⟨⟨true,6898⟩,⟨true,6615⟩⟩,
        ⟨⟨false,645⟩,⟨false,892⟩⟩, ⟨⟨true,218⟩,⟨false,23⟩⟩, ⟨⟨true,77⟩,⟨false,165⟩⟩,
        ⟨⟨true,145⟩,⟨false,95⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,6343734239247⟩,⟨false,6346079023776⟩⟩, [
        ⟨⟨false,6319779397792⟩,⟨false,6322135320642⟩⟩,
        ⟨⟨true,501878087842⟩,⟨true,501242659822⟩⟩,
        ⟨⟨false,47731950742⟩,⟨false,47825126173⟩⟩, ⟨⟨true,4694900010⟩,⟨true,4682267984⟩⟩,
        ⟨⟨false,478346496⟩,⟨false,480001203⟩⟩, ⟨⟨true,49983927⟩,⟨true,49771118⟩⟩,
        ⟨⟨false,5272068⟩,⟨false,5299312⟩⟩, ⟨⟨true,568615⟩,⟨true,564954⟩⟩,
        ⟨⟨false,61088⟩,⟨false,61784⟩⟩, ⟨⟨true,6871⟩,⟨true,6542⟩⟩,
        ⟨⟨false,622⟩,⟨false,921⟩⟩, ⟨⟨true,234⟩,⟨false,56⟩⟩], [
        ⟨⟨false,6343734239247⟩,⟨false,6346079023776⟩⟩,
        ⟨⟨true,504229083451⟩,⟨true,503592738926⟩⟩,
        ⟨⟨false,47972053167⟩,⟨false,48065521210⟩⟩, ⟨⟨true,4719935497⟩,⟨true,4707251952⟩⟩,
        ⟨⟨false,480993146⟩,⟨false,482655607⟩⟩, ⟨⟨true,50268712⟩,⟨true,50054804⟩⟩,
        ⟨⟨false,5302795⟩,⟨false,5330185⟩⟩, ⟨⟨true,571988⟩,⟨true,568309⟩⟩,
        ⟨⟨false,61462⟩,⟨false,62156⟩⟩, ⟨⟨true,6914⟩,⟨true,6583⟩⟩,
        ⟨⟨false,629⟩,⟨false,924⟩⟩, ⟨⟨true,234⟩,⟨false,55⟩⟩, ⟨⟨true,93⟩,⟨false,197⟩⟩,
        ⟨⟨true,161⟩,⟨false,127⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,6382519512868⟩,⟨false,6384881109130⟩⟩, [
        ⟨⟨false,6358460573268⟩,⟨false,6360833455400⟩⟩,
        ⟨⟨true,499064370249⟩,⟨true,498426071114⟩⟩,
        ⟨⟨false,47939509802⟩,⟨false,48033074221⟩⟩, ⟨⟨true,4679371943⟩,⟨true,4666699124⟩⟩,
        ⟨⟨false,479524235⟩,⟨false,481182874⟩⟩, ⟨⟨true,49893442⟩,⟨true,49680218⟩⟩,
        ⟨⟨false,5279088⟩,⟨false,5306410⟩⟩, ⟨⟨true,568084⟩,⟨true,564371⟩⟩,
        ⟨⟨false,61107⟩,⟨false,61852⟩⟩, ⟨⟨true,6887⟩,⟨true,6510⟩⟩,
        ⟨⟨false,606⟩,⟨false,953⟩⟩, ⟨⟨true,250⟩,⟨false,88⟩⟩], [
        ⟨⟨false,6382519512868⟩,⟨false,6384881109130⟩⟩,
        ⟨⟨true,501407578161⟩,⟨true,500768366766⟩⟩,
        ⟨⟨false,48180202907⟩,⟨false,48274060051⟩⟩, ⟨⟨true,4704362032⟩,⟨true,4691637657⟩⟩,
        ⟨⟨false,482174420⟩,⟨false,483840815⟩⟩, ⟨⟨true,50177951⟩,⟨true,49963623⟩⟩,
        ⟨⟨false,5309837⟩,⟨false,5337305⟩⟩, ⟨⟨true,571453⟩,⟨true,567725⟩⟩,
        ⟨⟨false,61481⟩,⟨false,62224⟩⟩, ⟨⟨true,6930⟩,⟨true,6551⟩⟩,
        ⟨⟨false,613⟩,⟨false,956⟩⟩, ⟨⟨true,250⟩,⟨false,87⟩⟩, ⟨⟨true,109⟩,⟨false,229⟩⟩,
        ⟨⟨true,177⟩,⟨false,159⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,6399092929941⟩,⟨false,6401463499439⟩⟩, [
        ⟨⟨false,6374944806326⟩,⟨false,6377326733973⟩⟩,
        ⟨⟨true,497359007357⟩,⟨true,496719128067⟩⟩,
        ⟨⟨false,48117183192⟩,⟨false,48211004161⟩⟩, ⟨⟨true,4660729103⟩,⟨true,4648018267⟩⟩,
        ⟨⟨false,481494380⟩,⟨false,483158131⟩⟩, ⟨⟨true,49683782⟩,⟨true,49469880⟩⟩,
        ⟨⟨false,5301536⟩,⟨false,5328982⟩⟩, ⟨⟨true,565684⟩,⟨true,561914⟩⟩,
        ⟨⟨false,61346⟩,⟨false,62141⟩⟩, ⟨⟨true,6883⟩,⟨true,6458⟩⟩,
        ⟨⟨false,590⟩,⟨false,985⟩⟩, ⟨⟨true,266⟩,⟨false,120⟩⟩], [
        ⟨⟨false,6399092929941⟩,⟨false,6401463499439⟩⟩,
        ⟨⟨true,499692856525⟩,⟨true,499052068025⟩⟩,
        ⟨⟨false,48358865277⟩,⟨false,48452979349⟩⟩, ⟨⟨true,4685613935⟩,⟨true,4672851453⟩⟩,
        ⟨⟨false,484155845⟩,⟨false,485827365⟩⟩, ⟨⟨true,49967072⟩,⟨true,49752071⟩⟩,
        ⟨⟨false,5332416⟩,⟨false,5360010⟩⟩, ⟨⟨true,569038⟩,⟨true,565253⟩⟩,
        ⟨⟨false,61723⟩,⟨false,62517⟩⟩, ⟨⟨true,6926⟩,⟨true,6499⟩⟩,
        ⟨⟨false,597⟩,⟨false,988⟩⟩, ⟨⟨true,266⟩,⟨false,119⟩⟩, ⟨⟨true,125⟩,⟨false,261⟩⟩,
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
        (hz : (⟨⟨false,475750223557⟩,⟨false,486322450747⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 2 bands d0 d1 θ :=
    enclose (p := 2) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,475750223557⟩,⟨false,486322450747⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA112) (ab := accB112)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z74B1
