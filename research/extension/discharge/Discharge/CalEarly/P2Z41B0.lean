import Discharge.CalEarly.P2Z41D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z41B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P2Z41D

set_option maxHeartbeats 4000000
set_option maxRecDepth 12000
set_option Elab.async false

private def grid : List SN := [
    ⟨true,1099511627776⟩, ⟨true,1082331758592⟩, ⟨true,1065151889408⟩, ⟨true,1047972020224⟩,
    ⟨true,1030792151040⟩, ⟨true,1013612281856⟩, ⟨true,996432412672⟩, ⟨true,979252543488⟩,
    ⟨true,962072674304⟩, ⟨true,944892805120⟩, ⟨true,927712935936⟩, ⟨true,910533066752⟩,
    ⟨true,893353197568⟩, ⟨true,876173328384⟩, ⟨true,858993459200⟩, ⟨true,841813590016⟩,
    ⟨true,824633720832⟩, ⟨true,807453851648⟩, ⟨true,790273982464⟩, ⟨true,773094113280⟩,
    ⟨true,755914244096⟩, ⟨true,738734374912⟩, ⟨true,721554505728⟩, ⟨true,704374636544⟩,
    ⟨true,687194767360⟩, ⟨true,670014898176⟩, ⟨true,652835028992⟩, ⟨true,635655159808⟩,
    ⟨true,618475290624⟩, ⟨true,601295421440⟩, ⟨true,584115552256⟩, ⟨true,566935683072⟩,
    ⟨true,549755813888⟩, ⟨true,532575944704⟩, ⟨true,515396075520⟩, ⟨true,498216206336⟩,
    ⟨true,481036337152⟩, ⟨true,463856467968⟩, ⟨true,446676598784⟩, ⟨true,429496729600⟩,
    ⟨true,412316860416⟩, ⟨true,395136991232⟩, ⟨true,377957122048⟩, ⟨true,360777252864⟩,
    ⟨true,343597383680⟩, ⟨true,326417514496⟩, ⟨true,309237645312⟩, ⟨true,292057776128⟩,
    ⟨true,274877906944⟩, ⟨true,257698037760⟩, ⟨true,240518168576⟩, ⟨true,223338299392⟩,
    ⟨true,206158430208⟩, ⟨true,188978561024⟩, ⟨true,171798691840⟩, ⟨true,154618822656⟩,
    ⟨true,137438953472⟩, ⟨true,120259084288⟩, ⟨true,103079215104⟩, ⟨true,85899345920⟩,
    ⟨true,68719476736⟩, ⟨true,51539607552⟩, ⟨true,34359738368⟩, ⟨true,17179869184⟩,
    ⟨false,0⟩, ⟨false,17179869184⟩, ⟨false,34359738368⟩, ⟨false,51539607552⟩,
    ⟨false,68719476736⟩, ⟨false,85899345920⟩, ⟨false,103079215104⟩, ⟨false,120259084288⟩,
    ⟨false,137438953472⟩, ⟨false,154618822656⟩, ⟨false,171798691840⟩, ⟨false,188978561024⟩,
    ⟨false,206158430208⟩, ⟨false,223338299392⟩, ⟨false,240518168576⟩, ⟨false,257698037760⟩,
    ⟨false,274877906944⟩, ⟨false,292057776128⟩, ⟨false,309237645312⟩, ⟨false,326417514496⟩,
    ⟨false,343597383680⟩, ⟨false,360777252864⟩, ⟨false,377957122048⟩, ⟨false,395136991232⟩,
    ⟨false,412316860416⟩, ⟨false,429496729600⟩, ⟨false,446676598784⟩, ⟨false,463856467968⟩,
    ⟨false,481036337152⟩, ⟨false,498216206336⟩, ⟨false,515396075520⟩, ⟨false,532575944704⟩,
    ⟨false,549755813888⟩, ⟨false,566935683072⟩, ⟨false,584115552256⟩, ⟨false,601295421440⟩,
    ⟨false,618475290624⟩, ⟨false,635655159808⟩, ⟨false,652835028992⟩, ⟨false,670014898176⟩,
    ⟨false,687194767360⟩, ⟨false,704374636544⟩, ⟨false,721554505728⟩, ⟨false,738734374912⟩,
    ⟨false,755914244096⟩, ⟨false,773094113280⟩, ⟨false,790273982464⟩, ⟨false,807453851648⟩,
    ⟨false,824633720832⟩, ⟨false,841813590016⟩, ⟨false,858993459200⟩, ⟨false,876173328384⟩,
    ⟨false,893353197568⟩, ⟨false,910533066752⟩, ⟨false,927712935936⟩, ⟨false,944892805120⟩,
    ⟨false,962072674304⟩, ⟨false,979252543488⟩, ⟨false,996432412672⟩,
    ⟨false,1013612281856⟩, ⟨false,1030792151040⟩, ⟨false,1047972020224⟩,
    ⟨false,1065151889408⟩, ⟨false,1082331758592⟩, ⟨false,1099511627776⟩]

