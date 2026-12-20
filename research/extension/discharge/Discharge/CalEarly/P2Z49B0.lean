import Discharge.CalEarly.P2Z49D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z49B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P2Z49D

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

private def midA : Iv := ⟨⟨false,14740739441330⟩,⟨false,14742817585002⟩⟩
private def halfA : Iv := ⟨⟨false,3797815816829⟩,⟨false,3797863517386⟩⟩
private def midB : Iv := ⟨⟨false,22549450655667⟩,⟨false,22551644431054⟩⟩
private def halfB : Iv := ⟨⟨false,4010895397504⟩,⟨false,4010963328671⟩⟩
private def midDiff : Iv := ⟨⟨true,7808826846054⟩,⟨true,7808711214335⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3889202105403⟩,⟨true,3889142268132⟩⟩,
    ⟨⟨false,129414711205⟩,⟨false,129415135552⟩⟩, ⟨⟨false,821018123⟩,⟨false,821116073⟩⟩,
    ⟨⟨true,15692448⟩,⟨true,15691429⟩⟩, ⟨⟨true,775098⟩,⟨true,775030⟩⟩,
    ⟨⟨false,14948⟩,⟨false,14954⟩⟩, ⟨⟨false,816⟩,⟨false,819⟩⟩, ⟨⟨true,10⟩,⟨true,8⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3889142094383⟩,⟨false,3889202311627⟩⟩,
    ⟨⟨false,131986690662⟩,⟨false,131987680608⟩⟩, ⟨⟨false,1173711949⟩,⟨false,1173809702⟩⟩,
    ⟨⟨true,13620605⟩,⟨true,13620478⟩⟩, ⟨⟨true,1042063⟩,⟨true,1041965⟩⟩,
    ⟨⟨false,10942⟩,⟨false,10946⟩⟩, ⟨⟨false,1349⟩,⟨false,1352⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1162677181086⟩,⟨false,1163007036056⟩⟩, [
        ⟨⟨false,1156435531291⟩,⟨false,1156769085935⟩⟩,
        ⟨⟨true,119648359429⟩,⟨true,119542511188⟩⟩,
        ⟨⟨false,12435728949⟩,⟨false,12454719088⟩⟩, ⟨⟨true,1304514453⟩,⟨true,1301633608⟩⟩,
        ⟨⟨false,137050166⟩,⟨false,137453676⟩⟩, ⟨⟨true,14566273⟩,⟨true,14512260⟩⟩,
        ⟨⟨false,1545019⟩,⟨false,1552070⟩⟩, ⟨⟨true,166245⟩,⟨true,165318⟩⟩,
        ⟨⟨false,17761⟩,⟨false,17906⟩⟩, ⟨⟨true,1958⟩,⟨true,1899⟩⟩,
        ⟨⟨false,184⟩,⟨false,234⟩⟩, ⟨⟨true,49⟩,⟨false,2⟩⟩], [
        ⟨⟨false,1162677181086⟩,⟨false,1163007036056⟩⟩,
        ⟨⟨true,120301748990⟩,⟨true,120195836846⟩⟩,
        ⟨⟨false,12504520231⟩,⟨false,12523567512⟩⟩, ⟨⟨true,1311810694⟩,⟨true,1308918149⟩⟩,
        ⟨⟨false,137825726⟩,⟨false,138231123⟩⟩, ⟨⟨true,14649542⟩,⟨true,14595256⟩⟩,
        ⟨⟨false,1553944⟩,⟨false,1561028⟩⟩, ⟨⟨true,167213⟩,⟨true,166282⟩⟩,
        ⟨⟨false,17866⟩,⟨false,18014⟩⟩, ⟨⟨true,1969⟩,⟨true,1911⟩⟩,
        ⟨⟨false,185⟩,⟨false,235⟩⟩, ⟨⟨true,49⟩,⟨false,2⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1963631009801⟩,⟨false,1964137157642⟩⟩, [
        ⟨⟨false,1955132981882⟩,⟨false,1955644956489⟩⟩,
        ⟨⟨true,179292757591⟩,⟨true,179123903740⟩⟩,
        ⟨⟨false,16935262955⟩,⟨false,16963127065⟩⟩, ⟨⟨true,1649314414⟩,⟨true,1645413830⟩⟩,
        ⟨⟨false,163604225⟩,⟨false,164115025⟩⟩, ⟨⟨true,16648947⟩,⟨true,16584144⟩⟩,
        ⟨⟨false,1708170⟩,⟨false,1716302⟩⟩, ⟨⟨true,179319⟩,⟨true,178261⟩⟩,
        ⟨⟨false,18775⟩,⟨false,18977⟩⟩, ⟨⟨true,2067⟩,⟨true,1959⟩⟩,
        ⟨⟨false,170⟩,⟨false,268⟩⟩, ⟨⟨true,81⟩,⟨false,18⟩⟩], [
        ⟨⟨false,1963631009801⟩,⟨false,1964137157642⟩⟩,
        ⟨⟨true,180118557777⟩,⟨true,179949628501⟩⟩,
        ⟨⟨false,17017370911⟩,⟨false,17045307452⟩⟩, ⟨⟨true,1657652118⟩,⟨true,1653737439⟩⟩,
        ⟨⟨false,164461619⟩,⟨false,164974589⟩⟩, ⟨⟨true,16738748⟩,⟨true,16673639⟩⟩,
        ⟨⟨false,1717614⟩,⟨false,1725784⟩⟩, ⟨⟨true,180329⟩,⟨true,179267⟩⟩,
        ⟨⟨false,18885⟩,⟨false,19086⟩⟩, ⟨⟨true,2078⟩,⟨true,1971⟩⟩,
        ⟨⟨false,171⟩,⟨false,269⟩⟩, ⟨⟨true,81⟩,⟨false,18⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2499222497111⟩,⟨false,2499812782405⟩⟩, [
        ⟨⟨false,2490147276144⟩,⟨false,2490744301118⟩⟩,
        ⟨⟨true,203741134948⟩,⟨true,203534796164⟩⟩,
        ⟨⟨false,18086259464⟩,⟨false,18117682143⟩⟩, ⟨⟨true,1705448578⟩,⟨true,1701278999⟩⟩,
        ⟨⟨false,166383872⟩,⟨false,166913335⟩⟩, ⟨⟨true,16791424⟩,⟨true,16725354⟩⟩,
        ⟨⟨false,1715452⟩,⟨false,1723700⟩⟩, ⟨⟨true,179730⟩,⟨true,178619⟩⟩,
        ⟨⟨false,18775⟩,⟨false,19025⟩⟩, ⟨⟨true,2099⟩,⟨true,1943⟩⟩,
        ⟨⟨false,154⟩,⟨false,300⟩⟩, ⟨⟨true,113⟩,⟨false,34⟩⟩], [
        ⟨⟨false,2499222497111⟩,⟨false,2499812782405⟩⟩,
        ⟨⟨true,204594955730⟩,⟨true,204388535391⟩⟩,
        ⟨⟨false,18169761327⟩,⟨false,18201259427⟩⟩, ⟨⟨true,1713857399⟩,⟨true,1709673428⟩⟩,
        ⟨⟨false,167244929⟩,⟨false,167776585⟩⟩, ⟨⟨true,16881419⟩,⟨true,16815042⟩⟩,
        ⟨⟨false,1724908⟩,⟨false,1733194⟩⟩, ⟨⟨true,180740⟩,⟨true,179627⟩⟩,
        ⟨⟨false,18885⟩,⟨false,19134⟩⟩, ⟨⟨true,2110⟩,⟨true,1955⟩⟩,
        ⟨⟨false,155⟩,⟨false,301⟩⟩, ⟨⟨true,113⟩,⟨false,34⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2846868838137⟩,⟨false,2847492034960⟩⟩, [
        ⟨⟨false,2837733967376⟩,⟨false,2838364070561⟩⟩,
        ⟨⟨true,209485347983⟩,⟨true,209256432412⟩⟩,
        ⟨⟨false,18204905454⟩,⟨false,18237268622⟩⟩, ⟨⟨true,1708207552⟩,⟨true,1704004469⟩⟩,
        ⟨⟨false,166450107⟩,⟨false,166980758⟩⟩, ⟨⟨true,16793153⟩,⟨true,16727006⟩⟩,
        ⟨⟨false,1715475⟩,⟨false,1723771⟩⟩, ⟨⟨true,179762⟩,⟨true,178603⟩⟩,
        ⟨⟨false,18759⟩,⟨false,19057⟩⟩, ⟨⟨true,2131⟩,⟨true,1927⟩⟩,
        ⟨⟨false,138⟩,⟨false,332⟩⟩, ⟨⟨true,145⟩,⟨false,50⟩⟩], [
        ⟨⟨false,2846868838137⟩,⟨false,2847492034960⟩⟩,
        ⟨⟨true,210340541564⟩,⟨true,210111541466⟩⟩,
        ⟨⟨false,18288440614⟩,⟨false,18320879451⟩⟩, ⟨⟨true,1716617222⟩,⟨true,1712399737⟩⟩,
        ⟨⟨false,167311185⟩,⟨false,167844032⟩⟩, ⟨⟨true,16883148⟩,⟨true,16816694⟩⟩,
        ⟨⟨false,1724931⟩,⟨false,1733265⟩⟩, ⟨⟨true,180772⟩,⟨true,179611⟩⟩,
        ⟨⟨false,18869⟩,⟨false,19166⟩⟩, ⟨⟨true,2142⟩,⟨true,1939⟩⟩,
        ⟨⟨false,139⟩,⟨false,333⟩⟩, ⟨⟨true,145⟩,⟨false,50⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,3065899634089⟩,⟨false,3066544397551⟩⟩, [
        ⟨⟨false,3056738758900⟩,⟨false,3057390546930⟩⟩,
        ⟨⟨true,206675381703⟩,⟨true,206432523212⟩⟩,
        ⟨⟨false,18256593438⟩,⟨false,18289349631⟩⟩, ⟨⟨true,1707121579⟩,⟨true,1702905857⟩⟩,
        ⟨⟨false,166474613⟩,⟨false,167005705⟩⟩, ⟨⟨true,16792592⟩,⟨true,16726389⟩⟩,
        ⟨⟨false,1715470⟩,⟨false,1723814⟩⟩, ⟨⟨true,179778⟩,⟨true,178571⟩⟩,
        ⟨⟨false,18743⟩,⟨false,19089⟩⟩, ⟨⟨true,2147⟩,⟨true,1895⟩⟩,
        ⟨⟨false,122⟩,⟨false,364⟩⟩, ⟨⟨true,161⟩,⟨false,82⟩⟩], [
        ⟨⟨false,3065899634089⟩,⟨false,3066544397551⟩⟩,
        ⟨⟨true,207530027426⟩,⟨true,207287087693⟩⟩,
        ⟨⟨false,18340140935⟩,⟨false,18372972852⟩⟩, ⟨⟨true,1715530958⟩,⟨true,1711300831⟩⟩,
        ⟨⟨false,167335696⟩,⟨false,167868988⟩⟩, ⟨⟨true,16882587⟩,⟨true,16816077⟩⟩,
        ⟨⟨false,1724926⟩,⟨false,1733308⟩⟩, ⟨⟨true,180788⟩,⟨true,179579⟩⟩,
        ⟨⟨false,18853⟩,⟨false,19198⟩⟩, ⟨⟨true,2158⟩,⟨true,1907⟩⟩,
        ⟨⟨false,123⟩,⟨false,365⟩⟩, ⟨⟨true,161⟩,⟨false,82⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩,
        ⟨⟨true,144⟩,⟨false,96⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,3199846853194⟩,⟨false,3200515711133⟩⟩, [
        ⟨⟨false,3190560620121⟩,⟨false,3191236809552⟩⟩,
        ⟨⟨true,201005212388⟩,⟨true,200753487201⟩⟩,
        ⟨⟨false,18506530135⟩,⟨false,18539960274⟩⟩, ⟨⟨true,1695698554⟩,⟨true,1691436247⟩⟩,
        ⟨⟨false,167013670⟩,⟨false,167547906⟩⟩, ⟨⟨true,16766456⟩,⟨true,16700022⟩⟩,
        ⟨⟨false,1716747⟩,⟨false,1725148⟩⟩, ⟨⟨true,179736⟩,⟨true,178481⟩⟩,
        ⟨⟨false,18727⟩,⟨false,19121⟩⟩, ⟨⟨true,2163⟩,⟨true,1863⟩⟩,
        ⟨⟨false,106⟩,⟨false,396⟩⟩, ⟨⟨true,177⟩,⟨false,114⟩⟩], [
        ⟨⟨false,3199846853194⟩,⟨false,3200515711133⟩⟩,
        ⟨⟨true,201854127628⟩,⟨true,201602329302⟩⟩,
        ⟨⟨false,18590348182⟩,⟨false,18623853896⟩⟩, ⟨⟨true,1704094819⟩,⟨true,1699818066⟩⟩,
        ⟨⟨false,167875401⟩,⟨false,168411844⟩⟩, ⟨⟨true,16856418⟩,⟨true,16789676⟩⟩,
        ⟨⟨false,1726203⟩,⟨false,1734644⟩⟩, ⟨⟨true,180746⟩,⟨true,179489⟩⟩,
        ⟨⟨false,18837⟩,⟨false,19230⟩⟩, ⟨⟨true,2174⟩,⟨true,1875⟩⟩,
        ⟨⟨false,107⟩,⟨false,397⟩⟩, ⟨⟨true,177⟩,⟨false,114⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩,
        ⟨⟨true,160⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,3279360145719⟩,⟨false,3280049888217⟩⟩, [
        ⟨⟨false,3269864328120⟩,⟨false,3270561698179⟩⟩,
        ⟨⟨true,195288192052⟩,⟨true,195030707110⟩⟩,
        ⟨⟨false,18924446494⟩,⟨false,18958624122⟩⟩, ⟨⟨true,1664726732⟩,⟨true,1660387897⟩⟩,
        ⟨⟨false,169339260⟩,⟨false,169881268⟩⟩, ⟨⟨true,16589657⟩,⟨true,16522422⟩⟩,
        ⟨⟨false,1730330⟩,⟨false,1738840⟩⟩, ⟨⟨true,178704⟩,⟨true,177394⟩⟩,
        ⟨⟨false,18786⟩,⟨false,19229⟩⟩, ⟨⟨true,2178⟩,⟨true,1830⟩⟩, ⟨⟨false,90⟩,⟨false,428⟩⟩,
        ⟨⟨true,193⟩,⟨false,146⟩⟩], [
        ⟨⟨false,3279360145719⟩,⟨false,3280049888217⟩⟩,
        ⟨⟨true,196121575770⟩,⟨true,195864026325⟩⟩,
        ⟨⟨false,19009430987⟩,⟨false,19043684183⟩⟩, ⟨⟨true,1673034300⟩,⟨true,1668680951⟩⟩,
        ⟨⟨false,170207811⟩,⟨false,170752046⟩⟩, ⟨⟨true,16679087⟩,⟨true,16611544⟩⟩,
        ⟨⟨false,1739829⟩,⟨false,1748381⟩⟩, ⟨⟨true,179709⟩,⟨true,178397⟩⟩,
        ⟨⟨false,18897⟩,⟨false,19338⟩⟩, ⟨⟨true,2189⟩,⟨true,1842⟩⟩, ⟨⟨false,91⟩,⟨false,429⟩⟩,
        ⟨⟨true,193⟩,⟨false,146⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩, ⟨⟨true,176⟩,⟨false,160⟩⟩,
        ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,3325176785974⟩,⟨false,3325882417204⟩⟩, [
        ⟨⟨false,3315441380281⟩,⟨false,3316154850217⟩⟩,
        ⟨⟨true,190640160913⟩,⟨true,190378893580⟩⟩,
        ⟨⟨false,19401787528⟩,⟨false,19436634642⟩⟩, ⟨⟨true,1615357985⟩,⟨true,1610923620⟩⟩,
        ⟨⟨false,174480824⟩,⟨false,175035353⟩⟩, ⟨⟨true,16050580⟩,⟨true,15981671⟩⟩,
        ⟨⟨false,1787213⟩,⟨false,1795961⟩⟩, ⟨⟨true,172682⟩,⟨true,171300⟩⟩,
        ⟨⟨false,19407⟩,⟨false,19901⟩⟩, ⟨⟨true,2131⟩,⟨true,1735⟩⟩, ⟨⟨false,75⟩,⟨false,461⟩⟩,
        ⟨⟨true,209⟩,⟨false,178⟩⟩], [
        ⟨⟨false,3325176785974⟩,⟨false,3325882417204⟩⟩,
        ⟨⟨true,191448765722⟩,⟨true,191187439980⟩⟩,
        ⟨⟨false,19489352748⟩,⟨false,19524276073⟩⟩, ⟨⟨true,1623394928⟩,⟨true,1618945866⟩⟩,
        ⟨⟨false,175377939⟩,⟨false,175934729⟩⟩, ⟨⟨true,16136977⟩,⟨true,16067749⟩⟩,
        ⟨⟨false,1797035⟩,⟨false,1805829⟩⟩, ⟨⟨true,173655⟩,⟨true,172270⟩⟩,
        ⟨⟨false,19521⟩,⟨false,20014⟩⟩, ⟨⟨true,2142⟩,⟨true,1747⟩⟩, ⟨⟨false,76⟩,⟨false,462⟩⟩,
        ⟨⟨true,209⟩,⟨false,178⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩, ⟨⟨true,192⟩,⟨false,192⟩⟩,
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
    ⟨true, ⟨⟨false,3121487978538⟩,⟨false,3122815580852⟩⟩, [
        ⟨⟨false,3103889851834⟩,⟨false,3105223691307⟩⟩,
        ⟨⟨true,329223751972⟩,⟨true,328871304180⟩⟩,
        ⟨⟨false,35057507441⟩,⟨false,35119138304⟩⟩, ⟨⟨true,3768408568⟩,⟨true,3759053023⟩⟩,
        ⟨⟨false,405333437⟩,⟨false,406656611⟩⟩, ⟨⟨true,44120271⟩,⟨true,43940733⟩⟩,
        ⟨⟨false,4787620⟩,⟨false,4811361⟩⟩, ⟨⟨true,527231⟩,⟨true,524124⟩⟩,
        ⟨⟨false,57625⟩,⟨false,58050⟩⟩, ⟨⟨true,6433⟩,⟨true,6345⟩⟩,
        ⟨⟨false,681⟩,⟨false,735⟩⟩, ⟨⟨true,104⟩,⟨true,54⟩⟩], [
        ⟨⟨false,3121487978538⟩,⟨false,3122815580852⟩⟩,
        ⟨⟨true,331111486473⟩,⟨true,330758328404⟩⟩,
        ⟨⟨false,35260989001⟩,⟨false,35322853772⟩⟩, ⟨⟨true,3790511318⟩,⟨true,3781112421⟩⟩,
        ⟨⟨false,407737031⟩,⟨false,409066991⟩⟩, ⟨⟨true,44384399⟩,⟨true,44203884⟩⟩,
        ⟨⟨false,4816562⟩,⟨false,4840435⟩⟩, ⟨⟨true,530448⟩,⟨true,527321⟩⟩,
        ⟨⟨false,57976⟩,⟨false,58408⟩⟩, ⟨⟨true,6473⟩,⟨true,6385⟩⟩,
        ⟨⟨false,685⟩,⟨false,740⟩⟩, ⟨⟨true,105⟩,⟨true,54⟩⟩, ⟨⟨true,13⟩,⟨false,37⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,4756667306262⟩,⟨false,4758574376442⟩⟩, [
        ⟨⟨false,4734183469157⟩,⟨false,4736100028601⟩⟩,
        ⟨⟨true,454671032321⟩,⟨true,454162048503⟩⟩,
        ⟨⟨false,44799601361⟩,⟨false,44882869889⟩⟩, ⟨⟨true,4536800633⟩,⟨true,4524939305⟩⟩,
        ⟨⟨false,466163575⟩,⟨false,467754525⟩⟩, ⟨⟨true,49024763⟩,⟨true,48817817⟩⟩,
        ⟨⟨false,5182001⟩,⟨false,5208504⟩⟩, ⟨⟨true,559657⟩,⟨true,556252⟩⟩,
        ⟨⟨false,60243⟩,⟨false,60733⟩⟩, ⟨⟨true,6678⟩,⟨true,6537⟩⟩,
        ⟨⟨false,677⟩,⟨false,780⟩⟩, ⟨⟨true,136⟩,⟨true,38⟩⟩], [
        ⟨⟨false,4756667306262⟩,⟨false,4758574376442⟩⟩,
        ⟨⟨true,456943023385⟩,⟨true,456433178876⟩⟩,
        ⟨⟨false,45033591221⟩,⟨false,45117140061⟩⟩, ⟨⟨true,4561356145⟩,⟨true,4549444799⟩⟩,
        ⟨⟨false,468764986⟩,⟨false,470363514⟩⟩, ⟨⟨true,49305097⟩,⟨true,49097092⟩⟩,
        ⟨⟨false,5212266⟩,⟨false,5238905⟩⟩, ⟨⟨true,562985⟩,⟨true,559557⟩⟩,
        ⟨⟨false,60603⟩,⟨false,61100⟩⟩, ⟨⟨true,6719⟩,⟨true,6579⟩⟩,
        ⟨⟨false,681⟩,⟨false,785⟩⟩, ⟨⟨true,137⟩,⟨true,38⟩⟩, ⟨⟨true,29⟩,⟨false,69⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,5585295501506⟩,⟨false,5587438049556⟩⟩, [
        ⟨⟨false,5561846960128⟩,⟨false,5564000165178⟩⟩,
        ⟨⟨true,494031022579⟩,⟨true,493453557584⟩⟩,
        ⟨⟨false,46723346481⟩,⟨false,46813107499⟩⟩, ⟨⟨true,4634055970⟩,⟨true,4621694060⟩⟩,
        ⟨⟨false,471142400⟩,⟨false,472768932⟩⟩, ⟨⟨true,49288358⟩,⟨true,49078955⟩⟩,
        ⟨⟨false,5195904⟩,⟨false,5222599⟩⟩, ⟨⟨true,560441⟩,⟨true,556981⟩⟩,
        ⟨⟨false,60263⟩,⟨false,60801⟩⟩, ⟨⟨true,6710⟩,⟨true,6521⟩⟩,
        ⟨⟨false,661⟩,⟨false,812⟩⟩, ⟨⟨true,168⟩,⟨true,22⟩⟩], [
        ⟨⟨false,5585295501506⟩,⟨false,5587438049556⟩⟩,
        ⟨⟨true,496351564391⟩,⟨true,495773207741⟩⟩,
        ⟨⟨false,46959833120⟩,⟨false,47049880996⟩⟩, ⟨⟨true,4658743071⟩,⟨true,4646330523⟩⟩,
        ⟨⟨false,473750789⟩,⟨false,475384954⟩⟩, ⟨⟨true,49569076⟩,⟨true,49358608⟩⟩,
        ⟨⟨false,5226189⟩,⟨false,5253023⟩⟩, ⟨⟨true,563770⟩,⟨true,560288⟩⟩,
        ⟨⟨false,60623⟩,⟨false,61168⟩⟩, ⟨⟨true,6751⟩,⟨true,6563⟩⟩,
        ⟨⟨false,665⟩,⟨false,817⟩⟩, ⟨⟨true,169⟩,⟨true,22⟩⟩, ⟨⟨true,45⟩,⟨false,101⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,5991499819237⟩,⟨false,5993729586372⟩⟩, [
        ⟨⟨false,5967971788841⟩,⟨false,5970212386690⟩⟩,
        ⟨⟨true,501298561311⟩,⟨true,500691200207⟩⟩,
        ⟨⟨false,46881477693⟩,⟨false,46972536671⟩⟩, ⟨⟨true,4637896983⟩,⟨true,4625486818⟩⟩,
        ⟨⟨false,471238231⟩,⟨false,472866524⟩⟩, ⟨⟨true,49290944⟩,⟨true,49081442⟩⟩,
        ⟨⟨false,5195951⟩,⟨false,5222694⟩⟩, ⟨⟨true,560473⟩,⟨true,556965⟩⟩,
        ⟨⟨false,60247⟩,⟨false,60833⟩⟩, ⟨⟨true,6742⟩,⟨true,6505⟩⟩,
        ⟨⟨false,645⟩,⟨false,844⟩⟩, ⟨⟨true,200⟩,⟨true,6⟩⟩], [
        ⟨⟨false,5991499819237⟩,⟨false,5993729586372⟩⟩,
        ⟨⟨true,503621014516⟩,⟨true,503012756468⟩⟩,
        ⟨⟨false,47118012505⟩,⟨false,47209358725⟩⟩, ⟨⟨true,4662585359⟩,⟨true,4650124540⟩⟩,
        ⟨⟨false,473846653⟩,⟨false,475482579⟩⟩, ⟨⟨true,49571663⟩,⟨true,49361095⟩⟩,
        ⟨⟨false,5226236⟩,⟨false,5253118⟩⟩, ⟨⟨true,563802⟩,⟨true,560272⟩⟩,
        ⟨⟨false,60607⟩,⟨false,61200⟩⟩, ⟨⟨true,6783⟩,⟨true,6547⟩⟩,
        ⟨⟨false,649⟩,⟨false,849⟩⟩, ⟨⟨true,201⟩,⟨true,6⟩⟩, ⟨⟨true,61⟩,⟨false,133⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,6184120761971⟩,⟨false,6186393092066⟩⟩, [
        ⟨⟨false,6160571609313⟩,⟨false,6162854876718⟩⟩,
        ⟨⟨true,498981407363⟩,⟨true,498360767885⟩⟩,
        ⟨⟨false,46923447842⟩,⟨false,47014832480⟩⟩, ⟨⟨true,4637021190⟩,⟨true,4624600869⟩⟩,
        ⟨⟨false,471257957⟩,⟨false,472886614⟩⟩, ⟨⟨true,49290497⟩,⟨true,49080942⟩⟩,
        ⟨⟨false,5195943⟩,⟨false,5222734⟩⟩, ⟨⟨true,560490⟩,⟨true,556934⟩⟩,
        ⟨⟨false,60231⟩,⟨false,60865⟩⟩, ⟨⟨true,6759⟩,⟨true,6474⟩⟩,
        ⟨⟨false,629⟩,⟨false,876⟩⟩, ⟨⟨true,217⟩,⟨false,25⟩⟩], [
        ⟨⟨false,6184120761971⟩,⟨false,6186393092066⟩⟩,
        ⟨⟨true,501303418804⟩,⟨true,500681884928⟩⟩,
        ⟨⟨false,47159992604⟩,⟨false,47251664492⟩⟩, ⟨⟨true,4661709332⟩,⟨true,4649238353⟩⟩,
        ⟨⟨false,473866385⟩,⟨false,475502673⟩⟩, ⟨⟨true,49571215⟩,⟨true,49360595⟩⟩,
        ⟨⟨false,5226228⟩,⟨false,5253158⟩⟩, ⟨⟨true,563819⟩,⟨true,560241⟩⟩,
        ⟨⟨false,60591⟩,⟨false,61232⟩⟩, ⟨⟨true,6800⟩,⟨true,6516⟩⟩,
        ⟨⟨false,633⟩,⟨false,881⟩⟩, ⟨⟨true,218⟩,⟨false,25⟩⟩, ⟨⟨true,77⟩,⟨false,165⟩⟩,
        ⟨⟨true,145⟩,⟨false,95⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,6272475893713⟩,⟨false,6274776917655⟩⟩, [
        ⟨⟨false,6248844516505⟩,⟨false,6251156692480⟩⟩,
        ⟨⟨true,495254435554⟩,⟨true,494627710975⟩⟩,
        ⟨⟨false,47087355721⟩,⟨false,47179215780⟩⟩, ⟨⟨true,4629531418⟩,⟨true,4617080883⟩⟩,
        ⟨⟨false,471612065⟩,⟨false,473242745⟩⟩, ⟨⟨true,49273264⟩,⟨true,49063550⟩⟩,
        ⟨⟨false,5196782⟩,⟨false,5223626⟩⟩, ⟨⟨true,560470⟩,⟨true,556864⟩⟩,
        ⟨⟨false,60215⟩,⟨false,60897⟩⟩, ⟨⟨true,6775⟩,⟨true,6442⟩⟩,
        ⟨⟨false,613⟩,⟨false,908⟩⟩, ⟨⟨true,233⟩,⟨false,57⟩⟩], [
        ⟨⟨false,6272475893713⟩,⟨false,6274776917655⟩⟩,
        ⟨⟨true,497572690125⟩,⟨true,496945075693⟩⟩,
        ⟨⟨false,47324078197⟩,⟨false,47416225411⟩⟩, ⟨⟨true,4654210900⟩,⟨true,4641709701⟩⟩,
        ⟨⟨false,474220922⟩,⟨false,475859240⟩⟩, ⟨⟨true,49553960⟩,⟨true,49343178⟩⟩,
        ⟨⟨false,5227068⟩,⟨false,5254050⟩⟩, ⟨⟨true,563799⟩,⟨true,560171⟩⟩,
        ⟨⟨false,60575⟩,⟨false,61264⟩⟩, ⟨⟨true,6816⟩,⟨true,6484⟩⟩,
        ⟨⟨false,617⟩,⟨false,913⟩⟩, ⟨⟨true,234⟩,⟨false,57⟩⟩, ⟨⟨true,93⟩,⟨false,197⟩⟩,
        ⟨⟨true,161⟩,⟨false,127⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,6311681667068⟩,⟨false,6313999567178⟩⟩, [
        ⟨⟨false,6287945263923⟩,⟨false,6290274465411⟩⟩,
        ⟨⟨true,492412951723⟩,⟨true,491783323025⟩⟩,
        ⟨⟨false,47296764393⟩,⟨false,47389017633⟩⟩, ⟨⟨true,4613879560⟩,⟨true,4601387842⟩⟩,
        ⟨⟨false,472798104⟩,⟨false,474432749⟩⟩, ⟨⟨true,49182225⟩,⟨true,48972091⟩⟩,
        ⟨⟨false,5203839⟩,⟨false,5230763⟩⟩, ⟨⟨true,559935⟩,⟨true,556279⟩⟩,
        ⟨⟨false,60234⟩,⟨false,60965⟩⟩, ⟨⟨true,6791⟩,⟨true,6410⟩⟩,
        ⟨⟨false,597⟩,⟨false,940⟩⟩, ⟨⟨true,249⟩,⟨false,89⟩⟩], [
        ⟨⟨false,6311681667068⟩,⟨false,6313999567178⟩⟩,
        ⟨⟨true,494723356503⟩,⟨true,494092842259⟩⟩,
        ⟨⟨false,47534081707⟩,⟨false,47626622219⟩⟩, ⟨⟨true,4638513365⟩,⟨true,4625970946⟩⟩,
        ⟨⟨false,475410511⟩,⟨false,477052800⟩⟩, ⟨⟨true,49462642⟩,⟨true,49251439⟩⟩,
        ⟨⟨false,5234147⟩,⟨false,5261210⟩⟩, ⟨⟨true,563262⟩,⟨true,559584⟩⟩,
        ⟨⟨false,60595⟩,⟨false,61332⟩⟩, ⟨⟨true,6832⟩,⟨true,6452⟩⟩,
        ⟨⟨false,601⟩,⟨false,945⟩⟩, ⟨⟨true,250⟩,⟨false,89⟩⟩, ⟨⟨true,109⟩,⟨false,229⟩⟩,
        ⟨⟨true,177⟩,⟨false,159⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,6328510660443⟩,⟨false,6330837615494⟩⟩, [
        ⟨⟨false,6304683845376⟩,⟨false,6307022175485⟩⟩,
        ⟨⟨true,490682697645⟩,⟨true,490051467804⟩⟩,
        ⟨⟨false,47476884191⟩,⟨false,47569398002⟩⟩, ⟨⟨true,4594995272⟩,⟨true,4582464987⟩⟩,
        ⟨⟨false,474792167⟩,⟨false,476431989⟩⟩, ⟨⟨true,48970187⟩,⟨true,48759370⟩⟩,
        ⟨⟨false,5226520⟩,⟨false,5253573⟩⟩, ⟨⟨true,557511⟩,⟨true,553797⟩⟩,
        ⟨⟨false,60477⟩,⟨false,61259⟩⟩, ⟨⟨true,6787⟩,⟨true,6358⟩⟩,
        ⟨⟨false,581⟩,⟨false,972⟩⟩, ⟨⟨true,265⟩,⟨false,121⟩⟩], [
        ⟨⟨false,6328510660443⟩,⟨false,6330837615494⟩⟩,
        ⟨⟨true,492983622488⟩,⟨true,492351510215⟩⟩,
        ⟨⟨false,47715202487⟩,⟨false,47808003949⟩⟩, ⟨⟨true,4619522630⟩,⟨true,4606941545⟩⟩,
        ⟨⟨false,477415972⟩,⟨false,479063455⟩⟩, ⟨⟨true,49249376⟩,⟨true,49037488⟩⟩,
        ⟨⟨false,5256965⟩,⟨false,5284152⟩⟩, ⟨⟨true,560821⟩,⟨true,557088⟩⟩,
        ⟨⟨false,60842⟩,⟨false,61627⟩⟩, ⟨⟨true,6828⟩,⟨true,6400⟩⟩,
        ⟨⟨false,585⟩,⟨false,977⟩⟩, ⟨⟨true,266⟩,⟨false,121⟩⟩, ⟨⟨true,125⟩,⟨false,261⟩⟩,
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
        (hz : (⟨⟨true,63433363141⟩,⟨true,52861135951⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 2 bands d0 d1 θ :=
    enclose (p := 2) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,63433363141⟩,⟨true,52861135951⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA112) (ab := accB112)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z49B0
