import Discharge.CalEarly.P2Z65D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z65B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P2Z65D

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

private def midA : Iv := ⟨⟨false,14809322590828⟩,⟨false,14811401303599⟩⟩
private def halfA : Iv := ⟨⟨false,3799390981238⟩,⟨false,3799438816995⟩⟩
private def midB : Iv := ⟨⟨false,22621851516502⟩,⟨false,22624046102201⟩⟩
private def halfB : Iv := ⟨⟨false,4013137944432⟩,⟨false,4013205981613⟩⟩
private def midDiff : Iv := ⟨⟨true,7812644798604⟩,⟨true,7812528925671⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3891179777085⟩,⟨true,3891118300190⟩⟩,
    ⟨⟨false,129428737157⟩,⟨false,129429164608⟩⟩, ⟨⟨false,824248776⟩,⟨false,824346785⟩⟩,
    ⟨⟨true,15659154⟩,⟨true,15658129⟩⟩, ⟨⟨true,777190⟩,⟨true,777121⟩⟩,
    ⟨⟨false,14892⟩,⟨false,14898⟩⟩, ⟨⟨false,819⟩,⟨false,822⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3891119051565⟩,⟨false,3891179058173⟩⟩,
    ⟨⟨false,132019384832⟩,⟨false,132020378170⟩⟩, ⟨⟨false,1176937887⟩,⟨false,1177035693⟩⟩,
    ⟨⟨true,13616709⟩,⟨true,13616575⟩⟩, ⟨⟨true,1045140⟩,⟨true,1045041⟩⟩,
    ⟨⟨false,10916⟩,⟨false,10920⟩⟩, ⟨⟨false,1356⟩,⟨false,1360⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1172169010682⟩,⟨false,1172502562786⟩⟩, [
        ⟨⟨false,1165867944161⟩,⟨false,1166205397647⟩⟩,
        ⟨⟨true,120706251203⟩,⟨true,120597601245⟩⟩,
        ⟨⟨false,12553712089⟩,⟨false,12573255895⟩⟩, ⟨⟨true,1317800620⟩,⟨true,1314832942⟩⟩,
        ⟨⟨false,138528348⟩,⟨false,138944207⟩⟩, ⟨⟨true,14733712⟩,⟨true,14678033⟩⟩,
        ⟨⟨false,1563642⟩,⟨false,1570907⟩⟩, ⟨⟨true,168368⟩,⟨true,167415⟩⟩,
        ⟨⟨false,17998⟩,⟨false,18149⟩⟩, ⟨⟨true,1984⟩,⟨true,1923⟩⟩,
        ⟨⟨false,186⟩,⟨false,237⟩⟩, ⟨⟨true,49⟩,⟨false,1⟩⟩], [
        ⟨⟨false,1172169010682⟩,⟨false,1172502562786⟩⟩,
        ⟨⟨true,121366279319⟩,⟨true,121257572811⟩⟩,
        ⟨⟨false,12623247512⟩,⟨false,12642849219⟩⟩, ⟨⟨true,1325180551⟩,⟨true,1322200928⟩⟩,
        ⟨⟨false,139313283⟩,⟨false,139731070⟩⟩, ⟨⟨true,14818044⟩,⟨true,14762084⟩⟩,
        ⟨⟨false,1572683⟩,⟨false,1579992⟩⟩, ⟨⟨true,169350⟩,⟨true,168393⟩⟩,
        ⟨⟨false,18103⟩,⟨false,18256⟩⟩, ⟨⟨true,1995⟩,⟨true,1934⟩⟩,
        ⟨⟨false,187⟩,⟨false,238⟩⟩, ⟨⟨true,49⟩,⟨false,1⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1977833200960⟩,⟨false,1978344743097⟩⟩, [
        ⟨⟨false,1969258330974⟩,⟨false,1969776001117⟩⟩,
        ⟨⟨true,180756843204⟩,⟨true,180583513403⟩⟩,
        ⟨⟨false,17087809486⟩,⟨false,17116477097⟩⟩, ⟨⟨true,1665570145⟩,⟨true,1661553601⟩⟩,
        ⟨⟨false,165332175⟩,⟨false,165858396⟩⟩, ⟨⟨true,16837914⟩,⟨true,16771136⟩⟩,
        ⟨⟨false,1728599⟩,⟨false,1736972⟩⟩, ⟨⟨true,181600⟩,⟨true,180511⟩⟩,
        ⟨⟨false,19026⟩,⟨false,19232⟩⟩, ⟨⟨true,2093⟩,⟨true,1983⟩⟩,
        ⟨⟨false,172⟩,⟨false,271⟩⟩, ⟨⟨true,81⟩,⟨false,17⟩⟩], [
        ⟨⟨false,1977833200960⟩,⟨false,1978344743097⟩⟩,
        ⟨⟨true,181590760675⟩,⟨true,181417365681⟩⟩,
        ⟨⟨false,17170787377⟩,⟨false,17199528347⟩⟩, ⟨⟨true,1674002269⟩,⟨true,1669971338⟩⟩,
        ⟨⟨false,166199847⟩,⟨false,166728294⟩⟩, ⟨⟨true,16928853⟩,⟨true,16861765⟩⟩,
        ⟨⟨false,1738164⟩,⟨false,1746589⟩⟩, ⟨⟨true,182625⟩,⟨true,181531⟩⟩,
        ⟨⟨false,19134⟩,⟨false,19344⟩⟩, ⟨⟨true,2104⟩,⟨true,1994⟩⟩,
        ⟨⟨false,173⟩,⟨false,272⟩⟩, ⟨⟨true,81⟩,⟨false,17⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2515341332937⟩,⟨false,2515937734800⟩⟩, [
        ⟨⟨false,2506185542932⟩,⟨false,2506789025613⟩⟩,
        ⟨⟨true,205329007426⟩,⟨true,205117205876⟩⟩,
        ⟨⟨false,18246166579⟩,⟨false,18278487168⟩⟩, ⟨⟨true,1722140677⟩,⟨true,1717848041⟩⟩,
        ⟨⟨false,168136598⟩,⟨false,168681979⟩⟩, ⟨⟨true,16981853⟩,⟨true,16913774⟩⟩,
        ⟨⟨false,1735965⟩,⟨false,1744456⟩⟩, ⟨⟨true,182016⟩,⟨true,180876⟩⟩,
        ⟨⟨false,19026⟩,⟨false,19280⟩⟩, ⟨⟨true,2125⟩,⟨true,1967⟩⟩,
        ⟨⟨false,156⟩,⟨false,303⟩⟩, ⟨⟨true,113⟩,⟨false,33⟩⟩], [
        ⟨⟨false,2515341332937⟩,⟨false,2515937734800⟩⟩,
        ⟨⟨true,206191161708⟩,⟨true,205979289581⟩⟩,
        ⟨⟨false,18330550883⟩,⟨false,18362947856⟩⟩, ⟨⟨true,1730644648⟩,⟨true,1726337317⟩⟩,
        ⟨⟨false,169007975⟩,⟨false,169555599⟩⟩, ⟨⟨true,17072990⟩,⟨true,17004594⟩⟩,
        ⟨⟨false,1745542⟩,⟨false,1754083⟩⟩, ⟨⟨true,183041⟩,⟨true,181897⟩⟩,
        ⟨⟨false,19134⟩,⟨false,19392⟩⟩, ⟨⟨true,2136⟩,⟨true,1978⟩⟩,
        ⟨⟨false,157⟩,⟨false,304⟩⟩, ⟨⟨true,113⟩,⟨false,33⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2863424588309⟩,⟨false,2864054203642⟩⟩, [
        ⟨⟨false,2854208696216⟩,⟨false,2854845568569⟩⟩,
        ⟨⟨true,211103192737⟩,⟨true,210868243837⟩⟩,
        ⟨⟨false,18365696427⟩,⟨false,18398979517⟩⟩, ⟨⟨true,1724926607⟩,⟨true,1720599681⟩⟩,
        ⟨⟨false,168203609⟩,⟨false,168750205⟩⟩, ⟨⟨true,16983607⟩,⟨true,16915447⟩⟩,
        ⟨⟨false,1735988⟩,⟨false,1744528⟩⟩, ⟨⟨true,182048⟩,⟨true,180860⟩⟩,
        ⟨⟨false,19010⟩,⟨false,19312⟩⟩, ⟨⟨true,2157⟩,⟨true,1951⟩⟩,
        ⟨⟨false,140⟩,⟨false,335⟩⟩, ⟨⟨true,145⟩,⟨false,49⟩⟩], [
        ⟨⟨false,2863424588309⟩,⟨false,2864054203642⟩⟩,
        ⟨⟨true,211966733068⟩,⟨true,211731710686⟩⟩,
        ⟨⟨false,18450114416⟩,⟨false,18483474145⟩⟩, ⟨⟨true,1733431439⟩,⟨true,1729089806⟩⟩,
        ⟨⟨false,169075007⟩,⟨false,169623848⟩⟩, ⟨⟨true,17074745⟩,⟨true,17006268⟩⟩,
        ⟨⟨false,1745565⟩,⟨false,1754155⟩⟩, ⟨⟨true,183073⟩,⟨true,181881⟩⟩,
        ⟨⟨false,19118⟩,⟨false,19424⟩⟩, ⟨⟨true,2168⟩,⟨true,1962⟩⟩,
        ⟨⟨false,141⟩,⟨false,336⟩⟩, ⟨⟨true,145⟩,⟨false,49⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,3082217896813⟩,⟨false,3082869223697⟩⟩, [
        ⟨⟨false,3072976198608⟩,⟨false,3073634904037⟩⟩,
        ⟨⟨true,208309906556⟩,⟨true,208060694387⟩⟩,
        ⟨⟨false,18416981270⟩,⟨false,18450663900⟩⟩, ⟨⟨true,1723851241⟩,⟨true,1719511536⟩⟩,
        ⟨⟨false,168227826⟩,⟨false,168774870⟩⟩, ⟨⟨true,16983054⟩,⟨true,16914839⟩⟩,
        ⟨⟨false,1735982⟩,⟨false,1744571⟩⟩, ⟨⟨true,182064⟩,⟨true,180828⟩⟩,
        ⟨⟨false,18994⟩,⟨false,19344⟩⟩, ⟨⟨true,2173⟩,⟨true,1919⟩⟩,
        ⟨⟨false,124⟩,⟨false,367⟩⟩, ⟨⟨true,161⟩,⟨false,81⟩⟩], [
        ⟨⟨false,3082217896813⟩,⟨false,3082869223697⟩⟩,
        ⟨⟨true,209172904296⟩,⟨true,208923621938⟩⟩,
        ⟨⟨false,18501411453⟩,⟨false,18535170779⟩⟩, ⟨⟨true,1732355783⟩,⟨true,1728001370⟩⟩,
        ⟨⟨false,169099229⟩,⟨false,169648521⟩⟩, ⟨⟨true,17074192⟩,⟨true,17005659⟩⟩,
        ⟨⟨false,1745559⟩,⟨false,1754198⟩⟩, ⟨⟨true,183089⟩,⟨true,181849⟩⟩,
        ⟨⟨false,19102⟩,⟨false,19456⟩⟩, ⟨⟨true,2184⟩,⟨true,1930⟩⟩,
        ⟨⟨false,125⟩,⟨false,368⟩⟩, ⟨⟨true,161⟩,⟨false,81⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩,
        ⟨⟨true,144⟩,⟨false,96⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,3215703741652⟩,⟨false,3216379202284⟩⟩, [
        ⟨⟨false,3206337438985⟩,⟨false,3207020592172⟩⟩,
        ⟨⟨true,202667059121⟩,⟨true,202408808664⟩⟩,
        ⟨⟨false,18665398219⟩,⟨false,18699768655⟩⟩, ⟨⟨true,1712510927⟩,⟨true,1708123812⟩⟩,
        ⟨⟨false,168762398⟩,⟨false,169312630⟩⟩, ⟨⟨true,16957165⟩,⟨true,16888712⟩⟩,
        ⟨⟨false,1737245⟩,⟨false,1745891⟩⟩, ⟨⟨true,182023⟩,⟨true,180738⟩⟩,
        ⟨⟨false,18978⟩,⟨false,19376⟩⟩, ⟨⟨true,2189⟩,⟨true,1887⟩⟩,
        ⟨⟨false,108⟩,⟨false,399⟩⟩, ⟨⟨true,177⟩,⟨false,113⟩⟩], [
        ⟨⟨false,3215703741652⟩,⟨false,3216379202284⟩⟩,
        ⟨⟨true,203524367489⟩,⟨true,203266055081⟩⟩,
        ⟨⟨false,18750096720⟩,⟨false,18784543703⟩⟩, ⟨⟨true,1721002475⟩,⟨true,1716600612⟩⟩,
        ⟨⟨false,169634448⟩,⟨false,170186929⟩⟩, ⟨⟨true,17048269⟩,⟨true,16979500⟩⟩,
        ⟨⟨false,1746824⟩,⟨false,1755522⟩⟩, ⟨⟨true,183047⟩,⟨true,181759⟩⟩,
        ⟨⟨false,19086⟩,⟨false,19488⟩⟩, ⟨⟨true,2200⟩,⟨true,1898⟩⟩,
        ⟨⟨false,109⟩,⟨false,400⟩⟩, ⟨⟨true,177⟩,⟨false,113⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩,
        ⟨⟨true,160⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,3294753984579⟩,⟨false,3295450292421⟩⟩, [
        ⟨⟨false,3285179615756⟩,⟨false,3285883918853⟩⟩,
        ⟨⟨true,196987565603⟩,⟨true,196723470406⟩⟩,
        ⟨⟨false,19080270039⟩,⟨false,19115400338⟩⟩, ⟨⟨true,1681786309⟩,⟨true,1677321339⟩⟩,
        ⟨⟨false,171067862⟩,⟨false,171625987⟩⟩, ⟨⟨true,16782011⟩,⟨true,16712747⟩⟩,
        ⟨⟨false,1750695⟩,⟨false,1759451⟩⟩, ⟨⟨true,181001⟩,⟨true,179661⟩⟩,
        ⟨⟨false,19037⟩,⟨false,19483⟩⟩, ⟨⟨true,2204⟩,⟨true,1854⟩⟩, ⟨⟨false,92⟩,⟨false,431⟩⟩,
        ⟨⟨true,193⟩,⟨false,145⟩⟩], [
        ⟨⟨false,3294753984579⟩,⟨false,3295450292421⟩⟩,
        ⟨⟨true,197829465806⟩,⟨true,197565317533⟩⟩,
        ⟨⟨false,19166124934⟩,⟨false,19201331777⟩⟩, ⟨⟨true,1690189981⟩,⟨true,1685710195⟩⟩,
        ⟨⟨false,171946666⟩,⟨false,172507056⟩⟩, ⟨⟨true,16872590⟩,⟨true,16803008⟩⟩,
        ⟨⟨false,1760313⟩,⟨false,1769122⟩⟩, ⟨⟨true,182019⟩,⟨true,180680⟩⟩,
        ⟨⟨false,19145⟩,⟨false,19595⟩⟩, ⟨⟨true,2215⟩,⟨true,1865⟩⟩, ⟨⟨false,93⟩,⟨false,432⟩⟩,
        ⟨⟨true,193⟩,⟨false,145⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩, ⟨⟨true,176⟩,⟨false,160⟩⟩,
        ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,3340193947564⟩,⟨false,3340906068942⟩⟩, [
        ⟨⟨false,3330382177609⟩,⟨false,3331102510420⟩⟩,
        ⟨⟨true,192379925122⟩,⟨true,192112010277⟩⟩,
        ⟨⟨false,19553240943⟩,⟨false,19589048930⟩⟩, ⟨⟨true,1632892070⟩,⟨true,1628330280⟩⟩,
        ⟨⟨false,176157707⟩,⟨false,176728531⟩⟩, ⟨⟨true,16248592⟩,⟨true,16177631⟩⟩,
        ⟨⟨false,1806955⟩,⟨false,1815954⟩⟩, ⟨⟨true,175048⟩,⟨true,173637⟩⟩,
        ⟨⟨false,19651⟩,⟨false,20148⟩⟩, ⟨⟨true,2158⟩,⟨true,1759⟩⟩, ⟨⟨false,77⟩,⟨false,464⟩⟩,
        ⟨⟨true,209⟩,⟨false,177⟩⟩], [
        ⟨⟨false,3340193947564⟩,⟨false,3340906068942⟩⟩,
        ⟨⟨true,193197283881⟩,⟨true,192929322405⟩⟩,
        ⟨⟨false,19641650679⟩,⟨false,19677535843⟩⟩, ⟨⟨true,1641027952⟩,⟨true,1636451157⟩⟩,
        ⟨⟨false,177064765⟩,⟨false,177637890⟩⟩, ⟨⟨true,16336170⟩,⟨true,16264888⟩⟩,
        ⟨⟨false,1816894⟩,⟨false,1825949⟩⟩, ⟨⟨true,176032⟩,⟨true,174622⟩⟩,
        ⟨⟨false,19762⟩,⟨false,20262⟩⟩, ⟨⟨true,2168⟩,⟨true,1770⟩⟩, ⟨⟨false,78⟩,⟨false,465⟩⟩,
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
    ⟨true, ⟨⟨false,3152185571749⟩,⟨false,3153531287014⟩⟩, [
        ⟨⟨false,3134422191530⟩,⟨false,3135774097826⟩⟩,
        ⟨⟨true,332389062244⟩,⟨true,332033070548⟩⟩,
        ⟨⟨false,35386869990⟩,⟨false,35449059300⟩⟩, ⟨⟨true,3802992496⟩,⟨true,3793557033⟩⟩,
        ⟨⟨false,408967374⟩,⟨false,410301391⟩⟩, ⟨⟨true,44506327⟩,⟨true,44325372⟩⟩,
        ⟨⟨false,4828522⟩,⟨false,4852444⟩⟩, ⟨⟨true,531621⟩,⟨true,528492⟩⟩,
        ⟨⟨false,58092⟩,⟨false,58523⟩⟩, ⟨⟨true,6486⟩,⟨true,6396⟩⟩,
        ⟨⟨false,685⟩,⟨false,744⟩⟩, ⟨⟨true,105⟩,⟨true,54⟩⟩], [
        ⟨⟨false,3152185571749⟩,⟨false,3153531287014⟩⟩,
        ⟨⟨true,334294124837⟩,⟨true,333937407147⟩⟩,
        ⟨⟨false,35592174917⟩,⟨false,35654601024⟩⟩, ⟨⟨true,3825288689⟩,⟨true,3815809427⟩⟩,
        ⟨⟨false,411391486⟩,⟨false,412732360⟩⟩, ⟨⟨true,44772659⟩,⟨true,44590711⟩⟩,
        ⟨⟨false,4857697⟩,⟨false,4881755⟩⟩, ⟨⟨true,534867⟩,⟨true,531710⟩⟩,
        ⟨⟨false,58445⟩,⟨false,58882⟩⟩, ⟨⟨true,6523⟩,⟨true,6434⟩⟩,
        ⟨⟨false,690⟩,⟨false,748⟩⟩, ⟨⟨true,105⟩,⟨true,54⟩⟩, ⟨⟨true,13⟩,⟨false,37⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,4798992023741⟩,⟨false,4800923885741⟩⟩, [
        ⟨⟨false,4776311794018⟩,⟨false,4778253083582⟩⟩,
        ⟨⟨true,458681912331⟩,⟨true,458168310452⟩⟩,
        ⟨⟨false,45191107355⟩,⟨false,45275061712⟩⟩, ⟨⟨true,4576013352⟩,⟨true,4564058686⟩⟩,
        ⟨⟨false,470143033⟩,⟨false,471746153⟩⟩, ⟨⟨true,49436980⟩,⟨true,49228495⟩⟩,
        ⟨⟨false,5224876⟩,⟨false,5251566⟩⟩, ⟨⟨true,564198⟩,⟨true,560769⟩⟩,
        ⟨⟨false,60720⟩,⟨false,61218⟩⟩, ⟨⟨true,6731⟩,⟨true,6589⟩⟩,
        ⟨⟨false,681⟩,⟨false,789⟩⟩, ⟨⟨true,137⟩,⟨true,38⟩⟩], [
        ⟨⟨false,4798992023741⟩,⟨false,4800923885741⟩⟩,
        ⟨⟨true,460973547425⟩,⟨true,460459065874⟩⟩,
        ⟨⟨false,45427093713⟩,⟨false,45511331692⟩⟩, ⟨⟨true,4600775395⟩,⟨true,4588770225⟩⟩,
        ⟨⟨false,472765946⟩,⟨false,474376722⟩⟩, ⟨⟨true,49719595⟩,⟨true,49510031⟩⟩,
        ⟨⟨false,5255378⟩,⟨false,5282218⟩⟩, ⟨⟨true,567554⟩,⟨true,564098⟩⟩,
        ⟨⟨false,61083⟩,⟨false,61588⟩⟩, ⟨⟨true,6770⟩,⟨true,6628⟩⟩,
        ⟨⟨false,686⟩,⟨false,793⟩⟩, ⟨⟨true,137⟩,⟨true,38⟩⟩, ⟨⟨true,29⟩,⟨false,69⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,5631230631315⟩,⟨false,5633400249370⟩⟩, [
        ⟨⟨false,5607582845352⟩,⟨false,5609763051907⟩⟩,
        ⟨⟨true,498184974967⟩,⟨true,497602651207⟩⟩,
        ⟨⟨false,47120552843⟩,⟨false,47211016200⟩⟩, ⟨⟨true,4673494678⟩,⟨true,4661038479⟩⟩,
        ⟨⟨false,475130372⟩,⟨false,476769120⟩⟩, ⟨⟨true,49700869⟩,⟨true,49489924⟩⟩,
        ⟨⟨false,5238783⟩,⟨false,5265667⟩⟩, ⟨⟨true,564982⟩,⟨true,561498⟩⟩,
        ⟨⟨false,60740⟩,⟨false,61286⟩⟩, ⟨⟨true,6763⟩,⟨true,6573⟩⟩,
        ⟨⟨false,665⟩,⟨false,821⟩⟩, ⟨⟨true,169⟩,⟨true,22⟩⟩], [
        ⟨⟨false,5631230631315⟩,⟨false,5633400249370⟩⟩,
        ⟨⟨true,500525273863⟩,⟨true,499942038944⟩⟩,
        ⟨⟨false,47359040233⟩,⟨false,47449793791⟩⟩, ⟨⟨true,4698388456⟩,⟨true,4685881130⟩⟩,
        ⟨⟨false,477760265⟩,⟨false,479406723⟩⟩, ⟨⟨true,49983860⟩,⟨true,49771836⟩⟩,
        ⟨⟨false,5269307⟩,⟨false,5296339⟩⟩, ⟨⟨true,568340⟩,⟨true,564828⟩⟩,
        ⟨⟨false,61103⟩,⟨false,61656⟩⟩, ⟨⟨true,6802⟩,⟨true,6612⟩⟩,
        ⟨⟨false,670⟩,⟨false,825⟩⟩, ⟨⟨true,169⟩,⟨true,22⟩⟩, ⟨⟨true,45⟩,⟨false,101⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,6038074322530⟩,⟨false,6040331889886⟩⟩, [
        ⟨⟨false,6014347215524⟩,⟨false,6016615542848⟩⟩,
        ⟨⟨true,505447357237⟩,⟨true,504835135979⟩⟩,
        ⟨⟨false,47278351389⟩,⟨false,47370110844⟩⟩, ⟨⟨true,4677322377⟩,⟨true,4664818049⟩⟩,
        ⟨⟨false,475225735⟩,⟨false,476866238⟩⟩, ⟨⟨true,49703440⟩,⟨true,49492395⟩⟩,
        ⟨⟨false,5238830⟩,⟨false,5265762⟩⟩, ⟨⟨true,565014⟩,⟨true,561482⟩⟩,
        ⟨⟨false,60724⟩,⟨false,61318⟩⟩, ⟨⟨true,6795⟩,⟨true,6557⟩⟩,
        ⟨⟨false,649⟩,⟨false,853⟩⟩, ⟨⟨true,201⟩,⟨true,6⟩⟩], [
        ⟨⟨false,6038074322530⟩,⟨false,6040331889886⟩⟩,
        ⟨⟨true,507789560913⟩,⟨true,507176423179⟩⟩,
        ⟨⟨false,47516886714⟩,⟨false,47608936754⟩⟩, ⟨⟨true,4702217422⟩,⟨true,4689661953⟩⟩,
        ⟨⟨false,477855659⟩,⟨false,479503876⟩⟩, ⟨⟨true,49986432⟩,⟨true,49774309⟩⟩,
        ⟨⟨false,5269354⟩,⟨false,5296434⟩⟩, ⟨⟨true,568372⟩,⟨true,564812⟩⟩,
        ⟨⟨false,61087⟩,⟨false,61688⟩⟩, ⟨⟨true,6834⟩,⟨true,6596⟩⟩,
        ⟨⟨false,654⟩,⟨false,857⟩⟩, ⟨⟨true,201⟩,⟨true,6⟩⟩, ⟨⟨true,61⟩,⟨false,133⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,6230456729636⟩,⟨false,6232757093068⟩⟩, [
        ⟨⟨false,6206708412689⟩,⟨false,6209019642731⟩⟩,
        ⟨⟨true,503123824450⟩,⟨true,502498370157⟩⟩,
        ⟨⟨false,47320497116⟩,⟨false,47412581606⟩⟩, ⟨⟨true,4676441314⟩,⟨true,4663926828⟩⟩,
        ⟨⟨false,475245618⟩,⟨false,476886483⟩⟩, ⟨⟨true,49702989⟩,⟨true,49491890⟩⟩,
        ⟨⟨false,5238822⟩,⟨false,5265802⟩⟩, ⟨⟨true,565031⟩,⟨true,561451⟩⟩,
        ⟨⟨false,60708⟩,⟨false,61350⟩⟩, ⟨⟨true,6812⟩,⟨true,6526⟩⟩,
        ⟨⟨false,633⟩,⟨false,885⟩⟩, ⟨⟨true,218⟩,⟨false,25⟩⟩], [
        ⟨⟨false,6230456729636⟩,⟨false,6232757093068⟩⟩,
        ⟨⟨true,505465583728⟩,⟨true,504839215499⟩⟩,
        ⟨⟨false,47559042473⟩,⟨false,47651417552⟩⟩, ⟨⟨true,4701336122⟩,⟨true,4688770493⟩⟩,
        ⟨⟨false,477875547⟩,⟨false,479524126⟩⟩, ⟨⟨true,49985981⟩,⟨true,49773804⟩⟩,
        ⟨⟨false,5269346⟩,⟨false,5296474⟩⟩, ⟨⟨true,568389⟩,⟨true,564781⟩⟩,
        ⟨⟨false,61071⟩,⟨false,61720⟩⟩, ⟨⟨true,6851⟩,⟨true,6565⟩⟩,
        ⟨⟨false,638⟩,⟨false,889⟩⟩, ⟨⟨true,218⟩,⟨false,25⟩⟩, ⟨⟨true,77⟩,⟨false,165⟩⟩,
        ⟨⟨true,145⟩,⟨false,95⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,6318451387151⟩,⟨false,6320780477060⟩⟩, [
        ⟨⟨false,6294620972094⟩,⟨false,6296961142135⟩⟩,
        ⟨⟨true,499407135347⟩,⟨true,498775636778⟩⟩,
        ⟨⟨false,47484154457⟩,⟨false,47576711958⟩⟩, ⟨⟨true,4668954283⟩,⟨true,4656409723⟩⟩,
        ⟨⟨false,475599990⟩,⟨false,477242874⟩⟩, ⟨⟨true,49685722⟩,⟨true,49474467⟩⟩,
        ⟨⟨false,5239663⟩,⟨false,5266697⟩⟩, ⟨⟨true,565011⟩,⟨true,561381⟩⟩,
        ⟨⟨false,60692⟩,⟨false,61382⟩⟩, ⟨⟨true,6828⟩,⟨true,6494⟩⟩,
        ⟨⟨false,617⟩,⟨false,917⟩⟩, ⟨⟨true,234⟩,⟨false,57⟩⟩], [
        ⟨⟨false,6318451387151⟩,⟨false,6320780477060⟩⟩,
        ⟨⟨true,501745139165⟩,⟨true,501112731184⟩⟩,
        ⟨⟨false,47722877659⟩,⟨false,47815725655⟩⟩, ⟨⟨true,4693840419⟩,⟨true,4681244708⟩⟩,
        ⟨⟨false,478230355⟩,⟨false,479880953⟩⟩, ⟨⟨true,49968694⟩,⟨true,49756359⟩⟩,
        ⟨⟨false,5270189⟩,⟨false,5297371⟩⟩, ⟨⟨true,568369⟩,⟨true,564711⟩⟩,
        ⟨⟨false,61055⟩,⟨false,61752⟩⟩, ⟨⟨true,6867⟩,⟨true,6533⟩⟩,
        ⟨⟨false,622⟩,⟨false,921⟩⟩, ⟨⟨true,234⟩,⟨false,57⟩⟩, ⟨⟨true,93⟩,⟨false,197⟩⟩,
        ⟨⟨true,161⟩,⟨false,127⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,6357384680614⟩,⟨false,6359730604192⟩⟩, [
        ⟨⟨false,6333449786500⟩,⟨false,6335806938085⟩⟩,
        ⟨⟨true,496582896321⟩,⟨true,495948519774⟩⟩,
        ⟨⟨false,47692473544⟩,⟨false,47785420912⟩⟩, ⟨⟨true,4653370582⟩,⟨true,4640785144⟩⟩,
        ⟨⟨false,476781851⟩,⟨false,478428675⟩⟩, ⟨⟨true,49594929⟩,⟨true,49383257⟩⟩,
        ⟨⟨false,5246706⟩,⟨false,5273818⟩⟩, ⟨⟨true,564476⟩,⟨true,560797⟩⟩,
        ⟨⟨false,60711⟩,⟨false,61450⟩⟩, ⟨⟨true,6844⟩,⟨true,6462⟩⟩,
        ⟨⟨false,601⟩,⟨false,949⟩⟩, ⟨⟨true,250⟩,⟨false,89⟩⟩], [
        ⟨⟨false,6357384680614⟩,⟨false,6359730604192⟩⟩,
        ⟨⟨true,498913084560⟩,⟨true,498277802857⟩⟩,
        ⟨⟨false,47931789488⟩,⟨false,48025027474⟩⟩, ⟨⟨true,4678211163⟩,⟨true,4665574544⟩⟩,
        ⟨⟨false,479415765⟩,⟨false,481070304⟩⟩, ⟨⟨true,49877622⟩,⟨true,49664868⟩⟩,
        ⟨⟨false,5277255⟩,⟨false,5304515⟩⟩, ⟨⟨true,567833⟩,⟨true,564125⟩⟩,
        ⟨⟨false,61075⟩,⟨false,61820⟩⟩, ⟨⟨true,6883⟩,⟨true,6501⟩⟩,
        ⟨⟨false,606⟩,⟨false,953⟩⟩, ⟨⟨true,250⟩,⟨false,89⟩⟩, ⟨⟨true,109⟩,⟨false,229⟩⟩,
        ⟨⟨true,177⟩,⟨false,159⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,6374047932695⟩,⟨false,6376402857788⟩⟩, [
        ⟨⟨false,6350023389896⟩,⟨false,6352389615565⟩⟩,
        ⟨⟨true,494868465988⟩,⟨true,494232503848⟩⟩,
        ⟨⟨false,47871073005⟩,⟨false,47964277951⟩⟩, ⟨⟨true,4634632526⟩,⟨true,4622008925⟩⟩,
        ⟨⟨false,478761851⟩,⟨false,480413804⟩⟩, ⟨⟨true,49384242⟩,⟨true,49171894⟩⟩,
        ⟨⟨false,5269261⟩,⟨false,5296497⟩⟩, ⟨⟨true,562064⟩,⟨true,558330⟩⟩,
        ⟨⟨false,60951⟩,⟨false,61741⟩⟩, ⟨⟨true,6840⟩,⟨true,6410⟩⟩,
        ⟨⟨false,585⟩,⟨false,981⟩⟩, ⟨⟨true,266⟩,⟨false,121⟩⟩], [
        ⟨⟨false,6374047932695⟩,⟨false,6376402857788⟩⟩,
        ⟨⟨true,497189247699⟩,⟨true,496552383471⟩⟩,
        ⟨⟨false,48111382869⟩,⟨false,48204878819⟩⟩, ⟨⟨true,4659367330⟩,⟨true,4646692467⟩⟩,
        ⟨⟨false,481407098⟩,⟨false,483066781⟩⟩, ⟨⟨true,49665712⟩,⟨true,49452281⟩⟩,
        ⟨⟨false,5299941⟩,⟨false,5327328⟩⟩, ⟨⟨true,565407⟩,⟨true,561642⟩⟩,
        ⟨⟨false,61320⟩,⟨false,62115⟩⟩, ⟨⟨true,6879⟩,⟨true,6449⟩⟩,
        ⟨⟨false,590⟩,⟨false,985⟩⟩, ⟨⟨true,266⟩,⟨false,121⟩⟩, ⟨⟨true,125⟩,⟨false,261⟩⟩,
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
        (hz : (⟨⟨false,285450134134⟩,⟨false,296022361324⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 2 bands d0 d1 θ :=
    enclose (p := 2) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,285450134134⟩,⟨false,296022361324⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA112) (ab := accB112)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z65B1
