import Discharge.CalEarly.P3Z52D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z52B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z52D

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

private def midA : Iv := ⟨⟨false,22546317297832⟩,⟨false,22548354425051⟩⟩
private def halfA : Iv := ⟨⟨false,4010798432373⟩,⟨false,4010861517864⟩⟩
private def midB : Iv := ⟨⟨false,30664585479311⟩,⟨false,30665635585666⟩⟩
private def halfB : Iv := ⟨⟨false,4106419642750⟩,⟨false,4107469749105⟩⟩
private def midDiff : Iv := ⟨⟨true,8118268181480⟩,⟨true,8117281160612⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4137125348079⟩,⟨true,4137072840010⟩⟩,
    ⟨⟨false,131985279005⟩,⟨false,131986198452⟩⟩, ⟨⟨false,1173572356⟩,⟨false,1173663128⟩⟩,
    ⟨⟨true,13620780⟩,⟨true,13620661⟩⟩, ⟨⟨true,1041923⟩,⟨true,1041832⟩⟩,
    ⟨⟨false,10944⟩,⟨false,10947⟩⟩, ⟨⟨false,1349⟩,⟨false,1352⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4137072582661⟩,⟨false,4137125641324⟩⟩,
    ⟨⟨false,130522403771⟩,⟨false,130558387327⟩⟩, ⟨⟨false,1431775420⟩,⟨false,1432441355⟩⟩,
    ⟨⟨true,11981066⟩,⟨true,11968815⟩⟩, ⟨⟨true,1262413⟩,⟨true,1261179⟩⟩,
    ⟨⟨false,5021⟩,⟨false,5042⟩⟩, ⟨⟨false,1901⟩,⟨false,1909⟩⟩, ⟨⟨false,21⟩,⟨false,25⟩⟩,
    ⟨⟨true,5⟩,⟨true,2⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1804382752916⟩,⟨false,1804974438023⟩⟩, [
        ⟨⟨false,1793067018711⟩,⟨false,1793664064491⟩⟩,
        ⟨⟨true,201059684505⟩,⟨true,200900224948⟩⟩,
        ⟨⟨false,22540401060⟩,⟨false,22568907394⟩⟩, ⟨⟨true,2536838551⟩,⟨true,2532417102⟩⟩,
        ⟨⟨false,284901908⟩,⟨false,285539427⟩⟩, ⟨⟨true,32182793⟩,⟨true,32094834⟩⟩,
        ⟨⟨false,3620307⟩,⟨false,3632119⟩⟩, ⟨⟨true,410466⟩,⟨true,408889⟩⟩,
        ⟨⟨false,46228⟩,⟨false,46458⟩⟩, ⟨⟨true,5283⟩,⟨true,5214⟩⟩,
        ⟨⟨false,570⟩,⟨false,622⟩⟩, ⟨⟨true,93⟩,⟨true,42⟩⟩], [
        ⟨⟨false,1804382752916⟩,⟨false,1804974438023⟩⟩,
        ⟨⟨true,202331028898⟩,⟨true,202171559369⟩⟩,
        ⟨⟨false,22683429836⟩,⟨false,22712007625⟩⟩, ⟨⟨true,2552967333⟩,⟨true,2548529753⟩⟩,
        ⟨⟨false,286719444⟩,⟨false,287359711⟩⟩, ⟨⟨true,32388501⟩,⟨true,32300122⟩⟩,
        ⟨⟨false,3643523⟩,⟨false,3655394⟩⟩, ⟨⟨true,413103⟩,⟨true,411519⟩⟩,
        ⟨⟨false,46527⟩,⟨false,46759⟩⟩, ⟨⟨true,5319⟩,⟨true,5246⟩⟩,
        ⟨⟨false,574⟩,⟨false,625⟩⟩, ⟨⟨true,93⟩,⟨true,43⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3120449322414⟩,⟨false,3121422646118⟩⟩, [
        ⟨⟨false,3102872010164⟩,⟨false,3103854604994⟩⟩,
        ⟨⟨true,328904244010⟩,⟨true,328639626476⟩⟩,
        ⟨⟨false,35021094526⟩,⟨false,35066642392⟩⟩, ⟨⟨true,3760816066⟩,⟨true,3754047698⟩⟩,
        ⟨⟨false,404691349⟩,⟨false,405627225⟩⟩, ⟨⟨true,43985910⟩,⟨true,43861753⟩⟩,
        ⟨⟨false,4778164⟩,⟨false,4794261⟩⟩, ⟨⟨true,525103⟩,⟨true,523001⟩⟩,
        ⟨⟨false,57476⟩,⟨false,57803⟩⟩, ⟨⟨true,6428⟩,⟨true,6305⟩⟩,
        ⟨⟨false,657⟩,⟨false,759⟩⟩, ⟨⟨true,129⟩,⟨true,29⟩⟩], [
        ⟨⟨false,3120449322414⟩,⟨false,3121422646118⟩⟩,
        ⟨⟨true,330788444873⟩,⟨true,330523859047⟩⟩,
        ⟨⟨false,35224222730⟩,⟨false,35269872210⟩⟩, ⟨⟨true,3782854869⟩,⟨true,3776063973⟩⟩,
        ⟨⟨false,407089812⟩,⟨false,408029408⟩⟩, ⟨⟨true,44249011⟩,⟨true,44124304⟩⟩,
        ⟨⟨false,4807033⟩,⟨false,4823207⟩⟩, ⟨⟨true,528302⟩,⟨true,526188⟩⟩,
        ⟨⟨false,57828⟩,⟨false,58160⟩⟩, ⟨⟨true,6469⟩,⟨true,6342⟩⟩,
        ⟨⟨false,663⟩,⟨false,762⟩⟩, ⟨⟨true,129⟩,⟨true,30⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,4072406995598⟩,⟨false,4073620307599⟩⟩, [
        ⟨⟨false,4051548923914⟩,⟨false,4052774180081⟩⟩,
        ⟨⟨true,407655160952⟩,⟨true,407321513893⟩⟩,
        ⟨⟨false,41563555030⟩,⟨false,41619027735⟩⟩, ⟨⟨true,4307386160⟩,⟨true,4299431578⟩⟩,
        ⟨⟨false,450267765⟩,⟨false,451333628⟩⟩, ⟨⟨true,47817456⟩,⟨true,47679723⟩⟩,
        ⟨⟨false,5098746⟩,⟨false,5116241⟩⟩, ⟨⟨true,552236⟩,⟨true,549969⟩⟩,
        ⟨⟨false,59729⟩,⟨false,60116⟩⟩, ⟨⟨true,6645⟩,⟨true,6474⟩⟩,
        ⟨⟨false,648⟩,⟨false,800⟩⟩, ⟨⟨true,161⟩,⟨true,13⟩⟩], [
        ⟨⟨false,4072406995598⟩,⟨false,4073620307599⟩⟩,
        ⟨⟨true,409812807659⟩,⟨true,409479234667⟩⟩,
        ⟨⟨false,41789538153⟩,⟨false,41845124418⟩⟩, ⟨⟨true,4331341889⟩,⟨true,4323362453⟩⟩,
        ⟨⟨false,452827000⟩,⟨false,453896891⟩⟩, ⟨⟨true,48094118⟩,⟨true,47955806⟩⟩,
        ⟨⟨false,5128753⟩,⟨false,5146335⟩⟩, ⟨⟨true,555534⟩,⟨true,553253⟩⟩,
        ⟨⟨false,60088⟩,⟨false,60481⟩⟩, ⟨⟨true,6689⟩,⟨true,6511⟩⟩,
        ⟨⟨false,655⟩,⟨false,803⟩⟩, ⟨⟨true,161⟩,⟨true,14⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4755292683627⟩,⟨false,4756652312241⟩⟩, [
        ⟨⟨false,4732836173043⟩,⟨false,4734209456234⟩⟩,
        ⟨⟨true,454220186503⟩,⟨true,453841302471⟩⟩,
        ⟨⟨false,44752130863⟩,⟨false,44813194831⟩⟩, ⟨⟨true,4527317518⟩,⟨true,4518801140⟩⟩,
        ⟨⟨false,465415194⟩,⟨false,466532508⟩⟩, ⟨⟨true,48871585⟩,⟨true,48729351⟩⟩,
        ⟨⟨false,5171714⟩,⟨false,5189617⟩⟩, ⟨⟨true,557382⟩,⟨true,555039⟩⟩,
        ⟨⟨false,60061⟩,⟨false,60499⟩⟩, ⟨⟨true,6694⟩,⟨true,6475⟩⟩,
        ⟨⟨false,632⟩,⟨false,832⟩⟩, ⟨⟨true,193⟩,⟨false,3⟩⟩], [
        ⟨⟨false,4755292683627⟩,⟨false,4756652312241⟩⟩,
        ⟨⟨true,456487775764⟩,⟨true,456108994197⟩⟩,
        ⟨⟨false,44985707510⟩,⟨false,45046889436⟩⟩, ⟨⟨true,4551800202⟩,⟨true,4543258216⟩⟩,
        ⟨⟨false,468011020⟩,⟨false,469132447⟩⟩, ⟨⟨true,49150806⟩,⟨true,49007986⟩⟩,
        ⟨⟨false,5201901⟩,⟨false,5219893⟩⟩, ⟨⟨true,560691⟩,⟨true,558336⟩⟩,
        ⟨⟨false,60421⟩,⟨false,60865⟩⟩, ⟨⟨true,6738⟩,⟨true,6512⟩⟩,
        ⟨⟨false,639⟩,⟨false,835⟩⟩, ⟨⟨true,193⟩,⟨false,2⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5241105505479⟩,⟨false,5242550866257⟩⟩, [
        ⟨⟨false,5217947141988⟩,⟨false,5219407168228⟩⟩,
        ⟨⟨true,480230853364⟩,⟨true,479822303214⟩⟩,
        ⟨⟨false,46152286685⟩,⟨false,46216353701⟩⟩, ⟨⟨true,4603474348⟩,⟨true,4594715932⟩⟩,
        ⟨⟨false,469555311⟩,⟨false,470690345⟩⟩, ⟨⟨true,49099885⟩,⟨true,48956392⟩⟩,
        ⟨⟨false,5184217⟩,⟨false,5202235⟩⟩, ⟨⟨true,558104⟩,⟨true,555708⟩⟩,
        ⟨⟨false,60075⟩,⟨false,60562⟩⟩, ⟨⟨true,6726⟩,⟨true,6459⟩⟩,
        ⟨⟨false,616⟩,⟨false,864⟩⟩, ⟨⟨true,225⟩,⟨false,19⟩⟩], [
        ⟨⟨false,5241105505479⟩,⟨false,5242550866257⟩⟩,
        ⟨⟨true,482536481625⟩,⟨true,482128048624⟩⟩,
        ⟨⟨false,46387938654⟩,⟨false,46452125097⟩⟩, ⟨⟨true,4628071053⟩,⟨true,4619286827⟩⟩,
        ⟨⟨false,472157415⟩,⟨false,473296578⟩⟩, ⟨⟨true,49379454⟩,⟨true,49235374⟩⟩,
        ⟨⟨false,5214421⟩,⟨false,5232529⟩⟩, ⟨⟨true,561415⟩,⟨true,559007⟩⟩,
        ⟨⟨false,60436⟩,⟨false,60928⟩⟩, ⟨⟨true,6770⟩,⟨true,6496⟩⟩,
        ⟨⟨false,623⟩,⟨false,867⟩⟩, ⟨⟨true,225⟩,⟨false,18⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5583857920867⟩,⟨false,5585350830925⟩⟩, [
        ⟨⟨false,5560438408910⟩,⟨false,5561946519103⟩⟩,
        ⟨⟨true,493526314062⟩,⟨true,493098232342⟩⟩,
        ⟨⟨false,46673093855⟩,⟨false,46738655487⟩⟩, ⟨⟨true,4624228833⟩,⟨true,4615380785⟩⟩,
        ⟨⟨false,470384061⟩,⟨false,471523992⟩⟩, ⟨⟨true,49133719⟩,⟨true,48989947⟩⟩,
        ⟨⟨false,5185566⟩,⟨false,5203643⟩⟩, ⟨⟨true,558185⟩,⟨true,555739⟩⟩,
        ⟨⟨false,60059⟩,⟨false,60594⟩⟩, ⟨⟨true,6758⟩,⟨true,6443⟩⟩,
        ⟨⟨false,600⟩,⟨false,896⟩⟩, ⟨⟨true,257⟩,⟨false,35⟩⟩], [
        ⟨⟨false,5583857920867⟩,⟨false,5585350830925⟩⟩,
        ⟨⟨true,495842298520⟩,⟨true,495414339619⟩⟩,
        ⟨⟨false,46909161385⟩,⟨false,46974842866⟩⟩, ⟨⟨true,4648842418⟩,⟨true,4639968510⟩⟩,
        ⟨⟨false,472986853⟩,⟨false,474130916⟩⟩, ⟨⟨true,49413318⟩,⟨true,49268955⟩⟩,
        ⟨⟨false,5215771⟩,⟨false,5233938⟩⟩, ⟨⟨true,561496⟩,⟨true,559039⟩⟩,
        ⟨⟨false,60420⟩,⟨false,60960⟩⟩, ⟨⟨true,6802⟩,⟨true,6480⟩⟩,
        ⟨⟨false,607⟩,⟨false,899⟩⟩, ⟨⟨true,257⟩,⟨false,34⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5823676410582⟩,⟨false,5825193549702⟩⟩, [
        ⟨⟨false,5800185946175⟩,⟨false,5801718517303⟩⟩,
        ⟨⟨true,499269390636⟩,⟨true,498828355580⟩⟩,
        ⟨⟨false,46814422360⟩,⟨false,46880626268⟩⟩, ⟨⟨true,4627838314⟩,⟨true,4618965315⟩⟩,
        ⟨⟨false,470477184⟩,⟨false,471618033⟩⟩, ⟨⟨true,49136239⟩,⟨true,48992398⟩⟩,
        ⟨⟨false,5185609⟩,⟨false,5203734⟩⟩, ⟨⟨true,558217⟩,⟨true,555723⟩⟩,
        ⟨⟨false,60043⟩,⟨false,60626⟩⟩, ⟨⟨true,6790⟩,⟨true,6427⟩⟩,
        ⟨⟨false,584⟩,⟨false,928⟩⟩, ⟨⟨true,289⟩,⟨false,51⟩⟩], [
        ⟨⟨false,5823676410582⟩,⟨false,5825193549702⟩⟩,
        ⟨⟨true,501587173268⟩,⟨true,501146262297⟩⟩,
        ⟨⟨false,47050536646⟩,⟨false,47116860488⟩⟩, ⟨⟨true,4652453144⟩,⟨true,4643554281⟩⟩,
        ⟨⟨false,473080010⟩,⟨false,474224991⟩⟩, ⟨⟨true,49415840⟩,⟨true,49271406⟩⟩,
        ⟨⟨false,5215814⟩,⟨false,5234029⟩⟩, ⟨⟨true,561528⟩,⟨true,559023⟩⟩,
        ⟨⟨false,60404⟩,⟨false,60992⟩⟩, ⟨⟨true,6834⟩,⟨true,6464⟩⟩,
        ⟨⟨false,591⟩,⟨false,931⟩⟩, ⟨⟨true,289⟩,⟨false,50⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,5990084866583⟩,⟨false,5991612552793⟩⟩, [
        ⟨⟨false,5966586102462⟩,⟨false,5968129275033⟩⟩,
        ⟨⟨true,500770812939⟩,⟨true,500321098065⟩⟩,
        ⟨⟨false,46830876435⟩,⟨false,46897261072⟩⟩, ⟨⟨true,4628042439⟩,⟨true,4619166120⟩⟩,
        ⟨⟨false,470479762⟩,⟨false,471620705⟩⟩, ⟨⟨true,49136302⟩,⟨true,48992412⟩⟩,
        ⟨⟨false,5185593⟩,⟨false,5203766⟩⟩, ⟨⟨true,558249⟩,⟨true,555707⟩⟩,
        ⟨⟨false,60027⟩,⟨false,60658⟩⟩, ⟨⟨true,6822⟩,⟨true,6411⟩⟩,
        ⟨⟨false,568⟩,⟨false,960⟩⟩, ⟨⟨true,321⟩,⟨false,67⟩⟩], [
        ⟨⟨false,5990084866583⟩,⟨false,5991612552793⟩⟩,
        ⟨⟨true,503088696811⟩,⟨true,502639106011⟩⟩,
        ⟨⟨false,47066992028⟩,⟨false,47133496613⟩⟩, ⟨⟨true,4652657287⟩,⟨true,4643755102⟩⟩,
        ⟨⟨false,473082589⟩,⟨false,474227663⟩⟩, ⟨⟨true,49415903⟩,⟨true,49271420⟩⟩,
        ⟨⟨false,5215798⟩,⟨false,5234061⟩⟩, ⟨⟨true,561560⟩,⟨true,559007⟩⟩,
        ⟨⟨false,60388⟩,⟨false,61024⟩⟩, ⟨⟨true,6866⟩,⟨true,6448⟩⟩,
        ⟨⟨false,575⟩,⟨false,963⟩⟩, ⟨⟨true,321⟩,⟨false,66⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,6104596766296⟩,⟨false,6106131668571⟩⟩, [
        ⟨⟨false,6081094859269⟩,⟨false,6082645275648⟩⟩,
        ⟨⟨true,500086642273⟩,⟨true,499631025611⟩⟩,
        ⟨⟨false,46837094459⟩,⟨false,46903558875⟩⟩, ⟨⟨true,4627978648⟩,⟨true,4619101113⟩⟩,
        ⟨⟨false,470480446⟩,⟨false,471621448⟩⟩, ⟨⟨true,49136315⟩,⟨true,48992377⟩⟩,
        ⟨⟨false,5185577⟩,⟨false,5203798⟩⟩, ⟨⟨true,558266⟩,⟨true,555676⟩⟩,
        ⟨⟨false,60011⟩,⟨false,60690⟩⟩, ⟨⟨true,6839⟩,⟨true,6380⟩⟩,
        ⟨⟨false,552⟩,⟨false,992⟩⟩, ⟨⟨true,338⟩,⟨false,98⟩⟩], [
        ⟨⟨false,6104596766296⟩,⟨false,6106131668571⟩⟩,
        ⟨⟨true,502404493805⟩,⟨true,501949001498⟩⟩,
        ⟨⟨false,47073210406⟩,⟨false,47139794772⟩⟩, ⟨⟨true,4652593492⟩,⟨true,4643690091⟩⟩,
        ⟨⟨false,473083273⟩,⟨false,474228406⟩⟩, ⟨⟨true,49415916⟩,⟨true,49271385⟩⟩,
        ⟨⟨false,5215782⟩,⟨false,5234093⟩⟩, ⟨⟨true,561577⟩,⟨true,558976⟩⟩,
        ⟨⟨false,60372⟩,⟨false,61056⟩⟩, ⟨⟨true,6883⟩,⟨true,6417⟩⟩,
        ⟨⟨false,559⟩,⟨false,995⟩⟩, ⟨⟨true,338⟩,⟨false,97⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6182742854393⟩,⟨false,6184285964166⟩⟩, [
        ⟨⟨false,6159222838205⟩,⟨false,6160781539924⟩⟩,
        ⟨⟨true,498442906677⟩,⟨true,497983212367⟩⟩,
        ⟨⟨false,46873148674⟩,⟨false,46939775910⟩⟩, ⟨⟨true,4627157581⟩,⟨true,4618274347⟩⟩,
        ⟨⟨false,470499757⟩,⟨false,471640967⟩⟩, ⟨⟨true,49135871⟩,⟨true,48991882⟩⟩,
        ⟨⟨false,5185567⟩,⟨false,5203836⟩⟩, ⟨⟨true,558282⟩,⟨true,555644⟩⟩,
        ⟨⟨false,59995⟩,⟨false,60722⟩⟩, ⟨⟨true,6855⟩,⟨true,6348⟩⟩,
        ⟨⟨false,536⟩,⟨false,1024⟩⟩, ⟨⟨true,354⟩,⟨false,130⟩⟩], [
        ⟨⟨false,6182742854393⟩,⟨false,6184285964166⟩⟩,
        ⟨⟨true,500760345674⟩,⟨true,500300776760⟩⟩,
        ⟨⟨false,47109274330⟩,⟨false,47176021510⟩⟩, ⟨⟨true,4651772193⟩,⟨true,4642863090⟩⟩,
        ⟨⟨false,473102592⟩,⟨false,474247932⟩⟩, ⟨⟨true,49415472⟩,⟨true,49270890⟩⟩,
        ⟨⟨false,5215772⟩,⟨false,5234131⟩⟩, ⟨⟨true,561593⟩,⟨true,558944⟩⟩,
        ⟨⟨false,60356⟩,⟨false,61088⟩⟩, ⟨⟨true,6899⟩,⟨true,6385⟩⟩,
        ⟨⟨false,543⟩,⟨false,1027⟩⟩, ⟨⟨true,354⟩,⟨false,129⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6235630519497⟩,⟨false,6237181422229⟩⟩, [
        ⟨⟨false,6212075324458⟩,⟨false,6213641909656⟩⟩,
        ⟨⟨true,496531273856⟩,⟨true,496068724861⟩⟩,
        ⟨⟨false,46943293454⟩,⟨false,47010116157⟩⟩, ⟨⟨true,4624547443⟩,⟨true,4615653541⟩⟩,
        ⟨⟨false,470598167⟩,⟨false,471739962⟩⟩, ⟨⟨true,49132135⟩,⟨true,48988075⟩⟩,
        ⟨⟨false,5185688⟩,⟨false,5204006⟩⟩, ⟨⟨true,558298⟩,⟨true,555612⟩⟩,
        ⟨⟨false,59979⟩,⟨false,60754⟩⟩, ⟨⟨true,6871⟩,⟨true,6316⟩⟩,
        ⟨⟨false,520⟩,⟨false,1056⟩⟩, ⟨⟨true,370⟩,⟨false,162⟩⟩], [
        ⟨⟨false,6235630519497⟩,⟨false,6237181422229⟩⟩,
        ⟨⟨true,498847403813⟩,⟨true,498384981881⟩⟩,
        ⟨⟨false,47179468488⟩,⟨false,47246411120⟩⟩, ⟨⟨true,4649160170⟩,⟨true,4640240392⟩⟩,
        ⟨⟨false,473201074⟩,⟨false,474346999⟩⟩, ⟨⟨true,49411735⟩,⟨true,49267082⟩⟩,
        ⟨⟨false,5215893⟩,⟨false,5234301⟩⟩, ⟨⟨true,561609⟩,⟨true,558912⟩⟩,
        ⟨⟨false,60340⟩,⟨false,61120⟩⟩, ⟨⟨true,6915⟩,⟨true,6353⟩⟩,
        ⟨⟨false,527⟩,⟨false,1059⟩⟩, ⟨⟨true,370⟩,⟨false,161⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6271127554043⟩,⟨false,6272685200531⟩⟩, [
        ⟨⟨false,6247525134365⟩,⟨false,6249098546887⟩⟩,
        ⟨⟨true,494710402684⟩,⟨true,494245832388⟩⟩,
        ⟨⟨false,47037497583⟩,⟨false,47104514373⟩⟩, ⟨⟨true,4619638641⟩,⟨true,4610730234⟩⟩,
        ⟨⟨false,470855735⟩,⟨false,471998562⟩⟩, ⟨⟨true,49118550⟩,⟨true,48974378⟩⟩,
        ⟨⟨false,5186388⟩,⟨false,5204755⟩⟩, ⟨⟨true,558283⟩,⟨true,555549⟩⟩,
        ⟨⟨false,59963⟩,⟨false,60786⟩⟩, ⟨⟨true,6887⟩,⟨true,6284⟩⟩,
        ⟨⟨false,504⟩,⟨false,1088⟩⟩, ⟨⟨true,386⟩,⟨false,194⟩⟩], [
        ⟨⟨false,6271127554043⟩,⟨false,6272685200531⟩⟩,
        ⟨⟨true,497024071951⟩,⟨true,496559630635⟩⟩,
        ⟨⟨false,47273801747⟩,⟨false,47340938473⟩⟩, ⟨⟨true,4644244547⟩,⟨true,4635310257⟩⟩,
        ⟨⟨false,473459006⟩,⟨false,474605966⟩⟩, ⟨⟨true,49398131⟩,⟨true,49253364⟩⟩,
        ⟨⟨false,5216594⟩,⟨false,5235054⟩⟩, ⟨⟨true,561594⟩,⟨true,558849⟩⟩,
        ⟨⟨false,60324⟩,⟨false,61152⟩⟩, ⟨⟨true,6931⟩,⟨true,6321⟩⟩,
        ⟨⟨false,511⟩,⟨false,1091⟩⟩, ⟨⟨true,386⟩,⟨false,193⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6294755190443⟩,⟨false,6296318340345⟩⟩, [
        ⟨⟨false,6271100084547⟩,⟨false,6272679068805⟩⟩,
        ⟨⟨true,493139722501⟩,⟨true,492673708740⟩⟩,
        ⟨⟨false,47142594610⟩,⟨false,47209786712⟩⟩, ⟨⟨true,4612575889⟩,⟨true,4603650647⟩⟩,
        ⟨⟨false,471332387⟩,⟨false,472476718⟩⟩, ⟨⟨true,49086267⟩,⟨true,48941928⟩⟩,
        ⟨⟨false,5188564⟩,⟨false,5206986⟩⟩, ⟨⟨true,558156⟩,⟨true,555374⟩⟩,
        ⟨⟨false,59949⟩,⟨false,60820⟩⟩, ⟨⟨true,6903⟩,⟨true,6252⟩⟩,
        ⟨⟨false,488⟩,⟨false,1120⟩⟩, ⟨⟨true,402⟩,⟨false,226⟩⟩], [
        ⟨⟨false,6294755190443⟩,⟨false,6296318340345⟩⟩,
        ⟨⟨true,495449851230⟩,⟨true,494983968261⟩⟩,
        ⟨⟨false,47379137730⟩,⟨false,47446449811⟩⟩, ⟨⟨true,4637165598⟩,⟨true,4628214459⟩⟩,
        ⟨⟨false,473936761⟩,⟨false,475085227⟩⟩, ⟨⟨true,49365772⟩,⟨true,49220836⟩⟩,
        ⟨⟨false,5218773⟩,⟨false,5237294⟩⟩, ⟨⟨true,561467⟩,⟨true,558674⟩⟩,
        ⟨⟨false,60310⟩,⟨false,61186⟩⟩, ⟨⟨true,6947⟩,⟨true,6289⟩⟩,
        ⟨⟨false,495⟩,⟨false,1123⟩⟩, ⟨⟨true,402⟩,⟨false,225⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6310352116410⟩,⟨false,6311919573785⟩⟩, [
        ⟨⟨false,6286644513887⟩,⟨false,6288227856973⟩⟩,
        ⟨⟨true,491865876192⟩,⟨true,491398816260⟩⟩,
        ⟨⟨false,47247282857⟩,⟨false,47314624812⟩⟩, ⟨⟨true,4603947406⟩,⟨true,4595004664⟩⟩,
        ⟨⟨false,472045592⟩,⟨false,473191807⟩⟩, ⟨⟨true,49027168⟩,⟨true,48882594⟩⟩,
        ⟨⟨false,5193454⟩,⟨false,5211943⟩⟩, ⟨⟨true,557769⟩,⟨true,554938⟩⟩,
        ⟨⟨false,59959⟩,⟨false,60879⟩⟩, ⟨⟨true,6919⟩,⟨true,6220⟩⟩,
        ⟨⟨false,472⟩,⟨false,1152⟩⟩, ⟨⟨true,418⟩,⟨false,258⟩⟩], [
        ⟨⟨false,6310352116410⟩,⟨false,6311919573785⟩⟩,
        ⟨⟨true,494171678065⟩,⟨true,493704750589⟩⟩,
        ⟨⟨false,47484183624⟩,⟨false,47551645639⟩⟩, ⟨⟨true,4628507464⟩,⟨true,4619538809⟩⟩,
        ⟨⟨false,474652434⟩,⟨false,475802783⟩⟩, ⟨⟨true,49306468⟩,⟨true,49161296⟩⟩,
        ⟨⟨false,5223683⟩,⟨false,5242270⟩⟩, ⟨⟨true,561079⟩,⟨true,558237⟩⟩,
        ⟨⟨false,60321⟩,⟨false,61245⟩⟩, ⟨⟨true,6963⟩,⟨true,6257⟩⟩,
        ⟨⟨false,479⟩,⟨false,1155⟩⟩, ⟨⟨true,418⟩,⟨false,257⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6320562645980⟩,⟨false,6322133368038⟩⟩, [
        ⟨⟨false,6296806642020⟩,⟨false,6298393285804⟩⟩,
        ⟨⟨true,490876746030⟩,⟨true,490408914330⟩⟩,
        ⟨⟨false,47343756478⟩,⟨false,47411221944⟩⟩, ⟨⟨true,4594518575⟩,⟨true,4585558938⟩⟩,
        ⟨⟨false,472969016⟩,⟨false,474117360⟩⟩, ⟨⟨true,48936567⟩,⟨true,48791695⟩⟩,
        ⟨⟨false,5202341⟩,⟨false,5220911⟩⟩, ⟨⟨true,556915⟩,⟨true,554035⟩⟩,
        ⟨⟨false,60021⟩,⟨false,60990⟩⟩, ⟨⟨true,6935⟩,⟨true,6188⟩⟩,
        ⟨⟨false,456⟩,⟨false,1184⟩⟩, ⟨⟨true,434⟩,⟨false,290⟩⟩], [
        ⟨⟨false,6320562645980⟩,⟨false,6322133368038⟩⟩,
        ⟨⟨true,493177817293⟩,⟨true,492710119271⟩⟩,
        ⟨⟨false,47581120545⟩,⟨false,47648706199⟩⟩, ⟨⟨true,4619033166⟩,⟨true,4610047582⟩⟩,
        ⟨⟨false,475580332⟩,⟨false,476732814⟩⟩, ⟨⟨true,49215426⟩,⟨true,49069957⟩⟩,
        ⟨⟨false,5232614⟩,⟨false,5251278⟩⟩, ⟨⟨true,560222⟩,⟨true,557328⟩⟩,
        ⟨⟨false,60384⟩,⟨false,61356⟩⟩, ⟨⟨true,6979⟩,⟨true,6225⟩⟩,
        ⟨⟨false,463⟩,⟨false,1187⟩⟩, ⟨⟨true,434⟩,⟨false,289⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6327191646426⟩,⟨false,6328764778853⟩⟩, [
        ⟨⟨false,6303393513819⟩,⟨false,6304982591586⟩⟩,
        ⟨⟨true,490133856746⟩,⟨true,489665458244⟩⟩,
        ⟨⟨false,47427670879⟩,⟨false,47495235388⟩⟩, ⟨⟨true,4585025307⟩,⟨true,4576050205⟩⟩,
        ⟨⟨false,474044647⟩,⟨false,475195251⟩⟩, ⟨⟨true,48814520⟩,⟨true,48669300⟩⟩,
        ⟨⟨false,5216192⟩,⟨false,5234847⟩⟩, ⟨⟨true,555361⟩,⟨true,552428⟩⟩,
        ⟨⟨false,60177⟩,⟨false,61194⟩⟩, ⟨⟨true,6938⟩,⟨true,6143⟩⟩,
        ⟨⟨false,440⟩,⟨false,1216⟩⟩, ⟨⟨true,450⟩,⟨false,322⟩⟩], [
        ⟨⟨false,6327191646426⟩,⟨false,6328764778853⟩⟩,
        ⟨⟨true,492430161862⟩,⟨true,491961897719⟩⟩,
        ⟨⟨false,47665574976⟩,⟨false,47733259851⟩⟩, ⟨⟨true,4609478613⟩,⟨true,4600477518⟩⟩,
        ⟨⟨false,476662930⟩,⟨false,477817676⟩⟩, ⟨⟨true,49092587⟩,⟨true,48946768⟩⟩,
        ⟨⟨false,5246555⟩,⟨false,5265306⟩⟩, ⟨⟨true,558657⟩,⟨true,555707⟩⟩,
        ⟨⟨false,60540⟩,⟨false,61562⟩⟩, ⟨⟨true,6982⟩,⟨true,6180⟩⟩,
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
    ⟨true, ⟨⟨false,5389039767124⟩,⟨false,5395532847126⟩⟩, [
        ⟨⟨false,5355954133439⟩,⟨false,5362451831574⟩⟩,
        ⟨⟨true,594746843974⟩,⟨true,593576141217⟩⟩,
        ⟨⟨false,65871912689⟩,⟨false,66052533235⟩⟩, ⟨⟨true,7345639531⟩,⟨true,7319855869⟩⟩,
        ⟨⟨false,814472683⟩,⟨false,817986085⟩⟩, ⟨⟨true,91207597⟩,⟨true,90743332⟩⟩,
        ⟨⟨false,10122976⟩,⟨false,10183037⟩⟩, ⟨⟨true,1138361⟩,⟨true,1130690⟩⟩,
        ⟨⟨false,126434⟩,⟨false,127431⟩⟩, ⟨⟨true,14300⟩,⟨true,14138⟩⟩,
        ⟨⟨false,1561⟩,⟨false,1628⟩⟩, ⟨⟨true,207⟩,⟨true,151⟩⟩], [
        ⟨⟨false,5389039767124⟩,⟨false,5395532847126⟩⟩,
        ⟨⟨true,598425783462⟩,⟨true,597252730758⟩⟩,
        ⟨⟨false,66281006208⟩,⟨false,66462211128⟩⟩, ⟨⟨true,7391320050⟩,⟨true,7365434823⟩⟩,
        ⟨⟨false,819557343⟩,⟨false,823086198⟩⟩, ⟨⟨true,91777735⟩,⟨true,91311275⟩⟩,
        ⟨⟨false,10186494⟩,⟨false,10246854⟩⟩, ⟨⟨true,1145515⟩,⟨true,1137804⟩⟩,
        ⟨⟨false,127232⟩,⟨false,128234⟩⟩, ⟨⟨true,14389⟩,⟨true,14228⟩⟩,
        ⟨⟨false,1571⟩,⟨false,1639⟩⟩, ⟨⟨true,208⟩,⟨true,153⟩⟩, ⟨⟨true,7⟩,⟨false,48⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,8792994382019⟩,⟨false,8803083522184⟩⟩, [
        ⟨⟨false,8744017654888⟩,⟨false,8754117654046⟩⟩,
        ⟨⟨true,922576714598⟩,⟨true,920787517405⟩⟩,
        ⟨⟨false,97529893797⟩,⟨false,97796970025⟩⟩, ⟨⟨true,10425002027⟩,⟨true,10388216468⟩⟩,
        ⟨⟨false,1112383898⟩,⟨false,1117224318⟩⟩, ⟨⟨true,120336510⟩,⟨true,119717564⟩⟩,
        ⟨⟨false,12945687⟩,⟨false,13023379⟩⟩, ⟨⟨true,1415797⟩,⟨true,1406121⟩⟩,
        ⟨⟨false,153339⟩,⟨false,154588⟩⟩, ⟨⟨true,16984⟩,⟨true,16749⟩⟩,
        ⟨⟨false,1792⟩,⟨false,1915⟩⟩, ⟨⟨true,259⟩,⟨true,150⟩⟩], [
        ⟨⟨false,8792994382019⟩,⟨false,8803083522184⟩⟩,
        ⟨⟨true,927796574516⟩,⟨true,926004318226⟩⟩,
        ⟨⟨false,98088529646⟩,⟨false,98356388724⟩⟩, ⟨⟨true,10485258959⟩,⟨true,10448339727⟩⟩,
        ⟨⟨false,1118885498⟩,⟨false,1123745777⟩⟩, ⟨⟨true,121045470⟩,⟨true,120423778⟩⟩,
        ⟨⟨false,13022717⟩,⟨false,13100779⟩⟩, ⟨⟨true,1424281⟩,⟨true,1414560⟩⟩,
        ⟨⟨false,154267⟩,⟨false,155522⟩⟩, ⟨⟨true,17085⟩,⟨true,16853⟩⟩,
        ⟨⟨false,1806⟩,⟨false,1928⟩⟩, ⟨⟨true,260⟩,⟨true,153⟩⟩, ⟨⟨true,23⟩,⟨false,80⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,10924427807812⟩,⟨false,10936452451687⟩⟩, [
        ⟨⟨false,10868223769220⟩,⟨false,10880264224129⟩⟩,
        ⟨⟨true,1097604873466⟩,⟨true,1095495216952⟩⟩,
        ⟨⟨false,111934850104⟩,⟨false,112241878766⟩⟩,
        ⟨⟨true,11620081312⟩,⟨true,11578852869⟩⟩, ⟨⟨false,1211033121⟩,⟨false,1216338057⟩⟩,
        ⟨⟨true,128576079⟩,⟨true,127910365⟩⟩, ⟨⟨false,13627654⟩,⟨false,13709960⟩⟩,
        ⟨⟨true,1473150⟩,⟨true,1463000⟩⟩, ⟨⟨false,158072⟩,⟨false,159408⟩⟩,
        ⟨⟨true,17410⟩,⟨true,17122⟩⟩, ⟨⟨false,1800⟩,⟨false,1972⟩⟩, ⟨⟨true,291⟩,⟨true,134⟩⟩], [
        ⟨⟨false,10924427807812⟩,⟨false,10936452451687⟩⟩,
        ⟨⟨true,1103422270904⟩,⟨true,1101309392766⟩⟩,
        ⟨⟨false,112542981345⟩,⟨false,112850854602⟩⟩,
        ⟨⟨true,11684458081⟩,⟨true,11643086751⟩⟩, ⟨⟨false,1217876898⟩,⟨false,1223202807⟩⟩,
        ⟨⟨true,129313709⟩,⟨true,128645126⟩⟩, ⟨⟨false,13707074⟩,⟨false,13789757⟩⟩,
        ⟨⟨true,1481837⟩,⟨true,1471641⟩⟩, ⟨⟨false,159019⟩,⟨false,160361⟩⟩,
        ⟨⟨true,17514⟩,⟨true,17228⟩⟩, ⟨⟨false,1814⟩,⟨false,1985⟩⟩, ⟨⟨true,292⟩,⟨true,137⟩⟩,
        ⟨⟨true,39⟩,⟨false,112⟩⟩, ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,12247475260722⟩,⟨false,12260505140239⟩⟩, [
        ⟨⟨false,12188213668527⟩,⟨false,12201262560838⟩⟩,
        ⟨⟨true,1187304174262⟩,⟨true,1185031203961⟩⟩,
        ⟨⟨false,118030724481⟩,⟨false,118355493890⟩⟩,
        ⟨⟨true,12038291810⟩,⟨true,11995387561⟩⟩, ⟨⟨false,1239596039⟩,⟨false,1245048478⟩⟩,
        ⟨⟨true,130553910⟩,⟨true,129875726⟩⟩, ⟨⟨false,13763321⟩,⟨false,13846683⟩⟩,
        ⟨⟨true,1482649⟩,⟨true,1472378⟩⟩, ⟨⟨false,158700⟩,⟨false,160093⟩⟩,
        ⟨⟨true,17480⟩,⟨true,17142⟩⟩, ⟨⟨false,1784⟩,⟨false,2004⟩⟩, ⟨⟨true,323⟩,⟨true,118⟩⟩], [
        ⟨⟨false,12247475260722⟩,⟨false,12260505140239⟩⟩,
        ⟨⟨true,1193330511281⟩,⟨true,1191054305392⟩⟩,
        ⟨⟨false,118653182416⟩,⟨false,118978813704⟩⟩,
        ⟨⟨true,12103656720⟩,⟨true,12060607254⟩⟩, ⟨⟨false,1246507875⟩,⟨false,1251981526⟩⟩,
        ⟨⟨true,131296279⟩,⟨true,130615201⟩⟩, ⟨⟨false,13843067⟩,⟨false,13926811⟩⟩,
        ⟨⟨true,1491359⟩,⟨true,1481042⟩⟩, ⟨⟨false,159650⟩,⟨false,161047⟩⟩,
        ⟨⟨true,17585⟩,⟨true,17248⟩⟩, ⟨⟨false,1798⟩,⟨false,2017⟩⟩, ⟨⟨true,324⟩,⟨true,121⟩⟩,
        ⟨⟨true,55⟩,⟨false,144⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,13061607037441⟩,⟨false,13075134816976⟩⟩, [
        ⟨⟨false,13001178641682⟩,⟨false,13014727209379⟩⟩,
        ⟨⟨true,1230743360344⟩,⟨true,1228388404387⟩⟩,
        ⟨⟨false,120357117257⟩,⟨false,120689348120⟩⟩,
        ⟨⟨true,12164425820⟩,⟨true,12120948470⟩⟩, ⟨⟨false,1246411228⟩,⟨false,1251904329⟩⟩,
        ⟨⟨true,130928598⟩,⟨true,130247631⟩⟩, ⟨⟨false,13783705⟩,⟨false,13867282⟩⟩,
        ⟨⟨true,1483808⟩,⟨true,1473479⟩⟩, ⟨⟨false,158738⟩,⟨false,160179⟩⟩,
        ⟨⟨true,17512⟩,⟨true,17126⟩⟩, ⟨⟨false,1768⟩,⟨false,2036⟩⟩, ⟨⟨true,355⟩,⟨true,102⟩⟩], [
        ⟨⟨false,13061607037441⟩,⟨false,13075134816976⟩⟩,
        ⟨⟨true,1236832662671⟩,⟨true,1234474481087⟩⟩,
        ⟨⟨false,120982993381⟩,⟨false,121316090367⟩⟩,
        ⟨⟨true,12229977770⟩,⟨true,12186354701⟩⟩, ⟨⟨false,1253333294⟩,⟨false,1258847654⟩⟩,
        ⟨⟨true,131671535⟩,⟨true,130987671⟩⟩, ⟨⟨false,13863482⟩,⟨false,13947440⟩⟩,
        ⟨⟨true,1492519⟩,⟨true,1482146⟩⟩, ⟨⟨false,159688⟩,⟨false,161133⟩⟩,
        ⟨⟨true,17617⟩,⟨true,17232⟩⟩, ⟨⟨false,1782⟩,⟨false,2049⟩⟩, ⟨⟨true,356⟩,⟨true,105⟩⟩,
        ⟨⟨true,71⟩,⟨false,176⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,13558233236549⟩,⟨false,13571991166206⟩⟩, [
        ⟨⟨false,13497426623146⟩,⟨false,13511206182605⟩⟩,
        ⟨⟨true,1250014049052⟩,⟨true,1247618284744⟩⟩,
        ⟨⟨false,121110961397⟩,⟨false,121446091587⟩⟩,
        ⟨⟨true,12194472069⟩,⟨true,12150826253⟩⟩, ⟨⟨false,1247607598⟩,⟨false,1253109708⟩⟩,
        ⟨⟨true,130977435⟩,⟨true,130295978⟩⟩, ⟨⟨false,13785657⟩,⟨false,13869299⟩⟩,
        ⟨⟨true,1483914⟩,⟨true,1473536⟩⟩, ⟨⟨false,158722⟩,⟨false,160211⟩⟩,
        ⟨⟨true,17544⟩,⟨true,17110⟩⟩, ⟨⟨false,1752⟩,⟨false,2068⟩⟩, ⟨⟨true,387⟩,⟨true,86⟩⟩], [
        ⟨⟨false,13558233236549⟩,⟨false,13571991166206⟩⟩,
        ⟨⟨true,1256118335370⟩,⟨true,1253719351540⟩⟩,
        ⟨⟨false,121737437762⟩,⟨false,122073434957⟩⟩,
        ⟨⟨true,12260048366⟩,⟨true,12216256748⟩⟩, ⟨⟨false,1254530656⟩,⟨false,1260054025⟩⟩,
        ⟨⟨true,131720412⟩,⟨true,131036060⟩⟩, ⟨⟨false,13865434⟩,⟨false,13949458⟩⟩,
        ⟨⟨true,1492625⟩,⟨true,1482203⟩⟩, ⟨⟨false,159672⟩,⟨false,161165⟩⟩,
        ⟨⟨true,17649⟩,⟨true,17216⟩⟩, ⟨⟨false,1766⟩,⟨false,2081⟩⟩, ⟨⟨true,388⟩,⟨true,89⟩⟩,
        ⟨⟨true,87⟩,⟨false,208⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,13858550419306⟩,⟨false,13872403055349⟩⟩, [
        ⟨⟨false,13797653647316⟩,⟨false,13811528230351⟩⟩,
        ⟨⟨true,1257265776064⟩,⟨true,1254849622892⟩⟩,
        ⟨⟨false,121290442879⟩,⟨false,121626550283⟩⟩,
        ⟨⟨true,12199084149⟩,⟨true,12155400824⟩⟩, ⟨⟨false,1247726881⟩,⟨false,1253230344⟩⟩,
        ⟨⟨true,130980672⟩,⟨true,130299132⟩⟩, ⟨⟨false,13785718⟩,⟨false,13869410⟩⟩,
        ⟨⟨true,1483946⟩,⟨true,1473520⟩⟩, ⟨⟨false,158706⟩,⟨false,160243⟩⟩,
        ⟨⟨true,17576⟩,⟨true,17094⟩⟩, ⟨⟨false,1736⟩,⟨false,2100⟩⟩, ⟨⟨true,419⟩,⟨true,70⟩⟩], [
        ⟨⟨false,13858550419306⟩,⟨false,13872403055349⟩⟩,
        ⟨⟨true,1263372358701⟩,⟨true,1260952987473⟩⟩,
        ⟨⟨false,121916979166⟩,⟨false,122253953713⟩⟩,
        ⟨⟨true,12264662051⟩,⟨true,12220832913⟩⟩, ⟨⟨false,1254649981⟩,⟨false,1260174704⟩⟩,
        ⟨⟨true,131723651⟩,⟨true,131039214⟩⟩, ⟨⟨false,13865495⟩,⟨false,13949569⟩⟩,
        ⟨⟨true,1492657⟩,⟨true,1482187⟩⟩, ⟨⟨false,159656⟩,⟨false,161197⟩⟩,
        ⟨⟨true,17681⟩,⟨true,17200⟩⟩, ⟨⟨false,1750⟩,⟨false,2113⟩⟩, ⟨⟨true,420⟩,⟨true,73⟩⟩,
        ⟨⟨true,103⟩,⟨false,240⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,14038581035816⟩,⟨false,14052463800601⟩⟩, [
        ⟨⟨false,13977674716124⟩,⟨false,13991579492950⟩⟩,
        ⟨⟨true,1258957534461⟩,⟨true,1256530956356⟩⟩,
        ⟨⟨false,121309361508⟩,⟨false,121645690874⟩⟩,
        ⟨⟨true,12199322522⟩,⟨true,12155635063⟩⟩, ⟨⟨false,1247729928⟩,⟨false,1253233501⟩⟩,
        ⟨⟨true,130980742⟩,⟨true,130299153⟩⟩, ⟨⟨false,13785702⟩,⟨false,13869442⟩⟩,
        ⟨⟨true,1483978⟩,⟨true,1473504⟩⟩, ⟨⟨false,158690⟩,⟨false,160275⟩⟩,
        ⟨⟨true,17608⟩,⟨true,17078⟩⟩, ⟨⟨false,1720⟩,⟨false,2132⟩⟩, ⟨⟨true,451⟩,⟨true,54⟩⟩], [
        ⟨⟨false,14038581035816⟩,⟨false,14052463800601⟩⟩,
        ⟨⟨true,1265064235256⟩,⟨true,1262634439088⟩⟩,
        ⟨⟨false,121935899341⟩,⟨false,122273095859⟩⟩,
        ⟨⟨true,12264900442⟩,⟨true,12221067171⟩⟩, ⟨⟨false,1254653028⟩,⟨false,1260177862⟩⟩,
        ⟨⟨true,131723721⟩,⟨true,131039235⟩⟩, ⟨⟨false,13865479⟩,⟨false,13949601⟩⟩,
        ⟨⟨true,1492689⟩,⟨true,1482171⟩⟩, ⟨⟨false,159640⟩,⟨false,161229⟩⟩,
        ⟨⟨true,17713⟩,⟨true,17184⟩⟩, ⟨⟨false,1734⟩,⟨false,2145⟩⟩, ⟨⟨true,452⟩,⟨true,57⟩⟩,
        ⟨⟨true,119⟩,⟨false,272⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,14145559927552⟩,⟨false,14159459596697⟩⟩, [
        ⟨⟨false,14084651028522⟩,⟨false,14098572735924⟩⟩,
        ⟨⟨true,1258376118764⟩,⟨true,1255943547351⟩⟩,
        ⟨⟨false,121314457197⟩,⟨false,121650859875⟩⟩,
        ⟨⟨true,12199272295⟩,⟨true,12155583777⟩⟩, ⟨⟨false,1247730440⟩,⟨false,1253234072⟩⟩,
        ⟨⟨true,130980757⟩,⟨true,130299119⟩⟩, ⟨⟨false,13785686⟩,⟨false,13869474⟩⟩,
        ⟨⟨true,1483995⟩,⟨true,1473473⟩⟩, ⟨⟨false,158674⟩,⟨false,160307⟩⟩,
        ⟨⟨true,17625⟩,⟨true,17047⟩⟩, ⟨⟨false,1704⟩,⟨false,2164⟩⟩, ⟨⟨true,468⟩,⟨true,23⟩⟩], [
        ⟨⟨false,14145559927552⟩,⟨false,14159459596697⟩⟩,
        ⟨⟨true,1264482794066⟩,⟨true,1262047004821⟩⟩,
        ⟨⟨false,121940995303⟩,⟨false,122278265129⟩⟩,
        ⟨⟨true,12264850210⟩,⟨true,12221015882⟩⟩, ⟨⟨false,1254653540⟩,⟨false,1260178433⟩⟩,
        ⟨⟨true,131723736⟩,⟨true,131039201⟩⟩, ⟨⟨false,13865463⟩,⟨false,13949633⟩⟩,
        ⟨⟨true,1492706⟩,⟨true,1482140⟩⟩, ⟨⟨false,159624⟩,⟨false,161261⟩⟩,
        ⟨⟨true,17730⟩,⟨true,17153⟩⟩, ⟨⟨false,1718⟩,⟨false,2177⟩⟩, ⟨⟨true,469⟩,⟨true,26⟩⟩,
        ⟨⟨true,135⟩,⟨false,304⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,14208572769403⟩,⟨false,14222492370361⟩⟩, [
        ⟨⟨false,14147650179172⟩,⟨false,14161591887000⟩⟩,
        ⟨⟨true,1257094339266⟩,⟨true,1254657792589⟩⟩,
        ⟨⟨false,121341692106⟩,⟨false,121678245657⟩⟩,
        ⟨⟨true,12198670373⟩,⟨true,12154976898⟩⟩, ⟨⟨false,1247744197⟩,⟨false,1253248011⟩⟩,
        ⟨⟨true,130980457⟩,⟨true,130298766⟩⟩, ⟨⟨false,13785673⟩,⟨false,13869509⟩⟩,
        ⟨⟨true,1484011⟩,⟨true,1473441⟩⟩, ⟨⟨false,158658⟩,⟨false,160339⟩⟩,
        ⟨⟨true,17641⟩,⟨true,17015⟩⟩, ⟨⟨false,1688⟩,⟨false,2196⟩⟩, ⟨⟨true,484⟩,⟨false,9⟩⟩], [
        ⟨⟨false,14208572769403⟩,⟨false,14222492370361⟩⟩,
        ⟨⟨true,1263200711937⟩,⟨true,1260760948213⟩⟩,
        ⟨⟨false,121968237140⟩,⟨false,122305657833⟩⟩,
        ⟨⟨true,12264248125⟩,⟨true,12220408838⟩⟩, ⟨⟨false,1254667299⟩,⟨false,1260192376⟩⟩,
        ⟨⟨true,131723436⟩,⟨true,131038848⟩⟩, ⟨⟨false,13865450⟩,⟨false,13949668⟩⟩,
        ⟨⟨true,1492722⟩,⟨true,1482108⟩⟩, ⟨⟨false,159608⟩,⟨false,161293⟩⟩,
        ⟨⟨true,17746⟩,⟨true,17121⟩⟩, ⟨⟨false,1702⟩,⟨false,2209⟩⟩, ⟨⟨true,485⟩,⟨false,6⟩⟩,
        ⟨⟨true,151⟩,⟨false,336⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,14245366574200⟩,⟨false,14259303804696⟩⟩, [
        ⟨⟨false,14184420598905⟩,⟨false,14198380006030⟩⟩,
        ⟨⟨true,1255794951557⟩,⟨true,1253355651182⟩⟩,
        ⟨⟨false,121388288473⟩,⟨false,121725018704⟩⟩,
        ⟨⟨true,12196975119⟩,⟨true,12153272544⟩⟩, ⟨⟨false,1247806712⟩,⟨false,1253311005⟩⟩,
        ⟨⟨true,130978144⟩,⟨true,130296385⟩⟩, ⟨⟨false,13785739⟩,⟨false,13869623⟩⟩,
        ⟨⟨true,1484027⟩,⟨true,1473409⟩⟩, ⟨⟨false,158642⟩,⟨false,160371⟩⟩,
        ⟨⟨true,17657⟩,⟨true,16983⟩⟩, ⟨⟨false,1672⟩,⟨false,2228⟩⟩, ⟨⟨true,500⟩,⟨false,41⟩⟩], [
        ⟨⟨false,14245366574200⟩,⟨false,14259303804696⟩⟩,
        ⟨⟨true,1261900473508⟩,⟨true,1259457957139⟩⟩,
        ⟨⟨false,122014864890⟩,⟨false,122352462271⟩⟩,
        ⟨⟨true,12262551698⟩,⟨true,12218703307⟩⟩, ⟨⟨false,1254729858⟩,⟨false,1260255415⟩⟩,
        ⟨⟨true,131721122⟩,⟨true,131036466⟩⟩, ⟨⟨false,13865516⟩,⟨false,13949782⟩⟩,
        ⟨⟨true,1492738⟩,⟨true,1482076⟩⟩, ⟨⟨false,159592⟩,⟨false,161325⟩⟩,
        ⟨⟨true,17762⟩,⟨true,17089⟩⟩, ⟨⟨false,1686⟩,⟨false,2241⟩⟩, ⟨⟨true,501⟩,⟨false,38⟩⟩,
        ⟨⟨true,167⟩,⟨false,368⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,14266664386405⟩,⟨false,14280615386155⟩⟩, [
        ⟨⟨false,14205691100827⟩,⟨false,14219664331315⟩⟩,
        ⟨⟨true,1254722705932⟩,⟨true,1252281455657⟩⟩,
        ⟨⟨false,121442734335⟩,⟨false,121779633872⟩⟩,
        ⟨⟨true,12194190210⟩,⟨true,12150475533⟩⟩, ⟨⟨false,1247950170⟩,⟨false,1253455297⟩⟩,
        ⟨⟨true,130970726⟩,⟨true,130288867⟩⟩, ⟨⟨false,13786105⟩,⟨false,13870038⟩⟩,
        ⟨⟨true,1484031⟩,⟨true,1473365⟩⟩, ⟨⟨false,158626⟩,⟨false,160403⟩⟩,
        ⟨⟨true,17673⟩,⟨true,16951⟩⟩, ⟨⟨false,1656⟩,⟨false,2260⟩⟩, ⟨⟨true,516⟩,⟨false,73⟩⟩], [
        ⟨⟨false,14266664386405⟩,⟨false,14280615386155⟩⟩,
        ⟨⟨true,1260826831017⟩,⟨true,1258382365662⟩⟩,
        ⟨⟨false,122069382718⟩,⟨false,122407149443⟩⟩,
        ⟨⟨true,12259763054⟩,⟨true,12215902556⟩⟩, ⟨⟨false,1254873513⟩,⟨false,1260399902⟩⟩,
        ⟨⟨true,131713694⟩,⟨true,131028938⟩⟩, ⟨⟨false,13865882⟩,⟨false,13950197⟩⟩,
        ⟨⟨true,1492742⟩,⟨true,1482032⟩⟩, ⟨⟨false,159576⟩,⟨false,161357⟩⟩,
        ⟨⟨true,17778⟩,⟨true,17057⟩⟩, ⟨⟨false,1670⟩,⟨false,2273⟩⟩, ⟨⟨true,517⟩,⟨false,70⟩⟩,
        ⟨⟨true,183⟩,⟨false,400⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,14278885476484⟩,⟨false,14292846478149⟩⟩, [
        ⟨⟨false,14217885785932⟩,⟨false,14231869053715⟩⟩,
        ⟨⟨true,1253923213143⟩,⟨true,1251480553389⟩⟩,
        ⟨⟨false,121495377193⟩,⟨false,121832424242⟩⟩,
        ⟨⟨true,12190708711⟩,⟨true,12146980656⟩⟩, ⟨⟨false,1248181412⟩,⟨false,1253687691⟩⟩,
        ⟨⟨true,130955322⟩,⟨true,130273324⟩⟩, ⟨⟨false,13787114⟩,⟨false,13871104⟩⟩,
        ⟨⟨true,1483986⟩,⟨true,1473272⟩⟩, ⟨⟨false,158610⟩,⟨false,160435⟩⟩,
        ⟨⟨true,17689⟩,⟨true,16919⟩⟩, ⟨⟨false,1640⟩,⟨false,2292⟩⟩, ⟨⟨true,532⟩,⟨false,105⟩⟩], [
        ⟨⟨false,14278885476484⟩,⟨false,14292846478149⟩⟩,
        ⟨⟨true,1260025591910⟩,⟨true,1257579717663⟩⟩,
        ⟨⟨false,122122141570⟩,⟨false,122460055893⟩⟩,
        ⟨⟨true,12256273816⟩,⟨true,12212399928⟩⟩, ⟨⟨false,1255105274⟩,⟨false,1260632815⟩⟩,
        ⟨⟨true,131698256⟩,⟨true,131013362⟩⟩, ⟨⟨false,13866894⟩,⟨false,13951264⟩⟩,
        ⟨⟨true,1492697⟩,⟨true,1481939⟩⟩, ⟨⟨false,159560⟩,⟨false,161389⟩⟩,
        ⟨⟨true,17794⟩,⟨true,17025⟩⟩, ⟨⟨false,1654⟩,⟨false,2305⟩⟩, ⟨⟨true,533⟩,⟨false,102⟩⟩,
        ⟨⟨true,199⟩,⟨false,432⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,14285837313064⟩,⟨false,14299805230825⟩⟩, [
        ⟨⟨false,14224814866305⟩,⟨false,14238805069814⟩⟩,
        ⟨⟨true,1253363414579⟩,⟨true,1250919740983⟩⟩,
        ⟨⟨false,121540734114⟩,⟨false,121877902279⟩⟩,
        ⟨⟨true,12187023065⟩,⟨true,12143281819⟩⟩, ⟨⟨false,1248481768⟩,⟨false,1253989416⟩⟩,
        ⟨⟨true,130930796⟩,⟨true,130248619⟩⟩, ⟨⟨false,13789103⟩,⟨false,13873152⟩⟩,
        ⟨⟨true,1483845⟩,⟨true,1473079⟩⟩, ⟨⟨false,158599⟩,⟨false,160472⟩⟩,
        ⟨⟨true,17705⟩,⟨true,16887⟩⟩, ⟨⟨false,1624⟩,⟨false,2324⟩⟩, ⟨⟨true,548⟩,⟨false,137⟩⟩], [
        ⟨⟨false,14285837313064⟩,⟨false,14299805230825⟩⟩,
        ⟨⟨true,1259463944136⟩,⟨true,1257017056070⟩⟩,
        ⟨⟨false,122167649194⟩,⟨false,122505684774⟩⟩,
        ⟨⟨true,12252575852⟩,⟨true,12208688753⟩⟩, ⟨⟨false,1255406639⟩,⟨false,1260935550⟩⟩,
        ⟨⟨true,131673646⟩,⟨true,130988576⟩⟩, ⟨⟨false,13868888⟩,⟨false,13953321⟩⟩,
        ⟨⟨true,1492554⟩,⟨true,1481746⟩⟩, ⟨⟨false,159549⟩,⟨false,161426⟩⟩,
        ⟨⟨true,17810⟩,⟨true,16993⟩⟩, ⟨⟨false,1638⟩,⟨false,2337⟩⟩, ⟨⟨true,549⟩,⟨false,134⟩⟩,
        ⟨⟨true,215⟩,⟨false,464⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,14289757473301⟩,⟨false,14303730000573⟩⟩, [
        ⟨⟨false,14228716901880⟩,⟨false,14242711723579⟩⟩,
        ⟨⟨true,1252988442387⟩,⟨true,1250544053536⟩⟩,
        ⟨⟨false,121576842415⟩,⟨false,121914106258⟩⟩,
        ⟨⟨true,12183538831⟩,⟨true,12139785529⟩⟩, ⟨⟨false,1248818668⟩,⟨false,1254327776⟩⟩,
        ⟨⟨true,130898174⟩,⟨true,130215786⟩⟩, ⟨⟨false,13792249⟩,⟨false,13876365⟩⟩,
        ⟨⟨true,1483560⟩,⟨true,1472745⟩⟩, ⟨⟨false,158605⟩,⟨false,160526⟩⟩,
        ⟨⟨true,17721⟩,⟨true,16855⟩⟩, ⟨⟨false,1608⟩,⟨false,2356⟩⟩, ⟨⟨true,564⟩,⟨false,169⟩⟩], [
        ⟨⟨false,14289757473301⟩,⟨false,14303730000573⟩⟩,
        ⟨⟨true,1259087222956⟩,⟨true,1256639619159⟩⟩,
        ⟨⟨false,122203926618⟩,⟨false,122542058054⟩⟩,
        ⟨⟨true,12249075234⟩,⟨true,12205176046⟩⟩, ⟨⟨false,1255745129⟩,⟨false,1261275506⟩⟩,
        ⟨⟨true,131640866⟩,⟨true,130955587⟩⟩, ⟨⟨false,13872049⟩,⟨false,13956547⟩⟩,
        ⟨⟨true,1492269⟩,⟨true,1481410⟩⟩, ⟨⟨false,159555⟩,⟨false,161481⟩⟩,
        ⟨⟨true,17826⟩,⟨true,16961⟩⟩, ⟨⟨false,1622⟩,⟨false,2369⟩⟩, ⟨⟨true,565⟩,⟨false,166⟩⟩,
        ⟨⟨true,231⟩,⟨false,496⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,14291948878756⟩,⟨false,14305924389373⟩⟩, [
        ⟨⟨false,14230894691638⟩,⟨false,14244892498672⟩⟩,
        ⟨⟨true,1252745661345⟩,⟨true,1250300778876⟩⟩,
        ⟨⟨false,121603949894⟩,⟨false,121941287168⟩⟩,
        ⟨⟨true,12180507489⟩,⟨true,12136743797⟩⟩, ⟨⟨false,1249158169⟩,⟨false,1254668719⟩⟩,
        ⟨⟨true,130860111⟩,⟨true,130177489⟩⟩, ⟨⟨false,13796505⟩,⟨false,13880693⟩⟩,
        ⟨⟨true,1483103⟩,⟨true,1472236⟩⟩, ⟨⟨false,158635⟩,⟨false,160605⟩⟩,
        ⟨⟨true,17737⟩,⟨true,16823⟩⟩, ⟨⟨false,1592⟩,⟨false,2388⟩⟩, ⟨⟨true,580⟩,⟨false,201⟩⟩], [
        ⟨⟨false,14291948878756⟩,⟨false,14305924389373⟩⟩,
        ⟨⟨true,1258842919276⟩,⟨true,1256394821040⟩⟩,
        ⟨⟨false,122231204636⟩,⟨false,122569409717⟩⟩,
        ⟨⟨true,12246024761⟩,⟨true,12202115146⟩⟩, ⟨⟨false,1256086778⟩,⟨false,1261618604⟩⟩,
        ⟨⟨true,131602561⟩,⟨true,130917049⟩⟩, ⟨⟨false,13876331⟩,⟨false,13960903⟩⟩,
        ⟨⟨true,1491809⟩,⟨true,1480899⟩⟩, ⟨⟨false,159586⟩,⟨false,161560⟩⟩,
        ⟨⟨true,17842⟩,⟨true,16929⟩⟩, ⟨⟨false,1606⟩,⟨false,2401⟩⟩, ⟨⟨true,581⟩,⟨false,198⟩⟩,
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
        (hz : (⟨⟨true,78536544841⟩,⟨true,68719476736⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,78536544841⟩,⟨true,68719476736⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z52B0
