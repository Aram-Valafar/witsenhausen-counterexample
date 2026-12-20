import Discharge.CalEarly.P3Z28D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z28B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z28D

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

private def midA : Iv := ⟨⟨false,22450629058194⟩,⟨false,22452667678301⟩⟩
private def halfA : Iv := ⟨⟨false,4007840843835⟩,⟨false,4007904124716⟩⟩
private def midB : Iv := ⟨⟨false,30615262565222⟩,⟨false,30616313515717⟩⟩
private def halfB : Iv := ⟨⟨false,4155741712699⟩,⟨false,4156792663194⟩⟩
private def midDiff : Iv := ⟨⟨true,8164633507030⟩,⟨true,8163645837413⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4134662209663⟩,⟨true,4134609901712⟩⟩,
    ⟨⟨false,131942303004⟩,⟨false,131943228699⟩⟩, ⟨⟨false,1169310068⟩,⟨false,1169400939⟩⟩,
    ⟨⟨true,13626323⟩,⟨true,13626193⟩⟩, ⟨⟨true,1037882⟩,⟨true,1037788⟩⟩,
    ⟨⟨false,10978⟩,⟨false,10982⟩⟩, ⟨⟨false,1339⟩,⟨false,1343⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4134607756342⟩,⟨false,4134664390955⟩⟩,
    ⟨⟨false,132214308148⟩,⟨false,132250321385⟩⟩, ⟨⟨false,1463181514⟩,⟨false,1463852197⟩⟩,
    ⟨⟨true,12566131⟩,⟨true,12553462⟩⟩, ⟨⟨true,1321011⟩,⟨true,1319737⟩⟩,
    ⟨⟨false,5746⟩,⟨false,5770⟩⟩, ⟨⟨false,2040⟩,⟨false,2050⟩⟩, ⟨⟨false,21⟩,⟨false,27⟩⟩,
    ⟨⟨true,5⟩,⟨true,2⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1779894466999⟩,⟨false,1780477377311⟩⟩, [
        ⟨⟨false,1768729993082⟩,⟨false,1769318164468⟩⟩,
        ⟨⟨true,198351296125⟩,⟨true,198194424288⟩⟩,
        ⟨⟨false,22239155634⟩,⟨false,22267191818⟩⟩, ⟨⟨true,2503181183⟩,⟨true,2498832881⟩⟩,
        ⟨⟨false,281152750⟩,⟨false,281779747⟩⟩, ⟨⟨true,31762260⟩,⟨true,31675743⟩⟩,
        ⟨⟨false,3573402⟩,⟨false,3585015⟩⟩, ⟨⟨true,405184⟩,⟨true,403635⟩⟩,
        ⟨⟨false,45639⟩,⟨false,45866⟩⟩, ⟨⟨true,5221⟩,⟨true,5147⟩⟩,
        ⟨⟨false,561⟩,⟨false,614⟩⟩, ⟨⟨true,92⟩,⟨true,41⟩⟩], [
        ⟨⟨false,1779894466999⟩,⟨false,1780477377311⟩⟩,
        ⟨⟨true,199605777923⟩,⟨true,199448895353⟩⟩,
        ⟨⟨false,22380301863⟩,⟨false,22408408410⟩⟩, ⟨⟨true,2519099272⟩,⟨true,2514735089⟩⟩,
        ⟨⟨false,282946735⟩,⟨false,283576432⟩⟩, ⟨⟨true,31965319⟩,⟨true,31878395⟩⟩,
        ⟨⟨false,3596323⟩,⟨false,3607994⟩⟩, ⟨⟨true,407789⟩,⟨true,406228⟩⟩,
        ⟨⟨false,45933⟩,⟨false,46161⟩⟩, ⟨⟨true,5253⟩,⟨true,5182⟩⟩,
        ⟨⟨false,566⟩,⟨false,619⟩⟩, ⟨⟨true,92⟩,⟨true,41⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3080405763610⟩,⟨false,3081365250530⟩⟩, [
        ⟨⟨false,3063051849075⟩,⟨false,3064020444044⟩⟩,
        ⟨⟨true,324703763310⟩,⟨true,324443279298⟩⟩,
        ⟨⟨false,34576101386⟩,⟨false,34620925854⟩⟩, ⟨⟨true,3713236723⟩,⟨true,3706576298⟩⟩,
        ⟨⟨false,399598273⟩,⟨false,400519233⟩⟩, ⟨⟨true,43434575⟩,⟨true,43312392⟩⟩,
        ⟨⟨false,4718613⟩,⟨false,4734443⟩⟩, ⟨⟨true,518584⟩,⟨true,516518⟩⟩,
        ⟨⟨false,56767⟩,⟨false,57092⟩⟩, ⟨⟨true,6354⟩,⟨true,6225⟩⟩,
        ⟨⟨false,646⟩,⟨false,750⟩⟩, ⟨⟨true,128⟩,⟨true,28⟩⟩], [
        ⟨⟨false,3080405763610⟩,⟨false,3081365250530⟩⟩,
        ⟨⟨true,326564133458⟩,⟨true,326303679378⟩⟩,
        ⟨⟨false,34776672606⟩,⟨false,34821597182⟩⟩, ⟨⟨true,3734999369⟩,⟨true,3728316751⟩⟩,
        ⟨⟨false,401966840⟩,⟨false,402891459⟩⟩, ⟨⟨true,43694409⟩,⟨true,43571684⟩⟩,
        ⟨⟨false,4747127⟩,⟨false,4763034⟩⟩, ⟨⟨true,521743⟩,⟨true,519665⟩⟩,
        ⟨⟨false,57117⟩,⟨false,57440⟩⟩, ⟨⟨true,6392⟩,⟨true,6265⟩⟩,
        ⟨⟨false,651⟩,⟨false,756⟩⟩, ⟨⟨true,128⟩,⟨true,28⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,4022794124579⟩,⟨false,4023990782849⟩⟩, [
        ⟨⟨false,4002191010323⟩,⟨false,4003399412113⟩⟩,
        ⟨⟨true,402680035063⟩,⟨true,402351430075⟩⟩,
        ⟨⟨false,41055650431⟩,⟨false,41110268878⟩⟩, ⟨⟨true,4254664722⟩,⟨true,4246833557⟩⟩,
        ⟨⟨false,444756019⟩,⟨false,445805299⟩⟩, ⟨⟨true,47231685⟩,⟨true,47096098⟩⟩,
        ⟨⟨false,5036385⟩,⟨false,5053597⟩⟩, ⟨⟨true,545486⟩,⟨true,543258⟩⟩,
        ⟨⟨false,59001⟩,⟨false,59387⟩⟩, ⟨⟨true,6570⟩,⟨true,6390⟩⟩,
        ⟨⟨false,638⟩,⟨false,791⟩⟩, ⟨⟨true,160⟩,⟨true,12⟩⟩], [
        ⟨⟨false,4022794124579⟩,⟨false,4023990782849⟩⟩,
        ⟨⟨true,404811279934⟩,⟨true,404482746532⟩⟩,
        ⟨⟨false,41278866538⟩,⟨false,41333596902⟩⟩, ⟨⟨true,4278327083⟩,⟨true,4270471413⟩⟩,
        ⟨⟨false,447283946⟩,⟨false,448337194⟩⟩, ⟨⟨true,47504968⟩,⟨true,47368810⟩⟩,
        ⟨⟨false,5066030⟩,⟨false,5083325⟩⟩, ⟨⟨true,548740⟩,⟨true,546498⟩⟩,
        ⟨⟨false,59358⟩,⟨false,59742⟩⟩, ⟨⟨true,6609⟩,⟨true,6431⟩⟩,
        ⟨⟨false,643⟩,⟨false,797⟩⟩, ⟨⟨true,160⟩,⟨true,12⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4700032573794⟩,⟨false,4701374044175⟩⟩, [
        ⟨⟨false,4677843230980⟩,⟨false,4679198134833⟩⟩,
        ⟨⟨true,448874677630⟩,⟨true,448501360548⟩⟩,
        ⟨⟨false,44219884684⟩,⟨false,44280030416⟩⟩, ⟨⟨true,4472983765⟩,⟨true,4464597074⟩⟩,
        ⟨⟨false,459797237⟩,⟨false,460897412⟩⟩, ⟨⟨true,48278728⟩,⟨true,48138688⟩⟩,
        ⟨⟨false,5108885⟩,⟨false,5126503⟩⟩, ⟨⟨true,550598⟩,⟨true,548299⟩⟩,
        ⟨⟨false,59331⟩,⟨false,59768⟩⟩, ⟨⟨true,6619⟩,⟨true,6391⟩⟩,
        ⟨⟨false,622⟩,⟨false,823⟩⟩, ⟨⟨true,192⟩,⟨false,4⟩⟩], [
        ⟨⟨false,4700032573794⟩,⟨false,4701374044175⟩⟩,
        ⟨⟨true,451115059765⟩,⟨true,450741842298⟩⟩,
        ⟨⟨false,44450641036⟩,⟨false,44510903037⟩⟩, ⟨⟨true,4497169543⟩,⟨true,4488757598⟩⟩,
        ⟨⟨false,462361518⟩,⟨false,463465743⟩⟩, ⟨⟨true,48554555⟩,⟨true,48413938⟩⟩,
        ⟨⟨false,5138708⟩,⟨false,5156411⟩⟩, ⟨⟨true,553866⟩,⟨true,551551⟩⟩,
        ⟨⟨false,59688⟩,⟨false,60124⟩⟩, ⟨⟨true,6658⟩,⟨true,6432⟩⟩,
        ⟨⟨false,627⟩,⟨false,829⟩⟩, ⟨⟨true,192⟩,⟨false,4⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5182701351853⟩,⟨false,5184127786850⟩⟩, [
        ⟨⟨false,5159814034354⟩,⟨false,5161254903710⟩⟩,
        ⟨⟨true,474729379448⟩,⟨true,474326693261⟩⟩,
        ⟨⟨false,45612313250⟩,⟨false,45675433191⟩⟩, ⟨⟨true,4548754711⟩,⟨true,4540128188⟩⟩,
        ⟨⟨false,463918330⟩,⟨false,465036062⟩⟩, ⟨⟨true,48506077⟩,⟨true,48364790⟩⟩,
        ⟨⟨false,5121339⟩,⟨false,5139073⟩⟩, ⟨⟨true,551318⟩,⟨true,548966⟩⟩,
        ⟨⟨false,59345⟩,⟨false,59831⟩⟩, ⟨⟨true,6651⟩,⟨true,6375⟩⟩,
        ⟨⟨false,606⟩,⟨false,855⟩⟩, ⟨⟨true,224⟩,⟨false,20⟩⟩], [
        ⟨⟨false,5182701351853⟩,⟨false,5184127786850⟩⟩,
        ⟨⟨true,477007608150⟩,⟨true,476605036115⟩⟩,
        ⟨⟨false,45845135373⟩,⟨false,45908373034⟩⟩, ⟨⟨true,4573054036⟩,⟨true,4564402058⟩⟩,
        ⟨⟨false,466488857⟩,⟨false,467610668⟩⟩, ⟨⟨true,48782252⟩,⟨true,48640383⟩⟩,
        ⟨⟨false,5151182⟩,⟨false,5169001⟩⟩, ⟨⟨true,554587⟩,⟨true,552220⟩⟩,
        ⟨⟨false,59702⟩,⟨false,60187⟩⟩, ⟨⟨true,6690⟩,⟨true,6416⟩⟩,
        ⟨⟨false,611⟩,⟨false,861⟩⟩, ⟨⟨true,224⟩,⟨false,20⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5523857116465⟩,⟨false,5525330726865⟩⟩, [
        ⟨⟨false,5500709472911⟩,⟨false,5502198048213⟩⟩,
        ⟨⟨true,487973070622⟩,⟨true,487551016389⟩⟩,
        ⟨⟨false,46131485758⟩,⟨false,46196088966⟩⟩, ⟨⟨true,4569458763⟩,⟨true,4560743213⟩⟩,
        ⟨⟨false,464745670⟩,⟨false,465868271⟩⟩, ⟨⟨true,48539879⟩,⟨true,48398309⟩⟩,
        ⟨⟨false,5122688⟩,⟨false,5140481⟩⟩, ⟨⟨true,551398⟩,⟨true,548998⟩⟩,
        ⟨⟨false,59329⟩,⟨false,59863⟩⟩, ⟨⟨true,6683⟩,⟨true,6359⟩⟩,
        ⟨⟨false,590⟩,⟨false,887⟩⟩, ⟨⟨true,256⟩,⟨false,36⟩⟩], [
        ⟨⟨false,5523857116465⟩,⟨false,5525330726865⟩⟩,
        ⟨⟨true,490261630476⟩,⟨true,489839696016⟩⟩,
        ⟨⟨false,46364722729⟩,⟨false,46429444078⟩⟩, ⟨⟨true,4593774947⟩,⟨true,4585033901⟩⟩,
        ⟨⟨false,467316883⟩,⟨false,468443569⟩⟩, ⟨⟨true,48816079⟩,⟨true,48673930⟩⟩,
        ⟨⟨false,5152533⟩,⟨false,5170409⟩⟩, ⟨⟨true,554668⟩,⟨true,552252⟩⟩,
        ⟨⟨false,59686⟩,⟨false,60219⟩⟩, ⟨⟨true,6722⟩,⟨true,6400⟩⟩,
        ⟨⟨false,595⟩,⟨false,893⟩⟩, ⟨⟨true,256⟩,⟨false,36⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5762997062702⟩,⟨false,5764494725353⟩⟩, [
        ⟨⟨false,5739778472346⟩,⟨false,5741291330567⟩⟩,
        ⟨⟨true,493708076780⟩,⟨true,493273155542⟩⟩,
        ⟨⟨false,46272805781⟩,⟨false,46338047941⟩⟩, ⟨⟨true,4573072432⟩,⟨true,4564332026⟩⟩,
        ⟨⟨false,464839017⟩,⟨false,465962532⟩⟩, ⟨⟨true,48542408⟩,⟨true,48400767⟩⟩,
        ⟨⟨false,5122731⟩,⟨false,5140572⟩⟩, ⟨⟨true,551430⟩,⟨true,548982⟩⟩,
        ⟨⟨false,59313⟩,⟨false,59895⟩⟩, ⟨⟨true,6715⟩,⟨true,6343⟩⟩,
        ⟨⟨false,574⟩,⟨false,919⟩⟩, ⟨⟨true,288⟩,⟨false,52⟩⟩], [
        ⟨⟨false,5762997062702⟩,⟨false,5764494725353⟩⟩,
        ⟨⟨true,495998436929⟩,⟨true,495563636728⟩⟩,
        ⟨⟨false,46506089619⟩,⟨false,46571450008⟩⟩, ⟨⟨true,4597389865⟩,⟨true,4588623958⟩⟩,
        ⟨⟨false,467410261⟩,⟨false,468537865⟩⟩, ⟨⟨true,48818609⟩,⟨true,48676389⟩⟩,
        ⟨⟨false,5152576⟩,⟨false,5170500⟩⟩, ⟨⟨true,554700⟩,⟨true,552236⟩⟩,
        ⟨⟨false,59670⟩,⟨false,60251⟩⟩, ⟨⟨true,6754⟩,⟨true,6384⟩⟩,
        ⟨⟨false,579⟩,⟨false,925⟩⟩, ⟨⟨true,288⟩,⟨false,52⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,5929241623823⟩,⟨false,5930749746889⟩⟩, [
        ⟨⟨false,5906014684407⟩,⟨false,5907538057390⟩⟩,
        ⟨⟨true,495214476772⟩,⟨true,494770918029⟩⟩,
        ⟨⟨false,46289358620⟩,⟨false,46354781382⟩⟩, ⟨⟨true,4573278264⟩,⟨true,4564534527⟩⟩,
        ⟨⟨false,464841625⟩,⟨false,465965233⟩⟩, ⟨⟨true,48542471⟩,⟨true,48400782⟩⟩,
        ⟨⟨false,5122715⟩,⟨false,5140604⟩⟩, ⟨⟨true,551462⟩,⟨true,548966⟩⟩,
        ⟨⟨false,59297⟩,⟨false,59927⟩⟩, ⟨⟨true,6747⟩,⟨true,6327⟩⟩,
        ⟨⟨false,558⟩,⟨false,951⟩⟩, ⟨⟨true,320⟩,⟨false,68⟩⟩], [
        ⟨⟨false,5929241623823⟩,⟨false,5930749746889⟩⟩,
        ⟨⟨true,497504939015⟩,⟨true,497061501293⟩⟩,
        ⟨⟨false,46522643784⟩,⟨false,46588184777⟩⟩, ⟨⟨true,4597595714⟩,⟨true,4588826476⟩⟩,
        ⟨⟨false,467412869⟩,⟨false,468540566⟩⟩, ⟨⟨true,48818672⟩,⟨true,48676404⟩⟩,
        ⟨⟨false,5152560⟩,⟨false,5170532⟩⟩, ⟨⟨true,554732⟩,⟨true,552220⟩⟩,
        ⟨⟨false,59654⟩,⟨false,60283⟩⟩, ⟨⟨true,6786⟩,⟨true,6368⟩⟩,
        ⟨⟨false,563⟩,⟨false,957⟩⟩, ⟨⟨true,320⟩,⟨false,68⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,6043853753274⟩,⟨false,6045369046047⟩⟩, [
        ⟨⟨false,6020623699021⟩,⟨false,6022154269121⟩⟩,
        ⟨⟨true,494534715029⟩,⟨true,494085272025⟩⟩,
        ⟨⟨false,46295521113⟩,⟨false,46361023105⟩⟩, ⟨⟨true,4573215258⟩,⟨true,4564470320⟩⟩,
        ⟨⟨false,464842296⟩,⟨false,465965967⟩⟩, ⟨⟨true,48542484⟩,⟨true,48400747⟩⟩,
        ⟨⟨false,5122699⟩,⟨false,5140636⟩⟩, ⟨⟨true,551479⟩,⟨true,548935⟩⟩,
        ⟨⟨false,59281⟩,⟨false,59959⟩⟩, ⟨⟨true,6764⟩,⟨true,6296⟩⟩,
        ⟨⟨false,542⟩,⟨false,983⟩⟩, ⟨⟨true,337⟩,⟨false,99⟩⟩], [
        ⟨⟨false,6043853753274⟩,⟨false,6045369046047⟩⟩,
        ⟨⟨true,496825145332⟩,⟨true,496375823626⟩⟩,
        ⟨⟨false,46528806625⟩,⟨false,46594426851⟩⟩, ⟨⟨true,4597532704⟩,⟨true,4588762265⟩⟩,
        ⟨⟨false,467413540⟩,⟨false,468541300⟩⟩, ⟨⟨true,48818685⟩,⟨true,48676369⟩⟩,
        ⟨⟨false,5152544⟩,⟨false,5170564⟩⟩, ⟨⟨true,554749⟩,⟨true,552189⟩⟩,
        ⟨⟨false,59638⟩,⟨false,60315⟩⟩, ⟨⟨true,6803⟩,⟨true,6337⟩⟩,
        ⟨⟨false,547⟩,⟨false,989⟩⟩, ⟨⟨true,337⟩,⟨false,99⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6122214837046⟩,⟨false,6123738322323⟩⟩, [
        ⟨⟨false,6098966705110⟩,⟨false,6100505545259⟩⟩,
        ⟨⟨true,492890278162⟩,⟨true,492436761376⟩⟩,
        ⟨⟨false,46331512966⟩,⟨false,46397177251⟩⟩, ⟨⟨true,4572397277⟩,⟨true,4563646665⟩⟩,
        ⟨⟨false,464861498⟩,⟨false,465985373⟩⟩, ⟨⟨true,48542042⟩,⟨true,48400255⟩⟩,
        ⟨⟨false,5122689⟩,⟨false,5140674⟩⟩, ⟨⟨true,551495⟩,⟨true,548903⟩⟩,
        ⟨⟨false,59265⟩,⟨false,59991⟩⟩, ⟨⟨true,6780⟩,⟨true,6264⟩⟩,
        ⟨⟨false,526⟩,⟨false,1015⟩⟩, ⟨⟨true,353⟩,⟨false,131⟩⟩], [
        ⟨⟨false,6122214837046⟩,⟨false,6123738322323⟩⟩,
        ⟨⟨true,495180297476⟩,⟨true,494726903031⟩⟩,
        ⟨⟨false,46564808129⟩,⟨false,46630590649⟩⟩, ⟨⟨true,4596714491⟩,⟨true,4587938375⟩⟩,
        ⟨⟨false,467432748⟩,⟨false,468560714⟩⟩, ⟨⟨true,48818243⟩,⟨true,48675876⟩⟩,
        ⟨⟨false,5152534⟩,⟨false,5170602⟩⟩, ⟨⟨true,554765⟩,⟨true,552157⟩⟩,
        ⟨⟨false,59622⟩,⟨false,60347⟩⟩, ⟨⟨true,6819⟩,⟨true,6305⟩⟩,
        ⟨⟨false,531⟩,⟨false,1021⟩⟩, ⟨⟨true,353⟩,⟨false,131⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6175348056555⟩,⟨false,6176879344461⟩⟩, [
        ⟨⟨false,6152064687139⟩,⟨false,6153611420366⟩⟩,
        ⟨⟨true,490972640462⟩,⟨true,490516265686⟩⟩,
        ⟨⟨false,46401775172⟩,⟨false,46467634784⟩⟩, ⟨⟨true,4569786517⟩,⟨true,4561025254⟩⟩,
        ⟨⟨false,464959792⟩,⟨false,466084252⟩⟩, ⟨⟨true,48538315⟩,⟨true,48396456⟩⟩,
        ⟨⟨false,5122810⟩,⟨false,5140843⟩⟩, ⟨⟨true,551511⟩,⟨true,548871⟩⟩,
        ⟨⟨false,59249⟩,⟨false,60023⟩⟩, ⟨⟨true,6796⟩,⟨true,6232⟩⟩,
        ⟨⟨false,510⟩,⟨false,1047⟩⟩, ⟨⟨true,369⟩,⟨false,163⟩⟩], [
        ⟨⟨false,6175348056555⟩,⟨false,6176879344461⟩⟩,
        ⟨⟨true,493261350436⟩,⟨true,492805099659⟩⟩,
        ⟨⟨false,46635119650⟩,⟨false,46701097487⟩⟩, ⟨⟨true,4594101850⟩,⟨true,4585315081⟩⟩,
        ⟨⟨false,467531113⟩,⟨false,468659663⟩⟩, ⟨⟨true,48814512⟩,⟨true,48672072⟩⟩,
        ⟨⟨false,5152655⟩,⟨false,5170771⟩⟩, ⟨⟨true,554781⟩,⟨true,552125⟩⟩,
        ⟨⟨false,59606⟩,⟨false,60379⟩⟩, ⟨⟨true,6835⟩,⟨true,6273⟩⟩,
        ⟨⟨false,515⟩,⟨false,1053⟩⟩, ⟨⟨true,369⟩,⟨false,163⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6211077617141⟩,⟨false,6212615674471⟩⟩, [
        ⟨⟨false,6187746823783⟩,⟨false,6189300410118⟩⟩,
        ⟨⟨true,489141966860⟩,⟨true,488683564051⟩⟩,
        ⟨⟨false,46496377496⟩,⟨false,46562431532⟩⟩, ⟨⟨true,4564862581⟩,⟨true,4556086806⟩⟩,
        ⟨⟨false,465217864⟩,⟨false,466343354⟩⟩, ⟨⟨true,48524719⟩,⟨true,48382747⟩⟩,
        ⟨⟨false,5123510⟩,⟨false,5141592⟩⟩, ⟨⟨true,551496⟩,⟨true,548808⟩⟩,
        ⟨⟨false,59233⟩,⟨false,60055⟩⟩, ⟨⟨true,6812⟩,⟨true,6200⟩⟩,
        ⟨⟨false,494⟩,⟨false,1079⟩⟩, ⟨⟨true,385⟩,⟨false,195⟩⟩], [
        ⟨⟨false,6211077617141⟩,⟨false,6212615674471⟩⟩,
        ⟨⟨true,491428208573⟩,⟨true,490969931683⟩⟩,
        ⟨⟨false,46729851352⟩,⟨false,46796023624⟩⟩, ⟨⟨true,4589171087⟩,⟨true,4580369800⟩⟩,
        ⟨⟨false,467789547⟩,⟨false,468919130⟩⟩, ⟨⟨true,48800895⟩,⟨true,48658344⟩⟩,
        ⟨⟨false,5153355⟩,⟨false,5171524⟩⟩, ⟨⟨true,554766⟩,⟨true,552062⟩⟩,
        ⟨⟨false,59590⟩,⟨false,60411⟩⟩, ⟨⟨true,6851⟩,⟨true,6241⟩⟩,
        ⟨⟨false,499⟩,⟨false,1085⟩⟩, ⟨⟨true,385⟩,⟨false,195⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6234905478385⟩,⟨false,6236449072979⟩⟩, [
        ⟨⟨false,6211521656610⟩,⟨false,6213080848772⟩⟩,
        ⟨⟨true,487559527932⟩,⟨true,487099673647⟩⟩,
        ⟨⟨false,46602157782⟩,⟨false,46668387845⟩⟩, ⟨⟨true,4557760826⟩,⟨true,4548968166⟩⟩,
        ⟨⟨false,465696687⟩,⟨false,466823681⟩⟩, ⟨⟨true,48492320⟩,⟨true,48350178⟩⟩,
        ⟨⟨false,5125689⟩,⟨false,5143832⟩⟩, ⟨⟨true,551369⟩,⟨true,548633⟩⟩,
        ⟨⟨false,59219⟩,⟨false,60089⟩⟩, ⟨⟨true,6828⟩,⟨true,6168⟩⟩,
        ⟨⟨false,478⟩,⟨false,1111⟩⟩, ⟨⟨true,401⟩,⟨false,227⟩⟩], [
        ⟨⟨false,6234905478385⟩,⟨false,6236449072979⟩⟩,
        ⟨⟨true,489842209577⟩,⟨true,489382483027⟩⟩,
        ⟨⟨false,46835871683⟩,⟨false,46902220018⟩⟩, ⟨⟨true,4582053078⟩,⟨true,4573234894⟩⟩,
        ⟨⟨false,468269478⟩,⟨false,469400565⟩⟩, ⟨⟨true,48768420⟩,⟨true,48625698⟩⟩,
        ⟨⟨false,5155540⟩,⟨false,5173768⟩⟩, ⟨⟨true,554639⟩,⟨true,551887⟩⟩,
        ⟨⟨false,59576⟩,⟨false,60445⟩⟩, ⟨⟨true,6867⟩,⟨true,6209⟩⟩,
        ⟨⟨false,483⟩,⟨false,1117⟩⟩, ⟨⟨true,401⟩,⟨false,227⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6250664828104⟩,⟨false,6252212766287⟩⟩, [
        ⟨⟨false,6227228055519⟩,⟨false,6228791642901⟩⟩,
        ⟨⟨true,486273532974⟩,⟨true,485812625042⟩⟩,
        ⟨⟨false,46707752410⟩,⟨false,46774133273⟩⟩, ⟨⟨true,4549065189⟩,⟨true,4540254937⟩⟩,
        ⟨⟨false,466414823⟩,⟨false,467543706⟩⟩, ⟨⟨true,48432863⟩,⟨true,48290487⟩⟩,
        ⟨⟨false,5130602⟩,⟨false,5148812⟩⟩, ⟨⟨true,550981⟩,⟨true,548196⟩⟩,
        ⟨⟨false,59230⟩,⟨false,60148⟩⟩, ⟨⟨true,6844⟩,⟨true,6136⟩⟩,
        ⟨⟨false,462⟩,⟨false,1143⟩⟩, ⟨⟨true,417⟩,⟨false,259⟩⟩], [
        ⟨⟨false,6250664828104⟩,⟨false,6252212766287⟩⟩,
        ⟨⟨true,488551854113⟩,⟨true,488091075589⟩⟩,
        ⟨⟨false,46941826429⟩,⟨false,47008325649⟩⟩, ⟨⟨true,4573327613⟩,⟨true,4564491818⟩⟩,
        ⟨⟨false,468990092⟩,⟨false,470123072⟩⟩, ⟨⟨true,48708756⟩,⟨true,48565801⟩⟩,
        ⟨⟨false,5160475⟩,⟨false,5178769⟩⟩, ⟨⟨true,554250⟩,⟨true,551447⟩⟩,
        ⟨⟨false,59587⟩,⟨false,60504⟩⟩, ⟨⟨true,6883⟩,⟨true,6177⟩⟩,
        ⟨⟨false,467⟩,⟨false,1149⟩⟩, ⟨⟨true,417⟩,⟨false,259⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6261001657923⟩,⟨false,6262552895258⟩⟩, [
        ⟨⟨false,6237515963460⟩,⟨false,6239082886269⟩⟩,
        ⟨⟨true,485272961445⟩,⟨true,484811274672⟩⟩,
        ⟨⟨false,46805264007⟩,⟨false,46871769438⟩⟩, ⟨⟨true,4539542504⟩,⟨true,4530715232⟩⟩,
        ⟨⟨false,467346702⟩,⟨false,468477722⟩⟩, ⟨⟨true,48341505⟩,⟨true,48198831⟩⟩,
        ⟨⟨false,5139556⟩,⟨false,5157844⟩⟩, ⟨⟨true,550122⟩,⟨true,547284⟩⟩,
        ⟨⟨false,59293⟩,⟨false,60259⟩⟩, ⟨⟨true,6860⟩,⟨true,6104⟩⟩,
        ⟨⟨false,446⟩,⟨false,1175⟩⟩, ⟨⟨true,433⟩,⟨false,291⟩⟩], [
        ⟨⟨false,6261001657923⟩,⟨false,6262552895258⟩⟩,
        ⟨⟨true,487546504924⟩,⟨true,487084948773⟩⟩,
        ⟨⟨false,47039805558⟩,⟨false,47106429477⟩⟩, ⟨⟨true,4563759080⟩,⟨true,4554906230⟩⟩,
        ⟨⟨false,469926472⟩,⟨false,471061600⟩⟩, ⟨⟨true,48616954⟩,⟨true,48473699⟩⟩,
        ⟨⟨false,5169473⟩,⟨false,5187843⟩⟩, ⟨⟨true,553383⟩,⟨true,550530⟩⟩,
        ⟨⟨false,59650⟩,⟨false,60615⟩⟩, ⟨⟨true,6899⟩,⟨true,6145⟩⟩,
        ⟨⟨false,451⟩,⟨false,1181⟩⟩, ⟨⟨true,433⟩,⟨false,291⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6267725728775⟩,⟨false,6269279407087⟩⟩, [
        ⟨⟨false,6244197365292⟩,⟨false,6245766752902⟩⟩,
        ⟨⟨true,484519974942⟩,⟨true,484057714949⟩⟩,
        ⟨⟨false,46890255352⟩,⟨false,46956860899⟩⟩, ⟨⟨true,4529934579⟩,⟨true,4521091693⟩⟩,
        ⟨⟨false,468434513⟩,⟨false,469567812⟩⟩, ⟨⟨true,48218170⟩,⟨true,48075144⟩⟩,
        ⟨⟨false,5153543⟩,⟨false,5171918⟩⟩, ⟨⟨true,548550⟩,⟨true,545661⟩⟩,
        ⟨⟨false,59450⟩,⟨false,60465⟩⟩, ⟨⟨true,6863⟩,⟨true,6059⟩⟩,
        ⟨⟨false,430⟩,⟨false,1207⟩⟩, ⟨⟨true,449⟩,⟨false,323⟩⟩], [
        ⟨⟨false,6267725728775⟩,⟨false,6269279407087⟩⟩,
        ⟨⟨true,486788694742⟩,⟨true,486326566054⟩⟩,
        ⟨⟨false,47125343045⟩,⟨false,47192067259⟩⟩, ⟨⟨true,4554089221⟩,⟨true,4545220708⟩⟩,
        ⟨⟨false,471021320⟩,⟨false,472158733⟩⟩, ⟨⟨true,48492818⟩,⟨true,48349211⟩⟩,
        ⟨⟨false,5183550⟩,⟨false,5202008⟩⟩, ⟨⟨true,551805⟩,⟨true,548898⟩⟩,
        ⟨⟨false,59810⟩,⟨false,60824⟩⟩, ⟨⟨true,6902⟩,⟨true,6100⟩⟩,
        ⟨⟨false,435⟩,⟨false,1213⟩⟩, ⟨⟨true,449⟩,⟨false,323⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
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
    ⟨true, ⟨⟨false,5579690037402⟩,⟨false,5586424345692⟩⟩, [
        ⟨⟨false,5544575220098⟩,⟨false,5551315757957⟩⟩,
        ⟨⟨true,623386900966⟩,⟨true,622145355946⟩⟩,
        ⟨⟨false,69903622796⟩,⟨false,70098377221⟩⟩, ⟨⟨true,7892979780⟩,⟨true,7864767325⟩⟩,
        ⟨⟨false,886020433⟩,⟨false,889918201⟩⟩, ⟨⟨true,100468027⟩,⟨true,99946064⟩⟩,
        ⟨⟨false,11288676⟩,⟨false,11357080⟩⟩, ⟨⟨true,1285471⟩,⟨true,1276622⟩⟩,
        ⟨⟨false,144536⟩,⟨false,145696⟩⟩, ⟨⟨true,16550⟩,⟨true,16366⟩⟩,
        ⟨⟨false,1834⟩,⟨false,1903⟩⟩, ⟨⟨true,238⟩,⟨true,186⟩⟩], [
        ⟨⟨false,5579690037402⟩,⟨false,5586424345692⟩⟩,
        ⟨⟨true,627340113610⟩,⟨true,626096111032⟩⟩,
        ⟨⟨false,70348706291⟩,⟨false,70544098093⟩⟩, ⟨⟨true,7943300202⟩,⟨true,7914974646⟩⟩,
        ⟨⟨false,891691293⟩,⟨false,895606544⟩⟩, ⟨⟨true,101111865⟩,⟨true,100587390⟩⟩,
        ⟨⟨false,11361293⟩,⟨false,11430042⟩⟩, ⟨⟨true,1293749⟩,⟨true,1284856⟩⟩,
        ⟨⟨false,145471⟩,⟨false,146633⟩⟩, ⟨⟨true,16656⟩,⟨true,16474⟩⟩,
        ⟨⟨false,1847⟩,⟨false,1916⟩⟩, ⟨⟨true,241⟩,⟨true,186⟩⟩, ⟨⟨true,3⟩,⟨false,52⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,9090272992278⟩,⟨false,9100723144519⟩⟩, [
        ⟨⟨false,9038358477980⟩,⟨false,9048822209233⟩⟩,
        ⟨⟨true,965667983968⟩,⟨true,963771541195⟩⟩,
        ⟨⟨false,103368127125⟩,⟨false,103655981704⟩⟩,
        ⟨⟨true,11188872649⟩,⟨true,11148637933⟩⟩, ⟨⟨false,1208828911⟩,⟨false,1214196777⟩⟩,
        ⟨⟨true,132428573⟩,⟨true,131732982⟩⟩, ⟨⟨false,14423987⟩,⟨false,14512443⟩⟩,
        ⟨⟨true,1597521⟩,⟨true,1586370⟩⟩, ⟨⟨false,175170⟩,⟨false,176622⟩⟩,
        ⟨⟨true,19640⟩,⟨true,19381⟩⟩, ⟨⟨false,2112⟩,⟨false,2232⟩⟩, ⟨⟨true,294⟩,⟨true,190⟩⟩], [
        ⟨⟨false,9090272992278⟩,⟨false,9100723144519⟩⟩,
        ⟨⟨true,971270488461⟩,⟨true,969370862806⟩⟩,
        ⟨⟨false,103975268005⟩,⟨false,104263975662⟩⟩,
        ⟨⟨true,11255186663⟩,⟨true,11214803161⟩⟩, ⟨⟨false,1216073808⟩,⟨false,1221464116⟩⟩,
        ⟨⟨true,133228561⟩,⟨true,132529822⟩⟩, ⟨⟨false,14511996⟩,⟨false,14600870⟩⟩,
        ⟨⟨true,1607333⟩,⟨true,1596133⟩⟩, ⟨⟨false,176259⟩,⟨false,177709⟩⟩,
        ⟨⟨true,19762⟩,⟨true,19503⟩⟩, ⟨⟨false,2125⟩,⟨false,2248⟩⟩, ⟨⟨true,297⟩,⟨true,190⟩⟩,
        ⟨⟨true,19⟩,⟨false,84⟩⟩, ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,11279408615806⟩,⟨false,11291851057287⟩⟩, [
        ⟨⟨false,11219885286647⟩,⟨false,11232346931971⟩⟩,
        ⟨⟨true,1147659761342⟩,⟨true,1145424381170⟩⟩,
        ⟨⟨false,118531947275⟩,⟨false,118862780362⟩⟩,
        ⟨⟨true,12462666066⟩,⟨true,12417582252⟩⟩, ⟨⟨false,1315273584⟩,⟨false,1321155319⟩⟩,
        ⟨⟨true,141431119⟩,⟨true,140683117⟩⟩, ⟨⟨false,15178257⟩,⟨false,15271950⟩⟩,
        ⟨⟨true,1661757⟩,⟨true,1650065⟩⟩, ⟨⟨false,180541⟩,⟨false,182087⟩⟩,
        ⟨⟨true,20127⟩,⟨true,19814⟩⟩, ⟨⟨false,2125⟩,⟨false,2295⟩⟩, ⟨⟨true,326⟩,⟨true,174⟩⟩], [
        ⟨⟨false,11279408615806⟩,⟨false,11291851057287⟩⟩,
        ⟨⟨true,1153899151347⟩,⟨true,1151660430923⟩⟩,
        ⟨⟨false,119192500129⟩,⟨false,119524253149⟩⟩,
        ⟨⟨true,12533481347⟩,⟨true,12488238533⟩⟩, ⟨⟨false,1322896971⟩,⟨false,1328802407⟩⟩,
        ⟨⟨true,142263218⟩,⟨true,141511926⟩⟩, ⟨⟨false,15268972⟩,⟨false,15363099⟩⟩,
        ⟨⟨true,1671800⟩,⟨true,1660057⟩⟩, ⟨⟨false,181650⟩,⟨false,183193⟩⟩,
        ⟨⟨true,20251⟩,⟨true,19937⟩⟩, ⟨⟨false,2138⟩,⟨false,2311⟩⟩, ⟨⟨true,329⟩,⟨true,174⟩⟩,
        ⟨⟨true,35⟩,⟨false,116⟩⟩, ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,12632385440851⟩,⟨false,12645858533797⟩⟩, [
        ⟨⟨false,12569657352346⟩,⟨false,12583153220816⟩⟩,
        ⟨⟨true,1240522012191⟩,⟨true,1238113998172⟩⟩,
        ⟨⟨false,124920667298⟩,⟨false,125270569719⟩⟩,
        ⟨⟨true,12906443795⟩,⟨true,12859533114⟩⟩, ⟨⟨false,1345954673⟩,⟨false,1351999329⟩⟩,
        ⟨⟨true,143582323⟩,⟨true,142820373⟩⟩, ⟨⟨false,15327619⟩,⟨false,15422501⟩⟩,
        ⟨⟨true,1672344⟩,⟨true,1660520⟩⟩, ⟨⟨false,181255⟩,⟨false,182854⟩⟩,
        ⟨⟨true,20203⟩,⟨true,19841⟩⟩, ⟨⟨false,2109⟩,⟨false,2327⟩⟩, ⟨⟨true,358⟩,⟨true,158⟩⟩], [
        ⟨⟨false,12632385440851⟩,⟨false,12645858533797⟩⟩,
        ⟨⟨true,1246983106150⟩,⟨true,1244571743990⟩⟩,
        ⟨⟨false,125596610826⟩,⟨false,125947451817⟩⟩,
        ⟨⟨true,12978333798⟩,⟨true,12931261527⟩⟩, ⟨⟨false,1353652996⟩,⟨false,1359721625⟩⟩,
        ⟨⟨true,144419703⟩,⟨true,143654433⟩⟩, ⟨⟨false,15418706⟩,⟨false,15514024⟩⟩,
        ⟨⟨true,1682411⟩,⟨true,1670537⟩⟩, ⟨⟨false,182366⟩,⟨false,183960⟩⟩,
        ⟨⟨true,20328⟩,⟨true,19964⟩⟩, ⟨⟨false,2122⟩,⟨false,2343⟩⟩, ⟨⟨true,361⟩,⟨true,158⟩⟩,
        ⟨⟨true,51⟩,⟨false,148⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,13461152168064⟩,⟨false,13475133730548⟩⟩, [
        ⟨⟨false,13397206847111⟩,⟨false,13411213144096⟩⟩,
        ⟨⟨true,1285285830245⟩,⟨true,1282791132391⟩⟩,
        ⟨⟨false,127347339032⟩,⟨false,127705257497⟩⟩,
        ⟨⟨true,13039650834⟩,⟨true,12992116129⟩⟩, ⟨⟨false,1353239479⟩,⟨false,1359328971⟩⟩,
        ⟨⟨true,143987847⟩,⟨true,143222794⟩⟩, ⟨⟨false,15349948⟩,⟨false,15445068⟩⟩,
        ⟨⟨true,1673627⟩,⟨true,1661743⟩⟩, ⟨⟨false,181303⟩,⟨false,182950⟩⟩,
        ⟨⟨true,20235⟩,⟨true,19825⟩⟩, ⟨⟨false,2093⟩,⟨false,2359⟩⟩, ⟨⟨true,390⟩,⟨true,142⟩⟩], [
        ⟨⟨false,13461152168064⟩,⟨false,13475133730548⟩⟩,
        ⟨⟨true,1291813415476⟩,⟨true,1289315382723⟩⟩,
        ⟨⟨false,128026936686⟩,⟨false,128385798284⟩⟩,
        ⟨⟨true,13111743256⟩,⟨true,13064046406⟩⟩, ⟨⟨false,1360949011⟩,⟨false,1367062526⟩⟩,
        ⟨⟨true,144825856⟩,⟨true,144057478⟩⟩, ⟨⟨false,15441072⟩,⟨false,15536626⟩⟩,
        ⟨⟨true,1683696⟩,⟨true,1671762⟩⟩, ⟨⟨false,182414⟩,⟨false,184056⟩⟩,
        ⟨⟨true,20360⟩,⟨true,19948⟩⟩, ⟨⟨false,2106⟩,⟨false,2375⟩⟩, ⟨⟨true,393⟩,⟨true,142⟩⟩,
        ⟨⟨true,67⟩,⟨false,180⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,13964303370452⟩,⟨false,13978519079082⟩⟩, [
        ⟨⟨false,13899965487842⟩,⟨false,13914206853024⟩⟩,
        ⟨⟨true,1305046755543⟩,⟨true,1302508863107⟩⟩,
        ⟨⟨false,128129664757⟩,⟨false,128490696700⟩⟩,
        ⟨⟨true,13071216294⟩,⟨true,13023498426⟩⟩, ⟨⟨false,1354511333⟩,⟨false,1360610726⟩⟩,
        ⟨⟨true,144040411⟩,⟨true,143274816⟩⟩, ⟨⟨false,15352075⟩,⟨false,15447262⟩⟩,
        ⟨⟨true,1673741⟩,⟨true,1661807⟩⟩, ⟨⟨false,181287⟩,⟨false,182982⟩⟩,
        ⟨⟨true,20267⟩,⟨true,19809⟩⟩, ⟨⟨false,2077⟩,⟨false,2391⟩⟩, ⟨⟨true,422⟩,⟨true,126⟩⟩], [
        ⟨⟨false,13964303370452⟩,⟨false,13978519079082⟩⟩,
        ⟨⟨true,1311590080546⟩,⟨true,1309048860524⟩⟩,
        ⟨⟨false,128809900605⟩,⟨false,129171876623⟩⟩,
        ⟨⟨true,13143334917⟩,⟨true,13095454816⟩⟩, ⟨⟨false,1362221943⟩,⟨false,1368345365⟩⟩,
        ⟨⟨true,144878464⟩,⟨true,144109544⟩⟩, ⟨⟨false,15443200⟩,⟨false,15538822⟩⟩,
        ⟨⟨true,1683810⟩,⟨true,1671827⟩⟩, ⟨⟨false,182398⟩,⟨false,184088⟩⟩,
        ⟨⟨true,20392⟩,⟨true,19932⟩⟩, ⟨⟨false,2090⟩,⟨false,2407⟩⟩, ⟨⟨true,425⟩,⟨true,126⟩⟩,
        ⟨⟨true,83⟩,⟨false,212⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,14267056736329⟩,⟨false,14281368498764⟩⟩, [
        ⟨⟨false,14202625812029⟩,⟨false,14216963577011⟩⟩,
        ⟨⟨true,1312443109079⟩,⟨true,1309883597155⟩⟩,
        ⟨⟨false,128314846409⟩,⟨false,128676926665⟩⟩,
        ⟨⟨true,13076032229⟩,⟨true,13028273700⟩⟩, ⟨⟨false,1354637316⟩,⟨false,1360738184⟩⟩,
        ⟨⟨true,144043869⟩,⟨true,143278189⟩⟩, ⟨⟨false,15352143⟩,⟨false,15447381⟩⟩,
        ⟨⟨true,1673773⟩,⟨true,1661791⟩⟩, ⟨⟨false,181271⟩,⟨false,183014⟩⟩,
        ⟨⟨true,20299⟩,⟨true,19793⟩⟩, ⟨⟨false,2061⟩,⟨false,2423⟩⟩, ⟨⟨true,454⟩,⟨true,110⟩⟩], [
        ⟨⟨false,14267056736329⟩,⟨false,14281368498764⟩⟩,
        ⟨⟨true,1318988831422⟩,⟨true,1316425993662⟩⟩,
        ⟨⟨false,128995145552⟩,⟨false,129358170035⟩⟩,
        ⟨⟨true,13148152568⟩,⟨true,13100231791⟩⟩, ⟨⟨false,1362347972⟩,⟨false,1368472871⟩⟩,
        ⟨⟨true,144881922⟩,⟨true,144112918⟩⟩, ⟨⟨false,15443268⟩,⟨false,15538941⟩⟩,
        ⟨⟨true,1683842⟩,⟨true,1671811⟩⟩, ⟨⟨false,182382⟩,⟨false,184120⟩⟩,
        ⟨⟨true,20424⟩,⟨true,19916⟩⟩, ⟨⟨false,2074⟩,⟨false,2439⟩⟩, ⟨⟨true,457⟩,⟨true,110⟩⟩,
        ⟨⟨true,99⟩,⟨false,244⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,14447609317486⟩,⟨false,14461951638400⟩⟩, [
        ⟨⟨false,14383168617440⟩,⟨false,14397537011935⟩⟩,
        ⟨⟨true,1314156621074⟩,⟨true,1311586037191⟩⟩,
        ⟨⟨false,128334207658⟩,⟨false,128696524785⟩⟩,
        ⟨⟨true,13076278974⟩,⟨true,13028516002⟩⟩, ⟨⟨false,1354640501⟩,⟨false,1360741487⟩⟩,
        ⟨⟨true,144043942⟩,⟨true,143278214⟩⟩, ⟨⟨false,15352127⟩,⟨false,15447413⟩⟩,
        ⟨⟨true,1673805⟩,⟨true,1661775⟩⟩, ⟨⟨false,181255⟩,⟨false,183046⟩⟩,
        ⟨⟨true,20331⟩,⟨true,19777⟩⟩, ⟨⟨false,2045⟩,⟨false,2455⟩⟩, ⟨⟨true,486⟩,⟨true,94⟩⟩], [
        ⟨⟨false,14447609317486⟩,⟨false,14461951638400⟩⟩,
        ⟨⟨true,1320702465674⟩,⟨true,1318128555968⟩⟩,
        ⟨⟨false,129014508416⟩,⟨false,129377769783⟩⟩,
        ⟨⟨true,13148399335⟩,⟨true,13100474114⟩⟩, ⟨⟨false,1362351157⟩,⟨false,1368476175⟩⟩,
        ⟨⟨true,144881995⟩,⟨true,144112943⟩⟩, ⟨⟨false,15443252⟩,⟨false,15538973⟩⟩,
        ⟨⟨true,1683874⟩,⟨true,1671795⟩⟩, ⟨⟨false,182366⟩,⟨false,184152⟩⟩,
        ⟨⟨true,20456⟩,⟨true,19900⟩⟩, ⟨⟨false,2058⟩,⟨false,2471⟩⟩, ⟨⟨true,489⟩,⟨true,94⟩⟩,
        ⟨⟨true,115⟩,⟨false,276⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,14554321152425⟩,⟨false,14568680534500⟩⟩, [
        ⟨⟨false,14489877794167⟩,⟨false,14504263278406⟩⟩,
        ⟨⟨true,1313566119940⟩,⟨true,1310989197897⟩⟩,
        ⟨⟨false,128339456189⟩,⟨false,128701851701⟩⟩,
        ⟨⟨true,13076226447⟩,⟨true,13028462326⟩⟩, ⟨⟨false,1354641048⟩,⟨false,1360742092⟩⟩,
        ⟨⟨true,144043955⟩,⟨true,143278179⟩⟩, ⟨⟨false,15352111⟩,⟨false,15447445⟩⟩,
        ⟨⟨true,1673822⟩,⟨true,1661744⟩⟩, ⟨⟨false,181239⟩,⟨false,183078⟩⟩,
        ⟨⟨true,20348⟩,⟨true,19746⟩⟩, ⟨⟨false,2029⟩,⟨false,2487⟩⟩, ⟨⟨true,503⟩,⟨true,63⟩⟩], [
        ⟨⟨false,14554321152425⟩,⟨false,14568680534500⟩⟩,
        ⟨⟨true,1320111937868⟩,⟨true,1317531690247⟩⟩,
        ⟨⟨false,129019757234⟩,⟨false,129383096985⟩⟩,
        ⟨⟨true,13148346805⟩,⟨true,13100420436⟩⟩, ⟨⟨false,1362351704⟩,⟨false,1368476780⟩⟩,
        ⟨⟨true,144882008⟩,⟨true,144112908⟩⟩, ⟨⟨false,15443236⟩,⟨false,15539005⟩⟩,
        ⟨⟨true,1683891⟩,⟨true,1671764⟩⟩, ⟨⟨false,182350⟩,⟨false,184184⟩⟩,
        ⟨⟨true,20473⟩,⟨true,19869⟩⟩, ⟨⟨false,2042⟩,⟨false,2503⟩⟩, ⟨⟨true,506⟩,⟨true,63⟩⟩,
        ⟨⟨true,131⟩,⟨false,308⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,14616825363269⟩,⟨false,14631204650358⟩⟩, [
        ⟨⟨false,14552368029466⟩,⟨false,14566773491982⟩⟩,
        ⟨⟨true,1312276410086⟩,⟨true,1309695332538⟩⟩,
        ⟨⟨false,128367250185⟩,⟨false,128729806138⟩⟩,
        ⟨⟨true,13075603463⟩,⟨true,13027834007⟩⟩, ⟨⟨false,1354655486⟩,⟨false,1360756728⟩⟩,
        ⟨⟨true,144043632⟩,⟨true,143277806⟩⟩, ⟨⟨false,15352098⟩,⟨false,15447480⟩⟩,
        ⟨⟨true,1673838⟩,⟨true,1661712⟩⟩, ⟨⟨false,181223⟩,⟨false,183110⟩⟩,
        ⟨⟨true,20364⟩,⟨true,19714⟩⟩, ⟨⟨false,2013⟩,⟨false,2519⟩⟩, ⟨⟨true,519⟩,⟨true,31⟩⟩], [
        ⟨⟨false,14616825363269⟩,⟨false,14631204650358⟩⟩,
        ⟨⟨true,1318821914721⟩,⟨true,1316237512448⟩⟩,
        ⟨⟨false,129047558498⟩,⟨false,129411058689⟩⟩,
        ⟨⟨true,13147723645⟩,⟨true,13099791944⟩⟩, ⟨⟨false,1362366146⟩,⟨false,1368491421⟩⟩,
        ⟨⟨true,144881685⟩,⟨true,144112535⟩⟩, ⟨⟨false,15443223⟩,⟨false,15539040⟩⟩,
        ⟨⟨true,1683907⟩,⟨true,1671732⟩⟩, ⟨⟨false,182334⟩,⟨false,184216⟩⟩,
        ⟨⟨true,20489⟩,⟨true,19837⟩⟩, ⟨⟨false,2026⟩,⟨false,2535⟩⟩, ⟨⟨true,522⟩,⟨true,31⟩⟩,
        ⟨⟨true,147⟩,⟨false,340⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,14653110539486⟩,⟨false,14667507302587⟩⟩, [
        ⟨⟨false,14588629499901⟩,⟨false,14603052512340⟩⟩,
        ⟨⟨true,1310977304184⟩,⟨true,1308393384424⟩⟩,
        ⟨⟨false,128414478743⟩,⟨false,128777220254⟩⟩,
        ⟨⟨true,13073861549⟩,⟨true,13026082394⟩⟩, ⟨⟨false,1354720608⟩,⟨false,1360822359⟩⟩,
        ⟨⟨true,144041188⟩,⟨true,143275293⟩⟩, ⟨⟨false,15352166⟩,⟨false,15447599⟩⟩,
        ⟨⟨true,1673854⟩,⟨true,1661680⟩⟩, ⟨⟨false,181207⟩,⟨false,183142⟩⟩,
        ⟨⟨true,20380⟩,⟨true,19682⟩⟩, ⟨⟨false,1997⟩,⟨false,2551⟩⟩, ⟨⟨true,535⟩,⟨false,1⟩⟩], [
        ⟨⟨false,14653110539486⟩,⟨false,14667507302587⟩⟩,
        ⟨⟨true,1317521934563⟩,⟨true,1314934691215⟩⟩,
        ⟨⟨false,129094819759⟩,⟨false,129458505505⟩⟩,
        ⟨⟨true,13145980495⟩,⟨true,13098039090⟩⟩, ⟨⟨false,1362431315⟩,⟨false,1368557100⟩⟩,
        ⟨⟨true,144879239⟩,⟨true,144110021⟩⟩, ⟨⟨false,15443291⟩,⟨false,15539159⟩⟩,
        ⟨⟨true,1683923⟩,⟨true,1671700⟩⟩, ⟨⟨false,182318⟩,⟨false,184248⟩⟩,
        ⟨⟨true,20505⟩,⟨true,19805⟩⟩, ⟨⟨false,2010⟩,⟨false,2567⟩⟩, ⟨⟨true,538⟩,⟨false,1⟩⟩,
        ⟨⟨true,163⟩,⟨false,372⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,14673987749839⟩,⟨false,14688398070502⟩⟩, [
        ⟨⟨false,14609479204413⟩,⟨false,14623915831458⟩⟩,
        ⟨⟨true,1309911977513⟩,⟨true,1307326069687⟩⟩,
        ⟨⟨false,128469308331⟩,⟨false,128832225554⟩⟩,
        ⟨⟨true,13071018930⟩,⟨true,13023227013⟩⟩, ⟨⟨false,1354869029⟩,⟨false,1360971668⟩⟩,
        ⟨⟨true,144033405⟩,⟨true,143267410⟩⟩, ⟨⟨false,15352555⟩,⟨false,15448041⟩⟩,
        ⟨⟨true,1673856⟩,⟨true,1661634⟩⟩, ⟨⟨false,181191⟩,⟨false,183174⟩⟩,
        ⟨⟨true,20396⟩,⟨true,19650⟩⟩, ⟨⟨false,1981⟩,⟨false,2583⟩⟩, ⟨⟨true,551⟩,⟨false,33⟩⟩], [
        ⟨⟨false,14673987749839⟩,⟨false,14688398070502⟩⟩,
        ⟨⟨true,1316455181910⟩,⟨true,1313865951503⟩⟩,
        ⟨⟨false,129149723808⟩,⟨false,129513585310⟩⟩,
        ⟨⟨true,13143133957⟩,⟨true,13095179786⟩⟩, ⟨⟨false,1362579943⟩,⟨false,1368706617⟩⟩,
        ⟨⟨true,144871447⟩,⟨true,144102128⟩⟩, ⟨⟨false,15443680⟩,⟨false,15539602⟩⟩,
        ⟨⟨true,1683925⟩,⟨true,1671654⟩⟩, ⟨⟨false,182302⟩,⟨false,184280⟩⟩,
        ⟨⟨true,20521⟩,⟨true,19773⟩⟩, ⟨⟨false,1994⟩,⟨false,2599⟩⟩, ⟨⟨true,554⟩,⟨false,33⟩⟩,
        ⟨⟨true,179⟩,⟨false,404⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,14685893012085⟩,⟨false,14700313116002⟩⟩, [
        ⟨⟨false,14621358044330⟩,⟨false,14635804491857⟩⟩,
        ⟨⟨true,1309122685009⟩,⟨true,1306535355360⟩⟩,
        ⟨⟨false,128521980496⟩,⟨false,128885049111⟩⟩,
        ⟨⟨true,13067488530⟩,⟨true,13019682661⟩⟩, ⟨⟨false,1355106680⟩,⟨false,1361210534⟩⟩,
        ⟨⟨true,144017360⟩,⟨true,143251220⟩⟩, ⟨⟨false,15353623⟩,⟨false,15449163⟩⟩,
        ⟨⟨true,1673806⟩,⟨true,1661534⟩⟩, ⟨⟨false,181175⟩,⟨false,183206⟩⟩,
        ⟨⟨true,20412⟩,⟨true,19618⟩⟩, ⟨⟨false,1965⟩,⟨false,2615⟩⟩, ⟨⟨true,567⟩,⟨false,65⟩⟩], [
        ⟨⟨false,14685893012085⟩,⟨false,14700313116002⟩⟩,
        ⟨⟨true,1315664118378⟩,⟨true,1313073466799⟩⟩,
        ⟨⟨false,129202515194⟩,⟨false,129566528179⟩⟩,
        ⟨⟨true,13139595496⟩,⟨true,13091627358⟩⟩, ⟨⟨false,1362818142⟩,⟨false,1368946033⟩⟩,
        ⟨⟨true,144855365⟩,⟨true,144085901⟩⟩, ⟨⟨false,15444751⟩,⟨false,15540727⟩⟩,
        ⟨⟨true,1683875⟩,⟨true,1671554⟩⟩, ⟨⟨false,182286⟩,⟨false,184312⟩⟩,
        ⟨⟨true,20537⟩,⟨true,19741⟩⟩, ⟨⟨false,1978⟩,⟨false,2631⟩⟩, ⟨⟨true,570⟩,⟨false,65⟩⟩,
        ⟨⟨true,195⟩,⟨false,436⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,14692621674396⟩,⟨false,14707048498380⟩⟩, [
        ⟨⟨false,14628064085083⟩,⟨false,14642517273418⟩⟩,
        ⟨⟨true,1308573628805⟩,⟨true,1305985287275⟩⟩,
        ⟨⟨false,128567064488⟩,⟨false,128930256095⟩⟩,
        ⟨⟨true,13063775876⟩,⟨true,13015956397⟩⟩, ⟨⟨false,1355413300⟩,⟨false,1361518583⟩⟩,
        ⟨⟨true,143991985⟩,⟨true,143225658⟩⟩, ⟨⟨false,15355710⟩,⟨false,15451310⟩⟩,
        ⟨⟨true,1673654⟩,⟨true,1661333⟩⟩, ⟨⟨false,181165⟩,⟨false,183244⟩⟩,
        ⟨⟨true,20428⟩,⟨true,19586⟩⟩, ⟨⟨false,1949⟩,⟨false,2647⟩⟩, ⟨⟨true,583⟩,⟨false,97⟩⟩], [
        ⟨⟨false,14692621674396⟩,⟨false,14707048498380⟩⟩,
        ⟨⟨true,1315113199228⟩,⟨true,1312521535834⟩⟩,
        ⟨⟨false,129247753045⟩,⟨false,129611889167⟩⟩,
        ⟨⟨true,13135870097⟩,⟨true,13087888328⟩⟩, ⟨⟨false,1363125821⟩,⟨false,1369255144⟩⟩,
        ⟨⟨true,144829898⟩,⟨true,144060252⟩⟩, ⟨⟨false,15446844⟩,⟨false,15542882⟩⟩,
        ⟨⟨true,1683723⟩,⟨true,1671353⟩⟩, ⟨⟨false,182276⟩,⟨false,184350⟩⟩,
        ⟨⟨true,20553⟩,⟨true,19709⟩⟩, ⟨⟨false,1962⟩,⟨false,2663⟩⟩, ⟨⟨true,586⟩,⟨false,97⟩⟩,
        ⟨⟨true,211⟩,⟨false,468⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,14696390810024⟩,⟨false,14710822082685⟩⟩, [
        ⟨⟨false,14631815324555⟩,⟨false,14646272970915⟩⟩,
        ⟨⟨true,1308208318274⟩,⟨true,1305619269850⟩⟩,
        ⟨⟨false,128602713644⟩,⟨false,128966001480⟩⟩,
        ⟨⟨true,13060289874⟩,⟨true,13012458082⟩⟩, ⟨⟨false,1355754884⟩,⟨false,1361861681⟩⟩,
        ⟨⟨true,143958466⟩,⟨true,143191918⟩⟩, ⟨⟨false,15358987⟩,⟨false,15454654⟩⟩,
        ⟨⟨true,1673353⟩,⟨true,1660981⟩⟩, ⟨⟨false,181173⟩,⟨false,183300⟩⟩,
        ⟨⟨true,20444⟩,⟨true,19554⟩⟩, ⟨⟨false,1933⟩,⟨false,2679⟩⟩, ⟨⟨true,599⟩,⟨false,129⟩⟩], [
        ⟨⟨false,14696390810024⟩,⟨false,14710822082685⟩⟩,
        ⟨⟨true,1314746138637⟩,⟨true,1312153767895⟩⟩,
        ⟨⟨false,129283573695⟩,⟨false,129647806229⟩⟩,
        ⟨⟨true,13132367255⟩,⟨true,13084373138⟩⟩, ⟨⟨false,1363469062⟩,⟨false,1369599903⟩⟩,
        ⟨⟨true,144796214⟩,⟨true,144026350⟩⟩, ⟨⟨false,15450137⟩,⟨false,15546243⟩⟩,
        ⟨⟨true,1683419⟩,⟨true,1671000⟩⟩, ⟨⟨false,182284⟩,⟨false,184406⟩⟩,
        ⟨⟨true,20569⟩,⟨true,19677⟩⟩, ⟨⟨false,1946⟩,⟨false,2695⟩⟩, ⟨⟨true,602⟩,⟨false,129⟩⟩,
        ⟨⟨true,227⟩,⟨false,500⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,14698483370709⟩,⟨false,14712917502783⟩⟩, [
        ⟨⟨false,14633894534128⟩,⟨false,14648355042324⟩⟩,
        ⟨⟨true,1307973426409⟩,⟨true,1305383894609⟩⟩,
        ⟨⟨false,128629291062⟩,⟨false,128992652058⟩⟩,
        ⟨⟨true,13057278053⟩,⟨true,13009435755⟩⟩, ⟨⟨false,1356096709⟩,⟨false,1362204986⟩⟩,
        ⟨⟨true,143919628⟩,⟨true,143152842⟩⟩, ⟨⟨false,15363390⟩,⟨false,15459127⟩⟩,
        ⟨⟨true,1672872⟩,⟨true,1660448⟩⟩, ⟨⟨false,181206⟩,⟨false,183383⟩⟩,
        ⟨⟨true,20460⟩,⟨true,19522⟩⟩, ⟨⟨false,1917⟩,⟨false,2711⟩⟩, ⟨⟨true,615⟩,⟨false,161⟩⟩], [
        ⟨⟨false,14698483370709⟩,⟨false,14712917502783⟩⟩,
        ⟨⟨true,1314509733753⟩,⟨true,1311916878843⟩⟩,
        ⟨⟨false,129310322843⟩,⟨false,129674628753⟩⟩,
        ⟨⟨true,13129335916⟩,⟨true,13081331248⟩⟩, ⟨⟨false,1363813110⟩,⟨false,1369945437⟩⟩,
        ⟨⟨true,144757121⟩,⟨true,143987020⟩⟩, ⟨⟨false,15454566⟩,⟨false,15550745⟩⟩,
        ⟨⟨true,1682934⟩,⟨true,1670465⟩⟩, ⟨⟨false,182319⟩,⟨false,184489⟩⟩,
        ⟨⟨true,20585⟩,⟨true,19645⟩⟩, ⟨⟨false,1930⟩,⟨false,2727⟩⟩, ⟨⟨true,618⟩,⟨false,161⟩⟩,
        ⟨⟨true,243⟩,⟨false,532⟩⟩, ⟨⟨true,385⟩,⟨false,383⟩⟩, ⟨⟨true,256⟩,⟨false,512⟩⟩]⟩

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
        (hz : (⟨⟨true,539938745783⟩,⟨true,530121677678⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,539938745783⟩,⟨true,530121677678⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z28B1
