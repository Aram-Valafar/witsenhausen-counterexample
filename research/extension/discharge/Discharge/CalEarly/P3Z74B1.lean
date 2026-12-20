import Discharge.CalEarly.P3Z74D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z74B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z74D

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

private def midA : Iv := ⟨⟨false,22637998251614⟩,⟨false,22640036331644⟩⟩
private def halfA : Iv := ⟨⟨false,4013638613311⟩,⟨false,4013701823476⟩⟩
private def midB : Iv := ⟨⟨false,30711846046671⟩,⟨false,30712896691768⟩⟩
private def halfB : Iv := ⟨⟨false,4059158536648⟩,⟨false,4060209181745⟩⟩
private def midDiff : Iv := ⟨⟨true,8073847795061⟩,⟨true,8072860360123⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4139491995217⟩,⟨true,4139436935468⟩⟩,
    ⟨⟨false,132026696442⟩,⟨false,132027619879⟩⟩, ⟨⟨false,1177657444⟩,⟨false,1177748281⟩⟩,
    ⟨⟨true,13615872⟩,⟨true,13615745⟩⟩, ⟨⟨true,1045821⟩,⟨true,1045729⟩⟩,
    ⟨⟨false,10911⟩,⟨false,10915⟩⟩, ⟨⟨false,1358⟩,⟨false,1361⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4139438152559⟩,⟨false,4139490813994⟩⟩,
    ⟨⟨false,128903773881⟩,⟨false,128939776372⟩⟩, ⟨⟨false,1401909395⟩,⟨false,1402578359⟩⟩,
    ⟨⟨true,11439582⟩,⟨true,11427064⟩⟩, ⟨⟨true,1208016⟩,⟨true,1206756⟩⟩,
    ⟨⟨false,4380⟩,⟨false,4403⟩⟩, ⟨⟨false,1774⟩,⟨false,1782⟩⟩, ⟨⟨false,18⟩,⟨false,23⟩⟩,
    ⟨⟨true,4⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1828198596921⟩,⟨false,1828799773857⟩⟩, [
        ⟨⟨false,1816716478743⟩,⟨false,1817323548098⟩⟩,
        ⟨⟨true,203863669944⟩,⟨true,203697561823⟩⟩,
        ⟨⟨false,22870790117⟩,⟨false,22900680603⟩⟩, ⟨⟨true,2576042440⟩,⟨true,2571391668⟩⟩,
        ⟨⟨false,289495059⟩,⟨false,290166928⟩⟩, ⟨⟨true,32728535⟩,⟨true,32635710⟩⟩,
        ⟨⟨false,3683962⟩,⟨false,3696434⟩⟩, ⟨⟨true,418044⟩,⟨true,416378⟩⟩,
        ⟨⟨false,47109⟩,⟨false,47350⟩⟩, ⟨⟨true,5390⟩,⟨true,5317⟩⟩,
        ⟨⟨false,582⟩,⟨false,633⟩⟩, ⟨⟨true,94⟩,⟨true,43⟩⟩], [
        ⟨⟨false,1828198596921⟩,⟨false,1828799773857⟩⟩,
        ⟨⟨true,205154614832⟩,⟨true,204988521044⟩⟩,
        ⟨⟨false,23016131382⟩,⟨false,23046094693⟩⟩, ⟨⟨true,2592444136⟩,⟨true,2587776597⟩⟩,
        ⟨⟨false,291344633⟩,⟨false,292019380⟩⟩, ⟨⟨true,32938031⟩,⟨true,32844765⟩⟩,
        ⟨⟨false,3707621⟩,⟨false,3720157⟩⟩, ⟨⟨true,420734⟩,⟨true,419057⟩⟩,
        ⟨⟨false,47412⟩,⟨false,47659⟩⟩, ⟨⟨true,5426⟩,⟨true,5352⟩⟩,
        ⟨⟨false,584⟩,⟨false,637⟩⟩, ⟨⟨true,95⟩,⟨true,44⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3159367140932⟩,⟨false,3160355476323⟩⟩, [
        ⟨⟨false,3141541177004⟩,⟨false,3142539654968⟩⟩,
        ⟨⟨true,333281087001⟩,⟨true,333005341421⟩⟩,
        ⟨⟨false,35514820397⟩,⟨false,35562584330⟩⟩, ⟨⟨true,3817115471⟩,⟨true,3809996512⟩⟩,
        ⟨⟨false,411045491⟩,⟨false,412031637⟩⟩, ⟨⟨true,44716075⟩,⟨true,44585078⟩⟩,
        ⟨⟨false,4860703⟩,⟨false,4877693⟩⟩, ⟨⟨true,534661⟩,⟨true,532443⟩⟩,
        ⟨⟨false,58557⟩,⟨false,58901⟩⟩, ⟨⟨true,6556⟩,⟨true,6427⟩⟩,
        ⟨⟨false,671⟩,⟨false,770⟩⟩, ⟨⟨true,130⟩,⟨true,30⟩⟩], [
        ⟨⟨false,3159367140932⟩,⟨false,3160355476323⟩⟩,
        ⟨⟨true,335193421634⟩,⟨true,334917746294⟩⟩,
        ⟨⟨false,35721147679⟩,⟨false,35769015124⟩⟩, ⟨⟨true,3839519284⟩,⟨true,3832376900⟩⟩,
        ⟨⟨false,413485493⟩,⟨false,414475540⟩⟩, ⟨⟨true,44983955⟩,⟨true,44852375⟩⟩,
        ⟨⟨false,4890118⟩,⟨false,4907189⟩⟩, ⟨⟨true,537919⟩,⟨true,535690⟩⟩,
        ⟨⟨false,58918⟩,⟨false,59265⟩⟩, ⟨⟨true,6598⟩,⟨true,6467⟩⟩,
        ⟨⟨false,673⟩,⟨false,774⟩⟩, ⟨⟨true,131⟩,⟨true,31⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,4120599101888⟩,⟨false,4121830526407⟩⟩, [
        ⟨⟨false,4099454271520⟩,⟨false,4100698720331⟩⟩,
        ⟨⟨true,412872792267⟩,⟨true,412525004984⟩⟩,
        ⟨⟨false,42132889778⟩,⟨false,42191064914⟩⟩, ⟨⟨true,4370543537⟩,⟨true,4362177441⟩⟩,
        ⟨⟨false,457231095⟩,⟨false,458354088⟩⟩, ⟨⟨true,48602818⟩,⟨true,48457516⟩⟩,
        ⟨⟨false,5186145⟩,⟨false,5204612⟩⟩, ⟨⟨true,562235⟩,⟨true,559845⟩⟩,
        ⟨⟨false,60849⟩,⟨false,61253⟩⟩, ⟨⟨true,6777⟩,⟨true,6599⟩⟩,
        ⟨⟨false,663⟩,⟨false,811⟩⟩, ⟨⟨true,162⟩,⟨true,14⟩⟩], [
        ⟨⟨false,4120599101888⟩,⟨false,4121830526407⟩⟩,
        ⟨⟨true,415061989486⟩,⟨true,414714322530⟩⟩,
        ⟨⟨false,42362378801⟩,⟨false,42420669594⟩⟩, ⟨⟨true,4394891795⟩,⟨true,4386499855⟩⟩,
        ⟨⟨false,459834315⟩,⟨false,460961534⟩⟩, ⟨⟨true,48884484⟩,⟨true,48738566⟩⟩,
        ⟨⟨false,5216719⟩,⟨false,5235272⟩⟩, ⟨⟨true,565591⟩,⟨true,563190⟩⟩,
        ⟨⟨false,61220⟩,⟨false,61624⟩⟩, ⟨⟨true,6822⟩,⟨true,6639⟩⟩,
        ⟨⟨false,665⟩,⟨false,815⟩⟩, ⟨⟨true,163⟩,⟨true,15⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4808948344629⟩,⟨false,4810327759152⟩⟩, [
        ⟨⟨false,4786188823704⟩,⟨false,4787583095260⟩⟩,
        ⟨⟨true,459860811096⟩,⟨true,459465764693⟩⟩,
        ⟨⟨false,45353663052⟩,⟨false,45417703607⟩⟩, ⟨⟨true,4592947471⟩,⟨true,4583991008⟩⟩,
        ⟨⟨false,472563008⟩,⟨false,473740124⟩⟩, ⟨⟨true,49671047⟩,⟨true,49521014⟩⟩,
        ⟨⟨false,5260153⟩,⟨false,5279049⟩⟩, ⟨⟨true,567461⟩,⟨true,564992⟩⟩,
        ⟨⟨false,61188⟩,⟨false,61642⟩⟩, ⟨⟨true,6826⟩,⟨true,6600⟩⟩,
        ⟨⟨false,647⟩,⟨false,843⟩⟩, ⟨⟨true,194⟩,⟨false,2⟩⟩], [
        ⟨⟨false,4808948344629⟩,⟨false,4810327759152⟩⟩,
        ⟨⟨true,462161179832⟩,⟨true,461766286005⟩⟩,
        ⟨⟨false,45590838612⟩,⟨false,45654999277⟩⟩, ⟨⟨true,4617829701⟩,⟨true,4608846613⟩⟩,
        ⟨⟨false,475203342⟩,⟨false,476384773⟩⟩, ⟨⟨true,49955314⟩,⟨true,49804657⟩⟩,
        ⟨⟨false,5290908⟩,⟨false,5309893⟩⟩, ⟨⟨true,570829⟩,⟨true,568354⟩⟩,
        ⟨⟨false,61560⟩,⟨false,62015⟩⟩, ⟨⟨true,6871⟩,⟨true,6640⟩⟩,
        ⟨⟨false,649⟩,⟨false,847⟩⟩, ⟨⟨true,195⟩,⟨false,1⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5297797596426⟩,⟨false,5299263605165⟩⟩, [
        ⟨⟨false,5274330002094⟩,⟨false,5275811946121⟩⟩,
        ⟨⟨true,486068135158⟩,⟨true,485642067808⟩⟩,
        ⟨⟨false,46766107387⟩,⟨false,46833297655⟩⟩, ⟨⟨true,4669877478⟩,⟨true,4660666844⟩⟩,
        ⟨⟨false,476749756⟩,⟨false,477945490⟩⟩, ⟨⟨true,49902244⟩,⟨true,49750890⟩⟩,
        ⟨⟨false,5272828⟩,⟨false,5291843⟩⟩, ⟨⟨true,568193⟩,⟨true,565674⟩⟩,
        ⟨⟨false,61203⟩,⟨false,61705⟩⟩, ⟨⟨true,6858⟩,⟨true,6584⟩⟩,
        ⟨⟨false,631⟩,⟨false,875⟩⟩, ⟨⟨true,226⟩,⟨false,18⟩⟩], [
        ⟨⟨false,5297797596426⟩,⟨false,5299263605165⟩⟩,
        ⟨⟨true,488406925958⟩,⟨true,487981027566⟩⟩,
        ⟨⟨false,47005381822⟩,⟨false,47072693685⟩⟩, ⟨⟨true,4694875175⟩,⟨true,4685637697⟩⟩,
        ⟨⟨false,479396452⟩,⟨false,480596522⟩⟩, ⟨⟨true,50186866⟩,⟨true,50034885⟩⟩,
        ⟨⟨false,5303600⟩,⟨false,5322707⟩⟩, ⟨⟨true,571562⟩,⟨true,569036⟩⟩,
        ⟨⟨false,61575⟩,⟨false,62078⟩⟩, ⟨⟨true,6903⟩,⟨true,6624⟩⟩,
        ⟨⟨false,633⟩,⟨false,879⟩⟩, ⟨⟨true,227⟩,⟨false,17⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5642089293558⟩,⟨false,5643603273217⟩⟩, [
        ⟨⟨false,5618358494712⟩,⟨false,5619888978241⟩⟩,
        ⟨⟨true,499445987880⟩,⟨true,498999483559⟩⟩,
        ⟨⟨false,47290954350⟩,⟨false,47359711465⟩⟩, ⟨⟨true,4690829523⟩,⟨true,4681524852⟩⟩,
        ⟨⟨false,477587550⟩,⟨false,478788422⟩⟩, ⟨⟨true,49936509⟩,⟨true,49784861⟩⟩,
        ⟨⟨false,5274197⟩,⟨false,5293271⟩⟩, ⟨⟨true,568276⟩,⟨true,565707⟩⟩,
        ⟨⟨false,61187⟩,⟨false,61737⟩⟩, ⟨⟨true,6890⟩,⟨true,6568⟩⟩,
        ⟨⟨false,615⟩,⟨false,907⟩⟩, ⟨⟨true,258⟩,⟨false,34⟩⟩], [
        ⟨⟨false,5642089293558⟩,⟨false,5643603273217⟩⟩,
        ⟨⟨true,501795232288⟩,⟨true,501348903229⟩⟩,
        ⟨⟨false,47530648925⟩,⟨false,47599528065⟩⟩, ⟨⟨true,4715844312⟩,⟨true,4706512744⟩⟩,
        ⟨⟨false,480234944⟩,⟨false,481440155⟩⟩, ⟨⟨true,50221162⟩,⟨true,50068885⟩⟩,
        ⟨⟨false,5304970⟩,⟨false,5324136⟩⟩, ⟨⟨true,571645⟩,⟨true,569069⟩⟩,
        ⟨⟨false,61559⟩,⟨false,62110⟩⟩, ⟨⟨true,6935⟩,⟨true,6608⟩⟩,
        ⟨⟨false,617⟩,⟨false,911⟩⟩, ⟨⟨true,259⟩,⟨false,33⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5882560798978⟩,⟨false,5884099203921⟩⟩, [
        ⟨⟨false,5858758497248⟩,⟨false,5860313652416⟩⟩,
        ⟨⟨true,505219552954⟩,⟨true,504759492429⟩⟩,
        ⟨⟨false,47433353741⟩,⟨false,47502783557⟩⟩, ⟨⟨true,4694475438⟩,⟨true,4685144619⟩⟩,
        ⟨⟨false,477681790⟩,⟨false,478883623⟩⟩, ⟨⟨true,49939067⟩,⟨true,49787347⟩⟩,
        ⟨⟨false,5274240⟩,⟨false,5293363⟩⟩, ⟨⟨true,568308⟩,⟨true,565691⟩⟩,
        ⟨⟨false,61171⟩,⟨false,61769⟩⟩, ⟨⟨true,6922⟩,⟨true,6552⟩⟩,
        ⟨⟨false,599⟩,⟨false,939⟩⟩, ⟨⟨true,290⟩,⟨false,50⟩⟩], [
        ⟨⟨false,5882560798978⟩,⟨false,5884099203921⟩⟩,
        ⟨⟨true,507570613369⟩,⟨true,507110729551⟩⟩,
        ⟨⟨false,47673095638⟩,⟨false,47742647575⟩⟩, ⟨⟨true,4719491489⟩,⟨true,4710133771⟩⟩,
        ⟨⟨false,480329221⟩,⟨false,481535391⟩⟩, ⟨⟨true,50223721⟩,⟨true,50071371⟩⟩,
        ⟨⟨false,5305013⟩,⟨false,5324228⟩⟩, ⟨⟨true,571677⟩,⟨true,569053⟩⟩,
        ⟨⟨false,61543⟩,⟨false,62142⟩⟩, ⟨⟨true,6967⟩,⟨true,6592⟩⟩,
        ⟨⟨false,601⟩,⟨false,943⟩⟩, ⟨⟨true,291⟩,⟨false,49⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,6049126728309⟩,⟨false,6050675770104⟩⟩, [
        ⟨⟨false,6025316031775⟩,⟨false,6026881882080⟩⟩,
        ⟨⟨true,506731948406⟩,⟨true,506262808702⟩⟩,
        ⟨⟨false,47449989933⟩,⟨false,47519608712⟩⟩, ⟨⟨true,4694682671⟩,⟨true,4685348381⟩⟩,
        ⟨⟨false,477684418⟩,⟨false,478886347⟩⟩, ⟨⟨true,49939131⟩,⟨true,49787362⟩⟩,
        ⟨⟨false,5274224⟩,⟨false,5293395⟩⟩, ⟨⟨true,568340⟩,⟨true,565675⟩⟩,
        ⟨⟨false,61155⟩,⟨false,61801⟩⟩, ⟨⟨true,6954⟩,⟨true,6536⟩⟩,
        ⟨⟨false,583⟩,⟨false,971⟩⟩, ⟨⟨true,322⟩,⟨false,66⟩⟩], [
        ⟨⟨false,6049126728309⟩,⟨false,6050675770104⟩⟩,
        ⟨⟨true,509083111571⟩,⟨true,508614148574⟩⟩,
        ⟨⟨false,47689733163⟩,⟨false,47759474074⟩⟩, ⟨⟨true,4719698742⟩,⟨true,4710337551⟩⟩,
        ⟨⟨false,480331849⟩,⟨false,481538115⟩⟩, ⟨⟨true,50223785⟩,⟨true,50071386⟩⟩,
        ⟨⟨false,5304997⟩,⟨false,5324260⟩⟩, ⟨⟨true,571709⟩,⟨true,569037⟩⟩,
        ⟨⟨false,61527⟩,⟨false,62174⟩⟩, ⟨⟨true,6999⟩,⟨true,6576⟩⟩,
        ⟨⟨false,585⟩,⟨false,975⟩⟩, ⟨⟨true,323⟩,⟨false,65⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,6163542554253⟩,⟨false,6165098860471⟩⟩, [
        ⟨⟨false,6139728751370⟩,⟨false,6141301895173⟩⟩,
        ⟨⟨true,506054378264⟩,⟨true,505579074051⟩⟩,
        ⟨⟨false,47456132175⟩,⟨false,47525833423⟩⟩, ⟨⟨true,4694619878⟩,⟨true,4685284346⟩⟩,
        ⟨⟨false,477685087⟩,⟨false,478887078⟩⟩, ⟨⟨true,49939144⟩,⟨true,49787327⟩⟩,
        ⟨⟨false,5274208⟩,⟨false,5293427⟩⟩, ⟨⟨true,568357⟩,⟨true,565644⟩⟩,
        ⟨⟨false,61139⟩,⟨false,61833⟩⟩, ⟨⟨true,6971⟩,⟨true,6505⟩⟩,
        ⟨⟨false,567⟩,⟨false,1003⟩⟩, ⟨⟨true,339⟩,⟨false,97⟩⟩], [
        ⟨⟨false,6163542554253⟩,⟨false,6165098860471⟩⟩,
        ⟨⟨true,508405509582⟩,⟨true,507930382360⟩⟩,
        ⟨⟨false,47695875750⟩,⟨false,47765699135⟩⟩, ⟨⟨true,4719635946⟩,⟨true,4710273512⟩⟩,
        ⟨⟨false,480332518⟩,⟨false,481538846⟩⟩, ⟨⟨true,50223798⟩,⟨true,50071351⟩⟩,
        ⟨⟨false,5304981⟩,⟨false,5324292⟩⟩, ⟨⟨true,571726⟩,⟨true,569006⟩⟩,
        ⟨⟨false,61511⟩,⟨false,62206⟩⟩, ⟨⟨true,7016⟩,⟨true,6545⟩⟩,
        ⟨⟨false,569⟩,⟨false,1007⟩⟩, ⟨⟨true,340⟩,⟨false,96⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6241482893531⟩,⟨false,6243047429643⟩⟩, [
        ⟨⟨false,6217651103307⟩,⟨false,6219232558287⟩⟩,
        ⟨⟨true,504418690670⟩,⟨true,503939137626⟩⟩,
        ⟨⟨false,47491935944⟩,⟨false,47561806844⟩⟩, ⟨⟨true,4693806054⟩,⟨true,4684464609⟩⟩,
        ⟨⟨false,477704193⟩,⟨false,478906399⟩⟩, ⟨⟨true,49938704⟩,⟨true,49786835⟩⟩,
        ⟨⟨false,5274198⟩,⟨false,5293465⟩⟩, ⟨⟨true,568373⟩,⟨true,565612⟩⟩,
        ⟨⟨false,61123⟩,⟨false,61865⟩⟩, ⟨⟨true,6987⟩,⟨true,6473⟩⟩,
        ⟨⟨false,551⟩,⟨false,1035⟩⟩, ⟨⟨true,355⟩,⟨false,129⟩⟩], [
        ⟨⟨false,6241482893531⟩,⟨false,6243047429643⟩⟩,
        ⟨⟨true,506769413006⟩,⟨true,506290038025⟩⟩,
        ⟨⟨false,47731689132⟩,⟨false,47801682163⟩⟩, ⟨⟨true,4718821890⟩,⟨true,4709453543⟩⟩,
        ⟨⟨false,480351630⟩,⟨false,481558173⟩⟩, ⟨⟨true,50223358⟩,⟨true,50070859⟩⟩,
        ⟨⟨false,5304971⟩,⟨false,5324330⟩⟩, ⟨⟨true,571742⟩,⟨true,568974⟩⟩,
        ⟨⟨false,61495⟩,⟨false,62238⟩⟩, ⟨⟨true,7032⟩,⟨true,6513⟩⟩,
        ⟨⟨false,553⟩,⟨false,1039⟩⟩, ⟨⟨true,356⟩,⟨false,128⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6294135988191⟩,⟨false,6295708317158⟩⟩, [
        ⟨⟨false,6270269251570⟩,⟨false,6271858593862⟩⟩,
        ⟨⟨true,502517776128⟩,⟨true,502035258293⟩⟩,
        ⟨⟨false,47561608198⟩,⟨false,47631682351⟩⟩, ⟨⟨true,4691216335⟩,⟨true,4681863807⟩⟩,
        ⟨⟨false,477801731⟩,⟨false,479004539⟩⟩, ⟨⟨true,49935005⟩,⟨true,49783064⟩⟩,
        ⟨⟨false,5274318⟩,⟨false,5293634⟩⟩, ⟨⟨true,568389⟩,⟨true,565580⟩⟩,
        ⟨⟨false,61107⟩,⟨false,61897⟩⟩, ⟨⟨true,7003⟩,⟨true,6441⟩⟩,
        ⟨⟨false,535⟩,⟨false,1067⟩⟩, ⟨⟨true,371⟩,⟨false,161⟩⟩], [
        ⟨⟨false,6294135988191⟩,⟨false,6295708317158⟩⟩,
        ⟨⟨true,504867199503⟩,⟨true,504384861465⟩⟩,
        ⟨⟨false,47801410328⟩,⟨false,47871606600⟩⟩, ⟨⟨true,4716230307⟩,⟨true,4706850870⟩⟩,
        ⟨⟨false,480449241⟩,⟨false,481656382⟩⟩, ⟨⟨true,50219656⟩,⟨true,50067085⟩⟩,
        ⟨⟨false,5305092⟩,⟨false,5324499⟩⟩, ⟨⟨true,571758⟩,⟨true,568942⟩⟩,
        ⟨⟨false,61479⟩,⟨false,62270⟩⟩, ⟨⟨true,7048⟩,⟨true,6481⟩⟩,
        ⟨⟨false,537⟩,⟨false,1071⟩⟩, ⟨⟨true,372⟩,⟨false,160⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6329411305454⟩,⟨false,6330990362343⟩⟩, [
        ⟨⟨false,6305497702170⟩,⟨false,6307093859579⟩⟩,
        ⟨⟨true,500709586893⟩,⟨true,500224978122⟩⟩,
        ⟨⟨false,47655089769⟩,⟨false,47725365124⟩⟩, ⟨⟨true,4686348568⟩,⟨true,4676980994⟩⟩,
        ⟨⟨false,478056974⟩,⟨false,479260852⟩⟩, ⟨⟨true,49921553⟩,⟨true,49769494⟩⟩,
        ⟨⟨false,5275012⟩,⟨false,5294379⟩⟩, ⟨⟨true,568374⟩,⟨true,565517⟩⟩,
        ⟨⟨false,61091⟩,⟨false,61929⟩⟩, ⟨⟨true,7019⟩,⟨true,6409⟩⟩,
        ⟨⟨false,519⟩,⟨false,1099⟩⟩, ⟨⟨true,387⟩,⟨false,193⟩⟩], [
        ⟨⟨false,6329411305454⟩,⟨false,6330990362343⟩⟩,
        ⟨⟨true,503056569932⟩,⟨true,502572142966⟩⟩,
        ⟨⟨false,47895019877⟩,⟨false,47965417349⟩⟩, ⟨⟨true,4711355785⟩,⟨true,4701961291⟩⟩,
        ⟨⟨false,480704843⟩,⟨false,481913054⟩⟩, ⟨⟨true,50206182⟩,⟨true,50053498⟩⟩,
        ⟨⟨false,5305787⟩,⟨false,5325244⟩⟩, ⟨⟨true,571743⟩,⟨true,568879⟩⟩,
        ⟨⟨false,61463⟩,⟨false,62302⟩⟩, ⟨⟨true,7064⟩,⟨true,6449⟩⟩,
        ⟨⟨false,521⟩,⟨false,1103⟩⟩, ⟨⟨true,388⟩,⟨false,192⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6352848378372⟩,⟨false,6354432913900⟩⟩, [
        ⟨⟨false,6328882559345⟩,⟨false,6330484266743⟩⟩,
        ⟨⟨true,499152311249⟩,⟨true,498666215915⟩⟩,
        ⟨⟨false,47759241092⟩,⟨false,47829697563⟩⟩, ⟨⟨true,4679352595⟩,⟨true,4669967604⟩⟩,
        ⟨⟨false,478528907⟩,⟨false,479734339⟩⟩, ⟨⟨true,49889603⟩,⟨true,49737373⟩⟩,
        ⟨⟨false,5277161⟩,⟨false,5296590⟩⟩, ⟨⟨true,568251⟩,⟨true,565343⟩⟩,
        ⟨⟨false,61077⟩,⟨false,61963⟩⟩, ⟨⟨true,7035⟩,⟨true,6377⟩⟩,
        ⟨⟨false,503⟩,⟨false,1131⟩⟩, ⟨⟨true,403⟩,⟨false,225⟩⟩], [
        ⟨⟨false,6352848378372⟩,⟨false,6354432913900⟩⟩,
        ⟨⟨true,501495786986⟩,⟨true,501009875373⟩⟩,
        ⟨⟨false,47999407813⟩,⟨false,48069986431⟩⟩, ⟨⟨true,4704343783⟩,⟨true,4694931859⟩⟩,
        ⟨⟨false,481177867⟩,⟨false,482387635⟩⟩, ⟨⟨true,50174160⟩,⟨true,50021303⟩⟩,
        ⟨⟨false,5307943⟩,⟨false,5327458⟩⟩, ⟨⟨true,571619⟩,⟨true,568704⟩⟩,
        ⟨⟨false,61449⟩,⟨false,62336⟩⟩, ⟨⟨true,7080⟩,⟨true,6417⟩⟩,
        ⟨⟨false,505⟩,⟨false,1135⟩⟩, ⟨⟨true,404⟩,⟨false,224⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6368291007067⟩,⟨false,6369879821805⟩⟩, [
        ⟨⟨false,6344273240270⟩,⟨false,6345879280623⟩⟩,
        ⟨⟨true,497891461522⟩,⟨true,497404293657⟩⟩,
        ⟨⟨false,47862829011⟩,⟨false,47933439725⟩⟩, ⟨⟨true,4670817418⟩,⟨true,4661414397⟩⟩,
        ⟨⟨false,479234188⟩,⟨false,480441559⟩⟩, ⟨⟨true,49831180⟩,⟨true,49678709⟩⟩,
        ⟨⟨false,5281993⟩,⟨false,5301492⟩⟩, ⟨⟨true,567870⟩,⟨true,564913⟩⟩,
        ⟨⟨false,61087⟩,⟨false,62021⟩⟩, ⟨⟨true,7051⟩,⟨true,6345⟩⟩,
        ⟨⟨false,487⟩,⟨false,1163⟩⟩, ⟨⟨true,419⟩,⟨false,257⟩⟩], [
        ⟨⟨false,6368291007067⟩,⟨false,6369879821805⟩⟩,
        ⟨⟨true,500230656949⟩,⟨true,499743674586⟩⟩,
        ⟨⟨false,48103349424⟩,⟨false,48174082369⟩⟩, ⟨⟨true,4695779295⟩,⟨true,4686349314⟩⟩,
        ⟨⟨false,481885582⟩,⟨false,483097296⟩⟩, ⟨⟨true,50115533⟩,⟨true,49962436⟩⟩,
        ⟨⟨false,5312793⟩,⟨false,5332374⟩⟩, ⟨⟨true,571238⟩,⟨true,568270⟩⟩,
        ⟨⟨false,61459⟩,⟨false,62394⟩⟩, ⟨⟨true,7096⟩,⟨true,6385⟩⟩,
        ⟨⟨false,489⟩,⟨false,1167⟩⟩, ⟨⟨true,420⟩,⟨false,256⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6378381781584⟩,⟨false,6379973833029⟩⟩, [
        ⟨⟨false,6354316197986⟩,⟨false,6355925512880⟩⟩,
        ⟨⟨true,496914129012⟩,⟨true,496426174124⟩⟩,
        ⟨⟨false,47958132867⟩,⟨false,48028870222⟩⟩, ⟨⟨true,4661504760⟩,⟨true,4652084377⟩⟩,
        ⟨⟨false,480146058⟩,⟨false,481355616⟩⟩, ⟨⟨true,49741730⟩,⟨true,49588952⟩⟩,
        ⟨⟨false,5290768⟩,⟨false,5310341⟩⟩, ⟨⟨true,567024⟩,⟨true,564017⟩⟩,
        ⟨⟨false,61148⟩,⟨false,62130⟩⟩, ⟨⟨true,7067⟩,⟨true,6313⟩⟩,
        ⟨⟨false,471⟩,⟨false,1195⟩⟩, ⟨⟨true,435⟩,⟨false,289⟩⟩], [
        ⟨⟨false,6378381781584⟩,⟨false,6379973833029⟩⟩,
        ⟨⟨true,499248651895⟩,⟨true,498760883825⟩⟩,
        ⟨⟨false,48199110803⟩,⟨false,48269970511⟩⟩, ⟨⟨true,4686421744⟩,⟨true,4676974367⟩⟩,
        ⟨⟨false,482801867⟩,⟨false,484015776⟩⟩, ⟨⟨true,50025648⟩,⟨true,49872245⟩⟩,
        ⟨⟨false,5321611⟩,⟨false,5341269⟩⟩, ⟨⟨true,570390⟩,⟨true,567372⟩⟩,
        ⟨⟨false,61520⟩,⟨false,62504⟩⟩, ⟨⟨true,7112⟩,⟨true,6353⟩⟩,
        ⟨⟨false,473⟩,⟨false,1199⟩⟩, ⟨⟨true,436⟩,⟨false,288⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6384920809440⟩,⟨false,6386515245843⟩⟩, [
        ⟨⟨false,6360813677091⟩,⟨false,6362425401904⟩⟩,
        ⟨⟨true,496181409053⟩,⟨true,495692879093⟩⟩,
        ⟨⟨false,48040888851⟩,⟨false,48111727358⟩⟩, ⟨⟨true,4652143631⟩,⟨true,4642707412⟩⟩,
        ⟨⟨false,481206595⟩,⟨false,482418469⟩⟩, ⟨⟨true,49621412⟩,⟨true,49468278⟩⟩,
        ⟨⟨false,5304419⟩,⟨false,5324083⟩⟩, ⟨⟨true,565489⟩,⟨true,562431⟩⟩,
        ⟨⟨false,61302⟩,⟨false,62332⟩⟩, ⟨⟨true,7071⟩,⟨true,6269⟩⟩,
        ⟨⟨false,455⟩,⟨false,1227⟩⟩, ⟨⟨true,451⟩,⟨false,321⟩⟩], [
        ⟨⟨false,6384920809440⟩,⟨false,6386515245843⟩⟩,
        ⟨⟨true,498511231935⟩,⟨true,498022889557⟩⟩,
        ⟨⟨false,48282399265⟩,⟨false,48353360296⟩⟩, ⟨⟨true,4677000197⟩,⟨true,4667536933⟩⟩,
        ⟨⟨false,483869273⟩,⟨false,485085503⟩⟩, ⟨⟨true,49904547⟩,⟨true,49750785⟩⟩,
        ⟨⟨false,5335354⟩,⟨false,5355101⟩⟩, ⟨⟨true,568849⟩,⟨true,565776⟩⟩,
        ⟨⟨false,61674⟩,⟨false,62707⟩⟩, ⟨⟨true,7116⟩,⟨true,6309⟩⟩,
        ⟨⟨false,457⟩,⟨false,1231⟩⟩, ⟨⟨true,452⟩,⟨false,320⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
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
    ⟨true, ⟨⟨false,5211383580812⟩,⟨false,5217659906565⟩⟩, [
        ⟨⟨false,5180198972429⟩,⟨false,5186480068232⟩⟩,
        ⟨⟨true,567876033341⟩,⟨true,566755268495⟩⟩,
        ⟨⟨false,62091186412⟩,⟨false,62262130401⟩⟩, ⟨⟨true,6835625259⟩,⟨true,6811516233⟩⟩,
        ⟨⟨false,748221877⟩,⟨false,751466669⟩⟩, ⟨⟨true,82720100⟩,⟨true,82296663⟩⟩,
        ⟨⟨false,9063385⟩,⟨false,9117476⟩⟩, ⟨⟨true,1006233⟩,⟨true,999404⟩⟩,
        ⟨⟨false,110324⟩,⟨false,111205⟩⟩, ⟨⟨true,12322⟩,⟨true,12176⟩⟩,
        ⟨⟨false,1325⟩,⟨false,1388⟩⟩, ⟨⟨true,177⟩,⟨true,124⟩⟩], [
        ⟨⟨false,5211383580812⟩,⟨false,5217659906565⟩⟩,
        ⟨⟨true,571299229034⟩,⟨true,570176303184⟩⟩,
        ⟨⟨false,62466978344⟩,⟨false,62638458556⟩⟩, ⟨⟨true,6877051099⟩,⟨true,6852849786⟩⟩,
        ⟨⟨false,752774015⟩,⟨false,756032681⟩⟩, ⟨⟨true,83224011⟩,⟨true,82798634⟩⟩,
        ⟨⟨false,9118802⟩,⟨false,9173162⟩⟩, ⟨⟨true,1012392⟩,⟨true,1005527⟩⟩,
        ⟨⟨false,111004⟩,⟨false,111887⟩⟩, ⟨⟨true,12395⟩,⟨true,12251⟩⟩,
        ⟨⟨false,1332⟩,⟨false,1395⟩⟩, ⟨⟨true,178⟩,⟨true,125⟩⟩, ⟨⟨true,10⟩,⟨false,44⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,8515633773989⟩,⟨false,8525398578547⟩⟩, [
        ⟨⟨false,8469417890690⟩,⟨false,8479193584497⟩⟩,
        ⟨⟨true,882036882409⟩,⟨true,880321721973⟩⟩,
        ⟨⟨false,92037669908⟩,⟨false,92290743232⟩⟩, ⟨⟨true,9710997233⟩,⟨true,9676564206⟩⟩,
        ⟨⟨false,1022806815⟩,⟨false,1027281336⟩⟩, ⟨⟨true,109222983⟩,⟨true,108658008⟩⟩,
        ⟨⟨false,11598446⟩,⟨false,11668474⟩⟩, ⟨⟨true,1252198⟩,⟨true,1243581⟩⟩,
        ⟨⟨false,133866⟩,⟨false,134973⟩⟩, ⟨⟨true,14645⟩,⟨true,14428⟩⟩,
        ⟨⟨false,1521⟩,⟨false,1636⟩⟩, ⟨⟨true,223⟩,⟨true,119⟩⟩], [
        ⟨⟨false,8515633773989⟩,⟨false,8525398578547⟩⟩,
        ⟨⟨true,886898815403⟩,⟨true,885180843555⟩⟩,
        ⟨⟨false,92551288506⟩,⟨false,92805080708⟩⟩, ⟨⟨true,9765684416⟩,⟨true,9731129823⟩⟩,
        ⟨⟨false,1028631443⟩,⟨false,1033123805⟩⟩, ⟨⟨true,109849961⟩,⟨true,109282555⟩⟩,
        ⟨⟨false,11665690⟩,⟨false,11736042⟩⟩, ⟨⟨true,1259507⟩,⟨true,1250844⟩⟩,
        ⟨⟨false,134658⟩,⟨false,135769⟩⟩, ⟨⟨true,14728⟩,⟨true,14512⟩⟩,
        ⟨⟨false,1529⟩,⟨false,1645⟩⟩, ⟨⟨true,225⟩,⟨true,120⟩⟩, ⟨⟨true,26⟩,⟨false,76⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,10592913501501⟩,⟨false,10604562877725⟩⟩, [
        ⟨⟨false,10539836082703⟩,⟨false,10551501157803⟩⟩,
        ⟨⟨true,1050408489171⟩,⟨true,1048384095428⟩⟩,
        ⟨⟨false,105714002442⟩,⟨false,106005177207⟩⟩,
        ⟨⟨true,10830858468⟩,⟨true,10792240925⟩⟩, ⟨⟨false,1114040800⟩,⟨false,1118947280⟩⟩,
        ⟨⟨true,116744193⟩,⟨true,116136277⟩⟩, ⟨⟨false,12212829⟩,⟨false,12287042⟩⟩,
        ⟨⟨true,1303200⟩,⟨true,1294156⟩⟩, ⟨⟨false,138019⟩,⟨false,139206⟩⟩,
        ⟨⟨true,15018⟩,⟨true,14748⟩⟩, ⟨⟨false,1525⟩,⟨false,1689⟩⟩, ⟨⟨true,255⟩,⟨true,103⟩⟩], [
        ⟨⟨false,10592913501501⟩,⟨false,10604562877725⟩⟩,
        ⟨⟨true,1055830317956⟩,⟨true,1053802965581⟩⟩,
        ⟨⟨false,106273394564⟩,⟨false,106565345213⟩⟩,
        ⟨⟨true,10889306079⟩,⟨true,10850558544⟩⟩, ⟨⟨false,1120173686⟩,⟨false,1125099013⟩⟩,
        ⟨⟨true,117396662⟩,⟨true,116786209⟩⟩, ⟨⟨false,12282167⟩,⟨false,12356718⟩⟩,
        ⟨⟨true,1310684⟩,⟨true,1301593⟩⟩, ⟨⟨false,138823⟩,⟨false,140019⟩⟩,
        ⟨⟨true,15102⟩,⟨true,14833⟩⟩, ⟨⟨false,1533⟩,⟨false,1698⟩⟩, ⟨⟨true,257⟩,⟨true,104⟩⟩,
        ⟨⟨true,42⟩,⟨false,108⟩⟩, ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,11887762769117⟩,⟨false,11900394645497⟩⟩, [
        ⟨⟨false,11831771511545⟩,⟨false,11844422190148⟩⟩,
        ⟨⟨true,1137039622069⟩,⟨true,1134856949407⟩⟩,
        ⟨⟨false,111523437945⟩,⟨false,111831600498⟩⟩,
        ⟨⟨true,11224156409⟩,⟨true,11183954535⟩⟩, ⟨⟨false,1140546751⟩,⟨false,1145590878⟩⟩,
        ⟨⟨true,118555420⟩,⟨true,117936019⟩⟩, ⟨⟨false,12335425⟩,⟨false,12410599⟩⟩,
        ⟨⟨true,1311673⟩,⟨true,1302517⟩⟩, ⟨⟨false,138570⟩,⟨false,139810⟩⟩,
        ⟨⟨true,15082⟩,⟨true,14762⟩⟩, ⟨⟨false,1509⟩,⟨false,1721⟩⟩, ⟨⟨true,287⟩,⟨true,87⟩⟩], [
        ⟨⟨false,11887762769117⟩,⟨false,11900394645497⟩⟩,
        ⟨⟨true,1142657934823⟩,⟨true,1140472292427⟩⟩,
        ⟨⟨false,112096124811⟩,⟨false,112405079254⟩⟩,
        ⟨⟨true,11283508882⟩,⟨true,11243174873⟩⟩, ⟨⟨false,1146741138⟩,⟨false,1151804330⟩⟩,
        ⟨⟨true,119212115⟩,⟨true,118590152⟩⟩, ⟨⟨false,12405050⟩,⟨false,12480564⟩⟩,
        ⟨⟨true,1319177⟩,⟨true,1309975⟩⟩, ⟨⟨false,139376⟩,⟨false,140624⟩⟩,
        ⟨⟨true,15167⟩,⟨true,14847⟩⟩, ⟨⟨false,1517⟩,⟨false,1730⟩⟩, ⟨⟨true,289⟩,⟨true,88⟩⟩,
        ⟨⟨true,58⟩,⟨false,140⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,12688049509129⟩,⟨false,12701169872869⟩⟩, [
        ⟨⟨false,12630942043227⟩,⟨false,12644082931261⟩⟩,
        ⟨⟨true,1179164531689⟩,⟨true,1176902036127⟩⟩,
        ⟨⟨false,113748954950⟩,⟨false,114064291950⟩⟩,
        ⟨⟨true,11343196224⟩,⟨true,11302450496⟩⟩, ⟨⟨false,1146891805⟩,⟨false,1151974011⟩⟩,
        ⟨⟨true,118899580⟩,⟨true,118277610⟩⟩, ⟨⟨false,12353893⟩,⟨false,12429266⟩⟩,
        ⟨⟨true,1312712⟩,⟨true,1303499⟩⟩, ⟨⟨false,138599⟩,⟨false,139889⟩⟩,
        ⟨⟨true,15114⟩,⟨true,14746⟩⟩, ⟨⟨false,1493⟩,⟨false,1753⟩⟩, ⟨⟨true,319⟩,⟨true,71⟩⟩], [
        ⟨⟨false,12688049509129⟩,⟨false,12701169872869⟩⟩,
        ⟨⟨true,1184842266083⟩,⟨true,1182576810913⟩⟩,
        ⟨⟨false,114324824201⟩,⟨false,114640957037⟩⟩,
        ⟨⟨true,11402720489⟩,⟨true,11361842165⟩⟩, ⟨⟨false,1153095463⟩,⟨false,1158196773⟩⟩,
        ⟨⟨true,119556784⟩,⟨true,118932244⟩⟩, ⟨⟨false,12423547⟩,⟨false,12499260⟩⟩,
        ⟨⟨true,1320217⟩,⟨true,1310960⟩⟩, ⟨⟨false,139405⟩,⟨false,140703⟩⟩,
        ⟨⟨true,15199⟩,⟨true,14831⟩⟩, ⟨⟨false,1501⟩,⟨false,1762⟩⟩, ⟨⟨true,321⟩,⟨true,72⟩⟩,
        ⟨⟨true,74⟩,⟨false,172⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,13178476313507⟩,⟨false,13191823291029⟩⟩, [
        ⟨⟨false,13121005712889⟩,⟨false,13134374032671⟩⟩,
        ⟨⟨true,1197928695433⟩,⟨true,1195626276722⟩⟩,
        ⟨⟨false,114472726884⟩,⟨false,114790863100⟩⟩,
        ⟨⟨true,11371643131⟩,⟨true,11330736969⟩⟩, ⟨⟨false,1148008730⟩,⟨false,1153099392⟩⟩,
        ⟨⟨true,118944546⟩,⟨true,118322121⟩⟩, ⟨⟨false,12355659⟩,⟨false,12431099⟩⟩,
        ⟨⟨true,1312810⟩,⟨true,1303547⟩⟩, ⟨⟨false,138583⟩,⟨false,139921⟩⟩,
        ⟨⟨true,15146⟩,⟨true,14730⟩⟩, ⟨⟨false,1477⟩,⟨false,1785⟩⟩, ⟨⟨true,351⟩,⟨true,55⟩⟩], [
        ⟨⟨false,13178476313507⟩,⟨false,13191823291029⟩⟩,
        ⟨⟨true,1203620615726⟩,⟨true,1201315243404⟩⟩,
        ⟨⟨false,115049156521⟩,⟨false,115368089398⟩⟩,
        ⟨⟨true,11431189810⟩,⟨true,11390150979⟩⟩, ⟨⟨false,1154213286⟩,⟨false,1159323059⟩⟩,
        ⟨⟨true,119601788⟩,⟨true,118976790⟩⟩, ⟨⟨false,12425313⟩,⟨false,12501096⟩⟩,
        ⟨⟨true,1320315⟩,⟨true,1311008⟩⟩, ⟨⟨false,139389⟩,⟨false,140735⟩⟩,
        ⟨⟨true,15231⟩,⟨true,14815⟩⟩, ⟨⟨false,1485⟩,⟨false,1794⟩⟩, ⟨⟨true,353⟩,⟨true,56⟩⟩,
        ⟨⟨true,90⟩,⟨false,204⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,13476468548146⟩,⟨false,13489909044091⟩⟩, [
        ⟨⟨false,13418911141074⟩,⟨false,13432373288215⟩⟩,
        ⟨⟨true,1205016166818⟩,⟨true,1202693701638⟩⟩,
        ⟨⟨false,114645529466⟩,⟨false,114964612601⟩⟩,
        ⟨⟨true,11376018359⟩,⟨true,11335076384⟩⟩, ⟨⟨false,1148120222⟩,⟨false,1153212161⟩⟩,
        ⟨⟨true,118947530⟩,⟨true,118325023⟩⟩, ⟨⟨false,12355713⟩,⟨false,12431201⟩⟩,
        ⟨⟨true,1312842⟩,⟨true,1303531⟩⟩, ⟨⟨false,138567⟩,⟨false,139953⟩⟩,
        ⟨⟨true,15178⟩,⟨true,14714⟩⟩, ⟨⟨false,1461⟩,⟨false,1817⟩⟩, ⟨⟨true,383⟩,⟨true,39⟩⟩], [
        ⟨⟨false,13476468548146⟩,⟨false,13489909044091⟩⟩,
        ⟨⟨true,1210710265412⟩,⟨true,1208384848053⟩⟩,
        ⟨⟨false,115222015117⟩,⟨false,115541895039⟩⟩,
        ⟨⟨true,11435566516⟩,⟨true,11394491861⟩⟩, ⟨⟨false,1154324818⟩,⟨false,1159435870⟩⟩,
        ⟨⟨true,119604774⟩,⟨true,118979694⟩⟩, ⟨⟨false,12425367⟩,⟨false,12501198⟩⟩,
        ⟨⟨true,1320347⟩,⟨true,1310992⟩⟩, ⟨⟨false,139373⟩,⟨false,140767⟩⟩,
        ⟨⟨true,15263⟩,⟨true,14799⟩⟩, ⟨⟨false,1469⟩,⟨false,1826⟩⟩, ⟨⟨true,385⟩,⟨true,40⟩⟩,
        ⟨⟨true,106⟩,⟨false,236⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,13655998892967⟩,⟨false,13669469128408⟩⟩, [
        ⟨⟨false,13598432305806⟩,⟨false,13611924255755⟩⟩,
        ⟨⟨true,1206670727780⟩,⟨true,1204337960080⟩⟩,
        ⟨⟨false,114663718000⟩,⟨false,114983016413⟩⟩,
        ⟨⟨true,11376243800⟩,⟨true,11335297887⟩⟩, ⟨⟨false,1148123055⟩,⟨false,1153215101⟩⟩,
        ⟨⟨true,118947596⟩,⟨true,118325041⟩⟩, ⟨⟨false,12355697⟩,⟨false,12431233⟩⟩,
        ⟨⟨true,1312874⟩,⟨true,1303515⟩⟩, ⟨⟨false,138551⟩,⟨false,139985⟩⟩,
        ⟨⟨true,15210⟩,⟨true,14698⟩⟩, ⟨⟨false,1445⟩,⟨false,1849⟩⟩, ⟨⟨true,415⟩,⟨true,23⟩⟩], [
        ⟨⟨false,13655998892967⟩,⟨false,13669469128408⟩⟩,
        ⟨⟨true,1212364938117⟩,⟨true,1210029218232⟩⟩,
        ⟨⟨false,115240205088⟩,⟨false,115560300299⟩⟩,
        ⟨⟨true,11435791979⟩,⟨true,11394713384⟩⟩, ⟨⟨false,1154327651⟩,⟨false,1159438810⟩⟩,
        ⟨⟨true,119604840⟩,⟨true,118979712⟩⟩, ⟨⟨false,12425351⟩,⟨false,12501230⟩⟩,
        ⟨⟨true,1320379⟩,⟨true,1310976⟩⟩, ⟨⟨false,139357⟩,⟨false,140799⟩⟩,
        ⟨⟨true,15295⟩,⟨true,14783⟩⟩, ⟨⟨false,1453⟩,⟨false,1858⟩⟩, ⟨⟨true,417⟩,⟨true,24⟩⟩,
        ⟨⟨true,122⟩,⟨false,268⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,13763235438625⟩,⟨false,13776722438451⟩⟩, [
        ⟨⟨false,13705666291493⟩,⟨false,13719175031933⟩⟩,
        ⟨⟨true,1206088204827⟩,⟨true,1203749479319⟩⟩,
        ⟨⟨false,114668775429⟩,⟨false,114988146439⟩⟩,
        ⟨⟨true,11376194339⟩,⟨true,11335247380⟩⟩, ⟨⟨false,1148123554⟩,⟨false,1153215659⟩⟩,
        ⟨⟨true,118947611⟩,⟨true,118325008⟩⟩, ⟨⟨false,12355681⟩,⟨false,12431265⟩⟩,
        ⟨⟨true,1312891⟩,⟨true,1303484⟩⟩, ⟨⟨false,138535⟩,⟨false,140017⟩⟩,
        ⟨⟨true,15227⟩,⟨true,14667⟩⟩, ⟨⟨false,1429⟩,⟨false,1881⟩⟩, ⟨⟨true,432⟩,⟨false,8⟩⟩], [
        ⟨⟨false,13763235438625⟩,⟨false,13776722438451⟩⟩,
        ⟨⟨true,1211782390060⟩,⟨true,1209440712591⟩⟩,
        ⟨⟨false,115245262780⟩,⟨false,115565430593⟩⟩,
        ⟨⟨true,11435742515⟩,⟨true,11394662875⟩⟩, ⟨⟨false,1154328150⟩,⟨false,1159439368⟩⟩,
        ⟨⟨true,119604855⟩,⟨true,118979679⟩⟩, ⟨⟨false,12425335⟩,⟨false,12501262⟩⟩,
        ⟨⟨true,1320396⟩,⟨true,1310945⟩⟩, ⟨⟨false,139341⟩,⟨false,140831⟩⟩,
        ⟨⟨true,15312⟩,⟨true,14752⟩⟩, ⟨⟨false,1437⟩,⟨false,1890⟩⟩, ⟨⟨true,434⟩,⟨false,7⟩⟩,
        ⟨⟨true,138⟩,⟨false,300⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,13826741264433⟩,⟨false,13840248240739⟩⟩, [
        ⟨⟨false,13769158576413⟩,⟨false,13782687361362⟩⟩,
        ⟨⟨true,1204808340327⟩,⟨true,1202465637975⟩⟩,
        ⟨⟨false,114695711047⟩,⟨false,115015231639⟩⟩,
        ⟨⟨true,11375604830⟩,⟨true,11334653000⟩⟩, ⟨⟨false,1148136889⟩,⟨false,1153229178⟩⟩,
        ⟨⟨true,118947323⟩,⟨true,118324668⟩⟩, ⟨⟨false,12355667⟩,⟨false,12431299⟩⟩,
        ⟨⟨true,1312907⟩,⟨true,1303452⟩⟩, ⟨⟨false,138519⟩,⟨false,140049⟩⟩,
        ⟨⟨true,15243⟩,⟨true,14635⟩⟩, ⟨⟨false,1413⟩,⟨false,1913⟩⟩, ⟨⟨true,448⟩,⟨false,40⟩⟩], [
        ⟨⟨false,13826741264433⟩,⟨false,13840248240739⟩⟩,
        ⟨⟨true,1210502229161⟩,⟨true,1208156575625⟩⟩,
        ⟨⟨false,115272205115⟩,⟨false,115592522505⟩⟩,
        ⟨⟨true,11435152852⟩,⟨true,11394068339⟩⟩, ⟨⟨false,1154341490⟩,⟨false,1159452890⟩⟩,
        ⟨⟨true,119604567⟩,⟨true,118979338⟩⟩, ⟨⟨false,12425321⟩,⟨false,12501296⟩⟩,
        ⟨⟨true,1320412⟩,⟨true,1310913⟩⟩, ⟨⟨false,139325⟩,⟨false,140863⟩⟩,
        ⟨⟨true,15328⟩,⟨true,14720⟩⟩, ⟨⟨false,1421⟩,⟨false,1922⟩⟩, ⟨⟨true,450⟩,⟨false,39⟩⟩,
        ⟨⟨true,154⟩,⟨false,332⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,13864030675882⟩,⟨false,13877555449440⟩⟩, [
        ⟨⟨false,13806424789232⟩,⟨false,13819971440961⟩⟩,
        ⟨⟨true,1203505418700⟩,⟨true,1201159944979⟩⟩,
        ⟨⟨false,114741935611⟩,⟨false,115061632130⟩⟩,
        ⟨⟨true,11373941133⟩,⟨true,11332980335⟩⟩, ⟨⟨false,1148197578⟩,⟨false,1153290333⟩⟩,
        ⟨⟨true,118945101⟩,⟨true,118322381⟩⟩, ⟨⟨false,12355725⟩,⟨false,12431407⟩⟩,
        ⟨⟨true,1312923⟩,⟨true,1303420⟩⟩, ⟨⟨false,138503⟩,⟨false,140081⟩⟩,
        ⟨⟨true,15259⟩,⟨true,14603⟩⟩, ⟨⟨false,1397⟩,⟨false,1945⟩⟩, ⟨⟨true,464⟩,⟨false,72⟩⟩], [
        ⟨⟨false,13864030675882⟩,⟨false,13877555449440⟩⟩,
        ⟨⟨true,1209198472642⟩,⟨true,1206850048782⟩⟩,
        ⟨⟨false,115318460149⟩,⟨false,115638953472⟩⟩,
        ⟨⟨true,11433488032⟩,⟨true,11392394547⟩⟩, ⟨⟨false,1154402224⟩,⟨false,1159514087⟩⟩,
        ⟨⟨true,119602345⟩,⟨true,118977049⟩⟩, ⟨⟨false,12425379⟩,⟨false,12501404⟩⟩,
        ⟨⟨true,1320428⟩,⟨true,1310881⟩⟩, ⟨⟨false,139309⟩,⟨false,140895⟩⟩,
        ⟨⟨true,15344⟩,⟨true,14688⟩⟩, ⟨⟨false,1405⟩,⟨false,1954⟩⟩, ⟨⟨true,466⟩,⟨false,71⟩⟩,
        ⟨⟨true,170⟩,⟨false,364⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,13885740619600⟩,⟨false,13899279384557⟩⟩, [
        ⟨⟨false,13828107513408⟩,⟨false,13841668210836⟩⟩,
        ⟨⟨true,1202424623559⟩,⟨true,1200077176392⟩⟩,
        ⟨⟨false,114796200632⟩,⟨false,115116066619⟩⟩,
        ⟨⟨true,11371196632⟩,⟨true,11330223851⟩⟩, ⟨⟨false,1148337362⟩,⟨false,1153430937⟩⟩,
        ⟨⟨true,118937954⟩,⟨true,118315137⟩⟩, ⟨⟨false,12356070⟩,⟨false,12431804⟩⟩,
        ⟨⟨true,1312929⟩,⟨true,1303377⟩⟩, ⟨⟨false,138487⟩,⟨false,140113⟩⟩,
        ⟨⟨true,15275⟩,⟨true,14571⟩⟩, ⟨⟨false,1381⟩,⟨false,1977⟩⟩, ⟨⟨true,480⟩,⟨false,104⟩⟩], [
        ⟨⟨false,13885740619600⟩,⟨false,13899279384557⟩⟩,
        ⟨⟨true,1208116300907⟩,⟨true,1205765904499⟩⟩,
        ⟨⟨false,115372795296⟩,⟨false,115693458125⟩⟩,
        ⟨⟨true,11430739931⟩,⟨true,11389634461⟩⟩, ⟨⟨false,1154542197⟩,⟨false,1159654878⟩⟩,
        ⟨⟨true,119595186⟩,⟨true,118969795⟩⟩, ⟨⟨false,12425725⟩,⟨false,12501803⟩⟩,
        ⟨⟨true,1320434⟩,⟨true,1310838⟩⟩, ⟨⟨false,139293⟩,⟨false,140927⟩⟩,
        ⟨⟨true,15360⟩,⟨true,14656⟩⟩, ⟨⟨false,1389⟩,⟨false,1986⟩⟩, ⟨⟨true,482⟩,⟨false,103⟩⟩,
        ⟨⟨true,186⟩,⟨false,396⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,13898272985692⟩,⟨false,13911821978969⟩⟩, [
        ⟨⟨false,13840613420766⟩,⟨false,13854184382314⟩⟩,
        ⟨⟨true,1201614160998⟩,⟨true,1199265280900⟩⟩,
        ⟨⟨false,114848951308⟩,⟨false,115168965787⟩⟩,
        ⟨⟨true,11367748194⟩,⟨true,11326762106⟩⟩, ⟨⟨false,1148563765⟩,⟨false,1153658476⟩⟩,
        ⟨⟨true,118923048⟩,⟨true,118300096⟩⟩, ⟨⟨false,12357034⟩,⟨false,12432823⟩⟩,
        ⟨⟨true,1312888⟩,⟨true,1303287⟩⟩, ⟨⟨false,138471⟩,⟨false,140145⟩⟩,
        ⟨⟨true,15291⟩,⟨true,14539⟩⟩, ⟨⟨false,1365⟩,⟨false,2009⟩⟩, ⟨⟨true,496⟩,⟨false,136⟩⟩], [
        ⟨⟨false,13898272985692⟩,⟨false,13911821978969⟩⟩,
        ⟨⟨true,1207304108634⟩,⟨true,1204952279886⟩⟩,
        ⟨⟨false,115425659540⟩,⟨false,115746470942⟩⟩,
        ⟨⟨true,11427284006⟩,⟨true,11386165214⟩⟩, ⟨⟨false,1154769094⟩,⟨false,1159882914⟩⟩,
        ⟨⟨true,119580246⟩,⟨true,118954721⟩⟩, ⟨⟨false,12426692⟩,⟨false,12502824⟩⟩,
        ⟨⟨true,1320393⟩,⟨true,1310748⟩⟩, ⟨⟨false,139277⟩,⟨false,140959⟩⟩,
        ⟨⟨true,15376⟩,⟨true,14624⟩⟩, ⟨⟨false,1373⟩,⟨false,2018⟩⟩, ⟨⟨true,498⟩,⟨false,135⟩⟩,
        ⟨⟨true,202⟩,⟨false,428⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,13905446114892⟩,⟨false,13919002226241⟩⟩, [
        ⟨⟨false,13847763615173⟩,⟨false,13861341714874⟩⟩,
        ⟨⟨true,1201043264845⟩,⟨true,1198693348431⟩⟩,
        ⟨⟨false,114894665369⟩,⟨false,115214802477⟩⟩,
        ⟨⟨true,11364077067⟩,⟨true,11323077778⟩⟩, ⟨⟨false,1148859429⟩,⟨false,1153955494⟩⟩,
        ⟨⟨true,118899188⟩,⟨true,118276061⟩⟩, ⟨⟨false,12358946⟩,⟨false,12434793⟩⟩,
        ⟨⟨true,1312755⟩,⟨true,1303106⟩⟩, ⟨⟨false,138459⟩,⟨false,140181⟩⟩,
        ⟨⟨true,15307⟩,⟨true,14507⟩⟩, ⟨⟨false,1349⟩,⟨false,2041⟩⟩, ⟨⟨true,512⟩,⟨false,168⟩⟩], [
        ⟨⟨false,13905446114892⟩,⟨false,13919002226241⟩⟩,
        ⟨⟨true,1206731370609⟩,⟨true,1204378505573⟩⟩,
        ⟨⟨false,115471521946⟩,⟨false,115792456115⟩⟩,
        ⟨⟨true,11423600898⟩,⟨true,11382468879⟩⟩, ⟨⟨false,1155065730⟩,⟨false,1160180906⟩⟩,
        ⟨⟨true,119556307⟩,⟨true,118930609⟩⟩, ⟨⟨false,12428609⟩,⟨false,12504802⟩⟩,
        ⟨⟨true,1320260⟩,⟨true,1310565⟩⟩, ⟨⟨false,139265⟩,⟨false,140995⟩⟩,
        ⟨⟨true,15392⟩,⟨true,14592⟩⟩, ⟨⟨false,1357⟩,⟨false,2050⟩⟩, ⟨⟨true,514⟩,⟨false,167⟩⟩,
        ⟨⟨true,218⟩,⟨false,460⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,13909516968057⟩,⟨false,13923077854468⟩⟩, [
        ⟨⟨false,13851816089608⟩,⟨false,13865398973413⟩⟩,
        ⟨⟨true,1200658454786⟩,⟨true,1198307803044⟩⟩,
        ⟨⟨false,114931281415⟩,⟨false,115251515922⟩⟩,
        ⟨⟨true,11360585767⟩,⟨true,11319574337⟩⟩, ⟨⟨false,1149193005⟩,⟨false,1154290525⟩⟩,
        ⟨⟨true,118867272⟩,⟨true,118243936⟩⟩, ⟨⟨false,12361986⟩,⟨false,12437901⟩⟩,
        ⟨⟨true,1312484⟩,⟨true,1302785⟩⟩, ⟨⟨false,138464⟩,⟨false,140234⟩⟩,
        ⟨⟨true,15323⟩,⟨true,14475⟩⟩, ⟨⟨false,1333⟩,⟨false,2073⟩⟩, ⟨⟨true,528⟩,⟨false,200⟩⟩], [
        ⟨⟨false,13909516968057⟩,⟨false,13923077854468⟩⟩,
        ⟨⟨true,1206344808098⟩,⟨true,1203991207257⟩⟩,
        ⟨⟨false,115508305440⟩,⟨false,115829337185⟩⟩,
        ⟨⟨true,11420093565⟩,⟨true,11378949375⟩⟩, ⟨⟨false,1155400843⟩,⟨false,1160517478⟩⟩,
        ⟨⟨true,119524242⟩,⟨true,118898335⟩⟩, ⟨⟨false,12431663⟩,⟨false,12507923⟩⟩,
        ⟨⟨true,1319988⟩,⟨true,1310242⟩⟩, ⟨⟨false,139270⟩,⟨false,141048⟩⟩,
        ⟨⟨true,15408⟩,⟨true,14560⟩⟩, ⟨⟨false,1341⟩,⟨false,2082⟩⟩, ⟨⟨true,530⟩,⟨false,199⟩⟩,
        ⟨⟨true,234⟩,⟨false,492⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,13911807642782⟩,⟨false,13925371640273⟩⟩, [
        ⟨⟨false,13854092869462⟩,⟨false,13867678866562⟩⟩,
        ⟨⟨true,1200407677129⟩,⟨true,1198056514828⟩⟩,
        ⟨⟨false,114958946465⟩,⟨false,115279256154⟩⟩,
        ⟨⟨true,11357529128⟩,⟨true,11316507168⟩⟩, ⟨⟨false,1149531241⟩,⟨false,1154630203⟩⟩,
        ⟨⟨true,118829805⟩,⟨true,118206241⟩⟩, ⟨⟨false,12366123⟩,⟨false,12442111⟩⟩,
        ⟨⟨true,1312045⟩,⟨true,1302296⟩⟩, ⟨⟨false,138491⟩,⟨false,140309⟩⟩,
        ⟨⟨true,15339⟩,⟨true,14443⟩⟩, ⟨⟨false,1317⟩,⟨false,2105⟩⟩, ⟨⟨true,544⟩,⟨false,232⟩⟩], [
        ⟨⟨false,13911807642782⟩,⟨false,13925371640273⟩⟩,
        ⟨⟨true,1206092495189⟩,⟨true,1203738382978⟩⟩,
        ⟨⟨false,115536140385⟩,⟨false,115857247522⟩⟩,
        ⟨⟨true,11417018092⟩,⟨true,11375863339⟩⟩, ⟨⟨false,1155741166⟩,⟨false,1160859252⟩⟩,
        ⟨⟨true,119486543⟩,⟨true,118860406⟩⟩, ⟨⟨false,12435828⟩,⟨false,12512158⟩⟩,
        ⟨⟨true,1319547⟩,⟨true,1309749⟩⟩, ⟨⟨false,139297⟩,⟨false,141123⟩⟩,
        ⟨⟨true,15424⟩,⟨true,14528⟩⟩, ⟨⟨false,1325⟩,⟨false,2114⟩⟩, ⟨⟨true,546⟩,⟨false,231⟩⟩,
        ⟨⟨true,250⟩,⟨false,524⟩⟩, ⟨⟨true,385⟩,⟨false,383⟩⟩, ⟨⟨true,256⟩,⟨false,512⟩⟩]⟩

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
        (hz : (⟨⟨false,363231519890⟩,⟨false,373048587995⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,363231519890⟩,⟨false,373048587995⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z74B1
