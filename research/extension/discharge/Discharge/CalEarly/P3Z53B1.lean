import Discharge.CalEarly.P3Z53D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z53B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z53D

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

private def midA : Iv := ⟨⟨false,22552427441065⟩,⟨false,22554464473022⟩⟩
private def halfA : Iv := ⟨⟨false,4010987526865⟩,⟨false,4011050599896⟩⟩
private def midB : Iv := ⟨⟨false,30667735098173⟩,⟨false,30668785150667⟩⟩
private def halfB : Iv := ⟨⟨false,4103270077749⟩,⟨false,4104320130243⟩⟩
private def midDiff : Iv := ⟨⟨true,8115307657110⟩,⟨true,8114320677643⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4137282810164⟩,⟨true,4137230327637⟩⟩,
    ⟨⟨false,131988032135⟩,⟨false,131988951182⟩⟩, ⟨⟨false,1173844570⟩,⟨false,1173935337⟩⟩,
    ⟨⟨true,13620441⟩,⟨true,13620322⟩⟩, ⟨⟨true,1042183⟩,⟨true,1042091⟩⟩,
    ⟨⟨false,10941⟩,⟨false,10945⟩⟩, ⟨⟨false,1349⟩,⟨false,1353⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4137230152436⟩,⟨false,4137283021262⟩⟩,
    ⟨⟨false,130414456921⟩,⟨false,130450438586⟩⟩, ⟨⟨false,1429778246⟩,⟨false,1430443878⟩⟩,
    ⟨⟨true,11944391⟩,⟨true,11932165⟩⟩, ⟨⟨true,1258734⟩,⟨true,1257503⟩⟩,
    ⟨⟨false,4977⟩,⟨false,4998⟩⟩, ⟨⟨false,1892⟩,⟨false,1900⟩⟩, ⟨⟨false,21⟩,⟨false,25⟩⟩,
    ⟨⟨true,5⟩,⟨true,2⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1805959172317⟩,⟨false,1806551422891⟩⟩, [
        ⟨⟨false,1794623485582⟩,⟨false,1795221097004⟩⟩,
        ⟨⟨true,201324031201⟩,⟨true,201164438295⟩⟩,
        ⟨⟨false,22580100337⟩,⟨false,22608638967⟩⟩, ⟨⟨true,2542432670⟩,⟨true,2538004551⟩⟩,
        ⟨⟨false,285657047⟩,⟨false,286295785⟩⟩, ⟨⟨true,32282294⟩,⟨true,32194124⟩⟩,
        ⟨⟨false,3633108⟩,⟨false,3644951⟩⟩, ⟨⟨true,412098⟩,⟨true,410517⟩⟩,
        ⟨⟨false,46432⟩,⟨false,46663⟩⟩, ⟨⟨true,5309⟩,⟨true,5239⟩⟩,
        ⟨⟨false,574⟩,⟨false,624⟩⟩, ⟨⟨true,93⟩,⟨true,43⟩⟩], [
        ⟨⟨false,1805959172317⟩,⟨false,1806551422891⟩⟩,
        ⟨⟨true,202598183706⟩,⟨true,202438580300⟩⟩,
        ⟨⟨false,22723508505⟩,⟨false,22752118771⟩⟩, ⟨⟨true,2558611378⟩,⟨true,2554167079⟩⟩,
        ⟨⟨false,287481013⟩,⟨false,288122507⟩⟩, ⟨⟨true,32488816⟩,⟨true,32400230⟩⟩,
        ⟨⟨false,3656429⟩,⟨false,3668331⟩⟩, ⟨⟨true,414746⟩,⟨true,413161⟩⟩,
        ⟨⟨false,46732⟩,⟨false,46965⟩⟩, ⟨⟨true,5344⟩,⟨true,5272⟩⟩,
        ⟨⟨false,576⟩,⟨false,627⟩⟩, ⟨⟨true,93⟩,⟨true,43⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3123026165118⟩,⟨false,3124000380110⟩⟩, [
        ⟨⟨false,3105417765960⟩,⟨false,3106401253043⟩⟩,
        ⟨⟨true,329330484607⟩,⟨true,329065660953⟩⟩,
        ⟨⟨false,35082968920⟩,⟨false,35128567067⟩⟩, ⟨⟨true,3769205326⟩,⟨true,3762426775⟩⟩,
        ⟨⟨false,405780947⟩,⟨false,406718629⟩⟩, ⟨⟨true,44124304⟩,⟨true,43999846⟩⟩,
        ⟨⟨false,4795365⟩,⟨false,4811510⟩⟩, ⟨⟨true,527228⟩,⟨true,525119⟩⟩,
        ⟨⟨false,57734⟩,⟨false,58061⟩⟩, ⟨⟨true,6459⟩,⟨true,6335⟩⟩,
        ⟨⟨false,662⟩,⟨false,761⟩⟩, ⟨⟨true,129⟩,⟨true,30⟩⟩], [
        ⟨⟨false,3123026165118⟩,⟨false,3124000380110⟩⟩,
        ⟨⟨true,331218895239⟩,⟨true,330954102569⟩⟩,
        ⟨⟨false,35286644410⟩,⟨false,35332344423⟩⟩, ⟨⟨true,3791313552⟩,⟨true,3784512402⟩⟩,
        ⟨⟨false,408188050⟩,⟨false,409129466⟩⟩, ⟨⟨true,44388463⟩,⟨true,44263461⟩⟩,
        ⟨⟨false,4824369⟩,⟨false,4840587⟩⟩, ⟨⟨true,530437⟩,⟨true,528326⟩⟩,
        ⟨⟨false,58089⟩,⟨false,58420⟩⟩, ⟨⟨true,6501⟩,⟨true,6374⟩⟩,
        ⟨⟨false,665⟩,⟨false,764⟩⟩, ⟨⟨true,129⟩,⟨true,30⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,4075598699306⟩,⟨false,4076813083849⟩⟩, [
        ⟨⟨false,4054703512343⟩,⟨false,4055929842852⟩⟩,
        ⟨⟨true,408179047239⟩,⟨true,407845156713⟩⟩,
        ⟨⟨false,41637445883⟩,⟨false,41692978763⟩⟩, ⟨⟨true,4317102664⟩,⟨true,4309136086⟩⟩,
        ⟨⟨false,451495064⟩,⟨false,452563006⟩⟩, ⟨⟨true,47969667⟩,⟨true,47831598⟩⟩,
        ⟨⟨false,5117295⟩,⟨false,5134839⟩⟩, ⟨⟨true,554491⟩,⟨true,552217⟩⟩,
        ⟨⟨false,59999⟩,⟨false,60385⟩⟩, ⟨⟨true,6679⟩,⟨true,6504⟩⟩,
        ⟨⟨false,654⟩,⟨false,802⟩⟩, ⟨⟨true,161⟩,⟨true,14⟩⟩], [
        ⟨⟨false,4075598699306⟩,⟨false,4076813083849⟩⟩,
        ⟨⟨true,410341568641⟩,⟨true,410007751399⟩⟩,
        ⟨⟨false,41864045364⟩,⟨false,41919692094⟩⟩, ⟨⟨true,4341134735⟩,⟨true,4333143222⟩⟩,
        ⟨⟨false,454063612⟩,⟨false,455135602⟩⟩, ⟨⟨true,48247455⟩,⟨true,48108810⟩⟩,
        ⟨⟨false,5147440⟩,⟨false,5165070⟩⟩, ⟨⟨true,557796⟩,⟨true,555519⟩⟩,
        ⟨⟨false,60362⟩,⟨false,60753⟩⟩, ⟨⟨true,6721⟩,⟨true,6543⟩⟩,
        ⟨⟨false,657⟩,⟨false,805⟩⟩, ⟨⟨true,161⟩,⟨true,14⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4758846897281⟩,⟨false,4760207695186⟩⟩, [
        ⟨⟨false,4736350122178⟩,⟨false,4737724577208⟩⟩,
        ⟨⟨true,454802298735⟩,⟨true,454423153896⟩⟩,
        ⟨⟨false,44832303833⟩,⟨false,44893433421⟩⟩, ⟨⟨true,4537623820⟩,⟨true,4529094533⟩⟩,
        ⟨⟨false,466693908⟩,⟨false,467813415⟩⟩, ⟨⟨true,49028111⟩,⟨true,48885532⟩⟩,
        ⟨⟨false,5190615⟩,⟨false,5208566⟩⟩, ⟨⟨true,559664⟩,⟨true,557316⟩⟩,
        ⟨⟨false,60334⟩,⟨false,60771⟩⟩, ⟨⟨true,6728⟩,⟨true,6505⟩⟩,
        ⟨⟨false,638⟩,⟨false,834⟩⟩, ⟨⟨true,193⟩,⟨false,2⟩⟩], [
        ⟨⟨false,4758846897281⟩,⟨false,4760207695186⟩⟩,
        ⟨⟨true,457075057899⟩,⟨true,456696014746⟩⟩,
        ⟨⟨false,45066522613⟩,⟨false,45127770458⟩⟩, ⟨⟨true,4562185006⟩,⟨true,4553630023⟩⟩,
        ⟨⟨false,469299216⟩,⟨false,470422867⟩⟩, ⟨⟨true,49308476⟩,⟨true,49165311⟩⟩,
        ⟨⟨false,5220941⟩,⟨false,5238980⟩⟩, ⟨⟨true,562982⟩,⟨true,560630⟩⟩,
        ⟨⟨false,60698⟩,⟨false,61140⟩⟩, ⟨⟨true,6770⟩,⟨true,6544⟩⟩,
        ⟨⟨false,641⟩,⟨false,837⟩⟩, ⟨⟨true,193⟩,⟨false,2⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5244861350360⟩,⟨false,5246307929731⟩⟩, [
        ⟨⟨false,5221661152349⟩,⟨false,5223122400305⟩⟩,
        ⟨⟨true,480847538432⟩,⟨true,480438720994⟩⟩,
        ⟨⟨false,46235593368⟩,⟨false,46299729050⟩⟩, ⟨⟨true,4614019165⟩,⟨true,4605247391⟩⟩,
        ⟨⟨false,470850689⟩,⟨false,471987959⟩⟩, ⟨⟨true,49257529⟩,⟨true,49113686⟩⟩,
        ⟨⟨false,5203189⟩,⟨false,5221258⟩⟩, ⟨⟨true,560391⟩,⟨true,557990⟩⟩,
        ⟨⟨false,60349⟩,⟨false,60834⟩⟩, ⟨⟨true,6760⟩,⟨true,6489⟩⟩,
        ⟨⟨false,622⟩,⟨false,866⟩⟩, ⟨⟨true,225⟩,⟨false,18⟩⟩], [
        ⟨⟨false,5244861350360⟩,⟨false,5246307929731⟩⟩,
        ⟨⟨true,483158455880⟩,⟨true,482749754817⟩⟩,
        ⟨⟨false,46471895817⟩,⟨false,46536151233⟩⟩, ⟨⟨true,4638694938⟩,⟨true,4629897255⟩⟩,
        ⟨⟨false,473462310⟩,⟨false,474603745⟩⟩, ⟨⟨true,49538245⟩,⟨true,49393817⟩⟩,
        ⟨⟨false,5233535⟩,⟨false,5251690⟩⟩, ⟨⟨true,563711⟩,⟨true,561305⟩⟩,
        ⟨⟨false,60713⟩,⟨false,61203⟩⟩, ⟨⟨true,6802⟩,⟨true,6528⟩⟩,
        ⟨⟨false,625⟩,⟨false,869⟩⟩, ⟨⟨true,225⟩,⟨false,18⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5587716062837⟩,⟨false,5589210215508⟩⟩, [
        ⟨⟨false,5564253988240⟩,⟨false,5565763344647⟩⟩,
        ⟨⟨true,494163684177⟩,⟨true,493735334208⟩⟩,
        ⟨⟨false,46757854331⟩,⟨false,46823486414⟩⟩, ⟨⟨true,4634856508⟩,⟨true,4625994887⟩⟩,
        ⟨⟨false,471683738⟩,⟨false,472825920⟩⟩, ⟨⟨true,49291578⟩,⟨true,49147452⟩⟩,
        ⟨⟨false,5204549⟩,⟨false,5222676⟩⟩, ⟨⟨true,560473⟩,⟨true,558022⟩⟩,
        ⟨⟨false,60333⟩,⟨false,60866⟩⟩, ⟨⟨true,6792⟩,⟨true,6473⟩⟩,
        ⟨⟨false,606⟩,⟨false,898⟩⟩, ⟨⟨true,257⟩,⟨false,34⟩⟩], [
        ⟨⟨false,5587716062837⟩,⟨false,5589210215508⟩⟩,
        ⟨⟨true,496484999220⟩,⟨true,496056771305⟩⟩,
        ⟨⟨false,46994574494⟩,⟨false,47060326731⟩⟩, ⟨⟨true,4659549264⟩,⟨true,4650661692⟩⟩,
        ⟨⟨false,474296052⟩,⟨false,475442399⟩⟩, ⟨⟨true,49572324⟩,⟨true,49427612⟩⟩,
        ⟨⟨false,5234896⟩,⟨false,5253108⟩⟩, ⟨⟨true,563793⟩,⟨true,561337⟩⟩,
        ⟨⟨false,60697⟩,⟨false,61235⟩⟩, ⟨⟨true,6834⟩,⟨true,6512⟩⟩,
        ⟨⟨false,609⟩,⟨false,901⟩⟩, ⟨⟨true,257⟩,⟨false,34⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5827577985321⟩,⟨false,5829096378396⟩⟩, [
        ⟨⟨false,5804044666089⟩,⟨false,5805578495155⟩⟩,
        ⟨⟨true,499919444891⟩,⟨true,499478143184⟩⟩,
        ⟨⟨false,46899766093⟩,⟨false,46966041573⟩⟩, ⟨⟨true,4638487385⟩,⟨true,4629600724⟩⟩,
        ⟨⟨false,471777578⟩,⟨false,472920682⟩⟩, ⟨⟨true,49294121⟩,⟨true,49149925⟩⟩,
        ⟨⟨false,5204592⟩,⟨false,5222768⟩⟩, ⟨⟨true,560505⟩,⟨true,558006⟩⟩,
        ⟨⟨false,60317⟩,⟨false,60898⟩⟩, ⟨⟨true,6824⟩,⟨true,6457⟩⟩,
        ⟨⟨false,590⟩,⟨false,930⟩⟩, ⟨⟨true,289⟩,⟨false,50⟩⟩], [
        ⟨⟨false,5827577985321⟩,⟨false,5829096378396⟩⟩,
        ⟨⟨true,502242568783⟩,⟨true,501801390403⟩⟩,
        ⟨⟨false,47136533370⟩,⟨false,47202929095⟩⟩, ⟨⟨true,4663181396⟩,⟨true,4654268781⟩⟩,
        ⟨⟨false,474389925⟩,⟨false,475537195⟩⟩, ⟨⟨true,49574868⟩,⟨true,49430086⟩⟩,
        ⟨⟨false,5234939⟩,⟨false,5253200⟩⟩, ⟨⟨true,563825⟩,⟨true,561321⟩⟩,
        ⟨⟨false,60681⟩,⟨false,61267⟩⟩, ⟨⟨true,6866⟩,⟨true,6496⟩⟩,
        ⟨⟨false,593⟩,⟨false,933⟩⟩, ⟨⟨true,289⟩,⟨false,50⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,5993996922803⟩,⟨false,5995525868537⟩⟩, [
        ⟨⟨false,5970455230616⟩,⟨false,5971999667009⟩⟩,
        ⟨⟨true,501428997020⟩,⟨true,500979018056⟩⟩,
        ⟨⟨false,46916365930⟩,⟨false,46982822927⟩⟩, ⟨⟨true,4638693946⟩,⟨true,4629803940⟩⟩,
        ⟨⟨false,471780194⟩,⟨false,472923394⟩⟩, ⟨⟨true,49294184⟩,⟨true,49149940⟩⟩,
        ⟨⟨false,5204576⟩,⟨false,5222800⟩⟩, ⟨⟨true,560537⟩,⟨true,557990⟩⟩,
        ⟨⟨false,60301⟩,⟨false,60930⟩⟩, ⟨⟨true,6856⟩,⟨true,6441⟩⟩,
        ⟨⟨false,574⟩,⟨false,962⟩⟩, ⟨⟨true,321⟩,⟨false,66⟩⟩], [
        ⟨⟨false,5993996922803⟩,⟨false,5995525868537⟩⟩,
        ⟨⟨true,503752223361⟩,⟨true,503302367715⟩⟩,
        ⟨⟨false,47153134534⟩,⟨false,47219711786⟩⟩, ⟨⟨true,4663387977⟩,⟨true,4654472013⟩⟩,
        ⟨⟨false,474392541⟩,⟨false,475539907⟩⟩, ⟨⟨true,49574931⟩,⟨true,49430101⟩⟩,
        ⟨⟨false,5234923⟩,⟨false,5253232⟩⟩, ⟨⟨true,563857⟩,⟨true,561305⟩⟩,
        ⟨⟨false,60665⟩,⟨false,61299⟩⟩, ⟨⟨true,6898⟩,⟨true,6480⟩⟩,
        ⟨⟨false,577⟩,⟨false,965⟩⟩, ⟨⟨true,321⟩,⟨false,66⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,6108502420986⟩,⟨false,6110038585751⟩⟩, [
        ⟨⟨false,6084957618995⟩,⟨false,6086509301899⟩⟩,
        ⟨⟨true,500750357963⟩,⟨true,500294479945⟩⟩,
        ⟨⟨false,46922518238⟩,⟨false,46989054558⟩⟩, ⟨⟨true,4638631047⟩,⟨true,4629739837⟩⟩,
        ⟨⟨false,471780864⟩,⟨false,472924126⟩⟩, ⟨⟨true,49294197⟩,⟨true,49149905⟩⟩,
        ⟨⟨false,5204560⟩,⟨false,5222832⟩⟩, ⟨⟨true,560554⟩,⟨true,557959⟩⟩,
        ⟨⟨false,60285⟩,⟨false,60962⟩⟩, ⟨⟨true,6873⟩,⟨true,6410⟩⟩,
        ⟨⟨false,558⟩,⟨false,994⟩⟩, ⟨⟨true,338⟩,⟨false,97⟩⟩], [
        ⟨⟨false,6108502420986⟩,⟨false,6110038585751⟩⟩,
        ⟨⟨true,503073552417⟩,⟨true,502617797993⟩⟩,
        ⟨⟨false,47159287186⟩,⟨false,47225943768⟩⟩, ⟨⟨true,4663325072⟩,⟨true,4654407906⟩⟩,
        ⟨⟨false,474393212⟩,⟨false,475540639⟩⟩, ⟨⟨true,49574944⟩,⟨true,49430066⟩⟩,
        ⟨⟨false,5234907⟩,⟨false,5253264⟩⟩, ⟨⟨true,563874⟩,⟨true,561274⟩⟩,
        ⟨⟨false,60649⟩,⟨false,61331⟩⟩, ⟨⟨true,6915⟩,⟨true,6449⟩⟩,
        ⟨⟨false,561⟩,⟨false,997⟩⟩, ⟨⟨true,338⟩,⟨false,97⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6186634789634⟩,⟨false,6188179162859⟩⟩, [
        ⟨⟨false,6163071960081⟩,⟨false,6164631929055⟩⟩,
        ⟨⟨true,499110631537⟩,⟨true,498650678407⟩⟩,
        ⟨⟨false,46958409762⟩,⟨false,47025108437⟩⟩, ⟨⟨true,4637815264⟩,⟨true,4628918378⟩⟩,
        ⟨⟨false,471800018⟩,⟨false,472943485⟩⟩, ⟨⟨true,49293756⟩,⟨true,49149413⟩⟩,
        ⟨⟨false,5204550⟩,⟨false,5222870⟩⟩, ⟨⟨true,560570⟩,⟨true,557927⟩⟩,
        ⟨⟨false,60269⟩,⟨false,60994⟩⟩, ⟨⟨true,6889⟩,⟨true,6378⟩⟩,
        ⟨⟨false,542⟩,⟨false,1026⟩⟩, ⟨⟨true,354⟩,⟨false,129⟩⟩], [
        ⟨⟨false,6186634789634⟩,⟨false,6188179162859⟩⟩,
        ⟨⟨true,501433416108⟩,⟨true,500973587608⟩⟩,
        ⟨⟨false,47195188342⟩,⟨false,47262007273⟩⟩, ⟨⟨true,4662509054⟩,⟨true,4653586215⟩⟩,
        ⟨⟨false,474412368⟩,⟨false,475560004⟩⟩, ⟨⟨true,49574503⟩,⟨true,49429574⟩⟩,
        ⟨⟨false,5234897⟩,⟨false,5253302⟩⟩, ⟨⟨true,563890⟩,⟨true,561242⟩⟩,
        ⟨⟨false,60633⟩,⟨false,61363⟩⟩, ⟨⟨true,6931⟩,⟨true,6417⟩⟩,
        ⟨⟨false,545⟩,⟨false,1029⟩⟩, ⟨⟨true,354⟩,⟨false,129⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6239506800580⟩,⟨false,6241058966144⟩⟩, [
        ⟨⟨false,6215908893076⟩,⟨false,6217476744740⟩⟩,
        ⟨⟨true,497202060934⟩,⟨true,496739255324⟩⟩,
        ⟨⟨false,47028353245⟩,⟨false,47095246971⟩⟩, ⟨⟨true,4635215828⟩,⟨true,4626308307⟩⟩,
        ⟨⟨false,471897905⟩,⟨false,473041955⟩⟩, ⟨⟨true,49290047⟩,⟨true,49145629⟩⟩,
        ⟨⟨false,5204671⟩,⟨false,5223039⟩⟩, ⟨⟨true,560586⟩,⟨true,557895⟩⟩,
        ⟨⟨false,60253⟩,⟨false,61026⟩⟩, ⟨⟨true,6905⟩,⟨true,6346⟩⟩,
        ⟨⟨false,526⟩,⟨false,1058⟩⟩, ⟨⟨true,370⟩,⟨false,161⟩⟩], [
        ⟨⟨false,6239506800580⟩,⟨false,6241058966144⟩⟩,
        ⟨⟨true,499523541839⟩,⟨true,499060862506⟩⟩,
        ⟨⟨false,47265180941⟩,⟨false,47332194907⟩⟩, ⟨⟨true,4659907747⟩,⟨true,4650974270⟩⟩,
        ⟨⟨false,474510328⟩,⟨false,475658547⟩⟩, ⟨⟨true,49570787⟩,⟨true,49425789⟩⟩,
        ⟨⟨false,5235018⟩,⟨false,5253471⟩⟩, ⟨⟨true,563906⟩,⟨true,561210⟩⟩,
        ⟨⟨false,60617⟩,⟨false,61395⟩⟩, ⟨⟨true,6947⟩,⟨true,6385⟩⟩,
        ⟨⟨false,529⟩,⟨false,1061⟩⟩, ⟨⟨true,370⟩,⟨false,161⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6274989026310⟩,⟨false,6276547934000⟩⟩, [
        ⟨⟨false,6251343999398⟩,⟨false,6252918676603⟩⟩,
        ⟨⟨true,495383608746⟩,⟨true,494918783668⟩⟩,
        ⟨⟨false,47122347498⟩,⟨false,47189434961⟩⟩, ⟨⟨true,4630322309⟩,⟨true,4621400323⟩⟩,
        ⟨⟨false,472154446⟩,⟨false,473299525⟩⟩, ⟨⟨true,49276527⟩,⟨true,49131996⟩⟩,
        ⟨⟨false,5205368⟩,⟨false,5223787⟩⟩, ⟨⟨true,560571⟩,⟨true,557832⟩⟩,
        ⟨⟨false,60237⟩,⟨false,61058⟩⟩, ⟨⟨true,6921⟩,⟨true,6314⟩⟩,
        ⟨⟨false,510⟩,⟨false,1090⟩⟩, ⟨⟨true,386⟩,⟨false,193⟩⟩], [
        ⟨⟨false,6274989026310⟩,⟨false,6276547934000⟩⟩,
        ⟨⟨true,497702636621⟩,⟨true,497237939734⟩⟩,
        ⟨⟨false,47359303813⟩,⟨false,47426511515⟩⟩, ⟨⟨true,4655007440⟩,⟨true,4646059492⟩⟩,
        ⟨⟨false,474767231⟩,⟨false,475916482⟩⟩, ⟨⟨true,49557247⟩,⟨true,49412139⟩⟩,
        ⟨⟨false,5235715⟩,⟨false,5254220⟩⟩, ⟨⟨true,563891⟩,⟨true,561147⟩⟩,
        ⟨⟨false,60601⟩,⟨false,61427⟩⟩, ⟨⟨true,6963⟩,⟨true,6353⟩⟩,
        ⟨⟨false,513⟩,⟨false,1093⟩⟩, ⟨⟨true,386⟩,⟨false,193⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6298603923918⟩,⟨false,6300168332860⟩⟩, [
        ⟨⟨false,6274906312362⟩,⟨false,6276486559040⟩⟩,
        ⟨⟨true,493814868016⟩,⟨true,493348600964⟩⟩,
        ⟨⟨false,47227242021⟩,⟨false,47294504497⟩⟩, ⟨⟨true,4623278005⟩,⟨true,4614339226⟩⟩,
        ⟨⟨false,472629531⟩,⟨false,473776107⟩⟩, ⟨⟨true,49244373⟩,⟨true,49099672⟩⟩,
        ⟨⟨false,5207534⟩,⟨false,5226011⟩⟩, ⟨⟨true,560445⟩,⟨true,557657⟩⟩,
        ⟨⟨false,60223⟩,⟨false,61092⟩⟩, ⟨⟨true,6937⟩,⟨true,6282⟩⟩,
        ⟨⟨false,494⟩,⟨false,1122⟩⟩, ⟨⟨true,402⟩,⟨false,225⟩⟩], [
        ⟨⟨false,6298603923918⟩,⟨false,6300168332860⟩⟩,
        ⟨⟨true,496130364607⟩,⟨true,495664227552⟩⟩,
        ⟨⟨false,47464436509⟩,⟨false,47531819262⟩⟩, ⟨⟨true,4647947003⟩,⟨true,4638982250⟩⟩,
        ⟨⟨false,475243416⟩,⟨false,476394164⟩⟩, ⟨⟨true,49525018⟩,⟨true,49379739⟩⟩,
        ⟨⟨false,5237884⟩,⟨false,5256447⟩⟩, ⟨⟨true,563764⟩,⟨true,560972⟩⟩,
        ⟨⟨false,60587⟩,⟨false,61461⟩⟩, ⟨⟨true,6979⟩,⟨true,6321⟩⟩,
        ⟨⟨false,497⟩,⟨false,1125⟩⟩, ⟨⟨true,402⟩,⟨false,225⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6314190526598⟩,⟨false,6315759240718⟩⟩, [
        ⟨⟨false,6290440512002⟩,⟨false,6292025115127⟩⟩,
        ⟨⟨true,492542577536⟩,⟨true,492075265530⟩⟩,
        ⟨⟨false,47331743824⟩,⟨false,47399155895⟩⟩, ⟨⟨true,4614669682⟩,⟨true,4605713447⟩⟩,
        ⟨⟨false,473340677⟩,⟨false,474489130⟩⟩, ⟨⟨true,49185477⟩,⟨true,49040543⟩⟩,
        ⟨⟨false,5212404⟩,⟨false,5230948⟩⟩, ⟨⟨true,560059⟩,⟨true,557222⟩⟩,
        ⟨⟨false,60233⟩,⟨false,61150⟩⟩, ⟨⟨true,6953⟩,⟨true,6250⟩⟩,
        ⟨⟨false,478⟩,⟨false,1154⟩⟩, ⟨⟨true,418⟩,⟨false,257⟩⟩], [
        ⟨⟨false,6314190526598⟩,⟨false,6315759240718⟩⟩,
        ⟨⟨true,494853757376⟩,⟨true,494386577053⟩⟩,
        ⟨⟨false,47569294923⟩,⟨false,47636827358⟩⟩, ⟨⟨true,4639309131⟩,⟨true,4630326908⟩⟩,
        ⟨⟨false,475957016⟩,⟨false,477109646⟩⟩, ⟨⟨true,49465917⟩,⟨true,49320404⟩⟩,
        ⟨⟨false,5242772⟩,⟨false,5261403⟩⟩, ⟨⟨true,563377⟩,⟨true,560536⟩⟩,
        ⟨⟨false,60597⟩,⟨false,61520⟩⟩, ⟨⟨true,6995⟩,⟨true,6289⟩⟩,
        ⟨⟨false,481⟩,⟨false,1157⟩⟩, ⟨⟨true,418⟩,⟨false,257⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6324393037039⟩,⟨false,6325965013654⟩⟩, [
        ⟨⟨false,6300594704302⟩,⟨false,6302182605876⟩⟩,
        ⟨⟨true,491554684720⟩,⟨true,491086601922⟩⟩,
        ⟨⟨false,47428051635⟩,⟨false,47495587004⟩⟩, ⟨⟨true,4605261447⟩,⟨true,4596288353⟩⟩,
        ⟨⟨false,474261660⟩,⟨false,475412234⟩⟩, ⟨⟨true,49095157⟩,⟨true,48949927⟩⟩,
        ⟨⟨false,5221260⟩,⟨false,5239883⟩⟩, ⟨⟨true,559209⟩,⟨true,556320⟩⟩,
        ⟨⟨false,60295⟩,⟨false,61260⟩⟩, ⟨⟨true,6969⟩,⟨true,6218⟩⟩,
        ⟨⟨false,462⟩,⟨false,1186⟩⟩, ⟨⟨true,434⟩,⟨false,289⟩⟩], [
        ⟨⟨false,6324393037039⟩,⟨false,6325965013654⟩⟩,
        ⟨⟨true,493861144295⟩,⟨true,493393194397⟩⟩,
        ⟨⟨false,47666064805⟩,⟨false,47733720665⟩⟩, ⟨⟨true,4629855570⟩,⟨true,4620856452⟩⟩,
        ⟨⟨false,476882452⟩,⟨false,478037210⟩⟩, ⟨⟨true,49375159⟩,⟨true,49229348⟩⟩,
        ⟨⟨false,5251671⟩,⟨false,5270379⟩⟩, ⟨⟨true,562523⟩,⟨true,559631⟩⟩,
        ⟨⟨false,60659⟩,⟨false,61631⟩⟩, ⟨⟨true,7011⟩,⟨true,6257⟩⟩,
        ⟨⟨false,465⟩,⟨false,1189⟩⟩, ⟨⟨true,434⟩,⟨false,289⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6331016007451⟩,⟨false,6332590392493⟩⟩, [
        ⟨⟨false,6307175618085⟩,⟨false,6308765951654⟩⟩,
        ⟨⟨true,490812765958⟩,⟨true,490344117116⟩⟩,
        ⟨⟨false,47511822809⟩,⟨false,47579457048⟩⟩, ⟨⟨true,4595788171⟩,⟨true,4586799644⟩⟩,
        ⟨⟨false,475334601⟩,⟨false,476487425⟩⟩, ⟨⟨true,48973468⟩,⟨true,48827888⟩⟩,
        ⟨⟨false,5235063⟩,⟨false,5253774⟩⟩, ⟨⟨true,557658⟩,⟨true,554718⟩⟩,
        ⟨⟨false,60450⟩,⟨false,61464⟩⟩, ⟨⟨true,6973⟩,⟨true,6173⟩⟩,
        ⟨⟨false,446⟩,⟨false,1218⟩⟩, ⟨⟨true,450⟩,⟨false,321⟩⟩], [
        ⟨⟨false,6331016007451⟩,⟨false,6332590392493⟩⟩,
        ⟨⟨true,493114469430⟩,⟨true,492645954170⟩⟩,
        ⟨⟨false,47750374657⟩,⟨false,47818129562⟩⟩, ⟨⟨true,4620321184⟩,⟨true,4611306591⟩⟩,
        ⟨⟨false,477962333⟩,⟨false,479119351⟩⟩, ⟨⟨true,49252678⟩,⟨true,49106518⟩⟩,
        ⟨⟨false,5265567⟩,⟨false,5284361⟩⟩, ⟨⟨true,560965⟩,⟨true,558018⟩⟩,
        ⟨⟨false,60815⟩,⟨false,61835⟩⟩, ⟨⟨true,7014⟩,⟨true,6212⟩⟩,
        ⟨⟨false,449⟩,⟨false,1221⟩⟩, ⟨⟨true,450⟩,⟨false,321⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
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
    ⟨true, ⟨⟨false,5377048508682⟩,⟨false,5383526431791⟩⟩, [
        ⟨⟨false,5344119005390⟩,⟨false,5350601485148⟩⟩,
        ⟨⟨true,592687798696⟩,⟨true,591521645259⟩⟩,
        ⟨⟨false,65561661206⟩,⟨false,65741332036⟩⟩, ⟨⟨true,7301874237⟩,⟨true,7276259923⟩⟩,
        ⟨⟨false,808609271⟩,⟨false,812095104⟩⟩, ⟨⟨true,90437541⟩,⟨true,89977502⟩⟩,
        ⟨⟨false,10025016⟩,⟨false,10084452⟩⟩, ⟨⟨true,1125934⟩,⟨true,1118352⟩⟩,
        ⟨⟨false,124898⟩,⟨false,125883⟩⟩, ⟨⟨true,14111⟩,⟨true,13949⟩⟩,
        ⟨⟨false,1539⟩,⟨false,1604⟩⟩, ⟨⟨true,205⟩,⟨true,149⟩⟩], [
        ⟨⟨false,5377048508682⟩,⟨false,5383526431791⟩⟩,
        ⟨⟨true,596344795654⟩,⟨true,595176304291⟩⟩,
        ⟨⟨false,65967805946⟩,⟨false,66148056895⟩⟩, ⟨⟨true,7347168789⟩,⟨true,7321453799⟩⟩,
        ⟨⟨false,813644682⟩,⟨false,817145812⟩⟩, ⟨⟨true,91001452⟩,⟨true,90539245⟩⟩,
        ⟨⟨false,10087758⟩,⟨false,10147493⟩⟩, ⟨⟨true,1132990⟩,⟨true,1125369⟩⟩,
        ⟨⟨false,125686⟩,⟨false,126673⟩⟩, ⟨⟨true,14199⟩,⟨true,14037⟩⟩,
        ⟨⟨false,1549⟩,⟨false,1616⟩⟩, ⟨⟨true,205⟩,⟨true,151⟩⟩, ⟨⟨true,7⟩,⟨false,47⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,8774283968482⟩,⟨false,8784350412115⟩⟩, [
        ⟨⟨false,8725536511683⟩,⟨false,8735613701687⟩⟩,
        ⟨⟨true,919442073244⟩,⟨true,917659758692⟩⟩,
        ⟨⟨false,97074178474⟩,⟨false,97339854233⟩⟩, ⟨⟨true,10363042192⟩,⟨true,10326498422⟩⟩,
        ⟨⟨false,1104371391⟩,⟨false,1109173735⟩⟩, ⟨⟨true,119318214⟩,⟨true,118704933⟩⟩,
        ⟨⟨false,12820006⟩,⟨false,12896895⟩⟩, ⟨⟨true,1400285⟩,⟨true,1390721⟩⟩,
        ⟨⟨false,151468⟩,⟨false,152704⟩⟩, ⟨⟨true,16758⟩,⟨true,16525⟩⟩,
        ⟨⟨false,1766⟩,⟨false,1889⟩⟩, ⟨⟨true,256⟩,⟨true,147⟩⟩], [
        ⟨⟨false,8774283968482⟩,⟨false,8784350412115⟩⟩,
        ⟨⟨true,924630878899⟩,⟨true,922845520446⟩⟩,
        ⟨⟨false,97628785612⟩,⟨false,97895238524⟩⟩, ⟨⟨true,10422788867⟩,⟨true,10386112598⟩⟩,
        ⟨⟨false,1110809823⟩,⟨false,1115631818⟩⟩, ⟨⟨true,120019409⟩,⟨true,119403402⟩⟩,
        ⟨⟨false,12896096⟩,⟨false,12973346⟩⟩, ⟨⟨true,1408655⟩,⟨true,1399042⟩⟩,
        ⟨⟨false,152385⟩,⟨false,153621⟩⟩, ⟨⟨true,16859⟩,⟨true,16625⟩⟩,
        ⟨⟨false,1779⟩,⟨false,1901⟩⟩, ⟨⟨true,256⟩,⟨true,150⟩⟩, ⟨⟨true,23⟩,⟨false,79⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,10902074045842⟩,⟨false,10914072412524⟩⟩, [
        ⟨⟨false,10846131932297⟩,⟨false,10858145962930⟩⟩,
        ⟨⟨true,1093926022015⟩,⟨true,1091824426600⟩⟩,
        ⟨⟨false,111414144536⟩,⟨false,111719564930⟩⟩,
        ⟨⟨true,11551055092⟩,⟨true,11510097973⟩⟩, ⟨⟨false,1202300098⟩,⟨false,1207563210⟩⟩,
        ⟨⟨true,127486124⟩,⟨true,126826515⟩⟩, ⟨⟨false,13495098⟩,⟨false,13576553⟩⟩,
        ⟨⟨true,1456980⟩,⟨true,1446949⟩⟩, ⟨⟨false,156142⟩,⟨false,157464⟩⟩,
        ⟨⟨true,17178⟩,⟨true,16893⟩⟩, ⟨⟨false,1773⟩,⟨false,1946⟩⟩, ⟨⟨true,288⟩,⟨true,131⟩⟩], [
        ⟨⟨false,10902074045842⟩,⟨false,10914072412524⟩⟩,
        ⟨⟨true,1099708830208⟩,⟨true,1097604028840⟩⟩,
        ⟨⟨false,112017885232⟩,⟨false,112324144078⟩⟩,
        ⟨⟨true,11614885760⟩,⟨true,11573787008⟩⟩, ⟨⟨false,1209077257⟩,⟨false,1214361123⟩⟩,
        ⟨⟨true,128215659⟩,⟨true,127553203⟩⟩, ⟨⟨false,13573545⟩,⟨false,13655375⟩⟩,
        ⟨⟨true,1465550⟩,⟨true,1455469⟩⟩, ⟨⟨false,157075⟩,⟨false,158398⟩⟩,
        ⟨⟨true,17281⟩,⟨true,16995⟩⟩, ⟨⟨false,1787⟩,⟨false,1958⟩⟩, ⟨⟨true,288⟩,⟨true,134⟩⟩,
        ⟨⟨true,39⟩,⟨false,111⟩⟩, ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,12223227746762⟩,⟨false,12236229743516⟩⟩, [
        ⟨⟨false,12164241823702⟩,⟨false,12177262665662⟩⟩,
        ⟨⟨true,1183359639220⟩,⟨true,1181095318737⟩⟩,
        ⟨⟨false,117482651579⟩,⟨false,117805719906⟩⟩,
        ⟨⟨true,11966750586⟩,⟨true,11924129031⟩⟩, ⟨⟨false,1230648100⟩,⟨false,1236057487⟩⟩,
        ⟨⟨true,129446085⟩,⟨true,128774124⟩⟩, ⟨⟨false,13629335⟩,⟨false,13711834⟩⟩,
        ⟨⟨true,1466365⟩,⟨true,1456214⟩⟩, ⟨⟨false,156763⟩,⟨false,158137⟩⟩,
        ⟨⟨true,17247⟩,⟨true,16912⟩⟩, ⟨⟨false,1757⟩,⟨false,1978⟩⟩, ⟨⟨true,320⟩,⟨true,115⟩⟩], [
        ⟨⟨false,12223227746762⟩,⟨false,12236229743516⟩⟩,
        ⟨⟨true,1189350130177⟩,⟨true,1187082589641⟩⟩,
        ⟨⟨false,118100611090⟩,⟨false,118424535019⟩⟩,
        ⟨⟨true,12031560466⟩,⟨true,11988794963⟩⟩, ⟨⟨false,1237492597⟩,⟨false,1242922980⟩⟩,
        ⟨⟨true,130180300⟩,⟨true,129505470⟩⟩, ⟨⟨false,13708104⟩,⟨false,13790980⟩⟩,
        ⟨⟨true,1474958⟩,⟨true,1464756⟩⟩, ⟨⟨false,157696⟩,⟨false,159074⟩⟩,
        ⟨⟨true,17350⟩,⟨true,17015⟩⟩, ⟨⟨false,1771⟩,⟨false,1990⟩⟩, ⟨⟨true,320⟩,⟨true,118⟩⟩,
        ⟨⟨true,55⟩,⟨false,143⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,13036431447888⟩,⟨false,13049930675798⟩⟩, [
        ⟨⟨false,12976284081360⟩,⟨false,12989803918874⟩⟩,
        ⟨⟨true,1226674138954⟩,⟨true,1224328124873⟩⟩,
        ⟨⟨false,119798368726⟩,⟨false,120128858692⟩⟩,
        ⟨⟨true,12092090131⟩,⟨true,12048899502⟩⟩, ⟨⟨false,1237408843⟩,⟨false,1242858541⟩⟩,
        ⟨⟨true,129817147⟩,⟨true,129142430⟩⟩, ⟨⟨false,13649488⟩,⟨false,13732197⟩⟩,
        ⟨⟨true,1467510⟩,⟨true,1457299⟩⟩, ⟨⟨false,156800⟩,⟨false,158223⟩⟩,
        ⟨⟨true,17279⟩,⟨true,16896⟩⟩, ⟨⟨false,1741⟩,⟨false,2010⟩⟩, ⟨⟨true,352⟩,⟨true,99⟩⟩], [
        ⟨⟨false,13036431447888⟩,⟨false,13049930675798⟩⟩,
        ⟨⟨true,1232727198619⟩,⟨true,1230377974294⟩⟩,
        ⟨⟨false,120419719102⟩,⟨false,120751068886⟩⟩,
        ⟨⟨true,12157085241⟩,⟨true,12113750168⟩⟩, ⟨⟨false,1244263458⟩,⟨false,1249734195⟩⟩,
        ⟨⟨true,130551923⟩,⟨true,129874334⟩⟩, ⟨⟨false,13728287⟩,⟨false,13811376⟩⟩,
        ⟨⟨true,1476105⟩,⟨true,1465842⟩⟩, ⟨⟨false,157733⟩,⟨false,159160⟩⟩,
        ⟨⟨true,17382⟩,⟨true,16999⟩⟩, ⟨⟨false,1755⟩,⟨false,2022⟩⟩, ⟨⟨true,352⟩,⟨true,102⟩⟩,
        ⟨⟨true,71⟩,⟨false,175⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,13532642897321⟩,⟨false,13546372022061⟩⟩, [
        ⟨⟨false,13472119190397⟩,⟨false,13485869761121⟩⟩,
        ⟨⟨true,1245888678488⟩,⟨true,1243502000867⟩⟩,
        ⟨⟨false,120548474388⟩,⟨false,120881847512⟩⟩,
        ⟨⟨true,12121926702⟩,⟨true,12078568874⟩⟩, ⟨⟨false,1238594491⟩,⟨false,1244053107⟩⟩,
        ⟨⟨true,129865451⟩,⟨true,129190247⟩⟩, ⟨⟨false,13651413⟩,⟨false,13734188⟩⟩,
        ⟨⟨true,1467615⟩,⟨true,1457354⟩⟩, ⟨⟨false,156784⟩,⟨false,158255⟩⟩,
        ⟨⟨true,17311⟩,⟨true,16880⟩⟩, ⟨⟨false,1725⟩,⟨false,2042⟩⟩, ⟨⟨true,384⟩,⟨true,83⟩⟩], [
        ⟨⟨false,13532642897321⟩,⟨false,13546372022061⟩⟩,
        ⟨⟨true,1251956617589⟩,⟨true,1249566735758⟩⟩,
        ⟨⟨false,121170419622⟩,⟨false,121504653440⟩⟩,
        ⟨⟨true,12186945892⟩,⟨true,12143443540⟩⟩, ⟨⟨false,1245450084⟩,⟨false,1250929743⟩⟩,
        ⟨⟨true,130600267⟩,⟨true,129922192⟩⟩, ⟨⟨false,13730214⟩,⟨false,13813370⟩⟩,
        ⟨⟨true,1476211⟩,⟨true,1465897⟩⟩, ⟨⟨false,157717⟩,⟨false,159192⟩⟩,
        ⟨⟨true,17414⟩,⟨true,16983⟩⟩, ⟨⟨false,1739⟩,⟨false,2054⟩⟩, ⟨⟨true,384⟩,⟨true,86⟩⟩,
        ⟨⟨true,87⟩,⟨false,207⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,13832804853699⟩,⟨false,13846628599295⟩⟩, [
        ⟨⟨false,13772191537067⟩,⟨false,13786037043636⟩⟩,
        ⟨⟨true,1253116004140⟩,⟨true,1250709009896⟩⟩,
        ⟨⟨false,120726863662⟩,⟨false,121061207980⟩⟩,
        ⟨⟨true,12126498641⟩,⟨true,12083103630⟩⟩, ⟨⟨false,1238712429⟩,⟨false,1244172389⟩⟩,
        ⟨⟨true,129868641⟩,⟨true,129193357⟩⟩, ⟨⟨false,13651474⟩,⟨false,13734297⟩⟩,
        ⟨⟨true,1467647⟩,⟨true,1457338⟩⟩, ⟨⟨false,156768⟩,⟨false,158287⟩⟩,
        ⟨⟨true,17343⟩,⟨true,16864⟩⟩, ⟨⟨false,1709⟩,⟨false,2074⟩⟩, ⟨⟨true,416⟩,⟨true,67⟩⟩], [
        ⟨⟨false,13832804853699⟩,⟨false,13846628599295⟩⟩,
        ⟨⟨true,1259186219572⟩,⟨true,1256776022563⟩⟩,
        ⟨⟨false,121348868144⟩,⟨false,121684073293⟩⟩,
        ⟨⟨true,12191519409⟩,⟨true,12147979867⟩⟩, ⟨⟨false,1245568067⟩,⟨false,1251049067⟩⟩,
        ⟨⟨true,130603459⟩,⟨true,129925303⟩⟩, ⟨⟨false,13730275⟩,⟨false,13813479⟩⟩,
        ⟨⟨true,1476243⟩,⟨true,1465881⟩⟩, ⟨⟨false,157701⟩,⟨false,159224⟩⟩,
        ⟨⟨true,17446⟩,⟨true,16967⟩⟩, ⟨⟨false,1723⟩,⟨false,2086⟩⟩, ⟨⟨true,416⟩,⟨true,70⟩⟩,
        ⟨⟨true,103⟩,⟨false,239⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,14012802134724⟩,⟨false,14026655981749⟩⟩, [
        ⟨⟨false,13952179370331⟩,⟨false,13966055042658⟩⟩,
        ⟨⟨true,1254797241958⟩,⟨true,1252379859193⟩⟩,
        ⟨⟨false,120745584088⟩,⟨false,121080148483⟩⟩,
        ⟨⟨true,12126733587⟩,⟨true,12083334495⟩⟩, ⟨⟨false,1238715418⟩,⟨false,1244175488⟩⟩,
        ⟨⟨true,129868710⟩,⟨true,129193377⟩⟩, ⟨⟨false,13651458⟩,⟨false,13734329⟩⟩,
        ⟨⟨true,1467679⟩,⟨true,1457322⟩⟩, ⟨⟨false,156752⟩,⟨false,158319⟩⟩,
        ⟨⟨true,17375⟩,⟨true,16848⟩⟩, ⟨⟨false,1693⟩,⟨false,2106⟩⟩, ⟨⟨true,448⟩,⟨true,51⟩⟩], [
        ⟨⟨false,14012802134724⟩,⟨false,14026655981749⟩⟩,
        ⟨⟨true,1260867573852⟩,⟨true,1258446988308⟩⟩,
        ⟨⟨false,121367590086⟩,⟨false,121703015323⟩⟩,
        ⟨⟨true,12191754374⟩,⟨true,12148210754⟩⟩, ⟨⟨false,1245571057⟩,⟨false,1251052166⟩⟩,
        ⟨⟨true,130603528⟩,⟨true,129925323⟩⟩, ⟨⟨false,13730259⟩,⟨false,13813511⟩⟩,
        ⟨⟨true,1476275⟩,⟨true,1465865⟩⟩, ⟨⟨false,157685⟩,⟨false,159256⟩⟩,
        ⟨⟨true,17478⟩,⟨true,16951⟩⟩, ⟨⟨false,1707⟩,⟨false,2118⟩⟩, ⟨⟨true,448⟩,⟨true,54⟩⟩,
        ⟨⟨true,119⟩,⟨false,271⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,14119798143693⟩,⟨false,14133668885083⟩⟩, [
        ⟨⟨false,14059172775043⟩,⟨false,14073065368084⟩⟩,
        ⟨⟨true,1254210976766⟩,⟨true,1251787619109⟩⟩,
        ⟨⟨false,120750729418⟩,⟨false,121085367268⟩⟩,
        ⟨⟨true,12126682727⟩,⟨true,12083282569⟩⟩, ⟨⟨false,1238715941⟩,⟨false,1244176067⟩⟩,
        ⟨⟨true,129868725⟩,⟨true,129193342⟩⟩, ⟨⟨false,13651442⟩,⟨false,13734361⟩⟩,
        ⟨⟨true,1467696⟩,⟨true,1457291⟩⟩, ⟨⟨false,156736⟩,⟨false,158351⟩⟩,
        ⟨⟨true,17392⟩,⟨true,16817⟩⟩, ⟨⟨false,1677⟩,⟨false,2138⟩⟩, ⟨⟨true,465⟩,⟨true,20⟩⟩], [
        ⟨⟨false,14119798143693⟩,⟨false,14133668885083⟩⟩,
        ⟨⟨true,1260281282847⟩,⟨true,1257854722643⟩⟩,
        ⟨⟨false,121372735691⟩,⟨false,121708234383⟩⟩,
        ⟨⟨true,12191703508⟩,⟨true,12148158826⟩⟩, ⟨⟨false,1245571580⟩,⟨false,1251052745⟩⟩,
        ⟨⟨true,130603543⟩,⟨true,129925288⟩⟩, ⟨⟨false,13730243⟩,⟨false,13813543⟩⟩,
        ⟨⟨true,1476292⟩,⟨true,1465834⟩⟩, ⟨⟨false,157669⟩,⟨false,159288⟩⟩,
        ⟨⟨true,17495⟩,⟨true,16920⟩⟩, ⟨⟨false,1691⟩,⟨false,2150⟩⟩, ⟨⟨true,465⟩,⟨true,23⟩⟩,
        ⟨⟨true,135⟩,⟨false,303⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,14182843668012⟩,⟨false,14196734342951⟩⟩, [
        ⟨⟨false,14122204560935⟩,⟨false,14136117156060⟩⟩,
        ⟨⟨true,1252926510644⟩,⟨true,1250499186682⟩⟩,
        ⟨⟨false,120778058902⟩,⟨false,121112847494⟩⟩,
        ⟨⟨true,12126077985⟩,⟨true,12082672869⟩⟩, ⟨⟨false,1238729774⟩,⟨false,1244190088⟩⟩,
        ⟨⟨true,129868424⟩,⟨true,129192988⟩⟩, ⟨⟨false,13651429⟩,⟨false,13734396⟩⟩,
        ⟨⟨true,1467712⟩,⟨true,1457259⟩⟩, ⟨⟨false,156720⟩,⟨false,158383⟩⟩,
        ⟨⟨true,17408⟩,⟨true,16785⟩⟩, ⟨⟨false,1661⟩,⟨false,2170⟩⟩, ⟨⟨true,481⟩,⟨false,12⟩⟩], [
        ⟨⟨false,14182843668012⟩,⟨false,14196734342951⟩⟩,
        ⟨⟨true,1258996512677⟩,⟨true,1256565986964⟩⟩,
        ⟨⟨false,121400072140⟩,⟨false,121735721574⟩⟩,
        ⟨⟨true,12191098602⟩,⟨true,12147548959⟩⟩, ⟨⟨false,1245585416⟩,⟨false,1251066770⟩⟩,
        ⟨⟨true,130603242⟩,⟨true,129924934⟩⟩, ⟨⟨false,13730230⟩,⟨false,13813578⟩⟩,
        ⟨⟨true,1476308⟩,⟨true,1465802⟩⟩, ⟨⟨false,157653⟩,⟨false,159320⟩⟩,
        ⟨⟨true,17511⟩,⟨true,16888⟩⟩, ⟨⟨false,1675⟩,⟨false,2182⟩⟩, ⟨⟨true,481⟩,⟨false,9⟩⟩,
        ⟨⟨true,151⟩,⟨false,335⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,14219670249264⟩,⟨false,14233578563622⟩⟩, [
        ⟨⟨false,14159007711527⟩,⟨false,14172938015703⟩⟩,
        ⟨⟨true,1251625244612⟩,⟨true,1249195170861⟩⟩,
        ⟨⟨false,120824746639⟩,⟨false,121159711715⟩⟩,
        ⟨⟨true,12124378598⟩,⟨true,12080964386⟩⟩, ⟨⟨false,1238792470⟩,⟨false,1244253258⟩⟩,
        ⟨⟨true,129866104⟩,⟨true,129190600⟩⟩, ⟨⟨false,13651495⟩,⟨false,13734511⟩⟩,
        ⟨⟨true,1467728⟩,⟨true,1457227⟩⟩, ⟨⟨false,156704⟩,⟨false,158415⟩⟩,
        ⟨⟨true,17424⟩,⟨true,16753⟩⟩, ⟨⟨false,1645⟩,⟨false,2202⟩⟩, ⟨⟨true,497⟩,⟨false,44⟩⟩], [
        ⟨⟨false,14219670249264⟩,⟨false,14233578563622⟩⟩,
        ⟨⟨true,1257694393856⟩,⟨true,1255261119412⟩⟩,
        ⟨⟨false,121446791353⟩,⟨false,121782617276⟩⟩,
        ⟨⟨true,12189398038⟩,⟨true,12145839298⟩⟩, ⟨⟨false,1245648156⟩,⟨false,1251129986⟩⟩,
        ⟨⟨true,130600921⟩,⟨true,129922542⟩⟩, ⟨⟨false,13730296⟩,⟨false,13813693⟩⟩,
        ⟨⟨true,1476324⟩,⟨true,1465770⟩⟩, ⟨⟨false,157637⟩,⟨false,159352⟩⟩,
        ⟨⟨true,17527⟩,⟨true,16856⟩⟩, ⟨⟨false,1659⟩,⟨false,2214⟩⟩, ⟨⟨true,497⟩,⟨false,41⟩⟩,
        ⟨⟨true,167⟩,⟨false,367⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,14240995247557⟩,⟨false,14254917344832⟩⟩, [
        ⟨⟨false,14180305357644⟩,⟨false,14194249498734⟩⟩,
        ⟨⟨true,1250551481146⟩,⟨true,1248119458740⟩⟩,
        ⟨⟨false,120879276400⟩,⟨false,121214410640⟩⟩,
        ⟨⟨true,12121589090⟩,⟨true,12078162784⟩⟩, ⟨⟨false,1238936179⟩,⟨false,1244397799⟩⟩,
        ⟨⟨true,129858670⟩,⟨true,129183067⟩⟩, ⟨⟨false,13651861⟩,⟨false,13734927⟩⟩,
        ⟨⟨true,1467732⟩,⟨true,1457183⟩⟩, ⟨⟨false,156688⟩,⟨false,158447⟩⟩,
        ⟨⟨true,17440⟩,⟨true,16721⟩⟩, ⟨⟨false,1629⟩,⟨false,2234⟩⟩, ⟨⟨true,513⟩,⟨false,76⟩⟩], [
        ⟨⟨false,14240995247557⟩,⟨false,14254917344832⟩⟩,
        ⟨⟨true,1256619231230⟩,⟨true,1254184009033⟩⟩,
        ⟨⟨false,121501393207⟩,⟨false,121837388334⟩⟩,
        ⟨⟨true,12186604784⟩,⟨true,12143033948⟩⟩, ⟨⟨false,1245792062⟩,⟨false,1251274725⟩⟩,
        ⟨⟨true,130593477⟩,⟨true,129915001⟩⟩, ⟨⟨false,13730663⟩,⟨false,13814110⟩⟩,
        ⟨⟨true,1476328⟩,⟨true,1465726⟩⟩, ⟨⟨false,157621⟩,⟨false,159384⟩⟩,
        ⟨⟨true,17543⟩,⟨true,16824⟩⟩, ⟨⟨false,1643⟩,⟨false,2246⟩⟩, ⟨⟨true,513⟩,⟨false,73⟩⟩,
        ⟨⟨true,183⟩,⟨false,399⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,14253236815976⟩,⟨false,14267168929319⟩⟩, [
        ⟨⟨false,14192520481722⟩,⟨false,14206474674177⟩⟩,
        ⟨⟨true,1249750717707⟩,⟨true,1247317285723⟩⟩,
        ⟨⟨false,120931998021⟩,⟨false,121267279716⟩⟩,
        ⟨⟨true,12118102729⟩,⟨true,12074663055⟩⟩, ⟨⟨false,1239167717⟩,⟨false,1244630488⟩⟩,
        ⟨⟨true,129843247⟩,⟨true,129167506⟩⟩, ⟨⟨false,13652871⟩,⟨false,13735994⟩⟩,
        ⟨⟨true,1467687⟩,⟨true,1457090⟩⟩, ⟨⟨false,156672⟩,⟨false,158479⟩⟩,
        ⟨⟨true,17456⟩,⟨true,16689⟩⟩, ⟨⟨false,1613⟩,⟨false,2266⟩⟩, ⟨⟨true,529⟩,⟨false,108⟩⟩], [
        ⟨⟨false,14253236815976⟩,⟨false,14267168929319⟩⟩,
        ⟨⟨true,1255816719044⟩,⟨true,1253380087847⟩⟩,
        ⟨⟨false,121554230970⟩,⟨false,121890373642⟩⟩,
        ⟨⟨true,12183110675⟩,⟨true,12139526456⟩⟩, ⟨⟨false,1246024118⟩,⟨false,1251507935⟩⟩,
        ⟨⟨true,130578021⟩,⟨true,129899407⟩⟩, ⟨⟨false,13731677⟩,⟨false,13815177⟩⟩,
        ⟨⟨true,1476283⟩,⟨true,1465632⟩⟩, ⟨⟨false,157605⟩,⟨false,159416⟩⟩,
        ⟨⟨true,17559⟩,⟨true,16792⟩⟩, ⟨⟨false,1627⟩,⟨false,2278⟩⟩, ⟨⟨true,529⟩,⟨false,105⟩⟩,
        ⟨⟨true,199⟩,⟨false,431⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,14260203170615⟩,⟨false,14274142212787⟩⟩, [
        ⟨⟨false,14199464043208⟩,⟨false,14213425184067⟩⟩,
        ⟨⟨true,1249189877512⟩,⟨true,1246755430991⟩⟩,
        ⟨⟨false,120977428792⟩,⟨false,121312831615⟩⟩,
        ⟨⟨true,12114411954⟩,⟨true,12070959092⟩⟩, ⟨⟨false,1239468420⟩,⟨false,1244932558⟩⟩,
        ⟨⟨true,129818696⟩,⟨true,129142778⟩⟩, ⟨⟨false,13654861⟩,⟨false,13738043⟩⟩,
        ⟨⟨true,1467545⟩,⟨true,1456897⟩⟩, ⟨⟨false,156661⟩,⟨false,158516⟩⟩,
        ⟨⟨true,17472⟩,⟨true,16657⟩⟩, ⟨⟨false,1597⟩,⟨false,2298⟩⟩, ⟨⟨true,545⟩,⟨false,140⟩⟩], [
        ⟨⟨false,14260203170615⟩,⟨false,14274142212787⟩⟩,
        ⟨⟨true,1255254027074⟩,⟨true,1252816381361⟩⟩,
        ⟨⟨false,121599812615⟩,⟨false,121936076556⟩⟩,
        ⟨⟨true,12179407569⟩,⟨true,12135810141⟩⟩, ⟨⟨false,1246325829⟩,⟨false,1251811015⟩⟩,
        ⟨⟨true,130553388⟩,⟨true,129874595⟩⟩, ⟨⟨false,13733673⟩,⟨false,13817235⟩⟩,
        ⟨⟨true,1476140⟩,⟨true,1465439⟩⟩, ⟨⟨false,157594⟩,⟨false,159453⟩⟩,
        ⟨⟨true,17575⟩,⟨true,16760⟩⟩, ⟨⟨false,1611⟩,⟨false,2310⟩⟩, ⟨⟨true,545⟩,⟨false,137⟩⟩,
        ⟨⟨true,215⟩,⟨false,463⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,14264133188700⟩,⟨false,14278076850865⟩⟩, [
        ⟨⟨false,14203375902987⟩,⟨false,14217341672479⟩⟩,
        ⟨⟨true,1248814084002⟩,⟨true,1246378921327⟩⟩,
        ⟨⟨false,121013604289⟩,⟨false,121349102849⟩⟩,
        ⟨⟨true,12110922394⟩,⟨true,12067457473⟩⟩, ⟨⟨false,1239805723⟩,⟨false,1245271319⟩⟩,
        ⟨⟨true,129786045⟩,⟨true,129109914⟩⟩, ⟨⟨false,13658008⟩,⟨false,13741257⟩⟩,
        ⟨⟨true,1467260⟩,⟨true,1456563⟩⟩, ⟨⟨false,156667⟩,⟨false,158570⟩⟩,
        ⟨⟨true,17488⟩,⟨true,16625⟩⟩, ⟨⟨false,1581⟩,⟨false,2330⟩⟩, ⟨⟨true,561⟩,⟨false,172⟩⟩], [
        ⟨⟨false,14264133188700⟩,⟨false,14278076850865⟩⟩,
        ⟨⟨true,1254876481909⟩,⟨true,1252438119566⟩⟩,
        ⟨⟨false,121636157436⟩,⟨false,121972517297⟩⟩,
        ⟨⟨true,12175901604⟩,⟨true,12132292088⟩⟩, ⟨⟨false,1246664722⟩,⟨false,1252151373⟩⟩,
        ⟨⟨true,130520584⟩,⟨true,129841578⟩⟩, ⟨⟨false,13736835⟩,⟨false,13820464⟩⟩,
        ⟨⟨true,1475855⟩,⟨true,1465103⟩⟩, ⟨⟨false,157600⟩,⟨false,159508⟩⟩,
        ⟨⟨true,17591⟩,⟨true,16728⟩⟩, ⟨⟨false,1595⟩,⟨false,2342⟩⟩, ⟨⟨true,561⟩,⟨false,169⟩⟩,
        ⟨⟨true,231⟩,⟨false,495⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,14266331068675⟩,⟨false,14280277722287⟩⟩, [
        ⟨⟨false,14205560137927⟩,⟨false,14219528900832⟩⟩,
        ⟨⟨true,1248570681391⟩,⟨true,1246135024219⟩⟩,
        ⟨⟨false,121040770313⟩,⟨false,121376342384⟩⟩,
        ⟨⟨true,12107885725⟩,⟨true,12064410408⟩⟩, ⟨⟨false,1240145683⟩,⟨false,1245612720⟩⟩,
        ⟨⟨true,129747944⟩,⟨true,129071583⟩⟩, ⟨⟨false,13662267⟩,⟨false,13745586⟩⟩,
        ⟨⟨true,1466803⟩,⟨true,1456054⟩⟩, ⟨⟨false,156697⟩,⟨false,158649⟩⟩,
        ⟨⟨true,17504⟩,⟨true,16593⟩⟩, ⟨⟨false,1565⟩,⟨false,2362⟩⟩, ⟨⟨true,577⟩,⟨false,204⟩⟩], [
        ⟨⟨false,14266331068675⟩,⟨false,14280277722287⟩⟩,
        ⟨⟨true,1254631553989⟩,⟨true,1252192696328⟩⟩,
        ⟨⟨false,121663494229⟩,⟨false,121999927816⟩⟩,
        ⟨⟨true,12172845784⟩,⟨true,12129225832⟩⟩, ⟨⟨false,1247006834⟩,⟨false,1252494933⟩⟩,
        ⟨⟨true,130482242⟩,⟨true,129803005⟩⟩, ⟨⟨false,13741118⟩,⟨false,13824821⟩⟩,
        ⟨⟨true,1475395⟩,⟨true,1464592⟩⟩, ⟨⟨false,157631⟩,⟨false,159587⟩⟩,
        ⟨⟨true,17607⟩,⟨true,16696⟩⟩, ⟨⟨false,1579⟩,⟨false,2374⟩⟩, ⟨⟨true,577⟩,⟨false,201⟩⟩,
        ⟨⟨true,247⟩,⟨false,527⟩⟩, ⟨⟨true,385⟩,⟨false,383⟩⟩, ⟨⟨true,256⟩,⟨false,512⟩⟩]⟩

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
        (hz : (⟨⟨true,49085340526⟩,⟨true,39268272421⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,49085340526⟩,⟨true,39268272421⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z53B1
