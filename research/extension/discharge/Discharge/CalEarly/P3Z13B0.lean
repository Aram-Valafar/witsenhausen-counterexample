import Discharge.CalEarly.P3Z13D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z13B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z13D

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

private def midA : Iv := ⟨⟨false,22387553993130⟩,⟨false,22389593598767⟩⟩
private def halfA : Iv := ⟨⟨false,4005895144012⟩,⟨false,4005958554157⟩⟩
private def midB : Iv := ⟨⟨false,30582752182779⟩,⟨false,30583803690670⟩⟩
private def halfB : Iv := ⟨⟨false,4188251537746⟩,⟨false,4189303045637⟩⟩
private def midDiff : Iv := ⟨⟨true,8195198189652⟩,⟨true,8194210091901⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4133041826320⟩,⟨true,4132989592064⟩⟩,
    ⟨⟨false,131914118341⟩,⟨false,131915048167⟩⟩, ⟨⟨false,1166501218⟩,⟨false,1166592155⟩⟩,
    ⟨⟨true,13630205⟩,⟨true,13630069⟩⟩, ⟨⟨true,1035231⟩,⟨true,1035139⟩⟩,
    ⟨⟨false,10999⟩,⟨false,11003⟩⟩, ⟨⟨false,1334⟩,⟨false,1338⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4132986258271⟩,⟨false,4133045196172⟩⟩,
    ⟨⟨false,133330999236⟩,⟨false,133367032145⟩⟩, ⟨⟨false,1484015146⟩,⟨false,1484688993⟩⟩,
    ⟨⟨true,12962921⟩,⟨true,12949973⟩⟩, ⟨⟨true,1360650⟩,⟨true,1359352⟩⟩,
    ⟨⟨false,6261⟩,⟨false,6287⟩⟩, ⟨⟨false,2139⟩,⟨false,2147⟩⟩, ⟨⟨false,21⟩,⟨false,26⟩⟩,
    ⟨⟨true,6⟩,⟨true,3⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1763955421492⟩,⟨false,1764532627749⟩⟩, [
        ⟨⟨false,1752904896816⟩,⟨false,1753487308749⟩⟩,
        ⟨⟨true,196451870789⟩,⟨true,196296631379⟩⟩,
        ⟨⟨false,22012274617⟩,⟨false,22040001992⟩⟩, ⟨⟨true,2476076939⟩,⟨true,2471779166⟩⟩,
        ⟨⟨false,277933718⟩,⟨false,278553044⟩⟩, ⟨⟨true,31378806⟩,⟨true,31293402⟩⟩,
        ⟨⟨false,3528055⟩,⟨false,3539512⟩⟩, ⟨⟨true,399791⟩,⟨true,398259⟩⟩,
        ⟨⟨false,45003⟩,⟨false,45227⟩⟩, ⟨⟨true,5140⟩,⟨true,5070⟩⟩,
        ⟨⟨false,554⟩,⟨false,605⟩⟩, ⟨⟨true,90⟩,⟨true,41⟩⟩], [
        ⟨⟨false,1763955421492⟩,⟨false,1764532627749⟩⟩,
        ⟨⟨true,197692764941⟩,⟨true,197537515164⟩⟩,
        ⟨⟨false,22151804158⟩,⟨false,22179601017⟩⟩, ⟨⟨true,2491802803⟩,⟨true,2487489356⟩⟩,
        ⟨⟨false,279704925⟩,⟨false,280326922⟩⟩, ⟨⟨true,31579165⟩,⟨true,31493349⟩⟩,
        ⟨⟨false,3550654⟩,⟨false,3562173⟩⟩, ⟨⟨true,402358⟩,⟨true,400819⟩⟩,
        ⟨⟨false,45293⟩,⟨false,45520⟩⟩, ⟨⟨true,5176⟩,⟨true,5107⟩⟩,
        ⟨⟨false,557⟩,⟨false,607⟩⟩, ⟨⟨true,90⟩,⟨true,41⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3054327182739⟩,⟨false,3055277670975⟩⟩, [
        ⟨⟨false,3037144125119⟩,⟨false,3038103629638⟩⟩,
        ⟨⟨true,321731339491⟩,⟨true,321473454323⟩⟩,
        ⟨⟨false,34235839425⟩,⟨false,34280187549⟩⟩, ⟨⟨true,3674167253⟩,⟨true,3667581966⟩⟩,
        ⟨⟨false,395126030⟩,⟨false,396035992⟩⟩, ⟨⟨true,42919528⟩,⟨true,42798884⟩⟩,
        ⟨⟨false,4659566⟩,⟨false,4675191⟩⟩, ⟨⟨true,511755⟩,⟨true,509712⟩⟩,
        ⟨⟨false,55983⟩,⟨false,56302⟩⟩, ⟨⟨true,6257⟩,⟨true,6135⟩⟩,
        ⟨⟨false,637⟩,⟨false,738⟩⟩, ⟨⟨true,126⟩,⟨true,28⟩⟩], [
        ⟨⟨false,3054327182739⟩,⟨false,3055277670975⟩⟩,
        ⟨⟨true,323572129217⟩,⟨true,323314274082⟩⟩,
        ⟨⟨false,34434164975⟩,⟨false,34478611981⟩⟩, ⟨⟨true,3695671770⟩,⟨true,3689064570⟩⟩,
        ⟨⟨false,397464939⟩,⟨false,398378523⟩⟩, ⟨⟨true,43175943⟩,⟨true,43054756⟩⟩,
        ⟨⟨false,4687687⟩,⟨false,4703389⟩⟩, ⟨⟨true,514869⟩,⟨true,512818⟩⟩,
        ⟨⟨false,56327⟩,⟨false,56649⟩⟩, ⟨⟨true,6298⟩,⟨true,6175⟩⟩,
        ⟨⟨false,640⟩,⟨false,740⟩⟩, ⟨⟨true,126⟩,⟨true,28⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,3990468686425⟩,⟨false,3991654510323⟩⟩, [
        ⟨⟨false,3970063140566⟩,⟨false,3971260594068⟩⟩,
        ⟨⟨true,399128784780⟩,⟨true,398803339456⟩⟩,
        ⟨⟨false,40662142450⟩,⟨false,40716196893⟩⟩, ⟨⟨true,4210716877⟩,⟨true,4202972195⟩⟩,
        ⟨⟨false,439841412⟩,⟨false,440878355⟩⟩, ⟨⟨true,46676460⟩,⟨true,46542563⟩⟩,
        ⟨⟨false,4973728⟩,⟨false,4990717⟩⟩, ⟨⟨true,538330⟩,⟨true,536123⟩⟩,
        ⟨⟨false,58188⟩,⟨false,58566⟩⟩, ⟨⟨true,6469⟩,⟨true,6298⟩⟩,
        ⟨⟨false,628⟩,⟨false,778⟩⟩, ⟨⟨true,158⟩,⟨true,12⟩⟩], [
        ⟨⟨false,3990468686425⟩,⟨false,3991654510323⟩⟩,
        ⟨⟨true,401238008018⟩,⟨true,400912634059⟩⟩,
        ⟨⟨false,40882890977⟩,⟨false,40937055987⟩⟩, ⟨⟨true,4234101002⟩,⟨true,4226332123⟩⟩,
        ⟨⟨false,442337871⟩,⟨false,443378737⟩⟩, ⟨⟨true,46946162⟩,⟨true,46811687⟩⟩,
        ⟨⟨false,5002966⟩,⟨false,5020037⟩⟩, ⟨⟨true,541536⟩,⟨true,539327⟩⟩,
        ⟨⟨false,58541⟩,⟨false,58920⟩⟩, ⟨⟨true,6511⟩,⟨true,6338⟩⟩,
        ⟨⟨false,631⟩,⟨false,780⟩⟩, ⟨⟨true,158⟩,⟨true,12⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4664015140323⟩,⟨false,4665344794752⟩⟩, [
        ⟨⟨false,4642034972562⟩,⟨false,4643377934040⟩⟩,
        ⟨⟨true,445028478883⟩,⟨true,444658639627⟩⟩,
        ⟨⟨false,43803232330⟩,⟨false,43862770190⟩⟩, ⟨⟨true,4427237139⟩,⟨true,4418941826⟩⟩,
        ⟨⟨false,454744935⟩,⟨false,455832274⟩⟩, ⟨⟨true,47712967⟩,⟨true,47574655⟩⟩,
        ⟨⟨false,5045435⟩,⟨false,5062824⟩⟩, ⟨⟨true,543384⟩,⟨true,541103⟩⟩,
        ⟨⟨false,58513⟩,⟨false,58941⟩⟩, ⟨⟨true,6518⟩,⟨true,6298⟩⟩,
        ⟨⟨false,612⟩,⟨false,810⟩⟩, ⟨⟨true,190⟩,⟨false,4⟩⟩], [
        ⟨⟨false,4664015140323⟩,⟨false,4665344794752⟩⟩,
        ⟨⟨true,447245940002⟩,⟨true,446876199942⟩⟩,
        ⟨⟨false,44031452055⟩,⟨false,44091104783⟩⟩, ⟨⟨true,4451139412⟩,⟨true,4442819157⟩⟩,
        ⟨⟨false,457277347⟩,⟨false,458368701⟩⟩, ⟨⟨true,47985184⟩,⟨true,47846289⟩⟩,
        ⟨⟨false,5074848⟩,⟨false,5092319⟩⟩, ⟨⟨true,546600⟩,⟨true,544318⟩⟩,
        ⟨⟨false,58868⟩,⟨false,59296⟩⟩, ⟨⟨true,6560⟩,⟨true,6338⟩⟩,
        ⟨⟨false,615⟩,⟨false,812⟩⟩, ⟨⟨true,190⟩,⟨false,4⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5144625371229⟩,⟨false,5146039489014⟩⟩, [
        ⟨⟨false,5121951798691⟩,⟨false,5123380217930⟩⟩,
        ⟨⟨true,470743282984⟩,⟨true,470344249984⟩⟩,
        ⟨⟨false,45186546996⟩,⟨false,45249038327⟩⟩, ⟨⟨true,4502427046⟩,⟨true,4493893826⟩⟩,
        ⟨⟨false,458829855⟩,⟨false,459934600⟩⟩, ⟨⟨true,47938068⟩,⟨true,47798523⟩⟩,
        ⟨⟨false,5057753⟩,⟨false,5075258⟩⟩, ⟨⟨true,544095⟩,⟨true,541763⟩⟩,
        ⟨⟨false,58527⟩,⟨false,59003⟩⟩, ⟨⟨true,6550⟩,⟨true,6282⟩⟩,
        ⟨⟨false,596⟩,⟨false,842⟩⟩, ⟨⟨true,222⟩,⟨false,20⟩⟩], [
        ⟨⟨false,5144625371229⟩,⟨false,5146039489014⟩⟩,
        ⟨⟨true,472998300404⟩,⟨true,472599381032⟩⟩,
        ⟨⟨false,45416814357⟩,⟨false,45479421996⟩⟩, ⟨⟨true,4526441751⟩,⟨true,4517883383⟩⟩,
        ⟨⟨false,461368449⟩,⟨false,462477229⟩⟩, ⟨⟨true,48210628⟩,⟨true,48070501⟩⟩,
        ⟨⟨false,5087187⟩,⟨false,5104771⟩⟩, ⟨⟨true,547313⟩,⟨true,544980⟩⟩,
        ⟨⟨false,58882⟩,⟨false,59358⟩⟩, ⟨⟨true,6592⟩,⟨true,6322⟩⟩,
        ⟨⟨false,599⟩,⟨false,844⟩⟩, ⟨⟨true,222⟩,⟨false,20⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5484734173517⟩,⟨false,5486195222331⟩⟩, [
        ⟨⟨false,5461801855414⟩,⟨false,5463277733195⟩⟩,
        ⟨⟨true,483926239069⟩,⟨true,483507930810⟩⟩,
        ⟨⟨false,45702567941⟩,⟨false,45766533462⟩⟩, ⟨⟨true,4522975344⟩,⟨true,4514353762⟩⟩,
        ⟨⟨false,459649793⟩,⟨false,460759363⟩⟩, ⟨⟨true,47971518⟩,⟨true,47831696⟩⟩,
        ⟨⟨false,5059086⟩,⟨false,5076650⟩⟩, ⟨⟨true,544174⟩,⟨true,541794⟩⟩,
        ⟨⟨false,58511⟩,⟨false,59035⟩⟩, ⟨⟨true,6582⟩,⟨true,6266⟩⟩,
        ⟨⟨false,580⟩,⟨false,874⟩⟩, ⟨⟨true,254⟩,⟨false,36⟩⟩], [
        ⟨⟨false,5484734173517⟩,⟨false,5486195222331⟩⟩,
        ⟨⟨true,486191509908⟩,⟨true,485773320851⟩⟩,
        ⟨⟨false,45933246438⟩,⟨false,45997328682⟩⟩, ⟨⟨true,4547006734⟩,⟨true,4538359961⟩⟩,
        ⟨⟨false,462189064⟩,⟨false,463302676⟩⟩, ⟨⟨true,48244109⟩,⟨true,48103702⟩⟩,
        ⟨⟨false,5088521⟩,⟨false,5106164⟩⟩, ⟨⟨true,547392⟩,⟨true,545011⟩⟩,
        ⟨⟨false,58866⟩,⟨false,59390⟩⟩, ⟨⟨true,6624⟩,⟨true,6306⟩⟩,
        ⟨⟨false,583⟩,⟨false,876⟩⟩, ⟨⟨true,254⟩,⟨false,36⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5723428520975⟩,⟨false,5724913506365⟩⟩, [
        ⟨⟨false,5700425710968⟩,⟨false,5701925754712⟩⟩,
        ⟨⟨true,489637121895⟩,⟨true,489205992547⟩⟩,
        ⟨⟨false,45842981492⟩,⟨false,45907582372⟩⟩, ⟨⟨true,4526558290⟩,⟨true,4517912043⟩⟩,
        ⟨⟨false,459742159⟩,⟨false,460852636⟩⟩, ⟨⟨true,47974015⟩,⟨true,47834124⟩⟩,
        ⟨⟨false,5059128⟩,⟨false,5076741⟩⟩, ⟨⟨true,544206⟩,⟨true,541778⟩⟩,
        ⟨⟨false,58495⟩,⟨false,59067⟩⟩, ⟨⟨true,6614⟩,⟨true,6250⟩⟩,
        ⟨⟨false,564⟩,⟨false,906⟩⟩, ⟨⟨true,286⟩,⟨false,52⟩⟩], [
        ⟨⟨false,5723428520975⟩,⟨false,5724913506365⟩⟩,
        ⟨⟨true,491904177718⟩,⟨true,491473168824⟩⟩,
        ⟨⟨false,46073706363⟩,⟨false,46138424050⟩⟩, ⟨⟨true,4550590913⟩,⟨true,4541919470⟩⟩,
        ⟨⟨false,462281461⟩,⟨false,463395980⟩⟩, ⟨⟨true,48246607⟩,⟨true,48106130⟩⟩,
        ⟨⟨false,5088563⟩,⟨false,5106255⟩⟩, ⟨⟨true,547424⟩,⟨true,544995⟩⟩,
        ⟨⟨false,58850⟩,⟨false,59422⟩⟩, ⟨⟨true,6656⟩,⟨true,6290⟩⟩,
        ⟨⟨false,567⟩,⟨false,908⟩⟩, ⟨⟨true,286⟩,⟨false,52⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,5889565304685⟩,⟨false,5891060693723⟩⟩, [
        ⟨⟨false,5866554231563⟩,⟨false,5868064732805⟩⟩,
        ⟨⟨true,491133688476⟩,⟨true,490693941478⟩⟩,
        ⟨⟨false,45859363594⟩,⟨false,45924143778⟩⟩, ⟨⟨true,4526761302⟩,⟨true,4518111761⟩⟩,
        ⟨⟨false,459744723⟩,⟨false,460855293⟩⟩, ⟨⟨true,47974078⟩,⟨true,47834138⟩⟩,
        ⟨⟨false,5059112⟩,⟨false,5076773⟩⟩, ⟨⟨true,544238⟩,⟨true,541762⟩⟩,
        ⟨⟨false,58479⟩,⟨false,59099⟩⟩, ⟨⟨true,6646⟩,⟨true,6234⟩⟩,
        ⟨⟨false,548⟩,⟨false,938⟩⟩, ⟨⟨true,318⟩,⟨false,68⟩⟩], [
        ⟨⟨false,5889565304685⟩,⟨false,5891060693723⟩⟩,
        ⟨⟨true,493400844988⟩,⟨true,492961218432⟩⟩,
        ⟨⟨false,46090089767⟩,⟨false,46154986763⟩⟩, ⟨⟨true,4550793941⟩,⟨true,4542119203⟩⟩,
        ⟨⟨false,462284025⟩,⟨false,463398637⟩⟩, ⟨⟨true,48246670⟩,⟨true,48106144⟩⟩,
        ⟨⟨false,5088547⟩,⟨false,5106287⟩⟩, ⟨⟨true,547456⟩,⟨true,544979⟩⟩,
        ⟨⟨false,58834⟩,⟨false,59454⟩⟩, ⟨⟨true,6688⟩,⟨true,6274⟩⟩,
        ⟨⟨false,551⟩,⟨false,940⟩⟩, ⟨⟨true,318⟩,⟨false,68⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,6004243480304⟩,⟨false,6005746008623⟩⟩, [
        ⟨⟨false,5981229256501⟩,⟨false,5982746924655⟩⟩,
        ⟨⟨true,490447786260⟩,⟨true,490002160719⟩⟩,
        ⟨⟨false,45865597360⟩,⟨false,45930457151⟩⟩, ⟨⟨true,4526697347⟩,⟨true,4518046593⟩⟩,
        ⟨⟨false,459745410⟩,⟨false,460856038⟩⟩, ⟨⟨true,47974091⟩,⟨true,47834103⟩⟩,
        ⟨⟨false,5059096⟩,⟨false,5076805⟩⟩, ⟨⟨true,544255⟩,⟨true,541731⟩⟩,
        ⟨⟨false,58463⟩,⟨false,59131⟩⟩, ⟨⟨true,6663⟩,⟨true,6203⟩⟩,
        ⟨⟨false,532⟩,⟨false,970⟩⟩, ⟨⟨true,335⟩,⟨false,99⟩⟩], [
        ⟨⟨false,6004243480304⟩,⟨false,6005746008623⟩⟩,
        ⟨⟨true,492714910355⟩,⟨true,492269405532⟩⟩,
        ⟨⟨false,46096323884⟩,⟨false,46161300497⟩⟩, ⟨⟨true,4550729982⟩,⟨true,4542054029⟩⟩,
        ⟨⟨false,462284712⟩,⟨false,463399382⟩⟩, ⟨⟨true,48246683⟩,⟨true,48106109⟩⟩,
        ⟨⟨false,5088531⟩,⟨false,5106319⟩⟩, ⟨⟨true,547473⟩,⟨true,544948⟩⟩,
        ⟨⟨false,58818⟩,⟨false,59486⟩⟩, ⟨⟨true,6705⟩,⟨true,6243⟩⟩,
        ⟨⟨false,535⟩,⟨false,972⟩⟩, ⟨⟨true,335⟩,⟨false,99⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6082746428515⟩,⟨false,6084257139493⟩⟩, [
        ⟨⟨false,6059714017377⟩,⟨false,6061239945925⟩⟩,
        ⟨⟨true,488796701745⟩,⟨true,488347000756⟩⟩,
        ⟨⟨false,45901808065⟩,⟨false,45966830579⟩⟩, ⟨⟨true,4525872856⟩,⟨true,4517216401⟩⟩,
        ⟨⟨false,459764799⟩,⟨false,460875636⟩⟩, ⟨⟨true,47973646⟩,⟨true,47833605⟩⟩,
        ⟨⟨false,5059086⟩,⟨false,5076843⟩⟩, ⟨⟨true,544271⟩,⟨true,541699⟩⟩,
        ⟨⟨false,58447⟩,⟨false,59163⟩⟩, ⟨⟨true,6679⟩,⟨true,6171⟩⟩,
        ⟨⟨false,516⟩,⟨false,1002⟩⟩, ⟨⟨true,351⟩,⟨false,131⟩⟩], [
        ⟨⟨false,6082746428515⟩,⟨false,6084257139493⟩⟩,
        ⟨⟨true,491063411590⟩,⟨true,490613832363⟩⟩,
        ⟨⟨false,46132544338⟩,⟨false,46197683673⟩⟩, ⟨⟨true,4549905255⟩,⟨true,4541223602⟩⟩,
        ⟨⟨false,462304107⟩,⟨false,463418984⟩⟩, ⟨⟨true,48246238⟩,⟨true,48105610⟩⟩,
        ⟨⟨false,5088521⟩,⟨false,5106357⟩⟩, ⟨⟨true,547489⟩,⟨true,544916⟩⟩,
        ⟨⟨false,58802⟩,⟨false,59518⟩⟩, ⟨⟨true,6721⟩,⟨true,6211⟩⟩,
        ⟨⟨false,519⟩,⟨false,1004⟩⟩, ⟨⟨true,351⟩,⟨false,131⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6136041923611⟩,⟨false,6137560443608⟩⟩, [
        ⟨⟨false,6112974084299⟩,⟨false,6114507912562⟩⟩,
        ⟨⟨true,486870905032⟩,⟨true,486418340852⟩⟩,
        ⟨⟨false,45972450949⟩,⟨false,46037669347⟩⟩, ⟨⟨true,4523245013⟩,⟨true,4514577865⟩⟩,
        ⟨⟨false,459863842⟩,⟨false,460975268⟩⟩, ⟨⟨true,47969886⟩,⟨true,47829774⟩⟩,
        ⟨⟨false,5059207⟩,⟨false,5077014⟩⟩, ⟨⟨true,544287⟩,⟨true,541667⟩⟩,
        ⟨⟨false,58431⟩,⟨false,59195⟩⟩, ⟨⟨true,6695⟩,⟨true,6139⟩⟩,
        ⟨⟨false,500⟩,⟨false,1034⟩⟩, ⟨⟨true,367⟩,⟨false,163⟩⟩], [
        ⟨⟨false,6136041923611⟩,⟨false,6137560443608⟩⟩,
        ⟨⟨true,489136296977⟩,⟨true,488683856223⟩⟩,
        ⟨⟨false,46203236915⟩,⟨false,46268572122⟩⟩, ⟨⟨true,4547275515⟩,⟨true,4538583164⟩⟩,
        ⟨⟨false,462403224⟩,⟨false,463518691⟩⟩, ⟨⟨true,48242475⟩,⟨true,48101774⟩⟩,
        ⟨⟨false,5088642⟩,⟨false,5106528⟩⟩, ⟨⟨true,547505⟩,⟨true,544884⟩⟩,
        ⟨⟨false,58786⟩,⟨false,59550⟩⟩, ⟨⟨true,6737⟩,⟨true,6179⟩⟩,
        ⟨⟨false,503⟩,⟨false,1036⟩⟩, ⟨⟨true,367⟩,⟨false,163⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6171925388851⟩,⟨false,6173450695244⟩⟩, [
        ⟨⟨false,6148809848648⟩,⟨false,6150350547284⟩⟩,
        ⟨⟨true,485030929777⟩,⟨true,484576330973⟩⟩,
        ⟨⟨false,46067606034⟩,⟨false,46133019597⟩⟩, ⟨⟨true,4518288625⟩,⟨true,4509606897⟩⟩,
        ⟨⟨false,460123805⟩,⟨false,461236269⟩⟩, ⟨⟨true,47956182⟩,⟨true,47815953⟩⟩,
        ⟨⟨false,5059914⟩,⟨false,5077772⟩⟩, ⟨⟨true,544272⟩,⟨true,541604⟩⟩,
        ⟨⟨false,58415⟩,⟨false,59227⟩⟩, ⟨⟨true,6711⟩,⟨true,6107⟩⟩,
        ⟨⟨false,484⟩,⟨false,1066⟩⟩, ⟨⟨true,383⟩,⟨false,195⟩⟩], [
        ⟨⟨false,6171925388851⟩,⟨false,6173450695244⟩⟩,
        ⟨⟨true,487293837201⟩,⟨true,486839363747⟩⟩,
        ⟨⟨false,46298522327⟩,⟨false,46364052711⟩⟩, ⟨⟨true,4542312239⟩,⟨true,4533605310⟩⟩,
        ⟨⟨false,462663552⟩,⟨false,463780058⟩⟩, ⟨⟨true,48228749⟩,⟨true,48087932⟩⟩,
        ⟨⟨false,5089350⟩,⟨false,5107286⟩⟩, ⟨⟨true,547490⟩,⟨true,544821⟩⟩,
        ⟨⟨false,58770⟩,⟨false,59582⟩⟩, ⟨⟨true,6753⟩,⟨true,6147⟩⟩,
        ⟨⟨false,487⟩,⟨false,1068⟩⟩, ⟨⟨true,383⟩,⟨false,195⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6195885983442⟩,⟨false,6197416849516⟩⟩, [
        ⟨⟨false,6172717062612⟩,⟨false,6174263389798⟩⟩,
        ⟨⟨true,483438823907⟩,⟨true,482982766823⟩⟩,
        ⟨⟨false,46174089079⟩,⟨false,46239679535⟩⟩, ⟨⟨true,4511135937⟩,⟨true,4502437237⟩⟩,
        ⟨⟨false,460606313⟩,⟨false,461720290⟩⟩, ⟨⟨true,47923517⟩,⟨true,47783119⟩⟩,
        ⟨⟨false,5062114⟩,⟨false,5080029⟩⟩, ⟨⟨true,544145⟩,⟨true,541428⟩⟩,
        ⟨⟨false,58401⟩,⟨false,59261⟩⟩, ⟨⟨true,6727⟩,⟨true,6075⟩⟩,
        ⟨⟨false,468⟩,⟨false,1098⟩⟩, ⟨⟨true,399⟩,⟨false,227⟩⟩], [
        ⟨⟨false,6195885983442⟩,⟨false,6197416849516⟩⟩,
        ⟨⟨true,485698145737⟩,⟨true,485242215828⟩⟩,
        ⟨⟨false,46405247263⟩,⟨false,46470954578⟩⟩, ⟨⟨true,4535143165⟩,⟨true,4526419250⟩⟩,
        ⟨⟨false,463147174⟩,⟨false,464265195⟩⟩, ⟨⟨true,48196008⟩,⟨true,48055020⟩⟩,
        ⟨⟨false,5091555⟩,⟨false,5109548⟩⟩, ⟨⟨true,547362⟩,⟨true,544644⟩⟩,
        ⟨⟨false,58756⟩,⟨false,59616⟩⟩, ⟨⟨true,6769⟩,⟨true,6115⟩⟩,
        ⟨⟨false,471⟩,⟨false,1100⟩⟩, ⟨⟨true,399⟩,⟨false,227⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6211753177951⟩,⟨false,6213288411568⟩⟩, [
        ⟨⟨false,6188530902877⟩,⟨false,6190081649523⟩⟩,
        ⟨⟨true,482143528779⟩,⟨true,481686411911⟩⟩,
        ⟨⟨false,46280488310⟩,⟨false,46346230496⟩⟩, ⟨⟨true,4502370701⟩,⟨true,4493654295⟩⟩,
        ⟨⟨false,461330473⟩,⟨false,462446348⟩⟩, ⟨⟨true,47863539⟩,⟨true,47722906⟩⟩,
        ⟨⟨false,5067076⟩,⟨false,5085055⟩⟩, ⟨⟨true,543753⟩,⟨true,540987⟩⟩,
        ⟨⟨false,58412⟩,⟨false,59320⟩⟩, ⟨⟨true,6743⟩,⟨true,6043⟩⟩,
        ⟨⟨false,452⟩,⟨false,1130⟩⟩, ⟨⟨true,415⟩,⟨false,259⟩⟩], [
        ⟨⟨false,6211753177951⟩,⟨false,6213288411568⟩⟩,
        ⟨⟨true,484398455205⟩,⟨true,483941467194⟩⟩,
        ⟨⟨false,46512009633⟩,⟨false,46577868761⟩⟩, ⟨⟨true,4526347839⟩,⟨true,4517606192⟩⟩,
        ⟨⟨false,463873834⟩,⟨false,464993757⟩⟩, ⟨⟨true,48135820⟩,⟨true,47994596⟩⟩,
        ⟨⟨false,5096535⟩,⟨false,5114594⟩⟩, ⟨⟨true,546969⟩,⟨true,544203⟩⟩,
        ⟨⟨false,58767⟩,⟨false,59676⟩⟩, ⟨⟨true,6785⟩,⟨true,6083⟩⟩,
        ⟨⟨false,455⟩,⟨false,1132⟩⟩, ⟨⟨true,415⟩,⟨false,259⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6222174001414⟩,⟨false,6223712557081⟩⟩, [
        ⟨⟨false,6198902379113⟩,⟨false,6200456484327⟩⟩,
        ⟨⟨true,481134542537⟩,⟨true,480676641313⟩⟩,
        ⟨⟨false,46378847740⟩,⟨false,46444715418⟩⟩, ⟨⟨true,4492762526⟩,⟨true,4484028972⟩⟩,
        ⟨⟨false,462270976⟩,⟨false,463389006⟩⟩, ⟨⟨true,47771308⟩,⟨true,47630373⟩⟩,
        ⟨⟨false,5076119⟩,⟨false,5094175⟩⟩, ⟨⟨true,542883⟩,⟨true,540068⟩⟩,
        ⟨⟨false,58476⟩,⟨false,59433⟩⟩, ⟨⟨true,6759⟩,⟨true,6011⟩⟩,
        ⟨⟨false,436⟩,⟨false,1162⟩⟩, ⟨⟨true,431⟩,⟨false,291⟩⟩], [
        ⟨⟨false,6222174001414⟩,⟨false,6223712557081⟩⟩,
        ⟨⟨true,483384648411⟩,⟨true,482926877273⟩⟩,
        ⟨⟨false,46610840924⟩,⟨false,46676825677⟩⟩, ⟨⟨true,4516693382⟩,⟨true,4507934548⟩⟩,
        ⟨⟨false,464818889⟩,⟨false,465940970⟩⟩, ⟨⟨true,48043142⟩,⟨true,47901617⟩⟩,
        ⟨⟨false,5105621⟩,⟨false,5123759⟩⟩, ⟨⟨true,546095⟩,⟨true,543279⟩⟩,
        ⟨⟨false,58832⟩,⟨false,59789⟩⟩, ⟨⟨true,6801⟩,⟨true,6051⟩⟩,
        ⟨⟨false,439⟩,⟨false,1164⟩⟩, ⟨⟨true,431⟩,⟨false,291⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6228961398680⟩,⟨false,6230502415694⟩⟩, [
        ⟨⟨false,6205646687811⟩,⟨false,6207203278377⟩⟩,
        ⟨⟨true,480374308785⟩,⟨true,479915829521⟩⟩,
        ⟨⟨false,46464674772⟩,⟨false,46530643441⟩⟩, ⟨⟨true,4483058142⟩,⟨true,4474308836⟩⟩,
        ⟨⟨false,463369931⟩,⟨false,464490260⟩⟩, ⟨⟨true,47646683⟩,⟨true,47505395⟩⟩,
        ⟨⟨false,5090256⟩,⟨false,5108399⟩⟩, ⟨⟨true,541295⟩,⟨true,538427⟩⟩,
        ⟨⟨false,58637⟩,⟨false,59642⟩⟩, ⟨⟨true,6762⟩,⟨true,5966⟩⟩,
        ⟨⟨false,420⟩,⟨false,1194⟩⟩, ⟨⟨true,447⟩,⟨false,323⟩⟩], [
        ⟨⟨false,6228961398680⟩,⟨false,6230502415694⟩⟩,
        ⟨⟨true,482619542554⟩,⟨true,482161194061⟩⟩,
        ⟨⟨false,46697219694⟩,⟨false,46763305623⟩⟩, ⟨⟨true,4506926417⟩,⟨true,4498151787⟩⟩,
        ⟨⟨false,465924956⟩,⟨false,467049341⟩⟩, ⟨⟨true,47917708⟩,⟨true,47775828⟩⟩,
        ⟨⟨false,5119851⟩,⟨false,5138077⟩⟩, ⟨⟨true,544498⟩,⟨true,541629⟩⟩,
        ⟨⟨false,58994⟩,⟨false,59999⟩⟩, ⟨⟨true,6804⟩,⟨true,6006⟩⟩,
        ⟨⟨false,423⟩,⟨false,1196⟩⟩, ⟨⟨true,447⟩,⟨false,323⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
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
    ⟨true, ⟨⟨false,5708334179253⟩,⟨false,5715231517011⟩⟩, [
        ⟨⟨false,5671773344000⟩,⟨false,5678677991824⟩⟩,
        ⟨⟨true,643331450479⟩,⟨true,642041152469⟩⟩,
        ⟨⟨false,72776350134⟩,⟨false,72981035865⟩⟩, ⟨⟨true,8290240754⟩,⟨true,8260288527⟩⟩,
        ⟨⟨false,938795490⟩,⟨false,942973480⟩⟩, ⟨⟨true,107398851⟩,⟨true,106834133⟩⟩,
        ⟨⟨false,12173172⟩,⟨false,12247849⟩⟩, ⟨⟨true,1398542⟩,⟨true,1388798⟩⟩,
        ⟨⟨false,158625⟩,⟨false,159908⟩⟩, ⟨⟨true,18323⟩,⟨true,18125⟩⟩,
        ⟨⟨false,2050⟩,⟨false,2123⟩⟩, ⟨⟨true,268⟩,⟨true,211⟩⟩], [
        ⟨⟨false,5708334179253⟩,⟨false,5715231517011⟩⟩,
        ⟨⟨true,647483765073⟩,⟨true,646190927939⟩⟩,
        ⟨⟨false,73247982873⟩,⟨false,73453345010⟩⟩, ⟨⟨true,8344034290⟩,⟨true,8313960386⟩⟩,
        ⟨⟨false,944911164⟩,⟨false,949108181⟩⟩, ⟨⟨true,108099349⟩,⟨true,107531864⟩⟩,
        ⟨⟨false,12252870⟩,⟨false,12327938⟩⟩, ⟨⟨true,1407708⟩,⟨true,1397914⟩⟩,
        ⟨⟨false,159668⟩,⟨false,160960⟩⟩, ⟨⟨true,18446⟩,⟨true,18246⟩⟩,
        ⟨⟨false,2064⟩,⟨false,2139⟩⟩, ⟨⟨true,270⟩,⟨true,212⟩⟩, ⟨⟨false,0⟩,⟨false,55⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,9290658683484⟩,⟨false,9301352602788⟩⟩, [
        ⟨⟨false,9236647538291⟩,⟨false,9247356866509⟩⟩,
        ⟨⟨true,995702196015⟩,⟨true,993732025919⟩⟩,
        ⟨⟨false,107534355302⟩,⟨false,107836805017⟩⟩,
        ⟨⟨true,11744240835⟩,⟨true,11701535005⟩⟩, ⟨⟨false,1280092727⟩,⟨false,1285845313⟩⟩,
        ⟨⟨true,141493860⟩,⟨true,140741434⟩⟩, ⟨⟨false,15547455⟩,⟨false,15644003⟩⟩,
        ⟨⟨true,1737400⟩,⟨true,1725131⟩⟩, ⟨⟨false,192190⟩,⟨false,193789⟩⟩,
        ⟨⟨true,21734⟩,⟨true,21459⟩⟩, ⟨⟨false,2361⟩,⟨false,2490⟩⟩, ⟨⟨true,328⟩,⟨true,218⟩⟩], [
        ⟨⟨false,9290658683484⟩,⟨false,9301352602788⟩⟩,
        ⟨⟨true,1001582946415⟩,⟨true,999609498106⟩⟩,
        ⟨⟨false,108177339563⟩,⟨false,108480694147⟩⟩,
        ⟨⟨true,11815096344⟩,⟨true,11772230488⟩⟩, ⟨⟨false,1287902527⟩,⟨false,1293679540⟩⟩,
        ⟨⟨true,142363930⟩,⟨true,141608030⟩⟩, ⟨⟨false,15644016⟩,⟨false,15741036⟩⟩,
        ⟨⟨true,1748266⟩,⟨true,1735931⟩⟩, ⟨⟨false,193400⟩,⟨false,195010⟩⟩,
        ⟨⟨true,21876⟩,⟨true,21597⟩⟩, ⟨⟨false,2376⟩,⟨false,2507⟩⟩, ⟨⟨true,330⟩,⟨true,219⟩⟩,
        ⟨⟨true,16⟩,⟨false,87⟩⟩, ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,11518498164221⟩,⟨false,11531222541774⟩⟩, [
        ⟨⟨false,11456602829678⟩,⟨false,11469348698017⟩⟩,
        ⟨⟨true,1182580291634⟩,⟨true,1180258557426⟩⟩,
        ⟨⟨false,123245937935⟩,⟨false,123593488258⟩⟩,
        ⟨⟨true,13076057576⟩,⟨true,13028211081⟩⟩, ⟨⟨false,1392386437⟩,⟨false,1398689060⟩⟩,
        ⟨⟨true,151077757⟩,⟨true,150268700⟩⟩, ⟨⟨false,16357620⟩,⟨false,16459872⟩⟩,
        ⟨⟨true,1807025⟩,⟨true,1794163⟩⟩, ⟨⟨false,198067⟩,⟨false,199762⟩⟩,
        ⟨⟨true,22271⟩,⟨true,21938⟩⟩, ⟨⟨false,2380⟩,⟨false,2558⟩⟩, ⟨⟨true,360⟩,⟨true,202⟩⟩], [
        ⟨⟨false,11518498164221⟩,⟨false,11531222541774⟩⟩,
        ⟨⟨true,1189126937379⟩,⟨true,1186801770336⟩⟩,
        ⟨⟨false,123945272842⟩,⟨false,124293798699⟩⟩,
        ⟨⟨true,13151705025⟩,⟨true,13103687527⟩⟩, ⟨⟨false,1400602804⟩,⟨false,1406931220⟩⟩,
        ⟨⟨true,151982632⟩,⟨true,151169949⟩⟩, ⟨⟨false,16457140⟩,⟨false,16559882⟩⟩,
        ⟨⟨true,1818145⟩,⟨true,1805216⟩⟩, ⟨⟨false,199299⟩,⟨false,201005⟩⟩,
        ⟨⟨true,22413⟩,⟨true,22078⟩⟩, ⟨⟨false,2395⟩,⟨false,2575⟩⟩, ⟨⟨true,362⟩,⟨true,203⟩⟩,
        ⟨⟨true,32⟩,⟨false,119⟩⟩, ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,12891484785304⟩,⟨false,12905256849506⟩⟩, [
        ⟨⟨false,12826276984517⟩,⟨false,12840074363295⟩⟩,
        ⟨⟨true,1277683072433⟩,⟨true,1275182368557⟩⟩,
        ⟨⟨false,129848948489⟩,⟨false,130216499418⟩⟩,
        ⟨⟨true,13538974172⟩,⟨true,13489192051⟩⟩, ⟨⟨false,1424683094⟩,⟨false,1431159998⟩⟩,
        ⟨⟨true,153363295⟩,⟨true,152539180⟩⟩, ⟨⟨false,16517752⟩,⟨false,16621299⟩⟩,
        ⟨⟨true,1818479⟩,⟨true,1805479⟩⟩, ⟨⟨false,198849⟩,⟨false,200599⟩⟩,
        ⟨⟨true,22353⟩,⟨true,21971⟩⟩, ⟨⟨false,2364⟩,⟨false,2590⟩⟩, ⟨⟨true,392⟩,⟨true,186⟩⟩], [
        ⟨⟨false,12891484785304⟩,⟨false,12905256849506⟩⟩,
        ⟨⟨true,1284460979099⟩,⟨true,1281956838469⟩⟩,
        ⟨⟨false,130564485531⟩,⟨false,130933031655⟩⟩,
        ⟨⟨true,13615763430⟩,⟨true,13565807536⟩⟩, ⟨⟨false,1432979805⟩,⟨false,1439482796⟩⟩,
        ⟨⟨true,154273887⟩,⟨true,153446113⟩⟩, ⟨⟨false,16617675⟩,⟨false,16721712⟩⟩,
        ⟨⟨true,1829627⟩,⟨true,1816560⟩⟩, ⟨⟨false,200082⟩,⟨false,201844⟩⟩,
        ⟨⟨true,22495⟩,⟨true,22111⟩⟩, ⟨⟨false,2379⟩,⟨false,2607⟩⟩, ⟨⟨true,394⟩,⟨true,187⟩⟩,
        ⟨⟨true,48⟩,⟨false,151⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,13730002322976⟩,⟨false,13744289921233⟩⟩, [
        ⟨⟨false,13663539489103⟩,⟨false,13677854486575⟩⟩,
        ⟨⟨true,1323402705140⟩,⟨true,1320812145340⟩⟩,
        ⟨⟨false,132350808934⟩,⟨false,132726764973⟩⟩,
        ⟨⟨true,13677617175⟩,⟨true,13627174142⟩⟩, ⟨⟨false,1432336059⟩,⟨false,1438860899⟩⟩,
        ⟨⟨true,153793385⟩,⟨true,152965918⟩⟩, ⟨⟨false,16541656⟩,⟨false,16645457⟩⟩,
        ⟨⟨true,1819864⟩,⟨true,1806801⟩⟩, ⟨⟨false,198899⟩,⟨false,200701⟩⟩,
        ⟨⟨true,22385⟩,⟨true,21955⟩⟩, ⟨⟨false,2348⟩,⟨false,2622⟩⟩, ⟨⟨true,424⟩,⟨true,170⟩⟩], [
        ⟨⟨false,13730002322976⟩,⟨false,13744289921233⟩⟩,
        ⟨⟨true,1330249813770⟩,⟨true,1327655832683⟩⟩,
        ⟨⟨false,133070185033⟩,⟨false,133447141068⟩⟩,
        ⟨⟨true,13754621101⟩,⟨true,13704003709⟩⟩, ⟨⟨false,1440644768⟩,⟨false,1447195751⟩⟩,
        ⟨⟨true,154704656⟩,⟨true,153873524⟩⟩, ⟨⟨false,16641617⟩,⟨false,16745908⟩⟩,
        ⟨⟨true,1831016⟩,⟨true,1817886⟩⟩, ⟨⟨false,200133⟩,⟨false,201946⟩⟩,
        ⟨⟨true,22527⟩,⟨true,22095⟩⟩, ⟨⟨false,2363⟩,⟨false,2639⟩⟩, ⟨⟨true,426⟩,⟨true,171⟩⟩,
        ⟨⟨true,64⟩,⟨false,183⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,14237485242647⟩,⟨false,14252009651078⟩⟩, [
        ⟨⟨false,14170618574270⟩,⟨false,14185171359432⟩⟩,
        ⟨⟨true,1343531622491⟩,⟨true,1340896271316⟩⟩,
        ⟨⟨false,133155533787⟩,⟨false,133534754220⟩⟩,
        ⟨⟨true,13710409285⟩,⟨true,13659772315⟩⟩, ⟨⟨false,1433670135⟩,⟨false,1440205559⟩⟩,
        ⟨⟨true,153849070⟩,⟨true,153021017⟩⟩, ⟨⟨false,16543933⟩,⟨false,16647803⟩⟩,
        ⟨⟨true,1819986⟩,⟨true,1806874⟩⟩, ⟨⟨false,198883⟩,⟨false,200733⟩⟩,
        ⟨⟨true,22417⟩,⟨true,21939⟩⟩, ⟨⟨false,2332⟩,⟨false,2654⟩⟩, ⟨⟨true,456⟩,⟨true,154⟩⟩], [
        ⟨⟨false,14237485242647⟩,⟨false,14252009651078⟩⟩,
        ⟨⟨true,1350395081480⟩,⟨true,1347756317187⟩⟩,
        ⟨⟨false,133875579361⟩,⟨false,134255800777⟩⟩,
        ⟨⟨true,13787440972⟩,⟨true,13736629541⟩⟩, ⟨⟨false,1441979996⟩,⟨false,1448541571⟩⟩,
        ⟨⟨true,154760389⟩,⟨true,153928672⟩⟩, ⟨⟨false,16643895⟩,⟨false,16748257⟩⟩,
        ⟨⟨true,1831138⟩,⟨true,1817959⟩⟩, ⟨⟨false,200117⟩,⟨false,201978⟩⟩,
        ⟨⟨true,22559⟩,⟨true,22079⟩⟩, ⟨⟨false,2347⟩,⟨false,2671⟩⟩, ⟨⟨true,458⟩,⟨true,155⟩⟩,
        ⟨⟨true,80⟩,⟨false,215⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,14541849844902⟩,⟨false,14556471203584⟩⟩, [
        ⟨⟨false,14474887604563⟩,⟨false,14489537706260⟩⟩,
        ⟨⟨true,1351048338584⟩,⟨true,1348390553741⟩⟩,
        ⟨⟨false,133345728682⟩,⟨false,133726048368⟩⟩,
        ⟨⟨true,13715408710⟩,⟨true,13664728679⟩⟩, ⟨⟨false,1433802267⟩,⟨false,1440339266⟩⟩,
        ⟨⟨true,153852732⟩,⟨true,153024591⟩⟩, ⟨⟨false,16544008⟩,⟨false,16647927⟩⟩,
        ⟨⟨true,1820018⟩,⟨true,1806858⟩⟩, ⟨⟨false,198867⟩,⟨false,200765⟩⟩,
        ⟨⟨true,22449⟩,⟨true,21923⟩⟩, ⟨⟨false,2316⟩,⟨false,2686⟩⟩, ⟨⟨true,488⟩,⟨true,138⟩⟩], [
        ⟨⟨false,14541849844902⟩,⟨false,14556471203584⟩⟩,
        ⟨⟨true,1357914285979⟩,⟨true,1355253089972⟩⟩,
        ⟨⟨false,134065840648⟩,⟨false,134447161478⟩⟩,
        ⟨⟨true,13792442208⟩,⟨true,13741587708⟩⟩, ⟨⟨false,1442112176⟩,⟨false,1448675327⟩⟩,
        ⟨⟨true,154764051⟩,⟨true,153932247⟩⟩, ⟨⟨false,16643970⟩,⟨false,16748381⟩⟩,
        ⟨⟨true,1831170⟩,⟨true,1817943⟩⟩, ⟨⟨false,200101⟩,⟨false,202010⟩⟩,
        ⟨⟨true,22591⟩,⟨true,22063⟩⟩, ⟨⟨false,2331⟩,⟨false,2703⟩⟩, ⟨⟨true,490⟩,⟨true,139⟩⟩,
        ⟨⟨true,96⟩,⟨false,247⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,14722746395950⟩,⟨false,14737398598501⟩⟩, [
        ⟨⟨false,14655774090397⟩,⟨false,14670455111626⟩⟩,
        ⟨⟨true,1352790572443⟩,⟨true,1350121293439⟩⟩,
        ⟨⟨false,133365658357⟩,⟨false,133746226574⟩⟩,
        ⟨⟨true,13715665849⟩,⟨true,13664981112⟩⟩, ⟨⟨false,1433805626⟩,⟨false,1440342747⟩⟩,
        ⟨⟨true,153852807⟩,⟨true,153024617⟩⟩, ⟨⟨false,16543992⟩,⟨false,16647959⟩⟩,
        ⟨⟨true,1820050⟩,⟨true,1806842⟩⟩, ⟨⟨false,198851⟩,⟨false,200797⟩⟩,
        ⟨⟨true,22481⟩,⟨true,21907⟩⟩, ⟨⟨false,2300⟩,⟨false,2718⟩⟩, ⟨⟨true,520⟩,⟨true,122⟩⟩], [
        ⟨⟨false,14722746395950⟩,⟨false,14737398598501⟩⟩,
        ⟨⟨true,1359656647224⟩,⟨true,1356983957076⟩⟩,
        ⟨⟨false,134085772033⟩,⟨false,134467341400⟩⟩,
        ⟨⟨true,13792699369⟩,⟨true,13741840165⟩⟩, ⟨⟨false,1442115536⟩,⟨false,1448678808⟩⟩,
        ⟨⟨true,154764126⟩,⟨true,153932273⟩⟩, ⟨⟨false,16643954⟩,⟨false,16748413⟩⟩,
        ⟨⟨true,1831202⟩,⟨true,1817927⟩⟩, ⟨⟨false,200085⟩,⟨false,202042⟩⟩,
        ⟨⟨true,22623⟩,⟨true,22047⟩⟩, ⟨⟨false,2315⟩,⟨false,2735⟩⟩, ⟨⟨true,522⟩,⟨true,123⟩⟩,
        ⟨⟨true,112⟩,⟨false,279⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,14829283226920⟩,⟨false,14843952594375⟩⟩, [
        ⟨⟨false,14762308257899⟩,⟨false,14777006473739⟩⟩,
        ⟨⟨true,1352202528047⟩,⟨true,1349526689478⟩⟩,
        ⟨⟨false,133370914969⟩,⟨false,133751564181⟩⟩,
        ⟨⟨true,13715613025⟩,⟨true,13664927103⟩⟩, ⟨⟨false,1433806180⟩,⟨false,1440343360⟩⟩,
        ⟨⟨true,153852820⟩,⟨true,153024582⟩⟩, ⟨⟨false,16543976⟩,⟨false,16647991⟩⟩,
        ⟨⟨true,1820067⟩,⟨true,1806811⟩⟩, ⟨⟨false,198835⟩,⟨false,200829⟩⟩,
        ⟨⟨true,22498⟩,⟨true,21876⟩⟩, ⟨⟨false,2284⟩,⟨false,2750⟩⟩, ⟨⟨true,537⟩,⟨true,91⟩⟩], [
        ⟨⟨false,14829283226920⟩,⟨false,14843952594375⟩⟩,
        ⟨⟨true,1359068575996⟩,⟨true,1356389326533⟩⟩,
        ⟨⟨false,134091028935⟩,⟨false,134472679298⟩⟩,
        ⟨⟨true,13792646543⟩,⟨true,13741786154⟩⟩, ⟨⟨false,1442116090⟩,⟨false,1448679421⟩⟩,
        ⟨⟨true,154764139⟩,⟨true,153932238⟩⟩, ⟨⟨false,16643938⟩,⟨false,16748445⟩⟩,
        ⟨⟨true,1831219⟩,⟨true,1817896⟩⟩, ⟨⟨false,200069⟩,⟨false,202074⟩⟩,
        ⟨⟨true,22640⟩,⟨true,22016⟩⟩, ⟨⟨false,2299⟩,⟨false,2767⟩⟩, ⟨⟨true,539⟩,⟨true,92⟩⟩,
        ⟨⟨true,128⟩,⟨false,311⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,14891455421141⟩,⟨false,14906144676333⟩⟩, [
        ⟨⟨false,14824466391145⟩,⟨false,14839184570734⟩⟩,
        ⟨⟨true,1350912587470⟩,⟨true,1348232479938⟩⟩,
        ⟨⟨false,133398874213⟩,⟨false,133779689446⟩⟩,
        ⟨⟨true,13714982591⟩,⟨true,13664291122⟩⟩, ⟨⟨false,1433820880⟩,⟨false,1440358267⟩⟩,
        ⟨⟨true,153852491⟩,⟨true,153024197⟩⟩, ⟨⟨false,16543963⟩,⟨false,16648026⟩⟩,
        ⟨⟨true,1820083⟩,⟨true,1806779⟩⟩, ⟨⟨false,198819⟩,⟨false,200861⟩⟩,
        ⟨⟨true,22514⟩,⟨true,21844⟩⟩, ⟨⟨false,2268⟩,⟨false,2782⟩⟩, ⟨⟨true,553⟩,⟨true,59⟩⟩], [
        ⟨⟨false,14891455421141⟩,⟨false,14906144676333⟩⟩,
        ⟨⟨true,1357778318330⟩,⟨true,1355094800799⟩⟩,
        ⟨⟨false,134118995582⟩,⟨false,134500811964⟩⟩,
        ⟨⟨true,13792015931⟩,⟨true,13741149998⟩⟩, ⟨⟨false,1442130794⟩,⟨false,1448694332⟩⟩,
        ⟨⟨true,154763809⟩,⟨true,153931853⟩⟩, ⟨⟨false,16643925⟩,⟨false,16748480⟩⟩,
        ⟨⟨true,1831235⟩,⟨true,1817864⟩⟩, ⟨⟨false,200053⟩,⟨false,202106⟩⟩,
        ⟨⟨true,22656⟩,⟨true,21984⟩⟩, ⟨⟨false,2283⟩,⟨false,2799⟩⟩, ⟨⟨true,555⟩,⟨true,60⟩⟩,
        ⟨⟨true,144⟩,⟨false,343⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,14927410070272⟩,⟨false,14942116701551⟩⟩, [
        ⟨⟨false,14860397227360⟩,⟨false,14875132859480⟩⟩,
        ⟨⟨true,1349616592162⟩,⟨true,1346933588225⟩⟩,
        ⟨⟨false,133446311584⟩,⟨false,133827317616⟩⟩,
        ⟨⟨true,13713220939⟩,⟨true,13662519420⟩⟩, ⟨⟨false,1433887196⟩,⟨false,1440425115⟩⟩,
        ⟨⟨true,153849984⟩,⟨true,153021618⟩⟩, ⟨⟨false,16544038⟩,⟨false,16648150⟩⟩,
        ⟨⟨true,1820099⟩,⟨true,1806747⟩⟩, ⟨⟨false,198803⟩,⟨false,200893⟩⟩,
        ⟨⟨true,22530⟩,⟨true,21812⟩⟩, ⟨⟨false,2252⟩,⟨false,2814⟩⟩, ⟨⟨true,569⟩,⟨true,27⟩⟩], [
        ⟨⟨false,14927410070272⟩,⟨false,14942116701551⟩⟩,
        ⟨⟨true,1356481438775⟩,⟨true,1353795026029⟩⟩,
        ⟨⟨false,134166466255⟩,⟨false,134548473441⟩⟩,
        ⟨⟨true,13790253008⟩,⟨true,13739377022⟩⟩, ⟨⟨false,1442197158⟩,⟨false,1448761228⟩⟩,
        ⟨⟨true,154761300⟩,⟨true,153929273⟩⟩, ⟨⟨false,16644000⟩,⟨false,16748604⟩⟩,
        ⟨⟨true,1831251⟩,⟨true,1817832⟩⟩, ⟨⟨false,200037⟩,⟨false,202138⟩⟩,
        ⟨⟨true,22672⟩,⟨true,21952⟩⟩, ⟨⟨false,2267⟩,⟨false,2831⟩⟩, ⟨⟨true,571⟩,⟨true,28⟩⟩,
        ⟨⟨true,160⟩,⟨false,375⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,14948015247410⟩,⟨false,14962735299023⟩⟩, [
        ⟨⟨false,14880974856986⟩,⟨false,14895723968280⟩⟩,
        ⟨⟨true,1348557484542⟩,⟨true,1345872470286⟩⟩,
        ⟨⟨false,133501220235⟩,⟨false,133882405730⟩⟩,
        ⟨⟨true,13710353324⟩,⟨true,13659638662⟩⟩, ⟨⟨false,1434038022⟩,⟨false,1440576862⟩⟩,
        ⟨⟨true,153842017⟩,⟨true,153013545⟩⟩, ⟨⟨false,16544439⟩,⟨false,16648604⟩⟩,
        ⟨⟨true,1820101⟩,⟨true,1806700⟩⟩, ⟨⟨false,198787⟩,⟨false,200925⟩⟩,
        ⟨⟨true,22546⟩,⟨true,21780⟩⟩, ⟨⟨false,2236⟩,⟨false,2846⟩⟩, ⟨⟨true,585⟩,⟨false,5⟩⟩], [
        ⟨⟨false,14948015247410⟩,⟨false,14962735299023⟩⟩,
        ⟨⟨true,1355420892534⟩,⟨true,1352732470526⟩⟩,
        ⟨⟨false,134221450582⟩,⟨false,134603637272⟩⟩,
        ⟨⟨true,13787381385⟩,⟨true,13736492245⟩⟩, ⟨⟨false,1442348198⟩,⟨false,1448913191⟩⟩,
        ⟨⟨true,154753323⟩,⟨true,153921193⟩⟩, ⟨⟨false,16644402⟩,⟨false,16749059⟩⟩,
        ⟨⟨true,1831252⟩,⟨true,1817785⟩⟩, ⟨⟨false,200021⟩,⟨false,202170⟩⟩,
        ⟨⟨true,22688⟩,⟨true,21920⟩⟩, ⟨⟨false,2251⟩,⟨false,2863⟩⟩, ⟨⟨true,587⟩,⟨false,4⟩⟩,
        ⟨⟨true,176⟩,⟨false,407⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,14959717247190⟩,⟨false,14974446940983⟩⟩, [
        ⟨⟨false,14892650488532⟩,⟨false,14907409280364⟩⟩,
        ⟨⟨true,1347775801696⟩,⟨true,1345089359582⟩⟩,
        ⟨⟨false,133553781203⟩,⟨false,133935120278⟩⟩,
        ⟨⟨true,13706803565⟩,⟨true,13656074622⟩⟩, ⟨⟨false,1434278796⟩,⟨false,1440818893⟩⟩,
        ⟨⟨true,153825635⟩,⟨true,152997016⟩⟩, ⟨⟨false,16545536⟩,⟨false,16649758⟩⟩,
        ⟨⟨true,1820049⟩,⟨true,1806599⟩⟩, ⟨⟨false,198771⟩,⟨false,200957⟩⟩,
        ⟨⟨true,22562⟩,⟨true,21748⟩⟩, ⟨⟨false,2220⟩,⟨false,2878⟩⟩, ⟨⟨true,601⟩,⟨false,37⟩⟩], [
        ⟨⟨false,14959717247190⟩,⟨false,14974446940983⟩⟩,
        ⟨⟨true,1354637428833⟩,⟨true,1351947579668⟩⟩,
        ⟨⟨false,134274132343⟩,⟨false,134656472703⟩⟩,
        ⟨⟨true,13783823397⟩,⟨true,13732919963⟩⟩, ⟨⟨false,1442589533⟩,⟨false,1449155784⟩⟩,
        ⟨⟨true,154736904⟩,⟨true,153904625⟩⟩, ⟨⟨false,16645501⟩,⟨false,16750215⟩⟩,
        ⟨⟨true,1831200⟩,⟨true,1817682⟩⟩, ⟨⟨false,200005⟩,⟨false,202202⟩⟩,
        ⟨⟨true,22704⟩,⟨true,21888⟩⟩, ⟨⟨false,2235⟩,⟨false,2895⟩⟩, ⟨⟨true,603⟩,⟨false,36⟩⟩,
        ⟨⟨true,192⟩,⟨false,439⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,14966303012548⟩,⟨false,14981039300569⟩⟩, [
        ⟨⟨false,14899213766474⟩,⟨false,14913979173948⟩⟩,
        ⟨⟨true,1347234252468⟩,⟨true,1344546801033⟩⟩,
        ⟨⟨false,133598595023⟩,⟨false,133980058051⟩⟩,
        ⟨⟨true,13703084412⟩,⟨true,13652341624⟩⟩, ⟨⟨false,1434588346⟩,⟨false,1441129911⟩⟩,
        ⟨⟨true,153799817⟩,⟨true,152971008⟩⟩, ⟨⟨false,16547677⟩,⟨false,16651960⟩⟩,
        ⟨⟨true,1819891⟩,⟨true,1806391⟩⟩, ⟨⟨false,198762⟩,⟨false,200996⟩⟩,
        ⟨⟨true,22578⟩,⟨true,21716⟩⟩, ⟨⟨false,2204⟩,⟨false,2910⟩⟩, ⟨⟨true,617⟩,⟨false,69⟩⟩], [
        ⟨⟨false,14966303012548⟩,⟨false,14981039300569⟩⟩,
        ⟨⟨true,1354094013277⟩,⟨true,1351403154890⟩⟩,
        ⟨⟨false,134319101503⟩,⟨false,134701565964⟩⟩,
        ⟨⟨true,13780091276⟩,⟨true,13729173974⟩⟩, ⟨⟨false,1442900170⟩,⟨false,1449467890⟩⟩,
        ⟨⟨true,154710993⟩,⟨true,153878524⟩⟩, ⟨⟨false,16647647⟩,⟨false,16752425⟩⟩,
        ⟨⟨true,1831040⟩,⟨true,1817474⟩⟩, ⟨⟨false,199996⟩,⟨false,202241⟩⟩,
        ⟨⟨true,22720⟩,⟨true,21856⟩⟩, ⟨⟨false,2219⟩,⟨false,2927⟩⟩, ⟨⟨true,619⟩,⟨false,68⟩⟩,
        ⟨⟨true,208⟩,⟨false,471⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,14969975961170⟩,⟨false,14984716595165⟩⟩, [
        ⟨⟨false,14902868998626⟩,⟨false,14917638761814⟩⟩,
        ⟨⟨true,1346875474578⟩,⟨true,1344187322444⟩⟩,
        ⟨⟨false,133633883843⟩,⟨false,134015443272⟩⟩,
        ⟨⟨true,13699606318⟩,⟨true,13648851086⟩⟩, ⟨⟨false,1434931856⟩,⟨false,1441474965⟩⟩,
        ⟨⟨true,153765838⟩,⟨true,152936807⟩⟩, ⟨⟨false,16551025⟩,⟨false,16655376⟩⟩,
        ⟨⟨true,1819580⟩,⟨true,1806029⟩⟩, ⟨⟨false,198771⟩,⟨false,201053⟩⟩,
        ⟨⟨true,22594⟩,⟨true,21684⟩⟩, ⟨⟨false,2188⟩,⟨false,2942⟩⟩, ⟨⟨true,633⟩,⟨false,101⟩⟩], [
        ⟨⟨false,14969975961170⟩,⟨false,14984716595165⟩⟩,
        ⟨⟨true,1353733489178⟩,⟨true,1351041929662⟩⟩,
        ⟨⟨false,134354562795⟩,⟨false,134737123841⟩⟩,
        ⟨⟨true,13776596115⟩,⟨true,13725666330⟩⟩, ⟨⟨false,1443245373⟩,⟨false,1449814639⟩⟩,
        ⟨⟨true,154676847⟩,⟨true,153844155⟩⟩, ⟨⟨false,16651012⟩,⟨false,16755859⟩⟩,
        ⟨⟨true,1830727⟩,⟨true,1817110⟩⟩, ⟨⟨false,200005⟩,⟨false,202298⟩⟩,
        ⟨⟨true,22736⟩,⟨true,21824⟩⟩, ⟨⟨false,2203⟩,⟨false,2959⟩⟩, ⟨⟨true,635⟩,⟨false,100⟩⟩,
        ⟨⟨true,224⟩,⟨false,503⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,14972005913710⟩,⟨false,14986749328412⟩⟩, [
        ⟨⟨false,14904885791440⟩,⟨false,14919658338020⟩⟩,
        ⟨⟨true,1346645808393⟩,⟨true,1343957179949⟩⟩,
        ⟨⟨false,133660078253⟩,⟨false,134041710530⟩⟩,
        ⟨⟨true,13696614105⟩,⟨true,13645848314⟩⟩, ⟨⟨false,1435274179⟩,⟨false,1441818786⟩⟩,
        ⟨⟨true,153726632⟩,⟨true,152897356⟩⟩, ⟨⟨false,16555504⟩,⟨false,16659928⟩⟩,
        ⟨⟨true,1819087⟩,⟨true,1805484⟩⟩, ⟨⟨false,198807⟩,⟨false,201138⟩⟩,
        ⟨⟨true,22610⟩,⟨true,21652⟩⟩, ⟨⟨false,2172⟩,⟨false,2974⟩⟩, ⟨⟨true,649⟩,⟨false,133⟩⟩], [
        ⟨⟨false,14972005913710⟩,⟨false,14986749328412⟩⟩,
        ⟨⟨true,1353502319706⟩,⟨true,1350810283113⟩⟩,
        ⟨⟨false,134380929200⟩,⟨false,134763563306⟩⟩,
        ⟨⟨true,13773584192⟩,⟨true,13722643808⟩⟩, ⟨⟨false,1443589956⟩,⟨false,1450160730⟩⟩,
        ⟨⟨true,154637381⟩,⟨true,153804446⟩⟩, ⟨⟨false,16655521⟩,⟨false,16760441⟩⟩,
        ⟨⟨true,1830230⟩,⟨true,1816562⟩⟩, ⟨⟨false,200042⟩,⟨false,202383⟩⟩,
        ⟨⟨true,22752⟩,⟨true,21792⟩⟩, ⟨⟨false,2187⟩,⟨false,2991⟩⟩, ⟨⟨true,651⟩,⟨false,132⟩⟩,
        ⟨⟨true,240⟩,⟨false,535⟩⟩, ⟨⟨true,385⟩,⟨false,383⟩⟩, ⟨⟨true,256⟩,⟨false,512⟩⟩]⟩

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
        (hz : (⟨⟨true,844267857042⟩,⟨true,834450788937⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,844267857042⟩,⟨true,834450788937⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z13B0
