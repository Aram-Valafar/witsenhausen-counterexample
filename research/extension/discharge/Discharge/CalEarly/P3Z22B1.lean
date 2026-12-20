import Discharge.CalEarly.P3Z22D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z22B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z22D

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

private def midA : Iv := ⟨⟨false,22426209275517⟩,⟨false,22428248276921⟩⟩
private def halfA : Iv := ⟨⟨false,4007087192401⟩,⟨false,4007150523230⟩⟩
private def midB : Iv := ⟨⟨false,30602675848168⟩,⟨false,30603727014284⟩⟩
private def halfB : Iv := ⟨⟨false,4168328214132⟩,⟨false,4169379380248⟩⟩
private def midDiff : Iv := ⟨⟨true,8176466572652⟩,⟨true,8175478737360⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4134034558775⟩,⟨true,4133982293294⟩⟩,
    ⟨⟨false,131931377588⟩,⟨false,131932304881⟩⟩, ⟨⟨false,1168222542⟩,⟨false,1168313438⟩⟩,
    ⟨⟨true,13627804⟩,⟨true,13627672⟩⟩, ⟨⟨true,1036854⟩,⟨true,1036761⟩⟩,
    ⟨⟨false,10986⟩,⟨false,10991⟩⟩, ⟨⟨false,1337⟩,⟨false,1341⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4133979674268⟩,⟨false,4134037213734⟩⟩,
    ⟨⟨false,132646504850⟩,⟨false,132682525681⟩⟩, ⟨⟨false,1471235027⟩,⟨false,1471906928⟩⟩,
    ⟨⟨true,12718690⟩,⟨true,12705914⟩⟩, ⟨⟨true,1336261⟩,⟨true,1334979⟩⟩,
    ⟨⟨false,5943⟩,⟨false,5967⟩⟩, ⟨⟨false,2079⟩,⟨false,2086⟩⟩, ⟨⟨false,22⟩,⟨false,26⟩⟩,
    ⟨⟨true,5⟩,⟨true,2⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1773704598019⟩,⟨false,1774285292401⟩⟩, [
        ⟨⟨false,1762580761490⟩,⟨false,1763166693188⟩⟩,
        ⟨⟨true,197645522519⟩,⟨true,197489296919⟩⟩,
        ⟨⟨false,22158232391⟩,⟨false,22186149242⟩⟩, ⟨⟨true,2493867368⟩,⟨true,2489538014⟩⟩,
        ⟨⟨false,280084238⟩,⟨false,280708444⟩⟩, ⟨⟨true,31638932⟩,⟨true,31552801⟩⟩,
        ⟨⟨false,3559244⟩,⟨false,3570806⟩⟩, ⟨⟨true,403545⟩,⟨true,401999⟩⟩,
        ⟨⟨false,45450⟩,⟨false,45678⟩⟩, ⟨⟨true,5196⟩,⟨true,5126⟩⟩,
        ⟨⟨false,557⟩,⟨false,612⟩⟩, ⟨⟨true,92⟩,⟨true,41⟩⟩], [
        ⟨⟨false,1773704598019⟩,⟨false,1774285292401⟩⟩,
        ⟨⟨true,198895336750⟩,⟨true,198739100359⟩⟩,
        ⟨⟨false,22298842040⟩,⟨false,22326828951⟩⟩, ⟨⟨true,2509723649⟩,⟨true,2505378486⟩⟩,
        ⟨⟨false,281871111⟩,⟨false,282498007⟩⟩, ⟨⟨true,31841170⟩,⟨true,31754632⟩⟩,
        ⟨⟨false,3582070⟩,⟨false,3593689⟩⟩, ⟨⟨true,406139⟩,⟨true,404585⟩⟩,
        ⟨⟨false,45741⟩,⟨false,45972⟩⟩, ⟨⟨true,5230⟩,⟨true,5158⟩⟩,
        ⟨⟨false,561⟩,⟨false,616⟩⟩, ⟨⟨true,92⟩,⟨true,41⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3070279643542⟩,⟨false,3071235635024⟩⟩, [
        ⟨⟨false,3052986153354⟩,⟨false,3053951213799⟩⟩,
        ⟨⟨true,323604856439⟩,⟨true,323345403629⟩⟩,
        ⟨⟨false,34455751785⟩,⟨false,34500392411⟩⟩, ⟨⟨true,3699951746⟩,⟨true,3693319378⟩⟩,
        ⟨⟨false,398131177⟩,⟨false,399048161⟩⟩, ⟨⟨true,43270961⟩,⟨true,43149306⟩⟩,
        ⟨⟨false,4700406⟩,⟨false,4716172⟩⟩, ⟨⟨true,516533⟩,⟨true,514474⟩⟩,
        ⟨⟨false,56537⟩,⟨false,56862⟩⟩, ⟨⟨true,6324⟩,⟨true,6200⟩⟩,
        ⟨⟨false,642⟩,⟨false,748⟩⟩, ⟨⟨true,128⟩,⟨true,28⟩⟩], [
        ⟨⟨false,3070279643542⟩,⟨false,3071235635024⟩⟩,
        ⟨⟨true,325458570776⟩,⟨true,325199147649⟩⟩,
        ⟨⟨false,34655586386⟩,⟨false,34700326704⟩⟩, ⟨⟨true,3721632412⟩,⟨true,3714977951⟩⟩,
        ⟨⟨false,400490601⟩,⟨false,401411228⟩⟩, ⟨⟨true,43529768⟩,⟨true,43407577⟩⟩,
        ⟨⟨false,4728807⟩,⟨false,4744642⟩⟩, ⟨⟨true,519680⟩,⟨true,517612⟩⟩,
        ⟨⟨false,56883⟩,⟨false,57207⟩⟩, ⟨⟨true,6364⟩,⟨true,6239⟩⟩,
        ⟨⟨false,646⟩,⟨false,752⟩⟩, ⟨⟨true,128⟩,⟨true,28⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,4010243790766⟩,⟨false,4011436240906⟩⟩, [
        ⟨⟨false,3989710042641⟩,⟨false,3990914188019⟩⟩,
        ⟨⟨true,401373555947⟩,⟨true,401046207500⟩⟩,
        ⟨⟨false,40917476424⟩,⟨false,40971877504⟩⟩, ⟨⟨true,4239841240⟩,⟨true,4232042250⟩⟩,
        ⟨⟨false,443156652⟩,⟨false,444201492⟩⟩, ⟨⟨true,47056604⟩,⟨true,46921594⟩⟩,
        ⟨⟨false,5017193⟩,⟨false,5034331⟩⟩, ⟨⟨true,543348⟩,⟨true,541126⟩⟩,
        ⟨⟨false,58763⟩,⟨false,59148⟩⟩, ⟨⟨true,6539⟩,⟨true,6364⟩⟩,
        ⟨⟨false,634⟩,⟨false,788⟩⟩, ⟨⟨true,160⟩,⟨true,12⟩⟩], [
        ⟨⟨false,4010243790766⟩,⟨false,4011436240906⟩⟩,
        ⟨⟨true,403497375431⟩,⟨true,403170098158⟩⟩,
        ⟨⟨false,41139889558⟩,⟨false,41194402096⟩⟩, ⟨⟨true,4263415878⟩,⟨true,4255592504⟩⟩,
        ⟨⟨false,445674942⟩,⟨false,446723730⟩⟩, ⟨⟨true,47328819⟩,⟨true,47193240⟩⟩,
        ⟨⟨false,5046722⟩,⟨false,5063934⟩⟩, ⟨⟨true,546592⟩,⟨true,544360⟩⟩,
        ⟨⟨false,59119⟩,⟨false,59503⟩⟩, ⟨⟨true,6580⟩,⟨true,6404⟩⟩,
        ⟨⟨false,638⟩,⟨false,793⟩⟩, ⟨⟨true,160⟩,⟨true,12⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4686050005628⟩,⟨false,4687386886872⟩⟩, [
        ⟨⟨false,4663933686907⟩,⟨false,4665283948277⟩⟩,
        ⟨⟨true,447466088257⟩,⟨true,447094157116⟩⟩,
        ⟨⟨false,44074417488⟩,⟨false,44134329292⟩⟩, ⟨⟨true,4457636007⟩,⟨true,4449283209⟩⟩,
        ⟨⟨false,458160356⟩,⟨false,459255926⟩⟩, ⟨⟨true,48100934⟩,⟨true,47961486⟩⟩,
        ⟨⟨false,5089500⟩,⟨false,5107042⟩⟩, ⟨⟨true,548446⟩,⟨true,546150⟩⟩,
        ⟨⟨false,59091⟩,⟨false,59527⟩⟩, ⟨⟨true,6588⟩,⟨true,6365⟩⟩,
        ⟨⟨false,618⟩,⟨false,820⟩⟩, ⟨⟨true,192⟩,⟨false,4⟩⟩], [
        ⟨⟨false,4686050005628⟩,⟨false,4687386886872⟩⟩,
        ⟨⟨true,449698783001⟩,⟨true,449326950978⟩⟩,
        ⟨⟨false,44304352055⟩,⟨false,44364379646⟩⟩, ⟨⟨true,4481732708⟩,⟨true,4473354778⟩⟩,
        ⟨⟨false,460714904⟩,⟨false,461814507⟩⟩, ⟨⟨true,48375686⟩,⟨true,48235661⟩⟩,
        ⟨⟨false,5119207⟩,⟨false,5136822⟩⟩, ⟨⟨true,551702⟩,⟨true,549396⟩⟩,
        ⟨⟨false,59449⟩,⟨false,59884⟩⟩, ⟨⟨true,6629⟩,⟨true,6405⟩⟩,
        ⟨⟨false,622⟩,⟨false,825⟩⟩, ⟨⟨true,192⟩,⟨false,4⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5167920501246⟩,⟨false,5169342152566⟩⟩, [
        ⟨⟨false,5145107506807⟩,⟨false,5146543536617⟩⟩,
        ⟨⟨true,473275344910⟩,⟨true,472874117250⟩⟩,
        ⟨⟨false,45464256590⟩,⟨false,45527134973⟩⟩, ⟨⟨true,4533258136⟩,⟨true,4524666141⟩⟩,
        ⟨⟨false,462272941⟩,⟨false,463386027⟩⟩, ⟨⟨true,48327788⟩,⟨true,48187098⟩⟩,
        ⟨⟨false,5101925⟩,⟨false,5119583⟩⟩, ⟨⟨true,549163⟩,⟨true,546816⟩⟩,
        ⟨⟨false,59105⟩,⟨false,59590⟩⟩, ⟨⟨true,6620⟩,⟨true,6349⟩⟩,
        ⟨⟨false,602⟩,⟨false,852⟩⟩, ⟨⟨true,224⟩,⟨false,20⟩⟩], [
        ⟨⟨false,5167920501246⟩,⟨false,5169342152566⟩⟩,
        ⟨⟨true,475545811933⟩,⟨true,475144697881⟩⟩,
        ⟨⟨false,45696252658⟩,⟨false,45759248283⟩⟩, ⟨⟨true,4557468142⟩,⟨true,4548850809⟩⟩,
        ⟨⟨false,464833729⟩,⟨false,465950864⟩⟩, ⟨⟨true,48602887⟩,⟨true,48461619⟩⟩,
        ⟨⟨false,5131654⟩,⟨false,5149384⟩⟩, ⟨⟨true,552420⟩,⟨true,550063⟩⟩,
        ⟨⟨false,59463⟩,⟨false,59947⟩⟩, ⟨⟨true,6661⟩,⟨true,6389⟩⟩,
        ⟨⟨false,606⟩,⟨false,857⟩⟩, ⟨⟨true,224⟩,⟨false,20⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5508670412469⟩,⟨false,5510139144379⟩⟩, [
        ⟨⟨false,5485597462051⟩,⟨false,5487081101895⟩⟩,
        ⟨⟨true,486501735384⟩,⟨true,486081179108⟩⟩,
        ⟨⟨false,45982691956⟩,⟨false,46047050458⟩⟩, ⟨⟨true,4553930385⟩,⟨true,4545249566⟩⟩,
        ⟨⟨false,463098920⟩,⟨false,464216864⟩⟩, ⟨⟨true,48361531⟩,⟨true,48220559⟩⟩,
        ⟨⟨false,5103271⟩,⟨false,5120988⟩⟩, ⟨⟨true,549243⟩,⟨true,546847⟩⟩,
        ⟨⟨false,59089⟩,⟨false,59622⟩⟩, ⟨⟨true,6652⟩,⟨true,6333⟩⟩,
        ⟨⟨false,586⟩,⟨false,884⟩⟩, ⟨⟨true,256⟩,⟨false,36⟩⟩], [
        ⟨⟨false,5508670412469⟩,⟨false,5510139144379⟩⟩,
        ⟨⟨true,488782517707⟩,⟨true,488362080645⟩⟩,
        ⟨⟨false,46215102190⟩,⟨false,46279578350⟩⟩, ⟨⟨true,4578157222⟩,⟨true,4569451019⟩⟩,
        ⟨⟨false,465660395⟩,⟨false,466782390⟩⟩, ⟨⟨true,48636655⟩,⟨true,48495108⟩⟩,
        ⟨⟨false,5133000⟩,⟨false,5150790⟩⟩, ⟨⟨true,552500⟩,⟨true,550094⟩⟩,
        ⟨⟨false,59447⟩,⟨false,59979⟩⟩, ⟨⟨true,6693⟩,⟨true,6373⟩⟩,
        ⟨⟨false,590⟩,⟨false,889⟩⟩, ⟨⟨true,256⟩,⟨false,36⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5747637685365⟩,⟨false,5749130424648⟩⟩, [
        ⟨⟨false,5724493859308⟩,⟨false,5726001736809⟩⟩,
        ⟨⟨true,492231780330⟩,⟨true,491798377434⟩⟩,
        ⟨⟨false,46123870602⟩,⟨false,46188866991⟩⟩, ⟨⟨true,4557539944⟩,⟨true,4548834311⟩⟩,
        ⟨⟨false,463192149⟩,⟨false,464311008⟩⟩, ⟨⟨true,48364058⟩,⟨true,48223015⟩⟩,
        ⟨⟨false,5103314⟩,⟨false,5121079⟩⟩, ⟨⟨true,549275⟩,⟨true,546831⟩⟩,
        ⟨⟨false,59073⟩,⟨false,59654⟩⟩, ⟨⟨true,6684⟩,⟨true,6317⟩⟩,
        ⟨⟨false,570⟩,⟨false,916⟩⟩, ⟨⟨true,288⟩,⟨false,52⟩⟩], [
        ⟨⟨false,5747637685365⟩,⟨false,5749130424648⟩⟩,
        ⟨⟨true,494514360904⟩,⟨true,494081078483⟩⟩,
        ⟨⟨false,46356327641⟩,⟨false,46421441776⟩⟩, ⟨⟨true,4581768028⟩,⟨true,4573037011⟩⟩,
        ⟨⟨false,465753658⟩,⟨false,466876565⟩⟩, ⟨⟨true,48639183⟩,⟨true,48497564⟩⟩,
        ⟨⟨false,5133043⟩,⟨false,5150881⟩⟩, ⟨⟨true,552532⟩,⟨true,550078⟩⟩,
        ⟨⟨false,59431⟩,⟨false,60011⟩⟩, ⟨⟨true,6725⟩,⟨true,6357⟩⟩,
        ⟨⟨false,574⟩,⟨false,921⟩⟩, ⟨⟨true,288⟩,⟨false,52⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,5913840495745⟩,⟨false,5915343673428⟩⟩, [
        ⟨⟨false,5890688326337⟩,⟨false,5892206696506⟩⟩,
        ⟨⟨true,493737425939⟩,⟨true,493295395144⟩⟩,
        ⟨⟨false,46140412205⟩,⟨false,46205588967⟩⟩, ⟨⟨true,4557745601⟩,⟨true,4549036639⟩⟩,
        ⟨⟨false,463194755⟩,⟨false,464313706⟩⟩, ⟨⟨true,48364121⟩,⟨true,48223030⟩⟩,
        ⟨⟨false,5103298⟩,⟨false,5121111⟩⟩, ⟨⟨true,549307⟩,⟨true,546815⟩⟩,
        ⟨⟨false,59057⟩,⟨false,59686⟩⟩, ⟨⟨true,6716⟩,⟨true,6301⟩⟩,
        ⟨⟨false,554⟩,⟨false,948⟩⟩, ⟨⟨true,320⟩,⟨false,68⟩⟩], [
        ⟨⟨false,5913840495745⟩,⟨false,5915343673428⟩⟩,
        ⟨⟨true,496020108522⟩,⟨true,495578198183⟩⟩,
        ⟨⟨false,46372870567⟩,⟨false,46438165081⟩⟩, ⟨⟨true,4581973705⟩,⟨true,4573239356⟩⟩,
        ⟨⟨false,465756264⟩,⟨false,466879263⟩⟩, ⟨⟨true,48639246⟩,⟨true,48497579⟩⟩,
        ⟨⟨false,5133027⟩,⟨false,5150913⟩⟩, ⟨⟨true,552564⟩,⟨true,550062⟩⟩,
        ⟨⟨false,59415⟩,⟨false,60043⟩⟩, ⟨⟨true,6757⟩,⟨true,6341⟩⟩,
        ⟨⟨false,558⟩,⟨false,953⟩⟩, ⟨⟨true,320⟩,⟨false,68⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,6028478197384⟩,⟨false,6029988532983⟩⟩, [
        ⟨⟨false,6005322911930⟩,⟨false,6006848467413⟩⟩,
        ⟨⟨true,493057394594⟩,⟨true,492609483150⟩⟩,
        ⟨⟨false,46146577149⟩,⟨false,46211833114⟩⟩, ⟨⟨true,4557682571⟩,⟨true,4548972406⟩⟩,
        ⟨⟨false,463195426⟩,⟨false,464314440⟩⟩, ⟨⟨true,48364134⟩,⟨true,48222995⟩⟩,
        ⟨⟨false,5103282⟩,⟨false,5121143⟩⟩, ⟨⟨true,549324⟩,⟨true,546784⟩⟩,
        ⟨⟨false,59041⟩,⟨false,59718⟩⟩, ⟨⟨true,6733⟩,⟨true,6270⟩⟩,
        ⟨⟨false,538⟩,⟨false,980⟩⟩, ⟨⟨true,337⟩,⟨false,99⟩⟩], [
        ⟨⟨false,6028478197384⟩,⟨false,6029988532983⟩⟩,
        ⟨⟨true,495340045223⟩,⟨true,494892254512⟩⟩,
        ⟨⟨false,46379035859⟩,⟨false,46444409580⟩⟩, ⟨⟨true,4581910670⟩,⟨true,4573175118⟩⟩,
        ⟨⟨false,465756935⟩,⟨false,466879998⟩⟩, ⟨⟨true,48639259⟩,⟨true,48497544⟩⟩,
        ⟨⟨false,5133011⟩,⟨false,5150945⟩⟩, ⟨⟨true,552581⟩,⟨true,550031⟩⟩,
        ⟨⟨false,59399⟩,⟨false,60075⟩⟩, ⟨⟨true,6774⟩,⟨true,6310⟩⟩,
        ⟨⟨false,542⟩,⟨false,985⟩⟩, ⟨⟨true,337⟩,⟨false,99⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6106894190918⟩,⟨false,6108412715206⟩⟩, [
        ⟨⟨false,6083720815733⟩,⟨false,6085254637441⟩⟩,
        ⟨⟨true,491411826377⟩,⟨true,490959841523⟩⟩,
        ⟨⟨false,46182593105⟩,⟨false,46248011349⟩⟩, ⟨⟨true,4556864063⟩,⟨true,4548148224⟩⟩,
        ⟨⟨false,463214639⟩,⟨false,464333859⟩⟩, ⟨⟨true,48363692⟩,⟨true,48222502⟩⟩,
        ⟨⟨false,5103272⟩,⟨false,5121181⟩⟩, ⟨⟨true,549340⟩,⟨true,546752⟩⟩,
        ⟨⟨false,59025⟩,⟨false,59750⟩⟩, ⟨⟨true,6749⟩,⟨true,6238⟩⟩,
        ⟨⟨false,522⟩,⟨false,1012⟩⟩, ⟨⟨true,353⟩,⟨false,131⟩⟩], [
        ⟨⟨false,6106894190918⟩,⟨false,6108412715206⟩⟩,
        ⟨⟨true,493694065759⟩,⟨true,493242202673⟩⟩,
        ⟨⟨false,46415061476⟩,⟨false,46480597475⟩⟩, ⟨⟨true,4581091928⟩,⟨true,4572350699⟩⟩,
        ⟨⟨false,465776154⟩,⟨false,466899423⟩⟩, ⟨⟨true,48638817⟩,⟨true,48497051⟩⟩,
        ⟨⟨false,5133001⟩,⟨false,5150983⟩⟩, ⟨⟨true,552597⟩,⟨true,549999⟩⟩,
        ⟨⟨false,59383⟩,⟨false,60107⟩⟩, ⟨⟨true,6790⟩,⟨true,6278⟩⟩,
        ⟨⟨false,526⟩,⟨false,1017⟩⟩, ⟨⟨true,353⟩,⟨false,131⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6160090197199⟩,⟨false,6161616526585⟩⟩, [
        ⟨⟨false,6136881546176⟩,⟨false,6138423263460⟩⟩,
        ⟨⟨true,489492008942⟩,⟨true,489037164812⟩⟩,
        ⟨⟨false,46252931941⟩,⟨false,46318545574⟩⟩, ⟨⟨true,4554250579⟩,⟨true,4545524085⟩⟩,
        ⟨⟨false,463313029⟩,⟨false,464432837⟩⟩, ⟨⟨true,48359961⟩,⟨true,48218697⟩⟩,
        ⟨⟨false,5103393⟩,⟨false,5121350⟩⟩, ⟨⟨true,549356⟩,⟨true,546720⟩⟩,
        ⟨⟨false,59009⟩,⟨false,59782⟩⟩, ⟨⟨true,6765⟩,⟨true,6206⟩⟩,
        ⟨⟨false,506⟩,⟨false,1044⟩⟩, ⟨⟨true,369⟩,⟨false,163⟩⟩], [
        ⟨⟨false,6160090197199⟩,⟨false,6161616526585⟩⟩,
        ⟨⟨true,491772937624⟩,⟨true,491318216918⟩⟩,
        ⟨⟨false,46485449679⟩,⟨false,46551181054⟩⟩, ⟨⟨true,4578476563⟩,⟨true,4569724678⟩⟩,
        ⟨⟨false,465874618⟩,⟨false,466998472⟩⟩, ⟨⟨true,48635084⟩,⟨true,48493244⟩⟩,
        ⟨⟨false,5133122⟩,⟨false,5151152⟩⟩, ⟨⟨true,552613⟩,⟨true,549967⟩⟩,
        ⟨⟨false,59367⟩,⟨false,60139⟩⟩, ⟨⟨true,6806⟩,⟨true,6246⟩⟩,
        ⟨⟨false,510⟩,⟨false,1049⟩⟩, ⟨⟨true,369⟩,⟨false,163⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6195879283197⟩,⟨false,6197412388575⟩⟩, [
        ⟨⟨false,6172623134946⟩,⟨false,6174171711959⟩⟩,
        ⟨⟨true,487658394027⟩,⟨true,487201519826⟩⟩,
        ⟨⟨false,46347680610⟩,⟨false,46413488831⟩⟩, ⟨⟨true,4549319325⟩,⟨true,4540578307⟩⟩,
        ⟨⟨false,463571467⟩,⟨false,464692307⟩⟩, ⟨⟨true,48346344⟩,⟨true,48204970⟩⟩,
        ⟨⟨false,5104093⟩,⟨false,5122103⟩⟩, ⟨⟨true,549341⟩,⟨true,546657⟩⟩,
        ⟨⟨false,58993⟩,⟨false,59814⟩⟩, ⟨⟨true,6781⟩,⟨true,6174⟩⟩,
        ⟨⟨false,490⟩,⟨false,1076⟩⟩, ⟨⟨true,385⟩,⟨false,195⟩⟩], [
        ⟨⟨false,6195879283197⟩,⟨false,6197412388575⟩⟩,
        ⟨⟨true,489936850786⟩,⟨true,489480101926⟩⟩,
        ⟨⟨false,46580327910⟩,⟨false,46646253884⟩⟩, ⟨⟨true,4573538469⟩,⟨true,4564772057⟩⟩,
        ⟨⟨false,466133419⟩,⟨false,467258308⟩⟩, ⟨⟨true,48621450⟩,⟨true,48479495⟩⟩,
        ⟨⟨false,5133823⟩,⟨false,5151906⟩⟩, ⟨⟨true,552598⟩,⟨true,549904⟩⟩,
        ⟨⟨false,59351⟩,⟨false,60171⟩⟩, ⟨⟨true,6822⟩,⟨true,6214⟩⟩,
        ⟨⟨false,494⟩,⟨false,1081⟩⟩, ⟨⟨true,385⟩,⟨false,195⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6219758461838⟩,⟨false,6221297113146⟩⟩, [
        ⟨⟨false,6196449178247⟩,⟨false,6198003369834⟩⟩,
        ⟨⟨true,486072654462⟩,⟨true,485614326517⟩⟩,
        ⟨⟨false,46453674311⟩,⟨false,46519658802⟩⟩, ⟨⟨true,4542203728⟩,⟨true,4533445806⟩⟩,
        ⟨⟨false,464051190⟩,⟨false,465173537⟩⟩, ⟨⟨true,48313885⟩,⟨true,48172344⟩⟩,
        ⟨⟨false,5106275⟩,⟨false,5124346⟩⟩, ⟨⟨true,549214⟩,⟨true,546482⟩⟩,
        ⟨⟨false,58979⟩,⟨false,59848⟩⟩, ⟨⟨true,6797⟩,⟨true,6142⟩⟩,
        ⟨⟨false,474⟩,⟨false,1108⟩⟩, ⟨⟨true,401⟩,⟨false,227⟩⟩], [
        ⟨⟨false,6219758461838⟩,⟨false,6221297113146⟩⟩,
        ⟨⟨true,488347544224⟩,⟨true,487889343429⟩⟩,
        ⟨⟨false,46686562109⟩,⟨false,46752664390⟩⟩, ⟨⟨true,4566406589⟩,⟨true,4557623257⟩⟩,
        ⟨⟨false,466614251⟩,⟨false,467740646⟩⟩, ⟨⟨true,48588917⟩,⟨true,48446793⟩⟩,
        ⟨⟨false,5136012⟩,⟨false,5154154⟩⟩, ⟨⟨true,552471⟩,⟨true,549729⟩⟩,
        ⟨⟨false,59337⟩,⟨false,60205⟩⟩, ⟨⟨true,6838⟩,⟨true,6182⟩⟩,
        ⟨⟨false,478⟩,⟨false,1113⟩⟩, ⟨⟨true,401⟩,⟨false,227⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6235559490449⟩,⟨false,6237102494605⟩⟩, [
        ⟨⟨false,6212197123911⟩,⟨false,6213755720067⟩⟩,
        ⟨⟨true,484783353340⟩,⟨true,484323969653⟩⟩,
        ⟨⟨false,46559532556⟩,⟨false,46625668135⟩⟩, ⟨⟨true,4533487031⟩,⟨true,4524711485⟩⟩,
        ⟨⟨false,464771010⟩,⟨false,465895251⟩⟩, ⟨⟨true,48254294⟩,⟨true,48112518⟩⟩,
        ⟨⟨false,5111203⟩,⟨false,5129339⟩⟩, ⟨⟨true,548825⟩,⟨true,546044⟩⟩,
        ⟨⟨false,58990⟩,⟨false,59907⟩⟩, ⟨⟨true,6813⟩,⟨true,6110⟩⟩,
        ⟨⟨false,458⟩,⟨false,1140⟩⟩, ⟨⟨true,417⟩,⟨false,259⟩⟩], [
        ⟨⟨false,6235559490449⟩,⟨false,6237102494605⟩⟩,
        ⟨⟨true,487053872044⟩,⟨true,486594617172⟩⟩,
        ⟨⟨false,46792781318⟩,⟨false,46859034769⟩⟩, ⟨⟨true,4557659995⟩,⟨true,4548859020⟩⟩,
        ⟨⟨false,467336555⟩,⟨false,468464847⟩⟩, ⟨⟨true,48529119⟩,⟨true,48386759⟩⟩,
        ⟨⟨false,5140956⟩,⟨false,5159164⟩⟩, ⟨⟨true,552081⟩,⟨true,549289⟩⟩,
        ⟨⟨false,59348⟩,⟨false,60264⟩⟩, ⟨⟨true,6854⟩,⟨true,6150⟩⟩,
        ⟨⟨false,462⟩,⟨false,1145⟩⟩, ⟨⟨true,417⟩,⟨false,259⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6245928768763⟩,⟨false,6247475080919⟩⟩, [
        ⟨⟨false,6222517334537⟩,⟨false,6224079275045⟩⟩,
        ⟨⟨true,483779719318⟩,⟨true,483319554852⟩⟩,
        ⟨⟨false,46657334885⟩,⟨false,46723595338⟩⟩, ⟨⟨true,4523936709⟩,⟨true,4515144101⟩⟩,
        ⟨⟨false,465705518⟩,⟨false,466831902⟩⟩, ⟨⟨true,48162685⟩,⟨true,48020611⟩⟩,
        ⟨⟨false,5120184⟩,⟨false,5138395⟩⟩, ⟨⟨true,547963⟩,⟨true,545128⟩⟩,
        ⟨⟨false,59053⟩,⟨false,60018⟩⟩, ⟨⟨true,6829⟩,⟨true,6078⟩⟩,
        ⟨⟨false,442⟩,⟨false,1172⟩⟩, ⟨⟨true,433⟩,⟨false,291⟩⟩], [
        ⟨⟨false,6245928768763⟩,⟨false,6247475080919⟩⟩,
        ⟨⟨true,486045446494⟩,⟨true,485585412071⟩⟩,
        ⟨⟨false,46891052501⟩,⟨false,46957430956⟩⟩, ⟨⟨true,4548063700⟩,⟨true,4539245632⟩⟩,
        ⟨⟨false,468275582⟩,⟨false,469406022⟩⟩, ⟨⟨true,48437065⟩,⟨true,48294406⟩⟩,
        ⟨⟨false,5149980⟩,⟨false,5168264⟩⟩, ⟨⟨true,551212⟩,⟨true,548370⟩⟩,
        ⟨⟨false,59411⟩,⟨false,60376⟩⟩, ⟨⟨true,6870⟩,⟨true,6118⟩⟩,
        ⟨⟨false,446⟩,⟨false,1177⟩⟩, ⟨⟨true,433⟩,⟨false,291⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6252677294351⟩,⟨false,6254226055350⟩⟩, [
        ⟨⟨false,6229223043028⟩,⟨false,6230787456257⟩⟩,
        ⟨⟨true,483024056093⟩,⟨true,482563316674⟩⟩,
        ⟨⟨false,46742621283⟩,⟨false,46808982150⟩⟩, ⟨⟨true,4514296226⟩,⟨true,4505487959⟩⟩,
        ⟨⟨false,466796926⟩,⟨false,467925594⟩⟩, ⟨⟨true,48038951⟩,⟨true,47896527⟩⟩,
        ⟨⟨false,5134214⟩,⟨false,5152513⟩⟩, ⟨⟨true,546389⟩,⟨true,543502⟩⟩,
        ⟨⟨false,59211⟩,⟨false,60226⟩⟩, ⟨⟨true,6832⟩,⟨true,6033⟩⟩,
        ⟨⟨false,426⟩,⟨false,1204⟩⟩, ⟨⟨true,449⟩,⟨false,323⟩⟩], [
        ⟨⟨false,6252677294351⟩,⟨false,6254226055350⟩⟩,
        ⟨⟨true,485284943250⟩,⟨true,484824334561⟩⟩,
        ⟨⟨false,46976886845⟩,⟨false,47043365894⟩⟩, ⟨⟨true,4538361085⟩,⟨true,4529527313⟩⟩,
        ⟨⟨false,469374044⟩,⟨false,470506778⟩⟩, ⟨⟨true,48312528⟩,⟨true,48169518⟩⟩,
        ⟨⟨false,5164104⟩,⟨false,5182475⟩⟩, ⟨⟨true,549629⟩,⟨true,546730⟩⟩,
        ⟨⟨false,59572⟩,⟨false,60585⟩⟩, ⟨⟨true,6873⟩,⟨true,6073⟩⟩,
        ⟨⟨false,430⟩,⟨false,1209⟩⟩, ⟨⟨true,449⟩,⟨false,323⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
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
    ⟨true, ⟨⟨false,5629212755513⟩,⟨false,5636009798913⟩⟩, [
        ⟨⟨false,5593555598275⟩,⟨false,5600359296204⟩⟩,
        ⟨⟨true,630945053900⟩,⟨true,629684863392⟩⟩,
        ⟨⟨false,70981088144⟩,⟨false,71179609521⟩⟩, ⟨⟨true,8040855414⟩,⟨true,8011987993⟩⟩,
        ⟨⟨false,905543781⟩,⟨false,909546339⟩⟩, ⟨⟨true,103018663⟩,⟨true,102480817⟩⟩,
        ⟨⟨false,11612637⟩,⟨false,11683365⟩⟩, ⟨⟨true,1326712⟩,⟨true,1317533⟩⟩,
        ⟨⟨false,149653⟩,⟨false,150860⟩⟩, ⟨⟨true,17190⟩,⟨true,17002⟩⟩,
        ⟨⟨false,1914⟩,⟨false,1985⟩⟩, ⟨⟨true,250⟩,⟨true,194⟩⟩], [
        ⟨⟨false,5629212755513⟩,⟨false,5636009798913⟩⟩,
        ⟨⟨true,634972373809⟩,⟨true,633709696426⟩⟩,
        ⟨⟨false,71435992993⟩,⟨false,71635166212⟩⟩, ⟨⟨true,8092453914⟩,⟨true,8063470218⟩⟩,
        ⟨⟨false,911377557⟩,⟨false,915398171⟩⟩, ⟨⟨true,103683170⟩,⟨true,103142713⟩⟩,
        ⟨⟨false,11687831⟩,⟨false,11758912⟩⟩, ⟨⟨true,1335313⟩,⟨true,1326083⟩⟩,
        ⟨⟨false,150628⟩,⟨false,151836⟩⟩, ⟨⟨true,17304⟩,⟨true,17114⟩⟩,
        ⟨⟨false,1925⟩,⟨false,1998⟩⟩, ⟨⟨true,252⟩,⟨true,196⟩⟩, ⟨⟨true,2⟩,⟨false,52⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,9167432701242⟩,⟨false,9177976677087⟩⟩, [
        ⟨⟨false,9114732791827⟩,⟨false,9125291063586⟩⟩,
        ⟨⟨true,977039761174⟩,⟨true,975115112479⟩⟩,
        ⟨⟨false,104928817398⟩,⟨false,105222207482⟩⟩,
        ⟨⟨true,11395328585⟩,⟨true,11354163914⟩⟩, ⟨⟨false,1235157249⟩,⟨false,1240668910⟩⟩,
        ⟨⟨true,135760559⟩,⟨true,135043862⟩⟩, ⟨⟨false,14834996⟩,⟨false,14926443⟩⟩,
        ⟨⟨true,1648487⟩,⟨true,1636922⟩⟩, ⟨⟨false,181348⟩,⟨false,182852⟩⟩,
        ⟨⟨true,20397⟩,⟨true,20129⟩⟩, ⟨⟨false,2201⟩,⟨false,2328⟩⟩, ⟨⟨true,308⟩,⟨true,199⟩⟩], [
        ⟨⟨false,9167432701242⟩,⟨false,9177976677087⟩⟩,
        ⟨⟨true,982745694087⟩,⟨true,980817828643⟩⟩,
        ⟨⟨false,105549200454⟩,⟨false,105843462793⟩⟩,
        ⟨⟨true,11463311744⟩,⟨true,11421994133⟩⟩, ⟨⟨false,1242608804⟩,⟨false,1248143642⟩⟩,
        ⟨⟨true,136586082⟩,⟨true,135866115⟩⟩, ⟨⟨false,14926111⟩,⟨false,15017991⟩⟩,
        ⟨⟨true,1658680⟩,⟨true,1647056⟩⟩, ⟨⟨false,182481⟩,⟨false,183988⟩⟩,
        ⟨⟨true,20528⟩,⟨true,20260⟩⟩, ⟨⟨false,2216⟩,⟨false,2341⟩⟩, ⟨⟨true,310⟩,⟨true,201⟩⟩,
        ⟨⟨true,18⟩,⟨false,84⟩⟩, ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,11371489384368⟩,⟨false,11384040356709⟩⟩, [
        ⟨⟨false,11311078390469⟩,⟨false,11323649460705⟩⟩,
        ⟨⟨true,1160870855572⟩,⟨true,1158602429396⟩⟩,
        ⟨⟨false,120296060789⟩,⟨false,120633233744⟩⟩,
        ⟨⟨true,12690475527⟩,⟨true,12644352325⟩⟩, ⟨⟨false,1343739152⟩,⟨false,1349778148⟩⟩,
        ⟨⟨true,144974326⟩,⟨true,144203656⟩⟩, ⟨⟨false,15609466⟩,⟨false,15706325⟩⟩,
        ⟨⟨true,1714663⟩,⟨true,1702537⟩⟩, ⟨⟨false,186899⟩,⟨false,188499⟩⟩,
        ⟨⟨true,20903⟩,⟨true,20578⟩⟩, ⟨⟨false,2215⟩,⟨false,2394⟩⟩, ⟨⟨true,340⟩,⟨true,183⟩⟩], [
        ⟨⟨false,11371489384368⟩,⟨false,11384040356709⟩⟩,
        ⟨⟨true,1167224349077⟩,⟨true,1164952550070⟩⟩,
        ⟨⟨false,120970929640⟩,⟨false,121309043100⟩⟩,
        ⟨⟨true,12763065555⟩,⟨true,12716778920⟩⟩, ⟨⟨false,1351579349⟩,⟨false,1357642813⟩⟩,
        ⟨⟨true,145832924⟩,⟨true,145058847⟩⟩, ⟨⟨false,15703381⟩,⟨false,15800685⟩⟩,
        ⟨⟨true,1725095⟩,⟨true,1712912⟩⟩, ⟨⟨false,188054⟩,⟨false,189654⟩⟩,
        ⟨⟨true,21036⟩,⟨true,20709⟩⟩, ⟨⟨false,2230⟩,⟨false,2407⟩⟩, ⟨⟨true,342⟩,⟨true,185⟩⟩,
        ⟨⟨true,34⟩,⟨false,116⟩⟩, ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,12732186489499⟩,⟨false,12745774681791⟩⟩, [
        ⟨⟨false,12668531102371⟩,⟨false,12682143061538⟩⟩,
        ⟨⟨true,1254570762962⟩,⟨true,1252127269712⟩⟩,
        ⟨⟨false,126763628329⟩,⟨false,127120223289⟩⟩,
        ⟨⟨true,13141224817⟩,⟨true,13093234045⟩⟩, ⟨⟨false,1375004200⟩,⟨false,1381210330⟩⟩,
        ⟨⟨true,147173801⟩,⟨true,146388773⟩⟩, ⟨⟨false,15762675⟩,⟨false,15860763⟩⟩,
        ⟨⟨true,1725560⟩,⟨true,1713299⟩⟩, ⟨⟨false,187637⟩,⟨false,189291⟩⟩,
        ⟨⟨true,20984⟩,⟨true,20607⟩⟩, ⟨⟨false,2199⟩,⟨false,2426⟩⟩, ⟨⟨true,372⟩,⟨true,167⟩⟩], [
        ⟨⟨false,12732186489499⟩,⟨false,12745774681791⟩⟩,
        ⟨⟨true,1261149441235⟩,⟨true,1258702568851⟩⟩,
        ⟨⟨false,127454181183⟩,⟨false,127811735657⟩⟩,
        ⟨⟨true,13214913670⟩,⟨true,13166756812⟩⟩, ⟨⟨false,1382921265⟩,⟨false,1389152140⟩⟩,
        ⟨⟨true,148037831⟩,⟨true,147249370⟩⟩, ⟨⟨false,15856974⟩,⟨false,15955508⟩⟩,
        ⟨⟨true,1736017⟩,⟨true,1723700⟩⟩, ⟨⟨false,188796⟩,⟨false,190447⟩⟩,
        ⟨⟨true,21117⟩,⟨true,20738⟩⟩, ⟨⟨false,2214⟩,⟨false,2439⟩⟩, ⟨⟨true,374⟩,⟨true,169⟩⟩,
        ⟨⟨true,50⟩,⟨false,148⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,13564718478166⟩,⟨false,13578817865783⟩⟩, [
        ⟨⟨false,13499832161116⟩,⟨false,13513957322829⟩⟩,
        ⟨⟨true,1299687617959⟩,⟨true,1297156219451⟩⟩,
        ⟨⟨false,129217540437⟩,⟨false,129582298501⟩⟩,
        ⟨⟨true,13276379398⟩,⟨true,13227750860⟩⟩, ⟨⟨false,1382419806⟩,⟨false,1388671913⟩⟩,
        ⟨⟨true,147587997⟩,⟨true,146799780⟩⟩, ⟨⟨false,15785559⟩,⟨false,15883889⟩⟩,
        ⟨⟨true,1726878⟩,⟨true,1714560⟩⟩, ⟨⟨false,187685⟩,⟨false,189388⟩⟩,
        ⟨⟨true,21016⟩,⟨true,20591⟩⟩, ⟨⟨false,2183⟩,⟨false,2458⟩⟩, ⟨⟨true,404⟩,⟨true,151⟩⟩], [
        ⟨⟨false,13564718478166⟩,⟨false,13578817865783⟩⟩,
        ⟨⟨true,1306333758485⟩,⟨true,1303798994938⟩⟩,
        ⟨⟨false,129911813124⟩,⟨false,130277535355⟩⟩,
        ⟨⟨true,13350274995⟩,⟨true,13301479806⟩⟩, ⟨⟨false,1390348354⟩,⟨false,1396625259⟩⟩,
        ⟨⟨true,148452675⟩,⟨true,147661017⟩⟩, ⟨⟨false,15879891⟩,⟨false,15978670⟩⟩,
        ⟨⟨true,1737340⟩,⟨true,1724961⟩⟩, ⟨⟨false,188844⟩,⟨false,190544⟩⟩,
        ⟨⟨true,21149⟩,⟨true,20722⟩⟩, ⟨⟨false,2198⟩,⟨false,2471⟩⟩, ⟨⟨true,406⟩,⟨true,153⟩⟩,
        ⟨⟨true,66⟩,⟨false,180⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,14069543838857⟩,⟨false,14083878401163⟩⟩, [
        ⟨⟨false,14004260989863⟩,⟨false,14018622269441⟩⟩,
        ⟨⟨true,1319581210937⟩,⟨true,1317006000786⟩⟩,
        ⟨⟨false,130007751802⟩,⟨false,130375680138⟩⟩,
        ⟨⟨true,13308371550⟩,⟨true,13259555877⟩⟩, ⟨⟨false,1383713114⟩,⟨false,1389975367⟩⟩,
        ⟨⟨true,147641631⟩,⟨true,146852858⟩⟩, ⟨⟨false,15787735⟩,⟨false,15886137⟩⟩,
        ⟨⟨true,1726995⟩,⟨true,1714626⟩⟩, ⟨⟨false,187669⟩,⟨false,189420⟩⟩,
        ⟨⟨true,21048⟩,⟨true,20575⟩⟩, ⟨⟨false,2167⟩,⟨false,2490⟩⟩, ⟨⟨true,436⟩,⟨true,135⟩⟩], [
        ⟨⟨false,14069543838857⟩,⟨false,14083878401163⟩⟩,
        ⟨⟨true,1326243303556⟩,⟨true,1323664736008⟩⟩,
        ⟨⟨false,130702673471⟩,⟨false,131071566936⟩⟩,
        ⟨⟨true,13382293881⟩,⟨true,13333311464⟩⟩, ⟨⟨false,1391642763⟩,⟨false,1397929823⟩⟩,
        ⟨⟨true,148506353⟩,⟨true,147714140⟩⟩, ⟨⟨false,15882070⟩,⟨false,15980919⟩⟩,
        ⟨⟨true,1737457⟩,⟨true,1725027⟩⟩, ⟨⟨false,188828⟩,⟨false,190576⟩⟩,
        ⟨⟨true,21181⟩,⟨true,20706⟩⟩, ⟨⟨false,2182⟩,⟨false,2503⟩⟩, ⟨⟨true,438⟩,⟨true,137⟩⟩,
        ⟨⟨true,82⟩,⟨false,212⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,14372920497424⟩,⟨false,14387351459827⟩⟩, [
        ⟨⟨false,14307543769423⟩,⟨false,14322001802710⟩⟩,
        ⟨⟨true,1327018464354⟩,⟨true,1324421318622⟩⟩,
        ⟨⟨false,130194590488⟩,⟨false,130563586088⟩⟩,
        ⟨⟨true,13313247531⟩,⟨true,13264390328⟩⟩, ⟨⟨false,1383841092⟩,⟨false,1390104856⟩⟩,
        ⟨⟨true,147645156⟩,⟨true,146856296⟩⟩, ⟨⟨false,15787806⟩,⟨false,15886257⟩⟩,
        ⟨⟨true,1727027⟩,⟨true,1714610⟩⟩, ⟨⟨false,187653⟩,⟨false,189452⟩⟩,
        ⟨⟨true,21080⟩,⟨true,20559⟩⟩, ⟨⟨false,2151⟩,⟨false,2522⟩⟩, ⟨⟨true,468⟩,⟨true,119⟩⟩], [
        ⟨⟨false,14372920497424⟩,⟨false,14387351459827⟩⟩,
        ⟨⟨true,1333682984086⟩,⟨true,1331082482787⟩⟩,
        ⟨⟨false,130889576467⟩,⟨false,131259537337⟩⟩,
        ⟨⟨true,13387171606⟩,⟨true,13338147651⟩⟩, ⟨⟨false,1391770789⟩,⟨false,1398059361⟩⟩,
        ⟨⟨true,148509879⟩,⟨true,147717578⟩⟩, ⟨⟨false,15882141⟩,⟨false,15981039⟩⟩,
        ⟨⟨true,1737489⟩,⟨true,1725011⟩⟩, ⟨⟨false,188812⟩,⟨false,190608⟩⟩,
        ⟨⟨true,21213⟩,⟨true,20690⟩⟩, ⟨⟨false,2166⟩,⟨false,2535⟩⟩, ⟨⟨true,470⟩,⟨true,121⟩⟩,
        ⟨⟨true,98⟩,⟨false,244⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,14553606257275⟩,⟨false,14568067888456⟩⟩, [
        ⟨⟨false,14488219673728⟩,⟨false,14502708448454⟩⟩,
        ⟨⟨true,1328739758937⟩,⟨true,1326131376400⟩⟩,
        ⟨⟨false,130214107636⟩,⟨false,130583344213⟩⟩,
        ⟨⟨true,13313497175⟩,⟨true,13264635438⟩⟩, ⟨⟨false,1383844326⟩,⟨false,1390108208⟩⟩,
        ⟨⟨true,147645230⟩,⟨true,146856321⟩⟩, ⟨⟨false,15787790⟩,⟨false,15886289⟩⟩,
        ⟨⟨true,1727059⟩,⟨true,1714594⟩⟩, ⟨⟨false,187637⟩,⟨false,189484⟩⟩,
        ⟨⟨true,21112⟩,⟨true,20543⟩⟩, ⟨⟨false,2135⟩,⟨false,2554⟩⟩, ⟨⟨true,500⟩,⟨true,103⟩⟩], [
        ⟨⟨false,14553606257275⟩,⟨false,14568067888456⟩⟩,
        ⟨⟨true,1335404402348⟩,⟨true,1332792664261⟩⟩,
        ⟨⟨false,130909095256⟩,⟨false,131279297109⟩⟩,
        ⟨⟨true,13387421272⟩,⟨true,13338392784⟩⟩, ⟨⟨false,1391774024⟩,⟨false,1398062713⟩⟩,
        ⟨⟨true,148509953⟩,⟨true,147717603⟩⟩, ⟨⟨false,15882125⟩,⟨false,15981071⟩⟩,
        ⟨⟨true,1737521⟩,⟨true,1724995⟩⟩, ⟨⟨false,188796⟩,⟨false,190640⟩⟩,
        ⟨⟨true,21245⟩,⟨true,20674⟩⟩, ⟨⟨false,2150⟩,⟨false,2567⟩⟩, ⟨⟨true,502⟩,⟨true,105⟩⟩,
        ⟨⟨true,114⟩,⟨false,276⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,14660250241638⟩,⟨false,14674728974109⟩⟩, [
        ⟨⟨false,14594860986880⟩,⟨false,14609366892031⟩⟩,
        ⟨⟨true,1328148248692⟩,⟨true,1325533440968⟩⟩,
        ⟨⟨false,130219381012⟩,⟨false,130588697167⟩⟩,
        ⟨⟨true,13313444245⟩,⟨true,13264581338⟩⟩, ⟨⟨false,1383844878⟩,⟨false,1390108820⟩⟩,
        ⟨⟨true,147645243⟩,⟨true,146856286⟩⟩, ⟨⟨false,15787774⟩,⟨false,15886321⟩⟩,
        ⟨⟨true,1727076⟩,⟨true,1714563⟩⟩, ⟨⟨false,187621⟩,⟨false,189516⟩⟩,
        ⟨⟨true,21129⟩,⟨true,20512⟩⟩, ⟨⟨false,2119⟩,⟨false,2586⟩⟩, ⟨⟨true,517⟩,⟨true,72⟩⟩], [
        ⟨⟨false,14660250241638⟩,⟨false,14674728974109⟩⟩,
        ⟨⟨true,1334812865223⟩,⟨true,1332194702197⟩⟩,
        ⟨⟨false,130914368923⟩,⟨false,131284650351⟩⟩,
        ⟨⟨true,13387368339⟩,⟨true,13338338682⟩⟩, ⟨⟨false,1391774577⟩,⟨false,1398063325⟩⟩,
        ⟨⟨true,148509966⟩,⟨true,147717568⟩⟩, ⟨⟨false,15882109⟩,⟨false,15981103⟩⟩,
        ⟨⟨true,1737538⟩,⟨true,1724964⟩⟩, ⟨⟨false,188780⟩,⟨false,190672⟩⟩,
        ⟨⟨true,21262⟩,⟨true,20643⟩⟩, ⟨⟨false,2134⟩,⟨false,2599⟩⟩, ⟨⟨true,519⟩,⟨true,74⟩⟩,
        ⟨⟨true,130⟩,⟨false,308⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,14722625605335⟩,⟨false,14737124236096⟩⟩, [
        ⟨⟨false,14657222318133⟩,⟨false,14671748195984⟩⟩,
        ⟨⟨true,1326857301333⟩,⟨true,1324238293127⟩⟩,
        ⟨⟨false,130247286437⟩,⟨false,130616765387⟩⟩,
        ⟨⟨true,13312816847⟩,⟨true,13263948510⟩⟩, ⟨⟨false,1383859463⟩,⟨false,1390123608⟩⟩,
        ⟨⟨true,147644918⟩,⟨true,146855908⟩⟩, ⟨⟨false,15787761⟩,⟨false,15886356⟩⟩,
        ⟨⟨true,1727092⟩,⟨true,1714531⟩⟩, ⟨⟨false,187605⟩,⟨false,189548⟩⟩,
        ⟨⟨true,21145⟩,⟨true,20480⟩⟩, ⟨⟨false,2103⟩,⟨false,2618⟩⟩, ⟨⟨true,533⟩,⟨true,40⟩⟩], [
        ⟨⟨false,14722625605335⟩,⟨false,14737124236096⟩⟩,
        ⟨⟨true,1333521602334⟩,⟨true,1330899239694⟩⟩,
        ⟨⟨false,130942281700⟩,⟨false,131312725911⟩⟩,
        ⟨⟨true,13386740762⟩,⟨true,13337705677⟩⟩, ⟨⟨false,1391789168⟩,⟨false,1398078117⟩⟩,
        ⟨⟨true,148509641⟩,⟨true,147717190⟩⟩, ⟨⟨false,15882096⟩,⟨false,15981138⟩⟩,
        ⟨⟨true,1737554⟩,⟨true,1724932⟩⟩, ⟨⟨false,188764⟩,⟨false,190704⟩⟩,
        ⟨⟨true,21278⟩,⟨true,20611⟩⟩, ⟨⟨false,2118⟩,⟨false,2631⟩⟩, ⟨⟨true,535⟩,⟨true,42⟩⟩,
        ⟨⟨true,146⟩,⟨false,340⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,14758782372713⟩,⟨false,14773298440679⟩⟩, [
        ⟨⟨false,14693355314207⟩,⟨false,14707898704207⟩⟩,
        ⟨⟨true,1325558734026⟩,⟨true,1322936861866⟩⟩,
        ⟨⟨false,130294643772⟩,⟨false,130664310444⟩⟩,
        ⟨⟨true,13311064691⟩,⟨true,13262186501⟩⟩, ⟨⟨false,1383925175⟩,⟨false,1390189840⟩⟩,
        ⟨⟨true,147642443⟩,⟨true,146853365⟩⟩, ⟨⟨false,15787833⟩,⟨false,15886479⟩⟩,
        ⟨⟨true,1727108⟩,⟨true,1714499⟩⟩, ⟨⟨false,187589⟩,⟨false,189580⟩⟩,
        ⟨⟨true,21161⟩,⟨true,20448⟩⟩, ⟨⟨false,2087⟩,⟨false,2650⟩⟩, ⟨⟨true,549⟩,⟨true,8⟩⟩], [
        ⟨⟨false,14758782372713⟩,⟨false,14773298440679⟩⟩,
        ⟨⟨true,1332222155594⟩,⟨true,1329596930160⟩⟩,
        ⟨⟨false,130989672029⟩,⟨false,131360303971⟩⟩,
        ⟨⟨true,13384987350⟩,⟨true,13335942413⟩⟩, ⟨⟨false,1391854926⟩,⟨false,1398144396⟩⟩,
        ⟨⟨true,148507163⟩,⟨true,147714646⟩⟩, ⟨⟨false,15882168⟩,⟨false,15981261⟩⟩,
        ⟨⟨true,1737570⟩,⟨true,1724900⟩⟩, ⟨⟨false,188748⟩,⟨false,190736⟩⟩,
        ⟨⟨true,21294⟩,⟨true,20579⟩⟩, ⟨⟨false,2102⟩,⟨false,2663⟩⟩, ⟨⟨true,551⟩,⟨true,10⟩⟩,
        ⟨⟨true,162⟩,⟨false,372⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,14779553777712⟩,⟨false,14794083349897⟩⟩, [
        ⟨⟨false,14714099177434⟩,⟨false,14728656129427⟩⟩,
        ⟨⟨true,1324495436422⟩,⟨true,1321871567037⟩⟩,
        ⟨⟨false,130349543426⟩,⟨false,130719387370⟩⟩,
        ⟨⟨true,13308209357⟩,⟨true,13259318244⟩⟩, ⟨⟨false,1384074734⟩,⟨false,1390340303⟩⟩,
        ⟨⟨true,147634575⟩,⟨true,146845395⟩⟩, ⟨⟨false,15788230⟩,⟨false,15886925⟩⟩,
        ⟨⟨true,1727110⟩,⟨true,1714453⟩⟩, ⟨⟨false,187573⟩,⟨false,189612⟩⟩,
        ⟨⟨true,21177⟩,⟨true,20416⟩⟩, ⟨⟨false,2071⟩,⟨false,2682⟩⟩, ⟨⟨true,565⟩,⟨false,24⟩⟩], [
        ⟨⟨false,14779553777712⟩,⟨false,14794083349897⟩⟩,
        ⟨⟨true,1331157425595⟩,⟨true,1328530203961⟩⟩,
        ⟨⟨false,131044646722⟩,⟨false,131415455974⟩⟩,
        ⟨⟨true,13382128058⟩,⟨true,13333070192⟩⟩, ⟨⟨false,1392004697⟩,⟨false,1398295070⟩⟩,
        ⟨⟨true,148499285⟩,⟨true,147706665⟩⟩, ⟨⟨false,15882565⟩,⟨false,15981708⟩⟩,
        ⟨⟨true,1737572⟩,⟨true,1724854⟩⟩, ⟨⟨false,188732⟩,⟨false,190768⟩⟩,
        ⟨⟨true,21310⟩,⟨true,20547⟩⟩, ⟨⟨false,2086⟩,⟨false,2695⟩⟩, ⟨⟨true,567⟩,⟨false,22⟩⟩,
        ⟨⟨true,178⟩,⟨false,404⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,14791379888004⟩,⟨false,14805919188540⟩⟩, [
        ⟨⟨false,14725898871646⟩,⟨false,14740465589676⟩⟩,
        ⟨⟨true,1323708880978⟩,⟨true,1321083587046⟩⟩,
        ⟨⟨false,130402201800⟩,⟨false,130772198060⟩⟩,
        ⟨⟨true,13304668525⟩,⟨true,13255763323⟩⟩, ⟨⟨false,1384313851⟩,⟨false,1390580654⟩⟩,
        ⟨⟨true,147618377⟩,⟨true,146829053⟩⟩, ⟨⟨false,15789310⟩,⟨false,15888061⟩⟩,
        ⟨⟨true,1727058⟩,⟨true,1714353⟩⟩, ⟨⟨false,187557⟩,⟨false,189644⟩⟩,
        ⟨⟨true,21193⟩,⟨true,20384⟩⟩, ⟨⟨false,2055⟩,⟨false,2714⟩⟩, ⟨⟨true,581⟩,⟨false,56⟩⟩], [
        ⟨⟨false,14791379888004⟩,⟨false,14805919188540⟩⟩,
        ⟨⟨true,1330369093843⟩,⟨true,1327740448337⟩⟩,
        ⟨⟨false,131097425054⟩,⟨false,131468386717⟩⟩,
        ⟨⟨true,13378579087⟩,⟨true,13329507120⟩⟩, ⟨⟨false,1392244371⟩,⟨false,1398535977⟩⟩,
        ⟨⟨true,148483053⟩,⟨true,147690287⟩⟩, ⟨⟨false,15883648⟩,⟨false,15982851⟩⟩,
        ⟨⟨true,1737520⟩,⟨true,1724754⟩⟩, ⟨⟨false,188716⟩,⟨false,190800⟩⟩,
        ⟨⟨true,21326⟩,⟨true,20515⟩⟩, ⟨⟨false,2070⟩,⟨false,2727⟩⟩, ⟨⟨true,583⟩,⟨false,54⟩⟩,
        ⟨⟨true,194⟩,⟨false,436⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,14798052836112⟩,⟨false,14812598807683⟩⟩, [
        ⟨⟨false,14732549239978⟩,⟨false,14747122650048⟩⟩,
        ⟨⟨true,1323162620754⟩,⟨true,1320536315694⟩⟩,
        ⟨⟨false,130447201394⟩,⟨false,130817321078⟩⟩,
        ⟨⟨true,13300950825⟩,⟨true,13252031916⟩⟩, ⟨⟨false,1384621882⟩,⟨false,1390890130⟩⟩,
        ⟨⟨true,147592802⟩,⟨true,146803292⟩⟩, ⟨⟨false,15791420⟩,⟨false,15890232⟩⟩,
        ⟨⟨true,1726905⟩,⟨true,1714150⟩⟩, ⟨⟨false,187547⟩,⟨false,189683⟩⟩,
        ⟨⟨true,21209⟩,⟨true,20352⟩⟩, ⟨⟨false,2039⟩,⟨false,2746⟩⟩, ⟨⟨true,597⟩,⟨false,88⟩⟩], [
        ⟨⟨false,14798052836112⟩,⟨false,14812598807683⟩⟩,
        ⟨⟨true,1329820968094⟩,⟨true,1327191311542⟩⟩,
        ⟨⟨false,131142579220⟩,⟨false,131513664448⟩⟩,
        ⟨⟨true,13374848544⟩,⟨true,13325762844⟩⟩, ⟨⟨false,1392553471⟩,⟨false,1398846527⟩⟩,
        ⟨⟨true,148457388⟩,⟨true,147664436⟩⟩, ⟨⟨false,15885766⟩,⟨false,15985029⟩⟩,
        ⟨⟨true,1737365⟩,⟨true,1724551⟩⟩, ⟨⟨false,188706⟩,⟨false,190839⟩⟩,
        ⟨⟨true,21342⟩,⟨true,20483⟩⟩, ⟨⟨false,2054⟩,⟨false,2759⟩⟩, ⟨⟨true,599⟩,⟨false,86⟩⟩,
        ⟨⟨true,210⟩,⟨false,468⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,14801784421121⟩,⟨false,14816334801298⟩⟩, [
        ⟨⟨false,14736262991780⟩,⟨false,14750840819962⟩⟩,
        ⟨⟨true,1322799784959⟩,⟨true,1320172775263⟩⟩,
        ⟨⟨false,130482724189⟩,⟨false,130852940208⟩⟩,
        ⟨⟨true,13297465880⟩,⟨true,13248534602⟩⟩, ⟨⟨false,1384964473⟩,⟨false,1391234247⟩⟩,
        ⟨⟨true,147559074⟩,⟨true,146769340⟩⟩, ⟨⟨false,15794728⟩,⟨false,15893608⟩⟩,
        ⟨⟨true,1726600⟩,⟨true,1713795⟩⟩, ⟨⟨false,187555⟩,⟨false,189739⟩⟩,
        ⟨⟨true,21225⟩,⟨true,20320⟩⟩, ⟨⟨false,2023⟩,⟨false,2778⟩⟩, ⟨⟨true,613⟩,⟨false,120⟩⟩], [
        ⟨⟨false,14801784421121⟩,⟨false,14816334801298⟩⟩,
        ⟨⟨true,1329456382718⟩,⟨true,1326826021095⟩⟩,
        ⟨⟨false,131178274018⟩,⟨false,131549455765⟩⟩,
        ⟨⟨true,13371346655⟩,⟨true,13322248551⟩⟩, ⟨⟨false,1392897738⟩,⟨false,1399192323⟩⟩,
        ⟨⟨true,148423493⟩,⟨true,147630318⟩⟩, ⟨⟨false,15889091⟩,⟨false,15988422⟩⟩,
        ⟨⟨true,1737058⟩,⟨true,1724193⟩⟩, ⟨⟨false,188714⟩,⟨false,190896⟩⟩,
        ⟨⟨true,21358⟩,⟨true,20451⟩⟩, ⟨⟨false,2038⟩,⟨false,2791⟩⟩, ⟨⟨true,615⟩,⟨false,118⟩⟩,
        ⟨⟨true,226⟩,⟨false,500⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,14803852507621⟩,⟨false,14818405716463⟩⟩, [
        ⟨⟨false,14738317797190⟩,⟨false,14752898456565⟩⟩,
        ⟨⟨true,1322566892405⟩,⟨true,1319939401995⟩⟩,
        ⟨⟨false,130509161400⟩,⟨false,130879450487⟩⟩,
        ⟨⟨true,13294460170⟩,⟨true,13245518356⟩⟩, ⟨⟨false,1385306718⟩,⟨false,1391577979⟩⟩,
        ⟨⟨true,147520061⟩,⟨true,146730087⟩⟩, ⟨⟨false,15799164⟩,⟨false,15898115⟩⟩,
        ⟨⟨true,1726114⟩,⟨true,1713258⟩⟩, ⟨⟨false,187590⟩,⟨false,189822⟩⟩,
        ⟨⟨true,21241⟩,⟨true,20288⟩⟩, ⟨⟨false,2007⟩,⟨false,2810⟩⟩, ⟨⟨true,629⟩,⟨false,152⟩⟩], [
        ⟨⟨false,14803852507621⟩,⟨false,14818405716463⟩⟩,
        ⟨⟨true,1329221980168⟩,⟨true,1326591137050⟩⟩,
        ⟨⟨false,131204883181⟩,⟨false,131576138204⟩⟩,
        ⟨⟨true,13368321333⟩,⟨true,13319212656⟩⟩, ⟨⟨false,1393242222⟩,⟨false,1399538302⟩⟩,
        ⟨⟨true,148384224⟩,⟨true,147590810⟩⟩, ⟨⟨false,15893556⟩,⟨false,15992959⟩⟩,
        ⟨⟨true,1736569⟩,⟨true,1723653⟩⟩, ⟨⟨false,188749⟩,⟨false,190979⟩⟩,
        ⟨⟨true,21374⟩,⟨true,20419⟩⟩, ⟨⟨false,2022⟩,⟨false,2823⟩⟩, ⟨⟨true,631⟩,⟨false,150⟩⟩,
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
        (hz : (⟨⟨true,657743563044⟩,⟨true,647926494939⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,657743563044⟩,⟨true,647926494939⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z22B1
