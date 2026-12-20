import Discharge.CalEarly.P3Z22D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z22B0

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

private def midA : Iv := ⟨⟨false,22424174500474⟩,⟨false,22426213533654⟩⟩
private def halfA : Iv := ⟨⟨false,4007024415312⟩,⟨false,4007087750304⟩⟩
private def midB : Iv := ⟨⟨false,30601627072101⟩,⟨false,30602678256187⟩⟩
private def halfB : Iv := ⟨⟨false,4169376972229⟩,⟨false,4170428156315⟩⟩
private def midDiff : Iv := ⟨⟨true,8177452571630⟩,⟨true,8176464722531⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4133982295246⟩,⟨true,4133929997292⟩⟩,
    ⟨⟨false,131930468005⟩,⟨false,131931395430⟩⟩, ⟨⟨false,1168131928⟩,⟨false,1168222827⟩⟩,
    ⟨⟨true,13627928⟩,⟨true,13627796⟩⟩, ⟨⟨true,1036768⟩,⟨true,1036676⟩⟩,
    ⟨⟨false,10987⟩,⟨false,10991⟩⟩, ⟨⟨false,1337⟩,⟨false,1340⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4133927374804⟩,⟨false,4133984953669⟩⟩,
    ⟨⟨false,132682525285⟩,⟨false,132718546748⟩⟩, ⟨⟨false,1471906789⟩,⟨false,1472578791⟩⟩,
    ⟨⟨true,12731463⟩,⟨true,12718679⟩⟩, ⟨⟨true,1337537⟩,⟨true,1336253⟩⟩,
    ⟨⟨false,5960⟩,⟨false,5983⟩⟩, ⟨⟨false,2082⟩,⟨false,2090⟩⟩, ⟨⟨false,22⟩,⟨false,26⟩⟩,
    ⟨⟨true,5⟩,⟨true,2⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1773189913752⟩,⟨false,1773770423980⟩⟩, [
        ⟨⟨false,1762078841824⟩,⟨false,1762664593160⟩⟩,
        ⟨⟨true,197504115646⟩,⟨true,197347912752⟩⟩,
        ⟨⟨false,22132845874⟩,⟨false,22160751075⟩⟩, ⟨⟨true,2489945147⟩,⟨true,2485619144⟩⟩,
        ⟨⟨false,279523718⟩,⟨false,280147196⟩⟩, ⟨⟨true,31562215⟩,⟨true,31476226⟩⟩,
        ⟨⟨false,3549092⟩,⟨false,3560635⟩⟩, ⟨⟨true,402226⟩,⟨true,400685⟩⟩,
        ⟨⟨false,45283⟩,⟨false,45507⟩⟩, ⟨⟨true,5176⟩,⟨true,5105⟩⟩,
        ⟨⟨false,557⟩,⟨false,608⟩⟩, ⟨⟨true,90⟩,⟨true,41⟩⟩], [
        ⟨⟨false,1773189913752⟩,⟨false,1773770423980⟩⟩,
        ⟨⟨true,198751959741⟩,⟨true,198595746565⟩⟩,
        ⟨⟨false,22273173868⟩,⟨false,22301149003⟩⟩, ⟨⟨true,2505762924⟩,⟨true,2501421147⟩⟩,
        ⟨⟨false,281305492⟩,⟨false,281931656⟩⟩, ⟨⟨true,31763788⟩,⟨true,31677390⟩⟩,
        ⟨⟨false,3571838⟩,⟨false,3583430⟩⟩, ⟨⟨true,404808⟩,⟨true,403259⟩⟩,
        ⟨⟨false,45573⟩,⟨false,45800⟩⟩, ⟨⟨true,5207⟩,⟨true,5137⟩⟩,
        ⟨⟨false,559⟩,⟨false,614⟩⟩, ⟨⟨true,91⟩,⟨true,41⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3069437582249⟩,⟨false,3070393283159⟩⟩, [
        ⟨⟨false,3052164484062⟩,⟨false,3053129259521⟩⟩,
        ⟨⟨true,323370003843⟩,⟨true,323110580897⟩⟩,
        ⟨⟨false,34415177594⟩,⟨false,34459799731⟩⟩, ⟨⟨true,3693950342⟩,⟨true,3687323255⟩⟩,
        ⟨⟨false,397309277⟩,⟨false,398225152⟩⟩, ⟨⟨true,43162862⟩,⟨true,43041410⟩⟩,
        ⟨⟨false,4686621⟩,⟨false,4702356⟩⟩, ⟨⟨true,514800⟩,⟨true,512746⟩⟩,
        ⟨⟨false,56322⟩,⟨false,56643⟩⟩, ⟨⟨true,6298⟩,⟨true,6174⟩⟩,
        ⟨⟨false,640⟩,⟨false,741⟩⟩, ⟨⟨true,126⟩,⟨true,28⟩⟩], [
        ⟨⟨false,3069437582249⟩,⟨false,3070393283159⟩⟩,
        ⟨⟨true,325220704903⟩,⟨true,324961312361⟩⟩,
        ⟨⟨false,34614599329⟩,⟨false,34659320968⟩⟩, ⟨⟨true,3715576774⟩,⟨true,3708927631⟩⟩,
        ⟨⟨false,399661772⟩,⟨false,400581290⟩⟩, ⟨⟨true,43420791⟩,⟨true,43298806⟩⟩,
        ⟨⟨false,4714915⟩,⟨false,4730716⟩⟩, ⟨⟨true,517934⟩,⟨true,515867⟩⟩,
        ⟨⟨false,56669⟩,⟨false,56991⟩⟩, ⟨⟨true,6336⟩,⟨true,6211⟩⟩,
        ⟨⟨false,643⟩,⟨false,749⟩⟩, ⟨⟨true,127⟩,⟨true,28⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,4009200058681⟩,⟨false,4010392158970⟩⟩, [
        ⟨⟨false,3988691139714⟩,⟨false,3989894941545⟩⟩,
        ⟨⟨true,401077219325⟩,⟨true,400749899850⟩⟩,
        ⟨⟨false,40868057591⟩,⟨false,40922436069⟩⟩, ⟨⟨true,4232791979⟩,⟨true,4224999364⟩⟩,
        ⟨⟨false,442221548⟩,⟨false,443265089⟩⟩, ⟨⟨true,46936853⟩,⟨true,46802071⟩⟩,
        ⟨⟨false,5002251⟩,⟨false,5019358⟩⟩, ⟨⟨true,541502⟩,⟨true,539286⟩⟩,
        ⟨⟨false,58537⟩,⟨false,58919⟩⟩, ⟨⟨true,6513⟩,⟨true,6338⟩⟩,
        ⟨⟨false,631⟩,⟨false,781⟩⟩, ⟨⟨true,158⟩,⟨true,12⟩⟩], [
        ⟨⟨false,4009200058681⟩,⟨false,4010392158970⟩⟩,
        ⟨⟨true,403197500384⟩,⟨true,402870252881⟩⟩,
        ⟨⟨false,41090001073⟩,⟨false,41144490799⟩⟩, ⟨⟨true,4256306547⟩,⟨true,4248489588⟩⟩,
        ⟨⟨false,444732327⟩,⟨false,445779820⟩⟩, ⟨⟨true,47208131⟩,⟨true,47072782⟩⟩,
        ⟨⟨false,5031667⟩,⟨false,5048843⟩⟩, ⟨⟨true,544733⟩,⟨true,542500⟩⟩,
        ⟨⟨false,58891⟩,⟨false,59275⟩⟩, ⟨⟨true,6551⟩,⟨true,6375⟩⟩,
        ⟨⟨false,634⟩,⟨false,790⟩⟩, ⟨⟨true,159⟩,⟨true,12⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4684887096272⟩,⟨false,4686223595946⟩⟩, [
        ⟨⟨false,4662798100078⟩,⟨false,4664147986312⟩⟩,
        ⟨⟨true,447129358423⟩,⟨true,446757451729⟩⟩,
        ⟨⟨false,44020024166⟩,⟨false,44079910782⟩⟩, ⟨⟨true,4450093308⟩,⟨true,4441747501⟩⟩,
        ⟨⟨false,457180899⟩,⟨false,458275086⟩⟩, ⟨⟨true,47977391⟩,⟨true,47838179⟩⟩,
        ⟨⟨false,5074247⟩,⟨false,5091754⟩⟩, ⟨⟨true,546574⟩,⟨true,544288⟩⟩,
        ⟨⟨false,58864⟩,⟨false,59295⟩⟩, ⟨⟨true,6562⟩,⟨true,6338⟩⟩,
        ⟨⟨false,615⟩,⟨false,813⟩⟩, ⟨⟨true,190⟩,⟨false,4⟩⟩], [
        ⟨⟨false,4684887096272⟩,⟨false,4686223595946⟩⟩,
        ⟨⟨true,449358267695⟩,⟨true,448986460935⟩⟩,
        ⟨⟨false,44249466844⟩,⟨false,44309469034⟩⟩, ⟨⟨true,4474128042⟩,⟨true,4465757140⟩⟩,
        ⟨⟨false,459727779⟩,⟨false,460826000⟩⟩, ⟨⟨true,48251191⟩,⟨true,48111409⟩⟩,
        ⟨⟨false,5103839⟩,⟨false,5121416⟩⟩, ⟨⟨true,549819⟩,⟨true,547513⟩⟩,
        ⟨⟨false,59218⟩,⟨false,59653⟩⟩, ⟨⟨true,6600⟩,⟨true,6376⟩⟩,
        ⟨⟨false,618⟩,⟨false,822⟩⟩, ⟨⟨true,191⟩,⟨false,4⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5166691149742⟩,⟨false,5168112403307⟩⟩, [
        ⟨⟨false,5143906811632⟩,⟨false,5145342449953⟩⟩,
        ⟨⟨true,472912027796⟩,⟨true,472510818871⟩⟩,
        ⟨⟨false,45407200461⟩,⟨false,45470051933⟩⟩, ⟨⟨true,4525504852⟩,⟨true,4516920189⟩⟩,
        ⟨⟨false,461278467⟩,⟨false,462390130⟩⟩, ⟨⟨true,48203224⟩,⟨true,48062774⟩⟩,
        ⟨⟨false,5086607⟩,⟨false,5104227⟩⟩, ⟨⟨true,547288⟩,⟨true,544950⟩⟩,
        ⟨⟨false,58878⟩,⟨false,59357⟩⟩, ⟨⟨true,6594⟩,⟨true,6322⟩⟩,
        ⟨⟨false,599⟩,⟨false,845⟩⟩, ⟨⟨true,222⟩,⟨false,20⟩⟩], [
        ⟨⟨false,5166691149742⟩,⟨false,5168112403307⟩⟩,
        ⟨⟨true,475178604016⟩,⟨true,474777509512⟩⟩,
        ⟨⟨false,45638697116⟩,⟨false,45701665613⟩⟩, ⟨⟨true,4549652382⟩,⟨true,4541042417⟩⟩,
        ⟨⟨false,463831553⟩,⟨false,464947267⟩⟩, ⟨⟨true,48477370⟩,⟨true,48336349⟩⟩,
        ⟨⟨false,5116219⟩,⟨false,5133912⟩⟩, ⟨⟨true,550535⟩,⟨true,548176⟩⟩,
        ⟨⟨false,59232⟩,⟨false,59715⟩⟩, ⟨⟨true,6632⟩,⟨true,6360⟩⟩,
        ⟨⟨false,602⟩,⟨false,854⟩⟩, ⟨⟨true,223⟩,⟨false,20⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5507407272815⟩,⟨false,5508875599085⟩⟩, [
        ⟨⟨false,5484363637581⟩,⟨false,5485846877762⟩⟩,
        ⟨⟨true,486120818518⟩,⟨true,485700275349⟩⟩,
        ⟨⟨false,45924320019⟩,⟨false,45988650379⟩⟩, ⟨⟨true,4546100457⟩,⟨true,4537427145⟩⟩,
        ⟨⟨false,462100425⟩,⟨false,463216932⟩⟩, ⟨⟨true,48236765⟩,⟨true,48096034⟩⟩,
        ⟨⟨false,5087943⟩,⟨false,5105621⟩⟩, ⟨⟨true,547367⟩,⟨true,544981⟩⟩,
        ⟨⟨false,58862⟩,⟨false,59389⟩⟩, ⟨⟨true,6626⟩,⟨true,6306⟩⟩,
        ⟨⟨false,583⟩,⟨false,877⟩⟩, ⟨⟨true,254⟩,⟨false,36⟩⟩], [
        ⟨⟨false,5507407272815⟩,⟨false,5508875599085⟩⟩,
        ⟨⟨true,488397671740⟩,⟨true,487977248592⟩⟩,
        ⟨⟨false,46156228825⟩,⟨false,46220676623⟩⟩, ⟨⟨true,4570264715⟩,⟨true,4561566058⟩⟩,
        ⟨⟨false,464654192⟩,⟨false,465774755⟩⟩, ⟨⟨true,48510938⟩,⟨true,48369639⟩⟩,
        ⟨⟨false,5117555⟩,⟨false,5135307⟩⟩, ⟨⟨true,550614⟩,⟨true,548207⟩⟩,
        ⟨⟨false,59216⟩,⟨false,59747⟩⟩, ⟨⟨true,6664⟩,⟨true,6344⟩⟩,
        ⟨⟨false,586⟩,⟨false,886⟩⟩, ⟨⟨true,255⟩,⟨false,36⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5746360166735⟩,⟨false,5747852496644⟩⟩, [
        ⟨⟨false,5723245933780⟩,⟨false,5724753407557⟩⟩,
        ⟨⟨true,491839101823⟩,⟨true,491405707057⟩⟩,
        ⟨⟨false,46064943788⟩,⟨false,46129911100⟩⟩, ⟨⟨true,4549689499⟩,⟨true,4540991451⟩⟩,
        ⟨⟨false,462192966⟩,⟨false,463310380⟩⟩, ⟨⟨true,48239269⟩,⟨true,48098467⟩⟩,
        ⟨⟨false,5087985⟩,⟨false,5105712⟩⟩, ⟨⟨true,547399⟩,⟨true,544965⟩⟩,
        ⟨⟨false,58846⟩,⟨false,59421⟩⟩, ⟨⟨true,6658⟩,⟨true,6290⟩⟩,
        ⟨⟨false,567⟩,⟨false,909⟩⟩, ⟨⟨true,286⟩,⟨false,52⟩⟩], [
        ⟨⟨false,5746360166735⟩,⟨false,5747852496644⟩⟩,
        ⟨⟨true,494117743055⟩,⟨true,493684469565⟩⟩,
        ⟨⟨false,46296899056⟩,⟨false,46361983894⟩⟩, ⟨⟨true,4573854996⟩,⟨true,4565131594⟩⟩,
        ⟨⟨false,464746765⟩,⟨false,465868238⟩⟩, ⟨⟨true,48513442⟩,⟨true,48372073⟩⟩,
        ⟨⟨false,5117597⟩,⟨false,5135398⟩⟩, ⟨⟨true,550646⟩,⟨true,548191⟩⟩,
        ⟨⟨false,59200⟩,⟨false,59779⟩⟩, ⟨⟨true,6696⟩,⟨true,6328⟩⟩,
        ⟨⟨false,570⟩,⟨false,918⟩⟩, ⟨⟨true,287⟩,⟨false,52⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,5912559499632⟩,⟨false,5914062266097⟩⟩, [
        ⟨⟨false,5889436995140⟩,⟨false,5890954959442⟩⟩,
        ⟨⟨true,493336785806⟩,⟨true,492894758988⟩⟩,
        ⟨⟨false,46081342442⟩,⟨false,46146489388⟩⟩, ⟨⟨true,4549892766⟩,⟨true,4541191420⟩⟩,
        ⟨⟨false,462195532⟩,⟨false,463313042⟩⟩, ⟨⟨true,48239332⟩,⟨true,48098481⟩⟩,
        ⟨⟨false,5087969⟩,⟨false,5105744⟩⟩, ⟨⟨true,547431⟩,⟨true,544949⟩⟩,
        ⟨⟨false,58830⟩,⟨false,59453⟩⟩, ⟨⟨true,6690⟩,⟨true,6274⟩⟩,
        ⟨⟨false,551⟩,⟨false,941⟩⟩, ⟨⟨true,318⟩,⟨false,68⟩⟩], [
        ⟨⟨false,5912559499632⟩,⟨false,5914062266097⟩⟩,
        ⟨⟨true,495615527852⟩,⟨true,495173622300⟩⟩,
        ⟨⟨false,46313299011⟩,⟨false,46378563492⟩⟩, ⟨⟨true,4574058278⟩,⟨true,4565331581⟩⟩,
        ⟨⟨false,464749331⟩,⟨false,465870900⟩⟩, ⟨⟨true,48513505⟩,⟨true,48372087⟩⟩,
        ⟨⟨false,5117581⟩,⟨false,5135430⟩⟩, ⟨⟨true,550678⟩,⟨true,548175⟩⟩,
        ⟨⟨false,59184⟩,⟨false,59811⟩⟩, ⟨⟨true,6728⟩,⟨true,6312⟩⟩,
        ⟨⟨false,554⟩,⟨false,950⟩⟩, ⟨⟨true,319⟩,⟨false,68⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,6027199331954⟩,⟨false,6028709255346⟩⟩, [
        ⟨⟨false,6004073678578⟩,⟨false,6005598827464⟩⟩,
        ⟨⟨true,492651283342⟩,⟨true,492203372560⟩⟩,
        ⟨⟨false,46087572565⟩,⟨false,46152799168⟩⟩, ⟨⟨true,4549828849⟩,⟨true,4541126286⟩⟩,
        ⟨⟨false,462196218⟩,⟨false,463313786⟩⟩, ⟨⟨true,48239345⟩,⟨true,48098446⟩⟩,
        ⟨⟨false,5087953⟩,⟨false,5105776⟩⟩, ⟨⟨true,547448⟩,⟨true,544918⟩⟩,
        ⟨⟨false,58814⟩,⟨false,59485⟩⟩, ⟨⟨true,6707⟩,⟨true,6243⟩⟩,
        ⟨⟨false,535⟩,⟨false,973⟩⟩, ⟨⟨true,335⟩,⟨false,99⟩⟩], [
        ⟨⟨false,6027199331954⟩,⟨false,6028709255346⟩⟩,
        ⟨⟨true,494929992990⟩,⟨true,494482203748⟩⟩,
        ⟨⟨false,46319529491⟩,⟨false,46384873630⟩⟩, ⟨⟨true,4573994359⟩,⟨true,4565266445⟩⟩,
        ⟨⟨false,464750017⟩,⟨false,465871644⟩⟩, ⟨⟨true,48513518⟩,⟨true,48372052⟩⟩,
        ⟨⟨false,5117565⟩,⟨false,5135462⟩⟩, ⟨⟨true,550695⟩,⟨true,548144⟩⟩,
        ⟨⟨false,59168⟩,⟨false,59843⟩⟩, ⟨⟨true,6745⟩,⟨true,6281⟩⟩,
        ⟨⟨false,538⟩,⟨false,982⟩⟩, ⟨⟨true,336⟩,⟨false,99⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6105619901621⟩,⟨false,6107138013377⟩⟩, [
        ⟨⟨false,6082476078959⟩,⟨false,6084009493986⟩⟩,
        ⟨⟨true,491001895901⟩,⟨true,490549909111⟩⟩,
        ⟨⟨false,46123747119⟩,⟨false,46189136469⟩⟩, ⟨⟨true,4549005151⟩,⟨true,4540296885⟩⟩,
        ⟨⟨false,462215588⟩,⟨false,463333365⟩⟩, ⟨⟨true,48238900⟩,⟨true,48097949⟩⟩,
        ⟨⟨false,5087943⟩,⟨false,5105814⟩⟩, ⟨⟨true,547464⟩,⟨true,544886⟩⟩,
        ⟨⟨false,58798⟩,⟨false,59517⟩⟩, ⟨⟨true,6723⟩,⟨true,6211⟩⟩,
        ⟨⟨false,519⟩,⟨false,1005⟩⟩, ⟨⟨true,351⟩,⟨false,131⟩⟩], [
        ⟨⟨false,6105619901621⟩,⟨false,6107138013377⟩⟩,
        ⟨⟨true,493280191692⟩,⟨true,492828327491⟩⟩,
        ⟨⟨false,46355713785⟩,⟨false,46421220667⟩⟩, ⟨⟨true,4573170424⟩,⟨true,4564436809⟩⟩,
        ⟨⟨false,464769394⟩,⟨false,465891228⟩⟩, ⟨⟨true,48513073⟩,⟨true,48371554⟩⟩,
        ⟨⟨false,5117555⟩,⟨false,5135500⟩⟩, ⟨⟨true,550711⟩,⟨true,548112⟩⟩,
        ⟨⟨false,59152⟩,⟨false,59875⟩⟩, ⟨⟨true,6761⟩,⟨true,6249⟩⟩,
        ⟨⟨false,522⟩,⟨false,1014⟩⟩, ⟨⟨true,352⟩,⟨false,131⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6158821141822⟩,⟨false,6160347058882⟩⟩, [
        ⟨⟨false,6135641948618⟩,⟨false,6137183259606⟩⟩,
        ⟨⟨true,489079373004⟩,⟨true,488624524957⟩⟩,
        ⟨⟨false,46194274855⟩,⟨false,46259859999⟩⟩, ⟨⟨true,4546381400⟩,⟨true,4537662448⟩⟩,
        ⟨⟨false,462314483⟩,⟨false,463432850⟩⟩, ⟨⟨true,48235144⟩,⟨true,48094121⟩⟩,
        ⟨⟨false,5088064⟩,⟨false,5105984⟩⟩, ⟨⟨true,547480⟩,⟨true,544854⟩⟩,
        ⟨⟨false,58782⟩,⟨false,59549⟩⟩, ⟨⟨true,6739⟩,⟨true,6179⟩⟩,
        ⟨⟨false,503⟩,⟨false,1037⟩⟩, ⟨⟨true,367⟩,⟨false,163⟩⟩], [
        ⟨⟨false,6158821141822⟩,⟨false,6160347058882⟩⟩,
        ⟨⟨true,491356352949⟩,⟨true,490901629147⟩⟩,
        ⟨⟨false,46426291144⟩,⟨false,46491993802⟩⟩, ⟨⟨true,4570544780⟩,⟨true,4561800476⟩⟩,
        ⟨⟨false,464868365⟩,⟨false,465990787⟩⟩, ⟨⟨true,48509314⟩,⟨true,48367725⟩⟩,
        ⟨⟨false,5117676⟩,⟨false,5135670⟩⟩, ⟨⟨true,550727⟩,⟨true,548080⟩⟩,
        ⟨⟨false,59136⟩,⟨false,59907⟩⟩, ⟨⟨true,6777⟩,⟨true,6217⟩⟩,
        ⟨⟨false,506⟩,⟨false,1046⟩⟩, ⟨⟨true,368⟩,⟨false,163⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6194615191155⟩,⟨false,6196147884757⟩⟩, [
        ⟨⟨false,6171388407260⟩,⟨false,6172936578670⟩⟩,
        ⟨⟨true,487243818231⟩,⟨true,486786938609⟩⟩,
        ⟨⟨false,46289209900⟩,⟨false,46354989959⟩⟩, ⟨⟨true,4541436023⟩,⟨true,4532702509⟩⟩,
        ⟨⟨false,462573893⟩,⟨false,463693293⟩⟩, ⟨⟨true,48221466⟩,⟨true,48080328⟩⟩,
        ⟨⟨false,5088769⟩,⟨false,5106740⟩⟩, ⟨⟨true,547465⟩,⟨true,544791⟩⟩,
        ⟨⟨false,58766⟩,⟨false,59581⟩⟩, ⟨⟨true,6755⟩,⟨true,6147⟩⟩,
        ⟨⟨false,487⟩,⟨false,1069⟩⟩, ⟨⟨true,383⟩,⟨false,195⟩⟩], [
        ⟨⟨false,6194615191155⟩,⟨false,6196147884757⟩⟩,
        ⟨⟨true,489518319168⟩,⟨true,489061565719⟩⟩,
        ⟨⟨false,46521356235⟩,⟨false,46587253822⟩⟩, ⟨⟨true,4565592532⟩,⟨true,4556833661⟩⟩,
        ⟨⟨false,465128138⟩,⟨false,466251596⟩⟩, ⟨⟨true,48495616⟩,⟨true,48353914⟩⟩,
        ⟨⟨false,5118382⟩,⟨false,5136428⟩⟩, ⟨⟨true,550712⟩,⟨true,548017⟩⟩,
        ⟨⟨false,59120⟩,⟨false,59939⟩⟩, ⟨⟨true,6793⟩,⟨true,6185⟩⟩,
        ⟨⟨false,490⟩,⟨false,1078⟩⟩, ⟨⟨true,384⟩,⟨false,195⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6218498649849⟩,⟨false,6220036890105⟩⟩, [
        ⟨⟨false,6195218646182⟩,⟨false,6196772432983⟩⟩,
        ⟨⟨true,485656675717⟩,⟨true,485198341231⟩⟩,
        ⟨⟨false,46395371886⟩,⟨false,46461328473⟩⟩, ⟨⟨true,4534304168⟩,⟨true,4525553712⟩⟩,
        ⟨⟨false,463055043⟩,⟨false,464175956⟩⟩, ⟨⟨true,48188889⟩,⟨true,48047581⟩⟩,
        ⟨⟨false,5090963⟩,⟨false,5108991⟩⟩, ⟨⟨true,547338⟩,⟨true,544615⟩⟩,
        ⟨⟨false,58752⟩,⟨false,59615⟩⟩, ⟨⟨true,6771⟩,⟨true,6115⟩⟩,
        ⟨⟨false,471⟩,⟨false,1101⟩⟩, ⟨⟨true,399⟩,⟨false,227⟩⟩], [
        ⟨⟨false,6218498649849⟩,⟨false,6220036890105⟩⟩,
        ⟨⟨true,487927601496⟩,⟨true,487469395003⟩⟩,
        ⟨⟨false,46627759432⟩,⟨false,46693833586⟩⟩, ⟨⟨true,4558444334⟩,⟨true,4549668507⟩⟩,
        ⟨⟨false,465610401⟩,⟨false,466735371⟩⟩, ⟨⟨true,48462964⟩,⟨true,48321090⟩⟩,
        ⟨⟨false,5120582⟩,⟨false,5138685⟩⟩, ⟨⟨true,550585⟩,⟨true,547841⟩⟩,
        ⟨⟨false,59106⟩,⟨false,59973⟩⟩, ⟨⟨true,6809⟩,⟨true,6153⟩⟩,
        ⟨⟨false,474⟩,⟨false,1110⟩⟩, ⟨⟨true,400⟩,⟨false,227⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6234303155548⟩,⟨false,6235845749421⟩⟩, [
        ⟨⟨false,6210969996520⟩,⟨false,6212528188733⟩⟩,
        ⟨⟨true,484366355147⟩,⟨true,483906964036⟩⟩,
        ⟨⟨false,46501374333⟩,⟨false,46567482212⟩⟩, ⟨⟨true,4525570642⟩,⟨true,4516802526⟩⟩,
        ⟨⟨false,463776663⟩,⟨false,464899470⟩⟩, ⟨⟨true,48129115⟩,⟨true,47987572⟩⟩,
        ⟨⟨false,5095908⟩,⟨false,5114003⟩⟩, ⟨⟨true,546948⟩,⟨true,544175⟩⟩,
        ⟨⟨false,58763⟩,⟨false,59674⟩⟩, ⟨⟨true,6787⟩,⟨true,6083⟩⟩,
        ⟨⟨false,455⟩,⟨false,1133⟩⟩, ⟨⟨true,415⟩,⟨false,259⟩⟩], [
        ⟨⟨false,6234303155548⟩,⟨false,6235845749421⟩⟩,
        ⟨⟨true,486632901425⟩,⟨true,486173639972⟩⟩,
        ⟨⟨false,46734123742⟩,⟨false,46800349277⟩⟩, ⟨⟨true,4549680822⟩,⟨true,4540887313⟩⟩,
        ⟨⟨false,466334511⟩,⟨false,467461382⟩⟩, ⟨⟨true,48402982⟩,⟨true,48260873⟩⟩,
        ⟨⟨false,5125544⟩,⟨false,5143713⟩⟩, ⟨⟨true,550193⟩,⟨true,547400⟩⟩,
        ⟨⟨false,59117⟩,⟨false,60032⟩⟩, ⟨⟨true,6825⟩,⟨true,6121⟩⟩,
        ⟨⟨false,458⟩,⟨false,1142⟩⟩, ⟨⟨true,416⟩,⟨false,259⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6244675141615⟩,⟨false,6246221044229⟩⟩, [
        ⟨⟨false,6221292854953⟩,⟨false,6222854392303⟩⟩,
        ⟨⟨true,483361979581⟩,⟨true,482901807033⟩⟩,
        ⟨⟨false,46599295921⟩,⟨false,46665528837⟩⟩, ⟨⟨true,4516004102⟩,⟨true,4507218897⟩⟩,
        ⟨⟨false,464713205⟩,⟨false,465838159⟩⟩, ⟨⟨true,48037263⟩,⟨true,47895420⟩⟩,
        ⟨⟨false,5104916⟩,⟨false,5123089⟩⟩, ⟨⟨true,546080⟩,⟨true,543257⟩⟩,
        ⟨⟨false,58826⟩,⟨false,59786⟩⟩, ⟨⟨true,6803⟩,⟨true,6051⟩⟩,
        ⟨⟨false,439⟩,⟨false,1165⟩⟩, ⟨⟨true,431⟩,⟨false,291⟩⟩], [
        ⟨⟨false,6244675141615⟩,⟨false,6246221044229⟩⟩,
        ⟨⟨true,485623726186⟩,⟨true,485163684521⟩⟩,
        ⟨⟨false,46832515205⟩,⟨false,46898865908⟩⟩, ⟨⟨true,4540068188⟩,⟨true,4531257552⟩⟩,
        ⟨⟨false,467275583⟩,⟨false,468404609⟩⟩, ⟨⟨true,48310683⟩,⟨true,48168276⟩⟩,
        ⟨⟨false,5134595⟩,⟨false,5152844⟩⟩, ⟨⟨true,549322⟩,⟨true,546479⟩⟩,
        ⟨⟨false,59181⟩,⟨false,60145⟩⟩, ⟨⟨true,6841⟩,⟨true,6089⟩⟩,
        ⟨⟨false,442⟩,⟨false,1174⟩⟩, ⟨⟨true,432⟩,⟨false,291⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6251425708437⟩,⟨false,6252974060558⟩⟩, [
        ⟨⟨false,6228000556345⟩,⟨false,6229564567110⟩⟩,
        ⟨⟨true,482605778181⟩,⟨true,482145030191⟩⟩,
        ⟨⟨false,46684678359⟩,⟨false,46751011814⟩⟩, ⟨⟨true,4506348785⟩,⟨true,4497547894⟩⟩,
        ⟨⟨false,465806741⟩,⟨false,466933982⟩⟩, ⟨⟨true,47913236⟩,⟨true,47771043⟩⟩,
        ⟨⟨false,5118986⟩,⟨false,5137247⟩⟩, ⟨⟨true,544502⟩,⟨true,541625⟩⟩,
        ⟨⟨false,58986⟩,⟨false,59995⟩⟩, ⟨⟨true,6806⟩,⟨true,6006⟩⟩,
        ⟨⟨false,423⟩,⟨false,1197⟩⟩, ⟨⟨true,447⟩,⟨false,323⟩⟩], [
        ⟨⟨false,6251425708437⟩,⟨false,6252974060558⟩⟩,
        ⟨⟨true,484862677302⟩,⟨true,484402060889⟩⟩,
        ⟨⟨false,46918446659⟩,⟨false,46984898080⟩⟩, ⟨⟨true,4530350592⟩,⟨true,4521524224⟩⟩,
        ⟨⟨false,468376193⟩,⟨false,469507520⟩⟩, ⟨⟨true,48185851⟩,⟨true,48043091⟩⟩,
        ⟨⟨false,5148756⟩,⟨false,5167093⟩⟩, ⟨⟨true,547730⟩,⟨true,544835⟩⟩,
        ⟨⟨false,59342⟩,⟨false,60355⟩⟩, ⟨⟨true,6844⟩,⟨true,6044⟩⟩,
        ⟨⟨false,426⟩,⟨false,1206⟩⟩, ⟨⟨true,448⟩,⟨false,323⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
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
    ⟨true, ⟨⟨false,5633355295941⟩,⟨false,5640157588290⟩⟩, [
        ⟨⟨false,5597622638222⟩,⟨false,5604431584879⟩⟩,
        ⟨⟨true,631841260702⟩,⟨true,630579373177⟩⟩,
        ⟨⟨false,71131096674⟩,⟨false,71330012152⟩⟩, ⟨⟨true,8063409286⟩,⟨true,8034465509⟩⟩,
        ⟨⟨false,908710434⟩,⟨false,912726261⟩⟩, ⟨⟨true,103449983⟩,⟨true,102909988⟩⟩,
        ⟨⟨false,11669289⟩,⟨false,11740338⟩⟩, ⟨⟨true,1334095⟩,⟨true,1324870⟩⟩,
        ⟨⟨false,150591⟩,⟨false,151800⟩⟩, ⟨⟨true,17310⟩,⟨true,17122⟩⟩,
        ⟨⟨false,1926⟩,⟨false,2000⟩⟩, ⟨⟨true,252⟩,⟨true,195⟩⟩], [
        ⟨⟨false,5633355295941⟩,⟨false,5640157588290⟩⟩,
        ⟨⟨true,635879896239⟩,⟨true,634615514120⟩⟩,
        ⟨⟨false,71587594162⟩,⟨false,71787163733⟩⟩, ⟨⟨true,8115224068⟩,⟨true,8086163542⟩⟩,
        ⟨⟨false,914572694⟩,⟨false,918606657⟩⟩, ⟨⟨true,104118189⟩,⟨true,103575572⟩⟩,
        ⟨⟨false,11744946⟩,⟨false,11816364⟩⟩, ⟨⟨true,1342759⟩,⟨true,1333479⟩⟩,
        ⟨⟨false,151570⟩,⟨false,152787⟩⟩, ⟨⟨true,17423⟩,⟨true,17233⟩⟩,
        ⟨⟨false,1941⟩,⟨false,2010⟩⟩, ⟨⟨true,252⟩,⟨true,198⟩⟩, ⟨⟨true,2⟩,⟨false,52⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,9173885947456⟩,⟨false,9184437772283⟩⟩, [
        ⟨⟨false,9121073700081⟩,⟨false,9131639828978⟩⟩,
        ⟨⟨true,978421339561⟩,⟨true,976494132347⟩⟩,
        ⟨⟨false,105152094906⟩,⟨false,105446067790⟩⟩,
        ⟨⟨true,11427650787⟩,⟨true,11386376456⟩⟩, ⟨⟨false,1239532314⟩,⟨false,1245062428⟩⟩,
        ⟨⟨true,136336501⟩,⟨true,135616910⟩⟩, ⟨⟨false,14908311⟩,⟨false,15000175⟩⟩,
        ⟨⟨true,1657773⟩,⟨true,1646148⟩⟩, ⟨⟨false,182497⟩,⟨false,184006⟩⟩,
        ⟨⟨true,20540⟩,⟨true,20274⟩⟩, ⟨⟨false,2218⟩,⟨false,2343⟩⟩, ⟨⟨true,311⟩,⟨true,200⟩⟩], [
        ⟨⟨false,9173885947456⟩,⟨false,9184437772283⟩⟩,
        ⟨⟨true,984143483232⟩,⟨true,982213049086⟩⟩,
        ⟨⟨false,105774677802⟩,⟨false,106069525978⟩⟩,
        ⟨⟨true,11495922668⟩,⟨true,11454494773⟩⟩, ⟨⟨false,1247020721⟩,⟨false,1252574119⟩⟩,
        ⟨⟨true,137166677⟩,⟨true,136443800⟩⟩, ⟨⟨false,14999990⟩,⟨false,15092312⟩⟩,
        ⟨⟨true,1668043⟩,⟨true,1656354⟩⟩, ⟨⟨false,183635⟩,⟨false,185151⟩⟩,
        ⟨⟨true,20669⟩,⟨true,20400⟩⟩, ⟨⟨false,2234⟩,⟨false,2355⟩⟩, ⟨⟨true,311⟩,⟨true,203⟩⟩,
        ⟨⟨true,18⟩,⟨false,84⟩⟩, ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,11379189530250⟩,⟨false,11391749581048⟩⟩, [
        ⟨⟨false,11318648886280⟩,⟨false,11331229051282⟩⟩,
        ⟨⟨true,1162510184500⟩,⟨true,1160238771846⟩⟩,
        ⟨⟨false,120553803726⟩,⟨false,120891647521⟩⟩,
        ⟨⟨true,12726786807⟩,⟨true,12680540011⟩⟩, ⟨⟨false,1348539566⟩,⟨false,1354598919⟩⟩,
        ⟨⟨true,145594029⟩,⟨true,144820231⟩⟩, ⟨⟨false,15687109⟩,⟨false,15784410⟩⟩,
        ⟨⟨true,1724374⟩,⟨true,1712184⟩⟩, ⟨⟨false,188090⟩,⟨false,189693⟩⟩,
        ⟨⟨true,21048⟩,⟨true,20729⟩⟩, ⟨⟨false,2233⟩,⟨false,2411⟩⟩, ⟨⟨true,343⟩,⟨true,184⟩⟩], [
        ⟨⟨false,11379189530250⟩,⟨false,11391749581048⟩⟩,
        ⟨⟨true,1168881885589⟩,⟨true,1166607089292⟩⟩,
        ⟨⟨false,121231085977⟩,⟨false,121569873578⟩⟩,
        ⟨⟨true,12799687452⟩,⟨true,12753276558⟩⟩, ⟨⟨false,1356418786⟩,⟨false,1362502722⟩⟩,
        ⟨⟨true,146457497⟩,⟨true,145680265⟩⟩, ⟨⟨false,15781604⟩,⟨false,15879377⟩⟩,
        ⟨⟨true,1734885⟩,⟨true,1722632⟩⟩, ⟨⟨false,189248⟩,⟨false,190859⟩⟩,
        ⟨⟨true,21178⟩,⟨true,20857⟩⟩, ⟨⟨false,2249⟩,⟨false,2423⟩⟩, ⟨⟨true,343⟩,⟨true,187⟩⟩,
        ⟨⟨true,34⟩,⟨false,116⟩⟩, ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,12740531441823⟩,⟨false,12754129261388⟩⟩, [
        ⟨⟨false,12676738629291⟩,⟨false,12690360238022⟩⟩,
        ⟨⟨true,1256344448133⟩,⟨true,1253897760166⟩⟩,
        ⟨⟨false,127036862173⟩,⟨false,127394168027⟩⟩,
        ⟨⟨true,13179046253⟩,⟨true,13130926333⟩⟩, ⟨⟨false,1379939202⟩,⟨false,1386166341⟩⟩,
        ⟨⟨true,147805051⟩,⟨true,147016829⟩⟩, ⟨⟨false,15841270⟩,⟨false,15939806⟩⟩,
        ⟨⟨true,1735347⟩,⟨true,1723021⟩⟩, ⟨⟨false,188833⟩,⟨false,190491⟩⟩,
        ⟨⟨true,21129⟩,⟨true,20759⟩⟩, ⟨⟨false,2217⟩,⟨false,2443⟩⟩, ⟨⟨true,375⟩,⟨true,168⟩⟩], [
        ⟨⟨false,12740531441823⟩,⟨false,12754129261388⟩⟩,
        ⟨⟨true,1262942089164⟩,⟨true,1260492011161⟩⟩,
        ⟨⟨false,127729895962⟩,⟨false,128088164711⟩⟩,
        ⟨⟨true,13253051496⟩,⟨true,13204764812⟩⟩, ⟨⟨false,1387895766⟩,⟨false,1394147766⟩⟩,
        ⟨⟨true,148673992⟩,⟨true,147882310⟩⟩, ⟨⟨false,15936149⟩,⟨false,16035160⟩⟩,
        ⟨⟨true,1745884⟩,⟨true,1733496⟩⟩, ⟨⟨false,189992⟩,⟨false,191659⟩⟩,
        ⟨⟨true,21259⟩,⟨true,20887⟩⟩, ⟨⟨false,2233⟩,⟨false,2455⟩⟩, ⟨⟨true,375⟩,⟨true,171⟩⟩,
        ⟨⟨true,50⟩,⟨false,148⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,13573377729317⟩,⟨false,13587486971862⟩⟩, [
        ⟨⟨false,13508350694729⟩,⟨false,13522485737391⟩⟩,
        ⟨⟨true,1301530248269⟩,⟨true,1298995555861⟩⟩,
        ⟨⟨false,129497336787⟩,⟨false,129862823473⟩⟩,
        ⟨⟨true,13314715525⟩,⟨true,13265955766⟩⟩, ⟨⟨false,1387391434⟩,⟨false,1393664748⟩⟩,
        ⟨⟨true,148221756⟩,⟨true,147430326⟩⟩, ⟨⟨false,15864316⟩,⟨false,15963097⟩⟩,
        ⟨⟨true,1736677⟩,⟨true,1724291⟩⟩, ⟨⟨false,188882⟩,⟨false,190588⟩⟩,
        ⟨⟨true,21161⟩,⟨true,20743⟩⟩, ⟨⟨false,2201⟩,⟨false,2475⟩⟩, ⟨⟨true,407⟩,⟨true,152⟩⟩], [
        ⟨⟨false,13573377729317⟩,⟨false,13587486971862⟩⟩,
        ⟨⟨true,1308195608677⟩,⟨true,1305657540367⟩⟩,
        ⟨⟨false,130194108783⟩,⟨false,130560563036⟩⟩,
        ⟨⟨true,13388928769⟩,⟨true,13340001673⟩⟩, ⟨⟨false,1395359566⟩,⟨false,1401657797⟩⟩,
        ⟨⟨true,149091351⟩,⟨true,148296455⟩⟩, ⟨⟨false,15959234⟩,⟨false,16058489⟩⟩,
        ⟨⟨true,1747215⟩,⟨true,1734766⟩⟩, ⟨⟨false,190041⟩,⟨false,191756⟩⟩,
        ⟨⟨true,21291⟩,⟨true,20871⟩⟩, ⟨⟨false,2217⟩,⟨false,2487⟩⟩, ⟨⟨true,407⟩,⟨true,155⟩⟩,
        ⟨⟨true,66⟩,⟨false,180⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,14078342753534⟩,⟨false,14092687256629⟩⟩, [
        ⟨⟨false,14012917908709⟩,⟨false,14027289157176⟩⟩,
        ⟨⟨true,1321458879491⟩,⟨true,1318880329216⟩⟩,
        ⟨⟨false,130290096881⟩,⟨false,130658761462⟩⟩,
        ⟨⟨true,13346856741⟩,⟨true,13297909132⟩⟩, ⟨⟨false,1388692608⟩,⟨false,1394976124⟩⟩,
        ⟨⟨true,148275788⟩,⟨true,147483803⟩⟩, ⟨⟨false,15866512⟩,⟨false,15965363⟩⟩,
        ⟨⟨true,1736795⟩,⟨true,1724359⟩⟩, ⟨⟨false,188866⟩,⟨false,190620⟩⟩,
        ⟨⟨true,21193⟩,⟨true,20727⟩⟩, ⟨⟨false,2185⟩,⟨false,2507⟩⟩, ⟨⟨true,439⟩,⟨true,136⟩⟩], [
        ⟨⟨false,14078342753534⟩,⟨false,14092687256629⟩⟩,
        ⟨⟨true,1328140266385⟩,⟨true,1325558347872⟩⟩,
        ⟨⟨false,130987521810⟩,⟨false,131357154916⟩⟩,
        ⟨⟨true,13421096921⟩,⟨true,13371981881⟩⟩, ⟨⟨false,1396661850⟩,⟨false,1402970293⟩⟩,
        ⟨⟨true,149145431⟩,⟨true,148349979⟩⟩, ⟨⟨false,15961434⟩,⟨false,16060756⟩⟩,
        ⟨⟨true,1747333⟩,⟨true,1734834⟩⟩, ⟨⟨false,190025⟩,⟨false,191788⟩⟩,
        ⟨⟨true,21323⟩,⟨true,20855⟩⟩, ⟨⟨false,2201⟩,⟨false,2519⟩⟩, ⟨⟨true,439⟩,⟨true,139⟩⟩,
        ⟨⟨true,82⟩,⟨false,212⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,14381771376685⟩,⟨false,14396212308762⟩⟩, [
        ⟨⟨false,14316252229019⟩,⟨false,14330720261155⟩⟩,
        ⟨⟨true,1328913960270⟩,⟨true,1326313453370⟩⟩,
        ⟨⟨false,130477780292⟩,⟨false,130847515324⟩⟩,
        ⟨⟨true,13351764609⟩,⟨true,13302775264⟩⟩, ⟨⟨false,1388821675⟩,⟨false,1395106716⟩⟩,
        ⟨⟨true,148279348⟩,⟨true,147487277⟩⟩, ⟨⟨false,15866584⟩,⟨false,15965484⟩⟩,
        ⟨⟨true,1736827⟩,⟨true,1724343⟩⟩, ⟨⟨false,188850⟩,⟨false,190652⟩⟩,
        ⟨⟨true,21225⟩,⟨true,20711⟩⟩, ⟨⟨false,2169⟩,⟨false,2539⟩⟩, ⟨⟨true,471⟩,⟨true,120⟩⟩], [
        ⟨⟨false,14381771376685⟩,⟨false,14396212308762⟩⟩,
        ⟨⟨true,1335597790170⟩,⟨true,1332993916870⟩⟩,
        ⟨⟨false,131175270074⟩,⟨false,131545973778⟩⟩,
        ⟨⟨true,13426006550⟩,⟨true,13376849764⟩⟩, ⟨⟨false,1396790968⟩,⟨false,1403100933⟩⟩,
        ⟨⟨true,149148994⟩,⟨true,148353455⟩⟩, ⟨⟨false,15961506⟩,⟨false,16060877⟩⟩,
        ⟨⟨true,1747365⟩,⟨true,1734818⟩⟩, ⟨⟨false,190009⟩,⟨false,191820⟩⟩,
        ⟨⟨true,21355⟩,⟨true,20839⟩⟩, ⟨⟨false,2185⟩,⟨false,2551⟩⟩, ⟨⟨true,471⟩,⟨true,123⟩⟩,
        ⟨⟨true,98⟩,⟨false,244⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,14562468233117⟩,⟨false,14576939843162⟩⟩, [
        ⟨⟨false,14496939141241⟩,⟨false,14511437924518⟩⟩,
        ⟨⟨true,1330644492654⟩,⟨true,1328032739653⟩⟩,
        ⟨⟨false,130497473598⟩,⟨false,130867450906⟩⟩,
        ⟨⟨true,13352017320⟩,⟨true,13303023408⟩⟩, ⟨⟨false,1388824959⟩,⟨false,1395110120⟩⟩,
        ⟨⟨true,148279422⟩,⟨true,147487302⟩⟩, ⟨⟨false,15866568⟩,⟨false,15965516⟩⟩,
        ⟨⟨true,1736859⟩,⟨true,1724327⟩⟩, ⟨⟨false,188834⟩,⟨false,190684⟩⟩,
        ⟨⟨true,21257⟩,⟨true,20695⟩⟩, ⟨⟨false,2153⟩,⟨false,2571⟩⟩, ⟨⟨true,503⟩,⟨true,104⟩⟩], [
        ⟨⟨false,14562468233117⟩,⟨false,14576939843162⟩⟩,
        ⟨⟨true,1337328447759⟩,⟨true,1334713328383⟩⟩,
        ⟨⟨false,131194965046⟩,⟨false,131565911037⟩⟩,
        ⟨⟨true,13426259284⟩,⟨true,13377097934⟩⟩, ⟨⟨false,1396794252⟩,⟨false,1403104337⟩⟩,
        ⟨⟨true,149149068⟩,⟨true,148353480⟩⟩, ⟨⟨false,15961490⟩,⟨false,16060909⟩⟩,
        ⟨⟨true,1747397⟩,⟨true,1734802⟩⟩, ⟨⟨false,189993⟩,⟨false,191852⟩⟩,
        ⟨⟨true,21387⟩,⟨true,20823⟩⟩, ⟨⟨false,2169⟩,⟨false,2583⟩⟩, ⟨⟨true,503⟩,⟨true,107⟩⟩,
        ⟨⟨true,114⟩,⟨false,276⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,14669106569378⟩,⟨false,14683595284064⟩⟩, [
        ⟨⟨false,14603574833508⟩,⟨false,14618090750324⟩⟩,
        ⟨⟨true,1330057967066⟩,⟨true,1327439785023⟩⟩,
        ⟨⟨false,130502692963⟩,⟨false,130872749476⟩⟩,
        ⟨⟨true,13351965105⟩,⟨true,13302970032⟩⟩, ⟨⟨false,1388825502⟩,⟨false,1395110723⟩⟩,
        ⟨⟨true,148279435⟩,⟨true,147487267⟩⟩, ⟨⟨false,15866552⟩,⟨false,15965548⟩⟩,
        ⟨⟨true,1736876⟩,⟨true,1724296⟩⟩, ⟨⟨false,188818⟩,⟨false,190716⟩⟩,
        ⟨⟨true,21274⟩,⟨true,20664⟩⟩, ⟨⟨false,2137⟩,⟨false,2603⟩⟩, ⟨⟨true,520⟩,⟨true,73⟩⟩], [
        ⟨⟨false,14669106569378⟩,⟨false,14683595284064⟩⟩,
        ⟨⟨true,1336741895649⟩,⟨true,1334120347482⟩⟩,
        ⟨⟨false,131200184693⟩,⟨false,131571209893⟩⟩,
        ⟨⟨true,13426207064⟩,⟨true,13377044555⟩⟩, ⟨⟨false,1396794795⟩,⟨false,1403104940⟩⟩,
        ⟨⟨true,149149081⟩,⟨true,148353445⟩⟩, ⟨⟨false,15961474⟩,⟨false,16060941⟩⟩,
        ⟨⟨true,1747414⟩,⟨true,1734771⟩⟩, ⟨⟨false,189977⟩,⟨false,191884⟩⟩,
        ⟨⟨true,21404⟩,⟨true,20792⟩⟩, ⟨⟨false,2153⟩,⟨false,2615⟩⟩, ⟨⟨true,520⟩,⟨true,76⟩⟩,
        ⟨⟨true,130⟩,⟨false,308⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,14731471214354⟩,⟨false,14745979826772⟩⟩, [
        ⟨⟨false,14665925502819⟩,⟨false,14680461391662⟩⟩,
        ⟨⟨true,1328769879431⟩,⟨true,1326147495607⟩⟩,
        ⟨⟨false,130530485116⟩,⟨false,130900704139⟩⟩,
        ⟨⟨true,13351341310⟩,⟨true,13302340826⟩⟩, ⟨⟨false,1388839980⟩,⟨false,1395125402⟩⟩,
        ⟨⟨true,148279112⟩,⟨true,147486894⟩⟩, ⟨⟨false,15866539⟩,⟨false,15965583⟩⟩,
        ⟨⟨true,1736892⟩,⟨true,1724264⟩⟩, ⟨⟨false,188802⟩,⟨false,190748⟩⟩,
        ⟨⟨true,21290⟩,⟨true,20632⟩⟩, ⟨⟨false,2121⟩,⟨false,2635⟩⟩, ⟨⟨true,536⟩,⟨true,41⟩⟩], [
        ⟨⟨false,14731471214354⟩,⟨false,14745979826772⟩⟩,
        ⟨⟨true,1335453494288⟩,⟨true,1332827745210⟩⟩,
        ⟨⟨false,131227984138⟩,⟨false,131599171844⟩⟩,
        ⟨⟨true,13425583092⟩,⟨true,13376415173⟩⟩, ⟨⟨false,1396809278⟩,⟨false,1403119625⟩⟩,
        ⟨⟨true,149148758⟩,⟨true,148353072⟩⟩, ⟨⟨false,15961461⟩,⟨false,16060976⟩⟩,
        ⟨⟨true,1747430⟩,⟨true,1734739⟩⟩, ⟨⟨false,189961⟩,⟨false,191916⟩⟩,
        ⟨⟨true,21420⟩,⟨true,20760⟩⟩, ⟨⟨false,2137⟩,⟨false,2647⟩⟩, ⟨⟨true,536⟩,⟨true,44⟩⟩,
        ⟨⟨true,146⟩,⟨false,340⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,14767617307455⟩,⟨false,14782143353854⟩⟩, [
        ⟨⟨false,14702047881000⟩,⟨false,14716601278723⟩⟩,
        ⟨⟨true,1327473072164⟩,⟨true,1324847824267⟩⟩,
        ⟨⟨false,130577729890⟩,⟨false,130948136463⟩⟩,
        ⟨⟨true,13349595039⟩,⟨true,13300584725⟩⟩, ⟨⟨false,1388905408⟩,⟨false,1395191348⟩⟩,
        ⟨⟨true,148276650⟩,⟨true,147484364⟩⟩, ⟨⟨false,15866610⟩,⟨false,15965705⟩⟩,
        ⟨⟨true,1736908⟩,⟨true,1724232⟩⟩, ⟨⟨false,188786⟩,⟨false,190780⟩⟩,
        ⟨⟨true,21306⟩,⟨true,20600⟩⟩, ⟨⟨false,2105⟩,⟨false,2667⟩⟩, ⟨⟨true,552⟩,⟨true,9⟩⟩], [
        ⟨⟨false,14767617307455⟩,⟨false,14782143353854⟩⟩,
        ⟨⟨true,1334155810543⟩,⟨true,1331527198549⟩⟩,
        ⟨⟨false,131275261764⟩,⟨false,131646637028⟩⟩,
        ⟨⟨true,13423835574⟩,⟨true,13374657822⟩⟩, ⟨⟨false,1396874754⟩,⟨false,1403185617⟩⟩,
        ⟨⟨true,149146294⟩,⟨true,148350540⟩⟩, ⟨⟨false,15961532⟩,⟨false,16061098⟩⟩,
        ⟨⟨true,1747446⟩,⟨true,1734707⟩⟩, ⟨⟨false,189945⟩,⟨false,191948⟩⟩,
        ⟨⟨true,21436⟩,⟨true,20728⟩⟩, ⟨⟨false,2121⟩,⟨false,2679⟩⟩, ⟨⟨true,552⟩,⟨true,12⟩⟩,
        ⟨⟨true,162⟩,⟨false,372⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,14788379924071⟩,⟨false,14802919470253⟩⟩, [
        ⟨⟨false,14722783003474⟩,⟨false,14737349958744⟩⟩,
        ⟨⟨true,1326410926723⟩,⟨true,1323783682017⟩⟩,
        ⟨⟨false,130632534473⟩,⟨false,131003118186⟩⟩,
        ⟨⟨true,13346746462⟩,⟨true,13297723242⟩⟩, ⟨⟨false,1389054521⟩,⟨false,1395341361⟩⟩,
        ⟨⟨true,148268811⟩,⟨true,147476423⟩⟩, ⟨⟨false,15867005⟩,⟨false,15966150⟩⟩,
        ⟨⟨true,1736910⟩,⟨true,1724186⟩⟩, ⟨⟨false,188770⟩,⟨false,190812⟩⟩,
        ⟨⟨true,21322⟩,⟨true,20568⟩⟩, ⟨⟨false,2089⟩,⟨false,2699⟩⟩, ⟨⟨true,568⟩,⟨false,23⟩⟩], [
        ⟨⟨false,14788379924071⟩,⟨false,14802919470253⟩⟩,
        ⟨⟨true,1333092236095⟩,⟨true,1330461628311⟩⟩,
        ⟨⟨false,131330141159⟩,⟨false,131701693604⟩⟩,
        ⟨⟨true,13420983053⟩,⟨true,13371792388⟩⟩, ⟨⟨false,1397024076⟩,⟨false,1403335842⟩⟩,
        ⟨⟨true,149138444⟩,⟨true,148342587⟩⟩, ⟨⟨false,15961928⟩,⟨false,16061543⟩⟩,
        ⟨⟨true,1747448⟩,⟨true,1734661⟩⟩, ⟨⟨false,189929⟩,⟨false,191980⟩⟩,
        ⟨⟨true,21452⟩,⟨true,20696⟩⟩, ⟨⟨false,2105⟩,⟨false,2711⟩⟩, ⟨⟨true,568⟩,⟨false,20⟩⟩,
        ⟨⟨true,178⟩,⟨false,404⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,14800199465258⟩,⟨false,14814748735232⟩⟩, [
        ⟨⟨false,14734576166549⟩,⟨false,14749152883295⟩⟩,
        ⟨⟨true,1325625157111⟩,⟨true,1322996488485⟩⟩,
        ⟨⟨false,130685117107⟩,⟨false,131055853029⟩⟩,
        ⟨⟨true,13343212253⟩,⟨true,13294174962⟩⟩, ⟨⟨false,1389293089⟩,⟨false,1395581162⟩⟩,
        ⟨⟨true,148252657⟩,⟨true,147460127⟩⟩, ⟨⟨false,15868082⟩,⟨false,15967282⟩⟩,
        ⟨⟨true,1736858⟩,⟨true,1724086⟩⟩, ⟨⟨false,188754⟩,⟨false,190844⟩⟩,
        ⟨⟨true,21338⟩,⟨true,20536⟩⟩, ⟨⟨false,2073⟩,⟨false,2731⟩⟩, ⟨⟨true,584⟩,⟨false,55⟩⟩], [
        ⟨⟨false,14800199465258⟩,⟨false,14814748735232⟩⟩,
        ⟨⟨true,1332304693496⟩,⟨true,1329672662467⟩⟩,
        ⟨⟨false,131382843479⟩,⟨false,131754548227⟩⟩,
        ⟨⟨true,13417440732⟩,⟨true,13368235980⟩⟩, ⟨⟨false,1397263199⟩,⟨false,1403576195⟩⟩,
        ⟨⟨true,149122254⟩,⟨true,148326251⟩⟩, ⟨⟨false,15963007⟩,⟨false,16062677⟩⟩,
        ⟨⟨true,1747396⟩,⟨true,1734561⟩⟩, ⟨⟨false,189913⟩,⟨false,192012⟩⟩,
        ⟨⟨true,21468⟩,⟨true,20664⟩⟩, ⟨⟨false,2089⟩,⟨false,2743⟩⟩, ⟨⟨true,584⟩,⟨false,52⟩⟩,
        ⟨⟨true,194⟩,⟨false,436⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,14806867793389⟩,⟨false,14821423730334⟩⟩, [
        ⟨⟨false,14741221944387⟩,⟨false,14755805349112⟩⟩,
        ⟨⟨true,1325079443058⟩,⟨true,1322449763906⟩⟩,
        ⟨⟨false,130730057932⟩,⟨false,131100917182⟩⟩,
        ⟨⟨true,13339500535⟩,⟨true,13290449546⟩⟩, ⟨⟨false,1389600531⟩,⟨false,1395890047⟩⟩,
        ⟨⟨true,148227137⟩,⟨true,147434420⟩⟩, ⟨⟨false,15870186⟩,⟨false,15969447⟩⟩,
        ⟨⟨true,1736705⟩,⟨true,1723883⟩⟩, ⟨⟨false,188744⟩,⟨false,190882⟩⟩,
        ⟨⟨true,21354⟩,⟨true,20504⟩⟩, ⟨⟨false,2057⟩,⟨false,2763⟩⟩, ⟨⟨true,600⟩,⟨false,87⟩⟩], [
        ⟨⟨false,14806867793389⟩,⟨false,14821423730334⟩⟩,
        ⟨⟨true,1331757116915⟩,⟨true,1329124075441⟩⟩,
        ⟨⟨false,131427938580⟩,⟨false,131799766803⟩⟩,
        ⟨⟨true,13413716198⟩,⟨true,13364497725⟩⟩, ⟨⟨false,1397571710⟩,⟨false,1403886152⟩⟩,
        ⟨⟨true,149096646⟩,⟨true,148300454⟩⟩, ⟨⟨false,15965119⟩,⟨false,16064851⟩⟩,
        ⟨⟨true,1747243⟩,⟨true,1734358⟩⟩, ⟨⟨false,189903⟩,⟨false,192051⟩⟩,
        ⟨⟨true,21484⟩,⟨true,20632⟩⟩, ⟨⟨false,2073⟩,⟨false,2775⟩⟩, ⟨⟨true,600⟩,⟨false,84⟩⟩,
        ⟨⟨true,210⟩,⟨false,468⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,14810596267353⟩,⟨false,14825156609584⟩⟩, [
        ⟨⟨false,14744932607650⟩,⟨false,14759520427169⟩⟩,
        ⟨⟨true,1324716987458⟩,⟨true,1322086604186⟩⟩,
        ⟨⟨false,130765535900⟩,⟨false,131136491400⟩⟩,
        ⟨⟨true,13336020730⟩,⟨true,13286957379⟩⟩, ⟨⟨false,1389942544⟩,⟨false,1396233587⟩⟩,
        ⟨⟨true,148193473⟩,⟨true,147400534⟩⟩, ⟨⟨false,15873488⟩,⟨false,15972817⟩⟩,
        ⟨⟨true,1736401⟩,⟨true,1723528⟩⟩, ⟨⟨false,188752⟩,⟨false,190938⟩⟩,
        ⟨⟨true,21370⟩,⟨true,20472⟩⟩, ⟨⟨false,2041⟩,⟨false,2795⟩⟩, ⟨⟨true,616⟩,⟨false,119⟩⟩], [
        ⟨⟨false,14810596267353⟩,⟨false,14825156609584⟩⟩,
        ⟨⟨true,1331392914314⟩,⟨true,1328759168285⟩⟩,
        ⟨⟨false,131463588262⟩,⟨false,131835512919⟩⟩,
        ⟨⟨true,13410219479⟩,⟨true,13360988614⟩⟩, ⟨⟨false,1397915393⟩,⟨false,1404231365⟩⟩,
        ⟨⟨true,149062814⟩,⟨true,148266400⟩⟩, ⟨⟨false,15968436⟩,⟨false,16068236⟩⟩,
        ⟨⟨true,1746938⟩,⟨true,1734001⟩⟩, ⟨⟨false,189911⟩,⟨false,192107⟩⟩,
        ⟨⟨true,21500⟩,⟨true,20600⟩⟩, ⟨⟨false,2057⟩,⟨false,2807⟩⟩, ⟨⟨true,616⟩,⟨false,116⟩⟩,
        ⟨⟨true,226⟩,⟨false,500⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,14812662328040⟩,⟨false,14827225496391⟩⟩, [
        ⟨⟨false,14746985404149⟩,⟨false,14761576052322⟩⟩,
        ⟨⟨true,1324484357080⟩,⟨true,1321853493515⟩⟩,
        ⟨⟨false,130791939468⟩,⟨false,131162967968⟩⟩,
        ⟨⟨true,13333019279⟩,⟨true,13283945405⟩⟩, ⟨⟨false,1390284253⟩,⟨false,1396576785⟩⟩,
        ⟨⟨true,148154527⟩,⟨true,147361350⟩⟩, ⟨⟨false,15877914⟩,⟨false,15977318⟩⟩,
        ⟨⟨true,1735915⟩,⟨true,1722991⟩⟩, ⟨⟨false,188787⟩,⟨false,191021⟩⟩,
        ⟨⟨true,21386⟩,⟨true,20440⟩⟩, ⟨⟨false,2025⟩,⟨false,2827⟩⟩, ⟨⟨true,632⟩,⟨false,151⟩⟩], [
        ⟨⟨false,14812662328040⟩,⟨false,14827225496391⟩⟩,
        ⟨⟨true,1331158776078⟩,⟨true,1328524548979⟩⟩,
        ⟨⟨false,131490163512⟩,⟨false,131862161379⟩⟩,
        ⟨⟨true,13407198453⟩,⟨true,13357957026⟩⟩, ⟨⟨false,1398259340⟩,⟨false,1404576804⟩⟩,
        ⟨⟨true,149023613⟩,⟨true,148226956⟩⟩, ⟨⟨false,15972891⟩,⟨false,16072767⟩⟩,
        ⟨⟨true,1746450⟩,⟨true,1733461⟩⟩, ⟨⟨false,189946⟩,⟨false,192190⟩⟩,
        ⟨⟨true,21516⟩,⟨true,20568⟩⟩, ⟨⟨false,2041⟩,⟨false,2839⟩⟩, ⟨⟨true,632⟩,⟨false,148⟩⟩,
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
        (hz : (⟨⟨true,667560631150⟩,⟨true,657743563044⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,667560631150⟩,⟨true,657743563044⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z22B0
