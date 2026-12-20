import Discharge.CalEarly.P3Z14D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z14B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z14D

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

private def midA : Iv := ⟨⟨false,22393656694687⟩,⟨false,22395696204779⟩⟩
private def halfA : Iv := ⟨⟨false,4006083261602⟩,⟨false,4006146659160⟩⟩
private def midB : Iv := ⟨⟨false,30585897592352⟩,⟨false,30586949046178⟩⟩
private def halfB : Iv := ⟨⟨false,4185106182238⟩,⟨false,4186157636064⟩⟩
private def midDiff : Iv := ⟨⟨true,8192240897668⟩,⟨true,8191252841397⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4133198474198⟩,⟨true,4133146265475⟩⟩,
    ⟨⟨false,131916840279⟩,⟨false,131917769704⟩⟩, ⟨⟨false,1166772958⟩,⟨false,1166863888⟩⟩,
    ⟨⟨true,13629821⟩,⟨true,13629687⟩⟩, ⟨⟨true,1035487⟩,⟨true,1035395⟩⟩,
    ⟨⟨false,10997⟩,⟨false,11001⟩⟩, ⟨⟨false,1334⟩,⟨false,1338⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4133143014328⟩,⟨false,4133201761400⟩⟩,
    ⟨⟨false,133222906303⟩,⟨false,133258937287⟩⟩, ⟨⟨false,1481994903⟩,⟨false,1482668438⟩⟩,
    ⟨⟨true,12924139⟩,⟨true,12911219⟩⟩, ⟨⟨true,1356780⟩,⟨true,1355484⟩⟩,
    ⟨⟨false,6211⟩,⟨false,6235⟩⟩, ⟨⟨false,2129⟩,⟨false,2138⟩⟩, ⟨⟨false,21⟩,⟨false,26⟩⟩,
    ⟨⟨true,6⟩,⟨true,3⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1765490587243⟩,⟨false,1766068342460⟩⟩, [
        ⟨⟨false,1754420663449⟩,⟨false,1755003624451⟩⟩,
        ⟨⟨true,196709070762⟩,⟨true,196553702405⟩⟩,
        ⟨⟨false,22050873109⟩,⟨false,22078631686⟩⟩, ⟨⟨true,2481512428⟩,⟨true,2477208213⟩⟩,
        ⟨⟨false,278667008⟩,⟨false,279287511⟩⟩, ⟨⟨true,31475368⟩,⟨true,31389766⟩⟩,
        ⟨⟨false,3540469⟩,⟨false,3551963⟩⟩, ⟨⟨true,401376⟩,⟨true,399836⟩⟩,
        ⟨⟨false,45200⟩,⟨false,45426⟩⟩, ⟨⟨true,5166⟩,⟨true,5094⟩⟩,
        ⟨⟨false,557⟩,⟨false,606⟩⟩, ⟨⟨true,91⟩,⟨true,41⟩⟩], [
        ⟨⟨false,1765490587243⟩,⟨false,1766068342460⟩⟩,
        ⟨⟨true,197952693401⟩,⟨true,197797314161⟩⟩,
        ⟨⟨false,22190771063⟩,⟨false,22218599299⟩⟩, ⟨⟨true,2497286742⟩,⟨true,2492966810⟩⟩,
        ⟨⟨false,280444452⟩,⟨false,281067633⟩⟩, ⟨⟨true,31676520⟩,⟨true,31590507⟩⟩,
        ⟨⟨false,3563171⟩,⟨false,3574721⟩⟩, ⟨⟨true,403952⟩,⟨true,402408⟩⟩,
        ⟨⟨false,45491⟩,⟨false,45718⟩⟩, ⟨⟨true,5202⟩,⟨true,5128⟩⟩,
        ⟨⟨false,557⟩,⟨false,614⟩⟩, ⟨⟨true,91⟩,⟨true,41⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3056839449438⟩,⟨false,3057790803917⟩⟩, [
        ⟨⟨false,3039626136250⟩,⟨false,3040586507827⟩⟩,
        ⟨⟨true,322146508450⟩,⟨true,321888423824⟩⟩,
        ⟨⟨false,34296059694⟩,⟨false,34340456437⟩⟩, ⟨⟨true,3682326341⟩,⟨true,3675731212⟩⟩,
        ⟨⟨false,396185022⟩,⟨false,397096731⟩⟩, ⟨⟨true,43053938⟩,⟨true,42933011⟩⟩,
        ⟨⟨false,4676263⟩,⟨false,4691938⟩⟩, ⟨⟨true,513819⟩,⟨true,511768⟩⟩,
        ⟨⟨false,56232⟩,⟨false,56553⟩⟩, ⟨⟨true,6289⟩,⟨true,6162⟩⟩,
        ⟨⟨false,640⟩,⟨false,740⟩⟩, ⟨⟨true,127⟩,⟨true,28⟩⟩], [
        ⟨⟨false,3056839449438⟩,⟨false,3057790803917⟩⟩,
        ⟨⟨true,323991392439⟩,⟨true,323733337142⟩⟩,
        ⟨⟨false,34494917152⟩,⟨false,34539413024⟩⟩, ⟨⟨true,3703898281⟩,⟨true,3697281174⟩⟩,
        ⟨⟨false,398532317⟩,⟨false,399447660⟩⟩, ⟨⟨true,43311387⟩,⟨true,43189918⟩⟩,
        ⟨⟨false,4704512⟩,⟨false,4720255⟩⟩, ⟨⟨true,516944⟩,⟨true,514887⟩⟩,
        ⟨⟨false,56578⟩,⟨false,56899⟩⟩, ⟨⟨true,6331⟩,⟨true,6202⟩⟩,
        ⟨⟨false,641⟩,⟨false,749⟩⟩, ⟨⟨true,127⟩,⟨true,28⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,3993583253014⟩,⟨false,3994770119955⟩⟩, [
        ⟨⟨false,3973141556790⟩,⟨false,3974340054945⟩⟩,
        ⟨⟨true,399639506753⟩,⟨true,399313825750⟩⟩,
        ⟨⟨false,40734112968⟩,⟨false,40788225638⟩⟩, ⟨⟨true,4220172935⟩,⟨true,4212416650⟩⟩,
        ⟨⟨false,441034883⟩,⟨false,442073833⟩⟩, ⟨⟨true,46824356⟩,⟨true,46690141⟩⟩,
        ⟨⟨false,4991738⟩,⟨false,5008780⟩⟩, ⟨⟨true,540518⟩,⟨true,538306⟩⟩,
        ⟨⟨false,58450⟩,⟨false,58830⟩⟩, ⟨⟨true,6504⟩,⟨true,6325⟩⟩,
        ⟨⟨false,632⟩,⟨false,780⟩⟩, ⟨⟨true,159⟩,⟨true,12⟩⟩], [
        ⟨⟨false,3993583253014⟩,⟨false,3994770119955⟩⟩,
        ⟨⟨true,401753474011⟩,⟨true,401427863621⟩⟩,
        ⟨⟨false,40955460861⟩,⟨false,41009684370⟩⟩, ⟨⟨true,4243631234⟩,⟨true,4235850684⟩⟩,
        ⟨⟨false,443540384⟩,⟨false,444583275⟩⟩, ⟨⟨true,47095156⟩,⟨true,46960363⟩⟩,
        ⟨⟨false,5021112⟩,⟨false,5038225⟩⟩, ⟨⟨true,543737⟩,⟨true,541522⟩⟩,
        ⟨⟨false,58801⟩,⟨false,59183⟩⟩, ⟨⟨true,6546⟩,⟨true,6366⟩⟩,
        ⟨⟨false,633⟩,⟨false,789⟩⟩, ⟨⟨true,159⟩,⟨true,12⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4667485865531⟩,⟨false,4668816657592⟩⟩, [
        ⟨⟨false,4645466459068⟩,⟨false,4646810560519⟩⟩,
        ⟨⟨true,445596344057⟩,⟨true,445226252318⟩⟩,
        ⟨⟨false,43881363547⟩,⟨false,43940964922⟩⟩, ⟨⟨true,4437271198⟩,⟨true,4428963385⟩⟩,
        ⟨⟨false,455988754⟩,⟨false,457078224⟩⟩, ⟨⟨true,47865087⟩,⟨true,47726448⟩⟩,
        ⟨⟨false,5063789⟩,⟨false,5081234⟩⟩, ⟨⟨true,545598⟩,⟨true,543314⟩⟩,
        ⟨⟨false,58777⟩,⟨false,59208⟩⟩, ⟨⟨true,6553⟩,⟨true,6326⟩⟩,
        ⟨⟨false,616⟩,⟨false,812⟩⟩, ⟨⟨true,191⟩,⟨false,4⟩⟩], [
        ⟨⟨false,4667485865531⟩,⟨false,4668816657592⟩⟩,
        ⟨⟨true,447818838502⟩,⟨true,447448845203⟩⟩,
        ⟨⟨false,44110207876⟩,⟨false,44169924412⟩⟩, ⟨⟨true,4461249760⟩,⟨true,4452916938⟩⟩,
        ⟨⟨false,458530388⟩,⟨false,459623875⟩⟩, ⟨⟨true,48138413⟩,⟨true,47999190⟩⟩,
        ⟨⟨false,5093338⟩,⟨false,5110855⟩⟩, ⟨⟨true,548831⟩,⟨true,546542⟩⟩,
        ⟨⟨false,59128⟩,⟨false,59562⟩⟩, ⟨⟨true,6595⟩,⟨true,6367⟩⟩,
        ⟨⟨false,617⟩,⟨false,821⟩⟩, ⟨⟨true,191⟩,⟨false,4⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5148294786118⟩,⟨false,5149710089853⟩⟩, [
        ⟨⟨false,5125580430757⟩,⟨false,5127010038867⟩⟩,
        ⟨⟨true,471345177146⟩,⟨true,470945885411⟩⟩,
        ⟨⟨false,45267760289⟩,⟨false,45330318110⟩⟩, ⟨⟨true,4512695521⟩,⟨true,4504149363⟩⟩,
        ⟨⟨false,460090036⟩,⟨false,461196963⟩⟩, ⟨⟨true,48091285⟩,⟨true,47951409⟩⟩,
        ⟨⟨false,5076179⟩,⟨false,5093739⟩⟩, ⟨⟨true,546315⟩,⟨true,543977⟩⟩,
        ⟨⟨false,58791⟩,⟨false,59270⟩⟩, ⟨⟨true,6585⟩,⟨true,6310⟩⟩,
        ⟨⟨false,600⟩,⟨false,844⟩⟩, ⟨⟨true,223⟩,⟨false,20⟩⟩], [
        ⟨⟨false,5148294786118⟩,⟨false,5149710089853⟩⟩,
        ⟨⟨true,473605345124⟩,⟨true,473206166268⟩⟩,
        ⟨⟨false,45498660453⟩,⟨false,45561334882⟩⟩, ⟨⟨true,4536787061⟩,⟨true,4528215689⟩⟩,
        ⟨⟨false,462637894⟩,⟨false,463748847⟩⟩, ⟨⟨true,48364960⟩,⟨true,48224497⟩⟩,
        ⟨⟨false,5105747⟩,⟨false,5123381⟩⟩, ⟨⟨true,549548⟩,⟨true,547207⟩⟩,
        ⟨⟨false,59142⟩,⟨false,59625⟩⟩, ⟨⟨true,6627⟩,⟨true,6351⟩⟩,
        ⟨⟨false,601⟩,⟨false,853⟩⟩, ⟨⟨true,223⟩,⟨false,20⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5488504694726⟩,⟨false,5489966953050⟩⟩, [
        ⟨⟨false,5465530875595⟩,⟨false,5467007966280⟩⟩,
        ⟨⟨true,484548553014⟩,⟨true,484129985148⟩⟩,
        ⟨⟨false,45785215241⟩,⟨false,45849248998⟩⟩, ⟨⟨true,4533325481⟩,⟨true,4524690760⟩⟩,
        ⟨⟨false,460914203⟩,⟨false,462025977⟩⟩, ⟨⟨true,48124947⟩,⟨true,47984794⟩⟩,
        ⟨⟨false,5077523⟩,⟨false,5095140⟩⟩, ⟨⟨true,546395⟩,⟨true,544008⟩⟩,
        ⟨⟨false,58775⟩,⟨false,59302⟩⟩, ⟨⟨true,6617⟩,⟨true,6294⟩⟩,
        ⟨⟨false,584⟩,⟨false,876⟩⟩, ⟨⟨true,255⟩,⟨false,36⟩⟩], [
        ⟨⟨false,5488504694726⟩,⟨false,5489966953050⟩⟩,
        ⟨⟨true,486819015211⟩,⟨true,486400565821⟩⟩,
        ⟨⟨false,46016528663⟩,⟨false,46080679445⟩⟩, ⟨⟨true,4557433813⟩,⟨true,4548773830⟩⟩,
        ⟨⟨false,463462746⟩,⟨false,464578546⟩⟩, ⟨⟨true,48398650⟩,⟨true,48257907⟩⟩,
        ⟨⟨false,5107092⟩,⟨false,5124783⟩⟩, ⟨⟨true,549628⟩,⟨true,547238⟩⟩,
        ⟨⟨false,59126⟩,⟨false,59657⟩⟩, ⟨⟨true,6659⟩,⟨true,6335⟩⟩,
        ⟨⟨false,585⟩,⟨false,885⟩⟩, ⟨⟨true,255⟩,⟨false,36⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5727242097091⟩,⟨false,5728728303147⟩⟩, [
        ⟨⟨false,5704197497013⟩,⟨false,5705698765190⟩⟩,
        ⟨⟨true,490271994956⟩,⟨true,489840607634⟩⟩,
        ⟨⟨false,45926205768⟩,⟨false,45990875986⟩⟩, ⟨⟨true,4536929575⟩,⟨true,4528270095⟩⟩,
        ⟨⟨false,461007275⟩,⟨false,462119962⟩⟩, ⟨⟨true,48127467⟩,⟨true,47987244⟩⟩,
        ⟨⟨false,5077566⟩,⟨false,5095231⟩⟩, ⟨⟨true,546427⟩,⟨true,543992⟩⟩,
        ⟨⟨false,58759⟩,⟨false,59334⟩⟩, ⟨⟨true,6649⟩,⟨true,6278⟩⟩,
        ⟨⟨false,568⟩,⟨false,908⟩⟩, ⟨⟨true,287⟩,⟨false,52⟩⟩], [
        ⟨⟨false,5727242097091⟩,⟨false,5728728303147⟩⟩,
        ⟨⟨true,492544252691⟩,⟨true,492112985093⟩⟩,
        ⟨⟨false,46157565916⟩,⟨false,46222353248⟩⟩, ⟨⟨true,4561039151⟩,⟨true,4552354406⟩⟩,
        ⟨⟨false,463555850⟩,⟨false,464672564⟩⟩, ⟨⟨true,48401172⟩,⟨true,48260357⟩⟩,
        ⟨⟨false,5107135⟩,⟨false,5124874⟩⟩, ⟨⟨true,549660⟩,⟨true,547222⟩⟩,
        ⟨⟨false,59110⟩,⟨false,59689⟩⟩, ⟨⟨true,6691⟩,⟨true,6319⟩⟩,
        ⟨⟨false,569⟩,⟨false,917⟩⟩, ⟨⟨true,287⟩,⟨false,52⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,5893389299663⟩,⟨false,5894885914841⟩⟩, [
        ⟨⟨false,5870336363840⟩,⟨false,5871848095309⟩⟩,
        ⟨⟨true,491776636012⟩,⟨true,491336633608⟩⟩,
        ⟨⟨false,45942732412⟩,⟨false,46007582707⟩⟩, ⟨⟨true,4537134999⟩,⟨true,4528472198⟩⟩,
        ⟨⟨false,461009876⟩,⟨false,462122658⟩⟩, ⟨⟨true,48127530⟩,⟨true,47987259⟩⟩,
        ⟨⟨false,5077550⟩,⟨false,5095263⟩⟩, ⟨⟨true,546459⟩,⟨true,543976⟩⟩,
        ⟨⟨false,58743⟩,⟨false,59366⟩⟩, ⟨⟨true,6681⟩,⟨true,6262⟩⟩,
        ⟨⟨false,552⟩,⟨false,940⟩⟩, ⟨⟨true,319⟩,⟨false,68⟩⟩], [
        ⟨⟨false,5893389299663⟩,⟨false,5894885914841⟩⟩,
        ⟨⟨true,494048995637⟩,⟨true,493609112950⟩⟩,
        ⟨⟨false,46174093878⟩,⟨false,46239061296⟩⟩, ⟨⟨true,4561244594⟩,⟨true,4552556528⟩⟩,
        ⟨⟨false,463558451⟩,⟨false,464675260⟩⟩, ⟨⟨true,48401235⟩,⟨true,48260372⟩⟩,
        ⟨⟨false,5107119⟩,⟨false,5124906⟩⟩, ⟨⟨true,549692⟩,⟨true,547206⟩⟩,
        ⟨⟨false,59094⟩,⟨false,59721⟩⟩, ⟨⟨true,6723⟩,⟨true,6303⟩⟩,
        ⟨⟨false,553⟩,⟨false,949⟩⟩, ⟨⟨true,319⟩,⟨false,68⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,6008061085900⟩,⟨false,6009564843303⟩⟩, [
        ⟨⟨false,5985005032414⟩,⟨false,5986523933482⟩⟩,
        ⟨⟨true,491096245106⟩,⟨true,490650366889⟩⟩,
        ⟨⟨false,45948900623⟩,⟨false,46013830088⟩⟩, ⟨⟨true,4537071936⟩,⟨true,4528407929⟩⟩,
        ⟨⟨false,461010547⟩,⟨false,462123393⟩⟩, ⟨⟨true,48127543⟩,⟨true,47987224⟩⟩,
        ⟨⟨false,5077534⟩,⟨false,5095295⟩⟩, ⟨⟨true,546476⟩,⟨true,543945⟩⟩,
        ⟨⟨false,58727⟩,⟨false,59398⟩⟩, ⟨⟨true,6698⟩,⟨true,6231⟩⟩,
        ⟨⟨false,536⟩,⟨false,972⟩⟩, ⟨⟨true,336⟩,⟨false,99⟩⟩], [
        ⟨⟨false,6008061085900⟩,⟨false,6009564843303⟩⟩,
        ⟨⟨true,493368572761⟩,⟨true,492922814538⟩⟩,
        ⟨⟨false,46180262440⟩,⟨false,46245309029⟩⟩, ⟨⟨true,4561181525⟩,⟨true,4552492255⟩⟩,
        ⟨⟨false,463559122⟩,⟨false,464675995⟩⟩, ⟨⟨true,48401248⟩,⟨true,48260337⟩⟩,
        ⟨⟨false,5107103⟩,⟨false,5124938⟩⟩, ⟨⟨true,549709⟩,⟨true,547175⟩⟩,
        ⟨⟨false,59078⟩,⟨false,59753⟩⟩, ⟨⟨true,6740⟩,⟨true,6272⟩⟩,
        ⟨⟨false,537⟩,⟨false,981⟩⟩, ⟨⟨true,336⟩,⟨false,99⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6086550303274⟩,⟨false,6088062244281⟩⟩, [
        ⟨⟨false,6063476143997⟩,⟨false,6065003306178⟩⟩,
        ⟨⟨true,489449167923⟩,⟨true,488999216804⟩⟩,
        ⟨⟨false,45984948737⟩,⟨false,46050040460⟩⟩, ⟨⟨true,4536252722⟩,⟨true,4527583042⟩⟩,
        ⟨⟨false,461029778⟩,⟨false,462142830⟩⟩, ⟨⟨true,48127101⟩,⟨true,47986731⟩⟩,
        ⟨⟨false,5077524⟩,⟨false,5095333⟩⟩, ⟨⟨true,546492⟩,⟨true,543913⟩⟩,
        ⟨⟨false,58711⟩,⟨false,59430⟩⟩, ⟨⟨true,6714⟩,⟨true,6199⟩⟩,
        ⟨⟨false,520⟩,⟨false,1004⟩⟩, ⟨⟨true,352⟩,⟨false,131⟩⟩], [
        ⟨⟨false,6086550303274⟩,⟨false,6088062244281⟩⟩,
        ⟨⟨true,491721083975⟩,⟨true,491271253890⟩⟩,
        ⟨⟨false,46216320222⟩,⟨false,46281529068⟩⟩, ⟨⟨true,4560362075⟩,⟨true,4551667134⟩⟩,
        ⟨⟨false,463578357⟩,⟨false,464695438⟩⟩, ⟨⟨true,48400806⟩,⟨true,48259844⟩⟩,
        ⟨⟨false,5107093⟩,⟨false,5124976⟩⟩, ⟨⟨true,549725⟩,⟨true,547143⟩⟩,
        ⟨⟨false,59062⟩,⟨false,59785⟩⟩, ⟨⟨true,6756⟩,⟨true,6240⟩⟩,
        ⟨⟨false,521⟩,⟨false,1013⟩⟩, ⟨⟨true,352⟩,⟨false,131⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6139830083385⟩,⟨false,6141349832794⟩⟩, [
        ⟨⟨false,6116720597088⟩,⟨false,6118255658180⟩⟩,
        ⟨⟨true,487526441997⟩,⟨true,487073629897⟩⟩,
        ⟨⟨false,46055389832⟩,⟨false,46120677029⟩⟩, ⟨⟨true,4533635605⟩,⟨true,4524955263⟩⟩,
        ⟨⟨false,461128299⟩,⟨false,462241939⟩⟩, ⟨⟨true,48123366⟩,⟨true,47982923⟩⟩,
        ⟨⟨false,5077645⟩,⟨false,5095502⟩⟩, ⟨⟨true,546508⟩,⟨true,543881⟩⟩,
        ⟨⟨false,58695⟩,⟨false,59462⟩⟩, ⟨⟨true,6730⟩,⟨true,6167⟩⟩,
        ⟨⟨false,504⟩,⟨false,1036⟩⟩, ⟨⟨true,368⟩,⟨false,163⟩⟩], [
        ⟨⟨false,6139830083385⟩,⟨false,6141349832794⟩⟩,
        ⟨⟨true,489797045526⟩,⟨true,489344356118⟩⟩,
        ⟨⟨false,46286810748⟩,⟨false,46352215058⟩⟩, ⟨⟨true,4557743073⟩,⟨true,4549037469⟩⟩,
        ⟨⟨false,463676953⟩,⟨false,464794617⟩⟩, ⟨⟨true,48397069⟩,⟨true,48256036⟩⟩,
        ⟨⟨false,5107214⟩,⟨false,5125145⟩⟩, ⟨⟨true,549741⟩,⟨true,547111⟩⟩,
        ⟨⟨false,59046⟩,⟨false,59817⟩⟩, ⟨⟨true,6772⟩,⟨true,6208⟩⟩,
        ⟨⟨false,505⟩,⟨false,1045⟩⟩, ⟨⟨true,368⟩,⟨false,163⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6175698635991⟩,⟨false,6177225170152⟩⟩, [
        ⟨⟨false,6152541554620⟩,⟨false,6154083484287⟩⟩,
        ⟨⟨true,485688900407⟩,⟨true,485234055530⟩⟩,
        ⟨⟨false,46150333876⟩,⟨false,46215815878⟩⟩, ⟨⟨true,4528694576⟩,⟨true,4519999699⟩⟩,
        ⟨⟨false,461387231⟩,⟨false,462501904⟩⟩, ⟨⟨true,48109727⟩,⟨true,47969172⟩⟩,
        ⟨⟨false,5078346⟩,⟨false,5096257⟩⟩, ⟨⟨true,546493⟩,⟨true,543818⟩⟩,
        ⟨⟨false,58679⟩,⟨false,59494⟩⟩, ⟨⟨true,6746⟩,⟨true,6135⟩⟩,
        ⟨⟨false,488⟩,⟨false,1068⟩⟩, ⟨⟨true,384⟩,⟨false,195⟩⟩], [
        ⟨⟨false,6175698635991⟩,⟨false,6177225170152⟩⟩,
        ⟨⟨true,487957027116⟩,⟨true,487502306853⟩⟩,
        ⟨⟨false,46381884601⟩,⟨false,46447483727⟩⟩, ⟨⟨true,4552795193⟩,⟨true,4544075048⟩⟩,
        ⟨⟨false,463936246⟩,⟨false,465054945⟩⟩, ⟨⟨true,48383408⟩,⟨true,48242264⟩⟩,
        ⟨⟨false,5107915⟩,⟨false,5125901⟩⟩, ⟨⟨true,549726⟩,⟨true,547048⟩⟩,
        ⟨⟨false,59030⟩,⟨false,59849⟩⟩, ⟨⟨true,6788⟩,⟨true,6176⟩⟩,
        ⟨⟨false,489⟩,⟨false,1077⟩⟩, ⟨⟨true,384⟩,⟨false,195⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6199646362108⟩,⟨false,6201178453776⟩⟩, [
        ⟨⟨false,6176436002583⟩,⟨false,6177983558512⟩⟩,
        ⟨⟨true,484098752118⟩,⟨true,483642450470⟩⟩,
        ⟨⟨false,46256612637⟩,⟨false,46322271231⟩⟩, ⟨⟨true,4521560491⟩,⟨true,4512848682⟩⟩,
        ⟨⟨false,461868156⟩,⟨false,462984340⟩⟩, ⟨⟨true,48077191⟩,⟨true,47936465⟩⟩,
        ⟨⟨false,5080535⟩,⟨false,5098505⟩⟩, ⟨⟨true,546366⟩,⟨true,543643⟩⟩,
        ⟨⟨false,58665⟩,⟨false,59528⟩⟩, ⟨⟨true,6762⟩,⟨true,6103⟩⟩,
        ⟨⟨false,472⟩,⟨false,1100⟩⟩, ⟨⟨true,400⟩,⟨false,227⟩⟩], [
        ⟨⟨false,6199646362108⟩,⟨false,6201178453776⟩⟩,
        ⟨⟨true,486363302564⟩,⟨true,485907127346⟩⟩,
        ⟨⟨false,46488404461⟩,⟨false,46554180218⟩⟩, ⟨⟨true,4545644786⟩,⟨true,4536907692⟩⟩,
        ⟨⟨false,464418283⟩,⟨false,465538490⟩⟩, ⟨⟨true,48350796⟩,⟨true,48209480⟩⟩,
        ⟨⟨false,5110109⟩,⟨false,5128153⟩⟩, ⟨⟨true,549599⟩,⟨true,546872⟩⟩,
        ⟨⟨false,59016⟩,⟨false,59883⟩⟩, ⟨⟨true,6804⟩,⟨true,6144⟩⟩,
        ⟨⟨false,473⟩,⟨false,1109⟩⟩, ⟨⟨true,400⟩,⟨false,227⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6215503095151⟩,⟨false,6217039552038⟩⟩, [
        ⟨⟨false,6192239476098⟩,⟨false,6193791449078⟩⟩,
        ⟨⟨true,482805032459⟩,⟨true,482347672274⟩⟩,
        ⟨⟨false,46362823180⟩,⟨false,46428633242⟩⟩, ⟨⟨true,4512815653⟩,⟨true,4504086175⟩⟩,
        ⟨⟨false,462590232⟩,⟨false,463708310⟩⟩, ⟨⟨true,48017420⟩,⟨true,47876457⟩⟩,
        ⟨⟨false,5085477⟩,⟨false,5103513⟩⟩, ⟨⟨true,545977⟩,⟨true,543203⟩⟩,
        ⟨⟨false,58676⟩,⟨false,59587⟩⟩, ⟨⟨true,6778⟩,⟨true,6071⟩⟩,
        ⟨⟨false,456⟩,⟨false,1132⟩⟩, ⟨⟨true,416⟩,⟨false,259⟩⟩], [
        ⟨⟨false,6215503095151⟩,⟨false,6217039552038⟩⟩,
        ⟨⟨true,485065197742⟩,⟨true,484607965654⟩⟩,
        ⟨⟨false,46594977095⟩,⟨false,46660904407⟩⟩, ⟨⟨true,4536869958⟩,⟨true,4528115177⟩⟩,
        ⟨⟨false,465142846⟩,⟨false,466264954⟩⟩, ⟨⟨true,48290816⟩,⟨true,48149264⟩⟩,
        ⟨⟨false,5115069⟩,⟨false,5133179⟩⟩, ⟨⟨true,549207⟩,⟨true,546431⟩⟩,
        ⟨⟨false,59027⟩,⟨false,59942⟩⟩, ⟨⟨true,6820⟩,⟨true,6112⟩⟩,
        ⟨⟨false,457⟩,⟨false,1141⟩⟩, ⟨⟨true,416⟩,⟨false,259⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6225915766164⟩,⟨false,6227455542884⟩⟩, [
        ⟨⟨false,6202602884459⟩,⟨false,6204158213721⟩⟩,
        ⟨⟨true,481797303261⟩,⟨true,481339159713⟩⟩,
        ⟨⟨false,46461014260⟩,⟨false,46526949597⟩⟩, ⟨⟨true,4503228378⟩,⟨true,4494481788⟩⟩,
        ⟨⟨false,463528256⟩,⟨false,464648486⟩⟩, ⟨⟨true,47925475⟩,⟨true,47784212⟩⟩,
        ⟨⟨false,5094488⟩,⟨false,5112602⟩⟩, ⟨⟨true,545109⟩,⟨true,542286⟩⟩,
        ⟨⟨false,58739⟩,⟨false,59699⟩⟩, ⟨⟨true,6794⟩,⟨true,6039⟩⟩,
        ⟨⟨false,440⟩,⟨false,1164⟩⟩, ⟨⟨true,432⟩,⟨false,291⟩⟩], [
        ⟨⟨false,6225915766164⟩,⟨false,6227455542884⟩⟩,
        ⟨⟨true,484052658486⟩,⟨true,483594644265⟩⟩,
        ⟨⟨false,46693638791⟩,⟨false,46759691514⟩⟩, ⟨⟨true,4527236542⟩,⟨true,4518464613⟩⟩,
        ⟨⟨false,466085405⟩,⟨false,467209670⟩⟩, ⟨⟨true,48198426⟩,⟨true,48056574⟩⟩,
        ⟨⟨false,5124122⟩,⟨false,5142313⟩⟩, ⟨⟨true,548336⟩,⟨true,545510⟩⟩,
        ⟨⟨false,59090⟩,⟨false,60055⟩⟩, ⟨⟨true,6836⟩,⟨true,6080⟩⟩,
        ⟨⟨false,441⟩,⟨false,1173⟩⟩, ⟨⟨true,432⟩,⟨false,291⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6232697013416⟩,⟨false,6234239249502⟩⟩, [
        ⟨⟨false,6209341116497⟩,⟨false,6210898929087⟩⟩,
        ⟨⟨true,481038058690⟩,⟨true,480579337867⟩⟩,
        ⟨⟨false,46546695400⟩,⟨false,46612731552⟩⟩, ⟨⟨true,4493544344⟩,⟨true,4484782037⟩⟩,
        ⟨⟨false,464624473⟩,⟨false,465746995⟩⟩, ⟨⟨true,47801211⟩,⟨true,47659596⟩⟩,
        ⟨⟨false,5108577⟩,⟨false,5126780⟩⟩, ⟨⟨true,543530⟩,⟨true,540652⟩⟩,
        ⟨⟨false,58899⟩,⟨false,59908⟩⟩, ⟨⟨true,6797⟩,⟨true,5994⟩⟩,
        ⟨⟨false,424⟩,⟨false,1196⟩⟩, ⟨⟨true,448⟩,⟨false,323⟩⟩], [
        ⟨⟨false,6232697013416⟩,⟨false,6234239249502⟩⟩,
        ⟨⟨true,483288552033⟩,⟨true,482829961238⟩⟩,
        ⟨⟨false,46779870292⟩,⟨false,46846024014⟩⟩, ⟨⟨true,4517490109⟩,⟨true,4508702417⟩⟩,
        ⟨⟨false,467188707⟩,⟨false,468315272⟩⟩, ⟨⟨true,48073355⟩,⟨true,47931149⟩⟩,
        ⟨⟨false,5138302⟩,⟨false,5156580⟩⟩, ⟨⟨true,546743⟩,⟨true,543865⟩⟩,
        ⟨⟨false,59251⟩,⟨false,60265⟩⟩, ⟨⟨true,6839⟩,⟨true,6035⟩⟩,
        ⟨⟨false,425⟩,⟨false,1205⟩⟩, ⟨⟨true,448⟩,⟨false,323⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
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
    ⟨true, ⟨⟨false,5695783232636⟩,⟨false,5702664655086⟩⟩, [
        ⟨⟨false,5659391953717⟩,⟨false,5666280611710⟩⟩,
        ⟨⟨true,641139045866⟩,⟨true,639853653603⟩⟩,
        ⟨⟨false,72439503459⟩,⟨false,72643138864⟩⟩, ⟨⟨true,8241748845⟩,⟨true,8211988477⟩⟩,
        ⟨⟨false,932164448⟩,⟨false,936310468⟩⟩, ⟨⟨true,106509586⟩,⟨true,105949888⟩⟩,
        ⟨⟨false,12057671⟩,⟨false,12131603⟩⟩, ⟨⟨true,1383578⟩,⟨true,1373941⟩⟩,
        ⟨⟨false,156735⟩,⟨false,158002⟩⟩, ⟨⟨true,18081⟩,⟨true,17889⟩⟩,
        ⟨⟨false,2024⟩,⟨false,2093⟩⟩, ⟨⟨true,263⟩,⟨true,208⟩⟩], [
        ⟨⟨false,5695783232636⟩,⟨false,5702664655086⟩⟩,
        ⟨⟨true,645267044950⟩,⟨true,643979126363⟩⟩,
        ⟨⟨false,72907800582⟩,⟨false,73112107561⟩⟩, ⟨⟨true,8295096615⟩,⟨true,8265215612⟩⟩,
        ⟨⟨false,938222042⟩,⟨false,942386899⟩⟩, ⟨⟨true,107202582⟩,⟨true,106640155⟩⟩,
        ⟨⟨false,12136426⟩,⟨false,12210733⟩⟩, ⟨⟨true,1392622⟩,⟨true,1382939⟩⟩,
        ⟨⟨false,157763⟩,⟨false,159040⟩⟩, ⟨⟨true,18199⟩,⟨true,18005⟩⟩,
        ⟨⟨false,2038⟩,⟨false,2107⟩⟩, ⟨⟨true,265⟩,⟨true,212⟩⟩, ⟨⟨false,0⟩,⟨false,55⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,9271115586713⟩,⟨false,9281785716347⟩⟩, [
        ⟨⟨false,9217352910615⟩,⟨false,9228038315410⟩⟩,
        ⟨⟨true,992371828065⟩,⟨true,990409067076⟩⟩,
        ⟨⟨false,107040596993⟩,⟨false,107341500080⟩⟩,
        ⟨⟨true,11675718997⟩,⟨true,11633286762⟩⟩, ⟨⟨false,1271046735⟩,⟨false,1276755213⟩⟩,
        ⟨⟨true,140319733⟩,⟨true,139574012⟩⟩, ⟨⟨false,15399482⟩,⟨false,15495057⟩⟩,
        ⟨⟨true,1718748⟩,⟨true,1706607⟩⟩, ⟨⟨false,189889⟩,⟨false,191471⟩⟩,
        ⟨⟨true,21447⟩,⟨true,21179⟩⟩, ⟨⟨false,2328⟩,⟨false,2455⟩⟩, ⟨⟨true,323⟩,⟨true,215⟩⟩], [
        ⟨⟨false,9271115586713⟩,⟨false,9281785716347⟩⟩,
        ⟨⟨true,998218231241⟩,⟨true,996252208083⟩⟩,
        ⟨⟨false,107679031870⟩,⟨false,107980833358⟩⟩,
        ⟨⟨true,11745986100⟩,⟨true,11703395214⟩⟩, ⟨⟨false,1278782143⟩,⟨false,1284514792⟩⟩,
        ⟨⟨true,141180448⟩,⟨true,140431307⟩⟩, ⟨⟨false,15494891⟩,⟨false,15590928⟩⟩,
        ⟨⟨true,1729463⟩,⟨true,1717269⟩⟩, ⟨⟨false,191087⟩,⟨false,192677⟩⟩,
        ⟨⟨true,21583⟩,⟨true,21310⟩⟩, ⟨⟨false,2343⟩,⟨false,2469⟩⟩, ⟨⟨true,325⟩,⟨true,219⟩⟩,
        ⟨⟨true,16⟩,⟨false,87⟩⟩, ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,11495187004142⟩,⟨false,11507883873069⟩⟩, [
        ⟨⟨false,11433575122687⟩,⟨false,11446293309456⟩⟩,
        ⟨⟨true,1178678162012⟩,⟨true,1176365094160⟩⟩,
        ⟨⟨false,122682566438⟩,⟨false,123028342414⟩⟩,
        ⟨⟨true,12999810416⟩,⟨true,12952270699⟩⟩, ⟨⟨false,1382536343⟩,⟨false,1388790543⟩⟩,
        ⟨⟨true,149821949⟩,⟨true,149020116⟩⟩, ⟨⟨false,16201646⟩,⟨false,16302866⟩⟩,
        ⟨⟨true,1787593⟩,⟨true,1774866⟩⟩, ⟨⟨false,195691⟩,⟨false,197370⟩⟩,
        ⟨⟨true,21974⟩,⟨true,21651⟩⟩, ⟨⟨false,2345⟩,⟨false,2523⟩⟩, ⟨⟨true,355⟩,⟨true,199⟩⟩], [
        ⟨⟨false,11495187004142⟩,⟨false,11507883873069⟩⟩,
        ⟨⟨true,1185186595794⟩,⟨true,1182870111530⟩⟩,
        ⟨⟨false,123376948077⟩,⟨false,123723692620⟩⟩,
        ⟨⟨true,13074828599⟩,⟨true,13027119358⟩⟩, ⟨⟨false,1390674296⟩,⟨false,1396954022⟩⟩,
        ⟨⟨true,150717074⟩,⟨true,149911679⟩⟩, ⟨⟨false,16299978⟩,⟨false,16401678⟩⟩,
        ⟨⟨true,1798559⟩,⟨true,1785776⟩⟩, ⟨⟨false,196910⟩,⟨false,198599⟩⟩,
        ⟨⟨true,22113⟩,⟨true,21785⟩⟩, ⟨⟨false,2361⟩,⟨false,2537⟩⟩, ⟨⟨true,357⟩,⟨true,203⟩⟩,
        ⟨⟨true,32⟩,⟨false,119⟩⟩, ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,12866227811221⟩,⟨false,12879970708639⟩⟩, [
        ⟨⟨false,12801318075754⟩,⟨false,12815086091894⟩⟩,
        ⟨⟨true,1273503935939⟩,⟨true,1271012522439⟩⟩,
        ⟨⟨false,129256485744⟩,⟨false,129622161128⟩⟩,
        ⟨⟨true,13459997939⟩,⟨true,13410535316⟩⟩, ⟨⟨false,1414594898⟩,⟨false,1421021981⟩⟩,
        ⟨⟨true,152087264⟩,⟨true,151270513⟩⟩, ⟨⟨false,16360126⟩,⟨false,16462627⟩⟩,
        ⟨⟨true,1798911⟩,⟨true,1786046⟩⟩, ⟨⟨false,196460⟩,⟨false,198196⟩⟩,
        ⟨⟨true,22055⟩,⟨true,21684⟩⟩, ⟨⟨false,2329⟩,⟨false,2555⟩⟩, ⟨⟨true,387⟩,⟨true,183⟩⟩], [
        ⟨⟨false,12866227811221⟩,⟨false,12879970708639⟩⟩,
        ⟨⟨true,1280242266872⟩,⟨true,1277747432832⟩⟩,
        ⟨⟨false,129966949985⟩,⟨false,130333613454⟩⟩,
        ⟨⟨true,13536147831⟩,⟨true,13486512929⟩⟩, ⟨⟨false,1422812365⟩,⟨false,1429265265⟩⟩,
        ⟨⟨true,152988035⟩,⟨true,152167694⟩⟩, ⟨⟨false,16458857⟩,⟨false,16561840⟩⟩,
        ⟨⟨true,1809907⟩,⟨true,1796987⟩⟩, ⟨⟨false,197681⟩,⟨false,199428⟩⟩,
        ⟨⟨true,22195⟩,⟨true,21818⟩⟩, ⟨⟨false,2345⟩,⟨false,2569⟩⟩, ⟨⟨true,389⟩,⟨true,187⟩⟩,
        ⟨⟨true,48⟩,⟨false,151⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,13703798314946⟩,⟨false,13718056059509⟩⟩, [
        ⟨⟨false,13637639198089⟩,⟨false,13651924133891⟩⟩,
        ⟨⟨true,1319094662162⟩,⟨true,1316513699968⟩⟩,
        ⟨⟨false,131747091498⟩,⟨false,132121128812⟩⟩,
        ⟨⟨true,13597785704⟩,⟨true,13547666667⟩⟩, ⟨⟨false,1422188015⟩,⟨false,1428662630⟩⟩,
        ⟨⟨true,152513281⟩,⟨true,151693212⟩⟩, ⟨⟨false,16383764⟩,⟨false,16486518⟩⟩,
        ⟨⟨true,1800280⟩,⟨true,1787352⟩⟩, ⟨⟨false,196510⟩,⟨false,198296⟩⟩,
        ⟨⟨true,22087⟩,⟨true,21668⟩⟩, ⟨⟨false,2313⟩,⟨false,2587⟩⟩, ⟨⟨true,419⟩,⟨true,167⟩⟩], [
        ⟨⟨false,13703798314946⟩,⟨false,13718056059509⟩⟩,
        ⟨⟨true,1325901768156⟩,⟨true,1323317400701⟩⟩,
        ⟨⟨false,132461364752⟩,⟨false,132836394925⟩⟩,
        ⟨⟨true,13674148233⟩,⟨true,13623856331⟩⟩, ⟨⟨false,1430417346⟩,⟨false,1436917832⟩⟩,
        ⟨⟨true,153414725⟩,⟨true,152591060⟩⟩, ⟨⟨false,16482534⟩,⟨false,16585768⟩⟩,
        ⟨⟨true,1811277⟩,⟨true,1798295⟩⟩, ⟨⟨false,197731⟩,⟨false,199529⟩⟩,
        ⟨⟨true,22227⟩,⟨true,21802⟩⟩, ⟨⟨false,2329⟩,⟨false,2601⟩⟩, ⟨⟨true,421⟩,⟨true,171⟩⟩,
        ⟨⟨true,64⟩,⟨false,183⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,14210861065628⟩,⟨false,14225355361524⟩⟩, [
        ⟨⟨false,14144300076111⟩,⟨false,14158822535018⟩⟩,
        ⟨⟨true,1339166074383⟩,⟨true,1336540471745⟩⟩,
        ⟨⟨false,132547910086⟩,⟨false,132925194348⟩⟩,
        ⟨⟨true,13630353996⟩,⟨true,13580042423⟩⟩, ⟨⟨false,1423510396⟩,⟨false,1429995499⟩⟩,
        ⟨⟨true,152568368⟩,⟨true,151747722⟩⟩, ⟨⟨false,16386009⟩,⟨false,16488837⟩⟩,
        ⟨⟨true,1800401⟩,⟨true,1787423⟩⟩, ⟨⟨false,196494⟩,⟨false,198328⟩⟩,
        ⟨⟨true,22119⟩,⟨true,21652⟩⟩, ⟨⟨false,2297⟩,⟨false,2619⟩⟩, ⟨⟨true,451⟩,⟨true,151⟩⟩], [
        ⟨⟨false,14210861065628⟩,⟨false,14225355361524⟩⟩,
        ⟨⟨true,1345989419148⟩,⟨true,1343360419331⟩⟩,
        ⟨⟨false,133262846942⟩,⟨false,133641125049⟩⟩,
        ⟨⟨true,13706743982⟩,⟨true,13656259451⟩⟩, ⟨⟨false,1431740867⟩,⟨false,1438251846⟩⟩,
        ⟨⟨true,153469862⟩,⟨true,152645619⟩⟩, ⟨⟨false,16484784⟩,⟨false,16588089⟩⟩,
        ⟨⟨true,1811398⟩,⟨true,1798366⟩⟩, ⟨⟨false,197715⟩,⟨false,199561⟩⟩,
        ⟨⟨true,22259⟩,⟨true,21786⟩⟩, ⟨⟨false,2313⟩,⟨false,2633⟩⟩, ⟨⟨true,453⟩,⟨true,155⟩⟩,
        ⟨⟨true,80⟩,⟨false,215⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,14515069590359⟩,⟨false,14529660749460⟩⟩, [
        ⟨⟨false,14448413597132⟩,⟨false,14463033283135⟩⟩,
        ⟨⟨true,1346658062058⟩,⟨true,1344010100188⟩⟩,
        ⟨⟨false,132736974464⟩,⟨false,133115351519⟩⟩,
        ⟨⟨true,13635310936⟩,⟨true,13584956662⟩⟩, ⟨⟨false,1423641075⟩,⟨false,1430127738⟩⟩,
        ⟨⟨true,152571983⟩,⟨true,151751250⟩⟩, ⟨⟨false,16386083⟩,⟨false,16488960⟩⟩,
        ⟨⟨true,1800433⟩,⟨true,1787407⟩⟩, ⟨⟨false,196478⟩,⟨false,198360⟩⟩,
        ⟨⟨true,22151⟩,⟨true,21636⟩⟩, ⟨⟨false,2281⟩,⟨false,2651⟩⟩, ⟨⟨true,483⟩,⟨true,135⟩⟩], [
        ⟨⟨false,14515069590359⟩,⟨false,14529660749460⟩⟩,
        ⟨⟨true,1353483874088⟩,⟨true,1350832516960⟩⟩,
        ⟨⟨false,133451976984⟩,⟨false,133831348041⟩⟩,
        ⟨⟨true,13711702714⟩,⟨true,13661175469⟩⟩, ⟨⟨false,1431871594⟩,⟨false,1438384138⟩⟩,
        ⟨⟨true,153473478⟩,⟨true,152649147⟩⟩, ⟨⟨false,16484858⟩,⟨false,16588212⟩⟩,
        ⟨⟨true,1811430⟩,⟨true,1798350⟩⟩, ⟨⟨false,197699⟩,⟨false,199593⟩⟩,
        ⟨⟨true,22291⟩,⟨true,21770⟩⟩, ⟨⟨false,2297⟩,⟨false,2665⟩⟩, ⟨⟨true,485⟩,⟨true,139⟩⟩,
        ⟨⟨true,96⟩,⟨false,247⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,14695932864737⟩,⟨false,14710554840018⟩⟩, [
        ⟨⟨false,14629266908901⟩,⟨false,14643917485962⟩⟩,
        ⟨⟨true,1348389755563⟩,⟨true,1345730336510⟩⟩,
        ⟨⟨false,132756700750⟩,⟨false,133135324305⟩⟩,
        ⟨⟨true,13635564476⟩,⟨true,13585205555⟩⟩, ⟨⟨false,1423644375⟩,⟨false,1430131157⟩⟩,
        ⟨⟨true,152572057⟩,⟨true,151751276⟩⟩, ⟨⟨false,16386067⟩,⟨false,16488992⟩⟩,
        ⟨⟨true,1800465⟩,⟨true,1787391⟩⟩, ⟨⟨false,196462⟩,⟨false,198392⟩⟩,
        ⟨⟨true,22183⟩,⟨true,21620⟩⟩, ⟨⟨false,2265⟩,⟨false,2683⟩⟩, ⟨⟨true,515⟩,⟨true,119⟩⟩], [
        ⟨⟨false,14695932864737⟩,⟨false,14710554840018⟩⟩,
        ⟨⟨true,1355215693193⟩,⟨true,1352552878908⟩⟩,
        ⟨⟨false,133471704945⟩,⟨false,133851322514⟩⟩,
        ⟨⟨true,13711956280⟩,⟨true,13661424386⟩⟩, ⟨⟨false,1431874894⟩,⟨false,1438387558⟩⟩,
        ⟨⟨true,153473552⟩,⟨true,152649173⟩⟩, ⟨⟨false,16484842⟩,⟨false,16588244⟩⟩,
        ⟨⟨true,1811462⟩,⟨true,1798334⟩⟩, ⟨⟨false,197683⟩,⟨false,199625⟩⟩,
        ⟨⟨true,22323⟩,⟨true,21754⟩⟩, ⟨⟨false,2281⟩,⟨false,2697⟩⟩, ⟨⟨true,517⟩,⟨true,123⟩⟩,
        ⟨⟨true,112⟩,⟨false,279⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,14802486592148⟩,⟨false,14817125722293⟩⟩, [
        ⟨⟨false,14735817947755⟩,⟨false,14750485709537⟩⟩,
        ⟨⟨true,1347796904333⟩,⟨true,1345130944097⟩⟩,
        ⟨⟨false,132762007293⟩,⟨false,133140712026⟩⟩,
        ⟨⟨true,13635511002⟩,⟨true,13585150892⟩⟩, ⟨⟨false,1423644936⟩,⟨false,1430131779⟩⟩,
        ⟨⟨true,152572070⟩,⟨true,151751241⟩⟩, ⟨⟨false,16386051⟩,⟨false,16489024⟩⟩,
        ⟨⟨true,1800482⟩,⟨true,1787360⟩⟩, ⟨⟨false,196446⟩,⟨false,198424⟩⟩,
        ⟨⟨true,22200⟩,⟨true,21589⟩⟩, ⟨⟨false,2249⟩,⟨false,2715⟩⟩, ⟨⟨true,532⟩,⟨true,88⟩⟩], [
        ⟨⟨false,14802486592148⟩,⟨false,14817125722293⟩⟩,
        ⟨⟨true,1354622814802⟩,⟨true,1351953459587⟩⟩,
        ⟨⟨false,133477011783⟩,⟨false,133856710532⟩⟩,
        ⟨⟨true,13711902803⟩,⟨true,13661369719⟩⟩, ⟨⟨false,1431875455⟩,⟨false,1438388180⟩⟩,
        ⟨⟨true,153473565⟩,⟨true,152649138⟩⟩, ⟨⟨false,16484826⟩,⟨false,16588276⟩⟩,
        ⟨⟨true,1811479⟩,⟨true,1798303⟩⟩, ⟨⟨false,197667⟩,⟨false,199657⟩⟩,
        ⟨⟨true,22340⟩,⟨true,21723⟩⟩, ⟨⟨false,2265⟩,⟨false,2729⟩⟩, ⟨⟨true,534⟩,⟨true,92⟩⟩,
        ⟨⟨true,128⟩,⟨false,311⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,14864690797629⟩,⟨false,14879349817162⟩⟩, [
        ⟨⟨false,14798008044937⟩,⟨false,14812695772055⟩⟩,
        ⟨⟨true,1346504319444⟩,⟨true,1343834099000⟩⟩,
        ⟨⟨false,132790061278⟩,⟨false,133168931920⟩⟩,
        ⟨⟨true,13634877689⟩,⟨true,13584512033⟩⟩, ⟨⟨false,1423659720⟩,⟨false,1430146770⟩⟩,
        ⟨⟨true,152571737⟩,⟨true,151750856⟩⟩, ⟨⟨false,16386038⟩,⟨false,16489059⟩⟩,
        ⟨⟨true,1800498⟩,⟨true,1787328⟩⟩, ⟨⟨false,196430⟩,⟨false,198456⟩⟩,
        ⟨⟨true,22216⟩,⟨true,21557⟩⟩, ⟨⟨false,2233⟩,⟨false,2747⟩⟩, ⟨⟨true,548⟩,⟨true,56⟩⟩], [
        ⟨⟨false,14864690797629⟩,⟨false,14879349817162⟩⟩,
        ⟨⟨true,1353329911385⟩,⟨true,1350656296848⟩⟩,
        ⟨⟨false,133505073211⟩,⟨false,133884937871⟩⟩,
        ⟨⟨true,13711269312⟩,⟨true,13660730680⟩⟩, ⟨⟨false,1431890244⟩,⟨false,1438403175⟩⟩,
        ⟨⟨true,153473232⟩,⟨true,152648753⟩⟩, ⟨⟨false,16484813⟩,⟨false,16588311⟩⟩,
        ⟨⟨true,1811495⟩,⟨true,1798271⟩⟩, ⟨⟨false,197651⟩,⟨false,199689⟩⟩,
        ⟨⟨true,22356⟩,⟨true,21691⟩⟩, ⟨⟨false,2249⟩,⟨false,2761⟩⟩, ⟨⟨true,550⟩,⟨true,60⟩⟩,
        ⟨⟨true,144⟩,⟨false,343⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,14900677263114⟩,⟨false,14915353668364⟩⟩, [
        ⟨⟨false,14833970652072⟩,⟨false,14848675841217⟩⟩,
        ⟨⟨true,1345206482121⟩,⟨true,1342533368967⟩⟩,
        ⟨⟨false,132837589696⟩,⟨false,133216650953⟩⟩,
        ⟨⟨true,13633111843⟩,⟨true,13582736145⟩⟩, ⟨⟨false,1423726219⟩,⟨false,1430213803⟩⟩,
        ⟨⟨true,152569220⟩,⟨true,151748272⟩⟩, ⟨⟨false,16386113⟩,⟨false,16489183⟩⟩,
        ⟨⟨true,1800514⟩,⟨true,1787296⟩⟩, ⟨⟨false,196414⟩,⟨false,198488⟩⟩,
        ⟨⟨true,22232⟩,⟨true,21525⟩⟩, ⟨⟨false,2217⟩,⟨false,2779⟩⟩, ⟨⟨true,564⟩,⟨true,24⟩⟩], [
        ⟨⟨false,14900677263114⟩,⟨false,14915353668364⟩⟩,
        ⟨⟨true,1352031187719⟩,⟨true,1349354681663⟩⟩,
        ⟨⟨false,133552635020⟩,⟨false,133932690306⟩⟩,
        ⟨⟨true,13709502193⟩,⟨true,13658953511⟩⟩, ⟨⟨false,1431956795⟩,⟨false,1438470257⟩⟩,
        ⟨⟨true,153470714⟩,⟨true,152646166⟩⟩, ⟨⟨false,16484889⟩,⟨false,16588435⟩⟩,
        ⟨⟨true,1811511⟩,⟨true,1798239⟩⟩, ⟨⟨false,197635⟩,⟨false,199721⟩⟩,
        ⟨⟨true,22372⟩,⟨true,21659⟩⟩, ⟨⟨false,2233⟩,⟨false,2793⟩⟩, ⟨⟨true,566⟩,⟨true,28⟩⟩,
        ⟨⟨true,160⟩,⟨false,375⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,14921308581583⟩,⟨false,14935998420372⟩⟩, [
        ⟨⟨false,14854574381430⟩,⟨false,14869293062850⟩⟩,
        ⟨⟨true,1344145892196⟩,⟨true,1341470769798⟩⟩,
        ⟨⟨false,132892581651⟩,⟨false,133271822243⟩⟩,
        ⟨⟨true,13630239583⟩,⟨true,13579850746⟩⟩, ⟨⟨false,1423877304⟩,⟨false,1430365809⟩⟩,
        ⟨⟨true,152561238⟩,⟨true,151740187⟩⟩, ⟨⟨false,16386515⟩,⟨false,16489638⟩⟩,
        ⟨⟨true,1800515⟩,⟨true,1787249⟩⟩, ⟨⟨false,196398⟩,⟨false,198520⟩⟩,
        ⟨⟨true,22248⟩,⟨true,21493⟩⟩, ⟨⟨false,2201⟩,⟨false,2811⟩⟩, ⟨⟨true,580⟩,⟨false,8⟩⟩], [
        ⟨⟨false,14921308581583⟩,⟨false,14935998420372⟩⟩,
        ⟨⟨true,1350969156850⟩,⟨true,1348290642605⟩⟩,
        ⟨⟨false,133607702780⟩,⟨false,133987937441⟩⟩,
        ⟨⟨true,13706625917⟩,⟨true,13656064089⟩⟩, ⟨⟨false,1432108095⟩,⟨false,1438622477⟩⟩,
        ⟨⟨true,153462721⟩,⟨true,152638071⟩⟩, ⟨⟨false,16485291⟩,⟨false,16588890⟩⟩,
        ⟨⟨true,1811512⟩,⟨true,1798192⟩⟩, ⟨⟨false,197619⟩,⟨false,199753⟩⟩,
        ⟨⟨true,22388⟩,⟨true,21627⟩⟩, ⟨⟨false,2217⟩,⟨false,2825⟩⟩, ⟨⟨true,582⟩,⟨false,4⟩⟩,
        ⟨⟨true,176⟩,⟨false,407⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,14933030079506⟩,⟨false,14947729574023⟩⟩, [
        ⟨⟨false,14866269472185⟩,⟨false,14880997847619⟩⟩,
        ⟨⟨true,1343362976395⟩,⟨true,1340686425942⟩⟩,
        ⟨⟨false,132945220499⟩,⟨false,133324614628⟩⟩,
        ⟨⟨true,13626684926⟩,⟨true,13576281814⟩⟩, ⟨⟨false,1424118385⟩,⟨false,1430608143⟩⟩,
        ⟨⟨true,152544838⟩,⟨true,151723639⟩⟩, ⟨⟨false,16387614⟩,⟨false,16490794⟩⟩,
        ⟨⟨true,1800463⟩,⟨true,1787147⟩⟩, ⟨⟨false,196382⟩,⟨false,198552⟩⟩,
        ⟨⟨true,22264⟩,⟨true,21461⟩⟩, ⟨⟨false,2185⟩,⟨false,2843⟩⟩, ⟨⟨true,596⟩,⟨false,40⟩⟩], [
        ⟨⟨false,14933030079506⟩,⟨false,14947729574023⟩⟩,
        ⟨⟨true,1350184457744⟩,⟨true,1347504516143⟩⟩,
        ⟨⟨false,133660462577⟩,⟨false,134040850868⟩⟩,
        ⟨⟨true,13703063019⟩,⟨true,13652486905⟩⟩, ⟨⟨false,1432349738⟩,⟨false,1438865377⟩⟩,
        ⟨⟨true,153446284⟩,⟨true,152621487⟩⟩, ⟨⟨false,16486392⟩,⟨false,16590049⟩⟩,
        ⟨⟨true,1811460⟩,⟨true,1798089⟩⟩, ⟨⟨false,197603⟩,⟨false,199785⟩⟩,
        ⟨⟨true,22404⟩,⟨true,21595⟩⟩, ⟨⟨false,2201⟩,⟨false,2857⟩⟩, ⟨⟨true,598⟩,⟨false,36⟩⟩,
        ⟨⟨true,192⟩,⟨false,439⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,14939629527150⟩,⟨false,14954335627953⟩⟩, [
        ⟨⟨false,14872846396101⟩,⟨false,14887581399184⟩⟩,
        ⟨⟨true,1342820424808⟩,⟨true,1340142864300⟩⟩,
        ⟨⟨false,132990106887⟩,⟨false,133369624997⟩⟩,
        ⟨⟨true,13622960623⟩,⟨true,13572543672⟩⟩, ⟨⟨false,1424428290⟩,⟨false,1430919514⟩⟩,
        ⟨⟨true,152518997⟩,⟨true,151697607⟩⟩, ⟨⟨false,16389756⟩,⟨false,16492997⟩⟩,
        ⟨⟨true,1800305⟩,⟨true,1786939⟩⟩, ⟨⟨false,196373⟩,⟨false,198591⟩⟩,
        ⟨⟨true,22280⟩,⟨true,21429⟩⟩, ⟨⟨false,2169⟩,⟨false,2875⟩⟩, ⟨⟨true,612⟩,⟨false,72⟩⟩], [
        ⟨⟨false,14939629527150⟩,⟨false,14954335627953⟩⟩,
        ⟨⟨true,1349640037257⟩,⟨true,1346959085694⟩⟩,
        ⟨⟨false,133705504481⟩,⟨false,134086016901⟩⟩,
        ⟨⟨true,13699325739⟩,⟨true,13648735758⟩⟩, ⟨⟨false,1432660731⟩,⟨false,1439177838⟩⟩,
        ⟨⟨true,153420353⟩,⟨true,152595364⟩⟩, ⟨⟨false,16488541⟩,⟨false,16592259⟩⟩,
        ⟨⟨true,1811300⟩,⟨true,1797881⟩⟩, ⟨⟨false,197594⟩,⟨false,199824⟩⟩,
        ⟨⟨true,22420⟩,⟨true,21563⟩⟩, ⟨⟨false,2185⟩,⟨false,2889⟩⟩, ⟨⟨true,614⟩,⟨false,68⟩⟩,
        ⟨⟨true,208⟩,⟨false,471⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,14943311668016⟩,⟨false,14958022124613⟩⟩, [
        ⟨⟨false,14876510787695⟩,⟨false,14891250156285⟩⟩,
        ⟨⟨true,1342460864108⟩,⟨true,1339782601997⟩⟩,
        ⟨⟨false,133025461202⟩,⟨false,133405075780⟩⟩,
        ⟨⟨true,13619477215⟩,⟨true,13569047814⟩⟩, ⟨⟨false,1424772213⟩,⟨false,1431264977⟩⟩,
        ⟨⟨true,152484991⟩,⟨true,151663376⟩⟩, ⟨⟨false,16393106⟩,⟨false,16496414⟩⟩,
        ⟨⟨true,1799994⟩,⟨true,1786577⟩⟩, ⟨⟨false,196382⟩,⟨false,198648⟩⟩,
        ⟨⟨true,22296⟩,⟨true,21397⟩⟩, ⟨⟨false,2153⟩,⟨false,2907⟩⟩, ⟨⟨true,628⟩,⟨false,104⟩⟩], [
        ⟨⟨false,14943311668016⟩,⟨false,14958022124613⟩⟩,
        ⟨⟨true,1349278727683⟩,⟨true,1346597074094⟩⟩,
        ⟨⟨false,133741031476⟩,⟨false,134121640545⟩⟩,
        ⟨⟨true,13695825246⟩,⟨true,13645222782⟩⟩, ⟨⟨false,1433006346⟩,⟨false,1439525001⟩⟩,
        ⟨⟨true,153386178⟩,⟨true,152560963⟩⟩, ⟨⟨false,16491908⟩,⟨false,16595693⟩⟩,
        ⟨⟨true,1810987⟩,⟨true,1797517⟩⟩, ⟨⟨false,197603⟩,⟨false,199881⟩⟩,
        ⟨⟨true,22436⟩,⟨true,21531⟩⟩, ⟨⟨false,2169⟩,⟨false,2921⟩⟩, ⟨⟨true,630⟩,⟨false,100⟩⟩,
        ⟨⟨true,224⟩,⟨false,503⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,14945347591946⟩,⟨false,14960060836763⟩⟩, [
        ⟨⟨false,14878533523573⟩,⟨false,14893275683050⟩⟩,
        ⟨⟨true,1342230611648⟩,⟨true,1339551872370⟩⟩,
        ⟨⟨false,133051712127⟩,⟨false,133431399634⟩⟩,
        ⟨⟨true,13616479734⟩,⟨true,13566039767⟩⟩, ⟨⟨false,1425115002⟩,⟨false,1431609266⟩⟩,
        ⟨⟨true,152445748⟩,⟨true,151623889⟩⟩, ⟨⟨false,16397587⟩,⟨false,16500967⟩⟩,
        ⟨⟨true,1799501⟩,⟨true,1786032⟩⟩, ⟨⟨false,196418⟩,⟨false,198733⟩⟩,
        ⟨⟨true,22312⟩,⟨true,21365⟩⟩, ⟨⟨false,2137⟩,⟨false,2939⟩⟩, ⟨⟨true,644⟩,⟨false,136⟩⟩], [
        ⟨⟨false,14945347591946⟩,⟨false,14960060836763⟩⟩,
        ⟨⟨true,1349046969303⟩,⟨true,1346364837767⟩⟩,
        ⟨⟨false,133767454629⟩,⟨false,134148136843⟩⟩,
        ⟨⟨true,13692808037⟩,⟨true,13642194964⟩⟩, ⟨⟨false,1433351399⟩,⟨false,1439871561⟩⟩,
        ⟨⟨true,153346675⟩,⟨true,152521214⟩⟩, ⟨⟨false,16496419⟩,⟨false,16600277⟩⟩,
        ⟨⟨true,1810490⟩,⟨true,1796969⟩⟩, ⟨⟨false,197640⟩,⟨false,199966⟩⟩,
        ⟨⟨true,22452⟩,⟨true,21499⟩⟩, ⟨⟨false,2153⟩,⟨false,2953⟩⟩, ⟨⟨true,646⟩,⟨false,132⟩⟩,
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
        (hz : (⟨⟨true,814816652727⟩,⟨true,804999584622⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,814816652727⟩,⟨true,804999584622⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z14B1