private def midA : Iv := ⟨⟨false,14707496799642⟩,⟨false,14709575357198⟩⟩
private def halfA : Iv := ⟨⟨false,3797054427059⟩,⟨false,3797102225937⟩⟩
private def midB : Iv := ⟨⟨false,22514361151995⟩,⟨false,22516555516677⟩⟩
private def halfB : Iv := ⟨⟨false,4009809925290⟩,⟨false,4009877933547⟩⟩
private def midDiff : Iv := ⟨⟨true,7806980159481⟩,⟨true,7806864352351⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3888245613447⟩,⟨true,3888185858923⟩⟩,
    ⟨⟨false,129407964109⟩,⟨false,129408390713⟩⟩, ⟨⟨false,819450709⟩,⟨false,819548701⟩⟩,
    ⟨⟨true,15708679⟩,⟨true,15707657⟩⟩, ⟨⟨true,774084⟩,⟨true,774015⟩⟩,
    ⟨⟨false,14975⟩,⟨false,14981⟩⟩, ⟨⟨false,814⟩,⟨false,818⟩⟩, ⟨⟨true,10⟩,⟨true,8⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3888185082814⟩,⟨false,3888246422033⟩⟩,
    ⟨⟨false,131970897288⟩,⟨false,131971889700⟩⟩, ⟨⟨false,1172148764⟩,⟨false,1172246554⟩⟩,
    ⟨⟨true,13622584⟩,⟨true,13622451⟩⟩, ⟨⟨true,1040577⟩,⟨true,1040479⟩⟩,
    ⟨⟨false,10955⟩,⟨false,10959⟩⟩, ⟨⟨false,1346⟩,⟨false,1349⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1158107705023⟩,⟨false,1158435954823⟩⟩, [
        ⟨⟨false,1151891441619⟩,⟨false,1152223371608⟩⟩,
        ⟨⟨true,119169873903⟩,⟨true,119064585410⟩⟩,
        ⟨⟨false,12385171098⟩,⟨false,12404059116⟩⟩, ⟨⟨true,1299120507⟩,⟨true,1296255286⟩⟩,
        ⟨⟨false,136474939⟩,⟨false,136876250⟩⟩, ⟨⟨true,14504140⟩,⟨true,14450420⟩⟩,
        ⟨⟨false,1538333⟩,⟨false,1545351⟩⟩, ⟨⟨true,165514⟩,⟨true,164594⟩⟩,
        ⟨⟨false,17684⟩,⟨false,17829⟩⟩, ⟨⟨true,1949⟩,⟨true,1890⟩⟩,
        ⟨⟨false,182⟩,⟨false,233⟩⟩, ⟨⟨true,49⟩,⟨false,2⟩⟩], [
        ⟨⟨false,1158107705023⟩,⟨false,1158435954823⟩⟩,
        ⟨⟨true,119820562455⟩,⟨true,119715210418⟩⟩,
        ⟨⟨false,12453673528⟩,⟨false,12472618386⟩⟩, ⟨⟨true,1306385629⟩,⟨true,1303508775⟩⟩,
        ⟨⟨false,137247151⟩,⟨false,137650329⟩⟩, ⟨⟨true,14587042⟩,⟨true,14533053⟩⟩,
        ⟨⟨false,1547222⟩,⟨false,1554272⟩⟩, ⟨⟨true,166481⟩,⟨true,165553⟩⟩,
        ⟨⟨false,17786⟩,⟨false,17933⟩⟩, ⟨⟨true,1961⟩,⟨true,1900⟩⟩,
        ⟨⟨false,184⟩,⟨false,235⟩⟩, ⟨⟨true,49⟩,⟨false,2⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1956790155954⟩,⟨false,1957293966888⟩⟩, [
        ⟨⟨false,1948324315445⟩,⟨false,1948833924891⟩⟩,
        ⟨⟨true,178639736588⟩,⟨true,178471715996⟩⟩,
        ⟨⟨false,16871152410⟩,⟨false,16898875636⟩⟩, ⟨⟨true,1642851384⟩,⟨true,1638970894⟩⟩,
        ⟨⟨false,162944593⟩,⟨false,163452711⟩⟩, ⟨⟨true,16580015⟩,⟨true,16515554⟩⟩,
        ⟨⟨false,1700941⟩,⟨false,1709033⟩⟩, ⟨⟨true,178544⟩,⟨true,177492⟩⟩,
        ⟨⟨false,18694⟩,⟨false,18894⟩⟩, ⟨⟨true,2058⟩,⟨true,1949⟩⟩,
        ⟨⟨false,168⟩,⟨false,267⟩⟩, ⟨⟨true,81⟩,⟨false,18⟩⟩], [
        ⟨⟨false,1956790155954⟩,⟨false,1957293966888⟩⟩,
        ⟨⟨true,179462301468⟩,⟨true,179294205860⟩⟩,
        ⟨⟨false,16952929151⟩,⟨false,16980724448⟩⟩, ⟨⟨true,1651154570⟩,⟨true,1647260066⟩⟩,
        ⟨⟨false,163798358⟩,⟨false,164308638⟩⟩, ⟨⟨true,16669426⟩,⟨true,16604664⟩⟩,
        ⟨⟨false,1710348⟩,⟨false,1718478⟩⟩, ⟨⟨true,179554⟩,⟨true,178494⟩⟩,
        ⟨⟨false,18800⟩,⟨false,19004⟩⟩, ⟨⟨true,2070⟩,⟨true,1960⟩⟩,
        ⟨⟨false,170⟩,⟨false,269⟩⟩, ⟨⟨true,81⟩,⟨false,18⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2491455891979⟩,⟨false,2492043526905⟩⟩, [
        ⟨⟨false,2482414002881⟩,⟨false,2483008346400⟩⟩,
        ⟨⟨true,203042637526⟩,⟨true,202837256627⟩⟩,
        ⟨⟨false,18019870227⟩,⟨false,18051140300⟩⟩, ⟨⟨true,1698867712⟩,⟨true,1694719114⟩⟩,
        ⟨⟨false,165718124⟩,⟨false,166244848⟩⟩, ⟨⟨true,16722163⟩,⟨true,16656441⟩⟩,
        ⟨⟨false,1708206⟩,⟨false,1716415⟩⟩, ⟨⟨true,178954⟩,⟨true,177850⟩⟩,
        ⟨⟨false,18694⟩,⟨false,18942⟩⟩, ⟨⟨true,2090⟩,⟨true,1933⟩⟩,
        ⟨⟨false,152⟩,⟨false,299⟩⟩, ⟨⟨true,113⟩,⟨false,34⟩⟩], [
        ⟨⟨false,2491455891979⟩,⟨false,2492043526905⟩⟩,
        ⟨⟨true,203893164257⟩,⟨true,203687702229⟩⟩,
        ⟨⟨false,18103037808⟩,⟨false,18134382931⟩⟩, ⟨⟨true,1707241852⟩,⟨true,1703078945⟩⟩,
        ⟨⟨false,166575543⟩,⟨false,167104447⟩⟩, ⟨⟨true,16811766⟩,⟨true,16745742⟩⟩,
        ⟨⟨false,1717623⟩,⟨false,1725870⟩⟩, ⟨⟨true,179965⟩,⟨true,178852⟩⟩,
        ⟨⟨false,18800⟩,⟨false,19052⟩⟩, ⟨⟨true,2102⟩,⟨true,1944⟩⟩,
        ⟨⟨false,154⟩,⟨false,301⟩⟩, ⟨⟨true,113⟩,⟨false,34⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2838890876407⟩,⟨false,2839511285141⟩⟩, [
        ⟨⟨false,2829789402338⟩,⟨false,2830416685871⟩⟩,
        ⟨⟨true,208781650009⟩,⟨true,208553742085⟩⟩,
        ⟨⟨false,18138388072⟩,⟨false,18170596638⟩⟩, ⟨⟨true,1701623278⟩,⟨true,1697441252⟩⟩,
        ⟨⟨false,165784268⟩,⟨false,166312181⟩⟩, ⟨⟨true,16723890⟩,⟨true,16658090⟩⟩,
        ⟨⟨false,1708229⟩,⟨false,1716486⟩⟩, ⟨⟨true,178986⟩,⟨true,177834⟩⟩,
        ⟨⟨false,18678⟩,⟨false,18974⟩⟩, ⟨⟨true,2122⟩,⟨true,1917⟩⟩,
        ⟨⟨false,136⟩,⟨false,331⟩⟩, ⟨⟨true,145⟩,⟨false,50⟩⟩], [
        ⟨⟨false,2838890876407⟩,⟨false,2839511285141⟩⟩,
        ⟨⟨true,209633547850⟩,⟨true,209405555832⟩⟩,
        ⟨⟨false,18221588902⟩,⟨false,18253872771⟩⟩, ⟨⟨true,1709998268⟩,⟨true,1705801919⟩⟩,
        ⟨⟨false,166641707⟩,⟨false,167171800⟩⟩, ⟨⟨true,16813495⟩,⟨true,16747391⟩⟩,
        ⟨⟨false,1717646⟩,⟨false,1725941⟩⟩, ⟨⟨true,179997⟩,⟨true,178836⟩⟩,
        ⟨⟨false,18784⟩,⟨false,19084⟩⟩, ⟨⟨true,2134⟩,⟨true,1928⟩⟩,
        ⟨⟨false,138⟩,⟨false,333⟩⟩, ⟨⟨true,145⟩,⟨false,50⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,3058036816230⟩,⟨false,3058678725883⟩⟩, [
        ⟨⟨false,3048909315057⟩,⟨false,3049558217562⟩⟩,
        ⟨⟨true,205969451599⟩,⟨true,205727614004⟩⟩,
        ⟨⟨false,18190121596⟩,⟨false,18222723110⟩⟩, ⟨⟨true,1700536294⟩,⟨true,1696341630⟩⟩,
        ⟨⟨false,165808795⟩,⟨false,166337155⟩⟩, ⟨⟨true,16723329⟩,⟨true,16657473⟩⟩,
        ⟨⟨false,1708224⟩,⟨false,1716529⟩⟩, ⟨⟨true,179002⟩,⟨true,177802⟩⟩,
        ⟨⟨false,18662⟩,⟨false,19006⟩⟩, ⟨⟨true,2138⟩,⟨true,1885⟩⟩,
        ⟨⟨false,120⟩,⟨false,363⟩⟩, ⟨⟨true,161⟩,⟨false,82⟩⟩], [
        ⟨⟨false,3058036816230⟩,⟨false,3058678725883⟩⟩,
        ⟨⟨true,206820801080⟩,⟨true,206578882668⟩⟩,
        ⟨⟨false,18273334771⟩,⟨false,18306011651⟩⟩, ⟨⟨true,1708910992⟩,⟨true,1704702002⟩⟩,
        ⟨⟨false,166666240⟩,⟨false,167196780⟩⟩, ⟨⟨true,16812934⟩,⟨true,16746774⟩⟩,
        ⟨⟨false,1717641⟩,⟨false,1725984⟩⟩, ⟨⟨true,180013⟩,⟨true,178804⟩⟩,
        ⟨⟨false,18768⟩,⟨false,19116⟩⟩, ⟨⟨true,2150⟩,⟨true,1896⟩⟩,
        ⟨⟨false,122⟩,⟨false,365⟩⟩, ⟨⟨true,161⟩,⟨false,82⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩,
        ⟨⟨true,144⟩,⟨false,96⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,3192208072071⟩,⟨false,3192874065717⟩⟩, [
        ⟨⟨false,3182954995028⟩,⟨false,3183628288453⟩⟩,
        ⟨⟨true,200289582664⟩,⟨true,200038874613⟩⟩,
        ⟨⟨false,18440493921⟩,⟨false,18473769573⟩⟩, ⟨⟨true,1689093092⟩,⟨true,1684851805⟩⟩,
        ⟨⟨false,166348811⟩,⟨false,166880321⟩⟩, ⟨⟨true,16697148⟩,⟨true,16631057⟩⟩,
        ⟨⟨false,1709504⟩,⟨false,1717865⟩⟩, ⟨⟨true,178960⟩,⟨true,177712⟩⟩,
        ⟨⟨false,18646⟩,⟨false,19038⟩⟩, ⟨⟨true,2154⟩,⟨true,1853⟩⟩,
        ⟨⟨false,104⟩,⟨false,395⟩⟩, ⟨⟨true,177⟩,⟨false,114⟩⟩], [
        ⟨⟨false,3192208072071⟩,⟨false,3192874065717⟩⟩,
        ⟨⟨true,201135191549⟩,⟨true,200884410800⟩⟩,
        ⟨⟨false,18523978130⟩,⟨false,18557328997⟩⟩, ⟨⟨true,1697454648⟩,⟨true,1693199002⟩⟩,
        ⟨⟨false,167206907⟩,⟨false,167740601⟩⟩, ⟨⟨true,16786721⟩,⟨true,16720325⟩⟩,
        ⟨⟨false,1718922⟩,⟨false,1727320⟩⟩, ⟨⟨true,179971⟩,⟨true,178714⟩⟩,
        ⟨⟨false,18752⟩,⟨false,19148⟩⟩, ⟨⟨true,2166⟩,⟨true,1864⟩⟩,
        ⟨⟨false,106⟩,⟨false,397⟩⟩, ⟨⟨true,177⟩,⟨false,114⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩,
        ⟨⟨true,160⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,3271946602183⟩,⟨false,3272633507279⟩⟩, [
        ⟨⟨false,3262483350971⟩,⟨false,3263177852267⟩⟩,
        ⟨⟨true,194556413953⟩,⟨true,194299935403⟩⟩,
        ⟨⟨false,18859587014⟩,⟨false,18893611299⟩⟩, ⟨⟨true,1658034402⟩,⟨true,1653716468⟩⟩,
        ⟨⟨false,168680893⟩,⟨false,169220186⟩⟩, ⟨⟨true,16519857⟩,⟨true,16452966⟩⟩,
        ⟨⟨false,1723125⟩,⟨false,1731597⟩⟩, ⟨⟨true,177923⟩,⟨true,176621⟩⟩,
        ⟨⟨false,18706⟩,⟨false,19146⟩⟩, ⟨⟨true,2169⟩,⟨true,1820⟩⟩, ⟨⟨false,88⟩,⟨false,427⟩⟩,
        ⟨⟨true,193⟩,⟨false,146⟩⟩], [
        ⟨⟨false,3271946602183⟩,⟨false,3272633507279⟩⟩,
        ⟨⟨true,195386447781⟩,⟨true,195129905186⟩⟩,
        ⟨⟨false,18944240922⟩,⟨false,18978340417⟩⟩, ⟨⟨true,1666307013⟩,⟨true,1661974654⟩⟩,
        ⟨⟨false,169545831⟩,⟨false,170087327⟩⟩, ⟨⟨true,16608902⟩,⟨true,16541699⟩⟩,
        ⟨⟨false,1732585⟩,⟨false,1741092⟩⟩, ⟨⟨true,178931⟩,⟨true,177620⟩⟩,
        ⟨⟨false,18812⟩,⟨false,19256⟩⟩, ⟨⟨true,2181⟩,⟨true,1831⟩⟩, ⟨⟨false,90⟩,⟨false,429⟩⟩,
        ⟨⟨true,193⟩,⟨false,146⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩, ⟨⟨true,176⟩,⟨false,160⟩⟩,
        ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,3317946789721⟩,⟨false,3318649627422⟩⟩, [
        ⟨⟨false,3308243005772⟩,⟨false,3308953651302⟩⟩,
        ⟨⟨true,189889904736⟩,⟨true,189629631579⟩⟩,
        ⟨⟨false,19338810877⟩,⟨false,19373506596⟩⟩, ⟨⟨true,1608472485⟩,⟨true,1604058765⟩⟩,
        ⟨⟨false,173842407⟩,⟨false,174394253⟩⟩, ⟨⟨true,15978707⟩,⟨true,15910135⟩⟩,
        ⟨⟨false,1780223⟩,⟨false,1788937⟩⟩, ⟨⟨true,171877⟩,⟨true,170505⟩⟩,
        ⟨⟨false,19329⟩,⟨false,19822⟩⟩, ⟨⟨true,2122⟩,⟨true,1725⟩⟩, ⟨⟨false,73⟩,⟨false,460⟩⟩,
        ⟨⟨true,209⟩,⟨false,178⟩⟩], [
        ⟨⟨false,3317946789721⟩,⟨false,3318649627422⟩⟩,
        ⟨⟨true,190695062804⟩,⟨true,190434731582⟩⟩,
        ⟨⟨false,19426055525⟩,⟨false,19460827090⟩⟩, ⟨⟨true,1616473431⟩,⟨true,1612045107⟩⟩,
        ⟨⟨false,174736017⟩,⟨false,175290102⟩⟩, ⟨⟨true,16064710⟩,⟨true,15995814⟩⟩,
        ⟨⟨false,1790009⟩,⟨false,1798759⟩⟩, ⟨⟨true,172851⟩,⟨true,171469⟩⟩,
        ⟨⟨false,19440⟩,⟨false,19937⟩⟩, ⟨⟨true,2134⟩,⟨true,1736⟩⟩, ⟨⟨false,75⟩,⟨false,462⟩⟩,
        ⟨⟨true,209⟩,⟨false,178⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩, ⟨⟨true,192⟩,⟨false,192⟩⟩,
        ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 (grid.drop 112) = accA112 := by
    decide +kernel

private theorem integralA :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R BandAcc.zero (grid.drop 0) = accA112 :=
    joinBand grid 0 stepA0 <|
    joinBand grid 16 stepA16 <|
    joinBand grid 32 stepA32 <|
    joinBand grid 48 stepA48 <|
    joinBand grid 64 stepA64 <|
    joinBand grid 80 stepA80 <|
    joinBand grid 96 stepA96 <|
    stepA112

private def accB0 : BandAcc :=
    ⟨true, ⟨⟨false,3106731497314⟩,⟨false,3108051039848⟩⟩, [
        ⟨⟨false,3089221323973⟩,⟨false,3090547426794⟩⟩,
        ⟨⟨true,327622816345⟩,⟨true,327269130005⟩⟩,
        ⟨⟨false,34881648326⟩,⟨false,34943612674⟩⟩, ⟨⟨true,3749069412⟩,⟨true,3739658472⟩⟩,
        ⟨⟨false,403184764⟩,⟨false,404515814⟩⟩, ⟨⟨true,43882228⟩,⟨true,43701656⟩⟩,
        ⟨⟨false,4760908⟩,⟨false,4784780⟩⟩, ⟨⟨true,524253⟩,⟨true,521127⟩⟩,
        ⟨⟨false,57286⟩,⟨false,57715⟩⟩, ⟨⟨true,6397⟩,⟨true,6309⟩⟩,
        ⟨⟨false,676⟩,⟨false,731⟩⟩, ⟨⟨true,102⟩,⟨true,54⟩⟩], [
        ⟨⟨false,3106731497314⟩,⟨false,3108051039848⟩⟩,
        ⟨⟨true,329500825601⟩,⟨true,329146452806⟩⟩,
        ⟨⟨false,35084054927⟩,⟨false,35146251678⟩⟩, ⟨⟨true,3771052479⟩,⟨true,3761598240⟩⟩,
        ⟨⟨false,405574989⟩,⟨false,406912833⟩⟩, ⟨⟨true,44144857⟩,⟨true,43963303⟩⟩,
        ⟨⟨false,4789679⟩,⟨false,4813688⟩⟩, ⟨⟨true,527447⟩,⟨true,524303⟩⟩,
        ⟨⟨false,57636⟩,⟨false,58067⟩⟩, ⟨⟨true,6435⟩,⟨true,6346⟩⟩,
        ⟨⟨false,681⟩,⟨false,735⟩⟩, ⟨⟨true,104⟩,⟨true,54⟩⟩, ⟨⟨true,13⟩,⟨false,37⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,4736310524568⟩,⟨false,4738206562942⟩⟩, [
        ⟨⟨false,4713932887865⟩,⟨false,4715838860862⟩⟩,
        ⟨⟨true,452620839158⟩,⟨true,452109610366⟩⟩,
        ⟨⟨false,44587105400⟩,⟨false,44670872377⟩⟩, ⟨⟨true,4514474912⟩,⟨true,4502539069⟩⟩,
        ⟨⟨false,463766413⟩,⟨false,465367195⟩⟩, ⟨⟨true,48766214⟩,⟨true,48558056⟩⟩,
        ⟨⟨false,5153558⟩,⟨false,5180201⟩⟩, ⟨⟨true,556534⟩,⟨true,553107⟩⟩,
        ⟨⟨false,59892⟩,⟨false,60386⟩⟩, ⟨⟨true,6640⟩,⟨true,6500⟩⟩,
        ⟨⟨false,672⟩,⟨false,776⟩⟩, ⟨⟨true,134⟩,⟨true,38⟩⟩], [
        ⟨⟨false,4736310524568⟩,⟨false,4738206562942⟩⟩,
        ⟨⟨true,454881601252⟩,⟨true,454369541741⟩⟩,
        ⟨⟨false,44819896449⟩,⟨false,44903941996⟩⟩, ⟨⟨true,4538900421⟩,⟨true,4526914622⟩⟩,
        ⟨⟨false,466353594⟩,⟨false,467961954⟩⟩, ⟨⟨true,49044982⟩,⟨true,48835752⟩⟩,
        ⟨⟨false,5183644⟩,⟨false,5210439⟩⟩, ⟨⟨true,559839⟩,⟨true,556392⟩⟩,
        ⟨⟨false,60251⟩,⟨false,60747⟩⟩, ⟨⟨true,6679⟩,⟨true,6538⟩⟩,
        ⟨⟨false,677⟩,⟨false,780⟩⟩, ⟨⟨true,136⟩,⟨true,38⟩⟩, ⟨⟨true,29⟩,⟨false,69⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,5563196279803⟩,⟨false,5565326772886⟩⟩, [
        ⟨⟨false,5539856335300⟩,⟨false,5541997969741⟩⟩,
        ⟨⟨true,491890361728⟩,⟨true,491310001164⟩⟩,
        ⟨⟨false,46505991372⟩,⟨false,46596312463⟩⟩, ⟨⟨true,4611471210⟩,⟨true,4599030379⟩⟩,
        ⟨⟨false,468730745⟩,⟨false,470367400⟩⟩, ⟨⟨true,49029021⟩,⟨true,48818389⟩⟩,
        ⟨⟨false,5167414⟩,⟨false,5194251⟩⟩, ⟨⟨true,557317⟩,⟨true,553835⟩⟩,
        ⟨⟨false,59912⟩,⟨false,60454⟩⟩, ⟨⟨true,6672⟩,⟨true,6484⟩⟩,
        ⟨⟨false,656⟩,⟨false,808⟩⟩, ⟨⟨true,166⟩,⟨true,22⟩⟩], [
        ⟨⟨false,5563196279803⟩,⟨false,5565326772886⟩⟩,
        ⟨⟨true,494199543260⟩,⟨true,493618322189⟩⟩,
        ⟨⟨false,46741272035⟩,⟨false,46831878212⟩⟩, ⟨⟨true,4636027908⟩,⟨true,4623536502⟩⟩,
        ⟨⟨false,471324884⟩,⟨false,472969164⟩⟩, ⟨⟨true,49308169⟩,⟨true,49096459⟩⟩,
        ⟨⟨false,5197520⟩,⟨false,5224510⟩⟩, ⟨⟨true,560623⟩,⟨true,557120⟩⟩,
        ⟨⟨false,60271⟩,⟨false,60815⟩⟩, ⟨⟨true,6711⟩,⟨true,6522⟩⟩,
        ⟨⟨false,661⟩,⟨false,812⟩⟩, ⟨⟨true,168⟩,⟨true,22⟩⟩, ⟨⟨true,45⟩,⟨false,101⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,5969091451094⟩,⟨false,5971308824109⟩⟩, [
        ⟨⟨false,5945672124563⟩,⟨false,5947900820055⟩⟩,
        ⟨⟨true,499149857871⟩,⟨true,498539226967⟩⟩,
        ⟨⟨false,46663894857⟩,⟨false,46755526694⟩⟩, ⟨⟨true,4615306274⟩,⟨true,4602816783⟩⟩,
        ⟨⟨false,468826396⟩,⟨false,470464821⟩⟩, ⟨⟨true,49031602⟩,⟨true,48820870⟩⟩,
        ⟨⟨false,5167461⟩,⟨false,5194346⟩⟩, ⟨⟨true,557349⟩,⟨true,553819⟩⟩,
        ⟨⟨false,59896⟩,⟨false,60486⟩⟩, ⟨⟨true,6704⟩,⟨true,6468⟩⟩,
        ⟨⟨false,640⟩,⟨false,840⟩⟩, ⟨⟨true,198⟩,⟨true,6⟩⟩], [
        ⟨⟨false,5969091451094⟩,⟨false,5971308824109⟩⟩,
        ⟨⟨true,501460947667⟩,⟨true,500849451067⟩⟩,
        ⟨⟨false,46899223605⟩,⟨false,46991140913⟩⟩, ⟨⟨true,4639864245⟩,⟨true,4627324162⟩⟩,
        ⟨⟨false,471420567⟩,⟨false,473066621⟩⟩, ⟨⟨true,49310751⟩,⟨true,49098941⟩⟩,
        ⟨⟨false,5197567⟩,⟨false,5224605⟩⟩, ⟨⟨true,560655⟩,⟨true,557104⟩⟩,
        ⟨⟨false,60255⟩,⟨false,60847⟩⟩, ⟨⟨true,6743⟩,⟨true,6506⟩⟩,
        ⟨⟨false,645⟩,⟨false,844⟩⟩, ⟨⟨true,200⟩,⟨true,6⟩⟩, ⟨⟨true,61⟩,⟨false,133⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,6161828043763⟩,⟨false,6164087871859⟩⟩, [
        ⟨⟨false,6138387574736⟩,⟨false,6140658834324⟩⟩,
        ⟨⟨true,496830796644⟩,⟨true,496206687059⟩⟩,
        ⟨⟨false,46705900544⟩,⟨false,46797863050⟩⟩, ⟨⟨true,4614429761⟩,⟨true,4601929969⟩⟩,
        ⟨⟨false,468846138⟩,⟨false,470484929⟩⟩, ⟨⟨true,49031154⟩,⟨true,48820370⟩⟩,
        ⟨⟨false,5167453⟩,⟨false,5194386⟩⟩, ⟨⟨true,557366⟩,⟨true,553788⟩⟩,
        ⟨⟨false,59880⟩,⟨false,60518⟩⟩, ⟨⟨true,6721⟩,⟨true,6437⟩⟩,
        ⟨⟨false,624⟩,⟨false,872⟩⟩, ⟨⟨true,215⟩,⟨false,25⟩⟩], [
        ⟨⟨false,6161828043763⟩,⟨false,6164087871859⟩⟩,
        ⟨⟨true,499141444270⟩,⟨true,498516471554⟩⟩,
        ⟨⟨false,46941239250⟩,⟨false,47033487240⟩⟩, ⟨⟨true,4638987497⟩,⟨true,4626437111⟩⟩,
        ⟨⟨false,471440313⟩,⟨false,473086736⟩⟩, ⟨⟨true,49310303⟩,⟨true,49098441⟩⟩,
        ⟨⟨false,5197559⟩,⟨false,5224645⟩⟩, ⟨⟨true,560672⟩,⟨true,557073⟩⟩,
        ⟨⟨false,60239⟩,⟨false,60879⟩⟩, ⟨⟨true,6760⟩,⟨true,6475⟩⟩,
        ⟨⟨false,629⟩,⟨false,876⟩⟩, ⟨⟨true,217⟩,⟨false,25⟩⟩, ⟨⟨true,77⟩,⟨false,165⟩⟩,
        ⟨⟨true,145⟩,⟨false,95⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,6250358267491⟩,⟨false,6252646780930⟩⟩, [
        ⟨⟨false,6226835412139⟩,⟨false,6229135575975⟩⟩,
        ⟨⟨true,493096544541⟩,⟨true,492466247489⟩⟩,
        ⟨⟨false,46870123389⟩,⟨false,46962569783⟩⟩, ⟨⟨true,4606925890⟩,⟨true,4594395325⟩⟩,
        ⟨⟨false,469200895⟩,⟨false,470841747⟩⟩, ⟨⟨true,49013893⟩,⟨true,48802945⟩⟩,
        ⟨⟨false,5168293⟩,⟨false,5195278⟩⟩, ⟨⟨true,557346⟩,⟨true,553718⟩⟩,
        ⟨⟨false,59864⟩,⟨false,60550⟩⟩, ⟨⟨true,6737⟩,⟨true,6405⟩⟩,
        ⟨⟨false,608⟩,⟨false,904⟩⟩, ⟨⟨true,231⟩,⟨false,57⟩⟩], [
        ⟨⟨false,6250358267491⟩,⟨false,6252646780930⟩⟩,
        ⟨⟨true,495403428049⟩,⟨true,494772272519⟩⟩,
        ⟨⟨false,47105640144⟩,⟨false,47198371922⟩⟩, ⟨⟨true,4631474952⟩,⟨true,4618893786⟩⟩,
        ⟨⟨false,471795503⟩,⟨false,473443987⟩⟩, ⟨⟨true,49293017⟩,⟨true,49080993⟩⟩,
        ⟨⟨false,5198401⟩,⟨false,5225541⟩⟩, ⟨⟨true,560652⟩,⟨true,557003⟩⟩,
        ⟨⟨false,60223⟩,⟨false,60911⟩⟩, ⟨⟨true,6776⟩,⟨true,6443⟩⟩,
        ⟨⟨false,613⟩,⟨false,908⟩⟩, ⟨⟨true,233⟩,⟨false,57⟩⟩, ⟨⟨true,93⟩,⟨false,197⟩⟩,
        ⟨⟨true,161⟩,⟨false,127⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,6289696668161⟩,⟨false,6292002084000⟩⟩, [
        ⟨⟨false,6266068444322⟩,⟨false,6268385663319⟩⟩,
        ⟨⟨true,490245659665⟩,⟨true,489612408491⟩⟩,
        ⟨⟨false,47080209259⟩,⟨false,47173055957⟩⟩, ⟨⟨true,4591224600⟩,⟨true,4578652081⟩⟩,
        ⟨⟨false,470390588⟩,⟨false,472035479⟩⟩, ⟨⟨true,48922582⟩,⟨true,48711206⟩⟩,
        ⟨⟨false,5175371⟩,⟨false,5202438⟩⟩, ⟨⟨true,556809⟩,⟨true,553131⟩⟩,
        ⟨⟨false,59884⟩,⟨false,60618⟩⟩, ⟨⟨true,6753⟩,⟨true,6373⟩⟩,
        ⟨⟨false,592⟩,⟨false,936⟩⟩, ⟨⟨true,247⟩,⟨false,89⟩⟩], [
        ⟨⟨false,6289696668161⟩,⟨false,6292002084000⟩⟩,
        ⟨⟨true,492544668382⟩,⟨true,491910563153⟩⟩,
        ⟨⟨false,47316322705⟩,⟨false,47409454898⟩⟩, ⟨⟨true,4615727848⟩,⟨true,4603104688⟩⟩,
        ⟨⟨false,472988758⟩,⟨false,474641285⟩⟩, ⟨⟨true,49201427⟩,⟨true,48988972⟩⟩,
        ⟨⟨false,5205500⟩,⟨false,5232721⟩⟩, ⟨⟨true,560114⟩,⟨true,556416⟩⟩,
        ⟨⟨false,60243⟩,⟨false,60979⟩⟩, ⟨⟨true,6792⟩,⟨true,6411⟩⟩,
        ⟨⟨false,597⟩,⟨false,940⟩⟩, ⟨⟨true,249⟩,⟨false,89⟩⟩, ⟨⟨true,109⟩,⟨false,229⟩⟩,
        ⟨⟨true,177⟩,⟨false,159⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,6306606507713⟩,⟨false,6308921007961⟩⟩, [
        ⟨⟨false,6282887453283⟩,⟨false,6285213832502⟩⟩,
        ⟨⟨true,488507259248⟩,⟨true,487872382909⟩⟩,
        ⟨⟨false,47261159631⟩,⟨false,47354271723⟩⟩, ⟨⟨true,4572255058⟩,⟨true,4559643243⟩⟩,
        ⟨⟨false,472393458⟩,⟨false,474043629⟩⟩, ⟨⟨true,48709629⟩,⟨true,48497558⟩⟩,
        ⟨⟨false,5198150⟩,⟨false,5225344⟩⟩, ⟨⟨true,554375⟩,⟨true,550640⟩⟩,
        ⟨⟨false,60129⟩,⟨false,60913⟩⟩, ⟨⟨true,6749⟩,⟨true,6321⟩⟩,
        ⟨⟨false,576⟩,⟨false,968⟩⟩, ⟨⟨true,263⟩,⟨false,121⟩⟩], [
        ⟨⟨false,6306606507713⟩,⟨false,6308921007961⟩⟩,
        ⟨⟨true,490796745049⟩,⟨true,490161017875⟩⟩,
        ⟨⟨false,47498278505⟩,⟨false,47591676468⟩⟩, ⟨⟨true,4596651393⟩,⟨true,4583988842⟩⟩,
        ⟨⟨false,475003079⟩,⟨false,476660897⟩⟩, ⟨⟨true,48987240⟩,⟨true,48774087⟩⟩,
        ⟨⟨false,5228413⟩,⟨false,5255762⟩⟩, ⟨⟨true,557665⟩,⟨true,553910⟩⟩,
        ⟨⟨false,60490⟩,⟨false,61274⟩⟩, ⟨⟨true,6788⟩,⟨true,6359⟩⟩,
        ⟨⟨false,581⟩,⟨false,972⟩⟩, ⟨⟨true,265⟩,⟨false,121⟩⟩, ⟨⟨true,125⟩,⟨false,261⟩⟩,
        ⟨⟨true,193⟩,⟨false,191⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 (grid.drop 112) = accB112 := by
    decide +kernel

private theorem integralB :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R BandAcc.zero (grid.drop 0) = accB112 :=
    joinBand grid 0 stepB0 <|
    joinBand grid 16 stepB16 <|
    joinBand grid 32 stepB32 <|
    joinBand grid 48 stepB48 <|
    joinBand grid 64 stepB64 <|
    joinBand grid 80 stepB80 <|
    joinBand grid 96 stepB96 <|
    stepB112

theorem enclosed {θ : ℝ}
        (hz : (⟨⟨true,232588998183⟩,⟨true,222016770993⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 2 bands d0 d1 θ :=
    enclose (p := 2) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,232588998183⟩,⟨true,222016770993⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA112) (ab := accB112)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z41B0
