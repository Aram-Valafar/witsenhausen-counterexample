import Discharge.CalEarly.P2Z21D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z21B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P2Z21D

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

private def midA : Iv := ⟨⟨false,14624419179180⟩,⟨false,14626498771606⟩⟩
private def halfA : Iv := ⟨⟨false,3795157844686⟩,⟨false,3795205889499⟩⟩
private def midB : Iv := ⟨⟨false,22426678682837⟩,⟨false,22428874521289⟩⟩
private def halfB : Iv := ⟨⟨false,4007101658965⟩,⟨false,4007169860189⟩⟩
private def midDiff : Iv := ⟨⟨true,7802375749685⟩,⟨true,7802259503655⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3885860178145⟩,⟨true,3885800631395⟩⟩,
    ⟨⟨false,129391253720⟩,⟨false,129391685970⟩⟩, ⟨⟨false,815529277⟩,⟨false,815627372⟩⟩,
    ⟨⟨true,15749499⟩,⟨true,15748468⟩⟩, ⟨⟨true,771545⟩,⟨true,771477⟩⟩,
    ⟨⟨false,15044⟩,⟨false,15049⟩⟩, ⟨⟨false,811⟩,⟨false,814⟩⟩, ⟨⟨true,10⟩,⟨true,8⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3885798348096⟩,⟨false,3885862493936⟩⟩,
    ⟨⟨false,131931586838⟩,⟨false,131932585423⟩⟩, ⟨⟨false,1168243442⟩,⟨false,1168341330⟩⟩,
    ⟨⟨true,13627775⟩,⟨true,13627634⟩⟩, ⟨⟨true,1036880⟩,⟨true,1036781⟩⟩,
    ⟨⟨false,10986⟩,⟨false,10990⟩⟩, ⟨⟨false,1337⟩,⟨false,1341⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1146776541362⟩,⟨false,1147100819493⟩⟩, [
        ⟨⟨false,1140623201642⟩,⟨false,1140951111578⟩⟩,
        ⟨⟨true,117983616920⟩,⟨true,117879714782⟩⟩,
        ⟨⟨false,12259856204⟩,⟨false,12278491299⟩⟩, ⟨⟨true,1285753765⟩,⟨true,1282927232⟩⟩,
        ⟨⟨false,135049770⟩,⟨false,135445633⟩⟩, ⟨⟨true,14350230⟩,⟨true,14297243⟩⟩,
        ⟨⟨false,1521794⟩,⟨false,1528711⟩⟩, ⟨⟨true,163710⟩,⟨true,162797⟩⟩,
        ⟨⟨false,17487⟩,⟨false,17630⟩⟩, ⟨⟨true,1924⟩,⟨true,1867⟩⟩,
        ⟨⟨false,179⟩,⟨false,229⟩⟩, ⟨⟨true,48⟩,⟨false,2⟩⟩], [
        ⟨⟨false,1146776541362⟩,⟨false,1147100819493⟩⟩,
        ⟨⟨true,118627612116⟩,⟨true,118523647304⟩⟩,
        ⟨⟨false,12327642996⟩,⟨false,12346334160⟩⟩, ⟨⟨true,1292941814⟩,⟨true,1290103801⟩⟩,
        ⟨⟨false,135813673⟩,⟨false,136211378⟩⟩, ⟨⟨true,14432229⟩,⟨true,14378974⟩⟩,
        ⟨⟨false,1530579⟩,⟨false,1537534⟩⟩, ⟨⟨true,164663⟩,⟨true,163749⟩⟩,
        ⟨⟨false,17589⟩,⟨false,17731⟩⟩, ⟨⟨true,1938⟩,⟨true,1878⟩⟩,
        ⟨⟨false,180⟩,⟨false,232⟩⟩, ⟨⟨true,49⟩,⟨false,2⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1939815910183⟩,⟨false,1940313936944⟩⟩, [
        ⟨⟨false,1931429880343⟩,⟨false,1931933635418⟩⟩,
        ⟨⟨true,177019984860⟩,⟨true,176854029573⟩⟩,
        ⟨⟨false,16712186053⟩,⟨false,16739560133⟩⟩, ⟨⟨true,1626830811⟩,⟨true,1623000120⟩⟩,
        ⟨⟨false,161309939⟩,⟨false,161811439⟩⟩, ⟨⟨true,16409239⟩,⟨true,16345629⟩⟩,
        ⟨⟨false,1683051⟩,⟨false,1691031⟩⟩, ⟨⟨true,176632⟩,⟨true,175585⟩⟩,
        ⟨⟨false,18489⟩,⟨false,18688⟩⟩, ⟨⟨true,2032⟩,⟨true,1925⟩⟩,
        ⟨⟨false,165⟩,⟨false,263⟩⟩, ⟨⟨true,80⟩,⟨false,18⟩⟩], [
        ⟨⟨false,1939815910183⟩,⟨false,1940313936944⟩⟩,
        ⟨⟨true,177834530073⟩,⟨true,177668500782⟩⟩,
        ⟨⟨false,16793142033⟩,⟨false,16820587249⟩⟩, ⟨⟨true,1635048495⟩,⟨true,1631203964⟩⟩,
        ⟨⟨false,162154722⟩,⟨false,162658348⟩⟩, ⟨⟨true,16497690⟩,⟨true,16433783⟩⟩,
        ⟨⟨false,1692352⟩,⟨false,1700370⟩⟩, ⟨⟨true,177624⟩,⟨true,176579⟩⟩,
        ⟨⟨false,18595⟩,⟨false,18791⟩⟩, ⟨⟨true,2047⟩,⟨true,1936⟩⟩,
        ⟨⟨false,166⟩,⟨false,266⟩⟩, ⟨⟨true,81⟩,⟨false,18⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2472177344454⟩,⟨false,2472758418019⟩⟩, [
        ⟨⟨false,2463218112509⟩,⟨false,2463805817355⟩⟩,
        ⟨⟨true,201309735991⟩,⟨true,201106730641⟩⟩,
        ⟨⟨false,17855236415⟩,⟨false,17886128154⟩⟩, ⟨⟨true,1682554166⟩,⟨true,1678457571⟩⟩,
        ⟨⟨false,164068277⟩,⟨false,164588228⟩⟩, ⟨⟨true,16550572⟩,⟨true,16485709⟩⟩,
        ⟨⟨false,1690275⟩,⟨false,1698370⟩⟩, ⟨⟨true,177039⟩,⟨true,175943⟩⟩,
        ⟨⟨false,18489⟩,⟨false,18736⟩⟩, ⟨⟨true,2064⟩,⟨true,1909⟩⟩,
        ⟨⟨false,149⟩,⟨false,295⟩⟩, ⟨⟨true,112⟩,⟨false,34⟩⟩], [
        ⟨⟨false,2472177344454⟩,⟨false,2472758418019⟩⟩,
        ⟨⟨true,202152097005⟩,⟨true,201949011566⟩⟩,
        ⟨⟨false,17937575603⟩,⟨false,17968541440⟩⟩, ⟨⟨true,1690842398⟩,⟨true,1686731671⟩⟩,
        ⟨⟨false,164916690⟩,⟨false,165438793⟩⟩, ⟨⟨true,16639216⟩,⟨true,16574053⟩⟩,
        ⟨⟨false,1699585⟩,⟨false,1707719⟩⟩, ⟨⟨true,178031⟩,⟨true,176937⟩⟩,
        ⟨⟨false,18595⟩,⟨false,18839⟩⟩, ⟨⟨true,2079⟩,⟨true,1920⟩⟩,
        ⟨⟨false,150⟩,⟨false,298⟩⟩, ⟨⟨true,113⟩,⟨false,34⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2819085316005⟩,⟨false,2819698821444⟩⟩, [
        ⟨⟨false,2810066660535⟩,⟨false,2810686962293⟩⟩,
        ⟨⟨true,207035787835⟩,⟨true,206810379815⟩⟩,
        ⟨⟨false,17973435072⟩,⟨false,18005260341⟩⟩, ⟨⟨true,1685301257⟩,⟨true,1681171407⟩⟩,
        ⟨⟨false,164134199⟩,⟨false,164655330⟩⟩, ⟨⟨true,16552293⟩,⟨true,16487353⟩⟩,
        ⟨⟨false,1690298⟩,⟨false,1698441⟩⟩, ⟨⟨true,177071⟩,⟨true,175927⟩⟩,
        ⟨⟨false,18473⟩,⟨false,18768⟩⟩, ⟨⟨true,2096⟩,⟨true,1893⟩⟩,
        ⟨⟨false,133⟩,⟨false,327⟩⟩, ⟨⟨true,144⟩,⟨false,50⟩⟩], [
        ⟨⟨false,2819085316005⟩,⟨false,2819698821444⟩⟩,
        ⟨⟨true,207879515764⟩,⟨true,207654024691⟩⟩,
        ⟨⟨false,18055807395⟩,⟨false,18087707010⟩⟩, ⟨⟨true,1693590335⟩,⟨true,1689446344⟩⟩,
        ⟨⟨false,164982635⟩,⟨false,165505917⟩⟩, ⟨⟨true,16640937⟩,⟨true,16575697⟩⟩,
        ⟨⟨false,1699608⟩,⟨false,1707790⟩⟩, ⟨⟨true,178063⟩,⟨true,176921⟩⟩,
        ⟨⟨false,18579⟩,⟨false,18871⟩⟩, ⟨⟨true,2111⟩,⟨true,1904⟩⟩,
        ⟨⟨false,134⟩,⟨false,330⟩⟩, ⟨⟨true,145⟩,⟨false,50⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,3038519117251⟩,⟨false,3039153960021⟩⟩, [
        ⟨⟨false,3029474377899⟩,⟨false,3030116134638⟩⟩,
        ⟨⟨true,204218003470⟩,⟨true,203978699151⟩⟩,
        ⟨⟨false,18025282632⟩,⟨false,18057500661⟩⟩, ⟨⟨true,1684211734⟩,⟨true,1680069246⟩⟩,
        ⟨⟨false,164158784⟩,⟨false,164680363⟩⟩, ⟨⟨true,16551730⟩,⟨true,16486736⟩⟩,
        ⟨⟨false,1690293⟩,⟨false,1698484⟩⟩, ⟨⟨true,177087⟩,⟨true,175895⟩⟩,
        ⟨⟨false,18457⟩,⟨false,18800⟩⟩, ⟨⟨true,2112⟩,⟨true,1861⟩⟩,
        ⟨⟨false,117⟩,⟨false,359⟩⟩, ⟨⟨true,160⟩,⟨false,82⟩⟩], [
        ⟨⟨false,3038519117251⟩,⟨false,3039153960021⟩⟩,
        ⟨⟨true,205061181768⟩,⟨true,204821797680⟩⟩,
        ⟨⟨false,18107667327⟩,⟨false,18139959769⟩⟩, ⟨⟨true,1692500520⟩,⟨true,1688343886⟩⟩,
        ⟨⟨false,165007230⟩,⟨false,165530958⟩⟩, ⟨⟨true,16640374⟩,⟨true,16575080⟩⟩,
        ⟨⟨false,1699603⟩,⟨false,1707833⟩⟩, ⟨⟨true,178079⟩,⟨true,176889⟩⟩,
        ⟨⟨false,18563⟩,⟨false,18903⟩⟩, ⟨⟨true,2127⟩,⟨true,1872⟩⟩,
        ⟨⟨false,118⟩,⟨false,362⟩⟩, ⟨⟨true,161⟩,⟨false,82⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩,
        ⟨⟨true,144⟩,⟨false,96⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,3173251449474⟩,⟨false,3173910350101⟩⟩, [
        ⟨⟨false,3164080587973⟩,⟨false,3164746709527⟩⟩,
        ⟨⟨true,198513834666⟩,⟨true,198265650717⟩⟩,
        ⟨⟨false,18276746652⟩,⟨false,18309639278⟩⟩, ⟨⟨true,1672717945⟩,⟨true,1668528749⟩⟩,
        ⟨⟨false,164701206⟩,⟨false,165225946⟩⟩, ⟨⟨true,16525431⟩,⟨true,16460203⟩⟩,
        ⟨⟨false,1691581⟩,⟨false,1699824⟩⟩, ⟨⟨true,177045⟩,⟨true,175805⟩⟩,
        ⟨⟨false,18441⟩,⟨false,18832⟩⟩, ⟨⟨true,2128⟩,⟨true,1829⟩⟩,
        ⟨⟨false,101⟩,⟨false,391⟩⟩, ⟨⟨true,176⟩,⟨false,114⟩⟩], [
        ⟨⟨false,3173251449474⟩,⟨false,3173910350101⟩⟩,
        ⟨⟨true,199351247026⟩,⟨true,199102991452⟩⟩,
        ⟨⟨false,18359403586⟩,⟨false,18392370478⟩⟩, ⟨⟨true,1680993533⟩,⟨true,1676790158⟩⟩,
        ⟨⟨false,165550309⟩,⟨false,166077197⟩⟩, ⟨⟨true,16614042⟩,⟨true,16548517⟩⟩,
        ⟨⟨false,1700891⟩,⟨false,1709175⟩⟩, ⟨⟨true,178037⟩,⟨true,176799⟩⟩,
        ⟨⟨false,18547⟩,⟨false,18935⟩⟩, ⟨⟨true,2143⟩,⟨true,1840⟩⟩,
        ⟨⟨false,102⟩,⟨false,394⟩⟩, ⟨⟨true,177⟩,⟨false,114⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩,
        ⟨⟨true,160⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,3253555173488⟩,⟨false,3254235052941⟩⟩, [
        ⟨⟨false,3244172657807⟩,⟨false,3244860055507⟩⟩,
        ⟨⟨true,192740138930⟩,⟨true,192486157689⟩⟩,
        ⟨⟨false,18698793356⟩,⟨false,18732437465⟩⟩, ⟨⟨true,1641441174⟩,⟨true,1637175048⟩⟩,
        ⟨⟨false,167049585⟩,⟨false,167582148⟩⟩, ⟨⟨true,16346910⟩,⟨true,16280874⟩⟩,
        ⟨⟨false,1705297⟩,⟨false,1713649⟩⟩, ⟨⟨true,176000⟩,⟨true,174708⟩⟩,
        ⟨⟨false,18501⟩,⟨false,18940⟩⟩, ⟨⟨true,2143⟩,⟨true,1796⟩⟩, ⟨⟨false,85⟩,⟨false,423⟩⟩,
        ⟨⟨true,192⟩,⟨false,146⟩⟩], [
        ⟨⟨false,3253555173488⟩,⟨false,3254235052941⟩⟩,
        ⟨⟨true,193561866952⟩,⟨true,193307822772⟩⟩,
        ⟨⟨false,18782628154⟩,⟨false,18816346533⟩⟩, ⟨⟨true,1649627200⟩,⟨true,1645346825⟩⟩,
        ⟨⟨false,167905575⟩,⟨false,168440301⟩⟩, ⟨⟨true,16434983⟩,⟨true,16368653⟩⟩,
        ⟨⟨false,1714650⟩,⟨false,1723043⟩⟩, ⟨⟨true,176989⟩,⟨true,175697⟩⟩,
        ⟨⟨false,18607⟩,⟨false,19044⟩⟩, ⟨⟨true,2158⟩,⟨true,1807⟩⟩, ⟨⟨false,86⟩,⟨false,426⟩⟩,
        ⟨⟨true,193⟩,⟨false,146⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩, ⟨⟨true,176⟩,⟨false,160⟩⟩,
        ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,3300016868784⟩,⟨false,3300712790985⟩⟩, [
        ⟨⟨false,3290391444962⟩,⟨false,3291095098250⟩⟩,
        ⟨⟨true,188027166793⟩,⟨true,187769360048⟩⟩,
        ⟨⟨false,19182751817⟩,⟨false,19217072213⟩⟩, ⟨⟨true,1591393491⟩,⟨true,1587030939⟩⟩,
        ⟨⟨false,172261267⟩,⟨false,172806468⟩⟩, ⟨⟨true,15800546⟩,⟨true,15732816⟩⟩,
        ⟨⟨false,1762942⟩,⟨false,1771537⟩⟩, ⟨⟨true,169898⟩,⟨true,168534⟩⟩,
        ⟨⟨false,19133⟩,⟨false,19623⟩⟩, ⟨⟨true,2096⟩,⟨true,1701⟩⟩, ⟨⟨false,70⟩,⟨false,456⟩⟩,
        ⟨⟨true,208⟩,⟨false,178⟩⟩], [
        ⟨⟨false,3300016868784⟩,⟨false,3300712790985⟩⟩,
        ⟨⟨true,188823775360⟩,⟨true,188565911655⟩⟩,
        ⟨⟨false,19269202523⟩,⟨false,19303597838⟩⟩, ⟨⟨true,1599305236⟩,⟨true,1594928250⟩⟩,
        ⟨⟨false,173146203⟩,⟨false,173693603⟩⟩, ⟨⟨true,15885546⟩,⟨true,15817515⟩⟩,
        ⟨⟨false,1772623⟩,⟨false,1781259⟩⟩, ⟨⟨true,170853⟩,⟨true,169489⟩⟩,
        ⟨⟨false,19241⟩,⟨false,19731⟩⟩, ⟨⟨true,2111⟩,⟨true,1712⟩⟩, ⟨⟨false,71⟩,⟨false,459⟩⟩,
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
    ⟨true, ⟨⟨false,3070200386082⟩,⟨false,3071500027165⟩⟩, [
        ⟨⟨false,3052907818075⟩,⟨false,3054214813639⟩⟩,
        ⟨⟨true,323660748186⟩,⟨true,323304036531⟩⟩,
        ⟨⟨false,34446564215⟩,⟨false,34509344363⟩⟩, ⟨⟨true,3701236476⟩,⟨true,3691690068⟩⟩,
        ⟨⟨false,397872059⟩,⟨false,399222359⟩⟩, ⟨⟨true,43293792⟩,⟨true,43110691⟩⟩,
        ⟨⟨false,4694903⟩,⟨false,4719089⟩⟩, ⟨⟨true,516891⟩,⟨true,513726⟩⟩,
        ⟨⟨false,56450⟩,⟨false,56887⟩⟩, ⟨⟨true,6302⟩,⟨true,6214⟩⟩,
        ⟨⟨false,666⟩,⟨false,722⟩⟩, ⟨⟨true,102⟩,⟨true,54⟩⟩], [
        ⟨⟨false,3070200386082⟩,⟨false,3071500027165⟩⟩,
        ⟨⟨true,325514703891⟩,⟨true,325157364382⟩⟩,
        ⟨⟨false,34646312883⟩,⟨false,34709321706⟩⟩, ⟨⟨true,3722923688⟩,⟨true,3713334138⟩⟩,
        ⟨⟨false,400229251⟩,⟨false,401586353⟩⟩, ⟨⟨true,43552723⟩,⟨true,43368633⟩⟩,
        ⟨⟨false,4723257⟩,⟨false,4747579⟩⟩, ⟨⟨true,520038⟩,⟨true,516856⟩⟩,
        ⟨⟨false,56799⟩,⟨false,57238⟩⟩, ⟨⟨true,6342⟩,⟨true,6253⟩⟩,
        ⟨⟨false,672⟩,⟨false,725⟩⟩, ⟨⟨true,102⟩,⟨true,54⟩⟩, ⟨⟨true,13⟩,⟨false,37⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,4685884005350⟩,⟨false,4687752790756⟩⟩, [
        ⟨⟨false,4663769216445⟩,⟨false,4665649032403⟩⟩,
        ⟨⟨true,447544478429⟩,⟨true,447027740443⟩⟩,
        ⟨⟨false,44061184807⟩,⟨false,44146174441⟩⟩, ⟨⟨true,4459239468⟩,⟨true,4447121055⟩⟩,
        ⟨⟨false,457838035⟩,⟨false,459462880⟩⟩, ⟨⟨true,48126997⟩,⟨true,47915842⟩⟩,
        ⟨⟨false,5083261⟩,⟨false,5110258⟩⟩, ⟨⟨true,548815⟩,⟨true,545344⟩⟩,
        ⟨⟨false,59026⟩,⟨false,59527⟩⟩, ⟨⟨true,6542⟩,⟨true,6404⟩⟩,
        ⟨⟨false,662⟩,⟨false,767⟩⟩, ⟨⟨true,134⟩,⟨true,38⟩⟩], [
        ⟨⟨false,4685884005350⟩,⟨false,4687752790756⟩⟩,
        ⟨⟨true,449777459955⟩,⟨true,449259965018⟩⟩,
        ⟨⟨false,44291011049⟩,⟨false,44376274933⟩⟩, ⟨⟨true,4483343574⟩,⟨true,4471175358⟩⟩,
        ⟨⟨false,460390042⟩,⟨false,462022479⟩⟩, ⟨⟨true,48401881⟩,⟨true,48189655⟩⟩,
        ⟨⟨false,5112914⟩,⟨false,5140061⟩⟩, ⟨⟨true,552071⟩,⟨true,548582⟩⟩,
        ⟨⟨false,59384⟩,⟨false,59886⟩⟩, ⟨⟨true,6582⟩,⟨true,6443⟩⟩,
        ⟨⟨false,668⟩,⟨false,770⟩⟩, ⟨⟨true,134⟩,⟨true,38⟩⟩, ⟨⟨true,29⟩,⟨false,69⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,5508436648283⟩,⟨false,5510537352934⟩⟩, [
        ⟨⟨false,5485365505862⟩,⟨false,5487478544555⟩⟩,
        ⟨⟨true,486589128500⟩,⟨true,486001643209⟩⟩,
        ⟨⟨false,45967997924⟩,⟨false,46059694547⟩⟩, ⟨⟨true,4555592406⟩,⟨true,4542958095⟩⟩,
        ⟨⟨false,462766393⟩,⟨false,464427815⟩⟩, ⟨⟨true,48387845⟩,⟨true,48174172⟩⟩,
        ⟨⟨false,5097006⟩,⟨false,5124202⟩⟩, ⟨⟨true,549591⟩,⟨true,546065⟩⟩,
        ⟨⟨false,59046⟩,⟨false,59595⟩⟩, ⟨⟨true,6574⟩,⟨true,6388⟩⟩,
        ⟨⟨false,646⟩,⟨false,799⟩⟩, ⟨⟨true,166⟩,⟨true,22⟩⟩], [
        ⟨⟨false,5508436648283⟩,⟨false,5510537352934⟩⟩,
        ⟨⟨true,488870203362⟩,⟨true,488281934216⟩⟩,
        ⟨⟨false,46200295987⟩,⟨false,46292273313⟩⟩, ⟨⟨true,4579826710⟩,⟨true,4567141973⟩⟩,
        ⟨⟨false,465325304⟩,⟨false,466994362⟩⟩, ⟨⟨true,48663106⟩,⟨true,48448356⟩⟩,
        ⟨⟨false,5126676⟩,⟨false,5154022⟩⟩, ⟨⟨true,552847⟩,⟨true,549304⟩⟩,
        ⟨⟨false,59404⟩,⟨false,59954⟩⟩, ⟨⟨true,6614⟩,⟨true,6427⟩⟩,
        ⟨⟨false,652⟩,⟨false,802⟩⟩, ⟨⟨true,166⟩,⟨true,22⟩⟩, ⟨⟨true,45⟩,⟨false,101⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,5913561398680⟩,⟨false,5915748141008⟩⟩, [
        ⟨⟨false,5890411140526⟩,⟨false,5892610416496⟩⟩,
        ⟨⟨true,493828594500⟩,⟨true,493209904988⟩⟩,
        ⟨⟨false,46125334513⟩,⟨false,46218373756⟩⟩, ⟨⟨true,4559412662⟩,⟨true,4546728693⟩⟩,
        ⟨⟨false,462861591⟩,⟨false,464524817⟩⟩, ⟨⟨true,48390415⟩,⟨true,48176640⟩⟩,
        ⟨⟨false,5097053⟩,⟨false,5124297⟩⟩, ⟨⟨true,549623⟩,⟨true,546049⟩⟩,
        ⟨⟨false,59030⟩,⟨false,59627⟩⟩, ⟨⟨true,6606⟩,⟨true,6372⟩⟩,
        ⟨⟨false,630⟩,⟨false,831⟩⟩, ⟨⟨true,198⟩,⟨true,6⟩⟩], [
        ⟨⟨false,5913561398680⟩,⟨false,5915748141008⟩⟩,
        ⟨⟨true,496111569858⟩,⟨true,495492091531⟩⟩,
        ⟨⟨false,46357680444⟩,⟨false,46451000770⟩⟩, ⟨⟨true,4583648233⟩,⟨true,4570913821⟩⟩,
        ⟨⟨false,465420537⟩,⟨false,467091398⟩⟩, ⟨⟨true,48665677⟩,⟨true,48450826⟩⟩,
        ⟨⟨false,5126723⟩,⟨false,5154117⟩⟩, ⟨⟨true,552879⟩,⟨true,549288⟩⟩,
        ⟨⟨false,59388⟩,⟨false,59986⟩⟩, ⟨⟨true,6646⟩,⟨true,6411⟩⟩,
        ⟨⟨false,636⟩,⟨false,834⟩⟩, ⟨⟨true,198⟩,⟨true,6⟩⟩, ⟨⟨true,61⟩,⟨false,133⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,6106587111675⟩,⟨false,6108816040248⟩⟩, [
        ⟨⟨false,6083415660359⟩,⟨false,6085657237705⟩⟩,
        ⟨⟨true,491504762484⟩,⟨true,490872092188⟩⟩,
        ⟨⟨false,46167429129⟩,⟨false,46260811612⟩⟩, ⟨⟨true,4558534339⟩,⟨true,4545839719⟩⟩,
        ⟨⟨false,462881372⟩,⟨false,464544973⟩⟩, ⟨⟨true,48389967⟩,⟨true,48176139⟩⟩,
        ⟨⟨false,5097045⟩,⟨false,5124337⟩⟩, ⟨⟨true,549640⟩,⟨true,546018⟩⟩,
        ⟨⟨false,59014⟩,⟨false,59659⟩⟩, ⟨⟨true,6623⟩,⟨true,6341⟩⟩,
        ⟨⟨false,614⟩,⟨false,863⟩⟩, ⟨⟨true,215⟩,⟨false,25⟩⟩], [
        ⟨⟨false,6106587111675⟩,⟨false,6108816040248⟩⟩,
        ⟨⟨true,493787294652⟩,⟨true,493153838165⟩⟩,
        ⟨⟨false,46399785042⟩,⟨false,46493448617⟩⟩, ⟨⟨true,4582769674⟩,⟨true,4570024610⟩⟩,
        ⟨⟨false,465440323⟩,⟨false,467111561⟩⟩, ⟨⟨true,48665229⟩,⟨true,48450325⟩⟩,
        ⟨⟨false,5126715⟩,⟨false,5154157⟩⟩, ⟨⟨true,552896⟩,⟨true,549257⟩⟩,
        ⟨⟨false,59372⟩,⟨false,60018⟩⟩, ⟨⟨true,6663⟩,⟨true,6380⟩⟩,
        ⟨⟨false,620⟩,⟨false,866⟩⟩, ⟨⟨true,215⟩,⟨false,25⟩⟩, ⟨⟨true,77⟩,⟨false,165⟩⟩,
        ⟨⟨true,145⟩,⟨false,95⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,6195555979752⟩,⟨false,6197813572339⟩⟩, [
        ⟨⟨false,6172301736684⟩,⟨false,6174572207492⟩⟩,
        ⟨⟨true,487752269419⟩,⟨true,487113153985⟩⟩,
        ⟨⟨false,46332441224⟩,⟨false,46426328886⟩⟩, ⟨⟨true,4550995146⟩,⟨true,4538268333⟩⟩,
        ⟨⟨false,463237756⟩,⟨false,464903504⟩⟩, ⟨⟨true,48372629⟩,⟨true,48158630⟩⟩,
        ⟨⟨false,5097889⟩,⟨false,5125235⟩⟩, ⟨⟨true,549620⟩,⟨true,545948⟩⟩,
        ⟨⟨false,58998⟩,⟨false,59691⟩⟩, ⟨⟨true,6639⟩,⟨true,6309⟩⟩,
        ⟨⟨false,598⟩,⟨false,895⟩⟩, ⟨⟨true,231⟩,⟨false,57⟩⟩], [
        ⟨⟨false,6195555979752⟩,⟨false,6197813572339⟩⟩,
        ⟨⟨true,490031019322⟩,⟨true,489391122593⟩⟩,
        ⟨⟨false,46564976019⟩,⟨false,46659144681⟩⟩, ⟨⟨true,4575221768⟩,⟨true,4562444502⟩⟩,
        ⟨⟨false,465797142⟩,⟨false,467470530⟩⟩, ⟨⟨true,48647868⟩,⟨true,48432795⟩⟩,
        ⟨⟨false,5127559⟩,⟨false,5155057⟩⟩, ⟨⟨true,552874⟩,⟨true,549187⟩⟩,
        ⟨⟨false,59356⟩,⟨false,60050⟩⟩, ⟨⟨true,6679⟩,⟨true,6348⟩⟩,
        ⟨⟨false,604⟩,⟨false,898⟩⟩, ⟨⟨true,231⟩,⟨false,57⟩⟩, ⟨⟨true,93⟩,⟨false,197⟩⟩,
        ⟨⟨true,161⟩,⟨false,127⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,6235227434225⟩,⟨false,6237501994888⟩⟩, [
        ⟨⟨false,6211866962472⟩,⟨false,6214154562721⟩⟩,
        ⟨⟨true,484877777420⟩,⟨true,484235581489⟩⟩,
        ⟨⟨false,46544227574⟩,⟨false,46638533525⟩⟩, ⟨⟨true,4535169729⟩,⟨true,4522399019⟩⟩,
        ⟨⟨false,464436624⟩,⟨false,466106601⟩⟩, ⟨⟨true,48280632⟩,⟨true,48066186⟩⟩,
        ⟨⟨false,5105019⟩,⟨false,5132446⟩⟩, ⟨⟨true,549081⟩,⟨true,545360⟩⟩,
        ⟨⟨false,59018⟩,⟨false,59759⟩⟩, ⟨⟨true,6655⟩,⟨true,6277⟩⟩,
        ⟨⟨false,582⟩,⟨false,927⟩⟩, ⟨⟨true,247⟩,⟨false,89⟩⟩], [
        ⟨⟨false,6235227434225⟩,⟨false,6237501994888⟩⟩,
        ⟨⟨true,487148589739⟩,⟨true,486505617248⟩⟩,
        ⟨⟨false,46777363698⟩,⟨false,46871950767⟩⟩, ⟨⟨true,4559350192⟩,⟨true,4546528987⟩⟩,
        ⟨⟨false,466999596⟩,⟨false,468677224⟩⟩, ⟨⟨true,48555587⟩,⟨true,48340067⟩⟩,
        ⟨⟨false,5134709⟩,⟨false,5162290⟩⟩, ⟨⟨true,552335⟩,⟨true,548596⟩⟩,
        ⟨⟨false,59376⟩,⟨false,60118⟩⟩, ⟨⟨true,6695⟩,⟨true,6316⟩⟩,
        ⟨⟨false,588⟩,⟨false,930⟩⟩, ⟨⟨true,247⟩,⟨false,89⟩⟩, ⟨⟨true,109⟩,⟨false,229⟩⟩,
        ⟨⟨true,177⟩,⟨false,159⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,6252340792292⟩,⟨false,6254624511340⟩⟩, [
        ⟨⟨false,6228888436160⟩,⟨false,6231185276062⟩⟩,
        ⟨⟨true,483118871886⟩,⟨true,482474989865⟩⟩,
        ⟨⟨false,46727268371⟩,⟨false,46821851949⟩⟩, ⟨⟨true,4515985640⟩,⟨true,4503173771⟩⟩,
        ⟨⟨false,466461659⟩,⟨false,468137168⟩⟩, ⟨⟨true,48065374⟩,⟨true,47850202⟩⟩,
        ⟨⟨false,5128037⟩,⟨false,5155598⟩⟩, ⟨⟨true,546622⟩,⟨true,542842⟩⟩,
        ⟨⟨false,59265⟩,⟨false,60054⟩⟩, ⟨⟨true,6651⟩,⟨true,6225⟩⟩,
        ⟨⟨false,566⟩,⟨false,959⟩⟩, ⟨⟨true,263⟩,⟨false,121⟩⟩], [
        ⟨⟨false,6252340792292⟩,⟨false,6254624511340⟩⟩,
        ⟨⟨true,485380053127⟩,⟨true,484735398032⟩⟩,
        ⟨⟨false,46961421096⟩,⟨false,47056286174⟩⟩, ⟨⟨true,4540058023⟩,⟨true,4527195571⟩⟩,
        ⟨⟨false,469036202⟩,⟨false,470719378⟩⟩, ⟨⟨true,48339082⟩,⟨true,48122832⟩⟩,
        ⟨⟨false,5157863⟩,⟨false,5185577⟩⟩, ⟨⟨true,549862⟩,⟨true,546063⟩⟩,
        ⟨⟨false,59623⟩,⟨false,60414⟩⟩, ⟨⟨true,6691⟩,⟨true,6264⟩⟩,
        ⟨⟨false,572⟩,⟨false,962⟩⟩, ⟨⟨true,263⟩,⟨false,121⟩⟩, ⟨⟨true,125⟩,⟨false,261⟩⟩,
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
        (hz : (⟨⟨true,655478085790⟩,⟨true,644905858600⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 2 bands d0 d1 θ :=
    enclose (p := 2) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,655478085790⟩,⟨true,644905858600⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA112) (ab := accB112)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z21B0
