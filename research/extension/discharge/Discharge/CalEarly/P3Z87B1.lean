import Discharge.CalEarly.P3Z87D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z87B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z87D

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

private def midA : Iv := ⟨⟨false,22690998605288⟩,⟨false,22693037511362⟩⟩
private def halfA : Iv := ⟨⟨false,4015283405870⟩,⟨false,4015346724210⟩⟩
private def midB : Iv := ⟨⟨false,30739168619787⟩,⟨false,30740219731994⟩⟩
private def halfB : Iv := ⟨⟨false,4031835496422⟩,⟨false,4032886608629⟩⟩
private def midDiff : Iv := ⟨⟨true,8048170014502⟩,⟨true,8047182220631⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4140862697321⟩,⟨true,4140805862795⟩⟩,
    ⟨⟨false,132050748279⟩,⟨false,132051675172⟩⟩, ⟨⟨false,1180019634⟩,⟨false,1180110525⟩⟩,
    ⟨⟨true,13613208⟩,⟨true,13613078⟩⟩, ⟨⟨true,1048086⟩,⟨true,1047995⟩⟩,
    ⟨⟨false,10892⟩,⟨false,10896⟩⟩, ⟨⟨false,1363⟩,⟨false,1367⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4140807920579⟩,⟨false,4140860675388⟩⟩,
    ⟨⟨false,127969148055⟩,⟨false,128005166986⟩⟩, ⟨⟨false,1384747101⟩,⟨false,1385418697⟩⟩,
    ⟨⟨true,11134817⟩,⟨true,11122067⟩⟩, ⟨⟨true,1177330⟩,⟨true,1176050⟩⟩,
    ⟨⟨false,4034⟩,⟨false,4057⟩⟩, ⟨⟨false,1703⟩,⟨false,1712⟩⟩, ⟨⟨false,18⟩,⟨false,22⟩⟩,
    ⟨⟨true,4⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1842126309721⟩,⟨false,1842733160115⟩⟩, [
        ⟨⟨false,1830552413498⟩,⟨false,1831165524956⟩⟩,
        ⟨⟨true,205454801497⟩,⟨true,205284277704⟩⟩,
        ⟨⟨false,23052911858⟩,⟨false,23083723055⟩⟩, ⟨⟨true,2597116205⟩,⟨true,2592313539⟩⟩,
        ⟨⟨false,291900631⟩,⟨false,292595114⟩⟩, ⟨⟨true,33008546⟩,⟨true,32912540⟩⟩,
        ⟨⟨false,3715845⟩,⟨false,3728751⟩⟩, ⟨⟨true,421776⟩,⟨true,420051⟩⟩,
        ⟨⟨false,47531⟩,⟨false,47783⟩⟩, ⟨⟨true,5439⟩,⟨true,5366⟩⟩,
        ⟨⟨false,586⟩,⟨false,641⟩⟩, ⟨⟨true,95⟩,⟨true,45⟩⟩], [
        ⟨⟨false,1842126309721⟩,⟨false,1842733160115⟩⟩,
        ⟨⟨true,206756271377⟩,⟨true,206585779446⟩⟩,
        ⟨⟨false,23199465202⟩,⟨false,23230349978⟩⟩, ⟨⟨true,2613657772⟩,⟨true,2608837943⟩⟩,
        ⟨⟨false,293766265⟩,⟨false,294463714⟩⟩, ⟨⟨true,33219904⟩,⟨true,33123451⟩⟩,
        ⟨⟨false,3739717⟩,⟨false,3752689⟩⟩, ⟨⟨true,424490⟩,⟨true,422758⟩⟩,
        ⟨⟨false,47838⟩,⟨false,48092⟩⟩, ⟨⟨true,5475⟩,⟨true,5401⟩⟩,
        ⟨⟨false,591⟩,⟨false,644⟩⟩, ⟨⟨true,95⟩,⟨true,45⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3182114821552⟩,⟨false,3183112131054⟩⟩, [
        ⟨⟨false,3164152548521⟩,⟨false,3165160603723⟩⟩,
        ⟨⟨true,335755126895⟩,⟨true,335471970160⟩⟩,
        ⟨⟨false,35785267291⟩,⟨false,35834507252⟩⟩, ⟨⟨true,3847145522⟩,⟨true,3839794234⟩⟩,
        ⟨⟨false,414343999⟩,⟨false,415363243⟩⟩, ⟨⟨true,45087304⟩,⟨true,44951842⟩⟩,
        ⟨⟨false,4901654⟩,⟨false,4919230⟩⟩, ⟨⟨true,539324⟩,⟨true,537029⟩⟩,
        ⟨⟨false,59072⟩,⟨false,59425⟩⟩, ⟨⟨true,6614⟩,⟨true,6486⟩⟩,
        ⟨⟨false,675⟩,⟨false,778⟩⟩, ⟨⟨true,131⟩,⟨true,32⟩⟩], [
        ⟨⟨false,3182114821552⟩,⟨false,3183112131054⟩⟩,
        ⟨⟨true,337682450827⟩,⟨true,337399391968⟩⟩,
        ⟨⟨false,35993256736⟩,⟨false,36042601254⟩⟩, ⟨⟨true,3869734689⟩,⟨true,3862359423⟩⟩,
        ⟨⟨false,416804634⟩,⟨false,417827891⟩⟩, ⟨⟨true,45357512⟩,⟨true,45221458⟩⟩,
        ⟨⟨false,4931327⟩,⟨false,4948988⟩⟩, ⟨⟨true,542617⟩,⟨true,540311⟩⟩,
        ⟨⟨false,59438⟩,⟨false,59793⟩⟩, ⟨⟨true,6658⟩,⟨true,6525⟩⟩,
        ⟨⟨false,680⟩,⟨false,783⟩⟩, ⟨⟨true,131⟩,⟨true,32⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,4148755938771⟩,⟨false,4149998192830⟩⟩, [
        ⟨⟨false,4127454740502⟩,⟨false,4128710765477⟩⟩,
        ⟨⟨true,415811286721⟩,⟨true,415454060650⟩⟩,
        ⟨⟨false,42443073637⟩,⟨false,42503050397⟩⟩, ⟨⟨true,4404033676⟩,⟨true,4395394832⟩⟩,
        ⟨⟨false,460824329⟩,⟨false,461984921⟩⟩, ⟨⟨true,48999956⟩,⟨true,48849723⟩⟩,
        ⟨⟨false,5229296⟩,⟨false,5248393⟩⟩, ⟨⟨true,567092⟩,⟨true,564622⟩⟩,
        ⟨⟨false,61379⟩,⟨false,61796⟩⟩, ⟨⟨true,6838⟩,⟨true,6659⟩⟩,
        ⟨⟨false,667⟩,⟨false,819⟩⟩, ⟨⟨true,163⟩,⟨true,16⟩⟩], [
        ⟨⟨false,4148755938771⟩,⟨false,4149998192830⟩⟩,
        ⟨⟨true,418017193677⟩,⟨true,417660120985⟩⟩,
        ⟨⟨false,42674373537⟩,⟨false,42734467102⟩⟩, ⟨⟨true,4428580178⟩,⟨true,4419914878⟩⟩,
        ⟨⟨false,463449289⟩,⟨false,464614233⟩⟩, ⟨⟨true,49284048⟩,⟨true,49133188⟩⟩,
        ⟨⟨false,5260140⟩,⟨false,5279328⟩⟩, ⟨⟨true,570486⟩,⟨true,568002⟩⟩,
        ⟨⟨false,61753⟩,⟨false,62170⟩⟩, ⟨⟨true,6883⟩,⟨true,6699⟩⟩,
        ⟨⟨false,673⟩,⟨false,824⟩⟩, ⟨⟨true,163⟩,⟨true,16⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4840287447336⟩,⟨false,4841678693525⟩⟩, [
        ⟨⟨false,4817363374483⟩,⟨false,4818770308158⟩⟩,
        ⟨⟨true,463027010179⟩,⟨true,462621155248⟩⟩,
        ⟨⟨false,45680018186⟩,⟨false,45746044236⟩⟩, ⟨⟨true,4627614310⟩,⟨true,4618366175⟩⟩,
        ⟨⟨false,476239304⟩,⟨false,477455765⟩⟩, ⟨⟨true,50074312⟩,⟨true,49919193⟩⟩,
        ⟨⟨false,5303734⟩,⟨false,5323275⟩⟩, ⟨⟨true,572348⟩,⟨true,569803⟩⟩,
        ⟨⟨false,61720⟩,⟨false,62188⟩⟩, ⟨⟨true,6887⟩,⟨true,6660⟩⟩,
        ⟨⟨false,651⟩,⟨false,851⟩⟩, ⟨⟨true,195⟩,⟨true,0⟩⟩], [
        ⟨⟨false,4840287447336⟩,⟨false,4841678693525⟩⟩,
        ⟨⟨true,465344671688⟩,⟨true,464939005054⟩⟩,
        ⟨⟨false,45919046623⟩,⟨false,45985193972⟩⟩, ⟨⟨true,4652697824⟩,⟨true,4643422425⟩⟩,
        ⟨⟨false,478901593⟩,⟨false,480122498⟩⟩, ⟨⟨true,50361019⟩,⟨true,50205266⟩⟩,
        ⟨⟨false,5334762⟩,⟨false,5354392⟩⟩, ⟨⟨true,575754⟩,⟨true,573194⟩⟩,
        ⟨⟨false,62095⟩,⟨false,62563⟩⟩, ⟨⟨true,6932⟩,⟨true,6700⟩⟩,
        ⟨⟨false,657⟩,⟨false,856⟩⟩, ⟨⟨true,195⟩,⟨true,0⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5330902873733⟩,⟨false,5332381230761⟩⟩, [
        ⟨⟨false,5307267825458⟩,⟨false,5308762994263⟩⟩,
        ⟨⟨true,489335402439⟩,⟨true,488897603457⟩⟩,
        ⟨⟨false,47098166597⟩,⟨false,47167440757⟩⟩, ⟨⟨true,4704878200⟩,⟨true,4695367885⟩⟩,
        ⟨⟨false,480444727⟩,⟨false,481680390⟩⟩, ⟨⟨true,50306625⟩,⟨true,50150142⟩⟩,
        ⟨⟨false,5316470⟩,⟨false,5336134⟩⟩, ⟨⟨true,573085⟩,⟨true,570486⟩⟩,
        ⟨⟨false,61735⟩,⟨false,62252⟩⟩, ⟨⟨true,6919⟩,⟨true,6644⟩⟩,
        ⟨⟨false,635⟩,⟨false,883⟩⟩, ⟨⟨true,227⟩,⟨false,16⟩⟩], [
        ⟨⟨false,5330902873733⟩,⟨false,5332381230761⟩⟩,
        ⟨⟨true,491691650498⟩,⟨true,491254057371⟩⟩,
        ⟨⟨false,47339303396⟩,⟨false,47408700347⟩⟩, ⟨⟨true,4730077730⟩,⟨true,4720539932⟩⟩,
        ⟨⟨false,483113408⟩,⟨false,484353538⟩⟩, ⟨⟨true,50593690⟩,⟨true,50436570⟩⟩,
        ⟨⟨false,5347519⟩,⟨false,5367272⟩⟩, ⟨⟨true,576491⟩,⟨true,573879⟩⟩,
        ⟨⟨false,62110⟩,⟨false,62627⟩⟩, ⟨⟨true,6964⟩,⟨true,6684⟩⟩,
        ⟨⟨false,641⟩,⟨false,888⟩⟩, ⟨⟨true,227⟩,⟨false,16⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5676088691373⟩,⟨false,5677615271951⟩⟩, [
        ⟨⟨false,5652189610414⟩,⟨false,5653733594400⟩⟩,
        ⟨⟨true,502751697842⟩,⟨true,502292841642⟩⟩,
        ⟨⟨false,47624621923⟩,⟨false,47695511257⟩⟩, ⟨⟨true,4725901847⟩,⟨true,4716294616⟩⟩,
        ⟨⟨false,481285473⟩,⟨false,482526428⟩⟩, ⟨⟨true,50341027⟩,⟨true,50184243⟩⟩,
        ⟨⟨false,5317846⟩,⟨false,5337566⟩⟩, ⟨⟨true,573169⟩,⟨true,570519⟩⟩,
        ⟨⟨false,61719⟩,⟨false,62284⟩⟩, ⟨⟨true,6951⟩,⟨true,6628⟩⟩,
        ⟨⟨false,619⟩,⟨false,915⟩⟩, ⟨⟨true,259⟩,⟨false,32⟩⟩], [
        ⟨⟨false,5676088691373⟩,⟨false,5677615271951⟩⟩,
        ⟨⟨true,505118434395⟩,⟨true,504659790777⟩⟩,
        ⟨⟨false,47866180375⟩,⟨false,47937192932⟩⟩, ⟨⟨true,4751118530⟩,⟨true,4741483774⟩⟩,
        ⟨⟨false,483954854⟩,⟨false,485200278⟩⟩, ⟨⟨true,50628119⟩,⟨true,50470697⟩⟩,
        ⟨⟨false,5348895⟩,⟨false,5368707⟩⟩, ⟨⟨true,576575⟩,⟨true,573913⟩⟩,
        ⟨⟨false,62094⟩,⟨false,62659⟩⟩, ⟨⟨true,6996⟩,⟨true,6668⟩⟩,
        ⟨⟨false,625⟩,⟨false,920⟩⟩, ⟨⟨true,259⟩,⟨false,32⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5916938998866⟩,⟨false,5918490121894⟩⟩, [
        ⟨⟨false,5892968253899⟩,⟨false,5894537036404⟩⟩,
        ⟨⟨true,508536352915⟩,⟨true,508063525392⟩⟩,
        ⟨⟨false,47767323729⟩,⟨false,47838905886⟩⟩, ⟨⟨true,4729557154⟩,⟨true,4719923021⟩⟩,
        ⟨⟨false,481379963⟩,⟨false,482621904⟩⟩, ⟨⟨true,50343592⟩,⟨true,50186735⟩⟩,
        ⟨⟨false,5317889⟩,⟨false,5337658⟩⟩, ⟨⟨true,573201⟩,⟨true,570503⟩⟩,
        ⟨⟨false,61703⟩,⟨false,62316⟩⟩, ⟨⟨true,6983⟩,⟨true,6612⟩⟩,
        ⟨⟨false,603⟩,⟨false,947⟩⟩, ⟨⟨true,291⟩,⟨false,48⟩⟩], [
        ⟨⟨false,5916938998866⟩,⟨false,5918490121894⟩⟩,
        ⟨⟨true,510904909929⟩,⟨true,510432296540⟩⟩,
        ⟨⟨false,48008929636⟩,⟨false,48080635106⟩⟩, ⟨⟨true,4754775104⟩,⟨true,4745113441⟩⟩,
        ⟨⟨false,484049378⟩,⟨false,485295790⟩⟩, ⟨⟨true,50630684⟩,⟨true,50473190⟩⟩,
        ⟨⟨false,5348938⟩,⟨false,5368799⟩⟩, ⟨⟨true,576607⟩,⟨true,573897⟩⟩,
        ⟨⟨false,62078⟩,⟨false,62691⟩⟩, ⟨⟨true,7028⟩,⟨true,6652⟩⟩,
        ⟨⟨false,609⟩,⟨false,952⟩⟩, ⟨⟨true,291⟩,⟨false,48⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,6083596161041⟩,⟨false,6085157973830⟩⟩, [
        ⟨⟨false,6059617007579⟩,⟨false,6061196540609⟩⟩,
        ⟨⟨true,510050527478⟩,⟨true,509568344391⟩⟩,
        ⟨⟨false,47783982268⟩,⟨false,47855758509⟩⟩, ⟨⟨true,4729764812⟩,⟨true,4720127117⟩⟩,
        ⟨⟨false,481382595⟩,⟨false,482624635⟩⟩, ⟨⟨true,50343656⟩,⟨true,50186750⟩⟩,
        ⟨⟨false,5317873⟩,⟨false,5337690⟩⟩, ⟨⟨true,573233⟩,⟨true,570487⟩⟩,
        ⟨⟨false,61687⟩,⟨false,62348⟩⟩, ⟨⟨true,7015⟩,⟨true,6596⟩⟩,
        ⟨⟨false,587⟩,⟨false,979⟩⟩, ⟨⟨true,323⟩,⟨false,64⟩⟩], [
        ⟨⟨false,6083596161041⟩,⟨false,6085157973830⟩⟩,
        ⟨⟨true,512419187422⟩,⟨true,511937218491⟩⟩,
        ⟨⟨false,48025589509⟩,⟨false,48097489072⟩⟩, ⟨⟨true,4754982780⟩,⟨true,4745317555⟩⟩,
        ⟨⟨false,484052010⟩,⟨false,485298521⟩⟩, ⟨⟨true,50630748⟩,⟨true,50473205⟩⟩,
        ⟨⟨false,5348922⟩,⟨false,5368831⟩⟩, ⟨⟨true,576639⟩,⟨true,573881⟩⟩,
        ⟨⟨false,62062⟩,⟨false,62723⟩⟩, ⟨⟨true,7060⟩,⟨true,6636⟩⟩,
        ⟨⟨false,593⟩,⟨false,984⟩⟩, ⟨⟨true,323⟩,⟨false,64⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,6197956429764⟩,⟨false,6199525535478⟩⟩, [
        ⟨⟨false,6173974172028⟩,⟨false,6175561028150⟩⟩,
        ⟨⟨true,509373627976⟩,⟨true,508885097604⟩⟩,
        ⟨⟨false,47790118178⟩,⟨false,47861979052⟩⟩, ⟨⟨true,4729702091⟩,⟨true,4720063120⟩⟩,
        ⟨⟨false,481383264⟩,⟨false,482625366⟩⟩, ⟨⟨true,50343669⟩,⟨true,50186715⟩⟩,
        ⟨⟨false,5317857⟩,⟨false,5337722⟩⟩, ⟨⟨true,573250⟩,⟨true,570456⟩⟩,
        ⟨⟨false,61671⟩,⟨false,62380⟩⟩, ⟨⟨true,7032⟩,⟨true,6565⟩⟩,
        ⟨⟨false,571⟩,⟨false,1011⟩⟩, ⟨⟨true,340⟩,⟨false,95⟩⟩], [
        ⟨⟨false,6197956429764⟩,⟨false,6199525535478⟩⟩,
        ⟨⟨true,511742256099⟩,⟨true,511253940167⟩⟩,
        ⟨⟨false,48031725765⟩,⟨false,48103709967⟩⟩, ⟨⟨true,4754920057⟩,⟨true,4745253556⟩⟩,
        ⟨⟨false,484052679⟩,⟨false,485299252⟩⟩, ⟨⟨true,50630761⟩,⟨true,50473170⟩⟩,
        ⟨⟨false,5348906⟩,⟨false,5368863⟩⟩, ⟨⟨true,576656⟩,⟨true,573850⟩⟩,
        ⟨⟨false,62046⟩,⟨false,62755⟩⟩, ⟨⟨true,7077⟩,⟨true,6605⟩⟩,
        ⟨⟨false,577⟩,⟨false,1016⟩⟩, ⟨⟨true,340⟩,⟨false,95⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6275777937637⟩,⟨false,6277355287133⟩⟩, [
        ⟨⟨false,6251777717298⟩,⟨false,6253372901015⟩⟩,
        ⟨⟨true,507740444809⟩,⟨true,507247545789⟩⟩,
        ⟨⟨false,47825867431⟩,⟨false,47897902987⟩⟩, ⟨⟨true,4728889488⟩,⟨true,4719244438⟩⟩,
        ⟨⟨false,481402342⟩,⟨false,482644665⟩⟩, ⟨⟨true,50343229⟩,⟨true,50186225⟩⟩,
        ⟨⟨false,5317847⟩,⟨false,5337760⟩⟩, ⟨⟨true,573266⟩,⟨true,570424⟩⟩,
        ⟨⟨false,61655⟩,⟨false,62412⟩⟩, ⟨⟨true,7048⟩,⟨true,6533⟩⟩,
        ⟨⟨false,555⟩,⟨false,1043⟩⟩, ⟨⟨true,356⟩,⟨false,127⟩⟩], [
        ⟨⟨false,6275777937637⟩,⟨false,6277355287133⟩⟩,
        ⟨⟨true,510108664504⟩,⟨true,509615981029⟩⟩,
        ⟨⟨false,48067484615⟩,⟨false,48139643498⟩⟩, ⟨⟨true,4754107222⟩,⟨true,4744434644⟩⟩,
        ⟨⟨false,484071765⟩,⟨false,485318556⟩⟩, ⟨⟨true,50630321⟩,⟨true,50472680⟩⟩,
        ⟨⟨false,5348896⟩,⟨false,5368901⟩⟩, ⟨⟨true,576672⟩,⟨true,573818⟩⟩,
        ⟨⟨false,62030⟩,⟨false,62787⟩⟩, ⟨⟨true,7093⟩,⟨true,6573⟩⟩,
        ⟨⟨false,561⟩,⟨false,1048⟩⟩, ⟨⟨true,356⟩,⟨false,127⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6328295743346⟩,⟨false,6329880886674⟩⟩, [
        ⟨⟨false,6304260657734⟩,⟨false,6305863732585⟩⟩,
        ⟨⟨true,505844265198⟩,⟨true,505348323760⟩⟩,
        ⟨⟨false,47895371811⟩,⟨false,47967616291⟩⟩, ⟨⟨true,4726305787⟩,⟨true,4716649345⟩⟩,
        ⟨⟨false,481499661⟩,⟨false,482742602⟩⟩, ⟨⟨true,50339538⟩,⟨true,50182460⟩⟩,
        ⟨⟨false,5317967⟩,⟨false,5337929⟩⟩, ⟨⟨true,573282⟩,⟨true,570392⟩⟩,
        ⟨⟨false,61639⟩,⟨false,62444⟩⟩, ⟨⟨true,7064⟩,⟨true,6501⟩⟩,
        ⟨⟨false,539⟩,⟨false,1075⟩⟩, ⟨⟨true,372⟩,⟨false,159⟩⟩], [
        ⟨⟨false,6328295743346⟩,⟨false,6329880886674⟩⟩,
        ⟨⟨true,508211188840⟩,⟨true,507715464730⟩⟩,
        ⟨⟨false,48137037830⟩,⟨false,48209405629⟩⟩, ⟨⟨true,4751521660⟩,⟨true,4741837683⟩⟩,
        ⟨⟨false,484169158⟩,⟨false,485416563⟩⟩, ⟨⟨true,50626628⟩,⟨true,50468912⟩⟩,
        ⟨⟨false,5349016⟩,⟨false,5369070⟩⟩, ⟨⟨true,576688⟩,⟨true,573786⟩⟩,
        ⟨⟨false,62014⟩,⟨false,62819⟩⟩, ⟨⟨true,7109⟩,⟨true,6541⟩⟩,
        ⟨⟨false,545⟩,⟨false,1080⟩⟩, ⟨⟨true,372⟩,⟨false,159⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6363443366268⟩,⟨false,6365035229366⟩⟩, [
        ⟨⟨false,6339361569837⟩,⟨false,6340971454259⟩⟩,
        ⟨⟨true,504042412518⟩,⟨true,503544330579⟩⟩,
        ⟨⟨false,47988536702⟩,⟨false,48060987546⟩⟩, ⟨⟨true,4721453938⟩,⟨true,4711782043⟩⟩,
        ⟨⟨false,481754098⟩,⟨false,482998138⟩⟩, ⟨⟨true,50326126⟩,⟨true,50168929⟩⟩,
        ⟨⟨false,5318659⟩,⟨false,5338672⟩⟩, ⟨⟨true,573267⟩,⟨true,570329⟩⟩,
        ⟨⟨false,61623⟩,⟨false,62476⟩⟩, ⟨⟨true,7080⟩,⟨true,6469⟩⟩,
        ⟨⟨false,523⟩,⟨false,1107⟩⟩, ⟨⟨true,388⟩,⟨false,191⟩⟩], [
        ⟨⟨false,6363443366268⟩,⟨false,6365035229366⟩⟩,
        ⟨⟨true,506406903652⟩,⟨true,505909041118⟩⟩,
        ⟨⟨false,48230330301⟩,⟨false,48302904467⟩⟩, ⟨⟨true,4746663075⟩,⟨true,4736963637⟩⟩,
        ⟨⟨false,484423953⟩,⟨false,485672459⟩⟩, ⟨⟨true,50613197⟩,⟨true,50455360⟩⟩,
        ⟨⟨false,5349710⟩,⟨false,5369815⟩⟩, ⟨⟨true,576673⟩,⟨true,573723⟩⟩,
        ⟨⟨false,61998⟩,⟨false,62851⟩⟩, ⟨⟨true,7125⟩,⟨true,6509⟩⟩,
        ⟨⟨false,529⟩,⟨false,1112⟩⟩, ⟨⟨true,388⟩,⟨false,191⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6386770844863⟩,⟨false,6388368173161⟩⟩, [
        ⟨⟨false,6362637059948⟩,⟨false,6364252483103⟩⟩,
        ⟨⟨true,502492205151⟩,⟨true,501992605586⟩⟩,
        ⟨⟨false,48092229691⟩,⟨false,48164865882⟩⟩, ⟨⟨true,4714487781⟩,⟨true,4704798037⟩⟩,
        ⟨⟨false,482224085⟩,⟨false,483469716⟩⟩, ⟨⟨true,50294304⟩,⟨true,50136929⟩⟩,
        ⟨⟨false,5320802⟩,⟨false,5340873⟩⟩, ⟨⟨true,573144⟩,⟨true,570157⟩⟩,
        ⟨⟨false,61609⟩,⟨false,62510⟩⟩, ⟨⟨true,7096⟩,⟨true,6437⟩⟩,
        ⟨⟨false,507⟩,⟨false,1139⟩⟩, ⟨⟨true,404⟩,⟨false,223⟩⟩], [
        ⟨⟨false,6386770844863⟩,⟨false,6388368173161⟩⟩,
        ⟨⟨true,504853203763⟩,⟨true,504353825585⟩⟩,
        ⟨⟨false,48334258933⟩,⟨false,48407018489⟩⟩, ⟨⟨true,4739680952⟩,⟨true,4729963651⟩⟩,
        ⟨⟨false,484895027⟩,⟨false,486145128⟩⟩, ⟨⟨true,50581302⟩,⟨true,50423286⟩⟩,
        ⟨⟨false,5351857⟩,⟨false,5372022⟩⟩, ⟨⟨true,576550⟩,⟨true,573551⟩⟩,
        ⟨⟨false,61984⟩,⟨false,62885⟩⟩, ⟨⟨true,7141⟩,⟨true,6477⟩⟩,
        ⟨⟨false,513⟩,⟨false,1144⟩⟩, ⟨⟨true,404⟩,⟨false,223⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6402124864595⟩,⟨false,6403726456532⟩⟩, [
        ⟨⟨false,6377939412083⟩,⟨false,6379559154326⟩⟩,
        ⟨⟨true,501238398614⟩,⟨true,500737707202⟩⟩,
        ⟨⟨false,48195254843⟩,⟨false,48268048519⟩⟩, ⟨⟨true,4705997663⟩,⟨true,4696289478⟩⟩,
        ⟨⟨false,482925751⟩,⟨false,484173369⟩⟩, ⟨⟨true,50236170⟩,⟨true,50078551⟩⟩,
        ⟨⟨false,5325613⟩,⟨false,5345751⟩⟩, ⟨⟨true,572766⟩,⟨true,569728⟩⟩,
        ⟨⟨false,61619⟩,⟨false,62568⟩⟩, ⟨⟨true,7112⟩,⟨true,6405⟩⟩,
        ⟨⟨false,491⟩,⟨false,1171⟩⟩, ⟨⟨true,420⟩,⟨false,255⟩⟩], [
        ⟨⟨false,6402124864595⟩,⟨false,6403726456532⟩⟩,
        ⟨⟨true,503595139349⟩,⟨true,503094671166⟩⟩,
        ⟨⟨false,48437635980⟩,⟨false,48510553103⟩⟩, ⟨⟨true,4731161669⟩,⟨true,4721425902⟩⟩,
        ⟨⟨false,485599117⟩,⟨false,486851207⟩⟩, ⟨⟨true,50522966⟩,⟨true,50364705⟩⟩,
        ⟨⟨false,5356685⟩,⟨false,5376914⟩⟩, ⟨⟨true,576170⟩,⟨true,573122⟩⟩,
        ⟨⟨false,61994⟩,⟨false,62943⟩⟩, ⟨⟨true,7157⟩,⟨true,6445⟩⟩,
        ⟨⟨false,497⟩,⟨false,1176⟩⟩, ⟨⟨true,420⟩,⟨false,255⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6412146967146⟩,⟨false,6413751780261⟩⟩, [
        ⟨⟨false,6387914005972⟩,⟨false,6389537008517⟩⟩,
        ⟨⟨true,500267558077⟩,⟨true,499766068143⟩⟩,
        ⟨⟨false,48289941357⟩,⟨false,48362864014⟩⟩, ⟨⟨true,4696743795⟩,⟨true,4687017891⟩⟩,
        ⟨⟨false,483832014⟩,⟨false,485081870⟩⟩, ⟨⟨true,50147255⟩,⟨true,49989329⟩⟩,
        ⟨⟨false,5334335⟩,⟨false,5354551⟩⟩, ⟨⟨true,571930⟩,⟨true,568839⟩⟩,
        ⟨⟨false,61680⟩,⟨false,62677⟩⟩, ⟨⟨true,7128⟩,⟨true,6373⟩⟩,
        ⟨⟨false,475⟩,⟨false,1203⟩⟩, ⟨⟨true,436⟩,⟨false,287⟩⟩], [
        ⟨⟨false,6412146967146⟩,⟨false,6413751780261⟩⟩,
        ⟨⟨true,502619655608⟩,⟨true,502118390282⟩⟩,
        ⟨⟨false,48532777211⟩,⟨false,48605823456⟩⟩, ⟨⟨true,4721863175⟩,⟨true,4712109655⟩⟩,
        ⟨⟨false,486509770⟩,⟨false,487764102⟩⟩, ⟨⟨true,50433619⟩,⟨true,50275047⟩⟩,
        ⟨⟨false,5365449⟩,⟨false,5385758⟩⟩, ⟨⟨true,575327⟩,⟨true,572227⟩⟩,
        ⟨⟨false,62055⟩,⟨false,63052⟩⟩, ⟨⟨true,7173⟩,⟨true,6413⟩⟩,
        ⟨⟨false,481⟩,⟨false,1208⟩⟩, ⟨⟨true,436⟩,⟨false,287⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6418634477177⟩,⟨false,6420241661074⟩⟩, [
        ⟨⟨false,6394360278997⟩,⟨false,6395985678252⟩⟩,
        ⟨⟨true,499540485108⟩,⟨true,499038413578⟩⟩,
        ⟨⟨false,48372073975⟩,⟨false,48445099400⟩⟩, ⟨⟨true,4687451551⟩,⟨true,4677709521⟩⟩,
        ⟨⟨false,484884934⟩,⟨false,486137148⟩⟩, ⟨⟨true,50027779⟩,⟨true,49869490⟩⟩,
        ⟨⟨false,5347895⟩,⟨false,5368199⟩⟩, ⟨⟨true,570408⟩,⟨true,567264⟩⟩,
        ⟨⟨false,61834⟩,⟨false,62879⟩⟩, ⟨⟨true,7132⟩,⟨true,6329⟩⟩,
        ⟨⟨false,459⟩,⟨false,1235⟩⟩, ⟨⟨true,452⟩,⟨false,319⟩⟩], [
        ⟨⟨false,6418634477177⟩,⟨false,6420241661074⟩⟩,
        ⟨⟨true,501887917082⟩,⟨true,501386070991⟩⟩,
        ⟨⟨false,48615438496⟩,⟨false,48688587681⟩⟩, ⟨⟨true,4712510932⟩,⟨true,4702741242⟩⟩,
        ⟨⟨false,487569512⟩,⟨false,488826208⟩⟩, ⟨⟨true,50313366⟩,⟨true,50154432⟩⟩,
        ⟨⟨false,5379097⟩,⟨false,5399495⟩⟩, ⟨⟨true,573792⟩,⟨true,570641⟩⟩,
        ⟨⟨false,62209⟩,⟨false,63254⟩⟩, ⟨⟨true,7177⟩,⟨true,6369⟩⟩,
        ⟨⟨false,465⟩,⟨false,1240⟩⟩, ⟨⟨true,452⟩,⟨false,319⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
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
    ⟨true, ⟨⟨false,5110884143253⟩,⟨false,5117038757761⟩⟩, [
        ⟨⟨false,5080739902855⟩,⟨false,5086899515208⟩⟩,
        ⟨⟨true,552948862704⟩,⟨true,551854335044⟩⟩,
        ⟨⟨false,60021593586⟩,⟨false,60187552843⟩⟩, ⟨⟨true,6560131466⟩,⟨true,6536877428⟩⟩,
        ⟨⟨false,712863293⟩,⟨false,715971812⟩⟩, ⟨⟨true,78243720⟩,⟨true,77840873⟩⟩,
        ⟨⟨false,8510710⟩,⟨false,8561811⟩⟩, ⟨⟨true,938086⟩,⟨true,931676⟩⟩,
        ⟨⟨false,102102⟩,⟨false,102924⟩⟩, ⟨⟨true,11324⟩,⟨true,11187⟩⟩,
        ⟨⟨false,1206⟩,⟨false,1267⟩⟩, ⟨⟨true,163⟩,⟨true,109⟩⟩], [
        ⟨⟨false,5110884143253⟩,⟨false,5117038757761⟩⟩,
        ⟨⟨true,556233910909⟩,⟨true,555137331826⟩⟩,
        ⟨⟨false,60379615562⟩,⟨false,60546085395⟩⟩, ⟨⟨true,6599313361⟩,⟨true,6575971827⟩⟩,
        ⟨⟨false,717137708⟩,⟨false,720259313⟩⟩, ⟨⟨true,78713475⟩,⟨true,78308815⟩⟩,
        ⟨⟨false,8561999⟩,⟨false,8613346⟩⟩, ⟨⟨true,943749⟩,⟨true,937305⟩⟩,
        ⟨⟨false,102723⟩,⟨false,103549⟩⟩, ⟨⟨true,11392⟩,⟨true,11254⟩⟩,
        ⟨⟨false,1212⟩,⟨false,1277⟩⟩, ⟨⟨true,164⟩,⟨true,109⟩⟩, ⟨⟨true,12⟩,⟨false,42⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,8358579593601⟩,⟨false,8368162174964⟩⟩, [
        ⟨⟨false,8313874403758⟩,⟨false,8323468116824⟩⟩,
        ⟨⟨true,859512964299⟩,⟨true,857836496463⟩⟩,
        ⟨⟨false,89031629570⟩,⟨false,89277522355⟩⟩, ⟨⟨true,9325424773⟩,⟨true,9292188720⟩⟩,
        ⟨⟨false,975014738⟩,⟨false,979304109⟩⟩, ⟨⟨true,103363735⟩,⟨true,102825930⟩⟩,
        ⟨⟨false,10895991⟩,⟨false,10962175⟩⟩, ⟨⟨true,1167851⟩,⟨true,1159756⟩⟩,
        ⟨⟨false,123931⟩,⟨false,124968⟩⟩, ⟨⟨true,13464⟩,⟨true,13257⟩⟩,
        ⟨⟨false,1381⟩,⟨false,1496⟩⟩, ⟨⟨true,208⟩,⟨true,102⟩⟩], [
        ⟨⟨false,8358579593601⟩,⟨false,8368162174964⟩⟩,
        ⟨⟨true,864181605524⟩,⟨true,862502471288⟩⟩,
        ⟨⟨false,89521234647⟩,⟨false,89767812261⟩⟩, ⟨⟨true,9377175472⟩,⟨true,9343824104⟩⟩,
        ⟨⟨false,980486433⟩,⟨false,984792632⟩⟩, ⟨⟨true,103948445⟩,⟨true,103408366⟩⟩,
        ⟨⟨false,10958243⟩,⟨false,11024732⟩⟩, ⟨⟨true,1174573⟩,⟨true,1166437⟩⟩,
        ⟨⟨false,124655⟩,⟨false,125694⟩⟩, ⟨⟨true,13543⟩,⟨true,13332⟩⟩,
        ⟨⟨false,1388⟩,⟨false,1510⟩⟩, ⟨⟨true,209⟩,⟨true,102⟩⟩, ⟨⟨true,28⟩,⟨false,74⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,10405053945203⟩,⟨false,10416492404853⟩⟩, [
        ⟨⟨false,10353686960916⟩,⟨false,10365141327958⟩⟩,
        ⟨⟨true,1024186805603⟩,⟨true,1022206760909⟩⟩,
        ⟨⟨false,102309962641⟩,⟨false,102593036834⟩⟩,
        ⟨⟨true,10404791851⟩,⟨true,10367499556⟩⟩, ⟨⟨false,1062306780⟩,⟨false,1067011960⟩⟩,
        ⟨⟨true,110507782⟩,⟨true,109928938⟩⟩, ⟨⟨false,11475290⟩,⟨false,11545447⟩⟩,
        ⟨⟨true,1215594⟩,⟨true,1207095⟩⟩, ⟨⟨false,127788⟩,⟨false,128903⟩⟩,
        ⟨⟨true,13810⟩,⟨true,13551⟩⟩, ⟨⟨false,1381⟩,⟨false,1546⟩⟩, ⟨⟨true,240⟩,⟨true,86⟩⟩], [
        ⟨⟨false,10405053945203⟩,⟨false,10416492404853⟩⟩,
        ⟨⟨true,1029395075548⟩,⟨true,1027412227212⟩⟩,
        ⟨⟨false,102843363093⟩,⟨false,103127176596⟩⟩,
        ⟨⟨true,10460114264⟩,⟨true,10422698629⟩⟩, ⟨⟨false,1068069129⟩,⟨false,1072792090⟩⟩,
        ⟨⟨true,111116355⟩,⟨true,110535131⟩⟩, ⟨⟨false,11539491⟩,⟨false,11609962⟩⟩,
        ⟨⟨true,1222475⟩,⟨true,1213934⟩⟩, ⟨⟨false,128524⟩,⟨false,129645⟩⟩,
        ⟨⟨true,13889⟩,⟨true,13629⟩⟩, ⟨⟨false,1388⟩,⟨false,1560⟩⟩, ⟨⟨true,241⟩,⟨true,86⟩⟩,
        ⟨⟨true,44⟩,⟨false,106⟩⟩, ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,11683814003044⟩,⟨false,11696222137760⟩⟩, [
        ⟨⟨false,11629611352537⟩,⟨false,11642038467388⟩⟩,
        ⟨⟨true,1109117305937⟩,⟨true,1106981418013⟩⟩,
        ⟨⟨false,107963538114⟩,⟨false,108263236743⟩⟩,
        ⟨⟨true,10784741093⟩,⟨true,10745908923⟩⟩, ⟨⟨false,1087724788⟩,⟨false,1092562810⟩⟩,
        ⟨⟨true,112232011⟩,⟨true,111642160⟩⟩, ⟨⟨false,11591134⟩,⟨false,11662208⟩⟩,
        ⟨⟨true,1223545⟩,⟨true,1214936⟩⟩, ⟨⟨false,128299⟩,⟨false,129469⟩⟩,
        ⟨⟨true,13871⟩,⟨true,13563⟩⟩, ⟨⟨false,1365⟩,⟨false,1578⟩⟩, ⟨⟨true,272⟩,⟨true,70⟩⟩], [
        ⟨⟨false,11683814003044⟩,⟨false,11696222137760⟩⟩,
        ⟨⟨true,1114515384616⟩,⟨true,1112376684254⟩⟩,
        ⟨⟨false,108509687631⟩,⟨false,108810140899⟩⟩,
        ⟨⟨true,10840924882⟩,⟨true,10801967317⟩⟩, ⟨⟨false,1093545253⟩,⟨false,1098401263⟩⟩,
        ⟨⟨true,112844549⟩,⟨true,112252296⟩⟩, ⟨⟨false,11655603⟩,⟨false,11726993⟩⟩,
        ⟨⟨true,1230443⟩,⟨true,1221794⟩⟩, ⟨⟨false,129036⟩,⟨false,130212⟩⟩,
        ⟨⟨true,13950⟩,⟨true,13641⟩⟩, ⟨⟨false,1372⟩,⟨false,1592⟩⟩, ⟨⟨true,273⟩,⟨true,70⟩⟩,
        ⟨⟨true,60⟩,⟨false,138⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,12476175868267⟩,⟨false,12489067176185⟩⟩, [
        ⟨⟨false,12420884305920⟩,⟨false,12433796298490⟩⟩,
        ⟨⟨true,1150517958180⟩,⟨true,1148303224412⟩⟩,
        ⟨⟨false,110134607819⟩,⟨false,110441348183⟩⟩,
        ⟨⟨true,10900014333⟩,⟨true,10860652108⟩⟩, ⟨⟨false,1093823539⟩,⟨false,1098698408⟩⟩,
        ⟨⟨true,112560390⟩,⟨true,111968064⟩⟩, ⟨⟨false,11608624⟩,⟨false,11679890⟩⟩,
        ⟨⟨true,1224526⟩,⟨true,1215857⟩⟩, ⟨⟨false,128327⟩,⟨false,129545⟩⟩,
        ⟨⟨true,13903⟩,⟨true,13547⟩⟩, ⟨⟨false,1349⟩,⟨false,1610⟩⟩, ⟨⟨true,304⟩,⟨true,54⟩⟩], [
        ⟨⟨false,12476175868267⟩,⟨false,12489067176185⟩⟩,
        ⟨⟨true,1155973576497⟩,⟨true,1153756040808⟩⟩,
        ⟨⟨false,110683816219⟩,⟨false,110991315008⟩⟩,
        ⟨⟨true,10956362030⟩,⟨true,10916873971⟩⟩, ⟨⟨false,1099652784⟩,⟨false,1104545678⟩⟩,
        ⟨⟨true,113173405⟩,⟨true,112578674⟩⟩, ⟨⟨false,11673119⟩,⟨false,11744699⟩⟩,
        ⟨⟨true,1231424⟩,⟨true,1222717⟩⟩, ⟨⟨false,129064⟩,⟨false,130288⟩⟩,
        ⟨⟨true,13982⟩,⟨true,13625⟩⟩, ⟨⟨false,1356⟩,⟨false,1624⟩⟩, ⟨⟨true,305⟩,⟨true,54⟩⟩,
        ⟨⟨true,76⟩,⟨false,170⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,12963042279958⟩,⟨false,12976158204811⟩⟩, [
        ⟨⟨false,12907395578977⟩,⟨false,12920532998865⟩⟩,
        ⟨⟨true,1169006955577⟩,⟨true,1166752651915⟩⟩,
        ⟨⟨false,110842427149⟩,⟨false,111151923268⟩⟩,
        ⟨⟨true,10927627633⟩,⟨true,10888108621⟩⟩, ⟨⟨false,1094899604⟩,⟨false,1099782682⟩⟩,
        ⟨⟨true,112603394⟩,⟨true,112010627⟩⟩, ⟨⟨false,11610302⟩,⟨false,11681631⟩⟩,
        ⟨⟨true,1224620⟩,⟨true,1215901⟩⟩, ⟨⟨false,128311⟩,⟨false,129577⟩⟩,
        ⟨⟨true,13935⟩,⟨true,13531⟩⟩, ⟨⟨false,1333⟩,⟨false,1642⟩⟩, ⟨⟨true,336⟩,⟨true,38⟩⟩], [
        ⟨⟨false,12963042279958⟩,⟨false,12976158204811⟩⟩,
        ⟨⟨true,1174476343638⟩,⟨true,1172219244093⟩⟩,
        ⟨⟨false,111392175449⟩,⟨false,111702430784⟩⟩,
        ⟨⟨true,10983996767⟩,⟨true,10944351847⟩⟩, ⟨⟨false,1100729701⟩,⟨false,1105630809⟩⟩,
        ⟨⟨true,113216441⟩,⟨true,112621271⟩⟩, ⟨⟨false,11674797⟩,⟨false,11746442⟩⟩,
        ⟨⟨true,1231518⟩,⟨true,1222761⟩⟩, ⟨⟨false,129048⟩,⟨false,130320⟩⟩,
        ⟨⟨true,14014⟩,⟨true,13609⟩⟩, ⟨⟨false,1340⟩,⟨false,1656⟩⟩, ⟨⟨true,337⟩,⟨true,38⟩⟩,
        ⟨⟨true,92⟩,⟨false,202⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,13259694639557⟩,⟨false,13272903411930⟩⟩, [
        ⟨⟨false,13203962835280⟩,⟨false,13217193409336⟩⟩,
        ⟨⟨true,1176008664572⟩,⟨true,1173734419902⟩⟩,
        ⟨⟨false,111011832638⟩,⟨false,111322263711⟩⟩,
        ⟨⟨true,10931884488⟩,⟨true,10892330389⟩⟩, ⟨⟨false,1095007253⟩,⟨false,1099891571⟩⟩,
        ⟨⟨true,112606253⟩,⟨true,112013408⟩⟩, ⟨⟨false,11610352⟩,⟨false,11681732⟩⟩,
        ⟨⟨true,1224652⟩,⟨true,1215885⟩⟩, ⟨⟨false,128295⟩,⟨false,129609⟩⟩,
        ⟨⟨true,13967⟩,⟨true,13515⟩⟩, ⟨⟨false,1317⟩,⟨false,1674⟩⟩, ⟨⟨true,368⟩,⟨true,22⟩⟩], [
        ⟨⟨false,13259694639557⟩,⟨false,13272903411930⟩⟩,
        ⟨⟨true,1181480171906⟩,⟨true,1179203132800⟩⟩,
        ⟨⟨false,111561635018⟩,⟨false,111872825435⟩⟩,
        ⟨⟨true,10988255040⟩,⟨true,10948575020⟩⟩, ⟨⟨false,1100837389⟩,⟨false,1105739735⟩⟩,
        ⟨⟨true,113219302⟩,⟨true,112624052⟩⟩, ⟨⟨false,11674847⟩,⟨false,11746544⟩⟩,
        ⟨⟨true,1231550⟩,⟨true,1222745⟩⟩, ⟨⟨false,129032⟩,⟨false,130352⟩⟩,
        ⟨⟨true,14046⟩,⟨true,13593⟩⟩, ⟨⟨false,1324⟩,⟨false,1688⟩⟩, ⟨⟨true,369⟩,⟨true,22⟩⟩,
        ⟨⟨true,108⟩,⟨false,234⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,13438935716004⟩,⟨false,13452174006600⟩⟩, [
        ⟨⟨false,13383194894671⟩,⟨false,13396455049966⟩⟩,
        ⟨⟨true,1177646816502⟩,⟨true,1175362285963⟩⟩,
        ⟨⟨false,111029696567⟩,⟨false,111340340646⟩⟩,
        ⟨⟨true,10932104198⟩,⟨true,10892546240⟩⟩, ⟨⟨false,1095009991⟩,⟨false,1099894414⟩⟩,
        ⟨⟨true,112606317⟩,⟨true,112013423⟩⟩, ⟨⟨false,11610336⟩,⟨false,11681764⟩⟩,
        ⟨⟨true,1224684⟩,⟨true,1215869⟩⟩, ⟨⟨false,128279⟩,⟨false,129641⟩⟩,
        ⟨⟨true,13999⟩,⟨true,13499⟩⟩, ⟨⟨false,1301⟩,⟨false,1706⟩⟩, ⟨⟨true,400⟩,⟨true,6⟩⟩], [
        ⟨⟨false,13438935716004⟩,⟨false,13452174006600⟩⟩,
        ⟨⟨true,1183118432724⟩,⟨true,1180831107757⟩⟩,
        ⟨⟨false,111579500335⟩,⟨false,111890903771⟩⟩,
        ⟨⟨true,10988474767⟩,⟨true,10948790890⟩⟩, ⟨⟨false,1100840127⟩,⟨false,1105742578⟩⟩,
        ⟨⟨true,113219366⟩,⟨true,112624067⟩⟩, ⟨⟨false,11674831⟩,⟨false,11746576⟩⟩,
        ⟨⟨true,1231582⟩,⟨true,1222729⟩⟩, ⟨⟨false,129016⟩,⟨false,130384⟩⟩,
        ⟨⟨true,14078⟩,⟨true,13577⟩⟩, ⟨⟨false,1308⟩,⟨false,1720⟩⟩, ⟨⟨true,401⟩,⟨true,6⟩⟩,
        ⟨⟨true,124⟩,⟨false,266⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,13546322010646⟩,⟨false,13559576986165⟩⟩, [
        ⟨⟨false,13490578656592⟩,⟨false,13503855522895⟩⟩,
        ⟨⟨true,1177066639679⟩,⟨true,1174776140144⟩⟩,
        ⟨⟨false,111034699653⟩,⟨false,111345416044⟩⟩,
        ⟨⟨true,10932055592⟩,⟨true,10892496601⟩⟩, ⟨⟨false,1095010479⟩,⟨false,1099894959⟩⟩,
        ⟨⟨true,112606332⟩,⟨true,112013390⟩⟩, ⟨⟨false,11610320⟩,⟨false,11681796⟩⟩,
        ⟨⟨true,1224701⟩,⟨true,1215838⟩⟩, ⟨⟨false,128263⟩,⟨false,129673⟩⟩,
        ⟨⟨true,14016⟩,⟨true,13468⟩⟩, ⟨⟨false,1285⟩,⟨false,1738⟩⟩, ⟨⟨true,417⟩,⟨false,25⟩⟩], [
        ⟨⟨false,13546322010646⟩,⟨false,13559576986165⟩⟩,
        ⟨⟨true,1182538231231⟩,⟨true,1180244937489⟩⟩,
        ⟨⟨false,111584503680⟩,⟨false,111895979427⟩⟩,
        ⟨⟨true,10988426157⟩,⟨true,10948741248⟩⟩, ⟨⟨false,1100840615⟩,⟨false,1105743123⟩⟩,
        ⟨⟨true,113219381⟩,⟨true,112624034⟩⟩, ⟨⟨false,11674815⟩,⟨false,11746608⟩⟩,
        ⟨⟨true,1231599⟩,⟨true,1222698⟩⟩, ⟨⟨false,129000⟩,⟨false,130416⟩⟩,
        ⟨⟨true,14095⟩,⟨true,13546⟩⟩, ⟨⟨false,1292⟩,⟨false,1752⟩⟩, ⟨⟨true,418⟩,⟨false,25⟩⟩,
        ⟨⟨true,140⟩,⟨false,298⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,13610115381505⟩,⟨false,13623390361895⟩⟩, [
        ⟨⟨false,13554358608754⟩,⟨false,13567655547904⟩⟩,
        ⟨⟨true,1175789682690⟩,⟨true,1173495186774⟩⟩,
        ⟨⟨false,111061391116⟩,⟨false,111372256881⟩⟩,
        ⟨⟨true,10931475428⟩,⟨true,10891911602⟩⟩, ⟨⟨false,1095023513⟩,⟨false,1099908174⟩⟩,
        ⟨⟨true,112606053⟩,⟨true,112013058⟩⟩, ⟨⟨false,11610306⟩,⟨false,11681830⟩⟩,
        ⟨⟨true,1224717⟩,⟨true,1215806⟩⟩, ⟨⟨false,128247⟩,⟨false,129705⟩⟩,
        ⟨⟨true,14032⟩,⟨true,13436⟩⟩, ⟨⟨false,1269⟩,⟨false,1770⟩⟩, ⟨⟨true,433⟩,⟨false,57⟩⟩], [
        ⟨⟨false,13610115381505⟩,⟨false,13623390361895⟩⟩,
        ⟨⟨true,1181260982530⟩,⟨true,1178963693184⟩⟩,
        ⟨⟨false,111611201706⟩,⟨false,111922826828⟩⟩,
        ⟨⟨true,10987845841⟩,⟨true,10948156097⟩⟩, ⟨⟨false,1100853652⟩,⟨false,1105756343⟩⟩,
        ⟨⟨true,113219102⟩,⟨true,112623702⟩⟩, ⟨⟨false,11674801⟩,⟨false,11746642⟩⟩,
        ⟨⟨true,1231615⟩,⟨true,1222666⟩⟩, ⟨⟨false,128984⟩,⟨false,130448⟩⟩,
        ⟨⟨true,14111⟩,⟨true,13514⟩⟩, ⟨⟨false,1276⟩,⟨false,1784⟩⟩, ⟨⟨true,434⟩,⟨false,57⟩⟩,
        ⟨⟨true,156⟩,⟨false,330⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,13647695057688⟩,⟨false,13660987935653⟩⟩, [
        ⟨⟨false,13591915231040⟩,⟨false,13605230137491⟩⟩,
        ⟨⟨true,1174485791920⟩,⟨true,1172188503485⟩⟩,
        ⟨⟨false,111107326237⟩,⟨false,111418368108⟩⟩,
        ⟨⟨true,10929833737⟩,⟨true,10890260991⟩⟩, ⟨⟨false,1095082980⟩,⟨false,1099968103⟩⟩,
        ⟨⟨true,112603894⟩,⟨true,112010832⟩⟩, ⟨⟨false,11610363⟩,⟨false,11681935⟩⟩,
        ⟨⟨true,1224733⟩,⟨true,1215774⟩⟩, ⟨⟨false,128231⟩,⟨false,129737⟩⟩,
        ⟨⟨true,14048⟩,⟨true,13404⟩⟩, ⟨⟨false,1253⟩,⟨false,1802⟩⟩, ⟨⟨true,449⟩,⟨false,89⟩⟩], [
        ⟨⟨false,13647695057688⟩,⟨false,13660987935653⟩⟩,
        ⟨⟨true,1179956267896⟩,⟨true,1177656187069⟩⟩,
        ⟨⟨false,111657166680⟩,⟨false,111968967913⟩⟩,
        ⟨⟨true,10986203057⟩,⟨true,10946504388⟩⟩, ⟨⟨false,1100913160⟩,⟨false,1105816312⟩⟩,
        ⟨⟨true,113216939⟩,⟨true,112621474⟩⟩, ⟨⟨false,11674858⟩,⟨false,11746747⟩⟩,
        ⟨⟨true,1231631⟩,⟨true,1222634⟩⟩, ⟨⟨false,128968⟩,⟨false,130480⟩⟩,
        ⟨⟨true,14127⟩,⟨true,13482⟩⟩, ⟨⟨false,1260⟩,⟨false,1816⟩⟩, ⟨⟨true,450⟩,⟨false,89⟩⟩,
        ⟨⟨true,172⟩,⟨false,362⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,13669647422120⟩,⟨false,13682954423791⟩⟩, [
        ⟨⟨false,13613840460242⟩,⟨false,13627169545115⟩⟩,
        ⟨⟨true,1173400660121⟩,⟨true,1171101378132⟩⟩,
        ⟨⟨false,111161422502⟩,⟨false,111472634483⟩⟩,
        ⟨⟨true,10927117186⟩,⟨true,10887532492⟩⟩, ⟨⟨false,1095220361⟩,⟨false,1100106292⟩⟩,
        ⟨⟨true,112596919⟩,⟨true,112003762⟩⟩, ⟨⟨false,11610697⟩,⟨false,11682322⟩⟩,
        ⟨⟨true,1224739⟩,⟨true,1215732⟩⟩, ⟨⟨false,128215⟩,⟨false,129769⟩⟩,
        ⟨⟨true,14064⟩,⟨true,13372⟩⟩, ⟨⟨false,1237⟩,⟨false,1834⟩⟩, ⟨⟨true,465⟩,⟨false,121⟩⟩], [
        ⟨⟨false,13669647422120⟩,⟨false,13682954423791⟩⟩,
        ⟨⟨true,1178869773505⟩,⟨true,1176567700034⟩⟩,
        ⟨⟨false,111711331864⟩,⟨false,112023303246⟩⟩,
        ⟨⟨true,10983482996⟩,⟨true,10943772374⟩⟩, ⟨⟨false,1101050720⟩,⟨false,1105954682⟩⟩,
        ⟨⟨true,113209956⟩,⟨true,112614394⟩⟩, ⟨⟨false,11675193⟩,⟨false,11747134⟩⟩,
        ⟨⟨true,1231637⟩,⟨true,1222592⟩⟩, ⟨⟨false,128952⟩,⟨false,130512⟩⟩,
        ⟨⟨true,14143⟩,⟨true,13450⟩⟩, ⟨⟨false,1244⟩,⟨false,1848⟩⟩, ⟨⟨true,466⟩,⟨false,121⟩⟩,
        ⟨⟨true,188⟩,⟨false,394⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,13682363710271⟩,⟨false,13695681075219⟩⟩, [
        ⟨⟨false,13626530283100⟩,⟨false,13639869767521⟩⟩,
        ⟨⟨true,1172584159123⟩,⟨true,1170283426860⟩⟩,
        ⟨⟨false,111214186134⟩,⟨false,111525547583⟩⟩,
        ⟨⟨true,10923692576⟩,⟨true,10884094573⟩⟩, ⟨⟨false,1095443591⟩,⟨false,1100330648⟩⟩,
        ⟨⟨true,112582326⟩,⟨true,111989037⟩⟩, ⟨⟨false,11611634⟩,⟨false,11683316⟩⟩,
        ⟨⟨true,1224699⟩,⟨true,1215643⟩⟩, ⟨⟨false,128199⟩,⟨false,129801⟩⟩,
        ⟨⟨true,14080⟩,⟨true,13340⟩⟩, ⟨⟨false,1221⟩,⟨false,1866⟩⟩, ⟨⟨true,481⟩,⟨false,153⟩⟩], [
        ⟨⟨false,13682363710271⟩,⟨false,13695681075219⟩⟩,
        ⟨⟨true,1178051554743⟩,⟨true,1175748031603⟩⟩,
        ⟨⟨false,111764207471⟩,⟨false,112076328403⟩⟩,
        ⟨⟨true,10980051055⟩,⟨true,10940327113⟩⟩, ⟨⟨false,1101274431⟩,⟨false,1106179521⟩⟩,
        ⟨⟨true,113195331⟩,⟨true,112599639⟩⟩, ⟨⟨false,11676130⟩,⟨false,11748129⟩⟩,
        ⟨⟨true,1231597⟩,⟨true,1222503⟩⟩, ⟨⟨false,128936⟩,⟨false,130544⟩⟩,
        ⟨⟨true,14159⟩,⟨true,13418⟩⟩, ⟨⟨false,1228⟩,⟨false,1880⟩⟩, ⟨⟨true,482⟩,⟨false,153⟩⟩,
        ⟨⟨true,204⟩,⟨false,426⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,13689668205376⟩,⟨false,13702992809093⟩⟩, [
        ⟨⟨false,13633811757238⟩,⟨false,13647158500945⟩⟩,
        ⟨⟨true,1172006962127⟩,⟨true,1169705178264⟩⟩,
        ⟨⟨false,111260072306⟩,⟨false,111571557558⟩⟩,
        ⟨⟨true,10920034131⟩,⟨true,10880422890⟩⟩, ⟨⟨false,1095736115⟩,⟨false,1100624519⟩⟩,
        ⟨⟨true,112558889⟩,⟨true,111965426⟩⟩, ⟨⟨false,11613497⟩,⟨false,11685238⟩⟩,
        ⟨⟨true,1224570⟩,⟨true,1215465⟩⟩, ⟨⟨false,128186⟩,⟨false,129836⟩⟩,
        ⟨⟨true,14096⟩,⟨true,13308⟩⟩, ⟨⟨false,1205⟩,⟨false,1898⟩⟩, ⟨⟨true,497⟩,⟨false,185⟩⟩], [
        ⟨⟨false,13689668205376⟩,⟨false,13702992809093⟩⟩,
        ⟨⟨true,1177472522257⟩,⟨true,1175167947549⟩⟩,
        ⟨⟨false,111810240407⟩,⟨false,112122485280⟩⟩,
        ⟨⟨true,10976380842⟩,⟨true,10936643640⟩⟩, ⟨⟨false,1101567900⟩,⟨false,1106474342⟩⟩,
        ⟨⟨true,113171818⟩,⟨true,112575953⟩⟩, ⟨⟨false,11677998⟩,⟨false,11750059⟩⟩,
        ⟨⟨true,1231467⟩,⟨true,1222325⟩⟩, ⟨⟨false,128923⟩,⟨false,130579⟩⟩,
        ⟨⟨true,14175⟩,⟨true,13386⟩⟩, ⟨⟨false,1212⟩,⟨false,1912⟩⟩, ⟨⟨true,498⟩,⟨false,185⟩⟩,
        ⟨⟨true,220⟩,⟨false,458⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,13693828947774⟩,⟨false,13707158425823⟩⟩, [
        ⟨⟨false,13637953984630⟩,⟨false,13651305612032⟩⟩,
        ⟨⟨true,1171616470490⟩,⟨true,1169313938245⟩⟩,
        ⟨⟨false,111296960570⟩,⟨false,111608544430⟩⟩,
        ⟨⟨true,10916542284⟩,⟨true,10876918830⟩⟩, ⟨⟨false,1096067333⟩,⟨false,1100957191⟩⟩,
        ⟨⟨true,112527425⟩,⟨true,111933756⟩⟩, ⟨⟨false,11616471⟩,⟨false,11688277⟩⟩,
        ⟨⟨true,1224308⟩,⟨true,1215152⟩⟩, ⟨⟨false,128190⟩,⟨false,129888⟩⟩,
        ⟨⟨true,14112⟩,⟨true,13276⟩⟩, ⟨⟨false,1189⟩,⟨false,1930⟩⟩, ⟨⟨true,513⟩,⟨false,217⟩⟩], [
        ⟨⟨false,13693828947774⟩,⟨false,13707158425823⟩⟩,
        ⟨⟨true,1177080277919⟩,⟨true,1174774954373⟩⟩,
        ⟨⟨false,111847294932⟩,⟨false,112159638591⟩⟩,
        ⟨⟨true,10972873187⟩,⟨true,10933123745⟩⟩, ⟨⟨false,1101900621⟩,⟨false,1106808523⟩⟩,
        ⟨⟨true,113140210⟩,⟨true,112544140⟩⟩, ⟨⟨false,11680989⟩,⟨false,11753115⟩⟩,
        ⟨⟨true,1231204⟩,⟨true,1222012⟩⟩, ⟨⟨false,128927⟩,⟨false,130631⟩⟩,
        ⟨⟨true,14191⟩,⟨true,13354⟩⟩, ⟨⟨false,1196⟩,⟨false,1944⟩⟩, ⟨⟨true,514⟩,⟨false,217⟩⟩,
        ⟨⟨true,236⟩,⟨false,490⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,13696179133782⟩,⟨false,13709511799806⟩⟩, [
        ⟨⟨false,13640290119928⟩,⟨false,13653644937732⟩⟩,
        ⟨⟨true,1171361020333⟩,⟨true,1169057966801⟩⟩,
        ⟨⟨false,111324936791⟩,⟨false,111636596996⟩⟩,
        ⟨⟨true,10913473672⟩,⟨true,10873839595⟩⟩, ⟨⟨false,1096404428⟩,⟨false,1101295737⟩⟩,
        ⟨⟨true,112490356⟩,⟨true,111896454⟩⟩, ⟨⟨false,11620535⟩,⟨false,11692413⟩⟩,
        ⟨⟨true,1223881⟩,⟨true,1214674⟩⟩, ⟨⟨false,128215⟩,⟨false,129961⟩⟩,
        ⟨⟨true,14128⟩,⟨true,13244⟩⟩, ⟨⟨false,1173⟩,⟨false,1962⟩⟩, ⟨⟨true,529⟩,⟨false,249⟩⟩], [
        ⟨⟨false,13696179133782⟩,⟨false,13709511799806⟩⟩,
        ⟨⟨true,1176823286546⟩,⟨true,1174517440909⟩⟩,
        ⟨⟨false,111875440471⟩,⟨false,112187860686⟩⟩,
        ⟨⟨true,10969785944⟩,⟨true,10930025841⟩⟩, ⟨⟨false,1102239771⟩,⟨false,1107149127⟩⟩,
        ⟨⟨true,113102913⟩,⟨true,112506615⟩⟩, ⟨⟨false,11685078⟩,⟨false,11757274⟩⟩,
        ⟨⟨true,1230774⟩,⟨true,1221531⟩⟩, ⟨⟨false,128952⟩,⟨false,130704⟩⟩,
        ⟨⟨true,14207⟩,⟨true,13322⟩⟩, ⟨⟨false,1180⟩,⟨false,1976⟩⟩, ⟨⟨true,530⟩,⟨false,249⟩⟩,
        ⟨⟨true,252⟩,⟨false,522⟩⟩, ⟨⟨true,385⟩,⟨false,383⟩⟩, ⟨⟨true,256⟩,⟨false,512⟩⟩]⟩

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
        (hz : (⟨⟨false,618475290624⟩,⟨false,628292358729⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,618475290624⟩,⟨false,628292358729⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z87B1
