import Discharge.CalEarly.P3Z37D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z37B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z37D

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

private def midA : Iv := ⟨⟨false,22485231591816⟩,⟨false,22487269671845⟩⟩
private def halfA : Iv := ⟨⟨false,4008909546827⟩,⟨false,4008972756992⟩⟩
private def midB : Iv := ⟨⟨false,30633098183530⟩,⟨false,30634148828627⟩⟩
private def halfB : Iv := ⟨⟨false,4137906399789⟩,⟨false,4138957044886⟩⟩
private def midDiff : Iv := ⟨⟨true,8147866591716⟩,⟨true,8146879156778⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4135552258776⟩,⟨true,4135499855067⟩⟩,
    ⟨⟨false,131957813550⟩,⟨false,131958736987⟩⟩, ⟨⟨false,1170851226⟩,⟨false,1170942063⟩⟩,
    ⟨⟨true,13624270⟩,⟨true,13624143⟩⟩, ⟨⟨true,1039340⟩,⟨true,1039248⟩⟩,
    ⟨⟨false,10965⟩,⟨false,10969⟩⟩, ⟨⟨false,1343⟩,⟨false,1346⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4135498416141⟩,⟨false,4135553733615⟩⟩,
    ⟨⟨false,131602183138⟩,⟨false,131638185629⟩⟩, ⟨⟨false,1451796588⟩,⟨false,1452465552⟩⟩,
    ⟨⟨true,12352227⟩,⟨true,12339709⟩⟩, ⟨⟨true,1299608⟩,⟨true,1298348⟩⟩,
    ⟨⟨false,5478⟩,⟨false,5501⟩⟩, ⟨⟨false,1989⟩,⟨false,1997⟩⟩, ⟨⟨false,21⟩,⟨false,26⟩⟩,
    ⟨⟨true,5⟩,⟨true,2⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1788706774689⟩,⟨false,1789292841055⟩⟩, [
        ⟨⟨false,1777493920871⟩,⟨false,1778085287893⟩⟩,
        ⟨⟨true,199272595287⟩,⟨true,199114772317⟩⟩,
        ⟨⟨false,22335529741⟩,⟨false,22363733991⟩⟩, ⟨⟨true,2513262933⟩,⟨true,2508889457⟩⟩,
        ⟨⟨false,282197677⟩,⟨false,282828138⟩⟩, ⟨⟨true,31870722⟩,⟨true,31783746⟩⟩,
        ⟨⟨false,3584493⟩,⟨false,3596163⟩⟩, ⟨⟨true,406324⟩,⟨true,404761⟩⟩,
        ⟨⟨false,45753⟩,⟨false,45982⟩⟩, ⟨⟨true,5231⟩,⟨true,5158⟩⟩,
        ⟨⟨false,563⟩,⟨false,616⟩⟩, ⟨⟨true,91⟩,⟨true,41⟩⟩], [
        ⟨⟨false,1788706774689⟩,⟨false,1789292841055⟩⟩,
        ⟨⟨true,200532124911⟩,⟨true,200374291818⟩⟩,
        ⟨⟨false,22477200529⟩,⟨false,22505475464⟩⟩, ⟨⟨true,2529235320⟩,⟨true,2524845884⟩⟩,
        ⟨⟨false,283997224⟩,⟨false,284630406⟩⟩, ⟨⟨true,32074347⟩,⟨true,31986961⟩⟩,
        ⟨⟨false,3607471⟩,⟨false,3619200⟩⟩, ⟨⟨true,408931⟩,⟨true,407362⟩⟩,
        ⟨⟨false,46047⟩,⟨false,46277⟩⟩, ⟨⟨true,5264⟩,⟨true,5191⟩⟩,
        ⟨⟨false,566⟩,⟨false,621⟩⟩, ⟨⟨true,91⟩,⟨true,42⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3094818928822⟩,⟨false,3095783393379⟩⟩, [
        ⟨⟨false,3077394512832⟩,⟨false,3078368149877⟩⟩,
        ⟨⟨true,326123189629⟩,⟨true,325861181859⟩⟩,
        ⟨⟨false,34716564160⟩,⟨false,34761646944⟩⟩, ⟨⟨true,3727204760⟩,⟨true,3720507388⟩⟩,
        ⟨⟨false,400980071⟩,⟨false,401905890⟩⟩, ⟨⟨true,43572078⟩,⟨true,43449266⟩⟩,
        ⟨⟨false,4732133⟩,⟨false,4748039⟩⟩, ⟨⟨true,519925⟩,⟨true,517843⟩⟩,
        ⟨⟨false,56897⟩,⟨false,57218⟩⟩, ⟨⟨true,6366⟩,⟨true,6237⟩⟩,
        ⟨⟨false,647⟩,⟨false,752⟩⟩, ⟨⟨true,127⟩,⟨true,28⟩⟩], [
        ⟨⟨false,3094818928822⟩,⟨false,3095783393379⟩⟩,
        ⟨⟨true,327990551159⟩,⟨true,327728574454⟩⟩,
        ⟨⟨false,34917828974⟩,⟨false,34963012295⟩⟩, ⟨⟨true,3749036222⟩,⟨true,3742316547⟩⟩,
        ⟨⟨false,403355413⟩,⟨false,404284919⟩⟩, ⟨⟨true,43832571⟩,⟨true,43709228⟩⟩,
        ⟨⟨false,4760713⟩,⟨false,4776694⟩⟩, ⟨⟨true,523085⟩,⟨true,520999⟩⟩,
        ⟨⟨false,57246⟩,⟨false,57571⟩⟩, ⟨⟨true,6405⟩,⟨true,6276⟩⟩,
        ⟨⟨false,652⟩,⟨false,757⟩⟩, ⟨⟨true,127⟩,⟨true,29⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,4040654793103⟩,⟨false,4041857443192⟩⟩, [
        ⟨⟨false,4019972183050⟩,⟨false,4021186655596⟩⟩,
        ⟨⟨true,404350104069⟩,⟨true,404019635301⟩⟩,
        ⟨⟨false,41214042911⟩,⟨false,41268965978⟩⟩, ⟨⟨true,4269893533⟩,⟨true,4262020335⟩⟩,
        ⟨⟨false,446222896⟩,⟨false,447277538⟩⟩, ⟨⟨true,47374707⟩,⟨true,47238447⟩⟩,
        ⟨⟨false,5050227⟩,⟨false,5067519⟩⟩, ⟨⟨true,546840⟩,⟨true,544596⟩⟩,
        ⟨⟨false,59133⟩,⟨false,59513⟩⟩, ⟨⟨true,6582⟩,⟨true,6402⟩⟩,
        ⟨⟨false,638⟩,⟨false,793⟩⟩, ⟨⟨true,159⟩,⟨true,12⟩⟩], [
        ⟨⟨false,4040654793103⟩,⟨false,4041857443192⟩⟩,
        ⟨⟨true,406488969972⟩,⟨true,406158574226⟩⟩,
        ⟨⟨false,41437995296⟩,⟨false,41493030748⟩⟩, ⟨⟨true,4293627460⟩,⟨true,4285729646⟩⟩,
        ⟨⟨false,448757760⟩,⟨false,449816398⟩⟩, ⟨⟨true,47648659⟩,⟨true,47511831⟩⟩,
        ⟨⟨false,5079939⟩,⟨false,5097307⟩⟩, ⟨⟨true,550098⟩,⟨true,547847⟩⟩,
        ⟨⟨false,59488⟩,⟨false,59873⟩⟩, ⟨⟨true,6622⟩,⟨true,6443⟩⟩,
        ⟨⟨false,643⟩,⟨false,798⟩⟩, ⟨⟨true,159⟩,⟨true,13⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4719928917821⟩,⟨false,4721276921923⟩⟩, [
        ⟨⟨false,4697657083945⟩,⟨false,4699018608213⟩⟩,
        ⟨⟨true,450657771646⟩,⟨true,450282391656⟩⟩,
        ⟨⟨false,44384245789⟩,⟨false,44444718443⟩⟩, ⟨⟨true,4488504766⟩,⟨true,4480074082⟩⟩,
        ⟨⟨false,461275906⟩,⟨false,462381595⟩⟩, ⟨⟨true,48422009⟩,⟨true,48281288⟩⟩,
        ⟨⟨false,5122708⟩,⟨false,5140404⟩⟩, ⟨⟨true,551947⟩,⟨true,549630⟩⟩,
        ⟨⟨false,59462⟩,⟨false,59892⟩⟩, ⟨⟨true,6631⟩,⟨true,6403⟩⟩,
        ⟨⟨false,622⟩,⟨false,825⟩⟩, ⟨⟨true,191⟩,⟨false,4⟩⟩], [
        ⟨⟨false,4719928917821⟩,⟨false,4721276921923⟩⟩,
        ⟨⟨true,452905920374⟩,⟨true,452530641590⟩⟩,
        ⟨⟨false,44615744344⟩,⟨false,44676333746⟩⟩, ⟨⟨true,4512762231⟩,⟨true,4504306187⟩⟩,
        ⟨⟨false,463847114⟩,⟨false,464956878⟩⟩, ⟨⟨true,48698505⟩,⟨true,48557205⟩⟩,
        ⟨⟨false,5152597⟩,⟨false,5170369⟩⟩, ⟨⟨true,555218⟩,⟨true,552894⟩⟩,
        ⟨⟨false,59818⟩,⟨false,60254⟩⟩, ⟨⟨true,6671⟩,⟨true,6444⟩⟩,
        ⟨⟨false,627⟩,⟨false,830⟩⟩, ⟨⟨true,191⟩,⟨false,3⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5203731689289⟩,⟨false,5205164934575⟩⟩, [
        ⟨⟨false,5180761268393⟩,⟨false,5182209038373⟩⟩,
        ⟨⟨true,476554096263⟩,⟨true,476149232406⟩⟩,
        ⟨⟨false,45777891100⟩,⟨false,45841347671⟩⟩, ⟨⟨true,4564287702⟩,⟨true,4555616570⟩⟩,
        ⟨⟨false,465394674⟩,⟨false,466517960⟩⟩, ⟨⟨true,48649072⟩,⟨true,48507099⟩⟩,
        ⟨⟨false,5135139⟩,⟨false,5152950⟩⟩, ⟨⟨true,552664⟩,⟨true,550295⟩⟩,
        ⟨⟨false,59476⟩,⟨false,59955⟩⟩, ⟨⟨true,6663⟩,⟨true,6387⟩⟩,
        ⟨⟨false,606⟩,⟨false,857⟩⟩, ⟨⟨true,223⟩,⟨false,20⟩⟩], [
        ⟨⟨false,5203731689289⟩,⟨false,5205164934575⟩⟩,
        ⟨⟨true,478840097338⟩,⟨true,478435349272⟩⟩,
        ⟨⟨false,46011454268⟩,⟨false,46075029043⟩⟩, ⟨⟨true,4588658572⟩,⟨true,4579961876⟩⟩,
        ⟨⟨false,467972119⟩,⟨false,469099504⟩⟩, ⟨⟨true,48925914⟩,⟨true,48783364⟩⟩,
        ⟨⟨false,5165046⟩,⟨false,5182936⟩⟩, ⟨⟨true,555937⟩,⟨true,553561⟩⟩,
        ⟨⟨false,59832⟩,⟨false,60317⟩⟩, ⟨⟨true,6703⟩,⟨true,6428⟩⟩,
        ⟨⟨false,611⟩,⟨false,862⟩⟩, ⟨⟨true,223⟩,⟨false,19⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5545463665490⟩,⟨false,5546944220942⟩⟩, [
        ⟨⟨false,5522233024271⟩,⟨false,5523728636335⟩⟩,
        ⟨⟨true,489806115056⟩,⟨true,489381818338⟩⟩,
        ⟨⟨false,46296849527⟩,⟨false,46361792841⟩⟩, ⟨⟨true,4584962521⟩,⟨true,4576202247⟩⟩,
        ⟨⟨false,466220018⟩,⟨false,467348175⟩⟩, ⟨⟨true,48682758⟩,⟨true,48540508⟩⟩,
        ⟨⟨false,5136484⟩,⟨false,5154350⟩⟩, ⟨⟨true,552744⟩,⟨true,550326⟩⟩,
        ⟨⟨false,59460⟩,⟨false,59987⟩⟩, ⟨⟨true,6695⟩,⟨true,6371⟩⟩,
        ⟨⟨false,590⟩,⟨false,889⟩⟩, ⟨⟨true,255⟩,⟨false,36⟩⟩], [
        ⟨⟨false,5545463665490⟩,⟨false,5546944220942⟩⟩,
        ⟨⟨true,492102432616⟩,⟨true,491678257321⟩⟩,
        ⟨⟨false,46530826542⟩,⟨false,46595888485⟩⟩, ⟨⟨true,4609350195⟩,⟨true,4600564310⟩⟩,
        ⟨⟨false,468798145⟩,⟨false,469930408⟩⟩, ⟨⟨true,48959631⟩,⟨true,48816800⟩⟩,
        ⟨⟨false,5166391⟩,⟨false,5184338⟩⟩, ⟨⟨true,556017⟩,⟨true,553592⟩⟩,
        ⟨⟨false,59816⟩,⟨false,60349⟩⟩, ⟨⟨true,6735⟩,⟨true,6412⟩⟩,
        ⟨⟨false,595⟩,⟨false,894⟩⟩, ⟨⟨true,255⟩,⟨false,35⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5784848629930⟩,⟨false,5786353301381⟩⟩, [
        ⟨⟨false,5761547214013⟩,⟨false,5763067172996⟩⟩,
        ⟨⟨true,495536770933⟩,⟨true,495099571688⟩⟩,
        ⟨⟨false,46437824893⟩,⟨false,46503407817⟩⟩, ⟨⟨true,4588561757⟩,⟨true,4579776640⟩⟩,
        ⟨⟨false,466312850⟩,⟨false,467441921⟩⟩, ⟨⟨true,48685270⟩,⟨true,48542950⟩⟩,
        ⟨⟨false,5136526⟩,⟨false,5154441⟩⟩, ⟨⟨true,552776⟩,⟨true,550310⟩⟩,
        ⟨⟨false,59444⟩,⟨false,60019⟩⟩, ⟨⟨true,6727⟩,⟨true,6355⟩⟩,
        ⟨⟨false,574⟩,⟨false,921⟩⟩, ⟨⟨true,287⟩,⟨false,52⟩⟩], [
        ⟨⟨false,5784848629930⟩,⟨false,5786353301381⟩⟩,
        ⟨⟨true,497834881573⟩,⟨true,497397805009⟩⟩,
        ⟨⟨false,46671848514⟩,⟨false,46737550159⟩⟩, ⟨⟨true,4612950673⟩,⟨true,4604139940⟩⟩,
        ⟨⟨false,468891009⟩,⟨false,470024186⟩⟩, ⟨⟨true,48962145⟩,⟨true,48819242⟩⟩,
        ⟨⟨false,5166433⟩,⟨false,5184429⟩⟩, ⟨⟨true,556049⟩,⟨true,553576⟩⟩,
        ⟨⟨false,59800⟩,⟨false,60381⟩⟩, ⟨⟨true,6767⟩,⟨true,6396⟩⟩,
        ⟨⟨false,579⟩,⟨false,926⟩⟩, ⟨⟨true,287⟩,⟨false,51⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,5951152403861⟩,⟨false,5952667566989⟩⟩, [
        ⟨⟨false,5927842702345⟩,⟨false,5929373207165⟩⟩,
        ⟨⟨true,497036321462⟩,⟨true,496590466203⟩⟩,
        ⟨⟨false,46454251208⟩,⟨false,46520014317⟩⟩, ⟨⟨true,4588765453⟩,⟨true,4579977025⟩⟩,
        ⟨⟨false,466315423⟩,⟨false,467444587⟩⟩, ⟨⟨true,48685333⟩,⟨true,48542964⟩⟩,
        ⟨⟨false,5136510⟩,⟨false,5154473⟩⟩, ⟨⟨true,552808⟩,⟨true,550294⟩⟩,
        ⟨⟨false,59428⟩,⟨false,60051⟩⟩, ⟨⟨true,6759⟩,⟨true,6339⟩⟩,
        ⟨⟨false,558⟩,⟨false,953⟩⟩, ⟨⟨true,319⟩,⟨false,68⟩⟩], [
        ⟨⟨false,5951152403861⟩,⟨false,5952667566989⟩⟩,
        ⟨⟨true,499334533133⟩,⟨true,498888800537⟩⟩,
        ⟨⟨false,46688276135⟩,⟨false,46754157971⟩⟩, ⟨⟨true,4613154388⟩,⟨true,4604340342⟩⟩,
        ⟨⟨false,468893582⟩,⟨false,470026853⟩⟩, ⟨⟨true,48962208⟩,⟨true,48819256⟩⟩,
        ⟨⟨false,5166417⟩,⟨false,5184461⟩⟩, ⟨⟨true,556081⟩,⟨true,553560⟩⟩,
        ⟨⟨false,59784⟩,⟨false,60413⟩⟩, ⟨⟨true,6799⟩,⟨true,6380⟩⟩,
        ⟨⟨false,563⟩,⟨false,958⟩⟩, ⟨⟨true,319⟩,⟨false,67⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,6065728293235⟩,⟨false,6067250642806⟩⟩, [
        ⟨⟨false,6042415445825⟩,⟨false,6043953164789⟩⟩,
        ⟨⟨true,496351485051⟩,⟨true,495899736831⟩⟩,
        ⟨⟨false,46460475280⟩,⟨false,46526318105⟩⟩, ⟨⟨true,4588701601⟩,⟨true,4579911957⟩⟩,
        ⟨⟨false,466316107⟩,⟨false,467445331⟩⟩, ⟨⟨true,48685346⟩,⟨true,48542929⟩⟩,
        ⟨⟨false,5136494⟩,⟨false,5154505⟩⟩, ⟨⟨true,552825⟩,⟨true,550263⟩⟩,
        ⟨⟨false,59412⟩,⟨false,60083⟩⟩, ⟨⟨true,6776⟩,⟨true,6308⟩⟩,
        ⟨⟨false,542⟩,⟨false,985⟩⟩, ⟨⟨true,336⟩,⟨false,99⟩⟩], [
        ⟨⟨false,6065728293235⟩,⟨false,6067250642806⟩⟩,
        ⟨⟨true,498649664350⟩,⟨true,498198039074⟩⟩,
        ⟨⟨false,46694500561⟩,⟨false,46760462116⟩⟩, ⟨⟨true,4613090531⟩,⟨true,4604275270⟩⟩,
        ⟨⟨false,468894267⟩,⟨false,470027597⟩⟩, ⟨⟨true,48962221⟩,⟨true,48819221⟩⟩,
        ⟨⟨false,5166401⟩,⟨false,5184493⟩⟩, ⟨⟨true,556098⟩,⟨true,553529⟩⟩,
        ⟨⟨false,59768⟩,⟨false,60445⟩⟩, ⟨⟨true,6816⟩,⟨true,6349⟩⟩,
        ⟨⟨false,547⟩,⟨false,990⟩⟩, ⟨⟨true,336⟩,⟨false,98⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6144011600145⟩,⟨false,6145542147635⟩⟩, [
        ⟨⟨false,6120680613530⟩,⟨false,6122226608221⟩⟩,
        ⟨⟨true,494704924514⟩,⟨true,494249099406⟩⟩,
        ⟨⟨false,46496589632⟩,⟨false,46562595241⟩⟩, ⟨⟨true,4587879220⟩,⟨true,4579083876⟩⟩,
        ⟨⟨false,466335446⟩,⟨false,467464878⟩⟩, ⟨⟨true,48684902⟩,⟨true,48542433⟩⟩,
        ⟨⟨false,5136484⟩,⟨false,5154543⟩⟩, ⟨⟨true,552841⟩,⟨true,550231⟩⟩,
        ⟨⟨false,59396⟩,⟨false,60115⟩⟩, ⟨⟨true,6792⟩,⟨true,6276⟩⟩,
        ⟨⟨false,526⟩,⟨false,1017⟩⟩, ⟨⟨true,352⟩,⟨false,131⟩⟩], [
        ⟨⟨false,6144011600145⟩,⟨false,6145542147635⟩⟩,
        ⟨⟨true,497002690622⟩,⟨true,496546989496⟩⟩,
        ⟨⟨false,46730624638⟩,⟨false,46796748977⟩⟩, ⟨⟨true,4612267913⟩,⟨true,4603446952⟩⟩,
        ⟨⟨false,468913615⟩,⟨false,470047151⟩⟩, ⟨⟨true,48961777⟩,⟨true,48818725⟩⟩,
        ⟨⟨false,5166391⟩,⟨false,5184531⟩⟩, ⟨⟨true,556114⟩,⟨true,553497⟩⟩,
        ⟨⟨false,59752⟩,⟨false,60477⟩⟩, ⟨⟨true,6832⟩,⟨true,6317⟩⟩,
        ⟨⟨false,531⟩,⟨false,1022⟩⟩, ⟨⟨true,352⟩,⟨false,130⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6197055935769⟩,⟨false,6198594282384⟩⟩, [
        ⟨⟨false,6173689674534⟩,⟨false,6175243558945⟩⟩,
        ⟨⟨true,492787851022⟩,⟨true,492329167898⟩⟩,
        ⟨⟨false,46566925727⟩,⟨false,46633126966⟩⟩, ⟨⟨true,4585262282⟩,⟨true,4576456258⟩⟩,
        ⟨⟨false,466434100⟩,⟨false,467564117⟩⟩, ⟨⟨true,48681158⟩,⟨true,48538615⟩⟩,
        ⟨⟨false,5136605⟩,⟨false,5154713⟩⟩, ⟨⟨true,552857⟩,⟨true,550199⟩⟩,
        ⟨⟨false,59380⟩,⟨false,60147⟩⟩, ⟨⟨true,6808⟩,⟨true,6244⟩⟩,
        ⟨⟨false,510⟩,⟨false,1049⟩⟩, ⟨⟨true,368⟩,⟨false,163⟩⟩], [
        ⟨⟨false,6197055935769⟩,⟨false,6198594282384⟩⟩,
        ⟨⟨true,495084304689⟩,⟨true,494625747209⟩⟩,
        ⟨⟨false,46801010227⟩,⟨false,46867330188⟩⟩, ⟨⟨true,4609649086⟩,⟨true,4600817442⟩⟩,
        ⟨⟨false,469012341⟩,⟨false,470146464⟩⟩, ⟨⟨true,48958030⟩,⟨true,48814906⟩⟩,
        ⟨⟨false,5166512⟩,⟨false,5184701⟩⟩, ⟨⟨true,556130⟩,⟨true,553465⟩⟩,
        ⟨⟨false,59736⟩,⟨false,60509⟩⟩, ⟨⟨true,6848⟩,⟨true,6285⟩⟩,
        ⟨⟨false,515⟩,⟨false,1054⟩⟩, ⟨⟨true,368⟩,⟨false,162⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6232701278055⟩,⟨false,6234246384802⟩⟩, [
        ⟨⟨false,6209287609399⟩,⟨false,6210848337665⟩⟩,
        ⟨⟨true,490959647920⟩,⟨true,490498938337⟩⟩,
        ⟨⟨false,46661494819⟩,⟨false,46727890565⟩⟩, ⟨⟨true,4580335216⟩,⟨true,4571514660⟩⟩,
        ⟨⟨false,466692588⟩,⟨false,467823636⟩⟩, ⟨⟨true,48667525⟩,⟨true,48524869⟩⟩,
        ⟨⟨false,5137306⟩,⟨false,5155469⟩⟩, ⟨⟨true,552842⟩,⟨true,550136⟩⟩,
        ⟨⟨false,59364⟩,⟨false,60179⟩⟩, ⟨⟨true,6824⟩,⟨true,6212⟩⟩,
        ⟨⟨false,494⟩,⟨false,1081⟩⟩, ⟨⟨true,384⟩,⟨false,195⟩⟩], [
        ⟨⟨false,6232701278055⟩,⟨false,6234246384802⟩⟩,
        ⟨⟨true,493253631756⟩,⟨true,492793049728⟩⟩,
        ⟨⟨false,46895708907⟩,⟨false,46962223385⟩⟩, ⟨⟨true,4604715175⟩,⟨true,4595868991⟩⟩,
        ⟨⟨false,469271192⟩,⟨false,470406351⟩⟩, ⟨⟨true,48944377⟩,⟨true,48801142⟩⟩,
        ⟨⟨false,5167213⟩,⟨false,5185457⟩⟩, ⟨⟨true,556115⟩,⟨true,553402⟩⟩,
        ⟨⟨false,59720⟩,⟨false,60541⟩⟩, ⟨⟨true,6864⟩,⟨true,6253⟩⟩,
        ⟨⟨false,499⟩,⟨false,1086⟩⟩, ⟨⟨true,384⟩,⟨false,194⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6256456576322⟩,⟨false,6258007208066⟩⟩, [
        ⟨⟨false,6232989955169⟩,⟨false,6234556276977⟩⟩,
        ⟨⟨true,489380752366⟩,⟨true,488918593604⟩⟩,
        ⟨⟨false,46767123316⟩,⟨false,46833694984⟩⟩, ⟨⟨true,4573237976⟩,⟨true,4564400531⟩⟩,
        ⟨⟨false,467171486⟩,⟨false,468304040⟩⟩, ⟨⟨true,48635095⟩,⟨true,48492269⟩⟩,
        ⟨⟨false,5139489⟩,⟨false,5157711⟩⟩, ⟨⟨true,552715⟩,⟨true,549961⟩⟩,
        ⟨⟨false,59350⟩,⟨false,60213⟩⟩, ⟨⟨true,6840⟩,⟨true,6180⟩⟩,
        ⟨⟨false,478⟩,⟨false,1113⟩⟩, ⟨⟨true,400⟩,⟨false,227⟩⟩], [
        ⟨⟨false,6256456576322⟩,⟨false,6258007208066⟩⟩,
        ⟨⟨true,491671178388⟩,⟨true,491209148997⟩⟩,
        ⟨⟨false,47001577488⟩,⟨false,47068267928⟩⟩, ⟨⟨true,4597601668⟩,⟨true,4588738579⟩⟩,
        ⟨⟨false,469751198⟩,⟨false,470887865⟩⟩, ⟨⟨true,48911871⟩,⟨true,48768469⟩⟩,
        ⟨⟨false,5169404⟩,⟨false,5187705⟩⟩, ⟨⟨true,555988⟩,⟨true,553226⟩⟩,
        ⟨⟨false,59706⟩,⟨false,60575⟩⟩, ⟨⟨true,6880⟩,⟨true,6221⟩⟩,
        ⟨⟨false,483⟩,⟨false,1118⟩⟩, ⟨⟨true,400⟩,⟨false,226⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6272157026620⟩,⟨false,6273711988863⟩⟩, [
        ⟨⟨false,6248637580286⟩,⟨false,6250208284160⟩⟩,
        ⟨⟨true,488098689597⟩,⟨true,487635479431⟩⟩,
        ⟨⟨false,46872467044⟩,⟨false,46939189287⟩⟩, ⟨⟨true,4564557099⟩,⟨true,4555702073⟩⟩,
        ⟨⟨false,467888890⟩,⟨false,469023332⟩⟩, ⟨⟨true,48575659⟩,⟨true,48432598⟩⟩,
        ⟨⟨false,5144406⟩,⟨false,5162693⟩⟩, ⟨⟨true,552327⟩,⟨true,549524⟩⟩,
        ⟨⟨false,59361⟩,⟨false,60272⟩⟩, ⟨⟨true,6856⟩,⟨true,6148⟩⟩,
        ⟨⟨false,462⟩,⟨false,1145⟩⟩, ⟨⟨true,416⟩,⟨false,259⟩⟩], [
        ⟨⟨false,6272157026620⟩,⟨false,6273711988863⟩⟩,
        ⟨⟨true,490384762492⟩,⟨true,489921683380⟩⟩,
        ⟨⟨false,47107280969⟩,⟨false,47174122065⟩⟩, ⟨⟨true,4588890972⟩,⟨true,4580010284⟩⟩,
        ⟨⟨false,470471079⟩,⟨false,471609639⟩⟩, ⟨⟨true,48852228⟩,⟨true,48708592⟩⟩,
        ⟨⟨false,5174339⟩,⟨false,5192707⟩⟩, ⟨⟨true,555599⟩,⟨true,552786⟩⟩,
        ⟨⟨false,59717⟩,⟨false,60634⟩⟩, ⟨⟨true,6896⟩,⟨true,6189⟩⟩,
        ⟨⟨false,467⟩,⟨false,1150⟩⟩, ⟨⟨true,416⟩,⟨false,258⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6282448028335⟩,⟨false,6284006277230⟩⟩, [
        ⟨⟨false,6258879818568⟩,⟨false,6260453845300⟩⟩,
        ⟨⟨true,487101960437⟩,⟨true,486637973667⟩⟩,
        ⟨⟨false,46969662449⟩,⟨false,47036508956⟩⟩, ⟨⟨true,4555059618⟩,⟨true,4546187601⟩⟩,
        ⟨⟨false,468818852⟩,⟨false,469955432⟩⟩, ⟨⟨true,48484434⟩,⟨true,48341074⟩⟩,
        ⟨⟨false,5153353⟩,⟨false,5171717⟩⟩, ⟨⟨true,551468⟩,⟨true,548611⟩⟩,
        ⟨⟨false,59424⟩,⟨false,60383⟩⟩, ⟨⟨true,6872⟩,⟨true,6116⟩⟩,
        ⟨⟨false,446⟩,⟨false,1177⟩⟩, ⟨⟨true,432⟩,⟨false,291⟩⟩], [
        ⟨⟨false,6282448028335⟩,⟨false,6284006277230⟩⟩,
        ⟨⟨true,489383268293⟩,⟨true,488919413803⟩⟩,
        ⟨⟨false,47204942945⟩,⟨false,47271908443⟩⟩, ⟨⟨true,4579347713⟩,⟨true,4570449995⟩⟩,
        ⟨⟨false,471405545⟩,⟨false,472546248⟩⟩, ⟨⟨true,48760559⟩,⟨true,48616625⟩⟩,
        ⟨⟨false,5183330⟩,⟨false,5201775⟩⟩, ⟨⟨true,554733⟩,⟨true,551869⟩⟩,
        ⟨⟨false,59780⟩,⟨false,60745⟩⟩, ⟨⟨true,6912⟩,⟨true,6157⟩⟩,
        ⟨⟨false,451⟩,⟨false,1182⟩⟩, ⟨⟨true,432⟩,⟨false,290⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6289137581554⟩,⟨false,6290698260325⟩⟩, [
        ⟨⟨false,6265526876093⟩,⟨false,6267103356457⟩⟩,
        ⟨⟨true,486352439836⟩,⟨true,485887881955⟩⟩,
        ⟨⟨false,47054308195⟩,⟨false,47121254488⟩⟩, ⟨⟨true,4545485616⟩,⟨true,4536598025⟩⟩,
        ⟨⟨false,469903404⟩,⟨false,471042259⟩⟩, ⟨⟨true,48361401⟩,⟨true,48217692⟩⟩,
        ⟨⟨false,5167312⟩,⟨false,5185764⟩⟩, ⟨⟨true,549900⟩,⟨true,546990⟩⟩,
        ⟨⟨false,59581⟩,⟨false,60589⟩⟩, ⟨⟨true,6875⟩,⟨true,6071⟩⟩,
        ⟨⟨false,430⟩,⟨false,1209⟩⟩, ⟨⟨true,448⟩,⟨false,323⟩⟩], [
        ⟨⟨false,6289137581554⟩,⟨false,6290698260325⟩⟩,
        ⟨⟨true,488628941020⟩,⟨true,488164516107⟩⟩,
        ⟨⟨false,47290133201⟩,⟨false,47357198666⟩⟩, ⟨⟨true,4569711931⟩,⟨true,4560798594⟩⟩,
        ⟨⟨false,472497118⟩,⟨false,473640101⟩⟩, ⟨⟨true,48636728⟩,⟨true,48492441⟩⟩,
        ⟨⟨false,5197381⟩,⟨false,5215913⟩⟩, ⟨⟨true,553156⟩,⟨true,550238⟩⟩,
        ⟨⟨false,59939⟩,⟨false,60954⟩⟩, ⟨⟨true,6915⟩,⟨true,6112⟩⟩,
        ⟨⟨false,435⟩,⟨false,1214⟩⟩, ⟨⟨true,448⟩,⟨false,322⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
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
    ⟨true, ⟨⟨false,5510124113440⟩,⟨false,5516770347776⟩⟩, [
        ⟨⟨false,5475736505411⟩,⟨false,5482388347977⟩⟩,
        ⟨⟨true,613064341710⟩,⟨true,611848711589⟩⟩,
        ⟨⟨false,68458831703⟩,⟨false,68648422766⟩⟩, ⟨⟨true,7697284102⟩,⟨true,7669958180⟩⟩,
        ⟨⟨false,860454471⟩,⟨false,864211958⟩⟩, ⟨⟨true,97156405⟩,⟨true,96655515⟩⟩,
        ⟨⟨false,10871274⟩,⟨false,10936626⟩⟩, ⟨⟨true,1232683⟩,⟨true,1224267⟩⟩,
        ⟨⟨false,138026⟩,⟨false,139126⟩⟩, ⟨⟨true,15736⟩,⟨true,15565⟩⟩,
        ⟨⟨false,1736⟩,⟨false,1803⟩⟩, ⟨⟨true,227⟩,⟨true,173⟩⟩], [
        ⟨⟨false,5510124113440⟩,⟨false,5516770347776⟩⟩,
        ⟨⟨true,616919496632⟩,⟨true,615701444975⟩⟩,
        ⟨⟨false,68891054185⟩,⟨false,69081263617⟩⟩, ⟨⟨true,7745945312⟩,⟨true,7718510463⟩⟩,
        ⟨⟨false,865915415⟩,⟨false,869689648⟩⟩, ⟨⟨true,97773800⟩,⟨true,97270511⟩⟩,
        ⟨⟨false,10940620⟩,⟨false,11006300⟩⟩, ⟨⟨true,1240559⟩,⟨true,1232092⟩⟩,
        ⟨⟨false,138911⟩,⟨false,140013⟩⟩, ⟨⟨true,15840⟩,⟨true,15664⟩⟩,
        ⟨⟨false,1745⟩,⟨false,1814⟩⟩, ⟨⟨true,229⟩,⟨true,174⟩⟩, ⟨⟨true,5⟩,⟨false,50⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,8981842911489⟩,⟨false,8992161300855⟩⟩, [
        ⟨⟨false,8930978930899⟩,⟨false,8941309857318⟩⟩,
        ⟨⟨true,950164075378⟩,⟨true,948306856239⟩⟩,
        ⟨⟨false,101280534459⟩,⟨false,101560802881⟩⟩,
        ⟨⟨true,10916378992⟩,⟨true,10877402157⟩⟩, ⟨⟨false,1174443050⟩,⟨false,1179618613⟩⟩,
        ⟨⟨true,128113368⟩,⟨true,127445731⟩⟩, ⟨⟨false,13895681⟩,⟨false,13980202⟩⟩,
        ⟨⟨true,1532428⟩,⟨true,1521818⟩⟩, ⟨⟨false,167334⟩,⟨false,168706⟩⟩,
        ⟨⟨true,18680⟩,⟨true,18434⟩⟩, ⟨⟨false,1995⟩,⟨false,2119⟩⟩, ⟨⟨true,282⟩,⟨true,174⟩⟩], [
        ⟨⟨false,8981842911489⟩,⟨false,8992161300855⟩⟩,
        ⟨⟨true,955630088581⟩,⟨true,953769727055⟩⟩,
        ⟨⟨false,101870380505⟩,⟨false,102151476865⟩⟩,
        ⟨⟨true,10980531545⟩,⟨true,10941411385⟩⟩, ⟨⟨false,1181422293⟩,⟨false,1186619362⟩⟩,
        ⟨⟨true,128880753⟩,⟨true,128210116⟩⟩, ⟨⟨false,13979750⟩,⟨false,14064672⟩⟩,
        ⟨⟨true,1541767⟩,⟨true,1531098⟩⟩, ⟨⟨false,168361⟩,⟨false,169740⟩⟩,
        ⟨⟨true,18799⟩,⟨true,18547⟩⟩, ⟨⟨false,2006⟩,⟨false,2133⟩⟩, ⟨⟨true,284⟩,⟨true,175⟩⟩,
        ⟨⟨true,21⟩,⟨false,82⟩⟩, ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,11149971974319⟩,⟨false,11162261963510⟩⟩, [
        ⟨⟨false,11091633604246⟩,⟨false,11103941502812⟩⟩,
        ⟨⟨true,1129677373631⟩,⟨true,1127487969933⟩⟩,
        ⟨⟨false,116176991996⟩,⟨false,116499138068⟩⟩,
        ⟨⟨true,12162562862⟩,⟨true,12118884198⟩⟩, ⟨⟨false,1278158752⟩,⟨false,1283830331⟩⟩,
        ⟨⟨true,136848785⟩,⟨true,136130779⟩⟩, ⟨⟨false,14624619⟩,⟨false,14714153⟩⟩,
        ⟨⟨true,1594248⟩,⟨true,1583121⟩⟩, ⟨⟨false,172481⟩,⟨false,173945⟩⟩,
        ⟨⟨true,19148⟩,⟨true,18845⟩⟩, ⟨⟨false,2007⟩,⟨false,2181⟩⟩, ⟨⟨true,314⟩,⟨true,158⟩⟩], [
        ⟨⟨false,11149971974319⟩,⟨false,11162261963510⟩⟩,
        ⟨⟨true,1135766472334⟩,⟨true,1133573766443⟩⟩,
        ⟨⟨false,116818878793⟩,⟨false,117141917850⟩⟩,
        ⟨⟨true,12231083154⟩,⟨true,12187251308⟩⟩, ⟨⟨false,1285503765⟩,⟨false,1291198053⟩⟩,
        ⟨⟨true,137647075⟩,⟨true,136925929⟩⟩, ⟨⟨false,14711281⟩,⟨false,14801231⟩⟩,
        ⟨⟨true,1603808⟩,⟨true,1592621⟩⟩, ⟨⟨false,173527⟩,⟨false,174997⟩⟩,
        ⟨⟨true,19267⟩,⟨true,18959⟩⟩, ⟨⟨false,2018⟩,⟨false,2195⟩⟩, ⟨⟨true,316⟩,⟨true,159⟩⟩,
        ⟨⟨true,37⟩,⟨false,114⟩⟩, ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,12492066639969⟩,⟨false,12505378030600⟩⟩, [
        ⟨⟨false,12430574622950⟩,⟨false,12443907356994⟩⟩,
        ⟨⟨true,1221426298593⟩,⟨true,1219067666892⟩⟩,
        ⟨⟨false,122464048728⟩,⟨false,122804782290⟩⟩,
        ⟨⟨true,12597518190⟩,⟨true,12552067133⟩⟩, ⟨⟨false,1308111075⟩,⟨false,1313940038⟩⟩,
        ⟨⟨true,138940355⟩,⟨true,138208926⟩⟩, ⟨⟨false,14769270⟩,⟨false,14859942⟩⟩,
        ⟨⟨true,1604461⟩,⟨true,1593206⟩⟩, ⟨⟨false,173165⟩,⟨false,174684⟩⟩,
        ⟨⟨true,19223⟩,⟨true,18870⟩⟩, ⟨⟨false,1991⟩,⟨false,2213⟩⟩, ⟨⟨true,346⟩,⟨true,142⟩⟩], [
        ⟨⟨false,12492066639969⟩,⟨false,12505378030600⟩⟩,
        ⟨⟨true,1227732697459⟩,⟨true,1225370753261⟩⟩,
        ⟨⟨false,123120960076⟩,⟨false,123462604793⟩⟩,
        ⟨⟨true,12667083428⟩,⟨true,12621476688⟩⟩, ⟨⟨false,1315528656⟩,⟨false,1321380588⟩⟩,
        ⟨⟨true,139743740⟩,⟨true,139009145⟩⟩, ⟨⟨false,14856287⟩,⟨false,14947377⟩⟩,
        ⟨⟨true,1614047⟩,⟨true,1602730⟩⟩, ⟨⟨false,174212⟩,⟨false,175738⟩⟩,
        ⟨⟨true,19342⟩,⟨true,18984⟩⟩, ⟨⟨false,2002⟩,⟨false,2227⟩⟩, ⟨⟨true,348⟩,⟨true,143⟩⟩,
        ⟨⟨true,53⟩,⟨false,146⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,13315519225259⟩,⟨false,13329335242817⟩⟩, [
        ⟨⟨false,13252827067512⟩,⟨false,13266666319776⟩⟩,
        ⟨⟨true,1265732508074⟩,⟨true,1263288910041⟩⟩,
        ⟨⟨false,124856744287⟩,⟨false,125205293678⟩⟩,
        ⟨⟨true,12728348213⟩,⟨true,12682291339⟩⟩, ⟨⟨false,1315238722⟩,⟨false,1321111038⟩⟩,
        ⟨⟨true,139335569⟩,⟨true,138601145⟩⟩, ⟨⟨false,14790949⟩,⟨false,14881849⟩⟩,
        ⟨⟨true,1605702⟩,⟨true,1594387⟩⟩, ⟨⟨false,173207⟩,⟨false,174777⟩⟩,
        ⟨⟨true,19255⟩,⟨true,18854⟩⟩, ⟨⟨false,1975⟩,⟨false,2245⟩⟩, ⟨⟨true,378⟩,⟨true,126⟩⟩], [
        ⟨⟨false,13315519225259⟩,⟨false,13329335242817⟩⟩,
        ⟨⟨true,1272104213605⟩,⟨true,1269657315070⟩⟩,
        ⟨⟨false,125517230784⟩,⟨false,125866695779⟩⟩,
        ⟨⟨true,12798110728⟩,⟨true,12751897636⟩⟩, ⟨⟨false,1322667186⟩,⟨false,1328562518⟩⟩,
        ⟨⟨true,140139560⟩,⟨true,139401968⟩⟩, ⟨⟨false,14878001⟩,⟨false,14969319⟩⟩,
        ⟨⟨true,1615291⟩,⟨true,1603912⟩⟩, ⟨⟨false,174254⟩,⟨false,175831⟩⟩,
        ⟨⟨true,19374⟩,⟨true,18968⟩⟩, ⟨⟨false,1986⟩,⟨false,2259⟩⟩, ⟨⟨true,380⟩,⟨true,127⟩⟩,
        ⟨⟨true,69⟩,⟨false,178⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,13816304409051⟩,⟨false,13830353121439⟩⟩, [
        ⟨⟨false,13753224330596⟩,⟨false,13767297170449⟩⟩,
        ⟨⟨true,1285330312662⟩,⟨true,1282844393121⟩⟩,
        ⟨⟨false,125629861781⟩,⟨false,125981447946⟩⟩,
        ⟨⟨true,12759427738⟩,⟨true,12713192886⟩⟩, ⟨⟨false,1316486573⟩,⟨false,1322368477⟩⟩,
        ⟨⟨true,139386946⟩,⟨true,138652000⟩⟩, ⟨⟨false,14793019⟩,⟨false,14883985⟩⟩,
        ⟨⟨true,1605814⟩,⟨true,1594450⟩⟩, ⟨⟨false,173191⟩,⟨false,174809⟩⟩,
        ⟨⟨true,19287⟩,⟨true,18838⟩⟩, ⟨⟨false,1959⟩,⟨false,2277⟩⟩, ⟨⟨true,410⟩,⟨true,110⟩⟩], [
        ⟨⟨false,13816304409051⟩,⟨false,13830353121439⟩⟩,
        ⟨⟨true,1291717516373⟩,⟨true,1289228303200⟩⟩,
        ⟨⟨false,126290974398⟩,⟨false,126643477094⟩⟩,
        ⟨⟨true,12829215864⟩,⟨true,12782824709⟩⟩, ⟨⟨false,1323916085⟩,⟨false,1329821011⟩⟩,
        ⟨⟨true,140190982⟩,⟨true,139452866⟩⟩, ⟨⟨false,14880074⟩,⟨false,14971457⟩⟩,
        ⟨⟨true,1615403⟩,⟨true,1603975⟩⟩, ⟨⟨false,174238⟩,⟨false,175863⟩⟩,
        ⟨⟨true,19406⟩,⟨true,18952⟩⟩, ⟨⟨false,1970⟩,⟨false,2291⟩⟩, ⟨⟨true,412⟩,⟨true,111⟩⟩,
        ⟨⟨true,85⟩,⟨false,210⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,14118175671455⟩,⟨false,14132319948674⟩⟩, [
        ⟨⟨false,14055003378773⟩,⟨false,14069172119167⟩⟩,
        ⟨⟨true,1292683313805⟩,⟨true,1290176225639⟩⟩,
        ⟨⟨false,125813411758⟩,⟨false,126166021225⟩⟩,
        ⟨⟨true,12764185920⟩,⟨true,12717911481⟩⟩, ⟨⟨false,1316610667⟩,⟨false,1322494012⟩⟩,
        ⟨⟨true,139390344⟩,⟨true,138655308⟩⟩, ⟨⟨false,14793085⟩,⟨false,14884100⟩⟩,
        ⟨⟨true,1605846⟩,⟨true,1594434⟩⟩, ⟨⟨false,173175⟩,⟨false,174841⟩⟩,
        ⟨⟨true,19319⟩,⟨true,18822⟩⟩, ⟨⟨false,1943⟩,⟨false,2309⟩⟩, ⟨⟨true,442⟩,⟨true,94⟩⟩], [
        ⟨⟨false,14118175671455⟩,⟨false,14132319948674⟩⟩,
        ⟨⟨true,1299072886293⟩,⟨true,1296562506142⟩⟩,
        ⟨⟨false,126474586722⟩,⟨false,126828112864⟩⟩,
        ⟨⟨true,12833975727⟩,⟨true,12787544977⟩⟩, ⟨⟨false,1324040224⟩,⟨false,1329946592⟩⟩,
        ⟨⟨true,140194380⟩,⟨true,139456176⟩⟩, ⟨⟨false,14880140⟩,⟨false,14971572⟩⟩,
        ⟨⟨true,1615435⟩,⟨true,1603959⟩⟩, ⟨⟨false,174222⟩,⟨false,175895⟩⟩,
        ⟨⟨true,19438⟩,⟨true,18936⟩⟩, ⟨⟨false,1954⟩,⟨false,2323⟩⟩, ⟨⟨true,444⟩,⟨true,95⟩⟩,
        ⟨⟨true,101⟩,⟨false,242⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,14298539520533⟩,⟨false,14312714200394⟩⟩, [
        ⟨⟨false,14235357483212⟩,⟨false,14249556695315⟩⟩,
        ⟨⟨true,1294394414777⟩,⟨true,1291876492091⟩⟩,
        ⟨⟨false,125832715187⟩,⟨false,126185556675⟩⟩,
        ⟨⟨true,12764431382⟩,⟨true,12718152600⟩⟩, ⟨⟨false,1316613833⟩,⟨false,1322497289⟩⟩,
        ⟨⟨true,139390417⟩,⟨true,138655330⟩⟩, ⟨⟨false,14793069⟩,⟨false,14884132⟩⟩,
        ⟨⟨true,1605878⟩,⟨true,1594418⟩⟩, ⟨⟨false,173159⟩,⟨false,174873⟩⟩,
        ⟨⟨true,19351⟩,⟨true,18806⟩⟩, ⟨⟨false,1927⟩,⟨false,2341⟩⟩, ⟨⟨true,474⟩,⟨true,78⟩⟩], [
        ⟨⟨false,14298539520533⟩,⟨false,14312714200394⟩⟩,
        ⟨⟨true,1300784108908⟩,⟨true,1298262894246⟩⟩,
        ⟨⟨false,126493891755⟩,⟨false,126847649930⟩⟩,
        ⟨⟨true,12834221210⟩,⟨true,12787786117⟩⟩, ⟨⟨false,1324043390⟩,⟨false,1329949870⟩⟩,
        ⟨⟨true,140194453⟩,⟨true,139456198⟩⟩, ⟨⟨false,14880124⟩,⟨false,14971604⟩⟩,
        ⟨⟨true,1615467⟩,⟨true,1603943⟩⟩, ⟨⟨false,174206⟩,⟨false,175927⟩⟩,
        ⟨⟨true,19470⟩,⟨true,18920⟩⟩, ⟨⟨false,1938⟩,⟨false,2355⟩⟩, ⟨⟨true,476⟩,⟨true,79⟩⟩,
        ⟨⟨true,117⟩,⟨false,274⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,14405347709375⟩,⟨false,14419539393608⟩⟩, [
        ⟨⟨false,14342163060441⟩,⟨false,14356379304470⟩⟩,
        ⟨⟨true,1293810435025⟩,⟨true,1291286300975⟩⟩,
        ⟨⟨false,125837872619⟩,⟨false,126190790353⟩⟩,
        ⟨⟨true,12764380169⟩,⟨true,12718100277⟩⟩, ⟨⟨false,1316614362⟩,⟨false,1322497877⟩⟩,
        ⟨⟨true,139390430⟩,⟨true,138655295⟩⟩, ⟨⟨false,14793053⟩,⟨false,14884164⟩⟩,
        ⟨⟨true,1605895⟩,⟨true,1594387⟩⟩, ⟨⟨false,173143⟩,⟨false,174905⟩⟩,
        ⟨⟨true,19368⟩,⟨true,18775⟩⟩, ⟨⟨false,1911⟩,⟨false,2373⟩⟩, ⟨⟨true,491⟩,⟨true,47⟩⟩], [
        ⟨⟨false,14405347709375⟩,⟨false,14419539393608⟩⟩,
        ⟨⟨true,1300200103152⟩,⟨true,1297672677366⟩⟩,
        ⟨⟨false,126499049466⟩,⟨false,126852883887⟩⟩,
        ⟨⟨true,12834169993⟩,⟨true,12787733790⟩⟩, ⟨⟨false,1324043919⟩,⟨false,1329950458⟩⟩,
        ⟨⟨true,140194466⟩,⟨true,139456163⟩⟩, ⟨⟨false,14880108⟩,⟨false,14971636⟩⟩,
        ⟨⟨true,1615484⟩,⟨true,1603912⟩⟩, ⟨⟨false,174190⟩,⟨false,175959⟩⟩,
        ⟨⟨true,19487⟩,⟨true,18889⟩⟩, ⟨⟨false,1922⟩,⟨false,2387⟩⟩, ⟨⟨true,493⟩,⟨true,48⟩⟩,
        ⟨⟨true,133⟩,⟨false,306⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,14468035159010⟩,⟨false,14482246757862⟩⟩, [
        ⟨⟨false,14404836676621⟩,⟨false,14419072906724⟩⟩,
        ⟨⟨true,1292525475939⟩,⟨true,1289997252834⟩⟩,
        ⟨⟨false,125865386201⟩,⟨false,126218460614⟩⟩,
        ⟨⟨true,12763767356⟩,⟨true,12717482282⟩⟩, ⟨⟨false,1316628475⟩,⟨false,1322512182⟩⟩,
        ⟨⟨true,139390119⟩,⟨true,138654932⟩⟩, ⟨⟨false,14793040⟩,⟨false,14884199⟩⟩,
        ⟨⟨true,1605911⟩,⟨true,1594355⟩⟩, ⟨⟨false,173127⟩,⟨false,174937⟩⟩,
        ⟨⟨true,19384⟩,⟨true,18743⟩⟩, ⟨⟨false,1895⟩,⟨false,2405⟩⟩, ⟨⟨true,507⟩,⟨true,15⟩⟩], [
        ⟨⟨false,14468035159010⟩,⟨false,14482246757862⟩⟩,
        ⟨⟨true,1298914835910⟩,⟨true,1296383321902⟩⟩,
        ⟨⟨false,126526570154⟩,⟨false,126880561251⟩⟩,
        ⟨⟨true,12833557013⟩,⟨true,12787115623⟩⟩, ⟨⟨false,1324058037⟩,⟨false,1329964770⟩⟩,
        ⟨⟨true,140194155⟩,⟨true,139455799⟩⟩, ⟨⟨false,14880095⟩,⟨false,14971671⟩⟩,
        ⟨⟨true,1615500⟩,⟨true,1603880⟩⟩, ⟨⟨false,174174⟩,⟨false,175991⟩⟩,
        ⟨⟨true,19503⟩,⟨true,18857⟩⟩, ⟨⟨false,1906⟩,⟨false,2419⟩⟩, ⟨⟨true,509⟩,⟨true,16⟩⟩,
        ⟨⟨true,149⟩,⟨false,338⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,14504503255624⟩,⟨false,14518732385736⟩⟩, [
        ⟨⟨false,14441281222624⟩,⟨false,14455535056315⟩⟩,
        ⟨⟨true,1291227353852⟩,⟨true,1288696321332⟩⟩,
        ⟨⟨false,125912308009⟩,⟨false,126265564541⟩⟩,
        ⟨⟨true,12762046645⟩,⟨true,12715752106⟩⟩, ⟨⟨false,1316692436⟩,⟨false,1322576642⟩⟩,
        ⟨⟨true,139387733⟩,⟨true,138652477⟩⟩, ⟨⟨false,14793107⟩,⟨false,14884314⟩⟩,
        ⟨⟨true,1605927⟩,⟨true,1594323⟩⟩, ⟨⟨false,173111⟩,⟨false,174969⟩⟩,
        ⟨⟨true,19400⟩,⟨true,18711⟩⟩, ⟨⟨false,1879⟩,⟨false,2437⟩⟩, ⟨⟨true,523⟩,⟨false,17⟩⟩], [
        ⟨⟨false,14504503255624⟩,⟨false,14518732385736⟩⟩,
        ⟨⟨true,1297615850249⟩,⟨true,1295081527933⟩⟩,
        ⟨⟨false,126573524074⟩,⟨false,126927697301⟩⟩,
        ⟨⟨true,12831835089⟩,⟨true,12785384234⟩⟩, ⟨⟨false,1324122047⟩,⟨false,1330029274⟩⟩,
        ⟨⟨true,140191766⟩,⟨true,139453341⟩⟩, ⟨⟨false,14880162⟩,⟨false,14971786⟩⟩,
        ⟨⟨true,1615516⟩,⟨true,1603848⟩⟩, ⟨⟨false,174158⟩,⟨false,176023⟩⟩,
        ⟨⟨true,19519⟩,⟨true,18825⟩⟩, ⟨⟨false,1890⟩,⟨false,2451⟩⟩, ⟨⟨true,525⟩,⟨false,16⟩⟩,
        ⟨⟨true,165⟩,⟨false,370⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,14525531452535⟩,⟨false,14539774216269⟩⟩, [
        ⟨⟨false,14462282016172⟩,⟨false,14476549539424⟩⟩,
        ⟨⟨true,1290160152988⟩,⟨true,1287627146727⟩⟩,
        ⟨⟨false,125966935520⟩,⟨false,126320365293⟩⟩,
        ⟨⟨true,12759229862⟩,⟨true,12712922819⟩⟩, ⟨⟨false,1316838709⟩,⟨false,1322723783⟩⟩,
        ⟨⟨true,139380108⟩,⟨true,138644748⟩⟩, ⟨⟨false,14793487⟩,⟨false,14884745⟩⟩,
        ⟨⟨true,1605930⟩,⟨true,1594278⟩⟩, ⟨⟨false,173095⟩,⟨false,175001⟩⟩,
        ⟨⟨true,19416⟩,⟨true,18679⟩⟩, ⟨⟨false,1863⟩,⟨false,2469⟩⟩, ⟨⟨true,539⟩,⟨false,49⟩⟩], [
        ⟨⟨false,14525531452535⟩,⟨false,14539774216269⟩⟩,
        ⟨⟨true,1296547236428⟩,⟨true,1294010941335⟩⟩,
        ⟨⟨false,126628224968⟩,⟨false,126982571477⟩⟩,
        ⟨⟨true,12829014469⟩,⟨true,12782551104⟩⟩, ⟨⟨false,1324268521⟩,⟨false,1330176617⟩⟩,
        ⟨⟨true,140184128⟩,⟨true,139445603⟩⟩, ⟨⟨false,14880542⟩,⟨false,14972217⟩⟩,
        ⟨⟨true,1615519⟩,⟨true,1603803⟩⟩, ⟨⟨false,174142⟩,⟨false,176055⟩⟩,
        ⟨⟨true,19535⟩,⟨true,18793⟩⟩, ⟨⟨false,1874⟩,⟨false,2483⟩⟩, ⟨⟨true,541⟩,⟨false,48⟩⟩,
        ⟨⟨true,181⟩,⟨false,402⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,14537549873597⟩,⟨false,14551802499006⟩⟩, [
        ⟨⟨false,14474274044509⟩,⟨false,14488551465978⟩⟩,
        ⟨⟨true,1289367540940⟩,⟨true,1286833117715⟩⟩,
        ⟨⟨false,126019550601⟩,⟨false,126373130266⟩⟩,
        ⟨⟨true,12755721844⟩,⟨true,12709401073⟩⟩, ⟨⟨false,1317073611⟩,⟨false,1322959875⟩⟩,
        ⟨⟨true,139364332⟩,⟨true,138628832⟩⟩, ⟨⟨false,14794529⟩,⟨false,14885844⟩⟩,
        ⟨⟨true,1605882⟩,⟨true,1594181⟩⟩, ⟨⟨false,173079⟩,⟨false,175033⟩⟩,
        ⟨⟨true,19432⟩,⟨true,18647⟩⟩, ⟨⟨false,1847⟩,⟨false,2501⟩⟩, ⟨⟨true,555⟩,⟨false,81⟩⟩], [
        ⟨⟨false,14537549873597⟩,⟨false,14551802499006⟩⟩,
        ⟨⟨true,1295752864642⟩,⟨true,1293215153216⟩⟩,
        ⟨⟨false,126680957888⟩,⟨false,127035454376⟩⟩,
        ⟨⟨true,12825498524⟩,⟨true,12779021416⟩⟩, ⟨⟨false,1324503957⟩,⟨false,1330413247⟩⟩,
        ⟨⟨true,140168317⟩,⟨true,139429648⟩⟩, ⟨⟨false,14881587⟩,⟨false,14973321⟩⟩,
        ⟨⟨true,1615471⟩,⟨true,1603706⟩⟩, ⟨⟨false,174126⟩,⟨false,176087⟩⟩,
        ⟨⟨true,19551⟩,⟨true,18761⟩⟩, ⟨⟨false,1858⟩,⟨false,2515⟩⟩, ⟨⟨true,557⟩,⟨false,80⟩⟩,
        ⟨⟨true,197⟩,⟨false,434⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,14544358339014⟩,⟨false,14558617754659⟩⟩, [
        ⟨⟨false,14481059855944⟩,⟨false,14495344087979⟩⟩,
        ⟨⟨true,1288814823484⟩,⟨true,1286279387929⟩⟩,
        ⟨⟨false,126064700906⟩,⟨false,126418402818⟩⟩,
        ⟨⟨true,12752022911⟩,⟨true,12705688695⟩⟩, ⟨⟨false,1317377522⟩,⟨false,1323265190⟩⟩,
        ⟨⟨true,139339308⟩,⟨true,138603628⟩⟩, ⟨⟨false,14796576⟩,⟨false,14887950⟩⟩,
        ⟨⟨true,1605735⟩,⟨true,1593984⟩⟩, ⟨⟨false,173069⟩,⟨false,175071⟩⟩,
        ⟨⟨true,19448⟩,⟨true,18615⟩⟩, ⟨⟨false,1831⟩,⟨false,2533⟩⟩, ⟨⟨true,571⟩,⟨false,113⟩⟩], [
        ⟨⟨false,14544358339014⟩,⟨false,14558617754659⟩⟩,
        ⟨⟨true,1295198291194⟩,⟨true,1292659567487⟩⟩,
        ⟨⟨false,126726260683⟩,⟨false,127080879568⟩⟩,
        ⟨⟨true,12821787027⟩,⟨true,12775296451⟩⟩, ⟨⟨false,1324808906⟩,⟨false,1330719604⟩⟩,
        ⟨⟨true,140143209⟩,⟨true,139404359⟩⟩, ⟨⟨false,14883641⟩,⟨false,14975436⟩⟩,
        ⟨⟨true,1615324⟩,⟨true,1603509⟩⟩, ⟨⟨false,174116⟩,⟨false,176125⟩⟩,
        ⟨⟨true,19567⟩,⟨true,18729⟩⟩, ⟨⟨false,1842⟩,⟨false,2547⟩⟩, ⟨⟨true,573⟩,⟨false,112⟩⟩,
        ⟨⟨true,213⟩,⟨false,466⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,14548181367155⟩,⟨false,14562445288931⟩⟩, [
        ⟨⟨false,14484864916359⟩,⟨false,14499153663629⟩⟩,
        ⟨⟨true,1288446159417⟩,⟨true,1285910014126⟩⟩,
        ⟨⟨false,126100494102⟩,⟨false,126454291994⟩⟩,
        ⟨⟨true,12748540642⟩,⟨true,12702194217⟩⟩, ⟨⟨false,1317717006⟩,⟨false,1323606166⟩⟩,
        ⟨⟨true,139306163⟩,⟨true,138570268⟩⟩, ⟨⟨false,14799799⟩,⟨false,14891239⟩⟩,
        ⟨⟨true,1605441⟩,⟨true,1593640⟩⟩, ⟨⟨false,173076⟩,⟨false,175126⟩⟩,
        ⟨⟨true,19464⟩,⟨true,18583⟩⟩, ⟨⟨false,1815⟩,⟨false,2565⟩⟩, ⟨⟨true,587⟩,⟨false,145⟩⟩], [
        ⟨⟨false,14548181367155⟩,⟨false,14562445288931⟩⟩,
        ⟨⟨true,1294827879011⟩,⟨true,1292288445102⟩⟩,
        ⟨⟨false,126762224311⟩,⟨false,127116939356⟩⟩,
        ⟨⟨true,12818288107⟩,⟨true,12771785288⟩⟩, ⟨⟨false,1325150020⟩,⟨false,1331062214⟩⟩,
        ⟨⟨true,140109902⟩,⟨true,139370839⟩⟩, ⟨⟨false,14886880⟩,⟨false,14978743⟩⟩,
        ⟨⟨true,1615028⟩,⟨true,1603162⟩⟩, ⟨⟨false,174123⟩,⟨false,176181⟩⟩,
        ⟨⟨true,19583⟩,⟨true,18697⟩⟩, ⟨⟨false,1826⟩,⟨false,2579⟩⟩, ⟨⟨true,589⟩,⟨false,144⟩⟩,
        ⟨⟨true,229⟩,⟨false,498⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,14550309124956⟩,⟨false,14564575950320⟩⟩, [
        ⟨⟨false,14486979234841⟩,⟨false,14501270887971⟩⟩,
        ⟨⟨true,1288208506129⟩,⟨true,1285671873893⟩⟩,
        ⟨⟨false,126127248356⟩,⟨false,126481119478⟩⟩,
        ⟨⟨true,12745524069⟩,⟨true,12699167186⟩⟩, ⟨⟨false,1318057645⟩,⟨false,1323948268⟩⟩,
        ⟨⟨true,139267656⟩,⟨true,138531524⟩⟩, ⟨⟨false,14804140⟩,⟨false,14895651⟩⟩,
        ⟨⟨true,1604969⟩,⟨true,1593118⟩⟩, ⟨⟨false,173109⟩,⟨false,175207⟩⟩,
        ⟨⟨true,19480⟩,⟨true,18551⟩⟩, ⟨⟨false,1799⟩,⟨false,2597⟩⟩, ⟨⟨true,603⟩,⟨false,177⟩⟩], [
        ⟨⟨false,14550309124956⟩,⟨false,14564575950320⟩⟩,
        ⟨⟨true,1294588710388⟩,⟨true,1292048788730⟩⟩,
        ⟨⟨false,126789149694⟩,⟨false,127143938175⟩⟩,
        ⟨⟨true,12815252180⟩,⟨true,12768738863⟩⟩, ⟨⟨false,1325492853⟩,⟨false,1331406516⟩⟩,
        ⟨⟨true,140071146⟩,⟨true,139331845⟩⟩, ⟨⟨false,14891249⟩,⟨false,14983184⟩⟩,
        ⟨⟨true,1614554⟩,⟨true,1602637⟩⟩, ⟨⟨false,174156⟩,⟨false,176262⟩⟩,
        ⟨⟨true,19599⟩,⟨true,18665⟩⟩, ⟨⟨false,1810⟩,⟨false,2611⟩⟩, ⟨⟨true,605⟩,⟨false,176⟩⟩,
        ⟨⟨true,245⟩,⟨false,530⟩⟩, ⟨⟨true,385⟩,⟨false,383⟩⟩, ⟨⟨true,256⟩,⟨false,512⟩⟩]⟩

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
        (hz : (⟨⟨true,373048587995⟩,⟨true,363231519890⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,373048587995⟩,⟨true,363231519890⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z37B0
