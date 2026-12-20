import Discharge.CalEarly.P3Z73D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z73B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z73D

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

private def midA : Iv := ⟨⟨false,22633922188904⟩,⟨false,22635960205402⟩⟩
private def halfA : Iv := ⟨⟨false,4013512206393⟩,⟨false,4013575408241⟩⟩
private def midB : Iv := ⟨⟨false,30709744811857⟩,⟨false,30710795421030⟩⟩
private def halfB : Iv := ⟨⟨false,4061259807386⟩,⟨false,4062310416559⟩⟩
private def midDiff : Iv := ⟨⟨true,8075822622955⟩,⟨true,8074835215625⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4139386651972⟩,⟨true,4139331728791⟩⟩,
    ⟨⟨false,132024850009⟩,⟨false,132025773177⟩⟩, ⟨⟨false,1177475797⟩,⟨false,1177566629⟩⟩,
    ⟨⟨true,13616081⟩,⟨true,13615955⟩⟩, ⟨⟨true,1045647⟩,⟨true,1045556⟩⟩,
    ⟨⟨false,10912⟩,⟨false,10916⟩⟩, ⟨⟨false,1357⟩,⟨false,1361⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4139332881149⟩,⟨false,4139385535484⟩⟩,
    ⟨⟨false,128975685982⟩,⟨false,129011687209⟩⟩, ⟨⟨false,1403232443⟩,⟨false,1403901205⟩⟩,
    ⟨⟨true,11463269⟩,⟨true,11450768⟩⟩, ⟨⟨true,1210399⟩,⟨true,1209142⟩⟩,
    ⟨⟨false,4408⟩,⟨false,4431⟩⟩, ⟨⟨false,1779⟩,⟨false,1788⟩⟩, ⟨⟨false,19⟩,⟨false,23⟩⟩,
    ⟨⟨true,4⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1827132343398⟩,⟨false,1827733086469⟩⟩, [
        ⟨⟨false,1815657249640⟩,⟨false,1816263856972⟩⟩,
        ⟨⟨true,203741874429⟩,⟨true,203576103593⟩⟩,
        ⟨⟨false,22856850957⟩,⟨false,22886671134⟩⟩, ⟨⟨true,2574429724⟩,⟨true,2569790550⟩⟩,
        ⟨⟨false,289310991⟩,⟨false,289981126⟩⟩, ⟨⟨true,32707109⟩,⟨true,32614532⟩⟩,
        ⟨⟨false,3681521⟩,⟨false,3693962⟩⟩, ⟨⟨true,417757⟩,⟨true,416097⟩⟩,
        ⟨⟨false,47074⟩,⟨false,47320⟩⟩, ⟨⟨true,5386⟩,⟨true,5314⟩⟩,
        ⟨⟨false,581⟩,⟨false,632⟩⟩, ⟨⟨true,94⟩,⟨true,43⟩⟩], [
        ⟨⟨false,1827132343398⟩,⟨false,1827733086469⟩⟩,
        ⟨⟨true,205032013859⟩,⟨true,204866256018⟩⟩,
        ⟨⟨false,23002099475⟩,⟨false,23031992417⟩⟩, ⟨⟨true,2590820718⟩,⟨true,2586164808⟩⟩,
        ⟨⟨false,291159332⟩,⟨false,291832349⟩⟩, ⟨⟨true,32916462⟩,⟨true,32823445⟩⟩,
        ⟨⟨false,3705163⟩,⟨false,3717668⟩⟩, ⟨⟨true,420444⟩,⟨true,418773⟩⟩,
        ⟨⟨false,47378⟩,⟨false,47625⟩⟩, ⟨⟨true,5420⟩,⟨true,5346⟩⟩,
        ⟨⟨false,584⟩,⟨false,637⟩⟩, ⟨⟨true,95⟩,⟨true,43⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3157625306668⟩,⟨false,3158612955506⟩⟩, [
        ⟨⟨false,3139809777173⟩,⟨false,3140807522528⟩⟩,
        ⟨⟨true,333091672784⟩,⟨true,332816493491⟩⟩,
        ⟨⟨false,35494117575⟩,⟨false,35541768753⟩⟩, ⟨⟨true,3814817009⟩,⟨true,3807715794⟩⟩,
        ⟨⟨false,410793060⟩,⟨false,411776676⟩⟩, ⟨⟨true,44687663⟩,⟨true,44557018⟩⟩,
        ⟨⟨false,4857568⟩,⟨false,4874517⟩⟩, ⟨⟨true,534300⟩,⟨true,532091⟩⟩,
        ⟨⟨false,58516⟩,⟨false,58861⟩⟩, ⟨⟨true,6551⟩,⟨true,6424⟩⟩,
        ⟨⟨false,670⟩,⟨false,769⟩⟩, ⟨⟨true,130⟩,⟨true,30⟩⟩], [
        ⟨⟨false,3157625306668⟩,⟨false,3158612955506⟩⟩,
        ⟨⟨true,335002860139⟩,⟨true,334727748982⟩⟩,
        ⟨⟨false,35700317650⟩,⟨false,35748072260⟩⟩, ⟨⟨true,3837206638⟩,⟨true,3830082044⟩⟩,
        ⟨⟨false,413231482⟩,⟨false,414218996⟩⟩, ⟨⟨true,44955365⟩,⟨true,44824136⟩⟩,
        ⟨⟨false,4886963⟩,⟨false,4903991⟩⟩, ⟨⟨true,537560⟩,⟨true,535338⟩⟩,
        ⟨⟨false,58876⟩,⟨false,59225⟩⟩, ⟨⟨true,6592⟩,⟨true,6461⟩⟩,
        ⟨⟨false,673⟩,⟨false,774⟩⟩, ⟨⟨true,131⟩,⟨true,30⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,4118442723379⟩,⟨false,4119673319296⟩⟩, [
        ⟨⟨false,4097309864245⟩,⟨false,4098553427399⟩⟩,
        ⟨⟨true,412647788614⟩,⟨true,412300722764⟩⟩,
        ⟨⟨false,42109142461⟩,⟨false,42167179933⟩⟩, ⟨⟨true,4367980014⟩,⟨true,4359634761⟩⟩,
        ⟨⟨false,456956092⟩,⟨false,458076206⟩⟩, ⟨⟨true,48572425⟩,⟨true,48427509⟩⟩,
        ⟨⟨false,5182842⟩,⟨false,5201264⟩⟩, ⟨⟨true,561861⟩,⟨true,559478⟩⟩,
        ⟨⟨false,60808⟩,⟨false,61213⟩⟩, ⟨⟨true,6772⟩,⟨true,6596⟩⟩,
        ⟨⟨false,662⟩,⟨false,810⟩⟩, ⟨⟨true,162⟩,⟨true,14⟩⟩], [
        ⟨⟨false,4118442723379⟩,⟨false,4119673319296⟩⟩,
        ⟨⟨true,414835706769⟩,⟨true,414488758720⟩⟩,
        ⟨⟨false,42338492889⟩,⟨false,42396645926⟩⟩, ⟨⟨true,4392313106⟩,⟨true,4383942048⟩⟩,
        ⟨⟨false,459557643⟩,⟨false,460681981⟩⟩, ⟨⟨true,48853900⟩,⟨true,48708371⟩⟩,
        ⟨⟨false,5213398⟩,⟨false,5231902⟩⟩, ⟨⟨true,565219⟩,⟨true,562822⟩⟩,
        ⟨⟨false,61176⟩,⟨false,61584⟩⟩, ⟨⟨true,6816⟩,⟨true,6633⟩⟩,
        ⟨⟨false,665⟩,⟨false,815⟩⟩, ⟨⟨true,163⟩,⟨true,14⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4806547954659⟩,⟨false,4807926463834⟩⟩, [
        ⟨⟨false,4783801032322⟩,⟨false,4785194335043⟩⟩,
        ⟨⟨true,459618350169⟩,⟨true,459224130102⟩⟩,
        ⟨⟨false,45328676124⟩,⟨false,45392564930⟩⟩, ⟨⟨true,4590293764⟩,⟨true,4581359590⟩⟩,
        ⟨⟨false,472281642⟩,⟨false,473455742⟩⟩, ⟨⟨true,49640187⟩,⟨true,49490551⟩⟩,
        ⟨⟨false,5256818⟩,⟨false,5275668⟩⟩, ⟨⟨true,567084⟩,⟨true,564622⟩⟩,
        ⟨⟨false,61147⟩,⟨false,61602⟩⟩, ⟨⟨true,6821⟩,⟨true,6597⟩⟩,
        ⟨⟨false,646⟩,⟨false,842⟩⟩, ⟨⟨true,194⟩,⟨false,2⟩⟩], [
        ⟨⟨false,4806547954659⟩,⟨false,4807926463834⟩⟩,
        ⟨⟨true,461917395158⟩,⟨true,461523324930⟩⟩,
        ⟨⟨false,45565709868⟩,⟨false,45629718694⟩⟩, ⟨⟨true,4615160594⟩,⟨true,4606199839⟩⟩,
        ⟨⟨false,474920289⟩,⟨false,476098703⟩⟩, ⟨⟨true,49924259⟩,⟨true,49774002⟩⟩,
        ⟨⟨false,5287554⟩,⟨false,5306490⟩⟩, ⟨⟨true,570453⟩,⟨true,567980⟩⟩,
        ⟨⟨false,61515⟩,⟨false,61975⟩⟩, ⟨⟨true,6865⟩,⟨true,6634⟩⟩,
        ⟨⟨false,649⟩,⟨false,847⟩⟩, ⟨⟨true,195⟩,⟨false,2⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5295261705942⟩,⟨false,5296726769764⟩⟩, [
        ⟨⟨false,5271806932773⟩,⟨false,5273287864864⟩⟩,
        ⟨⟨true,485817921671⟩,⟨true,485392751427⟩⟩,
        ⟨⟨false,46740682991⟩,⟨false,46807713971⟩⟩, ⟨⟨true,4667198172⟩,⟨true,4658010437⟩⟩,
        ⟨⟨false,476466958⟩,⟨false,477659631⟩⟩, ⟨⟨true,49871301⟩,⟨true,49720344⟩⟩,
        ⟨⟨false,5269488⟩,⟨false,5288456⟩⟩, ⟨⟨true,567816⟩,⟨true,565303⟩⟩,
        ⟨⟨false,61162⟩,⟨false,61665⟩⟩, ⟨⟨true,6853⟩,⟨true,6581⟩⟩,
        ⟨⟨false,630⟩,⟨false,874⟩⟩, ⟨⟨true,226⟩,⟨false,18⟩⟩], [
        ⟨⟨false,5295261705942⟩,⟨false,5296726769764⟩⟩,
        ⟨⟨true,488155376111⟩,⟨true,487730371994⟩⟩,
        ⟨⟨false,46979814884⟩,⟨false,47046967364⟩⟩, ⟨⟨true,4692180423⟩,⟨true,4682965894⟩⟩,
        ⟨⟨false,479111966⟩,⟨false,480308971⟩⟩, ⟨⟨true,50155725⟩,⟨true,50004149⟩⟩,
        ⟨⟨false,5300242⟩,⟨false,5319299⟩⟩, ⟨⟨true,571186⟩,⟨true,568662⟩⟩,
        ⟨⟨false,61530⟩,⟨false,62038⟩⟩, ⟨⟨true,6897⟩,⟨true,6618⟩⟩,
        ⟨⟨false,633⟩,⟨false,879⟩⟩, ⟨⟨true,227⟩,⟨false,18⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5639484769357⟩,⟨false,5640997784742⟩⟩, [
        ⟨⟨false,5615766855211⟩,⟨false,5617296305695⟩⟩,
        ⟨⟨true,499192824083⟩,⟨true,498747264463⟩⟩,
        ⟨⟨false,47265406541⟩,⟨false,47334000662⟩⟩, ⟨⟨true,4688144725⟩,⟨true,4678863168⟩⟩,
        ⟨⟨false,477304526⟩,⟨false,478502324⟩⟩, ⟨⟨true,49905557⟩,⟨true,49754307⟩⟩,
        ⟨⟨false,5270857⟩,⟨false,5289882⟩⟩, ⟨⟨true,567899⟩,⟨true,565336⟩⟩,
        ⟨⟨false,61146⟩,⟨false,61697⟩⟩, ⟨⟨true,6885⟩,⟨true,6565⟩⟩,
        ⟨⟨false,614⟩,⟨false,906⟩⟩, ⟨⟨true,258⟩,⟨false,34⟩⟩], [
        ⟨⟨false,5639484769357⟩,⟨false,5640997784742⟩⟩,
        ⟨⟨true,501540729454⟩,⟨true,501095342232⟩⟩,
        ⟨⟨false,47504958458⟩,⟨false,47573674510⟩⟩, ⟨⟨true,4713144061⟩,⟨true,4703835665⟩⟩,
        ⟨⟨false,479950231⟩,⟨false,481152366⟩⟩, ⟨⟨true,50190009⟩,⟨true,50038143⟩⟩,
        ⟨⟨false,5301612⟩,⟨false,5320728⟩⟩, ⟨⟨true,571269⟩,⟨true,568695⟩⟩,
        ⟨⟨false,61514⟩,⟨false,62070⟩⟩, ⟨⟨true,6929⟩,⟨true,6602⟩⟩,
        ⟨⟨false,617⟩,⟨false,911⟩⟩, ⟨⟨true,259⟩,⟨false,34⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5879927181907⟩,⟨false,5881464613598⟩⟩, [
        ⟨⟨false,5856137777245⟩,⟨false,5857691889649⟩⟩,
        ⟨⟨true,504965537617⟩,⟨true,504506453680⟩⟩,
        ⟨⟨false,47407782718⟩,⟨false,47477047994⟩⟩, ⟨⟨true,4691789918⟩,⟨true,4682482275⟩⟩,
        ⟨⟨false,477398746⟩,⟨false,478597506⟩⟩, ⟨⟨true,49908113⟩,⟨true,49756793⟩⟩,
        ⟨⟨false,5270900⟩,⟨false,5289974⟩⟩, ⟨⟨true,567931⟩,⟨true,565320⟩⟩,
        ⟨⟨false,61130⟩,⟨false,61729⟩⟩, ⟨⟨true,6917⟩,⟨true,6549⟩⟩,
        ⟨⟨false,598⟩,⟨false,938⟩⟩, ⟨⟨true,290⟩,⟨false,50⟩⟩], [
        ⟨⟨false,5879927181907⟩,⟨false,5881464613598⟩⟩,
        ⟨⟨true,507315258650⟩,⟨true,506856348552⟩⟩,
        ⟨⟨false,47647381947⟩,⟨false,47716769248⟩⟩, ⟨⟨true,4716790515⟩,⟨true,4707456028⟩⟩,
        ⟨⟨false,480044486⟩,⟨false,481247582⟩⟩, ⟨⟨true,50192566⟩,⟨true,50040629⟩⟩,
        ⟨⟨false,5301655⟩,⟨false,5320820⟩⟩, ⟨⟨true,571301⟩,⟨true,568679⟩⟩,
        ⟨⟨false,61498⟩,⟨false,62102⟩⟩, ⟨⟨true,6961⟩,⟨true,6586⟩⟩,
        ⟨⟨false,601⟩,⟨false,943⟩⟩, ⟨⟨true,291⟩,⟨false,50⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,6046486100871⟩,⟨false,6048034165373⟩⟩, [
        ⟨⟨false,6022688302464⟩,⟨false,6024253105760⟩⟩,
        ⟨⟨true,506477796384⟩,⟨true,506009654518⟩⟩,
        ⟨⟨false,47424417194⟩,⟨false,47493871041⟩⟩, ⟨⟨true,4691997122⟩,⟨true,4682686010⟩⟩,
        ⟨⟨false,477401374⟩,⟨false,478600230⟩⟩, ⟨⟨true,49908177⟩,⟨true,49756808⟩⟩,
        ⟨⟨false,5270884⟩,⟨false,5290006⟩⟩, ⟨⟨true,567963⟩,⟨true,565304⟩⟩,
        ⟨⟨false,61114⟩,⟨false,61761⟩⟩, ⟨⟨true,6949⟩,⟨true,6533⟩⟩,
        ⟨⟨false,582⟩,⟨false,970⟩⟩, ⟨⟨true,322⟩,⟨false,66⟩⟩], [
        ⟨⟨false,6046486100871⟩,⟨false,6048034165373⟩⟩,
        ⟨⟨true,508827620147⟩,⟨true,508359652131⟩⟩,
        ⟨⟨false,47664017757⟩,⟨false,47733593633⟩⟩, ⟨⟨true,4716997735⟩,⟨true,4707659780⟩⟩,
        ⟨⟨false,480047114⟩,⟨false,481250306⟩⟩, ⟨⟨true,50192630⟩,⟨true,50040644⟩⟩,
        ⟨⟨false,5301639⟩,⟨false,5320852⟩⟩, ⟨⟨true,571333⟩,⟨true,568663⟩⟩,
        ⟨⟨false,61482⟩,⟨false,62134⟩⟩, ⟨⟨true,6993⟩,⟨true,6570⟩⟩,
        ⟨⟨false,585⟩,⟨false,975⟩⟩, ⟨⟨true,323⟩,⟨false,66⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,6160906199001⟩,⟨false,6162461525740⟩⟩, [
        ⟨⟨false,6137105294085⟩,⟨false,6138677388603⟩⟩,
        ⟨⟨true,505800174639⟩,⟨true,505325882339⟩⟩,
        ⟨⟨false,47430559922⟩,⟨false,47500096071⟩⟩, ⟨⟨true,4691934326⟩,⟨true,4682621972⟩⟩,
        ⟨⟨false,477402043⟩,⟨false,478600961⟩⟩, ⟨⟨true,49908190⟩,⟨true,49756773⟩⟩,
        ⟨⟨false,5270868⟩,⟨false,5290038⟩⟩, ⟨⟨true,567980⟩,⟨true,565273⟩⟩,
        ⟨⟨false,61098⟩,⟨false,61793⟩⟩, ⟨⟨true,6966⟩,⟨true,6502⟩⟩,
        ⟨⟨false,566⟩,⟨false,1002⟩⟩, ⟨⟨true,339⟩,⟨false,97⟩⟩], [
        ⟨⟨false,6160906199001⟩,⟨false,6162461525740⟩⟩,
        ⟨⟨true,508149966552⟩,⟨true,507675848383⟩⟩,
        ⟨⟨false,47670160833⟩,⟨false,47739819014⟩⟩, ⟨⟨true,4716934935⟩,⟨true,4707595738⟩⟩,
        ⟨⟨false,480047783⟩,⟨false,481251037⟩⟩, ⟨⟨true,50192643⟩,⟨true,50040609⟩⟩,
        ⟨⟨false,5301623⟩,⟨false,5320884⟩⟩, ⟨⟨true,571350⟩,⟨true,568632⟩⟩,
        ⟨⟨false,61466⟩,⟨false,62166⟩⟩, ⟨⟨true,7010⟩,⟨true,6539⟩⟩,
        ⟨⟨false,569⟩,⟨false,1007⟩⟩, ⟨⟨true,340⟩,⟨false,97⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6238855680562⟩,⟨false,6240419236131⟩⟩, [
        ⟨⟨false,6215036786405⟩,⟨false,6216617190837⟩⟩,
        ⟨⟨true,504164294325⟩,⟨true,503685762426⟩⟩,
        ⟨⟨false,47466367887⟩,⟨false,47536073303⟩⟩, ⟨⟨true,4691120406⟩,⟨true,4681802155⟩⟩,
        ⟨⟨false,477421152⟩,⟨false,478620284⟩⟩, ⟨⟨true,49907750⟩,⟨true,49756281⟩⟩,
        ⟨⟨false,5270858⟩,⟨false,5290076⟩⟩, ⟨⟨true,567996⟩,⟨true,565241⟩⟩,
        ⟨⟨false,61082⟩,⟨false,61825⟩⟩, ⟨⟨true,6982⟩,⟨true,6470⟩⟩,
        ⟨⟨false,550⟩,⟨false,1034⟩⟩, ⟨⟨true,355⟩,⟨false,129⟩⟩], [
        ⟨⟨false,6238855680562⟩,⟨false,6240419236131⟩⟩,
        ⟨⟨true,506513677213⟩,⟨true,506035320522⟩⟩,
        ⟨⟨false,47705978411⟩,⟨false,47775805851⟩⟩, ⟨⟨true,4716120786⟩,⟨true,4706775687⟩⟩,
        ⟨⟨false,480066898⟩,⟨false,481270367⟩⟩, ⟨⟨true,50192203⟩,⟨true,50040117⟩⟩,
        ⟨⟨false,5301613⟩,⟨false,5320922⟩⟩, ⟨⟨true,571366⟩,⟨true,568600⟩⟩,
        ⟨⟨false,61450⟩,⟨false,62198⟩⟩, ⟨⟨true,7026⟩,⟨true,6507⟩⟩,
        ⟨⟨false,553⟩,⟨false,1039⟩⟩, ⟨⟨true,356⟩,⟨false,129⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6291519189392⟩,⟨false,6293090537736⟩⟩, [
        ⟨⟨false,6267665342589⟩,⟨false,6269253634039⟩⟩,
        ⟨⟨true,502263015275⟩,⟨true,501781524581⟩⟩,
        ⟨⟨false,47536053064⟩,⟨false,47605961299⟩⟩, ⟨⟨true,4688530226⟩,⟨true,4679200915⟩⟩,
        ⟨⟨false,477518706⟩,⟨false,478718439⟩⟩, ⟨⟨true,49904049⟩,⟨true,49752510⟩⟩,
        ⟨⟨false,5270978⟩,⟨false,5290245⟩⟩, ⟨⟨true,568012⟩,⟨true,565209⟩⟩,
        ⟨⟨false,61066⟩,⟨false,61857⟩⟩, ⟨⟨true,6998⟩,⟨true,6438⟩⟩,
        ⟨⟨false,534⟩,⟨false,1066⟩⟩, ⟨⟨true,371⟩,⟨false,161⟩⟩], [
        ⟨⟨false,6291519189392⟩,⟨false,6293090537736⟩⟩,
        ⟨⟨true,504611098981⟩,⟨true,504129785220⟩⟩,
        ⟨⟨false,47775712537⟩,⟨false,47845742787⟩⟩, ⟨⟨true,4713528737⟩,⟨true,4704172578⟩⟩,
        ⟨⟨false,480164526⟩,⟨false,481368595⟩⟩, ⟨⟨true,50188499⟩,⟨true,50036343⟩⟩,
        ⟨⟨false,5301734⟩,⟨false,5321091⟩⟩, ⟨⟨true,571382⟩,⟨true,568568⟩⟩,
        ⟨⟨false,61434⟩,⟨false,62230⟩⟩, ⟨⟨true,7042⟩,⟨true,6475⟩⟩,
        ⟨⟨false,537⟩,⟨false,1071⟩⟩, ⟨⟨true,372⟩,⟨false,161⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6326804341718⟩,⟨false,6328382418611⟩⟩, [
        ⟨⟨false,6302903616247⟩,⟨false,6304498723240⟩⟩,
        ⟨⟨true,500454337989⟩,⟨true,499970760189⟩⟩,
        ⟨⟨false,47629559027⟩,⟨false,47699668061⟩⟩, ⟨⟨true,4683661234⟩,⟨true,4674316907⟩⟩,
        ⟨⟨false,477774009⟩,⟨false,478974811⟩⟩, ⟨⟨true,49890592⟩,⟨true,49738938⟩⟩,
        ⟨⟨false,5271673⟩,⟨false,5290990⟩⟩, ⟨⟨true,567997⟩,⟨true,565146⟩⟩,
        ⟨⟨false,61050⟩,⟨false,61889⟩⟩, ⟨⟨true,7014⟩,⟨true,6406⟩⟩,
        ⟨⟨false,518⟩,⟨false,1098⟩⟩, ⟨⟨true,387⟩,⟨false,193⟩⟩], [
        ⟨⟨false,6326804341718⟩,⟨false,6328382418611⟩⟩,
        ⟨⟨true,502799980760⟩,⟨true,502316581891⟩⟩,
        ⟨⟨false,47869346507⟩,⟨false,47939577561⟩⟩, ⟨⟨true,4708652986⟩,⟨true,4699281807⟩⟩,
        ⟨⟨false,480420190⟩,⟨false,481625326⟩⟩, ⟨⟨true,50175023⟩,⟨true,50022753⟩⟩,
        ⟨⟨false,5302429⟩,⟨false,5321836⟩⟩, ⟨⟨true,571367⟩,⟨true,568505⟩⟩,
        ⟨⟨false,61418⟩,⟨false,62262⟩⟩, ⟨⟨true,7058⟩,⟨true,6443⟩⟩,
        ⟨⟨false,521⟩,⟨false,1103⟩⟩, ⟨⟨true,388⟩,⟨false,193⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6350249860415⟩,⟨false,6351833416975⟩⟩, [
        ⟨⟨false,6326296901685⟩,⟨false,6327897559536⟩⟩,
        ⟨⟨true,498896517645⟩,⟨true,498411455692⟩⟩,
        ⟨⟨false,47733745671⟩,⟨false,47804035490⟩⟩, ⟨⟨true,4676662963⟩,⟨true,4667301251⟩⟩,
        ⟨⟨false,478246093⟩,⟨false,479448444⟩⟩, ⟨⟨true,49858634⟩,⟨true,49706806⟩⟩,
        ⟨⟨false,5273823⟩,⟨false,5293201⟩⟩, ⟨⟨true,567874⟩,⟨true,564972⟩⟩,
        ⟨⟨false,61036⟩,⟨false,61923⟩⟩, ⟨⟨true,7030⟩,⟨true,6374⟩⟩,
        ⟨⟨false,502⟩,⟨false,1130⟩⟩, ⟨⟨true,403⟩,⟨false,225⟩⟩], [
        ⟨⟨false,6350249860415⟩,⟨false,6351833416975⟩⟩,
        ⟨⟨true,501238651977⟩,⟨true,500753770860⟩⟩,
        ⟨⟨false,47973769835⟩,⟨false,48044181709⟩⟩, ⟨⟨true,4701638682⟩,⟨true,4692250104⟩⟩,
        ⟨⟨false,480893366⟩,⟨false,482100051⟩⟩, ⟨⟨true,50142986⟩,⟨true,49990545⟩⟩,
        ⟨⟨false,5304586⟩,⟨false,5324051⟩⟩, ⟨⟨true,571243⟩,⟨true,568330⟩⟩,
        ⟨⟨false,61404⟩,⟨false,62296⟩⟩, ⟨⟨true,7074⟩,⟨true,6411⟩⟩,
        ⟨⟨false,505⟩,⟨false,1135⟩⟩, ⟨⟨true,404⟩,⟨false,225⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6365699321568⟩,⟨false,6367287158537⟩⟩, [
        ⟨⟨false,6341694393472⟩,⟨false,6343299385341⟩⟩,
        ⟨⟨true,497635124850⟩,⟨true,497148991867⟩⟩,
        ⟨⟨false,47837376980⟩,⟨false,47907820792⟩⟩, ⟨⟨true,4668124315⟩,⟨true,4658744599⟩⟩,
        ⟨⟨false,478951654⟩,⟨false,480155941⟩⟩, ⟨⟨true,49800187⟩,⟨true,49648120⟩⟩,
        ⟨⟨false,5278657⟩,⟨false,5298104⟩⟩, ⟨⟨true,567493⟩,⟨true,564542⟩⟩,
        ⟨⟨false,61046⟩,⟨false,61981⟩⟩, ⟨⟨true,7046⟩,⟨true,6342⟩⟩,
        ⟨⟨false,486⟩,⟨false,1162⟩⟩, ⟨⟨true,419⟩,⟨false,257⟩⟩], [
        ⟨⟨false,6365699321568⟩,⟨false,6367287158537⟩⟩,
        ⟨⟨true,499972977145⟩,⟨true,499487026772⟩⟩,
        ⟨⟨false,48077754977⟩,⟨false,48148320925⟩⟩, ⟨⟨true,4693070710⟩,⟨true,4683664105⟩⟩,
        ⟨⟨false,481601363⟩,⟨false,482809989⟩⟩, ⟨⟨true,50084336⟩,⟨true,49931654⟩⟩,
        ⟨⟨false,5309439⟩,⟨false,5328970⟩⟩, ⟨⟨true,570862⟩,⟨true,567896⟩⟩,
        ⟨⟨false,61414⟩,⟨false,62354⟩⟩, ⟨⟨true,7090⟩,⟨true,6379⟩⟩,
        ⟨⟨false,489⟩,⟨false,1167⟩⟩, ⟨⟨true,420⟩,⟨false,257⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6375795394287⟩,⟨false,6377386469168⟩⟩, [
        ⟨⟨false,6351742625617⟩,⟨false,6353350893131⟩⟩,
        ⟨⟨true,496657291495⟩,⟨true,496170372383⟩⟩,
        ⟨⟨false,47932728461⟩,⟨false,48003298727⟩⟩, ⟨⟨true,4658807122⟩,⟨true,4649410069⟩⟩,
        ⟨⟨false,479863956⟩,⟨false,481070428⟩⟩, ⟨⟨true,49710697⟩,⟨true,49558325⟩⟩,
        ⟨⟨false,5287434⟩,⟨false,5306960⟩⟩, ⟨⟨true,566647⟩,⟨true,563646⟩⟩,
        ⟨⟨false,61107⟩,⟨false,62090⟩⟩, ⟨⟨true,7062⟩,⟨true,6310⟩⟩,
        ⟨⟨false,470⟩,⟨false,1194⟩⟩, ⟨⟨true,435⟩,⟨false,289⟩⟩], [
        ⟨⟨false,6375795394287⟩,⟨false,6377386469168⟩⟩,
        ⟨⟨true,498990468986⟩,⟨true,498503733790⟩⟩,
        ⟨⟨false,48173564195⟩,⟨false,48244256726⟩⟩, ⟨⟨true,4683708604⟩,⟨true,4674284631⟩⟩,
        ⟨⟨false,482518080⟩,⟨false,483728896⟩⟩, ⟨⟨true,49994407⟩,⟨true,49841422⟩⟩,
        ⟨⟨false,5318260⟩,⟨false,5337867⟩⟩, ⟨⟨true,570014⟩,⟨true,566998⟩⟩,
        ⟨⟨false,61475⟩,⟨false,62464⟩⟩, ⟨⟨true,7106⟩,⟨true,6347⟩⟩,
        ⟨⟨false,473⟩,⟨false,1199⟩⟩, ⟨⟨true,436⟩,⟨false,289⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6382338399169⟩,⟨false,6383931860102⟩⟩, [
        ⟨⟨false,6358244057681⟩,⟨false,6359854736138⟩⟩,
        ⟨⟨true,495924135632⟩,⟨true,495436641954⟩⟩,
        ⟨⟨false,48015532563⟩,⟨false,48086203853⟩⟩, ⟨⟨true,4649440678⟩,⟨true,4640027810⟩⟩,
        ⟨⟨false,480925083⟩,⟨false,482133868⟩⟩, ⟨⟨true,49590310⟩,⟨true,49437585⟩⟩,
        ⟨⟨false,5301093⟩,⟨false,5320709⟩⟩, ⟨⟨true,565112⟩,⟨true,562059⟩⟩,
        ⟨⟨false,61261⟩,⟨false,62292⟩⟩, ⟨⟨true,7066⟩,⟨true,6266⟩⟩,
        ⟨⟨false,454⟩,⟨false,1226⟩⟩, ⟨⟨true,451⟩,⟨false,321⟩⟩], [
        ⟨⟨false,6382338399169⟩,⟨false,6383931860102⟩⟩,
        ⟨⟨true,498252610466⟩,⟨true,497765301467⟩⟩,
        ⟨⟨false,48256901065⟩,⟨false,48327694797⟩⟩, ⟨⟨true,4674281707⟩,⟨true,4664841872⟩⟩,
        ⟨⟨false,483586079⟩,⟨false,484799212⟩⟩, ⟨⟨true,49873242⟩,⟨true,49719899⟩⟩,
        ⟨⟨false,5332009⟩,⟨false,5351704⟩⟩, ⟨⟨true,568470⟩,⟨true,565400⟩⟩,
        ⟨⟨false,61629⟩,⟨false,62667⟩⟩, ⟨⟨true,7110⟩,⟨true,6303⟩⟩,
        ⟨⟨false,457⟩,⟨false,1231⟩⟩, ⟨⟨true,452⟩,⟨false,321⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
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
    ⟨true, ⟨⟨false,5219179082373⟩,⟨false,5225464849220⟩⟩, [
        ⟨⟨false,5187913201613⟩,⟨false,5194203720266⟩⟩,
        ⟨⟨true,569037843844⟩,⟨true,567915038826⟩⟩,
        ⟨⟨false,62252856198⟩,⟨false,62424188916⟩⟩, ⟨⟨true,6857226192⟩,⟨true,6833050272⟩⟩,
        ⟨⟨false,751004771⟩,⟨false,754260256⟩⟩, ⟨⟨true,83073747⟩,⟨true,82648690⟩⟩,
        ⟨⟨false,9107216⟩,⟨false,9161542⟩⟩, ⟨⟨true,1011655⟩,⟨true,1004791⟩⟩,
        ⟨⟨false,110982⟩,⟨false,111867⟩⟩, ⟨⟨true,12404⟩,⟨true,12256⟩⟩,
        ⟨⟨false,1334⟩,⟨false,1398⟩⟩, ⟨⟨true,179⟩,⟨true,124⟩⟩], [
        ⟨⟨false,5219179082373⟩,⟨false,5225464849220⟩⟩,
        ⟨⟨true,572471871797⟩,⟨true,571346897158⟩⟩,
        ⟨⟨false,62630046751⟩,⟨false,62801917700⟩⟩, ⟨⟨true,6898829317⟩,⟨true,6874560735⟩⟩,
        ⟨⟨false,755578929⟩,⟨false,758848362⟩⟩, ⟨⟨true,83580381⟩,⟨true,83153366⟩⟩,
        ⟨⟨false,9162966⟩,⟨false,9217556⟩⟩, ⟨⟨true,1017856⟩,⟨true,1010960⟩⟩,
        ⟨⟨false,111664⟩,⟨false,112555⟩⟩, ⟨⟨true,12480⟩,⟨true,12329⟩⟩,
        ⟨⟨false,1341⟩,⟨false,1404⟩⟩, ⟨⟨true,180⟩,⟨true,126⟩⟩, ⟨⟨true,10⟩,⟨false,44⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,8527811428722⟩,⟨false,8537590363992⟩⟩, [
        ⟨⟨false,8481477572954⟩,⟨false,8491267377938⟩⟩,
        ⟨⟨true,883789309194⟩,⟨true,882071141104⟩⟩,
        ⟨⟨false,92272410290⟩,⟨false,92526043371⟩⟩, ⟨⟨true,9741219624⟩,⟨true,9706692982⟩⟩,
        ⟨⟨false,1026567202⟩,⟨false,1031056261⟩⟩, ⟨⟨true,109685757⟩,⟨true,109118654⟩⟩,
        ⟨⟨false,11654145⟩,⟨false,11724470⟩⟩, ⟨⟨true,1258911⟩,⟨true,1250245⟩⟩,
        ⟨⟨false,134661⟩,⟨false,135774⟩⟩, ⟨⟨true,14740⟩,⟨true,14523⟩⟩,
        ⟨⟨false,1531⟩,⟨false,1647⟩⟩, ⟨⟨true,226⟩,⟨true,119⟩⟩], [
        ⟨⟨false,8527811428722⟩,⟨false,8537590363992⟩⟩,
        ⟨⟨true,888666393531⟩,⟨true,886945402616⟩⟩,
        ⟨⟨false,92787918373⟩,⟨false,93042273012⟩⟩, ⟨⟨true,9796138748⟩,⟨true,9761490051⟩⟩,
        ⟨⟨false,1032419812⟩,⟨false,1036926790⟩⟩, ⟨⟨true,110316107⟩,⟨true,109746546⟩⟩,
        ⟨⟨false,11721791⟩,⟨false,11792436⟩⟩, ⟨⟨true,1266267⟩,⟨true,1257564⟩⟩,
        ⟨⟨false,135454⟩,⟨false,136575⟩⟩, ⟨⟨true,14825⟩,⟨true,14606⟩⟩,
        ⟨⟨false,1540⟩,⟨false,1655⟩⟩, ⟨⟨true,227⟩,⟨true,121⟩⟩, ⟨⟨true,26⟩,⟨false,76⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,10607475420959⟩,⟨false,10619141149335⟩⟩, [
        ⟨⟨false,10554264462355⟩,⟨false,10565945872594⟩⟩,
        ⟨⟨true,1052448061217⟩,⟨true,1050420220962⟩⟩,
        ⟨⟨false,105979761455⟩,⟨false,106271567557⟩⟩,
        ⟨⟨true,10864248635⟩,⟨true,10825527468⟩⟩, ⟨⟨false,1118110733⟩,⟨false,1123033015⟩⟩,
        ⟨⟨true,117236699⟩,⟨true,116626506⟩⟩, ⟨⟨false,12271306⟩,⟨false,12345830⟩⟩,
        ⟨⟨true,1310173⟩,⟨true,1301077⟩⟩, ⟨⟨false,138835⟩,⟨false,140032⟩⟩,
        ⟨⟨true,15116⟩,⟨true,14845⟩⟩, ⟨⟨false,1535⟩,⟨false,1700⟩⟩, ⟨⟨true,258⟩,⟨true,103⟩⟩], [
        ⟨⟨false,10607475420959⟩,⟨false,10619141149335⟩⟩,
        ⟨⟨true,1057886626840⟩,⟨true,1055855815752⟩⟩,
        ⟨⟨false,106541198405⟩,⟨false,106833783259⟩⟩,
        ⟨⟨true,10922943068⟩,⟨true,10884091382⟩⟩, ⟨⟨false,1124272989⟩,⟨false,1129214207⟩⟩,
        ⟨⟨true,117892667⟩,⟨true,117279910⟩⟩, ⟨⟨false,12341055⟩,⟨false,12415916⟩⟩,
        ⟨⟨true,1317704⟩,⟨true,1308570⟩⟩, ⟨⟨false,139645⟩,⟨false,140848⟩⟩,
        ⟨⟨true,15201⟩,⟨true,14928⟩⟩, ⟨⟨false,1544⟩,⟨false,1708⟩⟩, ⟨⟨true,259⟩,⟨true,105⟩⟩,
        ⟨⟨true,42⟩,⟨false,108⟩⟩, ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,11903568469494⟩,⟨false,11916217689926⟩⟩, [
        ⟨⟨false,11847437587336⟩,⟨false,11860105595389⟩⟩,
        ⟨⟨true,1139211086547⟩,⟨true,1137024778623⟩⟩,
        ⟨⟨false,111801328635⟩,⟨false,112110150755⟩⟩,
        ⟨⟨true,11258589499⟩,⟨true,11218280543⟩⟩, ⟨⟨false,1144702011⟩,⟨false,1149762320⟩⟩,
        ⟨⟨true,119054778⟩,⟨true,118433059⟩⟩, ⟨⟨false,12394436⟩,⟨false,12469923⟩⟩,
        ⟨⟨true,1318688⟩,⟨true,1309476⟩⟩, ⟨⟨false,139389⟩,⟨false,140639⟩⟩,
        ⟨⟨true,15180⟩,⟨true,14859⟩⟩, ⟨⟨false,1519⟩,⟨false,1732⟩⟩, ⟨⟨true,290⟩,⟨true,87⟩⟩], [
        ⟨⟨false,11903568469494⟩,⟨false,11916217689926⟩⟩,
        ⟨⟨true,1144846657678⟩,⟨true,1142657367642⟩⟩,
        ⟨⟨false,112376103131⟩,⟨false,112685720057⟩⟩,
        ⟨⟨true,11318192222⟩,⟨true,11277750592⟩⟩, ⟨⟨false,1150926034⟩,⟨false,1156005495⟩⟩,
        ⟨⟨true,119714991⟩,⟨true,119090683⟩⟩, ⟨⟨false,12464475⟩,⟨false,12540300⟩⟩,
        ⟨⟨true,1326241⟩,⟨true,1316993⟩⟩, ⟨⟨false,140200⟩,⟨false,141457⟩⟩,
        ⟨⟨true,15266⟩,⟨true,14942⟩⟩, ⟨⟨false,1528⟩,⟨false,1740⟩⟩, ⟨⟨true,291⟩,⟨true,89⟩⟩,
        ⟨⟨true,58⟩,⟨false,140⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,12704467073957⟩,⟨false,12717605192336⟩⟩, [
        ⟨⟨false,12647217861679⟩,⟨false,12660376491096⟩⟩,
        ⟨⟨true,1181392089146⟩,⟨true,1179125882693⟩⟩,
        ⟨⟨false,114031077906⟩,⟨false,114347084768⟩⟩,
        ⟨⟨true,11377923204⟩,⟨true,11337069316⟩⟩, ⟨⟨false,1151066359⟩,⟨false,1156164840⟩⟩,
        ⟨⟨true,119400179⟩,⟨true,118775883⟩⟩, ⟨⟨false,12412983⟩,⟨false,12488671⟩⟩,
        ⟨⟨true,1319732⟩,⟨true,1310462⟩⟩, ⟨⟨false,139419⟩,⟨false,140718⟩⟩,
        ⟨⟨true,15212⟩,⟨true,14843⟩⟩, ⟨⟨false,1503⟩,⟨false,1764⟩⟩, ⟨⟨true,322⟩,⟨true,71⟩⟩], [
        ⟨⟨false,12704467073957⟩,⟨false,12717605192336⟩⟩,
        ⟨⟨true,1187087228765⟩,⟨true,1184818050289⟩⟩,
        ⟨⟨false,114609044460⟩,⟨false,114925850089⟩⟩,
        ⟨⟨true,11437698342⟩,⟨true,11396711315⟩⟩, ⟨⟨false,1157299691⟩,⟨false,1162417365⟩⟩,
        ⟨⟨true,120060904⟩,⟨true,119434010⟩⟩, ⟨⟨false,12483050⟩,⟨false,12559074⟩⟩,
        ⟨⟨true,1327286⟩,⟨true,1317980⟩⟩, ⟨⟨false,140230⟩,⟨false,141537⟩⟩,
        ⟨⟨true,15298⟩,⟨true,14926⟩⟩, ⟨⟨false,1512⟩,⟨false,1772⟩⟩, ⟨⟨true,323⟩,⟨true,73⟩⟩,
        ⟨⟨true,74⟩,⟨false,172⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,13195168407369⟩,⟨false,13208533293685⟩⟩, [
        ⟨⟨false,13137555439723⟩,⟨false,13150941655625⟩⟩,
        ⟨⟨true,1200177532870⟩,⟨true,1197871375945⟩⟩,
        ⟨⟨false,114756088082⟩,⟨false,115074897528⟩⟩,
        ⟨⟨true,11406435064⟩,⟨true,11365420461⟩⟩, ⟨⟨false,1152186479⟩,⟨false,1157293436⟩⟩,
        ⟨⟨true,119445299⟩,⟨true,118820548⟩⟩, ⟨⟨false,12414760⟩,⟨false,12490512⟩⟩,
        ⟨⟨true,1319830⟩,⟨true,1310511⟩⟩, ⟨⟨false,139403⟩,⟨false,140750⟩⟩,
        ⟨⟨true,15244⟩,⟨true,14827⟩⟩, ⟨⟨false,1487⟩,⟨false,1796⟩⟩, ⟨⟨true,354⟩,⟨true,55⟩⟩], [
        ⟨⟨false,13195168407369⟩,⟨false,13208533293685⟩⟩,
        ⟨⟨true,1205886890816⟩,⟨true,1203577767860⟩⟩,
        ⟨⟨false,115334616624⟩,⟨false,115654225668⟩⟩,
        ⟨⟨true,11466232690⟩,⟨true,11425084877⟩⟩, ⟨⟨false,1158420713⟩,⟨false,1163546870⟩⟩,
        ⟨⟨true,120106061⟩,⟨true,119478709⟩⟩, ⟨⟨false,12484827⟩,⟨false,12560917⟩⟩,
        ⟨⟨true,1327384⟩,⟨true,1318029⟩⟩, ⟨⟨false,140214⟩,⟨false,141569⟩⟩,
        ⟨⟨true,15330⟩,⟨true,14910⟩⟩, ⟨⟨false,1496⟩,⟨false,1804⟩⟩, ⟨⟨true,355⟩,⟨true,57⟩⟩,
        ⟨⟨true,90⟩,⟨false,204⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,13493263813904⟩,⟨false,13506722270415⟩⟩, [
        ⟨⟨false,13435563907792⟩,⟨false,13449044003003⟩⟩,
        ⟨⟨true,1207271626164⟩,⟨true,1204945414613⟩⟩,
        ⟨⟨false,114929153962⟩,⟨false,115248911249⟩⟩,
        ⟨⟨true,11410819506⟩,⟨true,11369769027⟩⟩, ⟨⟨false,1152298271⟩,⟨false,1157406510⟩⟩,
        ⟨⟨true,119448292⟩,⟨true,118823460⟩⟩, ⟨⟨false,12414814⟩,⟨false,12490616⟩⟩,
        ⟨⟨true,1319862⟩,⟨true,1310495⟩⟩, ⟨⟨false,139387⟩,⟨false,140782⟩⟩,
        ⟨⟨true,15276⟩,⟨true,14811⟩⟩, ⟨⟨false,1471⟩,⟨false,1828⟩⟩, ⟨⟨true,386⟩,⟨true,39⟩⟩], [
        ⟨⟨false,13493263813904⟩,⟨false,13506722270415⟩⟩,
        ⟨⟨true,1212983167008⟩,⟨true,1210653990847⟩⟩,
        ⟨⟨false,115507738663⟩,⟨false,115828295684⟩⟩,
        ⟨⟨true,11470618611⟩,⟨true,11429434919⟩⟩, ⟨⟨false,1158532546⟩,⟨false,1163659983⟩⟩,
        ⟨⟨true,120109054⟩,⟨true,119481623⟩⟩, ⟨⟨false,12484881⟩,⟨false,12561021⟩⟩,
        ⟨⟨true,1327416⟩,⟨true,1318013⟩⟩, ⟨⟨false,140198⟩,⟨false,141601⟩⟩,
        ⟨⟨true,15362⟩,⟨true,14894⟩⟩, ⟨⟨false,1480⟩,⟨false,1836⟩⟩, ⟨⟨true,387⟩,⟨true,41⟩⟩,
        ⟨⟨true,106⟩,⟨false,236⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,13672816403470⟩,⟨false,13686304616557⟩⟩, [
        ⟨⟨false,13615107304651⟩,⟨false,13628617219775⟩⟩,
        ⟨⟨true,1208927452128⟩,⟨true,1206590936753⟩⟩,
        ⟨⟨false,114947367623⟩,⟨false,115267340365⟩⟩,
        ⟨⟨true,11411045395⟩,⟨true,11369990970⟩⟩, ⟨⟨false,1152301109⟩,⟨false,1157409457⟩⟩,
        ⟨⟨true,119448358⟩,⟨true,118823478⟩⟩, ⟨⟨false,12414798⟩,⟨false,12490648⟩⟩,
        ⟨⟨true,1319894⟩,⟨true,1310479⟩⟩, ⟨⟨false,139371⟩,⟨false,140814⟩⟩,
        ⟨⟨true,15308⟩,⟨true,14795⟩⟩, ⟨⟨false,1455⟩,⟨false,1860⟩⟩, ⟨⟨true,418⟩,⟨true,23⟩⟩], [
        ⟨⟨false,13672816403470⟩,⟨false,13686304616557⟩⟩,
        ⟨⟨true,1214639104936⟩,⟨true,1212299624946⟩⟩,
        ⟨⟨false,115525953764⟩,⟨false,115846726251⟩⟩,
        ⟨⟨true,11470844521⟩,⟨true,11429656882⟩⟩, ⟨⟨false,1158535384⟩,⟨false,1163662930⟩⟩,
        ⟨⟨true,120109120⟩,⟨true,119481641⟩⟩, ⟨⟨false,12484865⟩,⟨false,12561053⟩⟩,
        ⟨⟨true,1327448⟩,⟨true,1317997⟩⟩, ⟨⟨false,140182⟩,⟨false,141633⟩⟩,
        ⟨⟨true,15394⟩,⟨true,14878⟩⟩, ⟨⟨false,1464⟩,⟨false,1868⟩⟩, ⟨⟨true,419⟩,⟨true,25⟩⟩,
        ⟨⟨true,122⟩,⟨false,268⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,13780041456828⟩,⟨false,13793546440421⟩⟩, [
        ⟨⟨false,13722329795936⟩,⟨false,13735856507681⟩⟩,
        ⟨⟨true,1208344749303⟩,⟨true,1206002276970⟩⟩,
        ⟨⟨false,114952429237⟩,⟨false,115272474600⟩⟩,
        ⟨⟨true,11410995868⟩,⟨true,11369940396⟩⟩, ⟨⟨false,1152301609⟩,⟨false,1157410016⟩⟩,
        ⟨⟨true,119448373⟩,⟨true,118823445⟩⟩, ⟨⟨false,12414782⟩,⟨false,12490680⟩⟩,
        ⟨⟨true,1319911⟩,⟨true,1310448⟩⟩, ⟨⟨false,139355⟩,⟨false,140846⟩⟩,
        ⟨⟨true,15325⟩,⟨true,14764⟩⟩, ⟨⟨false,1439⟩,⟨false,1892⟩⟩, ⟨⟨true,435⟩,⟨false,8⟩⟩], [
        ⟨⟨false,13780041456828⟩,⟨false,13793546440421⟩⟩,
        ⟨⟨true,1214056376975⟩,⟨true,1211710940248⟩⟩,
        ⟨⟨false,115531015639⟩,⟨false,115851860752⟩⟩,
        ⟨⟨true,11470794990⟩,⟨true,11429606305⟩⟩, ⟨⟨false,1158535884⟩,⟨false,1163663489⟩⟩,
        ⟨⟨true,120109135⟩,⟨true,119481608⟩⟩, ⟨⟨false,12484849⟩,⟨false,12561085⟩⟩,
        ⟨⟨true,1327465⟩,⟨true,1317966⟩⟩, ⟨⟨false,140166⟩,⟨false,141665⟩⟩,
        ⟨⟨true,15411⟩,⟨true,14847⟩⟩, ⟨⟨false,1448⟩,⟨false,1900⟩⟩, ⟨⟨true,436⟩,⟨false,6⟩⟩,
        ⟨⟨true,138⟩,⟨false,300⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,13843525246391⟩,⟨false,13857050204302⟩⟩, [
        ⟨⟨false,13785800035212⟩,⟨false,13799346789304⟩⟩,
        ⟨⟨true,1207064662824⟩,⟨true,1204718215135⟩⟩,
        ⟨⟨false,114979383634⟩,⟨false,115299578590⟩⟩,
        ⟨⟨true,11410405638⟩,⟨true,11369345289⟩⟩, ⟨⟨false,1152314969⟩,⟨false,1157423557⟩⟩,
        ⟨⟨true,119448085⟩,⟨true,118823104⟩⟩, ⟨⟨false,12414768⟩,⟨false,12490715⟩⟩,
        ⟨⟨true,1319927⟩,⟨true,1310416⟩⟩, ⟨⟨false,139339⟩,⟨false,140878⟩⟩,
        ⟨⟨true,15341⟩,⟨true,14732⟩⟩, ⟨⟨false,1423⟩,⟨false,1924⟩⟩, ⟨⟨true,451⟩,⟨false,40⟩⟩], [
        ⟨⟨false,13843525246391⟩,⟨false,13857050204302⟩⟩,
        ⟨⟨true,1212775993737⟩,⟨true,1210426582431⟩⟩,
        ⟨⟨false,115557976763⟩,⟨false,115878971470⟩⟩,
        ⟨⟨true,11470204605⟩,⟨true,11429011043⟩⟩, ⟨⟨false,1158549247⟩,⟨false,1163677034⟩⟩,
        ⟨⟨true,120108847⟩,⟨true,119481267⟩⟩, ⟨⟨false,12484835⟩,⟨false,12561120⟩⟩,
        ⟨⟨true,1327481⟩,⟨true,1317934⟩⟩, ⟨⟨false,140150⟩,⟨false,141697⟩⟩,
        ⟨⟨true,15427⟩,⟨true,14815⟩⟩, ⟨⟨false,1432⟩,⟨false,1932⟩⟩, ⟨⟨true,452⟩,⟨false,38⟩⟩,
        ⟨⟨true,154⟩,⟨false,332⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,13880792449304⟩,⟨false,13894335196787⟩⟩, [
        ⟨⟨false,13823044028399⟩,⟨false,13836608641581⟩⟩,
        ⟨⟨true,1205761817414⟩,⟨true,1203412599972⟩⟩,
        ⟨⟨false,115025630383⟩,⟨false,115346001253⟩⟩,
        ⟨⟨true,11408740245⟩,⟨true,11367670923⟩⟩, ⟨⟨false,1152375754⟩,⟨false,1157484807⟩⟩,
        ⟨⟨true,119445860⟩,⟨true,118820812⟩⟩, ⟨⟨false,12414827⟩,⟨false,12490823⟩⟩,
        ⟨⟨true,1319943⟩,⟨true,1310384⟩⟩, ⟨⟨false,139323⟩,⟨false,140910⟩⟩,
        ⟨⟨true,15357⟩,⟨true,14700⟩⟩, ⟨⟨false,1407⟩,⟨false,1956⟩⟩, ⟨⟨true,467⟩,⟨false,72⟩⟩], [
        ⟨⟨false,13880792449304⟩,⟨false,13894335196787⟩⟩,
        ⟨⟨true,1211472312585⟩,⟨true,1209120132570⟩⟩,
        ⟨⟨false,115604254032⟩,⟨false,115925424657⟩⟩,
        ⟨⟨true,11468538083⟩,⟨true,11427335546⟩⟩, ⟨⟨false,1158610073⟩,⟨false,1163738329⟩⟩,
        ⟨⟨true,120106618⟩,⟨true,119478972⟩⟩, ⟨⟨false,12484894⟩,⟨false,12561228⟩⟩,
        ⟨⟨true,1327497⟩,⟨true,1317902⟩⟩, ⟨⟨false,140134⟩,⟨false,141729⟩⟩,
        ⟨⟨true,15443⟩,⟨true,14783⟩⟩, ⟨⟨false,1416⟩,⟨false,1964⟩⟩, ⟨⟨true,468⟩,⟨false,70⟩⟩,
        ⟨⟨true,170⟩,⟨false,364⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,13902483876807⟩,⟨false,13916040605584⟩⟩, [
        ⟨⟨false,13844708229951⟩,⟨false,13858286878692⟩⟩,
        ⟨⟨true,1204681356329⟩,⟨true,1202330166978⟩⟩,
        ⟨⟨false,115079908233⟩,⟨false,115400448528⟩⟩,
        ⟨⟨true,11405993595⟩,⟨true,11364912287⟩⟩, ⟨⟨false,1152515726⟩,⟨false,1157625597⟩⟩,
        ⟨⟨true,119438698⟩,⟨true,118813554⟩⟩, ⟨⟨false,12415173⟩,⟨false,12491222⟩⟩,
        ⟨⟨true,1319949⟩,⟨true,1310341⟩⟩, ⟨⟨false,139307⟩,⟨false,140942⟩⟩,
        ⟨⟨true,15373⟩,⟨true,14668⟩⟩, ⟨⟨false,1391⟩,⟨false,1988⟩⟩, ⟨⟨true,483⟩,⟨false,104⟩⟩], [
        ⟨⟨false,13902483876807⟩,⟨false,13916040605584⟩⟩,
        ⟨⟨true,1210390473828⟩,⟨true,1208036322806⟩⟩,
        ⟨⟨false,115658602103⟩,⟨false,115979942188⟩⟩,
        ⟨⟨true,11465787826⟩,⟨true,11424573299⟩⟩, ⟨⟨false,1158750231⟩,⟨false,1163879305⟩⟩,
        ⟨⟨true,120099447⟩,⟨true,119471707⟩⟩, ⟨⟨false,12485241⟩,⟨false,12561628⟩⟩,
        ⟨⟨true,1327503⟩,⟨true,1317859⟩⟩, ⟨⟨false,140118⟩,⟨false,141761⟩⟩,
        ⟨⟨true,15459⟩,⟨true,14751⟩⟩, ⟨⟨false,1400⟩,⟨false,1996⟩⟩, ⟨⟨true,484⟩,⟨false,102⟩⟩,
        ⟨⟨true,186⟩,⟨false,396⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,13915002219870⟩,⟨false,13928569166675⟩⟩, [
        ⟨⟨false,13857200114864⟩,⟨false,13870789017394⟩⟩,
        ⟨⟨true,1203871357150⟩,⟨true,1201518736193⟩⟩,
        ⟨⟨false,115132657757⟩,⟨false,115453346469⟩⟩,
        ⟨⟨true,11402543338⟩,⟨true,11361448721⟩⟩, ⟨⟨false,1152742372⟩,⟨false,1157853380⟩⟩,
        ⟨⟨true,119423767⟩,⟨true,118798487⟩⟩, ⟨⟨false,12416140⟩,⟨false,12492243⟩⟩,
        ⟨⟨true,1319908⟩,⟨true,1310251⟩⟩, ⟨⟨false,139291⟩,⟨false,140974⟩⟩,
        ⟨⟨true,15389⟩,⟨true,14636⟩⟩, ⟨⟨false,1375⟩,⟨false,2020⟩⟩, ⟨⟨true,499⟩,⟨false,136⟩⟩], [
        ⟨⟨false,13915002219870⟩,⟨false,13928569166675⟩⟩,
        ⟨⟨true,1209578744026⟩,⟨true,1207223161986⟩⟩,
        ⟨⟨false,115711465315⟩,⟨false,116032953901⟩⟩,
        ⟨⟨true,11462330067⟩,⟨true,11421102219⟩⟩, ⟨⟨false,1158977377⟩,⟨false,1164107589⟩⟩,
        ⟨⟨true,120084482⟩,⟨true,119456608⟩⟩, ⟨⟨false,12486210⟩,⟨false,12562652⟩⟩,
        ⟨⟨true,1327462⟩,⟨true,1317768⟩⟩, ⟨⟨false,140102⟩,⟨false,141793⟩⟩,
        ⟨⟨true,15475⟩,⟨true,14719⟩⟩, ⟨⟨false,1384⟩,⟨false,2028⟩⟩, ⟨⟨true,500⟩,⟨false,134⟩⟩,
        ⟨⟨true,202⟩,⟨false,428⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,13922165351685⟩,⟨false,13935739407371⟩⟩, [
        ⟨⟨false,13864340318565⟩,⟨false,13877936350023⟩⟩,
        ⟨⟨true,1203300943256⟩,⟨true,1200947287144⟩⟩,
        ⟨⟨false,115178358480⟩,⟨false,115499169731⟩⟩,
        ⟨⟨true,11398871253⟩,⟨true,11357763436⟩⟩, ⟨⟨false,1153038277⟩,⟨false,1158150636⟩⟩,
        ⟨⟨true,119399874⟩,⟨true,118774419⟩⟩, ⟨⟨false,12418056⟩,⟨false,12494216⟩⟩,
        ⟨⟨true,1319775⟩,⟨true,1310068⟩⟩, ⟨⟨false,139279⟩,⟨false,141010⟩⟩,
        ⟨⟨true,15405⟩,⟨true,14604⟩⟩, ⟨⟨false,1359⟩,⟨false,2052⟩⟩, ⟨⟨true,515⟩,⟨false,168⟩⟩], [
        ⟨⟨false,13922165351685⟩,⟨false,13935739407371⟩⟩,
        ⟨⟨true,1209006487776⟩,⟨true,1206649870613⟩⟩,
        ⟨⟨false,115757314504⟩,⟨false,116078925766⟩⟩,
        ⟨⟨true,11458645980⟩,⟨true,11417404914⟩⟩, ⟨⟨false,1159274256⟩,⟨false,1164405825⟩⟩,
        ⟨⟨true,120060510⟩,⟨true,119432463⟩⟩, ⟨⟨false,12488131⟩,⟨false,12564634⟩⟩,
        ⟨⟨true,1327329⟩,⟨true,1317583⟩⟩, ⟨⟨false,140090⟩,⟨false,141829⟩⟩,
        ⟨⟨true,15491⟩,⟨true,14687⟩⟩, ⟨⟨false,1368⟩,⟨false,2060⟩⟩, ⟨⟨true,516⟩,⟨false,166⟩⟩,
        ⟨⟨true,218⟩,⟨false,460⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,13926229377088⟩,⟨false,13939808200299⟩⟩, [
        ⟨⟨false,13868385975732⟩,⟨false,13881986783723⟩⟩,
        ⟨⟨true,1202916567055⟩,⟨true,1200562176598⟩⟩,
        ⟨⟨false,115214953571⟩,⟨false,115535862128⟩⟩,
        ⟨⟨true,11395380011⟩,⟨true,11354260058⟩⟩, ⟨⟨false,1153372033⟩,⟨false,1158485848⟩⟩,
        ⟨⟨true,119367920⟩,⟨true,118742257⟩⟩, ⟨⟨false,12421102⟩,⟨false,12497326⟩⟩,
        ⟨⟨true,1319504⟩,⟨true,1309746⟩⟩, ⟨⟨false,139284⟩,⟨false,141063⟩⟩,
        ⟨⟨true,15421⟩,⟨true,14572⟩⟩, ⟨⟨false,1343⟩,⟨false,2084⟩⟩, ⟨⟨true,531⟩,⟨false,200⟩⟩], [
        ⟨⟨false,13926229377088⟩,⟨false,13939808200299⟩⟩,
        ⟨⟨true,1208620359144⟩,⟨true,1206263007166⟩⟩,
        ⟨⟨false,115794077134⟩,⟨false,116115785882⟩⟩,
        ⟨⟨true,11455138688⟩,⟨true,11413885457⟩⟩, ⟨⟨false,1159609552⟩,⟨false,1164742581⟩⟩,
        ⟨⟨true,120028406⟩,⟨true,119400154⟩⟩, ⟨⟨false,12491191⟩,⟨false,12567760⟩⟩,
        ⟨⟨true,1327056⟩,⟨true,1317260⟩⟩, ⟨⟨false,140095⟩,⟨false,141882⟩⟩,
        ⟨⟨true,15507⟩,⟨true,14655⟩⟩, ⟨⟨false,1352⟩,⟨false,2092⟩⟩, ⟨⟨true,532⟩,⟨false,198⟩⟩,
        ⟨⟨true,234⟩,⟨false,492⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,13928515540452⟩,⟨false,13942097468907⟩⟩, [
        ⟨⟨false,13870658256175⟩,⟨false,13884262171611⟩⟩,
        ⟨⟨true,1202666145400⟩,⟨true,1200311245196⟩⟩,
        ⟨⟨false,115242594755⟩,⟨false,115563578409⟩⟩,
        ⟨⟨true,11392324303⟩,⟨true,11351193834⟩⟩, ⟨⟨false,1153710351⟩,⟨false,1158825611⟩⟩,
        ⟨⟨true,119330422⟩,⟨true,118704531⟩⟩, ⟨⟨false,12425245⟩,⟨false,12501542⟩⟩,
        ⟨⟨true,1319065⟩,⟨true,1309255⟩⟩, ⟨⟨false,139311⟩,⟨false,141138⟩⟩,
        ⟨⟨true,15437⟩,⟨true,14540⟩⟩, ⟨⟨false,1327⟩,⟨false,2116⟩⟩, ⟨⟨true,547⟩,⟨false,232⟩⟩], [
        ⟨⟨false,13928515540452⟩,⟨false,13942097468907⟩⟩,
        ⟨⟨true,1208368402701⟩,⟨true,1206010540167⟩⟩,
        ⟨⟨false,115821888257⟩,⟨false,116143672311⟩⟩,
        ⟨⟨true,11452064135⟩,⟨true,11410800347⟩⟩, ⟨⟨false,1159949964⟩,⟨false,1165084443⟩⟩,
        ⟨⟨true,119990676⟩,⟨true,119362195⟩⟩, ⟨⟨false,12495361⟩,⟨false,12572002⟩⟩,
        ⟨⟨true,1326614⟩,⟨true,1316767⟩⟩, ⟨⟨false,140122⟩,⟨false,141957⟩⟩,
        ⟨⟨true,15523⟩,⟨true,14623⟩⟩, ⟨⟨false,1336⟩,⟨false,2124⟩⟩, ⟨⟨true,548⟩,⟨false,230⟩⟩,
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
        (hz : (⟨⟨false,343597383680⟩,⟨false,353414451785⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,343597383680⟩,⟨false,353414451785⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z73B1
