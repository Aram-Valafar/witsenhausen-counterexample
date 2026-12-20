import Discharge.CalEarly.P2Z88D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z88B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P2Z88D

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

private def midA : Iv := ⟨⟨false,14902890243278⟩,⟨false,14904970120334⟩⟩
private def halfA : Iv := ⟨⟨false,3801549649215⟩,⟨false,3801597761690⟩⟩
private def midB : Iv := ⟨⟨false,22720644233845⟩,⟨false,22722840477717⟩⟩
private def halfB : Iv := ⟨⟨false,4016204341348⟩,⟨false,4016272595699⟩⟩
private def midDiff : Iv := ⟨⟨true,7817870357386⟩,⟨true,7817753990565⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3893885877107⟩,⟨true,3893821679497⟩⟩,
    ⟨⟨false,129448110550⟩,⟨false,129448544354⟩⟩, ⟨⟨false,828649773⟩,⟨false,828747898⟩⟩,
    ⟨⟨true,15614140⟩,⟨true,15613105⟩⟩, ⟨⟨true,780040⟩,⟨true,779972⟩⟩,
    ⟨⟨false,14816⟩,⟨false,14822⟩⟩, ⟨⟨false,823⟩,⟨false,827⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3893823689601⟩,⟨false,3893883899449⟩⟩,
    ⟨⟨false,132064236353⟩,⟨false,132065236634⟩⟩, ⟨⟨false,1181341124⟩,⟨false,1181439038⟩⟩,
    ⟨⟨true,13611776⟩,⟨true,13611632⟩⟩, ⟨⟨true,1049364⟩,⟨true,1049265⟩⟩,
    ⟨⟨false,10881⟩,⟨false,10885⟩⟩, ⟨⟨false,1366⟩,⟨false,1370⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1185260358763⟩,⟨false,1185599129678⟩⟩, [
        ⟨⟨false,1178892928774⟩,⟨false,1179235931547⟩⟩,
        ⟨⟨true,122016283579⟩,⟨true,121903252558⟩⟩,
        ⟨⟨false,12685341044⟩,⟨false,12705734674⟩⟩, ⟨⟨true,1331272730⟩,⟨true,1328175088⟩⟩,
        ⟨⟨false,139887615⟩,⟨false,140321450⟩⟩, ⟨⟨true,14875201⟩,⟨true,14817167⟩⟩,
        ⟨⟨false,1577944⟩,⟨false,1585509⟩⟩, ⟨⟨true,169880⟩,⟨true,168892⟩⟩,
        ⟨⟨false,18150⟩,⟨false,18303⟩⟩, ⟨⟨true,1999⟩,⟨true,1941⟩⟩,
        ⟨⟨false,188⟩,⟨false,238⟩⟩, ⟨⟨true,49⟩,⟨false,1⟩⟩], [
        ⟨⟨false,1185260358763⟩,⟨false,1185599129678⟩⟩,
        ⟨⟨true,122683026195⟩,⟨true,122569951845⟩⟩,
        ⟨⟨false,12755561980⟩,⟨false,12776014350⟩⟩, ⟨⟨true,1338723163⟩,⟨true,1335613250⟩⟩,
        ⟨⟨false,140679767⟩,⟨false,141115587⟩⟩, ⟨⟨true,14960285⟩,⟨true,14901961⟩⟩,
        ⟨⟨false,1587067⟩,⟨false,1594668⟩⟩, ⟨⟨true,170872⟩,⟨true,169879⟩⟩,
        ⟨⟨false,18257⟩,⟨false,18412⟩⟩, ⟨⟨true,2009⟩,⟨true,1952⟩⟩,
        ⟨⟨false,190⟩,⟨false,239⟩⟩, ⟨⟨true,49⟩,⟨false,1⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1997404076545⟩,⟨false,1997923232022⟩⟩, [
        ⟨⟨false,1988746621585⟩,⟨false,1989272396335⟩⟩,
        ⟨⟨true,182522459313⟩,⟨true,182342094790⟩⟩,
        ⟨⟨false,17251487814⟩,⟨false,17281387680⟩⟩, ⟨⟨true,1681372104⟩,⟨true,1677182770⟩⟩,
        ⟨⟨false,166855779⟩,⟨false,167404307⟩⟩, ⟨⟨true,16991688⟩,⟨true,16922142⟩⟩,
        ⟨⟨false,1743759⟩,⟨false,1752474⟩⟩, ⟨⟨true,183180⟩,⟨true,182049⟩⟩,
        ⟨⟨false,19182⟩,⟨false,19391⟩⟩, ⟨⟨true,2108⟩,⟨true,2001⟩⟩,
        ⟨⟨false,174⟩,⟨false,272⟩⟩, ⟨⟨true,81⟩,⟨false,17⟩⟩], [
        ⟨⟨false,1997404076545⟩,⟨false,1997923232022⟩⟩,
        ⟨⟨true,183364244507⟩,⟨true,183183833001⟩⟩,
        ⟨⟨false,17335234497⟩,⟨false,17365208729⟩⟩, ⟨⟨true,1689880800⟩,⟨true,1685676703⟩⟩,
        ⟨⟨false,167731102⟩,⟨false,168281926⟩⟩, ⟨⟨true,17083415⟩,⟨true,17013540⟩⟩,
        ⟨⟨false,1753414⟩,⟨false,1762166⟩⟩, ⟨⟨true,184212⟩,⟨true,183079⟩⟩,
        ⟨⟨false,19294⟩,⟨false,19505⟩⟩, ⟨⟨true,2118⟩,⟨true,2012⟩⟩,
        ⟨⟨false,176⟩,⟨false,273⟩⟩, ⟨⟨true,81⟩,⟨false,17⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2537541791892⟩,⟨false,2538146823367⟩⟩, [
        ⟨⟨false,2528301471608⟩,⟨false,2528914137982⟩⟩,
        ⟨⟨true,207195303850⟩,⟨true,206974881841⟩⟩,
        ⟨⟨false,18413600488⟩,⟨false,18447295134⟩⟩, ⟨⟨true,1738092383⟩,⟨true,1733617056⟩⟩,
        ⟨⟨false,169665109⟩,⟨false,170233425⟩⟩, ⟨⟨true,17135814⟩,⟨true,17064923⟩⟩,
        ⟨⟨false,1751125⟩,⟨false,1759964⟩⟩, ⟨⟨true,183595⟩,⟨true,182414⟩⟩,
        ⟨⟨false,19182⟩,⟨false,19439⟩⟩, ⟨⟨true,2140⟩,⟨true,1985⟩⟩,
        ⟨⟨false,158⟩,⟨false,304⟩⟩, ⟨⟨true,113⟩,⟨false,33⟩⟩], [
        ⟨⟨false,2537541791892⟩,⟨false,2538146823367⟩⟩,
        ⟨⟨true,208065397633⟩,⟨true,207844924530⟩⟩,
        ⟨⟨false,18498756188⟩,⟨false,18532528239⟩⟩, ⟨⟨true,1746673010⟩,⟨true,1742182607⟩⟩,
        ⟨⟨false,170544136⟩,⟨false,171114773⟩⟩, ⟨⟨true,17227736⟩,⟨true,17156514⟩⟩,
        ⟨⟨false,1760790⟩,⟨false,1769665⟩⟩, ⟨⟨true,184627⟩,⟨true,183444⟩⟩,
        ⟨⟨false,19294⟩,⟨false,19553⟩⟩, ⟨⟨true,2150⟩,⟨true,1996⟩⟩,
        ⟨⟨false,160⟩,⟨false,305⟩⟩, ⟨⟨true,113⟩,⟨false,33⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2886223016333⟩,⟨false,2886861681416⟩⟩, [
        ⟨⟨false,2876922717924⟩,⟨false,2877569207617⟩⟩,
        ⟨⟨true,212965633008⟩,⟨true,212721133426⟩⟩,
        ⟨⟨false,18532854358⟩,⟨false,18567540771⟩⟩, ⟨⟨true,1740868723⟩,⟨true,1736358241⟩⟩,
        ⟨⟨false,169731762⟩,⟨false,170301319⟩⟩, ⟨⟨true,17137556⟩,⟨true,17066585⟩⟩,
        ⟨⟨false,1751148⟩,⟨false,1760036⟩⟩, ⟨⟨true,183627⟩,⟨true,182398⟩⟩,
        ⟨⟨false,19166⟩,⟨false,19471⟩⟩, ⟨⟨true,2172⟩,⟨true,1969⟩⟩,
        ⟨⟨false,142⟩,⟨false,336⟩⟩, ⟨⟨true,145⟩,⟨false,49⟩⟩], [
        ⟨⟨false,2886223016333⟩,⟨false,2886861681416⟩⟩,
        ⟨⟨true,213837107759⟩,⟨true,213592554316⟩⟩,
        ⟨⟨false,18618043577⟩,⟨false,18652807643⟩⟩, ⟨⟨true,1749450208⟩,⟨true,1744924636⟩⟩,
        ⟨⟨false,170610810⟩,⟨false,171182689⟩⟩, ⟨⟨true,17229479⟩,⟨true,17158176⟩⟩,
        ⟨⟨false,1760813⟩,⟨false,1769737⟩⟩, ⟨⟨true,184659⟩,⟨true,183428⟩⟩,
        ⟨⟨false,19278⟩,⟨false,19585⟩⟩, ⟨⟨true,2182⟩,⟨true,1980⟩⟩,
        ⟨⟨false,144⟩,⟨false,337⟩⟩, ⟨⟨true,145⟩,⟨false,49⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,3104692479641⟩,⟨false,3105353057467⟩⟩, [
        ⟨⟨false,3095366281977⟩,⟨false,3096034813496⟩⟩,
        ⟨⟨true,210166923935⟩,⟨true,209907629778⟩⟩,
        ⟨⟨false,18584310851⟩,⟨false,18619410876⟩⟩, ⟨⟨true,1739787943⟩,⟨true,1735264272⟩⟩,
        ⟨⟨false,169756143⟩,⟨false,170326159⟩⟩, ⟨⟨true,17136998⟩,⟨true,17065970⟩⟩,
        ⟨⟨false,1751143⟩,⟨false,1760079⟩⟩, ⟨⟨true,183643⟩,⟨true,182366⟩⟩,
        ⟨⟨false,19150⟩,⟨false,19503⟩⟩, ⟨⟨true,2188⟩,⟨true,1937⟩⟩,
        ⟨⟨false,126⟩,⟨false,368⟩⟩, ⟨⟨true,161⟩,⟨false,81⟩⟩], [
        ⟨⟨false,3104692479641⟩,⟨false,3105353057467⟩⟩,
        ⟨⟨true,211037853251⟩,⟨true,210778508595⟩⟩,
        ⟨⟨false,18669512347⟩,⟨false,18704690085⟩⟩, ⟨⟨true,1748369140⟩,⟨true,1743830372⟩⟩,
        ⟨⟨false,170635198⟩,⟨false,171207537⟩⟩, ⟨⟨true,17228921⟩,⟨true,17157561⟩⟩,
        ⟨⟨false,1760808⟩,⟨false,1769780⟩⟩, ⟨⟨true,184675⟩,⟨true,183396⟩⟩,
        ⟨⟨false,19262⟩,⟨false,19617⟩⟩, ⟨⟨true,2198⟩,⟨true,1948⟩⟩,
        ⟨⟨false,128⟩,⟨false,369⟩⟩, ⟨⟨true,161⟩,⟨false,81⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩,
        ⟨⟨true,144⟩,⟨false,96⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,3237550716143⟩,⟨false,3238235486138⟩⟩, [
        ⟨⟨false,3228100208919⟩,⟨false,3228793259687⟩⟩,
        ⟨⟨true,204544115299⟩,⟨true,204275491497⟩⟩,
        ⟨⟨false,18832112027⟩,⟨false,18867925773⟩⟩, ⟨⟨true,1728464199⟩,⟨true,1723891415⟩⟩,
        ⟨⟨false,170290458⟩,⟨false,170863769⟩⟩, ⟨⟨true,17111095⟩,⟨true,17039825⟩⟩,
        ⟨⟨false,1752409⟩,⟨false,1761402⟩⟩, ⟨⟨true,183601⟩,⟨true,182276⟩⟩,
        ⟨⟨false,19134⟩,⟨false,19535⟩⟩, ⟨⟨true,2204⟩,⟨true,1905⟩⟩,
        ⟨⟨false,110⟩,⟨false,400⟩⟩, ⟨⟨true,177⟩,⟨false,113⟩⟩], [
        ⟨⟨false,3237550716143⟩,⟨false,3238235486138⟩⟩,
        ⟨⟨true,205409362969⟩,⟨true,205140697172⟩⟩,
        ⟨⟨false,18917581740⟩,⟨false,18953473051⟩⟩, ⟨⟨true,1737032394⟩,⟨true,1732444478⟩⟩,
        ⟨⟨false,171170158⟩,⟨false,171745796⟩⟩, ⟨⟨true,17202986⟩,⟨true,17131381⟩⟩,
        ⟨⟨false,1762075⟩,⟨false,1771105⟩⟩, ⟨⟨true,184633⟩,⟨true,183306⟩⟩,
        ⟨⟨false,19246⟩,⟨false,19649⟩⟩, ⟨⟨true,2214⟩,⟨true,1916⟩⟩,
        ⟨⟨false,112⟩,⟨false,401⟩⟩, ⟨⟨true,177⟩,⟨false,113⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩,
        ⟨⟨true,160⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,3315972798341⟩,⟨false,3316678369542⟩⟩, [
        ⟨⟨false,3306315551810⟩,⟨false,3307029718345⟩⟩,
        ⟨⟨true,198905453437⟩,⟨true,198630834919⟩⟩,
        ⟨⟨false,19244309584⟩,⟨false,19280906318⟩⟩, ⟨⟨true,1697915212⟩,⟨true,1693261956⟩⟩,
        ⟨⟨false,172584402⟩,⟨false,173165867⟩⟩, ⟨⟨true,16936692⟩,⟨true,16864588⟩⟩,
        ⟨⟨false,1765810⟩,⟨false,1774915⟩⟩, ⟨⟨true,182581⟩,⟨true,181202⟩⟩,
        ⟨⟨false,19193⟩,⟨false,19642⟩⟩, ⟨⟨true,2219⟩,⟨true,1872⟩⟩, ⟨⟨false,94⟩,⟨false,432⟩⟩,
        ⟨⟨true,193⟩,⟨false,145⟩⟩], [
        ⟨⟨false,3315972798341⟩,⟨false,3316678369542⟩⟩,
        ⟨⟨true,199755379987⟩,⟨true,199480728768⟩⟩,
        ⟨⟨false,19330929984⟩,⟨false,19367604291⟩⟩, ⟨⟨true,1706395898⟩,⟨true,1701727447⟩⟩,
        ⟨⟨false,173470836⟩,⟨false,174054634⟩⟩, ⟨⟨true,17028057⟩,⟨true,16955619⟩⟩,
        ⟨⟨false,1775517⟩,⟨false,1784659⟩⟩, ⟨⟨true,183611⟩,⟨true,182229⟩⟩,
        ⟨⟨false,19305⟩,⟨false,19756⟩⟩, ⟨⟨true,2229⟩,⟨true,1883⟩⟩, ⟨⟨false,96⟩,⟨false,433⟩⟩,
        ⟨⟨true,193⟩,⟨false,145⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩, ⟨⟨true,176⟩,⟨false,160⟩⟩,
        ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,3360903204895⟩,⟨false,3361624491570⟩⟩, [
        ⟨⟨false,3351010922443⟩,⟨false,3351741029517⟩⟩,
        ⟨⟨true,194346716235⟩,⟨true,194068207251⟩⟩,
        ⟨⟨false,19712544418⟩,⟨false,19749834781⟩⟩, ⟨⟨true,1649481488⟩,⟨true,1644728804⟩⟩,
        ⟨⟨false,177629316⟩,⟨false,178223852⟩⟩, ⟨⟨true,16407670⟩,⟨true,16333818⟩⟩,
        ⟨⟨false,1821640⟩,⟨false,1830994⟩⟩, ⟨⟨true,176671⟩,⟨true,175221⟩⟩,
        ⟨⟨false,19805⟩,⟨false,20303⟩⟩, ⟨⟨true,2174⟩,⟨true,1778⟩⟩, ⟨⟨false,79⟩,⟨false,465⟩⟩,
        ⟨⟨true,209⟩,⟨false,177⟩⟩], [
        ⟨⟨false,3360903204895⟩,⟨false,3361624491570⟩⟩,
        ⟨⟨true,195172331252⟩,⟨true,194893796495⟩⟩,
        ⟨⟨false,19801697231⟩,⟨false,19839065800⟩⟩, ⟨⟨true,1657696575⟩,⟨true,1652928510⟩⟩,
        ⟨⟨false,178543788⟩,⟨false,179140692⟩⟩, ⟨⟨true,16496053⟩,⟨true,16421865⟩⟩,
        ⟨⟨false,1831663⟩,⟨false,1841058⟩⟩, ⟨⟨true,177665⟩,⟨true,176211⟩⟩,
        ⟨⟨false,19919⟩,⟨false,20421⟩⟩, ⟨⟨true,2183⟩,⟨true,1788⟩⟩, ⟨⟨false,81⟩,⟨false,466⟩⟩,
        ⟨⟨true,209⟩,⟨false,177⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩, ⟨⟨true,192⟩,⟨false,192⟩⟩,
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
    ⟨true, ⟨⟨false,3194623744300⟩,⟨false,3195994970509⟩⟩, [
        ⟨⟨false,3176588420106⟩,⟨false,3177965919911⟩⟩,
        ⟨⟨true,337170733990⟩,⟨true,336808184535⟩⟩,
        ⟨⟨false,35928332325⟩,⟨false,35991694068⟩⟩, ⟨⟨true,3864677118⟩,⟨true,3855057972⟩⟩,
        ⟨⟨false,415966332⟩,⟨false,417327230⟩⟩, ⟨⟨true,45308262⟩,⟨true,45123530⟩⟩,
        ⟨⟨false,4919738⟩,⟨false,4944181⟩⟩, ⟨⟨true,542140⟩,⟨true,538937⟩⟩,
        ⟨⟨false,59289⟩,⟨false,59731⟩⟩, ⟨⟨true,6624⟩,⟨true,6537⟩⟩,
        ⟨⟨false,702⟩,⟨false,758⟩⟩, ⟨⟨true,106⟩,⟨true,56⟩⟩], [
        ⟨⟨false,3194623744300⟩,⟨false,3195994970509⟩⟩,
        ⟨⟨true,339106701459⟩,⟨true,338743409457⟩⟩,
        ⟨⟨false,36137152445⟩,⟨false,36200755910⟩⟩, ⟨⟨true,3887375109⟩,⟨true,3877711240⟩⟩,
        ⟨⟨false,418436265⟩,⟨false,419804161⟩⟩, ⟨⟨true,45579860⟩,⟨true,45394119⟩⟩,
        ⟨⟨false,4949516⟩,⟨false,4974098⟩⟩, ⟨⟨true,545449⟩,⟨true,542230⟩⟩,
        ⟨⟨false,59653⟩,⟨false,60097⟩⟩, ⟨⟨true,6663⟩,⟨true,6574⟩⟩,
        ⟨⟨false,708⟩,⟨false,763⟩⟩, ⟨⟨true,106⟩,⟨true,56⟩⟩, ⟨⟨true,13⟩,⟨false,37⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,4857453528739⟩,⟨false,4859420285256⟩⟩, [
        ⟨⟨false,4834441977531⟩,⟨false,4836418282133⟩⟩,
        ⟨⟨true,464841740885⟩,⟨true,464319266196⟩⟩,
        ⟨⟨false,45850900959⟩,⟨false,45936359557⟩⟩, ⟨⟨true,4647915894⟩,⟨true,4635737147⟩⟩,
        ⟨⟨false,478018497⟩,⟨false,479653049⟩⟩, ⟨⟨true,50315048⟩,⟨true,50102298⟩⟩,
        ⟨⟨false,5322636⟩,⟨false,5349900⟩⟩, ⟨⟨true,575289⟩,⟨true,571783⟩⟩,
        ⟨⟨false,61969⟩,⟨false,62474⟩⟩, ⟨⟨true,6877⟩,⟨true,6735⟩⟩,
        ⟨⟨false,699⟩,⟨false,803⟩⟩, ⟨⟨true,138⟩,⟨true,40⟩⟩], [
        ⟨⟨false,4857453528739⟩,⟨false,4859420285256⟩⟩,
        ⟨⟨true,467169390674⟩,⟨true,466646016818⟩⟩,
        ⟨⟨false,46090842318⟩,⟨false,46176590273⟩⟩, ⟨⟨true,4673117811⟩,⟨true,4660887513⟩⟩,
        ⟨⟨false,480690516⟩,⟨false,482332880⟩⟩, ⟨⟨true,50603215⟩,⟨true,50389369⟩⟩,
        ⟨⟨false,5353767⟩,⟨false,5381183⟩⟩, ⟨⟨true,578712⟩,⟨true,575185⟩⟩,
        ⟨⟨false,62340⟩,⟨false,62850⟩⟩, ⟨⟨true,6916⟩,⟨true,6773⟩⟩,
        ⟨⟨false,705⟩,⟨false,808⟩⟩, ⟨⟨true,138⟩,⟨true,40⟩⟩, ⟨⟨true,29⟩,⟨false,69⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,5694651923029⟩,⟨false,5696859622946⟩⟩, [
        ⟨⟨false,5670663764086⟩,⟨false,5672882184433⟩⟩,
        ⟨⟨true,504649144816⟩,⟨true,504057209509⟩⟩,
        ⟨⟨false,47798384362⟩,⟨false,47890428160⟩⟩, ⟨⟨true,4746462716⟩,⟨true,4733775967⟩⟩,
        ⟨⟨false,483067823⟩,⟨false,484738508⟩⟩, ⟨⟨true,50582602⟩,⟨true,50367359⟩⟩,
        ⟨⟨false,5336759⟩,⟨false,5364219⟩⟩, ⟨⟨true,576084⟩,⟨true,572526⟩⟩,
        ⟨⟨false,61989⟩,⟨false,62542⟩⟩, ⟨⟨true,6909⟩,⟨true,6719⟩⟩,
        ⟨⟨false,683⟩,⟨false,835⟩⟩, ⟨⟨true,170⟩,⟨true,24⟩⟩], [
        ⟨⟨false,5694651923029⟩,⟨false,5696859622946⟩⟩,
        ⟨⟨true,507025990202⟩,⟨true,506433123828⟩⟩,
        ⟨⟨false,48040857858⟩,⟨false,48133197679⟩⟩, ⟨⟨true,4771798197⟩,⟨true,4759059270⟩⟩,
        ⟨⟨false,485746929⟩,⟨false,487425480⟩⟩, ⟨⟨true,50871157⟩,⟨true,50654811⟩⟩,
        ⟨⟨false,5367909⟩,⟨false,5395522⟩⟩, ⟨⟨true,579509⟩,⟨true,575929⟩⟩,
        ⟨⟨false,62360⟩,⟨false,62918⟩⟩, ⟨⟨true,6948⟩,⟨true,6757⟩⟩,
        ⟨⟨false,689⟩,⟨false,840⟩⟩, ⟨⟨true,170⟩,⟨true,24⟩⟩, ⟨⟨true,45⟩,⟨false,101⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,6102371346835⟩,⟨false,6104668008279⟩⟩, [
        ⟨⟨false,6078303155392⟩,⟨false,6080610710844⟩⟩,
        ⟨⟨true,511957156259⟩,⟨true,511335127700⟩⟩,
        ⟨⟨false,47957597551⟩,⟨false,48050949151⟩⟩, ⟨⟨true,4750334175⟩,⟨true,4737598752⟩⟩,
        ⟨⟨false,483164507⟩,⟨false,484836966⟩⟩, ⟨⟨true,50585212⟩,⟨true,50369872⟩⟩,
        ⟨⟨false,5336806⟩,⟨false,5364316⟩⟩, ⟨⟨true,576116⟩,⟨true,572510⟩⟩,
        ⟨⟨false,61973⟩,⟨false,62574⟩⟩, ⟨⟨true,6941⟩,⟨true,6703⟩⟩,
        ⟨⟨false,667⟩,⟨false,867⟩⟩, ⟨⟨true,202⟩,⟨true,8⟩⟩], [
        ⟨⟨false,6102371346835⟩,⟨false,6104668008279⟩⟩,
        ⟨⟨true,514335928190⟩,⟨true,513712963213⟩⟩,
        ⟨⟨false,48200119643⟩,⟨false,48293767664⟩⟩, ⟨⟨true,4775670945⟩,⟨true,4762883326⟩⟩,
        ⟨⟨false,485843647⟩,⟨false,487523972⟩⟩, ⟨⟨true,50873767⟩,⟨true,50657324⟩⟩,
        ⟨⟨false,5367956⟩,⟨false,5395619⟩⟩, ⟨⟨true,579541⟩,⟨true,575913⟩⟩,
        ⟨⟨false,62344⟩,⟨false,62950⟩⟩, ⟨⟨true,6980⟩,⟨true,6741⟩⟩,
        ⟨⟨false,673⟩,⟨false,872⟩⟩, ⟨⟨true,202⟩,⟨true,8⟩⟩, ⟨⟨true,61⟩,⟨false,133⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,6294428472348⟩,⟨false,6296768251873⟩⟩, [
        ⟨⟨false,6270339251338⟩,⟨false,6272690031193⟩⟩,
        ⟨⟨true,509649769014⟩,⟨true,509014479879⟩⟩,
        ⟨⟨false,47999383210⟩,⟨false,48093059259⟩⟩, ⟨⟨true,4749462212⟩,⟨true,4736716680⟩⟩,
        ⟨⟨false,483184152⟩,⟨false,484856968⟩⟩, ⟨⟨true,50584766⟩,⟨true,50369374⟩⟩,
        ⟨⟨false,5336797⟩,⟨false,5364356⟩⟩, ⟨⟨true,576133⟩,⟨true,572479⟩⟩,
        ⟨⟨false,61957⟩,⟨false,62606⟩⟩, ⟨⟨true,6958⟩,⟨true,6672⟩⟩,
        ⟨⟨false,651⟩,⟨false,899⟩⟩, ⟨⟨true,219⟩,⟨false,23⟩⟩], [
        ⟨⟨false,6294428472348⟩,⟨false,6296768251873⟩⟩,
        ⟨⟨true,512028101116⟩,⟨true,511391878089⟩⟩,
        ⟨⟨false,48241915213⟩,⟨false,48335887688⟩⟩, ⟨⟨true,4774798749⟩,⟨true,4762001017⟩⟩,
        ⟨⟨false,485863299⟩,⟨false,487543980⟩⟩, ⟨⟨true,50873321⟩,⟨true,50656826⟩⟩,
        ⟨⟨false,5367947⟩,⟨false,5395659⟩⟩, ⟨⟨true,579558⟩,⟨true,575882⟩⟩,
        ⟨⟨false,62328⟩,⟨false,62982⟩⟩, ⟨⟨true,6997⟩,⟨true,6710⟩⟩,
        ⟨⟨false,657⟩,⟨false,904⟩⟩, ⟨⟨true,219⟩,⟨false,23⟩⟩, ⟨⟨true,77⟩,⟨false,165⟩⟩,
        ⟨⟨true,145⟩,⟨false,95⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,6381933007131⟩,⟨false,6384301561520⟩⟩, [
        ⟨⟨false,6357762337829⟩,⟨false,6360142105433⟩⟩,
        ⟨⟨true,505958375653⟩,⟨true,505317057550⟩⟩,
        ⟨⟨false,48161743175⟩,⟨false,48255890736⟩⟩, ⟨⟨true,4742042089⟩,⟨true,4729266625⟩⟩,
        ⟨⟨false,483535036⟩,⟨false,485209857⟩⟩, ⟨⟨true,50567687⟩,⟨true,50352135⟩⟩,
        ⟨⟨false,5337626⟩,⟨false,5365242⟩⟩, ⟨⟨true,576114⟩,⟨true,572411⟩⟩,
        ⟨⟨false,61941⟩,⟨false,62638⟩⟩, ⟨⟨true,6974⟩,⟨true,6640⟩⟩,
        ⟨⟨false,635⟩,⟨false,931⟩⟩, ⟨⟨true,235⟩,⟨false,55⟩⟩], [
        ⟨⟨false,6381933007131⟩,⟨false,6384301561520⟩⟩,
        ⟨⟨true,508332985823⟩,⟨true,507690738322⟩⟩,
        ⟨⟨false,48404451274⟩,⟨false,48498895169⟩⟩, ⟨⟨true,4767370049⟩,⟨true,4754542372⟩⟩,
        ⟨⟨false,486214610⟩,⟨false,487897297⟩⟩, ⟨⟨true,50856221⟩,⟨true,50639564⟩⟩,
        ⟨⟨false,5368777⟩,⟨false,5396547⟩⟩, ⟨⟨true,579539⟩,⟨true,575814⟩⟩,
        ⟨⟨false,62312⟩,⟨false,63014⟩⟩, ⟨⟨true,7013⟩,⟨true,6678⟩⟩,
        ⟨⟨false,641⟩,⟨false,936⟩⟩, ⟨⟨true,235⟩,⟨false,55⟩⟩, ⟨⟨true,93⟩,⟨false,197⟩⟩,
        ⟨⟨true,161⟩,⟨false,127⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,6420497051558⟩,⟨false,6422882384730⟩⟩, [
        ⟨⟨false,6396223006790⟩,⟨false,6398619700076⟩⟩,
        ⟨⟨true,503162478536⟩,⟨true,502518301032⟩⟩,
        ⟨⟨false,48367860815⟩,⟨false,48462395563⟩⟩, ⟨⟨true,4726630997⟩,⟨true,4713814938⟩⟩,
        ⟨⟨false,484703238⟩,⟨false,486381968⟩⟩, ⟨⟨true,50477982⟩,⟨true,50262021⟩⟩,
        ⟨⟨false,5344581⟩,⟨false,5372276⟩⟩, ⟨⟨true,575589⟩,⟨true,571834⟩⟩,
        ⟨⟨false,61960⟩,⟨false,62705⟩⟩, ⟨⟨true,6990⟩,⟨true,6608⟩⟩,
        ⟨⟨false,619⟩,⟨false,963⟩⟩, ⟨⟨true,251⟩,⟨false,87⟩⟩], [
        ⟨⟨false,6420497051558⟩,⟨false,6422882384730⟩⟩,
        ⟨⟨true,505529359649⟩,⟨true,504884256980⟩⟩,
        ⟨⟨false,48611154808⟩,⟨false,48705986008⟩⟩, ⟨⟨true,4751913949⟩,⟨true,4739045646⟩⟩,
        ⟨⟨false,487386312⟩,⟨false,489072912⟩⟩, ⟨⟨true,50766244⟩,⟨true,50549173⟩⟩,
        ⟨⟨false,5375753⟩,⟨false,5403604⟩⟩, ⟨⟨true,579011⟩,⟨true,575235⟩⟩,
        ⟨⟨false,62331⟩,⟨false,63081⟩⟩, ⟨⟨true,7029⟩,⟨true,6646⟩⟩,
        ⟨⟨false,625⟩,⟨false,968⟩⟩, ⟨⟨true,251⟩,⟨false,87⟩⟩, ⟨⟨true,109⟩,⟨false,229⟩⟩,
        ⟨⟨true,177⟩,⟨false,159⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,6436936466684⟩,⟨false,6439330730747⟩⟩, [
        ⟨⟨false,6412574023840⟩,⟨false,6414979719813⟩⟩,
        ⟨⟨true,501471527757⟩,⟨true,500825779192⟩⟩,
        ⟨⟨false,48543968407⟩,⟨false,48638757914⟩⟩, ⟨⟨true,4708159063⟩,⟨true,4695305251⟩⟩,
        ⟨⟨false,486654640⟩,⟨false,488338445⟩⟩, ⟨⟨true,50270385⟩,⟨true,50053755⟩⟩,
        ⟨⟨false,5366798⟩,⟨false,5394618⟩⟩, ⟨⟨true,573215⟩,⟨true,569400⟩⟩,
        ⟨⟨false,62196⟩,⟨false,62989⟩⟩, ⟨⟨true,6986⟩,⟨true,6556⟩⟩,
        ⟨⟨false,603⟩,⟨false,995⟩⟩, ⟨⟨true,267⟩,⟨false,119⟩⟩], [
        ⟨⟨false,6436936466684⟩,⟨false,6439330730747⟩⟩,
        ⟨⟨true,503829135915⟩,⟨true,503182465210⟩⟩,
        ⟨⟨false,48788241969⟩,⟨false,48883328310⟩⟩, ⟨⟨true,4733337792⟩,⟨true,4720431649⟩⟩,
        ⟨⟨false,489348879⟩,⟨false,491040569⟩⟩, ⟨⟨true,50557443⟩,⟨true,50339702⟩⟩,
        ⟨⟨false,5398100⟩,⟨false,5426078⟩⟩, ⟨⟨true,576623⟩,⟨true,572787⟩⟩,
        ⟨⟨false,62567⟩,⟨false,63368⟩⟩, ⟨⟨true,7025⟩,⟨true,6594⟩⟩,
        ⟨⟨false,609⟩,⟨false,1000⟩⟩, ⟨⟨true,267⟩,⟨false,119⟩⟩, ⟨⟨true,125⟩,⟨false,261⟩⟩,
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
        (hz : (⟨⟨false,761200357691⟩,⟨false,771772584881⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 2 bands d0 d1 θ :=
    enclose (p := 2) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,761200357691⟩,⟨false,771772584881⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA112) (ab := accB112)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z88B0
