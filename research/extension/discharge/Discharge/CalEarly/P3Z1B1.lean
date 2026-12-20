import Discharge.CalEarly.P3Z1D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z1B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z1D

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

private def midA : Iv := ⟨⟨false,22340776139073⟩,⟨false,22342816477579⟩⟩
private def halfA : Iv := ⟨⟨false,4004454164624⟩,⟨false,4004517671428⟩⟩
private def midB : Iv := ⟨⟨false,30558642766056⟩,⟨false,30559694688712⟩⟩
private def halfB : Iv := ⟨⟨false,4212360539704⟩,⟨false,4213412462360⟩⟩
private def midDiff : Iv := ⟨⟨true,8217866626986⟩,⟨true,8216878211130⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4131841753985⟩,⟨true,4131789636682⟩⟩,
    ⟨⟨false,131893290148⟩,⟨false,131894223050⟩⟩, ⟨⟨false,1164418471⟩,⟨false,1164509456⟩⟩,
    ⟨⟨true,13633201⟩,⟨true,13633061⟩⟩, ⟨⟨true,1033273⟩,⟨true,1033180⟩⟩,
    ⟨⟨false,11016⟩,⟨false,11020⟩⟩, ⟨⟨false,1329⟩,⟨false,1333⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4131785355944⟩,⟨false,4131846070822⟩⟩,
    ⟨⟨false,134159896585⟩,⟨false,134195944275⟩⟩, ⟨⟨false,1499532536⟩,⟨false,1500208794⟩⟩,
    ⟨⟨true,13262986⟩,⟨true,13249827⟩⟩, ⟨⟨true,1390572⟩,⟨true,1389253⟩⟩,
    ⟨⟨false,6665⟩,⟨false,6689⟩⟩, ⟨⟨false,2214⟩,⟨false,2223⟩⟩, ⟨⟨false,20⟩,⟨false,25⟩⟩,
    ⟨⟨true,6⟩,⟨true,3⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1752237591492⟩,⟨false,1752810609104⟩⟩, [
        ⟨⟨false,1741254621407⟩,⟨false,1741832794064⟩⟩,
        ⟨⟨true,195198422964⟩,⟨true,195044434957⟩⟩,
        ⟨⟨false,21877717026⟩,⟨false,21905220831⟩⟩, ⟨⟨true,2461589303⟩,⟨true,2457325535⟩⟩,
        ⟨⟨false,276382036⟩,⟨false,276996589⟩⟩, ⟨⟨true,31211712⟩,⟨true,31126947⟩⟩,
        ⟨⟨false,3510213⟩,⟨false,3521592⟩⟩, ⟨⟨true,397871⟩,⟨true,396350⟩⟩,
        ⟨⟨false,44798⟩,⟨false,45022⟩⟩, ⟨⟨true,5119⟩,⟨true,5051⟩⟩,
        ⟨⟨false,548⟩,⟨false,605⟩⟩, ⟨⟨true,91⟩,⟨true,40⟩⟩], [
        ⟨⟨false,1752237591492⟩,⟨false,1752810609104⟩⟩,
        ⟨⟨true,196432061243⟩,⟨true,196278062224⟩⟩,
        ⟨⟨false,22016467533⟩,⟨false,22044040347⟩⟩, ⟨⟨true,2477231484⟩,⟨true,2472952151⟩⟩,
        ⟨⟨false,278144283⟩,⟨false,278761495⟩⟩, ⟨⟨true,31411105⟩,⟨true,31325935⟩⟩,
        ⟨⟨false,3532714⟩,⟨false,3544146⟩⟩, ⟨⟨true,400426⟩,⟨true,398896⟩⟩,
        ⟨⟨false,45087⟩,⟨false,45313⟩⟩, ⟨⟨true,5156⟩,⟨true,5082⟩⟩,
        ⟨⟨false,557⟩,⟨false,605⟩⟩, ⟨⟨true,91⟩,⟨true,41⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3035147569076⟩,⟨false,3036091447234⟩⟩, [
        ⟨⟨false,3018063602563⟩,⟨false,3019016414334⟩⟩,
        ⟨⟨true,319793306117⟩,⟨true,319537425065⟩⟩,
        ⟨⟨false,34038433433⟩,⟨false,34082437510⟩⟩, ⟨⟨true,3653897883⟩,⟨true,3647362660⟩⟩,
        ⟨⟨false,393046638⟩,⟨false,393949869⟩⟩, ⟨⟨true,42704051⟩,⟨true,42584271⟩⟩,
        ⟨⟨false,4637346⟩,⟨false,4652869⟩⟩, ⟨⟨true,509437⟩,⟨true,507408⟩⟩,
        ⟨⟨false,55740⟩,⟨false,56062⟩⟩, ⟨⟨true,6233⟩,⟨true,6112⟩⟩,
        ⟨⟨false,630⟩,⟨false,738⟩⟩, ⟨⟨true,127⟩,⟨true,27⟩⟩], [
        ⟨⟨false,3035147569076⟩,⟨false,3036091447234⟩⟩,
        ⟨⟨true,321623947380⟩,⟨true,321368095102⟩⟩,
        ⟨⟨false,34235715142⟩,⟨false,34279817451⟩⟩, ⟨⟨true,3675294507⟩,⟨true,3668737527⟩⟩,
        ⟨⟨false,395374391⟩,⟨false,396281224⟩⟩, ⟨⟨true,42959298⟩,⟨true,42838988⟩⟩,
        ⟨⟨false,4665348⟩,⟨false,4680938⟩⟩, ⟨⟨true,512536⟩,⟨true,510500⟩⟩,
        ⟨⟨false,56086⟩,⟨false,56405⟩⟩, ⟨⟨true,6275⟩,⟨true,6148⟩⟩,
        ⟨⟨false,640⟩,⟨false,739⟩⟩, ⟨⟨true,127⟩,⟨true,28⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,3966687262892⟩,⟨false,3967865126473⟩⟩, [
        ⟨⟨false,3946394095162⟩,⟨false,3947583486830⟩⟩,
        ⟨⟨true,396840864139⟩,⟨true,396517869122⟩⟩,
        ⟨⟨false,40438249693⟩,⟨false,40491897946⟩⟩, ⟨⟨true,4188445222⟩,⟨true,4180757654⟩⟩,
        ⟨⟨false,437612939⟩,⟨false,438642426⟩⟩, ⟨⟨true,46449891⟩,⟨true,46316933⟩⟩,
        ⟨⟨false,4950706⟩,⟨false,4967589⟩⟩, ⟨⟨true,535955⟩,⟨true,533763⟩⟩,
        ⟨⟨false,57939⟩,⟨false,58323⟩⟩, ⟨⟨true,6445⟩,⟨true,6275⟩⟩,
        ⟨⟨false,621⟩,⟨false,778⟩⟩, ⟨⟨true,159⟩,⟨true,11⟩⟩], [
        ⟨⟨false,3966687262892⟩,⟨false,3967865126473⟩⟩,
        ⟨⟨true,398938938346⟩,⟨true,398616013050⟩⟩,
        ⟨⟨false,40657879589⟩,⟨false,40711637696⟩⟩, ⟨⟨true,4211715909⟩,⟨true,4204004317⟩⟩,
        ⟨⟨false,440097841⟩,⟨false,441131229⟩⟩, ⟨⟨true,46718396⟩,⟨true,46584873⟩⟩,
        ⟨⟨false,4979823⟩,⟨false,4996777⟩⟩, ⟨⟨true,539146⟩,⟨true,536950⟩⟩,
        ⟨⟨false,58293⟩,⟨false,58673⟩⟩, ⟨⟨true,6489⟩,⟨true,6311⟩⟩,
        ⟨⟨false,631⟩,⟨false,779⟩⟩, ⟨⟨true,159⟩,⟨true,12⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4637511183120⟩,⟨false,4638832154653⟩⟩, [
        ⟨⟨false,4615648162145⟩,⟨false,4616982329074⟩⟩,
        ⟨⟨true,442578293818⟩,⟨true,442211165408⟩⟩,
        ⟨⟨false,43569835068⟩,⟨false,43628936528⟩⟩, ⟨⟨true,4404417815⟩,⟨true,4396182387⟩⟩,
        ⟨⟨false,452486292⟩,⟨false,453565950⟩⟩, ⟨⟨true,47484800⟩,⟨true,47347449⟩⟩,
        ⟨⟨false,5022339⟩,⟨false,5039618⟩⟩, ⟨⟨true,541007⟩,⟨true,538739⟩⟩,
        ⟨⟨false,58264⟩,⟨false,58698⟩⟩, ⟨⟨true,6494⟩,⟨true,6275⟩⟩,
        ⟨⟨false,605⟩,⟨false,810⟩⟩, ⟨⟨true,191⟩,⟨false,5⟩⟩], [
        ⟨⟨false,4637511183120⟩,⟨false,4638832154653⟩⟩,
        ⟨⟨true,444784332664⟩,⟨true,444417301615⟩⟩,
        ⟨⟨false,43796921016⟩,⟨false,43856136623⟩⟩, ⟨⟨true,4428205852⟩,⟨true,4419945660⟩⟩,
        ⟨⟨false,455007113⟩,⟨false,456090756⟩⟩, ⟨⟨true,47755819⟩,⟨true,47617893⟩⟩,
        ⟨⟨false,5051631⟩,⟨false,5068983⟩⟩, ⟨⟨true,544208⟩,⟨true,541938⟩⟩,
        ⟨⟨false,58620⟩,⟨false,59049⟩⟩, ⟨⟨true,6538⟩,⟨true,6311⟩⟩,
        ⟨⟨false,615⟩,⟨false,811⟩⟩, ⟨⟨true,191⟩,⟨false,4⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5116601845971⟩,⟨false,5118006911633⟩⟩, [
        ⟨⟨false,5094046669662⟩,⟨false,5095465920287⟩⟩,
        ⟨⟨true,468229351507⟩,⟨true,467833178845⟩⟩,
        ⟨⟨false,44950662866⟩,⟨false,45012704421⟩⟩, ⟨⟨true,4479522223⟩,⟨true,4471049812⟩⟩,
        ⟨⟨false,456569302⟩,⟨false,457666311⟩⟩, ⟨⟨true,47709941⟩,⟨true,47571359⟩⟩,
        ⟨⟨false,5034670⟩,⟨false,5052062⟩⟩, ⟨⟨true,541718⟩,⟨true,539400⟩⟩,
        ⟨⟨false,58278⟩,⟨false,58760⟩⟩, ⟨⟨true,6526⟩,⟨true,6259⟩⟩,
        ⟨⟨false,589⟩,⟨false,842⟩⟩, ⟨⟨true,223⟩,⟨false,21⟩⟩], [
        ⟨⟨false,5116601845971⟩,⟨false,5118006911633⟩⟩,
        ⟨⟨true,470472904182⟩,⟨true,470076843232⟩⟩,
        ⟨⟨false,45179795486⟩,⟨false,45241952620⟩⟩, ⟨⟨true,4503422712⟩,⟨true,4494925331⟩⟩,
        ⟨⟨false,459096309⟩,⟨false,460197324⟩⟩, ⟨⟨true,47981303⟩,⟨true,47842145⟩⟩,
        ⟨⟨false,5063980⟩,⟨false,5081447⟩⟩, ⟨⟨true,544922⟩,⟨true,542600⟩⟩,
        ⟨⟨false,58634⟩,⟨false,59111⟩⟩, ⟨⟨true,6570⟩,⟨true,6295⟩⟩,
        ⟨⟨false,599⟩,⟨false,843⟩⟩, ⟨⟨true,223⟩,⟨false,20⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5455937008563⟩,⟨false,5457388825131⟩⟩, [
        ⟨⟨false,5433123165344⟩,⟨false,5434589692502⟩⟩,
        ⟨⟨true,481395457582⟩,⟨true,480980093505⟩⟩,
        ⟨⟨false,45466530577⟩,⟨false,45530041310⟩⟩, ⟨⟨true,4500083741⟩,⟨true,4491523186⟩⟩,
        ⟨⟨false,457390543⟩,⟨false,458492373⟩⟩, ⟨⟨true,47743475⟩,⟨true,47604613⟩⟩,
        ⟨⟨false,5036007⟩,⟨false,5053458⟩⟩, ⟨⟨true,541798⟩,⟨true,539431⟩⟩,
        ⟨⟨false,58262⟩,⟨false,58792⟩⟩, ⟨⟨true,6558⟩,⟨true,6243⟩⟩,
        ⟨⟨false,573⟩,⟨false,874⟩⟩, ⟨⟨true,255⟩,⟨false,37⟩⟩], [
        ⟨⟨false,5455937008563⟩,⟨false,5457388825131⟩⟩,
        ⟨⟨true,483649270361⟩,⟨true,483234023550⟩⟩,
        ⟨⟨false,45696074983⟩,⟨false,45759701713⟩⟩, ⟨⟨true,4524000958⟩,⟨true,4515415388⟩⟩,
        ⟨⟨false,459918233⟩,⟨false,461024070⟩⟩, ⟨⟨true,48014866⟩,⟨true,47875429⟩⟩,
        ⟨⟨false,5065317⟩,⟨false,5082844⟩⟩, ⟨⟨true,545002⟩,⟨true,542631⟩⟩,
        ⟨⟨false,58618⟩,⟨false,59143⟩⟩, ⟨⟨true,6602⟩,⟨true,6279⟩⟩,
        ⟨⟨false,583⟩,⟨false,875⟩⟩, ⟨⟨true,255⟩,⟨false,36⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5694301748186⟩,⟨false,5695777416032⟩⟩, [
        ⟨⟨false,5671417277424⟩,⟨false,5672907884804⟩⟩,
        ⟨⟨true,487108198838⟩,⟨true,486680059138⟩⟩,
        ⟨⟨false,45607216330⟩,⟨false,45671361231⟩⟩, ⟨⟨true,4503678977⟩,⟨true,4495093763⟩⟩,
        ⟨⟨false,457483363⟩,⟨false,458586100⟩⟩, ⟨⟨true,47745990⟩,⟨true,47607058⟩⟩,
        ⟨⟨false,5036049⟩,⟨false,5053549⟩⟩, ⟨⟨true,541830⟩,⟨true,539415⟩⟩,
        ⟨⟨false,58246⟩,⟨false,58824⟩⟩, ⟨⟨true,6590⟩,⟨true,6227⟩⟩,
        ⟨⟨false,557⟩,⟨false,906⟩⟩, ⟨⟨true,287⟩,⟨false,53⟩⟩], [
        ⟨⟨false,5694301748186⟩,⟨false,5695777416032⟩⟩,
        ⟨⟨true,489363802751⟩,⟨true,488935781562⟩⟩,
        ⟨⟨false,45836807340⟩,⟨false,45901068321⟩⟩, ⟨⟨true,4527597437⟩,⟨true,4518987204⟩⟩,
        ⟨⟨false,460011086⟩,⟨false,461117831⟩⟩, ⟨⟨true,48017381⟩,⟨true,47877874⟩⟩,
        ⟨⟨false,5065359⟩,⟨false,5082935⟩⟩, ⟨⟨true,545034⟩,⟨true,542615⟩⟩,
        ⟨⟨false,58602⟩,⟨false,59175⟩⟩, ⟨⟨true,6634⟩,⟨true,6263⟩⟩,
        ⟨⟨false,567⟩,⟨false,907⟩⟩, ⟨⟨true,287⟩,⟨false,52⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,5860358733677⟩,⟨false,5861844763270⟩⟩, [
        ⟨⟨false,5837465939504⟩,⟨false,5838966962624⟩⟩,
        ⟨⟨true,488611210733⟩,⟨true,488174476641⟩⟩,
        ⟨⟨false,45623718717⟩,⟨false,45688043221⟩⟩, ⟨⟨true,4503884025⟩,⟨true,4495295501⟩⟩,
        ⟨⟨false,457485959⟩,⟨false,458588789⟩⟩, ⟨⟨true,47746053⟩,⟨true,47607073⟩⟩,
        ⟨⟨false,5036033⟩,⟨false,5053581⟩⟩, ⟨⟨true,541862⟩,⟨true,539399⟩⟩,
        ⟨⟨false,58230⟩,⟨false,58856⟩⟩, ⟨⟨true,6622⟩,⟨true,6211⟩⟩,
        ⟨⟨false,541⟩,⟨false,938⟩⟩, ⟨⟨true,319⟩,⟨false,69⟩⟩], [
        ⟨⟨false,5860358733677⟩,⟨false,5861844763270⟩⟩,
        ⟨⟨true,490866916354⟩,⟨true,490430300752⟩⟩,
        ⟨⟨false,45853311043⟩,⟨false,45917751639⟩⟩, ⟨⟨true,4527802502⟩,⟨true,4519188959⟩⟩,
        ⟨⟨false,460013682⟩,⟨false,461120520⟩⟩, ⟨⟨true,48017444⟩,⟨true,47877889⟩⟩,
        ⟨⟨false,5065343⟩,⟨false,5082967⟩⟩, ⟨⟨true,545066⟩,⟨true,542599⟩⟩,
        ⟨⟨false,58586⟩,⟨false,59207⟩⟩, ⟨⟨true,6666⟩,⟨true,6247⟩⟩,
        ⟨⟨false,551⟩,⟨false,939⟩⟩, ⟨⟨true,319⟩,⟨false,68⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,5975085878956⟩,⟨false,5976579025360⟩⟩, [
        ⟨⟨false,5952189964494⟩,⟨false,5953698131761⟩⟩,
        ⟨⟨true,487930235390⟩,⟨true,487487633274⟩⟩,
        ⟨⟨false,45629892243⟩,⟨false,45694295865⟩⟩, ⟨⟨true,4503820905⟩,⟨true,4495231179⟩⟩,
        ⟨⟨false,457486631⟩,⟨false,458589524⟩⟩, ⟨⟨true,47746066⟩,⟨true,47607038⟩⟩,
        ⟨⟨false,5036017⟩,⟨false,5053613⟩⟩, ⟨⟨true,541879⟩,⟨true,539368⟩⟩,
        ⟨⟨false,58214⟩,⟨false,58888⟩⟩, ⟨⟨true,6639⟩,⟨true,6180⟩⟩,
        ⟨⟨false,525⟩,⟨false,970⟩⟩, ⟨⟨true,336⟩,⟨false,100⟩⟩], [
        ⟨⟨false,5975085878956⟩,⟨false,5976579025360⟩⟩,
        ⟨⟨true,490185909014⟩,⟨true,489743425664⟩⟩,
        ⟨⟨false,45859484919⟩,⟨false,45924004634⟩⟩, ⟨⟨true,4527739379⟩,⟨true,4519124632⟩⟩,
        ⟨⟨false,460014354⟩,⟨false,461121255⟩⟩, ⟨⟨true,48017457⟩,⟨true,47877854⟩⟩,
        ⟨⟨false,5065327⟩,⟨false,5082999⟩⟩, ⟨⟨true,545083⟩,⟨true,542568⟩⟩,
        ⟨⟨false,58570⟩,⟨false,59239⟩⟩, ⟨⟨true,6683⟩,⟨true,6216⟩⟩,
        ⟨⟨false,535⟩,⟨false,971⟩⟩, ⟨⟨true,336⟩,⟨false,99⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6053694111264⟩,⟨false,6055195433049⟩⟩, [
        ⟨⟨false,6030780064881⟩,⟨false,6032296485013⟩⟩,
        ⟨⟨true,486280704958⟩,⟨true,485834030727⟩⟩,
        ⟨⟨false,45665992647⟩,⟨false,45730558501⟩⟩, ⟨⟨true,4503000545⟩,⟨true,4494405147⟩⟩,
        ⟨⟨false,457505887⟩,⟨false,458608986⟩⟩, ⟨⟨true,47745624⟩,⟨true,47606544⟩⟩,
        ⟨⟨false,5036007⟩,⟨false,5053651⟩⟩, ⟨⟨true,541895⟩,⟨true,539336⟩⟩,
        ⟨⟨false,58198⟩,⟨false,58920⟩⟩, ⟨⟨true,6655⟩,⟨true,6148⟩⟩,
        ⟨⟨false,509⟩,⟨false,1002⟩⟩, ⟨⟨true,352⟩,⟨false,132⟩⟩], [
        ⟨⟨false,6053694111264⟩,⟨false,6055195433049⟩⟩,
        ⟨⟨true,488535966411⟩,⟨true,488089411980⟩⟩,
        ⟨⟨false,45895595005⟩,⟨false,45960276950⟩⟩, ⟨⟨true,4526918783⟩,⟨true,4518298365⟩⟩,
        ⟨⟨false,460033615⟩,⟨false,461140722⟩⟩, ⟨⟨true,48017015⟩,⟨true,47877360⟩⟩,
        ⟨⟨false,5065317⟩,⟨false,5083037⟩⟩, ⟨⟨true,545099⟩,⟨true,542536⟩⟩,
        ⟨⟨false,58554⟩,⟨false,59271⟩⟩, ⟨⟨true,6699⟩,⟨true,6184⟩⟩,
        ⟨⟨false,519⟩,⟨false,1003⟩⟩, ⟨⟨true,352⟩,⟨false,131⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6107110165378⟩,⟨false,6108619300946⟩⟩, [
        ⟨⟨false,6084160708699⟩,⟨false,6085685033182⟩⟩,
        ⟨⟨true,484353247445⟩,⟨true,483903709437⟩⟩,
        ⟨⟨false,45736600113⟩,⟨false,45801361579⟩⟩, ⟨⟨true,4500377515⟩,⟨true,4491771449⟩⟩,
        ⟨⟨false,457604617⟩,⟨false,458708306⟩⟩, ⟨⟨true,47741881⟩,⟨true,47602731⟩⟩,
        ⟨⟨false,5036128⟩,⟨false,5053821⟩⟩, ⟨⟨true,541911⟩,⟨true,539304⟩⟩,
        ⟨⟨false,58182⟩,⟨false,58952⟩⟩, ⟨⟨true,6671⟩,⟨true,6116⟩⟩,
        ⟨⟨false,493⟩,⟨false,1034⟩⟩, ⟨⟨true,368⟩,⟨false,164⟩⟩], [
        ⟨⟨false,6107110165378⟩,⟨false,6108619300946⟩⟩,
        ⟨⟨true,486607193411⟩,⟨true,486157776870⟩⟩,
        ⟨⟨false,45966252008⟩,⟨false,46031129556⟩⟩, ⟨⟨true,4524293863⟩,⟨true,4515662775⟩⟩,
        ⟨⟨false,460132421⟩,⟨false,461240115⟩⟩, ⟨⟨true,48013271⟩,⟨true,47873543⟩⟩,
        ⟨⟨false,5065438⟩,⟨false,5083207⟩⟩, ⟨⟨true,545115⟩,⟨true,542504⟩⟩,
        ⟨⟨false,58538⟩,⟨false,59303⟩⟩, ⟨⟨true,6715⟩,⟨true,6152⟩⟩,
        ⟨⟨false,503⟩,⟨false,1035⟩⟩, ⟨⟨true,368⟩,⟨false,163⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6143108093479⟩,⟨false,6144624028075⟩⟩, [
        ⟨⟨false,6120110882435⟩,⟨false,6121642089890⟩⟩,
        ⟨⟨true,482509313027⟩,⟨true,482057737816⟩⟩,
        ⟨⟨false,45831862236⟩,⟨false,45896818867⟩⟩, ⟨⟨true,4495420574⟩,⟨true,4486799948⟩⟩,
        ⟨⟨false,457864347⟩,⟨false,458969073⟩⟩, ⟨⟨true,47728197⟩,⟨true,47588939⟩⟩,
        ⟨⟨false,5036832⟩,⟨false,5054577⟩⟩, ⟨⟨true,541896⟩,⟨true,539241⟩⟩,
        ⟨⟨false,58166⟩,⟨false,58984⟩⟩, ⟨⟨true,6687⟩,⟨true,6084⟩⟩,
        ⟨⟨false,477⟩,⟨false,1066⟩⟩, ⟨⟨true,384⟩,⟨false,196⟩⟩], [
        ⟨⟨false,6143108093479⟩,⟨false,6144624028075⟩⟩,
        ⟨⟨true,484760774207⟩,⟨true,484309322385⟩⟩,
        ⟨⟨false,46061644343⟩,⟨false,46126717062⟩⟩, ⟨⟨true,4519330054⟩,⟨true,4510684397⟩⟩,
        ⟨⟨false,460392513⟩,⟨false,461501249⟩⟩, ⟨⟨true,47999571⟩,⟨true,47859731⟩⟩,
        ⟨⟨false,5066144⟩,⟨false,5083964⟩⟩, ⟨⟨true,545100⟩,⟨true,542441⟩⟩,
        ⟨⟨false,58522⟩,⟨false,59335⟩⟩, ⟨⟨true,6731⟩,⟨true,6120⟩⟩,
        ⟨⟨false,487⟩,⟨false,1067⟩⟩, ⟨⟨true,384⟩,⟨false,195⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6167167512483⟩,⟨false,6168689023442⟩⟩, [
        ⟨⟨false,6144116790594⟩,⟨false,6145653643350⟩⟩,
        ⟨⟨true,480911981347⟩,⟨true,480458944425⟩⟩,
        ⟨⟨false,45938605447⟩,⟨false,46003739188⟩⟩, ⟨⟨true,4488256366⟩,⟨true,4479618762⟩⟩,
        ⟨⟨false,458347232⟩,⟨false,459453472⟩⟩, ⟨⟨true,47695533⟩,⟨true,47556104⟩⟩,
        ⟨⟨false,5039031⟩,⟨false,5056833⟩⟩, ⟨⟨true,541769⟩,⟨true,539065⟩⟩,
        ⟨⟨false,58152⟩,⟨false,59018⟩⟩, ⟨⟨true,6703⟩,⟨true,6052⟩⟩,
        ⟨⟨false,461⟩,⟨false,1098⟩⟩, ⟨⟨true,400⟩,⟨false,228⟩⟩], [
        ⟨⟨false,6167167512483⟩,⟨false,6168689023442⟩⟩,
        ⟨⟨true,483159851173⟩,⟨true,482706939463⟩⟩,
        ⟨⟨false,46168629632⟩,⟨false,46233879504⟩⟩, ⟨⟨true,4512149459⟩,⟨true,4503486811⟩⟩,
        ⟨⟨false,460876513⟩,⟨false,461986764⟩⟩, ⟨⟨true,47966831⟩,⟨true,47826821⟩⟩,
        ⟨⟨false,5068347⟩,⟨false,5086225⟩⟩, ⟨⟨true,544973⟩,⟨true,542265⟩⟩,
        ⟨⟨false,58508⟩,⟨false,59369⟩⟩, ⟨⟨true,6747⟩,⟨true,6088⟩⟩,
        ⟨⟨false,471⟩,⟨false,1099⟩⟩, ⟨⟨true,400⟩,⟨false,227⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6183115088961⟩,⟨false,6184640985308⟩⟩, [
        ⟨⟨false,6160010819605⟩,⟨false,6161552109768⟩⟩,
        ⟨⟨true,479611056375⟩,⟨true,479156956350⟩⟩,
        ⟨⟨false,46045390443⟩,⟨false,46110676285⟩⟩, ⟨⟨true,4479465633⟩,⟨true,4470810297⟩⟩,
        ⟨⟨false,459072979⟩,⟨false,460181122⟩⟩, ⟨⟨true,47635465⟩,⟨true,47495800⟩⟩,
        ⟨⟨false,5043997⟩,⟨false,5061865⟩⟩, ⟨⟨true,541377⟩,⟨true,538624⟩⟩,
        ⟨⟨false,58163⟩,⟨false,59077⟩⟩, ⟨⟨true,6719⟩,⟨true,6020⟩⟩,
        ⟨⟨false,445⟩,⟨false,1130⟩⟩, ⟨⟨true,416⟩,⟨false,260⟩⟩], [
        ⟨⟨false,6183115088961⟩,⟨false,6184640985308⟩⟩,
        ⟨⟨true,481854518035⟩,⟨true,481400544894⟩⟩,
        ⟨⟨false,46275778564⟩,⟨false,46341180614⟩⟩, ⟨⟨true,4503328593⟩,⟨true,4494648188⟩⟩,
        ⟨⟨false,461604762⟩,⟨false,462716919⟩⟩, ⟨⟨true,47906556⟩,⟨true,47766307⟩⟩,
        ⟨⟨false,5073330⟩,⟨false,5091275⟩⟩, ⟨⟨true,544580⟩,⟨true,541823⟩⟩,
        ⟨⟨false,58519⟩,⟨false,59429⟩⟩, ⟨⟨true,6763⟩,⟨true,6056⟩⟩,
        ⟨⟨false,455⟩,⟨false,1131⟩⟩, ⟨⟨true,416⟩,⟨false,259⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6193598586028⟩,⟨false,6195127821499⟩⟩, [
        ⟨⟨false,6170444735845⟩,⟨false,6171989401753⟩⟩,
        ⟨⟨true,478596643571⟩,⟨true,478141755960⟩⟩,
        ⟨⟨false,46144215927⟩,⟨false,46209627718⟩⟩, ⟨⟨true,4469818058⟩,⟨true,4461145525⟩⟩,
        ⟨⟨false,460016743⟩,⟨false,461127046⟩⟩, ⟨⟨true,47542972⟩,⟨true,47403008⟩⟩,
        ⟨⟨false,5053063⟩,⟨false,5071005⟩⟩, ⟨⟨true,540506⟩,⟨true,537701⟩⟩,
        ⟨⟨false,58227⟩,⟨false,59190⟩⟩, ⟨⟨true,6735⟩,⟨true,5988⟩⟩,
        ⟨⟨false,429⟩,⟨false,1162⟩⟩, ⟨⟨true,432⟩,⟨false,292⟩⟩], [
        ⟨⟨false,6193598586028⟩,⟨false,6195127821499⟩⟩,
        ⟨⟨true,480835264927⟩,⟨true,480380505433⟩⟩,
        ⟨⟨false,46375077543⟩,⟨false,46440605675⟩⟩, ⟨⟨true,4493634601⟩,⟨true,4484936966⟩⟩,
        ⟨⟨false,462553086⟩,⟨false,463667408⟩⟩, ⟨⟨true,47813616⟩,⟨true,47673065⟩⟩,
        ⟨⟨false,5082438⟩,⟨false,5100460⟩⟩, ⟨⟨true,543705⟩,⟨true,540897⟩⟩,
        ⟨⟨false,58584⟩,⟨false,59542⟩⟩, ⟨⟨true,6779⟩,⟨true,6024⟩⟩,
        ⟨⟨false,439⟩,⟨false,1163⟩⟩, ⟨⟨true,432⟩,⟨false,291⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6200433288098⟩,⟨false,6201965000121⟩⟩, [
        ⟨⟨false,6177236099124⟩,⟨false,6178783265669⟩⟩,
        ⟨⟨true,477831549019⟩,⟨true,477376080362⟩⟩,
        ⟨⟨false,46230541799⟩,⟨false,46296055058⟩⟩, ⟨⟨true,4460062898⟩,⟨true,4451374552⟩⟩,
        ⟨⟨false,461120813⟩,⟨false,462233422⟩⟩, ⟨⟨true,47417839⟩,⟨true,47277521⟩⟩,
        ⟨⟨false,5067248⟩,⟨false,5085279⟩⟩, ⟨⟨true,538913⟩,⟨true,536056⟩⟩,
        ⟨⟨false,58388⟩,⟨false,59400⟩⟩, ⟨⟨true,6738⟩,⟨true,5943⟩⟩,
        ⟨⟨false,413⟩,⟨false,1194⟩⟩, ⟨⟨true,448⟩,⟨false,324⟩⟩], [
        ⟨⟨false,6200433288098⟩,⟨false,6201965000121⟩⟩,
        ⟨⟨true,480065272797⟩,⟨true,479609932955⟩⟩,
        ⟨⟨false,46461957719⟩,⟨false,46527587499⟩⟩, ⟨⟨true,4483816607⟩,⟨true,4475103113⟩⟩,
        ⟨⟨false,463664288⟩,⟨false,464780928⟩⟩, ⟨⟨true,47687672⟩,⟨true,47546767⟩⟩,
        ⟨⟨false,5096717⟩,⟨false,5114826⟩⟩, ⟨⟨true,542104⟩,⟨true,539241⟩⟩,
        ⟨⟨false,58746⟩,⟨false,59752⟩⟩, ⟨⟨true,6782⟩,⟨true,5979⟩⟩,
        ⟨⟨false,423⟩,⟨false,1195⟩⟩, ⟨⟨true,448⟩,⟨false,323⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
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
    ⟨true, ⟨⟨false,5805285405731⟩,⟨false,5812305748197⟩⟩, [
        ⟨⟨false,5767673941904⟩,⟨false,5774702502792⟩⟩,
        ⟨⟨true,657991249168⟩,⟨true,656664045841⟩⟩,
        ⟨⟨false,74863378284⟩,⟨false,75075554413⟩⟩, ⟨⟨true,8577467247⟩,⟨true,8546206170⟩⟩,
        ⟨⟨false,976896030⟩,⟨false,981284634⟩⟩, ⟨⟨true,112408439⟩,⟨true,111811579⟩⟩,
        ⟨⟨false,12813864⟩,⟨false,12893268⟩⟩, ⟨⟨true,1480753⟩,⟨true,1470331⟩⟩,
        ⟨⟨false,168909⟩,⟨false,170287⟩⟩, ⟨⟨true,19618⟩,⟨true,19414⟩⟩,
        ⟨⟨false,2213⟩,⟨false,2287⟩⟩, ⟨⟨true,289⟩,⟨true,231⟩⟩], [
        ⟨⟨false,5805285405731⟩,⟨false,5812305748197⟩⟩,
        ⟨⟨true,662287501380⟩,⟨true,660957706893⟩⟩,
        ⟨⟨false,75354180297⟩,⟨false,75567061201⟩⟩, ⟨⟨true,8633770967⟩,⟨true,8602381865⟩⟩,
        ⟨⟨false,983333953⟩,⟨false,987742726⟩⟩, ⟨⟨true,113150128⟩,⟨true,112550315⟩⟩,
        ⟨⟨false,12898735⟩,⟨false,12978554⟩⟩, ⟨⟨true,1490570⟩,⟨true,1480097⟩⟩,
        ⟨⟨false,170031⟩,⟨false,171419⟩⟩, ⟨⟨true,19753⟩,⟨true,19542⟩⟩,
        ⟨⟨false,2226⟩,⟨false,2300⟩⟩, ⟨⟨true,290⟩,⟨true,232⟩⟩, ⟨⟨false,3⟩,⟨false,56⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,9441570051348⟩,⟨false,9452447780186⟩⟩, [
        ⟨⟨false,9386041839677⟩,⟨false,9396936495788⟩⟩,
        ⟨⟨true,1017704443179⟩,⟨true,1015678479363⟩⟩,
        ⟨⟨false,110548597283⟩,⟨false,110862042641⟩⟩,
        ⟨⟨true,12144072243⟩,⟨true,12099510446⟩⟩, ⟨⟨false,1331327960⟩,⟨false,1337369140⟩⟩,
        ⟨⟨true,148020817⟩,⟨true,147225745⟩⟩, ⟨⟨false,16358318⟩,⟨false,16460954⟩⟩,
        ⟨⟨true,1838776⟩,⟨true,1825649⟩⟩, ⟨⟨false,204574⟩,⟨false,206287⟩⟩,
        ⟨⟨true,23263⟩,⟨true,22980⟩⟩, ⟨⟨false,2549⟩,⟨false,2678⟩⟩, ⟨⟨true,353⟩,⟨true,240⟩⟩], [
        ⟨⟨false,9441570051348⟩,⟨false,9452447780186⟩⟩,
        ⟨⟨true,1023785489280⟩,⟨true,1021756188954⟩⟩,
        ⟨⟨false,111217354467⟩,⟨false,111531742206⟩⟩,
        ⟨⟨true,12218197355⟩,⟨true,12173467239⟩⟩, ⟨⟨false,1339545541⟩,⟨false,1345612606⟩⟩,
        ⟨⟨true,148941667⟩,⟨true,148142894⟩⟩, ⟨⟨false,16461107⟩,⟨false,16564246⟩⟩,
        ⟨⟨true,1850410⟩,⟨true,1837219⟩⟩, ⟨⟨false,205876⟩,⟨false,207603⟩⟩,
        ⟨⟨true,23417⟩,⟨true,23123⟩⟩, ⟨⟨false,2564⟩,⟨false,2692⟩⟩, ⟨⟨true,354⟩,⟨true,241⟩⟩,
        ⟨⟨true,13⟩,⟨false,88⟩⟩, ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,11698459026412⟩,⟨false,11711395904511⟩⟩, [
        ⟨⟨false,11634852813625⟩,⟨false,11647813064858⟩⟩,
        ⟨⟨true,1208089123070⟩,⟨true,1205702049245⟩⟩,
        ⟨⟨false,126645624515⟩,⟨false,127005758495⟩⟩,
        ⟨⟨true,13516371852⟩,⟨true,13466452868⟩⟩, ⟨⟨false,1447687223⟩,⟨false,1454305172⟩⟩,
        ⟨⟨true,158008847⟩,⟨true,157154040⟩⟩, ⟨⟨false,17207383⟩,⟨false,17316069⟩⟩,
        ⟨⟨true,1912166⟩,⟨true,1898410⟩⟩, ⟨⟨false,210803⟩,⟨false,212618⟩⟩,
        ⟨⟨true,23835⟩,⟨true,23492⟩⟩, ⟨⟨false,2570⟩,⟨false,2752⟩⟩, ⟨⟨true,385⟩,⟨true,224⟩⟩], [
        ⟨⟨false,11698459026412⟩,⟨false,11711395904511⟩⟩,
        ⟨⟨true,1214856300343⟩,⟨true,1212465739033⟩⟩,
        ⟨⟨false,127372775349⟩,⟨false,127733925056⟩⟩,
        ⟨⟨true,13595490932⟩,⟨true,13545392115⟩⟩, ⟨⟨false,1456330915⟩,⟨false,1462976186⟩⟩,
        ⟨⟨true,158966383⟩,⟨true,158107715⟩⟩, ⟨⟨false,17313308⟩,⟨false,17422518⟩⟩,
        ⟨⟨true,1924072⟩,⟨true,1910248⟩⟩, ⟨⟨false,212127⟩,⟨false,213957⟩⟩,
        ⟨⟨true,23990⟩,⟨true,23636⟩⟩, ⟨⟨false,2585⟩,⟨false,2766⟩⟩, ⟨⟨true,386⟩,⟨true,225⟩⟩,
        ⟨⟨true,29⟩,⟨false,120⟩⟩, ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,13086430509085⟩,⟨false,13100427854091⟩⟩, [
        ⟨⟨false,13019438050727⟩,⟨false,13033462790004⟩⟩,
        ⟨⟨true,1304766497424⟩,⟨true,1302195662424⟩⟩,
        ⟨⟨false,133395376717⟩,⟨false,133776204121⟩⟩,
        ⟨⟨true,13992250202⟩,⟨true,13940315664⟩⟩, ⟨⟨false,1481072282⟩,⟨false,1487872801⟩⟩,
        ⟨⟨true,160384858⟩,⟨true,159514184⟩⟩, ⟨⟨false,17374771⟩,⟨false,17484826⟩⟩,
        ⟨⟨true,1924207⟩,⟨true,1910302⟩⟩, ⟨⟨false,211630⟩,⟨false,213502⟩⟩,
        ⟨⟨true,23922⟩,⟨true,23528⟩⟩, ⟨⟨false,2554⟩,⟨false,2784⟩⟩, ⟨⟨true,417⟩,⟨true,208⟩⟩], [
        ⟨⟨false,13086430509085⟩,⟨false,13100427854091⟩⟩,
        ⟨⟨true,1311771405994⟩,⟨true,1309197083121⟩⟩,
        ⟨⟨false,134139276518⟩,⟨false,134521140014⟩⟩,
        ⟨⟨true,14072556269⟩,⟨true,14020438988⟩⟩, ⟨⟨false,1489799960⟩,⟨false,1496628113⟩⟩,
        ⟨⟨true,161348402⟩,⟨true,160473834⟩⟩, ⟨⟨false,17481123⟩,⟨false,17591706⟩⟩,
        ⟨⟨true,1936144⟩,⟨true,1922173⟩⟩, ⟨⟨false,212955⟩,⟨false,214843⟩⟩,
        ⟨⟨true,24077⟩,⟨true,23672⟩⟩, ⟨⟨false,2569⟩,⟨false,2798⟩⟩, ⟨⟨true,418⟩,⟨true,209⟩⟩,
        ⟨⟨true,45⟩,⟨false,152⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,13932232913304⟩,⟨false,13946751082246⟩⟩, [
        ⟨⟨false,13863960626856⟩,⟨false,13878508371301⟩⟩,
        ⟨⟨true,1351134996443⟩,⟨true,1348471903539⟩⟩,
        ⟨⟨false,135946527779⟩,⟨false,136336047209⟩⟩,
        ⟨⟨true,14134407058⟩,⟨true,14081784930⟩⟩, ⟨⟨false,1488961572⟩,⟨false,1495812247⟩⟩,
        ⟨⟨true,160830706⟩,⟨true,159956508⟩⟩, ⟨⟨false,17399683⟩,⟨false,17510006⟩⟩,
        ⟨⟨true,1925658⟩,⟨true,1911691⟩⟩, ⟨⟨false,211685⟩,⟨false,213610⟩⟩,
        ⟨⟨true,23954⟩,⟨true,23512⟩⟩, ⟨⟨false,2538⟩,⟨false,2816⟩⟩, ⟨⟨true,449⟩,⟨true,192⟩⟩], [
        ⟨⟨false,13932232913304⟩,⟨false,13946751082246⟩⟩,
        ⟨⟨true,1358210858282⟩,⟨true,1355544294786⟩⟩,
        ⟨⟨false,136694385400⟩,⟨false,137084945888⟩⟩,
        ⟨⟨true,14214935655⟩,⟨true,14162130162⟩⟩, ⟨⟨false,1497701754⟩,⟨false,1504580119⟩⟩,
        ⟨⟨true,161794962⟩,⟨true,160916867⟩⟩, ⟨⟨false,17506076⟩,⟨false,17616929⟩⟩,
        ⟨⟨true,1937598⟩,⟨true,1923564⟩⟩, ⟨⟨false,213010⟩,⟨false,214951⟩⟩,
        ⟨⟨true,24109⟩,⟨true,23656⟩⟩, ⟨⟨false,2553⟩,⟨false,2830⟩⟩, ⟨⟨true,450⟩,⟨true,193⟩⟩,
        ⟨⟨true,61⟩,⟨false,184⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,14442944028603⟩,⟨false,14457700998964⟩⟩, [
        ⟨⟨false,14374261075341⟩,⟨false,14389048640389⟩⟩,
        ⟨⟨true,1371497637720⟩,⟨true,1368788541440⟩⟩,
        ⟨⟨false,136764811582⟩,⟨false,137157704984⟩⟩,
        ⟨⟨true,14167929368⟩,⟨true,14115105703⟩⟩, ⟨⟨false,1490332373⟩,⟨false,1497194099⟩⟩,
        ⟨⟨true,160888231⟩,⟨true,160013423⟩⟩, ⟨⟨false,17402046⟩,⟨false,17512442⟩⟩,
        ⟨⟨true,1925785⟩,⟨true,1911768⟩⟩, ⟨⟨false,211669⟩,⟨false,213642⟩⟩,
        ⟨⟨true,23986⟩,⟨true,23496⟩⟩, ⟨⟨false,2522⟩,⟨false,2848⟩⟩, ⟨⟨true,481⟩,⟨true,176⟩⟩], [
        ⟨⟨false,14442944028603⟩,⟨false,14457700998964⟩⟩,
        ⟨⟨true,1378590213022⟩,⟨true,1375877654965⟩⟩,
        ⟨⟨false,137513357151⟩,⟨false,137907292635⟩⟩,
        ⟨⟨true,14248486639⟩,⟨true,14195479509⟩⟩, ⟨⟨false,1499073751⟩,⟨false,1505963175⟩⟩,
        ⟨⟨true,161852539⟩,⟨true,160973834⟩⟩, ⟨⟨false,17508442⟩,⟨false,17619367⟩⟩,
        ⟨⟨true,1937725⟩,⟨true,1923641⟩⟩, ⟨⟨false,212994⟩,⟨false,214983⟩⟩,
        ⟨⟨true,24141⟩,⟨true,23640⟩⟩, ⟨⟨false,2537⟩,⟨false,2862⟩⟩, ⟨⟨true,482⟩,⟨true,177⟩⟩,
        ⟨⟨true,77⟩,⟨false,216⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,14748506297482⟩,⟨false,14763360887203⟩⟩, [
        ⟨⟨false,14679726492547⟩,⟨false,14694612057853⟩⟩,
        ⟨⟨true,1379079059800⟩,⟨true,1376346909701⟩⟩,
        ⟨⟨false,136957532661⟩,⟨false,137351561055⟩⟩,
        ⟨⟨true,14173020102⟩,⟨true,14120151790⟩⟩, ⟨⟨false,1490467541⟩,⟨false,1497330908⟩⟩,
        ⟨⟨true,160891997⟩,⟨true,160017099⟩⟩, ⟨⟨false,17402125⟩,⟨false,17512572⟩⟩,
        ⟨⟨true,1925817⟩,⟨true,1911752⟩⟩, ⟨⟨false,211653⟩,⟨false,213674⟩⟩,
        ⟨⟨true,24018⟩,⟨true,23480⟩⟩, ⟨⟨false,2506⟩,⟨false,2880⟩⟩, ⟨⟨true,513⟩,⟨true,160⟩⟩], [
        ⟨⟨false,14748506297482⟩,⟨false,14763360887203⟩⟩,
        ⟨⟨true,1386174168705⟩,⟨true,1383438558930⟩⟩,
        ⟨⟨false,137706146157⟩,⟨false,138101216793⟩⟩,
        ⟨⟨true,14253579240⟩,⟨true,14200527452⟩⟩, ⟨⟨false,1499208968⟩,⟨false,1506100036⟩⟩,
        ⟨⟨true,161856307⟩,⟨true,160977511⟩⟩, ⟨⟨false,17508521⟩,⟨false,17619497⟩⟩,
        ⟨⟨true,1937757⟩,⟨true,1923625⟩⟩, ⟨⟨false,212978⟩,⟨false,215015⟩⟩,
        ⟨⟨true,24173⟩,⟨true,23624⟩⟩, ⟨⟨false,2521⟩,⟨false,2894⟩⟩, ⟨⟨true,514⟩,⟨true,161⟩⟩,
        ⟨⟨true,93⟩,⟨false,248⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,14929657892360⟩,⟨false,14944543538694⟩⟩, [
        ⟨⟨false,14860867949223⟩,⟨false,14875784649668⟩⟩,
        ⟨⟨true,1380827705703⟩,⟨true,1378083738443⟩⟩,
        ⟨⟨false,136977601898⟩,⟨false,137371885906⟩⟩,
        ⟨⟨true,14173280081⟩,⟨true,14120406919⟩⟩, ⟨⟨false,1490470948⟩,⟨false,1497334440⟩⟩,
        ⟨⟨true,160892073⟩,⟨true,160017126⟩⟩, ⟨⟨false,17402109⟩,⟨false,17512604⟩⟩,
        ⟨⟨true,1925849⟩,⟨true,1911736⟩⟩, ⟨⟨false,211637⟩,⟨false,213706⟩⟩,
        ⟨⟨true,24050⟩,⟨true,23464⟩⟩, ⟨⟨false,2490⟩,⟨false,2912⟩⟩, ⟨⟨true,545⟩,⟨true,144⟩⟩], [
        ⟨⟨false,14929657892360⟩,⟨false,14944543538694⟩⟩,
        ⟨⟨true,1387922943368⟩,⟨true,1385175516472⟩⟩,
        ⟨⟨false,137726217123⟩,⟨false,138121543383⟩⟩,
        ⟨⟨true,14253839245⟩,⟨true,14200782605⟩⟩, ⟨⟨false,1499212376⟩,⟨false,1506103568⟩⟩,
        ⟨⟨true,161856383⟩,⟨true,160977538⟩⟩, ⟨⟨false,17508505⟩,⟨false,17619529⟩⟩,
        ⟨⟨true,1937789⟩,⟨true,1923609⟩⟩, ⟨⟨false,212962⟩,⟨false,215047⟩⟩,
        ⟨⟨true,24205⟩,⟨true,23608⟩⟩, ⟨⟨false,2505⟩,⟨false,2926⟩⟩, ⟨⟨true,546⟩,⟨true,145⟩⟩,
        ⟨⟨true,109⟩,⟨false,280⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,15036065463643⟩,⟨false,15050968352030⟩⟩, [
        ⟨⟨false,14967272803692⟩,⟨false,14982206777238⟩⟩,
        ⟨⟨true,1380232686387⟩,⟨true,1377481989303⟩⟩,
        ⟨⟨false,136982962451⟩,⟨false,137377330254⟩⟩,
        ⟨⟨true,14173225720⟩,⟨true,14120351325⟩⟩, ⟨⟨false,1490471523⟩,⟨false,1497335074⟩⟩,
        ⟨⟨true,160892086⟩,⟨true,160017091⟩⟩, ⟨⟨false,17402093⟩,⟨false,17512636⟩⟩,
        ⟨⟨true,1925866⟩,⟨true,1911705⟩⟩, ⟨⟨false,211621⟩,⟨false,213738⟩⟩,
        ⟨⟨true,24067⟩,⟨true,23433⟩⟩, ⟨⟨false,2474⟩,⟨false,2944⟩⟩, ⟨⟨true,562⟩,⟨true,113⟩⟩], [
        ⟨⟨false,15036065463643⟩,⟨false,15050968352030⟩⟩,
        ⟨⟨true,1387327896433⟩,⟨true,1384573739972⟩⟩,
        ⟨⟨false,137731577977⟩,⟨false,138126988033⟩⟩,
        ⟨⟨true,14253784880⟩,⟨true,14200727008⟩⟩, ⟨⟨false,1499212951⟩,⟨false,1506104202⟩⟩,
        ⟨⟨true,161856396⟩,⟨true,160977503⟩⟩, ⟨⟨false,17508489⟩,⟨false,17619561⟩⟩,
        ⟨⟨true,1937806⟩,⟨true,1923578⟩⟩, ⟨⟨false,212946⟩,⟨false,215079⟩⟩,
        ⟨⟨true,24222⟩,⟨true,23577⟩⟩, ⟨⟨false,2489⟩,⟨false,2958⟩⟩, ⟨⟨true,563⟩,⟨true,114⟩⟩,
        ⟨⟨true,125⟩,⟨false,312⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,15097993083416⟩,⟨false,15112915846933⟩⟩, [
        ⟨⟨false,15029186191945⟩,⟨false,15044140119059⟩⟩,
        ⟨⟨true,1378937470728⟩,⟨true,1376182416780⟩⟩,
        ⟨⟨false,137011257753⟩,⟨false,137405796577⟩⟩,
        ⟨⟨true,14172582748⟩,⟨true,14119702599⟩⟩, ⟨⟨false,1490486632⟩,⟨false,1497350397⟩⟩,
        ⟨⟨true,160891744⟩,⟨true,160016694⟩⟩, ⟨⟨false,17402080⟩,⟨false,17512672⟩⟩,
        ⟨⟨true,1925882⟩,⟨true,1911673⟩⟩, ⟨⟨false,211605⟩,⟨false,213770⟩⟩,
        ⟨⟨true,24083⟩,⟨true,23401⟩⟩, ⟨⟨false,2458⟩,⟨false,2976⟩⟩, ⟨⟨true,578⟩,⟨true,81⟩⟩], [
        ⟨⟨false,15097993083416⟩,⟨false,15112915846933⟩⟩,
        ⟨⟨true,1386032357343⟩,⟨true,1383273844944⟩⟩,
        ⟨⟨false,137759880887⟩,⟨false,138155461964⟩⟩,
        ⟨⟨true,14253141722⟩,⟨true,14200078098⟩⟩, ⟨⟨false,1499228065⟩,⟨false,1506119527⟩⟩,
        ⟨⟨true,161856054⟩,⟨true,160977105⟩⟩, ⟨⟨false,17508476⟩,⟨false,17619597⟩⟩,
        ⟨⟨true,1937822⟩,⟨true,1923546⟩⟩, ⟨⟨false,212930⟩,⟨false,215111⟩⟩,
        ⟨⟨true,24238⟩,⟨true,23545⟩⟩, ⟨⟨false,2473⟩,⟨false,2990⟩⟩, ⟨⟨true,579⟩,⟨true,82⟩⟩,
        ⟨⟨true,141⟩,⟨false,344⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,15133705008845⟩,⟨false,15148645075008⟩⟩, [
        ⟨⟨false,15064874118323⟩,⟨false,15079845426614⟩⟩,
        ⟨⟨true,1377640848100⟩,⟨true,1374882855212⟩⟩,
        ⟨⟨false,137059062676⟩,⟨false,137453796822⟩⟩,
        ⟨⟨true,14170794608⟩,⟨true,14117904085⟩⟩, ⟨⟨false,1490554429⟩,⟨false,1497418745⟩⟩,
        ⟨⟨true,160889160⟩,⟨true,160014041⟩⟩, ⟨⟨false,17402157⟩,⟨false,17512798⟩⟩,
        ⟨⟨true,1925898⟩,⟨true,1911641⟩⟩, ⟨⟨false,211589⟩,⟨false,213802⟩⟩,
        ⟨⟨true,24099⟩,⟨true,23369⟩⟩, ⟨⟨false,2442⟩,⟨false,3008⟩⟩, ⟨⟨true,594⟩,⟨true,49⟩⟩], [
        ⟨⟨false,15133705008845⟩,⟨false,15148645075008⟩⟩,
        ⟨⟨true,1384734837112⟩,⟨true,1381973387003⟩⟩,
        ⟨⟨false,137807719853⟩,⟨false,138203496264⟩⟩,
        ⟨⟨true,14251352272⟩,⟨true,14198278275⟩⟩, ⟨⟨false,1499295914⟩,⟨false,1506187927⟩⟩,
        ⟨⟨true,161853468⟩,⟨true,160974451⟩⟩, ⟨⟨false,17508553⟩,⟨false,17619723⟩⟩,
        ⟨⟨true,1937838⟩,⟨true,1923514⟩⟩, ⟨⟨false,212914⟩,⟨false,215143⟩⟩,
        ⟨⟨true,24254⟩,⟨true,23513⟩⟩, ⟨⟨false,2457⟩,⟨false,3022⟩⟩, ⟨⟨true,595⟩,⟨true,50⟩⟩,
        ⟨⟨true,157⟩,⟨false,376⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,15154111069040⟩,⟨false,15169064454948⟩⟩, [
        ⟨⟨false,15085252513851⟩,⟨false,15100237202180⟩⟩,
        ⟨⟨true,1376584663196⟩,⟨true,1373824641928⟩⟩,
        ⟨⟨false,137114201892⟩,⟨false,137509118711⟩⟩,
        ⟨⟨true,14167894891⟩,⟨true,14114990879⟩⟩, ⟨⟨false,1490708007⟩,⟨false,1497573274⟩⟩,
        ⟨⟨true,160880990⟩,⟨true,160005765⟩⟩, ⟨⟨false,17402573⟩,⟨false,17513265⟩⟩,
        ⟨⟨true,1925899⟩,⟨true,1911594⟩⟩, ⟨⟨false,211573⟩,⟨false,213834⟩⟩,
        ⟨⟨true,24115⟩,⟨true,23337⟩⟩, ⟨⟨false,2426⟩,⟨false,3040⟩⟩, ⟨⟨true,610⟩,⟨true,17⟩⟩], [
        ⟨⟨false,15154111069040⟩,⟨false,15169064454948⟩⟩,
        ⟨⟨true,1383677197405⟩,⟨true,1380913720013⟩⟩,
        ⟨⟨false,137862936131⟩,⟨false,138258895255⟩⟩,
        ⟨⟨true,14248448442⟩,⟨true,14195360954⟩⟩, ⟨⟨false,1499449711⟩,⟨false,1506342676⟩⟩,
        ⟨⟨true,161845286⟩,⟨true,160966161⟩⟩, ⟨⟨false,17508970⟩,⟨false,17620190⟩⟩,
        ⟨⟨true,1937839⟩,⟨true,1923467⟩⟩, ⟨⟨false,212898⟩,⟨false,215175⟩⟩,
        ⟨⟨true,24270⟩,⟨true,23481⟩⟩, ⟨⟨false,2441⟩,⟨false,3054⟩⟩, ⟨⟨true,611⟩,⟨true,18⟩⟩,
        ⟨⟨true,173⟩,⟨false,408⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,15165664795431⟩,⟨false,15180627720438⟩⟩, [
        ⟨⟨false,15096779848929⟩,⟨false,15111774115611⟩⟩,
        ⟨⟨true,1375807637750⟩,⟨true,1373046182988⟩⟩,
        ⟨⟨false,137166806277⟩,⟨false,137561878593⟩⟩,
        ⟨⟨true,14164317970⟩,⟨true,14111399390⟩⟩, ⟨⟨false,1490952276⟩,⟨false,1497818832⟩⟩,
        ⟨⟨true,160864260⟩,⟨true,159988881⟩⟩, ⟨⟨false,17403704⟩,⟨false,17514451⟩⟩,
        ⟨⟨true,1925842⟩,⟨true,1911489⟩⟩, ⟨⟨false,211557⟩,⟨false,213866⟩⟩,
        ⟨⟨true,24131⟩,⟨true,23305⟩⟩, ⟨⟨false,2410⟩,⟨false,3072⟩⟩, ⟨⟨true,626⟩,⟨false,15⟩⟩], [
        ⟨⟨false,15165664795431⟩,⟨false,15180627720438⟩⟩,
        ⟨⟨true,1382898377391⟩,⟨true,1380133467239⟩⟩,
        ⟨⟨false,137915663074⟩,⟨false,138311777784⟩⟩,
        ⟨⟨true,14244863117⟩,⟨true,14191761042⟩⟩, ⟨⟨false,1499694560⟩,⟨false,1506588817⟩⟩,
        ⟨⟨true,161828514⟩,⟨true,160949236⟩⟩, ⟨⟨false,17510105⟩,⟨false,17621381⟩⟩,
        ⟨⟨true,1937782⟩,⟨true,1923362⟩⟩, ⟨⟨false,212882⟩,⟨false,215207⟩⟩,
        ⟨⟨true,24286⟩,⟨true,23449⟩⟩, ⟨⟨false,2425⟩,⟨false,3086⟩⟩, ⟨⟨true,627⟩,⟨false,14⟩⟩,
        ⟨⟨true,189⟩,⟨false,440⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,15172146690698⟩,⟨false,15187116118307⟩⟩, [
        ⟨⟨false,15103239312365⟩,⟨false,15118240103576⟩⟩,
        ⟨⟨true,1375271065661⟩,⟨true,1372508602716⟩⟩,
        ⟨⟨false,137211507102⟩,⟨false,137606704283⟩⟩,
        ⟨⟨true,14160583237⟩,⟨true,14107650602⟩⟩, ⟨⟨false,1491265213⟩,⟨false,1498133270⟩⟩,
        ⟨⟨true,160837982⟩,⟨true,159962409⟩⟩, ⟨⟨false,17405898⟩,⟨false,17516707⟩⟩,
        ⟨⟨true,1925680⟩,⟨true,1911277⟩⟩, ⟨⟨false,211548⟩,⟨false,213906⟩⟩,
        ⟨⟨true,24147⟩,⟨true,23273⟩⟩, ⟨⟨false,2394⟩,⟨false,3104⟩⟩, ⟨⟨true,642⟩,⟨false,47⟩⟩], [
        ⟨⟨false,15172146690698⟩,⟨false,15187116118307⟩⟩,
        ⟨⟨true,1382359931059⟩,⟨true,1379594012851⟩⟩,
        ⟨⟨false,137960520947⟩,⟨false,138356760668⟩⟩,
        ⟨⟨true,14241115186⟩,⟨true,14187999033⟩⟩, ⟨⟨false,1500008612⟩,⟨false,1506904371⟩⟩,
        ⟨⟨true,161802142⟩,⟨true,160922671⟩⟩, ⟨⟨false,17512304⟩,⟨false,17623643⟩⟩,
        ⟨⟨true,1937619⟩,⟨true,1923149⟩⟩, ⟨⟨false,212874⟩,⟨false,215247⟩⟩,
        ⟨⟨true,24302⟩,⟨true,23417⟩⟩, ⟨⟨false,2409⟩,⟨false,3118⟩⟩, ⟨⟨true,643⟩,⟨false,46⟩⟩,
        ⟨⟨true,205⟩,⟨false,472⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,15175749978526⟩,⟨false,15190723677589⟩⟩, [
        ⟨⟨false,15106824987302⟩,⟨false,15121830060014⟩⟩,
        ⟨⟨true,1374916767558⟩,⟨true,1372153607988⟩⟩,
        ⟨⟨false,137246587681⟩,⟨false,137641881530⟩⟩,
        ⟨⟨true,14157102618⟩,⟨true,14104157408⟩⟩, ⟨⟨false,1491611263⟩,⟨false,1498480891⟩⟩,
        ⟨⟨true,160803526⟩,⟨true,159927724⟩⟩, ⟨⟨false,17409316⟩,⟨false,17520193⟩⟩,
        ⟨⟨true,1925359⟩,⟨true,1910907⟩⟩, ⟨⟨false,211558⟩,⟨false,213964⟩⟩,
        ⟨⟨true,24163⟩,⟨true,23241⟩⟩, ⟨⟨false,2378⟩,⟨false,3136⟩⟩, ⟨⟨true,658⟩,⟨false,79⟩⟩], [
        ⟨⟨false,15175749978526⟩,⟨false,15190723677589⟩⟩,
        ⟨⟨true,1382003885375⟩,⟨true,1379237270143⟩⟩,
        ⟨⟨false,137995775285⟩,⟨false,138392111858⟩⟩,
        ⟨⟨true,14237617255⟩,⟨true,14184488494⟩⟩, ⟨⟨false,1500356391⟩,⟨false,1507253724⟩⟩,
        ⟨⟨true,161767512⟩,⟨true,160887812⟩⟩, ⟨⟨false,17515741⟩,⟨false,17627147⟩⟩,
        ⟨⟨true,1937297⟩,⟨true,1922777⟩⟩, ⟨⟨false,212884⟩,⟨false,215305⟩⟩,
        ⟨⟨true,24318⟩,⟨true,23385⟩⟩, ⟨⟨false,2393⟩,⟨false,3150⟩⟩, ⟨⟨true,659⟩,⟨false,78⟩⟩,
        ⟨⟨true,221⟩,⟨false,504⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,15177734760981⟩,⟨false,15192711183853⟩⟩, [
        ⟨⟨false,15108796732094⟩,⟨false,15123804531501⟩⟩,
        ⟨⟨true,1374690743405⟩,⟨true,1371927112406⟩⟩,
        ⟨⟨false,137272537496⟩,⟨false,137667904056⟩⟩,
        ⟨⟨true,14154118709⟩,⟨true,14101162879⟩⟩, ⟨⟨false,1491954898⟩,⟨false,1498826044⟩⟩,
        ⟨⟨true,160763909⟩,⟨true,159887860⟩⟩, ⟨⟨false,17413872⟩,⟨false,17524822⟩⟩,
        ⟨⟨true,1924853⟩,⟨true,1910351⟩⟩, ⟨⟨false,211596⟩,⟨false,214050⟩⟩,
        ⟨⟨true,24179⟩,⟨true,23209⟩⟩, ⟨⟨false,2362⟩,⟨false,3168⟩⟩, ⟨⟨true,674⟩,⟨false,111⟩⟩], [
        ⟨⟨false,15177734760981⟩,⟨false,15192711183853⟩⟩,
        ⟨⟨true,1381776362015⟩,⟨true,1379009274596⟩⟩,
        ⟨⟨false,138021897763⟩,⟨false,138418307268⟩⟩,
        ⟨⟨true,14234613428⟩,⟨true,14181474008⟩⟩, ⟨⟨false,1500702326⟩,⟨false,1507601184⟩⟩,
        ⟨⟨true,161727631⟩,⟨true,160847680⟩⟩, ⟨⟨false,17520325⟩,⟨false,17631808⟩⟩,
        ⟨⟨true,1936789⟩,⟨true,1922217⟩⟩, ⟨⟨false,212922⟩,⟨false,215392⟩⟩,
        ⟨⟨true,24334⟩,⟨true,23353⟩⟩, ⟨⟨false,2377⟩,⟨false,3182⟩⟩, ⟨⟨true,675⟩,⟨false,110⟩⟩,
        ⟨⟨true,237⟩,⟨false,536⟩⟩, ⟨⟨true,385⟩,⟨false,383⟩⟩, ⟨⟨true,256⟩,⟨false,512⟩⟩]⟩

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
        (hz : (⟨⟨true,1070060423460⟩,⟨true,1060243355355⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,1070060423460⟩,⟨true,1060243355355⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z1B1
