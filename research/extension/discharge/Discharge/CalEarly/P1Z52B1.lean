import Discharge.CalEarly.P1Z52D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z52B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P1Z52D

set_option maxHeartbeats 4000000
set_option maxRecDepth 12000
set_option Elab.async false

private def grid : List SN := [
    ⟨true,1099511627776⟩, ⟨true,1065151889408⟩, ⟨true,1030792151040⟩, ⟨true,996432412672⟩,
    ⟨true,962072674304⟩, ⟨true,927712935936⟩, ⟨true,893353197568⟩, ⟨true,858993459200⟩,
    ⟨true,824633720832⟩, ⟨true,790273982464⟩, ⟨true,755914244096⟩, ⟨true,721554505728⟩,
    ⟨true,687194767360⟩, ⟨true,652835028992⟩, ⟨true,618475290624⟩, ⟨true,584115552256⟩,
    ⟨true,549755813888⟩, ⟨true,515396075520⟩, ⟨true,481036337152⟩, ⟨true,446676598784⟩,
    ⟨true,412316860416⟩, ⟨true,377957122048⟩, ⟨true,343597383680⟩, ⟨true,309237645312⟩,
    ⟨true,274877906944⟩, ⟨true,240518168576⟩, ⟨true,206158430208⟩, ⟨true,171798691840⟩,
    ⟨true,137438953472⟩, ⟨true,103079215104⟩, ⟨true,68719476736⟩, ⟨true,34359738368⟩,
    ⟨false,0⟩, ⟨false,34359738368⟩, ⟨false,68719476736⟩, ⟨false,103079215104⟩,
    ⟨false,137438953472⟩, ⟨false,171798691840⟩, ⟨false,206158430208⟩, ⟨false,240518168576⟩,
    ⟨false,274877906944⟩, ⟨false,309237645312⟩, ⟨false,343597383680⟩, ⟨false,377957122048⟩,
    ⟨false,412316860416⟩, ⟨false,446676598784⟩, ⟨false,481036337152⟩, ⟨false,515396075520⟩,
    ⟨false,549755813888⟩, ⟨false,584115552256⟩, ⟨false,618475290624⟩, ⟨false,652835028992⟩,
    ⟨false,687194767360⟩, ⟨false,721554505728⟩, ⟨false,755914244096⟩, ⟨false,790273982464⟩,
    ⟨false,824633720832⟩, ⟨false,858993459200⟩, ⟨false,893353197568⟩, ⟨false,927712935936⟩,
    ⟨false,962072674304⟩, ⟨false,996432412672⟩, ⟨false,1030792151040⟩,
    ⟨false,1065151889408⟩, ⟨false,1099511627776⟩]

