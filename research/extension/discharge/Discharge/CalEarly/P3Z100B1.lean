import Discharge.CalEarly.P3Z100D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z100B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z100D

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

private def midA : Iv := ⟨⟨false,22744020372929⟩,⟨false,22746060105976⟩⟩
private def halfA : Iv := ⟨⟨false,4016930982444⟩,⟨false,4016994409380⟩⟩
private def midB : Iv := ⟨⟨false,30766503291895⟩,⟨false,30767554871886⟩⟩
private def halfB : Iv := ⟨⟨false,4004500356530⟩,⟨false,4005551936521⟩⟩
private def midDiff : Iv := ⟨⟨true,8022482918968⟩,⟨true,8021494765907⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4142235692258⟩,⟨true,4142177083386⟩⟩,
    ⟨⟨false,132074889483⟩,⟨false,132075819844⟩⟩, ⟨⟨false,1182383248⟩,⟨false,1182474193⟩⟩,
    ⟨⟨true,13610670⟩,⟨true,13610536⟩⟩, ⟨⟨true,1050361⟩,⟨true,1050269⟩⟩,
    ⟨⟨false,10872⟩,⟨false,10876⟩⟩, ⟨⟨false,1369⟩,⟨false,1373⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4142179979769⟩,⟨false,4142232831592⟩⟩,
    ⟨⟨false,127034953639⟩,⟨false,127070989114⟩⟩, ⟨⟨false,1367654639⟩,⟨false,1368328903⟩⟩,
    ⟨⟨true,10835869⟩,⟨true,10822885⟩⟩, ⟨⟨true,1147179⟩,⟨true,1145878⟩⟩,
    ⟨⟨false,3705⟩,⟨false,3729⟩⟩, ⟨⟨false,1635⟩,⟨false,1644⟩⟩, ⟨⟨false,16⟩,⟨false,21⟩⟩,
    ⟨⟨true,5⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1856178220594⟩,⟨false,1856790805631⟩⟩, [
        ⟨⟨false,1844511683870⟩,⟨false,1845130903938⟩⟩,
        ⟨⟨true,207060502778⟩,⟨true,206885504130⟩⟩,
        ⟨⟨false,23236740684⟩,⟨false,23268485366⟩⟩, ⟨⟨true,2618392963⟩,⟨true,2613436243⟩⟩,
        ⟨⟨false,294329830⟩,⟨false,295047264⟩⟩, ⟨⟨true,33291385⟩,⟨true,33192156⟩⟩,
        ⟨⟨false,3748057⟩,⟨false,3761399⟩⟩, ⟨⟨true,425546⟩,⟨true,423767⟩⟩,
        ⟨⟨false,47960⟩,⟨false,48220⟩⟩, ⟨⟨true,5491⟩,⟨true,5416⟩⟩,
        ⟨⟨false,594⟩,⟨false,646⟩⟩, ⟨⟨true,95⟩,⟨true,45⟩⟩], [
        ⟨⟨false,1856178220594⟩,⟨false,1856790805631⟩⟩,
        ⟨⟨true,208372598829⟩,⟨true,208197649850⟩⟩,
        ⟨⟨false,23384518043⟩,⟨false,23416337062⟩⟩, ⟨⟨true,2635075816⟩,⟨true,2630101522⟩⟩,
        ⟨⟨false,296211696⟩,⟨false,296932170⟩⟩, ⟨⟨true,33504631⟩,⟨true,33404931⟩⟩,
        ⟨⟨false,3772148⟩,⟨false,3785555⟩⟩, ⟨⟨true,428287⟩,⟨true,426499⟩⟩,
        ⟨⟨false,48271⟩,⟨false,48530⟩⟩, ⟨⟨true,5528⟩,⟨true,5452⟩⟩,
        ⟨⟨false,596⟩,⟨false,652⟩⟩, ⟨⟨true,96⟩,⟨true,46⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3205056620035⟩,⟨false,3206062997528⟩⟩, [
        ⟨⟨false,3186956799756⟩,⟨false,3187974534350⟩⟩,
        ⟨⟨true,338250961090⟩,⟨true,337960298336⟩⟩,
        ⟨⟨false,36058164229⟩,⟨false,36108899844⟩⟩, ⟨⟨true,3877456364⟩,⟨true,3869869566⟩⟩,
        ⟨⟨false,417674070⟩,⟨false,418726886⟩⟩, ⟨⟨true,45462205⟩,⟨true,45322210⟩⟩,
        ⟨⟨false,4943018⟩,⟨false,4961187⟩⟩, ⟨⟨true,544038⟩,⟨true,541672⟩⟩,
        ⟨⟨false,59595⟩,⟨false,59957⟩⟩, ⟨⟨true,6675⟩,⟨true,6546⟩⟩,
        ⟨⟨false,683⟩,⟨false,785⟩⟩, ⟨⟨true,131⟩,⟨true,32⟩⟩], [
        ⟨⟨false,3205056620035⟩,⟨false,3206062997528⟩⟩,
        ⟨⟨true,340193414178⟩,⟨true,339902877346⟩⟩,
        ⟨⟨false,36267831792⟩,⟨false,36318673005⟩⟩, ⟨⟨true,3900232713⟩,⟨true,3892621374⟩⟩,
        ⟨⟨false,420155542⟩,⟨false,421212482⟩⟩, ⟨⟨true,45734763⟩,⟨true,45594158⟩⟩,
        ⟨⟨false,4972959⟩,⟨false,4991210⟩⟩, ⟨⟨true,547360⟩,⟨true,544983⟩⟩,
        ⟨⟨false,59965⟩,⟨false,60326⟩⟩, ⟨⟨true,6720⟩,⟨true,6587⟩⟩,
        ⟨⟨false,686⟩,⟨false,792⟩⟩, ⟨⟨true,132⟩,⟨true,34⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,4177144391284⟩,⟨false,4178397585449⟩⟩, [
        ⟨⟨false,4155685436999⟩,⟨false,4156953158555⟩⟩,
        ⟨⟨true,418774922653⟩,⟨true,418408142008⟩⟩,
        ⟨⟨false,42756003615⟩,⟨false,42817805112⟩⟩, ⟨⟨true,4437831397⟩,⟨true,4428916177⟩⟩,
        ⟨⟨false,464451470⟩,⟨false,465650192⟩⟩, ⟨⟨true,49400984⟩,⟨true,49245737⟩⟩,
        ⟨⟨false,5272879⟩,⟨false,5292619⟩⟩, ⟨⟨true,572004⟩,⟨true,569456⟩⟩,
        ⟨⟨false,61920⟩,⟨false,62343⟩⟩, ⟨⟨true,6901⟩,⟨true,6721⟩⟩,
        ⟨⟨false,676⟩,⟨false,826⟩⟩, ⟨⟨true,163⟩,⟨true,16⟩⟩], [
        ⟨⟨false,4177144391284⟩,⟨false,4178397585449⟩⟩,
        ⟨⟨true,420997692475⟩,⟨true,420631098742⟩⟩,
        ⟨⟨false,42989131540⟩,⟨false,43051050977⟩⟩, ⟨⟨true,4462578075⟩,⟨true,4453635782⟩⟩,
        ⟨⟨false,467098391⟩,⟨false,468301571⟩⟩, ⟨⟨true,49687527⟩,⟨true,49531628⟩⟩,
        ⟨⟨false,5303998⟩,⟨false,5323820⟩⟩, ⟨⟨true,575427⟩,⟨true,572866⟩⟩,
        ⟨⟨false,62297⟩,⟨false,62719⟩⟩, ⟨⟨true,6946⟩,⟨true,6763⟩⟩,
        ⟨⟨false,679⟩,⟨false,834⟩⟩, ⟨⟨true,164⟩,⟨true,18⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4871877043593⟩,⟨false,4873280240115⟩⟩, [
        ⟨⟨false,4848786977332⟩,⟨false,4850206702401⟩⟩,
        ⟨⟨true,466219769559⟩,⟨true,465802978521⟩⟩,
        ⟨⟨false,46009224464⟩,⟨false,46077260794⟩⟩, ⟨⟨true,4662596745⟩,⟨true,4653053123⟩⟩,
        ⟨⟨false,479950091⟩,⟨false,481206445⟩⟩, ⟨⟨true,50481508⟩,⟨true,50321226⟩⟩,
        ⟨⟨false,5347751⟩,⟨false,5367946⟩⟩, ⟨⟨true,577294⟩,⟨true,574667⟩⟩,
        ⟨⟨false,62264⟩,⟨false,62738⟩⟩, ⟨⟨true,6950⟩,⟨true,6722⟩⟩,
        ⟨⟨false,660⟩,⟨false,858⟩⟩, ⟨⟨true,195⟩,⟨true,0⟩⟩], [
        ⟨⟨false,4871877043593⟩,⟨false,4873280240115⟩⟩,
        ⟨⟨true,468554880921⟩,⟨true,468138314412⟩⟩,
        ⟨⟨false,46250123234⟩,⟨false,46318282018⟩⟩, ⟨⟨true,4687883489⟩,⟨true,4678311979⟩⟩,
        ⟨⟨false,482634564⟩,⟨false,483895468⟩⟩, ⟨⟨true,50770682⟩,⟨true,50609738⟩⟩,
        ⟨⟨false,5379053⟩,⟨false,5399333⟩⟩, ⟨⟨true,580727⟩,⟨true,578089⟩⟩,
        ⟨⟨false,62641⟩,⟨false,63114⟩⟩, ⟨⟨true,6995⟩,⟨true,6764⟩⟩,
        ⟨⟨false,663⟩,⟨false,866⟩⟩, ⟨⟨true,196⟩,⟨true,2⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5364267348692⟩,⟨false,5365758176448⟩⟩, [
        ⟨⟨false,5340463388779⟩,⟨false,5341971915763⟩⟩,
        ⟨⟨true,492629761606⟩,⟨true,492180097125⟩⟩,
        ⟨⟨false,47433108616⟩,⟨false,47504492168⟩⟩, ⟨⟨true,4740196480⟩,⟨true,4730382617⟩⟩,
        ⟨⟨false,484174303⟩,⟨false,485450448⟩⟩, ⟨⟨true,50714942⟩,⟨true,50553256⟩⟩,
        ⟨⟨false,5360550⟩,⟨false,5380870⟩⟩, ⟨⟨true,578036⟩,⟨true,575353⟩⟩,
        ⟨⟨false,62279⟩,⟨false,62802⟩⟩, ⟨⟨true,6982⟩,⟨true,6706⟩⟩,
        ⟨⟨false,644⟩,⟨false,890⟩⟩, ⟨⟨true,227⟩,⟨false,16⟩⟩], [
        ⟨⟨false,5364267348692⟩,⟨false,5365758176448⟩⟩,
        ⟨⟨true,495003624968⟩,⟨true,494554203756⟩⟩,
        ⟨⟨false,47676125291⟩,⟨false,47747632800⟩⟩, ⟨⟨true,4765599797⟩,⟨true,4755757811⟩⟩,
        ⟨⟨false,486865202⟩,⟨false,488145915⟩⟩, ⟨⟨true,51004474⟩,⟨true,50842124⟩⟩,
        ⟨⟨false,5391871⟩,⟨false,5412276⟩⟩, ⟨⟨true,581470⟩,⟨true,578777⟩⟩,
        ⟨⟨false,62656⟩,⟨false,63178⟩⟩, ⟨⟨true,7027⟩,⟨true,6748⟩⟩,
        ⟨⟨false,647⟩,⟨false,898⟩⟩, ⟨⟨true,228⟩,⟨false,14⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5710350794083⟩,⟨false,5711890099668⟩⟩, [
        ⟨⟨false,5686281969470⟩,⟨false,5687839589073⟩⟩,
        ⟨⟨true,506084665027⟩,⟨true,505613320021⟩⟩,
        ⟨⟨false,47961179759⟩,⟨false,48034227076⟩⟩, ⟨⟨true,4761292087⟩,⟨true,4751378414⟩⟩,
        ⟨⟨false,485018014⟩,⟨false,486299609⟩⟩, ⟨⟨true,50749478⟩,⟨true,50587484⟩⟩,
        ⟨⟨false,5361929⟩,⟨false,5382309⟩⟩, ⟨⟨true,578120⟩,⟨true,575388⟩⟩,
        ⟨⟨false,62263⟩,⟨false,62834⟩⟩, ⟨⟨true,7014⟩,⟨true,6690⟩⟩,
        ⟨⟨false,628⟩,⟨false,922⟩⟩, ⟨⟨true,259⟩,⟨false,32⟩⟩], [
        ⟨⟨false,5710350794083⟩,⟨false,5711890099668⟩⟩,
        ⟨⟨true,508469051935⟩,⟨true,507997957364⟩⟩,
        ⟨⟨false,48204619614⟩,⟨false,48277791314⟩⟩, ⟨⟨true,4786712624⟩,⟨true,4776770785⟩⟩,
        ⟨⟨false,487709615⟩,⟨false,488995784⟩⟩, ⟨⟨true,51039041⟩,⟨true,50876381⟩⟩,
        ⟨⟨false,5393251⟩,⟨false,5413716⟩⟩, ⟨⟨true,581554⟩,⟨true,578812⟩⟩,
        ⟨⟨false,62640⟩,⟨false,63210⟩⟩, ⟨⟨true,7059⟩,⟨true,6732⟩⟩,
        ⟨⟨false,631⟩,⟨false,930⟩⟩, ⟨⟨true,260⟩,⟨false,30⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5951581011067⟩,⟨false,5953144976922⟩⟩, [
        ⟨⟨false,5927440360715⟩,⟨false,5929022906399⟩⟩,
        ⟨⟨true,511880447428⟩,⟨true,511394714743⟩⟩,
        ⟨⟨false,48104185125⟩,⟨false,48177945456⟩⟩, ⟨⟨true,4764956825⟩,⟨true,4755015493⟩⟩,
        ⟨⟨false,485112754⟩,⟨false,486395363⟩⟩, ⟨⟨true,50752051⟩,⟨true,50589983⟩⟩,
        ⟨⟨false,5361972⟩,⟨false,5382401⟩⟩, ⟨⟨true,578152⟩,⟨true,575372⟩⟩,
        ⟨⟨false,62247⟩,⟨false,62866⟩⟩, ⟨⟨true,7046⟩,⟨true,6674⟩⟩,
        ⟨⟨false,612⟩,⟨false,954⟩⟩, ⟨⟨true,291⟩,⟨false,48⟩⟩], [
        ⟨⟨false,5951581011067⟩,⟨false,5953144976922⟩⟩,
        ⟨⟨true,514266659259⟩,⟨true,513781178690⟩⟩,
        ⟨⟨false,48347672565⟩,⟨false,48421557375⟩⟩, ⟨⟨true,4790378633⟩,⟨true,4780409130⟩⟩,
        ⟨⟨false,487804389⟩,⟨false,489091574⟩⟩, ⟨⟨true,51041614⟩,⟨true,50878880⟩⟩,
        ⟨⟨false,5393294⟩,⟨false,5413808⟩⟩, ⟨⟨true,581586⟩,⟨true,578796⟩⟩,
        ⟨⟨false,62624⟩,⟨false,63242⟩⟩, ⟨⟨true,7091⟩,⟨true,6716⟩⟩,
        ⟨⟨false,615⟩,⟨false,962⟩⟩, ⟨⟨true,292⟩,⟨false,46⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,6118329588650⟩,⟨false,6119904297425⟩⟩, [
        ⟨⟨false,6094180516062⟩,⟨false,6095773867929⟩⟩,
        ⟨⟨true,513396405193⟩,⟨true,512901040314⟩⟩,
        ⟨⟨false,48120866078⟩,⟨false,48194825625⟩⟩, ⟨⟨true,4765164905⟩,⟨true,4755219927⟩⟩,
        ⟨⟨false,485115390⟩,⟨false,486398099⟩⟩, ⟨⟨true,50752115⟩,⟨true,50589998⟩⟩,
        ⟨⟨false,5361956⟩,⟨false,5382433⟩⟩, ⟨⟨true,578184⟩,⟨true,575356⟩⟩,
        ⟨⟨false,62231⟩,⟨false,62898⟩⟩, ⟨⟨true,7078⟩,⟨true,6658⟩⟩,
        ⟨⟨false,596⟩,⟨false,986⟩⟩, ⟨⟨true,323⟩,⟨false,64⟩⟩], [
        ⟨⟨false,6118329588650⟩,⟨false,6119904297425⟩⟩,
        ⟨⟨true,515782720137⟩,⟨true,515287607408⟩⟩,
        ⟨⟨false,48364354859⟩,⟨false,48438438888⟩⟩, ⟨⟨true,4790586731⟩,⟨true,4780613581⟩⟩,
        ⟨⟨false,487807026⟩,⟨false,489094310⟩⟩, ⟨⟨true,51041678⟩,⟨true,50878895⟩⟩,
        ⟨⟨false,5393278⟩,⟨false,5413840⟩⟩, ⟨⟨true,581618⟩,⟨true,578780⟩⟩,
        ⟨⟨false,62608⟩,⟨false,63274⟩⟩, ⟨⟨true,7123⟩,⟨true,6700⟩⟩,
        ⟨⟨false,599⟩,⟨false,994⟩⟩, ⟨⟨true,324⟩,⟨false,62⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,6232634265286⟩,⟨false,6234216295571⟩⟩, [
        ⟨⟨false,6208482090501⟩,⟨false,6210082795135⟩⟩,
        ⟨⟨true,512720175995⟩,⟨true,512218281280⟩⟩,
        ⟨⟨false,48126995659⟩,⟨false,48201042010⟩⟩, ⟨⟨true,4765102253⟩,⟨true,4755155970⟩⟩,
        ⟨⟨false,485116058⟩,⟨false,486398830⟩⟩, ⟨⟨true,50752128⟩,⟨true,50589963⟩⟩,
        ⟨⟨false,5361940⟩,⟨false,5382465⟩⟩, ⟨⟨true,578201⟩,⟨true,575325⟩⟩,
        ⟨⟨false,62215⟩,⟨false,62930⟩⟩, ⟨⟨true,7095⟩,⟨true,6627⟩⟩,
        ⟨⟨false,580⟩,⟨false,1018⟩⟩, ⟨⟨true,340⟩,⟨false,95⟩⟩], [
        ⟨⟨false,6232634265286⟩,⟨false,6234216295571⟩⟩,
        ⟨⟨true,515106459145⟩,⟨true,514604816864⟩⟩,
        ⟨⟨false,48370484789⟩,⟨false,48444655624⟩⟩, ⟨⟨true,4790524076⟩,⟨true,4780549618⟩⟩,
        ⟨⟨false,487807694⟩,⟨false,489095041⟩⟩, ⟨⟨true,51041691⟩,⟨true,50878860⟩⟩,
        ⟨⟨false,5393262⟩,⟨false,5413872⟩⟩, ⟨⟨true,581635⟩,⟨true,578749⟩⟩,
        ⟨⟨false,62592⟩,⟨false,63306⟩⟩, ⟨⟨true,7140⟩,⟨true,6669⟩⟩,
        ⟨⟨false,583⟩,⟨false,1026⟩⟩, ⟨⟨true,341⟩,⟨false,93⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6310336975926⟩,⟨false,6311927263900⟩⟩, [
        ⟨⟨false,6286166863260⟩,⟨false,6287775911918⟩⟩,
        ⟨⟨true,511089495567⟩,⟨true,510583112805⟩⟩,
        ⟨⟨false,48162690451⟩,⟨false,48236916501⟩⟩, ⟨⟨true,4764290869⟩,⟨true,4754338344⟩⟩,
        ⟨⟨false,485135111⟩,⟨false,486418106⟩⟩, ⟨⟨true,50751690⟩,⟨true,50589473⟩⟩,
        ⟨⟨false,5361930⟩,⟨false,5382503⟩⟩, ⟨⟨true,578217⟩,⟨true,575293⟩⟩,
        ⟨⟨false,62199⟩,⟨false,62962⟩⟩, ⟨⟨true,7111⟩,⟨true,6595⟩⟩,
        ⟨⟨false,564⟩,⟨false,1050⟩⟩, ⟨⟨true,356⟩,⟨false,127⟩⟩], [
        ⟨⟨false,6310336975926⟩,⟨false,6311927263900⟩⟩,
        ⟨⟨true,513475370847⟩,⟨true,512969241645⟩⟩,
        ⟨⟨false,48406189164⟩,⟨false,48480539696⟩⟩, ⟨⟨true,4789712460⟩,⟨true,4779731759⟩⟩,
        ⟨⟨false,487826752⟩,⟨false,489114323⟩⟩, ⟨⟨true,51041253⟩,⟨true,50878370⟩⟩,
        ⟨⟨false,5393252⟩,⟨false,5413910⟩⟩, ⟨⟨true,581651⟩,⟨true,578717⟩⟩,
        ⟨⟨false,62576⟩,⟨false,63338⟩⟩, ⟨⟨true,7156⟩,⟨true,6637⟩⟩,
        ⟨⟨false,567⟩,⟨false,1058⟩⟩, ⟨⟨true,357⟩,⟨false,125⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6362719669694⟩,⟨false,6364317752477⟩⟩, [
        ⟨⟨false,6338514772766⟩,⟨false,6340131716360⟩⟩,
        ⟨⟨true,509198044093⟩,⟨true,508688541732⟩⟩,
        ⟨⟨false,48232027219⟩,⟨false,48306467833⟩⟩, ⟨⟨true,4761713180⟩,⟨true,4751748953⟩⟩,
        ⟨⟨false,485232217⟩,⟨false,486515836⟩⟩, ⟨⟨true,50748007⟩,⟨true,50585716⟩⟩,
        ⟨⟨false,5362049⟩,⟨false,5382672⟩⟩, ⟨⟨true,578233⟩,⟨true,575261⟩⟩,
        ⟨⟨false,62183⟩,⟨false,62994⟩⟩, ⟨⟨true,7127⟩,⟨true,6563⟩⟩,
        ⟨⟨false,548⟩,⟨false,1082⟩⟩, ⟨⟨true,372⟩,⟨false,159⟩⟩], [
        ⟨⟨false,6362719669694⟩,⟨false,6364317752477⟩⟩,
        ⟨⟨true,511582626225⟩,⟨true,511073379258⟩⟩,
        ⟨⟨false,48475574668⟩,⟨false,48550139745⟩⟩, ⟨⟨true,4787132911⟩,⟨true,4777140504⟩⟩,
        ⟨⟨false,487923925⟩,⟨false,489212128⟩⟩, ⟨⟨true,51037567⟩,⟨true,50874610⟩⟩,
        ⟨⟨false,5393372⟩,⟨false,5414079⟩⟩, ⟨⟨true,581667⟩,⟨true,578685⟩⟩,
        ⟨⟨false,62560⟩,⟨false,63370⟩⟩, ⟨⟨true,7172⟩,⟨true,6605⟩⟩,
        ⟨⟨false,551⟩,⟨false,1090⟩⟩, ⟨⟨true,373⟩,⟨false,157⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6397739898156⟩,⟨false,6399344692552⟩⟩, [
        ⟨⟨false,6373488445897⟩,⟨false,6375112193491⟩⟩,
        ⟨⟨true,507402512968⟩,⟨true,506890820952⟩⟩,
        ⟨⟨false,48324876186⟩,⟨false,48399528291⟩⟩, ⟨⟨true,4756877209⟩,⟨true,4746897127⟩⟩,
        ⟨⟨false,485485852⟩,⟨false,486770597⟩⟩, ⟨⟨true,50734634⟩,⟨true,50572224⟩⟩,
        ⟨⟨false,5362737⟩,⟨false,5383414⟩⟩, ⟨⟨true,578218⟩,⟨true,575198⟩⟩,
        ⟨⟨false,62167⟩,⟨false,63026⟩⟩, ⟨⟨true,7143⟩,⟨true,6531⟩⟩,
        ⟨⟨false,532⟩,⟨false,1114⟩⟩, ⟨⟨true,388⟩,⟨false,191⟩⟩], [
        ⟨⟨false,6397739898156⟩,⟨false,6399344692552⟩⟩,
        ⟨⟨true,509784670405⟩,⟨true,509273235925⟩⟩,
        ⟨⟨false,48568550822⟩,⟨false,48643327395⟩⟩, ⟨⟨true,4782290223⟩,⟨true,4772281951⟩⟩,
        ⟨⟨false,488177916⟩,⟨false,489467246⟩⟩, ⟨⟨true,51024175⟩,⟨true,50861100⟩⟩,
        ⟨⟨false,5394060⟩,⟨false,5414822⟩⟩, ⟨⟨true,581652⟩,⟨true,578622⟩⟩,
        ⟨⟨false,62544⟩,⟨false,63402⟩⟩, ⟨⟨true,7188⟩,⟨true,6573⟩⟩,
        ⟨⟨false,535⟩,⟨false,1122⟩⟩, ⟨⟨true,389⟩,⟨false,189⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6420958154890⟩,⟨false,6422568401075⟩⟩, [
        ⟨⟨false,6396654940670⟩,⟨false,6398284215734⟩⟩,
        ⟨⟨true,505859350140⟩,⟨true,505346109764⟩⟩,
        ⟨⟨false,48428112359⟩,⟨false,48502954009⟩⟩, ⟨⟨true,4749940773⟩,⟨true,4739942412⟩⟩,
        ⟨⟨false,485953900⟩,⟨false,487240277⟩⟩, ⟨⟨true,50702940⟩,⟨true,50540348⟩⟩,
        ⟨⟨false,5364873⟩,⟨false,5385606⟩⟩, ⟨⟨true,578096⟩,⟨true,575027⟩⟩,
        ⟨⟨false,62153⟩,⟨false,63060⟩⟩, ⟨⟨true,7159⟩,⟨true,6499⟩⟩,
        ⟨⟨false,516⟩,⟨false,1146⟩⟩, ⟨⟨true,404⟩,⟨false,223⟩⟩], [
        ⟨⟨false,6420958154890⟩,⟨false,6422568401075⟩⟩,
        ⟨⟨true,508238029784⟩,⟨true,507725049005⟩⟩,
        ⟨⟨false,48672021678⟩,⟨false,48746987835⟩⟩, ⟨⟨true,4775337883⟩,⟨true,4765311317⟩⟩,
        ⟨⟨false,488647048⟩,⟨false,489938012⟩⟩, ⟨⟨true,50992406⟩,⟨true,50829153⟩⟩,
        ⟨⟨false,5396200⟩,⟨false,5417019⟩⟩, ⟨⟨true,581529⟩,⟨true,578451⟩⟩,
        ⟨⟨false,62530⟩,⟨false,63436⟩⟩, ⟨⟨true,7204⟩,⟨true,6541⟩⟩,
        ⟨⟨false,519⟩,⟨false,1154⟩⟩, ⟨⟨true,405⟩,⟨false,221⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6436223960552⟩,⟨false,6437838454829⟩⟩, [
        ⟨⟨false,6411869357705⟩,⟨false,6413502938003⟩⟩,
        ⟨⟨true,504612555954⟩,⟨true,504098204662⟩⟩,
        ⟨⟨false,48530577167⟩,⟨false,48605579504⟩⟩, ⟨⟨true,4741495525⟩,⟨true,4731478318⟩⟩,
        ⟨⟨false,486651967⟩,⟨false,487940373⟩⟩, ⟨⟨true,50645095⟩,⟨true,50482253⟩⟩,
        ⟨⟨false,5369660⟩,⟨false,5390462⟩⟩, ⟨⟨true,577719⟩,⟨true,574601⟩⟩,
        ⟨⟨false,62163⟩,⟨false,63118⟩⟩, ⟨⟨true,7175⟩,⟨true,6467⟩⟩,
        ⟨⟨false,500⟩,⟨false,1178⟩⟩, ⟨⟨true,420⟩,⟨false,255⟩⟩], [
        ⟨⟨false,6436223960552⟩,⟨false,6437838454829⟩⟩,
        ⟨⟨true,506987000044⟩,⟨true,506472910284⟩⟩,
        ⟨⟨false,48774836592⟩,⟨false,48849963516⟩⟩, ⟨⟨true,4766863612⟩,⟨true,4756818177⟩⟩,
        ⟨⟨false,489347526⟩,⟨false,490640526⟩⟩, ⟨⟨true,50934360⟩,⟨true,50770856⟩⟩,
        ⟨⟨false,5401002⟩,⟨false,5421892⟩⟩, ⟨⟨true,581151⟩,⟨true,578023⟩⟩,
        ⟨⟨false,62540⟩,⟨false,63494⟩⟩, ⟨⟨true,7220⟩,⟨true,6509⟩⟩,
        ⟨⟨false,503⟩,⟨false,1186⟩⟩, ⟨⟨true,421⟩,⟨false,253⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6446177770287⟩,⟨false,6447795470255⟩⟩, [
        ⟨⟨false,6421775965284⟩,⟨false,6423412791682⟩⟩,
        ⟨⟨true,503648172204⟩,⟨true,503133011096⟩⟩,
        ⟨⟨false,48624649617⟩,⟨false,48699783245⟩⟩, ⟨⟨true,4732300138⟩,⟨true,4722264865⟩⟩,
        ⟨⟨false,487552654⟩,⟨false,488843341⟩⟩, ⟨⟨true,50556713⟩,⟨true,50393555⟩⟩,
        ⟨⟨false,5378332⟩,⟨false,5399214⟩⟩, ⟨⟨true,576886⟩,⟨true,573718⟩⟩,
        ⟨⟨false,62224⟩,⟨false,63227⟩⟩, ⟨⟨true,7191⟩,⟨true,6435⟩⟩,
        ⟨⟨false,484⟩,⟨false,1210⟩⟩, ⟨⟨true,436⟩,⟨false,287⟩⟩], [
        ⟨⟨false,6446177770287⟩,⟨false,6447795470255⟩⟩,
        ⟨⟨true,506018002279⟩,⟨true,505503104146⟩⟩,
        ⟨⟨false,48869360983⟩,⟨false,48944619326⟩⟩, ⟨⟨true,4757623866⟩,⟨true,4747560328⟩⟩,
        ⟨⟨false,490252577⟩,⟨false,491547863⟩⟩, ⟨⟨true,50845548⟩,⟨true,50681727⟩⟩,
        ⟨⟨false,5409716⟩,⟨false,5430686⟩⟩, ⟨⟨true,580316⟩,⟨true,577134⟩⟩,
        ⟨⟨false,62601⟩,⟨false,63603⟩⟩, ⟨⟨true,7236⟩,⟨true,6477⟩⟩,
        ⟨⟨false,487⟩,⟨false,1218⟩⟩, ⟨⟨true,437⟩,⟨false,285⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6452614102096⟩,⟨false,6454234158741⟩⟩, [
        ⟨⟨false,6428171369874⟩,⟨false,6429810579811⟩⟩,
        ⟨⟨true,502926709684⟩,⟨true,502410960603⟩⟩,
        ⟨⟨false,48706162827⟩,⟨false,48781400808⟩⟩, ⟨⟨true,4723076345⟩,⟨true,4713024669⟩⟩,
        ⟨⟨false,488598000⟩,⟨false,489891089⟩⟩, ⟨⟨true,50438078⟩,⟨true,50274547⟩⟩,
        ⟨⟨false,5391800⟩,⟨false,5412771⟩⟩, ⟨⟨true,575374⟩,⟨true,572152⟩⟩,
        ⟨⟨false,62374⟩,⟨false,63426⟩⟩, ⟨⟨true,7195⟩,⟨true,6391⟩⟩,
        ⟨⟨false,468⟩,⟨false,1242⟩⟩, ⟨⟨true,452⟩,⟨false,319⟩⟩], [
        ⟨⟨false,6452614102096⟩,⟨false,6454234158741⟩⟩,
        ⟨⟨true,505291908432⟩,⟨true,504776423218⟩⟩,
        ⟨⟨false,48951399073⟩,⟨false,49026761943⟩⟩, ⟨⟨true,4748340493⟩,⟨true,4738260505⟩⟩,
        ⟨⟨false,491304700⟩,⟨false,492602392⟩⟩, ⟨⟨true,50726139⟩,⟨true,50561949⟩⟩,
        ⟨⟨false,5423270⟩,⟨false,5444331⟩⟩, ⟨⟨true,578794⟩,⟨true,575559⟩⟩,
        ⟨⟨false,62755⟩,⟨false,63805⟩⟩, ⟨⟨true,7240⟩,⟨true,6433⟩⟩,
        ⟨⟨false,471⟩,⟨false,1250⟩⟩, ⟨⟨true,453⟩,⟨false,317⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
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
    ⟨true, ⟨⟨false,5011937940085⟩,⟨false,5017972738589⟩⟩, [
        ⟨⟨false,4982804508806⟩,⟨false,4988844518479⟩⟩,
        ⟨⟨true,538345550221⟩,⟨true,537276726948⟩⟩,
        ⟨⟨false,58010696222⟩,⟨false,58171798404⟩⟩, ⟨⟨true,6294312523⟩,⟨true,6271886579⟩⟩,
        ⟨⟨false,678987418⟩,⟨false,681964798⟩⟩, ⟨⟨true,73985413⟩,⟨true,73602257⟩⟩,
        ⟨⟨false,7988726⟩,⟨false,8036987⟩⟩, ⟨⟨true,874182⟩,⟨true,868169⟩⟩,
        ⟨⟨false,94449⟩,⟨false,95219⟩⟩, ⟨⟨true,10402⟩,⟨true,10270⟩⟩,
        ⟨⟨false,1097⟩,⟨false,1158⟩⟩, ⟨⟨true,151⟩,⟨true,95⟩⟩], [
        ⟨⟨false,5011937940085⟩,⟨false,5017972738589⟩⟩,
        ⟨⟨true,541497311201⟩,⟨true,540426541574⟩⟩,
        ⟨⟨false,58351694193⟩,⟨false,58513282398⟩⟩, ⟨⟨true,6331359925⟩,⟨true,6308851054⟩⟩,
        ⟨⟨false,682999548⟩,⟨false,685989257⟩⟩, ⟨⟨true,74423151⟩,⟨true,74038284⟩⟩,
        ⟨⟨false,8036174⟩,⟨false,8084657⟩⟩, ⟨⟨true,879380⟩,⟨true,873339⟩⟩,
        ⟨⟨false,95015⟩,⟨false,95787⟩⟩, ⟨⟨true,10466⟩,⟨true,10332⟩⟩,
        ⟨⟨false,1104⟩,⟨false,1164⟩⟩, ⟨⟨true,151⟩,⟨true,96⟩⟩, ⟨⟨true,13⟩,⟨false,40⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,8203841830075⟩,⟨false,8213244916810⟩⟩, [
        ⟨⟨false,8160605375455⟩,⟨false,8170019817638⟩⟩,
        ⟨⟨true,837462320642⟩,⟨true,835823783732⟩⟩,
        ⟨⟨false,86108937258⟩,⟨false,86347828789⟩⟩, ⟨⟨true,8953171067⟩,⟨true,8921095068⟩⟩,
        ⟨⟨false,929202077⟩,⟨false,933313173⟩⟩, ⟨⟨true,97787235⟩,⟨true,97275425⟩⟩,
        ⟨⟨false,10232248⟩,⟨false,10294795⟩⟩, ⟨⟨true,1088726⟩,⟨true,1081126⟩⟩,
        ⟨⟨false,114682⟩,⟨false,115653⟩⟩, ⟨⟨true,12375⟩,⟨true,12172⟩⟩,
        ⟨⟨false,1256⟩,⟨false,1369⟩⟩, ⟨⟨true,195⟩,⟨true,86⟩⟩], [
        ⟨⟨false,8203841830075⟩,⟨false,8213244916810⟩⟩,
        ⟨⟨true,841944358617⟩,⟨true,840303294346⟩⟩,
        ⟨⟨false,86575524391⟩,⟨false,86815068128⟩⟩, ⟨⟨true,9002127157⟩,⟨true,8969941805⟩⟩,
        ⟨⟨false,934340316⟩,⟨false,938467270⟩⟩, ⟨⟨true,98332309⟩,⟨true,97818351⟩⟩,
        ⟨⟨false,10289861⟩,⟨false,10352677⟩⟩, ⟨⟨true,1094897⟩,⟨true,1087265⟩⟩,
        ⟨⟨false,115341⟩,⟨false,116314⟩⟩, ⟨⟨true,12446⟩,⟨true,12245⟩⟩,
        ⟨⟨false,1263⟩,⟨false,1376⟩⟩, ⟨⟨true,195⟩,⟨true,87⟩⟩, ⟨⟨true,29⟩,⟨false,72⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,10219862298123⟩,⟨false,10231092911835⟩⟩, [
        ⟨⟨false,10170158962389⟩,⟨false,10181405672572⟩⟩,
        ⟨⟨true,998503067211⟩,⟨true,996566517090⟩⟩,
        ⟨⟨false,98998880058⟩,⟨false,99274052550⟩⟩, ⟨⟨true,9993297272⟩,⟨true,9957289826⟩⟩,
        ⟨⟨false,1012701327⟩,⟨false,1017212627⟩⟩, ⟨⟨true,104570982⟩,⟨true,104019950⟩⟩,
        ⟨⟨false,10778274⟩,⟨false,10844596⟩⟩, ⟨⟨true,1133398⟩,⟨true,1125417⟩⟩,
        ⟨⟨false,118263⟩,⟨false,119313⟩⟩, ⟨⟨true,12696⟩,⟨true,12439⟩⟩,
        ⟨⟨false,1255⟩,⟨false,1418⟩⟩, ⟨⟨true,227⟩,⟨true,70⟩⟩], [
        ⟨⟨false,10219862298123⟩,⟨false,10231092911835⟩⟩,
        ⟨⟨true,1003505094914⟩,⟨true,1001565889755⟩⟩,
        ⟨⟨false,99507359308⟩,⟨false,99783236057⟩⟩, ⟨⟨true,10045644804⟩,⟨true,10009520369⟩⟩,
        ⟨⟨false,1018113528⟩,⟨false,1022641582⟩⟩, ⟨⟨true,105138379⟩,⟨true,104585104⟩⟩,
        ⟨⟨false,10837694⟩,⟨false,10904291⟩⟩, ⟨⟨true,1139719⟩,⟨true,1131703⟩⟩,
        ⟨⟨false,118933⟩,⟨false,119983⟩⟩, ⟨⟨true,12768⟩,⟨true,12512⟩⟩,
        ⟨⟨false,1262⟩,⟨false,1425⟩⟩, ⟨⟨true,227⟩,⟨true,71⟩⟩, ⟨⟨true,45⟩,⟨false,104⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,11482681209040⟩,⟨false,11494868801548⟩⟩, [
        ⟨⟨false,11430218673381⟩,⟨false,11442425404408⟩⟩,
        ⟨⟨true,1081758695686⟩,⟨true,1079668702765⟩⟩,
        ⟨⟨false,104499994939⟩,⟨false,104791435417⟩⟩,
        ⟨⟨true,10360280401⟩,⟨true,10322776428⟩⟩, ⟨⟨false,1037070128⟩,⟨false,1041709610⟩⟩,
        ⟨⟨true,106211917⟩,⟨true,105650332⟩⟩, ⟨⟨false,10887702⟩,⟨false,10954898⟩⟩,
        ⟨⟨true,1140855⟩,⟨true,1132767⟩⟩, ⟨⟨false,118736⟩,⟨false,119842⟩⟩,
        ⟨⟨true,12754⟩,⟨true,12448⟩⟩, ⟨⟨false,1239⟩,⟨false,1450⟩⟩, ⟨⟨true,259⟩,⟨true,54⟩⟩], [
        ⟨⟨false,11482681209040⟩,⟨false,11494868801548⟩⟩,
        ⟨⟨true,1086944048427⟩,⟨true,1084851393852⟩⟩,
        ⟨⟨false,105020697009⟩,⟨false,105312856418⟩⟩,
        ⟨⟨true,10413447665⟩,⟨true,10375824745⟩⟩, ⟨⟨false,1042537227⟩,⟨false,1047193662⟩⟩,
        ⟨⟨true,106783030⟩,⟨true,106219186⟩⟩, ⟨⟨false,10947374⟩,⟨false,11014844⟩⟩,
        ⟨⟨true,1147192⟩,⟨true,1139071⟩⟩, ⟨⟨false,119408⟩,⟨false,120514⟩⟩,
        ⟨⟨true,12826⟩,⟨true,12521⟩⟩, ⟨⟨false,1246⟩,⟨false,1457⟩⟩, ⟨⟨true,259⟩,⟨true,55⟩⟩,
        ⟨⟨true,61⟩,⟨false,136⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,12267172677008⟩,⟨false,12279838172420⟩⟩, [
        ⟨⟨false,12213647998302⟩,⟨false,12226334319215⟩⟩,
        ⟨⟨true,1122444237077⟩,⟨true,1120276362836⟩⟩,
        ⟨⟨false,106617669514⟩,⟨false,106916021227⟩⟩,
        ⟨⟨true,10471885904⟩,⟨true,10433865382⟩⟩, ⟨⟨false,1042930772⟩,⟨false,1047605894⟩⟩,
        ⟨⟨true,106525146⟩,⟨true,105961188⟩⟩, ⟨⟨false,10904260⟩,⟨false,10971640⟩⟩,
        ⟨⟨true,1141778⟩,⟨true,1133631⟩⟩, ⟨⟨false,118759⟩,⟨false,119914⟩⟩,
        ⟨⟨true,12786⟩,⟨true,12432⟩⟩, ⟨⟨false,1223⟩,⟨false,1482⟩⟩, ⟨⟨true,291⟩,⟨true,38⟩⟩], [
        ⟨⟨false,12267172677008⟩,⟨false,12279838172420⟩⟩,
        ⟨⟨true,1127685296902⟩,⟨true,1125514771880⟩⟩,
        ⟨⟨false,107141311070⟩,⟨false,107440385347⟩⟩,
        ⟨⟨true,10525209514⟩,⟨true,10487069618⟩⟩, ⟨⟨false,1048406181⟩,⟨false,1053098297⟩⟩,
        ⟨⟨true,107096710⟩,⟨true,106530485⟩⟩, ⟨⟨false,10963956⟩,⟨false,11031610⟩⟩,
        ⟨⟨true,1148115⟩,⟨true,1139935⟩⟩, ⟨⟨false,119431⟩,⟨false,120586⟩⟩,
        ⟨⟨true,12858⟩,⟨true,12505⟩⟩, ⟨⟨false,1230⟩,⟨false,1489⟩⟩, ⟨⟨true,291⟩,⟨true,39⟩⟩,
        ⟨⟨true,77⟩,⟨false,168⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,12750494471417⟩,⟨false,12763382600216⟩⟩, [
        ⟨⟨false,12696622516666⟩,⟨false,12709532273818⟩⟩,
        ⟨⟨true,1140660795081⟩,⟨true,1138453699933⟩⟩,
        ⟨⟨false,107309802549⟩,⟨false,107610867169⟩⟩,
        ⟨⟨true,10498685377⟩,⟨true,10460511637⟩⟩, ⟨⟨false,1043967244⟩,⟨false,1048650326⟩⟩,
        ⟨⟨true,106566256⟩,⟨true,106001878⟩⟩, ⟨⟨false,10905848⟩,⟨false,10973295⟩⟩,
        ⟨⟨true,1141866⟩,⟨true,1133671⟩⟩, ⟨⟨false,118743⟩,⟨false,119946⟩⟩,
        ⟨⟨true,12818⟩,⟨true,12416⟩⟩, ⟨⟨false,1207⟩,⟨false,1514⟩⟩, ⟨⟨true,323⟩,⟨true,22⟩⟩], [
        ⟨⟨false,12750494471417⟩,⟨false,12763382600216⟩⟩,
        ⟨⟨true,1145915218372⟩,⟨true,1143705478520⟩⟩,
        ⟨⟨false,107833964154⟩,⟨false,108135752094⟩⟩,
        ⟨⟨true,10552029481⟩,⟨true,10513736298⟩⟩, ⟨⟨false,1049443463⟩,⟨false,1054143541⟩⟩,
        ⟨⟨true,107137855⟩,⟨true,106571206⟩⟩, ⟨⟨false,10965548⟩,⟨false,11033265⟩⟩,
        ⟨⟨true,1148203⟩,⟨true,1139975⟩⟩, ⟨⟨false,119415⟩,⟨false,120618⟩⟩,
        ⟨⟨true,12890⟩,⟨true,12489⟩⟩, ⟨⟨false,1214⟩,⟨false,1521⟩⟩, ⟨⟨true,323⟩,⟨true,23⟩⟩,
        ⟨⟨true,93⟩,⟨false,200⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,13045809493859⟩,⟨false,13058789803030⟩⟩, [
        ⟨⟨false,12991854115168⟩,⟨false,13004856357047⟩⟩,
        ⟨⟨true,1147577339829⟩,⟨true,1145350407613⟩⟩,
        ⟨⟨false,107475858457⟩,⟨false,107777846216⟩⟩,
        ⟨⟨true,10502826372⟩,⟨true,10464618260⟩⟩, ⟨⟨false,1044071155⟩,⟨false,1048755448⟩⟩,
        ⟨⟨true,106568996⟩,⟨true,106004538⟩⟩, ⟨⟨false,10905894⟩,⟨false,10973389⟩⟩,
        ⟨⟨true,1141898⟩,⟨true,1133655⟩⟩, ⟨⟨false,118727⟩,⟨false,119978⟩⟩,
        ⟨⟨true,12850⟩,⟨true,12400⟩⟩, ⟨⟨false,1191⟩,⟨false,1546⟩⟩, ⟨⟨true,355⟩,⟨true,6⟩⟩], [
        ⟨⟨false,13045809493859⟩,⟨false,13058789803030⟩⟩,
        ⟨⟨true,1152833824627⟩,⟨true,1150604249156⟩⟩,
        ⟨⟨false,108000072268⟩,⟨false,108302783468⟩⟩,
        ⟨⟨true,10556171831⟩,⟨true,10517844268⟩⟩, ⟨⟨false,1049547412⟩,⟨false,1054248697⟩⟩,
        ⟨⟨true,107140596⟩,⟨true,106573867⟩⟩, ⟨⟨false,10965594⟩,⟨false,11033359⟩⟩,
        ⟨⟨true,1148235⟩,⟨true,1139959⟩⟩, ⟨⟨false,119399⟩,⟨false,120650⟩⟩,
        ⟨⟨true,12922⟩,⟨true,12473⟩⟩, ⟨⟨false,1198⟩,⟨false,1553⟩⟩, ⟨⟨true,355⟩,⟨true,7⟩⟩,
        ⟨⟨true,109⟩,⟨false,232⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,13224761143073⟩,⟨false,13237770750254⟩⟩, [
        ⟨⟨false,13170796908447⟩,⟨false,13183828511064⟩⟩,
        ⟨⟨true,1149199149689⟩,⟨true,1146961947573⟩⟩,
        ⟨⟨false,107493401577⟩,⟨false,107795600091⟩⟩,
        ⟨⟨true,10503040465⟩,⟨true,10464828559⟩⟩, ⟨⟨false,1044073803⟩,⟨false,1048758193⟩⟩,
        ⟨⟨true,106569059⟩,⟨true,106004552⟩⟩, ⟨⟨false,10905878⟩,⟨false,10973421⟩⟩,
        ⟨⟨true,1141930⟩,⟨true,1133639⟩⟩, ⟨⟨false,118711⟩,⟨false,120010⟩⟩,
        ⟨⟨true,12882⟩,⟨true,12384⟩⟩, ⟨⟨false,1175⟩,⟨false,1578⟩⟩, ⟨⟨true,387⟩,⟨false,10⟩⟩], [
        ⟨⟨false,13224761143073⟩,⟨false,13237770750254⟩⟩,
        ⟨⟨true,1154455740584⟩,⟨true,1152215895219⟩⟩,
        ⟨⟨false,108017616731⟩,⟨false,108320538698⟩⟩,
        ⟨⟨true,10556385942⟩,⟨true,10518054585⟩⟩, ⟨⟨false,1049550060⟩,⟨false,1054251442⟩⟩,
        ⟨⟨true,107140659⟩,⟨true,106573881⟩⟩, ⟨⟨false,10965578⟩,⟨false,11033391⟩⟩,
        ⟨⟨true,1148267⟩,⟨true,1139943⟩⟩, ⟨⟨false,119383⟩,⟨false,120682⟩⟩,
        ⟨⟨true,12954⟩,⟨true,12457⟩⟩, ⟨⟨false,1182⟩,⟨false,1585⟩⟩, ⟨⟨true,387⟩,⟨false,9⟩⟩,
        ⟨⟨true,125⟩,⟨false,264⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,13332297837039⟩,⟨false,13345324049909⟩⟩, [
        ⟨⟨false,13278331096879⟩,⟨false,13291379331236⟩⟩,
        ⟨⟨true,1148621333654⟩,⟨true,1146378150908⟩⟩,
        ⟨⟨false,107498350471⟩,⟨false,107800621011⟩⟩,
        ⟨⟨true,10502992709⟩,⟨true,10464779779⟩⟩, ⟨⟨false,1044074280⟩,⟨false,1048758727⟩⟩,
        ⟨⟨true,106569074⟩,⟨true,106004519⟩⟩, ⟨⟨false,10905862⟩,⟨false,10973453⟩⟩,
        ⟨⟨true,1141947⟩,⟨true,1133608⟩⟩, ⟨⟨false,118695⟩,⟨false,120042⟩⟩,
        ⟨⟨true,12899⟩,⟨true,12353⟩⟩, ⟨⟨false,1159⟩,⟨false,1610⟩⟩, ⟨⟨true,404⟩,⟨false,41⟩⟩], [
        ⟨⟨false,13332297837039⟩,⟨false,13345324049909⟩⟩,
        ⟨⟨true,1153877900303⟩,⟨true,1151632074531⟩⟩,
        ⟨⟨false,108022565875⟩,⟨false,108325559871⟩⟩,
        ⟨⟨true,10556338182⟩,⟨true,10518005803⟩⟩, ⟨⟨false,1049550537⟩,⟨false,1054251976⟩⟩,
        ⟨⟨true,107140674⟩,⟨true,106573848⟩⟩, ⟨⟨false,10965562⟩,⟨false,11033423⟩⟩,
        ⟨⟨true,1148284⟩,⟨true,1139912⟩⟩, ⟨⟨false,119367⟩,⟨false,120714⟩⟩,
        ⟨⟨true,12971⟩,⟨true,12426⟩⟩, ⟨⟨false,1166⟩,⟨false,1617⟩⟩, ⟨⟨true,404⟩,⟨false,40⟩⟩,
        ⟨⟨true,141⟩,⟨false,296⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,13396380758518⟩,⟨false,13409427005010⟩⟩, [
        ⟨⟨false,13342400721874⟩,⟨false,13355469057790⟩⟩,
        ⟨⟨true,1147347325078⟩,⟨true,1145100126067⟩⟩,
        ⟨⟨false,107524797725⟩,⟨false,107827217438⟩⟩,
        ⟨⟨true,10502421820⟩,⟨true,10464204090⟩⟩, ⟨⟨false,1044087017⟩,⟨false,1048771642⟩⟩,
        ⟨⟨true,106568805⟩,⟨true,106004198⟩⟩, ⟨⟨false,10905848⟩,⟨false,10973487⟩⟩,
        ⟨⟨true,1141963⟩,⟨true,1133576⟩⟩, ⟨⟨false,118679⟩,⟨false,120074⟩⟩,
        ⟨⟨true,12915⟩,⟨true,12321⟩⟩, ⟨⟨false,1143⟩,⟨false,1642⟩⟩, ⟨⟨true,420⟩,⟨false,73⟩⟩], [
        ⟨⟨false,13396380758518⟩,⟨false,13409427005010⟩⟩,
        ⟨⟨true,1152603604665⟩,⟨true,1150353763396⟩⟩,
        ⟨⟨false,108049019543⟩,⟨false,108352162710⟩⟩,
        ⟨⟨true,10555767147⟩,⟨true,10517429967⟩⟩, ⟨⟨false,1049563279⟩,⟨false,1054264895⟩⟩,
        ⟨⟨true,107140405⟩,⟨true,106573526⟩⟩, ⟨⟨false,10965548⟩,⟨false,11033457⟩⟩,
        ⟨⟨true,1148300⟩,⟨true,1139880⟩⟩, ⟨⟨false,119351⟩,⟨false,120746⟩⟩,
        ⟨⟨true,12987⟩,⟨true,12394⟩⟩, ⟨⟨false,1150⟩,⟨false,1649⟩⟩, ⟨⟨true,420⟩,⟨false,72⟩⟩,
        ⟨⟨true,157⟩,⟨false,328⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,13434253607934⟩,⟨false,13447317853318⟩⟩, [
        ⟨⟨false,13380250663058⟩,⟨false,13393337067802⟩⟩,
        ⟨⟨true,1146042506139⟩,⟨true,1143792493122⟩⟩,
        ⟨⟨false,107570441510⟩,⟨false,107873037514⟩⟩,
        ⟨⟨true,10500802058⟩,⟨true,10462575458⟩⟩, ⟨⟨false,1044145275⟩,⟨false,1048830355⟩⟩,
        ⟨⟨true,106566705⟩,⟨true,106002033⟩⟩, ⟨⟨false,10905903⟩,⟨false,10973591⟩⟩,
        ⟨⟨true,1141979⟩,⟨true,1133544⟩⟩, ⟨⟨false,118663⟩,⟨false,120106⟩⟩,
        ⟨⟨true,12931⟩,⟨true,12289⟩⟩, ⟨⟨false,1127⟩,⟨false,1674⟩⟩, ⟨⟨true,436⟩,⟨false,105⟩⟩], [
        ⟨⟨false,13434253607934⟩,⟨false,13447317853318⟩⟩,
        ⟨⟨true,1151297972838⟩,⟨true,1149045318611⟩⟩,
        ⟨⟨false,108094692582⟩,⟨false,108398012038⟩⟩,
        ⟨⟨true,10554146318⟩,⟨true,10515800266⟩⟩, ⟨⟨false,1049621574⟩,⟨false,1054323649⟩⟩,
        ⟨⟨true,107138303⟩,⟨true,106571361⟩⟩, ⟨⟨false,10965603⟩,⟨false,11033561⟩⟩,
        ⟨⟨true,1148316⟩,⟨true,1139848⟩⟩, ⟨⟨false,119335⟩,⟨false,120778⟩⟩,
        ⟨⟨true,13003⟩,⟨true,12362⟩⟩, ⟨⟨false,1134⟩,⟨false,1681⟩⟩, ⟨⟨true,436⟩,⟨false,104⟩⟩,
        ⟨⟨true,173⟩,⟨false,360⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,13456451601183⟩,⟨false,13469530104261⟩⟩, [
        ⟨⟨false,13402421607194⟩,⟨false,13415522324740⟩⟩,
        ⟨⟨true,1144953049662⟩,⟨true,1142701022671⟩⟩,
        ⟨⟨false,107624365431⟩,⟨false,107927132179⟩⟩,
        ⟨⟨true,10498113514⟩,⟨true,10459875001⟩⟩, ⟨⟨false,1044280267⟩,⟨false,1048966148⟩⟩,
        ⟨⟨true,106559901⟩,⟨true,105995135⟩⟩, ⟨⟨false,10906228⟩,⟨false,10973967⟩⟩,
        ⟨⟨true,1141986⟩,⟨true,1133502⟩⟩, ⟨⟨false,118647⟩,⟨false,120138⟩⟩,
        ⟨⟨true,12947⟩,⟨true,12257⟩⟩, ⟨⟨false,1111⟩,⟨false,1706⟩⟩, ⟨⟨true,452⟩,⟨false,137⟩⟩], [
        ⟨⟨false,13456451601183⟩,⟨false,13469530104261⟩⟩,
        ⟨⟨true,1150207167804⟩,⟨true,1147952500513⟩⟩,
        ⟨⟨false,108148684224⟩,⟨false,108452174458⟩⟩,
        ⟨⟨true,10551454349⟩,⟨true,10513096378⟩⟩, ⟨⟨false,1049756739⟩,⟨false,1054459618⟩⟩,
        ⟨⟨true,107131489⟩,⟨true,106564453⟩⟩, ⟨⟨false,10965929⟩,⟨false,11033937⟩⟩,
        ⟨⟨true,1148323⟩,⟨true,1139806⟩⟩, ⟨⟨false,119319⟩,⟨false,120810⟩⟩,
        ⟨⟨true,13019⟩,⟨true,12330⟩⟩, ⟨⟨false,1118⟩,⟨false,1713⟩⟩, ⟨⟨true,452⟩,⟨false,136⟩⟩,
        ⟨⟨true,189⟩,⟨false,392⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,13469354862812⟩,⟨false,13482443866253⟩⟩, [
        ⟨⟨false,13415298398868⟩,⟨false,13428409653532⟩⟩,
        ⟨⟨true,1144130483832⟩,⟨true,1141876988928⟩⟩,
        ⟨⟨false,107677138207⟩,⟨false,107980055405⟩⟩,
        ⟨⟨true,10494712979⟩,⟨true,10456461156⟩⟩, ⟨⟨false,1044500331⟩,⟨false,1049187329⟩⟩,
        ⟨⟨true,106545619⟩,⟨true,105980721⟩⟩, ⟨⟨false,10907138⟩,⟨false,10974931⟩⟩,
        ⟨⟨true,1141949⟩,⟨true,1133417⟩⟩, ⟨⟨false,118631⟩,⟨false,120170⟩⟩,
        ⟨⟨true,12963⟩,⟨true,12225⟩⟩, ⟨⟨false,1095⟩,⟨false,1738⟩⟩, ⟨⟨true,468⟩,⟨false,169⟩⟩], [
        ⟨⟨false,13469354862812⟩,⟨false,13482443866253⟩⟩,
        ⟨⟨true,1149382896284⟩,⟨true,1147126761687⟩⟩,
        ⟨⟨false,108201567386⟩,⟨false,108505208153⟩⟩,
        ⟨⟨true,10548046640⟩,⟨true,10509675349⟩⟩, ⟨⟨false,1049977270⟩,⟨false,1054681270⟩⟩,
        ⟨⟨true,107117179⟩,⟨true,106550008⟩⟩, ⟨⟨false,10966843⟩,⟨false,11034903⟩⟩,
        ⟨⟨true,1148286⟩,⟨true,1139721⟩⟩, ⟨⟨false,119303⟩,⟨false,120842⟩⟩,
        ⟨⟨true,13035⟩,⟨true,12298⟩⟩, ⟨⟨false,1102⟩,⟨false,1745⟩⟩, ⟨⟨true,468⟩,⟨false,168⟩⟩,
        ⟨⟨true,205⟩,⟨false,424⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,13476793362422⟩,⟨false,13489889727645⟩⟩, [
        ⟨⟨false,13422713792599⟩,⟨false,13435832430002⟩⟩,
        ⟨⟨true,1143546927495⟩,⟨true,1141292365414⟩⟩,
        ⟨⟨false,107723193973⟩,⟨false,108026236150⟩⟩,
        ⟨⟨true,10491067604⟩,⟨true,10452802506⟩⟩, ⟨⟨false,1044789699⟩,⟨false,1049478038⟩⟩,
        ⟨⟨true,106522604⟩,⟨true,105957533⟩⟩, ⟨⟨false,10908953⟩,⟨false,10976807⟩⟩,
        ⟨⟨true,1141825⟩,⟨true,1133245⟩⟩, ⟨⟨false,118617⟩,⟨false,120204⟩⟩,
        ⟨⟨true,12979⟩,⟨true,12193⟩⟩, ⟨⟨false,1079⟩,⟨false,1770⟩⟩, ⟨⟨true,484⟩,⟨false,201⟩⟩], [
        ⟨⟨false,13476793362422⟩,⟨false,13489889727645⟩⟩,
        ⟨⟨true,1148797511027⟩,⟨true,1146540309306⟩⟩,
        ⟨⟨false,108247768331⟩,⟨false,108551534215⟩⟩,
        ⟨⟨true,10544389707⟩,⟨true,10506005122⟩⟩, ⟨⟨false,1050267558⟩,⟨false,1054972907⟩⟩,
        ⟨⟨true,107094089⟩,⟨true,106526746⟩⟩, ⟨⟨false,10968663⟩,⟨false,11036784⟩⟩,
        ⟨⟨true,1148162⟩,⟨true,1139549⟩⟩, ⟨⟨false,119289⟩,⟨false,120876⟩⟩,
        ⟨⟨true,13051⟩,⟨true,12266⟩⟩, ⟨⟨false,1086⟩,⟨false,1777⟩⟩, ⟨⟨true,484⟩,⟨false,200⟩⟩,
        ⟨⟨true,221⟩,⟨false,456⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,13481046125977⟩,⟨false,13494147467071⟩⟩, [
        ⟨⟨false,13426947905082⟩,⟨false,13440071528052⟩⟩,
        ⟨⟨true,1143150676708⟩,⟨true,1140895352932⟩⟩,
        ⟨⟨false,107760354028⟩,⟨false,108063496035⟩⟩,
        ⟨⟨true,10487575612⟩,⟨true,10449298232⟩⟩, ⟨⟨false,1045118522⟩,⟨false,1049808312⟩⟩,
        ⟨⟨true,106491596⟩,⟨true,105926321⟩⟩, ⟨⟨false,10911863⟩,⟨false,10979783⟩⟩,
        ⟨⟨true,1141570⟩,⟨true,1132941⟩⟩, ⟨⟨false,118620⟩,⟨false,120255⟩⟩,
        ⟨⟨true,12995⟩,⟨true,12161⟩⟩, ⟨⟨false,1063⟩,⟨false,1802⟩⟩, ⟨⟨true,500⟩,⟨false,233⟩⟩], [
        ⟨⟨false,13481046125977⟩,⟨false,13494147467071⟩⟩,
        ⟨⟨true,1148399507507⟩,⟨true,1146141543641⟩⟩,
        ⟨⟨false,108285093439⟩,⟨false,108588959328⟩⟩,
        ⟨⟨true,10540882141⟩,⟨true,10502485241⟩⟩, ⟨⟨false,1050597854⟩,⟨false,1055304658⟩⟩,
        ⟨⟨true,107062942⟩,⟨true,106495393⟩⟩, ⟨⟨false,10971587⟩,⟨false,11039773⟩⟩,
        ⟨⟨true,1147906⟩,⟨true,1139243⟩⟩, ⟨⟨false,119292⟩,⟨false,120927⟩⟩,
        ⟨⟨true,13067⟩,⟨true,12234⟩⟩, ⟨⟨false,1070⟩,⟨false,1809⟩⟩, ⟨⟨true,500⟩,⟨false,232⟩⟩,
        ⟨⟨true,237⟩,⟨false,488⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,13483457458928⟩,⟨false,13496562066936⟩⟩, [
        ⟨⟨false,13429345030638⟩,⟨false,13442471923161⟩⟩,
        ⟨⟨true,1142890470564⟩,⟨true,1140634614521⟩⟩,
        ⟨⟨false,107788643114⟩,⟨false,108091862646⟩⟩,
        ⟨⟨true,10484495333⟩,⟨true,10446207232⟩⟩, ⟨⟨false,1045454429⟩,⟨false,1050145674⟩⟩,
        ⟨⟨true,106454926⟩,⟨true,105889425⟩⟩, ⟨⟨false,10915854⟩,⟨false,10983842⟩⟩,
        ⟨⟨true,1141154⟩,⟨true,1132475⟩⟩, ⟨⟨false,118644⟩,⟨false,120327⟩⟩,
        ⟨⟨true,13011⟩,⟨true,12129⟩⟩, ⟨⟨false,1047⟩,⟨false,1834⟩⟩, ⟨⟨true,516⟩,⟨false,265⟩⟩], [
        ⟨⟨false,13483457458928⟩,⟨false,13496562066936⟩⟩,
        ⟨⟨true,1148137754339⟩,⟨true,1145879257405⟩⟩,
        ⟨⟨false,108313551238⟩,⟨false,108617494866⟩⟩,
        ⟨⟨true,10537783432⟩,⟨true,10499375774⟩⟩, ⟨⟨false,1050935778⟩,⟨false,1055644037⟩⟩,
        ⟨⟨true,107026052⟩,⟨true,106458275⟩⟩, ⟨⟨false,10975600⟩,⟨false,11043859⟩⟩,
        ⟨⟨true,1147488⟩,⟨true,1138774⟩⟩, ⟨⟨false,119316⟩,⟨false,120999⟩⟩,
        ⟨⟨true,13083⟩,⟨true,12202⟩⟩, ⟨⟨false,1054⟩,⟨false,1841⟩⟩, ⟨⟨true,516⟩,⟨false,264⟩⟩,
        ⟨⟨true,253⟩,⟨false,520⟩⟩, ⟨⟨true,385⟩,⟨false,383⟩⟩, ⟨⟨true,256⟩,⟨false,512⟩⟩]⟩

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
        (hz : (⟨⟨false,873719061358⟩,⟨false,883536129463⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,873719061358⟩,⟨false,883536129463⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z100B1
