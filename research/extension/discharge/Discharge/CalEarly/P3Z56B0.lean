import Discharge.CalEarly.P3Z56D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z56B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z56D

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

private def midA : Iv := ⟨⟨false,22562611632364⟩,⟨false,22564648537309⟩⟩
private def halfA : Iv := ⟨⟨false,4011302765350⟩,⟨false,4011365821771⟩⟩
private def midB : Iv := ⟨⟨false,30672984813065⟩,⟨false,30674034793748⟩⟩
private def halfB : Iv := ⟨⟨false,4098020434668⟩,⟨false,4099070415351⟩⟩
private def midDiff : Iv := ⟨⟨true,8110373180703⟩,⟨true,8109386256437⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4137545379997⟩,⟨true,4137492811890⟩⟩,
    ⟨⟨false,131992623278⟩,⟨false,131993541792⟩⟩, ⟨⟨false,1174298301⟩,⟨false,1174389059⟩⟩,
    ⟨⟨true,13619879⟩,⟨true,13619761⟩⟩, ⟨⟨true,1042614⟩,⟨true,1042523⟩⟩,
    ⟨⟨false,10938⟩,⟨false,10941⟩⟩, ⟨⟨false,1351⟩,⟨false,1354⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4137492865848⟩,⟨false,4137545361933⟩⟩,
    ⟨⟨false,130234557781⟩,⟨false,130270536924⟩⟩, ⟨⟨false,1426451577⟩,⟨false,1427116806⟩⟩,
    ⟨⟨true,11883445⟩,⟨true,11871257⟩⟩, ⟨⟨true,1252618⟩,⟨true,1251391⟩⟩,
    ⟨⟨false,4905⟩,⟨false,4925⟩⟩, ⟨⟨false,1879⟩,⟨false,1886⟩⟩, ⟨⟨false,19⟩,⟨false,23⟩⟩,
    ⟨⟨true,4⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1808590113372⟩,⟨false,1809183319866⟩⟩, [
        ⟨⟨false,1797246754234⟩,⟨false,1797845343403⟩⟩,
        ⟨⟨true,201539440082⟩,⟨true,201379485994⟩⟩,
        ⟨⟨false,22595400115⟩,⟨false,22623999691⟩⟩, ⟨⟨true,2543170348⟩,⟨true,2538733991⟩⟩,
        ⟨⟨false,285628045⟩,⟨false,286267763⟩⟩, ⟨⟨true,32266645⟩,⟨true,32178375⟩⟩,
        ⟨⟨false,3629929⟩,⟨false,3641780⟩⟩, ⟨⟨true,411581⟩,⟨true,409998⟩⟩,
        ⟨⟨false,46357⟩,⟨false,46588⟩⟩, ⟨⟨true,5302⟩,⟨true,5230⟩⟩,
        ⟨⟨false,572⟩,⟨false,623⟩⟩, ⟨⟨true,93⟩,⟨true,42⟩⟩], [
        ⟨⟨false,1808590113372⟩,⟨false,1809183319866⟩⟩,
        ⟨⟨true,202813956952⟩,⟨true,202653993248⟩⟩,
        ⟨⟨false,22738793616⟩,⟨false,22767464852⟩⟩, ⟨⟨true,2559341144⟩,⟨true,2554888602⟩⟩,
        ⟨⟨false,287450413⟩,⟨false,288092889⟩⟩, ⟨⟨true,32472912⟩,⟨true,32384219⟩⟩,
        ⟨⟨false,3653206⟩,⟨false,3665119⟩⟩, ⟨⟨true,414223⟩,⟨true,412636⟩⟩,
        ⟨⟨false,46654⟩,⟨false,46887⟩⟩, ⟨⟨true,5334⟩,⟨true,5263⟩⟩,
        ⟨⟨false,575⟩,⟨false,627⟩⟩, ⟨⟨true,93⟩,⟨true,43⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3127326495903⟩,⟨false,3128302218560⟩⟩, [
        ⟨⟨false,3109708137567⟩,⟨false,3110693167468⟩⟩,
        ⟨⟨true,329650653205⟩,⟨true,329385240191⟩⟩,
        ⟨⟨false,35102828318⟩,⟨false,35148520835⟩⟩, ⟨⟨true,3769841475⟩,⟨true,3763050911⟩⟩,
        ⟨⟨false,405687701⟩,⟨false,406626721⟩⟩, ⟨⟨true,44097092⟩,⟨true,43972507⟩⟩,
        ⟨⟨false,4790527⟩,⟨false,4806680⟩⟩, ⟨⟨true,526495⟩,⟨true,524386⟩⟩,
        ⟨⟨false,57633⟩,⟨false,57961⟩⟩, ⟨⟨true,6449⟩,⟨true,6324⟩⟩,
        ⟨⟨false,660⟩,⟨false,760⟩⟩, ⟨⟨true,129⟩,⟨true,29⟩⟩], [
        ⟨⟨false,3127326495903⟩,⟨false,3128302218560⟩⟩,
        ⟨⟨true,331539374787⟩,⟨true,331273994143⟩⟩,
        ⟨⟨false,35306456900⟩,⟨false,35352251305⟩⟩, ⟨⟨true,3791935975⟩,⟨true,3785122802⟩⟩,
        ⟨⟨false,408092371⟩,⟨false,409035127⟩⟩, ⟨⟨true,44360888⟩,⟨true,44235751⟩⟩,
        ⟨⟨false,4819471⟩,⟨false,4835701⟩⟩, ⟨⟨true,529700⟩,⟨true,527586⟩⟩,
        ⟨⟨false,57987⟩,⟨false,58314⟩⟩, ⟨⟨true,6487⟩,⟨true,6362⟩⟩,
        ⟨⟨false,664⟩,⟨false,764⟩⟩, ⟨⟨true,129⟩,⟨true,30⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,4080924883055⟩,⟨false,4082141082487⟩⟩, [
        ⟨⟨false,4060019714017⟩,⟨false,4061247902225⟩⟩,
        ⟨⟨true,408542050491⟩,⟨true,408207426937⟩⟩,
        ⟨⟨false,41657346759⟩,⟨false,41712991478⟩⟩, ⟨⟨true,4317452694⟩,⟨true,4309472554⟩⟩,
        ⟨⟨false,451353553⟩,⟨false,452422943⟩⟩, ⟨⟨true,47936394⟩,⟨true,47798194⟩⟩,
        ⟨⟨false,5111776⟩,⟨false,5129334⟩⟩, ⟨⟨true,553687⟩,⟨true,551410⟩⟩,
        ⟨⟨false,59891⟩,⟨false,60278⟩⟩, ⟨⟨true,6668⟩,⟨true,6493⟩⟩,
        ⟨⟨false,652⟩,⟨false,801⟩⟩, ⟨⟨true,161⟩,⟨true,13⟩⟩], [
        ⟨⟨false,4080924883055⟩,⟨false,4082141082487⟩⟩,
        ⟨⟨true,410704738511⟩,⟨true,410370189878⟩⟩,
        ⟨⟨false,41883875145⟩,⟨false,41939633727⟩⟩, ⟨⟨true,4341468002⟩,⟨true,4333462914⟩⟩,
        ⟨⟨false,453919331⟩,⟨false,454992768⟩⟩, ⟨⟨true,48213789⟩,⟨true,48075001⟩⟩,
        ⟨⟨false,5141862⟩,⟨false,5159500⟩⟩, ⟨⟨true,556989⟩,⟨true,554710⟩⟩,
        ⟨⟨false,60254⟩,⟨false,60640⟩⟩, ⟨⟨true,6707⟩,⟨true,6531⟩⟩,
        ⟨⟨false,656⟩,⟨false,805⟩⟩, ⟨⟨true,161⟩,⟨true,14⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4764777811617⟩,⟨false,4766140588597⟩⟩, [
        ⟨⟨false,4742271733992⟩,⟨false,4743648214941⟩⟩,
        ⟨⟨true,455176025967⟩,⟨true,454796057804⟩⟩,
        ⟨⟨false,44850843884⟩,⟨false,44912093797⟩⟩, ⟨⟨true,4537737968⟩,⟨true,4529194599⟩⟩,
        ⟨⟨false,466526280⟩,⟨false,467647253⟩⟩, ⟨⟨true,48992351⟩,⟨true,48849642⟩⟩,
        ⟨⟨false,5184877⟩,⟨false,5202842⟩⟩, ⟨⟨true,558840⟩,⟨true,556490⟩⟩,
        ⟨⟨false,60223⟩,⟨false,60662⟩⟩, ⟨⟨true,6717⟩,⟨true,6494⟩⟩,
        ⟨⟨false,636⟩,⟨false,833⟩⟩, ⟨⟨true,193⟩,⟨false,3⟩⟩], [
        ⟨⟨false,4764777811617⟩,⟨false,4766140588597⟩⟩,
        ⟨⟨true,457448833313⟩,⟨true,457068968577⟩⟩,
        ⟨⟨false,45084978488⟩,⟨false,45146346671⟩⟩, ⟨⟨true,4562281147⟩,⟨true,4553712070⟩⟩,
        ⟨⟨false,469128711⟩,⟨false,470253818⟩⟩, ⟨⟨true,49272312⟩,⟨true,49129010⟩⟩,
        ⟨⟨false,5215141⟩,⟨false,5233193⟩⟩, ⟨⟨true,562155⟩,⟨true,559802⟩⟩,
        ⟨⟨false,60587⟩,⟨false,61026⟩⟩, ⟨⟨true,6756⟩,⟨true,6532⟩⟩,
        ⟨⟨false,640⟩,⟨false,837⟩⟩, ⟨⟨true,193⟩,⟨false,2⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5251128569656⟩,⟨false,5252577211948⟩⟩, [
        ⟨⟨false,5227919764324⟩,⟨false,5229383123907⟩⟩,
        ⟨⟨true,481217307973⟩,⟨true,480807610505⟩⟩,
        ⟨⟨false,46252742118⟩,⟨false,46317001739⟩⟩, ⟨⟨true,4613994991⟩,⟨true,4605209036⟩⟩,
        ⟨⟨false,470672113⟩,⟨false,471810844⟩⟩, ⟨⟨true,49220983⟩,⟨true,49077012⟩⟩,
        ⟨⟨false,5197399⟩,⟨false,5215478⟩⟩, ⟨⟨true,559564⟩,⟨true,557160⟩⟩,
        ⟨⟨false,60238⟩,⟨false,60725⟩⟩, ⟨⟨true,6749⟩,⟨true,6478⟩⟩,
        ⟨⟨false,620⟩,⟨false,865⟩⟩, ⟨⟨true,225⟩,⟨false,19⟩⟩], [
        ⟨⟨false,5251128569656⟩,⟨false,5252577211948⟩⟩,
        ⟨⟨true,483528204302⟩,⟨true,483118624983⟩⟩,
        ⟨⟨false,46488954916⟩,⟨false,46553334274⟩⟩, ⟨⟨true,4638652363⟩,⟨true,4629840487⟩⟩,
        ⟨⟨false,473280830⟩,⟨false,474423712⟩⟩, ⟨⟨true,49501293⟩,⟨true,49356727⟩⟩,
        ⟨⟨false,5227683⟩,⟨false,5245850⟩⟩, ⟨⟨true,562879⟩,⟨true,560474⟩⟩,
        ⟨⟨false,60602⟩,⟨false,61089⟩⟩, ⟨⟨true,6788⟩,⟨true,6516⟩⟩,
        ⟨⟨false,624⟩,⟨false,869⟩⟩, ⟨⟨true,225⟩,⟨false,18⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5594153879445⟩,⟨false,5595650135863⟩⟩, [
        ⟨⟨false,5570683677107⟩,⟨false,5572195186613⟩⟩,
        ⟨⟨true,494524394537⟩,⟨true,494095128984⟩⟩,
        ⟨⟨false,46774043571⟩,⟨false,46839800694⟩⟩, ⟨⟨true,4634770822⟩,⟨true,4625895055⟩⟩,
        ⟨⟨false,471501775⟩,⟨false,472645410⟩⟩, ⟨⟨true,49254860⟩,⟨true,49110604⟩⟩,
        ⟨⟨false,5198750⟩,⟨false,5216887⟩⟩, ⟨⟨true,559645⟩,⟨true,557192⟩⟩,
        ⟨⟨false,60222⟩,⟨false,60757⟩⟩, ⟨⟨true,6781⟩,⟨true,6462⟩⟩,
        ⟨⟨false,604⟩,⟨false,897⟩⟩, ⟨⟨true,257⟩,⟨false,35⟩⟩], [
        ⟨⟨false,5594153879445⟩,⟨false,5595650135863⟩⟩,
        ⟨⟨true,496845657687⟩,⟨true,496416515968⟩⟩,
        ⟨⟨false,47010672382⟩,⟨false,47076549673⟩⟩, ⟨⟨true,4659445090⟩,⟨true,4650543358⟩⟩,
        ⟨⟨false,474111181⟩,⟨false,475258970⟩⟩, ⟨⟨true,49535197⟩,⟨true,49390349⟩⟩,
        ⟨⟨false,5229034⟩,⟨false,5247259⟩⟩, ⟨⟨true,562960⟩,⟨true,560506⟩⟩,
        ⟨⟨false,60586⟩,⟨false,61121⟩⟩, ⟨⟨true,6820⟩,⟨true,6500⟩⟩,
        ⟨⟨false,608⟩,⟨false,901⟩⟩, ⟨⟨true,257⟩,⟨false,34⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5834088222168⟩,⟨false,5835608738258⟩⟩, [
        ⟨⟨false,5810547019767⟩,⟨false,5812083021230⟩⟩,
        ⟨⟨true,500270795002⟩,⟨true,499828555484⟩⟩,
        ⟨⟨false,46915466340⟩,⟨false,46981866783⟩⟩, ⟨⟨true,4638383050⟩,⟨true,4629482289⟩⟩,
        ⟨⟨false,471594979⟩,⟨false,472739533⟩⟩, ⟨⟨true,49257382⟩,⟨true,49113057⟩⟩,
        ⟨⟨false,5198793⟩,⟨false,5216978⟩⟩, ⟨⟨true,559677⟩,⟨true,557176⟩⟩,
        ⟨⟨false,60206⟩,⟨false,60789⟩⟩, ⟨⟨true,6813⟩,⟨true,6446⟩⟩,
        ⟨⟨false,588⟩,⟨false,929⟩⟩, ⟨⟨true,289⟩,⟨false,51⟩⟩], [
        ⟨⟨false,5834088222168⟩,⟨false,5835608738258⟩⟩,
        ⟨⟨true,502593857684⟩,⟨true,502151743272⟩⟩,
        ⟨⟨false,47152141944⟩,⟨false,47218662648⟩⟩, ⟨⟨true,4663058567⟩,⟨true,4654131830⟩⟩,
        ⟨⟨false,474204416⟩,⟨false,475353124⟩⟩, ⟨⟨true,49537719⟩,⟨true,49392802⟩⟩,
        ⟨⟨false,5229077⟩,⟨false,5247350⟩⟩, ⟨⟨true,562992⟩,⟨true,560490⟩⟩,
        ⟨⟨false,60570⟩,⟨false,61153⟩⟩, ⟨⟨true,6852⟩,⟨true,6484⟩⟩,
        ⟨⟨false,592⟩,⟨false,933⟩⟩, ⟨⟨true,289⟩,⟨false,50⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,6000524634129⟩,⟨false,6002055712226⟩⟩, [
        ⟨⟨false,5976975128218⟩,⟨false,5978521746134⟩⟩,
        ⟨⟨true,501772719788⟩,⟨true,501321789214⟩⟩,
        ⟨⟨false,46931927792⟩,⟨false,46998509198⟩⟩, ⟨⟨true,4638587291⟩,⟨true,4629683204⟩⟩,
        ⟨⟨false,471597560⟩,⟨false,472742207⟩⟩, ⟨⟨true,49257445⟩,⟨true,49113071⟩⟩,
        ⟨⟨false,5198777⟩,⟨false,5217010⟩⟩, ⟨⟨true,559709⟩,⟨true,557160⟩⟩,
        ⟨⟨false,60190⟩,⟨false,60821⟩⟩, ⟨⟨true,6845⟩,⟨true,6430⟩⟩,
        ⟨⟨false,572⟩,⟨false,961⟩⟩, ⟨⟨true,321⟩,⟨false,67⟩⟩], [
        ⟨⟨false,6000524634129⟩,⟨false,6002055712226⟩⟩,
        ⟨⟨true,504095883765⟩,⟨true,503645078289⟩⟩,
        ⟨⟨false,47168604704⟩,⟨false,47235306380⟩⟩, ⟨⟨true,4663262826⟩,⟨true,4654332763⟩⟩,
        ⟨⟨false,474206997⟩,⟨false,475355799⟩⟩, ⟨⟨true,49537782⟩,⟨true,49392816⟩⟩,
        ⟨⟨false,5229061⟩,⟨false,5247382⟩⟩, ⟨⟨true,563024⟩,⟨true,560474⟩⟩,
        ⟨⟨false,60554⟩,⟨false,61185⟩⟩, ⟨⟨true,6884⟩,⟨true,6468⟩⟩,
        ⟨⟨false,576⟩,⟨false,965⟩⟩, ⟨⟨true,321⟩,⟨false,66⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,6115019462024⟩,⟨false,6116557764156⟩⟩, [
        ⟨⟨false,6091466813993⟩,⟨false,6093020683717⟩⟩,
        ⟨⟨true,501088728292⟩,⟨true,500631890229⟩⟩,
        ⟨⟨false,46938144187⟩,⟨false,47004805426⟩⟩, ⟨⟨true,4638523518⟩,⟨true,4629618214⟩⟩,
        ⟨⟨false,471598243⟩,⟨false,472742950⟩⟩, ⟨⟨true,49257458⟩,⟨true,49113036⟩⟩,
        ⟨⟨false,5198761⟩,⟨false,5217042⟩⟩, ⟨⟨true,559726⟩,⟨true,557129⟩⟩,
        ⟨⟨false,60174⟩,⟨false,60853⟩⟩, ⟨⟨true,6862⟩,⟨true,6399⟩⟩,
        ⟨⟨false,556⟩,⟨false,993⟩⟩, ⟨⟨true,338⟩,⟨false,98⟩⟩], [
        ⟨⟨false,6115019462024⟩,⟨false,6116557764156⟩⟩,
        ⟨⟨true,503411859940⟩,⟨true,502955147253⟩⟩,
        ⟨⟨false,47174821449⟩,⟨false,47241602966⟩⟩, ⟨⟨true,4663199047⟩,⟨true,4654267770⟩⟩,
        ⟨⟨false,474207680⟩,⟨false,475356542⟩⟩, ⟨⟨true,49537795⟩,⟨true,49392781⟩⟩,
        ⟨⟨false,5229045⟩,⟨false,5247414⟩⟩, ⟨⟨true,563041⟩,⟨true,560443⟩⟩,
        ⟨⟨false,60538⟩,⟨false,61217⟩⟩, ⟨⟨true,6901⟩,⟨true,6437⟩⟩,
        ⟨⟨false,560⟩,⟨false,997⟩⟩, ⟨⟨true,338⟩,⟨false,97⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6193128965862⟩,⟨false,6194675478160⟩⟩, [
        ⟨⟨false,6169558216656⟩,⟨false,6171120374444⟩⟩,
        ⟨⟨true,499445746837⟩,⟨true,498984828637⟩⟩,
        ⟨⟨false,46974182328⟩,⟨false,47041006486⟩⟩, ⟨⟨true,4637702804⟩,⟨true,4628791799⟩⟩,
        ⟨⟨false,471617548⟩,⟨false,472762463⟩⟩, ⟨⟨true,49257014⟩,⟨true,49112541⟩⟩,
        ⟨⟨false,5198751⟩,⟨false,5217080⟩⟩, ⟨⟨true,559742⟩,⟨true,557097⟩⟩,
        ⟨⟨false,60158⟩,⟨false,60885⟩⟩, ⟨⟨true,6878⟩,⟨true,6367⟩⟩,
        ⟨⟨false,540⟩,⟨false,1025⟩⟩, ⟨⟨true,354⟩,⟨false,130⟩⟩], [
        ⟨⟨false,6193128965862⟩,⟨false,6194675478160⟩⟩,
        ⟨⟨true,501768466123⟩,⟨true,501307674344⟩⟩,
        ⟨⟨false,47210869293⟩,⟨false,47277813732⟩⟩, ⟨⟨true,4662378101⟩,⟨true,4653441118⟩⟩,
        ⟨⟨false,474226990⟩,⟨false,475376059⟩⟩, ⟨⟨true,49537351⟩,⟨true,49392286⟩⟩,
        ⟨⟨false,5229035⟩,⟨false,5247452⟩⟩, ⟨⟨true,563057⟩,⟨true,560411⟩⟩,
        ⟨⟨false,60522⟩,⟨false,61249⟩⟩, ⟨⟨true,6917⟩,⟨true,6405⟩⟩,
        ⟨⟨false,544⟩,⟨false,1029⟩⟩, ⟨⟨true,354⟩,⟨false,129⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6245974891690⟩,⟨false,6247529195427⟩⟩, [
        ⟨⟨false,6222368989108⟩,⟨false,6223939028903⟩⟩,
        ⟨⟨true,497535564165⟩,⟨true,497071790623⟩⟩,
        ⟨⟨false,47044276096⟩,⟨false,47111295782⟩⟩, ⟨⟨true,4635094481⟩,⟨true,4626172801⟩⟩,
        ⟨⟨false,471715892⟩,⟨false,472861393⟩⟩, ⟨⟨true,49253280⟩,⟨true,49108735⟩⟩,
        ⟨⟨false,5198872⟩,⟨false,5217249⟩⟩, ⟨⟨true,559758⟩,⟨true,557065⟩⟩,
        ⟨⟨false,60142⟩,⟨false,60917⟩⟩, ⟨⟨true,6894⟩,⟨true,6335⟩⟩,
        ⟨⟨false,524⟩,⟨false,1057⟩⟩, ⟨⟨true,370⟩,⟨false,162⟩⟩], [
        ⟨⟨false,6245974891690⟩,⟨false,6247529195427⟩⟩,
        ⟨⟨true,499856975325⟩,⟨true,499393329859⟩⟩,
        ⟨⟨false,47281012397⟩,⟨false,47348152363⟩⟩, ⟨⟨true,4659767894⟩,⟨true,4650820233⟩⟩,
        ⟨⟨false,474325407⟩,⟨false,475475061⟩⟩, ⟨⟨true,49533615⟩,⟨true,49388478⟩⟩,
        ⟨⟨false,5229156⟩,⟨false,5247622⟩⟩, ⟨⟨true,563073⟩,⟨true,560379⟩⟩,
        ⟨⟨false,60506⟩,⟨false,61281⟩⟩, ⟨⟨true,6933⟩,⟨true,6373⟩⟩,
        ⟨⟨false,528⟩,⟨false,1061⟩⟩, ⟨⟨true,370⟩,⟨false,161⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6281432444883⟩,⟨false,6282993488131⟩⟩, [
        ⟨⟨false,6257779366294⟩,⟨false,6259356229178⟩⟩,
        ⟨⟨true,495716645367⟩,⟨true,495250850860⟩⟩,
        ⟨⟨false,47138383015⟩,⟨false,47205596782⟩⟩, ⟨⟨true,4630190543⟩,⟨true,4621254361⟩⟩,
        ⟨⟨false,471973217⟩,⟨false,473119749⟩⟩, ⟨⟨true,49239706⟩,⟨true,49095050⟩⟩,
        ⟨⟨false,5199570⟩,⟨false,5217998⟩⟩, ⟨⟨true,559743⟩,⟨true,557002⟩⟩,
        ⟨⟨false,60126⟩,⟨false,60949⟩⟩, ⟨⟨true,6910⟩,⟨true,6303⟩⟩,
        ⟨⟨false,508⟩,⟨false,1089⟩⟩, ⟨⟨true,386⟩,⟨false,194⟩⟩], [
        ⟨⟨false,6281432444883⟩,⟨false,6282993488131⟩⟩,
        ⟨⟨true,498035598276⟩,⟨true,497569933751⟩⟩,
        ⟨⟨false,47375248325⟩,⟨false,47442582378⟩⟩, ⟨⟨true,4654857142⟩,⟨true,4645894969⟩⟩,
        ⟨⟨false,474583093⟩,⟨false,475733782⟩⟩, ⟨⟨true,49520023⟩,⟨true,49374775⟩⟩,
        ⟨⟨false,5229857⟩,⟨false,5248373⟩⟩, ⟨⟨true,563058⟩,⟨true,560316⟩⟩,
        ⟨⟨false,60490⟩,⟨false,61313⟩⟩, ⟨⟨true,6949⟩,⟨true,6341⟩⟩,
        ⟨⟨false,512⟩,⟨false,1093⟩⟩, ⟨⟨true,386⟩,⟨false,193⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6305026122173⟩,⟨false,6306592663185⟩⟩, [
        ⟨⟨false,6281320428174⟩,⟨false,6282902857144⟩⟩,
        ⟨⟨true,494148150975⟩,⟨true,493680913824⟩⟩,
        ⟨⟨false,47243338608⟩,⟨false,47310727618⟩⟩, ⟨⟨true,4623136970⟩,⟨true,4614183960⟩⟩,
        ⟨⟨false,472449274⟩,⟨false,473597306⟩⟩, ⟨⟨true,49207463⟩,⟨true,49062637⟩⟩,
        ⟨⟨false,5201740⟩,⟨false,5220226⟩⟩, ⟨⟨true,559616⟩,⟨true,556827⟩⟩,
        ⟨⟨false,60112⟩,⟨false,60983⟩⟩, ⟨⟨true,6926⟩,⟨true,6271⟩⟩,
        ⟨⟨false,492⟩,⟨false,1121⟩⟩, ⟨⟨true,402⟩,⟨false,226⟩⟩], [
        ⟨⟨false,6305026122173⟩,⟨false,6306592663185⟩⟩,
        ⟨⟨true,496463567942⟩,⟨true,495996462582⟩⟩,
        ⟨⟨false,47480442577⟩,⟨false,47547951913⟩⟩, ⟨⟨true,4647787392⟩,⟨true,4638808376⟩⟩,
        ⟨⟨false,475060251⟩,⟨false,476212444⟩⟩, ⟨⟨true,49487702⟩,⟨true,49342287⟩⟩,
        ⟨⟨false,5232036⟩,⟨false,5250607⟩⟩, ⟨⟨true,562931⟩,⟨true,560141⟩⟩,
        ⟨⟨false,60476⟩,⟨false,61347⟩⟩, ⟨⟨true,6965⟩,⟨true,6309⟩⟩,
        ⟨⟨false,496⟩,⟨false,1125⟩⟩, ⟨⟨true,402⟩,⟨false,225⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6320595531099⟩,⟨false,6322166373543⟩⟩, [
        ⟨⟨false,6296837427795⟩,⟨false,6298424209534⟩⟩,
        ⟨⟨true,492876488998⟩,⟨true,492408206597⟩⟩,
        ⟨⟨false,47347852567⟩,⟨false,47415391311⟩⟩, ⟨⟨true,4614522418⟩,⟨true,4605551924⟩⟩,
        ⟨⟨false,473161368⟩,⟨false,474311279⟩⟩, ⟨⟨true,49148456⟩,⟨true,49003393⟩⟩,
        ⟨⟨false,5206623⟩,⟨false,5225177⟩⟩, ⟨⟨true,559229⟩,⟨true,556391⟩⟩,
        ⟨⟨false,60122⟩,⟨false,61042⟩⟩, ⟨⟨true,6942⟩,⟨true,6239⟩⟩,
        ⟨⟨false,476⟩,⟨false,1153⟩⟩, ⟨⟨true,418⟩,⟨false,258⟩⟩], [
        ⟨⟨false,6320595531099⟩,⟨false,6322166373543⟩⟩,
        ⟨⟨true,495187586084⟩,⟨true,494719437150⟩⟩,
        ⟨⟨false,47585313625⟩,⟨false,47652972776⟩⟩, ⟨⟨true,4639143237⟩,⟨true,4630146713⟩⟩,
        ⟨⟨false,475774804⟩,⟨false,476928880⟩⟩, ⟨⟨true,49428488⟩,⟨true,49282839⟩⟩,
        ⟨⟨false,5236937⟩,⟨false,5255572⟩⟩, ⟨⟨true,562543⟩,⟨true,559704⟩⟩,
        ⟨⟨false,60487⟩,⟨false,61406⟩⟩, ⟨⟨true,6981⟩,⟨true,6277⟩⟩,
        ⟨⟨false,480⟩,⟨false,1157⟩⟩, ⟨⟨true,418⟩,⟨false,257⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6330784687621⟩,⟨false,6332358788977⟩⟩, [
        ⟨⟨false,6306978279021⟩,⟨false,6308568355668⟩⟩,
        ⟨⟨true,491889377408⟩,⟨true,491420324223⟩⟩,
        ⟨⟨false,47444134432⟩,⟨false,47511796536⟩⟩, ⟨⟨true,4605111828⟩,⟨true,4596124458⟩⟩,
        ⟨⟨false,474083055⟩,⟨false,475235091⟩⟩, ⟨⟨true,49058019⟩,⟨true,48912662⟩⟩,
        ⟨⟨false,5215495⟩,⟨false,5234128⟩⟩, ⟨⟨true,558376⟩,⟨true,555488⟩⟩,
        ⟨⟨false,60184⟩,⟨false,61153⟩⟩, ⟨⟨true,6958⟩,⟨true,6207⟩⟩,
        ⟨⟨false,460⟩,⟨false,1185⟩⟩, ⟨⟨true,434⟩,⟨false,290⟩⟩], [
        ⟨⟨false,6330784687621⟩,⟨false,6332358788977⟩⟩,
        ⟨⟨true,494195753033⟩,⟨true,493726834532⟩⟩,
        ⟨⟨false,47682057916⟩,⟨false,47749840560⟩⟩, ⟨⟨true,4629687263⟩,⟨true,4620673828⟩⟩,
        ⟨⟨false,476700957⟩,⟨false,477857163⟩⟩, ⟨⟨true,49337611⟩,⟨true,49191666⟩⟩,
        ⟨⟨false,5245852⟩,⟨false,5264564⟩⟩, ⟨⟨true,561688⟩,⟨true,558796⟩⟩,
        ⟨⟨false,60550⟩,⟨false,61517⟩⟩, ⟨⟨true,6997⟩,⟨true,6245⟩⟩,
        ⟨⟨false,464⟩,⟨false,1189⟩⟩, ⟨⟨true,434⟩,⟨false,289⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6337397618130⟩,⟨false,6338974124731⟩⟩, [
        ⟨⟨false,6313549178302⟩,⟨false,6315141683787⟩⟩,
        ⟨⟨true,491148248259⟩,⟨true,490678629212⟩⟩,
        ⟨⟨false,47527854685⟩,⟨false,47595615677⟩⟩, ⟨⟨true,4595639996⟩,⟨true,4586637181⟩⟩,
        ⟨⟨false,475156318⟩,⟨false,476310608⟩⟩, ⟨⟨true,48936235⟩,⟨true,48790530⟩⟩,
        ⟨⟨false,5229315⟩,⟨false,5248036⟩⟩, ⟨⟨true,556822⟩,⟨true,553883⟩⟩,
        ⟨⟨false,60340⟩,⟨false,61357⟩⟩, ⟨⟨true,6961⟩,⟨true,6162⟩⟩,
        ⟨⟨false,444⟩,⟨false,1217⟩⟩, ⟨⟨true,450⟩,⟨false,322⟩⟩], [
        ⟨⟨false,6337397618130⟩,⟨false,6338974124731⟩⟩,
        ⟨⟨true,493449868486⟩,⟨true,492980384810⟩⟩,
        ⟨⟨false,47766317014⟩,⟨false,47834198720⟩⟩, ⟨⟨true,4620154277⟩,⟨true,4611125352⟩⟩,
        ⟨⟨false,477781172⟩,⟨false,478939641⟩⟩, ⟨⟨true,49215036⟩,⟨true,49068743⟩⟩,
        ⟨⟨false,5259766⟩,⟨false,5278563⟩⟩, ⟨⟨true,560126⟩,⟨true,557178⟩⟩,
        ⟨⟨false,60706⟩,⟨false,61722⟩⟩, ⟨⟨true,7000⟩,⟨true,6200⟩⟩,
        ⟨⟨false,448⟩,⟨false,1221⟩⟩, ⟨⟨true,450⟩,⟨false,321⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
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
    ⟨true, ⟨⟨false,5357110150375⟩,⟨false,5363562979343⟩⟩, [
        ⟨⟨false,5324364566989⟩,⟨false,5330821780119⟩⟩,
        ⟨⟨true,589938801822⟩,⟨true,588779650984⟩⟩,
        ⟨⟨false,65196178054⟩,⟨false,65374509303⟩⟩, ⟨⟨true,7254255035⟩,⟨true,7228862948⟩⟩,
        ⟨⟨false,802582481⟩,⟨false,806034192⟩⟩, ⟨⟨true,89677399⟩,⟨true,89222350⟩⟩,
        ⟨⟨false,9931460⟩,⟨false,9990194⟩⟩, ⟨⟨true,1114352⟩,⟨true,1106866⟩⟩,
        ⟨⟨false,123499⟩,⟨false,124471⟩⟩, ⟨⟨true,13936⟩,⟨true,13779⟩⟩,
        ⟨⟨false,1519⟩,⟨false,1583⟩⟩, ⟨⟨true,203⟩,⟨true,142⟩⟩], [
        ⟨⟨false,5357110150375⟩,⟨false,5363562979343⟩⟩,
        ⟨⟨true,593571945876⟩,⟨true,592410465052⟩⟩,
        ⟨⟨false,65599291368⟩,⟨false,65778198219⟩⟩, ⟨⟨true,7299168834⟩,⟨true,7273677047⟩⟩,
        ⟨⟨false,807570846⟩,⟨false,811037683⟩⟩, ⟨⟨true,90235508⟩,⟨true,89778314⟩⟩,
        ⟨⟨false,9993500⟩,⟨false,10052522⟩⟩, ⟨⟨true,1121323⟩,⟨true,1113795⟩⟩,
        ⟨⟨false,124272⟩,⟨false,125250⟩⟩, ⟨⟨true,14022⟩,⟨true,13866⟩⟩,
        ⟨⟨false,1528⟩,⟨false,1593⟩⟩, ⟨⟨true,203⟩,⟨true,147⟩⟩, ⟨⟨true,8⟩,⟨false,46⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,8743170038144⟩,⟨false,8753198907286⟩⟩, [
        ⟨⟨false,8694686454766⟩,⟨false,8704725782566⟩⟩,
        ⟨⟨true,915331886139⟩,⟨true,913560164614⟩⟩,
        ⟨⟨false,96549721795⟩,⟨false,96813433349⟩⟩, ⟨⟨true,10297250073⟩,⟨true,10261020656⟩⟩,
        ⟨⟨false,1096330087⟩,⟨false,1101085828⟩⟩, ⟨⟨true,118335399⟩,⟨true,117728701⟩⟩,
        ⟨⟨false,12702471⟩,⟨false,12778451⟩⟩, ⟨⟨true,1386098⟩,⟨true,1376658⟩⟩,
        ⟨⟨false,149794⟩,⟨false,151015⟩⟩, ⟨⟨true,16554⟩,⟨true,16325⟩⟩,
        ⟨⟨false,1744⟩,⟨false,1863⟩⟩, ⟨⟨true,254⟩,⟨true,140⟩⟩], [
        ⟨⟨false,8743170038144⟩,⟨false,8753198907286⟩⟩,
        ⟨⟨true,920487747434⟩,⟨true,918712990478⟩⟩,
        ⟨⟨false,97100284829⟩,⟨false,97364767595⟩⟩, ⟨⟨true,10356504588⟩,⟨true,10320143940⟩⟩,
        ⟨⟨false,1102709421⟩,⟨false,1107484592⟩⟩, ⟨⟨true,119029485⟩,⟨true,118420102⟩⟩,
        ⟨⟨false,12777712⟩,⟨false,12854058⟩⟩, ⟨⟨true,1394369⟩,⟨true,1384876⟩⟩,
        ⟨⟨false,150693⟩,⟨false,151919⟩⟩, ⟨⟨true,16652⟩,⟨true,16425⟩⟩,
        ⟨⟨false,1755⟩,⟨false,1874⟩⟩, ⟨⟨true,254⟩,⟨true,145⟩⟩, ⟨⟨true,24⟩,⟨false,78⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,10864898414672⟩,⟨false,10876853281182⟩⟩, [
        ⟨⟨false,10809252252890⟩,⟨false,10821222427165⟩⟩,
        ⟨⟨true,1089179155558⟩,⟨true,1087089972584⟩⟩,
        ⟨⟨false,110825889520⟩,⟨false,111129064200⟩⟩,
        ⟨⟨true,11479007470⟩,⟨true,11438400726⟩⟩, ⟨⟨false,1193665127⟩,⟨false,1198877433⟩⟩,
        ⟨⟨true,126447038⟩,⟨true,125794474⟩⟩, ⟨⟨false,13372379⟩,⟨false,13452876⟩⟩,
        ⟨⟨true,1442312⟩,⟨true,1432409⟩⟩, ⟨⟨false,154424⟩,⟨false,155731⟩⟩,
        ⟨⟨true,16971⟩,⟨true,16690⟩⟩, ⟨⟨false,1751⟩,⟨false,1920⟩⟩, ⟨⟨true,286⟩,⟨true,124⟩⟩], [
        ⟨⟨false,10864898414672⟩,⟨false,10876853281182⟩⟩,
        ⟨⟨true,1094925894076⟩,⟨true,1092833512743⟩⟩,
        ⟨⟨false,111425287777⟩,⟨false,111729294563⟩⟩,
        ⟨⟨true,11542317858⟩,⟨true,11501570834⟩⟩, ⟨⟨false,1200380581⟩,⟨false,1205613411⟩⟩,
        ⟨⟨true,127169225⟩,⟨true,126513854⟩⟩, ⟨⟨false,13449953⟩,⟨false,13530829⟩⟩,
        ⟨⟨true,1450779⟩,⟨true,1440821⟩⟩, ⟨⟨false,155340⟩,⟨false,156652⟩⟩,
        ⟨⟨true,17070⟩,⟨true,16791⟩⟩, ⟨⟨false,1762⟩,⟨false,1931⟩⟩, ⟨⟨true,286⟩,⟨true,129⟩⟩,
        ⟨⟨true,40⟩,⟨false,110⟩⟩, ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,12182900278666⟩,⟨false,12195856119179⟩⟩, [
        ⟨⟨false,12124221782370⟩,⟨false,12137196075027⟩⟩,
        ⟨⟨true,1178337893890⟩,⟨true,1176086903221⟩⟩,
        ⟨⟨false,116871581087⟩,⟨false,117192281856⟩⟩,
        ⟨⟨true,11892845587⟩,⟨true,11850587451⟩⟩, ⟨⟨false,1221867038⟩,⟨false,1227224355⟩⟩,
        ⟨⟨true,128395477⟩,⟨true,127730680⟩⟩, ⟨⟨false,13505740⟩,⟨false,13587262⟩⟩,
        ⟨⟨true,1451628⟩,⟨true,1441607⟩⟩, ⟨⟨false,155040⟩,⟨false,156400⟩⟩,
        ⟨⟨true,17040⟩,⟨true,16709⟩⟩, ⟨⟨false,1735⟩,⟨false,1952⟩⟩, ⟨⟨true,318⟩,⟨true,108⟩⟩], [
        ⟨⟨false,12182900278666⟩,⟨false,12195856119179⟩⟩,
        ⟨⟨true,1184291388657⟩,⟨true,1182037184839⟩⟩,
        ⟨⟨false,117485124733⟩,⟨false,117806674665⟩⟩,
        ⟨⟨true,11957129439⟩,⟨true,11914728727⟩⟩, ⟨⟨false,1228649392⟩,⟨false,1234027469⟩⟩,
        ⟨⟨true,129122310⟩,⟨true,128454682⟩⟩, ⟨⟨false,13583632⟩,⟨false,13665541⟩⟩,
        ⟨⟨true,1460118⟩,⟨true,1450041⟩⟩, ⟨⟨false,155957⟩,⟨false,157322⟩⟩,
        ⟨⟨true,17139⟩,⟨true,16810⟩⟩, ⟨⟨false,1746⟩,⟨false,1963⟩⟩, ⟨⟨true,318⟩,⟨true,113⟩⟩,
        ⟨⟨true,56⟩,⟨false,142⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,12994558800788⟩,⟨false,13008010766497⟩⟩, [
        ⟨⟨false,12934722265901⟩,⟨false,12948194430369⟩⟩,
        ⟨⟨true,1221547997090⟩,⟨true,1219215776259⟩⟩,
        ⟨⟨false,119180537880⟩,⟨false,119508610511⟩⟩,
        ⟨⟨true,12017751213⟩,⟨true,11974928229⟩⟩, ⟨⟨false,1228600897⟩,⟨false,1233998199⟩⟩,
        ⟨⟨true,128764855⟩,⟨true,128097322⟩⟩, ⟨⟨false,13525792⟩,⟨false,13607521⟩⟩,
        ⟨⟨true,1452768⟩,⟨true,1442688⟩⟩, ⟨⟨false,155077⟩,⟨false,156485⟩⟩,
        ⟨⟨true,17072⟩,⟨true,16693⟩⟩, ⟨⟨false,1719⟩,⟨false,1984⟩⟩, ⟨⟨true,350⟩,⟨true,92⟩⟩], [
        ⟨⟨false,12994558800788⟩,⟨false,13008010766497⟩⟩,
        ⟨⟨true,1227563844623⟩,⟨true,1225228420113⟩⟩,
        ⟨⟨false,119797458861⟩,⟨false,120126384853⟩⟩,
        ⟨⟨true,12082219456⟩,⟨true,12039253402⟩⟩, ⟨⟨false,1235393312⟩,⟨false,1240811420⟩⟩,
        ⟨⟨true,129492243⟩,⟨true,128821876⟩⟩, ⟨⟨false,13603714⟩,⟨false,13685834⟩⟩,
        ⟨⟨true,1461259⟩,⟨true,1451123⟩⟩, ⟨⟨false,155994⟩,⟨false,157407⟩⟩,
        ⟨⟨true,17171⟩,⟨true,16794⟩⟩, ⟨⟨false,1730⟩,⟨false,1995⟩⟩, ⟨⟨true,350⟩,⟨true,97⟩⟩,
        ⟨⟨true,72⟩,⟨false,174⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,13490079463776⟩,⟨false,13503760907851⟩⟩, [
        ⟨⟨false,13429867267178⟩,⟨false,13443569738964⟩⟩,
        ⟨⟨true,1240732087904⟩,⟨true,1238359440332⟩⟩,
        ⟨⟨false,119929303525⟩,⟨false,120260240828⟩⟩,
        ⟨⟨true,12047526689⟩,⟨true,12004537634⟩⟩, ⟨⟨false,1229783846⟩,⟨false,1235190001⟩⟩,
        ⟨⟨true,128813033⟩,⟨true,128145020⟩⟩, ⟨⟨false,13527710⟩,⟨false,13609507⟩⟩,
        ⟨⟨true,1452873⟩,⟨true,1442742⟩⟩, ⟨⟨false,155061⟩,⟨false,156517⟩⟩,
        ⟨⟨true,17104⟩,⟨true,16677⟩⟩, ⟨⟨false,1703⟩,⟨false,2016⟩⟩, ⟨⟨true,382⟩,⟨true,76⟩⟩], [
        ⟨⟨false,13490079463776⟩,⟨false,13503760907851⟩⟩,
        ⟨⟨true,1246762784648⟩,⟨true,1244386939318⟩⟩,
        ⟨⟨false,120546817998⟩,⟨false,120878609537⟩⟩,
        ⟨⟨true,12112018947⟩,⟨true,12068886743⟩⟩, ⟨⟨false,1236577239⟩,⟨false,1242004203⟩⟩,
        ⟨⟨true,129540462⟩,⟨true,128869612⟩⟩, ⟨⟨false,13605635⟩,⟨false,13687822⟩⟩,
        ⟨⟨true,1461364⟩,⟨true,1451177⟩⟩, ⟨⟨false,155978⟩,⟨false,157439⟩⟩,
        ⟨⟨true,17203⟩,⟨true,16778⟩⟩, ⟨⟨false,1714⟩,⟨false,2027⟩⟩, ⟨⟨true,382⟩,⟨true,81⟩⟩,
        ⟨⟨true,88⟩,⟨false,206⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,13789982782575⟩,⟨false,13803758706264⟩⟩, [
        ⟨⟨false,13729680969909⟩,⟨false,13743478233885⟩⟩,
        ⟨⟨true,1247956949697⟩,⟨true,1245564108991⟩⟩,
        ⟨⟨false,120107710709⟩,⟨false,120439613625⟩⟩,
        ⟨⟨true,12052100416⟩,⟨true,12009074375⟩⟩, ⟨⟨false,1229901869⟩,⟨false,1235309358⟩⟩,
        ⟨⟨true,128816228⟩,⟨true,128148133⟩⟩, ⟨⟨false,13527771⟩,⟨false,13609616⟩⟩,
        ⟨⟨true,1452905⟩,⟨true,1442726⟩⟩, ⟨⟨false,155045⟩,⟨false,156549⟩⟩,
        ⟨⟨true,17136⟩,⟨true,16661⟩⟩, ⟨⟨false,1687⟩,⟨false,2048⟩⟩, ⟨⟨true,414⟩,⟨true,60⟩⟩], [
        ⟨⟨false,13789982782575⟩,⟨false,13803758706264⟩⟩,
        ⟨⟨true,1253989923733⟩,⟨true,1251593886680⟩⟩,
        ⟨⟨false,120725284465⟩,⟨false,121058041765⟩⟩,
        ⟨⟨true,12116594256⟩,⟨true,12073425057⟩⟩, ⟨⟨false,1236695307⟩,⟨false,1242123602⟩⟩,
        ⟨⟨true,129543658⟩,⟨true,128872726⟩⟩, ⟨⟨false,13605696⟩,⟨false,13687931⟩⟩,
        ⟨⟨true,1461396⟩,⟨true,1451161⟩⟩, ⟨⟨false,155962⟩,⟨false,157471⟩⟩,
        ⟨⟨true,17235⟩,⟨true,16762⟩⟩, ⟨⟨false,1698⟩,⟨false,2059⟩⟩, ⟨⟨true,414⟩,⟨true,65⟩⟩,
        ⟨⟨true,104⟩,⟨false,238⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,13969924499413⟩,⟨false,13983730479316⟩⟩, [
        ⟨⟨false,13909613191093⟩,⟨false,13923440575328⟩⟩,
        ⟨⟨true,1249643568333⟩,⟨true,1247240405117⟩⟩,
        ⟨⟨false,120126527523⟩,⟨false,120458649864⟩⟩,
        ⟨⟨true,12052336919⟩,⟨true,12009306804⟩⟩, ⟨⟨false,1229904884⟩,⟨false,1235312482⟩⟩,
        ⟨⟨true,128816297⟩,⟨true,128148153⟩⟩, ⟨⟨false,13527755⟩,⟨false,13609648⟩⟩,
        ⟨⟨true,1452937⟩,⟨true,1442710⟩⟩, ⟨⟨false,155029⟩,⟨false,156581⟩⟩,
        ⟨⟨true,17168⟩,⟨true,16645⟩⟩, ⟨⟨false,1671⟩,⟨false,2080⟩⟩, ⟨⟨true,446⟩,⟨true,44⟩⟩], [
        ⟨⟨false,13969924499413⟩,⟨false,13983730479316⟩⟩,
        ⟨⟨true,1255676659616⟩,⟨true,1253270300038⟩⟩,
        ⟨⟨false,120744102805⟩,⟨false,121077079545⟩⟩,
        ⟨⟨true,12116830780⟩,⟨true,12073657507⟩⟩, ⟨⟨false,1236698322⟩,⟨false,1242126727⟩⟩,
        ⟨⟨true,129543727⟩,⟨true,128872746⟩⟩, ⟨⟨false,13605680⟩,⟨false,13687963⟩⟩,
        ⟨⟨true,1461428⟩,⟨true,1451145⟩⟩, ⟨⟨false,155946⟩,⟨false,157503⟩⟩,
        ⟨⟨true,17267⟩,⟨true,16746⟩⟩, ⟨⟨false,1682⟩,⟨false,2091⟩⟩, ⟨⟨true,446⟩,⟨true,49⟩⟩,
        ⟨⟨true,120⟩,⟨false,270⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,14076949056050⟩,⟨false,14090771913806⟩⟩, [
        ⟨⟨false,14016635176971⟩,⟨false,14030479464942⟩⟩,
        ⟨⟨true,1249062841414⟩,⟨true,1246653739258⟩⟩,
        ⟨⟨false,120131606758⟩,⟨false,120463801676⟩⟩,
        ⟨⟨true,12052286955⟩,⟨true,12009255792⟩⟩, ⟨⟨false,1229905393⟩,⟨false,1235313049⟩⟩,
        ⟨⟨true,128816312⟩,⟨true,128148120⟩⟩, ⟨⟨false,13527739⟩,⟨false,13609680⟩⟩,
        ⟨⟨true,1452954⟩,⟨true,1442679⟩⟩, ⟨⟨false,155013⟩,⟨false,156613⟩⟩,
        ⟨⟨true,17185⟩,⟨true,16614⟩⟩, ⟨⟨false,1655⟩,⟨false,2112⟩⟩, ⟨⟨true,463⟩,⟨true,13⟩⟩], [
        ⟨⟨false,14076949056050⟩,⟨false,14090771913806⟩⟩,
        ⟨⟨true,1255095907338⟩,⟨true,1252683609050⟩⟩,
        ⟨⟨false,120749182309⟩,⟨false,121082231624⟩⟩,
        ⟨⟨true,12116780813⟩,⟨true,12073606491⟩⟩, ⟨⟨false,1236698831⟩,⟨false,1242127294⟩⟩,
        ⟨⟨true,129543742⟩,⟨true,128872713⟩⟩, ⟨⟨false,13605664⟩,⟨false,13687995⟩⟩,
        ⟨⟨true,1461445⟩,⟨true,1451114⟩⟩, ⟨⟨false,155930⟩,⟨false,157535⟩⟩,
        ⟨⟨true,17284⟩,⟨true,16715⟩⟩, ⟨⟨false,1666⟩,⟨false,2123⟩⟩, ⟨⟨true,463⟩,⟨true,18⟩⟩,
        ⟨⟨true,136⟩,⟨false,302⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,14140049109131⟩,⟨false,14153891903586⟩⟩, [
        ⟨⟨false,14079721576771⟩,⟨false,14093585869340⟩⟩,
        ⟨⟨true,1247781919668⟩,⟨true,1245368870495⟩⟩,
        ⟨⟨false,120158767294⟩,⟨false,120491111627⟩⟩,
        ⟨⟨true,12051687924⟩,⟨true,12008651858⟩⟩, ⟨⟨false,1229919053⟩,⟨false,1235326894⟩⟩,
        ⟨⟨true,128816016⟩,⟨true,128147772⟩⟩, ⟨⟨false,13527726⟩,⟨false,13609715⟩⟩,
        ⟨⟨true,1452970⟩,⟨true,1442647⟩⟩, ⟨⟨false,154997⟩,⟨false,156645⟩⟩,
        ⟨⟨true,17201⟩,⟨true,16582⟩⟩, ⟨⟨false,1639⟩,⟨false,2144⟩⟩, ⟨⟨true,479⟩,⟨false,19⟩⟩], [
        ⟨⟨false,14140049109131⟩,⟨false,14153891903586⟩⟩,
        ⟨⟨true,1253814684423⟩,⟨true,1251398439898⟩⟩,
        ⟨⟨false,120776349720⟩,⟨false,121109548457⟩⟩,
        ⟨⟨true,12116181620⟩,⟨true,12073002396⟩⟩, ⟨⟨false,1236712496⟩,⟨false,1242141141⟩⟩,
        ⟨⟨true,129543446⟩,⟨true,128872365⟩⟩, ⟨⟨false,13605651⟩,⟨false,13688030⟩⟩,
        ⟨⟨true,1461461⟩,⟨true,1451082⟩⟩, ⟨⟨false,155914⟩,⟨false,157567⟩⟩,
        ⟨⟨true,17300⟩,⟨true,16683⟩⟩, ⟨⟨false,1650⟩,⟨false,2155⟩⟩, ⟨⟨true,479⟩,⟨false,14⟩⟩,
        ⟨⟨true,152⟩,⟨false,334⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,14176930401234⟩,⟨false,14190790851847⟩⟩, [
        ⟨⟨false,14116579528143⟩,⟨false,14130461545989⟩⟩,
        ⟨⟨true,1246482203615⟩,⟨true,1244066414443⟩⟩,
        ⟨⟨false,120205276405⟩,⟨false,120537796067⟩⟩,
        ⟨⟨true,12049999443⟩,⟨true,12006954367⟩⟩, ⟨⟨false,1229981185⟩,⟨false,1235389498⟩⟩,
        ⟨⟨true,128813720⟩,⟨true,128145411⟩⟩, ⟨⟨false,13527792⟩,⟨false,13609829⟩⟩,
        ⟨⟨true,1452986⟩,⟨true,1442615⟩⟩, ⟨⟨false,154981⟩,⟨false,156677⟩⟩,
        ⟨⟨true,17217⟩,⟨true,16550⟩⟩, ⟨⟨false,1623⟩,⟨false,2176⟩⟩, ⟨⟨true,495⟩,⟨false,51⟩⟩], [
        ⟨⟨false,14176930401234⟩,⟨false,14190790851847⟩⟩,
        ⟨⟨true,1252514121066⟩,⟨true,1250095137586⟩⟩,
        ⟨⟨false,120822890026⟩,⟨false,121156264093⟩⟩,
        ⟨⟨true,12114491977⟩,⟨true,12071303738⟩⟩, ⟨⟨false,1236774674⟩,⟨false,1242203789⟩⟩,
        ⟨⟨true,129541150⟩,⟨true,128870002⟩⟩, ⟨⟨false,13605717⟩,⟨false,13688144⟩⟩,
        ⟨⟨true,1461477⟩,⟨true,1451050⟩⟩, ⟨⟨false,155898⟩,⟨false,157599⟩⟩,
        ⟨⟨true,17316⟩,⟨true,16651⟩⟩, ⟨⟨false,1634⟩,⟨false,2187⟩⟩, ⟨⟨true,495⟩,⟨false,46⟩⟩,
        ⟨⟨true,168⟩,⟨false,366⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,14198300800949⟩,⟨false,14212175057497⟩⟩, [
        ⟨⟨false,14137922642769⟩,⟨false,14151818520201⟩⟩,
        ⟨⟨true,1245408615083⟩,⟨true,1242990881733⟩⟩,
        ⟨⟨false,120259673010⟩,⟨false,120592360996⟩⟩,
        ⟨⟨true,12047223052⟩,⟨true,12004165973⟩⟩, ⟨⟨false,1230123897⟩,⟨false,1235533035⟩⟩,
        ⟨⟨true,128806353⟩,⟨true,128137947⟩⟩, ⟨⟨false,13528153⟩,⟨false,13610243⟩⟩,
        ⟨⟨true,1452990⟩,⟨true,1442571⟩⟩, ⟨⟨false,154965⟩,⟨false,156709⟩⟩,
        ⟨⟨true,17233⟩,⟨true,16518⟩⟩, ⟨⟨false,1607⟩,⟨false,2208⟩⟩, ⟨⟨true,511⟩,⟨false,83⟩⟩], [
        ⟨⟨false,14198300800949⟩,⟨false,14212175057497⟩⟩,
        ⟨⟨true,1251439139961⟩,⟨true,1249018213204⟩⟩,
        ⟨⟨false,120877358224⟩,⟨false,121210900647⟩⟩,
        ⟨⟨true,12111711881⟩,⟨true,12068511631⟩⟩, ⟨⟨false,1236917577⟩,⟨false,1242347517⟩⟩,
        ⟨⟨true,129533776⟩,⟨true,128862529⟩⟩, ⟨⟨false,13606080⟩,⟨false,13688558⟩⟩,
        ⟨⟨true,1461481⟩,⟨true,1451006⟩⟩, ⟨⟨false,155882⟩,⟨false,157631⟩⟩,
        ⟨⟨true,17332⟩,⟨true,16619⟩⟩, ⟨⟨false,1618⟩,⟨false,2219⟩⟩, ⟨⟨true,511⟩,⟨false,78⟩⟩,
        ⟨⟨true,184⟩,⟨false,398⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,14210576586027⟩,⟨false,14224460882442⟩⟩, [
        ⟨⟨false,14150172019999⟩,⟨false,14164077972384⟩⟩,
        ⟨⟨true,1244607281290⟩,⟨true,1242188140094⟩⟩,
        ⟨⟨false,120312322439⟩,⟨false,120645157355⟩⟩,
        ⟨⟨true,12043748683⟩,⟨true,12000678317⟩⟩, ⟨⟨false,1230354160⟩,⟨false,1235764440⟩⟩,
        ⟨⟨true,128791048⟩,⟨true,128122504⟩⟩, ⟨⟨false,13529154⟩,⟨false,13611298⟩⟩,
        ⟨⟨true,1452945⟩,⟨true,1442478⟩⟩, ⟨⟨false,154949⟩,⟨false,156741⟩⟩,
        ⟨⟨true,17249⟩,⟨true,16486⟩⟩, ⟨⟨false,1591⟩,⟨false,2240⟩⟩, ⟨⟨true,527⟩,⟨false,115⟩⟩], [
        ⟨⟨false,14210576586027⟩,⟨false,14224460882442⟩⟩,
        ⟨⟨true,1250636063453⟩,⟨true,1248213729424⟩⟩,
        ⟨⟨false,120930123159⟩,⟨false,121263812596⟩⟩,
        ⟨⟨true,12108229818⟩,⟨true,12065016277⟩⟩, ⟨⟨false,1237148355⟩,⟨false,1242579439⟩⟩,
        ⟨⟨true,129518435⟩,⟨true,128847054⟩⟩, ⟨⟨false,13607083⟩,⟨false,13689615⟩⟩,
        ⟨⟨true,1461436⟩,⟨true,1450913⟩⟩, ⟨⟨false,155866⟩,⟨false,157663⟩⟩,
        ⟨⟨true,17348⟩,⟨true,16587⟩⟩, ⟨⟨false,1602⟩,⟨false,2251⟩⟩, ⟨⟨true,527⟩,⟨false,110⟩⟩,
        ⟨⟨true,200⟩,⟨false,430⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,14217567211240⟩,⟨false,14231458457869⟩⟩, [
        ⟨⟨false,14157139861986⟩,⟨false,14171052784042⟩⟩,
        ⟨⟨true,1244045581421⟩,⟨true,1241625425763⟩⟩,
        ⟨⟨false,120357733940⟩,⟨false,120690689702⟩⟩,
        ⟨⟨true,12040066667⟩,⟨true,11996983178⟩⟩, ⟨⟨false,1230653563⟩,⟨false,1236065200⟩⟩,
        ⟨⟨true,128766652⟩,⟨true,128097934⟩⟩, ⟨⟨false,13531127⟩,⟨false,13613333⟩⟩,
        ⟨⟨true,1452807⟩,⟨true,1442290⟩⟩, ⟨⟨false,154938⟩,⟨false,156778⟩⟩,
        ⟨⟨true,17265⟩,⟨true,16454⟩⟩, ⟨⟨false,1575⟩,⟨false,2272⟩⟩, ⟨⟨true,543⟩,⟨false,147⟩⟩], [
        ⟨⟨false,14217567211240⟩,⟨false,14231458457869⟩⟩,
        ⟨⟨true,1250072516229⟩,⟨true,1247649167749⟩⟩,
        ⟨⟨false,120975684881⟩,⟨false,121309495306⟩⟩,
        ⟨⟨true,12104535553⟩,⟨true,12061308860⟩⟩, ⟨⟨false,1237448760⟩,⟨false,1242881205⟩⟩,
        ⟨⟨true,129493958⟩,⟨true,128822399⟩⟩, ⟨⟨false,13609062⟩,⟨false,13691657⟩⟩,
        ⟨⟨true,1461296⟩,⟨true,1450723⟩⟩, ⟨⟨false,155855⟩,⟨false,157700⟩⟩,
        ⟨⟨true,17364⟩,⟨true,16555⟩⟩, ⟨⟨false,1586⟩,⟨false,2283⟩⟩, ⟨⟨true,543⟩,⟨false,142⟩⟩,
        ⟨⟨true,216⟩,⟨false,462⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,14221513718191⟩,⟨false,14235409602411⟩⟩, [
        ⟨⟨false,14161068202439⟩,⟨false,14174985770658⟩⟩,
        ⟨⟨true,1243668910163⟩,⟨true,1241248037644⟩⟩,
        ⟨⟨false,120393926219⟩,⟨false,120726977600⟩⟩,
        ⟨⟨true,12036581999⟩,⟨true,11993486493⟩⟩, ⟨⟨false,1230989762⟩,⟨false,1236402854⟩⟩,
        ⟨⟨true,128734166⟩,⟨true,128065242⟩⟩, ⟨⟨false,13534252⟩,⟨false,13616525⟩⟩,
        ⟨⟨true,1452526⟩,⟨true,1441958⟩⟩, ⟨⟨false,154944⟩,⟨false,156832⟩⟩,
        ⟨⟨true,17281⟩,⟨true,16422⟩⟩, ⟨⟨false,1559⟩,⟨false,2304⟩⟩, ⟨⟨true,559⟩,⟨false,179⟩⟩], [
        ⟨⟨false,14221513718191⟩,⟨false,14235409602411⟩⟩,
        ⟨⟨true,1249694095801⟩,⟨true,1247270029971⟩⟩,
        ⟨⟨false,121012045931⟩,⟨false,121345952148⟩⟩,
        ⟨⟨true,12101034568⟩,⟨true,12057795824⟩⟩, ⟨⟨false,1237786541⟩,⟨false,1243220443⟩⟩,
        ⟨⟨true,129461319⟩,⟨true,128789551⟩⟩, ⟨⟨false,13612203⟩,⟨false,13694863⟩⟩,
        ⟨⟨true,1461012⟩,⟨true,1450390⟩⟩, ⟨⟨false,155861⟩,⟨false,157754⟩⟩,
        ⟨⟨true,17380⟩,⟨true,16523⟩⟩, ⟨⟨false,1570⟩,⟨false,2315⟩⟩, ⟨⟨true,559⟩,⟨false,174⟩⟩,
        ⟨⟨true,232⟩,⟨false,494⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,14223722433974⟩,⟨false,14237621323243⟩⟩, [
        ⟨⟨false,14163263255274⟩,⟨false,14177183830476⟩⟩,
        ⟨⟨true,1243424743818⟩,⟨true,1241003375813⟩⟩,
        ⟨⟨false,120421128297⟩,⟨false,120754253184⟩⟩,
        ⟨⟨true,12033546783⟩,⟨true,11990440901⟩⟩, ⟨⟨false,1231328949⟩,⟨false,1236743476⟩⟩,
        ⟨⟨true,128696223⟩,⟨true,128027069⟩⟩, ⟨⟨false,13538484⟩,⟨false,13620830⟩⟩,
        ⟨⟨true,1452071⟩,⟨true,1441454⟩⟩, ⟨⟨false,154973⟩,⟨false,156909⟩⟩,
        ⟨⟨true,17297⟩,⟨true,16390⟩⟩, ⟨⟨false,1543⟩,⟨false,2336⟩⟩, ⟨⟨true,575⟩,⟨false,211⟩⟩], [
        ⟨⟨false,14223722433974⟩,⟨false,14237621323243⟩⟩,
        ⟨⟨true,1249448404898⟩,⟨true,1247023842761⟩⟩,
        ⟨⟨false,121039418392⟩,⟨false,121373398320⟩⟩,
        ⟨⟨true,12097980282⟩,⟨true,12054731125⟩⟩, ⟨⟨false,1238127866⟩,⟨false,1243563210⟩⟩,
        ⟨⟨true,129423136⟩,⟨true,128751135⟩⟩, ⟨⟨false,13616463⟩,⟨false,13699193⟩⟩,
        ⟨⟨true,1460556⟩,⟨true,1449882⟩⟩, ⟨⟨false,155890⟩,⟨false,157833⟩⟩,
        ⟨⟨true,17396⟩,⟨true,16491⟩⟩, ⟨⟨false,1554⟩,⟨false,2347⟩⟩, ⟨⟨true,575⟩,⟨false,206⟩⟩,
        ⟨⟨true,248⟩,⟨false,526⟩⟩, ⟨⟨true,385⟩,⟨false,383⟩⟩, ⟨⟨true,256⟩,⟨false,512⟩⟩]⟩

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
        (hz : (⟨⟨false,0⟩,⟨false,9817068105⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,0⟩,⟨false,9817068105⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z56B0