private def midA : Iv := ⟨⟨false,7371939612158⟩,⟨false,7373570187799⟩⟩
private def halfA : Iv := ⟨⟨false,3667314696441⟩,⟨false,3667334438243⟩⟩
private def midB : Iv := ⟨⟨false,14839336510764⟩,⟨false,14841025766396⟩⟩
private def halfB : Iv := ⟨⟨false,3800082202160⟩,⟨false,3800121140358⟩⟩
private def midDiff : Iv := ⟨⟨true,7467455578598⟩,⟨true,7467396898603⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3709319464128⟩,⟨true,3709286809276⟩⟩,
    ⟨⟨false,128645914668⟩,⟨false,128645959576⟩⟩, ⟨⟨false,442545959⟩,⟨false,442637918⟩⟩,
    ⟨⟨true,20172567⟩,⟨true,20171548⟩⟩, ⟨⟨true,490511⟩,⟨true,490421⟩⟩,
    ⟨⟨false,23663⟩,⟨false,23669⟩⟩, ⟨⟨false,535⟩,⟨false,539⟩⟩, ⟨⟨true,15⟩,⟨true,13⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3709287304946⟩,⟨false,3709318982285⟩⟩,
    ⟨⟨false,129434921545⟩,⟨false,129435270493⟩⟩, ⟨⟨false,825661335⟩,⟨false,825740998⟩⟩,
    ⟨⟨true,15644663⟩,⟨true,15643827⟩⟩, ⟨⟨true,778093⟩,⟨true,778036⟩⟩,
    ⟨⟨false,14868⟩,⟨false,14873⟩⟩, ⟨⟨false,820⟩,⟨false,824⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,947515028849⟩,⟨false,947672233693⟩⟩, [
        ⟨⟨false,943634621458⟩,⟨false,943795563810⟩⟩,
        ⟨⟨true,84036734005⟩,⟨true,83986232514⟩⟩, ⟨⟨false,7734127504⟩,⟨false,7744155731⟩⟩,
        ⟨⟨true,735676692⟩,⟨true,734059847⟩⟩, ⟨⟨false,71505386⟩,⟨false,71741696⟩⟩,
        ⟨⟨true,7152424⟩,⟨true,7119652⟩⟩, ⟨⟨false,721919⟩,⟨false,726348⟩⟩,
        ⟨⟨true,74913⟩,⟨true,74300⟩⟩, ⟨⟨false,7727⟩,⟨false,7839⟩⟩, ⟨⟨true,845⟩,⟨true,793⟩⟩,
        ⟨⟨false,64⟩,⟨false,114⟩⟩, ⟨⟨true,38⟩,⟨false,10⟩⟩], [
        ⟨⟨false,947515028849⟩,⟨false,947672233693⟩⟩,
        ⟨⟨true,84405219361⟩,⟨true,84354402439⟩⟩, ⟨⟨false,7769995565⟩,⟨false,7780092555⟩⟩,
        ⟨⟨true,739259684⟩,⟨true,737631580⟩⟩, ⟨⟨false,71867600⟩,⟨false,72105566⟩⟩,
        ⟨⟨true,7189945⟩,⟨true,7156940⟩⟩, ⟨⟨false,725804⟩,⟨false,730268⟩⟩,
        ⟨⟨true,75328⟩,⟨true,74707⟩⟩, ⟨⟨false,7775⟩,⟨false,7883⟩⟩, ⟨⟨true,853⟩,⟨true,799⟩⟩,
        ⟨⟨false,64⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,10⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1626715705004⟩,⟨false,1626919221130⟩⟩, [
        ⟨⟨false,1622404015428⟩,⟨false,1622610907448⟩⟩,
        ⟨⟨true,105426692441⟩,⟨true,105344176319⟩⟩, ⟨⟨false,8594836804⟩,⟨false,8608380327⟩⟩,
        ⟨⟨true,774464819⟩,⟨true,772576011⟩⟩, ⟨⟨false,73331124⟩,⟨false,73587304⟩⟩,
        ⟨⟨true,7243611⟩,⟨true,7209399⟩⟩, ⟨⟨false,726426⟩,⟨false,730993⟩⟩,
        ⟨⟨true,75176⟩,⟨true,74514⟩⟩, ⟨⟨false,7720⟩,⟨false,7880⟩⟩, ⟨⟨true,877⟩,⟨true,777⟩⟩,
        ⟨⟨false,48⟩,⟨false,146⟩⟩, ⟨⟨true,70⟩,⟨false,26⟩⟩], [
        ⟨⟨false,1626715705004⟩,⟨false,1626919221130⟩⟩,
        ⟨⟨true,105814552210⟩,⟨true,105731646580⟩⟩, ⟨⟨false,8631619894⟩,⟨false,8645238940⟩⟩,
        ⟨⟨true,778093337⟩,⟨true,776192738⟩⟩, ⟨⟨false,73695609⟩,⟨false,73953481⟩⟩,
        ⟨⟨true,7281250⟩,⟨true,7246806⟩⟩, ⟨⟨false,730319⟩,⟨false,734920⟩⟩,
        ⟨⟨true,75591⟩,⟨true,74921⟩⟩, ⟨⟨false,7768⟩,⟨false,7924⟩⟩, ⟨⟨true,885⟩,⟨true,783⟩⟩,
        ⟨⟨false,48⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,26⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2062738674027⟩,⟨false,2062982951342⟩⟩, [
        ⟨⟨false,2058212784197⟩,⟨false,2058460522516⟩⟩,
        ⟨⟨true,93900307912⟩,⟨true,93796110548⟩⟩, ⟨⟨false,9022282122⟩,⟨false,9037149776⟩⟩,
        ⟨⟨true,756323105⟩,⟨true,754331577⟩⟩, ⟨⟨false,74159294⟩,⟨false,74423023⟩⟩,
        ⟨⟨true,7204069⟩,⟨true,7169287⟩⟩, ⟨⟨false,728355⟩,⟨false,732999⟩⟩,
        ⟨⟨true,75098⟩,⟨true,74387⟩⟩, ⟨⟨false,7707⟩,⟨false,7915⟩⟩, ⟨⟨true,893⟩,⟨true,745⟩⟩,
        ⟨⟨false,32⟩,⟨false,178⟩⟩, ⟨⟨true,86⟩,⟨false,58⟩⟩], [
        ⟨⟨false,2062738674027⟩,⟨false,2062982951342⟩⟩,
        ⟨⟨true,94279048642⟩,⟨true,94174496825⟩⟩, ⟨⟨false,9059480469⟩,⟨false,9074425571⟩⟩,
        ⟨⟨true,759931775⟩,⟨true,757928298⟩⟩, ⟨⟨false,74524761⟩,⟨false,74790191⟩⟩,
        ⟨⟨true,7241657⟩,⟨true,7206648⟩⟩, ⟨⟨false,732252⟩,⟨false,736929⟩⟩,
        ⟨⟨true,75513⟩,⟨true,74794⟩⟩, ⟨⟨false,7755⟩,⟨false,7959⟩⟩, ⟨⟨true,901⟩,⟨true,751⟩⟩,
        ⟨⟨false,32⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,58⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2313418267665⟩,⟨false,2313721696848⟩⟩, [
        ⟨⟨false,2307956507392⟩,⟨false,2308264042702⟩⟩,
        ⟨⟨true,72725607295⟩,⟨true,72606401706⟩⟩, ⟨⟨false,10888394701⟩,⟨false,10905168693⟩⟩,
        ⟨⟨true,585857972⟩,⟨true,583625406⟩⟩, ⟨⟨false,90235475⟩,⟨false,90535995⟩⟩,
        ⟨⟨true,5645308⟩,⟨true,5605210⟩⟩, ⟨⟨false,883079⟩,⟨false,888486⟩⟩,
        ⟨⟨true,59449⟩,⟨true,58606⟩⟩, ⟨⟨false,9301⟩,⟨false,9561⟩⟩, ⟨⟨true,749⟩,⟨true,552⟩⟩,
        ⟨⟨false,28⟩,⟨false,222⟩⟩, ⟨⟨true,102⟩,⟨false,90⟩⟩], [
        ⟨⟨false,2313418267665⟩,⟨false,2313721696848⟩⟩,
        ⟨⟨true,73018843698⟩,⟨true,72899315676⟩⟩, ⟨⟨false,10933662126⟩,⟨false,10950508828⟩⟩,
        ⟨⟨true,588684369⟩,⟨true,586439044⟩⟩, ⟨⟨false,90678587⟩,⟨false,90981024⟩⟩,
        ⟨⟨true,5675035⟩,⟨true,5634677⟩⟩, ⟨⟨false,887783⟩,⟨false,893227⟩⟩,
        ⟨⟨true,59779⟩,⟨true,58930⟩⟩, ⟨⟨false,9358⟩,⟨false,9613⟩⟩, ⟨⟨true,755⟩,⟨true,557⟩⟩,
        ⟨⟨false,28⟩,⟨false,224⟩⟩, ⟨⟨true,102⟩,⟨false,90⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,96⟩,⟨false,96⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 (grid.drop 48) = accA48 := by
    decide +kernel

private theorem integralA :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R BandAcc.zero (grid.drop 0) = accA48 :=
    joinBand grid 0 stepA0 <|
    joinBand grid 16 stepA16 <|
    joinBand grid 32 stepA32 <|
    stepA48

private def accB0 : BandAcc :=
    ⟨true, ⟨⟨false,1983869196640⟩,⟨false,1984523553403⟩⟩, [
        ⟨⟨false,1975280918062⟩,⟨false,1975930953439⟩⟩,
        ⟨⟨true,181239612248⟩,⟨true,181065020743⟩⟩,
        ⟨⟨false,17123740387⟩,⟨false,17154993078⟩⟩, ⟨⟨true,1668665930⟩,⟨true,1663855656⟩⟩,
        ⟨⟨false,165418844⟩,⟨false,166105965⟩⟩, ⟨⟨true,16857276⟩,⟨true,16763131⟩⟩,
        ⟨⟨false,1725811⟩,⟨false,1738403⟩⟩, ⟨⟨true,181684⟩,⟨true,179998⟩⟩,
        ⟨⟨false,18963⟩,⟨false,19214⟩⟩, ⟨⟨true,2068⟩,⟨true,1999⟩⟩,
        ⟨⟨false,194⟩,⟨false,244⟩⟩, ⟨⟨true,52⟩,⟨true,2⟩⟩], [
        ⟨⟨false,1983869196640⟩,⟨false,1984523553403⟩⟩,
        ⟨⟨true,182075487046⟩,⟨true,181899616574⟩⟩,
        ⟨⟨false,17206724821⟩,⟨false,17238204834⟩⟩, ⟨⟨true,1677111028⟩,⟨true,1672266049⟩⟩,
        ⟨⟨false,166284819⟩,⟨false,166976874⟩⟩, ⟨⟨true,16948291⟩,⟨true,16853465⟩⟩,
        ⟨⟨false,1735333⟩,⟨false,1748024⟩⟩, ⟨⟨true,182709⟩,⟨true,181012⟩⟩,
        ⟨⟨false,19074⟩,⟨false,19324⟩⟩, ⟨⟨true,2082⟩,⟨true,2011⟩⟩,
        ⟨⟨false,195⟩,⟨false,246⟩⟩, ⟨⟨true,52⟩,⟨true,2⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,2870354406045⟩,⟨false,2871256401491⟩⟩, [
        ⟨⟨false,2861127183353⟩,⟨false,2862023725216⟩⟩,
        ⟨⟨true,211583314855⟩,⟨true,211344206974⟩⟩,
        ⟨⟨false,18398897449⟩,⟨false,18436442397⟩⟩, ⟨⟨true,1727934639⟩,⟨true,1722638742⟩⟩,
        ⟨⟨false,168269167⟩,⟨false,168991818⟩⟩, ⟨⟨true,17002587⟩,⟨true,16905886⟩⟩,
        ⟨⟨false,1733109⟩,⟨false,1745912⟩⟩, ⟨⟨true,182101⟩,⟨true,180361⟩⟩,
        ⟨⟨false,18964⟩,⟨false,19263⟩⟩, ⟨⟨true,2100⟩,⟨true,1983⟩⟩,
        ⟨⟨false,178⟩,⟨false,276⟩⟩, ⟨⟨true,84⟩,⟨false,14⟩⟩], [
        ⟨⟨false,2870354406045⟩,⟨false,2871256401491⟩⟩,
        ⟨⟨true,212448792487⟩,⟨true,212208261866⟩⟩,
        ⟨⟨false,18483310640⟩,⟨false,18521095333⟩⟩, ⟨⟨true,1736452280⟩,⟨true,1731120722⟩⟩,
        ⟨⟨false,169138813⟩,⟨false,169866466⟩⟩, ⟨⟨true,17093796⟩,⟨true,16996412⟩⟩,
        ⟨⟨false,1742643⟩,⟨false,1755544⟩⟩, ⟨⟨true,183126⟩,⟨true,181375⟩⟩,
        ⟨⟨false,19075⟩,⟨false,19373⟩⟩, ⟨⟨true,2114⟩,⟨true,1995⟩⟩,
        ⟨⟨false,179⟩,⟨false,278⟩⟩, ⟨⟨true,84⟩,⟨false,14⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,3222257483214⟩,⟨false,3223277749185⟩⟩, [
        ⟨⟨false,3212879891757⟩,⟨false,3213894871048⟩⟩,
        ⟨⟨true,203138655970⟩,⟨true,202877198523⟩⟩,
        ⟨⟨false,18698827451⟩,⟨false,18737373171⟩⟩, ⟨⟨true,1715513141⟩,⟨true,1710151398⟩⟩,
        ⟨⟨false,168827676⟩,⟨false,169555157⟩⟩, ⟨⟨true,16976181⟩,⟨true,16879105⟩⟩,
        ⟨⟨false,1734385⟩,⟨false,1747249⟩⟩, ⟨⟨true,182055⟩,⟨true,180267⟩⟩,
        ⟨⟨false,18949⟩,⟨false,19296⟩⟩, ⟨⟨true,2116⟩,⟨true,1951⟩⟩,
        ⟨⟨false,162⟩,⟨false,308⟩⟩, ⟨⟨true,100⟩,⟨false,46⟩⟩], [
        ⟨⟨false,3222257483214⟩,⟨false,3223277749185⟩⟩,
        ⟨⟨true,203997892669⟩,⟨true,203735033282⟩⟩,
        ⟨⟨false,18783521611⟩,⟨false,18822306389⟩⟩, ⟨⟨true,1724017520⟩,⟨true,1718620029⟩⟩,
        ⟨⟨false,169697971⟩,⟨false,170430461⟩⟩, ⟨⟨true,17067358⟩,⟨true,16969598⟩⟩,
        ⟨⟨false,1743921⟩,⟨false,1756884⟩⟩, ⟨⟨true,183080⟩,⟨true,181281⟩⟩,
        ⟨⟨false,19060⟩,⟨false,19406⟩⟩, ⟨⟨true,2130⟩,⟨true,1963⟩⟩,
        ⟨⟨false,163⟩,⟨false,310⟩⟩, ⟨⟨true,100⟩,⟨false,46⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,3346352486217⟩,⟨false,3347439460314⟩⟩, [
        ⟨⟨false,3336530376009⟩,⟨false,3337612451381⟩⟩,
        ⟨⟨true,192875472308⟩,⟨true,192606585751⟩⟩,
        ⟨⟨false,19585063689⟩,⟨false,19624732865⟩⟩, ⟨⟨true,1636002364⟩,⟨true,1630515450⟩⟩,
        ⟨⟨false,176214898⟩,⟨false,176957689⟩⟩, ⟨⟨true,16268374⟩,⟨true,16169115⟩⟩,
        ⟨⟨false,1804022⟩,⟨false,1817213⟩⟩, ⟨⟨true,175062⟩,⟨true,173200⟩⟩,
        ⟨⟨false,19645⟩,⟨false,20043⟩⟩, ⟨⟨true,2064⟩,⟨true,1851⟩⟩,
        ⟨⟨false,149⟩,⟨false,344⟩⟩, ⟨⟨true,116⟩,⟨false,78⟩⟩], [
        ⟨⟨false,3346352486217⟩,⟨false,3347439460314⟩⟩,
        ⟨⟨true,193694831195⟩,⟨true,193424547456⟩⟩,
        ⟨⟨false,19673464286⟩,⟨false,19713372002⟩⟩, ⟨⟨true,1644151393⟩,⟨true,1638628769⟩⟩,
        ⟨⟨false,177120163⟩,⟨false,177868003⟩⟩, ⟨⟨true,16356029⟩,⟨true,16256082⟩⟩,
        ⟨⟨false,1813916⟩,⟨false,1827213⟩⟩, ⟨⟨true,176049⟩,⟨true,174175⟩⟩,
        ⟨⟨false,19761⟩,⟨false,20156⟩⟩, ⟨⟨true,2078⟩,⟨true,1863⟩⟩,
        ⟨⟨false,151⟩,⟨false,346⟩⟩, ⟨⟨true,116⟩,⟨false,78⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,96⟩,⟨false,96⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 (grid.drop 48) = accB48 := by
    decide +kernel

private theorem integralB :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R BandAcc.zero (grid.drop 0) = accB48 :=
    joinBand grid 0 stepB0 <|
    joinBand grid 16 stepB16 <|
    joinBand grid 32 stepB32 <|
    stepB48

theorem enclosed {θ : ℝ}
        (hz : (⟨⟨false,438086664192⟩,⟨false,446676598784⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 1 bands d0 d1 θ :=
    enclose (p := 1) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,438086664192⟩,⟨false,446676598784⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z52B1
