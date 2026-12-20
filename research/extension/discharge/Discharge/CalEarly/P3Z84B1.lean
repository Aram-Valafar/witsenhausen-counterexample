import Discharge.CalEarly.P3Z84D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z84B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z84D

set_option maxHeartbeats 4000000
set_option maxRecDepth 12000
set_option Elab.async false

private def grid : List SN := [
    ⟨true,1099511627776⟩, ⟨true,1090921693184⟩, ⟨true,1082331758592⟩, ⟨true,1073741824000⟩,
    ⟨true,1065151889408⟩, ⟨true,1056561954816⟩, ⟨true,1047972020224⟩, ⟨true,1039382085632⟩,
    ⟨true,1030792151040⟩, ⟨true,1022202216448⟩, ⟨true,1013612281856⟩, ⟨true,1005022347264⟩,
    ⟨true,996432412672⟩, ⟨true,987842478080⟩, ⟨true,979252543488⟩, ⟨true,970662608896⟩,
    ⟨true,962072674304⟩, ⟨true,953482739712⟩, ⟨true,944892805120⟩, ⟨true,936302870528⟩,
    ⟨true,927712935936⟩, ⟨true,919123001344⟩, ⟨true,910533066752⟩, ⟨true,901943132160⟩,
    ⟨true,893353197568⟩, ⟨true,884763262976⟩, ⟨true,876173328384⟩, ⟨true,867583393792⟩,
    ⟨true,858993459200⟩, ⟨true,850403524608⟩, ⟨true,841813590016⟩, ⟨true,833223655424⟩,
    ⟨true,824633720832⟩, ⟨true,816043786240⟩, ⟨true,807453851648⟩, ⟨true,798863917056⟩,
    ⟨true,790273982464⟩, ⟨true,781684047872⟩, ⟨true,773094113280⟩, ⟨true,764504178688⟩,
    ⟨true,755914244096⟩, ⟨true,747324309504⟩, ⟨true,738734374912⟩, ⟨true,730144440320⟩,
    ⟨true,721554505728⟩, ⟨true,712964571136⟩, ⟨true,704374636544⟩, ⟨true,695784701952⟩,
    ⟨true,687194767360⟩, ⟨true,678604832768⟩, ⟨true,670014898176⟩, ⟨true,661424963584⟩,
    ⟨true,652835028992⟩, ⟨true,644245094400⟩, ⟨true,635655159808⟩, ⟨true,627065225216⟩,
    ⟨true,618475290624⟩, ⟨true,609885356032⟩, ⟨true,601295421440⟩, ⟨true,592705486848⟩,
    ⟨true,584115552256⟩, ⟨true,575525617664⟩, ⟨true,566935683072⟩, ⟨true,558345748480⟩,
    ⟨true,549755813888⟩, ⟨true,541165879296⟩, ⟨true,532575944704⟩, ⟨true,523986010112⟩,
    ⟨true,515396075520⟩, ⟨true,506806140928⟩, ⟨true,498216206336⟩, ⟨true,489626271744⟩,
    ⟨true,481036337152⟩, ⟨true,472446402560⟩, ⟨true,463856467968⟩, ⟨true,455266533376⟩,
    ⟨true,446676598784⟩, ⟨true,438086664192⟩, ⟨true,429496729600⟩, ⟨true,420906795008⟩,
    ⟨true,412316860416⟩, ⟨true,403726925824⟩, ⟨true,395136991232⟩, ⟨true,386547056640⟩,
    ⟨true,377957122048⟩, ⟨true,369367187456⟩, ⟨true,360777252864⟩, ⟨true,352187318272⟩,
    ⟨true,343597383680⟩, ⟨true,335007449088⟩, ⟨true,326417514496⟩, ⟨true,317827579904⟩,
    ⟨true,309237645312⟩, ⟨true,300647710720⟩, ⟨true,292057776128⟩, ⟨true,283467841536⟩,
    ⟨true,274877906944⟩, ⟨true,266287972352⟩, ⟨true,257698037760⟩, ⟨true,249108103168⟩,
    ⟨true,240518168576⟩, ⟨true,231928233984⟩, ⟨true,223338299392⟩, ⟨true,214748364800⟩,
    ⟨true,206158430208⟩, ⟨true,197568495616⟩, ⟨true,188978561024⟩, ⟨true,180388626432⟩,
    ⟨true,171798691840⟩, ⟨true,163208757248⟩, ⟨true,154618822656⟩, ⟨true,146028888064⟩,
    ⟨true,137438953472⟩, ⟨true,128849018880⟩, ⟨true,120259084288⟩, ⟨true,111669149696⟩,
    ⟨true,103079215104⟩, ⟨true,94489280512⟩, ⟨true,85899345920⟩, ⟨true,77309411328⟩,
    ⟨true,68719476736⟩, ⟨true,60129542144⟩, ⟨true,51539607552⟩, ⟨true,42949672960⟩,
    ⟨true,34359738368⟩, ⟨true,25769803776⟩, ⟨true,17179869184⟩, ⟨true,8589934592⟩,
    ⟨false,0⟩, ⟨false,8589934592⟩, ⟨false,17179869184⟩, ⟨false,25769803776⟩,
    ⟨false,34359738368⟩, ⟨false,42949672960⟩, ⟨false,51539607552⟩, ⟨false,60129542144⟩,
    ⟨false,68719476736⟩, ⟨false,77309411328⟩, ⟨false,85899345920⟩, ⟨false,94489280512⟩,
    ⟨false,103079215104⟩, ⟨false,111669149696⟩, ⟨false,120259084288⟩, ⟨false,128849018880⟩,
    ⟨false,137438953472⟩, ⟨false,146028888064⟩, ⟨false,154618822656⟩, ⟨false,163208757248⟩,
    ⟨false,171798691840⟩, ⟨false,180388626432⟩, ⟨false,188978561024⟩, ⟨false,197568495616⟩,
    ⟨false,206158430208⟩, ⟨false,214748364800⟩, ⟨false,223338299392⟩, ⟨false,231928233984⟩,
    ⟨false,240518168576⟩, ⟨false,249108103168⟩, ⟨false,257698037760⟩, ⟨false,266287972352⟩,
    ⟨false,274877906944⟩, ⟨false,283467841536⟩, ⟨false,292057776128⟩, ⟨false,300647710720⟩,
    ⟨false,309237645312⟩, ⟨false,317827579904⟩, ⟨false,326417514496⟩, ⟨false,335007449088⟩,
    ⟨false,343597383680⟩, ⟨false,352187318272⟩, ⟨false,360777252864⟩, ⟨false,369367187456⟩,
    ⟨false,377957122048⟩, ⟨false,386547056640⟩, ⟨false,395136991232⟩, ⟨false,403726925824⟩,
    ⟨false,412316860416⟩, ⟨false,420906795008⟩, ⟨false,429496729600⟩, ⟨false,438086664192⟩,
    ⟨false,446676598784⟩, ⟨false,455266533376⟩, ⟨false,463856467968⟩, ⟨false,472446402560⟩,
    ⟨false,481036337152⟩, ⟨false,489626271744⟩, ⟨false,498216206336⟩, ⟨false,506806140928⟩,
    ⟨false,515396075520⟩, ⟨false,523986010112⟩, ⟨false,532575944704⟩, ⟨false,541165879296⟩,
    ⟨false,549755813888⟩, ⟨false,558345748480⟩, ⟨false,566935683072⟩, ⟨false,575525617664⟩,
    ⟨false,584115552256⟩, ⟨false,592705486848⟩, ⟨false,601295421440⟩, ⟨false,609885356032⟩,
    ⟨false,618475290624⟩, ⟨false,627065225216⟩, ⟨false,635655159808⟩, ⟨false,644245094400⟩,
    ⟨false,652835028992⟩, ⟨false,661424963584⟩, ⟨false,670014898176⟩, ⟨false,678604832768⟩,
    ⟨false,687194767360⟩, ⟨false,695784701952⟩, ⟨false,704374636544⟩, ⟨false,712964571136⟩,
    ⟨false,721554505728⟩, ⟨false,730144440320⟩, ⟨false,738734374912⟩, ⟨false,747324309504⟩,
    ⟨false,755914244096⟩, ⟨false,764504178688⟩, ⟨false,773094113280⟩, ⟨false,781684047872⟩,
    ⟨false,790273982464⟩, ⟨false,798863917056⟩, ⟨false,807453851648⟩, ⟨false,816043786240⟩,
    ⟨false,824633720832⟩, ⟨false,833223655424⟩, ⟨false,841813590016⟩, ⟨false,850403524608⟩,
    ⟨false,858993459200⟩, ⟨false,867583393792⟩, ⟨false,876173328384⟩, ⟨false,884763262976⟩,
    ⟨false,893353197568⟩, ⟨false,901943132160⟩, ⟨false,910533066752⟩, ⟨false,919123001344⟩,
    ⟨false,927712935936⟩, ⟨false,936302870528⟩, ⟨false,944892805120⟩, ⟨false,953482739712⟩,
    ⟨false,962072674304⟩, ⟨false,970662608896⟩, ⟨false,979252543488⟩, ⟨false,987842478080⟩,
    ⟨false,996432412672⟩, ⟨false,1005022347264⟩, ⟨false,1013612281856⟩,
    ⟨false,1022202216448⟩, ⟨false,1030792151040⟩, ⟨false,1039382085632⟩,
    ⟨false,1047972020224⟩, ⟨false,1056561954816⟩, ⟨false,1065151889408⟩,
    ⟨false,1073741824000⟩, ⟨false,1082331758592⟩, ⟨false,1090921693184⟩,
    ⟨false,1099511627776⟩]

