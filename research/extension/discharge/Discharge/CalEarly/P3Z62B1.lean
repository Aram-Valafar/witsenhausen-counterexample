import Discharge.CalEarly.P3Z62D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z62B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z62D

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

private def midA : Iv := ⟨⟨false,22589093872746⟩,⟨false,22591131190500⟩⟩
private def halfA : Iv := ⟨⟨false,4012122822399⟩,⟨false,4012185932812⟩⟩
private def midB : Iv := ⟨⟨false,30686635961781⟩,⟨false,30687686175864⟩⟩
private def halfB : Iv := ⟨⟨false,4084369052552⟩,⟨false,4085419266635⟩⟩
private def midDiff : Iv := ⟨⟨true,8097542089038⟩,⟨true,8096554985362⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4138228779210⟩,⟨true,4138175358691⟩⟩,
    ⟨⟨false,132004574231⟩,⟨false,132005494473⟩⟩, ⟨⟨false,1175478217⟩,⟨false,1175569002⟩⟩,
    ⟨⟨true,13618441⟩,⟨true,13618320⟩⟩, ⟨⟨true,1043739⟩,⟨true,1043647⟩⟩,
    ⟨⟨false,10928⟩,⟨false,10932⟩⟩, ⟨⟨false,1353⟩,⟨false,1356⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4138175798390⟩,⟨false,4138228375400⟩⟩,
    ⟨⟨false,129766886417⟩,⟨false,129802873757⟩⟩, ⟨⟨false,1417812845⟩,⟨false,1418479385⟩⟩,
    ⟨⟨true,11726124⟩,⟨true,11713820⟩⟩, ⟨⟨true,1236823⟩,⟨true,1235583⟩⟩,
    ⟨⟨false,4716⟩,⟨false,4738⟩⟩, ⟨⟨false,1841⟩,⟨false,1849⟩⟩, ⟨⟨false,19⟩,⟨false,23⟩⟩,
    ⟨⟨true,4⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1815451421516⟩,⟨false,1816047414776⟩⟩, [
        ⟨⟨false,1804053263858⟩,⟨false,1804654813906⟩⟩,
        ⟨⟨true,202407736966⟩,⟨true,202245654005⟩⟩,
        ⟨⟨false,22704177768⟩,⟨false,22733229338⟩⟩, ⟨⟨true,2556768028⟩,⟨true,2552255610⟩⟩,
        ⟨⟨false,287295289⟩,⟨false,287946562⟩⟩, ⟨⟨true,32472542⟩,⟨true,32382616⟩⟩,
        ⟨⟨false,3654815⟩,⟨false,3666895⟩⟩, ⟨⟨true,414631⟩,⟨true,413019⟩⟩,
        ⟨⟨false,46720⟩,⟨false,46958⟩⟩, ⟨⟨true,5343⟩,⟨true,5272⟩⟩,
        ⟨⟨false,576⟩,⟨false,627⟩⟩, ⟨⟨true,94⟩,⟨true,43⟩⟩], [
        ⟨⟨false,1815451421516⟩,⟨false,1816047414776⟩⟩,
        ⟨⟨true,203689055342⟩,⟨true,203526970775⟩⟩,
        ⟨⟨false,22848410671⟩,⟨false,22877534380⟩⟩, ⟨⟨true,2573041849⟩,⟨true,2568513022⟩⟩,
        ⟨⟨false,289130180⟩,⟨false,289784259⟩⟩, ⟨⟨true,32680335⟩,⟨true,32589978⟩⟩,
        ⟨⟨false,3678281⟩,⟨false,3690422⟩⟩, ⟨⟨true,417297⟩,⟨true,415678⟩⟩,
        ⟨⟨false,47025⟩,⟨false,47260⟩⟩, ⟨⟨true,5378⟩,⟨true,5306⟩⟩,
        ⟨⟨false,579⟩,⟨false,631⟩⟩, ⟨⟨true,94⟩,⟨true,43⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3138539979555⟩,⟨false,3139520112696⟩⟩, [
        ⟨⟨false,3120838751387⟩,⟨false,3121828477607⟩⟩,
        ⟨⟨true,331016516693⟩,⟨true,330747530787⟩⟩,
        ⟨⟨false,35267330642⟩,⟨false,35313748919⟩⟩, ⟨⟨true,3789642113⟩,⟨true,3782734882⟩⟩,
        ⟨⟨false,408028448⟩,⟨false,408984440⟩⟩, ⟨⟨true,44376613⟩,⟨true,44249692⟩⟩,
        ⟨⟨false,4823257⟩,⟨false,4839722⟩⟩, ⟨⟨true,530395⟩,⟨true,528247⟩⟩,
        ⟨⟨false,58086⟩,⟨false,58421⟩⟩, ⟨⟨true,6500⟩,⟨true,6374⟩⟩,
        ⟨⟨false,665⟩,⟨false,764⟩⟩, ⟨⟨true,130⟩,⟨true,30⟩⟩], [
        ⟨⟨false,3138539979555⟩,⟨false,3139520112696⟩⟩,
        ⟨⟨true,332915137924⟩,⟨true,332646197108⟩⟩,
        ⟨⟨false,35472137620⟩,⟨false,35518658461⟩⟩, ⟨⟨true,3811876429⟩,⟨true,3804946277⟩⟩,
        ⟨⟨false,410449586⟩,⟨false,411409383⟩⟩, ⟨⟨true,44642361⟩,⟨true,44514874⟩⟩,
        ⟨⟨false,4852440⟩,⟨false,4868975⟩⟩, ⟨⟨true,533627⟩,⟨true,531471⟩⟩,
        ⟨⟨false,58444⟩,⟨false,58777⟩⟩, ⟨⟨true,6540⟩,⟨true,6415⟩⟩,
        ⟨⟨false,668⟩,⟨false,768⟩⟩, ⟨⟨true,130⟩,⟨true,30⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,4094811900553⟩,⟨false,4096033424580⟩⟩, [
        ⟨⟨false,4073810189709⟩,⟨false,4075044057410⟩⟩,
        ⟨⟨true,410182441766⟩,⟨true,409843267996⟩⟩,
        ⟨⟨false,41848980447⟩,⟨false,41905512348⟩⟩, ⟨⟨true,4339899828⟩,⟨true,4331782393⟩⟩,
        ⟨⟨false,453944062⟩,⟨false,455032783⟩⟩, ⟨⟨true,48239623⟩,⟨true,48098835⟩⟩,
        ⟨⟨false,5146685⟩,⟨false,5164583⟩⟩, ⟨⟨true,557790⟩,⟨true,555475⟩⟩,
        ⟨⟨false,60362⟩,⟨false,60758⟩⟩, ⟨⟨true,6720⟩,⟨true,6544⟩⟩,
        ⟨⟨false,657⟩,⟨false,805⟩⟩, ⟨⟨true,162⟩,⟨true,14⟩⟩], [
        ⟨⟨false,4094811900553⟩,⟨false,4096033424580⟩⟩,
        ⟨⟨true,412356349188⟩,⟨true,412017265633⟩⟩,
        ⟨⟨false,42076812941⟩,⟨false,42133459455⟩⟩, ⟨⟨true,4364066782⟩,⟨true,4355924057⟩⟩,
        ⟨⟨false,456527401⟩,⟨false,457620246⟩⟩, ⟨⟨true,48519070⟩,⟨true,48377678⟩⟩,
        ⟨⟨false,5177023⟩,⟨false,5194994⟩⟩, ⟨⟨true,561122⟩,⟨true,558795⟩⟩,
        ⟨⟨false,60727⟩,⟨false,61121⟩⟩, ⟨⟨true,6761⟩,⟨true,6587⟩⟩,
        ⟨⟨false,660⟩,⟨false,809⟩⟩, ⟨⟨true,162⟩,⟨true,14⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4780240311492⟩,⟨false,4781608907501⟩⟩, [
        ⟨⟨false,4757631417548⟩,⟨false,4759014113188⟩⟩,
        ⟨⟨true,456961522131⟩,⟨true,456576343622⟩⟩,
        ⟨⟨false,45054918983⟩,⟨false,45117147969⟩⟩, ⟨⟨true,4561224630⟩,⟨true,4552534155⟩⟩,
        ⟨⟨false,469199815⟩,⟨false,470341065⟩⟩, ⟨⟨true,49302242⟩,⟨true,49156861⟩⟩,
        ⟨⟨false,5220301⟩,⟨false,5238614⟩⟩, ⟨⟨true,562984⟩,⟨true,560594⟩⟩,
        ⟨⟨false,60699⟩,⟨false,61146⟩⟩, ⟨⟨true,6769⟩,⟨true,6545⟩⟩,
        ⟨⟨false,641⟩,⟨false,837⟩⟩, ⟨⟨true,194⟩,⟨false,2⟩⟩], [
        ⟨⟨false,4780240311492⟩,⟨false,4781608907501⟩⟩,
        ⟨⟨true,459246066370⟩,⟨true,458861007878⟩⟩,
        ⟨⟨false,45290399498⟩,⟨false,45352747526⟩⟩, ⟨⟨true,4585922777⟩,⟨true,4577206240⟩⟩,
        ⟨⟨false,471820069⟩,⟨false,472965525⟩⟩, ⟨⟨true,49584275⟩,⟨true,49438280⟩⟩,
        ⟨⟨false,5250819⟩,⟨false,5269207⟩⟩, ⟨⟨true,566328⟩,⟨true,563927⟩⟩,
        ⟨⟨false,61064⟩,⟨false,61510⟩⟩, ⟨⟨true,6810⟩,⟨true,6588⟩⟩,
        ⟨⟨false,644⟩,⟨false,841⟩⟩, ⟨⟨true,194⟩,⟨false,2⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5267466930574⟩,⟨false,5268921647153⟩⟩, [
        ⟨⟨false,5244152627740⟩,⟨false,5245622479996⟩⟩,
        ⟨⟨true,483076021397⟩,⟨true,482660668763⟩⟩,
        ⟨⟨false,46462125972⟩,⟨false,46527414436⟩⟩, ⟨⟨true,4637848174⟩,⟨true,4628910866⟩⟩,
        ⟨⟨false,473369426⟩,⟨false,474528760⟩⟩, ⟨⟨true,49532420⟩,⟨true,49385753⟩⟩,
        ⟨⟨false,5232918⟩,⟨false,5251351⟩⟩, ⟨⟨true,563714⟩,⟨true,561271⟩⟩,
        ⟨⟨false,60714⟩,⟨false,61209⟩⟩, ⟨⟨true,6801⟩,⟨true,6529⟩⟩,
        ⟨⟨false,625⟩,⟨false,869⟩⟩, ⟨⟨true,226⟩,⟨false,18⟩⟩], [
        ⟨⟨false,5267466930574⟩,⟨false,5268921647153⟩⟩,
        ⟨⟨true,485398836715⟩,⟨true,484983619409⟩⟩,
        ⟨⟨false,46699696654⟩,⟨false,46765105639⟩⟩, ⟨⟨true,4662661282⟩,⟨true,4653697700⟩⟩,
        ⟨⟨false,475996014⟩,⟨false,477159572⟩⟩, ⟨⟨true,49814805⟩,⟨true,49667525⟩⟩,
        ⟨⟨false,5263456⟩,⟨false,5281961⟩⟩, ⟨⟨true,567059⟩,⟨true,564606⟩⟩,
        ⟨⟨false,61079⟩,⟨false,61573⟩⟩, ⟨⟨true,6842⟩,⟨true,6572⟩⟩,
        ⟨⟨false,628⟩,⟨false,873⟩⟩, ⟨⟨true,226⟩,⟨false,18⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5610936384583⟩,⟨false,5612438840282⟩⟩, [
        ⟨⟨false,5587359638277⟩,⟨false,5588877777079⟩⟩,
        ⟨⟨true,496418534511⟩,⟨true,495983314944⟩⟩,
        ⟨⟨false,46985494883⟩,⟨false,47052305809⟩⟩, ⟨⟨true,4658734444⟩,⟨true,4649705732⟩⟩,
        ⟨⟨false,474204511⟩,⟨false,475368838⟩⟩, ⟨⟨true,49566563⟩,⟨true,49419607⟩⟩,
        ⟨⟨false,5234281⟩,⟨false,5252774⟩⟩, ⟨⟨true,563797⟩,⟨true,561303⟩⟩,
        ⟨⟨false,60698⟩,⟨false,61241⟩⟩, ⟨⟨true,6833⟩,⟨true,6513⟩⟩,
        ⟨⟨false,609⟩,⟨false,901⟩⟩, ⟨⟨true,258⟩,⟨false,34⟩⟩], [
        ⟨⟨false,5610936384583⟩,⟨false,5612438840282⟩⟩,
        ⟨⟨true,498751771394⟩,⟨true,498316693061⟩⟩,
        ⟨⟨false,47223484317⟩,⟨false,47290416187⟩⟩, ⟨⟨true,4683564579⟩,⟨true,4674509554⟩⟩,
        ⟨⟨false,476831794⟩,⟨false,478000352⟩⟩, ⟨⟨true,49848975⟩,⟨true,49701409⟩⟩,
        ⟨⟨false,5264821⟩,⟨false,5283385⟩⟩, ⟨⟨true,567142⟩,⟨true,564638⟩⟩,
        ⟨⟨false,61063⟩,⟨false,61605⟩⟩, ⟨⟨true,6874⟩,⟨true,6556⟩⟩,
        ⟨⟨false,612⟩,⟨false,905⟩⟩, ⟨⟨true,258⟩,⟨false,34⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5851059206152⟩,⟨false,5852585979568⟩⟩, [
        ⟨⟨false,5827411105161⟩,⟨false,5828953799099⟩⟩,
        ⟨⟨true,502181895596⟩,⟨true,501733502069⟩⟩,
        ⟨⟨false,47127616137⟩,⟨false,47195081253⟩⟩, ⟨⟨true,4662371719⟩,⟨true,4653317563⟩⟩,
        ⟨⟨false,474298523⟩,⟨false,475463791⟩⟩, ⟨⟨true,49569112⟩,⟨true,49422085⟩⟩,
        ⟨⟨false,5234324⟩,⟨false,5252866⟩⟩, ⟨⟨true,563829⟩,⟨true,561287⟩⟩,
        ⟨⟨false,60682⟩,⟨false,61273⟩⟩, ⟨⟨true,6865⟩,⟨true,6497⟩⟩,
        ⟨⟨false,593⟩,⟨false,933⟩⟩, ⟨⟨true,290⟩,⟨false,50⟩⟩], [
        ⟨⟨false,5851059206152⟩,⟨false,5852585979568⟩⟩,
        ⟨⟨true,504516944397⟩,⟨true,504068693437⟩⟩,
        ⟨⟨false,47365652775⟩,⟨false,47433238927⟩⟩, ⟨⟨true,4687203113⟩,⟨true,4678122637⟩⟩,
        ⟨⟨false,476925840⟩,⟨false,478095334⟩⟩, ⟨⟨true,49851526⟩,⟨true,49703889⟩⟩,
        ⟨⟨false,5264864⟩,⟨false,5283477⟩⟩, ⟨⟨true,567174⟩,⟨true,564622⟩⟩,
        ⟨⟨false,61047⟩,⟨false,61637⟩⟩, ⟨⟨true,6906⟩,⟨true,6540⟩⟩,
        ⟨⟨false,596⟩,⟨false,937⟩⟩, ⟨⟨true,290⟩,⟨false,50⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,6017541082241⟩,⟨false,6019078443912⟩⟩, [
        ⟨⟨false,5993884599071⟩,⟨false,5995437937239⟩⟩,
        ⟨⟨true,503692652369⟩,⟨true,503235434652⟩⟩,
        ⟨⟨false,47144231759⟩,⟨false,47211881126⟩⟩, ⟨⟨true,4662578564⟩,⟨true,4653521015⟩⟩,
        ⟨⟨false,474301145⟩,⟨false,475466510⟩⟩, ⟨⟨true,49569175⟩,⟨true,49422100⟩⟩,
        ⟨⟨false,5234308⟩,⟨false,5252898⟩⟩, ⟨⟨true,563861⟩,⟨true,561271⟩⟩,
        ⟨⟨false,60666⟩,⟨false,61305⟩⟩, ⟨⟨true,6897⟩,⟨true,6481⟩⟩,
        ⟨⟨false,577⟩,⟨false,965⟩⟩, ⟨⟨true,322⟩,⟨false,66⟩⟩], [
        ⟨⟨false,6017541082241⟩,⟨false,6019078443912⟩⟩,
        ⟨⟨true,506027803747⟩,⟨true,505570728598⟩⟩,
        ⟨⟨false,47382269732⟩,⟨false,47450040136⟩⟩, ⟨⟨true,4687409978⟩,⟨true,4678326106⟩⟩,
        ⟨⟨false,476928463⟩,⟨false,478098053⟩⟩, ⟨⟨true,49851589⟩,⟨true,49703904⟩⟩,
        ⟨⟨false,5264848⟩,⟨false,5283509⟩⟩, ⟨⟨true,567206⟩,⟨true,564606⟩⟩,
        ⟨⟨false,61031⟩,⟨false,61669⟩⟩, ⟨⟨true,6938⟩,⟨true,6524⟩⟩,
        ⟨⟨false,580⟩,⟨false,969⟩⟩, ⟨⟨true,322⟩,⟨false,66⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,6132008160767⟩,⟨false,6133552760643⟩⟩, [
        ⟨⟨false,6108348569329⟩,⟨false,6109909173759⟩⟩,
        ⟨⟨true,503014462844⟩,⟨true,502551249604⟩⟩,
        ⟨⟨false,47150379854⟩,⟨false,47218109685⟩⟩, ⟨⟨true,4662515712⟩,⟨true,4653456942⟩⟩,
        ⟨⟨false,474301815⟩,⟨false,475467241⟩⟩, ⟨⟨true,49569188⟩,⟨true,49422065⟩⟩,
        ⟨⟨false,5234292⟩,⟨false,5252930⟩⟩, ⟨⟨true,563878⟩,⟨true,561240⟩⟩,
        ⟨⟨false,60650⟩,⟨false,61337⟩⟩, ⟨⟨true,6914⟩,⟨true,6450⟩⟩,
        ⟨⟨false,561⟩,⟨false,997⟩⟩, ⟨⟨true,339⟩,⟨false,97⟩⟩], [
        ⟨⟨false,6132008160767⟩,⟨false,6133552760643⟩⟩,
        ⟨⟨true,505349582349⟩,⟨true,504886511959⟩⟩,
        ⟨⟨false,47388418175⟩,⟨false,47456269044⟩⟩, ⟨⟨true,4687347122⟩,⟨true,4678262029⟩⟩,
        ⟨⟨false,476929133⟩,⟨false,478098784⟩⟩, ⟨⟨true,49851602⟩,⟨true,49703869⟩⟩,
        ⟨⟨false,5264832⟩,⟨false,5283541⟩⟩, ⟨⟨true,567223⟩,⟨true,564575⟩⟩,
        ⟨⟨false,61015⟩,⟨false,61701⟩⟩, ⟨⟨true,6955⟩,⟨true,6493⟩⟩,
        ⟨⟨false,564⟩,⟨false,1001⟩⟩, ⟨⟨true,339⟩,⟨false,97⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6210058220649⟩,⟨false,6211611037610⟩⟩, [
        ⟨⟨false,6186380619014⟩,⟨false,6187949519477⟩⟩,
        ⟨⟨true,501376461952⟩,⟨true,500909110884⟩⟩,
        ⟨⟨false,47186234004⟩,⟨false,47254128819⟩⟩, ⟨⟨true,4661700761⟩,⟨true,4652636229⟩⟩,
        ⟨⟨false,474320949⟩,⟨false,475486583⟩⟩, ⟨⟨true,49568748⟩,⟨true,49421573⟩⟩,
        ⟨⟨false,5234282⟩,⟨false,5252968⟩⟩, ⟨⟨true,563894⟩,⟨true,561208⟩⟩,
        ⟨⟨false,60634⟩,⟨false,61369⟩⟩, ⟨⟨true,6930⟩,⟨true,6418⟩⟩,
        ⟨⟨false,545⟩,⟨false,1029⟩⟩, ⟨⟨true,355⟩,⟨false,129⟩⟩], [
        ⟨⟨false,6210058220649⟩,⟨false,6211611037610⟩⟩,
        ⟨⟨true,503711171962⟩,⟨true,503243964794⟩⟩,
        ⟨⟨false,47424281944⟩,⟨false,47492297798⟩⟩, ⟨⟨true,4686531941⟩,⟨true,4677441086⟩⟩,
        ⟨⟨false,476948274⟩,⟨false,478118134⟩⟩, ⟨⟨true,49851161⟩,⟨true,49703377⟩⟩,
        ⟨⟨false,5264822⟩,⟨false,5283579⟩⟩, ⟨⟨true,567239⟩,⟨true,564543⟩⟩,
        ⟨⟨false,60999⟩,⟨false,61733⟩⟩, ⟨⟨true,6971⟩,⟨true,6461⟩⟩,
        ⟨⟨false,548⟩,⟨false,1033⟩⟩, ⟨⟨true,355⟩,⟨false,129⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6262836354264⟩,⟨false,6264396963162⟩⟩, [
        ⟨⟨false,6239123731246⟩,⟨false,6240700515464⟩⟩,
        ⟨⟨true,499471170662⟩,⟨true,499000926889⟩⟩,
        ⟨⟨false,47256061453⟩,⟨false,47324154260⟩⟩, ⟨⟨true,4659105479⟩,⟨true,4650030149⟩⟩,
        ⟨⟨false,474418688⟩,⟨false,475584911⟩⟩, ⟨⟨true,49565042⟩,⟨true,49417795⟩⟩,
        ⟨⟨false,5234403⟩,⟨false,5253137⟩⟩, ⟨⟨true,563910⟩,⟨true,561176⟩⟩,
        ⟨⟨false,60618⟩,⟨false,61401⟩⟩, ⟨⟨true,6946⟩,⟨true,6386⟩⟩,
        ⟨⟨false,529⟩,⟨false,1061⟩⟩, ⟨⟨true,371⟩,⟨false,161⟩⟩], [
        ⟨⟨false,6262836354264⟩,⟨false,6264396963162⟩⟩,
        ⟨⟨true,501804579026⟩,⟨true,501334480835⟩⟩,
        ⟨⟨false,47494158432⟩,⟨false,47562372272⟩⟩, ⟨⟨true,4683934788⟩,⟨true,4674833133⟩⟩,
        ⟨⟨false,477046086⟩,⟨false,478216534⟩⟩, ⟨⟨true,49847453⟩,⟨true,49699595⟩⟩,
        ⟨⟨false,5264943⟩,⟨false,5283748⟩⟩, ⟨⟨true,567255⟩,⟨true,564511⟩⟩,
        ⟨⟨false,60983⟩,⟨false,61765⟩⟩, ⟨⟨true,6987⟩,⟨true,6429⟩⟩,
        ⟨⟨false,532⟩,⟨false,1065⟩⟩, ⟨⟨true,371⟩,⟨false,161⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6298229809411⟩,⟨false,6299797153747⟩⟩, [
        ⟨⟨false,6274470175554⟩,⟨false,6276053779978⟩⟩,
        ⟨⟨true,497657118966⟩,⟨true,497184830393⟩⟩,
        ⟨⟨false,47349836019⟩,⟨false,47418125220⟩⟩, ⟨⟨true,4654222988⟩,⟨true,4645132986⟩⟩,
        ⟨⟨false,474674673⟩,⟨false,475841940⟩⟩, ⟨⟨true,49551551⟩,⟨true,49404192⟩⟩,
        ⟨⟨false,5235099⟩,⟨false,5253883⟩⟩, ⟨⟨true,563895⟩,⟨true,561113⟩⟩,
        ⟨⟨false,60602⟩,⟨false,61433⟩⟩, ⟨⟨true,6962⟩,⟨true,6354⟩⟩,
        ⟨⟨false,513⟩,⟨false,1093⟩⟩, ⟨⟨true,387⟩,⟨false,193⟩⟩], [
        ⟨⟨false,6298229809411⟩,⟨false,6299797153747⟩⟩,
        ⟨⟨true,499988079753⟩,⟨true,499515938704⟩⟩,
        ⟨⟨false,47588061341⟩,⟨false,47656471579⟩⟩, ⟨⟨true,4679045521⟩,⟨true,4669929187⟩⟩,
        ⟨⟨false,477302434⟩,⟨false,478473924⟩⟩, ⟨⟨true,49833942⟩,⟨true,49685971⟩⟩,
        ⟨⟨false,5265640⟩,⟨false,5284495⟩⟩, ⟨⟨true,567240⟩,⟨true,564448⟩⟩,
        ⟨⟨false,60967⟩,⟨false,61797⟩⟩, ⟨⟨true,7003⟩,⟨true,6397⟩⟩,
        ⟨⟨false,516⟩,⟨false,1097⟩⟩, ⟨⟨true,387⟩,⟨false,193⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6321768377373⟩,⟨false,6323341212751⟩⟩, [
        ⟨⟨false,6297956317329⟩,⟨false,6299545482126⟩⟩,
        ⟨⟨true,496093297638⟩,⟨true,495619551506⟩⟩,
        ⟨⟨false,47454411778⟩,⟨false,47522878141⟩⟩, ⟨⟨true,4647199405⟩,⟨true,4638092389⟩⟩,
        ⟨⟨false,475148409⟩,⟨false,476317193⟩⟩, ⟨⟨true,49519484⟩,⟨true,49371955⟩⟩,
        ⟨⟨false,5237258⟩,⟨false,5256099⟩⟩, ⟨⟨true,563771⟩,⟨true,560938⟩⟩,
        ⟨⟨false,60588⟩,⟨false,61467⟩⟩, ⟨⟨true,6978⟩,⟨true,6322⟩⟩,
        ⟨⟨false,497⟩,⟨false,1125⟩⟩, ⟨⟨true,403⟩,⟨false,225⟩⟩], [
        ⟨⟨false,6321768377373⟩,⟨false,6323341212751⟩⟩,
        ⟨⟨true,498420737439⟩,⟨true,497947140673⟩⟩,
        ⟨⟨false,47692874600⟩,⟨false,47761462043⟩⟩, ⟨⟨true,4672005850⟩,⟨true,4662872489⟩⟩,
        ⟨⟨false,477777265⟩,⟨false,478950270⟩⟩, ⟨⟨true,49801800⟩,⟨true,49653659⟩⟩,
        ⟨⟨false,5267806⟩,⟨false,5286719⟩⟩, ⟨⟨true,567115⟩,⟨true,564273⟩⟩,
        ⟨⟨false,60953⟩,⟨false,61831⟩⟩, ⟨⟨true,7019⟩,⟨true,6365⟩⟩,
        ⟨⟨false,500⟩,⟨false,1129⟩⟩, ⟨⟨true,403⟩,⟨false,225⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6337293150339⟩,⟨false,6338870279332⟩⟩, [
        ⟨⟨false,6313428882853⟩,⟨false,6315022393407⟩⟩,
        ⟨⟨true,494825919040⟩,⟨true,494351118462⟩⟩,
        ⟨⟨false,47558521329⟩,⟨false,47627138906⟩⟩, ⟨⟨true,4638622468⟩,⟨true,4629497795⟩⟩,
        ⟨⟨false,475857039⟩,⟨false,477027722⟩⟩, ⟨⟨true,49460790⟩,⟨true,49313026⟩⟩,
        ⟨⟨false,5242114⟩,⟨false,5261020⟩⟩, ⟨⟨true,563390⟩,⟨true,560504⟩⟩,
        ⟨⟨false,60598⟩,⟨false,61525⟩⟩, ⟨⟨true,6994⟩,⟨true,6290⟩⟩,
        ⟨⟨false,481⟩,⟨false,1157⟩⟩, ⟨⟨true,419⟩,⟨false,257⟩⟩], [
        ⟨⟨false,6337293150339⟩,⟨false,6338870279332⟩⟩,
        ⟨⟨true,497149057746⟩,⟨true,496674408243⟩⟩,
        ⟨⟨false,47797339513⟩,⟨false,47866078249⟩⟩, ⟨⟨true,4663399468⟩,⟨true,4654248429⟩⟩,
        ⟨⟨false,478488343⟩,⟨false,479663249⟩⟩, ⟨⟨true,49742902⟩,⟨true,49594525⟩⟩,
        ⟨⟨false,5272678⟩,⟨false,5291657⟩⟩, ⟨⟨true,566729⟩,⟨true,563838⟩⟩,
        ⟨⟨false,60963⟩,⟨false,61889⟩⟩, ⟨⟨true,7035⟩,⟨true,6333⟩⟩,
        ⟨⟨false,484⟩,⟨false,1161⟩⟩, ⟨⟨true,419⟩,⟨false,257⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6347447652124⟩,⟨false,6349028032214⟩⟩, [
        ⟨⟨false,6323535281951⟩,⟨false,6325132080224⟩⟩,
        ⟨⟨true,493842562593⟩,⟨true,493366985795⟩⟩,
        ⟨⟨false,47654397973⟩,⟨false,47723139982⟩⟩, ⟨⟨true,4629255272⟩,⟨true,4620113565⟩⟩,
        ⟨⟨false,476774110⟩,⟨false,477946937⟩⟩, ⟨⟨true,49370844⟩,⟨true,49222778⟩⟩,
        ⟨⟨false,5250935⟩,⟨false,5269917⟩⟩, ⟨⟨true,562542⟩,⟨true,559606⟩⟩,
        ⟨⟨false,60659⟩,⟨false,61635⟩⟩, ⟨⟨true,7010⟩,⟨true,6258⟩⟩,
        ⟨⟨false,465⟩,⟨false,1189⟩⟩, ⟨⟨true,435⟩,⟨false,289⟩⟩], [
        ⟨⟨false,6347447652124⟩,⟨false,6349028032214⟩⟩,
        ⟨⟨true,496161001538⟩,⟨true,495685577068⟩⟩,
        ⟨⟨false,47893676270⟩,⟨false,47962539571⟩⟩, ⟨⟨true,4653987133⟩,⟨true,4644819024⟩⟩,
        ⟨⟨false,479409850⟩,⟨false,480586906⟩⟩, ⟨⟨true,49652516⟩,⟨true,49503841⟩⟩,
        ⟨⟨false,5281540⟩,⟨false,5300597⟩⟩, ⟨⟨true,565879⟩,⟨true,562936⟩⟩,
        ⟨⟨false,61025⟩,⟨false,61999⟩⟩, ⟨⟨true,7051⟩,⟨true,6301⟩⟩,
        ⟨⟨false,468⟩,⟨false,1193⟩⟩, ⟨⟨true,435⟩,⟨false,289⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6354034537775⟩,⟨false,6355617315969⟩⟩, [
        ⟨⟨false,6330080329323⟩,⟨false,6331679549758⟩⟩,
        ⟨⟨true,493104597432⟩,⟨true,492628451721⟩⟩,
        ⟨⟨false,47737732903⟩,⟨false,47806574541⟩⟩, ⟨⟨true,4619830175⟩,⟨true,4610672903⟩⟩,
        ⟨⟨false,477841723⟩,⟨false,479016824⟩⟩, ⟨⟨true,49249740⟩,⟨true,49101325⟩⟩,
        ⟨⟨false,5264674⟩,⟨false,5283744⟩⟩, ⟨⟨true,561001⟩,⟨true,558011⟩⟩,
        ⟨⟨false,60813⟩,⟨false,61838⟩⟩, ⟨⟨true,7014⟩,⟨true,6214⟩⟩,
        ⟨⟨false,449⟩,⟨false,1221⟩⟩, ⟨⟨true,451⟩,⟨false,321⟩⟩], [
        ⟨⟨false,6354034537775⟩,⟨false,6355617315969⟩⟩,
        ⟨⟨true,495418304391⟩,⟨true,494942311721⟩⟩,
        ⟨⟨false,47977547211⟩,⟨false,48046510321⟩⟩, ⟨⟨true,4644501227⟩,⟨true,4635317503⟩⟩,
        ⟨⟨false,480484372⟩,⟨false,481663711⟩⟩, ⟨⟨true,49530627⟩,⟨true,49381601⟩⟩,
        ⟨⟨false,5295366⟩,⟨false,5314513⟩⟩, ⟨⟨true,564325⟩,⟨true,561331⟩⟩,
        ⟨⟨false,61181⟩,⟨false,62203⟩⟩, ⟨⟨true,7055⟩,⟨true,6256⟩⟩,
        ⟨⟨false,452⟩,⟨false,1225⟩⟩, ⟨⟨true,451⟩,⟨false,321⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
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
    ⟨true, ⟨⟨false,5305544177819⟩,⟨false,5311934548198⟩⟩, [
        ⟨⟨false,5273372396272⟩,⟨false,5279767312215⟩⟩,
        ⟨⟨true,581947013553⟩,⟨true,580801557241⟩⟩,
        ⟨⟨false,64054861232⟩,⟨false,64230520564⟩⟩, ⟨⟨true,7098768110⟩,⟨true,7073845604⟩⟩,
        ⟨⟨false,782224713⟩,⟨false,785599959⟩⟩, ⟨⟨true,87054143⟩,⟨true,86610873⟩⟩,
        ⟨⟨false,9602171⟩,⟨false,9659162⟩⟩, ⟨⟨true,1073118⟩,⟨true,1065878⟩⟩,
        ⟨⟨false,118449⟩,⟨false,119386⟩⟩, ⟨⟨true,13317⟩,⟨true,13163⟩⟩,
        ⟨⟨false,1445⟩,⟨false,1510⟩⟩, ⟨⟨true,191⟩,⟨true,136⟩⟩], [
        ⟨⟨false,5305544177819⟩,⟨false,5311934548198⟩⟩,
        ⟨⟨true,585502171747⟩,⟨true,584354449094⟩⟩,
        ⟨⟨false,64447742537⟩,⟨false,64623962761⟩⟩, ⟨⟨true,7142366685⟩,⟨true,7117347257⟩⟩,
        ⟨⟨false,787047603⟩,⟨false,790437499⟩⟩, ⟨⟨true,87591585⟩,⟨true,87146246⟩⟩,
        ⟨⟨false,9661675⟩,⟨false,9718943⟩⟩, ⟨⟨true,1079780⟩,⟨true,1072498⟩⟩,
        ⟨⟨false,119187⟩,⟨false,120127⟩⟩, ⟨⟨true,13399⟩,⟨true,13243⟩⟩,
        ⟨⟨false,1450⟩,⟨false,1517⟩⟩, ⟨⟨true,191⟩,⟨true,137⟩⟩, ⟨⟨true,9⟩,⟨false,45⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,8662681466991⟩,⟨false,8672616917916⟩⟩, [
        ⟨⟨false,8615033029139⟩,⟨false,8624979127107⟩⟩,
        ⟨⟨true,903254743364⟩,⟨true,901503192874⟩⟩,
        ⟨⟨false,94888094146⟩,⟨false,95147955520⟩⟩, ⟨⟨true,10079074512⟩,⟨true,10043503328⟩⟩,
        ⟨⟨false,1068742822⟩,⟨false,1073394492⟩⟩, ⟨⟨true,114893304⟩,⟨true,114302180⟩⟩,
        ⟨⟨false,12282970⟩,⟨false,12356717⟩⟩, ⟨⟨true,1334956⟩,⟨true,1325820⟩⟩,
        ⟨⟨false,143680⟩,⟨false,144857⟩⟩, ⟨⟨true,15819⟩,⟨true,15595⟩⟩,
        ⟨⟨false,1659⟩,⟨false,1777⟩⟩, ⟨⟨true,240⟩,⟨true,134⟩⟩], [
        ⟨⟨false,8662681466991⟩,⟨false,8672616917916⟩⟩,
        ⟨⟨true,908301208861⟩,⟨true,906546707549⟩⟩,
        ⟨⟨false,95424794629⟩,⟨false,95685407641⟩⟩, ⟨⟨true,10136603672⟩,⟨true,10100904883⟩⟩,
        ⟨⟨false,1074911385⟩,⟨false,1079581880⟩⟩, ⟨⟨true,115561761⟩,⟨true,114968044⟩⟩,
        ⟨⟨false,12355151⟩,⟨false,12429236⟩⟩, ⟨⟨true,1342858⟩,⟨true,1333674⟩⟩,
        ⟨⟨false,144539⟩,⟨false,145720⟩⟩, ⟨⟨true,15914⟩,⟨true,15687⟩⟩,
        ⟨⟨false,1666⟩,⟨false,1785⟩⟩, ⟨⟨true,240⟩,⟨true,135⟩⟩, ⟨⟨true,25⟩,⟨false,77⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,10768710757434⟩,⟨false,10780557571058⟩⟩, [
        ⟨⟨false,10714012042708⟩,⟨false,10725874343119⟩⟩,
        ⟨⟨true,1075097770149⟩,⟨true,1073031684553⟩⟩,
        ⟨⟨false,108940499182⟩,⟨false,109239328496⟩⟩,
        ⟨⟨true,11237455592⟩,⟨true,11197578393⟩⟩, ⟨⟨false,1163752192⟩,⟨false,1168851215⟩⟩,
        ⟨⟨true,122778218⟩,⟨true,122142333⟩⟩, ⟨⟨false,12931416⟩,⟨false,13009559⟩⟩,
        ⟨⟨true,1389145⟩,⟨true,1379558⟩⟩, ⟨⟨false,148123⟩,⟨false,149384⟩⟩,
        ⟨⟨true,16220⟩,⟨true,15941⟩⟩, ⟨⟨false,1664⟩,⟨false,1834⟩⟩, ⟨⟨true,272⟩,⟨true,118⟩⟩], [
        ⟨⟨false,10768710757434⟩,⟨false,10780557571058⟩⟩,
        ⟨⟨true,1080723411191⟩,⟨true,1078654217926⟩⟩,
        ⟨⟨false,109524867794⟩,⟨false,109824508166⟩⟩,
        ⟨⟨true,11298927170⟩,⟨true,11258913550⟩⟩, ⟨⟨false,1170246107⟩,⟨false,1175365014⟩⟩,
        ⟨⟨true,123473757⟩,⟨true,122835170⟩⟩, ⟨⟨false,13005837⟩,⟨false,13084331⟩⟩,
        ⟨⟨true,1397232⟩,⟨true,1387598⟩⟩, ⟨⟨false,148996⟩,⟨false,150262⟩⟩,
        ⟨⟨true,16315⟩,⟨true,16037⟩⟩, ⟨⟨false,1671⟩,⟨false,1842⟩⟩, ⟨⟨true,272⟩,⟨true,119⟩⟩,
        ⟨⟨true,41⟩,⟨false,109⟩⟩, ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,12078543520492⟩,⟨false,12091384787435⟩⟩, [
        ⟨⟨false,12020857268414⟩,⟨false,12033717153634⟩⟩,
        ⟨⟨true,1163321809851⟩,⟨true,1161095167165⟩⟩,
        ⟨⟨false,114896872271⟩,⟨false,115213030752⟩⟩,
        ⟨⟨true,11643422797⟩,⟨true,11601919269⟩⟩, ⟨⟨false,1191297811⟩,⟨false,1196539049⟩⟩,
        ⟨⟨true,124673157⟩,⟨true,124025325⟩⟩, ⟨⟨false,13060549⟩,⟨false,13139697⟩⟩,
        ⟨⟨true,1398129⟩,⟨true,1388427⟩⟩, ⟨⟨false,148713⟩,⟨false,150026⟩⟩,
        ⟨⟨true,16287⟩,⟨true,15959⟩⟩, ⟨⟨false,1648⟩,⟨false,1866⟩⟩, ⟨⟨true,304⟩,⟨true,102⟩⟩], [
        ⟨⟨false,12078543520492⟩,⟨false,12091384787435⟩⟩,
        ⟨⟨true,1169150270548⟩,⟨true,1166920506868⟩⟩,
        ⟨⟨false,115495057099⟩,⟨false,115812043292⟩⟩,
        ⟨⟨true,11705841088⟩,⟨true,11664198900⟩⟩, ⟨⟨false,1197856504⟩,⟨false,1203117858⟩⟩,
        ⟨⟨true,125373173⟩,⟨true,124722619⟩⟩, ⟨⟨false,13135280⟩,⟨false,13214782⟩⟩,
        ⟨⟨true,1406241⟩,⟨true,1396486⟩⟩, ⟨⟨false,149586⟩,⟨false,150906⟩⟩,
        ⟨⟨true,16382⟩,⟨true,16055⟩⟩, ⟨⟨false,1655⟩,⟨false,1874⟩⟩, ⟨⟨true,304⟩,⟨true,103⟩⟩,
        ⟨⟨true,57⟩,⟨false,141⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,12886193948856⟩,⟨false,12899528647320⟩⟩, [
        ⟨⟨false,12827365816846⟩,⟨false,12840720871854⟩⟩,
        ⟨⟨true,1206123444139⟩,⟨true,1203816066526⟩⟩,
        ⟨⟨false,117173595220⟩,⟨false,117497052517⟩⟩,
        ⟨⟨true,11766028986⟩,⟨true,11723968590⟩⟩, ⟨⟨false,1197877696⟩,⟨false,1203158178⟩⟩,
        ⟨⟨true,125032472⟩,⟨true,124381967⟩⟩, ⟨⟨false,13079965⟩,⟨false,13159317⟩⟩,
        ⟨⟨true,1399227⟩,⟨true,1389467⟩⟩, ⟨⟨false,148748⟩,⟨false,150110⟩⟩,
        ⟨⟨true,16319⟩,⟨true,15943⟩⟩, ⟨⟨false,1632⟩,⟨false,1898⟩⟩, ⟨⟨true,336⟩,⟨true,86⟩⟩], [
        ⟨⟨false,12886193948856⟩,⟨false,12899528647320⟩⟩,
        ⟨⟨true,1212013108490⟩,⟨true,1209702619622⟩⟩,
        ⟨⟨false,117775080181⟩,⟨false,118099369290⟩⟩,
        ⟨⟨true,11828626638⟩,⟨true,11786427105⟩⟩, ⟨⟨false,1204446136⟩,⟨false,1209746777⟩⟩,
        ⟨⟨true,125733027⟩,⟨true,125079793⟩⟩, ⟨⟨false,13154726⟩,⟨false,13234434⟩⟩,
        ⟨⟨true,1407340⟩,⟨true,1397527⟩⟩, ⟨⟨false,149621⟩,⟨false,150991⟩⟩,
        ⟨⟨true,16414⟩,⟨true,16039⟩⟩, ⟨⟨false,1639⟩,⟨false,1906⟩⟩, ⟨⟨true,336⟩,⟨true,87⟩⟩,
        ⟨⟨true,73⟩,⟨false,173⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,13379921248373⟩,⟨false,13393484415657⟩⟩, [
        ⟨⟨false,13320722480891⟩,⟨false,13334306829627⟩⟩,
        ⟨⟨true,1225144039682⟩,⟨true,1222796409696⟩⟩,
        ⟨⟨false,117912331662⟩,⟨false,118238628813⟩⟩,
        ⟨⟨true,11795263240⟩,⟨true,11753038990⟩⟩, ⟨⟨false,1199033481⟩,⟨false,1204322655⟩⟩,
        ⟨⟨true,125079317⟩,⟨true,124428342⟩⟩, ⟨⟨false,13081821⟩,⟨false,13161237⟩⟩,
        ⟨⟨true,1399328⟩,⟨true,1389520⟩⟩, ⟨⟨false,148732⟩,⟨false,150142⟩⟩,
        ⟨⟨true,16351⟩,⟨true,15927⟩⟩, ⟨⟨false,1616⟩,⟨false,1930⟩⟩, ⟨⟨true,368⟩,⟨true,70⟩⟩], [
        ⟨⟨false,13379921248373⟩,⟨false,13393484415657⟩⟩,
        ⟨⟨true,1231048283011⟩,⟨true,1228697547718⟩⟩,
        ⟨⟨false,118514396496⟩,⟨false,118841526312⟩⟩,
        ⟨⟨true,11857884247⟩,⟨true,11815520778⟩⟩, ⟨⟨false,1205602863⟩,⟨false,1210912204⟩⟩,
        ⟨⟨true,125779913⟩,⟨true,125126209⟩⟩, ⟨⟨false,13156584⟩,⟨false,13236356⟩⟩,
        ⟨⟨true,1407441⟩,⟨true,1397580⟩⟩, ⟨⟨false,149605⟩,⟨false,151023⟩⟩,
        ⟨⟨true,16446⟩,⟨true,16023⟩⟩, ⟨⟨false,1623⟩,⟨false,1938⟩⟩, ⟨⟨true,368⟩,⟨true,71⟩⟩,
        ⟨⟨true,89⟩,⟨false,205⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,13679152527197⟩,⟨false,13692809835509⟩⟩, [
        ⟨⟨false,13619865359790⟩,⟨false,13633544160619⟩⟩,
        ⟨⟨true,1232311208137⟩,⟨true,1229943433373⟩⟩,
        ⟨⟨false,118088312557⟩,⟨false,118415567779⟩⟩,
        ⟨⟨true,11799749997⟩,⟨true,11757489258⟩⟩, ⟨⟨false,1199148624⟩,⟨false,1204439104⟩⟩,
        ⟨⟨true,125082416⟩,⟨true,124431361⟩⟩, ⟨⟨false,13081880⟩,⟨false,13161344⟩⟩,
        ⟨⟨true,1399360⟩,⟨true,1389504⟩⟩, ⟨⟨false,148716⟩,⟨false,150174⟩⟩,
        ⟨⟨true,16383⟩,⟨true,15911⟩⟩, ⟨⟨false,1600⟩,⟨false,1962⟩⟩, ⟨⟨true,400⟩,⟨true,54⟩⟩], [
        ⟨⟨false,13679152527197⟩,⟨false,13692809835509⟩⟩,
        ⟨⟨true,1238217685384⟩,⟨true,1235846806729⟩⟩,
        ⟨⟨false,118690435228⟩,⟨false,119018523255⟩⟩,
        ⟨⟨true,11862372540⟩,⟨true,11819972573⟩⟩, ⟨⟨false,1205718047⟩,⟨false,1211028695⟩⟩,
        ⟨⟨true,125783013⟩,⟨true,125129229⟩⟩, ⟨⟨false,13156643⟩,⟨false,13236463⟩⟩,
        ⟨⟨true,1407473⟩,⟨true,1397564⟩⟩, ⟨⟨false,149589⟩,⟨false,151055⟩⟩,
        ⟨⟨true,16478⟩,⟨true,16007⟩⟩, ⟨⟨false,1607⟩,⟨false,1970⟩⟩, ⟨⟨true,400⟩,⟨true,55⟩⟩,
        ⟨⟨true,105⟩,⟨false,237⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,13858949745670⟩,⟨false,13872636998669⟩⟩, [
        ⟨⟨false,13799653245987⟩,⟨false,13813362055087⟩⟩,
        ⟨⟨true,1233980975107⟩,⟨true,1231602882072⟩⟩,
        ⟨⟨false,118106804113⟩,⟨false,118434276729⟩⟩,
        ⟨⟨true,11799980829⟩,⟨true,11757716080⟩⟩, ⟨⟨false,1199151546⟩,⟨false,1204442133⟩⟩,
        ⟨⟨true,125082483⟩,⟨true,124431380⟩⟩, ⟨⟨false,13081864⟩,⟨false,13161376⟩⟩,
        ⟨⟨true,1399392⟩,⟨true,1389488⟩⟩, ⟨⟨false,148700⟩,⟨false,150206⟩⟩,
        ⟨⟨true,16415⟩,⟨true,15895⟩⟩, ⟨⟨false,1584⟩,⟨false,1994⟩⟩, ⟨⟨true,432⟩,⟨true,38⟩⟩], [
        ⟨⟨false,13858949745670⟩,⟨false,13872636998669⟩⟩,
        ⟨⟨true,1239887566779⟩,⟨true,1237506369838⟩⟩,
        ⟨⟨false,118708928268⟩,⟨false,119037233697⟩⟩,
        ⟨⟨true,11862603392⟩,⟨true,11820199417⟩⟩, ⟨⟨false,1205720970⟩,⟨false,1211031724⟩⟩,
        ⟨⟨true,125783080⟩,⟨true,125129248⟩⟩, ⟨⟨false,13156627⟩,⟨false,13236495⟩⟩,
        ⟨⟨true,1407505⟩,⟨true,1397548⟩⟩, ⟨⟨false,149573⟩,⟨false,151087⟩⟩,
        ⟨⟨true,16510⟩,⟨true,15991⟩⟩, ⟨⟨false,1591⟩,⟨false,2002⟩⟩, ⟨⟨true,432⟩,⟨true,39⟩⟩,
        ⟨⟨true,121⟩,⟨false,269⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,13966048636098⟩,⟨false,13979752727033⟩⟩, [
        ⟨⟨false,13906749551220⟩,⟨false,13920475224386⟩⟩,
        ⟨⟨true,1233396299289⟩,⟨true,1231012258532⟩⟩,
        ⟨⟨false,118111911834⟩,⟨false,118439457316⟩⟩,
        ⟨⟨true,11799930569⟩,⟨true,11757664767⟩⟩, ⟨⟨false,1199152058⟩,⟨false,1204442705⟩⟩,
        ⟨⟨true,125082498⟩,⟨true,124431347⟩⟩, ⟨⟨false,13081848⟩,⟨false,13161408⟩⟩,
        ⟨⟨true,1399409⟩,⟨true,1389457⟩⟩, ⟨⟨false,148684⟩,⟨false,150238⟩⟩,
        ⟨⟨true,16432⟩,⟨true,15864⟩⟩, ⟨⟨false,1568⟩,⟨false,2026⟩⟩, ⟨⟨true,449⟩,⟨true,7⟩⟩], [
        ⟨⟨false,13966048636098⟩,⟨false,13979752727033⟩⟩,
        ⟨⟨true,1239302865454⟩,⟨true,1236915721021⟩⟩,
        ⟨⟨false,118714036258⟩,⟨false,119042414555⟩⟩,
        ⟨⟨true,11862553129⟩,⟨true,11820148101⟩⟩, ⟨⟨false,1205721482⟩,⟨false,1211032296⟩⟩,
        ⟨⟨true,125783095⟩,⟨true,125129215⟩⟩, ⟨⟨false,13156611⟩,⟨false,13236527⟩⟩,
        ⟨⟨true,1407522⟩,⟨true,1397517⟩⟩, ⟨⟨false,149557⟩,⟨false,151119⟩⟩,
        ⟨⟨true,16527⟩,⟨true,15960⟩⟩, ⟨⟨false,1575⟩,⟨false,2034⟩⟩, ⟨⟨true,449⟩,⟨true,8⟩⟩,
        ⟨⟨true,137⟩,⟨false,301⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,14029290801788⟩,⟨false,14043014843323⟩⟩, [
        ⟨⟨false,13969978063257⟩,⟨false,13983723755092⟩⟩,
        ⟨⟨true,1232113786714⟩,⟨true,1229725786910⟩⟩,
        ⟨⟨false,118139072777⟩,⟨false,118466768026⟩⟩,
        ⟨⟨true,11799332372⟩,⟨true,11757061663⟩⟩, ⟨⟨false,1199165677⟩,⟨false,1204456510⟩⟩,
        ⟨⟨true,125082202⟩,⟨true,124430999⟩⟩, ⟨⟨false,13081835⟩,⟨false,13161443⟩⟩,
        ⟨⟨true,1399425⟩,⟨true,1389425⟩⟩, ⟨⟨false,148668⟩,⟨false,150270⟩⟩,
        ⟨⟨true,16448⟩,⟨true,15832⟩⟩, ⟨⟨false,1552⟩,⟨false,2058⟩⟩, ⟨⟨true,465⟩,⟨false,25⟩⟩], [
        ⟨⟨false,14029290801788⟩,⟨false,14043014843323⟩⟩,
        ⟨⟨true,1238020052123⟩,⟨true,1235628949427⟩⟩,
        ⟨⟨false,118741204062⟩,⟨false,119069732122⟩⟩,
        ⟨⟨true,11861954773⟩,⟨true,11819544836⟩⟩, ⟨⟨false,1205735106⟩,⟨false,1211046105⟩⟩,
        ⟨⟨true,125782799⟩,⟨true,125128867⟩⟩, ⟨⟨false,13156598⟩,⟨false,13236562⟩⟩,
        ⟨⟨true,1407538⟩,⟨true,1397485⟩⟩, ⟨⟨false,149541⟩,⟨false,151151⟩⟩,
        ⟨⟨true,16543⟩,⟨true,15928⟩⟩, ⟨⟨false,1559⟩,⟨false,2066⟩⟩, ⟨⟨true,465⟩,⟨false,24⟩⟩,
        ⟨⟨true,153⟩,⟨false,333⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,14066314829499⟩,⟨false,14080056576547⟩⟩, [
        ⟨⟨false,14006978759571⟩,⟨false,14020742226263⟩⟩,
        ⟨⟨true,1230811795183⟩,⟨true,1228421043300⟩⟩,
        ⟨⟨false,118185562851⟩,⟨false,118513433863⟩⟩,
        ⟨⟨true,11797648292⟩,⟨true,11755368570⟩⟩, ⟨⟨false,1199227510⟩,⟨false,1204518813⟩⟩,
        ⟨⟨true,125079925⟩,⟨true,124428652⟩⟩, ⟨⟨false,13081899⟩,⟨false,13161557⟩⟩,
        ⟨⟨true,1399441⟩,⟨true,1389393⟩⟩, ⟨⟨false,148652⟩,⟨false,150302⟩⟩,
        ⟨⟨true,16464⟩,⟨true,15800⟩⟩, ⟨⟨false,1536⟩,⟨false,2090⟩⟩, ⟨⟨true,481⟩,⟨false,57⟩⟩], [
        ⟨⟨false,14066314829499⟩,⟨false,14080056576547⟩⟩,
        ⟨⟨true,1236717215489⟩,⟨true,1234323361762⟩⟩,
        ⟨⟨false,118787725180⟩,⟨false,119116429005⟩⟩,
        ⟨⟨true,11860269540⟩,⟨true,11817850581⟩⟩, ⟨⟨false,1205796982⟩,⟨false,1211108450⟩⟩,
        ⟨⟨true,125780519⟩,⟨true,125126520⟩⟩, ⟨⟨false,13156662⟩,⟨false,13236676⟩⟩,
        ⟨⟨true,1407554⟩,⟨true,1397453⟩⟩, ⟨⟨false,149525⟩,⟨false,151183⟩⟩,
        ⟨⟨true,16559⟩,⟨true,15896⟩⟩, ⟨⟨false,1543⟩,⟨false,2098⟩⟩, ⟨⟨true,481⟩,⟨false,56⟩⟩,
        ⟨⟨true,169⟩,⟨false,365⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,14087803807241⟩,⟨false,14101559425009⟩⟩, [
        ⟨⟨false,14028440441515⟩,⟨false,14042217832860⟩⟩,
        ⟨⟨true,1229735012886⟩,⟨true,1227342305839⟩⟩,
        ⟨⟨false,118239980479⟩,⟨false,118568020385⟩⟩,
        ⟨⟨true,11794878037⟩,⟨true,11752586299⟩⟩, ⟨⟨false,1199369533⟩,⟨false,1204661659⟩⟩,
        ⟨⟨true,125072614⟩,⟨true,124421244⟩⟩, ⟨⟨false,13082256⟩,⟨false,13161964⟩⟩,
        ⟨⟨true,1399445⟩,⟨true,1389349⟩⟩, ⟨⟨false,148636⟩,⟨false,150334⟩⟩,
        ⟨⟨true,16480⟩,⟨true,15768⟩⟩, ⟨⟨false,1520⟩,⟨false,2122⟩⟩, ⟨⟨true,497⟩,⟨false,89⟩⟩], [
        ⟨⟨false,14087803807241⟩,⟨false,14101559425009⟩⟩,
        ⟨⟨true,1235639043693⟩,⟨true,1233243235702⟩⟩,
        ⟨⟨false,118842214053⟩,⟨false,119171086812⟩⟩,
        ⟨⟨true,11857495606⟩,⟨true,11815064626⟩⟩, ⟨⟨false,1205939196⟩,⟨false,1211251487⟩⟩,
        ⟨⟨true,125773198⟩,⟨true,125119102⟩⟩, ⟨⟨false,13157019⟩,⟨false,13237084⟩⟩,
        ⟨⟨true,1407558⟩,⟨true,1397409⟩⟩, ⟨⟨false,149509⟩,⟨false,151215⟩⟩,
        ⟨⟨true,16575⟩,⟨true,15864⟩⟩, ⟨⟨false,1527⟩,⟨false,2130⟩⟩, ⟨⟨true,497⟩,⟨false,88⟩⟩,
        ⟨⟨true,185⟩,⟨false,397⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,14100169060433⟩,⟨false,14113934783808⟩⟩, [
        ⟨⟨false,14040779243690⟩,⟨false,14054566776003⟩⟩,
        ⟨⟨true,1228930100305⟩,⟨true,1226535976083⟩⟩,
        ⟨⟨false,118292715876⟩,⟨false,118620903377⟩⟩,
        ⟨⟨true,11791407832⟩,⟨true,11749102787⟩⟩, ⟨⟨false,1199598870⟩,⟨false,1204892138⟩⟩,
        ⟨⟨true,125057415⟩,⟨true,124405909⟩⟩, ⟨⟨false,13083247⟩,⟨false,13163010⟩⟩,
        ⟨⟨true,1399401⟩,⟨true,1389256⟩⟩, ⟨⟨false,148620⟩,⟨false,150366⟩⟩,
        ⟨⟨true,16496⟩,⟨true,15736⟩⟩, ⟨⟨false,1504⟩,⟨false,2154⟩⟩, ⟨⟨true,513⟩,⟨false,121⟩⟩], [
        ⟨⟨false,14100169060433⟩,⟨false,14113934783808⟩⟩,
        ⟨⟨true,1234832390484⟩,⟨true,1232435165904⟩⟩,
        ⟨⟨false,118895064491⟩,⟨false,119224084928⟩⟩,
        ⟨⟨true,11854017763⟩,⟨true,11811573464⟩⟩, ⟨⟨false,1206169041⟩,⟨false,1211482475⟩⟩,
        ⟨⟨true,125757965⟩,⟨true,125103731⟩⟩, ⟨⟨false,13158012⟩,⟨false,13238133⟩⟩,
        ⟨⟨true,1407514⟩,⟨true,1397316⟩⟩, ⟨⟨false,149493⟩,⟨false,151247⟩⟩,
        ⟨⟨true,16591⟩,⟨true,15832⟩⟩, ⟨⟨false,1511⟩,⟨false,2162⟩⟩, ⟨⟨true,513⟩,⟨false,120⟩⟩,
        ⟨⟨true,201⟩,⟨false,429⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,14107223222505⟩,⟨false,14120995954553⟩⟩, [
        ⟨⟨false,14047810551584⟩,⟨false,14061605112257⟩⟩,
        ⟨⟨true,1228364968415⟩,⟨true,1225969821747⟩⟩,
        ⟨⟨false,118338268912⟩,⟨false,118666577970⟩⟩,
        ⟨⟨true,11787725342⟩,⟨true,11745407130⟩⟩, ⟨⟨false,1199897418⟩,⟨false,1205192045⟩⟩,
        ⟨⟨true,125033162⟩,⟨true,124381479⟩⟩, ⟨⟨false,13085202⟩,⟨false,13165027⟩⟩,
        ⟨⟨true,1399263⟩,⟨true,1389070⟩⟩, ⟨⟨false,148608⟩,⟨false,150402⟩⟩,
        ⟨⟨true,16512⟩,⟨true,15704⟩⟩, ⟨⟨false,1488⟩,⟨false,2186⟩⟩, ⟨⟨true,529⟩,⟨false,153⟩⟩], [
        ⟨⟨false,14107223222505⟩,⟨false,14120995954553⟩⟩,
        ⟨⟨true,1234265411002⟩,⟨true,1231867163997⟩⟩,
        ⟨⟨false,118940767319⟩,⟨false,119269909455⟩⟩,
        ⟨⟨true,11850323094⟩,⟨true,11807865605⟩⟩, ⟨⟨false,1206468584⟩,⟨false,1211783378⟩⟩,
        ⟨⟨true,125733630⟩,⟨true,125079220⟩⟩, ⟨⟨false,13159975⟩,⟨false,13240155⟩⟩,
        ⟨⟨true,1407376⟩,⟨true,1397130⟩⟩, ⟨⟨false,149481⟩,⟨false,151283⟩⟩,
        ⟨⟨true,16607⟩,⟨true,15800⟩⟩, ⟨⟨false,1495⟩,⟨false,2194⟩⟩, ⟨⟨true,529⟩,⟨false,152⟩⟩,
        ⟨⟨true,217⟩,⟨false,461⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,14111212947985⟩,⟨false,14124990365423⟩⟩, [
        ⟨⟨false,14051782024283⟩,⟨false,14065581279087⟩⟩,
        ⟨⟨true,1227985334655⟩,⟨true,1225589464468⟩⟩,
        ⟨⟨false,118374633377⟩,⟨false,118703038730⟩⟩,
        ⟨⟨true,11784234897⟩,⟨true,11741904615⟩⟩, ⟨⟨false,1200233137⟩,⟨false,1205529221⟩⟩,
        ⟨⟨true,125000825⟩,⟨true,124348932⟩⟩, ⟨⟨false,13088303⟩,⟨false,13168195⟩⟩,
        ⟨⟨true,1398984⟩,⟨true,1388741⟩⟩, ⟨⟨false,148614⟩,⟨false,150456⟩⟩,
        ⟨⟨true,16528⟩,⟨true,15672⟩⟩, ⟨⟨false,1472⟩,⟨false,2218⟩⟩, ⟨⟨true,545⟩,⟨false,185⟩⟩], [
        ⟨⟨false,14111212947985⟩,⟨false,14124990365423⟩⟩,
        ⟨⟨true,1233884025183⟩,⟨true,1231485054178⟩⟩,
        ⟨⟨false,118977300307⟩,⟨false,119306538921⟩⟩,
        ⟨⟨true,11846816410⟩,⟨true,11804346816⟩⟩, ⟨⟨false,1206805873⟩,⟨false,1212122127⟩⟩,
        ⟨⟨true,125701141⟩,⟨true,125046521⟩⟩, ⟨⟨false,13163092⟩,⟨false,13243337⟩⟩,
        ⟨⟨true,1407097⟩,⟨true,1396799⟩⟩, ⟨⟨false,149487⟩,⟨false,151337⟩⟩,
        ⟨⟨true,16623⟩,⟨true,15768⟩⟩, ⟨⟨false,1479⟩,⟨false,2226⟩⟩, ⟨⟨true,545⟩,⟨false,184⟩⟩,
        ⟨⟨true,233⟩,⟨false,493⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,14113450101335⟩,⟨false,14127230560633⟩⟩, [
        ⟨⟨false,14054005425835⟩,⟨false,14067807724520⟩⟩,
        ⟨⟨true,1227738797039⟩,⟨true,1225342425989⟩⟩,
        ⟨⟨false,118402012741⟩,⟨false,118730492223⟩⟩,
        ⟨⟨true,11781189570⟩,⟨true,11738848849⟩⟩, ⟨⟨false,1200572373⟩,⟨false,1205869898⟩⟩,
        ⟨⟨true,124962996⟩,⟨true,124310870⟩⟩, ⟨⟨false,13092509⟩,⟨false,13172473⟩⟩,
        ⟨⟨true,1398534⟩,⟨true,1388240⟩⟩, ⟨⟨false,148643⟩,⟨false,150533⟩⟩,
        ⟨⟨true,16544⟩,⟨true,15640⟩⟩, ⟨⟨false,1456⟩,⟨false,2250⟩⟩, ⟨⟨true,561⟩,⟨false,217⟩⟩], [
        ⟨⟨false,14113450101335⟩,⟨false,14127230560633⟩⟩,
        ⟨⟨true,1233635957955⟩,⟨true,1231236485260⟩⟩,
        ⟨⟨false,119004850074⟩,⟨false,119334163031⟩⟩,
        ⟨⟨true,11843752069⟩,⟨true,11801272002⟩⟩, ⟨⟨false,1207147236⟩,⟨false,1212464937⟩⟩,
        ⟨⟨true,125663072⟩,⟨true,125008222⟩⟩, ⟨⟨false,13167323⟩,⟨false,13247643⟩⟩,
        ⟨⟨true,1406644⟩,⟨true,1396295⟩⟩, ⟨⟨false,149516⟩,⟨false,151414⟩⟩,
        ⟨⟨true,16639⟩,⟨true,15736⟩⟩, ⟨⟨false,1463⟩,⟨false,2258⟩⟩, ⟨⟨true,561⟩,⟨false,216⟩⟩,
        ⟨⟨true,249⟩,⟨false,525⟩⟩, ⟨⟨true,385⟩,⟨false,383⟩⟩, ⟨⟨true,256⟩,⟨false,512⟩⟩]⟩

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
        (hz : (⟨⟨false,127621885367⟩,⟨false,137438953472⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,127621885367⟩,⟨false,137438953472⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z62B1
