import Discharge.CalEarly.P3Z111D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z111B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z111D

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

private def midA : Iv := ⟨⟨false,22788901655633⟩,⟨false,22790942089778⟩⟩
private def halfA : Iv := ⟨⟨false,4018327253189⟩,⟨false,4018390772622⟩⟩
private def midB : Iv := ⟨⟨false,30789642068619⟩,⟨false,30790694045408⟩⟩
private def halfB : Iv := ⟨⟨false,3981361183008⟩,⟨false,3982413159797⟩⟩
private def midDiff : Iv := ⟨⟨true,8000740412989⟩,⟨true,7999751955628⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4143399237200⟩,⟨true,4143339126663⟩⟩,
    ⟨⟨false,132095386312⟩,⟨false,132096319620⟩⟩, ⟨⟨false,1184384351⟩,⟨false,1184475343⟩⟩,
    ⟨⟨true,13608620⟩,⟨true,13608479⟩⟩, ⟨⟨true,1052294⟩,⟨true,1052200⟩⟩,
    ⟨⟨false,10856⟩,⟨false,10860⟩⟩, ⟨⟨false,1373⟩,⟨false,1377⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4143342730596⟩,⟨false,4143395668933⟩⟩,
    ⟨⟨false,126244820002⟩,⟨false,126280869625⟩⟩, ⟨⟨false,1353246877⟩,⟨false,1353923451⟩⟩,
    ⟨⟨true,10587412⟩,⟨true,10574225⟩⟩, ⟨⟨true,1122082⟩,⟨true,1120760⟩⟩,
    ⟨⟨false,3438⟩,⟨false,3465⟩⟩, ⟨⟨false,1578⟩,⟨false,1587⟩⟩, ⟨⟨false,17⟩,⟨false,23⟩⟩,
    ⟨⟨true,5⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1868166223346⟩,⟨false,1868783709634⟩⟩, [
        ⟨⟨false,1856420618209⟩,⟨false,1857045060334⟩⟩,
        ⟨⟨true,208430663775⟩,⟨true,208251830789⟩⟩,
        ⟨⟨false,23393634553⟩,⟨false,23426179467⟩⟩, ⟨⟨true,2636556560⟩,⟨true,2631467723⟩⟩,
        ⟨⟨false,296403949⟩,⟨false,297141063⟩⟩, ⟨⟨true,33532944⟩,⟨true,33430943⟩⟩,
        ⟨⟨false,3775576⟩,⟨false,3789289⟩⟩, ⟨⟨true,428772⟩,⟨true,426939⟩⟩,
        ⟨⟨false,48328⟩,⟨false,48592⟩⟩, ⟨⟨true,5534⟩,⟨true,5458⟩⟩,
        ⟨⟨false,598⟩,⟨false,652⟩⟩, ⟨⟨true,96⟩,⟨true,46⟩⟩], [
        ⟨⟨false,1868166223346⟩,⟨false,1868783709634⟩⟩,
        ⟨⟨true,209751831018⟩,⟨true,209573062983⟩⟩,
        ⟨⟨false,23542457030⟩,⟨false,23575076936⟩⟩, ⟨⟨true,2653360068⟩,⟨true,2648253320⟩⟩,
        ⟨⟨false,298299678⟩,⟨false,299039903⟩⟩, ⟨⟨true,33747798⟩,⟨true,33645319⟩⟩,
        ⟨⟨false,3799846⟩,⟨false,3813636⟩⟩, ⟨⟨true,431531⟩,⟨true,429691⟩⟩,
        ⟨⟨false,48641⟩,⟨false,48906⟩⟩, ⟨⟨true,5569⟩,⟨true,5493⟩⟩,
        ⟨⟨false,604⟩,⟨false,653⟩⟩, ⟨⟨true,96⟩,⟨true,46⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3224621911029⟩,⟨false,3225636036366⟩⟩, [
        ⟨⟨false,3206404728245⟩,⟨false,3207430734765⟩⟩,
        ⟨⟨true,340380003955⟩,⟨true,340082913047⟩⟩,
        ⟨⟨false,36291008832⟩,⟨false,36343025920⟩⟩, ⟨⟨true,3903325515⟩,⟨true,3895536851⟩⟩,
        ⟨⟨false,420516720⟩,⟨false,421598309⟩⟩, ⟨⟨true,45782317⟩,⟨true,45638438⟩⟩,
        ⟨⟨false,4978347⟩,⟨false,4997020⟩⟩, ⟨⟨true,548067⟩,⟨true,545634⟩⟩,
        ⟨⟨false,60045⟩,⟨false,60413⟩⟩, ⟨⟨true,6726⟩,⟨true,6595⟩⟩,
        ⟨⟨false,688⟩,⟨false,792⟩⟩, ⟨⟨true,132⟩,⟨true,34⟩⟩], [
        ⟨⟨false,3224621911029⟩,⟨false,3225636036366⟩⟩,
        ⟨⟨true,342335368946⟩,⟨true,342038428006⟩⟩,
        ⟨⟨false,36502108908⟩,⟨false,36554232500⟩⟩, ⟨⟨true,3926261687⟩,⟨true,3918448007⟩⟩,
        ⟨⟨false,423015994⟩,⟨false,424101801⟩⟩, ⟨⟨true,46056892⟩,⟨true,45912378⟩⟩,
        ⟨⟨false,5008507⟩,⟨false,5027277⟩⟩, ⟨⟨true,551412⟩,⟨true,548966⟩⟩,
        ⟨⟨false,60414⟩,⟨false,60784⟩⟩, ⟨⟨true,6767⟩,⟨true,6637⟩⟩,
        ⟨⟨false,695⟩,⟨false,793⟩⟩, ⟨⟨true,132⟩,⟨true,34⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,4201347897583⟩,⟨false,4202610436962⟩⟩, [
        ⟨⟨false,4179754362936⟩,⟨false,4181032077842⟩⟩,
        ⟨⟨true,421302432637⟩,⟨true,420927473375⟩⟩,
        ⟨⟨false,43022955377⟩,⟨false,43086319649⟩⟩, ⟨⟨true,4466672092⟩,⟨true,4457520057⟩⟩,
        ⟨⟨false,467547331⟩,⟨false,468778726⟩⟩, ⟨⟨true,49743373⟩,⟨true,49583831⟩⟩,
        ⟨⟨false,5310098⟩,⟨false,5330382⟩⟩, ⟨⟨true,576204⟩,⟨true,573582⟩⟩,
        ⟨⟨false,62384⟩,⟨false,62813⟩⟩, ⟨⟨true,6952⟩,⟨true,6773⟩⟩,
        ⟨⟨false,681⟩,⟨false,834⟩⟩, ⟨⟨true,164⟩,⟨true,18⟩⟩], [
        ⟨⟨false,4201347897583⟩,⟨false,4202610436962⟩⟩,
        ⟨⟨true,423539591802⟩,⟨true,423164848195⟩⟩,
        ⟨⟨false,43257643587⟩,⟨false,43321126796⟩⟩, ⟨⟨true,4491589674⟩,⟨true,4482410042⟩⟩,
        ⟨⟨false,470213007⟩,⟨false,471448964⟩⟩, ⟨⟨true,50032014⟩,⟨true,49871798⟩⟩,
        ⟨⟨false,5341443⟩,⟨false,5361826⟩⟩, ⟨⟨true,579647⟩,⟨true,577014⟩⟩,
        ⟨⟨false,62762⟩,⟨false,63193⟩⟩, ⟨⟨true,6994⟩,⟨true,6815⟩⟩,
        ⟨⟨false,688⟩,⟨false,835⟩⟩, ⟨⟨true,164⟩,⟨true,18⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4898804050772⟩,⟨false,4900217453871⟩⟩, [
        ⟨⟨false,4875572392039⟩,⟨false,4877003044035⟩⟩,
        ⟨⟨true,468942269097⟩,⟨true,468516120742⟩⟩,
        ⟨⟨false,46290031067⟩,⟨false,46359788515⟩⟩, ⟨⟨true,4692446195⟩,⟨true,4682649445⟩⟩,
        ⟨⟨false,483117191⟩,⟨false,484407725⟩⟩, ⟨⟨true,50829151⟩,⟨true,50664442⟩⟩,
        ⟨⟨false,5385339⟩,⟨false,5406090⟩⟩, ⟨⟨true,581519⟩,⟨true,578819⟩⟩,
        ⟨⟨false,62730⟩,⟨false,63210⟩⟩, ⟨⟨true,7001⟩,⟨true,6774⟩⟩,
        ⟨⟨false,665⟩,⟨false,866⟩⟩, ⟨⟨true,196⟩,⟨true,2⟩⟩], [
        ⟨⟨false,4898804050772⟩,⟨false,4900217453871⟩⟩,
        ⟨⟨true,471292269594⟩,⟨true,470866376816⟩⟩,
        ⟨⟨false,46532526150⟩,⟨false,46602407084⟩⟩, ⟨⟨true,4717906453⟩,⟨true,4708081269⟩⟩,
        ⟨⟨false,485820601⟩,⟨false,487115796⟩⟩, ⟨⟨true,51120439⟩,⟨true,50955045⟩⟩,
        ⟨⟨false,5416870⟩,⟨false,5437719⟩⟩, ⟨⟨true,584975⟩,⟨true,582263⟩⟩,
        ⟨⟨false,63109⟩,⟨false,63590⟩⟩, ⟨⟨true,7043⟩,⟨true,6816⟩⟩,
        ⟨⟨false,672⟩,⟨false,867⟩⟩, ⟨⟨true,196⟩,⟨true,2⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5392703012021⟩,⟨false,5394204489695⟩⟩, [
        ⟨⟨false,5368754977651⟩,⟨false,5370274914401⟩⟩,
        ⟨⟨true,495438647910⟩,⟨true,494978834470⟩⟩,
        ⟨⟨false,47718793404⟩,⟨false,47791982529⟩⟩, ⟨⟨true,4770331658⟩,⟨true,4760257789⟩⟩,
        ⟨⟨false,487357397⟩,⟨false,488668219⟩⟩, ⟨⟨true,51063541⟩,⟨true,50897392⟩⟩,
        ⟨⟨false,5398191⟩,⟨false,5419070⟩⟩, ⟨⟨true,582265⟩,⟨true,579508⟩⟩,
        ⟨⟨false,62745⟩,⟨false,63274⟩⟩, ⟨⟨true,7033⟩,⟨true,6758⟩⟩,
        ⟨⟨false,649⟩,⟨false,898⟩⟩, ⟨⟨true,228⟩,⟨false,14⟩⟩], [
        ⟨⟨false,5392703012021⟩,⟨false,5394204489695⟩⟩,
        ⟨⟨true,497827541162⟩,⟨true,497368003045⟩⟩,
        ⟨⟨false,47963414518⟩,⟨false,48036728637⟩⟩, ⟨⟨true,4795908956⟩,⟨true,4785806423⟩⟩,
        ⟨⟨false,490067252⟩,⟨false,491382768⟩⟩, ⟨⟨true,51355188⟩,⟨true,51188355⟩⟩,
        ⟨⟨false,5429740⟩,⟨false,5450718⟩⟩, ⟨⟨true,585721⟩,⟨true,582954⟩⟩,
        ⟨⟨false,63124⟩,⟨false,63654⟩⟩, ⟨⟨true,7075⟩,⟨true,6800⟩⟩,
        ⟨⟨false,656⟩,⟨false,899⟩⟩, ⟨⟨true,228⟩,⟨false,14⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5739548740055⟩,⟨false,5741098912024⟩⟩, [
        ⟨⟨false,5715335133941⟩,⟨false,5716904399470⟩⟩,
        ⟨⟨true,508926349479⟩,⟨true,508444325501⟩⟩,
        ⟨⟨false,48248237630⟩,⟨false,48323131845⟩⟩, ⟨⟨true,4791488431⟩,⟨true,4781312297⟩⟩,
        ⟨⟨false,488203630⟩,⟨false,489520036⟩⟩, ⟨⟨true,51098193⟩,⟨true,50931729⟩⟩,
        ⟨⟨false,5399576⟩,⟨false,5420514⟩⟩, ⟨⟨true,582349⟩,⟨true,579543⟩⟩,
        ⟨⟨false,62729⟩,⟨false,63306⟩⟩, ⟨⟨true,7065⟩,⟨true,6742⟩⟩,
        ⟨⟨false,633⟩,⟨false,930⟩⟩, ⟨⟨true,260⟩,⟨false,30⟩⟩], [
        ⟨⟨false,5739548740055⟩,⟨false,5741098912024⟩⟩,
        ⟨⟨true,511325796077⟩,⟨true,510844054954⟩⟩,
        ⟨⟨false,48493283214⟩,⟨false,48568302856⟩⟩, ⟨⟨true,4817083007⟩,⟨true,4806878161⟩⟩,
        ⟨⟨false,490914190⟩,⟨false,492235292⟩⟩, ⟨⟨true,51389872⟩,⟨true,51222721⟩⟩,
        ⟨⟨false,5431126⟩,⟨false,5452165⟩⟩, ⟨⟨true,585805⟩,⟨true,582989⟩⟩,
        ⟨⟨false,63108⟩,⟨false,63686⟩⟩, ⟨⟨true,7107⟩,⟨true,6784⟩⟩,
        ⟨⟨false,640⟩,⟨false,931⟩⟩, ⟨⟨true,260⟩,⟨false,30⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5981101286713⟩,⟨false,5982676219189⟩⟩, [
        ⟨⟨false,5956815717524⟩,⟨false,5958410017653⟩⟩,
        ⟨⟨true,514731576625⟩,⟨true,514234811568⟩⟩,
        ⟨⟨false,48391500751⟩,⟨false,48467125126⟩⟩, ⟨⟨true,4795161184⟩,⟨true,4784956743⟩⟩,
        ⟨⟨false,488298584⟩,⟨false,489616024⟩⟩, ⟨⟨true,51100775⟩,⟨true,50934233⟩⟩,
        ⟨⟨false,5399620⟩,⟨false,5420606⟩⟩, ⟨⟨true,582381⟩,⟨true,579527⟩⟩,
        ⟨⟨false,62713⟩,⟨false,63338⟩⟩, ⟨⟨true,7097⟩,⟨true,6726⟩⟩,
        ⟨⟨false,617⟩,⟨false,962⟩⟩, ⟨⟨true,292⟩,⟨false,46⟩⟩], [
        ⟨⟨false,5981101286713⟩,⟨false,5982676219189⟩⟩,
        ⟨⟨true,517132851946⟩,⟨true,516636371518⟩⟩,
        ⟨⟨false,48636594034⟩,⟨false,48712343926⟩⟩, ⟨⟨true,4820757035⟩,⟨true,4810523875⟩⟩,
        ⟨⟨false,491009178⟩,⟨false,492331315⟩⟩, ⟨⟨true,51392454⟩,⟨true,51225225⟩⟩,
        ⟨⟨false,5431170⟩,⟨false,5452257⟩⟩, ⟨⟨true,585837⟩,⟨true,582973⟩⟩,
        ⟨⟨false,63092⟩,⟨false,63718⟩⟩, ⟨⟨true,7139⟩,⟨true,6768⟩⟩,
        ⟨⟨false,624⟩,⟨false,963⟩⟩, ⟨⟨true,292⟩,⟨false,46⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,6147927358696⟩,⟨false,6149513079266⟩⟩, [
        ⟨⟨false,6123633355619⟩,⟨false,6125238509212⟩⟩,
        ⟨⟨true,516249046496⟩,⟨true,515742414884⟩⟩,
        ⟨⟨false,48408200727⟩,⟨false,48484028660⟩⟩, ⟨⟨true,4795369627⟩,⟨true,4785161462⟩⟩,
        ⟨⟨false,488301226⟩,⟨false,489618766⟩⟩, ⟨⟨true,51100839⟩,⟨true,50934248⟩⟩,
        ⟨⟨false,5399604⟩,⟨false,5420638⟩⟩, ⟨⟨true,582413⟩,⟨true,579511⟩⟩,
        ⟨⟨false,62697⟩,⟨false,63370⟩⟩, ⟨⟨true,7129⟩,⟨true,6710⟩⟩,
        ⟨⟨false,601⟩,⟨false,994⟩⟩, ⟨⟨true,324⟩,⟨false,62⟩⟩], [
        ⟨⟨false,6147927358696⟩,⟨false,6149513079266⟩⟩,
        ⟨⟨true,518650425086⟩,⟨true,518144078147⟩⟩,
        ⟨⟨false,48653295350⟩,⟨false,48729248811⟩⟩, ⟨⟨true,4820965494⟩,⟨true,4810728612⟩⟩,
        ⟨⟨false,491011820⟩,⟨false,492334057⟩⟩, ⟨⟨true,51392518⟩,⟨true,51225240⟩⟩,
        ⟨⟨false,5431154⟩,⟨false,5452289⟩⟩, ⟨⟨true,585869⟩,⟨true,582957⟩⟩,
        ⟨⟨false,63076⟩,⟨false,63750⟩⟩, ⟨⟨true,7171⟩,⟨true,6752⟩⟩,
        ⟨⟨false,608⟩,⟨false,995⟩⟩, ⟨⟨true,324⟩,⟨false,62⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,6262184968673⟩,⟨false,6263778035024⟩⟩, [
        ⟨⟨false,6237887865154⟩,⟨false,6239500396705⟩⟩,
        ⟨⟨true,515573384249⟩,⟨true,515060068442⟩⟩,
        ⟨⟨false,48414324968⟩,⟨false,48490241531⟩⟩, ⟨⟨true,4795307033⟩,⟨true,4785097539⟩⟩,
        ⟨⟨false,488301894⟩,⟨false,489619496⟩⟩, ⟨⟨true,51100852⟩,⟨true,50934213⟩⟩,
        ⟨⟨false,5399588⟩,⟨false,5420670⟩⟩, ⟨⟨true,582430⟩,⟨true,579480⟩⟩,
        ⟨⟨false,62681⟩,⟨false,63402⟩⟩, ⟨⟨true,7146⟩,⟨true,6679⟩⟩,
        ⟨⟨false,585⟩,⟨false,1026⟩⟩, ⟨⟨true,341⟩,⟨false,93⟩⟩], [
        ⟨⟨false,6262184968673⟩,⟨false,6263778035024⟩⟩,
        ⟨⟨true,517974731065⟩,⟨true,517461700223⟩⟩,
        ⟨⟨false,48659419939⟩,⟨false,48735462031⟩⟩, ⟨⟨true,4820902897⟩,⟨true,4810664685⟩⟩,
        ⟨⟨false,491012488⟩,⟨false,492334787⟩⟩, ⟨⟨true,51392531⟩,⟨true,51225205⟩⟩,
        ⟨⟨false,5431138⟩,⟨false,5452321⟩⟩, ⟨⟨true,585886⟩,⟨true,582926⟩⟩,
        ⟨⟨false,63060⟩,⟨false,63782⟩⟩, ⟨⟨true,7188⟩,⟨true,6721⟩⟩,
        ⟨⟨false,592⟩,⟨false,1027⟩⟩, ⟨⟨true,341⟩,⟨false,93⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6339787185497⟩,⟨false,6341388521330⟩⟩, [
        ⟨⟨false,6315472164996⟩,⟨false,6317093054490⟩⟩,
        ⟨⟨true,513944820228⟩,⟨true,513426915623⟩⟩,
        ⟨⟨false,48449973719⟩,⟨false,48526074218⟩⟩, ⟨⟨true,4794496679⟩,⟨true,4784280802⟩⟩,
        ⟨⟨false,488320922⟩,⟨false,489638752⟩⟩, ⟨⟨true,51100415⟩,⟨true,50933723⟩⟩,
        ⟨⟨false,5399578⟩,⟨false,5420708⟩⟩, ⟨⟨true,582446⟩,⟨true,579448⟩⟩,
        ⟨⟨false,62665⟩,⟨false,63434⟩⟩, ⟨⟨true,7162⟩,⟨true,6647⟩⟩,
        ⟨⟨false,569⟩,⟨false,1058⟩⟩, ⟨⟨true,357⟩,⟨false,125⟩⟩], [
        ⟨⟨false,6339787185497⟩,⟨false,6341388521330⟩⟩,
        ⟨⟨true,516345759646⟩,⟨true,515828141152⟩⟩,
        ⟨⟨false,48695078261⟩,⟨false,48771304293⟩⟩, ⟨⟨true,4820092313⟩,⟨true,4809847717⟩⟩,
        ⟨⟨false,491031520⟩,⟨false,492354049⟩⟩, ⟨⟨true,51392094⟩,⟨true,51224715⟩⟩,
        ⟨⟨false,5431128⟩,⟨false,5452359⟩⟩, ⟨⟨true,585902⟩,⟨true,582894⟩⟩,
        ⟨⟨false,63044⟩,⟨false,63814⟩⟩, ⟨⟨true,7204⟩,⟨true,6689⟩⟩,
        ⟨⟨false,576⟩,⟨false,1059⟩⟩, ⟨⟨true,357⟩,⟨false,125⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6392055692261⟩,⟨false,6393664823735⟩⟩, [
        ⟨⟨false,6367705955958⟩,⟨false,6369334743585⟩⟩,
        ⟨⟨true,512057364194⟩,⟨true,511536275010⟩⟩,
        ⟨⟨false,48519168872⟩,⟨false,48595488673⟩⟩, ⟨⟨true,4791924067⟩,⟨true,4781696224⟩⟩,
        ⟨⟨false,488417842⟩,⟨false,489736314⟩⟩, ⟨⟨true,51096737⟩,⟨true,50929971⟩⟩,
        ⟨⟨false,5399697⟩,⟨false,5420877⟩⟩, ⟨⟨true,582462⟩,⟨true,579416⟩⟩,
        ⟨⟨false,62649⟩,⟨false,63466⟩⟩, ⟨⟨true,7178⟩,⟨true,6615⟩⟩,
        ⟨⟨false,553⟩,⟨false,1090⟩⟩, ⟨⟨true,373⟩,⟨false,157⟩⟩], [
        ⟨⟨false,6392055692261⟩,⟨false,6393664823735⟩⟩,
        ⟨⟨true,514457012914⟩,⟨true,513936211716⟩⟩,
        ⟨⟨false,48764322053⟩,⟨false,48840767384⟩⟩, ⟨⟨true,4817517842⟩,⟨true,4807261282⟩⟩,
        ⟨⟨false,491128512⟩,⟨false,492451681⟩⟩, ⟨⟨true,51388415⟩,⟨true,51220961⟩⟩,
        ⟨⟨false,5431247⟩,⟨false,5452528⟩⟩, ⟨⟨true,585918⟩,⟨true,582862⟩⟩,
        ⟨⟨false,63028⟩,⟨false,63846⟩⟩, ⟨⟨true,7220⟩,⟨true,6657⟩⟩,
        ⟨⟨false,560⟩,⟨false,1091⟩⟩, ⟨⟨true,373⟩,⟨false,157⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6426968359627⟩,⟨false,6428584195810⟩⟩, [
        ⟨⟨false,6402572199275⟩,⟨false,6404207786169⟩⟩,
        ⟨⟨true,510267170379⟩,⟨true,509743850249⟩⟩,
        ⟨⟨false,48611751110⟩,⟨false,48688286707⟩⟩, ⟨⟨true,4787101497⟩,⟨true,4776857465⟩⟩,
        ⟨⟨false,488670799⟩,⟨false,489990423⟩⟩, ⟨⟨true,51083398⟩,⟨true,50916514⟩⟩,
        ⟨⟨false,5400382⟩,⟨false,5421618⟩⟩, ⟨⟨true,582447⟩,⟨true,579353⟩⟩,
        ⟨⟨false,62633⟩,⟨false,63498⟩⟩, ⟨⟨true,7194⟩,⟨true,6583⟩⟩,
        ⟨⟨false,537⟩,⟨false,1122⟩⟩, ⟨⟨true,389⟩,⟨false,189⟩⟩], [
        ⟨⟨false,6426968359627⟩,⟨false,6428584195810⟩⟩,
        ⟨⟨true,512664400996⟩,⟨true,512141371050⟩⟩,
        ⟨⟨false,48857031142⟩,⟨false,48933692280⟩⟩, ⟨⟨true,4812688571⟩,⟨true,4802415815⟩⟩,
        ⟨⟨false,491381828⟩,⟨false,492706148⟩⟩, ⟨⟨true,51375059⟩,⟨true,51207486⟩⟩,
        ⟨⟨false,5431934⟩,⟨false,5453270⟩⟩, ⟨⟨true,585903⟩,⟨true,582799⟩⟩,
        ⟨⟨false,63012⟩,⟨false,63878⟩⟩, ⟨⟨true,7236⟩,⟨true,6625⟩⟩,
        ⟨⟨false,544⟩,⟨false,1123⟩⟩, ⟨⟨true,389⟩,⟨false,189⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6450094488394⟩,⟨false,6451715765027⟩⟩, [
        ⟨⟨false,6425646757176⟩,⟨false,6427287862010⟩⟩,
        ⟨⟨true,508729949802⟩,⟨true,508205055564⟩⟩,
        ⟨⟨false,48714601933⟩,⟨false,48791330597⟩⟩, ⟨⟨true,4780190129⟩,⟨true,4769927462⟩⟩,
        ⟨⟨false,489137213⟩,⟨false,490458499⟩⟩, ⟨⟨true,51051812⟩,⟨true,50884744⟩⟩,
        ⟨⟨false,5402508⟩,⟨false,5423806⟩⟩, ⟨⟨true,582325⟩,⟨true,579182⟩⟩,
        ⟨⟨false,62619⟩,⟨false,63532⟩⟩, ⟨⟨true,7210⟩,⟨true,6551⟩⟩,
        ⟨⟨false,521⟩,⟨false,1154⟩⟩, ⟨⟨true,405⟩,⟨false,221⟩⟩], [
        ⟨⟨false,6450094488394⟩,⟨false,6451715765027⟩⟩,
        ⟨⟨true,511123715056⟩,⟨true,510599113121⟩⟩,
        ⟨⟨false,48960115840⟩,⟨false,49036970078⟩⟩, ⟨⟨true,4805761350⟩,⟨true,4795469948⟩⟩,
        ⟨⟨false,491849319⟩,⟨false,493175303⟩⟩, ⟨⟨true,51343396⟩,⟨true,51175641⟩⟩,
        ⟨⟨false,5434066⟩,⟨false,5455460⟩⟩, ⟨⟨true,585781⟩,⟨true,582628⟩⟩,
        ⟨⟨false,62998⟩,⟨false,63912⟩⟩, ⟨⟨true,7252⟩,⟨true,6593⟩⟩,
        ⟨⟨false,528⟩,⟨false,1155⟩⟩, ⟨⟨true,405⟩,⟨false,221⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6465285959035⟩,⟨false,6466911470647⟩⟩, [
        ⟨⟨false,6440787074319⟩,⟨false,6442432472684⟩⟩,
        ⟨⟨true,507489065121⟩,⟨true,506963044023⟩⟩,
        ⟨⟨false,48816594495⟩,⟨false,48893486517⟩⟩, ⟨⟨true,4771782696⟩,⟨true,4761500849⟩⟩,
        ⟨⟨false,489832246⟩,⟨false,491155599⟩⟩, ⟨⟨true,50994212⟩,⟨true,50826891⟩⟩,
        ⟨⟨false,5407274⟩,⟨false,5428642⟩⟩, ⟨⟨true,581951⟩,⟨true,578757⟩⟩,
        ⟨⟨false,62629⟩,⟨false,63590⟩⟩, ⟨⟨true,7226⟩,⟨true,6519⟩⟩,
        ⟨⟨false,505⟩,⟨false,1186⟩⟩, ⟨⟨true,421⟩,⟨false,253⟩⟩], [
        ⟨⟨false,6465285959035⟩,⟨false,6466911470647⟩⟩,
        ⟨⟨true,509878613645⟩,⟨true,509352886843⟩⟩,
        ⟨⟨false,49062456995⟩,⟨false,49139474673⟩⟩, ⟨⟨true,4797325016⟩,⟨true,4787014407⟩⟩,
        ⟨⟨false,492546754⟩,⟨false,493874809⟩⟩, ⟨⟨true,51285595⟩,⟨true,51117588⟩⟩,
        ⟨⟨false,5438850⟩,⟨false,5460314⟩⟩, ⟨⟨true,585404⟩,⟨true,582202⟩⟩,
        ⟨⟨false,63008⟩,⟨false,63970⟩⟩, ⟨⟨true,7268⟩,⟨true,6561⟩⟩,
        ⟨⟨false,512⟩,⟨false,1187⟩⟩, ⟨⟨true,421⟩,⟨false,253⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6475182277607⟩,⟨false,6476810981862⟩⟩, [
        ⟨⟨false,6450636448825⟩,⟨false,6452285081309⟩⟩,
        ⟨⟨true,506530117436⟩,⟨true,506003277107⟩⟩,
        ⟨⟨false,48910149909⟩,⟨false,48987175145⟩⟩, ⟨⟨true,4762636555⟩,⟨true,4752336351⟩⟩,
        ⟨⟨false,490728236⟩,⟨false,492053908⟩⟩, ⟨⟨true,50906278⟩,⟨true,50738636⟩⟩,
        ⟨⟨false,5415903⟩,⟨false,5437350⟩⟩, ⟨⟨true,581122⟩,⟨true,577877⟩⟩,
        ⟨⟨false,62690⟩,⟨false,63699⟩⟩, ⟨⟨true,7242⟩,⟨true,6487⟩⟩,
        ⟨⟨false,489⟩,⟨false,1218⟩⟩, ⟨⟨true,437⟩,⟨false,285⟩⟩], [
        ⟨⟨false,6475182277607⟩,⟨false,6476810981862⟩⟩,
        ⟨⟨true,508915076523⟩,⟨true,508388531989⟩⟩,
        ⟨⟨false,49156462002⟩,⟨false,49233613030⟩⟩, ⟨⟨true,4788134738⟩,⟨true,4777805736⟩⟩,
        ⟨⟨false,493447086⟩,⟨false,494777467⟩⟩, ⟨⟨true,51197234⟩,⟨true,51028903⟩⟩,
        ⟨⟨false,5447523⟩,⟨false,5469065⟩⟩, ⟨⟨true,584571⟩,⟨true,581319⟩⟩,
        ⟨⟨false,63069⟩,⟨false,64079⟩⟩, ⟨⟨true,7284⟩,⟨true,6529⟩⟩,
        ⟨⟨false,496⟩,⟨false,1219⟩⟩, ⟨⟨true,437⟩,⟨false,285⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6481575568785⟩,⟨false,6483206617829⟩⟩, [
        ⟨⟨false,6456989073375⟩,⟨false,6458640078297⟩⟩,
        ⟨⟨true,505813373813⟩,⟨true,505285940221⟩⟩,
        ⟨⟨false,48991142080⟩,⟨false,49068272992⟩⟩, ⟨⟨true,4753470351⟩,⟨true,4743153509⟩⟩,
        ⟨⟨false,491767213⟩,⟨false,493095324⟩⟩, ⟨⟨true,50788345⟩,⟨true,50620330⟩⟩,
        ⟨⟨false,5429291⟩,⟨false,5450828⟩⟩, ⟨⟨true,579619⟩,⟨true,576321⟩⟩,
        ⟨⟨false,62839⟩,⟨false,63897⟩⟩, ⟨⟨true,7246⟩,⟨true,6443⟩⟩,
        ⟨⟨false,473⟩,⟨false,1250⟩⟩, ⟨⟨true,453⟩,⟨false,317⟩⟩], [
        ⟨⟨false,6481575568785⟩,⟨false,6483206617829⟩⟩,
        ⟨⟨true,508193730376⟩,⟨true,507666593517⟩⟩,
        ⟨⟨false,49237975869⟩,⟨false,49315232742⟩⟩, ⟨⟨true,4778909307⟩,⟨true,4768563621⟩⟩,
        ⟨⟨false,494492795⟩,⟨false,495825622⟩⟩, ⟨⟨true,51078535⟩,⟨true,50909828⟩⟩,
        ⟨⟨false,5460998⟩,⟨false,5482632⟩⟩, ⟨⟨true,583057⟩,⟨true,579751⟩⟩,
        ⟨⟨false,63219⟩,⟨false,64280⟩⟩, ⟨⟨true,7288⟩,⟨true,6485⟩⟩,
        ⟨⟨false,480⟩,⟨false,1251⟩⟩, ⟨⟨true,453⟩,⟨false,317⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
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
    ⟨true, ⟨⟨false,4929416007058⟩,⟨false,4935350891199⟩⟩, [
        ⟨⟨false,4901115293168⟩,⟨false,4907055559148⟩⟩,
        ⟨⟨true,526237940042⟩,⟨true,525190449062⟩⟩,
        ⟨⟨false,56354012645⟩,⟨false,56511104283⟩⟩, ⟨⟨true,6076732847⟩,⟨true,6054986865⟩⟩,
        ⟨⟨false,651441246⟩,⟨false,654311582⟩⟩, ⟨⟨true,70545588⟩,⟨true,70178400⟩⟩,
        ⟨⟨false,7569881⟩,⟨false,7615848⟩⟩, ⟨⟨true,823243⟩,⟨true,817554⟩⟩,
        ⟨⟨false,88391⟩,⟨false,89113⟩⟩, ⟨⟨true,9678⟩,⟨true,9551⟩⟩,
        ⟨⟨false,1014⟩,⟨false,1073⟩⟩, ⟨⟨true,140⟩,⟨true,88⟩⟩], [
        ⟨⟨false,4929416007058⟩,⟨false,4935350891199⟩⟩,
        ⟨⟨true,529280608453⟩,⟨true,528231256679⟩⟩,
        ⟨⟨false,56681168139⟩,⟨false,56838725842⟩⟩, ⟨⟨true,6112056116⟩,⟨true,6090230912⟩⟩,
        ⟨⟨false,655242922⟩,⟨false,658124983⟩⟩, ⟨⟨true,70957797⟩,⟨true,70588994⟩⟩,
        ⟨⟨false,7614277⟩,⟨false,7660466⟩⟩, ⟨⟨true,828077⟩,⟨true,822361⟩⟩,
        ⟨⟨false,88912⟩,⟨false,89641⟩⟩, ⟨⟨true,9735⟩,⟨true,9607⟩⟩,
        ⟨⟨false,1019⟩,⟨false,1079⟩⟩, ⟨⟨true,141⟩,⟨true,89⟩⟩, ⟨⟨true,14⟩,⟨false,38⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,8074703155899⟩,⟨false,8083956478243⟩⟩, [
        ⟨⟨false,8032677403536⟩,⟨false,8041942258171⟩⟩,
        ⟨⟨true,819168225333⟩,⟨true,817561185075⟩⟩,
        ⟨⟨false,83699605165⟩,⟨false,83932712293⟩⟩, ⟨⟨true,8648302524⟩,⟨true,8617179600⟩⟩,
        ⟨⟨false,891930806⟩,⟨false,895896300⟩⟩, ⟨⟨true,93280553⟩,⟨true,92789829⟩⟩,
        ⟨⟨false,9699446⟩,⟨false,9759043⟩⟩, ⟨⟨true,1025632⟩,⟨true,1018437⟩⟩,
        ⟨⟨false,107355⟩,⟨false,108270⟩⟩, ⟨⟨true,11514⟩,⟨true,11323⟩⟩,
        ⟨⟨false,1158⟩,⟨false,1271⟩⟩, ⟨⟨true,182⟩,⟨true,79⟩⟩], [
        ⟨⟨false,8074703155899⟩,⟨false,8083956478243⟩⟩,
        ⟨⟨true,823497447501⟩,⟨true,821887993106⟩⟩,
        ⟨⟨false,84147466614⟩,⟨false,84381199424⟩⟩, ⟨⟨true,8695000243⟩,⟨true,8663772816⟩⟩,
        ⟨⟨false,896801376⟩,⟨false,900781955⟩⟩, ⟨⟨true,93794014⟩,⟨true,93301259⟩⟩,
        ⟨⟨false,9753369⟩,⟨false,9813236⟩⟩, ⟨⟨true,1031373⟩,⟨true,1024143⟩⟩,
        ⟨⟨false,107962⟩,⟨false,108885⟩⟩, ⟨⟨true,11580⟩,⟨true,11387⟩⟩,
        ⟨⟨false,1164⟩,⟨false,1277⟩⟩, ⟨⟨true,183⟩,⟨true,80⟩⟩, ⟨⟨true,30⟩,⟨false,70⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,10065227888622⟩,⟨false,10076285014462⟩⟩, [
        ⟨⟨false,10016896478785⟩,⟨false,10027969848120⟩⟩,
        ⟨⟨true,977184731411⟩,⟨true,975284311058⟩⟩,
        ⟨⟨false,96268280306⟩,⟨false,96536921992⟩⟩, ⟨⟨true,9656180050⟩,⟨true,9621228579⟩⟩,
        ⟨⟨false,972333689⟩,⟨false,976686583⟩⟩, ⟨⟨true,99772105⟩,⟨true,99243640⟩⟩,
        ⟨⟨false,10218666⟩,⟨false,10281878⟩⟩, ⟨⟨true,1067853⟩,⟨true,1060289⟩⟩,
        ⟨⟨false,110716⟩,⟨false,111708⟩⟩, ⟨⟨true,11816⟩,⟨true,11573⟩⟩,
        ⟨⟨false,1155⟩,⟨false,1317⟩⟩, ⟨⟨true,214⟩,⟨true,63⟩⟩], [
        ⟨⟨false,10065227888622⟩,⟨false,10076285014462⟩⟩,
        ⟨⟨true,982017804336⟩,⟨true,980114849945⟩⟩,
        ⟨⟨false,96756480114⟩,⟨false,97025797558⟩⟩, ⟨⟨true,9706123023⟩,⟨true,9671059722⟩⟩,
        ⟨⟨false,977464769⟩,⟨false,981833608⟩⟩, ⟨⟨true,100306661⟩,⟨true,99776081⟩⟩,
        ⟨⟨false,10274287⟩,⟨false,10337774⟩⟩, ⟨⟨true,1073731⟩,⟨true,1066133⟩⟩,
        ⟨⟨false,111333⟩,⟨false,112333⟩⟩, ⟨⟨true,11883⟩,⟨true,11639⟩⟩,
        ⟨⟨false,1161⟩,⟨false,1323⟩⟩, ⟨⟨true,215⟩,⟨true,64⟩⟩, ⟨⟨true,46⟩,⟨false,102⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,11314673348243⟩,⟨false,11326676810513⟩⟩, [
        ⟨⟨false,11263646129061⟩,⟨false,11275668850992⟩⟩,
        ⟨⟨true,1059043086868⟩,⟨true,1056991225734⟩⟩,
        ⟨⟨false,101643003192⟩,⟨false,101927616802⟩⟩,
        ⟨⟨true,10012484069⟩,⟨true,9976071895⟩⟩, ⟨⟨false,995844089⟩,⟨false,1000321334⟩⟩,
        ⟨⟨true,101345344⟩,⟨true,100806704⟩⟩, ⟨⟨false,10322918⟩,⟨false,10386965⟩⟩,
        ⟨⟨true,1074913⟩,⟨true,1067245⟩⟩, ⟨⟨false,111162⟩,⟨false,112205⟩⟩,
        ⟨⟨true,11872⟩,⟨true,11580⟩⟩, ⟨⟨false,1139⟩,⟨false,1349⟩⟩, ⟨⟨true,246⟩,⟨true,47⟩⟩], [
        ⟨⟨false,11314673348243⟩,⟨false,11326676810513⟩⟩,
        ⟨⟨true,1064054144906⟩,⟨true,1061999744886⟩⟩,
        ⟨⟨false,102142995280⟩,⟨false,102428298783⟩⟩,
        ⟨⟨true,10063212935⟩,⟨true,10026687049⟩⟩, ⟨⟨false,1001027468⟩,⟨false,1005520850⟩⟩,
        ⟨⟨true,101883417⟩,⟨true,101342646⟩⟩, ⟨⟨false,10378775⟩,⟨false,10443098⟩⟩,
        ⟨⟨true,1080808⟩,⟨true,1073107⟩⟩, ⟨⟨false,111780⟩,⟨false,112830⟩⟩,
        ⟨⟨true,11939⟩,⟨true,11646⟩⟩, ⟨⟨false,1145⟩,⟨false,1355⟩⟩, ⟨⟨true,247⟩,⟨true,48⟩⟩,
        ⟨⟨true,62⟩,⟨false,134⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,12092547740388⟩,⟨false,12105024680333⟩⟩, [
        ⟨⟨false,12040480621994⟩,⟨false,12052978493922⟩⟩,
        ⟨⟨true,1099130626086⟩,⟨true,1097001688914⟩⟩,
        ⟨⟨false,103716307996⟩,⟨false,104007724233⟩⟩,
        ⟨⟨true,10121061796⟩,⟨true,10084144241⟩⟩, ⟨⟨false,1001509483⟩,⟨false,1006021387⟩⟩,
        ⟨⟨true,101646237⟩,⟨true,101105298⟩⟩, ⟨⟨false,10338721⟩,⟨false,10402946⟩⟩,
        ⟨⟨true,1075789⟩,⟨true,1068064⟩⟩, ⟨⟨false,111182⟩,⟨false,112275⟩⟩,
        ⟨⟨true,11904⟩,⟨true,11564⟩⟩, ⟨⟨false,1123⟩,⟨false,1381⟩⟩, ⟨⟨true,278⟩,⟨true,31⟩⟩], [
        ⟨⟨false,12092547740388⟩,⟨false,12105024680333⟩⟩,
        ⟨⟨true,1104195878428⟩,⟨true,1102064413539⟩⟩,
        ⟨⟨false,104219141668⟩,⟨false,104511251308⟩⟩,
        ⟨⟨true,10171940840⟩,⟨true,10134909172⟩⟩, ⟨⟨false,1006700796⟩,⟨false,1011228872⟩⟩,
        ⟨⟨true,102184734⟩,⟨true,101641662⟩⟩, ⟨⟨false,10394603⟩,⟨false,10459103⟩⟩,
        ⟨⟨true,1081685⟩,⟨true,1073926⟩⟩, ⟨⟨false,111800⟩,⟨false,112900⟩⟩,
        ⟨⟨true,11971⟩,⟨true,11630⟩⟩, ⟨⟨false,1129⟩,⟨false,1387⟩⟩, ⟨⟨true,279⟩,⟨true,32⟩⟩,
        ⟨⟨true,78⟩,⟨false,166⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,12572882583921⟩,⟨false,12585580489341⟩⟩, [
        ⟨⟨false,12520474739278⟩,⟨false,12533194373241⟩⟩,
        ⟨⟨true,1117118778295⟩,⟨true,1114950911509⟩⟩,
        ⟨⟨false,104395373739⟩,⟨false,104689467160⟩⟩,
        ⟨⟨true,10147187828⟩,⟨true,10110120024⟩⟩, ⟨⟨false,1002513415⟩,⟨false,1007033072⟩⟩,
        ⟨⟨true,101685807⟩,⟨true,101144456⟩⟩, ⟨⟨false,10340239⟩,⟨false,10404528⟩⟩,
        ⟨⟨true,1075876⟩,⟨true,1068101⟩⟩, ⟨⟨false,111166⟩,⟨false,112307⟩⟩,
        ⟨⟨true,11936⟩,⟨true,11548⟩⟩, ⟨⟨false,1107⟩,⟨false,1413⟩⟩, ⟨⟨true,310⟩,⟨true,15⟩⟩], [
        ⟨⟨false,12572882583921⟩,⟨false,12585580489341⟩⟩,
        ⟨⟨true,1122197057917⟩,⟨true,1120026669523⟩⟩,
        ⟨⟨false,104898711140⟩,⟨false,105193498701⟩⟩,
        ⟨⟨true,10198086602⟩,⟨true,10160904605⟩⟩, ⟨⟨false,1007705499⟩,⟨false,1012241336⟩⟩,
        ⟨⟨true,102224335⟩,⟨true,101680852⟩⟩, ⟨⟨false,10396121⟩,⟨false,10460686⟩⟩,
        ⟨⟨true,1081772⟩,⟨true,1073963⟩⟩, ⟨⟨false,111784⟩,⟨false,112932⟩⟩,
        ⟨⟨true,12003⟩,⟨true,11614⟩⟩, ⟨⟨false,1113⟩,⟨false,1419⟩⟩, ⟨⟨true,311⟩,⟨true,16⟩⟩,
        ⟨⟨true,94⟩,⟨false,198⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,12867068009333⟩,⟨false,12879857533586⟩⟩, [
        ⟨⟨false,12814578143294⟩,⟨false,12827389698527⟩⟩,
        ⟨⟨true,1123963727413⟩,⟨true,1121776109899⟩⟩,
        ⟨⟨false,104558632190⟩,⟨false,104853638887⟩⟩,
        ⟨⟨true,10151232723⟩,⟨true,10114131135⟩⟩, ⟨⟨false,1002614251⟩,⟨false,1007135088⟩⟩,
        ⟨⟨true,101688450⟩,⟨true,101147022⟩⟩, ⟨⟨false,10340282⟩,⟨false,10404619⟩⟩,
        ⟨⟨true,1075908⟩,⟨true,1068085⟩⟩, ⟨⟨false,111150⟩,⟨false,112339⟩⟩,
        ⟨⟨true,11968⟩,⟨true,11532⟩⟩, ⟨⟨false,1091⟩,⟨false,1445⟩⟩, ⟨⟨true,342⟩,⟨false,1⟩⟩], [
        ⟨⟨false,12867068009333⟩,⟨false,12879857533586⟩⟩,
        ⟨⟨true,1129044020622⟩,⟨true,1126853882959⟩⟩,
        ⟨⟨false,105062020255⟩,⟨false,105357721208⟩⟩,
        ⟨⟨true,10202132805⟩,⟨true,10164917016⟩⟩, ⟨⟨false,1007806370⟩,⟨false,1012343388⟩⟩,
        ⟨⟨true,102226980⟩,⟨true,101683419⟩⟩, ⟨⟨false,10396164⟩,⟨false,10460777⟩⟩,
        ⟨⟨true,1081804⟩,⟨true,1073947⟩⟩, ⟨⟨false,111768⟩,⟨false,112964⟩⟩,
        ⟨⟨true,12035⟩,⟨true,11598⟩⟩, ⟨⟨false,1097⟩,⟨false,1451⟩⟩, ⟨⟨true,343⟩,⟨true,0⟩⟩,
        ⟨⟨true,110⟩,⟨false,230⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,13045774636445⟩,⟨false,13058593273225⟩⟩, [
        ⟨⟨false,12993276049330⟩,⟨false,13006116779570⟩⟩,
        ⟨⟨true,1125571761880⟩,⟨true,1123373887180⟩⟩,
        ⟨⟨false,104575906802⟩,⟨false,104871122374⟩⟩,
        ⟨⟨true,10151442146⟩,⟨true,10114336821⟩⟩, ⟨⟨false,1002616824⟩,⟨false,1007137758⟩⟩,
        ⟨⟨true,101688512⟩,⟨true,101147034⟩⟩, ⟨⟨false,10340266⟩,⟨false,10404651⟩⟩,
        ⟨⟨true,1075940⟩,⟨true,1068069⟩⟩, ⟨⟨false,111134⟩,⟨false,112371⟩⟩,
        ⟨⟨true,12000⟩,⟨true,11516⟩⟩, ⟨⟨false,1075⟩,⟨false,1477⟩⟩, ⟨⟨true,374⟩,⟨false,17⟩⟩], [
        ⟨⟨false,13045774636445⟩,⟨false,13058593273225⟩⟩,
        ⟨⟨true,1130652158869⟩,⟨true,1128451764021⟩⟩,
        ⟨⟨false,105079296170⟩,⟨false,105375206012⟩⟩,
        ⟨⟨true,10202342247⟩,⟨true,10165122719⟩⟩, ⟨⟨false,1007808943⟩,⟨false,1012346058⟩⟩,
        ⟨⟨true,102227042⟩,⟨true,101683431⟩⟩, ⟨⟨false,10396148⟩,⟨false,10460809⟩⟩,
        ⟨⟨true,1081836⟩,⟨true,1073931⟩⟩, ⟨⟨false,111752⟩,⟨false,112996⟩⟩,
        ⟨⟨true,12067⟩,⟨true,11582⟩⟩, ⟨⟨false,1081⟩,⟨false,1483⟩⟩, ⟨⟨true,375⟩,⟨false,16⟩⟩,
        ⟨⟨true,126⟩,⟨false,262⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,13153439101588⟩,⟨false,13166274277202⟩⟩, [
        ⟨⟨false,13100938031883⟩,⟨false,13113795326984⟩⟩,
        ⟨⟨true,1124995955076⟩,⟨true,1122792089398⟩⟩,
        ⟨⟨false,104580809956⟩,⟨false,104876097319⟩⟩,
        ⟨⟨true,10151395101⟩,⟨true,10114288760⟩⟩, ⟨⟨false,1002617291⟩,⟨false,1007138282⟩⟩,
        ⟨⟨true,101688527⟩,⟨true,101147001⟩⟩, ⟨⟨false,10340250⟩,⟨false,10404683⟩⟩,
        ⟨⟨true,1075957⟩,⟨true,1068038⟩⟩, ⟨⟨false,111118⟩,⟨false,112403⟩⟩,
        ⟨⟨true,12017⟩,⟨true,11485⟩⟩, ⟨⟨false,1059⟩,⟨false,1509⟩⟩, ⟨⟨true,391⟩,⟨false,48⟩⟩], [
        ⟨⟨false,13153439101588⟩,⟨false,13166274277202⟩⟩,
        ⟨⟨true,1130076328175⟩,⟨true,1127869942573⟩⟩,
        ⟨⟨false,105084199570⟩,⟨false,105380181204⟩⟩,
        ⟨⟨true,10202295198⟩,⟨true,10165074656⟩⟩, ⟨⟨false,1007809410⟩,⟨false,1012346582⟩⟩,
        ⟨⟨true,102227057⟩,⟨true,101683398⟩⟩, ⟨⟨false,10396132⟩,⟨false,10460841⟩⟩,
        ⟨⟨true,1081853⟩,⟨true,1073900⟩⟩, ⟨⟨false,111736⟩,⟨false,113028⟩⟩,
        ⟨⟨true,12084⟩,⟨true,11551⟩⟩, ⟨⟨false,1065⟩,⟨false,1515⟩⟩, ⟨⟨true,392⟩,⟨false,47⟩⟩,
        ⟨⟨true,142⟩,⟨false,294⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,13217768606023⟩,⟨false,13230623839875⟩⟩, [
        ⟨⟨false,13165254343266⟩,⟨false,13178131764500⟩⟩,
        ⟨⟨true,1123724473717⟩,⟨true,1121516574567⟩⟩,
        ⟨⟨false,104607050534⟩,⟨false,104902486908⟩⟩,
        ⟨⟨true,10150832001⟩,⟨true,10113720898⟩⟩, ⟨⟨false,1002629779⟩,⟨false,1007150948⟩⟩,
        ⟨⟨true,101688264⟩,⟨true,101146687⟩⟩, ⟨⟨false,10340236⟩,⟨false,10404717⟩⟩,
        ⟨⟨true,1075973⟩,⟨true,1068006⟩⟩, ⟨⟨false,111102⟩,⟨false,112435⟩⟩,
        ⟨⟨true,12033⟩,⟨true,11453⟩⟩, ⟨⟨false,1043⟩,⟨false,1541⟩⟩, ⟨⟨true,407⟩,⟨false,80⟩⟩], [
        ⟨⟨false,13217768606023⟩,⟨false,13230623839875⟩⟩,
        ⟨⟨true,1128804563655⟩,⟨true,1126594145355⟩⟩,
        ⟨⟨false,105110446435⟩,⟨false,105406577079⟩⟩,
        ⟨⟨true,10201731955⟩,⟨true,10164506648⟩⟩, ⟨⟨false,1007821903⟩,⟨false,1012359249⟩⟩,
        ⟨⟨true,102226794⟩,⟨true,101683084⟩⟩, ⟨⟨false,10396118⟩,⟨false,10460875⟩⟩,
        ⟨⟨true,1081869⟩,⟨true,1073868⟩⟩, ⟨⟨false,111720⟩,⟨false,113060⟩⟩,
        ⟨⟨true,12100⟩,⟨true,11519⟩⟩, ⟨⟨false,1049⟩,⟨false,1547⟩⟩, ⟨⟨true,408⟩,⟨false,79⟩⟩,
        ⟨⟨true,158⟩,⟨false,326⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,13255891821591⟩,⟨false,13268765140864⟩⟩, [
        ⟨⟨false,13203354774601⟩,⟨false,13216250351360⟩⟩,
        ⟨⟨true,1122418902143⟩,⟨true,1120208170505⟩⟩,
        ⟨⟨false,104652446332⟩,⟨false,104948059157⟩⟩,
        ⟨⟨true,10149230727⟩,⟨true,10112110793⟩⟩, ⟨⟨false,1002687024⟩,⟨false,1007208646⟩⟩,
        ⟨⟨true,101686215⟩,⟨true,101144568⟩⟩, ⟨⟨false,10340288⟩,⟨false,10404818⟩⟩,
        ⟨⟨true,1075989⟩,⟨true,1067974⟩⟩, ⟨⟨false,111086⟩,⟨false,112467⟩⟩,
        ⟨⟨true,12049⟩,⟨true,11421⟩⟩, ⟨⟨false,1027⟩,⟨false,1573⟩⟩, ⟨⟨true,423⟩,⟨false,112⟩⟩], [
        ⟨⟨false,13255891821591⟩,⟨false,13268765140864⟩⟩,
        ⟨⟨true,1127498188462⟩,⟨true,1125284938708⟩⟩,
        ⟨⟨false,105155870976⟩,⟨false,105452178075⟩⟩,
        ⟨⟨true,10200129639⟩,⟨true,10162895502⟩⟩, ⟨⟨false,1007879188⟩,⟨false,1012416984⟩⟩,
        ⟨⟨true,102224743⟩,⟨true,101680965⟩⟩, ⟨⟨false,10396170⟩,⟨false,10460977⟩⟩,
        ⟨⟨true,1081885⟩,⟨true,1073836⟩⟩, ⟨⟨false,111704⟩,⟨false,113092⟩⟩,
        ⟨⟨true,12116⟩,⟨true,11487⟩⟩, ⟨⟨false,1033⟩,⟨false,1579⟩⟩, ⟨⟨true,424⟩,⟨false,111⟩⟩,
        ⟨⟨true,174⟩,⟨false,358⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,13278300195535⟩,⟨false,13291187887193⟩⟩, [
        ⟨⟨false,13225736173698⟩,⟨false,13238646178313⟩⟩,
        ⟨⟨true,1121325796467⟩,⟨true,1119113033260⟩⟩,
        ⟨⟨false,104706221585⟩,⟨false,105002005701⟩⟩,
        ⟨⟨true,10146565918⟩,⟨true,10109434105⟩⟩, ⟨⟨false,1002820009⟩,⟨false,1007342425⟩⟩,
        ⟨⟨true,101679553⟩,⟨true,101137812⟩⟩, ⟨⟨false,10340604⟩,⟨false,10405182⟩⟩,
        ⟨⟨true,1075997⟩,⟨true,1067934⟩⟩, ⟨⟨false,111070⟩,⟨false,112499⟩⟩,
        ⟨⟨true,12065⟩,⟨true,11389⟩⟩, ⟨⟨false,1011⟩,⟨false,1605⟩⟩, ⟨⟨true,439⟩,⟨false,144⟩⟩], [
        ⟨⟨false,13278300195535⟩,⟨false,13291187887193⟩⟩,
        ⟨⟨true,1126403746125⟩,⟨true,1124188465708⟩⟩,
        ⟨⟨false,105209712945⟩,⟨false,105506191370⟩⟩,
        ⟨⟨true,10197461478⟩,⟨true,10160215454⟩⟩, ⟨⟨false,1008012341⟩,⟨false,1012550934⟩⟩,
        ⟨⟨true,102218073⟩,⟨true,101674201⟩⟩, ⟨⟨false,10396486⟩,⟨false,10461341⟩⟩,
        ⟨⟨true,1081893⟩,⟨true,1073796⟩⟩, ⟨⟨false,111688⟩,⟨false,113124⟩⟩,
        ⟨⟨true,12132⟩,⟨true,11455⟩⟩, ⟨⟨false,1017⟩,⟨false,1611⟩⟩, ⟨⟨true,440⟩,⟨false,143⟩⟩,
        ⟨⟨true,190⟩,⟨false,390⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,13291364089895⟩,⟨false,13304262399612⟩⟩, [
        ⟨⟨false,13238773595668⟩,⟨false,13251694255513⟩⟩,
        ⟨⟨true,1120498078716⟩,⟨true,1118283832418⟩⟩,
        ⟨⟨false,104758999069⟩,⟨false,105054934471⟩⟩,
        ⟨⟨true,10143185950⟩,⟨true,10106040828⟩⟩, ⟨⟨false,1003037396⟩,⟨false,1007560929⟩⟩,
        ⟨⟨true,101665533⟩,⟨true,101123660⟩⟩, ⟨⟨false,10341490⟩,⟨false,10406124⟩⟩,
        ⟨⟨true,1075961⟩,⟨true,1067850⟩⟩, ⟨⟨false,111054⟩,⟨false,112531⟩⟩,
        ⟨⟨true,12081⟩,⟨true,11357⟩⟩, ⟨⟨false,995⟩,⟨false,1637⟩⟩, ⟨⟨true,455⟩,⟨false,176⟩⟩], [
        ⟨⟨false,13291364089895⟩,⟨false,13304262399612⟩⟩,
        ⟨⟨true,1125574332995⟩,⟨true,1123357570106⟩⟩,
        ⟨⟨false,105262599476⟩,⟨false,105559229266⟩⟩,
        ⟨⟨true,10194074465⟩,⟨true,10156815123⟩⟩, ⟨⟨false,1008230188⟩,⟨false,1012769894⟩⟩,
        ⟨⟨true,102204023⟩,⟨true,101660018⟩⟩, ⟨⟨false,10397374⟩,⟨false,10462285⟩⟩,
        ⟨⟨true,1081857⟩,⟨true,1073711⟩⟩, ⟨⟨false,111672⟩,⟨false,113156⟩⟩,
        ⟨⟨true,12148⟩,⟨true,11423⟩⟩, ⟨⟨false,1001⟩,⟨false,1643⟩⟩, ⟨⟨true,456⟩,⟨false,175⟩⟩,
        ⟨⟨true,206⟩,⟨false,422⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,13298918081077⟩,⟨false,13311823858522⟩⟩, [
        ⟨⟨false,13246304410137⟩,⟨false,13259232559043⟩⟩,
        ⟨⟨true,1119909095711⟩,⟨true,1117693768815⟩⟩,
        ⟨⟨false,104805196291⟩,⟨false,105101257690⟩⟩,
        ⟨⟨true,10139551944⟩,⟨true,10102393515⟩⟩, ⟨⟨false,1003324080⟩,⟨false,1007848951⟩⟩,
        ⟨⟨true,101642872⟩,⟨true,101100827⟩⟩, ⟨⟨false,10343267⟩,⟨false,10407958⟩⟩,
        ⟨⟨true,1075841⟩,⟨true,1067682⟩⟩, ⟨⟨false,111040⟩,⟨false,112565⟩⟩,
        ⟨⟨true,12097⟩,⟨true,11325⟩⟩, ⟨⟨false,979⟩,⟨false,1669⟩⟩, ⟨⟨true,471⟩,⟨false,208⟩⟩], [
        ⟨⟨false,13298918081077⟩,⟨false,13311823858522⟩⟩,
        ⟨⟨true,1124983526783⟩,⟨true,1122765683360⟩⟩,
        ⟨⟨false,105308940531⟩,⟨false,105605696454⟩⟩,
        ⟨⟨true,10190429078⟩,⟨true,10153156407⟩⟩, ⟨⟨false,1008517776⟩,⟨false,1013058821⟩⟩,
        ⟨⟨true,102181290⟩,⟨true,101637114⟩⟩, ⟨⟨false,10399156⟩,⟨false,10464129⟩⟩,
        ⟨⟨true,1081737⟩,⟨true,1073542⟩⟩, ⟨⟨false,111658⟩,⟨false,113190⟩⟩,
        ⟨⟨true,12164⟩,⟨true,11391⟩⟩, ⟨⟨false,985⟩,⟨false,1675⟩⟩, ⟨⟨true,472⟩,⟨false,207⟩⟩,
        ⟨⟨true,222⟩,⟨false,454⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,13303250413605⟩,⟨false,13316161254640⟩⟩, [
        ⟨⟨false,13250617976653⟩,⟨false,13263551199143⟩⟩,
        ⟨⟨true,1119507910709⟩,⟨true,1117291810630⟩⟩,
        ⟨⟨false,104842585916⟩,⟨false,105138748199⟩⟩,
        ⟨⟨true,10136060154⟩,⟨true,10098889379⟩⟩, ⟨⟨false,1003650847⟩,⟨false,1008177167⟩⟩,
        ⟨⟨true,101612249⟩,⟨true,101070001⟩⟩, ⟨⟨false,10346123⟩,⟨false,10410879⟩⟩,
        ⟨⟨true,1075594⟩,⟨true,1067386⟩⟩, ⟨⟨false,111042⟩,⟨false,112616⟩⟩,
        ⟨⟨true,12113⟩,⟨true,11293⟩⟩, ⟨⟨false,963⟩,⟨false,1701⟩⟩, ⟨⟨true,487⟩,⟨false,240⟩⟩], [
        ⟨⟨false,13303250413605⟩,⟨false,13316161254640⟩⟩,
        ⟨⟨true,1124580589175⟩,⟨true,1122361972129⟩⟩,
        ⟨⟨false,105346494175⟩,⟨false,105643351157⟩⟩,
        ⟨⟨true,10186921908⟩,⟨true,10149636860⟩⟩, ⟨⟨false,1008845987⟩,⟨false,1013388486⟩⟩,
        ⟨⟨true,102150532⟩,⟨true,101606149⟩⟩, ⟨⟨false,10402025⟩,⟨false,10467062⟩⟩,
        ⟨⟨true,1081489⟩,⟨true,1073244⟩⟩, ⟨⟨false,111661⟩,⟨false,113241⟩⟩,
        ⟨⟨true,12180⟩,⟨true,11359⟩⟩, ⟨⟨false,969⟩,⟨false,1707⟩⟩, ⟨⟨true,488⟩,⟨false,239⟩⟩,
        ⟨⟨true,238⟩,⟨false,486⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,13305714798781⟩,⟨false,13318628975150⟩⟩, [
        ⟨⟨false,13253068021215⟩,⟨false,13266004581871⟩⟩,
        ⟨⟨true,1119243614137⟩,⟨true,1117026972301⟩⟩,
        ⟨⟨false,104871141009⟩,⟨false,105167381831⟩⟩,
        ⟨⟨true,10132970250⟩,⟨true,10095788668⟩⟩, ⟨⟨false,1003985708⟩,⟨false,1008513482⟩⟩,
        ⟨⟨true,101575919⟩,⟨true,101033447⟩⟩, ⟨⟨false,10350051⟩,⟨false,10414875⟩⟩,
        ⟨⟨true,1075188⟩,⟨true,1066927⟩⟩, ⟨⟨false,111065⟩,⟨false,112687⟩⟩,
        ⟨⟨true,12129⟩,⟨true,11261⟩⟩, ⟨⟨false,947⟩,⟨false,1733⟩⟩, ⟨⟨true,503⟩,⟨false,272⟩⟩], [
        ⟨⟨false,13305714798781⟩,⟨false,13318628975150⟩⟩,
        ⟨⟨true,1124314740784⟩,⟨true,1122095581183⟩⟩,
        ⟨⟨false,105375217455⟩,⟨false,105672153182⟩⟩,
        ⟨⟨true,10183813745⟩,⟨true,10146517855⟩⟩, ⟨⟨false,1009182833⟩,⟨false,1013726795⟩⟩,
        ⟨⟨true,102113988⟩,⟨true,101569378⟩⟩, ⟨⟨false,10405975⟩,⟨false,10471085⟩⟩,
        ⟨⟨true,1081078⟩,⟨true,1072785⟩⟩, ⟨⟨false,111684⟩,⟨false,113313⟩⟩,
        ⟨⟨true,12196⟩,⟨true,11327⟩⟩, ⟨⟨false,953⟩,⟨false,1739⟩⟩, ⟨⟨true,504⟩,⟨false,271⟩⟩,
        ⟨⟨true,254⟩,⟨false,518⟩⟩, ⟨⟨true,385⟩,⟨false,383⟩⟩, ⟨⟨true,256⟩,⟨false,512⟩⟩]⟩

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
        (hz : (⟨⟨false,1089694559671⟩,⟨false,1099511627776⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,1089694559671⟩,⟨false,1099511627776⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z111B1
