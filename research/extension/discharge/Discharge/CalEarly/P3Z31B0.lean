import Discharge.CalEarly.P3Z31D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z31B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z31D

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

private def midA : Iv := ⟨⟨false,22460805319816⟩,⟨false,22462843781065⟩⟩
private def halfA : Iv := ⟨⟨false,4008155042961⟩,⟨false,4008218303037⟩⟩
private def midB : Iv := ⟨⟨false,30620507795597⟩,⟨false,30621558656259⟩⟩
private def halfB : Iv := ⟨⟨false,4150496572157⟩,⟨false,4151547432819⟩⟩
private def midDiff : Iv := ⟨⟨true,8159702475783⟩,⟨true,8158714875192⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4134923897101⟩,⟨true,4134871535529⟩⟩,
    ⟨⟨false,131946860930⟩,⟨false,131947785959⟩⟩, ⟨⟨false,1169763290⟩,⟨false,1169854150⟩⟩,
    ⟨⟨true,13625713⟩,⟨true,13625586⟩⟩, ⟨⟨true,1038309⟩,⟨true,1038218⟩⟩,
    ⟨⟨false,10974⟩,⟨false,10978⟩⟩, ⟨⟨false,1340⟩,⟨false,1344⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4134869623412⟩,⟨false,4134925845135⟩⟩,
    ⟨⟨false,132034252658⟩,⟨false,132070262733⟩⟩, ⟨⟨false,1459830051⟩,⟨false,1460500228⟩⟩,
    ⟨⟨true,12502948⟩,⟨true,12490323⟩⟩, ⟨⟨true,1314692⟩,⟨true,1313423⟩⟩,
    ⟨⟨false,5667⟩,⟨false,5690⟩⟩, ⟨⟨false,2026⟩,⟨false,2034⟩⟩, ⟨⟨false,21⟩,⟨false,26⟩⟩,
    ⟨⟨true,5⟩,⟨true,2⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1782481037813⟩,⟨false,1783064874313⟩⟩, [
        ⟨⟨false,1771309027864⟩,⟨false,1771898141143⟩⟩,
        ⟨⟨true,198562982439⟩,⟨true,198405809483⟩⟩,
        ⟨⟨false,22254195162⟩,⟨false,22282279428⟩⟩, ⟨⟨true,2503905057⟩,⟨true,2499550628⟩⟩,
        ⟨⟨false,281124480⟩,⟨false,281752140⟩⟩, ⟨⟨true,31746888⟩,⟨true,31660315⟩⟩,
        ⟨⟨false,3570282⟩,⟨false,3581902⟩⟩, ⟨⟨true,404678⟩,⟨true,403128⟩⟩,
        ⟨⟨false,45564⟩,⟨false,45792⟩⟩, ⟨⟨true,5207⟩,⟨true,5136⟩⟩,
        ⟨⟨false,558⟩,⟨false,614⟩⟩, ⟨⟨true,91⟩,⟨true,41⟩⟩], [
        ⟨⟨false,1782481037813⟩,⟨false,1783064874313⟩⟩,
        ⟨⟨true,199817822428⟩,⟨true,199660639286⟩⟩,
        ⟨⟨false,22395327020⟩,⟨false,22423481671⟩⟩, ⟨⟨true,2519815386⟩,⟨true,2515445070⟩⟩,
        ⟨⟨false,282916893⟩,⟨false,283547262⟩⟩, ⟨⟨true,31949693⟩,⟨true,31862707⟩⟩,
        ⟨⟨false,3593164⟩,⟨false,3604843⟩⟩, ⟨⟨true,407275⟩,⟨true,405714⟩⟩,
        ⟨⟨false,45856⟩,⟨false,46084⟩⟩, ⟨⟨true,5240⟩,⟨true,5170⟩⟩,
        ⟨⟨false,564⟩,⟨false,618⟩⟩, ⟨⟨true,91⟩,⟨true,41⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3084636657696⟩,⟨false,3085597605498⟩⟩, [
        ⟨⟨false,3067272957224⟩,⟨false,3068243038292⟩⟩,
        ⟨⟨true,325018588697⟩,⟨true,324757617846⟩⟩,
        ⟨⟨false,34595634322⟩,⟨false,34640532309⟩⟩, ⟨⟨true,3713860407⟩,⟨true,3707191230⟩⟩,
        ⟨⟨false,399506916⟩,⟨false,400428753⟩⟩, ⟨⟨true,43407827⟩,⟨true,43285578⟩⟩,
        ⟨⟨false,4713865⟩,⟨false,4729702⟩⟩, ⟨⟨true,517865⟩,⟨true,515801⟩⟩,
        ⟨⟨false,56665⟩,⟨false,56990⟩⟩, ⟨⟨true,6336⟩,⟨true,6210⟩⟩,
        ⟨⟨false,642⟩,⟨false,749⟩⟩, ⟨⟨true,127⟩,⟨true,28⟩⟩], [
        ⟨⟨false,3084636657696⟩,⟨false,3085597605498⟩⟩,
        ⟨⟨true,326879264691⟩,⟨true,326618324649⟩⟩,
        ⟨⟨false,34796159474⟩,⟨false,34841157593⟩⟩, ⟨⟨true,3735609577⟩,⟨true,3728918199⟩⟩,
        ⟨⟨false,401873091⟩,⟨false,402798598⟩⟩, ⟨⟨true,43667304⟩,⟨true,43544507⟩⟩,
        ⟨⟨false,4742328⟩,⟨false,4758238⟩⟩, ⟨⟨true,521016⟩,⟨true,518938⟩⟩,
        ⟨⟨false,57013⟩,⟨false,57338⟩⟩, ⟨⟨true,6375⟩,⟨true,6251⟩⟩,
        ⟨⟨false,648⟩,⟨false,754⟩⟩, ⟨⟨true,127⟩,⟨true,28⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,4028037380888⟩,⟨false,4029235797795⟩⟩, [
        ⟨⟨false,4007424458609⟩,⟨false,4008634649554⟩⟩,
        ⟨⟨true,403037109383⟩,⟨true,402707903808⟩⟩,
        ⟨⟨false,41075227816⟩,⟨false,41129932441⟩⟩, ⟨⟨true,4255006244⟩,⟨true,4247165368⟩⟩,
        ⟨⟨false,444617157⟩,⟨false,445667353⟩⟩, ⟨⟨true,47198967⟩,⟨true,47063317⟩⟩,
        ⟨⟨false,5030970⟩,⟨false,5048189⟩⟩, ⟨⟨true,544695⟩,⟨true,542467⟩⟩,
        ⟨⟨false,58891⟩,⟨false,59276⟩⟩, ⟨⟨true,6551⟩,⟨true,6375⟩⟩,
        ⟨⟨false,633⟩,⟨false,790⟩⟩, ⟨⟨true,159⟩,⟨true,12⟩⟩], [
        ⟨⟨false,4028037380888⟩,⟨false,4029235797795⟩⟩,
        ⟨⟨true,405168517960⟩,⟨true,404839384993⟩⟩,
        ⟨⟨false,41298374030⟩,⟨false,41353190589⟩⟩, ⟨⟨true,4278652132⟩,⟨true,4270786751⟩⟩,
        ⟨⟨false,447142356⟩,⟨false,448196532⟩⟩, ⟨⟨true,47471858⟩,⟨true,47335628⟩⟩,
        ⟨⟨false,5060564⟩,⟨false,5077857⟩⟩, ⟨⟨true,547942⟩,⟨true,545701⟩⟩,
        ⟨⟨false,59249⟩,⟨false,59634⟩⟩, ⟨⟨true,6591⟩,⟨true,6416⟩⟩,
        ⟨⟨false,639⟩,⟨false,795⟩⟩, ⟨⟨true,159⟩,⟨true,12⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4705873744412⟩,⟨false,4707217132525⟩⟩, [
        ⟨⟨false,4683675265136⟩,⟨false,4685032119914⟩⟩,
        ⟨⟨true,449242346865⟩,⟨true,448868359886⟩⟩,
        ⟨⟨false,44238119838⟩,⟨false,44298357443⟩⟩, ⟨⟨true,4473092289⟩,⟨true,4464695652⟩⟩,
        ⟨⟨false,459632613⟩,⟨false,460733693⟩⟩, ⟨⟨true,48243557⟩,⟨true,48103459⟩⟩,
        ⟨⟨false,5103255⟩,⟨false,5120876⟩⟩, ⟨⟨true,549791⟩,⟨true,547489⟩⟩,
        ⟨⟨false,59218⟩,⟨false,59655⟩⟩, ⟨⟨true,6600⟩,⟨true,6376⟩⟩,
        ⟨⟨false,617⟩,⟨false,822⟩⟩, ⟨⟨true,191⟩,⟨false,4⟩⟩], [
        ⟨⟨false,4705873744412⟩,⟨false,4707217132525⟩⟩,
        ⟨⟨true,451482775815⟩,⟨true,451108889534⟩⟩,
        ⟨⟨false,44468793391⟩,⟨false,44529147274⟩⟩, ⟨⟨true,4497260367⟩,⟨true,4488838475⟩⟩,
        ⟨⟨false,462194057⟩,⟨false,463299202⟩⟩, ⟨⟨true,48518984⟩,⟨true,48378297⟩⟩,
        ⟨⟨false,5133029⟩,⟨false,5150725⟩⟩, ⟨⟨true,553048⟩,⟨true,550733⟩⟩,
        ⟨⟨false,59577⟩,⟨false,60013⟩⟩, ⟨⟨true,6640⟩,⟨true,6417⟩⟩,
        ⟨⟨false,623⟩,⟨false,827⟩⟩, ⟨⟨true,191⟩,⟨false,4⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5188875673009⟩,⟨false,5190304106958⟩⟩, [
        ⟨⟨false,5165979907243⟩,⟨false,5167422809859⟩⟩,
        ⟨⟨true,475093127210⟩,⟨true,474689729099⟩⟩,
        ⟨⟨false,45629172575⟩,⟨false,45692386470⟩⟩, ⟨⟨true,4548726362⟩,⟨true,4540089923⟩⟩,
        ⟨⟨false,463742885⟩,⟨false,464861512⟩⟩, ⟨⟨true,48470127⟩,⟨true,48328784⟩⟩,
        ⟨⟨false,5115658⟩,⟨false,5133394⟩⟩, ⟨⟨true,550508⟩,⟨true,548152⟩⟩,
        ⟨⟨false,59232⟩,⟨false,59717⟩⟩, ⟨⟨true,6632⟩,⟨true,6360⟩⟩,
        ⟨⟨false,601⟩,⟨false,854⟩⟩, ⟨⟨true,223⟩,⟨false,20⟩⟩], [
        ⟨⟨false,5188875673009⟩,⟨false,5190304106958⟩⟩,
        ⟨⟨true,477371334199⟩,⟨true,476968051326⟩⟩,
        ⟨⟨false,45861906480⟩,⟨false,45925238103⟩⟩, ⟨⟨true,4573007605⟩,⟨true,4564345701⟩⟩,
        ⟨⟨false,466310552⟩,⟨false,467433264⟩⟩, ⟨⟨true,48745899⟩,⟨true,48603965⟩⟩,
        ⟨⟨false,5145451⟩,⟨false,5163263⟩⟩, ⟨⟨true,553765⟩,⟨true,551398⟩⟩,
        ⟨⟨false,59591⟩,⟨false,60075⟩⟩, ⟨⟨true,6672⟩,⟨true,6401⟩⟩,
        ⟨⟨false,607⟩,⟨false,859⟩⟩, ⟨⟨true,223⟩,⟨false,20⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5530200759005⟩,⟨false,5531676407947⟩⟩, [
        ⟨⟨false,5507045142785⟩,⟨false,5508535791207⟩⟩,
        ⟨⟨true,488327829185⟩,⟨true,487905037668⟩⟩,
        ⟨⟨false,46147394271⟩,⟨false,46212091769⟩⟩, ⟨⟨true,4569369439⟩,⟨true,4560644057⟩⟩,
        ⟨⟨false,464566873⟩,⟨false,465690360⟩⟩, ⟨⟨true,48503756⟩,⟨true,48362132⟩⟩,
        ⟨⟨false,5116998⟩,⟨false,5134793⟩⟩, ⟨⟨true,550588⟩,⟨true,548183⟩⟩,
        ⟨⟨false,59216⟩,⟨false,59749⟩⟩, ⟨⟨true,6664⟩,⟨true,6344⟩⟩,
        ⟨⟨false,585⟩,⟨false,886⟩⟩, ⟨⟨true,255⟩,⟨false,36⟩⟩], [
        ⟨⟨false,5530200759005⟩,⟨false,5531676407947⟩⟩,
        ⟨⟨true,490616336839⟩,⟨true,490193666178⟩⟩,
        ⟨⟨false,46380541348⟩,⟨false,46445356987⟩⟩, ⟨⟨true,4593667460⟩,⟨true,4584916562⟩⟩,
        ⟨⟨false,467135224⟩,⟨false,468262798⟩⟩, ⟨⟨true,48779555⟩,⟨true,48637341⟩⟩,
        ⟨⟨false,5146795⟩,⟨false,5164663⟩⟩, ⟨⟨true,553845⟩,⟨true,551429⟩⟩,
        ⟨⟨false,59575⟩,⟨false,60107⟩⟩, ⟨⟨true,6704⟩,⟨true,6385⟩⟩,
        ⟨⟨false,591⟩,⟨false,891⟩⟩, ⟨⟨true,255⟩,⟨false,36⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5769412720994⟩,⟨false,5770912440908⟩⟩, [
        ⟨⟨false,5746186400961⟩,⟨false,5747701350886⟩⟩,
        ⟨⟨true,494053530268⟩,⟨true,493617856585⟩⟩,
        ⟨⟨false,46288228813⟩,⟨false,46353564857⟩⟩, ⟨⟨true,4572964591⟩,⟨true,4564214409⟩⟩,
        ⟨⟨false,464659587⟩,⟨false,465783987⟩⟩, ⟨⟨true,48506264⟩,⟨true,48364572⟩⟩,
        ⟨⟨false,5117040⟩,⟨false,5134884⟩⟩, ⟨⟨true,550620⟩,⟨true,548167⟩⟩,
        ⟨⟨false,59200⟩,⟨false,59781⟩⟩, ⟨⟨true,6696⟩,⟨true,6328⟩⟩,
        ⟨⟨false,569⟩,⟨false,918⟩⟩, ⟨⟨true,287⟩,⟨false,52⟩⟩], [
        ⟨⟨false,5769412720994⟩,⟨false,5770912440908⟩⟩,
        ⟨⟨true,496343828972⟩,⟨true,495908277403⟩⟩,
        ⟨⟨false,46521422438⟩,⟨false,46586876715⟩⟩, ⟨⟨true,4597263850⟩,⟨true,4588488151⟩⟩,
        ⟨⟨false,467227971⟩,⟨false,468356458⟩⟩, ⟨⟨true,48782063⟩,⟨true,48639781⟩⟩,
        ⟨⟨false,5146837⟩,⟨false,5164754⟩⟩, ⟨⟨true,553877⟩,⟨true,551413⟩⟩,
        ⟨⟨false,59559⟩,⟨false,60139⟩⟩, ⟨⟨true,6736⟩,⟨true,6369⟩⟩,
        ⟨⟨false,575⟩,⟨false,923⟩⟩, ⟨⟨true,287⟩,⟨false,52⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,5935674689623⟩,⟨false,5937184879132⟩⟩, [
        ⟨⟨false,5912440089622⟩,⟨false,5913965563226⟩⟩,
        ⟨⟨true,495552333551⟩,⟨true,495108013419⟩⟩,
        ⟨⟨false,46304644049⟩,⟨false,46370160059⟩⟩, ⟨⟨true,4573168117⟩,⟨true,4564414623⟩⟩,
        ⟨⟨false,464662157⟩,⟨false,465786652⟩⟩, ⟨⟨true,48506327⟩,⟨true,48364586⟩⟩,
        ⟨⟨false,5117024⟩,⟨false,5134916⟩⟩, ⟨⟨true,550652⟩,⟨true,548151⟩⟩,
        ⟨⟨false,59184⟩,⟨false,59813⟩⟩, ⟨⟨true,6728⟩,⟨true,6312⟩⟩,
        ⟨⟨false,553⟩,⟨false,950⟩⟩, ⟨⟨true,319⟩,⟨false,68⟩⟩], [
        ⟨⟨false,5935674689623⟩,⟨false,5937184879132⟩⟩,
        ⟨⟨true,497842733203⟩,⟨true,497398535166⟩⟩,
        ⟨⟨false,46537838982⟩,⟨false,46603473229⟩⟩, ⟨⟨true,4597467394⟩,⟨true,4588688383⟩⟩,
        ⟨⟨false,467230541⟩,⟨false,468359123⟩⟩, ⟨⟨true,48782126⟩,⟨true,48639795⟩⟩,
        ⟨⟨false,5146821⟩,⟨false,5164786⟩⟩, ⟨⟨true,553909⟩,⟨true,551397⟩⟩,
        ⟨⟨false,59543⟩,⟨false,60171⟩⟩, ⟨⟨true,6768⟩,⟨true,6353⟩⟩,
        ⟨⟨false,559⟩,⟨false,955⟩⟩, ⟨⟨true,319⟩,⟨false,68⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,6050276161789⟩,⟨false,6051793525921⟩⟩, [
        ⟨⟨false,6027038414702⟩,⟨false,6028571090610⟩⟩,
        ⟨⟨true,494867230752⟩,⟨true,494417021243⟩⟩,
        ⟨⟨false,46310870544⟩,⟨false,46376466243⟩⟩, ⟨⟨true,4573104238⟩,⟨true,4564349529⟩⟩,
        ⟨⟨false,464662843⟩,⟨false,465787396⟩⟩, ⟨⟨true,48506340⟩,⟨true,48364551⟩⟩,
        ⟨⟨false,5117008⟩,⟨false,5134948⟩⟩, ⟨⟨true,550669⟩,⟨true,548120⟩⟩,
        ⟨⟨false,59168⟩,⟨false,59845⟩⟩, ⟨⟨true,6745⟩,⟨true,6281⟩⟩,
        ⟨⟨false,537⟩,⟨false,982⟩⟩, ⟨⟨true,336⟩,⟨false,99⟩⟩], [
        ⟨⟨false,6050276161789⟩,⟨false,6051793525921⟩⟩,
        ⟨⟨true,497157598024⟩,⟨true,496707510886⟩⟩,
        ⟨⟨false,46544065828⟩,⟨false,46609779768⟩⟩, ⟨⟨true,4597403510⟩,⟨true,4588623285⟩⟩,
        ⟨⟨false,467231227⟩,⟨false,468359867⟩⟩, ⟨⟨true,48782139⟩,⟨true,48639760⟩⟩,
        ⟨⟨false,5146805⟩,⟨false,5164818⟩⟩, ⟨⟨true,553926⟩,⟨true,551366⟩⟩,
        ⟨⟨false,59527⟩,⟨false,60203⟩⟩, ⟨⟨true,6785⟩,⟨true,6322⟩⟩,
        ⟨⟨false,543⟩,⟨false,987⟩⟩, ⟨⟨true,336⟩,⟨false,99⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6128614368555⟩,⟨false,6130139926783⟩⟩, [
        ⟨⟨false,6105358470229⟩,⟨false,6106899418033⟩⟩,
        ⟨⟨true,493219539692⟩,⟨true,492765253631⟩⟩,
        ⟨⟨false,46347008970⟩,⟨false,46412767438⟩⟩, ⟨⟨true,4572281331⟩,⟨true,4563520920⟩⟩,
        ⟨⟨false,464682195⟩,⟨false,465806955⟩⟩, ⟨⟨true,48505896⟩,⟨true,48364055⟩⟩,
        ⟨⟨false,5116998⟩,⟨false,5134986⟩⟩, ⟨⟨true,550685⟩,⟨true,548088⟩⟩,
        ⟨⟨false,59152⟩,⟨false,59877⟩⟩, ⟨⟨true,6761⟩,⟨true,6249⟩⟩,
        ⟨⟨false,521⟩,⟨false,1014⟩⟩, ⟨⟨true,352⟩,⟨false,131⟩⟩], [
        ⟨⟨false,6128614368555⟩,⟨false,6130139926783⟩⟩,
        ⟨⟨true,495509493505⟩,⟨true,495055330855⟩⟩,
        ⟨⟨false,46580213982⟩,⟨false,46646090694⟩⟩, ⟨⟨true,4596580368⟩,⟨true,4587794439⟩⟩,
        ⟨⟨false,467250584⟩,⟨false,468379434⟩⟩, ⟨⟨true,48781695⟩,⟨true,48639263⟩⟩,
        ⟨⟨false,5146795⟩,⟨false,5164856⟩⟩, ⟨⟨true,553942⟩,⟨true,551334⟩⟩,
        ⟨⟨false,59511⟩,⟨false,60235⟩⟩, ⟨⟨true,6801⟩,⟨true,6290⟩⟩,
        ⟨⟨false,527⟩,⟨false,1019⟩⟩, ⟨⟨true,352⟩,⟨false,131⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6181721437949⟩,⟨false,6183254797774⟩⟩, [
        ⟨⟨false,6158430226656⟩,⟨false,6159979066674⟩⟩,
        ⟨⟨true,491300287487⟩,⟨true,490843142100⟩⟩,
        ⟨⟨false,46417421680⟩,⟨false,46483375847⟩⟩, ⟨⟨true,4569661669⟩,⟨true,4560890575⟩⟩,
        ⟨⟨false,464780944⟩,⟨false,465906293⟩⟩, ⟨⟨true,48502148⟩,⟨true,48360234⟩⟩,
        ⟨⟨false,5117119⟩,⟨false,5135156⟩⟩, ⟨⟨true,550701⟩,⟨true,548056⟩⟩,
        ⟨⟨false,59136⟩,⟨false,59909⟩⟩, ⟨⟨true,6777⟩,⟨true,6217⟩⟩,
        ⟨⟨false,505⟩,⟨false,1046⟩⟩, ⟨⟨true,368⟩,⟨false,163⟩⟩], [
        ⟨⟨false,6181721437949⟩,⟨false,6183254797774⟩⟩,
        ⟨⟨true,493588927495⟩,⟨true,493131907185⟩⟩,
        ⟨⟨false,46650676237⟩,⟨false,46716748637⟩⟩, ⟨⟨true,4593958817⟩,⟨true,4585162199⟩⟩,
        ⟨⟨false,467349407⟩,⟨false,468478845⟩⟩, ⟨⟨true,48777944⟩,⟨true,48635438⟩⟩,
        ⟨⟨false,5146916⟩,⟨false,5165026⟩⟩, ⟨⟨true,553958⟩,⟨true,551302⟩⟩,
        ⟨⟨false,59495⟩,⟨false,60267⟩⟩, ⟨⟨true,6817⟩,⟨true,6258⟩⟩,
        ⟨⟨false,511⟩,⟨false,1051⟩⟩, ⟨⟨true,368⟩,⟨false,163⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6217426215135⟩,⟨false,6218966341651⟩⟩, [
        ⟨⟨false,6194087523170⟩,⟨false,6195643213673⟩⟩,
        ⟨⟨true,489469146087⟩,⟨true,489009972185⟩⟩,
        ⟨⟨false,46512137035⟩,⟨false,46578285873⟩⟩, ⟨⟨true,4564727284⟩,⟨true,4555941648⟩⟩,
        ⟨⟨false,465039799⟩,⟨false,466166182⟩⟩, ⟨⟨true,48488495⟩,⟨true,48346471⟩⟩,
        ⟨⟨false,5117820⟩,⟨false,5135912⟩⟩, ⟨⟨true,550686⟩,⟨true,547993⟩⟩,
        ⟨⟨false,59120⟩,⟨false,59941⟩⟩, ⟨⟨true,6793⟩,⟨true,6185⟩⟩,
        ⟨⟨false,489⟩,⟨false,1078⟩⟩, ⟨⟨true,384⟩,⟨false,195⟩⟩], [
        ⟨⟨false,6217426215135⟩,⟨false,6218966341651⟩⟩,
        ⟨⟨true,491755312594⟩,⟨true,491296265692⟩⟩,
        ⟨⟨false,46745521363⟩,⟨false,46811788444⟩⟩, ⟨⟨true,4589017579⟩,⟨true,4580206409⟩⟩,
        ⟨⟨false,467608626⟩,⟨false,468739101⟩⟩, ⟨⟨true,48764275⟩,⟨true,48621655⟩⟩,
        ⟨⟨false,5147620⟩,⟨false,5165782⟩⟩, ⟨⟨true,553943⟩,⟨true,551239⟩⟩,
        ⟨⟨false,59479⟩,⟨false,60299⟩⟩, ⟨⟨true,6833⟩,⟨true,6226⟩⟩,
        ⟨⟨false,495⟩,⟨false,1083⟩⟩, ⟨⟨true,384⟩,⟨false,195⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6241232717701⟩,⟨false,6242778377870⟩⟩, [
        ⟨⟨false,6217840966450⟩,⟨false,6219402259229⟩⟩,
        ⟨⟨true,487886955544⟩,⟨true,487426330184⟩⟩,
        ⟨⟨false,46617978685⟩,⟨false,46684303689⟩⟩, ⟨⟨true,4557616213⟩,⟨true,4548813666⟩⟩,
        ⟨⟨false,465519597⟩,⟨false,466647489⟩⟩, ⟨⟨true,48456008⟩,⟨true,48313811⟩⟩,
        ⟨⟨false,5120009⟩,⟨false,5138158⟩⟩, ⟨⟨true,550559⟩,⟨true,547817⟩⟩,
        ⟨⟨false,59106⟩,⟨false,59975⟩⟩, ⟨⟨true,6809⟩,⟨true,6153⟩⟩,
        ⟨⟨false,473⟩,⟨false,1110⟩⟩, ⟨⟨true,400⟩,⟨false,227⟩⟩], [
        ⟨⟨false,6241232717701⟩,⟨false,6242778377870⟩⟩,
        ⟨⟨true,490169557304⟩,⟨true,489709060764⟩⟩,
        ⟨⟨false,46851603549⟩,⟨false,46918046835⟩⟩, ⟨⟨true,4581890211⟩,⟨true,4573062117⟩⟩,
        ⟨⟨false,468089532⟩,⟨false,469221518⟩⟩, ⟨⟨true,48731713⟩,⟨true,48588920⟩⟩,
        ⟨⟨false,5149813⟩,⟨false,5168032⟩⟩, ⟨⟨true,553816⟩,⟨true,551063⟩⟩,
        ⟨⟨false,59465⟩,⟨false,60333⟩⟩, ⟨⟨true,6849⟩,⟨true,6194⟩⟩,
        ⟨⟨false,479⟩,⟨false,1115⟩⟩, ⟨⟨true,400⟩,⟨false,227⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6256974726341⟩,⟨false,6258524726249⟩⟩, [
        ⟨⟨false,6233530018029⟩,⟨false,6235095702208⟩⟩,
        ⟨⟨true,486601594620⟩,⟨true,486139915771⟩⟩,
        ⟨⟨false,46723585514⟩,⟨false,46790061376⟩⟩, ⟨⟨true,4548914305⟩,⟨true,4540094147⟩⟩,
        ⟨⟨false,466238684⟩,⟨false,467368468⟩⟩, ⟨⟨true,48396438⟩,⟨true,48254006⟩⟩,
        ⟨⟨false,5124938⟩,⟨false,5143153⟩⟩, ⟨⟨true,550170⟩,⟨true,547377⟩⟩,
        ⟨⟨false,59117⟩,⟨false,60034⟩⟩, ⟨⟨true,6825⟩,⟨true,6121⟩⟩,
        ⟨⟨false,457⟩,⟨false,1142⟩⟩, ⟨⟨true,416⟩,⟨false,259⟩⟩], [
        ⟨⟨false,6256974726341⟩,⟨false,6258524726249⟩⟩,
        ⟨⟨true,488879832719⟩,⟨true,488418284362⟩⟩,
        ⟨⟨false,46957570970⟩,⟨false,47024165203⟩⟩, ⟨⟨true,4573158420⟩,⟨true,4564312694⟩⟩,
        ⟨⟨false,468811103⟩,⟨false,469944986⟩⟩, ⟨⟨true,48671937⟩,⟨true,48528907⟩⟩,
        ⟨⟨false,5154759⟩,⟨false,5173045⟩⟩, ⟨⟨true,553426⟩,⟨true,550622⟩⟩,
        ⟨⟨false,59476⟩,⟨false,60392⟩⟩, ⟨⟨true,6865⟩,⟨true,6162⟩⟩,
        ⟨⟨false,463⟩,⟨false,1147⟩⟩, ⟨⟨true,416⟩,⟨false,259⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6267298060208⟩,⟨false,6268851355589⟩⟩, [
        ⟨⟨false,6243804443047⟩,⟨false,6245373458982⟩⟩,
        ⟨⟨true,485601812597⟩,⟨true,485139355212⟩⟩,
        ⟨⟨false,46821070862⟩,⟨false,46887671296⟩⟩, ⟨⟨true,4539389250⟩,⟨true,4530552060⟩⟩,
        ⟨⟨false,467171274⟩,⟨false,468303200⟩⟩, ⟨⟨true,48304962⟩,⟨true,48162233⟩⟩,
        ⟨⟨false,5133909⟩,⟨false,5152201⟩⟩, ⟨⟨true,549308⟩,⟨true,546462⟩⟩,
        ⟨⟨false,59180⟩,⟨false,60145⟩⟩, ⟨⟨true,6841⟩,⟨true,6089⟩⟩,
        ⟨⟨false,441⟩,⟨false,1174⟩⟩, ⟨⟨true,432⟩,⟨false,291⟩⟩], [
        ⟨⟨false,6267298060208⟩,⟨false,6268851355589⟩⟩,
        ⟨⟨true,487875271828⟩,⟨true,487412946158⟩⟩,
        ⟨⟨false,47055524207⟩,⟨false,47122243152⟩⟩, ⟨⟨true,4563587460⟩,⟨true,4554724667⟩⟩,
        ⟨⟨false,469748207⟩,⟨false,470884236⟩⟩, ⟨⟨true,48580015⟩,⟨true,48436688⟩⟩,
        ⟨⟨false,5163773⟩,⟨false,5182136⟩⟩, ⟨⟨true,552557⟩,⟨true,549704⟩⟩,
        ⟨⟨false,59539⟩,⟨false,60504⟩⟩, ⟨⟨true,6881⟩,⟨true,6130⟩⟩,
        ⟨⟨false,447⟩,⟨false,1179⟩⟩, ⟨⟨true,432⟩,⟨false,291⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6274011963425⟩,⟨false,6275567696513⟩⟩, [
        ⟨⟨false,6250475702997⟩,⟨false,6252047180458⟩⟩,
        ⟨⟨true,484849625628⟩,⟨true,484386595404⟩⟩,
        ⟨⟨false,46906010640⟩,⟨false,46972711168⟩⟩, ⟨⟨true,4529782790⟩,⟨true,4520929982⟩⟩,
        ⟨⟨false,468259412⟩,⟨false,469393618⟩⟩, ⟨⟨true,48181534⟩,⟨true,48038454⟩⟩,
        ⟨⟨false,5147912⟩,⟨false,5166293⟩⟩, ⟨⟨true,547735⟩,⟨true,544837⟩⟩,
        ⟨⟨false,59338⟩,⟨false,60352⟩⟩, ⟨⟨true,6844⟩,⟨true,6044⟩⟩,
        ⟨⟨false,425⟩,⟨false,1206⟩⟩, ⟨⟨true,448⟩,⟨false,323⟩⟩], [
        ⟨⟨false,6274011963425⟩,⟨false,6275567696513⟩⟩,
        ⟨⟨true,487118261900⟩,⟨true,486655364078⟩⟩,
        ⟨⟨false,47141010295⟩,⟨false,47207829507⟩⟩, ⟨⟨true,4553919023⟩,⟨true,4545040565⟩⟩,
        ⟨⟨false,470843385⟩,⟨false,471981705⟩⟩, ⟨⟨true,48455782⟩,⟨true,48312106⟩⟩,
        ⟨⟨false,5177867⟩,⟨false,5196320⟩⟩, ⟨⟨true,550975⟩,⟨true,548066⟩⟩,
        ⟨⟨false,59700⟩,⟨false,60713⟩⟩, ⟨⟨true,6884⟩,⟨true,6085⟩⟩,
        ⟨⟨false,431⟩,⟨false,1211⟩⟩, ⟨⟨true,448⟩,⟨false,323⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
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
    ⟨true, ⟨⟨false,5559157659720⟩,⟨false,5565865966775⟩⟩, [
        ⟨⟨false,5524237263989⟩,⟨false,5530951590833⟩⟩,
        ⟨⟨true,620519507008⟩,⟨true,619285535144⟩⟩,
        ⟨⟨false,69517371781⟩,⟨false,69710649539⟩⟩, ⟨⟨true,7841969050⟩,⟨true,7814005219⟩⟩,
        ⟨⟨false,879478640⟩,⟨false,883337714⟩⟩, ⟨⟨true,99631506⟩,⟨true,99115275⟩⟩,
        ⟨⟨false,11184351⟩,⟨false,11251935⟩⟩, ⟨⟨true,1272369⟩,⟨true,1263639⟩⟩,
        ⟨⟨false,142932⟩,⟨false,144074⟩⟩, ⟨⟨true,16349⟩,⟨true,16170⟩⟩,
        ⟨⟨false,1809⟩,⟨false,1879⟩⟩, ⟨⟨true,236⟩,⟨true,183⟩⟩], [
        ⟨⟨false,5559157659720⟩,⟨false,5565865966775⟩⟩,
        ⟨⟨true,624447168543⟩,⟨true,623210746100⟩⟩,
        ⟨⟨false,69959164055⟩,⟨false,70153074263⟩⟩, ⟨⟨true,7891870461⟩,⟨true,7863794632⟩⟩,
        ⟨⟨false,885097022⟩,⟨false,888973393⟩⟩, ⟨⟨true,100268784⟩,⟨true,99750072⟩⟩,
        ⟨⟨false,11256164⟩,⟨false,11324085⟩⟩, ⟨⟨true,1280553⟩,⟨true,1271770⟩⟩,
        ⟨⟨false,143854⟩,⟨false,145003⟩⟩, ⟨⟨true,16456⟩,⟨true,16277⟩⟩,
        ⟨⟨false,1822⟩,⟨false,1891⟩⟩, ⟨⟨true,238⟩,⟨true,184⟩⟩, ⟨⟨true,3⟩,⟨false,52⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,9058274958046⟩,⟨false,9068686216247⟩⟩, [
        ⟨⟨false,9006639079508⟩,⟨false,9017063570759⟩⟩,
        ⟨⟨true,961385929235⟩,⟨true,959500953131⟩⟩,
        ⟨⟨false,102814476367⟩,⟨false,103100164246⟩⟩,
        ⟨⟨true,11118463290⟩,⟨true,11078580430⟩⟩, ⟨⟨false,1200108157⟩,⟨false,1205423159⟩⟩,
        ⟨⟨true,131347836⟩,⟨true,130659825⟩⟩, ⟨⟨false,14293014⟩,⟨false,14380411⟩⟩,
        ⟨⟨true,1581489⟩,⟨true,1570482⟩⟩, ⟨⟨false,173252⟩,⟨false,174682⟩⟩,
        ⟨⟨true,19407⟩,⟨true,19152⟩⟩, ⟨⟨false,2083⟩,⟨false,2206⟩⟩, ⟨⟨true,292⟩,⟨true,186⟩⟩], [
        ⟨⟨false,9058274958046⟩,⟨false,9068686216247⟩⟩,
        ⟨⟨true,966953178739⟩,⟨true,965065026582⟩⟩,
        ⟨⟨false,103417230425⟩,⟨false,103703764910⟩⟩,
        ⟨⟨true,11184236113⟩,⟨true,11144205904⟩⟩, ⟨⟨false,1207287176⟩,⟨false,1212624388⟩⟩,
        ⟨⟨true,132139797⟩,⟨true,131448675⟩⟩, ⟨⟨false,14380059⟩,⟨false,14467872⟩⟩,
        ⟨⟨true,1591190⟩,⟨true,1580121⟩⟩, ⟨⟨false,174325⟩,⟨false,175761⟩⟩,
        ⟨⟨true,19527⟩,⟨true,19270⟩⟩, ⟨⟨false,2098⟩,⟨false,2220⟩⟩, ⟨⟨true,294⟩,⟨true,188⟩⟩,
        ⟨⟨true,19⟩,⟨false,84⟩⟩, ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,11241216184226⟩,⟨false,11253613628973⟩⟩, [
        ⟨⟨false,11182005153249⟩,⟨false,11194421376284⟩⟩,
        ⟨⟨true,1142718526551⟩,⟨true,1140496593302⟩⟩,
        ⟨⟨false,117911367894⟩,⟨false,118239722467⟩⟩,
        ⟨⟨true,12385603294⟩,⟨true,12340911777⟩⟩, ⟨⟨false,1305913009⟩,⟨false,1311737098⟩⟩,
        ⟨⟨true,140288881⟩,⟨true,139548990⟩⟩, ⟨⟨false,15041541⟩,⟨false,15134119⟩⟩,
        ⟨⟨true,1645182⟩,⟨true,1633643⟩⟩, ⟨⟨false,178574⟩,⟨false,180097⟩⟩,
        ⟨⟨true,19890⟩,⟨true,19580⟩⟩, ⟨⟨false,2096⟩,⟨false,2268⟩⟩, ⟨⟨true,324⟩,⟨true,170⟩⟩], [
        ⟨⟨false,11241216184226⟩,⟨false,11253613628973⟩⟩,
        ⟨⟨true,1148919337941⟩,⟨true,1146694070011⟩⟩,
        ⟨⟨false,118567212317⟩,⟨false,118896479913⟩⟩,
        ⟨⟨true,12455846655⟩,⟨true,12410997662⟩⟩, ⟨⟨false,1313467629⟩,⟨false,1319315179⟩⟩,
        ⟨⟨true,141112679⟩,⟨true,140369544⟩⟩, ⟨⟨false,15131267⟩,⟨false,15224274⟩⟩,
        ⟨⟨true,1655110⟩,⟨true,1643508⟩⟩, ⟨⟨false,179668⟩,⟨false,181195⟩⟩,
        ⟨⟨true,20011⟩,⟨true,19698⟩⟩, ⟨⟨false,2111⟩,⟨false,2282⟩⟩, ⟨⟨true,326⟩,⟨true,172⟩⟩,
        ⟨⟨true,35⟩,⟨false,116⟩⟩, ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,12590985697317⟩,⟨false,12604411066272⟩⟩, [
        ⟨⟨false,12528581904698⟩,⟨false,12542029581287⟩⟩,
        ⟨⟨true,1235297278319⟩,⟨true,1232903714207⟩⟩,
        ⟨⟨false,124276241903⟩,⟨false,124623530425⟩⟩,
        ⟨⟨true,12827412322⟩,⟨true,12780908628⟩⟩, ⟨⟨false,1336437198⟩,⟨false,1342422763⟩⟩,
        ⟨⟨true,142427533⟩,⟨true,141673826⟩⟩, ⟨⟨false,15189931⟩,⟨false,15283686⟩⟩,
        ⟨⟨true,1655693⟩,⟨true,1644023⟩⟩, ⟨⟨false,179280⟩,⟨false,180860⟩⟩,
        ⟨⟨true,19965⟩,⟨true,19607⟩⟩, ⟨⟨false,2080⟩,⟨false,2300⟩⟩, ⟨⟨true,356⟩,⟨true,154⟩⟩], [
        ⟨⟨false,12590985697317⟩,⟨false,12604411066272⟩⟩,
        ⟨⟨true,1241718811862⟩,⟨true,1239321904309⟩⟩,
        ⟨⟨false,124947398122⟩,⟨false,125295618195⟩⟩,
        ⟨⟨true,12898724142⟩,⟨true,12852060401⟩⟩, ⟨⟨false,1344066265⟩,⟨false,1350075561⟩⟩,
        ⟨⟨true,143256572⟩,⟨true,142499597⟩⟩, ⟨⟨false,15280021⟩,⟨false,15374210⟩⟩,
        ⟨⟨true,1665650⟩,⟨true,1653913⟩⟩, ⟨⟨false,180379⟩,⟨false,181960⟩⟩,
        ⟨⟨true,20086⟩,⟨true,19725⟩⟩, ⟨⟨false,2095⟩,⟨false,2314⟩⟩, ⟨⟨true,358⟩,⟨true,156⟩⟩,
        ⟨⟨true,51⟩,⟨false,148⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,13418187010763⟩,⟨false,13432119716736⟩⟩, [
        ⟨⟨false,13354569534868⟩,⟨false,13368526487174⟩⟩,
        ⟨⟨true,1279953809862⟩,⟨true,1277474071098⟩⟩,
        ⟨⟨false,126695870613⟩,⟨false,127051119670⟩⟩,
        ⟨⟨true,12960160666⟩,⟨true,12913037706⟩⟩, ⟨⟨false,1343693202⟩,⟨false,1349723233⟩⟩,
        ⟨⟨true,142831222⟩,⟨true,142074438⟩⟩, ⟨⟨false,15212149⟩,⟨false,15306137⟩⟩,
        ⟨⟨true,1656969⟩,⟨true,1645239⟩⟩, ⟨⟨false,179326⟩,⟨false,180956⟩⟩,
        ⟨⟨true,19997⟩,⟨true,19591⟩⟩, ⟨⟨false,2064⟩,⟨false,2332⟩⟩, ⟨⟨true,388⟩,⟨true,138⟩⟩], [
        ⟨⟨false,13418187010763⟩,⟨false,13432119716736⟩⟩,
        ⟨⟨true,1286441606497⟩,⟨true,1283958537127⟩⟩,
        ⟨⟨false,127370666457⟩,⟨false,127726851618⟩⟩,
        ⟨⟨true,13031673990⟩,⟨true,12984390435⟩⟩, ⟨⟨false,1351333424⟩,⟨false,1357387233⟩⟩,
        ⟨⟨true,143660887⟩,⟨true,142900830⟩⟩, ⟨⟨false,15302275⟩,⟨false,15396697⟩⟩,
        ⟨⟨true,1666928⟩,⟨true,1655132⟩⟩, ⟨⟨false,180426⟩,⟨false,182056⟩⟩,
        ⟨⟨true,20118⟩,⟨true,19709⟩⟩, ⟨⟨false,2079⟩,⟨false,2346⟩⟩, ⟨⟨true,390⟩,⟨true,140⟩⟩,
        ⟨⟨true,67⟩,⟨false,180⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,13920641630640⟩,⟨false,13934808055203⟩⟩, [
        ⟨⟨false,13856632300745⟩,⟨false,13870823885236⟩⟩,
        ⟨⟨true,1299683498631⟩,⟨true,1297160826611⟩⟩,
        ⟨⟨false,127476800570⟩,⟨false,127835142408⟩⟩,
        ⟨⟨true,12991661425⟩,⟨true,12944356581⟩⟩, ⟨⟨false,1344962156⟩,⟨false,1351002021⟩⟩,
        ⟨⟨true,142883649⟩,⟨true,142126329⟩⟩, ⟨⟨false,15214269⟩,⟨false,15308326⟩⟩,
        ⟨⟨true,1657083⟩,⟨true,1645303⟩⟩, ⟨⟨false,179310⟩,⟨false,180988⟩⟩,
        ⟨⟨true,20029⟩,⟨true,19575⟩⟩, ⟨⟨false,2048⟩,⟨false,2364⟩⟩, ⟨⟨true,420⟩,⟨true,122⟩⟩], [
        ⟨⟨false,13920641630640⟩,⟨false,13934808055203⟩⟩,
        ⟨⟨true,1306187003056⟩,⟨true,1303661007615⟩⟩,
        ⟨⟨false,128152233142⟩,⟨false,128511512029⟩⟩,
        ⟨⟨true,13063200884⟩,⟨true,13015735358⟩⟩, ⟨⟨false,1352603453⟩,⟨false,1358667099⟩⟩,
        ⟨⟨true,143713358⟩,⟨true,142952766⟩⟩, ⟨⟨false,15304396⟩,⟨false,15398889⟩⟩,
        ⟨⟨true,1667042⟩,⟨true,1655196⟩⟩, ⟨⟨false,180410⟩,⟨false,182088⟩⟩,
        ⟨⟨true,20150⟩,⟨true,19693⟩⟩, ⟨⟨false,2063⟩,⟨false,2378⟩⟩, ⟨⟨true,422⟩,⟨true,124⟩⟩,
        ⟨⟨true,83⟩,⟨false,212⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,14223135445272⟩,⟨false,14237397779622⟩⟩, [
        ⟨⟨false,14159033069683⟩,⟨false,14173320907204⟩⟩,
        ⟨⟨true,1307077234865⟩,⟨true,1304533080010⟩⟩,
        ⟨⟨false,127661996095⟩,⟨false,128021379964⟩⟩,
        ⟨⟨true,12996479048⟩,⟨true,12949133765⟩⟩, ⟨⟨false,1345088220⟩,⟨false,1351129558⟩⟩,
        ⟨⟨true,142887109⟩,⟨true,142129703⟩⟩, ⟨⟨false,15214337⟩,⟨false,15308445⟩⟩,
        ⟨⟨true,1657115⟩,⟨true,1645287⟩⟩, ⟨⟨false,179294⟩,⟨false,181020⟩⟩,
        ⟨⟨true,20061⟩,⟨true,19559⟩⟩, ⟨⟨false,2032⟩,⟨false,2396⟩⟩, ⟨⟨true,452⟩,⟨true,106⟩⟩], [
        ⟨⟨false,14223135445272⟩,⟨false,14237397779622⟩⟩,
        ⟨⟨true,1313583137545⟩,⟨true,1311035660990⟩⟩,
        ⟨⟨false,128337492002⟩,⟨false,128697813072⟩⟩,
        ⟨⟨true,13068020220⟩,⟨true,13020514244⟩⟩, ⟨⟨false,1352729565⟩,⟨false,1358794682⟩⟩,
        ⟨⟨true,143716819⟩,⟨true,142956142⟩⟩, ⟨⟨false,15304464⟩,⟨false,15399008⟩⟩,
        ⟨⟨true,1667074⟩,⟨true,1655180⟩⟩, ⟨⟨false,180394⟩,⟨false,182120⟩⟩,
        ⟨⟨true,20182⟩,⟨true,19677⟩⟩, ⟨⟨false,2047⟩,⟨false,2410⟩⟩, ⟨⟨true,454⟩,⟨true,108⟩⟩,
        ⟨⟨true,99⟩,⟨false,244⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,14403632524542⟩,⟨false,14417925371492⟩⟩, [
        ⟨⟨false,14339520324802⟩,⟨false,14353838745616⟩⟩,
        ⟨⟨true,1308796097752⟩,⟨true,1306240943986⟩⟩,
        ⟨⟨false,127681454863⟩,⟨false,128041074834⟩⟩,
        ⟨⟨true,12996727393⟩,⟨true,12949377673⟩⟩, ⟨⟨false,1345091432⟩,⟨false,1351132884⟩⟩,
        ⟨⟨true,142887182⟩,⟨true,142129728⟩⟩, ⟨⟨false,15214321⟩,⟨false,15308477⟩⟩,
        ⟨⟨true,1657147⟩,⟨true,1645271⟩⟩, ⟨⟨false,179278⟩,⟨false,181052⟩⟩,
        ⟨⟨true,20093⟩,⟨true,19543⟩⟩, ⟨⟨false,2016⟩,⟨false,2428⟩⟩, ⟨⟨true,484⟩,⟨true,90⟩⟩], [
        ⟨⟨false,14403632524542⟩,⟨false,14417925371492⟩⟩,
        ⟨⟨true,1315302123493⟩,⟨true,1312743648037⟩⟩,
        ⟨⟨false,128356952400⟩,⟨false,128717509581⟩⟩,
        ⟨⟨true,13068268589⟩,⟨true,13020758175⟩⟩, ⟨⟨false,1352732777⟩,⟨false,1358798008⟩⟩,
        ⟨⟨true,143716892⟩,⟨true,142956167⟩⟩, ⟨⟨false,15304448⟩,⟨false,15399040⟩⟩,
        ⟨⟨true,1667106⟩,⟨true,1655164⟩⟩, ⟨⟨false,180378⟩,⟨false,182152⟩⟩,
        ⟨⟨true,20214⟩,⟨true,19661⟩⟩, ⟨⟨false,2031⟩,⟨false,2442⟩⟩, ⟨⟨true,486⟩,⟨true,92⟩⟩,
        ⟨⟨true,115⟩,⟨false,276⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,14510372670568⟩,⟨false,14524682561972⟩⟩, [
        ⟨⟨false,14446257846279⟩,⟨false,14460593339633⟩⟩,
        ⟨⟨true,1308211097492⟩,⟨true,1305649645248⟩⟩,
        ⟨⟨false,127686637045⟩,⟨false,128046334444⟩⟩,
        ⟨⟨true,12996675781⟩,⟨true,12949324929⟩⟩, ⟨⟨false,1345091966⟩,⟨false,1351133476⟩⟩,
        ⟨⟨true,142887195⟩,⟨true,142129693⟩⟩, ⟨⟨false,15214305⟩,⟨false,15308509⟩⟩,
        ⟨⟨true,1657164⟩,⟨true,1645240⟩⟩, ⟨⟨false,179262⟩,⟨false,181084⟩⟩,
        ⟨⟨true,20110⟩,⟨true,19512⟩⟩, ⟨⟨false,2000⟩,⟨false,2460⟩⟩, ⟨⟨true,501⟩,⟨true,59⟩⟩], [
        ⟨⟨false,14510372670568⟩,⟨false,14524682561972⟩⟩,
        ⟨⟨true,1314717097023⟩,⟨true,1312152323330⟩⟩,
        ⟨⟨false,128362134863⟩,⟨false,128722769470⟩⟩,
        ⟨⟨true,13068216973⟩,⟨true,13020705428⟩⟩, ⟨⟨false,1352733311⟩,⟨false,1358798601⟩⟩,
        ⟨⟨true,143716905⟩,⟨true,142956132⟩⟩, ⟨⟨false,15304432⟩,⟨false,15399072⟩⟩,
        ⟨⟨true,1667123⟩,⟨true,1655133⟩⟩, ⟨⟨false,180362⟩,⟨false,182184⟩⟩,
        ⟨⟨true,20231⟩,⟨true,19630⟩⟩, ⟨⟨false,2015⟩,⟨false,2474⟩⟩, ⟨⟨true,503⟩,⟨true,61⟩⟩,
        ⟨⟨true,131⟩,⟨false,308⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,14572930689180⟩,⟨false,14587260488417⟩⟩, [
        ⟨⟨false,14508801974553⟩,⟨false,14523157448320⟩⟩,
        ⟨⟨true,1306924880906⟩,⟨true,1304359294393⟩⟩,
        ⟨⟨false,127714262071⟩,⟨false,128074118472⟩⟩,
        ⟨⟨true,12996058584⟩,⟨true,12948702462⟩⟩, ⟨⟨false,1345106225⟩,⟨false,1351147932⟩⟩,
        ⟨⟨true,142886879⟩,⟨true,142129324⟩⟩, ⟨⟨false,15214292⟩,⟨false,15308544⟩⟩,
        ⟨⟨true,1657180⟩,⟨true,1645208⟩⟩, ⟨⟨false,179246⟩,⟨false,181116⟩⟩,
        ⟨⟨true,20126⟩,⟨true,19480⟩⟩, ⟨⟨false,1984⟩,⟨false,2492⟩⟩, ⟨⟨true,517⟩,⟨true,27⟩⟩], [
        ⟨⟨false,14572930689180⟩,⟨false,14587260488417⟩⟩,
        ⟨⟨true,1313430570059⟩,⟨true,1310861662939⟩⟩,
        ⟨⟨false,128389767071⟩,⟨false,128750560677⟩⟩,
        ⟨⟨true,13067599604⟩,⟨true,13020082788⟩⟩, ⟨⟨false,1352747575⟩,⟨false,1358813059⟩⟩,
        ⟨⟨true,143716589⟩,⟨true,142955762⟩⟩, ⟨⟨false,15304419⟩,⟨false,15399107⟩⟩,
        ⟨⟨true,1667139⟩,⟨true,1655101⟩⟩, ⟨⟨false,180346⟩,⟨false,182216⟩⟩,
        ⟨⟨true,20247⟩,⟨true,19598⟩⟩, ⟨⟨false,1999⟩,⟨false,2506⟩⟩, ⟨⟨true,519⟩,⟨true,29⟩⟩,
        ⟨⟨true,147⟩,⟨false,340⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,14609269542545⟩,⟨false,14623616834011⟩⟩, [
        ⟨⟨false,14545117211441⟩,⟨false,14559490250789⟩⟩,
        ⟨⟨true,1305627278922⟩,⟨true,1303058861006⟩⟩,
        ⟨⟨false,127761313362⟩,⟨false,128121354056⟩⟩,
        ⟨⟨true,12994327660⟩,⟨true,12946961929⟩⟩, ⟨⟨false,1345170768⟩,⟨false,1351212984⟩⟩,
        ⟨⟨true,142884465⟩,⟨true,142126840⟩⟩, ⟨⟨false,15214360⟩,⟨false,15308660⟩⟩,
        ⟨⟨true,1657196⟩,⟨true,1645176⟩⟩, ⟨⟨false,179230⟩,⟨false,181148⟩⟩,
        ⟨⟨true,20142⟩,⟨true,19448⟩⟩, ⟨⟨false,1968⟩,⟨false,2524⟩⟩, ⟨⟨true,533⟩,⟨false,5⟩⟩], [
        ⟨⟨false,14609269542545⟩,⟨false,14623616834011⟩⟩,
        ⟨⟨true,1312132099344⟩,⟨true,1309560361948⟩⟩,
        ⟨⟨false,128436850770⟩,⟨false,128797828676⟩⟩,
        ⟨⟨true,13065867456⟩,⟨true,13018341026⟩⟩, ⟨⟨false,1352812168⟩,⟨false,1358878158⟩⟩,
        ⟨⟨true,143714173⟩,⟨true,142953273⟩⟩, ⟨⟨false,15304487⟩,⟨false,15399223⟩⟩,
        ⟨⟨true,1667155⟩,⟨true,1655069⟩⟩, ⟨⟨false,180330⟩,⟨false,182248⟩⟩,
        ⟨⟨true,20263⟩,⟨true,19566⟩⟩, ⟨⟨false,1983⟩,⟨false,2538⟩⟩, ⟨⟨true,535⟩,⟨false,3⟩⟩,
        ⟨⟨true,163⟩,⟨false,372⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,14630191026943⟩,⟨false,14644551898279⟩⟩, [
        ⟨⟨false,14566011255888⟩,⟨false,14580397931778⟩⟩,
        ⟨⟨true,1304562099018⟩,⟨true,1301991698056⟩⟩,
        ⟨⟨false,127816012250⟩,⟨false,128176227743⟩⟩,
        ⟨⟨true,12991498149⟩,⟨true,12944119754⟩⟩, ⟨⟨false,1345318175⟩,⟨false,1351361271⟩⟩,
        ⟨⟨true,142876752⟩,⟨true,142119026⟩⟩, ⟨⟨false,15214745⟩,⟨false,15309096⟩⟩,
        ⟨⟨true,1657199⟩,⟨true,1645130⟩⟩, ⟨⟨false,179214⟩,⟨false,181180⟩⟩,
        ⟨⟨true,20158⟩,⟨true,19416⟩⟩, ⟨⟨false,1952⟩,⟨false,2556⟩⟩, ⟨⟨true,549⟩,⟨false,37⟩⟩], [
        ⟨⟨false,14630191026943⟩,⟨false,14644551898279⟩⟩,
        ⟨⟨true,1311065500059⟩,⟨true,1308491780600⟩⟩,
        ⟨⟨false,128491623611⟩,⟨false,128852776362⟩⟩,
        ⟨⟨true,13063034067⟩,⟨true,13015494964⟩⟩, ⟨⟨false,1352959780⟩,⟨false,1359026650⟩⟩,
        ⟨⟨true,143706450⟩,⟨true,142945449⟩⟩, ⟨⟨false,15304872⟩,⟨false,15399659⟩⟩,
        ⟨⟨true,1667158⟩,⟨true,1655023⟩⟩, ⟨⟨false,180314⟩,⟨false,182280⟩⟩,
        ⟨⟨true,20279⟩,⟨true,19534⟩⟩, ⟨⟨false,1967⟩,⟨false,2570⟩⟩, ⟨⟨true,551⟩,⟨false,35⟩⟩,
        ⟨⟨true,179⟩,⟨false,404⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,14642129445730⟩,⟨false,14656500123311⟩⟩, [
        ⟨⟨false,14577923287517⟩,⟨false,14592319806647⟩⟩,
        ⟨⟨true,1303772228580⟩,⟨true,1301200407813⟩⟩,
        ⟨⟨false,127868614912⟩,⟨false,128228981223⟩⟩,
        ⟨⟨true,12987979614⟩,⟨true,12940587352⟩⟩, ⟨⟨false,1345554545⟩,⟨false,1351598846⟩⟩,
        ⟨⟨true,142860828⟩,⟨true,142102957⟩⟩, ⟨⟨false,15215801⟩,⟨false,15310207⟩⟩,
        ⟨⟨true,1657150⟩,⟨true,1645032⟩⟩, ⟨⟨false,179198⟩,⟨false,181212⟩⟩,
        ⟨⟨true,20174⟩,⟨true,19384⟩⟩, ⟨⟨false,1936⟩,⟨false,2588⟩⟩, ⟨⟨true,565⟩,⟨false,69⟩⟩], [
        ⟨⟨false,14642129445730⟩,⟨false,14656500123311⟩⟩,
        ⟨⟨true,1310273864568⟩,⟨true,1307698725947⟩⟩,
        ⟨⟨false,128544344846⟩,⟨false,128905648511⟩⟩,
        ⟨⟨true,13059507532⟩,⟨true,13011954548⟩⟩, ⟨⟨false,1353196690⟩,⟨false,1359264768⟩⟩,
        ⟨⟨true,143690487⟩,⟨true,142929344⟩⟩, ⟨⟨false,15305930⟩,⟨false,15400775⟩⟩,
        ⟨⟨true,1667108⟩,⟨true,1654925⟩⟩, ⟨⟨false,180298⟩,⟨false,182312⟩⟩,
        ⟨⟨true,20295⟩,⟨true,19502⟩⟩, ⟨⟨false,1951⟩,⟨false,2602⟩⟩, ⟨⟨true,567⟩,⟨false,67⟩⟩,
        ⟨⟨true,195⟩,⟨false,436⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,14648881472599⟩,⟨false,14663258890804⟩⟩, [
        ⟨⟨false,14584652701711⟩,⟨false,14599055982063⟩⟩,
        ⟨⟨true,1303222321800⟩,⟨true,1300649489389⟩⟩,
        ⟨⟨false,127913681761⟩,⟨false,128274170758⟩⟩,
        ⟨⟨true,12984275509⟩,⟨true,12936869701⟩⟩, ⟨⟨false,1345859872⟩,⟨false,1351905592⟩⟩,
        ⟨⟨true,142835607⟩,⟨true,142077552⟩⟩, ⟨⟨false,15217870⟩,⟨false,15312337⟩⟩,
        ⟨⟨true,1656999⟩,⟨true,1644832⟩⟩, ⟨⟨false,179188⟩,⟨false,181250⟩⟩,
        ⟨⟨true,20190⟩,⟨true,19352⟩⟩, ⟨⟨false,1920⟩,⟨false,2620⟩⟩, ⟨⟨true,581⟩,⟨false,101⟩⟩], [
        ⟨⟨false,14648881472599⟩,⟨false,14663258890804⟩⟩,
        ⟨⟨true,1309722099151⟩,⟨true,1307145948951⟩⟩,
        ⟨⟨false,128589564901⟩,⟨false,128950991396⟩⟩,
        ⟨⟨true,13055790758⟩,⟨true,13008224208⟩⟩, ⟨⟨false,1353503066⟩,⟨false,1359572567⟩⟩,
        ⟨⟨true,143665180⟩,⟨true,142903852⟩⟩, ⟨⟨false,15308007⟩,⟨false,15402913⟩⟩,
        ⟨⟨true,1666956⟩,⟨true,1654725⟩⟩, ⟨⟨false,180288⟩,⟨false,182350⟩⟩,
        ⟨⟨true,20311⟩,⟨true,19470⟩⟩, ⟨⟨false,1935⟩,⟨false,2634⟩⟩, ⟨⟨true,583⟩,⟨false,99⟩⟩,
        ⟨⟨true,211⟩,⟨false,468⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,14652666373830⟩,⟨false,14667048257520⟩⟩, [
        ⟨⟨false,14588419698019⟩,⟨false,14602827453124⟩⟩,
        ⟨⟨true,1302856153016⟩,⟨true,1300282613102⟩⟩,
        ⟨⟨false,127949348874⟩,⟨false,128309933965⟩⟩,
        ⟨⟨true,12980794165⟩,⟨true,12933376087⟩⟩, ⟨⟨false,1346200374⟩,⟨false,1352247599⟩⟩,
        ⟨⟨true,142802253⟩,⟨true,142043980⟩⟩, ⟨⟨false,15221126⟩,⟨false,15315658⟩⟩,
        ⟨⟨true,1656700⟩,⟨true,1644484⟩⟩, ⟨⟨false,179196⟩,⟨false,181306⟩⟩,
        ⟨⟨true,20206⟩,⟨true,19320⟩⟩, ⟨⟨false,1904⟩,⟨false,2652⟩⟩, ⟨⟨true,597⟩,⟨false,133⟩⟩], [
        ⟨⟨false,14652666373830⟩,⟨false,14667048257520⟩⟩,
        ⟨⟨true,1309354182665⟩,⟨true,1306777324512⟩⟩,
        ⟨⟨false,128625402959⟩,⟨false,128986925730⟩⟩,
        ⟨⟨true,13052292661⟩,⟨true,13004713805⟩⟩, ⟨⟨false,1353845214⟩,⟨false,1359916222⟩⟩,
        ⟨⟨true,143631664⟩,⟨true,142870117⟩⟩, ⟨⟨false,15311277⟩,⟨false,15406251⟩⟩,
        ⟨⟨true,1666656⟩,⟨true,1654374⟩⟩, ⟨⟨false,180296⟩,⟨false,182406⟩⟩,
        ⟨⟨true,20327⟩,⟨true,19438⟩⟩, ⟨⟨false,1919⟩,⟨false,2666⟩⟩, ⟨⟨true,599⟩,⟨false,131⟩⟩,
        ⟨⟨true,227⟩,⟨false,500⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,14654769222276⟩,⟨false,14669153978296⟩⟩, [
        ⟨⟨false,14590509177347⟩,⟨false,14604919807164⟩⟩,
        ⟨⟨true,1302620521368⟩,⟨true,1300046497174⟩⟩,
        ⟨⟨false,127975962547⟩,⟨false,128336620774⟩⟩,
        ⟨⟨true,12977783603⟩,⟨true,12930355038⟩⟩, ⟨⟨false,1346541450⟩,⟨false,1352590148⟩⟩,
        ⟨⟨true,142763569⟩,⟨true,142005059⟩⟩, ⟨⟨false,15225501⟩,⟨false,15320108⟩⟩,
        ⟨⟨true,1656224⟩,⟨true,1643956⟩⟩, ⟨⟨false,179229⟩,⟨false,181387⟩⟩,
        ⟨⟨true,20222⟩,⟨true,19288⟩⟩, ⟨⟨false,1888⟩,⟨false,2684⟩⟩, ⟨⟨true,613⟩,⟨false,165⟩⟩], [
        ⟨⟨false,14654769222276⟩,⟨false,14669153978296⟩⟩,
        ⟨⟨true,1309117038652⟩,⟨true,1306539695423⟩⟩,
        ⟨⟨false,128652187984⟩,⟨false,129013784102⟩⟩,
        ⟨⟨true,13049262652⟩,⟨true,13001673272⟩⟩, ⟨⟨false,1354188498⟩,⟨false,1360260987⟩⟩,
        ⟨⟨true,143592731⟩,⟨true,142830943⟩⟩, ⟨⟨false,15315681⟩,⟨false,15410728⟩⟩,
        ⟨⟨true,1666176⟩,⟨true,1653843⟩⟩, ⟨⟨false,180329⟩,⟨false,182488⟩⟩,
        ⟨⟨true,20343⟩,⟨true,19406⟩⟩, ⟨⟨false,1903⟩,⟨false,2698⟩⟩, ⟨⟨true,615⟩,⟨false,163⟩⟩,
        ⟨⟨true,243⟩,⟨false,532⟩⟩, ⟨⟨true,385⟩,⟨false,383⟩⟩, ⟨⟨true,256⟩,⟨false,512⟩⟩]⟩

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
        (hz : (⟨⟨true,490853405257⟩,⟨true,481036337152⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,490853405257⟩,⟨true,481036337152⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z31B0