private def midA : Iv := ⟨⟨false,22678765853011⟩,⟨false,22680804568436⟩⟩
private def halfA : Iv := ⟨⟨false,4014903590904⟩,⟨false,4014966884270⟩⟩
private def midB : Iv := ⟨⟨false,30732862336165⟩,⟨false,30733913340561⟩⟩
private def halfB : Iv := ⟨⟨false,4038141887855⟩,⟨false,4039192892251⟩⟩
private def midDiff : Iv := ⟨⟨true,8054096483158⟩,⟨true,8053108772123⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4140546177435⟩,⟨true,4140489752376⟩⟩,
    ⟨⟨false,132045189917⟩,⟨false,132046116011⟩⟩, ⟨⟨false,1179474388⟩,⟨false,1179565265⟩⟩,
    ⟨⟨true,13613813⟩,⟨true,13613682⟩⟩, ⟨⟨true,1047563⟩,⟨true,1047470⟩⟩,
    ⟨⟨false,10896⟩,⟨false,10900⟩⟩, ⟨⟨false,1362⟩,⟨false,1365⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4140491616292⟩,⟨false,4140544349374⟩⟩,
    ⟨⟨false,128184792727⟩,⟨false,128220807861⟩⟩, ⟨⟨false,1388701460⟩,⟨false,1389372447⟩⟩,
    ⟨⟨true,11204628⟩,⟨true,11191932⟩⟩, ⟨⟨true,1184365⟩,⟨true,1183089⟩⟩,
    ⟨⟨false,4112⟩,⟨false,4136⟩⟩, ⟨⟨false,1720⟩,⟨false,1728⟩⟩, ⟨⟨false,17⟩,⟨false,22⟩⟩,
    ⟨⟨true,4⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1838901243441⟩,⟨false,1839506779305⟩⟩, [
        ⟨⟨false,1827348602988⟩,⟨false,1827960314359⟩⟩,
        ⟨⟨true,205086329564⟩,⟨true,204916829890⟩⟩,
        ⟨⟨false,23010732882⟩,⟨false,23041330502⟩⟩, ⟨⟨true,2592235087⟩,⟨true,2587467666⟩⟩,
        ⟨⟨false,291343412⟩,⟨false,292032646⟩⟩, ⟨⟨true,32943679⟩,⟨true,32848412⟩⟩,
        ⟨⟨false,3708458⟩,⟨false,3721264⟩⟩, ⟨⟨true,420911⟩,⟨true,419200⟩⟩,
        ⟨⟨false,47432⟩,⟨false,47683⟩⟩, ⟨⟨true,5429⟩,⟨true,5355⟩⟩,
        ⟨⟨false,584⟩,⟨false,638⟩⟩, ⟨⟨true,95⟩,⟨true,44⟩⟩], [
        ⟨⟨false,1838901243441⟩,⟨false,1839506779305⟩⟩,
        ⟨⟨true,206385361659⟩,⟨true,206215889776⟩⟩,
        ⟨⟨false,23157005460⟩,⟨false,23187676485⟩⟩, ⟨⟨true,2608744254⟩,⟨true,2603959760⟩⟩,
        ⟨⟨false,293205326⟩,⟨false,293897506⟩⟩, ⟨⟨true,33154604⟩,⟨true,33058891⟩⟩,
        ⟨⟨false,3732282⟩,⟨false,3745150⟩⟩, ⟨⟨true,423621⟩,⟨true,421900⟩⟩,
        ⟨⟨false,47741⟩,⟨false,47989⟩⟩, ⟨⟨true,5464⟩,⟨true,5389⟩⟩,
        ⟨⟨false,587⟩,⟨false,643⟩⟩, ⟨⟨true,95⟩,⟨true,45⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3176848194849⟩,⟨false,3177843425255⟩⟩, [
        ⟨⟨false,3158917487175⟩,⟨false,3159923323370⟩⟩,
        ⟨⟨true,335182268094⟩,⟨true,334900829821⟩⟩,
        ⟨⟨false,35722639891⟩,⟨false,35771537535⟩⟩, ⟨⟨true,3840190693⟩,⟨true,3832893298⟩⟩,
        ⟨⟨false,413580017⟩,⟨false,414591580⟩⟩, ⟨⟨true,45001314⟩,⟨true,44866887⟩⟩,
        ⟨⟨false,4892167⟩,⟨false,4909610⟩⟩, ⟨⟨true,538244⟩,⟨true,535966⟩⟩,
        ⟨⟨false,58953⟩,⟨false,59305⟩⟩, ⟨⟨true,6602⟩,⟨true,6473⟩⟩,
        ⟨⟨false,673⟩,⟨false,775⟩⟩, ⟨⟨true,131⟩,⟨true,31⟩⟩], [
        ⟨⟨false,3176848194849⟩,⟨false,3177843425255⟩⟩,
        ⟨⟨true,337106120597⟩,⟨true,336824773788⟩⟩,
        ⟨⟨false,35930244352⟩,⟨false,35979246309⟩⟩, ⟨⟨true,3862736921⟩,⟨true,3855415685⟩⟩,
        ⟨⟨false,416035869⟩,⟨false,417051427⟩⟩, ⟨⟨true,45270979⟩,⟨true,45135966⟩⟩,
        ⟨⟨false,4921783⟩,⟨false,4939300⟩⟩, ⟨⟨true,541530⟩,⟨true,539243⟩⟩,
        ⟨⟨false,59317⟩,⟨false,59669⟩⟩, ⟨⟨true,6645⟩,⟨true,6513⟩⟩,
        ⟨⟨false,676⟩,⟨false,782⟩⟩, ⟨⟨true,131⟩,⟨true,32⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,4142237727808⟩,⟨false,4143477473170⟩⟩, [
        ⟨⟨false,4120972737142⟩,⟨false,4122226080220⟩⟩,
        ⟨⟨true,415130950037⟩,⟨true,414775912138⟩⟩,
        ⟨⟨false,42371249974⟩,⟨false,42430808981⟩⟩, ⟨⟨true,4396277997⟩,⟨true,4387702412⟩⟩,
        ⟨⟨false,459992126⟩,⟨false,461143995⟩⟩, ⟨⟨true,48907970⟩,⟨true,48758880⟩⟩,
        ⟨⟨false,5219298⟩,⟨false,5238255⟩⟩, ⟨⟨true,565969⟩,⟨true,563514⟩⟩,
        ⟨⟨false,61259⟩,⟨false,61668⟩⟩, ⟨⟨true,6826⟩,⟨true,6645⟩⟩,
        ⟨⟨false,665⟩,⟨false,816⟩⟩, ⟨⟨true,163⟩,⟨true,15⟩⟩], [
        ⟨⟨false,4142237727808⟩,⟨false,4143477473170⟩⟩,
        ⟨⟨true,417332987368⟩,⟨true,416978095174⟩⟩,
        ⟨⟨false,42602130467⟩,⟨false,42661806011⟩⟩, ⟨⟨true,4420778574⟩,⟨true,4412176683⟩⟩,
        ⟨⟨false,462612049⟩,⟨false,463768244⟩⟩, ⟨⟨true,49191497⟩,⟨true,49041783⟩⟩,
        ⟨⟨false,5250083⟩,⟨false,5269115⟩⟩, ⟨⟨true,569354⟩,⟨true,566890⟩⟩,
        ⟨⟨false,61630⟩,⟨false,62043⟩⟩, ⟨⟨true,6870⟩,⟨true,6686⟩⟩,
        ⟨⟨false,668⟩,⟨false,823⟩⟩, ⟨⟨true,163⟩,⟨true,16⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4833033196483⟩,⟨false,4834421701955⟩⟩, [
        ⟨⟨false,4810147224580⟩,⟨false,4811551224924⟩⟩,
        ⟨⟨true,462294000726⟩,⟨true,461890651072⟩⟩,
        ⟨⟨false,45604453393⟩,⟨false,45670019117⟩⟩, ⟨⟨true,4619586377⟩,⟨true,4610405881⟩⟩,
        ⟨⟨false,475387882⟩,⟨false,476595215⟩⟩, ⟨⟨true,49980909⟩,⟨true,49826965⟩⟩,
        ⟨⟨false,5293637⟩,⟨false,5313031⟩⟩, ⟨⟨true,571218⟩,⟨true,568686⟩⟩,
        ⟨⟨false,61600⟩,⟨false,62060⟩⟩, ⟨⟨true,6875⟩,⟨true,6646⟩⟩,
        ⟨⟨false,649⟩,⟨false,848⟩⟩, ⟨⟨true,195⟩,⟨false,1⟩⟩], [
        ⟨⟨false,4833033196483⟩,⟨false,4834421701955⟩⟩,
        ⟨⟨true,464607657712⟩,⟨true,464204488066⟩⟩,
        ⟨⟨false,45843052702⟩,⟨false,45908739453⟩⟩, ⟨⟨true,4644623261⟩,⟨true,4635415659⟩⟩,
        ⟨⟨false,478045088⟩,⟨false,479256831⟩⟩, ⟨⟨true,50267048⟩,⟨true,50112477⟩⟩,
        ⟨⟨false,5324604⟩,⟨false,5344075⟩⟩, ⟨⟨true,574613⟩,⟨true,572074⟩⟩,
        ⟨⟨false,61971⟩,⟨false,62436⟩⟩, ⟨⟨true,6919⟩,⟨true,6687⟩⟩,
        ⟨⟨false,652⟩,⟨false,855⟩⟩, ⟨⟨true,195⟩,⟨true,0⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5323240273399⟩,⟨false,5324715770168⟩⟩, [
        ⟨⟨false,5299643997203⟩,⟨false,5301136102486⟩⟩,
        ⟨⟨true,488579022503⟩,⟨true,488143942356⟩⟩,
        ⟨⟨false,47021282673⟩,⟨false,47090073743⟩⟩, ⟨⟨true,4696773042⟩,⟨true,4687332222⟩⟩,
        ⟨⟨false,479588987⟩,⟨false,480815386⟩⟩, ⟨⟨true,50212964⟩,⟨true,50057665⟩⟩,
        ⟨⟨false,5306359⟩,⟨false,5325875⟩⟩, ⟨⟨true,571953⟩,⟨true,569368⟩⟩,
        ⟨⟨false,61615⟩,⟨false,62123⟩⟩, ⟨⟨true,6907⟩,⟨true,6630⟩⟩,
        ⟨⟨false,633⟩,⟨false,880⟩⟩, ⟨⟨true,227⟩,⟨false,17⟩⟩], [
        ⟨⟨false,5323240273399⟩,⟨false,5324715770168⟩⟩,
        ⟨⟨true,490931227997⟩,⟨true,490496345137⟩⟩,
        ⟨⟨false,47261988149⟩,⟨false,47330901736⟩⟩, ⟨⟨true,4721925819⟩,⟨true,4712457666⟩⟩,
        ⟨⟨false,482252576⟩,⟨false,483483409⟩⟩, ⟨⟨true,50499460⟩,⟨true,50343531⟩⟩,
        ⟨⟨false,5337348⟩,⟨false,5356937⟩⟩, ⟨⟨true,575350⟩,⟨true,572758⟩⟩,
        ⟨⟨false,61986⟩,⟨false,62499⟩⟩, ⟨⟨true,6951⟩,⟨true,6671⟩⟩,
        ⟨⟨false,636⟩,⟨false,887⟩⟩, ⟨⟨true,227⟩,⟨false,16⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5668219444832⟩,⟨false,5669743106708⟩⟩, [
        ⟨⟨false,5644359327414⟩,⟨false,5645900184103⟩⟩,
        ⟨⟨true,501986431887⟩,⟨true,501530437902⟩⟩,
        ⟨⟨false,47547366174⟩,⟨false,47617761248⟩⟩, ⟨⟨true,4717780129⟩,⟨true,4708243065⟩⟩,
        ⟨⟨false,480429051⟩,⟨false,481660704⟩⟩, ⟨⟨true,50247336⟩,⟨true,50091734⟩⟩,
        ⟨⟨false,5307733⟩,⟨false,5327307⟩⟩, ⟨⟨true,572036⟩,⟨true,569401⟩⟩,
        ⟨⟨false,61599⟩,⟨false,62155⟩⟩, ⟨⟨true,6939⟩,⟨true,6614⟩⟩,
        ⟨⟨false,617⟩,⟨false,912⟩⟩, ⟨⟨true,259⟩,⟨false,33⟩⟩], [
        ⟨⟨false,5668219444832⟩,⟨false,5669743106708⟩⟩,
        ⟨⟨true,504349117805⟩,⟨true,503893327742⟩⟩,
        ⟨⟨false,47788492955⟩,⟨false,47859010974⟩⟩, ⟨⟨true,4742950049⟩,⟨true,4733385603⟩⟩,
        ⟨⟨false,483093339⟩,⟨false,484329432⟩⟩, ⟨⟨true,50533861⟩,⟨true,50377630⟩⟩,
        ⟨⟨false,5338723⟩,⟨false,5358369⟩⟩, ⟨⟨true,575434⟩,⟨true,572791⟩⟩,
        ⟨⟨false,61970⟩,⟨false,62531⟩⟩, ⟨⟨true,6983⟩,⟨true,6655⟩⟩,
        ⟨⟨false,620⟩,⟨false,919⟩⟩, ⟨⟨true,259⟩,⟨false,32⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5908982238309⟩,⟨false,5910530415548⟩⟩, [
        ⟨⟨false,5885050494120⟩,⟨false,5886616119991⟩⟩,
        ⟨⟨true,507768524430⟩,⟨true,507298655013⟩⟩,
        ⟨⟨false,47689998088⟩,⟨false,47761081338⟩⟩, ⟨⟨true,4721433266⟩,⟨true,4711869475⟩⟩,
        ⟨⟨false,480523484⟩,⟨false,481756119⟩⟩, ⟨⟨true,50249899⟩,⟨true,50094224⟩⟩,
        ⟨⟨false,5307776⟩,⟨false,5327399⟩⟩, ⟨⟨true,572068⟩,⟨true,569385⟩⟩,
        ⟨⟨false,61583⟩,⟨false,62187⟩⟩, ⟨⟨true,6971⟩,⟨true,6598⟩⟩,
        ⟨⟨false,601⟩,⟨false,944⟩⟩, ⟨⟨true,291⟩,⟨false,49⟩⟩], [
        ⟨⟨false,5908982238309⟩,⟨false,5910530415548⟩⟩,
        ⟨⟨true,510133029779⟩,⟨true,509663365811⟩⟩,
        ⟨⟨false,47931172294⟩,⟨false,48002378580⟩⟩, ⟨⟨true,4746604452⟩,⟨true,4737013274⟩⟩,
        ⟨⟨false,483187806⟩,⟨false,484424880⟩⟩, ⟨⟨true,50536424⟩,⟨true,50380120⟩⟩,
        ⟨⟨false,5338766⟩,⟨false,5358461⟩⟩, ⟨⟨true,575466⟩,⟨true,572775⟩⟩,
        ⟨⟨false,61954⟩,⟨false,62563⟩⟩, ⟨⟨true,7015⟩,⟨true,6639⟩⟩,
        ⟨⟨false,604⟩,⟨false,951⟩⟩, ⟨⟨true,291⟩,⟨false,48⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,6075618330556⟩,⟨false,6077177185338⟩⟩, [
        ⟨⟨false,6051678181038⟩,⟨false,6053254544637⟩⟩,
        ⟨⟨true,509282288072⟩,⟨true,508803126882⟩⟩,
        ⟨⟨false,47706651463⟩,⟨false,47777927617⟩⟩, ⟨⟨true,4721640828⟩,⟨true,4712073494⟩⟩,
        ⟨⟨false,480526115⟩,⟨false,481758849⟩⟩, ⟨⟨true,50249963⟩,⟨true,50094239⟩⟩,
        ⟨⟨false,5307760⟩,⟨false,5327431⟩⟩, ⟨⟨true,572100⟩,⟨true,569369⟩⟩,
        ⟨⟨false,61567⟩,⟨false,62219⟩⟩, ⟨⟨true,7003⟩,⟨true,6582⟩⟩,
        ⟨⟨false,585⟩,⟨false,976⟩⟩, ⟨⟨true,323⟩,⟨false,65⟩⟩], [
        ⟨⟨false,6075618330556⟩,⟨false,6077177185338⟩⟩,
        ⟨⟨true,511646896308⟩,⟨true,511167940590⟩⟩,
        ⟨⟨false,47947827004⟩,⟨false,48019226201⟩⟩, ⟨⟨true,4746812032⟩,⟨true,4737217311⟩⟩,
        ⟨⟨false,483190437⟩,⟨false,484427611⟩⟩, ⟨⟨true,50536488⟩,⟨true,50380135⟩⟩,
        ⟨⟨false,5338750⟩,⟨false,5358493⟩⟩, ⟨⟨true,575498⟩,⟨true,572759⟩⟩,
        ⟨⟨false,61938⟩,⟨false,62595⟩⟩, ⟨⟨true,7047⟩,⟨true,6623⟩⟩,
        ⟨⟨false,588⟩,⟨false,983⟩⟩, ⟨⟨true,323⟩,⟨false,64⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,6189991423275⟩,⟨false,6191557564393⟩⟩, [
        ⟨⟨false,6166048169003⟩,⟨false,6167631848854⟩⟩,
        ⟨⟨true,508605233839⟩,⟨true,508119767519⟩⟩,
        ⟨⟨false,47712788833⟩,⟨false,47784149125⟩⟩, ⟨⟨true,4721578090⟩,⟨true,4712009490⟩⟩,
        ⟨⟨false,480526784⟩,⟨false,481759580⟩⟩, ⟨⟨true,50249976⟩,⟨true,50094204⟩⟩,
        ⟨⟨false,5307744⟩,⟨false,5327463⟩⟩, ⟨⟨true,572117⟩,⟨true,569338⟩⟩,
        ⟨⟨false,61551⟩,⟨false,62251⟩⟩, ⟨⟨true,7020⟩,⟨true,6551⟩⟩,
        ⟨⟨false,569⟩,⟨false,1008⟩⟩, ⟨⟨true,340⟩,⟨false,96⟩⟩], [
        ⟨⟨false,6189991423275⟩,⟨false,6191557564393⟩⟩,
        ⟨⟨true,510969810248⟩,⟨true,510484549683⟩⟩,
        ⟨⟨false,47953964718⟩,⟨false,48025448060⟩⟩, ⟨⟨true,4746749291⟩,⟨true,4737153303⟩⟩,
        ⟨⟨false,483191106⟩,⟨false,484428342⟩⟩, ⟨⟨true,50536501⟩,⟨true,50380100⟩⟩,
        ⟨⟨false,5338734⟩,⟨false,5358525⟩⟩, ⟨⟨true,575515⟩,⟨true,572728⟩⟩,
        ⟨⟨false,61922⟩,⟨false,62627⟩⟩, ⟨⟨true,7064⟩,⟨true,6592⟩⟩,
        ⟨⟨false,572⟩,⟨false,1015⟩⟩, ⟨⟨true,340⟩,⟨false,95⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6267840350759⟩,⟨false,6269414732449⟩⟩, [
        ⟨⟨false,6243879128177⟩,⟨false,6245471131832⟩⟩,
        ⟨⟨true,506971472882⟩,⟨true,506481665519⟩⟩,
        ⟨⟨false,47748550665⟩,⟨false,47820084476⟩⟩, ⟨⟨true,4720765205⟩,⟨true,4711190566⟩⟩,
        ⟨⟨false,480545871⟩,⟨false,481778883⟩⟩, ⟨⟨true,50249536⟩,⟨true,50093714⟩⟩,
        ⟨⟨false,5307734⟩,⟨false,5327501⟩⟩, ⟨⟨true,572133⟩,⟨true,569306⟩⟩,
        ⟨⟨false,61535⟩,⟨false,62283⟩⟩, ⟨⟨true,7036⟩,⟨true,6519⟩⟩,
        ⟨⟨false,553⟩,⟨false,1040⟩⟩, ⟨⟨true,356⟩,⟨false,128⟩⟩], [
        ⟨⟨false,6267840350759⟩,⟨false,6269414732449⟩⟩,
        ⟨⟨true,509335640731⟩,⟨true,508846040225⟩⟩,
        ⟨⟨false,47989736149⟩,⟨false,48061393011⟩⟩, ⟨⟨true,4745936173⟩,⟨true,4736334144⟩⟩,
        ⟨⟨false,483210197⟩,⟨false,484447649⟩⟩, ⟨⟨true,50536061⟩,⟨true,50379609⟩⟩,
        ⟨⟨false,5338724⟩,⟨false,5358563⟩⟩, ⟨⟨true,575531⟩,⟨true,572696⟩⟩,
        ⟨⟨false,61906⟩,⟨false,62659⟩⟩, ⟨⟨true,7080⟩,⟨true,6560⟩⟩,
        ⟨⟨false,556⟩,⟨false,1047⟩⟩, ⟨⟨true,356⟩,⟨false,127⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6320389361294⟩,⟨false,6321971536596⟩⟩, [
        ⟨⟨false,6296393254728⟩,⟨false,6297993148641⟩⟩,
        ⟨⟨true,505074201198⟩,⟨true,504581369290⟩⟩,
        ⟨⟨false,47818093761⟩,⟨false,47889835190⟩⟩, ⟨⟨true,4718180119⟩,⟨true,4708594155⟩⟩,
        ⟨⟨false,480643241⟩,⟨false,481876865⟩⟩, ⟨⟨true,50245844⟩,⟨true,50089947⟩⟩,
        ⟨⟨false,5307854⟩,⟨false,5327670⟩⟩, ⟨⟨true,572149⟩,⟨true,569274⟩⟩,
        ⟨⟨false,61519⟩,⟨false,62315⟩⟩, ⟨⟨true,7052⟩,⟨true,6487⟩⟩,
        ⟨⟨false,537⟩,⟨false,1072⟩⟩, ⟨⟨true,372⟩,⟨false,160⟩⟩], [
        ⟨⟨false,6320389361294⟩,⟨false,6321971536596⟩⟩,
        ⟨⟨true,507437072325⟩,⟨true,506944449043⟩⟩,
        ⟨⟨false,48059328105⟩,⟨false,48131192575⟩⟩, ⟨⟨true,4743349223⟩,⟨true,4733735870⟩⟩,
        ⟨⟨false,483307640⟩,⟨false,484545706⟩⟩, ⟨⟨true,50532366⟩,⟨true,50375838⟩⟩,
        ⟨⟨false,5338844⟩,⟨false,5358732⟩⟩, ⟨⟨true,575547⟩,⟨true,572664⟩⟩,
        ⟨⟨false,61890⟩,⟨false,62691⟩⟩, ⟨⟨true,7096⟩,⟨true,6528⟩⟩,
        ⟨⟨false,540⟩,⟨false,1079⟩⟩, ⟨⟨true,372⟩,⟨false,159⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6355566425525⟩,⟨false,6357155322475⟩⟩, [
        ⟨⟨false,6331523572210⟩,⟨false,6333130276971⟩⟩,
        ⟨⟨true,503270887569⟩,⟨true,502775926561⟩⟩,
        ⟨⟨false,47911331664⟩,⟨false,47983278271⟩⟩, ⟨⟨true,4713324600⟩,⟨true,4703723276⟩⟩,
        ⟨⟨false,480897863⟩,⟨false,482132580⟩⟩, ⟨⟨true,50232423⟩,⟨true,50076409⟩⟩,
        ⟨⟨false,5308546⟩,⟨false,5328414⟩⟩, ⟨⟨true,572134⟩,⟨true,569211⟩⟩,
        ⟨⟨false,61503⟩,⟨false,62347⟩⟩, ⟨⟨true,7068⟩,⟨true,6455⟩⟩,
        ⟨⟨false,521⟩,⟨false,1104⟩⟩, ⟨⟨true,388⟩,⟨false,192⟩⟩], [
        ⟨⟨false,6355566425525⟩,⟨false,6357155322475⟩⟩,
        ⟨⟨true,505631324383⟩,⟨true,505136574060⟩⟩,
        ⟨⟨false,48152693681⟩,⟨false,48224763332⟩⟩, ⟨⟨true,4738486961⟩,⟨true,4728858244⟩⟩,
        ⟨⟨false,483562621⟩,⟨false,484801780⟩⟩, ⟨⟨true,50518923⟩,⟨true,50362281⟩⟩,
        ⟨⟨false,5339538⟩,⟨false,5359477⟩⟩, ⟨⟨true,575532⟩,⟨true,572601⟩⟩,
        ⟨⟨false,61874⟩,⟨false,62723⟩⟩, ⟨⟨true,7112⟩,⟨true,6496⟩⟩,
        ⟨⟨false,524⟩,⟨false,1111⟩⟩, ⟨⟨true,388⟩,⟨false,191⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6378919162040⟩,⟨false,6380513527289⟩⟩, [
        ⟨⟨false,6354824267860⟩,⟨false,6356436513955⟩⟩,
        ⟨⟨true,501719051172⟩,⟨true,501222579672⟩⟩,
        ⟨⟨false,48015130284⟩,⟨false,48087261270⟩⟩, ⟨⟨true,4706351572⟩,⟨true,4696732497⟩⟩,
        ⟨⟨false,481368299⟩,⟨false,482604598⟩⟩, ⟨⟨true,50200573⟩,⟨true,50044382⟩⟩,
        ⟨⟨false,5310690⟩,⟨false,5330618⟩⟩, ⟨⟨true,572011⟩,⟨true,569039⟩⟩,
        ⟨⟨false,61489⟩,⟨false,62381⟩⟩, ⟨⟨true,7084⟩,⟨true,6423⟩⟩,
        ⟨⟨false,505⟩,⟨false,1136⟩⟩, ⟨⟨true,404⟩,⟨false,224⟩⟩], [
        ⟨⟨false,6378919162040⟩,⟨false,6380513527289⟩⟩,
        ⟨⟨true,504075992058⟩,⟨true,503579733211⟩⟩,
        ⟨⟨false,48256728166⟩,⟨false,48328982237⟩⟩, ⟨⟨true,4731497954⟩,⟨true,4721851472⟩⟩,
        ⟨⟨false,484034144⟩,⟨false,485274889⟩⟩, ⟨⟨true,50486997⟩,⟨true,50330178⟩⟩,
        ⟨⟨false,5341687⟩,⟨false,5361686⟩⟩, ⟨⟨true,575409⟩,⟨true,572429⟩⟩,
        ⟨⟨false,61860⟩,⟨false,62757⟩⟩, ⟨⟨true,7128⟩,⟨true,6464⟩⟩,
        ⟨⟨false,508⟩,⟨false,1143⟩⟩, ⟨⟨true,404⟩,⟨false,223⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6394293594909⟩,⟨false,6395892227384⟩⟩, [
        ⟨⟨false,6370146968582⟩,⟨false,6371763536961⟩⟩,
        ⟨⟨true,500463622031⟩,⟨true,499966063109⟩⟩,
        ⟨⟨false,48118285090⟩,⟨false,48190572817⟩⟩, ⟨⟨true,4697851076⟩,⟨true,4688213652⟩⟩,
        ⟨⟨false,482070800⟩,⟨false,483309072⟩⟩, ⟨⟨true,50142372⟩,⟨true,49985937⟩⟩,
        ⟨⟨false,5315504⟩,⟨false,5335499⟩⟩, ⟨⟨true,571633⟩,⟨true,568610⟩⟩,
        ⟨⟨false,61499⟩,⟨false,62439⟩⟩, ⟨⟨true,7100⟩,⟨true,6391⟩⟩,
        ⟨⟨false,489⟩,⟨false,1168⟩⟩, ⟨⟨true,420⟩,⟨false,256⟩⟩], [
        ⟨⟨false,6394293594909⟩,⟨false,6395892227384⟩⟩,
        ⟨⟨true,502816299863⟩,⟨true,502318955433⟩⟩,
        ⟨⟨false,48360235282⟩,⟨false,48432646172⟩⟩, ⟨⟨true,4722968257⟩,⟨true,4713303402⟩⟩,
        ⟨⟨false,484739069⟩,⟨false,485981794⟩⟩, ⟨⟨true,50428595⟩,⟨true,50271531⟩⟩,
        ⟨⟨false,5346519⟩,⟨false,5366588⟩⟩, ⟨⟨true,575029⟩,⟨true,571999⟩⟩,
        ⟨⟨false,61870⟩,⟨false,62815⟩⟩, ⟨⟨true,7144⟩,⟨true,6432⟩⟩,
        ⟨⟨false,492⟩,⟨false,1175⟩⟩, ⟨⟨true,420⟩,⟨false,255⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6404331511131⟩,⟨false,6405933368362⟩⟩, [
        ⟨⟨false,6380137305175⟩,⟨false,6381757137143⟩⟩,
        ⟨⟨true,499491286473⟩,⟨true,498992931662⟩⟩,
        ⟨⟨false,48213113777⟩,⟨false,48285529948⟩⟩, ⟨⟨true,4688583666⟩,⟨true,4678928608⟩⟩,
        ⟨⟨false,482978355⟩,⟨false,484218852⟩⟩, ⟨⟨true,50053330⟩,⟨true,49896590⟩⟩,
        ⟨⟨false,5324238⟩,⟨false,5344311⟩⟩, ⟨⟨true,570795⟩,⟨true,567718⟩⟩,
        ⟨⟨false,61560⟩,⟨false,62548⟩⟩, ⟨⟨true,7116⟩,⟨true,6359⟩⟩,
        ⟨⟨false,473⟩,⟨false,1200⟩⟩, ⟨⟨true,436⟩,⟨false,288⟩⟩], [
        ⟨⟨false,6404331511131⟩,⟨false,6405933368362⟩⟩,
        ⟨⟨true,501839314344⟩,⟨true,501341175392⟩⟩,
        ⟨⟨false,48455519332⟩,⟨false,48528058799⟩⟩, ⟨⟨true,4713656163⟩,⟨true,4703973637⟩⟩,
        ⟨⟨false,485651019⟩,⟨false,486895976⟩⟩, ⟨⟨true,50339120⟩,⟨true,50181750⟩⟩,
        ⟨⟨false,5355297⟩,⟨false,5375443⟩⟩, ⟨⟨true,574183⟩,⟨true,571103⟩⟩,
        ⟨⟨false,61931⟩,⟨false,62924⟩⟩, ⟨⟨true,7160⟩,⟨true,6400⟩⟩,
        ⟨⟨false,476⟩,⟨false,1207⟩⟩, ⟨⟨true,436⟩,⟨false,287⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6410830879686⟩,⟨false,6412435110966⟩⟩, [
        ⟨⟨false,6386595364957⟩,⟨false,6388217596683⟩⟩,
        ⟨⟨true,498762913602⟩,⟨true,498263978687⟩⟩,
        ⟨⟨false,48295389896⟩,⟨false,48367908465⟩⟩, ⟨⟨true,4679275563⟩,⟨true,4669604447⟩⟩,
        ⟨⟨false,484033028⟩,⟨false,485275875⟩⟩, ⟨⟨true,49933660⟩,⟨true,49776559⟩⟩,
        ⟨⟨false,5337819⟩,⟨false,5357981⟩⟩, ⟨⟨true,569272⟩,⟨true,566139⟩⟩,
        ⟨⟨false,61714⟩,⟨false,62750⟩⟩, ⟨⟨true,7120⟩,⟨true,6315⟩⟩,
        ⟨⟨false,457⟩,⟨false,1232⟩⟩, ⟨⟨true,452⟩,⟨false,320⟩⟩], [
        ⟨⟨false,6410830879686⟩,⟨false,6412435110966⟩⟩,
        ⟨⟨true,501106267987⟩,⟨true,500607549747⟩⟩,
        ⟨⟨false,48538324994⟩,⟨false,48610967037⟩⟩, ⟨⟨true,4704287964⟩,⟨true,4694589335⟩⟩,
        ⟨⟨false,486712524⟩,⟨false,487959837⟩⟩, ⟨⟨true,50218673⟩,⟨true,50060941⟩⟩,
        ⟨⟨false,5368968⟩,⟨false,5389201⟩⟩, ⟨⟨true,572648⟩,⟨true,569515⟩⟩,
        ⟨⟨false,62085⟩,⟨false,63126⟩⟩, ⟨⟨true,7164⟩,⟨true,6356⟩⟩,
        ⟨⟨false,460⟩,⟨false,1239⟩⟩, ⟨⟨true,452⟩,⟨false,319⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
        ⟨⟨true,385⟩,⟨false,383⟩⟩, ⟨⟨true,256⟩,⟨false,512⟩⟩]⟩

private theorem stepA240 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA224 (grid.drop 240) = accA240 := by
    decide +kernel

private theorem integralA :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R BandAcc.zero (grid.drop 0) = accA240 :=
    joinBand grid 0 stepA0 <|
    joinBand grid 16 stepA16 <|
    joinBand grid 32 stepA32 <|
    joinBand grid 48 stepA48 <|
    joinBand grid 64 stepA64 <|
    joinBand grid 80 stepA80 <|
    joinBand grid 96 stepA96 <|
    joinBand grid 112 stepA112 <|
    joinBand grid 128 stepA128 <|
    joinBand grid 144 stepA144 <|
    joinBand grid 160 stepA160 <|
    joinBand grid 176 stepA176 <|
    joinBand grid 192 stepA192 <|
    joinBand grid 208 stepA208 <|
    joinBand grid 224 stepA224 <|
    stepA240

private def accB0 : BandAcc :=
    ⟨true, ⟨⟨false,5133937900519⟩,⟨false,5140120433694⟩⟩, [
        ⟨⟨false,5103556223743⟩,⟨false,5109743703541⟩⟩,
        ⟨⟨true,556364656569⟩,⟨true,555264121033⟩⟩,
        ⟨⟨false,60493932684⟩,⟨false,60661030994⟩⟩, ⟨⟨true,6622837673⟩,⟨true,6599388718⟩⟩,
        ⟨⟨false,720889361⟩,⟨false,724028871⟩⟩, ⟨⟨true,79257022⟩,⟨true,78849512⟩⟩,
        ⟨⟨false,8635471⟩,⟨false,8687249⟩⟩, ⟨⟨true,953426⟩,⟨true,946920⟩⟩,
        ⟨⟨false,103950⟩,⟨false,104785⟩⟩, ⟨⟨true,11549⟩,⟨true,11405⟩⟩,
        ⟨⟨false,1233⟩,⟨false,1296⟩⟩, ⟨⟨true,168⟩,⟨true,113⟩⟩], [
        ⟨⟨false,5133937900519⟩,⟨false,5140120433694⟩⟩,
        ⟨⟨true,559681148255⟩,⟨true,558578536406⟩⟩,
        ⟨⟨false,60855988204⟩,⟨false,61023602906⟩⟩, ⟨⟨true,6662527507⟩,⟨true,6638989977⟩⟩,
        ⟨⟨false,725226471⟩,⟨false,728379240⟩⟩, ⟨⟨true,79734470⟩,⟨true,79325109⟩⟩,
        ⟨⟨false,8687686⟩,⟨false,8739715⟩⟩, ⟨⟨true,959197⟩,⟨true,952664⟩⟩,
        ⟨⟨false,104578⟩,⟨false,105418⟩⟩, ⟨⟨true,11617⟩,⟨true,11477⟩⟩,
        ⟨⟨false,1240⟩,⟨false,1303⟩⟩, ⟨⟨true,168⟩,⟨true,113⟩⟩, ⟨⟨true,12⟩,⟨false,42⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,8394616481889⟩,⟨false,8404240872150⟩⟩, [
        ⟨⟨false,8349566429138⟩,⟨false,8359201896934⟩⟩,
        ⟨⟨true,864668513098⟩,⟨true,862983183034⟩⟩,
        ⟨⟨false,89717864765⟩,⟨false,89965398789⟩⟩, ⟨⟨true,9413206609⟩,⟨true,9379697611⟩⟩,
        ⟨⟨false,985865351⟩,⟨false,990196838⟩⟩, ⟨⟨true,104690320⟩,⟨true,104146362⟩⟩,
        ⟨⟨false,11054586⟩,⟨false,11121644⟩⟩, ⟨⟨true,1186841⟩,⟨true,1178626⟩⟩,
        ⟨⟨false,126166⟩,⟨false,127216⟩⟩, ⟨⟨true,13729⟩,⟨true,13515⟩⟩,
        ⟨⟨false,1413⟩,⟨false,1530⟩⟩, ⟨⟨true,214⟩,⟨true,106⟩⟩], [
        ⟨⟨false,8394616481889⟩,⟨false,8404240872150⟩⟩,
        ⟨⟨true,869381159266⟩,⟨true,867693129865⟩⟩,
        ⟨⟨false,90212921729⟩,⟨false,90461148313⟩⟩, ⟨⟨true,9465622139⟩,⟨true,9431996411⟩⟩,
        ⟨⟨false,991416732⟩,⟨false,995765273⟩⟩, ⟨⟨true,105284554⟩,⟨true,104738273⟩⟩,
        ⟨⟨false,11117959⟩,⟨false,11185327⟩⟩, ⟨⟨true,1193689⟩,⟨true,1185444⟩⟩,
        ⟨⟨false,126898⟩,⟨false,127954⟩⟩, ⟨⟨true,13806⟩,⟨true,13599⟩⟩,
        ⟨⟨false,1424⟩,⟨false,1537⟩⟩, ⟨⟨true,214⟩,⟨true,106⟩⟩, ⟨⟨true,28⟩,⟨false,74⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,10448168490291⟩,⟨false,10459655350205⟩⟩, [
        ⟨⟨false,10396410980888⟩,⟨false,10407913702036⟩⟩,
        ⟨⟨true,1030189915646⟩,⟨true,1028199711371⟩⟩,
        ⟨⟨false,103087184284⟩,⟨false,103372110328⟩⟩,
        ⟨⟨true,10501806079⟩,⟨true,10464211538⟩⟩, ⟨⟨false,1074053654⟩,⟨false,1078804633⟩⟩,
        ⟨⟨true,111919885⟩,⟨true,111334453⟩⟩, ⟨⟨false,11641818⟩,⟨false,11712898⟩⟩,
        ⟨⟨true,1235319⟩,⟨true,1226696⟩⟩, ⟨⟨false,130088⟩,⟨false,131219⟩⟩,
        ⟨⟨true,14081⟩,⟨true,13814⟩⟩, ⟨⟨false,1414⟩,⟨false,1580⟩⟩, ⟨⟨true,246⟩,⟨true,90⟩⟩], [
        ⟨⟨false,10448168490291⟩,⟨false,10459655350205⟩⟩,
        ⟨⟨true,1035446811207⟩,⟨true,1033453768086⟩⟩,
        ⟨⟨false,103626486388⟩,⟨false,103912160039⟩⟩,
        ⟨⟨true,10557836112⟩,⟨true,10520116726⟩⟩, ⟨⟨false,1079899669⟩,⟨false,1084668666⟩⟩,
        ⟨⟨true,112538348⟩,⟨true,111950489⟩⟩, ⟨⟨false,11707170⟩,⟨false,11778569⟩⟩,
        ⟨⟨true,1242329⟩,⟨true,1233671⟩⟩, ⟨⟨false,130835⟩,⟨false,131971⟩⟩,
        ⟨⟨true,14160⟩,⟨true,13901⟩⟩, ⟨⟨false,1425⟩,⟨false,1587⟩⟩, ⟨⟨true,246⟩,⟨true,90⟩⟩,
        ⟨⟨true,44⟩,⟨false,106⟩⟩, ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,11730628279806⟩,⟨false,11743087763012⟩⟩, [
        ⟨⟨false,11676017216856⟩,⟨false,11688495641069⟩⟩,
        ⟨⟨true,1115510573671⟩,⟨true,1113363967053⟩⟩,
        ⟨⟨false,108776423646⟩,⟨false,109078057387⟩⟩,
        ⟨⟨true,10884801506⟩,⟨true,10845656928⟩⟩, ⟨⟨false,1099719248⟩,⟨false,1104604159⟩⟩,
        ⟨⟨true,113663861⟩,⟨true,113067308⟩⟩, ⟨⟨false,11759191⟩,⟨false,11831197⟩⟩,
        ⟨⟨true,1243389⟩,⟨true,1234655⟩⟩, ⟨⟨false,130608⟩,⟨false,131793⟩⟩,
        ⟨⟨true,14143⟩,⟨true,13826⟩⟩, ⟨⟨false,1398⟩,⟨false,1612⟩⟩, ⟨⟨true,278⟩,⟨true,74⟩⟩], [
        ⟨⟨false,11730628279806⟩,⟨false,11743087763012⟩⟩,
        ⟨⟨true,1120958801245⟩,⟨true,1118809346457⟩⟩,
        ⟨⟨false,109328598997⟩,⟨false,109630995824⟩⟩,
        ⟨⟨true,10941702783⟩,⟨true,10902431288⟩⟩, ⟨⟨false,1105624141⟩,⟨false,1110527286⟩⟩,
        ⟨⟨true,114286344⟩,⟨true,113687344⟩⟩, ⟨⟨false,11824816⟩,⟨false,11897143⟩⟩,
        ⟨⟨true,1250417⟩,⟨true,1241648⟩⟩, ⟨⟨false,131357⟩,⟨false,132545⟩⟩,
        ⟨⟨true,14222⟩,⟨true,13913⟩⟩, ⟨⟨false,1409⟩,⟨false,1619⟩⟩, ⟨⟨true,278⟩,⟨true,74⟩⟩,
        ⟨⟨true,60⟩,⟨false,138⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,12524814124138⟩,⟨false,12537758003008⟩⟩, [
        ⟨⟨false,12469107897262⟩,⟨false,12482072425720⟩⟩,
        ⟨⟨true,1157077547864⟩,⟨true,1154851870939⟩⟩,
        ⟨⟨false,110959964174⟩,⟨false,111268670092⟩⟩,
        ⟨⟨true,11000935109⟩,⟨true,10961257318⟩⟩, ⟨⟨false,1105874102⟩,⟨false,1110796139⟩⟩,
        ⟨⟨true,113995826⟩,⟨true,113396774⟩⟩, ⟨⟨false,11776903⟩,⟨false,11849100⟩⟩,
        ⟨⟨true,1244381⟩,⟨true,1235591⟩⟩, ⟨⟨false,130636⟩,⟨false,131870⟩⟩,
        ⟨⟨true,14175⟩,⟨true,13810⟩⟩, ⟨⟨false,1382⟩,⟨false,1644⟩⟩, ⟨⟨true,310⟩,⟨true,58⟩⟩], [
        ⟨⟨false,12524814124138⟩,⟨false,12537758003008⟩⟩,
        ⟨⟨true,1162583744960⟩,⟨true,1160355230293⟩⟩,
        ⟨⟨false,111515226541⟩,⟨false,111824699365⟩⟩,
        ⟨⟨true,11058002083⟩,⟨true,11018196929⟩⟩, ⟨⟨false,1111787887⟩,⟨false,1116728197⟩⟩,
        ⟨⟨true,114618794⟩,⟨true,114017291⟩⟩, ⟨⟨false,11842553⟩,⟨false,11915073⟩⟩,
        ⟨⟨true,1251410⟩,⟨true,1242585⟩⟩, ⟨⟨false,131385⟩,⟨false,132622⟩⟩,
        ⟨⟨true,14254⟩,⟨true,13897⟩⟩, ⟨⟨false,1393⟩,⟨false,1651⟩⟩, ⟨⟨true,310⟩,⟨true,58⟩⟩,
        ⟨⟨true,76⟩,⟨false,170⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,13012500765686⟩,⟨false,13025669721129⟩⟩, [
        ⟨⟨false,12956437566826⟩,⟨false,12969627983976⟩⟩,
        ⟨⟨true,1175629802679⟩,⟨true,1173364474648⟩⟩,
        ⟨⟨false,111671441124⟩,⟨false,111982912776⟩⟩,
        ⟨⟨true,11028739012⟩,⟨true,10988903598⟩⟩, ⟨⟨false,1106959482⟩,⟨false,1111889785⟩⟩,
        ⟨⟨true,114039274⟩,⟨true,113439778⟩⟩, ⟨⟨false,11778600⟩,⟨false,11850864⟩⟩,
        ⟨⟨true,1244475⟩,⟨true,1235637⟩⟩, ⟨⟨false,130620⟩,⟨false,131902⟩⟩,
        ⟨⟨true,14207⟩,⟨true,13794⟩⟩, ⟨⟨false,1366⟩,⟨false,1676⟩⟩, ⟨⟨true,342⟩,⟨true,42⟩⟩], [
        ⟨⟨false,13012500765686⟩,⟨false,13025669721129⟩⟩,
        ⟨⟨true,1181149864666⟩,⟨true,1178881704928⟩⟩,
        ⟨⟨false,112227248062⟩,⟨false,112539487418⟩⟩,
        ⟨⟨true,11085827643⟩,⟨true,11045864789⟩⟩, ⟨⟨false,1112874131⟩,⟨false,1117822712⟩⟩,
        ⟨⟨true,114662276⟩,⟨true,114060332⟩⟩, ⟨⟨false,11844251⟩,⟨false,11916838⟩⟩,
        ⟨⟨true,1251504⟩,⟨true,1242631⟩⟩, ⟨⟨false,131369⟩,⟨false,132654⟩⟩,
        ⟨⟨true,14286⟩,⟨true,13881⟩⟩, ⟨⟨false,1377⟩,⟨false,1683⟩⟩, ⟨⟨true,342⟩,⟨true,42⟩⟩,
        ⟨⟨true,92⟩,⟨false,202⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,13309462102644⟩,⟨false,13322724060105⟩⟩, [
        ⟨⟨false,13253313409567⟩,⟨false,13266597135909⟩⟩,
        ⟨⟨true,1182651249880⟩,⟨true,1180365956603⟩⟩,
        ⟨⟨false,111841626326⟩,⟨false,112154035682⟩⟩,
        ⟨⟨true,11033022961⟩,⟨true,10993152293⟩⟩, ⟨⟨false,1107068008⟩,⟨false,1111999559⟩⟩,
        ⟨⟨true,114042162⟩,⟨true,113442587⟩⟩, ⟨⟨false,11778652⟩,⟨false,11850966⟩⟩,
        ⟨⟨true,1244507⟩,⟨true,1235621⟩⟩, ⟨⟨false,130604⟩,⟨false,131934⟩⟩,
        ⟨⟨true,14239⟩,⟨true,13778⟩⟩, ⟨⟨false,1350⟩,⟨false,1708⟩⟩, ⟨⟨true,374⟩,⟨true,26⟩⟩], [
        ⟨⟨false,13309462102644⟩,⟨false,13322724060105⟩⟩,
        ⟨⟨true,1188173444651⟩,⟨true,1185885321106⟩⟩,
        ⟨⟨false,112397487786⟩,⟨false,112710664971⟩⟩,
        ⟨⟨true,11090113019⟩,⟨true,11050114903⟩⟩, ⟨⟨false,1112982692⟩,⟨false,1117932526⟩⟩,
        ⟨⟨true,114665165⟩,⟨true,114063141⟩⟩, ⟨⟨false,11844303⟩,⟨false,11916940⟩⟩,
        ⟨⟨true,1251536⟩,⟨true,1242615⟩⟩, ⟨⟨false,131353⟩,⟨false,132686⟩⟩,
        ⟨⟨true,14318⟩,⟨true,13865⟩⟩, ⟨⟨false,1361⟩,⟨false,1715⟩⟩, ⟨⟨true,374⟩,⟨true,26⟩⟩,
        ⟨⟨true,108⟩,⟨false,234⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,13488769947524⟩,⟨false,13502061474181⟩⟩, [
        ⟨⟨false,13432612199939⟩,⟨false,13445925558559⟩⟩,
        ⟨⟨true,1184293182584⟩,⟨true,1181997599633⟩⟩,
        ⟨⟨false,111859564827⟩,⟨false,112172187711⟩⟩,
        ⟨⟨true,11033243985⟩,⟨true,10993369436⟩⟩, ⟨⟨false,1107070767⟩,⟨false,1112002422⟩⟩,
        ⟨⟨true,114042228⟩,⟨true,113442603⟩⟩, ⟨⟨false,11778636⟩,⟨false,11850998⟩⟩,
        ⟨⟨true,1244539⟩,⟨true,1235605⟩⟩, ⟨⟨false,130588⟩,⟨false,131966⟩⟩,
        ⟨⟨true,14271⟩,⟨true,13762⟩⟩, ⟨⟨false,1334⟩,⟨false,1740⟩⟩, ⟨⟨true,406⟩,⟨true,10⟩⟩], [
        ⟨⟨false,13488769947524⟩,⟨false,13502061474181⟩⟩,
        ⟨⟨true,1189815486898⟩,⟨true,1187517073683⟩⟩,
        ⟨⟨false,112415427689⟩,⟨false,112728818410⟩⟩,
        ⟨⟨true,11090334063⟩,⟨true,11050332067⟩⟩, ⟨⟨false,1112985452⟩,⟨false,1117935389⟩⟩,
        ⟨⟨true,114665231⟩,⟨true,114063157⟩⟩, ⟨⟨false,11844287⟩,⟨false,11916972⟩⟩,
        ⟨⟨true,1251568⟩,⟨true,1242599⟩⟩, ⟨⟨false,131337⟩,⟨false,132718⟩⟩,
        ⟨⟨true,14350⟩,⟨true,13849⟩⟩, ⟨⟨false,1345⟩,⟨false,1747⟩⟩, ⟨⟨true,406⟩,⟨true,10⟩⟩,
        ⟨⟨true,124⟩,⟨false,266⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,13596121627092⟩,⟨false,13609429856992⟩⟩, [
        ⟨⟨false,13539961340516⟩,⟨false,13553291428458⟩⟩,
        ⟨⟨true,1183712463061⟩,⟨true,1181410913718⟩⟩,
        ⟨⟨false,111864580437⟩,⟨false,112177275705⟩⟩,
        ⟨⟨true,11033195184⟩,⟨true,10993319596⟩⟩, ⟨⟨false,1107071259⟩,⟨false,1112002972⟩⟩,
        ⟨⟨true,114042243⟩,⟨true,113442570⟩⟩, ⟨⟨false,11778620⟩,⟨false,11851030⟩⟩,
        ⟨⟨true,1244556⟩,⟨true,1235574⟩⟩, ⟨⟨false,130572⟩,⟨false,131998⟩⟩,
        ⟨⟨true,14288⟩,⟨true,13731⟩⟩, ⟨⟨false,1318⟩,⟨false,1772⟩⟩, ⟨⟨true,423⟩,⟨false,21⟩⟩], [
        ⟨⟨false,13596121627092⟩,⟨false,13609429856992⟩⟩,
        ⟨⟨true,1189234742602⟩,⟨true,1186930363221⟩⟩,
        ⟨⟨false,112420443558⟩,⟨false,112733906664⟩⟩,
        ⟨⟨true,11090285258⟩,⟨true,11050282224⟩⟩, ⟨⟨false,1112985944⟩,⟨false,1117935939⟩⟩,
        ⟨⟨true,114665246⟩,⟨true,114063124⟩⟩, ⟨⟨false,11844271⟩,⟨false,11917004⟩⟩,
        ⟨⟨true,1251585⟩,⟨true,1242568⟩⟩, ⟨⟨false,131321⟩,⟨false,132750⟩⟩,
        ⟨⟨true,14367⟩,⟨true,13818⟩⟩, ⟨⟨false,1329⟩,⟨false,1779⟩⟩, ⟨⟨true,423⟩,⟨false,21⟩⟩,
        ⟨⟨true,140⟩,⟨false,298⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,13659848463983⟩,⟨false,13673176692169⟩⟩, [
        ⟨⟨false,13603674730511⟩,⟨false,13617024884729⟩⟩,
        ⟨⟨true,1182434831501⟩,⟨true,1180129290313⟩⟩,
        ⟨⟨false,111891328245⟩,⟨false,112204172941⟩⟩,
        ⟨⟨true,11032612871⟩,⟨true,10992732437⟩⟩, ⟨⟨false,1107084364⟩,⟨false,1112016257⟩⟩,
        ⟨⟨true,114041960⟩,⟨true,113442238⟩⟩, ⟨⟨false,11778606⟩,⟨false,11851064⟩⟩,
        ⟨⟨true,1244572⟩,⟨true,1235542⟩⟩, ⟨⟨false,130556⟩,⟨false,132030⟩⟩,
        ⟨⟨true,14304⟩,⟨true,13699⟩⟩, ⟨⟨false,1302⟩,⟨false,1804⟩⟩, ⟨⟨true,439⟩,⟨false,53⟩⟩], [
        ⟨⟨false,13659848463983⟩,⟨false,13673176692169⟩⟩,
        ⟨⟨true,1187956818253⟩,⟨true,1185648447799⟩⟩,
        ⟨⟨false,112447197968⟩,⟨false,112760810494⟩⟩,
        ⟨⟨true,11089702791⟩,⟨true,11049694912⟩⟩, ⟨⟨false,1112999053⟩,⟨false,1117949228⟩⟩,
        ⟨⟨true,114664963⟩,⟨true,114062792⟩⟩, ⟨⟨false,11844257⟩,⟨false,11917038⟩⟩,
        ⟨⟨true,1251601⟩,⟨true,1242536⟩⟩, ⟨⟨false,131305⟩,⟨false,132782⟩⟩,
        ⟨⟨true,14383⟩,⟨true,13786⟩⟩, ⟨⟨false,1313⟩,⟨false,1811⟩⟩, ⟨⟨true,439⟩,⟨false,53⟩⟩,
        ⟨⟨true,156⟩,⟨false,330⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,13697360899056⟩,⟨false,13710707001577⟩⟩, [
        ⟨⟨false,13641164078199⟩,⟨false,13654532176440⟩⟩,
        ⟨⟨true,1181131160782⟩,⟨true,1178822831977⟩⟩,
        ⟨⟨false,111937330328⟩,⟨false,112250351087⟩⟩,
        ⟨⟨true,11030966111⟩,⟨true,10991076746⟩⟩, ⟨⟨false,1107144111⟩,⟨false,1112076464⟩⟩,
        ⟨⟨true,114039786⟩,⟨true,113439995⟩⟩, ⟨⟨false,11778663⟩,⟨false,11851169⟩⟩,
        ⟨⟨true,1244588⟩,⟨true,1235510⟩⟩, ⟨⟨false,130540⟩,⟨false,132062⟩⟩,
        ⟨⟨true,14320⟩,⟨true,13667⟩⟩, ⟨⟨false,1286⟩,⟨false,1836⟩⟩, ⟨⟨true,455⟩,⟨false,85⟩⟩], [
        ⟨⟨false,13697360899056⟩,⟨false,13710707001577⟩⟩,
        ⟨⟨true,1186652321126⟩,⟨true,1184341164097⟩⟩,
        ⟨⟨false,112493230047⟩,⟨false,112807018640⟩⟩,
        ⟨⟨true,11088054927⟩,⟨true,11048038116⟩⟩, ⟨⟨false,1113058842⟩,⟨false,1118009480⟩⟩,
        ⟨⟨true,114662787⟩,⟨true,114060549⟩⟩, ⟨⟨false,11844314⟩,⟨false,11917143⟩⟩,
        ⟨⟨true,1251617⟩,⟨true,1242504⟩⟩, ⟨⟨false,131289⟩,⟨false,132814⟩⟩,
        ⟨⟨true,14399⟩,⟨true,13754⟩⟩, ⟨⟨false,1297⟩,⟨false,1843⟩⟩, ⟨⟨true,455⟩,⟨false,85⟩⟩,
        ⟨⟨true,172⟩,⟨false,362⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,13719257037214⟩,⟨false,13732617232769⟩⟩, [
        ⟨⟨false,13663033061514⟩,⟨false,13676415307400⟩⟩,
        ⟨⟨true,1180047028726⟩,⟨true,1177736711032⟩⟩,
        ⟨⟨false,111991465855⟩,⟨false,112304656577⟩⟩,
        ⟨⟨true,11028243104⟩,⟨true,10988341783⟩⟩, ⟨⟨false,1107282045⟩,⟨false,1112215210⟩⟩,
        ⟨⟨true,114032773⟩,⟨true,113432887⟩⟩, ⟨⟨false,11779002⟩,⟨false,11851557⟩⟩,
        ⟨⟨true,1244594⟩,⟨true,1235468⟩⟩, ⟨⟨false,130524⟩,⟨false,132094⟩⟩,
        ⟨⟨true,14336⟩,⟨true,13635⟩⟩, ⟨⟨false,1270⟩,⟨false,1868⟩⟩, ⟨⟨true,471⟩,⟨false,117⟩⟩], [
        ⟨⟨false,13719257037214⟩,⟨false,13732617232769⟩⟩,
        ⟨⟨true,1185566823244⟩,⟨true,1183253678232⟩⟩,
        ⟨⟨false,112547434769⟩,⟨false,112861393362⟩⟩,
        ⟨⟨true,11085328393⟩,⟨true,11045299618⟩⟩, ⟨⟨false,1113196958⟩,⟨false,1118148410⟩⟩,
        ⟨⟨true,114655764⟩,⟨true,114053429⟩⟩, ⟨⟨false,11844653⟩,⟨false,11917531⟩⟩,
        ⟨⟨true,1251623⟩,⟨true,1242462⟩⟩, ⟨⟨false,131273⟩,⟨false,132846⟩⟩,
        ⟨⟨true,14415⟩,⟨true,13722⟩⟩, ⟨⟨false,1281⟩,⟨false,1875⟩⟩, ⟨⟨true,471⟩,⟨false,117⟩⟩,
        ⟨⟨true,188⟩,⟨false,394⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,13731930612975⟩,⟨false,13745301140472⟩⟩, [
        ⟨⟨false,13675680173327⟩,⟨false,13689072787321⟩⟩,
        ⟨⟨true,1179231923580⟩,⟨true,1176920159640⟩⟩,
        ⟨⟨false,112044226831⟩,⟨false,112357566796⟩⟩,
        ⟨⟨true,11024812974⟩,⟨true,10984898343⟩⟩, ⟨⟨false,1107506006⟩,⟨false,1112440299⟩⟩,
        ⟨⟨true,114018108⟩,⟨true,113418087⟩⟩, ⟨⟨false,11779948⟩,⟨false,11852554⟩⟩,
        ⟨⟨true,1244553⟩,⟨true,1235379⟩⟩, ⟨⟨false,130508⟩,⟨false,132126⟩⟩,
        ⟨⟨true,14352⟩,⟨true,13603⟩⟩, ⟨⟨false,1254⟩,⟨false,1900⟩⟩, ⟨⟨true,487⟩,⟨false,149⟩⟩], [
        ⟨⟨false,13731930612975⟩,⟨false,13745301140472⟩⟩,
        ⟨⟨true,1184749997567⟩,⟨true,1182435406906⟩⟩,
        ⟨⟨false,112600308087⟩,⟨false,112914416008⟩⟩,
        ⟨⟨true,11081890895⟩,⟨true,11041848799⟩⟩, ⟨⟨false,1113421405⟩,⟨false,1118373986⟩⟩,
        ⟨⟨true,114641069⟩,⟨true,114038599⟩⟩, ⟨⟨false,11845600⟩,⟨false,11918530⟩⟩,
        ⟨⟨true,1251582⟩,⟨true,1242373⟩⟩, ⟨⟨false,131257⟩,⟨false,132878⟩⟩,
        ⟨⟨true,14431⟩,⟨true,13690⟩⟩, ⟨⟨false,1265⟩,⟨false,1907⟩⟩, ⟨⟨true,487⟩,⟨false,149⟩⟩,
        ⟨⟨true,204⟩,⟨false,426⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,13739204560729⟩,⟨false,13752582298934⟩⟩, [
        ⟨⟨false,13682931119891⟩,⟨false,13696330965010⟩⟩,
        ⟨⟨true,1178656185820⟩,⟨true,1176343373822⟩⟩,
        ⟨⟨false,112090073507⟩,⟨false,112403537001⟩⟩,
        ⟨⟨true,11021151568⟩,⟨true,10981223707⟩⟩, ⟨⟨false,1107799255⟩,⟨false,1112734898⟩⟩,
        ⟨⟨true,113994573⟩,⟨true,113394380⟩⟩, ⟨⟨false,11781821⟩,⟨false,11854487⟩⟩,
        ⟨⟨true,1244423⟩,⟨true,1235200⟩⟩, ⟨⟨false,130495⟩,⟨false,132161⟩⟩,
        ⟨⟨true,14368⟩,⟨true,13571⟩⟩, ⟨⟨false,1238⟩,⟨false,1932⟩⟩, ⟨⟨true,503⟩,⟨false,181⟩⟩], [
        ⟨⟨false,13739204560729⟩,⟨false,13752582298934⟩⟩,
        ⟨⟨true,1184172422822⟩,⟨true,1181856784146⟩⟩,
        ⟨⟨false,112646301891⟩,⟨false,112960533483⟩⟩,
        ⟨⟨true,11078217671⟩,⟨true,11038162323⟩⟩, ⟨⟨false,1113715605⟩,⟨false,1118669540⟩⟩,
        ⟨⟨true,114617459⟩,⟨true,114014814⟩⟩, ⟨⟨false,11847481⟩,⟨false,11920468⟩⟩,
        ⟨⟨true,1251451⟩,⟨true,1242194⟩⟩, ⟨⟨false,131244⟩,⟨false,132913⟩⟩,
        ⟨⟨true,14447⟩,⟨true,13658⟩⟩, ⟨⟨false,1249⟩,⟨false,1939⟩⟩, ⟨⟨true,503⟩,⟨false,181⟩⟩,
        ⟨⟨true,220⟩,⟨false,458⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,13743344372156⟩,⟨false,13756726961595⟩⟩, [
        ⟨⟨false,13687052447745⟩,⟨false,13700457153383⟩⟩,
        ⟨⟨true,1178267012178⟩,⟨true,1175953454830⟩⟩,
        ⟨⟨false,112126898988⟩,⟨false,112440460808⟩⟩,
        ⟨⟨true,11017659810⟩,⟨true,10977719752⟩⟩, ⟨⟨false,1108131021⟩,⟨false,1113068116⟩⟩,
        ⟨⟨true,113963005⟩,⟨true,113362604⟩⟩, ⟨⟨false,11784811⟩,⟨false,11857542⟩⟩,
        ⟨⟨true,1244158⟩,⟨true,1234887⟩⟩, ⟨⟨false,130499⟩,⟨false,132213⟩⟩,
        ⟨⟨true,14384⟩,⟨true,13539⟩⟩, ⟨⟨false,1222⟩,⟨false,1964⟩⟩, ⟨⟨true,519⟩,⟨false,213⟩⟩], [
        ⟨⟨false,13743344372156⟩,⟨false,13756726961595⟩⟩,
        ⟨⟨true,1183781496517⟩,⟨true,1181465112032⟩⟩,
        ⟨⟨false,112683293907⟩,⟨false,112997624003⟩⟩,
        ⟨⟨true,11074710055⟩,⟨true,11034642482⟩⟩, ⟨⟨false,1114048883⟩,⟨false,1119004275⟩⟩,
        ⟨⟨true,114585748⟩,⟨true,113982892⟩⟩, ⟨⟨false,11850485⟩,⟨false,11923538⟩⟩,
        ⟨⟨true,1251186⟩,⟨true,1241879⟩⟩, ⟨⟨false,131248⟩,⟨false,132966⟩⟩,
        ⟨⟨true,14463⟩,⟨true,13626⟩⟩, ⟨⟨false,1233⟩,⟨false,1971⟩⟩, ⟨⟨true,519⟩,⟨false,213⟩⟩,
        ⟨⟨true,236⟩,⟨false,490⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,13745680681305⟩,⟨false,13759066440795⟩⟩, [
        ⟨⟨false,13689374742225⟩,⟨false,13702782620286⟩⟩,
        ⟨⟨true,1178012647652⟩,⟨true,1175698571521⟩⟩,
        ⟨⟨false,112154803250⟩,⟨false,112468441142⟩⟩,
        ⟨⟨true,11014593936⟩,⟨true,10974643273⟩⟩, ⟨⟨false,1108468382⟩,⟨false,1113406927⟩⟩,
        ⟨⟨true,113925844⟩,⟨true,113325213⟩⟩, ⟨⟨false,11788894⟩,⟨false,11861694⟩⟩,
        ⟨⟨true,1243728⟩,⟨true,1234407⟩⟩, ⟨⟨false,130524⟩,⟨false,132286⟩⟩,
        ⟨⟨true,14400⟩,⟨true,13507⟩⟩, ⟨⟨false,1206⟩,⟨false,1996⟩⟩, ⟨⟨true,535⟩,⟨false,245⟩⟩], [
        ⟨⟨false,13745680681305⟩,⟨false,13759066440795⟩⟩,
        ⟨⟨true,1183525592143⟩,⟨true,1181208688058⟩⟩,
        ⟨⟨false,112711367619⟩,⟨false,113025774001⟩⟩,
        ⟨⟨true,11071625499⟩,⟨true,11031547291⟩⟩, ⟨⟨false,1114388306⟩,⟨false,1119345153⟩⟩,
        ⟨⟨true,114548360⟩,⟨true,113945274⟩⟩, ⟨⟨false,11854591⟩,⟨false,11927716⟩⟩,
        ⟨⟨true,1250753⟩,⟨true,1241396⟩⟩, ⟨⟨false,131273⟩,⟨false,133040⟩⟩,
        ⟨⟨true,14479⟩,⟨true,13594⟩⟩, ⟨⟨false,1217⟩,⟨false,2003⟩⟩, ⟨⟨true,535⟩,⟨false,245⟩⟩,
        ⟨⟨true,252⟩,⟨false,522⟩⟩, ⟨⟨true,385⟩,⟨false,383⟩⟩, ⟨⟨true,256⟩,⟨false,512⟩⟩]⟩

private theorem stepB240 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB224 (grid.drop 240) = accB240 := by
    decide +kernel

private theorem integralB :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R BandAcc.zero (grid.drop 0) = accB240 :=
    joinBand grid 0 stepB0 <|
    joinBand grid 16 stepB16 <|
    joinBand grid 32 stepB32 <|
    joinBand grid 48 stepB48 <|
    joinBand grid 64 stepB64 <|
    joinBand grid 80 stepB80 <|
    joinBand grid 96 stepB96 <|
    joinBand grid 112 stepB112 <|
    joinBand grid 128 stepB128 <|
    joinBand grid 144 stepB144 <|
    joinBand grid 160 stepB160 <|
    joinBand grid 176 stepB176 <|
    joinBand grid 192 stepB192 <|
    joinBand grid 208 stepB208 <|
    joinBand grid 224 stepB224 <|
    stepB240

theorem enclosed {θ : ℝ}
        (hz : (⟨⟨false,559572881993⟩,⟨false,569389950098⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,559572881993⟩,⟨false,569389950098⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z84B1
