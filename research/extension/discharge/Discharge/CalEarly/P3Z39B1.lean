import Discharge.CalEarly.P3Z39D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z39B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z39D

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

private def midA : Iv := ⟨⟨false,22495410556511⟩,⟨false,22497448477715⟩⟩
private def halfA : Iv := ⟨⟨false,4009224100763⟩,⟨false,4009287290137⟩⟩
private def midB : Iv := ⟨⟨false,30638344942845⟩,⟨false,30639395498134⟩⟩
private def halfB : Iv := ⟨⟨false,4132659730282⟩,⟨false,4133710285571⟩⟩
private def midDiff : Iv := ⟨⟨true,8142934386336⟩,⟨true,8141947020416⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4135814205845⟩,⟨true,4135761820603⟩⟩,
    ⟨⟨false,131962382807⟩,⟨false,131963305576⟩⟩, ⟨⟨false,1171304621⟩,⟨false,1171395446⟩⟩,
    ⟨⟨true,13623676⟩,⟨true,13623551⟩⟩, ⟨⟨true,1039770⟩,⟨true,1039678⟩⟩,
    ⟨⟨false,10962⟩,⟨false,10966⟩⟩, ⟨⟨false,1344⟩,⟨false,1347⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4135760542790⟩,⟨false,4135815519570⟩⟩,
    ⟨⟨false,131422180734⟩,⟨false,131458180067⟩⟩, ⟨⟨false,1448453513⟩,⟨false,1449121971⟩⟩,
    ⟨⟨true,12289809⟩,⟨true,12277335⟩⟩, ⟨⟨true,1293358⟩,⟨true,1292102⟩⟩,
    ⟨⟨false,5400⟩,⟨false,5422⟩⟩, ⟨⟨false,1974⟩,⟨false,1982⟩⟩, ⟨⟨false,21⟩,⟨false,25⟩⟩,
    ⟨⟨true,5⟩,⟨true,2⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1791308338832⟩,⟨false,1791895337327⟩⟩, [
        ⟨⟨false,1780068908644⟩,⟨false,1780661211959⟩⟩,
        ⟨⟨true,199652910418⟩,⟨true,199494846989⟩⟩,
        ⟨⟨false,22388419878⟩,⟨false,22416676089⟩⟩, ⟨⟨true,2520363219⟩,⟨true,2515979965⟩⟩,
        ⟨⟨false,283124226⟩,⟨false,283756371⟩⟩, ⟨⟨true,31989845⟩,⟨true,31902606⟩⟩,
        ⟨⟨false,3599531⟩,⟨false,3611243⟩⟩, ⟨⟨true,408212⟩,⟨true,406643⟩⟩,
        ⟨⟨false,45986⟩,⟨false,46218⟩⟩, ⟨⟨true,5257⟩,⟨true,5186⟩⟩,
        ⟨⟨false,566⟩,⟨false,619⟩⟩, ⟨⟨true,92⟩,⟨true,41⟩⟩], [
        ⟨⟨false,1791308338832⟩,⟨false,1791895337327⟩⟩,
        ⟨⟨true,200916002905⟩,⟨true,200757928849⟩⟩,
        ⟨⟨false,22530556130⟩,⟨false,22558883262⟩⟩, ⟨⟨true,2536395363⟩,⟨true,2531996104⟩⟩,
        ⟨⟨false,284931333⟩,⟨false,285566197⟩⟩, ⟨⟨true,32194423⟩,⟨true,32106766⟩⟩,
        ⟨⟨false,3622624⟩,⟨false,3634396⟩⟩, ⟨⟨true,410834⟩,⟨true,409259⟩⟩,
        ⟨⟨false,46282⟩,⟨false,46512⟩⟩, ⟨⟨true,5291⟩,⟨true,5220⟩⟩,
        ⟨⟨false,571⟩,⟨false,623⟩⟩, ⟨⟨true,93⟩,⟨true,42⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3099073292136⟩,⟨false,3100039226632⟩⟩, [
        ⟨⟨false,3081607946591⟩,⟨false,3082583061072⟩⟩,
        ⟨⟨true,326729953307⟩,⟨true,326467568417⟩⟩,
        ⟨⟨false,34798043194⟩,⟨false,34843206546⟩⟩, ⟨⟨true,3737740245⟩,⟨true,3731028086⟩⟩,
        ⟨⟨false,402304726⟩,⟨false,403233010⟩⟩, ⟨⟨true,43736462⟩,⟨true,43613281⟩⟩,
        ⟨⟨false,4752205⟩,⟨false,4768169⟩⟩, ⟨⟨true,522366⟩,⟨true,520279⟩⟩,
        ⟨⟨false,57190⟩,⟨false,57518⟩⟩, ⟨⟨true,6399⟩,⟨true,6273⟩⟩,
        ⟨⟨false,652⟩,⟨false,756⟩⟩, ⟨⟨true,128⟩,⟨true,28⟩⟩], [
        ⟨⟨false,3099073292136⟩,⟨false,3100039226632⟩⟩,
        ⟨⟨true,328602599790⟩,⟨true,328340245309⟩⟩,
        ⟨⟨false,34999973300⟩,⟨false,35045237532⟩⟩, ⟨⟨true,3759654146⟩,⟨true,3752919621⟩⟩,
        ⟨⟨false,404690156⟩,⟨false,405622133⟩⟩, ⟨⟨true,43998191⟩,⟨true,43874465⟩⟩,
        ⟨⟨false,4780928⟩,⟨false,4796972⟩⟩, ⟨⟨true,525550⟩,⟨true,523452⟩⟩,
        ⟨⟨false,57540⟩,⟨false,57869⟩⟩, ⟨⟨true,6438⟩,⟨true,6312⟩⟩,
        ⟨⟨false,658⟩,⟨false,760⟩⟩, ⟨⟨true,129⟩,⟨true,29⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,4045926083473⟩,⟨false,4047130502833⟩⟩, [
        ⟨⟨false,4025195065425⟩,⟨false,4026411317105⟩⟩,
        ⟨⟨true,405088556093⟩,⟨true,404757635421⟩⟩,
        ⟨⟨false,41310428982⟩,⟨false,41365448037⟩⟩, ⟨⟨true,4282003004⟩,⟨true,4274112528⟩⟩,
        ⟨⟨false,447706233⟩,⟨false,448763687⟩⟩, ⟨⟨true,47554710⟩,⟨true,47418037⟩⟩,
        ⟨⟨false,5071798⟩,⟨false,5089152⟩⟩, ⟨⟨true,549427⟩,⟨true,547173⟩⟩,
        ⟨⟨false,59438⟩,⟨false,59824⟩⟩, ⟨⟨true,6616⟩,⟨true,6439⟩⟩,
        ⟨⟨false,644⟩,⟨false,797⟩⟩, ⟨⟨true,160⟩,⟨true,12⟩⟩], [
        ⟨⟨false,4045926083473⟩,⟨false,4047130502833⟩⟩,
        ⟨⟨true,407233495280⟩,⟨true,406902646954⟩⟩,
        ⟨⟨false,41535126255⟩,⟨false,41590258078⟩⟩, ⟨⟨true,4305827192⟩,⟨true,4297912027⟩⟩,
        ⟨⟨false,450251933⟩,⟨false,451313391⟩⟩, ⟨⟨true,47829970⟩,⟨true,47692713⟩⟩,
        ⟨⟨false,5101657⟩,⟨false,5119099⟩⟩, ⟨⟨true,552707⟩,⟨true,550444⟩⟩,
        ⟨⟨false,59795⟩,⟨false,60184⟩⟩, ⟨⟨true,6656⟩,⟨true,6481⟩⟩,
        ⟨⟨false,650⟩,⟨false,801⟩⟩, ⟨⟨true,161⟩,⟨true,13⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4725800430478⟩,⟨false,4727150363731⟩⟩, [
        ⟨⟨false,4703476449175⟩,⟨false,4704839913996⟩⟩,
        ⟨⟨true,451471158813⟩,⟨true,451095288081⟩⟩,
        ⟨⟨false,44488090734⟩,⟨false,44548667538⟩⟩, ⟨⟨true,4501287463⟩,⟨true,4492838303⟩⟩,
        ⟨⟨false,462816545⟩,⟨false,463925185⟩⟩, ⟨⟨true,48606749⟩,⟨true,48465599⟩⟩,
        ⟨⟨false,5144658⟩,⟨false,5162418⟩⟩, ⟨⟨true,554566⟩,⟨true,552239⟩⟩,
        ⟨⟨false,59770⟩,⟨false,60207⟩⟩, ⟨⟨true,6665⟩,⟨true,6440⟩⟩,
        ⟨⟨false,628⟩,⟨false,829⟩⟩, ⟨⟨true,192⟩,⟨false,4⟩⟩], [
        ⟨⟨false,4725800430478⟩,⟨false,4727150363731⟩⟩,
        ⟨⟨true,453725717726⟩,⟨true,453349947534⟩⟩,
        ⟨⟨false,44720362899⟩,⟨false,44781056856⟩⟩, ⟨⟨true,4525637560⟩,⟨true,4517162967⟩⟩,
        ⟨⟨false,465398780⟩,⟨false,466511511⟩⟩, ⟨⟨true,48884566⟩,⟨true,48742826⟩⟩,
        ⟨⟨false,5174697⟩,⟨false,5192545⟩⟩, ⟨⟨true,557858⟩,⟨true,555522⟩⟩,
        ⟨⟨false,60127⟩,⟨false,60568⟩⟩, ⟨⟨true,6705⟩,⟨true,6482⟩⟩,
        ⟨⟨false,634⟩,⟨false,833⟩⟩, ⟨⟨true,193⟩,⟨false,3⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5209937421330⟩,⟨false,5211372677360⟩⟩, [
        ⟨⟨false,5186913075275⟩,⟨false,5188362868392⟩⟩,
        ⟨⟨true,477409461599⟩,⟨true,477004088439⟩⟩,
        ⟨⟨false,45885283874⟩,⟨false,45948848894⟩⟩, ⟨⟨true,4577332280⟩,⟨true,4568642124⟩⟩,
        ⟨⟨false,466953286⟩,⟨false,468079580⟩⟩, ⟨⟨true,48835005⟩,⟨true,48692597⟩⟩,
        ⟨⟨false,5157167⟩,⟨false,5175040⟩⟩, ⟨⟨true,555290⟩,⟨true,552908⟩⟩,
        ⟨⟨false,59784⟩,⟨false,60270⟩⟩, ⟨⟨true,6697⟩,⟨true,6424⟩⟩,
        ⟨⟨false,612⟩,⟨false,861⟩⟩, ⟨⟨true,224⟩,⟨false,20⟩⟩], [
        ⟨⟨false,5209937421330⟩,⟨false,5211372677360⟩⟩,
        ⟨⟨true,479702003807⟩,⟨true,479296745785⟩⟩,
        ⟨⟨false,46119629663⟩,⟨false,46183313293⟩⟩, ⟨⟨true,4601796386⟩,⟨true,4593080583⟩⟩,
        ⟨⟨false,469541800⟩,⟨false,470672202⟩⟩, ⟨⟨true,49113173⟩,⟨true,48970174⟩⟩,
        ⟨⟨false,5187224⟩,⟨false,5205191⟩⟩, ⟨⟨true,558582⟩,⟨true,556193⟩⟩,
        ⟨⟨false,60141⟩,⟨false,60631⟩⟩, ⟨⟨true,6737⟩,⟨true,6466⟩⟩,
        ⟨⟨false,618⟩,⟨false,865⟩⟩, ⟨⟨true,225⟩,⟨false,19⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5551839151604⟩,⟨false,5553321757535⟩⟩, [
        ⟨⟨false,5528553798956⟩,⟨false,5530051474538⟩⟩,
        ⟨⟨true,490684959442⟩,⟨true,490260145899⟩⟩,
        ⟨⟨false,46405811910⟩,⟨false,46470865973⟩⟩, ⟨⟨true,4598094823⟩,⟨true,4589315283⟩⟩,
        ⟨⟨false,467783130⟩,⟨false,468914313⟩⟩, ⟨⟨true,48868914⟩,⟨true,48726227⟩⟩,
        ⟨⟨false,5158520⟩,⟨false,5176453⟩⟩, ⟨⟨true,555371⟩,⟨true,552940⟩⟩,
        ⟨⟨false,59768⟩,⟨false,60302⟩⟩, ⟨⟨true,6729⟩,⟨true,6408⟩⟩,
        ⟨⟨false,596⟩,⟨false,893⟩⟩, ⟨⟨true,256⟩,⟨false,36⟩⟩], [
        ⟨⟨false,5551839151604⟩,⟨false,5553321757535⟩⟩,
        ⟨⟨true,492987861962⟩,⟨true,492563169194⟩⟩,
        ⟨⟨false,46640573806⟩,⟨false,46705746895⟩⟩, ⟨⟨true,4622575843⟩,⟨true,4613770611⟩⟩,
        ⟨⟨false,470372337⟩,⟨false,471507626⟩⟩, ⟨⟨true,49147112⟩,⟨true,49003831⟩⟩,
        ⟨⟨false,5188578⟩,⟨false,5206606⟩⟩, ⟨⟨true,558663⟩,⟨true,556225⟩⟩,
        ⟨⟨false,60125⟩,⟨false,60663⟩⟩, ⟨⟨true,6769⟩,⟨true,6450⟩⟩,
        ⟨⟨false,602⟩,⟨false,897⟩⟩, ⟨⟨true,257⟩,⟨false,35⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5791296269077⟩,⟨false,5792803009797⟩⟩, [
        ⟨⟨false,5767939838849⟩,⟨false,5769461880579⟩⟩,
        ⟨⟨true,496429081119⟩,⟨true,495991363246⟩⟩,
        ⟨⟨false,46547391770⟩,⟨false,46613086740⟩⟩, ⟨⟨true,4601716046⟩,⟨true,4592911572⟩⟩,
        ⟨⟨false,467876693⟩,⟨false,469008794⟩⟩, ⟨⟨true,48871451⟩,⟨true,48728694⟩⟩,
        ⟨⟨false,5158563⟩,⟨false,5176544⟩⟩, ⟨⟨true,555403⟩,⟨true,552924⟩⟩,
        ⟨⟨false,59752⟩,⟨false,60334⟩⟩, ⟨⟨true,6761⟩,⟨true,6392⟩⟩,
        ⟨⟨false,580⟩,⟨false,925⟩⟩, ⟨⟨true,288⟩,⟨false,52⟩⟩], [
        ⟨⟨false,5791296269077⟩,⟨false,5792803009797⟩⟩,
        ⟨⟨true,498733787683⟩,⟨true,498296191862⟩⟩,
        ⟨⟨false,46782200640⟩,⟨false,46848014725⟩⟩, ⟨⟨true,4626198320⟩,⟨true,4617368145⟩⟩,
        ⟨⟨false,470465934⟩,⟨false,471602143⟩⟩, ⟨⟨true,49149649⟩,⟨true,49006298⟩⟩,
        ⟨⟨false,5188621⟩,⟨false,5206697⟩⟩, ⟨⟨true,558695⟩,⟨true,556209⟩⟩,
        ⟨⟨false,60109⟩,⟨false,60695⟩⟩, ⟨⟨true,6801⟩,⟨true,6434⟩⟩,
        ⟨⟨false,586⟩,⟨false,929⟩⟩, ⟨⟨true,289⟩,⟨false,51⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,5957617473260⟩,⟨false,5959134714876⟩⟩, [
        ⟨⟨false,5934252683473⟩,⟨false,5935785280588⟩⟩,
        ⟨⟨true,497936866288⟩,⟨true,497490493358⟩⟩,
        ⟨⟨false,46563965254⟩,⟨false,46629841229⟩⟩, ⟨⟨true,4601922199⟩,⟨true,4593114385⟩⟩,
        ⟨⟨false,467879304⟩,⟨false,469011501⟩⟩, ⟨⟨true,48871514⟩,⟨true,48728709⟩⟩,
        ⟨⟨false,5158547⟩,⟨false,5176576⟩⟩, ⟨⟨true,555435⟩,⟨true,552908⟩⟩,
        ⟨⟨false,59736⟩,⟨false,60366⟩⟩, ⟨⟨true,6793⟩,⟨true,6376⟩⟩,
        ⟨⟨false,564⟩,⟨false,957⟩⟩, ⟨⟨true,320⟩,⟨false,68⟩⟩], [
        ⟨⟨false,5957617473260⟩,⟨false,5959134714876⟩⟩,
        ⟨⟨true,500241675104⟩,⟨true,499795424213⟩⟩,
        ⟨⟨false,46798775453⟩,⟨false,46864770543⟩⟩, ⟨⟨true,4626404490⟩,⟨true,4617570977⟩⟩,
        ⟨⟨false,470468545⟩,⟨false,471604850⟩⟩, ⟨⟨true,49149712⟩,⟨true,49006313⟩⟩,
        ⟨⟨false,5188605⟩,⟨false,5206729⟩⟩, ⟨⟨true,558727⟩,⟨true,556193⟩⟩,
        ⟨⟨false,60093⟩,⟨false,60727⟩⟩, ⟨⟨true,6833⟩,⟨true,6418⟩⟩,
        ⟨⟨false,570⟩,⟨false,961⟩⟩, ⟨⟨true,321⟩,⟨false,67⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,6072182700937⟩,⟨false,6073707133919⟩⟩, [
        ⟨⟨false,6048814798528⟩,⟨false,6050354614456⟩⟩,
        ⟨⟨true,497257598659⟩,⟨true,496805334907⟩⟩,
        ⟨⟨false,46570123261⟩,⟨false,46636078507⟩⟩, ⟨⟨true,4601859242⟩,⟨true,4593050222⟩⟩,
        ⟨⟨false,467879975⟩,⟨false,469012233⟩⟩, ⟨⟨true,48871527⟩,⟨true,48728674⟩⟩,
        ⟨⟨false,5158531⟩,⟨false,5176608⟩⟩, ⟨⟨true,555452⟩,⟨true,552877⟩⟩,
        ⟨⟨false,59720⟩,⟨false,60398⟩⟩, ⟨⟨true,6810⟩,⟨true,6345⟩⟩,
        ⟨⟨false,548⟩,⟨false,989⟩⟩, ⟨⟨true,337⟩,⟨false,99⟩⟩], [
        ⟨⟨false,6072182700937⟩,⟨false,6073707133919⟩⟩,
        ⟨⟨true,499562375558⟩,⟨true,499110234118⟩⟩,
        ⟨⟨false,46804933812⟩,⟨false,46871008171⟩⟩, ⟨⟨true,4626341528⟩,⟨true,4617506811⟩⟩,
        ⟨⟨false,470469216⟩,⟨false,471605583⟩⟩, ⟨⟨true,49149725⟩,⟨true,49006278⟩⟩,
        ⟨⟨false,5188589⟩,⟨false,5206761⟩⟩, ⟨⟨true,558744⟩,⟨true,556162⟩⟩,
        ⟨⟨false,60077⟩,⟨false,60759⟩⟩, ⟨⟨true,6850⟩,⟨true,6387⟩⟩,
        ⟨⟨false,554⟩,⟨false,993⟩⟩, ⟨⟨true,338⟩,⟨false,98⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6150443134981⟩,⟨false,6151975767476⟩⟩, [
        ⟨⟨false,6127057176953⟩,⟨false,6128605269972⟩⟩,
        ⟨⟨true,495615235083⟩,⟨true,495158896923⟩⟩,
        ⟨⟨false,46606070945⟩,⟨false,46672188516⟩⟩, ⟨⟨true,4601042227⟩,⟨true,4592227535⟩⟩,
        ⟨⟨false,467899152⟩,⟨false,469031620⟩⟩, ⟨⟨true,48871085⟩,⟨true,48728182⟩⟩,
        ⟨⟨false,5158521⟩,⟨false,5176646⟩⟩, ⟨⟨true,555468⟩,⟨true,552845⟩⟩,
        ⟨⟨false,59704⟩,⟨false,60430⟩⟩, ⟨⟨true,6826⟩,⟨true,6313⟩⟩,
        ⟨⟨false,532⟩,⟨false,1021⟩⟩, ⟨⟨true,353⟩,⟨false,131⟩⟩], [
        ⟨⟨false,6150443134981⟩,⟨false,6151975767476⟩⟩,
        ⟨⟨true,497919601482⟩,⟨true,497463386670⟩⟩,
        ⟨⟨false,46840891140⟩,⟨false,46907127819⟩⟩, ⟨⟨true,4625524280⟩,⟨true,4616683888⟩⟩,
        ⟨⟨false,470488406⟩,⟨false,471624976⟩⟩, ⟨⟨true,49149283⟩,⟨true,49005786⟩⟩,
        ⟨⟨false,5188579⟩,⟨false,5206799⟩⟩, ⟨⟨true,558760⟩,⟨true,556130⟩⟩,
        ⟨⟨false,60061⟩,⟨false,60791⟩⟩, ⟨⟨true,6866⟩,⟨true,6355⟩⟩,
        ⟨⟨false,538⟩,⟨false,1025⟩⟩, ⟨⟨true,354⟩,⟨false,130⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6203461342581⟩,⟨false,6205001773178⟩⟩, [
        ⟨⟨false,6180040217324⟩,⟨false,6181596198850⟩⟩,
        ⟨⟨true,493701589916⟩,⟨true,493242396154⟩⟩,
        ⟨⟨false,46676192799⟩,⟨false,46742505575⟩⟩, ⟨⟨true,4598436453⟩,⟨true,4589611119⟩⟩,
        ⟨⟨false,467997269⟩,⟨false,469130318⟩⟩, ⟨⟨true,48867364⟩,⟨true,48724390⟩⟩,
        ⟨⟨false,5158642⟩,⟨false,5176815⟩⟩, ⟨⟨true,555484⟩,⟨true,552813⟩⟩,
        ⟨⟨false,59688⟩,⟨false,60462⟩⟩, ⟨⟨true,6842⟩,⟨true,6281⟩⟩,
        ⟨⟨false,516⟩,⟨false,1053⟩⟩, ⟨⟨true,369⟩,⟨false,163⟩⟩], [
        ⟨⟨false,6203461342581⟩,⟨false,6205001773178⟩⟩,
        ⟨⟨true,496004649469⟩,⟨true,495545580717⟩⟩,
        ⟨⟨false,46911062220⟩,⟨false,46977494098⟩⟩, ⟨⟨true,4622916632⟩,⟨true,4614065592⟩⟩,
        ⟨⟨false,470586594⟩,⟨false,471723747⟩⟩, ⟨⟨true,49145560⟩,⟨true,49001992⟩⟩,
        ⟨⟨false,5188700⟩,⟨false,5206968⟩⟩, ⟨⟨true,558776⟩,⟨true,556098⟩⟩,
        ⟨⟨false,60045⟩,⟨false,60823⟩⟩, ⟨⟨true,6882⟩,⟨true,6323⟩⟩,
        ⟨⟨false,522⟩,⟨false,1057⟩⟩, ⟨⟨true,370⟩,⟨false,162⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6239081939180⟩,⟨false,6240629127179⟩⟩, [
        ⟨⟨false,6215613524145⟩,⟨false,6217176346639⟩⟩,
        ⟨⟨true,491876300501⟩,⟨true,491415082457⟩⟩,
        ⟨⟨false,46770527231⟩,⟨false,46837034129⟩⟩, ⟨⟨true,4593525920⟩,⟨true,4584686093⟩⟩,
        ⟨⟨false,468254667⟩,⟨false,469388745⟩⟩, ⟨⟨true,48853801⟩,⟨true,48710714⟩⟩,
        ⟨⟨false,5159339⟩,⟨false,5177564⟩⟩, ⟨⟨true,555469⟩,⟨true,552750⟩⟩,
        ⟨⟨false,59672⟩,⟨false,60494⟩⟩, ⟨⟨true,6858⟩,⟨true,6249⟩⟩,
        ⟨⟨false,500⟩,⟨false,1085⟩⟩, ⟨⟨true,385⟩,⟨false,195⟩⟩], [
        ⟨⟨false,6239081939180⟩,⟨false,6240629127179⟩⟩,
        ⟨⟨true,494176898509⟩,⟨true,493715807386⟩⟩,
        ⟨⟨false,47005525699⟩,⟨false,47072151704⟩⟩, ⟨⟨true,4617999287⟩,⟨true,4609133748⟩⟩,
        ⟨⟨false,470844353⟩,⟨false,471982537⟩⟩, ⟨⟨true,49131978⟩,⟨true,48988300⟩⟩,
        ⟨⟨false,5189398⟩,⟨false,5207717⟩⟩, ⟨⟨true,558761⟩,⟨true,556035⟩⟩,
        ⟨⟨false,60029⟩,⟨false,60855⟩⟩, ⟨⟨true,6898⟩,⟨true,6291⟩⟩,
        ⟨⟨false,506⟩,⟨false,1089⟩⟩, ⟨⟨true,386⟩,⟨false,194⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6262815925867⟩,⟨false,6264368635267⟩⟩, [
        ⟨⟨false,6239294678023⟩,⟨false,6240863090325⟩⟩,
        ⟨⟨true,490299899593⟩,⟨true,489837234241⟩⟩,
        ⟨⟨false,46875917095⟩,⟨false,46942599567⟩⟩, ⟨⟨true,4586449487⟩,⟨true,4577592816⟩⟩,
        ⟨⟨false,468731843⟩,⟨false,469867421⟩⟩, ⟨⟨true,48821510⟩,⟨true,48678254⟩⟩,
        ⟨⟨false,5161514⟩,⟨false,5179795⟩⟩, ⟨⟨true,555342⟩,⟨true,552575⟩⟩,
        ⟨⟨false,59658⟩,⟨false,60528⟩⟩, ⟨⟨true,6874⟩,⟨true,6217⟩⟩,
        ⟨⟨false,484⟩,⟨false,1117⟩⟩, ⟨⟨true,401⟩,⟨false,227⟩⟩], [
        ⟨⟨false,6262815925867⟩,⟨false,6264368635267⟩⟩,
        ⟨⟨true,492596950218⟩,⟨true,492134413600⟩⟩,
        ⟨⟨false,47111154780⟩,⟨false,47177956401⟩⟩, ⟨⟨true,4610906654⟩,⟨true,4602024258⟩⟩,
        ⟨⟨false,471322630⟩,⟨false,472462316⟩⟩, ⟨⟨true,49099611⟩,⟨true,48955763⟩⟩,
        ⟨⟨false,5191577⟩,⟨false,5209954⟩⟩, ⟨⟨true,558634⟩,⟨true,555860⟩⟩,
        ⟨⟨false,60015⟩,⟨false,60889⟩⟩, ⟨⟨true,6914⟩,⟨true,6259⟩⟩,
        ⟨⟨false,490⟩,⟨false,1121⟩⟩, ⟨⟨true,402⟩,⟨false,226⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6278499085272⟩,⟨false,6280056121326⟩⟩, [
        ⟨⟨false,6254925128190⟩,⟨false,6256497918622⟩⟩,
        ⟨⟨true,489019948739⟩,⟨true,488556233565⟩⟩,
        ⟨⟨false,46981029772⟩,⟨false,47047862517⟩⟩, ⟨⟨true,4577792356⟩,⟨true,4568918150⟩⟩,
        ⟨⟨false,469446900⟩,⟨false,470584357⟩⟩, ⟨⟨true,48762301⟩,⟨true,48618810⟩⟩,
        ⟨⟨false,5166410⟩,⟨false,5184756⟩⟩, ⟨⟨true,554955⟩,⟨true,552139⟩⟩,
        ⟨⟨false,59668⟩,⟨false,60587⟩⟩, ⟨⟨true,6890⟩,⟨true,6185⟩⟩,
        ⟨⟨false,468⟩,⟨false,1149⟩⟩, ⟨⟨true,417⟩,⟨false,259⟩⟩], [
        ⟨⟨false,6278499085272⟩,⟨false,6280056121326⟩⟩,
        ⟨⟨true,491312658153⟩,⟨true,490849073396⟩⟩,
        ⟨⟨false,47216626030⟩,⟨false,47283578005⟩⟩, ⟨⟨true,4602219816⟩,⟨true,4593319870⟩⟩,
        ⟨⟨false,472040152⟩,⟨false,473181723⟩⟩, ⟨⟨true,49040197⟩,⟨true,48896114⟩⟩,
        ⟨⟨false,5196490⟩,⟨false,5214933⟩⟩, ⟨⟨true,558246⟩,⟨true,555423⟩⟩,
        ⟨⟨false,60026⟩,⟨false,60948⟩⟩, ⟨⟨true,6930⟩,⟨true,6227⟩⟩,
        ⟨⟨false,474⟩,⟨false,1153⟩⟩, ⟨⟨true,418⟩,⟨false,258⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6288776639452⟩,⟨false,6290336958488⟩⟩, [
        ⟨⟨false,6265154026894⟩,⟨false,6266730136442⟩⟩,
        ⟨⟨true,488024972048⟩,⟨true,487560481577⟩⟩,
        ⟨⟨false,47078010197⟩,⟨false,47144966947⟩⟩, ⟨⟨true,4568320170⟩,⟨true,4559429013⟩⟩,
        ⟨⟨false,470373971⟩,⟨false,471513559⟩⟩, ⟨⟨true,48671400⟩,⟨true,48527612⟩⟩,
        ⟨⟨false,5175322⟩,⟨false,5193745⟩⟩, ⟨⟨true,554101⟩,⟨true,551233⟩⟩,
        ⟨⟨false,59730⟩,⟨false,60698⟩⟩, ⟨⟨true,6906⟩,⟨true,6153⟩⟩,
        ⟨⟨false,452⟩,⟨false,1181⟩⟩, ⟨⟨true,433⟩,⟨false,291⟩⟩], [
        ⟨⟨false,6288776639452⟩,⟨false,6290336958488⟩⟩,
        ⟨⟨true,490312929122⟩,⟨true,489848570290⟩⟩,
        ⟨⟨false,47314071576⟩,⟨false,47381147689⟩⟩, ⟨⟨true,4592702012⟩,⟨true,4583785081⟩⟩,
        ⟨⟨false,472971705⟩,⟨false,474115414⟩⟩, ⟨⟨true,48948856⟩,⟨true,48804475⟩⟩,
        ⟨⟨false,5205445⟩,⟨false,5223965⟩⟩, ⟨⟨true,557387⟩,⟨true,554510⟩⟩,
        ⟨⟨false,60089⟩,⟨false,61059⟩⟩, ⟨⟨true,6946⟩,⟨true,6195⟩⟩,
        ⟨⟨false,458⟩,⟨false,1185⟩⟩, ⟨⟨true,434⟩,⟨false,290⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6295456068610⟩,⟨false,6297018814259⟩⟩, [
        ⟨⟨false,6271791057403⟩,⟨false,6273369617274⟩⟩,
        ⟨⟨true,487276872262⟩,⟨true,486811811733⟩⟩,
        ⟨⟨false,47162462841⟩,⟨false,47229519153⟩⟩, ⟨⟨true,4558771687⟩,⟨true,4549864995⟩⟩,
        ⟨⟨false,471455217⟩,⟨false,472597073⟩⟩, ⟨⟨true,48548791⟩,⟨true,48404651⟩⟩,
        ⟨⟨false,5189226⟩,⟨false,5207739⟩⟩, ⟨⟨true,552541⟩,⟨true,549619⟩⟩,
        ⟨⟨false,59886⟩,⟨false,60902⟩⟩, ⟨⟨true,6909⟩,⟨true,6108⟩⟩,
        ⟨⟨false,436⟩,⟨false,1213⟩⟩, ⟨⟨true,449⟩,⟨false,323⟩⟩], [
        ⟨⟨false,6295456068610⟩,⟨false,6297018814259⟩⟩,
        ⟨⟨true,489560035488⟩,⟨true,489095107284⟩⟩,
        ⟨⟨false,47399067065⟩,⟨false,47466242923⟩⟩, ⟨⟨true,4583091961⟩,⟨true,4574159449⟩⟩,
        ⟨⟨false,474059944⟩,⟨false,475205928⟩⟩, ⟨⟨true,48825448⟩,⟨true,48680718⟩⟩,
        ⟨⟨false,5219440⟩,⟨false,5238052⟩⟩, ⟨⟨true,555814⟩,⟨true,552885⟩⟩,
        ⟨⟨false,60246⟩,⟨false,61266⟩⟩, ⟨⟨true,6949⟩,⟨true,6150⟩⟩,
        ⟨⟨false,442⟩,⟨false,1217⟩⟩, ⟨⟨true,450⟩,⟨false,322⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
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
    ⟨true, ⟨⟨false,5489794933526⟩,⟨false,5496415441502⟩⟩, [
        ⟨⟨false,5455656299948⟩,⟨false,5462282282530⟩⟩,
        ⟨⟨true,609722767958⟩,⟨true,608514848108⟩⟩,
        ⟨⟨false,67964141483⟩,⟨false,68152138896⟩⟩, ⟨⟨true,7627980368⟩,⟨true,7600936720⟩⟩,
        ⟨⟨false,851189628⟩,⟨false,854901322⟩⟩, ⟨⟨true,95938157⟩,⟨true,95444281⟩⟩,
        ⟨⟨false,10715912⟩,⟨false,10780227⟩⟩, ⟨⟨true,1212890⟩,⟨true,1204624⟩⟩,
        ⟨⟨false,135569⟩,⟨false,136648⟩⟩, ⟨⟨true,15432⟩,⟨true,15260⟩⟩,
        ⟨⟨false,1698⟩,⟨false,1767⟩⟩, ⟨⟨true,224⟩,⟨true,168⟩⟩], [
        ⟨⟨false,5489794933526⟩,⟨false,5496415441502⟩⟩,
        ⟨⟨true,613543180808⟩,⟨true,612332856552⟩⟩,
        ⟨⟨false,68391703956⟩,⟨false,68580312968⟩⟩, ⟨⟨true,7676031012⟩,⟨true,7648879889⟩⟩,
        ⟨⟨false,856572454⟩,⟨false,860300635⟩⟩, ⟨⟨true,96545630⟩,⟨true,96049398⟩⟩,
        ⟨⟨false,10784020⟩,⟨false,10848661⟩⟩, ⟨⟨true,1220610⟩,⟨true,1212297⟩⟩,
        ⟨⟨false,136437⟩,⟨false,137521⟩⟩, ⟨⟨true,15530⟩,⟨true,15356⟩⟩,
        ⟨⟨false,1709⟩,⟨false,1779⟩⟩, ⟨⟨true,225⟩,⟨true,169⟩⟩, ⟨⟨true,5⟩,⟨false,49⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,8950147197435⟩,⟨false,8960427089173⟩⟩, [
        ⟨⟨false,8899646935923⟩,⟨false,8909939130118⟩⟩,
        ⟨⟨true,945100307777⟩,⟨true,943254751016⟩⟩,
        ⟨⟨false,100557670362⟩,⟨false,100835592198⟩⟩,
        ⟨⟨true,10818756523⟩,⟨true,10780181830⟩⟩, ⟨⟨false,1161841696⟩,⟨false,1166954160⟩⟩,
        ⟨⟨true,126509263⟩,⟨true,125850989⟩⟩, ⟨⟨false,13697128⟩,⟨false,13780313⟩⟩,
        ⟨⟨true,1507805⟩,⟨true,1497390⟩⟩, ⟨⟨false,164351⟩,⟨false,165701⟩⟩,
        ⟨⟨true,18319⟩,⟨true,18074⟩⟩, ⟨⟨false,1951⟩,⟨false,2075⟩⟩, ⟨⟨true,278⟩,⟨true,169⟩⟩], [
        ⟨⟨false,8950147197435⟩,⟨false,8960427089173⟩⟩,
        ⟨⟨true,950517399373⟩,⟨true,948668721305⟩⟩,
        ⟨⟨false,101141179524⟩,⟨false,101419920264⟩⟩,
        ⟨⟨true,10882105338⟩,⟨true,10843389234⟩⟩, ⟨⟨false,1168721119⟩,⟨false,1173854757⟩⟩,
        ⟨⟨true,127264308⟩,⟨true,126603086⟩⟩, ⟨⟨false,13779699⟩,⟨false,13863274⟩⟩,
        ⟨⟨true,1516961⟩,⟨true,1506485⟩⟩, ⟨⟨false,165361⟩,⟨false,166715⟩⟩,
        ⟨⟨true,18432⟩,⟨true,18181⟩⟩, ⟨⟨false,1966⟩,⟨false,2087⟩⟩, ⟨⟨true,279⟩,⟨true,170⟩⟩,
        ⟨⟨true,21⟩,⟨false,81⟩⟩, ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,11112127151190⟩,⟨false,11124372590248⟩⟩, [
        ⟨⟨false,11054202662672⟩,⟨false,11066465711853⟩⟩,
        ⟨⟨true,1123757806658⟩,⟨true,1121582062142⟩⟩,
        ⟨⟨false,115354314900⟩,⟨false,115673769199⟩⟩,
        ⟨⟨true,12054179090⟩,⟨true,12010950998⟩⟩, ⟨⟨false,1264463086⟩,⟨false,1270065474⟩⟩,
        ⟨⟨true,135135694⟩,⟨true,134427759⟩⟩, ⟨⟨false,14415586⟩,⟨false,14503704⟩⟩,
        ⟨⟨true,1568619⟩,⟨true,1557694⟩⟩, ⟨⟨false,169404⟩,⟨false,170843⟩⟩,
        ⟨⟨true,18776⟩,⟨true,18478⟩⟩, ⟨⟨false,1961⟩,⟨false,2137⟩⟩, ⟨⟨true,310⟩,⟨true,153⟩⟩], [
        ⟨⟨false,11112127151190⟩,⟨false,11124372590248⟩⟩,
        ⟨⟨true,1129792601499⟩,⟨true,1127613576105⟩⟩,
        ⟨⟨false,115989315162⟩,⟨false,116309652728⟩⟩,
        ⟨⟨true,12121841137⟩,⟨true,12078461907⟩⟩, ⟨⟨false,1271703017⟩,⟨false,1277327766⟩⟩,
        ⟨⟨true,135921135⟩,⟨true,135210128⟩⟩, ⟨⟨false,14500702⟩,⟨false,14589226⟩⟩,
        ⟨⟨true,1577992⟩,⟨true,1567005⟩⟩, ⟨⟨false,170432⟩,⟨false,171875⟩⟩,
        ⟨⟨true,18890⟩,⟨true,18585⟩⟩, ⟨⟨false,1976⟩,⟨false,2149⟩⟩, ⟨⟨true,311⟩,⟨true,154⟩⟩,
        ⟨⟨true,37⟩,⟨false,113⟩⟩, ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,12451033412865⟩,⟨false,12464297545163⟩⟩, [
        ⟨⟨false,12389975809848⟩,⟨false,12403260949217⟩⟩,
        ⟨⟨true,1215099270727⟩,⟨true,1212755297626⟩⟩,
        ⟨⟨false,121600500005⟩,⟨false,121938388747⟩⟩,
        ⟨⟨true,12485410612⟩,⟨true,12440428527⟩⟩, ⟨⟨false,1294097987⟩,⟨false,1299855795⟩⟩,
        ⟨⟨true,137200821⟩,⟨true,136479657⟩⟩, ⟨⟨false,14558117⟩,⟨false,14647358⟩⟩,
        ⟨⟨true,1578660⟩,⟨true,1567610⟩⟩, ⟨⟨false,170074⟩,⟨false,171568⟩⟩,
        ⟨⟨true,18850⟩,⟨true,18503⟩⟩, ⟨⟨false,1945⟩,⟨false,2169⟩⟩, ⟨⟨true,342⟩,⟨true,137⟩⟩], [
        ⟨⟨false,12451033412865⟩,⟨false,12464297545163⟩⟩,
        ⟨⟨true,1221349505339⟩,⟨true,1219002240651⟩⟩,
        ⟨⟨false,122250365445⟩,⟨false,122589155431⟩⟩,
        ⟨⟨true,12554104392⟩,⟨true,12508968703⟩⟩, ⟨⟨false,1301409422⟩,⟨false,1307189853⟩⟩,
        ⟨⟨true,137991269⟩,⟨true,137267007⟩⟩, ⟨⟨false,14643582⟩,⟨false,14733228⟩⟩,
        ⟨⟨true,1588058⟩,⟨true,1576943⟩⟩, ⟨⟨false,171105⟩,⟨false,172602⟩⟩,
        ⟨⟨true,18964⟩,⟨true,18610⟩⟩, ⟨⟨false,1960⟩,⟨false,2181⟩⟩, ⟨⟨true,343⟩,⟨true,138⟩⟩,
        ⟨⟨true,53⟩,⟨false,145⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,13272927470689⟩,⟨false,13286695103980⟩⟩, [
        ⟨⟨false,13210677436005⟩,⟨false,13224467948392⟩⟩,
        ⟨⟨true,1259221097042⟩,⟨true,1256792655429⟩⟩,
        ⟨⟨false,123977848667⟩,⟨false,124323488290⟩⟩,
        ⟨⟨true,12615107261⟩,⟨true,12569525779⟩⟩, ⟨⟨false,1301148092⟩,⟨false,1306948702⟩⟩,
        ⟨⟨true,137590856⟩,⟨true,136866741⟩⟩, ⟨⟨false,14579465⟩,⟨false,14668931⟩⟩,
        ⟨⟨true,1579881⟩,⟨true,1568771⟩⟩, ⟨⟨false,170115⟩,⟨false,171659⟩⟩,
        ⟨⟨true,18882⟩,⟨true,18487⟩⟩, ⟨⟨false,1929⟩,⟨false,2201⟩⟩, ⟨⟨true,374⟩,⟨true,121⟩⟩], [
        ⟨⟨false,13272927470689⟩,⟨false,13286695103980⟩⟩,
        ⟨⟨true,1265536072745⟩,⟨true,1263104351229⟩⟩,
        ⟨⟨false,124631250324⟩,⟨false,124977795602⟩⟩,
        ⟨⟨true,12683995735⟩,⟨true,12638260113⟩⟩, ⟨⟨false,1308470242⟩,⟨false,1314293521⟩⟩,
        ⟨⟨true,138381900⟩,⟨true,137654685⟩⟩, ⟨⟨false,14664961⟩,⟨false,14754834⟩⟩,
        ⟨⟨true,1589282⟩,⟨true,1578105⟩⟩, ⟨⟨false,171146⟩,⟨false,172693⟩⟩,
        ⟨⟨true,18996⟩,⟨true,18594⟩⟩, ⟨⟨false,1944⟩,⟨false,2213⟩⟩, ⟨⟨true,375⟩,⟨true,122⟩⟩,
        ⟨⟨true,69⟩,⟨false,177⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,13773018040802⟩,⟨false,13787017943354⟩⟩, [
        ⟨⟨false,13710382645420⟩,⟨false,13724406310918⟩⟩,
        ⟨⟨true,1278740344341⟩,⟨true,1276269829735⟩⟩,
        ⟨⟨false,124745871644⟩,⟨false,125094522155⟩⟩,
        ⟨⟨true,12645902345⟩,⟨true,12600144847⟩⟩, ⟨⟨false,1302381391⟩,⟨false,1308191457⟩⟩,
        ⟨⟨true,137641507⟩,⟨true,136916876⟩⟩, ⟨⟨false,14581501⟩,⟨false,14671033⟩⟩,
        ⟨⟨true,1579991⟩,⟨true,1568832⟩⟩, ⟨⟨false,170099⟩,⟨false,171691⟩⟩,
        ⟨⟨true,18914⟩,⟨true,18471⟩⟩, ⟨⟨false,1913⟩,⟨false,2233⟩⟩, ⟨⟨true,406⟩,⟨true,105⟩⟩], [
        ⟨⟨false,13773018040802⟩,⟨false,13787017943354⟩⟩,
        ⟨⟨true,1285070676466⟩,⟨true,1282596888696⟩⟩,
        ⟨⟨false,125399892115⟩,⟨false,125749449194⟩⟩,
        ⟨⟨true,12714816071⟩,⟨true,12668904345⟩⟩, ⟨⟨false,1309704574⟩,⟨false,1315537317⟩⟩,
        ⟨⟨true,138432594⟩,⟨true,137704863⟩⟩, ⟨⟨false,14666998⟩,⟨false,14756937⟩⟩,
        ⟨⟨true,1589392⟩,⟨true,1578166⟩⟩, ⟨⟨false,171130⟩,⟨false,172725⟩⟩,
        ⟨⟨true,19028⟩,⟨true,18578⟩⟩, ⟨⟨false,1928⟩,⟨false,2245⟩⟩, ⟨⟨true,407⟩,⟨true,106⟩⟩,
        ⟨⟨true,85⟩,⟨false,209⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,14074630061305⟩,⟨false,14088725385198⟩⟩, [
        ⟨⟨false,14011903145552⟩,⟨false,14026022564596⟩⟩,
        ⟨⟨true,1286062049979⟩,⟨true,1283570491967⟩⟩,
        ⟨⟨false,124928042486⟩,⟨false,125277707015⟩⟩,
        ⟨⟨true,12650609705⟩,⟨true,12604813096⟩⟩, ⟨⟨false,1302503779⟩,⟨false,1308315263⟩⟩,
        ⟨⟨true,137644848⟩,⟨true,136920129⟩⟩, ⟨⟨false,14581566⟩,⟨false,14671146⟩⟩,
        ⟨⟨true,1580023⟩,⟨true,1568816⟩⟩, ⟨⟨false,170083⟩,⟨false,171723⟩⟩,
        ⟨⟨true,18946⟩,⟨true,18455⟩⟩, ⟨⟨false,1897⟩,⟨false,2265⟩⟩, ⟨⟨true,438⟩,⟨true,89⟩⟩], [
        ⟨⟨false,14074630061305⟩,⟨false,14088725385198⟩⟩,
        ⟨⟨true,1292394725599⟩,⟨true,1289899896033⟩⟩,
        ⟨⟨false,125582124444⟩,⟨false,125932695687⟩⟩,
        ⟨⟨true,12719525087⟩,⟨true,12673574237⟩⟩, ⟨⟨false,1309827008⟩,⟨false,1315661167⟩⟩,
        ⟨⟨true,138435936⟩,⟨true,137708117⟩⟩, ⟨⟨false,14667063⟩,⟨false,14757050⟩⟩,
        ⟨⟨true,1589424⟩,⟨true,1578150⟩⟩, ⟨⟨false,171114⟩,⟨false,172757⟩⟩,
        ⟨⟨true,19060⟩,⟨true,18562⟩⟩, ⟨⟨false,1912⟩,⟨false,2277⟩⟩, ⟨⟨true,439⟩,⟨true,90⟩⟩,
        ⟨⟨true,101⟩,⟨false,241⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,14254938387154⟩,⟨false,14269064067933⟩⟩, [
        ⟨⟨false,14192201840870⟩,⟨false,14206351684849⟩⟩,
        ⟨⟨true,1287761330853⟩,⟨true,1285259002277⟩⟩,
        ⟨⟨false,124947120038⟩,⟨false,125297013980⟩⟩,
        ⟨⟨true,12650851202⟩,⟨true,12605050316⟩⟩, ⟨⟨false,1302506880⟩,⟨false,1308318473⟩⟩,
        ⟨⟨true,137644918⟩,⟨true,136920150⟩⟩, ⟨⟨false,14581550⟩,⟨false,14671178⟩⟩,
        ⟨⟨true,1580055⟩,⟨true,1568800⟩⟩, ⟨⟨false,170067⟩,⟨false,171755⟩⟩,
        ⟨⟨true,18978⟩,⟨true,18439⟩⟩, ⟨⟨false,1881⟩,⟨false,2297⟩⟩, ⟨⟨true,470⟩,⟨true,73⟩⟩], [
        ⟨⟨false,14254938387154⟩,⟨false,14269064067933⟩⟩,
        ⟨⟨true,1294094126154⟩,⟨true,1291588526027⟩⟩,
        ⟨⟨false,125601203564⟩,⟨false,125952004240⟩⟩,
        ⟨⟨true,12719766605⟩,⟨true,12673811477⟩⟩, ⟨⟨false,1309830109⟩,⟨false,1315664377⟩⟩,
        ⟨⟨true,138436006⟩,⟨true,137708138⟩⟩, ⟨⟨false,14667047⟩,⟨false,14757082⟩⟩,
        ⟨⟨true,1589456⟩,⟨true,1578134⟩⟩, ⟨⟨false,171098⟩,⟨false,172789⟩⟩,
        ⟨⟨true,19092⟩,⟨true,18546⟩⟩, ⟨⟨false,1896⟩,⟨false,2309⟩⟩, ⟨⟨true,471⟩,⟨true,74⟩⟩,
        ⟨⟨true,117⟩,⟨false,273⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,14361774967309⟩,⟨false,14375917635771⟩⟩, [
        ⟨⟨false,14299035786584⟩,⟨false,14313202645849⟩⟩,
        ⟨⟨true,1287172687283⟩,⟨true,1284664180253⟩⟩,
        ⟨⟨false,124952323099⟩,⟨false,125302293244⟩⟩,
        ⟨⟨true,12650799414⟩,⟨true,12604997414⟩⟩, ⟨⟨false,1302507416⟩,⟨false,1308319067⟩⟩,
        ⟨⟨true,137644931⟩,⟨true,136920115⟩⟩, ⟨⟨false,14581534⟩,⟨false,14671210⟩⟩,
        ⟨⟨true,1580072⟩,⟨true,1568769⟩⟩, ⟨⟨false,170051⟩,⟨false,171787⟩⟩,
        ⟨⟨true,18995⟩,⟨true,18408⟩⟩, ⟨⟨false,1865⟩,⟨false,2329⟩⟩, ⟨⟨true,487⟩,⟨true,42⟩⟩], [
        ⟨⟨false,14361774967309⟩,⟨false,14375917635771⟩⟩,
        ⟨⟨true,1293505456288⟩,⟨true,1290993677952⟩⟩,
        ⟨⟨false,125606406906⟩,⟨false,125957283789⟩⟩,
        ⟨⟨true,12719714814⟩,⟨true,12673758573⟩⟩, ⟨⟨false,1309830645⟩,⟨false,1315664971⟩⟩,
        ⟨⟨true,138436019⟩,⟨true,137708103⟩⟩, ⟨⟨false,14667031⟩,⟨false,14757114⟩⟩,
        ⟨⟨true,1589473⟩,⟨true,1578103⟩⟩, ⟨⟨false,171082⟩,⟨false,172821⟩⟩,
        ⟨⟨true,19109⟩,⟨true,18515⟩⟩, ⟨⟨false,1880⟩,⟨false,2341⟩⟩, ⟨⟨true,488⟩,⟨true,43⟩⟩,
        ⟨⟨true,133⟩,⟨false,305⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,14424516468636⟩,⟨false,14438679054564⟩⟩, [
        ⟨⟨false,14361763416683⟩,⟨false,14375950264594⟩⟩,
        ⟨⟨true,1285885267191⟩,⟨true,1283372687537⟩⟩,
        ⟨⟨false,124979912745⟩,⟨false,125330039056⟩⟩,
        ⟨⟨true,12650184488⟩,⟨true,12604377321⟩⟩, ⟨⟨false,1302521585⟩,⟨false,1308333431⟩⟩,
        ⟨⟨true,137644618⟩,⟨true,136919750⟩⟩, ⟨⟨false,14581521⟩,⟨false,14671245⟩⟩,
        ⟨⟨true,1580088⟩,⟨true,1568737⟩⟩, ⟨⟨false,170035⟩,⟨false,171819⟩⟩,
        ⟨⟨true,19011⟩,⟨true,18376⟩⟩, ⟨⟨false,1849⟩,⟨false,2361⟩⟩, ⟨⟨true,503⟩,⟨true,10⟩⟩], [
        ⟨⟨false,14424516468636⟩,⟨false,14438679054564⟩⟩,
        ⟨⟨true,1292217726988⟩,⟨true,1289701876855⟩⟩,
        ⟨⟨false,125634003688⟩,⟨false,125985036737⟩⟩,
        ⟨⟨true,12719099720⟩,⟨true,12673138309⟩⟩, ⟨⟨false,1309844819⟩,⟨false,1315679338⟩⟩,
        ⟨⟨true,138435706⟩,⟨true,137707738⟩⟩, ⟨⟨false,14667018⟩,⟨false,14757149⟩⟩,
        ⟨⟨true,1589489⟩,⟨true,1578071⟩⟩, ⟨⟨false,171066⟩,⟨false,172853⟩⟩,
        ⟨⟨true,19125⟩,⟨true,18483⟩⟩, ⟨⟨false,1864⟩,⟨false,2373⟩⟩, ⟨⟨true,504⟩,⟨true,11⟩⟩,
        ⟨⟨true,149⟩,⟨false,337⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,14461038591366⟩,⟨false,14475218724861⟩⟩, [
        ⟨⟨false,14398261954257⟩,⟨false,14412466421765⟩⟩,
        ⟨⟨true,1284585193956⟩,⟨true,1282069812399⟩⟩,
        ⟨⟨false,125026904193⟩,⟨false,125377212073⟩⟩,
        ⟨⟨true,12648461323⟩,⟨true,12602644719⟩⟩, ⟨⟨false,1302585633⟩,⟨false,1308397977⟩⟩,
        ⟨⟨true,137642227⟩,⟨true,136917294⟩⟩, ⟨⟨false,14581588⟩,⟨false,14671360⟩⟩,
        ⟨⟨true,1580104⟩,⟨true,1568705⟩⟩, ⟨⟨false,170019⟩,⟨false,171851⟩⟩,
        ⟨⟨true,19027⟩,⟨true,18344⟩⟩, ⟨⟨false,1833⟩,⟨false,2393⟩⟩, ⟨⟨true,519⟩,⟨false,22⟩⟩], [
        ⟨⟨false,14461038591366⟩,⟨false,14475218724861⟩⟩,
        ⟨⟨true,1290916788963⟩,⟨true,1288398138023⟩⟩,
        ⟨⟨false,125681027292⟩,⟨false,126032241916⟩⟩,
        ⟨⟨true,12717375340⟩,⟨true,12671404495⟩⟩, ⟨⟨false,1309908913⟩,⟨false,1315743928⟩⟩,
        ⟨⟨true,138433313⟩,⟨true,137705277⟩⟩, ⟨⟨false,14667085⟩,⟨false,14757264⟩⟩,
        ⟨⟨true,1589505⟩,⟨true,1578039⟩⟩, ⟨⟨false,171050⟩,⟨false,172885⟩⟩,
        ⟨⟨true,19141⟩,⟨true,18451⟩⟩, ⟨⟨false,1848⟩,⟨false,2405⟩⟩, ⟨⟨true,520⟩,⟨false,21⟩⟩,
        ⟨⟨true,165⟩,⟨false,369⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,14482111442114⟩,⟨false,14496305231710⟩⟩, [
        ⟨⟨false,14419307365982⟩,⟨false,14433525545306⟩⟩,
        ⟨⟨true,1283516151420⟩,⟨true,1280998798863⟩⟩,
        ⟨⟨false,125081603428⟩,⟨false,125432084155⟩⟩,
        ⟨⟨true,12645642043⟩,⟨true,12599812971⟩⟩, ⟨⟨false,1302731974⟩,⟨false,1308545182⟩⟩,
        ⟨⟨true,137634600⟩,⟨true,136909568⟩⟩, ⟨⟨false,14581968⟩,⟨false,14671790⟩⟩,
        ⟨⟨true,1580107⟩,⟨true,1568660⟩⟩, ⟨⟨false,170003⟩,⟨false,171883⟩⟩,
        ⟨⟨true,19043⟩,⟨true,18312⟩⟩, ⟨⟨false,1817⟩,⟨false,2425⟩⟩, ⟨⟨true,535⟩,⟨false,54⟩⟩], [
        ⟨⟨false,14482111442114⟩,⟨false,14496305231710⟩⟩,
        ⟨⟨true,1289846332235⟩,⟨true,1287325711254⟩⟩,
        ⟨⟨false,125735799941⟩,⟨false,126087187451⟩⟩,
        ⟨⟨true,12714552222⟩,⟨true,12668568904⟩⟩, ⟨⟨false,1310055455⟩,⟨false,1315891336⟩⟩,
        ⟨⟨true,138425675⟩,⟨true,137697539⟩⟩, ⟨⟨false,14667465⟩,⟨false,14757695⟩⟩,
        ⟨⟨true,1589508⟩,⟨true,1577994⟩⟩, ⟨⟨false,171034⟩,⟨false,172917⟩⟩,
        ⟨⟨true,19157⟩,⟨true,18419⟩⟩, ⟨⟨false,1832⟩,⟨false,2437⟩⟩, ⟨⟨true,536⟩,⟨false,53⟩⟩,
        ⟨⟨true,181⟩,⟨false,401⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,14494163376097⟩,⟨false,14508367050576⟩⟩, [
        ⟨⟨false,14431332867141⟩,⟨false,14445560967731⟩⟩,
        ⟨⟨true,1282721824822⟩,⟨true,1280203055647⟩⟩,
        ⟨⟨false,125134298957⟩,⟨false,125484929369⟩⟩,
        ⟨⟨true,12642130905⟩,⟨true,12596288137⟩⟩, ⟨⟨false,1302966935⟩,⟨false,1308781328⟩⟩,
        ⟨⟨true,137618831⟩,⟨true,136893659⟩⟩, ⟨⟨false,14583010⟩,⟨false,14672887⟩⟩,
        ⟨⟨true,1580060⟩,⟨true,1568563⟩⟩, ⟨⟨false,169987⟩,⟨false,171915⟩⟩,
        ⟨⟨true,19059⟩,⟨true,18280⟩⟩, ⟨⟨false,1801⟩,⟨false,2457⟩⟩, ⟨⟨true,551⟩,⟨false,86⟩⟩], [
        ⟨⟨false,14494163376097⟩,⟨false,14508367050576⟩⟩,
        ⟨⟨true,1289050244356⟩,⟨true,1286528207378⟩⟩,
        ⟨⟨false,125788613337⟩,⟨false,126140150617⟩⟩,
        ⟨⟨true,12711033161⟩,⟨true,12665036133⟩⟩, ⟨⟨false,1310290949⟩,⟨false,1316128019⟩⟩,
        ⟨⟨true,138409868⟩,⟨true,137681591⟩⟩, ⟨⟨false,14668509⟩,⟨false,14758795⟩⟩,
        ⟨⟨true,1589460⟩,⟨true,1577897⟩⟩, ⟨⟨false,171018⟩,⟨false,172949⟩⟩,
        ⟨⟨true,19173⟩,⟨true,18387⟩⟩, ⟨⟨false,1816⟩,⟨false,2469⟩⟩, ⟨⟨true,552⟩,⟨false,85⟩⟩,
        ⟨⟨true,197⟩,⟨false,433⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,14500995509986⟩,⟨false,14515205995498⟩⟩, [
        ⟨⟨false,14438142303474⟩,⟨false,14452377235323⟩⟩,
        ⟨⟨true,1282167610326⟩,⟨true,1279647828003⟩⟩,
        ⟨⟨false,125179536514⟩,⟨false,125530289122⟩⟩,
        ⟨⟨true,12638427706⟩,⟨true,12592571512⟩⟩, ⟨⟨false,1303270957⟩,⟨false,1309086754⟩⟩,
        ⟨⟨true,137593821⟩,⟨true,136868466⟩⟩, ⟨⟨false,14585053⟩,⟨false,14674989⟩⟩,
        ⟨⟨true,1579914⟩,⟨true,1568367⟩⟩, ⟨⟨false,169976⟩,⟨false,171953⟩⟩,
        ⟨⟨true,19075⟩,⟨true,18248⟩⟩, ⟨⟨false,1785⟩,⟨false,2489⟩⟩, ⟨⟨true,567⟩,⟨false,118⟩⟩], [
        ⟨⟨false,14500995509986⟩,⟨false,14515205995498⟩⟩,
        ⟨⟨true,1288494171745⟩,⟨true,1285971121664⟩⟩,
        ⟨⟨false,125834003443⟩,⟨false,126185663062⟩⟩,
        ⟨⟨true,12707317401⟩,⟨true,12661306926⟩⟩, ⟨⟨false,1310596010⟩,⟨false,1316434485⟩⟩,
        ⟨⟨true,138384770⟩,⟨true,137656311⟩⟩, ⟨⟨false,14670559⟩,⟨false,14760905⟩⟩,
        ⟨⟨true,1589313⟩,⟨true,1577700⟩⟩, ⟨⟨false,171008⟩,⟨false,172987⟩⟩,
        ⟨⟨true,19189⟩,⟨true,18355⟩⟩, ⟨⟨false,1800⟩,⟨false,2501⟩⟩, ⟨⟨true,568⟩,⟨false,117⟩⟩,
        ⟨⟨true,213⟩,⟨false,465⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,14504834545798⟩,⟨false,14519049554495⟩⟩, [
        ⟨⟨false,14441963327757⟩,⟨false,14456202791826⟩⟩,
        ⟨⟨true,1281797721530⟩,⟨true,1279277228199⟩⟩,
        ⟨⟨false,125215417308⟩,⟨false,125566265940⟩⟩,
        ⟨⟨true,12634939966⟩,⟨true,12589071570⟩⟩, ⟨⟨false,1303610674⟩,⟨false,1309427964⟩⟩,
        ⟨⟨true,137560681⟩,⟨true,136835112⟩⟩, ⟨⟨false,14588273⟩,⟨false,14678277⟩⟩,
        ⟨⟨true,1579620⟩,⟨true,1568023⟩⟩, ⟨⟨false,169983⟩,⟨false,172008⟩⟩,
        ⟨⟨true,19091⟩,⟨true,18216⟩⟩, ⟨⟨false,1769⟩,⟨false,2521⟩⟩, ⟨⟨true,583⟩,⟨false,150⟩⟩], [
        ⟨⟨false,14504834545798⟩,⟨false,14519049554495⟩⟩,
        ⟨⟨true,1288122532098⟩,⟨true,1285598770548⟩⟩,
        ⟨⟨false,125870054785⟩,⟨false,126221810606⟩⟩,
        ⟨⟨true,12703813013⟩,⟨true,12657790305⟩⟩, ⟨⟨false,1310937355⟩,⟨false,1316777326⟩⟩,
        ⟨⟨true,138351472⟩,⟨true,137622796⟩⟩, ⟨⟨false,14673795⟩,⟨false,14764207⟩⟩,
        ⟨⟨true,1589017⟩,⟨true,1577353⟩⟩, ⟨⟨false,171015⟩,⟨false,173042⟩⟩,
        ⟨⟨true,19205⟩,⟨true,18323⟩⟩, ⟨⟨false,1784⟩,⟨false,2533⟩⟩, ⟨⟨true,584⟩,⟨false,149⟩⟩,
        ⟨⟨true,229⟩,⟨false,497⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,14506972774364⟩,⟨false,14521190699781⟩⟩, [
        ⟨⟨false,14444088076310⟩,⟨false,14458330459332⟩⟩,
        ⟨⟨true,1281559121004⟩,⟨true,1279038139406⟩⟩,
        ⟨⟨false,125242252842⟩,⟨false,125593174800⟩⟩,
        ⟨⟨true,12631917091⟩,⟨true,12586038233⟩⟩, ⟨⟨false,1303951701⟩,⟨false,1309770454⟩⟩,
        ⟨⟨true,137522166⟩,⟨true,136796360⟩⟩, ⟨⟨false,14592612⟩,⟨false,14682686⟩⟩,
        ⟨⟨true,1579150⟩,⟨true,1567501⟩⟩, ⟨⟨false,170016⟩,⟨false,172089⟩⟩,
        ⟨⟨true,19107⟩,⟨true,18184⟩⟩, ⟨⟨false,1753⟩,⟨false,2553⟩⟩, ⟨⟨true,599⟩,⟨false,182⟩⟩], [
        ⟨⟨false,14506972774364⟩,⟨false,14521190699781⟩⟩,
        ⟨⟨true,1287882413082⟩,⟨true,1285358162465⟩⟩,
        ⟨⟨false,125897061643⟩,⟨false,126248890998⟩⟩,
        ⟨⟨true,12700770779⟩,⟨true,12654737569⟩⟩, ⟨⟨false,1311280574⟩,⟨false,1317122015⟩⟩,
        ⟨⟨true,138312710⟩,⟨true,137583797⟩⟩, ⟨⟨false,14678161⟩,⟨false,14768645⟩⟩,
        ⟨⟨true,1588543⟩,⟨true,1576828⟩⟩, ⟨⟨false,171048⟩,⟨false,173123⟩⟩,
        ⟨⟨true,19221⟩,⟨true,18291⟩⟩, ⟨⟨false,1768⟩,⟨false,2565⟩⟩, ⟨⟨true,600⟩,⟨false,181⟩⟩,
        ⟨⟨true,245⟩,⟨false,529⟩⟩, ⟨⟨true,385⟩,⟨false,383⟩⟩, ⟨⟨true,256⟩,⟨false,512⟩⟩]⟩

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
        (hz : (⟨⟨true,323963247470⟩,⟨true,314146179365⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,323963247470⟩,⟨true,314146179365⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z39B1
