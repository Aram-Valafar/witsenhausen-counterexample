import Discharge.CalEarly.P3Z53D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z53B0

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

private def midA : Iv := ⟨⟨false,22550390694896⟩,⟨false,22552427758607⟩⟩
private def halfA : Iv := ⟨⟨false,4010924491212⟩,⟨false,4010987568397⟩⟩
private def midB : Iv := ⟨⟨false,30666685207262⟩,⟨false,30667735277710⟩⟩
private def halfB : Iv := ⟨⟨false,4104319950706⟩,⟨false,4105370021154⟩⟩
private def midDiff : Iv := ⟨⟨true,8116294512368⟩,⟨true,8115307519101⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4137230331321⟩,⟨true,4137177816344⟩⟩,
    ⟨⟨false,131987114293⟩,⟨false,131988033473⟩⟩, ⟨⟨false,1173753829⟩,⟨false,1173844600⟩⟩,
    ⟨⟨true,13620554⟩,⟨true,13620435⟩⟩, ⟨⟨true,1042096⟩,⟨true,1042005⟩⟩,
    ⟨⟨false,10942⟩,⟨false,10946⟩⟩, ⟨⟨false,1349⟩,⟨false,1353⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4137177637698⟩,⟨false,4137230545866⟩⟩,
    ⟨⟨false,130450438575⟩,⟨false,130486420870⟩⟩, ⟨⟨false,1430443870⟩,⟨false,1431109604⟩⟩,
    ⟨⟨true,11956607⟩,⟨true,11944373⟩⟩, ⟨⟨true,1259960⟩,⟨true,1258727⟩⟩,
    ⟨⟨false,4992⟩,⟨false,5013⟩⟩, ⟨⟨false,1895⟩,⟨false,1903⟩⟩, ⟨⟨false,21⟩,⟨false,25⟩⟩,
    ⟨⟨true,5⟩,⟨true,2⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1805433520255⟩,⟨false,1806025582227⟩⟩, [
        ⟨⟨false,1794110887969⟩,⟨false,1794708314657⟩⟩,
        ⟨⟨true,201179490806⟩,⟨true,201019921546⟩⟩,
        ⟨⟨false,22554137565⟩,⟨false,22582664151⟩⟩, ⟨⟨true,2538419501⟩,⟨true,2533994841⟩⟩,
        ⟨⟨false,285083274⟩,⟨false,285721270⟩⟩, ⟨⟨true,32203730⟩,⟨true,32115699⟩⟩,
        ⟨⟨false,3622709⟩,⟨false,3634531⟩⟩, ⟨⟨true,410744⟩,⟨true,409168⟩⟩,
        ⟨⟨false,46261⟩,⟨false,46493⟩⟩, ⟨⟨true,5290⟩,⟨true,5219⟩⟩,
        ⟨⟨false,571⟩,⟨false,622⟩⟩, ⟨⟨true,93⟩,⟨true,42⟩⟩], [
        ⟨⟨false,1805433520255⟩,⟨false,1806025582227⟩⟩,
        ⟨⟨true,202451627481⟩,⟨true,202292048261⟩⟩,
        ⟨⟨false,22697257418⟩,⟨false,22725855514⟩⟩, ⟨⟨true,2554558779⟩,⟨true,2550117967⟩⟩,
        ⟨⟨false,286902014⟩,⟨false,287542761⟩⟩, ⟨⟨true,32409573⟩,⟨true,32321126⟩⟩,
        ⟨⟨false,3645943⟩,⟨false,3657820⟩⟩, ⟨⟨true,413383⟩,⟨true,411799⟩⟩,
        ⟨⟨false,46557⟩,⟨false,46793⟩⟩, ⟨⟨true,5322⟩,⟨true,5250⟩⟩,
        ⟨⟨false,574⟩,⟨false,625⟩⟩, ⟨⟨true,93⟩,⟨true,43⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3122166937567⟩,⟨false,3123140855358⟩⟩, [
        ⟨⟨false,3104579375646⟩,⟨false,3105562571261⟩⟩,
        ⟨⟨true,329090646267⟩,⟨true,328825853837⟩⟩,
        ⟨⟨false,35041509222⟩,⟨false,35087088263⟩⟩, ⟨⟨true,3763069606⟩,⟨true,3756296493⟩⟩,
        ⟨⟨false,404940217⟩,⟨false,405876767⟩⟩, ⟨⟨true,44013670⟩,⟨true,43889415⟩⟩,
        ⟨⟨false,4781252⟩,⟨false,4797362⟩⟩, ⟨⟨true,525450⟩,⟨true,523350⟩⟩,
        ⟨⟨false,57515⟩,⟨false,57845⟩⟩, ⟨⟨true,6436⟩,⟨true,6311⟩⟩,
        ⟨⟨false,658⟩,⟨false,759⟩⟩, ⟨⟨true,129⟩,⟨true,29⟩⟩], [
        ⟨⟨false,3122166937567⟩,⟨false,3123140855358⟩⟩,
        ⟨⟨true,330975976156⟩,⟨true,330711215482⟩⟩,
        ⟨⟨false,35244762385⟩,⟨false,35290443110⟩⟩, ⟨⟨true,3785122326⟩,⟨true,3778326654⟩⟩,
        ⟨⟨false,407340227⟩,⟨false,408280506⟩⟩, ⟨⟨true,44276940⟩,⟨true,44152140⟩⟩,
        ⟨⟨false,4810140⟩,⟨false,4826326⟩⟩, ⟨⟨true,528650⟩,⟨true,526541⟩⟩,
        ⟨⟨false,57867⟩,⟨false,58198⟩⟩, ⟨⟨true,6473⟩,⟨true,6347⟩⟩,
        ⟨⟨false,663⟩,⟨false,762⟩⟩, ⟨⟨true,129⟩,⟨true,30⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,4074534463706⟩,⟨false,4075748490687⟩⟩, [
        ⟨⟨false,4053664631119⟩,⟨false,4054890610499⟩⟩,
        ⟨⟨true,407876650715⟩,⟨true,407542790708⟩⟩,
        ⟨⟨false,41586982218⟩,⟨false,41642491755⟩⟩, ⟨⟨true,4309899676⟩,⟨true,4301939660⟩⟩,
        ⟨⟨false,450538978⟩,⟨false,451605597⟩⟩, ⟨⟨true,47847151⟩,⟨true,47709314⟩⟩,
        ⟨⟨false,5102001⟩,⟨false,5119510⟩⟩, ⟨⟨true,552598⟩,⟨true,550333⟩⟩,
        ⟨⟨false,59768⟩,⟨false,60159⟩⟩, ⟨⟨true,6654⟩,⟨true,6480⟩⟩,
        ⟨⟨false,649⟩,⟨false,800⟩⟩, ⟨⟨true,161⟩,⟨true,13⟩⟩], [
        ⟨⟨false,4074534463706⟩,⟨false,4075748490687⟩⟩,
        ⟨⟨true,410035556496⟩,⟨true,409701770623⟩⟩,
        ⟨⟨false,41813101513⟩,⟨false,41868724685⟩⟩, ⟨⟨true,4333870294⟩,⟨true,4325885385⟩⟩,
        ⟨⟨false,453099843⟩,⟨false,454170502⟩⟩, ⟨⟨true,48123990⟩,⟨true,47985581⟩⟩,
        ⟨⟨false,5132030⟩,⟨false,5149620⟩⟩, ⟨⟨true,555894⟩,⟨true,553619⟩⟩,
        ⟨⟨false,60128⟩,⟨false,60519⟩⟩, ⟨⟨true,6693⟩,⟨true,6516⟩⟩,
        ⟨⟨false,655⟩,⟨false,803⟩⟩, ⟨⟨true,161⟩,⟨true,14⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4757661797598⟩,⟨false,4759022205681⟩⟩, [
        ⟨⟨false,4735192909310⟩,⟨false,4736566981078⟩⟩,
        ⟨⟨true,454458898883⟩,⟨true,454079780115⟩⟩,
        ⟨⟨false,44776787797⟩,⟨false,44837891390⟩⟩, ⟨⟨true,4529919407⟩,⟨true,4521397312⟩⟩,
        ⟨⟨false,465692731⟩,⟨false,466810828⟩⟩, ⟨⟨true,48901736⟩,⟨true,48759398⟩⟩,
        ⟨⟨false,5175004⟩,⟨false,5192921⟩⟩, ⟨⟨true,557746⟩,⟨true,555404⟩⟩,
        ⟨⟨false,60100⟩,⟨false,60542⟩⟩, ⟨⟨true,6703⟩,⟨true,6481⟩⟩,
        ⟨⟨false,633⟩,⟨false,832⟩⟩, ⟨⟨true,193⟩,⟨false,3⟩⟩], [
        ⟨⟨false,4757661797598⟩,⟨false,4759022205681⟩⟩,
        ⟨⟨true,456727791382⟩,⟨true,456348775166⟩⟩,
        ⟨⟨false,45010503788⟩,⟨false,45071725417⟩⟩, ⟨⟨true,4554417211⟩,⟨true,4545869465⟩⟩,
        ⟨⟨false,468290201⟩,⟨false,469412422⟩⟩, ⟨⟨true,49181136⟩,⟨true,49038221⟩⟩,
        ⟨⟨false,5205212⟩,⟨false,5223212⟩⟩, ⟨⟨true,561054⟩,⟨true,558705⟩⟩,
        ⟨⟨false,60461⟩,⟨false,60903⟩⟩, ⟨⟨true,6742⟩,⟨true,6517⟩⟩,
        ⟨⟨false,639⟩,⟨false,835⟩⟩, ⟨⟨true,193⟩,⟨false,2⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5243609027584⟩,⟨false,5245055200710⟩⟩, [
        ⟨⟨false,5220438067928⟩,⟨false,5221898916026⟩⟩,
        ⟨⟨true,480477213104⟩,⟨true,480068416045⟩⟩,
        ⟨⟨false,46177379136⟩,⟨false,46241487058⟩⟩, ⟨⟨true,4606101254⟩,⟨true,4597337014⟩⟩,
        ⟨⟨false,469834278⟩,⟨false,470970103⟩⟩, ⟨⟨true,49130118⟩,⟨true,48986520⟩⟩,
        ⟨⟨false,5187510⟩,⟨false,5205543⟩⟩, ⟨⟨true,558468⟩,⟨true,556073⟩⟩,
        ⟨⟨false,60114⟩,⟨false,60605⟩⟩, ⟨⟨true,6735⟩,⟨true,6465⟩⟩,
        ⟨⟨false,617⟩,⟨false,864⟩⟩, ⟨⟨true,225⟩,⟨false,19⟩⟩], [
        ⟨⟨false,5243609027584⟩,⟨false,5245055200710⟩⟩,
        ⟨⟨true,482784157095⟩,⟨true,482375477273⟩⟩,
        ⟨⟨false,46413171165⟩,⟨false,46477398590⟩⟩, ⟨⟨true,4630713126⟩,⟨true,4621923026⟩⟩,
        ⟨⟨false,472438027⟩,⟨false,473577988⟩⟩, ⟨⟨true,49409868⟩,⟨true,49265692⟩⟩,
        ⟨⟨false,5217738⟩,⟨false,5235855⟩⟩, ⟨⟨true,561778⟩,⟨true,559376⟩⟩,
        ⟨⟨false,60476⟩,⟨false,60966⟩⟩, ⟨⟨true,6774⟩,⟨true,6501⟩⟩,
        ⟨⟨false,623⟩,⟨false,867⟩⟩, ⟨⟨true,225⟩,⟨false,18⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5586429635904⟩,⟨false,5587923374333⟩⟩, [
        ⟨⟨false,5562997465736⟩,⟨false,5564506413979⟩⟩,
        ⟨⟨true,493775577561⟩,⟨true,493347242350⟩⟩,
        ⟨⟨false,46698309911⟩,⟨false,46763912970⟩⟩, ⟨⟨true,4626861066⟩,⟨true,4618007162⟩⟩,
        ⟨⟨false,470663257⟩,⟨false,471803979⟩⟩, ⟨⟨true,49163963⟩,⟨true,49020083⟩⟩,
        ⟨⟨false,5188859⟩,⟨false,5206951⟩⟩, ⟨⟨true,558549⟩,⟨true,556104⟩⟩,
        ⟨⟨false,60098⟩,⟨false,60637⟩⟩, ⟨⟨true,6767⟩,⟨true,6449⟩⟩,
        ⟨⟨false,601⟩,⟨false,896⟩⟩, ⟨⟨true,257⟩,⟨false,35⟩⟩], [
        ⟨⟨false,5586429635904⟩,⟨false,5587923374333⟩⟩,
        ⟨⟨true,496092880409⟩,⟨true,495664668099⟩⟩,
        ⟨⟨false,46934517614⟩,⟨false,47000240599⟩⟩, ⟨⟨true,4651489821⟩,⟨true,4642610012⟩⟩,
        ⟨⟨false,473267695⟩,⟨false,474412555⟩⟩, ⟨⟨true,49443741⟩,⟨true,49299284⟩⟩,
        ⟨⟨false,5219089⟩,⟨false,5237264⟩⟩, ⟨⟨true,561859⟩,⟨true,559408⟩⟩,
        ⟨⟨false,60460⟩,⟨false,60998⟩⟩, ⟨⟨true,6806⟩,⟨true,6485⟩⟩,
        ⟨⟨false,607⟩,⟨false,899⟩⟩, ⟨⟨true,257⟩,⟨false,34⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5826277079168⟩,⟨false,5827795054226⟩⟩, [
        ⟨⟨false,5802773944677⟩,⟨false,5804307361472⟩⟩,
        ⟨⟨true,499519483900⟩,⟨true,499078191967⟩⟩,
        ⟨⟨false,46839662014⟩,⟨false,46905907523⟩⟩, ⟨⟨true,4630471230⟩,⟨true,4621592370⟩⟩,
        ⟨⟨false,470756402⟩,⟨false,471898040⟩⟩, ⟨⟨true,49166484⟩,⟨true,49022534⟩⟩,
        ⟨⟨false,5188902⟩,⟨false,5207042⟩⟩, ⟨⟨true,558581⟩,⟨true,556088⟩⟩,
        ⟨⟨false,60082⟩,⟨false,60669⟩⟩, ⟨⟨true,6799⟩,⟨true,6433⟩⟩,
        ⟨⟨false,585⟩,⟨false,928⟩⟩, ⟨⟨true,289⟩,⟨false,51⟩⟩], [
        ⟨⟨false,5826277079168⟩,⟨false,5827795054226⟩⟩,
        ⟨⟨true,501838585262⟩,⟨true,501397417496⟩⟩,
        ⟨⟨false,47075916483⟩,⟨false,47142282006⟩⟩, ⟨⟨true,4655101232⟩,⟨true,4646196458⟩⟩,
        ⟨⟨false,473360872⟩,⟨false,474506653⟩⟩, ⟨⟨true,49446263⟩,⟨true,49301735⟩⟩,
        ⟨⟨false,5219132⟩,⟨false,5237355⟩⟩, ⟨⟨true,561891⟩,⟨true,559392⟩⟩,
        ⟨⟨false,60444⟩,⟨false,61030⟩⟩, ⟨⟨true,6838⟩,⟨true,6469⟩⟩,
        ⟨⟨false,591⟩,⟨false,931⟩⟩, ⟨⟨true,289⟩,⟨false,50⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,5992692522551⟩,⟨false,5994221048410⟩⟩, [
        ⟨⟨false,5969181087404⟩,⟨false,5970725109365⟩⟩,
        ⟨⟨true,501021031173⟩,⟨true,500571057843⟩⟩,
        ⟨⟨false,46856117945⟩,⟨false,46922544220⟩⟩, ⟨⟨true,4630675386⟩,⟨true,4621793203⟩⟩,
        ⟨⟨false,470758982⟩,⟨false,471900712⟩⟩, ⟨⟨true,49166547⟩,⟨true,49022548⟩⟩,
        ⟨⟨false,5188886⟩,⟨false,5207074⟩⟩, ⟨⟨true,558613⟩,⟨true,556072⟩⟩,
        ⟨⟨false,60066⟩,⟨false,60701⟩⟩, ⟨⟨true,6831⟩,⟨true,6417⟩⟩,
        ⟨⟨false,569⟩,⟨false,960⟩⟩, ⟨⟨true,321⟩,⟨false,67⟩⟩], [
        ⟨⟨false,5992692522551⟩,⟨false,5994221048410⟩⟩,
        ⟨⟨true,503340233791⟩,⟨true,502890384613⟩⟩,
        ⟨⟨false,47092373723⟩,⟨false,47158920019⟩⟩, ⟨⟨true,4655305405⟩,⟨true,4646397307⟩⟩,
        ⟨⟨false,473363453⟩,⟨false,474509326⟩⟩, ⟨⟨true,49446326⟩,⟨true,49301749⟩⟩,
        ⟨⟨false,5219116⟩,⟨false,5237387⟩⟩, ⟨⟨true,561923⟩,⟨true,559376⟩⟩,
        ⟨⟨false,60428⟩,⟨false,61062⟩⟩, ⟨⟨true,6870⟩,⟨true,6453⟩⟩,
        ⟨⟨false,575⟩,⟨false,963⟩⟩, ⟨⟨true,321⟩,⟨false,66⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,6107200154627⟩,⟨false,6108735898528⟩⟩, [
        ⟨⟨false,6083685576771⟩,⟨false,6085236844521⟩⟩,
        ⟨⟨true,500336904877⟩,⟨true,499881029182⟩⟩,
        ⟨⟨false,46862335566⟩,⟨false,46928841622⟩⟩, ⟨⟨true,4630611600⟩,⟨true,4621728201⟩⟩,
        ⟨⟨false,470759665⟩,⟨false,471901455⟩⟩, ⟨⟨true,49166560⟩,⟨true,49022513⟩⟩,
        ⟨⟨false,5188870⟩,⟨false,5207106⟩⟩, ⟨⟨true,558630⟩,⟨true,556041⟩⟩,
        ⟨⟨false,60050⟩,⟨false,60733⟩⟩, ⟨⟨true,6848⟩,⟨true,6386⟩⟩,
        ⟨⟨false,553⟩,⟨false,992⟩⟩, ⟨⟨true,338⟩,⟨false,98⟩⟩], [
        ⟨⟨false,6107200154627⟩,⟨false,6108735898528⟩⟩,
        ⟨⟨true,502656075160⟩,⟨true,502200323893⟩⟩,
        ⟨⟨false,47098591698⟩,⟨false,47165217782⟩⟩, ⟨⟨true,4655241614⟩,⟨true,4646332300⟩⟩,
        ⟨⟨false,473364137⟩,⟨false,474510069⟩⟩, ⟨⟨true,49446339⟩,⟨true,49301714⟩⟩,
        ⟨⟨false,5219100⟩,⟨false,5237419⟩⟩, ⟨⟨true,561940⟩,⟨true,559345⟩⟩,
        ⟨⟨false,60412⟩,⟨false,61094⟩⟩, ⟨⟨true,6887⟩,⟨true,6422⟩⟩,
        ⟨⟨false,559⟩,⟨false,995⟩⟩, ⟨⟨true,338⟩,⟨false,97⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6185337096376⟩,⟨false,6186881048412⟩⟩, [
        ⟨⟨false,6161804411364⟩,⟨false,6163363965092⟩⟩,
        ⟨⟨true,498693357539⟩,⟨true,498233404152⟩⟩,
        ⟨⟨false,46898385778⟩,⟨false,46965054647⟩⟩, ⟨⟨true,4629790623⟩,⟨true,4620901524⟩⟩,
        ⟨⟨false,470778976⟩,⟨false,471920972⟩⟩, ⟨⟨true,49166116⟩,⟨true,49022018⟩⟩,
        ⟨⟨false,5188860⟩,⟨false,5207144⟩⟩, ⟨⟨true,558646⟩,⟨true,556009⟩⟩,
        ⟨⟨false,60034⟩,⟨false,60765⟩⟩, ⟨⟨true,6864⟩,⟨true,6354⟩⟩,
        ⟨⟨false,537⟩,⟨false,1024⟩⟩, ⟨⟨true,354⟩,⟨false,130⟩⟩], [
        ⟨⟨false,6185337096376⟩,⟨false,6186881048412⟩⟩,
        ⟨⟨true,501012115334⟩,⟨true,500552287411⟩⟩,
        ⟨⟨false,47134651615⟩,⟨false,47201440514⟩⟩, ⟨⟨true,4654420400⟩,⟨true,4645505387⟩⟩,
        ⟨⟨false,473383452⟩,⟨false,474529594⟩⟩, ⟨⟨true,49445895⟩,⟨true,49301219⟩⟩,
        ⟨⟨false,5219090⟩,⟨false,5237457⟩⟩, ⟨⟨true,561956⟩,⟨true,559313⟩⟩,
        ⟨⟨false,60396⟩,⟨false,61126⟩⟩, ⟨⟨true,6903⟩,⟨true,6390⟩⟩,
        ⟨⟨false,543⟩,⟨false,1027⟩⟩, ⟨⟨true,354⟩,⟨false,129⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6238214325114⟩,⟨false,6239766069698⟩⟩, [
        ⟨⟨false,6214646467620⟩,⟨false,6216213904425⟩⟩,
        ⟨⟨true,496782087118⟩,⟨true,496319279273⟩⟩,
        ⟨⟨false,46968517818⟩,⟨false,47035382140⟩⟩, ⟨⟨true,4627180939⟩,⟨true,4618281170⟩⟩,
        ⟨⟨false,470877369⟩,⟨false,472019951⟩⟩, ⟨⟨true,49162380⟩,⟨true,49018211⟩⟩,
        ⟨⟨false,5188981⟩,⟨false,5207314⟩⟩, ⟨⟨true,558662⟩,⟨true,555977⟩⟩,
        ⟨⟨false,60018⟩,⟨false,60797⟩⟩, ⟨⟨true,6880⟩,⟨true,6322⟩⟩,
        ⟨⟨false,521⟩,⟨false,1056⟩⟩, ⟨⟨true,370⟩,⟨false,162⟩⟩], [
        ⟨⟨false,6238214325114⟩,⟨false,6239766069698⟩⟩,
        ⟨⟨true,499099536102⟩,⟨true,498636855382⟩⟩,
        ⟨⟨false,47204833021⟩,⟨false,47271817362⟩⟩, ⟨⟨true,4651808833⟩,⟨true,4642883145⟩⟩,
        ⟨⟨false,473481917⟩,⟨false,474628646⟩⟩, ⟨⟨true,49442158⟩,⟨true,49297411⟩⟩,
        ⟨⟨false,5219211⟩,⟨false,5237627⟩⟩, ⟨⟨true,561972⟩,⟨true,559281⟩⟩,
        ⟨⟨false,60380⟩,⟨false,61158⟩⟩, ⟨⟨true,6919⟩,⟨true,6358⟩⟩,
        ⟨⟨false,527⟩,⟨false,1059⟩⟩, ⟨⟨true,370⟩,⟨false,161⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6273701486672⟩,⟨false,6275259973925⟩⟩, [
        ⟨⟨false,6250086416708⟩,⟨false,6251660679736⟩⟩,
        ⟨⟨true,494961704039⟩,⟨true,494496875238⟩⟩,
        ⟨⟨false,47062697653⟩,⟨false,47129756033⟩⟩, ⟨⟨true,4622273352⟩,⟨true,4613359082⟩⟩,
        ⟨⟨false,471134877⟩,⟨false,472278493⟩⟩, ⟨⟨true,49148797⟩,⟨true,49004517⟩⟩,
        ⟨⟨false,5189681⟩,⟨false,5208063⟩⟩, ⟨⟨true,558647⟩,⟨true,555914⟩⟩,
        ⟨⟨false,60002⟩,⟨false,60829⟩⟩, ⟨⟨true,6896⟩,⟨true,6290⟩⟩,
        ⟨⟨false,505⟩,⟨false,1088⟩⟩, ⟨⟨true,386⟩,⟨false,194⟩⟩], [
        ⟨⟨false,6273701486672⟩,⟨false,6275259973925⟩⟩,
        ⟨⟨true,497276692944⟩,⟨true,496811993182⟩⟩,
        ⟨⟨false,47299141956⟩,⟨false,47366320360⟩⟩, ⟨⟨true,4646894428⟩,⟨true,4637954227⟩⟩,
        ⟨⟨false,473739788⟩,⟨false,474887548⟩⟩, ⟨⟨true,49428556⟩,⟨true,49283694⟩⟩,
        ⟨⟨false,5219912⟩,⟨false,5238380⟩⟩, ⟨⟨true,561957⟩,⟨true,559218⟩⟩,
        ⟨⟨false,60364⟩,⟨false,61190⟩⟩, ⟨⟨true,6935⟩,⟨true,6326⟩⟩,
        ⟨⟨false,511⟩,⟨false,1091⟩⟩, ⟨⟨true,386⟩,⟨false,193⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6297320629993⟩,⟨false,6298884619215⟩⟩, [
        ⟨⟨false,6273652891523⟩,⟨false,6275232724838⟩⟩,
        ⟨⟨true,493391570426⟩,⟨true,492925298540⟩⟩,
        ⟨⟨false,47167759320⟩,⟨false,47234992970⟩⟩, ⟨⟨true,4615212894⟩,⟨true,4606281791⟩⟩,
        ⟨⟨false,471611382⟩,⟨false,472756500⟩⟩, ⟨⟨true,49116524⟩,⟨true,48972071⟩⟩,
        ⟨⟨false,5191857⟩,⟨false,5210293⟩⟩, ⟨⟨true,558520⟩,⟨true,555739⟩⟩,
        ⟨⟨false,59988⟩,⟨false,60863⟩⟩, ⟨⟨true,6912⟩,⟨true,6258⟩⟩,
        ⟨⟨false,489⟩,⟨false,1120⟩⟩, ⟨⟨true,402⟩,⟨false,226⟩⟩], [
        ⟨⟨false,6297320629993⟩,⟨false,6298884619215⟩⟩,
        ⟨⟨true,495703019945⟩,⟨true,495236878904⟩⟩,
        ⟨⟨false,47404442505⟩,⟨false,47471796223⟩⟩, ⟨⟨true,4639817780⟩,⟨true,4630860733⟩⟩,
        ⟨⟨false,474217396⟩,⟨false,475366661⟩⟩, ⟨⟨true,49396206⟩,⟨true,49251175⟩⟩,
        ⟨⟨false,5222091⟩,⟨false,5240619⟩⟩, ⟨⟨true,561830⟩,⟨true,559043⟩⟩,
        ⟨⟨false,60350⟩,⟨false,61224⟩⟩, ⟨⟨true,6951⟩,⟨true,6294⟩⟩,
        ⟨⟨false,495⟩,⟨false,1123⟩⟩, ⟨⟨true,402⟩,⟨false,225⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6312910673181⟩,⟨false,6314478968348⟩⟩, [
        ⟨⟨false,6289190459932⟩,⟨false,6290774650527⟩⟩,
        ⟨⟨true,492118270424⟩,⟨true,491650952703⟩⟩,
        ⟨⟨false,47272403984⟩,⟨false,47339787432⟩⟩, ⟨⟨true,4606587894⟩,⟨true,4597639298⟩⟩,
        ⟨⟨false,472324311⟩,⟨false,473471308⟩⟩, ⟨⟨true,49057447⟩,⟨true,48912761⟩⟩,
        ⟨⟨false,5196746⟩,⟨false,5215249⟩⟩, ⟨⟨true,558133⟩,⟨true,555303⟩⟩,
        ⟨⟨false,59998⟩,⟨false,60922⟩⟩, ⟨⟨true,6928⟩,⟨true,6226⟩⟩,
        ⟨⟨false,473⟩,⟨false,1152⟩⟩, ⟨⟨true,418⟩,⟨false,258⟩⟩], [
        ⟨⟨false,6312910673181⟩,⟨false,6314478968348⟩⟩,
        ⟨⟨true,494425394821⟩,⟨true,493958209629⟩⟩,
        ⟨⟨false,47509444676⟩,⟨false,47576948281⟩⟩, ⟨⟨true,4631163139⟩,⟨true,4622188584⟩⟩,
        ⟨⟨false,474932788⟩,⟨false,476083937⟩⟩, ⟨⟨true,49336923⟩,⟨true,49191658⟩⟩,
        ⟨⟨false,5226998⟩,⟨false,5245595⟩⟩, ⟨⟨true,561442⟩,⟨true,558606⟩⟩,
        ⟨⟨false,60361⟩,⟨false,61283⟩⟩, ⟨⟨true,6967⟩,⟨true,6262⟩⟩,
        ⟨⟨false,479⟩,⟨false,1155⟩⟩, ⟨⟨true,418⟩,⟨false,257⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6323115856098⟩,⟨false,6324687414490⟩⟩, [
        ⟨⟨false,6299347265466⟩,⟨false,6300934755288⟩⟩,
        ⟨⟨true,491129645179⟩,⟨true,490661556016⟩⟩,
        ⟨⟨false,47368829646⟩,⟨false,47436336553⟩⟩, ⟨⟨true,4597163624⟩,⟨true,4588198140⟩⟩,
        ⟨⟨false,473247304⟩,⟨false,474396426⟩⟩, ⟨⟨true,48966885⟩,⟨true,48821906⟩⟩,
        ⟨⟨false,5205631⟩,⟨false,5224209⟩⟩, ⟨⟨true,557279⟩,⟨true,554400⟩⟩,
        ⟨⟨false,60060⟩,⟨false,61033⟩⟩, ⟨⟨true,6944⟩,⟨true,6194⟩⟩,
        ⟨⟨false,457⟩,⟨false,1184⟩⟩, ⟨⟨true,434⟩,⟨false,290⟩⟩], [
        ⟨⟨false,6323115856098⟩,⟨false,6324687414490⟩⟩,
        ⟨⟨true,493432041255⟩,⟨true,492964085840⟩⟩,
        ⟨⟨false,47606333419⟩,⟨false,47673960610⟩⟩, ⟨⟨true,4621693424⟩,⟨true,4612701944⟩⟩,
        ⟨⟨false,475860250⟩,⟨false,477013529⟩⟩, ⟨⟨true,49245920⟩,⟨true,49100360⟩⟩,
        ⟨⟨false,5235926⟩,⟨false,5254599⟩⟩, ⟨⟨true,560585⟩,⟨true,557698⟩⟩,
        ⟨⟨false,60424⟩,⟨false,61394⟩⟩, ⟨⟨true,6983⟩,⟨true,6230⟩⟩,
        ⟨⟨false,463⟩,⟨false,1187⟩⟩, ⟨⟨true,434⟩,⟨false,289⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6329740836011⟩,⟨false,6331314803482⟩⟩, [
        ⟨⟨false,6305930141109⟩,⟨false,6307520063609⟩⟩,
        ⟨⟨true,490387196234⟩,⟨true,489918540552⟩⟩,
        ⟨⟨false,47452695479⟩,⟨false,47520301379⟩⟩, ⟨⟨true,4587675719⟩,⟨true,4578694778⟩⟩,
        ⟨⟨false,474322342⟩,⟨false,475473723⟩⟩, ⟨⟨true,48844905⟩,⟨true,48699579⟩⟩,
        ⟨⟨false,5219474⟩,⟨false,5238143⟩⟩, ⟨⟨true,555725⟩,⟨true,552793⟩⟩,
        ⟨⟨false,60216⟩,⟨false,61237⟩⟩, ⟨⟨true,6947⟩,⟨true,6149⟩⟩,
        ⟨⟨false,441⟩,⟨false,1216⟩⟩, ⟨⟨true,450⟩,⟨false,322⟩⟩], [
        ⟨⟨false,6329740836011⟩,⟨false,6331314803482⟩⟩,
        ⟨⟨true,492684828850⟩,⟨true,492216307602⟩⟩,
        ⟨⟨false,47690738988⟩,⟨false,47758465349⟩⟩, ⟨⟨true,4612144264⟩,⟨true,4603137283⟩⟩,
        ⟨⟨false,476942250⟩,⟨false,478097796⟩⟩, ⟨⟨true,49123147⟩,⟨true,48977237⟩⟩,
        ⟨⟨false,5249860⟩,⟨false,5268621⟩⟩, ⟨⟨true,559021⟩,⟨true,556078⟩⟩,
        ⟨⟨false,60580⟩,⟨false,61600⟩⟩, ⟨⟨true,6986⟩,⟨true,6185⟩⟩,
        ⟨⟨false,447⟩,⟨false,1219⟩⟩, ⟨⟨true,450⟩,⟨false,321⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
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
    ⟨true, ⟨⟨false,5381043236736⟩,⟨false,5387526208949⟩⟩, [
        ⟨⟨false,5348042897121⟩,⟨false,5354530423478⟩⟩,
        ⟨⟨true,593541806727⟩,⟨true,592374052507⟩⟩,
        ⟨⟨false,65702431885⟩,⟨false,65882466722⟩⟩, ⟨⟨true,7322699532⟩,⟨true,7297016071⟩⟩,
        ⟨⟨false,811485794⟩,⟨false,814983414⟩⟩, ⟨⟨true,90822856⟩,⟨true,90360945⟩⟩,
        ⟨⟨false,10074792⟩,⟨false,10134508⟩⟩, ⟨⟨true,1132313⟩,⟨true,1124693⟩⟩,
        ⟨⟨false,125695⟩,⟨false,126685⟩⟩, ⟨⟨true,14207⟩,⟨true,14047⟩⟩,
        ⟨⟨false,1549⟩,⟨false,1616⟩⟩, ⟨⟨true,205⟩,⟨true,150⟩⟩], [
        ⟨⟨false,5381043236736⟩,⟨false,5387526208949⟩⟩,
        ⟨⟨true,597209250854⟩,⟨true,596039151416⟩⟩,
        ⟨⟨false,66110023062⟩,⟨false,66290640064⟩⟩, ⟨⟨true,7368187280⟩,⟨true,7342402724⟩⟩,
        ⟨⟨false,816546223⟩,⟨false,820059217⟩⟩, ⟨⟨true,91389965⟩,⟨true,90925874⟩⟩,
        ⟨⟨false,10137937⟩,⟨false,10197949⟩⟩, ⟨⟨true,1139421⟩,⟨true,1131759⟩⟩,
        ⟨⟨false,126489⟩,⟨false,127481⟩⟩, ⟨⟨true,14298⟩,⟨true,14136⟩⟩,
        ⟨⟨false,1559⟩,⟨false,1627⟩⟩, ⟨⟨true,207⟩,⟨true,151⟩⟩, ⟨⟨true,7⟩,⟨false,48⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,8780517261802⟩,⟨false,8790591266409⟩⟩, [
        ⟨⟨false,8731664219958⟩,⟨false,8741748974915⟩⟩,
        ⟨⟨true,920761086691⟩,⟨true,918976355355⟩⟩,
        ⟨⟨false,97284075739⟩,⟨false,97550290337⟩⟩, ⟨⟨true,10392934884⟩,⟨true,10356291733⟩⟩,
        ⟨⟨false,1108351337⟩,⟨false,1113170089⟩⟩, ⟨⟨true,119833394⟩,⟨true,119217576⟩⟩,
        ⟨⟨false,12884496⟩,⟨false,12961745⟩⟩, ⟨⟨true,1408317⟩,⟨true,1398702⟩⟩,
        ⟨⟨false,152447⟩,⟨false,153685⟩⟩, ⟨⟨true,16876⟩,⟨true,16641⟩⟩,
        ⟨⟨false,1779⟩,⟨false,1903⟩⟩, ⟨⟨true,256⟩,⟨true,148⟩⟩], [
        ⟨⟨false,8780517261802⟩,⟨false,8790591266409⟩⟩,
        ⟨⟨true,925964883065⟩,⟨true,924177098147⟩⟩,
        ⟨⟨false,97840683671⟩,⟨false,98107678187⟩⟩, ⟨⟨true,10452939801⟩,⟨true,10416163587⟩⟩,
        ⟨⟨false,1114822177⟩,⟨false,1119660674⟩⟩, ⟨⟨true,120538608⟩,⟨true,119920065⟩⟩,
        ⟨⟨false,12961079⟩,⟨false,13038690⟩⟩, ⟨⟨true,1416748⟩,⟨true,1407084⟩⟩,
        ⟨⟨false,153367⟩,⟨false,154612⟩⟩, ⟨⟨true,16977⟩,⟨true,16741⟩⟩,
        ⟨⟨false,1792⟩,⟨false,1915⟩⟩, ⟨⟨true,258⟩,⟨true,150⟩⟩, ⟨⟨true,23⟩,⟨false,80⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,10909521260316⟩,⟨false,10921528380946⟩⟩, [
        ⟨⟨false,10853457136130⟩,⟨false,10865479931771⟩⟩,
        ⟨⟨true,1095493419865⟩,⟨true,1093389000492⟩⟩,
        ⟨⟨false,111656747004⟩,⟨false,111962788059⟩⟩,
        ⟨⟨true,11584671579⟩,⟨true,11543602403⟩⟩, ⟨⟨false,1206670596⟩,⟨false,1211951824⟩⟩,
        ⟨⟨true,128040813⟩,⟨true,127378456⟩⟩, ⟨⟨false,13563427⟩,⟨false,13645271⟩⟩,
        ⟨⟨true,1465382⟩,⟨true,1455299⟩⟩, ⟨⟨false,157156⟩,⟨false,158480⟩⟩,
        ⟨⟨true,17300⟩,⟨true,17012⟩⟩, ⟨⟨false,1787⟩,⟨false,1960⟩⟩, ⟨⟨true,288⟩,⟨true,132⟩⟩], [
        ⟨⟨false,10909521260316⟩,⟨false,10921528380946⟩⟩,
        ⟨⟨true,1101293082752⟩,⟨true,1099185447112⟩⟩,
        ⟨⟨false,112262684559⟩,⟨false,112569567069⟩⟩,
        ⟨⟨true,11648780257⟩,⟨true,11607568842⟩⟩, ⟨⟨false,1213482089⟩,⟨false,1218784169⟩⟩,
        ⟨⟨true,128774550⟩,⟨true,128109355⟩⟩, ⟨⟨false,13642386⟩,⟨false,13724599⟩⟩,
        ⟨⟨true,1474015⟩,⟨true,1463878⟩⟩, ⟨⟨false,158093⟩,⟨false,159421⟩⟩,
        ⟨⟨true,17401⟩,⟨true,17113⟩⟩, ⟨⟨false,1800⟩,⟨false,1972⟩⟩, ⟨⟨true,290⟩,⟨true,134⟩⟩,
        ⟨⟨true,39⟩,⟨false,112⟩⟩, ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,12231305990630⟩,⟨false,12244317276289⟩⟩, [
        ⟨⟨false,12172190633893⟩,⟨false,12185220781089⟩⟩,
        ⟨⟨true,1185057338874⟩,⟨true,1182789995312⟩⟩,
        ⟨⟨false,117740045032⟩,⟨false,118063771357⟩⟩,
        ⟨⟨true,12001785277⟩,⟨true,11959046594⟩⟩, ⟨⟨false,1235142899⟩,⟨false,1240570988⟩⟩,
        ⟨⟨true,130011262⟩,⟨true,129336490⟩⟩, ⟨⟨false,13698513⟩,⟨false,13781406⟩⟩,
        ⟨⟨true,1474837⟩,⟨true,1464632⟩⟩, ⟨⟨false,157780⟩,⟨false,159160⟩⟩,
        ⟨⟨true,17370⟩,⟨true,17032⟩⟩, ⟨⟨false,1771⟩,⟨false,1992⟩⟩, ⟨⟨true,320⟩,⟨true,116⟩⟩], [
        ⟨⟨false,12231305990630⟩,⟨false,12244317276289⟩⟩,
        ⟨⟨true,1191065393715⟩,⟨true,1188794819685⟩⟩,
        ⟨⟨false,118360263768⟩,⟨false,118684848774⟩⟩,
        ⟨⟨true,12066878412⟩,⟨true,12023995163⟩⟩, ⟨⟨false,1242022160⟩,⟨false,1247471338⟩⟩,
        ⟨⟨true,130749710⟩,⟨true,130072083⟩⟩, ⟨⟨false,13777795⟩,⟨false,13861065⟩⟩,
        ⟨⟨true,1483490⟩,⟨true,1473233⟩⟩, ⟨⟨false,158719⟩,⟨false,160102⟩⟩,
        ⟨⟨true,17471⟩,⟨true,17133⟩⟩, ⟨⟨false,1784⟩,⟨false,2004⟩⟩, ⟨⟨true,322⟩,⟨true,118⟩⟩,
        ⟨⟨true,55⟩,⟨false,144⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,13044818969452⟩,⟨false,13058327709093⟩⟩, [
        ⟨⟨false,12984539005456⟩,⟨false,12998068374430⟩⟩,
        ⟨⟨true,1228439167551⟩,⟨true,1226090035018⟩⟩,
        ⟨⟨false,120062069534⟩,⟨false,120393234061⟩⟩,
        ⟨⟨true,12127611231⟩,⟨true,12084301578⟩⟩, ⟨⟨false,1241937678⟩,⟨false,1247406258⟩⟩,
        ⟨⟨true,130384614⟩,⟨true,129707072⟩⟩, ⟨⟨false,13718816⟩,⟨false,13801921⟩⟩,
        ⟨⟨true,1475992⟩,⟨true,1465729⟩⟩, ⟨⟨false,157817⟩,⟨false,159246⟩⟩,
        ⟨⟨true,17402⟩,⟨true,17016⟩⟩, ⟨⟨false,1755⟩,⟨false,2024⟩⟩, ⟨⟨true,352⟩,⟨true,100⟩⟩], [
        ⟨⟨false,13044818969452⟩,⟨false,13058327709093⟩⟩,
        ⟨⟨true,1234510034105⟩,⟨true,1232157680929⟩⟩,
        ⟨⟨false,120685696207⟩,⟨false,121017723650⟩⟩,
        ⟨⟨true,12192890742⟩,⟨true,12149436021⟩⟩, ⟨⟨false,1248827130⟩,⟨false,1254316840⟩⟩,
        ⟨⟨true,131123627⟩,⟨true,130443225⟩⟩, ⟨⟨false,13798125⟩,⟨false,13881609⟩⟩,
        ⟨⟨true,1484649⟩,⟨true,1474332⟩⟩, ⟨⟨false,158756⟩,⟨false,160188⟩⟩,
        ⟨⟨true,17503⟩,⟨true,17117⟩⟩, ⟨⟨false,1768⟩,⟨false,2036⟩⟩, ⟨⟨true,354⟩,⟨true,102⟩⟩,
        ⟨⟨true,71⟩,⟨false,176⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,13541168645543⟩,⟨false,13554907366421⟩⟩, [
        ⟨⟨false,13480511104205⟩,⟨false,13494271292701⟩⟩,
        ⟨⟨true,1247688179954⟩,⟨true,1245298339122⟩⟩,
        ⟨⟨false,120814641799⟩,⟨false,121148696615⟩⟩,
        ⟨⟨true,12157589589⟩,⟨true,12114112093⟩⟩, ⟨⟨false,1243130682⟩,⟨false,1248608230⟩⟩,
        ⟨⟨true,130433285⟩,⟨true,129755256⟩⟩, ⟨⟨false,13720758⟩,⟨false,13803930⟩⟩,
        ⟨⟨true,1476098⟩,⟨true,1465786⟩⟩, ⟨⟨false,157801⟩,⟨false,159278⟩⟩,
        ⟨⟨true,17434⟩,⟨true,17000⟩⟩, ⟨⟨false,1739⟩,⟨false,2056⟩⟩, ⟨⟨true,384⟩,⟨true,84⟩⟩], [
        ⟨⟨false,13541168645543⟩,⟨false,13554907366421⟩⟩,
        ⟨⟨true,1253773996712⟩,⟨true,1251380941297⟩⟩,
        ⟨⟨false,121438867020⟩,⟨false,121773785631⟩⟩,
        ⟨⟨true,12222893366⟩,⟨true,12179270717⟩⟩, ⟨⟨false,1250021119⟩,⟨false,1255519804⟩⟩,
        ⟨⟨true,131172340⟩,⟨true,130491451⟩⟩, ⟨⟨false,13800070⟩,⟨false,13883620⟩⟩,
        ⟨⟨true,1484755⟩,⟨true,1474389⟩⟩, ⟨⟨false,158740⟩,⟨false,160220⟩⟩,
        ⟨⟨true,17535⟩,⟨true,17101⟩⟩, ⟨⟨false,1752⟩,⟨false,2068⟩⟩, ⟨⟨true,386⟩,⟨true,86⟩⟩,
        ⟨⟨true,87⟩,⟨false,208⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,13841382340369⟩,⟨false,13855215710605⟩⟩, [
        ⟨⟨false,13780634776317⟩,⟨false,13794489930145⟩⟩,
        ⟨⟨true,1254933183952⟩,⟨true,1252523005949⟩⟩,
        ⟨⟨false,120993854349⟩,⟨false,121328883335⟩⟩,
        ⟨⟨true,12162192056⟩,⟨true,12118677187⟩⟩, ⟨⟨false,1243249647⟩,⟨false,1248728544⟩⟩,
        ⟨⟨true,130436512⟩,⟨true,129758398⟩⟩, ⟨⟨false,13720819⟩,⟨false,13804040⟩⟩,
        ⟨⟨true,1476130⟩,⟨true,1465770⟩⟩, ⟨⟨false,157785⟩,⟨false,159310⟩⟩,
        ⟨⟨true,17466⟩,⟨true,16984⟩⟩, ⟨⟨false,1723⟩,⟨false,2088⟩⟩, ⟨⟨true,416⟩,⟨true,68⟩⟩], [
        ⟨⟨false,13841382340369⟩,⟨false,13855215710605⟩⟩,
        ⟨⟨true,1261021292260⟩,⟨true,1258607901125⟩⟩,
        ⟨⟨false,121618139325⟩,⟨false,121954032254⟩⟩,
        ⟨⟨true,12227497430⟩,⟨true,12183837401⟩⟩, ⟨⟨false,1250140129⟩,⟨false,1255640161⟩⟩,
        ⟨⟨true,131175567⟩,⟨true,130494593⟩⟩, ⟨⟨false,13800131⟩,⟨false,13883731⟩⟩,
        ⟨⟨true,1484787⟩,⟨true,1474373⟩⟩, ⟨⟨false,158724⟩,⟨false,160252⟩⟩,
        ⟨⟨true,17567⟩,⟨true,17085⟩⟩, ⟨⟨false,1736⟩,⟨false,2100⟩⟩, ⟨⟨true,418⟩,⟨true,70⟩⟩,
        ⟨⟨true,103⟩,⟨false,240⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,14021390733463⟩,⟨false,14035254214237⟩⟩, [
        ⟨⟨false,13960633634747⟩,⟨false,13974518963899⟩⟩,
        ⟨⟨true,1256623656002⟩,⟨true,1254203080307⟩⟩,
        ⟨⟨false,121012747506⟩,⟨false,121347997786⟩⟩,
        ⟨⟨true,12162429961⟩,⟨true,12118910972⟩⟩, ⟨⟨false,1243252686⟩,⟨false,1248731690⟩⟩,
        ⟨⟨true,130436582⟩,⟨true,129758419⟩⟩, ⟨⟨false,13720803⟩,⟨false,13804072⟩⟩,
        ⟨⟨true,1476162⟩,⟨true,1465754⟩⟩, ⟨⟨false,157769⟩,⟨false,159342⟩⟩,
        ⟨⟨true,17498⟩,⟨true,16968⟩⟩, ⟨⟨false,1707⟩,⟨false,2120⟩⟩, ⟨⟨true,448⟩,⟨true,52⟩⟩], [
        ⟨⟨false,14021390733463⟩,⟨false,14035254214237⟩⟩,
        ⟨⟨true,1262711882247⟩,⟨true,1260288093401⟩⟩,
        ⟨⟨false,121637034028⟩,⟨false,121973148254⟩⟩,
        ⟨⟨true,12227735354⟩,⟨true,12184071208⟩⟩, ⟨⟨false,1250143168⟩,⟨false,1255643308⟩⟩,
        ⟨⟨true,131175637⟩,⟨true,130494614⟩⟩, ⟨⟨false,13800115⟩,⟨false,13883763⟩⟩,
        ⟨⟨true,1484819⟩,⟨true,1474357⟩⟩, ⟨⟨false,158708⟩,⟨false,160284⟩⟩,
        ⟨⟨true,17599⟩,⟨true,17069⟩⟩, ⟨⟨false,1720⟩,⟨false,2132⟩⟩, ⟨⟨true,450⟩,⟨true,54⟩⟩,
        ⟨⟨true,119⟩,⟨false,272⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,14128381035741⟩,⟨false,14142261414210⟩⟩, [
        ⟨⟨false,14067621359832⟩,⟨false,14081523612815⟩⟩,
        ⟨⟨true,1256042411898⟩,⟨true,1253615857442⟩⟩,
        ⟨⟨false,121017839087⟩,⟨false,121353162479⟩⟩,
        ⟨⟨true,12162379799⟩,⟨true,12118859753⟩⟩, ⟨⟨false,1243253198⟩,⟨false,1248732261⟩⟩,
        ⟨⟨true,130436597⟩,⟨true,129758385⟩⟩, ⟨⟨false,13720787⟩,⟨false,13804104⟩⟩,
        ⟨⟨true,1476179⟩,⟨true,1465723⟩⟩, ⟨⟨false,157753⟩,⟨false,159374⟩⟩,
        ⟨⟨true,17515⟩,⟨true,16937⟩⟩, ⟨⟨false,1691⟩,⟨false,2152⟩⟩, ⟨⟨true,465⟩,⟨true,21⟩⟩], [
        ⟨⟨false,14128381035741⟩,⟨false,14142261414210⟩⟩,
        ⟨⟨true,1262130612683⟩,⟨true,1259700845308⟩⟩,
        ⟨⟨false,121642125879⟩,⟨false,121978313219⟩⟩,
        ⟨⟨true,12227685190⟩,⟨true,12184019987⟩⟩, ⟨⟨false,1250143680⟩,⟨false,1255643879⟩⟩,
        ⟨⟨true,131175652⟩,⟨true,130494580⟩⟩, ⟨⟨false,13800099⟩,⟨false,13883795⟩⟩,
        ⟨⟨true,1484836⟩,⟨true,1474326⟩⟩, ⟨⟨false,158692⟩,⟨false,160316⟩⟩,
        ⟨⟨true,17616⟩,⟨true,17038⟩⟩, ⟨⟨false,1704⟩,⟨false,2164⟩⟩, ⟨⟨true,467⟩,⟨true,23⟩⟩,
        ⟨⟨true,135⟩,⟨false,304⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,14191415663005⟩,⟨false,14205315974438⟩⟩, [
        ⟨⟨false,14130642305375⟩,⟨false,14144564559754⟩⟩,
        ⟨⟨true,1254760846211⟩,⟨true,1252330324109⟩⟩,
        ⟨⟨false,121045055415⟩,⟨false,121380529293⟩⟩,
        ⟨⟨true,12161778600⟩,⟨true,12118253611⟩⟩, ⟨⟨false,1243266929⟩,⟨false,1248746176⟩⟩,
        ⟨⟨true,130436297⟩,⟨true,129758034⟩⟩, ⟨⟨false,13720774⟩,⟨false,13804139⟩⟩,
        ⟨⟨true,1476195⟩,⟨true,1465691⟩⟩, ⟨⟨false,157737⟩,⟨false,159406⟩⟩,
        ⟨⟨true,17531⟩,⟨true,16905⟩⟩, ⟨⟨false,1675⟩,⟨false,2184⟩⟩, ⟨⟨true,481⟩,⟨false,11⟩⟩], [
        ⟨⟨false,14191415663005⟩,⟨false,14205315974438⟩⟩,
        ⟨⟨true,1260848744724⟩,⟨true,1258415010496⟩⟩,
        ⟨⟨false,121669349122⟩,⟨false,122005686944⟩⟩,
        ⟨⟨true,12227083829⟩,⟨true,12183413681⟩⟩, ⟨⟨false,1250157412⟩,⟨false,1255657800⟩⟩,
        ⟨⟨true,131175352⟩,⟨true,130494229⟩⟩, ⟨⟨false,13800086⟩,⟨false,13883830⟩⟩,
        ⟨⟨true,1484852⟩,⟨true,1474294⟩⟩, ⟨⟨false,158676⟩,⟨false,160348⟩⟩,
        ⟨⟨true,17632⟩,⟨true,17006⟩⟩, ⟨⟨false,1688⟩,⟨false,2196⟩⟩, ⟨⟨true,483⟩,⟨false,9⟩⟩,
        ⟨⟨true,151⟩,⟨false,336⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,14228231314597⟩,⟨false,14242149262160⟩⟩, [
        ⟨⟨false,14167434582985⟩,⟨false,14181374543078⟩⟩,
        ⟨⟨true,1253461375909⟩,⟨true,1251028103863⟩⟩,
        ⟨⟨false,121091629996⟩,⟨false,121427280194⟩⟩,
        ⟨⟨true,12160085041⟩,⟨true,12116550973⟩⟩, ⟨⟨false,1243329351⟩,⟨false,1248809070⟩⟩,
        ⟨⟨true,130433988⟩,⟨true,129755657⟩⟩, ⟨⟨false,13720840⟩,⟨false,13804253⟩⟩,
        ⟨⟨true,1476211⟩,⟨true,1465659⟩⟩, ⟨⟨false,157721⟩,⟨false,159438⟩⟩,
        ⟨⟨true,17547⟩,⟨true,16873⟩⟩, ⟨⟨false,1659⟩,⟨false,2216⟩⟩, ⟨⟨true,497⟩,⟨false,43⟩⟩], [
        ⟨⟨false,14228231314597⟩,⟨false,14242149262160⟩⟩,
        ⟨⟨true,1259548424559⟩,⟨true,1257111941435⟩⟩,
        ⟨⟨false,121715955039⟩,⟨false,122052469186⟩⟩,
        ⟨⟨true,12225389096⟩,⟨true,12181709869⟩⟩, ⟨⟨false,1250219876⟩,⟨false,1255720739⟩⟩,
        ⟨⟨true,131173041⟩,⟨true,130491850⟩⟩, ⟨⟨false,13800152⟩,⟨false,13883944⟩⟩,
        ⟨⟨true,1484868⟩,⟨true,1474262⟩⟩, ⟨⟨false,158660⟩,⟨false,160380⟩⟩,
        ⟨⟨true,17648⟩,⟨true,16974⟩⟩, ⟨⟨false,1672⟩,⟨false,2228⟩⟩, ⟨⟨true,499⟩,⟨false,41⟩⟩,
        ⟨⟨true,167⟩,⟨false,368⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,14249547246296⟩,⟨false,14263478972222⟩⟩, [
        ⟨⟨false,14188723210691⟩,⟨false,14202677003125⟩⟩,
        ⟨⟨true,1252388794377⟩,⟨true,1249953574052⟩⟩,
        ⟨⟨false,121146063583⟩,⟨false,121481882823⟩⟩,
        ⟨⟨true,12157302262⟩,⟨true,12113756117⟩⟩, ⟨⟨false,1243472626⟩,⟨false,1248953174⟩⟩,
        ⟨⟨true,130426582⟩,⟨true,129748152⟩⟩, ⟨⟨false,13721206⟩,⟨false,13804668⟩⟩,
        ⟨⟨true,1476215⟩,⟨true,1465615⟩⟩, ⟨⟨false,157705⟩,⟨false,159470⟩⟩,
        ⟨⟨true,17563⟩,⟨true,16841⟩⟩, ⟨⟨false,1643⟩,⟨false,2248⟩⟩, ⟨⟨true,513⟩,⟨false,75⟩⟩], [
        ⟨⟨false,14249547246296⟩,⟨false,14263478972222⟩⟩,
        ⟨⟨true,1258474447232⟩,⟨true,1256036016743⟩⟩,
        ⟨⟨false,121770460501⟩,⟨false,122107143727⟩⟩,
        ⟨⟨true,12222602591⟩,⟨true,12178911280⟩⟩, ⟨⟨false,1250363342⟩,⟨false,1255865040⟩⟩,
        ⟨⟨true,131165625⟩,⟨true,130484336⟩⟩, ⟨⟨false,13800518⟩,⟨false,13884359⟩⟩,
        ⟨⟨true,1484872⟩,⟨true,1474218⟩⟩, ⟨⟨false,158644⟩,⟨false,160412⟩⟩,
        ⟨⟨true,17664⟩,⟨true,16942⟩⟩, ⟨⟨false,1656⟩,⟨false,2260⟩⟩, ⟨⟨true,515⟩,⟨false,73⟩⟩,
        ⟨⟨true,183⟩,⟨false,400⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,14261781984296⟩,⟨false,14275723721575⟩⟩, [
        ⟨⟨false,14200931542987⟩,⟨false,14214895382069⟩⟩,
        ⟨⟨true,1251588841531⟩,⟨true,1249152212241⟩⟩,
        ⟨⟨false,121198708124⟩,⟨false,121534674713⟩⟩,
        ⟨⟨true,12153822541⟩,⟨true,12110263044⟩⟩, ⟨⟨false,1243703621⟩,⟨false,1249185321⟩⟩,
        ⟨⟨true,130411202⟩,⟨true,129732637⟩⟩, ⟨⟨false,13722212⟩,⟨false,13805731⟩⟩,
        ⟨⟨true,1476170⟩,⟨true,1465522⟩⟩, ⟨⟨false,157689⟩,⟨false,159502⟩⟩,
        ⟨⟨true,17579⟩,⟨true,16809⟩⟩, ⟨⟨false,1627⟩,⟨false,2280⟩⟩, ⟨⟨true,529⟩,⟨false,107⟩⟩], [
        ⟨⟨false,14261781984296⟩,⟨false,14275723721575⟩⟩,
        ⟨⟨true,1257672748967⟩,⟨true,1255232910100⟩⟩,
        ⟨⟨false,121823220910⟩,⟨false,122160051577⟩⟩,
        ⟨⟨true,12219115144⟩,⟨true,12175410470⟩⟩, ⟨⟨false,1250594858⟩,⟨false,1256097706⟩⟩,
        ⟨⟨true,131150210⟩,⟨true,130468784⟩⟩, ⟨⟨false,13801527⟩,⟨false,13885425⟩⟩,
        ⟨⟨true,1484827⟩,⟨true,1474125⟩⟩, ⟨⟨false,158628⟩,⟨false,160444⟩⟩,
        ⟨⟨true,17680⟩,⟨true,16910⟩⟩, ⟨⟨false,1640⟩,⟨false,2292⟩⟩, ⟨⟨true,531⟩,⟨false,105⟩⟩,
        ⟨⟨true,199⟩,⟨false,432⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,14268743495894⟩,⟨false,14282692157754⟩⟩, [
        ⟨⟨false,14207870291616⟩,⟨false,14221841074857⟩⟩,
        ⟨⟨true,1251028568129⟩,⟨true,1248590924903⟩⟩,
        ⟨⟨false,121244078714⟩,⟨false,121580166348⟩⟩,
        ⟨⟨true,12150137799⟩,⟨true,12106565129⟩⟩, ⟨⟨false,1244003741⟩,⟨false,1249486806⟩⟩,
        ⟨⟨true,130386707⟩,⟨true,129707967⟩⟩, ⟨⟨false,13724197⟩,⟨false,13807775⟩⟩,
        ⟨⟨true,1476030⟩,⟨true,1465331⟩⟩, ⟨⟨false,157678⟩,⟨false,159539⟩⟩,
        ⟨⟨true,17595⟩,⟨true,16777⟩⟩, ⟨⟨false,1611⟩,⟨false,2312⟩⟩, ⟨⟨true,545⟩,⟨false,139⟩⟩], [
        ⟨⟨false,14268743495894⟩,⟨false,14282692157754⟩⟩,
        ⟨⟨true,1257110626816⟩,⟨true,1254669774035⟩⟩,
        ⟨⟨false,121868742082⟩,⟨false,122205693929⟩⟩,
        ⟨⟨true,12215418102⟩,⟨true,12171700230⟩⟩, ⟨⟨false,1250895986⟩,⟨false,1256400200⟩⟩,
        ⟨⟨true,131125633⟩,⟨true,130444030⟩⟩, ⟨⟨false,13803520⟩,⟨false,13887476⟩⟩,
        ⟨⟨true,1484685⟩,⟨true,1473932⟩⟩, ⟨⟨false,158617⟩,⟨false,160481⟩⟩,
        ⟨⟨true,17696⟩,⟨true,16878⟩⟩, ⟨⟨false,1624⟩,⟨false,2324⟩⟩, ⟨⟨true,547⟩,⟨false,137⟩⟩,
        ⟨⟨true,215⟩,⟨false,464⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,14272670225083⟩,⟨false,14286623503436⟩⟩, [
        ⟨⟨false,14211778885682⟩,⟨false,14225754294065⟩⟩,
        ⟨⟨true,1250653171820⟩,⟨true,1248214812980⟩⟩,
        ⟨⟨false,121280208016⟩,⟨false,121616391302⟩⟩,
        ⟨⟨true,12146653454⟩,⟨true,12103068737⟩⟩, ⟨⟨false,1244340466⟩,⟨false,1249824989⟩⟩,
        ⟨⟨true,130354119⟩,⟨true,129675167⟩⟩, ⟨⟨false,13727338⟩,⟨false,13810983⟩⟩,
        ⟨⟨true,1475746⟩,⟨true,1464998⟩⟩, ⟨⟨false,157684⟩,⟨false,159593⟩⟩,
        ⟨⟨true,17611⟩,⟨true,16745⟩⟩, ⟨⟨false,1595⟩,⟨false,2344⟩⟩, ⟨⟨true,561⟩,⟨false,171⟩⟩], [
        ⟨⟨false,14272670225083⟩,⟨false,14286623503436⟩⟩,
        ⟨⟨true,1256733481476⟩,⟨true,1254291912593⟩⟩,
        ⟨⟨false,121905040416⟩,⟨false,122242088099⟩⟩,
        ⟨⟨true,12211917385⟩,⟨true,12168187437⟩⟩, ⟨⟨false,1251234300⟩,⟨false,1256739977⟩⟩,
        ⟨⟨true,131092892⟩,⟨true,130411077⟩⟩, ⟨⟨false,13806676⟩,⟨false,13890698⟩⟩,
        ⟨⟨true,1484400⟩,⟨true,1473596⟩⟩, ⟨⟨false,158623⟩,⟨false,160535⟩⟩,
        ⟨⟨true,17712⟩,⟨true,16846⟩⟩, ⟨⟨false,1608⟩,⟨false,2356⟩⟩, ⟨⟨true,563⟩,⟨false,169⟩⟩,
        ⟨⟨true,231⟩,⟨false,496⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,14274865944641⟩,⟨false,14288822211738⟩⟩, [
        ⟨⟨false,14213960977740⟩,⟨false,14227939376842⟩⟩,
        ⟨⟨true,1250410045155⟩,⟨true,1247971192252⟩⟩,
        ⟨⟨false,121307339131⟩,⟨false,121643595860⟩⟩,
        ⟨⟨true,12143621141⟩,⟨true,12100026040⟩⟩, ⟨⟨false,1244679888⟩,⟨false,1250165850⟩⟩,
        ⟨⟨true,130316087⟩,⟨true,129636902⟩⟩, ⟨⟨false,13731587⟩,⟨false,13815306⟩⟩,
        ⟨⟨true,1475290⟩,⟨true,1464491⟩⟩, ⟨⟨false,157714⟩,⟨false,159672⟩⟩,
        ⟨⟨true,17627⟩,⟨true,16713⟩⟩, ⟨⟨false,1579⟩,⟨false,2376⟩⟩, ⟨⟨true,577⟩,⟨false,203⟩⟩], [
        ⟨⟨false,14274865944641⟩,⟨false,14288822211738⟩⟩,
        ⟨⟨true,1256488831692⟩,⟨true,1254046767927⟩⟩,
        ⟨⟨false,121932342031⟩,⟨false,122269463374⟩⟩,
        ⟨⟨true,12208865954⟩,⟨true,12165125585⟩⟩, ⟨⟨false,1251575870⟩,⟨false,1257082993⟩⟩,
        ⟨⟨true,131054618⟩,⟨true,130372570⟩⟩, ⟨⟨false,13810954⟩,⟨false,13895044⟩⟩,
        ⟨⟨true,1483940⟩,⟨true,1473085⟩⟩, ⟨⟨false,158654⟩,⟨false,160614⟩⟩,
        ⟨⟨true,17728⟩,⟨true,16814⟩⟩, ⟨⟨false,1592⟩,⟨false,2388⟩⟩, ⟨⟨true,579⟩,⟨false,201⟩⟩,
        ⟨⟨true,247⟩,⟨false,528⟩⟩, ⟨⟨true,385⟩,⟨false,383⟩⟩, ⟨⟨true,256⟩,⟨false,512⟩⟩]⟩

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
        (hz : (⟨⟨true,58902408631⟩,⟨true,49085340526⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,58902408631⟩,⟨true,49085340526⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z53B0
