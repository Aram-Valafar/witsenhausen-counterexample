import Discharge.CalEarly.P3Z20D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z20B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z20D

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

private def midA : Iv := ⟨⟨false,22418070366315⟩,⟨false,22420109494829⟩⟩
private def halfA : Iv := ⟨⟨false,4006836109165⟩,⟨false,4006899456649⟩⟩
private def midB : Iv := ⟨⟨false,30598480851948⟩,⟨false,30599532089948⟩⟩
private def halfB : Iv := ⟨⟨false,4172523138468⟩,⟨false,4173574376468⟩⟩
private def midDiff : Iv := ⟨⟨true,8180410485636⟩,⟨true,8179422595116⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4133825453598⟩,⟨true,4133773202323⟩⟩,
    ⟨⟨false,131927740056⟩,⟨false,131928667880⟩⟩, ⟨⟨false,1167860099⟩,⟨false,1167951003⟩⟩,
    ⟨⟨true,13628303⟩,⟨true,13628172⟩⟩, ⟨⟨true,1036511⟩,⟨true,1036419⟩⟩,
    ⟨⟨false,10989⟩,⟨false,10993⟩⟩, ⟨⟨false,1336⟩,⟨false,1340⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4133770425342⟩,⟨false,4133828266516⟩⟩,
    ⟨⟨false,132790590319⟩,⟨false,132826613681⟩⟩, ⟨⟨false,1473922660⟩,⟨false,1474594966⟩⟩,
    ⟨⟨true,12769834⟩,⟨true,12757022⟩⟩, ⟨⟨true,1341371⟩,⟨true,1340085⟩⟩,
    ⟨⟨false,6010⟩,⟨false,6033⟩⟩, ⟨⟨false,2091⟩,⟨false,2099⟩⟩, ⟨⟨false,22⟩,⟨false,26⟩⟩,
    ⟨⟨true,5⟩,⟨true,2⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1771646909418⟩,⟨false,1772226867363⟩⟩, [
        ⟨⟨false,1760536579988⟩,⟨false,1761121767344⟩⟩,
        ⟨⟨true,197410919883⟩,⟨true,197254909128⟩⟩,
        ⟨⟨false,22131335013⟩,⟨false,22159212199⟩⟩, ⟨⟨true,2490771847⟩,⟨true,2486448791⟩⟩,
        ⟨⟨false,279729136⟩,⟨false,280352412⟩⟩, ⟨⟨true,31597946⟩,⟨true,31511953⟩⟩,
        ⟨⟨false,3554537⟩,⟨false,3566083⟩⟩, ⟨⟨true,403002⟩,⟨true,401461⟩⟩,
        ⟨⟨false,45387⟩,⟨false,45613⟩⟩, ⟨⟨true,5189⟩,⟨true,5118⟩⟩,
        ⟨⟨false,557⟩,⟨false,612⟩⟩, ⟨⟨true,92⟩,⟨true,41⟩⟩], [
        ⟨⟨false,1771646909418⟩,⟨false,1772226867363⟩⟩,
        ⟨⟨true,198659182815⟩,⟨true,198503161239⟩⟩,
        ⟨⟨false,22271766342⟩,⟨false,22299713478⟩⟩, ⟨⟨true,2506607587⟩,⟨true,2502268750⟩⟩,
        ⟨⟨false,281513643⟩,⟨false,282139610⟩⟩, ⟨⟨true,31799909⟩,⟨true,31713509⟩⟩,
        ⟨⟨false,3577334⟩,⟨false,3588938⟩⟩, ⟨⟨true,405592⟩,⟨true,404040⟩⟩,
        ⟨⟨false,45677⟩,⟨false,45909⟩⟩, ⟨⟨true,5223⟩,⟨true,5152⟩⟩,
        ⟨⟨false,560⟩,⟨false,615⟩⟩, ⟨⟨true,92⟩,⟨true,41⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3066913040036⟩,⟨false,3067867869727⟩⟩, [
        ⟨⟨false,3049639635664⟩,⟨false,3050603521308⟩⟩,
        ⟨⟨true,323239535737⟩,⟨true,322980425801⟩⟩,
        ⟨⟨false,34415746005⟩,⟨false,34460325515⟩⟩, ⟨⟨true,3695535995⟩,⟨true,3688912961⟩⟩,
        ⟨⟨false,397643579⟩,⟨false,398559232⟩⟩, ⟨⟨true,43216584⟩,⟨true,43095112⟩⟩,
        ⟨⟨false,4694354⟩,⟨false,4710098⟩⟩, ⟨⟨true,515852⟩,⟨true,513799⟩⟩,
        ⟨⟨false,56460⟩,⟨false,56781⟩⟩, ⟨⟨true,6316⟩,⟨true,6189⟩⟩,
        ⟨⟨false,640⟩,⟨false,747⟩⟩, ⟨⟨true,128⟩,⟨true,28⟩⟩], [
        ⟨⟨false,3066913040036⟩,⟨false,3067867869727⟩⟩,
        ⟨⟨true,325091037780⟩,⟨true,324831957428⟩⟩,
        ⟨⟨false,34615335789⟩,⟨false,34660014837⟩⟩, ⟨⟨true,3717189417⟩,⟨true,3710544320⟩⟩,
        ⟨⟨false,399999953⟩,⟨false,400919261⟩⟩, ⟨⟨true,43475044⟩,⟨true,43353044⟩⟩,
        ⟨⟨false,4722719⟩,⟨false,4738533⟩⟩, ⟨⟨true,518996⟩,⟨true,516930⟩⟩,
        ⟨⟨false,56805⟩,⟨false,57133⟩⟩, ⟨⟨true,6356⟩,⟨true,6229⟩⟩,
        ⟨⟨false,644⟩,⟨false,751⟩⟩, ⟨⟨true,128⟩,⟨true,28⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,4006070823984⟩,⟨false,4007261875329⟩⟩, [
        ⟨⟨false,3985560135491⟩,⟨false,3986762866000⟩⟩,
        ⟨⟨true,400939196358⟩,⟨true,400612265755⟩⟩,
        ⟨⟨false,40871542697⟩,⟨false,40925871507⟩⟩, ⟨⟨true,4234913864⟩,⟨true,4227125571⟩⟩,
        ⟨⟨false,442625072⟩,⟨false,443668424⟩⟩, ⟨⟨true,46998414⟩,⟨true,46863600⟩⟩,
        ⟨⟨false,5010812⟩,⟨false,5027928⟩⟩, ⟨⟨true,542639⟩,⟨true,540423⟩⟩,
        ⟨⟨false,58683⟩,⟨false,59065⟩⟩, ⟨⟨true,6531⟩,⟨true,6353⟩⟩,
        ⟨⟨false,632⟩,⟨false,787⟩⟩, ⟨⟨true,160⟩,⟨true,12⟩⟩], [
        ⟨⟨false,4006070823984⟩,⟨false,4007261875329⟩⟩,
        ⟨⟨true,403060547625⟩,⟨true,402733688051⟩⟩,
        ⟨⟨false,41093688947⟩,⟨false,41148129049⟩⟩, ⟨⟨true,4258459351⟩,⟨true,4250646705⟩⟩,
        ⟨⟨false,445140143⟩,⟨false,446187460⟩⟩, ⟨⟨true,47270265⟩,⟨true,47134893⟩⟩,
        ⟨⟨false,5040303⟩,⟨false,5057495⟩⟩, ⟨⟨true,545879⟩,⟨true,543648⟩⟩,
        ⟨⟨false,59037⟩,⟨false,59426⟩⟩, ⟨⟨true,6572⟩,⟨true,6394⟩⟩,
        ⟨⟨false,636⟩,⟨false,792⟩⟩, ⟨⟨true,160⟩,⟨true,12⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4681400491674⟩,⟨false,4682735847358⟩⟩, [
        ⟨⟨false,4659308449474⟩,⟨false,4660657167546⟩⟩,
        ⟨⟨true,446997756545⟩,⟨true,446626286322⟩⟩,
        ⟨⟨false,44026057535⟩,⟨false,44085891547⟩⟩, ⟨⟨true,4452534235⟩,⟨true,4444192704⟩⟩,
        ⟨⟨false,457616296⟩,⟨false,458710329⟩⟩, ⟨⟨true,48041843⟩,⟨true,47902595⟩⟩,
        ⟨⟨false,5083054⟩,⟨false,5100573⟩⟩, ⟨⟨true,547734⟩,⟨true,545444⟩⟩,
        ⟨⟨false,59010⟩,⟨false,59444⟩⟩, ⟨⟨true,6580⟩,⟨true,6354⟩⟩,
        ⟨⟨false,616⟩,⟨false,819⟩⟩, ⟨⟨true,192⟩,⟨false,4⟩⟩], [
        ⟨⟨false,4681400491674⟩,⟨false,4682735847358⟩⟩,
        ⟨⟨true,449227895918⟩,⟨true,448856524644⟩⟩,
        ⟨⟨false,44255718953⟩,⟨false,44315668590⟩⟩, ⟨⟨true,4476601334⟩,⟨true,4468234703⟩⟩,
        ⟨⟨false,460167594⟩,⟨false,461265675⟩⟩, ⟨⟨true,48316228⟩,⟨true,48176415⟩⟩,
        ⟨⟨false,5112723⟩,⟨false,5130319⟩⟩, ⟨⟨true,550985⟩,⟨true,548678⟩⟩,
        ⟨⟨false,59365⟩,⟨false,59806⟩⟩, ⟨⟨true,6621⟩,⟨true,6395⟩⟩,
        ⟨⟨false,620⟩,⟨false,824⟩⟩, ⟨⟨true,192⟩,⟨false,4⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5163005293704⟩,⟨false,5164425354778⟩⟩, [
        ⟨⟨false,5140217008049⟩,⟨false,5141651429015⟩⟩,
        ⟨⟨true,472791889114⟩,⟨true,472391146540⟩⟩,
        ⟨⟨false,45415034945⟩,⟨false,45477833004⟩⟩, ⟨⟨true,4528106845⟩,⟨true,4519526331⟩⟩,
        ⟨⟨false,461726053⟩,⟨false,462837584⟩⟩, ⟨⟨true,48268534⟩,⟨true,48128044⟩⟩,
        ⟨⟨false,5095474⟩,⟨false,5113108⟩⟩, ⟨⟨true,548451⟩,⟨true,546109⟩⟩,
        ⟨⟨false,59024⟩,⟨false,59507⟩⟩, ⟨⟨true,6612⟩,⟨true,6338⟩⟩,
        ⟨⟨false,600⟩,⟨false,851⟩⟩, ⟨⟨true,224⟩,⟨false,20⟩⟩], [
        ⟨⟨false,5163005293704⟩,⟨false,5164425354778⟩⟩,
        ⟨⟨true,475059776044⟩,⟨true,474659146901⟩⟩,
        ⟨⟨false,45646756450⟩,⟨false,45709671581⟩⟩, ⟨⟨true,4552287166⟩,⟨true,4543681348⟩⟩,
        ⟨⟨false,464283587⟩,⟨false,465399182⟩⟩, ⟨⟨true,48543266⟩,⟨true,48402210⟩⟩,
        ⟨⟨false,5125159⟩,⟨false,5142874⟩⟩, ⟨⟨true,551702⟩,⟨true,549344⟩⟩,
        ⟨⟨false,59379⟩,⟨false,59869⟩⟩, ⟨⟨true,6653⟩,⟨true,6379⟩⟩,
        ⟨⟨false,604⟩,⟨false,856⟩⟩, ⟨⟨true,224⟩,⟨false,20⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5503620082763⟩,⟨false,5505087192870⟩⟩, [
        ⟨⟨false,5480571964309⟩,⟨false,5482053963386⟩⟩,
        ⟨⟨true,486012520258⟩,⟨true,485592462215⟩⟩,
        ⟨⟨false,45933224945⟩,⟨false,45997502078⟩⟩, ⟨⟨true,4548768511⟩,⟨true,4540099234⟩⟩,
        ⟨⟨false,462551577⟩,⟨false,463667965⟩⟩, ⟨⟨true,48302254⟩,⟨true,48161486⟩⟩,
        ⟨⟨false,5096820⟩,⟨false,5114512⟩⟩, ⟨⟨true,548531⟩,⟨true,546140⟩⟩,
        ⟨⟨false,59008⟩,⟨false,59539⟩⟩, ⟨⟨true,6644⟩,⟨true,6322⟩⟩,
        ⟨⟨false,584⟩,⟨false,883⟩⟩, ⟨⟨true,256⟩,⟨false,36⟩⟩], [
        ⟨⟨false,5503620082763⟩,⟨false,5505087192870⟩⟩,
        ⟨⟨true,488290717210⟩,⟨true,487870778201⟩⟩,
        ⟨⟨false,46165360388⟩,⟨false,46229755011⟩⟩, ⟨⟨true,4572965650⟩,⟨true,4564271027⟩⟩,
        ⟨⟨false,465109798⟩,⟨false,466230251⟩⟩, ⟨⟨true,48577016⟩,⟨true,48435680⟩⟩,
        ⟨⟨false,5126505⟩,⟨false,5144280⟩⟩, ⟨⟨true,551782⟩,⟨true,549375⟩⟩,
        ⟨⟨false,59363⟩,⟨false,59901⟩⟩, ⟨⟨true,6685⟩,⟨true,6363⟩⟩,
        ⟨⟨false,588⟩,⟨false,888⟩⟩, ⟨⟨true,256⟩,⟨false,36⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5742529849409⟩,⟨false,5744020951972⟩⟩, [
        ⟨⟨false,5719410879012⟩,⟨false,5720917100688⟩⟩,
        ⟨⟨true,491740913169⟩,⟨true,491308015311⟩⟩,
        ⟨⟨false,46074356517⟩,⟨false,46139271184⟩⟩, ⟨⟨true,4552376704⟩,⟨true,4543682627⟩⟩,
        ⟨⟨false,462644765⟩,⟨false,463762070⟩⟩, ⟨⟨true,48304779⟩,⟨true,48163940⟩⟩,
        ⟨⟨false,5096863⟩,⟨false,5114603⟩⟩, ⟨⟨true,548563⟩,⟨true,546124⟩⟩,
        ⟨⟨false,58992⟩,⟨false,59571⟩⟩, ⟨⟨true,6676⟩,⟨true,6306⟩⟩,
        ⟨⟨false,568⟩,⟨false,915⟩⟩, ⟨⟨true,288⟩,⟨false,52⟩⟩], [
        ⟨⟨false,5742529849409⟩,⟨false,5744020951972⟩⟩,
        ⟨⟨true,494020907693⟩,⟨true,493588130125⟩⟩,
        ⟨⟨false,46306538749⟩,⟨false,46371570990⟩⟩, ⟨⟨true,4576575087⟩,⟨true,4567855664⟩⟩,
        ⟨⟨false,465203022⟩,⟨false,466324389⟩⟩, ⟨⟨true,48579543⟩,⟨true,48438136⟩⟩,
        ⟨⟨false,5126548⟩,⟨false,5144371⟩⟩, ⟨⟨true,551814⟩,⟨true,549359⟩⟩,
        ⟨⟨false,59347⟩,⟨false,59933⟩⟩, ⟨⟨true,6717⟩,⟨true,6347⟩⟩,
        ⟨⟨false,572⟩,⟨false,920⟩⟩, ⟨⟨true,288⟩,⟨false,52⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,5908718751428⟩,⟨false,5910220285066⟩⟩, [
        ⟨⟨false,5885591439586⟩,⟨false,5887108146581⟩⟩,
        ⟨⟨true,493246307499⟩,⟨true,492804784951⟩⟩,
        ⟨⟨false,46090894378⟩,⟨false,46155989347⟩⟩, ⟨⟨true,4552582301⟩,⟨true,4543884901⟩⟩,
        ⟨⟨false,462647369⟩,⟨false,463764767⟩⟩, ⟨⟨true,48304842⟩,⟨true,48163955⟩⟩,
        ⟨⟨false,5096847⟩,⟨false,5114635⟩⟩, ⟨⟨true,548595⟩,⟨true,546108⟩⟩,
        ⟨⟨false,58976⟩,⟨false,59603⟩⟩, ⟨⟨true,6708⟩,⟨true,6290⟩⟩,
        ⟨⟨false,552⟩,⟨false,947⟩⟩, ⟨⟨true,320⟩,⟨false,68⟩⟩], [
        ⟨⟨false,5908718751428⟩,⟨false,5910220285066⟩⟩,
        ⟨⟨true,495526404001⟩,⟨true,495085001729⟩⟩,
        ⟨⟨false,46323077929⟩,⟨false,46388290480⟩⟩, ⟨⟨true,4576780704⟩,⟨true,4568057954⟩⟩,
        ⟨⟨false,465205626⟩,⟨false,466327086⟩⟩, ⟨⟨true,48579606⟩,⟨true,48438151⟩⟩,
        ⟨⟨false,5126532⟩,⟨false,5144403⟩⟩, ⟨⟨true,551846⟩,⟨true,549343⟩⟩,
        ⟨⟨false,59331⟩,⟨false,59965⟩⟩, ⟨⟨true,6749⟩,⟨true,6331⟩⟩,
        ⟨⟨false,556⟩,⟨false,952⟩⟩, ⟨⟨true,320⟩,⟨false,68⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,6023364975468⟩,⟨false,6024873663092⟩⟩, [
        ⟨⟨false,6000234547175⟩,⟨false,6001758435547⟩⟩,
        ⟨⟨true,492566186272⟩,⟨true,492118784285⟩⟩,
        ⟨⟨false,46097060140⟩,⟨false,46162234300⟩⟩, ⟨⟨true,4552519261⟩,⟨true,4543820660⟩⟩,
        ⟨⟨false,462648040⟩,⟨false,463765502⟩⟩, ⟨⟨true,48304855⟩,⟨true,48163920⟩⟩,
        ⟨⟨false,5096831⟩,⟨false,5114667⟩⟩, ⟨⟨true,548612⟩,⟨true,546077⟩⟩,
        ⟨⟨false,58960⟩,⟨false,59635⟩⟩, ⟨⟨true,6725⟩,⟨true,6259⟩⟩,
        ⟨⟨false,536⟩,⟨false,979⟩⟩, ⟨⟨true,337⟩,⟨false,99⟩⟩], [
        ⟨⟨false,6023364975468⟩,⟨false,6024873663092⟩⟩,
        ⟨⟨true,494846250812⟩,⟨true,494398969384⟩⟩,
        ⟨⟨false,46329244041⟩,⟨false,46394535785⟩⟩, ⟨⟨true,4576717660⟩,⟨true,4567993708⟩⟩,
        ⟨⟨false,465206297⟩,⟨false,466327821⟩⟩, ⟨⟨true,48579619⟩,⟨true,48438116⟩⟩,
        ⟨⟨false,5126516⟩,⟨false,5144435⟩⟩, ⟨⟨true,551863⟩,⟨true,549312⟩⟩,
        ⟨⟨false,59315⟩,⟨false,59997⟩⟩, ⟨⟨true,6766⟩,⟨true,6300⟩⟩,
        ⟨⟨false,540⟩,⟨false,984⟩⟩, ⟨⟨true,337⟩,⟨false,99⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6101799273808⟩,⟨false,6103316148846⟩⟩, [
        ⟨⟨false,6078650751768⟩,⟨false,6080182905088⟩⟩,
        ⟨⟨true,490920240866⟩,⟨true,490468765596⟩⟩,
        ⟨⟨false,46133084132⟩,⟨false,46198420569⟩⟩, ⟨⟨true,4551700577⟩,⟨true,4542996300⟩⟩,
        ⟨⟨false,462667258⟩,⟨false,463784926⟩⟩, ⟨⟨true,48304413⟩,⟨true,48163427⟩⟩,
        ⟨⟨false,5096821⟩,⟨false,5114705⟩⟩, ⟨⟨true,548628⟩,⟨true,546045⟩⟩,
        ⟨⟨false,58944⟩,⟨false,59667⟩⟩, ⟨⟨true,6741⟩,⟨true,6227⟩⟩,
        ⟨⟨false,520⟩,⟨false,1011⟩⟩, ⟨⟨true,353⟩,⟨false,131⟩⟩], [
        ⟨⟨false,6101799273808⟩,⟨false,6103316148846⟩⟩,
        ⟨⟨true,493199894070⟩,⟨true,492748540397⟩⟩,
        ⟨⟨false,46365277696⟩,⟨false,46430731714⟩⟩, ⟨⟨true,4575898740⟩,⟨true,4567169113⟩⟩,
        ⟨⟨false,465225521⟩,⟨false,466347250⟩⟩, ⟨⟨true,48579177⟩,⟨true,48437623⟩⟩,
        ⟨⟨false,5126506⟩,⟨false,5144473⟩⟩, ⟨⟨true,551879⟩,⟨true,549280⟩⟩,
        ⟨⟨false,59299⟩,⟨false,60029⟩⟩, ⟨⟨true,6782⟩,⟨true,6268⟩⟩,
        ⟨⟨false,524⟩,⟨false,1016⟩⟩, ⟨⟨true,353⟩,⟨false,131⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6155016217317⟩,⟨false,6156540898282⟩⟩, [
        ⟨⟨false,6131832406650⟩,⟨false,6133372456380⟩⟩,
        ⟨⟨true,488999696542⟩,⟨true,488545361569⟩⟩,
        ⟨⟨false,46203448526⟩,⟨false,46268980373⟩⟩, ⟨⟨true,4549086187⟩,⟨true,4540371251⟩⟩,
        ⟨⟨false,462765682⟩,⟨false,463883937⟩⟩, ⟨⟨true,48300681⟩,⟨true,48159620⟩⟩,
        ⟨⟨false,5096942⟩,⟨false,5114874⟩⟩, ⟨⟨true,548644⟩,⟨true,546013⟩⟩,
        ⟨⟨false,58928⟩,⟨false,59699⟩⟩, ⟨⟨true,6757⟩,⟨true,6195⟩⟩,
        ⟨⟨false,504⟩,⟨false,1043⟩⟩, ⟨⟨true,369⟩,⟨false,163⟩⟩], [
        ⟨⟨false,6155016217317⟩,⟨false,6156540898282⟩⟩,
        ⟨⟨true,491278038588⟩,⟨true,490823826872⟩⟩,
        ⟨⟨false,46435691471⟩,⟨false,46501340889⟩⟩, ⟨⟨true,4573282467⟩,⟨true,4564542182⟩⟩,
        ⟨⟨false,465324015⟩,⟨false,466446333⟩⟩, ⟨⟨true,48575442⟩,⟨true,48433816⟩⟩,
        ⟨⟨false,5126627⟩,⟨false,5144642⟩⟩, ⟨⟨true,551895⟩,⟨true,549248⟩⟩,
        ⟨⟨false,59283⟩,⟨false,60061⟩⟩, ⟨⟨true,6798⟩,⟨true,6236⟩⟩,
        ⟨⟨false,508⟩,⟨false,1048⟩⟩, ⟨⟨true,369⟩,⟨false,163⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6190825159319⟩,⟨false,6192356618463⟩⟩, [
        ⟨⟨false,6167593826971⟩,⟨false,6169140738649⟩⟩,
        ⟨⟨true,487165100485⟩,⟨true,486708734767⟩⟩,
        ⟨⟨false,46298246011⟩,⟨false,46363972503⟩⟩, ⟨⟨true,4544152490⟩,⟨true,4535423027⟩⟩,
        ⟨⟨false,463024241⟩,⟨false,464143532⟩⟩, ⟨⟨true,48287057⟩,⟨true,48145885⟩⟩,
        ⟨⟨false,5097643⟩,⟨false,5115627⟩⟩, ⟨⟨true,548629⟩,⟨true,545950⟩⟩,
        ⟨⟨false,58912⟩,⟨false,59731⟩⟩, ⟨⟨true,6773⟩,⟨true,6163⟩⟩,
        ⟨⟨false,488⟩,⟨false,1075⟩⟩, ⟨⟨true,385⟩,⟨false,195⟩⟩], [
        ⟨⟨false,6190825159319⟩,⟨false,6192356618463⟩⟩,
        ⟨⟨true,489440969384⟩,⟨true,488984728839⟩⟩,
        ⟨⟨false,46530618581⟩,⟨false,46596462654⟩⟩, ⟨⟨true,4568341928⟩,⟨true,4559587113⟩⟩,
        ⟨⟨false,465582940⟩,⟨false,466706290⟩⟩, ⟨⟨true,48561801⟩,⟨true,48420064⟩⟩,
        ⟨⟨false,5127328⟩,⟨false,5145397⟩⟩, ⟨⟨true,551880⟩,⟨true,549185⟩⟩,
        ⟨⟨false,59267⟩,⟨false,60093⟩⟩, ⟨⟨true,6814⟩,⟨true,6204⟩⟩,
        ⟨⟨false,492⟩,⟨false,1080⟩⟩, ⟨⟨true,385⟩,⟨false,195⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6214721461512⟩,⟨false,6216258469474⟩⟩, [
        ⟨⟨false,6191436958144⟩,⟨false,6192989487315⟩⟩,
        ⟨⟨true,485578259584⟩,⟨true,485120439365⟩⟩,
        ⟨⟨false,46404310926⟩,⟨false,46470213764⟩⟩, ⟨⟨true,4537032275⟩,⟨true,4528285899⟩⟩,
        ⟨⟨false,463504264⟩,⟨false,464625064⟩⟩, ⟨⟨true,48254580⟩,⟨true,48113240⟩⟩,
        ⟨⟨false,5099828⟩,⟨false,5117871⟩⟩, ⟨⟨true,548502⟩,⟨true,545775⟩⟩,
        ⟨⟨false,58898⟩,⟨false,59765⟩⟩, ⟨⟨true,6789⟩,⟨true,6131⟩⟩,
        ⟨⟨false,472⟩,⟨false,1107⟩⟩, ⟨⟨true,401⟩,⟨false,227⟩⟩], [
        ⟨⟨false,6214721461512⟩,⟨false,6216258469474⟩⟩,
        ⟨⟨true,487850559166⟩,⟨true,487392865939⟩⟩,
        ⟨⟨false,46636924139⟩,⟨false,46702944601⟩⟩, ⟨⟨true,4561205421⟩,⟨true,4552433680⟩⟩,
        ⟨⟨false,466064072⟩,⟨false,467188931⟩⟩, ⟨⟨true,48529248⟩,⟨true,48387341⟩⟩,
        ⟨⟨false,5129518⟩,⟨false,5147646⟩⟩, ⟨⟨true,551753⟩,⟨true,549009⟩⟩,
        ⟨⟨false,59253⟩,⟨false,60127⟩⟩, ⟨⟨true,6830⟩,⟨true,6172⟩⟩,
        ⟨⟨false,476⟩,⟨false,1112⟩⟩, ⟨⟨true,401⟩,⟨false,227⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6230536402016⟩,⟨false,6232077765921⟩⟩, [
        ⟨⟨false,6207198771601⟩,⟨false,6208755708459⟩⟩,
        ⟨⟨true,484287854932⟩,⟨true,483828978277⟩⟩,
        ⟨⟨false,46510257159⟩,⟨false,46576311180⟩⟩, ⟨⟨true,4528308547⟩,⟨true,4519544538⟩⟩,
        ⟨⟨false,464224648⟩,⟨false,465347341⟩⟩, ⟨⟨true,48194944⟩,⟨true,48053368⟩⟩,
        ⟨⟨false,5104759⟩,⟨false,5122870⟩⟩, ⟨⟨true,548113⟩,⟨true,545336⟩⟩,
        ⟨⟨false,58909⟩,⟨false,59824⟩⟩, ⟨⟨true,6805⟩,⟨true,6099⟩⟩,
        ⟨⟨false,456⟩,⟨false,1139⟩⟩, ⟨⟨true,417⟩,⟨false,259⟩⟩], [
        ⟨⟨false,6230536402016⟩,⟨false,6232077765921⟩⟩,
        ⟨⟨true,486555779937⟩,⟨true,486097031935⟩⟩,
        ⟨⟨false,46743231618⟩,⟨false,46809403345⟩⟩, ⟨⟨true,4552451776⟩,⟨true,4543662381⟩⟩,
        ⟨⟨false,466786942⟩,⟨false,467913698⟩⟩, ⟨⟨true,48469405⟩,⟨true,48327262⟩⟩,
        ⟨⟨false,5134466⟩,⟨false,5152661⟩⟩, ⟨⟨true,551363⟩,⟨true,548568⟩⟩,
        ⟨⟨false,59264⟩,⟨false,60186⟩⟩, ⟨⟨true,6846⟩,⟨true,6140⟩⟩,
        ⟨⟨false,460⟩,⟨false,1144⟩⟩, ⟨⟨true,417⟩,⟨false,259⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6240916514778⟩,⟨false,6242461189635⟩⟩, [
        ⟨⟨false,6217529767990⟩,⟨false,6219090052180⟩⟩,
        ⟨⟨true,483283198387⟩,⟨true,482823540304⟩⟩,
        ⟨⟨false,46608156556⟩,⟨false,46674335553⟩⟩, ⟨⟨true,4518748998⟩,⟨true,4509967915⟩⟩,
        ⟨⟨false,465160033⟩,⟨false,466284875⟩⟩, ⟨⟨true,48103253⟩,⟨true,47961375⟩⟩,
        ⟨⟨false,5113745⟩,⟨false,5131934⟩⟩, ⟨⟨true,547251⟩,⟨true,544419⟩⟩,
        ⟨⟨false,58972⟩,⟨false,59935⟩⟩, ⟨⟨true,6821⟩,⟨true,6067⟩⟩,
        ⟨⟨false,440⟩,⟨false,1171⟩⟩, ⟨⟨true,433⟩,⟨false,291⟩⟩], [
        ⟨⟨false,6240916514778⟩,⟨false,6242461189635⟩⟩,
        ⟨⟨true,485546327239⟩,⟨true,485086799038⟩⟩,
        ⟨⟨false,46841600312⟩,⟨false,46907897140⟩⟩, ⟨⟨true,4542846209⟩,⟨true,4534039711⟩⟩,
        ⟨⟨false,467726848⟩,⟨false,468855758⟩⟩, ⟨⟨true,48377267⟩,⟨true,48234826⟩⟩,
        ⟨⟨false,5143497⟩,⟨false,5161768⟩⟩, ⟨⟨true,550494⟩,⟨true,547649⟩⟩,
        ⟨⟨false,59327⟩,⟨false,60298⟩⟩, ⟨⟨true,6862⟩,⟨true,6108⟩⟩,
        ⟨⟨false,444⟩,⟨false,1176⟩⟩, ⟨⟨true,433⟩,⟨false,291⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6247673208411⟩,⟨false,6249220334740⟩⟩, [
        ⟨⟨false,6224243595067⟩,⟨false,6225806354629⟩⟩,
        ⟨⟨true,482526641152⟩,⟨true,482066407540⟩⟩,
        ⟨⟨false,46693541497⟩,⟨false,46759821005⟩⟩, ⟨⟨true,4509097644⟩,⟨true,4500300885⟩⟩,
        ⟨⟨false,466252640⟩,⟨false,467379770⟩⟩, ⟨⟨true,47979388⟩,⟨true,47837158⟩⟩,
        ⟨⟨false,5127788⟩,⟨false,5146068⟩⟩, ⟨⟨true,545674⟩,⟨true,542792⟩⟩,
        ⟨⟨false,59130⟩,⟨false,60144⟩⟩, ⟨⟨true,6824⟩,⟨true,6022⟩⟩,
        ⟨⟨false,424⟩,⟨false,1203⟩⟩, ⟨⟨true,449⟩,⟨false,323⟩⟩], [
        ⟨⟨false,6247673208411⟩,⟨false,6249220334740⟩⟩,
        ⟨⟨true,484784924528⟩,⟨true,484324821482⟩⟩,
        ⟨⟨false,46927533805⟩,⟨false,46993931325⟩⟩, ⟨⟨true,4533132658⟩,⟨true,4524310439⟩⟩,
        ⟨⟨false,468826519⟩,⟨false,469957724⟩⟩, ⟨⟨true,48252597⟩,⟨true,48109804⟩⟩,
        ⟨⟨false,5157633⟩,⟨false,5175994⟩⟩, ⟨⟨true,548908⟩,⟨true,546008⟩⟩,
        ⟨⟨false,59488⟩,⟨false,60507⟩⟩, ⟨⟨true,6865⟩,⟨true,6063⟩⟩,
        ⟨⟨false,428⟩,⟨false,1208⟩⟩, ⟨⟨true,449⟩,⟨false,323⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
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
    ⟨true, ⟨⟨false,5645797387394⟩,⟨false,5652615446628⟩⟩, [
        ⟨⟨false,5609957883981⟩,⟨false,5616782741342⟩⟩,
        ⟨⟨true,633481034126⟩,⟨true,632214580303⟩⟩,
        ⟨⟨false,71343346152⟩,⟨false,71543136099⟩⟩, ⟨⟨true,8090677175⟩,⟨true,8061588659⟩⟩,
        ⟨⟨false,912135319⟩,⟨false,916173339⟩⟩, ⟨⟨true,103881663⟩,⟨true,103338420⟩⟩,
        ⟨⟨false,11722481⟩,⟨false,11793994⟩⟩, ⟨⟨true,1340723⟩,⟨true,1331432⟩⟩,
        ⟨⟨false,151396⟩,⟨false,152615⟩⟩, ⟨⟨true,17410⟩,⟨true,17221⟩⟩,
        ⟨⟨false,1941⟩,⟨false,2008⟩⟩, ⟨⟨true,252⟩,⟨true,196⟩⟩], [
        ⟨⟨false,5645797387394⟩,⟨false,5652615446628⟩⟩,
        ⟨⟨true,637533322329⟩,⟨true,636264371809⟩⟩,
        ⟨⟨false,71801567008⟩,⟨false,72002013670⟩⟩, ⟨⟨true,8142708117⟩,⟨true,8113502243⟩⟩,
        ⟨⟨false,918024337⟩,⟨false,922080603⟩⟩, ⟨⟨true,104553188⟩,⟨true,104007306⟩⟩,
        ⟨⟨false,11798548⟩,⟨false,11870426⟩⟩, ⟨⟨true,1349432⟩,⟨true,1340095⟩⟩,
        ⟨⟨false,152383⟩,⟨false,153608⟩⟩, ⟨⟨true,17523⟩,⟨true,17334⟩⟩,
        ⟨⟨false,1953⟩,⟨false,2022⟩⟩, ⟨⟨true,254⟩,⟨true,198⟩⟩, ⟨⟨true,2⟩,⟨false,52⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,9193267203419⟩,⟨false,9203842604220⟩⟩, [
        ⟨⟨false,9140303278468⟩,⟨false,9150893217530⟩⟩,
        ⟨⟨true,980854539164⟩,⟨true,978920417295⟩⟩,
        ⟨⟨false,105453441235⟩,⟨false,105748695189⟩⟩,
        ⟨⟨true,11464874844⟩,⟨true,11423396280⟩⟩, ⟨⟨false,1244044903⟩,⟨false,1249605212⟩⟩,
        ⟨⟨true,136887761⟩,⟨true,136163900⟩⟩, ⟨⟨false,14974337⟩,⟨false,15066797⟩⟩,
        ⟨⟨true,1665801⟩,⟨true,1654094⟩⟩, ⟨⟨false,183450⟩,⟨false,184969⟩⟩,
        ⟨⟨true,20656⟩,⟨true,20388⟩⟩, ⟨⟨false,2236⟩,⟨false,2354⟩⟩, ⟨⟨true,311⟩,⟨true,201⟩⟩], [
        ⟨⟨false,9193267203419⟩,⟨false,9203842604220⟩⟩,
        ⟨⟨true,986595313121⟩,⟨true,984657963180⟩⟩,
        ⟨⟨false,106078294569⟩,⟨false,106374427227⟩⟩,
        ⟨⟨true,11533422682⟩,⟨true,11491789767⟩⟩, ⟨⟨false,1251566522⟩,⟨false,1257150258⟩⟩,
        ⟨⟨true,137721960⟩,⟨true,136994787⟩⟩, ⟨⟨false,15066502⟩,⟨false,15159415⟩⟩,
        ⟨⟨true,1676120⟩,⟨true,1664360⟩⟩, ⟨⟨false,184594⟩,⟨false,186125⟩⟩,
        ⟨⟨true,20785⟩,⟨true,20518⟩⟩, ⟨⟨false,2248⟩,⟨false,2370⟩⟩, ⟨⟨true,313⟩,⟨true,203⟩⟩,
        ⟨⟨true,18⟩,⟨false,84⟩⟩, ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,11402314699326⟩,⟨false,11414902017955⟩⟩, [
        ⟨⟨false,11341605349175⟩,⟨false,11354213067727⟩⟩,
        ⟨⟨true,1165301992718⟩,⟨true,1163022469336⟩⟩,
        ⟨⟨false,120888990269⟩,⟨false,121228297680⟩⟩,
        ⟨⟨true,12767206953⟩,⟨true,12720732949⟩⟩, ⟨⟨false,1353347470⟩,⟨false,1359439661⟩⟩,
        ⟨⟨true,146172901⟩,⟨true,145394542⟩⟩, ⟨⟨false,15755653⟩,⟨false,15853577⟩⟩,
        ⟨⟨true,1732635⟩,⟨true,1720362⟩⟩, ⟨⟨false,189063⟩,⟨false,190678⟩⟩,
        ⟨⟨true,21165⟩,⟨true,20844⟩⟩, ⟨⟨false,2251⟩,⟨false,2422⟩⟩, ⟨⟨true,343⟩,⟨true,185⟩⟩], [
        ⟨⟨false,11402314699326⟩,⟨false,11414902017955⟩⟩,
        ⟨⟨true,1171693919279⟩,⟨true,1169411012200⟩⟩,
        ⟨⟨false,121568691487⟩,⟨false,121908946330⟩⟩,
        ⟨⟨true,12840397344⟩,⟨true,12793758405⟩⟩, ⟨⟨false,1361261167⟩,⟨false,1367378094⟩⟩,
        ⟨⟨true,147040508⟩,⟨true,146258691⟩⟩, ⟨⟨false,15850646⟩,⟨false,15949039⟩⟩,
        ⟨⟨true,1743196⟩,⟨true,1730868⟩⟩, ⟨⟨false,190227⟩,⟨false,191854⟩⟩,
        ⟨⟨true,21295⟩,⟨true,20978⟩⟩, ⟨⟨false,2263⟩,⟨false,2438⟩⟩, ⟨⟨true,345⟩,⟨true,187⟩⟩,
        ⟨⟨true,34⟩,⟨false,116⟩⟩, ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,12765592369438⟩,⟨false,12779219104721⟩⟩, [
        ⟨⟨false,12701625327036⟩,⟨false,12715276163966⟩⟩,
        ⟨⟨true,1259282401423⟩,⟨true,1256826995096⟩⟩,
        ⟨⟨false,127383014425⟩,⟨false,127741862407⟩⟩,
        ⟨⟨true,13220300428⟩,⟨true,13171945137⟩⟩, ⟨⟨false,1384809289⟩,⟨false,1391070037⟩⟩,
        ⟨⟨true,148388675⟩,⟨true,147595823⟩⟩, ⟨⟨false,15910166⟩,⟨false,16009331⟩⟩,
        ⟨⟨true,1743634⟩,⟨true,1731225⟩⟩, ⟨⟨false,189807⟩,⟨false,191477⟩⟩,
        ⟨⟨true,21246⟩,⟨true,20874⟩⟩, ⟨⟨false,2235⟩,⟨false,2454⟩⟩, ⟨⟨true,375⟩,⟨true,169⟩⟩], [
        ⟨⟨false,12765592369438⟩,⟨false,12779219104721⟩⟩,
        ⟨⟨true,1265900683171⟩,⟨true,1263441887387⟩⟩,
        ⟨⟨false,128078498485⟩,⟨false,128438313035⟩⟩,
        ⟨⟨true,13294597783⟩,⟨true,13246074882⟩⟩, ⟨⟨false,1392800510⟩,⟨false,1399086273⟩⟩,
        ⟨⟨true,149261768⟩,⟨true,148465429⟩⟩, ⟨⟨false,16005545⟩,⟨false,16105181⟩⟩,
        ⟨⟨true,1754226⟩,⟨true,1741760⟩⟩, ⟨⟨false,190974⟩,⟨false,192657⟩⟩,
        ⟨⟨true,21376⟩,⟨true,21008⟩⟩, ⟨⟨false,2247⟩,⟨false,2470⟩⟩, ⟨⟨true,377⟩,⟨true,171⟩⟩,
        ⟨⟨true,50⟩,⟨false,148⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,13599382040031⟩,⟨false,13613520881711⟩⟩, [
        ⟨⟨false,13534179475056⟩,⟨false,13548344441851⟩⟩,
        ⟨⟨true,1304517385618⟩,⟨true,1301973664819⟩⟩,
        ⟨⟨false,129846059855⟩,⟨false,130213120346⟩⟩,
        ⟨⟨true,13356109379⟩,⟨true,13307111702⟩⟩, ⟨⟨false,1392268934⟩,⟨false,1398576054⟩⟩,
        ⟨⟨true,148805799⟩,⟨true,148009725⟩⟩, ⟨⟨false,15933235⟩,⟨false,16032647⟩⟩,
        ⟨⟨true,1744965⟩,⟨true,1732495⟩⟩, ⟨⟨false,189856⟩,⟨false,191574⟩⟩,
        ⟨⟨true,21278⟩,⟨true,20858⟩⟩, ⟨⟨false,2219⟩,⟨false,2486⟩⟩, ⟨⟨true,407⟩,⟨true,153⟩⟩], [
        ⟨⟨false,13599382040031⟩,⟨false,13613520881711⟩⟩,
        ⟨⟨true,1311203455865⟩,⟨true,1308656360006⟩⟩,
        ⟨⟨false,130545285873⟩,⟨false,130913317618⟩⟩,
        ⟨⟨true,13430614936⟩,⟨true,13381449080⟩⟩, ⟨⟨false,1400271741⟩,⟨false,1406603913⟩⟩,
        ⟨⟨true,149679549⟩,⟨true,148879981⟩⟩, ⟨⟨false,16028653⟩,⟨false,16128532⟩⟩,
        ⟨⟨true,1755557⟩,⟨true,1743033⟩⟩, ⟨⟨false,191023⟩,⟨false,192754⟩⟩,
        ⟨⟨true,21408⟩,⟨true,20992⟩⟩, ⟨⟨false,2231⟩,⟨false,2502⟩⟩, ⟨⟨true,409⟩,⟨true,155⟩⟩,
        ⟨⟨true,66⟩,⟨false,180⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,14104766193550⟩,⟨false,14119140553542⟩⟩, [
        ⟨⟨false,14039165766494⟩,⟨false,14053567201901⟩⟩,
        ⟨⟨true,1324455333756⟩,⟨true,1321867594802⟩⟩,
        ⟨⟨false,130638913036⟩,⟨false,131009162864⟩⟩,
        ⟨⟨true,13388244791⟩,⟨true,13339058637⟩⟩, ⟨⟨false,1393569457⟩,⟨false,1399886814⟩⟩,
        ⟨⟨true,148859791⟩,⟨true,148063159⟩⟩, ⟨⟨false,15935430⟩,⟨false,16034911⟩⟩,
        ⟨⟨true,1745083⟩,⟨true,1732563⟩⟩, ⟨⟨false,189840⟩,⟨false,191606⟩⟩,
        ⟨⟨true,21310⟩,⟨true,20842⟩⟩, ⟨⟨false,2203⟩,⟨false,2518⟩⟩, ⟨⟨true,439⟩,⟨true,137⟩⟩], [
        ⟨⟨false,14104766193550⟩,⟨false,14119140553542⟩⟩,
        ⟨⟨true,1331157427382⟩,⟨true,1328566321116⟩⟩,
        ⟨⟨false,131338791667⟩,⟨false,131710013714⟩⟩,
        ⟨⟨true,13462777261⟩,⟨true,13413422837⟩⟩, ⟨⟨false,1401573373⟩,⟨false,1407915790⟩⟩,
        ⟨⟨true,149733588⟩,⟨true,148933464⟩⟩, ⟨⟨false,16030850⟩,⟨false,16130797⟩⟩,
        ⟨⟨true,1755675⟩,⟨true,1743101⟩⟩, ⟨⟨false,191007⟩,⟨false,192786⟩⟩,
        ⟨⟨true,21440⟩,⟨true,20976⟩⟩, ⟨⟨false,2215⟩,⟨false,2534⟩⟩, ⟨⟨true,441⟩,⟨true,139⟩⟩,
        ⟨⟨true,82⟩,⟨false,212⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,14408350732085⟩,⟨false,14422821607802⟩⟩, [
        ⟨⟨false,14342656145731⟩,⟨false,14357154453038⟩⟩,
        ⟨⟨true,1331906249173⟩,⟨true,1329296468987⟩⟩,
        ⟨⟨false,130826306400⟩,⟨false,131197629838⟩⟩,
        ⟨⟨true,13393140911⟩,⟨true,13343912938⟩⟩, ⟨⟨false,1393698107⟩,⟨false,1400016988⟩⟩,
        ⟨⟨true,148863339⟩,⟨true,148066617⟩⟩, ⟨⟨false,15935502⟩,⟨false,16035032⟩⟩,
        ⟨⟨true,1745115⟩,⟨true,1732547⟩⟩, ⟨⟨false,189824⟩,⟨false,191638⟩⟩,
        ⟨⟨true,21342⟩,⟨true,20826⟩⟩, ⟨⟨false,2187⟩,⟨false,2550⟩⟩, ⟨⟨true,471⟩,⟨true,121⟩⟩], [
        ⟨⟨false,14408350732085⟩,⟨false,14422821607802⟩⟩,
        ⟨⟨true,1338610779905⟩,⟨true,1335997634251⟩⟩,
        ⟨⟨false,131526249668⟩,⟨false,131898545483⟩⟩,
        ⟨⟨true,13467675140⟩,⟨true,13418278885⟩⟩, ⟨⟨false,1401702070⟩,⟨false,1408046012⟩⟩,
        ⟨⟨true,149737136⟩,⟨true,148936923⟩⟩, ⟨⟨false,16030922⟩,⟨false,16130918⟩⟩,
        ⟨⟨true,1755707⟩,⟨true,1743085⟩⟩, ⟨⟨false,190991⟩,⟨false,192818⟩⟩,
        ⟨⟨true,21472⟩,⟨true,20960⟩⟩, ⟨⟨false,2199⟩,⟨false,2566⟩⟩, ⟨⟨true,473⟩,⟨true,123⟩⟩,
        ⟨⟨true,98⟩,⟨false,244⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,14589080876709⟩,⟨false,14603582458010⟩⟩, [
        ⟨⟨false,14523376408117⟩,⟨false,14537905494221⟩⟩,
        ⟨⟨true,1333630141111⟩,⟨true,1331009069097⟩⟩,
        ⟨⟨false,130845875699⟩,⟨false,131217441483⟩⟩,
        ⟨⟨true,13393391521⟩,⟨true,13344158991⟩⟩, ⟨⟨false,1393701358⟩,⟨false,1400020358⟩⟩,
        ⟨⟨true,148863413⟩,⟨true,148066642⟩⟩, ⟨⟨false,15935486⟩,⟨false,16035064⟩⟩,
        ⟨⟨true,1745147⟩,⟨true,1732531⟩⟩, ⟨⟨false,189808⟩,⟨false,191670⟩⟩,
        ⟨⟨true,21374⟩,⟨true,20810⟩⟩, ⟨⟨false,2171⟩,⟨false,2582⟩⟩, ⟨⟨true,503⟩,⟨true,105⟩⟩], [
        ⟨⟨false,14589080876709⟩,⟨false,14603582458010⟩⟩,
        ⟨⟨true,1340334796003⟩,⟨true,1337710358537⟩⟩,
        ⟨⟨false,131545820614⟩,⟨false,131918358790⟩⟩,
        ⟨⟨true,13467925774⟩,⟨true,13418524959⟩⟩, ⟨⟨false,1401705322⟩,⟨false,1408049382⟩⟩,
        ⟨⟨true,149737210⟩,⟨true,148936948⟩⟩, ⟨⟨false,16030906⟩,⟨false,16130950⟩⟩,
        ⟨⟨true,1755739⟩,⟨true,1743069⟩⟩, ⟨⟨false,190975⟩,⟨false,192850⟩⟩,
        ⟨⟨true,21504⟩,⟨true,20944⟩⟩, ⟨⟨false,2183⟩,⟨false,2598⟩⟩, ⟨⟨true,505⟩,⟨true,107⟩⟩,
        ⟨⟨true,114⟩,⟨false,276⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,14695702274303⟩,⟨false,14710220970279⟩⟩, [
        ⟨⟨false,14629995130169⟩,⟨false,14644541360260⟩⟩,
        ⟨⟨true,1333038295140⟩,⟨true,1330410768937⟩⟩,
        ⟨⟨false,130851157365⟩,⟨false,131222803121⟩⟩,
        ⟨⟨true,13393338458⟩,⟨true,13344104752⟩⟩, ⟨⟨false,1393701912⟩,⟨false,1400020971⟩⟩,
        ⟨⟨true,148863426⟩,⟨true,148066607⟩⟩, ⟨⟨false,15935470⟩,⟨false,16035096⟩⟩,
        ⟨⟨true,1745164⟩,⟨true,1732500⟩⟩, ⟨⟨false,189792⟩,⟨false,191702⟩⟩,
        ⟨⟨true,21391⟩,⟨true,20779⟩⟩, ⟨⟨false,2155⟩,⟨false,2614⟩⟩, ⟨⟨true,520⟩,⟨true,74⟩⟩], [
        ⟨⟨false,14695702274303⟩,⟨false,14710220970279⟩⟩,
        ⟨⟨true,1339742923077⟩,⟨true,1337112031678⟩⟩,
        ⟨⟨false,131551102571⟩,⟨false,131923720719⟩⟩,
        ⟨⟨true,13467872706⟩,⟨true,13418470716⟩⟩, ⟨⟨false,1401705876⟩,⟨false,1408049995⟩⟩,
        ⟨⟨true,149737223⟩,⟨true,148936913⟩⟩, ⟨⟨false,16030890⟩,⟨false,16130982⟩⟩,
        ⟨⟨true,1755756⟩,⟨true,1743038⟩⟩, ⟨⟨false,190959⟩,⟨false,192882⟩⟩,
        ⟨⟨true,21521⟩,⟨true,20913⟩⟩, ⟨⟨false,2167⟩,⟨false,2630⟩⟩, ⟨⟨true,522⟩,⟨true,76⟩⟩,
        ⟨⟨true,130⟩,⟨false,308⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,14758034780206⟩,⟨false,14772573372237⟩⟩, [
        ⟨⟨false,14692313584661⟩,⟨false,14706879785604⟩⟩,
        ⟨⟨true,1331746937065⟩,⟨true,1329115195429⟩⟩,
        ⟨⟨false,130879099936⟩,⟨false,131250909261⟩⟩,
        ⟨⟨true,13392709585⟩,⟨true,13343470420⟩⟩, ⟨⟨false,1393716548⟩,⟨false,1400035810⟩⟩,
        ⟨⟨true,148863101⟩,⟨true,148066227⟩⟩, ⟨⟨false,15935457⟩,⟨false,16035131⟩⟩,
        ⟨⟨true,1745180⟩,⟨true,1732468⟩⟩, ⟨⟨false,189776⟩,⟨false,191734⟩⟩,
        ⟨⟨true,21407⟩,⟨true,20747⟩⟩, ⟨⟨false,2139⟩,⟨false,2646⟩⟩, ⟨⟨true,536⟩,⟨true,42⟩⟩], [
        ⟨⟨false,14758034780206⟩,⟨false,14772573372237⟩⟩,
        ⟨⟨true,1338451248722⟩,⟨true,1335816142759⟩⟩,
        ⟨⟨false,131579052512⟩,⟨false,131951834228⟩⟩,
        ⟨⟨true,13467243652⟩,⟨true,13417836204⟩⟩, ⟨⟨false,1401720514⟩,⟨false,1408064838⟩⟩,
        ⟨⟨true,149736898⟩,⟨true,148936533⟩⟩, ⟨⟨false,16030877⟩,⟨false,16131017⟩⟩,
        ⟨⟨true,1755772⟩,⟨true,1743006⟩⟩, ⟨⟨false,190943⟩,⟨false,192914⟩⟩,
        ⟨⟨true,21537⟩,⟨true,20881⟩⟩, ⟨⟨false,2151⟩,⟨false,2662⟩⟩, ⟨⟨true,538⟩,⟨true,44⟩⟩,
        ⟨⟨true,146⟩,⟨false,340⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,14794148874851⟩,⟨false,14808704891186⟩⟩, [
        ⟨⟨false,14728403886208⟩,⟨false,14742987586740⟩⟩,
        ⟨⟨true,1330448550991⟩,⟨true,1327813938186⟩⟩,
        ⟨⟨false,130926500107⟩,⟨false,131298497882⟩⟩,
        ⟨⟨true,13390954009⟩,⟨true,13341704945⟩⟩, ⟨⟨false,1393782454⟩,⟨false,1400102242⟩⟩,
        ⟨⟨true,148860618⟩,⟨true,148063670⟩⟩, ⟨⟨false,15935531⟩,⟨false,16035254⟩⟩,
        ⟨⟨true,1745196⟩,⟨true,1732436⟩⟩, ⟨⟨false,189760⟩,⟨false,191766⟩⟩,
        ⟨⟨true,21423⟩,⟨true,20715⟩⟩, ⟨⟨false,2123⟩,⟨false,2678⟩⟩, ⟨⟨true,552⟩,⟨true,10⟩⟩], [
        ⟨⟨false,14794148874851⟩,⟨false,14808704891186⟩⟩,
        ⟨⟨true,1337151981489⟩,⟨true,1334514005525⟩⟩,
        ⟨⟨false,131626485778⟩,⟨false,131999455948⟩⟩,
        ⟨⟨true,13465486816⟩,⟨true,13416069469⟩⟩, ⟨⟨false,1401786470⟩,⟨false,1408131317⟩⟩,
        ⟨⟨true,149734410⟩,⟨true,148933975⟩⟩, ⟨⟨false,16030951⟩,⟨false,16131140⟩⟩,
        ⟨⟨true,1755788⟩,⟨true,1742974⟩⟩, ⟨⟨false,190927⟩,⟨false,192946⟩⟩,
        ⟨⟨true,21553⟩,⟨true,20849⟩⟩, ⟨⟨false,2135⟩,⟨false,2694⟩⟩, ⟨⟨true,554⟩,⟨true,12⟩⟩,
        ⟨⟨true,162⟩,⟨false,372⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,14814885152754⟩,⟨false,14829454655590⟩⟩, [
        ⟨⟨false,14749112610446⟩,⟨false,14763709855493⟩⟩,
        ⟨⟨true,1329385930069⟩,⟨true,1326749317021⟩⟩,
        ⟨⟨false,130981422959⟩,⟨false,131353598518⟩⟩,
        ⟨⟨true,13388094442⟩,⟨true,13338832403⟩⟩, ⟨⟨false,1393932394⟩,⟨false,1400253088⟩⟩,
        ⟨⟨true,148852722⟩,⟨true,148055672⟩⟩, ⟨⟨false,15935928⟩,⟨false,16035701⟩⟩,
        ⟨⟨true,1745198⟩,⟨true,1732390⟩⟩, ⟨⟨false,189744⟩,⟨false,191798⟩⟩,
        ⟨⟨true,21439⟩,⟨true,20683⟩⟩, ⟨⟨false,2107⟩,⟨false,2710⟩⟩, ⟨⟨true,568⟩,⟨false,22⟩⟩], [
        ⟨⟨false,14814885152754⟩,⟨false,14829454655590⟩⟩,
        ⟨⟨true,1336087926032⟩,⟨true,1333447950859⟩⟩,
        ⟨⟨false,131681483858⟩,⟨false,132054631854⟩⟩,
        ⟨⟨true,13462623277⟩,⟨true,13413192947⟩⟩, ⟨⟨false,1401936622⟩,⟨false,1408282377⟩⟩,
        ⟨⟨true,149726504⟩,⟨true,148925963⟩⟩, ⟨⟨false,16031348⟩,⟨false,16131588⟩⟩,
        ⟨⟨true,1755790⟩,⟨true,1742928⟩⟩, ⟨⟨false,190911⟩,⟨false,192978⟩⟩,
        ⟨⟨true,21569⟩,⟨true,20817⟩⟩, ⟨⟨false,2119⟩,⟨false,2726⟩⟩, ⟨⟨true,570⟩,⟨false,20⟩⟩,
        ⟨⟨true,178⟩,⟨false,404⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,14826685011362⟩,⟨false,14841264224334⟩⟩, [
        ⟨⟨false,14760886055144⟩,⟨false,14775493048157⟩⟩,
        ⟨⟨true,1328600285586⟩,⟨true,1325962247104⟩⟩,
        ⟨⟨false,131034076572⟩,⟨false,131406404755⟩⟩,
        ⟨⟨true,13384550145⟩,⟨true,13335273973⟩⟩, ⟨⟨false,1394172003⟩,⟨false,1400493936⟩⟩,
        ⟨⟨true,148836477⟩,⟨true,148039279⟩⟩, ⟨⟨false,15937013⟩,⟨false,16036844⟩⟩,
        ⟨⟨true,1745146⟩,⟨true,1732290⟩⟩, ⟨⟨false,189728⟩,⟨false,191830⟩⟩,
        ⟨⟨true,21455⟩,⟨true,20651⟩⟩, ⟨⟨false,2091⟩,⟨false,2742⟩⟩, ⟨⟨true,584⟩,⟨false,54⟩⟩], [
        ⟨⟨false,14826685011362⟩,⟨false,14841264224334⟩⟩,
        ⟨⟨true,1335300503487⟩,⟨true,1332659103558⟩⟩,
        ⟨⟨false,131734257678⟩,⟨false,132107558390⟩⟩,
        ⟨⟨true,13459070817⟩,⟨true,13409626339⟩⟩, ⟨⟨false,1402176788⟩,⟨false,1408523782⟩⟩,
        ⟨⟨true,149710219⟩,⟨true,148909531⟩⟩, ⟨⟨false,16032436⟩,⟨false,16132732⟩⟩,
        ⟨⟨true,1755738⟩,⟨true,1742828⟩⟩, ⟨⟨false,190895⟩,⟨false,193010⟩⟩,
        ⟨⟨true,21585⟩,⟨true,20785⟩⟩, ⟨⟨false,2103⟩,⟨false,2758⟩⟩, ⟨⟨true,586⟩,⟨false,52⟩⟩,
        ⟨⟨true,194⟩,⟨false,436⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,14833339500595⟩,⟨false,14847925368354⟩⟩, [
        ⟨⟨false,14767517978577⟩,⟨false,14782131647473⟩⟩,
        ⟨⟨true,1328054954591⟩,⟨true,1325415905243⟩⟩,
        ⟨⟨false,131079047933⟩,⟨false,131451499685⟩⟩,
        ⟨⟨true,13380830782⟩,⟨true,13331540868⟩⟩, ⟨⟨false,1394480501⟩,⟨false,1400803885⟩⟩,
        ⟨⟨true,148810835⟩,⟨true,148013449⟩⟩, ⟨⟨false,15939130⟩,⟨false,16039022⟩⟩,
        ⟨⟨true,1744991⟩,⟨true,1732086⟩⟩, ⟨⟨false,189718⟩,⟨false,191869⟩⟩,
        ⟨⟨true,21471⟩,⟨true,20619⟩⟩, ⟨⟨false,2075⟩,⟨false,2774⟩⟩, ⟨⟨true,600⟩,⟨false,86⟩⟩], [
        ⟨⟨false,14833339500595⟩,⟨false,14847925368354⟩⟩,
        ⟨⟨true,1334753306116⟩,⟨true,1332110895402⟩⟩,
        ⟨⟨false,131779383851⟩,⟨false,132152808271⟩⟩,
        ⟨⟨true,13455338576⟩,⟨true,13405880332⟩⟩, ⟨⟨false,1402486363⟩,⟨false,1408834808⟩⟩,
        ⟨⟨true,149684488⟩,⟨true,148883611⟩⟩, ⟨⟨false,16034563⟩,⟨false,16134918⟩⟩,
        ⟨⟨true,1755583⟩,⟨true,1742623⟩⟩, ⟨⟨false,190886⟩,⟨false,193049⟩⟩,
        ⟨⟨true,21601⟩,⟨true,20753⟩⟩, ⟨⟨false,2087⟩,⟨false,2790⟩⟩, ⟨⟨true,602⟩,⟨false,84⟩⟩,
        ⟨⟨true,210⟩,⟨false,468⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,14837058658117⟩,⟨false,14851648921215⟩⟩, [
        ⟨⟨false,14771219323878⟩,⟨false,14785837397665⟩⟩,
        ⟨⟨true,1327692940195⟩,⟨true,1325053186966⟩⟩,
        ⟨⟨false,131114528608⟩,⟨false,131487076727⟩⟩,
        ⟨⟨true,13377346208⟩,⟨true,13328043905⟩⟩, ⟨⟨false,1394823427⟩,⟨false,1401148339⟩⟩,
        ⟨⟨true,148777035⟩,⟨true,147979430⟩⟩, ⟨⟨false,15942448⟩,⟨false,16042408⟩⟩,
        ⟨⟨true,1744684⟩,⟨true,1731728⟩⟩, ⟨⟨false,189726⟩,⟨false,191926⟩⟩,
        ⟨⟨true,21487⟩,⟨true,20587⟩⟩, ⟨⟨false,2059⟩,⟨false,2806⟩⟩, ⟨⟨true,616⟩,⟨false,118⟩⟩], [
        ⟨⟨false,14837058658117⟩,⟨false,14851648921215⟩⟩,
        ⟨⟨true,1334389542312⟩,⟨true,1331746427281⟩⟩,
        ⟨⟨false,131815036699⟩,⟨false,132188557670⟩⟩,
        ⟨⟨true,13451837024⟩,⟨true,13402366357⟩⟩, ⟨⟨false,1402830967⟩,⟨false,1409180946⟩⟩,
        ⟨⟨true,149650522⟩,⟨true,148849425⟩⟩, ⟨⟨false,16037898⟩,⟨false,16138321⟩⟩,
        ⟨⟨true,1755274⟩,⟨true,1742265⟩⟩, ⟨⟨false,190894⟩,⟨false,193106⟩⟩,
        ⟨⟨true,21617⟩,⟨true,20721⟩⟩, ⟨⟨false,2071⟩,⟨false,2822⟩⟩, ⟨⟨true,618⟩,⟨false,116⟩⟩,
        ⟨⟨true,226⟩,⟨false,500⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,14839118653946⟩,⟨false,14853711735535⟩⟩, [
        ⟨⟨false,14773266061909⟩,⟨false,14787886956753⟩⟩,
        ⟨⟨true,1327460710402⟩,⟨true,1324820477352⟩⟩,
        ⟨⟨false,131140919180⟩,⟨false,131513540330⟩⟩,
        ⟨⟨true,13374342546⟩,⟨true,13325029700⟩⟩, ⟨⟨false,1395165812⟩,⟨false,1401492214⟩⟩,
        ⟨⟨true,148737965⟩,⟨true,147940117⟩⟩, ⟨⟨false,15946894⟩,⟨false,16046928⟩⟩,
        ⟨⟨true,1744196⟩,⟨true,1731189⟩⟩, ⟨⟨false,189761⟩,⟨false,192009⟩⟩,
        ⟨⟨true,21503⟩,⟨true,20555⟩⟩, ⟨⟨false,2043⟩,⟨false,2838⟩⟩, ⟨⟨true,632⟩,⟨false,150⟩⟩], [
        ⟨⟨false,14839118653946⟩,⟨false,14853711735535⟩⟩,
        ⟨⟨true,1334155803535⟩,⟨true,1331512207903⟩⟩,
        ⟨⟨false,131841599288⟩,⟨false,132215193506⟩⟩,
        ⟨⟨true,13448813721⟩,⟨true,13399332474⟩⟩, ⟨⟨false,1403175595⟩,⟨false,1409527072⟩⟩,
        ⟨⟨true,149611195⟩,⟨true,148809857⟩⟩, ⟨⟨false,16042374⟩,⟨false,16142870⟩⟩,
        ⟨⟨true,1754783⟩,⟨true,1741722⟩⟩, ⟨⟨false,190929⟩,⟨false,193190⟩⟩,
        ⟨⟨true,21633⟩,⟨true,20689⟩⟩, ⟨⟨false,2055⟩,⟨false,2854⟩⟩, ⟨⟨true,634⟩,⟨false,148⟩⟩,
        ⟨⟨true,242⟩,⟨false,532⟩⟩, ⟨⟨true,385⟩,⟨false,383⟩⟩, ⟨⟨true,256⟩,⟨false,512⟩⟩]⟩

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
        (hz : (⟨⟨true,697011835465⟩,⟨true,687194767360⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,697011835465⟩,⟨true,687194767360⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z20B1
