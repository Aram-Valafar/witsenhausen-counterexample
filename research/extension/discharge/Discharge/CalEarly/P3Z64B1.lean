import Discharge.CalEarly.P3Z64D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z64B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z64D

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

private def midA : Iv := ⟨⟨false,22597243333546⟩,⟨false,22599280778330⟩⟩
private def halfA : Iv := ⟨⟨false,4012375288622⟩,⟨false,4012438415653⟩⟩
private def midB : Iv := ⟨⟨false,30690836925291⟩,⟨false,30691887211200⟩⟩
private def halfB : Iv := ⟨⟨false,4080168017216⟩,⟨false,4081218303125⟩⟩
private def midDiff : Iv := ⟨⟨true,8093593591749⟩,⟨true,8092606432867⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4138439178208⟩,⟨true,4138385484420⟩⟩,
    ⟨⟨false,132008255962⟩,⟨false,132009176737⟩⟩, ⟨⟨false,1175841337⟩,⟨false,1175932132⟩⟩,
    ⟨⟨true,13618005⟩,⟨true,13617884⟩⟩, ⟨⟨true,1044085⟩,⟨true,1043993⟩⟩,
    ⟨⟨false,10925⟩,⟨false,10929⟩⟩, ⟨⟨false,1354⟩,⟨false,1357⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4138386053773⟩,⟨false,4138438644737⟩⟩,
    ⟨⟨false,129623009005⟩,⟨false,129658998870⟩⟩, ⟨⟨false,1415158209⟩,⟨false,1415825152⟩⟩,
    ⟨⟨true,11678018⟩,⟨true,11665677⟩⟩, ⟨⟨true,1231989⟩,⟨true,1230746⟩⟩,
    ⟨⟨false,4658⟩,⟨false,4681⟩⟩, ⟨⟨false,1829⟩,⟨false,1837⟩⟩, ⟨⟨false,19⟩,⟨false,23⟩⟩,
    ⟨⟨true,4⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1817568714916⟩,⟨false,1818165568627⟩⟩, [
        ⟨⟨false,1806156614036⟩,⟨false,1806759080180⟩⟩,
        ⟨⟨true,202649543983⟩,⟨true,202486793521⟩⟩,
        ⟨⟨false,22731847104⟩,⟨false,22761037763⟩⟩, ⟨⟨true,2559968616⟩,⟨true,2555433266⟩⟩,
        ⟨⟨false,287660546⟩,⟨false,288315229⟩⟩, ⟨⟨true,32515044⟩,⟨true,32424637⟩⟩,
        ⟨⟨false,3659654⟩,⟨false,3671798⟩⟩, ⟨⟨true,415197⟩,⟨true,413574⟩⟩,
        ⟨⟨false,46785⟩,⟨false,47020⟩⟩, ⟨⟨true,5351⟩,⟨true,5278⟩⟩,
        ⟨⟨false,577⟩,⟨false,629⟩⟩, ⟨⟨true,94⟩,⟨true,43⟩⟩], [
        ⟨⟨false,1817568714916⟩,⟨false,1818165568627⟩⟩,
        ⟨⟨true,203932460891⟩,⟨true,203769711462⟩⟩,
        ⟨⟨false,22876264040⟩,⟨false,22905526956⟩⟩, ⟨⟨true,2576263669⟩,⟨true,2571711850⟩⟩,
        ⟨⟨false,289497872⟩,⟨false,290155374⟩⟩, ⟨⟨true,32723118⟩,⟨true,32632282⟩⟩,
        ⟨⟨false,3683151⟩,⟨false,3695358⟩⟩, ⟨⟨true,417869⟩,⟨true,416239⟩⟩,
        ⟨⟨false,47087⟩,⟨false,47325⟩⟩, ⟨⟨true,5386⟩,⟨true,5315⟩⟩,
        ⟨⟨false,580⟩,⟨false,632⟩⟩, ⟨⟨true,94⟩,⟨true,43⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3141999857292⟩,⟨false,3142981352058⟩⟩, [
        ⟨⟨false,3124277911904⟩,⟨false,3125269090919⟩⟩,
        ⟨⟨true,331392675216⟩,⟨true,331122568082⟩⟩,
        ⟨⟨false,35308436221⟩,⟨false,35355077654⟩⟩, ⟨⟨true,3794204659⟩,⟨true,3787262323⟩⟩,
        ⟨⟨false,408529453⟩,⟨false,409490440⟩⟩, ⟨⟨true,44432975⟩,⟨true,44305380⟩⟩,
        ⟨⟨false,4829476⟩,⟨false,4846025⟩⟩, ⟨⟨true,531103⟩,⟨true,528941⟩⟩,
        ⟨⟨false,58164⟩,⟨false,58497⟩⟩, ⟨⟨true,6509⟩,⟨true,6382⟩⟩,
        ⟨⟨false,666⟩,⟨false,766⟩⟩, ⟨⟨true,130⟩,⟨true,30⟩⟩], [
        ⟨⟨false,3141999857292⟩,⟨false,3142981352058⟩⟩,
        ⟨⟨true,333293573872⟩,⟨true,333023515996⟩⟩,
        ⟨⟨false,35513495657⟩,⟨false,35560239811⟩⟩, ⟨⟨true,3816467120⟩,⟨true,3809501779⟩⟩,
        ⟨⟨false,410953721⟩,⟨false,411918529⟩⟩, ⟨⟨true,44699077⟩,⟨true,44570916⟩⟩,
        ⟨⟨false,4858692⟩,⟨false,4875323⟩⟩, ⟨⟨true,534342⟩,⟨true,532171⟩⟩,
        ⟨⟨false,58523⟩,⟨false,58858⟩⟩, ⟨⟨true,6550⟩,⟨true,6424⟩⟩,
        ⟨⟨false,669⟩,⟨false,769⟩⟩, ⟨⟨true,130⟩,⟨true,30⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,4099096259998⟩,⟨false,4100319427743⟩⟩, [
        ⟨⟨false,4078070776731⟩,⟨false,4079306401063⟩⟩,
        ⟨⟨true,410629368122⟩,⟨true,410288765332⟩⟩,
        ⟨⟨false,41896138664⟩,⟨false,41952943118⟩⟩, ⟨⟨true,4344989203⟩,⟨true,4336830534⟩⟩,
        ⟨⟨false,454489931⟩,⟨false,455584328⟩⟩, ⟨⟨true,48299927⟩,⟨true,48158394⟩⟩,
        ⟨⟨false,5153240⟩,⟨false,5171228⟩⟩, ⟨⟨true,558528⟩,⟨true,556198⟩⟩,
        ⟨⟨false,60443⟩,⟨false,60837⟩⟩, ⟨⟨true,6729⟩,⟨true,6553⟩⟩,
        ⟨⟨false,658⟩,⟨false,807⟩⟩, ⟨⟨true,162⟩,⟨true,14⟩⟩], [
        ⟨⟨false,4099096259998⟩,⟨false,4100319427743⟩⟩,
        ⟨⟨true,412805814927⟩,⟨true,412465307345⟩⟩,
        ⟨⟨false,42124246247⟩,⟨false,42181165490⟩⟩, ⟨⟨true,4369186264⟩,⟨true,4361002209⟩⟩,
        ⟨⟨false,457076567⟩,⟨false,458175106⟩⟩, ⟨⟨true,48579747⟩,⟨true,48437603⟩⟩,
        ⟨⟨false,5183609⟩,⟨false,5201687⟩⟩, ⟨⟨true,561864⟩,⟨true,559524⟩⟩,
        ⟨⟨false,60810⟩,⟨false,61208⟩⟩, ⟨⟨true,6771⟩,⟨true,6596⟩⟩,
        ⟨⟨false,661⟩,⟨false,810⟩⟩, ⟨⟨true,162⟩,⟨true,14⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4785010371074⟩,⟨false,4786380763335⟩⟩, [
        ⟨⟨false,4762376456581⟩,⟨false,4763761074159⟩⟩,
        ⟨⟨true,457443188550⟩,⟨true,457056372623⟩⟩,
        ⟨⟨false,45104543509⟩,⟨false,45167073013⟩⟩, ⟨⟨true,4566493392⟩,⟨true,4557758806⟩⟩,
        ⟨⟨false,469758347⟩,⟨false,470905528⟩⟩, ⟨⟨true,49363480⟩,⟨true,49217328⟩⟩,
        ⟨⟨false,5226920⟩,⟨false,5245327⟩⟩, ⟨⟨true,563728⟩,⟨true,561324⟩⟩,
        ⟨⟨false,60780⟩,⟨false,61226⟩⟩, ⟨⟨true,6778⟩,⟨true,6554⟩⟩,
        ⟨⟨false,642⟩,⟨false,839⟩⟩, ⟨⟨true,194⟩,⟨false,2⟩⟩], [
        ⟨⟨false,4785010371074⟩,⟨false,4786380763335⟩⟩,
        ⟨⟨true,459730361057⟩,⟨true,459343670547⟩⟩,
        ⟨⟨false,45340305518⟩,⟨false,45402954240⟩⟩, ⟨⟨true,4591222108⟩,⟨true,4582461363⟩⟩,
        ⟨⟨false,472381926⟩,⟨false,473533345⟩⟩, ⟨⟨true,49645887⟩,⟨true,49499118⟩⟩,
        ⟨⟨false,5257470⟩,⟨false,5275967⟩⟩, ⟨⟨true,567077⟩,⟨true,564661⟩⟩,
        ⟨⟨false,61148⟩,⟨false,61597⟩⟩, ⟨⟨true,6820⟩,⟨true,6597⟩⟩,
        ⟨⟨false,645⟩,⟨false,842⟩⟩, ⟨⟨true,194⟩,⟨false,2⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5272506918533⟩,⟨false,5273963510081⟩⟩, [
        ⟨⟨false,5249167152010⟩,⟨false,5250639011933⟩⟩,
        ⟨⟨true,483573127464⟩,⟨true,483155996626⟩⟩,
        ⟨⟨false,46512621533⟩,⟨false,46578225512⟩⟩, ⟨⟨true,4643167900⟩,⟨true,4634185257⟩⟩,
        ⟨⟨false,473930807⟩,⟨false,475096159⟩⟩, ⟨⟨true,49593828⟩,⟨true,49446384⟩⟩,
        ⟨⟨false,5239547⟩,⟨false,5258071⟩⟩, ⟨⟨true,564458⟩,⟨true,562001⟩⟩,
        ⟨⟨false,60795⟩,⟨false,61289⟩⟩, ⟨⟨true,6810⟩,⟨true,6538⟩⟩,
        ⟨⟨false,626⟩,⟨false,871⟩⟩, ⟨⟨true,226⟩,⟨false,18⟩⟩], [
        ⟨⟨false,5272506918533⟩,⟨false,5273963510081⟩⟩,
        ⟨⟨true,485898596159⟩,⟨true,485481606223⟩⟩,
        ⟨⟨false,46750475159⟩,⟨false,46816199834⟩⟩, ⟨⟨true,4668011661⟩,⟨true,4659002646⟩⟩,
        ⟨⟨false,476560725⟩,⟨false,477730335⟩⟩, ⟨⟨true,49876585⟩,⟨true,49728529⟩⟩,
        ⟨⟨false,5270114⟩,⟨false,5288733⟩⟩, ⟨⟨true,567808⟩,⟨true,565340⟩⟩,
        ⟨⟨false,61163⟩,⟨false,61660⟩⟩, ⟨⟨true,6852⟩,⟨true,6581⟩⟩,
        ⟨⟨false,629⟩,⟨false,874⟩⟩, ⟨⟨true,226⟩,⟨false,18⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5616113207011⟩,⟨false,5617617576223⟩⟩, [
        ⟨⟨false,5592510870403⟩,⟨false,5594031058943⟩⟩,
        ⟨⟨true,496921520808⟩,⟨true,496484428199⟩⟩,
        ⟨⟨false,47036236348⟩,⟨false,47103370171⟩⟩, ⟨⟨true,4664065109⟩,⟨true,4654990628⟩⟩,
        ⟨⟨false,474766343⟩,⟨false,475936710⟩⟩, ⟨⟨true,49627991⟩,⟨true,49480260⟩⟩,
        ⟨⟨false,5240912⟩,⟨false,5259495⟩⟩, ⟨⟨true,564541⟩,⟨true,562033⟩⟩,
        ⟨⟨false,60779⟩,⟨false,61321⟩⟩, ⟨⟨true,6842⟩,⟨true,6522⟩⟩,
        ⟨⟨false,610⟩,⟨false,903⟩⟩, ⟨⟨true,258⟩,⟨false,34⟩⟩], [
        ⟨⟨false,5616113207011⟩,⟨false,5617617576223⟩⟩,
        ⟨⟨true,499257416403⟩,⟨true,498820470662⟩⟩,
        ⟨⟨false,47274508955⟩,⟨false,47341763901⟩⟩, ⟨⟨true,4688925909⟩,⟨true,4679825011⟩⟩,
        ⟨⟨false,477396954⟩,⟨false,478571589⟩⟩, ⟨⟨true,49910776⟩,⟨true,49762433⟩⟩,
        ⟨⟨false,5271481⟩,⟨false,5290157⟩⟩, ⟨⟨true,567891⟩,⟨true,565372⟩⟩,
        ⟨⟨false,61147⟩,⟨false,61692⟩⟩, ⟨⟨true,6884⟩,⟨true,6565⟩⟩,
        ⟨⟨false,613⟩,⟨false,906⟩⟩, ⟨⟨true,258⟩,⟨false,34⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5856294077381⟩,⟨false,5857822782201⟩⟩, [
        ⟨⟨false,5832620361422⟩,⟨false,5834165124471⟩⟩,
        ⟨⟨true,502686580368⟩,⟨true,502236250151⟩⟩,
        ⟨⟨false,47178403893⟩,⟨false,47246194985⟩⟩, ⟨⟨true,4667703821⟩,⟨true,4658603778⟩⟩,
        ⟨⟨false,474860393⟩,⟨false,476031702⟩⟩, ⟨⟨true,49630542⟩,⟨true,49482740⟩⟩,
        ⟨⟨false,5240955⟩,⟨false,5259587⟩⟩, ⟨⟨true,564573⟩,⟨true,562017⟩⟩,
        ⟨⟨false,60763⟩,⟨false,61353⟩⟩, ⟨⟨true,6874⟩,⟨true,6506⟩⟩,
        ⟨⟨false,594⟩,⟨false,935⟩⟩, ⟨⟨true,290⟩,⟨false,50⟩⟩], [
        ⟨⟨false,5856294077381⟩,⟨false,5857822782201⟩⟩,
        ⟨⟨true,505024288558⟩,⟨true,504574106565⟩⟩,
        ⟨⟨false,47416723724⟩,⟨false,47484636027⟩⟩, ⟨⟨true,4692565883⟩,⟨true,4683439414⟩⟩,
        ⟨⟨false,477491038⟩,⟨false,478666616⟩⟩, ⟨⟨true,49913328⟩,⟨true,49764914⟩⟩,
        ⟨⟨false,5271524⟩,⟨false,5290249⟩⟩, ⟨⟨true,567923⟩,⟨true,565356⟩⟩,
        ⟨⟨false,61131⟩,⟨false,61724⟩⟩, ⟨⟨true,6916⟩,⟨true,6549⟩⟩,
        ⟨⟨false,597⟩,⟨false,938⟩⟩, ⟨⟨true,290⟩,⟨false,50⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,6022789951580⟩,⟨false,6024329252737⟩⟩, [
        ⟨⟨false,5999107851335⟩,⟨false,6000663267086⟩⟩,
        ⟨⟨true,504197610017⟩,⟨true,503738413120⟩⟩,
        ⟨⟨false,47195022939⟩,⟨false,47262999067⟩⟩, ⟨⟨true,4667910730⟩,⟨true,4658807280⟩⟩,
        ⟨⟨false,474863016⟩,⟨false,476034422⟩⟩, ⟨⟨true,49630605⟩,⟨true,49482755⟩⟩,
        ⟨⟨false,5240939⟩,⟨false,5259619⟩⟩, ⟨⟨true,564605⟩,⟨true,562001⟩⟩,
        ⟨⟨false,60747⟩,⟨false,61385⟩⟩, ⟨⟨true,6906⟩,⟨true,6490⟩⟩,
        ⟨⟨false,578⟩,⟨false,967⟩⟩, ⟨⟨true,322⟩,⟨false,66⟩⟩], [
        ⟨⟨false,6022789951580⟩,⟨false,6024329252737⟩⟩,
        ⟨⟨true,506535420814⟩,⟨true,506076372137⟩⟩,
        ⟨⟨false,47433344098⟩,⟨false,47501441450⟩⟩, ⟨⟨true,4692772810⟩,⟨true,4683642936⟩⟩,
        ⟨⟨false,477493661⟩,⟨false,478669336⟩⟩, ⟨⟨true,49913391⟩,⟨true,49764929⟩⟩,
        ⟨⟨false,5271508⟩,⟨false,5290281⟩⟩, ⟨⟨true,567955⟩,⟨true,565340⟩⟩,
        ⟨⟨false,61115⟩,⟨false,61756⟩⟩, ⟨⟨true,6948⟩,⟨true,6533⟩⟩,
        ⟨⟨false,581⟩,⟨false,970⟩⟩, ⟨⟨true,322⟩,⟨false,66⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,6137248490077⟩,⟨false,6138795033805⟩⟩, [
        ⟨⟨false,6113563281878⟩,⟨false,6115125968433⟩⟩,
        ⟨⟨true,503519523744⟩,⟨true,503054303145⟩⟩,
        ⟨⟨false,47201170056⟩,⟨false,47269226982⟩⟩, ⟨⟨true,4667847887⟩,⟨true,4658743213⟩⟩,
        ⟨⟨false,474863686⟩,⟨false,476035153⟩⟩, ⟨⟨true,49630618⟩,⟨true,49482720⟩⟩,
        ⟨⟨false,5240923⟩,⟨false,5259651⟩⟩, ⟨⟨true,564622⟩,⟨true,561970⟩⟩,
        ⟨⟨false,60731⟩,⟨false,61417⟩⟩, ⟨⟨true,6923⟩,⟨true,6459⟩⟩,
        ⟨⟨false,562⟩,⟨false,999⟩⟩, ⟨⟨true,339⟩,⟨false,97⟩⟩], [
        ⟨⟨false,6137248490077⟩,⟨false,6138795033805⟩⟩,
        ⟨⟨true,505857302674⟩,⟨true,505392230575⟩⟩,
        ⟨⟨false,47439491564⟩,⟨false,47507669718⟩⟩, ⟨⟨true,4692709963⟩,⟨true,4683578864⟩⟩,
        ⟨⟨false,477494331⟩,⟨false,478670067⟩⟩, ⟨⟨true,49913404⟩,⟨true,49764894⟩⟩,
        ⟨⟨false,5271492⟩,⟨false,5290313⟩⟩, ⟨⟨true,567972⟩,⟨true,565309⟩⟩,
        ⟨⟨false,61099⟩,⟨false,61788⟩⟩, ⟨⟨true,6965⟩,⟨true,6502⟩⟩,
        ⟨⟨false,565⟩,⟨false,1002⟩⟩, ⟨⟨true,339⟩,⟨false,97⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6215280261195⟩,⟨false,6216835024146⟩⟩, [
        ⟨⟨false,6191577046613⟩,⟨false,6193148031720⟩⟩,
        ⟨⟨true,501881908502⟩,⟨true,501412531549⟩⟩,
        ⟨⟨false,47237015807⟩,⟨false,47305238493⟩⟩, ⟨⟨true,4667033124⟩,⟨true,4657922663⟩⟩,
        ⟨⟨false,474882815⟩,⟨false,476054493⟩⟩, ⟨⟨true,49630178⟩,⟨true,49482228⟩⟩,
        ⟨⟨false,5240913⟩,⟨false,5259689⟩⟩, ⟨⟨true,564638⟩,⟨true,561938⟩⟩,
        ⟨⟨false,60715⟩,⟨false,61449⟩⟩, ⟨⟨true,6939⟩,⟨true,6427⟩⟩,
        ⟨⟨false,546⟩,⟨false,1031⟩⟩, ⟨⟨true,355⟩,⟨false,129⟩⟩], [
        ⟨⟨false,6215280261195⟩,⟨false,6216835024146⟩⟩,
        ⟨⟨true,504219278020⟩,⟨true,503750050620⟩⟩,
        ⟨⟨false,47475346931⟩,⟨false,47543690847⟩⟩, ⟨⟨true,4691894966⟩,⟨true,4682758078⟩⟩,
        ⟨⟨false,477513466⟩,⟨false,478689414⟩⟩, ⟨⟨true,49912964⟩,⟨true,49764402⟩⟩,
        ⟨⟨false,5271482⟩,⟨false,5290351⟩⟩, ⟨⟨true,567988⟩,⟨true,565277⟩⟩,
        ⟨⟨false,61083⟩,⟨false,61820⟩⟩, ⟨⟨true,6981⟩,⟨true,6470⟩⟩,
        ⟨⟨false,549⟩,⟨false,1034⟩⟩, ⟨⟨true,355⟩,⟨false,129⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6268037544540⟩,⟨false,6269600099581⟩⟩, [
        ⟨⟨false,6244299321079⟩,⟨false,6245878190533⟩⟩,
        ⟨⟨true,499977347074⟩,⟨true,499505065374⟩⟩,
        ⟨⟨false,47306817377⟩,⟨false,47375238931⟩⟩, ⟨⟨true,4664438768⟩,⟨true,4655317464⟩⟩,
        ⟨⟨false,474980520⟩,⟨false,476152790⟩⟩, ⟨⟨true,49626472⟩,⟨true,49478451⟩⟩,
        ⟨⟨false,5241034⟩,⟨false,5259858⟩⟩, ⟨⟨true,564654⟩,⟨true,561906⟩⟩,
        ⟨⟨false,60699⟩,⟨false,61481⟩⟩, ⟨⟨true,6955⟩,⟨true,6395⟩⟩,
        ⟨⟨false,530⟩,⟨false,1063⟩⟩, ⟨⟨true,371⟩,⟨false,161⟩⟩], [
        ⟨⟨false,6268037544540⟩,⟨false,6269600099581⟩⟩,
        ⟨⟨true,502313415393⟩,⟨true,501841284934⟩⟩,
        ⟨⟨false,47545197521⟩,⟨false,47613740303⟩⟩, ⟨⟨true,4689298741⟩,⟨true,4680151007⟩⟩,
        ⟨⟨false,477611245⟩,⟨false,478787783⟩⟩, ⟨⟨true,49909256⟩,⟨true,49760621⟩⟩,
        ⟨⟨false,5271603⟩,⟨false,5290520⟩⟩, ⟨⟨true,568004⟩,⟨true,565245⟩⟩,
        ⟨⟨false,61067⟩,⟨false,61852⟩⟩, ⟨⟨true,6997⟩,⟨true,6438⟩⟩,
        ⟨⟨false,533⟩,⟨false,1066⟩⟩, ⟨⟨true,371⟩,⟨false,161⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6303411292292⟩,⟨false,6304980581519⟩⟩, [
        ⟨⟨false,6279626082040⟩,⟨false,6281211770858⟩⟩,
        ⟨⟨true,498164273348⟩,⟨true,497689939126⟩⟩,
        ⟨⟨false,47400543065⟩,⟨false,47469161817⟩⟩, ⟨⟨true,4659558734⟩,⟨true,4650422694⟩⟩,
        ⟨⟨false,475236380⟩,⟨false,476409701⟩⟩, ⟨⟨true,49612986⟩,⟨true,49464852⟩⟩,
        ⟨⟨false,5241730⟩,⟨false,5260603⟩⟩, ⟨⟨true,564639⟩,⟨true,561843⟩⟩,
        ⟨⟨false,60683⟩,⟨false,61513⟩⟩, ⟨⟨true,6971⟩,⟨true,6363⟩⟩,
        ⟨⟨false,514⟩,⟨false,1095⟩⟩, ⟨⟨true,387⟩,⟨false,193⟩⟩], [
        ⟨⟨false,6303411292292⟩,⟨false,6304980581519⟩⟩,
        ⟨⟨true,500497895296⟩,⟨true,500023714274⟩⟩,
        ⟨⟨false,47639051489⟩,⟨false,47707791475⟩⟩, ⟨⟨true,4684411936⟩,⟨true,4675249459⟩⟩,
        ⟨⟨false,477867466⟩,⟨false,479045052⟩⟩, ⟨⟨true,49895751⟩,⟨true,49747000⟩⟩,
        ⟨⟨false,5272300⟩,⟨false,5291266⟩⟩, ⟨⟨true,567989⟩,⟨true,565182⟩⟩,
        ⟨⟨false,61051⟩,⟨false,61884⟩⟩, ⟨⟨true,7013⟩,⟨true,6406⟩⟩,
        ⟨⟨false,517⟩,⟨false,1098⟩⟩, ⟨⟨true,387⟩,⟨false,193⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6326932922327⟩,⟨false,6328507700523⟩⟩, [
        ⟨⟨false,6303095321008⟩,⟨false,6304686568465⟩⟩,
        ⟨⟨true,496601544379⟩,⟨true,496125747740⟩⟩,
        ⟨⟨false,47505047994⟩,⟨false,47573844572⟩⟩, ⟨⟨true,4652539761⟩,⟨true,4643386636⟩⟩,
        ⟨⟨false,475709813⟩,⟨false,476884660⟩⟩, ⟨⟨true,49580938⟩,⟨true,49432632⟩⟩,
        ⟨⟨false,5243887⟩,⟨false,5262818⟩⟩, ⟨⟨true,564515⟩,⟨true,561668⟩⟩,
        ⟨⟨false,60669⟩,⟨false,61547⟩⟩, ⟨⟨true,6987⟩,⟨true,6331⟩⟩,
        ⟨⟨false,498⟩,⟨false,1127⟩⟩, ⟨⟨true,403⟩,⟨false,225⟩⟩], [
        ⟨⟨false,6326932922327⟩,⟨false,6328507700523⟩⟩,
        ⟨⟨true,498931647622⟩,⟨true,498456006039⟩⟩,
        ⟨⟨false,47743793773⟩,⟨false,47812711619⟩⟩, ⟨⟨true,4677376883⟩,⟨true,4668197311⟩⟩,
        ⟨⟨false,478341992⟩,⟨false,479521106⟩⟩, ⟨⟨true,49863630⟩,⟨true,49714707⟩⟩,
        ⟨⟨false,5274463⟩,⟨false,5293486⟩⟩, ⟨⟨true,567864⟩,⟨true,565007⟩⟩,
        ⟨⟨false,61037⟩,⟨false,61918⟩⟩, ⟨⟨true,7029⟩,⟨true,6374⟩⟩,
        ⟨⟨false,501⟩,⟨false,1130⟩⟩, ⟨⟨true,403⟩,⟨false,225⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6342443981120⟩,⟨false,6344023050527⟩⟩, [
        ⟨⟨false,6318554215705⟩,⟨false,6320149806793⟩⟩,
        ⟨⟨true,495335255761⟩,⟨true,494858401643⟩⟩,
        ⟨⟨false,47609070462⟩,⟨false,47678018761⟩⟩, ⟨⟨true,4643969794⟩,⟨true,4634798950⟩⟩,
        ⟨⟨false,476417884⟩,⟨false,477594638⟩⟩, ⟨⟨true,49522287⟩,⟨true,49373747⟩⟩,
        ⟨⟨false,5248739⟩,⟨false,5267735⟩⟩, ⟨⟨true,564134⟩,⟨true,561234⟩⟩,
        ⟨⟨false,60679⟩,⟨false,61605⟩⟩, ⟨⟨true,7003⟩,⟨true,6299⟩⟩,
        ⟨⟨false,482⟩,⟨false,1159⟩⟩, ⟨⟨true,419⟩,⟨false,257⟩⟩], [
        ⟨⟨false,6342443981120⟩,⟨false,6344023050527⟩⟩,
        ⟨⟨true,497661061374⟩,⟨true,497184364041⟩⟩,
        ⟨⟨false,47848171325⟩,⟨false,47917240970⟩⟩, ⟨⟨true,4668777494⟩,⟨true,4659580180⟩⟩,
        ⟨⟨false,479052509⟩,⟨false,480233531⟩⟩, ⟨⟨true,49804779⟩,⟨true,49655617⟩⟩,
        ⟨⟨false,5279330⟩,⟨false,5298422⟩⟩, ⟨⟨true,567478⟩,⟨true,564572⟩⟩,
        ⟨⟨false,61047⟩,⟨false,61976⟩⟩, ⟨⟨true,7045⟩,⟨true,6342⟩⟩,
        ⟨⟨false,485⟩,⟨false,1162⟩⟩, ⟨⟨true,419⟩,⟨false,257⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6352587839127⟩,⟨false,6354170157230⟩⟩, [
        ⟨⟨false,6328650018769⟩,⟨false,6330248895378⟩⟩,
        ⟨⟨true,494352905397⟩,⟨true,493875273247⟩⟩,
        ⟨⟨false,47704851444⟩,⟨false,47773924546⟩⟩, ⟨⟨true,4634611708⟩,⟨true,4625423774⟩⟩,
        ⟨⟨false,477334084⟩,⟨false,478512990⟩⟩, ⟨⟨true,49432424⟩,⟨true,49283582⟩⟩,
        ⟨⟨false,5257551⟩,⟨false,5276624⟩⟩, ⟨⟨true,563286⟩,⟨true,560337⟩⟩,
        ⟨⟨false,60740⟩,⟨false,61715⟩⟩, ⟨⟨true,7019⟩,⟨true,6267⟩⟩,
        ⟨⟨false,466⟩,⟨false,1191⟩⟩, ⟨⟨true,435⟩,⟨false,289⟩⟩], [
        ⟨⟨false,6352587839127⟩,⟨false,6354170157230⟩⟩,
        ⟨⟨true,496674015796⟩,⟨true,496196541691⟩⟩,
        ⟨⟨false,47944411987⟩,⟨false,48013606567⟩⟩, ⟨⟨true,4659374307⟩,⟨true,4650159869⟩⟩,
        ⟨⟨false,479973145⟩,⟨false,481156321⟩⟩, ⟨⟨true,49714479⟩,⟨true,49565017⟩⟩,
        ⟨⟨false,5288186⟩,⟨false,5307357⟩⟩, ⟨⟨true,566628⟩,⟨true,563670⟩⟩,
        ⟨⟨false,61109⟩,⟨false,62086⟩⟩, ⟨⟨true,7061⟩,⟨true,6310⟩⟩,
        ⟨⟨false,469⟩,⟨false,1194⟩⟩, ⟨⟨true,435⟩,⟨false,289⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6359166728229⟩,⟨false,6360751442237⟩⟩, [
        ⟨⟨false,6335187117962⟩,⟨false,6336788414693⟩⟩,
        ⟨⟨true,493615816618⟩,⟨true,493137614515⟩⟩,
        ⟨⟨false,47788089648⟩,⟨false,47857262633⟩⟩, ⟨⟨true,4625197300⟩,⟨true,4615993752⟩⟩,
        ⟨⟨false,478400515⟩,⟨false,479581702⟩⟩, ⟨⟨true,49311455⟩,⟨true,49162260⟩⟩,
        ⟨⟨false,5271276⟩,⟨false,5290437⟩⟩, ⟨⟨true,561746⟩,⟨true,558743⟩⟩,
        ⟨⟨false,60894⟩,⟨false,61917⟩⟩, ⟨⟨true,7023⟩,⟨true,6223⟩⟩,
        ⟨⟨false,450⟩,⟨false,1223⟩⟩, ⟨⟨true,451⟩,⟨false,321⟩⟩], [
        ⟨⟨false,6359166728229⟩,⟨false,6360751442237⟩⟩,
        ⟨⟨true,495932200371⟩,⟨true,495454157040⟩⟩,
        ⟨⟨false,48028185613⟩,⟨false,48097480250⟩⟩, ⟨⟨true,4649899152⟩,⟨true,4640669058⟩⟩,
        ⟨⟨false,481046479⟩,⟨false,482231942⟩⟩, ⟨⟨true,49592721⟩,⟨true,49442908⟩⟩,
        ⟨⟨false,5301997⟩,⟨false,5321260⟩⟩, ⟨⟨true,565075⟩,⟨true,562066⟩⟩,
        ⟨⟨false,61264⟩,⟨false,62290⟩⟩, ⟨⟨true,7065⟩,⟨true,6265⟩⟩,
        ⟨⟨false,453⟩,⟨false,1226⟩⟩, ⟨⟨true,451⟩,⟨false,321⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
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
    ⟨true, ⟨⟨false,5289757418190⟩,⟨false,5296128666983⟩⟩, [
        ⟨⟨false,5257751978786⟩,⟨false,5264127811564⟩⟩,
        ⟨⟨true,579582192902⟩,⟨true,578440883653⟩⟩,
        ⟨⟨false,63723981681⟩,⟨false,63898847425⟩⟩, ⟨⟨true,7054311164⟩,⟨true,7029525881⟩⟩,
        ⟨⟨false,776464651⟩,⟨false,779817834⟩⟩, ⟨⟨true,86317985⟩,⟨true,85878079⟩⟩,
        ⟨⟨false,9510405⟩,⟨false,9566905⟩⟩, ⟨⟨true,1061694⟩,⟨true,1054527⟩⟩,
        ⟨⟨false,117059⟩,⟨false,117984⟩⟩, ⟨⟨true,13145⟩,⟨true,12992⟩⟩,
        ⟨⟨false,1422⟩,⟨false,1486⟩⟩, ⟨⟨true,189⟩,⟨true,135⟩⟩], [
        ⟨⟨false,5289757418190⟩,⟨false,5296128666983⟩⟩,
        ⟨⟨true,583115055982⟩,⟨true,581971498241⟩⟩,
        ⟨⟨false,64113968007⟩,⟨false,64289390458⟩⟩, ⟨⟨true,7097540683⟩,⟨true,7072659262⟩⟩,
        ⟨⟨false,781241421⟩,⟨false,784609130⟩⟩, ⟨⟨true,86849701⟩,⟨true,86407747⟩⟩,
        ⟨⟨false,9569211⟩,⟨false,9625985⟩⟩, ⟨⟨true,1068271⟩,⟨true,1061065⟩⟩,
        ⟨⟨false,117787⟩,⟨false,118718⟩⟩, ⟨⟨true,13227⟩,⟨true,13074⟩⟩,
        ⟨⟨false,1432⟩,⟨false,1493⟩⟩, ⟨⟨true,191⟩,⟨true,135⟩⟩, ⟨⟨true,9⟩,⟨false,45⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,8638034462389⟩,⟨false,8647941308173⟩⟩, [
        ⟨⟨false,8590627355198⟩,⟨false,8600544889755⟩⟩,
        ⟨⟨true,899689733060⟩,⟨true,897944292916⟩⟩,
        ⟨⟨false,94407915393⟩,⟨false,94666634644⟩⟩, ⟨⟨true,10016903285⟩,⟨true,9981524043⟩⟩,
        ⟨⟨false,1060962865⟩,⟨false,1065584584⟩⟩, ⟨⟨true,113930349⟩,⟨true,113343657⟩⟩,
        ⟨⟨false,12166403⟩,⟨false,12239522⟩⟩, ⟨⟨true,1320821⟩,⟨true,1311781⟩⟩,
        ⟨⟨false,142001⟩,⟨false,143162⟩⟩, ⟨⟨true,15618⟩,⟨true,15395⟩⟩,
        ⟨⟨false,1632⟩,⟨false,1750⟩⟩, ⟨⟨true,238⟩,⟨true,133⟩⟩], [
        ⟨⟨false,8638034462389⟩,⟨false,8647941308173⟩⟩,
        ⟨⟨true,904705028769⟩,⟨true,902956661428⟩⟩,
        ⟨⟨false,94940706551⟩,⟨false,95200171880⟩⟩, ⟨⟨true,10073949798⟩,⟨true,10038443980⟩⟩,
        ⟨⟨false,1067072854⟩,⟨false,1071713234⟩⟩, ⟨⟨true,114591721⟩,⟨true,114002467⟩⟩,
        ⟨⟨false,12237742⟩,⟨false,12311186⟩⟩, ⟨⟨true,1328630⟩,⟨true,1319533⟩⟩,
        ⟨⟨false,142848⟩,⟨false,144018⟩⟩, ⟨⟨true,15709⟩,⟨true,15486⟩⟩,
        ⟨⟨false,1643⟩,⟨false,1757⟩⟩, ⟨⟨true,240⟩,⟨true,133⟩⟩, ⟨⟨true,25⟩,⟨false,77⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,10739251162459⟩,⟨false,10751064885456⟩⟩, [
        ⟨⟨false,10684825529487⟩,⟨false,10696654776079⟩⟩,
        ⟨⟨true,1070950288331⟩,⟨true,1068891202101⟩⟩,
        ⟨⟨false,108397055965⟩,⟨false,108694597586⟩⟩,
        ⟨⟨true,11168787194⟩,⟨true,11129122396⟩⟩, ⟨⟨false,1155333714⟩,⟨false,1160400190⟩⟩,
        ⟨⟨true,121753580⟩,⟨true,121122441⟩⟩, ⟨⟨false,12809058⟩,⟨false,12886536⟩⟩,
        ⟨⟨true,1374462⟩,⟨true,1364982⟩⟩, ⟨⟨false,146394⟩,⟨false,147642⟩⟩,
        ⟨⟨true,16015⟩,⟨true,15738⟩⟩, ⟨⟨false,1637⟩,⟨false,1806⟩⟩, ⟨⟨true,270⟩,⟨true,117⟩⟩], [
        ⟨⟨false,10739251162459⟩,⟨false,10751064885456⟩⟩,
        ⟨⟨true,1076541507603⟩,⟨true,1074479338962⟩⟩,
        ⟨⟨false,108977194827⟩,⟨false,109275541530⟩⟩,
        ⟨⟨true,11229745260⟩,⟨true,11189945137⟩⟩, ⟨⟨false,1161766149⟩,⟨false,1166852336⟩⟩,
        ⟨⟨true,122441769⟩,⟨true,121807951⟩⟩, ⟨⟨false,12882613⟩,⟨false,12960427⟩⟩,
        ⟨⟨true,1382464⟩,⟨true,1372916⟩⟩, ⟨⟨false,147259⟩,⟨false,148512⟩⟩,
        ⟨⟨true,16106⟩,⟨true,15830⟩⟩, ⟨⟨false,1648⟩,⟨false,1814⟩⟩, ⟨⟨true,272⟩,⟨true,117⟩⟩,
        ⟨⟨true,41⟩,⟨false,109⟩⟩, ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,12046577861858⟩,⟨false,12059384038241⟩⟩, [
        ⟨⟨false,11989177078274⟩,⟨false,12002001905083⟩⟩,
        ⟨⟨true,1158907294855⟩,⟨true,1156688033239⟩⟩,
        ⟨⟨false,114328732996⟩,⟨false,114643546485⟩⟩,
        ⟨⟨true,11572619374⟩,⟨true,11531335313⟩⟩, ⟨⟨false,1182703651⟩,⟨false,1187911571⟩⟩,
        ⟨⟨true,123634337⟩,⟨true,122991323⟩⟩, ⟨⟨false,12937082⟩,⟨false,13015556⟩⟩,
        ⟨⟨true,1383358⟩,⟨true,1373763⟩⟩, ⟨⟨false,146976⟩,⟨false,148278⟩⟩,
        ⟨⟨true,16082⟩,⟨true,15756⟩⟩, ⟨⟨false,1621⟩,⟨false,1838⟩⟩, ⟨⟨true,302⟩,⟨true,101⟩⟩], [
        ⟨⟨false,12046577861858⟩,⟨false,12059384038241⟩⟩,
        ⟨⟨true,1164700266081⟩,⟨true,1162477909099⟩⟩,
        ⟨⟨false,114922599956⟩,⟨false,115238235073⟩⟩,
        ⟨⟨true,11634517063⟩,⟨true,11593095453⟩⟩, ⟨⟨false,1189200311⟩,⟨false,1194428168⟩⟩,
        ⟨⟨true,124326961⟩,⟨true,123681250⟩⟩, ⟨⟨false,13010940⟩,⟨false,13089753⟩⟩,
        ⟨⟨true,1391382⟩,⟨true,1381717⟩⟩, ⟨⟨false,147843⟩,⟨false,149150⟩⟩,
        ⟨⟨true,16173⟩,⟨true,15848⟩⟩, ⟨⟨false,1632⟩,⟨false,1846⟩⟩, ⟨⟨true,304⟩,⟨true,101⟩⟩,
        ⟨⟨true,57⟩,⟨false,141⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,12852997778289⟩,⟨false,12866296559564⟩⟩, [
        ⟨⟨false,12794459425301⟩,⟨false,12807778592581⟩⟩,
        ⟨⟨true,1201595593920⟩,⟨true,1199295750056⟩⟩,
        ⟨⟨false,116596857969⟩,⟨false,116918949419⟩⟩,
        ⟨⟨true,11694625123⟩,⟨true,11652786381⟩⟩, ⟨⟨false,1189243887⟩,⟨false,1194490861⟩⟩,
        ⟨⟨true,123991086⟩,⟨true,123345418⟩⟩, ⟨⟨false,12956337⟩,⟨false,13035016⟩⟩,
        ⟨⟨true,1384446⟩,⟨true,1374794⟩⟩, ⟨⟨false,147009⟩,⟨false,148361⟩⟩,
        ⟨⟨true,16114⟩,⟨true,15740⟩⟩, ⟨⟨false,1605⟩,⟨false,1870⟩⟩, ⟨⟨true,334⟩,⟨true,85⟩⟩], [
        ⟨⟨false,12852997778289⟩,⟨false,12866296559564⟩⟩,
        ⟨⟨true,1207449468773⟩,⟨true,1205146539350⟩⟩,
        ⟨⟨false,117194005185⟩,⟨false,117516922334⟩⟩,
        ⟨⟨true,11756700892⟩,⟨true,11714724126⟩⟩, ⟨⟨false,1195750210⟩,⟨false,1201017166⟩⟩,
        ⟨⟨true,124684244⟩,⟨true,124035871⟩⟩, ⟨⟨false,13030226⟩,⟨false,13109242⟩⟩,
        ⟨⟨true,1392471⟩,⟨true,1382749⟩⟩, ⟨⟨false,147876⟩,⟨false,149233⟩⟩,
        ⟨⟨true,16205⟩,⟨true,15832⟩⟩, ⟨⟨false,1616⟩,⟨false,1878⟩⟩, ⟨⟨true,336⟩,⟨true,85⟩⟩,
        ⟨⟨true,73⟩,⟨false,173⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,13346174064332⟩,⟨false,13359701004472⟩⟩, [
        ⟨⟨false,13287266334016⟩,⟨false,13300814483933⟩⟩,
        ⟨⟨true,1220573288207⟩,⟨true,1218233247052⟩⟩,
        ⟨⟨false,117333084285⟩,⟨false,117658008781⟩⟩,
        ⟨⟨true,11723726948⟩,⟨true,11681724923⟩⟩, ⟨⟨false,1190393113⟩,⟨false,1195648749⟩⟩,
        ⟨⟨true,124037615⟩,⟨true,123391481⟩⟩, ⟨⟨false,12958179⟩,⟨false,13036923⟩⟩,
        ⟨⟨true,1384547⟩,⟨true,1374846⟩⟩, ⟨⟨false,146993⟩,⟨false,148393⟩⟩,
        ⟨⟨true,16146⟩,⟨true,15724⟩⟩, ⟨⟨false,1589⟩,⟨false,1902⟩⟩, ⟨⟨true,366⟩,⟨true,69⟩⟩], [
        ⟨⟨false,13346174064332⟩,⟨false,13359701004472⟩⟩,
        ⟨⟨true,1226441675922⟩,⟨true,1224098555161⟩⟩,
        ⟨⟨false,117930808088⟩,⟨false,118256559131⟩⟩,
        ⟨⟨true,11785825912⟩,⟨true,11743685788⟩⟩, ⟨⟨false,1196900375⟩,⟨false,1202175991⟩⟩,
        ⟨⟨true,124730809⟩,⟨true,124081972⟩⟩, ⟨⟨false,13032071⟩,⟨false,13111150⟩⟩,
        ⟨⟨true,1392572⟩,⟨true,1382801⟩⟩, ⟨⟨false,147860⟩,⟨false,149265⟩⟩,
        ⟨⟨true,16237⟩,⟨true,15816⟩⟩, ⟨⟨false,1600⟩,⟨false,1910⟩⟩, ⟨⟨true,368⟩,⟨true,69⟩⟩,
        ⟨⟨true,89⟩,⟨false,205⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,13645198687340⟩,⟨false,13658819664541⟩⟩, [
        ⟨⟨false,13586202824109⟩,⟨false,13599845321789⟩⟩,
        ⟨⟨true,1227727138322⟩,⟨true,1225366968834⟩⟩,
        ⟨⟨false,117508532613⟩,⟨false,117834413313⟩⟩,
        ⟨⟨true,11728194968⟩,⟨true,11686156563⟩⟩, ⟨⟨false,1190507642⟩,⟨false,1195764577⟩⟩,
        ⟨⟨true,124040694⟩,⟨true,123394480⟩⟩, ⟨⟨false,12958237⟩,⟨false,13037030⟩⟩,
        ⟨⟨true,1384579⟩,⟨true,1374830⟩⟩, ⟨⟨false,146977⟩,⟨false,148425⟩⟩,
        ⟨⟨true,16178⟩,⟨true,15708⟩⟩, ⟨⟨false,1573⟩,⟨false,1934⟩⟩, ⟨⟨true,398⟩,⟨true,53⟩⟩], [
        ⟨⟨false,13645198687340⟩,⟨false,13658819664541⟩⟩,
        ⟨⟨true,1233597750607⟩,⟨true,1231234502938⟩⟩,
        ⟨⟨false,118106313944⟩,⟨false,118433021329⟩⟩,
        ⟨⟨true,11790295457⟩,⟨true,11748118943⟩⟩, ⟨⟨false,1197014945⟩,⟨false,1202291861⟩⟩,
        ⟨⟨true,124733888⟩,⟨true,124084973⟩⟩, ⟨⟨false,13032129⟩,⟨false,13111257⟩⟩,
        ⟨⟨true,1392604⟩,⟨true,1382785⟩⟩, ⟨⟨false,147844⟩,⟨false,149297⟩⟩,
        ⟨⟨true,16269⟩,⟨true,15800⟩⟩, ⟨⟨false,1584⟩,⟨false,1942⟩⟩, ⟨⟨true,400⟩,⟨true,53⟩⟩,
        ⟨⟨true,105⟩,⟨false,237⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,13824951436515⟩,⟨false,13838602324152⟩⟩, [
        ⟨⟨false,13765946266484⟩,⟨false,13779618738137⟩⟩,
        ⟨⟨true,1229394367018⟩,⟨true,1227023881906⟩⟩,
        ⟨⟨false,117526973436⟩,⟨false,117853071180⟩⟩,
        ⟨⟨true,11728424894⟩,⟨true,11686382493⟩⟩, ⟨⟨false,1190510549⟩,⟨false,1195767590⟩⟩,
        ⟨⟨true,124040761⟩,⟨true,123394498⟩⟩, ⟨⟨false,12958221⟩,⟨false,13037062⟩⟩,
        ⟨⟨true,1384611⟩,⟨true,1374814⟩⟩, ⟨⟨false,146961⟩,⟨false,148457⟩⟩,
        ⟨⟨true,16210⟩,⟨true,15692⟩⟩, ⟨⟨false,1557⟩,⟨false,1966⟩⟩, ⟨⟨true,430⟩,⟨true,37⟩⟩], [
        ⟨⟨false,13824951436515⟩,⟨false,13838602324152⟩⟩,
        ⟨⟨true,1235265093278⟩,⟨true,1232891529971⟩⟩,
        ⟨⟨false,118124756246⟩,⟨false,118451680677⟩⟩,
        ⟨⟨true,11790525402⟩,⟨true,11748344891⟩⟩, ⟨⟨false,1197017853⟩,⟨false,1202294876⟩⟩,
        ⟨⟨true,124733955⟩,⟨true,124084991⟩⟩, ⟨⟨false,13032113⟩,⟨false,13111289⟩⟩,
        ⟨⟨true,1392636⟩,⟨true,1382769⟩⟩, ⟨⟨false,147828⟩,⟨false,149329⟩⟩,
        ⟨⟨true,16301⟩,⟨true,15784⟩⟩, ⟨⟨false,1568⟩,⟨false,1974⟩⟩, ⟨⟨true,432⟩,⟨true,37⟩⟩,
        ⟨⟨true,121⟩,⟨false,269⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,13932073231281⟩,⟨false,13945740944583⟩⟩, [
        ⟨⟨false,13873065480261⟩,⟨false,13886754803707⟩⟩,
        ⟨⟨true,1228810049161⟩,⟨true,1226433614665⟩⟩,
        ⟨⟨false,117532072767⟩,⟨false,117858243329⟩⟩,
        ⟨⟨true,11728374768⟩,⟨true,11686331315⟩⟩, ⟨⟨false,1190511060⟩,⟨false,1195768159⟩⟩,
        ⟨⟨true,124040776⟩,⟨true,123394465⟩⟩, ⟨⟨false,12958205⟩,⟨false,13037094⟩⟩,
        ⟨⟨true,1384628⟩,⟨true,1374783⟩⟩, ⟨⟨false,146945⟩,⟨false,148489⟩⟩,
        ⟨⟨true,16227⟩,⟨true,15661⟩⟩, ⟨⟨false,1541⟩,⟨false,1998⟩⟩, ⟨⟨true,447⟩,⟨true,6⟩⟩], [
        ⟨⟨false,13932073231281⟩,⟨false,13945740944583⟩⟩,
        ⟨⟨true,1234680749983⟩,⟨true,1232301237515⟩⟩,
        ⟨⟨false,118129855846⟩,⟨false,118456853097⟩⟩,
        ⟨⟨true,11790475274⟩,⟨true,11748293710⟩⟩, ⟨⟨false,1197018364⟩,⟨false,1202295445⟩⟩,
        ⟨⟨true,124733970⟩,⟨true,124084958⟩⟩, ⟨⟨false,13032097⟩,⟨false,13111321⟩⟩,
        ⟨⟨true,1392653⟩,⟨true,1382738⟩⟩, ⟨⟨false,147812⟩,⟨false,149361⟩⟩,
        ⟨⟨true,16318⟩,⟨true,15753⟩⟩, ⟨⟨false,1552⟩,⟨false,2006⟩⟩, ⟨⟨true,449⟩,⟨true,6⟩⟩,
        ⟨⟨true,137⟩,⟨false,301⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,13995359223148⟩,⟨false,14009046891342⟩⟩, [
        ⟨⟨false,13936337837265⟩,⟨false,13950047183667⟩⟩,
        ⟨⟨true,1227527975566⟩,⟨true,1225147579072⟩⟩,
        ⟨⟨false,117559196158⟩,⟨false,117885516458⟩⟩,
        ⟨⟨true,11727778023⟩,⟨true,11685729668⟩⟩, ⟨⟨false,1190524632⟩,⟨false,1195781915⟩⟩,
        ⟨⟨true,124040482⟩,⟨true,123394119⟩⟩, ⟨⟨false,12958192⟩,⟨false,13037129⟩⟩,
        ⟨⟨true,1384644⟩,⟨true,1374751⟩⟩, ⟨⟨false,146929⟩,⟨false,148521⟩⟩,
        ⟨⟨true,16243⟩,⟨true,15629⟩⟩, ⟨⟨false,1525⟩,⟨false,2030⟩⟩, ⟨⟨true,463⟩,⟨false,26⟩⟩], [
        ⟨⟨false,13995359223148⟩,⟨false,14009046891342⟩⟩,
        ⟨⟨true,1233398376360⟩,⟨true,1231014902676⟩⟩,
        ⟨⟨false,118156986072⟩,⟨false,118484133058⟩⟩,
        ⟨⟨true,11789878369⟩,⟨true,11747691903⟩⟩, ⟨⟨false,1197031943⟩,⟨false,1202309204⟩⟩,
        ⟨⟨true,124733676⟩,⟨true,124084612⟩⟩, ⟨⟨false,13032084⟩,⟨false,13111356⟩⟩,
        ⟨⟨true,1392669⟩,⟨true,1382706⟩⟩, ⟨⟨false,147796⟩,⟨false,149393⟩⟩,
        ⟨⟨true,16334⟩,⟨true,15721⟩⟩, ⟨⟨false,1536⟩,⟨false,2038⟩⟩, ⟨⟨true,465⟩,⟨false,26⟩⟩,
        ⟨⟨true,153⟩,⟨false,333⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,14032427312427⟩,⟨false,14046132701365⟩⟩, [
        ⟨⟨false,13973382617218⟩,⟨false,13987109753741⟩⟩,
        ⟨⟨true,1226225826684⟩,⟨true,1223842674913⟩⟩,
        ⟨⟨false,117605642093⟩,⟨false,117932138182⟩⟩,
        ⟨⟨true,11726097345⟩,⟨true,11684039983⟩⟩, ⟨⟨false,1190586273⟩,⟨false,1195844025⟩⟩,
        ⟨⟨true,124038214⟩,⟨true,123391784⟩⟩, ⟨⟨false,12958253⟩,⟨false,13037243⟩⟩,
        ⟨⟨true,1384660⟩,⟨true,1374719⟩⟩, ⟨⟨false,146913⟩,⟨false,148553⟩⟩,
        ⟨⟨true,16259⟩,⟨true,15597⟩⟩, ⟨⟨false,1509⟩,⟨false,2062⟩⟩, ⟨⟨true,479⟩,⟨false,58⟩⟩], [
        ⟨⟨false,14032427312427⟩,⟨false,14046132701365⟩⟩,
        ⟨⟨true,1232095384084⟩,⟨true,1229709156163⟩⟩,
        ⟨⟨false,118203462951⟩,⟨false,118530785734⟩⟩,
        ⟨⟨true,11788196543⟩,⟨true,11746001065⟩⟩, ⟨⟨false,1197093627⟩,⟨false,1202371358⟩⟩,
        ⟨⟨true,124731405⟩,⟨true,124082276⟩⟩, ⟨⟨false,13032146⟩,⟨false,13111470⟩⟩,
        ⟨⟨true,1392685⟩,⟨true,1382674⟩⟩, ⟨⟨false,147780⟩,⟨false,149425⟩⟩,
        ⟨⟨true,16350⟩,⟨true,15689⟩⟩, ⟨⟨false,1520⟩,⟨false,2070⟩⟩, ⟨⟨true,481⟩,⟨false,58⟩⟩,
        ⟨⟨true,169⟩,⟨false,365⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,14053952932314⟩,⟨false,14067672211989⟩⟩, [
        ⟨⟨false,13994880953913⟩,⟨false,14008622035160⟩⟩,
        ⟨⟨true,1225148374959⟩,⟨true,1222763264999⟩⟩,
        ⟨⟨false,117660034493⟩,⟨false,117986699576⟩⟩,
        ⟨⟨true,11723331378⟩,⟨true,11681262006⟩⟩, ⟨⟨false,1190727921⟩,⟨false,1195986497⟩⟩,
        ⟨⟨true,124030931⟩,⟨true,123384403⟩⟩, ⟨⟨false,12958609⟩,⟨false,13037648⟩⟩,
        ⟨⟨true,1384664⟩,⟨true,1374675⟩⟩, ⟨⟨false,146897⟩,⟨false,148585⟩⟩,
        ⟨⟨true,16275⟩,⟨true,15565⟩⟩, ⟨⟨false,1493⟩,⟨false,2094⟩⟩, ⟨⟨true,495⟩,⟨false,90⟩⟩], [
        ⟨⟨false,14053952932314⟩,⟨false,14067672211989⟩⟩,
        ⟨⟨true,1231016545007⟩,⟨true,1228628359804⟩⟩,
        ⟨⟨false,118257926411⟩,⟨false,118585418225⟩⟩,
        ⟨⟨true,11785426912⟩,⟨true,11743219419⟩⟩, ⟨⟨false,1197235466⟩,⟨false,1202514021⟩⟩,
        ⟨⟨true,124724110⟩,⟨true,124074886⟩⟩, ⟨⟨false,13032502⟩,⟨false,13111876⟩⟩,
        ⟨⟨true,1392689⟩,⟨true,1382630⟩⟩, ⟨⟨false,147764⟩,⟨false,149457⟩⟩,
        ⟨⟨true,16366⟩,⟨true,15657⟩⟩, ⟨⟨false,1504⟩,⟨false,2102⟩⟩, ⟨⟨true,497⟩,⟨false,90⟩⟩,
        ⟨⟨true,185⟩,⟨false,397⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,14066345862110⟩,⟨false,14080075267720⟩⟩, [
        ⟨⟨false,14007247431296⟩,⟨false,14020998673911⟩⟩,
        ⟨⟨true,1224342538996⟩,⟨true,1221956009256⟩⟩,
        ⟨⟨false,117712772657⟩,⟨false,118039585483⟩⟩,
        ⟨⟨true,11719864785⟩,⟨true,11677782106⟩⟩, ⟨⟨false,1190956769⟩,⟨false,1196216485⟩⟩,
        ⟨⟨true,124015778⟩,⟨true,123369116⟩⟩, ⟨⟨false,12959594⟩,⟨false,13038689⟩⟩,
        ⟨⟨true,1384620⟩,⟨true,1374583⟩⟩, ⟨⟨false,146881⟩,⟨false,148617⟩⟩,
        ⟨⟨true,16291⟩,⟨true,15533⟩⟩, ⟨⟨false,1477⟩,⟨false,2126⟩⟩, ⟨⟨true,511⟩,⟨false,122⟩⟩], [
        ⟨⟨false,14066345862110⟩,⟨false,14080075267720⟩⟩,
        ⟨⟨true,1230208970232⟩,⟨true,1227819365827⟩⟩,
        ⟨⟨false,118310779364⟩,⟨false,118638419012⟩⟩,
        ⟨⟨true,11781952710⟩,⟨true,11739731896⟩⟩, ⟨⟨false,1197464822⟩,⟨false,1202744518⟩⟩,
        ⟨⟨true,124708925⟩,⟨true,124059565⟩⟩, ⟨⟨false,13033489⟩,⟨false,13112922⟩⟩,
        ⟨⟨true,1392645⟩,⟨true,1382537⟩⟩, ⟨⟨false,147748⟩,⟨false,149489⟩⟩,
        ⟨⟨true,16382⟩,⟨true,15625⟩⟩, ⟨⟨false,1488⟩,⟨false,2134⟩⟩, ⟨⟨true,513⟩,⟨false,122⟩⟩,
        ⟨⟨true,201⟩,⟨false,429⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,14073419701037⟩,⟨false,14087156133424⟩⟩, [
        ⟨⟨false,14014298402540⟩,⟨false,14028056691681⟩⟩,
        ⟨⟨true,1223776449852⟩,⟨true,1221388895373⟩⟩,
        ⟨⟨false,117758352671⟩,⟨false,118085287236⟩⟩,
        ⟨⟨true,11716184166⟩,⟨true,11674088317⟩⟩, ⟨⟨false,1191254838⟩,⟨false,1196515911⟩⟩,
        ⟨⟨true,123991588⟩,⟨true,123344751⟩⟩, ⟨⟨false,12961544⟩,⟨false,13040696⟩⟩,
        ⟨⟨true,1384483⟩,⟨true,1374397⟩⟩, ⟨⟨false,146869⟩,⟨false,148653⟩⟩,
        ⟨⟨true,16307⟩,⟨true,15501⟩⟩, ⟨⟨false,1461⟩,⟨false,2158⟩⟩, ⟨⟨true,527⟩,⟨false,154⟩⟩], [
        ⟨⟨false,14073419701037⟩,⟨false,14087156133424⟩⟩,
        ⟨⟨true,1229641034439⟩,⟨true,1227250405317⟩⟩,
        ⟨⟨false,118356508928⟩,⟨false,118684270453⟩⟩,
        ⟨⟨true,11778259943⟩,⟨true,11736025936⟩⟩, ⟨⟨false,1197763881⟩,⟨false,1203044938⟩⟩,
        ⟨⟨true,124684657⟩,⟨true,124035120⟩⟩, ⟨⟨false,13035444⟩,⟨false,13114937⟩⟩,
        ⟨⟨true,1392507⟩,⟨true,1382351⟩⟩, ⟨⟨false,147736⟩,⟨false,149525⟩⟩,
        ⟨⟨true,16398⟩,⟨true,15593⟩⟩, ⟨⟨false,1472⟩,⟨false,2166⟩⟩, ⟨⟨true,529⟩,⟨false,154⟩⟩,
        ⟨⟨true,217⟩,⟨false,461⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,14077422826459⟩,⟨false,14091163959055⟩⟩, [
        ⟨⟨false,14018283254180⟩,⟨false,14032046252316⟩⟩,
        ⟨⟨true,1223395957901⟩,⟨true,1221007677948⟩⟩,
        ⟨⟨false,117794759083⟩,⟨false,118121790129⟩⟩,
        ⟨⟨true,11712693558⟩,⟨true,11670585625⟩⟩, ⟨⟨false,1191590199⟩,⟨false,1196852729⟩⟩,
        ⟨⟨true,123959321⟩,⟨true,123312276⟩⟩, ⟨⟨false,12964636⟩,⟨false,13043853⟩⟩,
        ⟨⟨true,1384206⟩,⟨true,1374070⟩⟩, ⟨⟨false,146875⟩,⟨false,148707⟩⟩,
        ⟨⟨true,16323⟩,⟨true,15469⟩⟩, ⟨⟨false,1445⟩,⟨false,2190⟩⟩, ⟨⟨true,543⟩,⟨false,186⟩⟩], [
        ⟨⟨false,14077422826459⟩,⟨false,14091163959055⟩⟩,
        ⟨⟨true,1229258790352⟩,⟨true,1226867435277⟩⟩,
        ⟨⟨false,118393083685⟩,⟨false,118720941873⟩⟩,
        ⟨⟨true,11774753124⟩,⟨true,11732507004⟩⟩, ⟨⟨false,1198100809⟩,⟨false,1203383325⟩⟩,
        ⟨⟨true,124652237⟩,⟨true,124002492⟩⟩, ⟨⟨false,13038550⟩,⟨false,13118110⟩⟩,
        ⟨⟨true,1392228⟩,⟨true,1382022⟩⟩, ⟨⟨false,147742⟩,⟨false,149579⟩⟩,
        ⟨⟨true,16414⟩,⟨true,15561⟩⟩, ⟨⟨false,1456⟩,⟨false,2198⟩⟩, ⟨⟨true,545⟩,⟨false,186⟩⟩,
        ⟨⟨true,233⟩,⟨false,493⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,14079668807465⟩,⟨false,14093412993341⟩⟩, [
        ⟨⟨false,14020515459594⟩,⟨false,14034281513069⟩⟩,
        ⟨⟨true,1223148718438⟩,⟨true,1220759936018⟩⟩,
        ⟨⟨false,117822185955⟩,⟨false,118149291308⟩⟩,
        ⟨⟨true,11709646326⟩,⟨true,11667527943⟩⟩, ⟨⟨false,1191929271⟩,⟨false,1197193244⟩⟩,
        ⟨⟨true,123921550⟩,⟨true,123274278⟩⟩, ⟨⟨false,12968832⟩,⟨false,13048118⟩⟩,
        ⟨⟨true,1383759⟩,⟨true,1373571⟩⟩, ⟨⟨false,146904⟩,⟨false,148784⟩⟩,
        ⟨⟨true,16339⟩,⟨true,15437⟩⟩, ⟨⟨false,1429⟩,⟨false,2222⟩⟩, ⟨⟨true,559⟩,⟨false,218⟩⟩], [
        ⟨⟨false,14079668807465⟩,⟨false,14093412993341⟩⟩,
        ⟨⟨true,1229010020325⟩,⟨true,1226618161963⟩⟩,
        ⟨⟨false,118420680878⟩,⟨false,118748613581⟩⟩,
        ⟨⟨true,11771686910⟩,⟨true,11729430303⟩⟩, ⟨⟨false,1198442003⟩,⟨false,1203725965⟩⟩,
        ⟨⟨true,124614230⟩,⟨true,123964255⟩⟩, ⟨⟨false,13042769⟩,⟨false,13122402⟩⟩,
        ⟨⟨true,1391777⟩,⟨true,1381520⟩⟩, ⟨⟨false,147771⟩,⟨false,149656⟩⟩,
        ⟨⟨true,16430⟩,⟨true,15529⟩⟩, ⟨⟨false,1440⟩,⟨false,2230⟩⟩, ⟨⟨true,561⟩,⟨false,218⟩⟩,
        ⟨⟨true,249⟩,⟨false,525⟩⟩, ⟨⟨true,385⟩,⟨false,383⟩⟩, ⟨⟨true,256⟩,⟨false,512⟩⟩]⟩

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
        (hz : (⟨⟨false,166890157788⟩,⟨false,176707225893⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,166890157788⟩,⟨false,176707225893⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z64B1
